.rv_node <- function(type, ...) structure(list(type = type, ...), class = "rview_node")
rview_section <- function(title, ..., id = NULL) .rv_node("section", title = .rv_scalar(title, "title"), id = .rv_id(id, TRUE), items = list(...))
rview_text <- function(text) {
  if (!is.character(text) || anyNA(text)) stop("text must be character.", call. = FALSE)
  .rv_node("paragraphs", text = text)
}
rview_link <- function(label, href, new_tab = FALSE) .rv_node("link", label = .rv_scalar(label, "label"), href = .rv_url(href), new_tab = .rv_flag(new_tab, "new_tab"))
rview_box_types <- function() c("info", "success", "warning", "danger", "tip", "note", "definition", "example", "theorem", "proof", "question", "summary", "result", "quote", "custom")
.rv_presets <- function() list(info = c("\u0627\u0637\u0644\u0627\u0639\u0627\u062a", "#2563eb", "i"), success = c("\u0645\u0648\u0641\u0642\u06cc\u062a", "#15803d", "\u2713"), warning = c("\u0647\u0634\u062f\u0627\u0631", "#b45309", "!"), danger = c("\u062a\u0648\u062c\u0647 \u062c\u062f\u06cc", "#b91c1c", "!"), tip = c("\u0646\u06a9\u062a\u0647", "#0f766e", "+"), note = c("\u06cc\u0627\u062f\u062f\u0627\u0634\u062a", "#475569", "i"), definition = c("\u062a\u0639\u0631\u06cc\u0641", "#7c3aed", "D"), example = c("\u0645\u062b\u0627\u0644", "#0369a1", "E"), theorem = c("\u0642\u0636\u06cc\u0647", "#6d28d9", "T"), proof = c("\u0627\u062b\u0628\u0627\u062a", "#334155", "\u220e"), question = c("\u067e\u0631\u0633\u0634", "#a21caf", "?"), summary = c("\u062e\u0644\u0627\u0635\u0647", "#0e7490", "\u03a3"), result = c("\u0646\u062a\u06cc\u062c\u0647", "#047857", "="), quote = c("\u0646\u0642\u0644\u200c\u0642\u0648\u0644", "#64748b", "\u201c"), custom = c("\u0628\u0627\u06a9\u0633 \u0622\u0632\u0627\u062f", "#0f766e", "\u2605"))
rview_box <- function(..., title = NULL, type = "info", color = NULL, icon = NULL, background = NULL, collapsible = FALSE, open = TRUE) {
  type <- match.arg(type, rview_box_types()); p <- .rv_presets()[[type]]
  if (is.null(title)) title <- p[1]
  if (is.null(color)) color <- p[2]
  if (is.null(icon)) icon <- p[3]
  if (!is.character(icon) || length(icon) != 1L || is.na(icon)) stop("icon must be a text scalar.", call. = FALSE)
  .rv_node("box", title = .rv_scalar(title, "title"), kind = type, color = .rv_color(color), icon = icon,
    background = .rv_color(background, TRUE), collapsible = .rv_flag(collapsible, "collapsible"), open = .rv_flag(open, "open"), items = list(...))
}
rview_note <- function(text, type = "info") rview_box(rview_text(text), type = match.arg(type, c("info", "warning")))
rview_math <- function(latex, display = TRUE, id = NULL, caption = NULL) .rv_node("math", latex = .rv_scalar(latex, "latex"), display = .rv_flag(display, "display"), id = .rv_id(id, TRUE), caption = .rv_scalar(caption, "caption", TRUE))
rview_ref <- function(id, label = NULL) .rv_node("ref", target = .rv_id(id), label = .rv_scalar(label, "label", TRUE))
rview_code <- function(code, language = "r", copy = TRUE, title = NULL) .rv_node("code", text = .rv_scalar(code, "code"), language = .rv_scalar(language, "language"), copy = .rv_flag(copy, "copy"), title = .rv_scalar(title, "title", TRUE))
rview_tabs <- function(..., labels = NULL, selected = 1L) {
  items <- list(...)
  if (length(items) < 2L) stop("Supply at least two tab contents.", call. = FALSE)
  if (is.null(labels)) labels <- names(items)
  if (!is.character(labels) || length(labels) != length(items) || anyNA(labels) || any(!nzchar(labels))) stop("Supply one non-empty label per tab, or name every tab.", call. = FALSE)
  .rv_num(selected, "selected", 1, length(items), TRUE)
  tabs <- lapply(seq_along(items), function(i) list(label = labels[[i]], items = list(items[[i]])))
  tab_id <- paste0("rv-tabs-", gsub("[^A-Za-z0-9_-]", "", basename(tempfile())))
  .rv_node("tabs", id = tab_id, tabs = tabs, selected = as.integer(selected))
}
rview_table <- function(x, roles = NULL, caption = NULL, notes = character(), id = NULL,
  style = c("default", "academic", "minimal", "striped", "compact", "bordered"),
  interactive = FALSE, page_size = 10L, striped = TRUE, hover = TRUE,
  align = NULL, widths = NULL, header_groups = NULL) {
  data <- as.data.frame(x, stringsAsFactors = FALSE, check.names = FALSE)
  if (anyNA(names(data)) || any(!nzchar(names(data))) || anyDuplicated(names(data)))
    stop("Table column names must be non-empty and unique.", call. = FALSE)
  if (!is.null(roles) && (!is.character(roles) || is.null(names(roles)) || anyNA(names(roles)) || any(!nzchar(names(roles))) || anyDuplicated(names(roles)) || anyDuplicated(names(data)) || any(!names(roles) %in% names(data)) || anyNA(roles) || any(!roles %in% c("text", "estimate", "count", "percent", "pvalue")))) stop("Invalid column roles.", call. = FALSE)
  if (!is.character(notes) || anyNA(notes)) stop("notes must be character.", call. = FALSE)
  style <- match.arg(style)
  .rv_flag(interactive, "interactive"); .rv_flag(striped, "striped"); .rv_flag(hover, "hover")
  .rv_num(page_size, "page_size", 1, 500, TRUE)
  if (!is.null(align)) {
    if (!is.character(align) || is.null(names(align)) || anyDuplicated(names(align)) || anyNA(align) || any(!names(align) %in% names(data)) || any(!align %in% c("left", "right", "center", "start", "end"))) stop("align must be a named vector of valid column alignments.", call. = FALSE)
  }
  if (!is.null(widths)) {
    if (!is.character(widths) || is.null(names(widths)) || anyDuplicated(names(widths)) || anyNA(widths) || any(!names(widths) %in% names(data)) || any(!grepl("^[0-9]+(\\.[0-9]+)?(px|%|rem|em)$", widths))) stop("widths must be named CSS widths (px, %, rem or em).", call. = FALSE)
  }
  if (!is.null(header_groups)) {
    if (anyDuplicated(names(data))) stop("Grouped headers require unique column names.", call. = FALSE)
    if (!is.list(header_groups) || !length(header_groups)) stop("header_groups must be a non-empty list.", call. = FALSE)
    valid_groups <- vapply(header_groups, function(g) is.list(g) && all(c("label", "columns") %in% names(g)) && is.character(g$label) && length(g$label) == 1L && !is.na(g$label) && is.character(g$columns) && length(g$columns) > 0L, logical(1))
    if (!all(valid_groups)) stop("Each header group needs a label and character columns.", call. = FALSE)
    grouped <- unlist(lapply(header_groups, `[[`, "columns"), use.names = FALSE)
    if (anyDuplicated(grouped) || !setequal(grouped, names(data))) stop("header_groups must cover every column exactly once.", call. = FALSE)
    # Validate each group's contiguity first so callers receive the most
    # specific error when a single group spans non-adjacent columns.
    for (g in header_groups) {
      gp <- match(g$columns, names(data))
      if (length(gp) > 1L && any(diff(gp) != 1L)) stop("Columns in each header group must be adjacent.", call. = FALSE)
    }
    positions <- match(grouped, names(data))
    if (is.unsorted(positions, strictly = TRUE)) stop("header_groups must follow the original column order.", call. = FALSE)
  }
  .rv_node("table", data = data, roles = roles, caption = .rv_scalar(caption, "caption", TRUE), notes = notes,
    id = .rv_id(id, TRUE), style = style, interactive = interactive, page_size = as.integer(page_size),
    striped = striped, hover = hover, align = align, widths = widths, header_groups = header_groups)
}
.rv_validate_plot_input <- function(x) {
  if (is.null(x)) {
    stop(
      "`plot` is NULL. Base R graphics functions such as graphics::plot() draw to a graphics device and return NULL. Draw the plot first, then capture it with grDevices::recordPlot(), for example: graphics::plot(x, y); p <- grDevices::recordPlot(); rview_plot(p).",
      call. = FALSE
    )
  }
  invisible(x)
}
rview_plot <- function(plot, width = NULL, height = NULL, dpi = NULL, alt = NULL, caption = NULL, id = NULL) {
  if (missing(plot)) stop("Supply a plot object to `plot`.", call. = FALSE)
  .rv_validate_plot_input(plot)
  for (n in c("width", "height", "dpi")) if (!is.null(get(n))) .rv_num(get(n), n, if (n == "dpi") 36 else .1, if (n == "dpi") 1200 else 100, n == "dpi")
  .rv_node("plot_source", plot = plot, width = width, height = height, dpi = dpi, alt = .rv_scalar(alt, "alt", TRUE), caption = .rv_scalar(caption, "caption", TRUE), id = .rv_id(id, TRUE))
}
rview_plot_grid <- function(..., columns = 2L, title = NULL) {
  .rv_num(columns, "columns", 1, 4, TRUE); items <- list(...)
  if (!length(items)) stop("Supply plots.", call. = FALSE)
  for (x in items) if (!(inherits(x, c("ggplot", "ggplot2::ggplot", "recordedplot", "histogram", "htmlwidget")) || (inherits(x, "rview_node") && x$type == "plot_source"))) stop("Plot grids accept plots or plot wrappers.", call. = FALSE)
  .rv_node("grid", columns = columns, title = .rv_scalar(title, "title", TRUE), items = items)
}
