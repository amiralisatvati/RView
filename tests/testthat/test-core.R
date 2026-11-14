test_that("configuration, role formatting and raw values are separate", {
  expect_error(rview_config(tables = list(max_rows = 1.5)), "Invalid")
  expect_error(rview_config(colors = list(primary = "red")), "#RRGGBB")
  old <- getOption("RView")
  r <- rview(1:5, config = list(tables = list(max_rows = 2)))
  expect_identical(getOption("RView"), old)
  x <- data.frame(p = c(1e-8, .2, NA_real_), n = 1:3)
  node <- rview_table(x, roles = c(p = "pvalue", n = "count"))
  expect_identical(node$data, x)
  expect_identical(RView:::.rv_prepare(node, rview_config())$columns$p, c("<0.001", "0.200", "NA"))
  expect_match(as.character(RView:::.rv_html(r)), "نمایش 2 ردیف از مجموع 5 ردیف", fixed = TRUE)
})
test_that("sections, reference targets, escaping and metadata are retained", {
  r <- rview(rview_section("A", rview_section("B", rview_text("<script>bad</script>"))))
  e <- RView:::.rv_index(r, TRUE)$entries
  expect_identical(vapply(e, `[[`, character(1), "number"), c("1", "1.1"))
  expect_match(as.character(RView:::.rv_html(r)), "&lt;script&gt;", fixed = TRUE)
  expect_error(rview_report(rview_section("A", id = "same"), rview_section("B", id = "same")), "Duplicate")
  expect_error(RView:::.rv_html(rview(rview_ref("missing"))), "Unknown")
  expect_equal(rview_content(as.Date("2024-03-20"))$type, "table")
  test <- rview_content(t.test(1:10, mu = 3)); labels <- vapply(test$rows, `[[`, character(1), "label")
  expect_true("null.value" %in% labels)
  model <- lm(mpg ~ wt + hp, mtcars); node <- rview_content(model)
  expect_equal(node$children[[2]]$data$Estimate, unname(coef(model)))
  labels <- vapply(node$children[[3]]$rows, `[[`, character(1), "label")
  expect_true(all(c("Numerator df", "Denominator df") %in% labels))
  expect_equal(rview_content(glm(am ~ wt, mtcars, family = binomial()))$type, "code")
})
test_that("boxes, links and math have dedicated content", {
  expect_length(rview_box_types(), 15)
  expect_error(rview_link("bad", "javascript:alert(1)"), "Allowed")
  box <- rview_box(rview_text("text"), type = "custom", color = "#123456", icon = "X")
  expect_match(as.character(rview_render(box)), "--rv-box-color:#123456", fixed = TRUE)
  r <- rview(rview_math("\\frac{1}{n}", id = "eq-one")); idx <- RView:::.rv_index(r, TRUE)
  expect_true(idx$has_math)
  expect_match(as.character(RView:::.rv_html(r)), "\\frac{1}{n}", fixed = TRUE)
})


test_that("advanced table presentation options are validated and rendered", {
  x <- data.frame(a = 1:12, b = letters[1:12], c = LETTERS[1:12])
  node <- rview_table(
    x, caption = "Grouped table", style = "academic", interactive = TRUE,
    page_size = 4, align = c(a = "right"), widths = c(b = "25%"),
    header_groups = list(
      list(label = "Numeric", columns = "a"),
      list(label = "Labels", columns = c("b", "c"))
    )
  )
  expect_identical(node$style, "academic")
  expect_true(node$interactive)
  expect_equal(node$page_size, 4L)
  report <- rview(node, theme = "ocean", lang = "en")
  html <- as.character(RView:::.rv_html(report))
  expect_match(html, "rv-table-academic", fixed = TRUE)
  expect_match(html, "rv-table-interactive", fixed = TRUE)
  expect_match(html, "Grouped table", fixed = TRUE)
  expect_match(html, "Numeric", fixed = TRUE)
  expect_match(html, "rv-page-next", fixed = TRUE)
  expect_match(html, "rv-sortable", fixed = TRUE)
  expect_match(html, 'class="rview rv-ocean', fixed = TRUE)
  fragment <- as.character(rview_render(node))
  expect_match(fragment, "rv-table-search", fixed = TRUE)
  expect_match(fragment, "addEventListener", fixed = TRUE)
  expect_error(rview_table(x, style = "unknown"), "arg")
  expect_error(rview_table(x, page_size = 0), "page_size")
  expect_error(rview_table(x, align = c(unknown = "right")), "align")
  expect_error(rview_table(x, widths = c(a = "auto")), "widths")
  expect_error(rview_table(x, header_groups = list(list(label = "Only", columns = "a"))), "cover every column")
  expect_error(rview_table(x, header_groups = list(
    list(label = "Bad", columns = c("a", "c")),
    list(label = "Other", columns = "b")
  )), "adjacent")
})

test_that("new design presets are registered", {
  expect_true(all(c("editorial", "ocean", "rose") %in% rview_themes()))
  for (theme in c("editorial", "ocean", "rose")) {
    html <- as.character(RView:::.rv_html(rview(head(mtcars), theme = theme)))
    expect_match(html, paste0("rv-", theme), fixed = TRUE)
  }
})


test_that("Base R graphics are captured as recorded plots and NULL is rejected clearly", {
  expect_error(rview_plot(), "Supply a plot object")
  expect_error(rview_plot(NULL), "Base R graphics functions")

  plot_file <- tempfile(fileext = ".png")
  grDevices::png(plot_file, width = 600, height = 400)
  device <- grDevices::dev.cur()
  grDevices::dev.control("enable")
  on.exit({
    devices <- grDevices::dev.list()
    if (!is.null(devices) && device %in% devices) grDevices::dev.off(which = device)
    unlink(plot_file)
  }, add = TRUE)

  graphics::plot(1:5, (1:5)^2, main = "Recorded Base R plot")
  recorded <- grDevices::recordPlot()
  grDevices::dev.off(which = device)

  node <- rview_plot(recorded)
  expect_s3_class(node, "rview_node")
  report <- rview_report("Base R plot" = node)
  expect_identical(report$sections[[1]]$children[[1]]$type, "image")

  malformed <- RView:::.rv_node(
    "plot_source", plot = NULL, width = NULL, height = NULL, dpi = NULL,
    alt = "bad plot", caption = NULL, id = NULL
  )
  expect_error(rview_content(malformed), "Base R graphics functions")
})

test_that("rview_render honors global rview_options()", {
  old <- getOption("RView"); on.exit(options(RView = old), add = TRUE)
  rview_options(digits = 2)
  out <- as.character(rview_render(data.frame(x = pi)))
  expect_match(out, "3.1<", fixed = TRUE)
  expect_false(grepl("3.142", out, fixed = TRUE))
})

test_that("interactive tables without id have an accessible search box", {
  r <- rview(rview_table(head(mtcars), interactive = TRUE), lang = "en")
  h <- as.character(.rv_html(r))
  expect_match(h, "rv-table-search", fixed = TRUE)
  expect_false(grepl('for="NULL"', h, fixed = TRUE))
  expect_match(h, "aria-label", fixed = TRUE)
})
