test_that("MIC assay report builder composes report sections", {
  skip_if_not_installed("ggplot2")

  p <- ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) +
    ggplot2::geom_point()
  stats <- data.frame(
    Comparison = "Nano vs loaded",
    Mean_Nano = 42,
    Mean_Loaded = 71,
    P_adjusted = 0.032
  )
  mic <- data.frame(
    Bacteria = "Example",
    Group = "Loaded",
    MIC90_candidate = 500
  )
  controls <- data.frame(
    Control = c("positive", "negative"),
    OD = c(0.6, 0.1)
  )

  r <- rview_mic_assay(
    plot = p,
    statistics = stats,
    mic90 = mic,
    summary_text = "The loaded formulation had higher mean inhibition.",
    method_text = "Welch tests were adjusted with Holm correction.",
    quality_text = "Review all flagged blanks before final interpretation.",
    control_qc = controls,
    lang = "en"
  )

  expect_s3_class(r, "rview")
  html <- as.character(RView:::.rv_html(r))
  expect_match(html, "Executive summary", fixed = TRUE)
  expect_match(html, "Growth inhibition plot", fixed = TRUE)
  expect_match(html, "Control quality audit", fixed = TRUE)
  expect_match(html, "MIC90 screening", fixed = TRUE)
})

test_that("MIC assay report builder validates tables and roles", {
  skip_if_not_installed("ggplot2")
  p <- ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) +
    ggplot2::geom_point()
  stats <- data.frame(Comparison = "A vs B", P = 0.2)
  mic <- data.frame(Bacteria = "Example", Candidate = 500)

  args <- list(
    plot = p,
    statistics = stats,
    mic90 = mic,
    summary_text = "Summary.",
    method_text = "Methods.",
    quality_text = "Quality notes.",
    lang = "en"
  )

  expect_error(
    do.call(rview_mic_assay, c(args, list(statistics_roles = c(P = "invalid")))),
    "statistics_roles"
  )
  expect_error(
    do.call(rview_mic_assay, c(args, list(statistics = data.frame()))),
    "statistics"
  )
  expect_error(
    do.call(rview_mic_assay, c(args, list(summary_text = NA_character_))),
    "summary_text"
  )
})
