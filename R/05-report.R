.rv_new <- function(title, subtitle, author, theme, direction, lang, config, date) {
  .rv_choose(theme, rview_themes(), "theme"); c <- .rv_resolve(config); author <- .rv_scalar(author, "author", TRUE)
  if (is.null(c$footer$author)) c$footer$author <- author
  structure(list(title = .rv_scalar(title, "title"), subtitle = .rv_scalar(subtitle, "subtitle", TRUE), author = author, theme = theme, direction = match.arg(direction, c("auto", "rtl", "ltr")), lang = .rv_scalar(lang, "lang"), config = c, sections = list(), created = .rv_check_date(date), schema_version = 3L), class = "rview")
}
rview <- function(x, title = "R Output", subtitle = NULL, author = NULL, theme = "light", direction = "auto", lang = "fa", section_title = NULL, config = list(), date = Sys.Date()) {
  r <- .rv_new(title, subtitle, author, theme, direction, lang, config, date)
  if (is.null(section_title)) section_title <- if (inherits(x, "rview_node") && x$type == "section") x$title else if (grepl("^fa([_-]|$)", tolower(lang))) "\u0628\u062e\u0634 1" else "Section 1"
  rview_add(r, x, section_title)
}
rview_add <- function(report, x, title = NULL) {
  if (!inherits(report, "rview")) stop("Expected an rview report.", call. = FALSE)
  if (inherits(x, "rview_node") && x$type == "section") node <- rview_content(x, report$config) else {
    if (is.null(title)) title <- if (grepl("^fa([_-]|$)", tolower(report$lang))) paste("\u0628\u062e\u0634", length(report$sections) + 1L) else paste("Section", length(report$sections) + 1L)
    node <- .rv_node("section", title = .rv_scalar(title, "title"), id = NULL, children = list(rview_content(x, report$config)))
  }
  report$sections[[length(report$sections) + 1L]] <- node; .rv_index(report); report
}
rview_report <- function(..., title = "R Report", subtitle = NULL, author = NULL, theme = "light", direction = "auto", lang = "fa", config = list(), date = Sys.Date()) {
  xs <- list(...); if (!length(xs)) stop("Supply at least one object.", call. = FALSE)
  r <- .rv_new(title, subtitle, author, theme, direction, lang, config, date); nms <- names(xs)
  for (i in seq_along(xs)) r <- rview_add(r, xs[[i]], if (!is.null(nms) && !is.na(nms[i]) && nzchar(nms[i])) nms[i] else if (grepl("^fa([_-]|$)", tolower(lang))) paste("\u0628\u062e\u0634", i) else paste("Section", i))
  r
}
print.rview <- function(x, ...) { htmltools::html_print(.rv_html(x)); invisible(x) }
.rv_index <- function(report, check_refs = FALSE) {
  ids <- character(); entries <- list(); refs <- character(); has_math <- FALSE
  counts <- c(figure = 0L, table = 0L, equation = 0L)
  walk <- function(node, path, depth) {
    kind <- node$type; id <- NULL
    if (kind == "section") {
      if (depth > 4L) stop("Maximum five section levels.", call. = FALSE)
      id <- if (is.null(node$id)) paste0("section-", paste(path, collapse = "-")) else node$id
      entries[[length(entries) + 1L]] <<- list(id = id, type = "section", number = paste(path, collapse = "."), title = node$title, depth = depth + 1L)
    } else if (kind %in% c("image", "table", "math", "native") && (!is.null(node$id) || !is.null(node$caption))) {
      cat <- switch(kind, image = "figure", native = "figure", table = "table", math = "equation")
      counts[cat] <<- counts[cat] + 1L; id <- if (is.null(node$id)) paste0("rv-", cat, "-", counts[cat]) else node$id
      entries[[length(entries) + 1L]] <<- list(id = id, type = cat, number = as.character(counts[cat]), title = node$caption, depth = 0L)
    }
    if (!is.null(id)) {
      if (id %in% ids) stop("Duplicate id: ", id, call. = FALSE)
      ids <<- c(ids, id); node$id <- id
    }
    if (kind == "ref") refs <<- c(refs, node$target)
    if (kind == "math") has_math <<- TRUE
    if (!is.null(node$children)) {
      i <- 0L
      node$children <- lapply(node$children, function(child) {
        if (child$type == "section") { i <<- i + 1L; walk(child, c(path, i), if (kind == "section") depth + 1L else depth) } else walk(child, path, if (kind == "section") depth + 1L else depth)
      })
    }
    if (identical(kind, "tabs")) {
      node$tabs <- lapply(seq_along(node$tabs), function(j) {
        tab <- node$tabs[[j]]
        tab$children <- lapply(tab$children, function(child) walk(child, c(path, j), depth))
        tab
      })
    }
    node
  }
  nodes <- lapply(seq_along(report$sections), function(i) walk(report$sections[[i]], i, 0L))
  if (check_refs && any(!refs %in% ids)) stop("Unknown reference(s): ", paste(setdiff(refs, ids), collapse = ", "), call. = FALSE)
  list(nodes = nodes, entries = entries, has_math = has_math, lang = if (is.null(report$lang)) "fa" else report$lang)
}
.rv_alt <- function(alt, lang, kind = "plot") {
  if (!is.null(alt)) return(alt)
  fa <- grepl("^(fa|ar|he|ur)([-_]|$)", tolower(lang))
  switch(kind, plot = if (fa) "\u0646\u0645\u0648\u062f\u0627\u0631 \u062e\u0631\u0648\u062c\u06cc R" else "R output plot",
    logo = if (fa) "\u0644\u0648\u06af\u0648\u06cc \u0633\u0627\u0632\u0645\u0627\u0646" else "Organization logo",
    avatar = if (fa) "\u062a\u0635\u0648\u06cc\u0631 \u0646\u0648\u06cc\u0633\u0646\u062f\u0647" else "Author photo")
}
.rv_entry <- function(index, id) {
  es <- Filter(function(e) identical(e$id, id), index$entries)
  if (length(es)) es[[1L]] else NULL
}
.rv_label <- function(e) if (is.null(e)) "" else paste(switch(e$type, section = "\u0628\u062e\u0634", figure = "\u0634\u06a9\u0644", table = "\u062c\u062f\u0648\u0644", equation = "\u0645\u0639\u0627\u062f\u0644\u0647"), e$number)
.rv_caption <- function(node, index) {
  e <- if (!is.null(node$id)) .rv_entry(index, node$id) else NULL
  if (is.null(e)) node$caption else paste0(.rv_label(e), if (!is.null(node$caption)) paste0(" \u2014 ", node$caption) else "")
}
.rv_prepare <- function(node, cfg) {
  df <- node$data; total <- nrow(df); idx <- seq_len(min(total, cfg$tables$max_rows))
  cols <- lapply(seq_along(df), function(j) {
    role <- if (!is.null(node$roles) && names(df)[j] %in% names(node$roles)) node$roles[[names(df)[j]]] else "text"
    vapply(idx, function(i) .rv_cell(if (is.list(df[[j]])) df[[j]][[i]] else df[[j]][i], cfg, role), character(1))
  }); names(cols) <- names(df)
  rn <- rownames(df)
  if (cfg$tables$show_rownames && !is.null(rn) && !identical(rn, as.character(seq_len(total)))) {
    row_label <- "\u0631\u062f\u06cc\u0641"
    while (row_label %in% names(cols)) row_label <- paste0(row_label, "_")
    cols <- c(stats::setNames(list(rn[idx]), row_label), cols)
  }
  list(columns = cols, total = total, shown = length(idx))
}
