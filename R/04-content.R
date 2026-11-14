rview_content <- function(x, config = rview_options(), ...) UseMethod("rview_content")
rview_content.rview_node <- function(x, config = rview_options(), ...) {
  if (x$type %in% c("section", "box", "grid") && !is.null(x$items)) {
    x$children <- lapply(x$items, rview_content, config = config); x$items <- NULL
  } else if (x$type == "tabs" && any(vapply(x$tabs, function(tab) !is.null(tab$items), logical(1)))) {
    x$tabs <- lapply(x$tabs, function(tab) { tab$children <- lapply(tab$items, rview_content, config = config); tab$items <- NULL; tab })
  } else if (x$type == "plot_source") {
    .rv_validate_plot_input(x$plot)
    opts <- config$plots
    for (n in c("width", "height", "dpi")) if (!is.null(x[[n]])) opts[[n]] <- x[[n]]
    if (inherits(x$plot, "htmlwidget")) return(.rv_node("native", html = x$plot, label = "htmlwidget", alt = x$alt, caption = x$caption, id = x$id))
    return(.rv_image(x$plot, opts, x$alt, x$caption, x$id))
  }
  x
}
rview_content.data.frame <- function(x, config = rview_options(), ...) rview_table(x)
rview_content.matrix <- function(x, config = rview_options(), ...) rview_table(x)
rview_content.table <- function(x, config = rview_options(), ...) rview_table(as.data.frame(x))
rview_content.summaryDefault <- function(x, config = rview_options(), ...) {
  plain <- !inherits(x, c("Date", "POSIXct", "difftime"))
  vals <- if (plain && is.numeric(unclass(x))) as.numeric(unclass(x)) else trimws(format(x))
  d <- data.frame(Statistic = names(x), Value = vals, stringsAsFactors = FALSE)
  rview_table(d, roles = if (is.numeric(vals)) c(Value = "estimate") else NULL)
}
.rv_kv <- function(values, roles = rep("text", length(values)), caption = NULL) .rv_node("keyvalue", rows = lapply(seq_along(values), function(i) list(label = names(values)[i], value = values[[i]], role = roles[i])), caption = caption)
rview_content.default <- function(x, config = rview_options(), ...) {
  if (is.null(x)) return(rview_text("\u0645\u0642\u062f\u0627\u0631\u06cc \u0628\u0631\u0627\u06cc \u0646\u0645\u0627\u06cc\u0634 \u0648\u062c\u0648\u062f \u0646\u062f\u0627\u0631\u062f."))
  if (is.numeric(x) && !is.object(x) && is.null(dim(x))) {
    z <- x[is.finite(x)]
    vals <- list("\u062a\u0639\u062f\u0627\u062f \u06a9\u0644" = length(x), "\u0645\u0642\u0627\u062f\u06cc\u0631 \u0645\u062a\u0646\u0627\u0647\u06cc" = length(z), "\u0645\u0642\u0627\u062f\u06cc\u0631 \u06af\u0645\u0634\u062f\u0647" = sum(is.na(x)), "\u0645\u0642\u0627\u062f\u06cc\u0631 \u0646\u0627\u0645\u062a\u0646\u0627\u0647\u06cc" = sum(is.infinite(x)))
    roles <- rep("count", 4)
    if (length(z)) {
      vals <- c(vals, list("\u0645\u06cc\u0627\u0646\u06af\u06cc\u0646" = mean(z), "\u0627\u0646\u062d\u0631\u0627\u0641 \u0645\u0639\u06cc\u0627\u0631" = if (length(z) > 1) stats::sd(z) else NA_real_, "\u0645\u06cc\u0627\u0646\u0647" = stats::median(z), "\u06a9\u0645\u06cc\u0646\u0647" = min(z), "\u0628\u06cc\u0634\u06cc\u0646\u0647" = max(z)))
      roles <- c(roles, rep("estimate", 5))
    }
    df <- if (is.null(names(x))) data.frame("\u0645\u0642\u062f\u0627\u0631" = x) else data.frame("\u0646\u0627\u0645" = names(x), "\u0645\u0642\u062f\u0627\u0631" = unname(x))
    return(.rv_node("group", children = list(.rv_node("stats", values = vals, roles = roles), rview_text("\u062e\u0644\u0627\u0635\u0647\u0654 \u062a\u0648\u0635\u06cc\u0641\u06cc \u0641\u0642\u0637 \u0628\u0631 \u0645\u0642\u0627\u062f\u06cc\u0631 \u0645\u062a\u0646\u0627\u0647\u06cc \u0645\u062d\u0627\u0633\u0628\u0647 \u0634\u062f\u0647 \u0627\u0633\u062a."), rview_table(df))))
  }
  if (is.atomic(x) && is.null(dim(x)) && (!is.object(x) || inherits(x, c("Date", "POSIXct", "factor", "difftime")))) return(rview_table(if (is.null(names(x))) data.frame("\u0645\u0642\u062f\u0627\u0631" = x) else data.frame("\u0646\u0627\u0645" = names(x), "\u0645\u0642\u062f\u0627\u0631" = unname(x))))
  .rv_node("code", text = .rv_plain(x), language = "text")
}
rview_content.htest <- function(x, config = rview_options(), ...) {
  vals <- x[c("method", "data.name", "statistic", "parameter", "p.value", "estimate", "null.value", "alternative", "conf.int")]
  vals <- vals[!vapply(vals, is.null, logical(1))]; roles <- ifelse(names(vals) == "p.value", "pvalue", "text")
  if ("conf.int" %in% names(vals) && !is.null(attr(vals$conf.int, "conf.level"))) names(vals)[names(vals) == "conf.int"] <- paste0("conf.int (level=", attr(vals$conf.int, "conf.level"), ")")
  .rv_kv(vals, roles, "\u0646\u062a\u06cc\u062c\u0647\u0654 \u0622\u0632\u0645\u0648\u0646 \u0622\u0645\u0627\u0631\u06cc")
}
rview_content.lm <- function(x, config = rview_options(), ...) {
  if (!inherits(x, "summary.lm") && !identical(class(x), "lm")) return(rview_content.default(x, config))
  sm <- if (inherits(x, "summary.lm")) x else summary(x)
  co <- as.data.frame(sm$coefficients, check.names = FALSE); co <- data.frame("\u0645\u062a\u063a\u06cc\u0631" = rownames(co), co, check.names = FALSE); rownames(co) <- NULL
  roles <- stats::setNames(rep("estimate", ncol(co)), names(co)); roles[1] <- "text"
  if ("Pr(>|t|)" %in% names(co)) roles["Pr(>|t|)"] <- "pvalue"
  fit <- list("\u062a\u0639\u062f\u0627\u062f \u0645\u0634\u0627\u0647\u062f\u0627\u062a" = sum(sm$df[1:2]), `Residual df` = sm$df[2], `R-squared` = sm$r.squared, `Adjusted R-squared` = sm$adj.r.squared, `Residual standard error` = sm$sigma)
  fr <- c("count", "count", "estimate", "estimate", "estimate")
  if (!is.null(sm$fstatistic)) {
    fit <- c(fit, list(`F statistic` = unname(sm$fstatistic[1]), `Numerator df` = unname(sm$fstatistic[2]), `Denominator df` = unname(sm$fstatistic[3]))); fr <- c(fr, "estimate", "count", "count")
  }
  children <- list(rview_text(paste("\u0641\u0631\u0645\u0648\u0644:", paste(deparse(stats::formula(sm$terms)), collapse = " "))), rview_table(co, roles, "\u0636\u0631\u0627\u06cc\u0628 \u0645\u062f\u0644"), .rv_kv(fit, fr, "\u0634\u0627\u062e\u0635\u200c\u0647\u0627\u06cc \u0628\u0631\u0627\u0632\u0634"))
  if (any(sm$aliased, na.rm = TRUE)) children <- c(children, list(rview_content(rview_note("\u0645\u062f\u0644 \u062f\u0627\u0631\u0627\u06cc \u0636\u0631\u06cc\u0628 \u063a\u06cc\u0631\u0642\u0627\u0628\u0644\u200c\u0628\u0631\u0622\u0648\u0631\u062f \u0627\u0633\u062a\u061b \u0647\u0645\u0647\u0654 \u0636\u0631\u0627\u06cc\u0628 \u062f\u0631 \u062c\u062f\u0648\u0644 \u062f\u06cc\u062f\u0647 \u0646\u0645\u06cc\u200c\u0634\u0648\u0646\u062f.", "warning"), config)))
  .rv_node("group", children = children)
}
rview_content.summary.lm <- rview_content.lm
rview_content.ggplot <- function(x, config = rview_options(), ...) .rv_image(x, config$plots)
`rview_content.ggplot2::ggplot` <- rview_content.ggplot
rview_content.recordedplot <- rview_content.ggplot
rview_content.histogram <- rview_content.ggplot
rview_content.htmlwidget <- function(x, config = rview_options(), ...) .rv_node("native", html = x, label = "htmlwidget", alt = NULL, caption = NULL, id = NULL)
rview_content.gt_tbl <- function(x, config = rview_options(), ...) {
  if (!requireNamespace("gt", quietly = TRUE)) stop("Install gt.", call. = FALSE)
  .rv_node("native", html = htmltools::as.tags(x), label = "gt", alt = NULL, caption = NULL, id = NULL)
}
rview_content.gtsummary <- function(x, config = rview_options(), ...) {
  if (!requireNamespace("gtsummary", quietly = TRUE)) stop("Install gtsummary.", call. = FALSE)
  rview_content(gtsummary::as_gt(x), config)
}
.rv_image <- function(x, opts, alt = NULL, caption = NULL, id = NULL) {
  .rv_validate_plot_input(x)
  file <- tempfile(fileext = ".png"); device <- NULL; ok <- FALSE
  on.exit({
    devices <- grDevices::dev.list()
    if (!is.null(device) && !is.null(devices) && device %in% devices) grDevices::dev.off(which = device)
    unlink(file)
  }, add = TRUE)
  if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_png(file, width = opts$width, height = opts$height, units = "in", res = opts$dpi, background = opts$background) else grDevices::png(file, width = opts$width, height = opts$height, units = "in", res = opts$dpi, bg = opts$background)
  device <- grDevices::dev.cur()
  if (inherits(x, c("ggplot", "ggplot2::ggplot"))) print(x) else if (inherits(x, "recordedplot")) grDevices::replayPlot(x) else graphics::plot(x)
  grDevices::dev.off(which = device); device <- NULL
  if (!file.exists(file) || !isTRUE(file.info(file)$size > 0)) stop("Plot image not created. For a recorded plot made on a png()/pdf() device, call grDevices::dev.control(\"enable\") before drawing, then grDevices::recordPlot().", call. = FALSE)
  .rv_node("image", bytes = readBin(file, "raw", n = file.info(file)$size), alt = alt, caption = caption, id = id)
}
theme_rview <- function(base_size = 12, base_family = "Vazirmatn", primary = "#0f766e") {
  .rv_color(primary)
  if (!requireNamespace("ggplot2", quietly = TRUE) || utils::packageVersion("ggplot2") < "3.4.0") stop("Install ggplot2 >= 3.4.0.", call. = FALSE)
  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) + ggplot2::theme(plot.title.position = "plot", plot.title = ggplot2::element_text(face = "bold", colour = primary, hjust = 1), plot.subtitle = ggplot2::element_text(colour = "#64748b", hjust = 1), plot.caption = ggplot2::element_text(colour = "#64748b", hjust = 1), panel.grid.minor = ggplot2::element_blank(), panel.grid.major = ggplot2::element_line(colour = "#e2e8f0", linewidth = .35), legend.position = "bottom", plot.background = ggplot2::element_rect(fill = "white", colour = NA))
}
