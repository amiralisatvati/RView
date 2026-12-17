#' Build a MIC assay report
#'
#' Compose a client-facing RView HTML report from a MIC assay analysis.
#' The report combines an inhibition plot, statistical comparisons,
#' provisional MIC90 screening, optional sub-MIC and control-QC tables,
#' and narrative interpretation.
#'
#' @param plot A ggplot, recorded plot, histogram, or supported plot object.
#' @param statistics A data frame of group-comparison results.
#' @param mic90 A data frame of provisional MIC90 screening results.
#' @param summary_text Character paragraphs for the executive summary.
#' @param method_text Character paragraphs describing methods.
#' @param quality_text Character paragraphs describing limitations or QC flags.
#' @param sub_mic Optional data frame of sub-MIC summaries.
#' @param control_qc Optional data frame auditing measured control wells.
#' @param statistics_roles,sub_mic_roles,control_qc_roles Optional named vectors of RView table roles.
#' @param title,author,lang,theme,config Standard RView report settings.
#' @param plot_width,plot_height,plot_dpi Plot rendering dimensions.
#' @param plot_caption Optional plot caption.
#' @param interactive Whether report tables should be interactive.
#' @param page_size Number of rows per interactive table page.
#' @return An object of class rview, ready for rv_save().
#' @export
rview_mic_assay <- function(
  plot,
  statistics,
  mic90,
  summary_text,
  method_text,
  quality_text,
  sub_mic = NULL,
  control_qc = NULL,
  statistics_roles = NULL,
  sub_mic_roles = NULL,
  control_qc_roles = NULL,
  title = "MIC assay report",
  author = NULL,
  lang = "fa",
  theme = "light",
  config = list(),
  plot_width = 11,
  plot_height = 6.5,
  plot_dpi = 220,
  plot_caption = NULL,
  interactive = FALSE,
  page_size = 10L
) {
  .rv_validate_plot_input(plot)

  check_frame <- function(x, name, optional = FALSE) {
    if (optional && is.null(x)) return(invisible(NULL))
    if (!is.data.frame(x) || !ncol(x) ||
        anyNA(names(x)) || any(!nzchar(names(x))) || anyDuplicated(names(x))) {
      stop(name, " must be a data frame with unique, non-empty column names.", call. = FALSE)
    }
    invisible(x)
  }
  check_text <- function(x, name) {
    if (!is.character(x) || !length(x) || anyNA(x)) {
      stop(name, " must be a non-empty character vector without NA.", call. = FALSE)
    }
    invisible(x)
  }
  check_roles <- function(x, data, name) {
    if (is.null(x)) return(invisible(NULL))
    if (!is.character(x) || is.null(names(x)) || anyNA(x) ||
        anyNA(names(x)) || any(!nzchar(names(x))) || anyDuplicated(names(x)) ||
        any(!names(x) %in% names(data)) ||
        any(!x %in% c("text", "estimate", "count", "percent", "pvalue"))) {
      stop(name, " must be a named RView column-role vector.", call. = FALSE)
    }
    invisible(x)
  }

  check_frame(statistics, "statistics")
  check_frame(mic90, "mic90")
  check_frame(sub_mic, "sub_mic", optional = TRUE)
  check_frame(control_qc, "control_qc", optional = TRUE)
  check_text(summary_text, "summary_text")
  check_text(method_text, "method_text")
  check_text(quality_text, "quality_text")
  if (!is.null(plot_caption)) .rv_scalar(plot_caption, "plot_caption")
  lang <- .rv_scalar(lang, "lang")
  check_roles(statistics_roles, statistics, "statistics_roles")
  if (!is.null(sub_mic)) check_roles(sub_mic_roles, sub_mic, "sub_mic_roles")
  if (!is.null(control_qc)) check_roles(control_qc_roles, control_qc, "control_qc_roles")
  .rv_flag(interactive, "interactive")
  .rv_num(page_size, "page_size", 1, 500, TRUE)
  .rv_num(plot_width, "plot_width", .1, 100)
  .rv_num(plot_height, "plot_height", .1, 100)
  .rv_num(plot_dpi, "plot_dpi", 36, 1200, TRUE)

  fa <- grepl("^(fa|ar|he|ur)([-_]|$)", tolower(lang))
  labels <- if (fa) {
    list(summary = "خلاصه اجرایی", plot = "نمودار مهار رشد",
         statistics = "نتایج آزمون آماری", controls = "ممیزی کنترل‌های آزمایش",
         mic = "غربالگری MIC90", sub = "غلظت‌های زیر MIC",
         methods = "روش محاسبه", quality = "محدودیت‌ها و کنترل کیفیت")
  } else {
    list(summary = "Executive summary", plot = "Growth inhibition plot",
         statistics = "Statistical results", controls = "Control quality audit",
         mic = "MIC90 screening", sub = "Sub-MIC concentrations",
         methods = "Methods", quality = "Limitations and quality control")
  }

  items <- list()
  items[[labels$summary]] <- rv_box(
    rv_text(summary_text), type = "result",
    title = if (fa) "خلاصه نتایج" else "Key findings"
  )
  items[[labels$plot]] <- rview_plot(
    plot, width = plot_width, height = plot_height, dpi = plot_dpi,
    alt = if (fa) "نمودار درصد مهار رشد در آزمون MIC" else "MIC assay growth-inhibition plot",
    caption = plot_caption
  )
  items[[labels$statistics]] <- rview_table(
    statistics, roles = statistics_roles,
    caption = labels$statistics, style = "academic",
    interactive = interactive, page_size = page_size
  )
  if (!is.null(control_qc)) {
    items[[labels$controls]] <- rview_table(
      control_qc, roles = control_qc_roles,
      caption = labels$controls, style = "academic", interactive = FALSE
    )
  }
  items[[labels$mic]] <- rview_table(
    mic90, caption = labels$mic, style = "academic", interactive = FALSE
  )
  if (!is.null(sub_mic)) {
    items[[labels$sub]] <- rview_table(
      sub_mic, roles = sub_mic_roles,
      caption = labels$sub, style = "academic",
      interactive = interactive, page_size = page_size
    )
  }
  items[[labels$methods]] <- rv_text(method_text)
  items[[labels$quality]] <- rv_box(
    rv_text(quality_text), type = "warning",
    title = if (fa) "موارد نیازمند بررسی" else "Items requiring review"
  )

  do.call(rv, c(items, list(
    title = title, author = author, lang = lang, theme = theme,
    config = config, interactive = interactive
  )))
}
