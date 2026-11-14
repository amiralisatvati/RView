test_that("Easy is integrated and named sections are safe", {
  expect_true(all(c("rv", "rv_save", "rv_table", "rv_builder") %in% getNamespaceExports("RView")))
  r <- rv(date = "section content", Data = head(mtcars))
  expect_identical(r$sections[[1]]$title, "date")
  expect_s3_class(r$created, "Date")
  expect_true(r$sections[[2]]$children[[1]]$interactive)
  expect_identical(r$sections[[1]]$children[[1]]$type, "paragraphs")
})
test_that("builder options are local and reusable", {
  old <- getOption("RView"); on.exit(options(RView = old), add = TRUE)
  build <- rv_builder(author = "A", config = list(tables = list(max_rows = 20L)))
  a <- build(1:3, config = list(tables = list(max_rows = 5L)))
  b <- build(1:3)
  expect_equal(a$config$tables$max_rows, 5)
  expect_equal(b$config$tables$max_rows, 20)
  expect_identical(getOption("RView"), old)
})
test_that("explicit table choices and flags are preserved", {
  n <- rv_table(head(mtcars), interactive = FALSE, page_size = 2L)
  r <- rv(n, interactive = TRUE)
  expect_false(r$sections[[1]]$children[[1]]$interactive)
  expect_error(rv(), "at least one")
  expect_error(rv(1, interactive = NA), "TRUE/FALSE")
  expect_error(rv_check("a", 42), "text")
})
test_that("save accepts raw objects and protects files", {
  d <- tempfile(); dir.create(d); on.exit(unlink(d, recursive = TRUE), add = TRUE)
  f <- file.path(d, "report.html")
  rv_save(head(mtcars), f)
  expect_gt(file.info(f)$size, 0)
  expect_error(rv_save(head(mtcars), f), "exists")
})
test_that("normalizing tabs twice retains content", {
  n <- rview_content(rv_tabs(A = rv_text("one"), B = rv_text("two")))
  expect_identical(rview_content(n), n)
})
test_that("sort metadata is independent of formatted decimals", {
  h <- as.character(rview_render(rv_table(data.frame(x = c(1.25, NA_real_))),
    rview_config(numbers = list(decimal_mark = ","))))
  expect_match(h, 'data-sort-value="1.25"', fixed = TRUE)
  expect_match(h, 'data-sort-missing="true"', fixed = TRUE)
})
test_that("grouped headers expose physical indices with row names", {
  x <- data.frame(a = 1:2, b = 3:4, row.names = c("one", "two"))
  h <- as.character(rview_render(rv_table(x, header_groups = list(list(label = "G", columns = c("a", "b"))))))
  expect_match(h, 'data-column-index="0"', fixed = TRUE)
  expect_match(h, 'data-column-index="2"', fixed = TRUE)
})
test_that("limited searches disclose scope", {
  h <- as.character(rview_render(rv_table(data.frame(x = 1:5)), rview_config(tables = list(max_rows = 2L))))
  expect_match(h, "Search covers 2 loaded rows of 5", fixed = TRUE)
})
test_that("author identity is opt-in and profile is bilingual", {
  expect_identical(rview_author("en")$name, "Amirali Satvati")
  expect_match(rview_author("en")$biography, "Ferdowsi", fixed = TRUE)
  expect_match(rview_author("fa")$biography, "فردوسی", fixed = TRUE)
  expect_length(rview_author_links(), 3)
  expect_null(rv(1)$author)
})
test_that("claim text is escaped and status is restricted", {
  h <- as.character(rview_render(rv_claim("<script>bad</script>", "evidence")))
  expect_match(h, "&lt;script&gt;", fixed = TRUE)
  expect_error(rv_claim("claim", "evidence", status = "invalid"))
})
test_that("checklist and threshold input is validated", {
  expect_s3_class(rv_check("one", "two"), "rview_node")
  expect_error(rview_assumption_gate(c("one", "two"), TRUE))
  expect_equal(rv_threshold(c(1, 2), cutoff = 1)$insight_data$threshold, 1)
  expect_error(rv_threshold(c(1, NA), cutoff = 1))
  expect_error(rview_threshold_lab(1:3, threshold = 5, min = 0, max = 4))
})
test_that("missing map contains aggregates, not raw values", {
  n <- rv_missing(data.frame(a = c(NA, 1), b = c("PRIVATE", "")))
  expect_equal(n$insight_data$missing, c(1, 0))
  expect_equal(n$insight_data$percent, c(50, 0))
  expect_false(grepl("PRIVATE", as.character(rview_render(n)), fixed = TRUE))
  expect_equal(nrow(rv_missing(data.frame())$insight_data), 0)
  expect_true(is.na(rv_missing(data.frame(a = numeric()))$insight_data$percent))
})
test_that("revision metrics match by name and interval bounds are checked", {
  d <- rv_diff(c(a = 1, b = 2), c(b = 3, c = 4))$insight_data
  expect_identical(d$status, c("removed", "changed", "added"))
  expect_true(rv_interval(1, 0, 2)$insight_data$crosses_reference)
  expect_false(rv_interval(2, 1, 3)$insight_data$crosses_reference)
  expect_error(rv_interval(5, 0, 2))
})
test_that("provenance uses a fingerprint without publishing file contents", {
  f <- tempfile(); writeLines("PRIVATE_CONTENT", f); on.exit(unlink(f), add = TRUE)
  n <- rv_source("source", "step", files = f)
  expect_identical(n$insight_data$md5, unname(tools::md5sum(f)))
  h <- as.character(rview_render(n))
  expect_false(grepl("PRIVATE_CONTENT", h, fixed = TRUE))
  expect_false(grepl(dirname(f), h, fixed = TRUE))
})
test_that("decision, tradeoff and omission wrappers preserve validation", {
  expect_s3_class(rv_decision("go", "reason", "after new data", "wait"), "rview_node")
  expect_error(rv_decision("go", "reason", "", "wait"))
  s <- rbind(A = c(speed = 90, cost = 40), B = c(speed = 60, cost = 85))
  expect_s3_class(rv_rank(s, c(0, 0)), "rview_node")
  expect_error(rv_rank(unname(s)))
  expect_error(rv_rank(s * 2))
  x <- data.frame(id = 1, secret = "HIDDEN", row.names = "SECRET_ROW")
  n <- rv_public(x, hide = "secret")
  expect_identical(names(n$data), "id")
  h <- as.character(rview_render(n))
  expect_false(grepl("HIDDEN", h, fixed = TRUE))
  expect_false(grepl("SECRET_ROW", h, fixed = TRUE))
})
test_that("extension assets are installed and copied on export", {
  d <- tempfile(); dir.create(d); on.exit(unlink(d, recursive = TRUE), add = TRUE)
  rv_save(rv(rv_threshold(1:5, 2)), file.path(d, "report.html"))
  expect_true(length(list.files(d, "insight.js", recursive = TRUE)) > 0)
  expect_true(length(list.files(d, "insight.css", recursive = TRUE)) > 0)
})
test_that("all public exports have installed help aliases", {
  rd <- tools::Rd_db("RView", lib.loc = .libPaths())
  aliases <- unlist(lapply(rd, function(doc) unlist(lapply(doc, function(part)
    if (identical(attr(part, "Rd_tag"), "\\alias")) paste(unlist(part), collapse = "") else NULL))))
  expect_true(all(getNamespaceExports("RView") %in% aliases))
})

