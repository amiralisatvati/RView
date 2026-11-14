test_that("branding has static and animated modes and date output", {
  expect_equal(rview_date(as.Date("2024-03-20"), "gregorian", "latin"), "2024-03-20")
  r <- rview(head(mtcars), author = "Author", config = rview_config(header = rview_header(motion = "animated", author_label = "A & B")), date = as.Date("2024-03-20"))
  html <- as.character(RView:::.rv_html(r))
  expect_match(html, "A &amp; B", fixed = TRUE)
  expect_match(html, "addEventListener", fixed = TRUE)
  expect_match(html, "2024-03-20", fixed = TRUE)
  expect_match(html, "نویسنده: Author", fixed = TRUE)
  expect_true(grepl("rv-motion-animated", as.character(RView:::.rv_html(r)), fixed = TRUE))
  expect_error(rview_config(header = list(logo = "not-a-file.png")), "not found")
})
test_that("ICU Persian dates agree with Nowruz examples", {
  skip_if_not_installed("stringi")
  expect_identical(rview_date(as.Date("2024-03-20"), "persian", "latin"), "1403/01/01")
  expect_identical(rview_date(as.Date("2025-03-21"), "persian", "latin"), "1404/01/01")
})
test_that("HTML save writes one complete document and preserves RTL metadata", {
  f <- tempfile(fileext = ".html"); on.exit(unlink(f), add = TRUE)
  r <- rview(data.frame(x = "سلام"), author = "Author", lang = "fa", direction = "rtl")
  rview_save(r, f)
  txt <- paste(readLines(f, encoding = "UTF-8", warn = FALSE), collapse = "\n")
  expect_match(txt, "سلام", fixed = TRUE)

  count_tag <- function(pattern) {
    hits <- gregexpr(pattern, txt, perl = TRUE, ignore.case = TRUE)[[1L]]
    if (length(hits) == 1L && hits[[1L]] == -1L) 0L else length(hits)
  }
  expect_equal(count_tag("<html\\b"), 1L)
  expect_equal(count_tag("<head\\b"), 1L)
  expect_equal(count_tag("<body\\b"), 1L)
  expect_match(txt, '<html lang="fa">', fixed = TRUE)
  expect_match(txt, '<body dir="rtl"', fixed = TRUE)
  expect_match(txt, "class=\"rview rv-light", fixed = TRUE)

  expect_error(rview_save(r, f), "exists")
  rview_save(r, f, overwrite = TRUE)
  expect_gt(file.info(f)$size, 0)
})
test_that("dependency assets are copied for native HTML widgets", {
  d <- tempfile(); dir.create(d); on.exit(unlink(d, recursive = TRUE), add = TRUE)
  src <- file.path(d, "src"); dir.create(src); writeLines(".x{color:red}", file.path(src, "x.css"))
  tags <- htmltools::attachDependencies(htmltools::tags$p("native"), htmltools::htmlDependency("rvtest", "1.0", src = c(file = src), stylesheet = "x.css"))
  node <- RView:::.rv_node("native", html = tags, label = "test", id = NULL, caption = NULL, alt = NULL)
  r <- rview(node); file <- file.path(d, "report.html")
  rview_save(r, file, self_contained = FALSE)
  expect_match(paste(readLines(file, warn = FALSE), collapse = "\n"), "x.css", fixed = TRUE)
  expect_true(length(list.files(d, "x.css", recursive = TRUE)) >= 2)
})




test_that("HTML code blocks expose safe copy controls and tabs render panels", {
  links <- list(
    rview_profile_link("GitHub", "https://github.com/amiralisatvati", "github"),
    rview_profile_link("LinkedIn", "https://www.linkedin.com/in/amirali-satvati/", "linkedin"),
    rview_profile_link("Website", "https://amiralisatvati.github.io", "website")
  )
  cfg <- rview_config(header = rview_header(links = links))
  tabs <- rview_tabs(
    First = rview_code("x <- 1", language = "r", copy = TRUE),
    Second = rview_text("Second panel")
  )
  report <- rview(tabs, title = "Interactive report", config = cfg, lang = "en")
  html <- as.character(RView:::.rv_html(report))
  expect_match(html, "rv-copy-button", fixed = TRUE)
  expect_match(html, "data-copy=\"x &lt;- 1\"", fixed = TRUE)
  expect_match(html, "rv-tab-list", fixed = TRUE)
  expect_match(html, "role=\"tabpanel\"", fixed = TRUE)
  expect_match(html, "navigator.clipboard", fixed = TRUE)
  expect_match(html, "rv-back-to-top", fixed = TRUE)
  expect_match(html, "<svg", fixed = TRUE)
  expect_match(html, "github.com/amiralisatvati", fixed = TRUE)
})

test_that("tabs validate labels and selected panel", {
  expect_error(rview_tabs(rview_text("a")), "at least two")
  expect_error(rview_tabs(rview_text("a"), rview_text("b")), "label per tab")
  expect_error(rview_tabs(A = rview_text("a"), B = rview_text("b"), selected = 3), "selected")
})
