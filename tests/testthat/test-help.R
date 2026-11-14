test_that("rv_lang validates, reports and sets the help language", {
  old <- getOption("RView.lang"); on.exit(options(RView.lang = old), add = TRUE)
  expect_message(rv_lang("fa"), "RView")
  expect_identical(rv_lang(), "fa")
  suppressMessages(rv_lang("English"))
  expect_identical(rv_lang(), "en")
  expect_error(rv_lang("de"), "fa")
  expect_error(rv_lang(c("fa", "en")), "fa")
  expect_error(rv_lang(NA_character_), "fa")
})

test_that("every export has a help topic and every argument is documented", {
  db <- RView:::.rv_help_db
  ex <- getNamespaceExports("RView")
  expect_setequal(setdiff(names(db$topics), c("print.rview", "RView-package")), ex)
  for (n in ex) {
    for (a in names(formals(get(n, asNamespace("RView"))))) {
      for (l in c("en", "fa")) expect_true(nzchar(RView:::.rv_arg_text(n, a, l)), info = paste(n, a, l))
    }
    expect_true(nzchar(db$topics[[n]]$title[["en"]]) && nzchar(db$topics[[n]]$title[["fa"]]), info = n)
  }
})

test_that("Rd pages follow the chosen language", {
  old <- getOption("RView.lang"); on.exit(options(RView.lang = old), add = TRUE)
  options(RView.lang = "en"); en <- RView:::.rd_part("rv", "desc")
  options(RView.lang = "fa"); fa <- RView:::.rd_part("rv", "desc")
  expect_false(grepl("[\u0600-\u06FF]", en))
  expect_true(grepl("[\u0600-\u06FF]", fa))
  expect_match(fa, "rtl", fixed = TRUE)
  expect_match(RView:::.rd_arg("rv", "lang"), "\\\\code\\{")
  expect_match(RView:::.rd_part("rv", "value"), "rview")
})

test_that("all Rd pages render in both languages", {
  skip_on_cran()
  old <- getOption("RView.lang"); on.exit(options(RView.lang = old), add = TRUE)
  db <- tryCatch(
    tools::Rd_db("RView", lib.loc = .libPaths()),
    error = function(e) NULL
  )
  skip_if(is.null(db) || !length(db), "Installed Rd database not available")
  for (l in c("en", "fa")) {
    options(RView.lang = l)
    for (n in names(db)) {
      out <- utils::capture.output(tools::Rd2txt(db[[n]], options = list(underline_titles = FALSE)))
      expect_gt(length(out), 5L, label = paste(n, l))
    }
  }
})

test_that("Rd escaping is safe", {
  expect_identical(RView:::.rv_rd_text("50% of {x} \\ y"), "50\\% of \\{x\\} \\\\ y")
  expect_identical(RView:::.rv_rd_text("use `rv()` now"), "use \\code{rv()} now")
})

test_that("rv_help writes a bilingual guide and rejects bad topics", {
  p <- rv_help(lang = "fa", open = FALSE)
  expect_true(file.exists(p))
  h <- paste(readLines(p, encoding = "UTF-8", warn = FALSE), collapse = "\n")
  expect_match(h, "data-lang=\"fa\"", fixed = TRUE)
  expect_match(h, "dir=\"rtl\"", fixed = TRUE)
  expect_match(h, "data-set=\"en\"", fixed = TRUE)
  expect_equal(lengths(regmatches(h, gregexpr("class=\"card\"", h)))[[1]], length(RView:::.rv_help_db$topics) - 2L)
  expect_match(h, "<pre><code>library(RView)", fixed = TRUE)
  p2 <- rv_help("rv_table()", lang = "en", open = FALSE)
  expect_match(paste(readLines(p2, warn = FALSE), collapse = "\n"), "data-topic=\"rv_table\"", fixed = TRUE)
  expect_error(rv_help("rv_tabel", open = FALSE), "Did you mean")
  expect_error(rv_help("zzz", open = FALSE), "No help topic")
  expect_error(rv_help(lang = "xx", open = FALSE), "fa")
})

test_that("default titles and alt texts follow the report language", {
  expect_identical(rv(Data = 1, lang = "en")$title, "Report")
  expect_true(grepl("[\u0600-\u06FF]", rv(Data = 1, lang = "fa")$title))
  expect_identical(rv(Data = 1, title = "Mine")$title, "Mine")
  expect_identical(RView:::.rv_alt(NULL, "en"), "R output plot")
  expect_identical(RView:::.rv_alt("x", "en"), "x")
  expect_null(rview_plot(hist(mtcars$mpg, plot = FALSE))$alt)
  for (f in c("rv", "rv_builder", "rv_check", "rview_header", "rview_claim", "rview_plot")) {
    d <- vapply(formals(get(f, asNamespace("RView"))), function(z) paste(deparse(z), collapse = ""), "")
    expect_false(any(grepl("[^\\x01-\\x7F]", d, perl = TRUE)), info = f)
  }
})