test_that("duplicate columns fail instead of silently repeating data", {
  x <- data.frame(a = 1:2, b = 3:4); names(x) <- c("same", "same")
  expect_error(rview_table(x), "unique")
})
test_that("row name header cannot shadow an existing Persian column", {
  x <- data.frame(value = 1:2, row.names = c("one", "two")); names(x) <- "ردیف"
  cols <- RView:::.rv_prepare(rview_table(x), rview_config())$columns
  expect_identical(names(cols), c("ردیف_", "ردیف"))
})
test_that("infinity uses valid JavaScript numeric sort tokens", {
  h <- as.character(rview_render(rv_table(data.frame(x = c(-Inf, 1, Inf)))))
  expect_match(h, 'data-sort-value="Infinity"', fixed = TRUE)
  expect_match(h, 'data-sort-value="-Infinity"', fixed = TRUE)
})

test_that("summary() of numbers and dates can be shown (regression)", {
  for (x in list(summary(mtcars$mpg), summary(as.Date("2024-01-01") + 0:5))) {
    r <- rv(Stats = x, lang = "en")
    h <- as.character(RView:::.rv_html(r))
    expect_match(h, "Median", fixed = TRUE)
  }
  n <- rview_content(summary(c(1.5, 2.5, 10)))
  expect_identical(n$type, "table")
  expect_equal(n$data$Value[n$data$Statistic == "Max."], 10)
})
