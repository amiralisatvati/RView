.rv_html_table <- function(node, cfg, index) {
  x <- .rv_prepare(node, cfg); t <- htmltools::tags; cap <- .rv_caption(node, index)
  if (!length(x$columns)) return(t$p(class = "rv-muted", "\u0633\u062a\u0648\u0646\u06cc \u0628\u0631\u0627\u06cc \u0646\u0645\u0627\u06cc\u0634 \u0648\u062c\u0648\u062f \u0646\u062f\u0627\u0631\u062f."))
  classes <- c("rv-table", paste0("rv-table-", node$style), if (node$striped) "rv-striped", if (node$hover) "rv-hover")
  table_id <- node$id
  search_id <- if (is.null(table_id)) NULL else paste0(table_id, "-search")
  col_heading <- function(n, ...) t$th(n, scope = "col", class = "rv-table-heading",
    `data-column-index` = match(n, names(x$columns)) - 1L, ...)
  header <- if (is.null(node$header_groups)) {
    t$thead(t$tr(lapply(names(x$columns), function(n) col_heading(n))))
  } else {
    grouped_names <- unlist(lapply(node$header_groups, `[[`, "columns"), use.names = FALSE)
    extra_names <- setdiff(names(x$columns), grouped_names)
    extra_headers <- lapply(extra_names, function(n) col_heading(n, rowspan = 2))
    group_headers <- lapply(node$header_groups, function(g) t$th(g$label, scope = "colgroup", colspan = length(g$columns), class = "rv-table-group-heading"))
    group_row <- t$tr(c(extra_headers, group_headers))
    column_row <- t$tr(lapply(grouped_names, function(n) col_heading(n)))
    t$thead(group_row, column_row)
  }
  body <- t$tbody(lapply(seq_len(x$shown), function(i) t$tr(lapply(names(x$columns), function(n) {
    style <- c(if (!is.null(node$align) && n %in% names(node$align)) paste0("text-align:", node$align[[n]]) else NULL,
      if (!is.null(node$widths) && n %in% names(node$widths)) paste0("width:", node$widths[[n]]) else NULL)
    v <- if (n %in% names(node$data)) node$data[[n]][i] else NULL
    num <- !is.null(v) && (is.numeric(v) || inherits(v, c("Date", "POSIXt", "difftime"))) && !is.complex(v)
    missing <- num && (length(v) != 1L || is.na(v))
    raw <- if (num && !missing) {
      nv <- as.numeric(v)
      if (is.infinite(nv)) { if (nv > 0) "Infinity" else "-Infinity" } else as.character(nv)
    } else x$columns[[n]][[i]]
    t$td(x$columns[[n]][[i]], `data-sort-value` = raw, `data-sort-type` = if (num) "number" else "text",
      `data-sort-missing` = if (missing) "true" else "false",
      style = if (length(style)) paste(style, collapse = ";") else NULL)
  }))))
  controls <- if (node$interactive) t$div(class = "rv-table-controls",
    if (!is.null(search_id)) t$label(class = "rv-table-search-label", `for` = search_id, "\u062c\u0633\u062a\u200c\u0648\u062c\u0648"),
    t$input(id = search_id, class = "rv-table-search", type = "search", placeholder = "\u062c\u0633\u062a\u200c\u0648\u062c\u0648 \u062f\u0631 \u062c\u062f\u0648\u0644\u2026", `aria-label` = "\u062c\u0633\u062a\u200c\u0648\u062c\u0648", autocomplete = "off"),
    t$span(class = "rv-table-status", role = "status", `aria-live` = "polite")) else NULL
  pager <- if (node$interactive) t$div(class = "rv-table-pager",
    t$button(type = "button", class = "rv-page-prev", disabled = "disabled", "\u0642\u0628\u0644\u06cc"),
    t$span(class = "rv-page-label", "\u0635\u0641\u062d\u0647 \u06f1"),
    t$button(type = "button", class = "rv-page-next", "\u0628\u0639\u062f\u06cc")) else NULL
  htmltools::tagList(t$div(id = table_id, class = paste("rv-table-wrap", if (node$interactive) "rv-table-interactive"),
    `data-page-size` = node$page_size, tabindex = "0", role = "region", `aria-label` = if (is.null(cap)) "\u062c\u062f\u0648\u0644 \u06af\u0632\u0627\u0631\u0634" else cap,
    controls,
    if (node$interactive && x$shown < x$total) t$p(class = "rv-muted rv-search-scope",
      sprintf("Search covers %s loaded rows of %s total. / \u062c\u0633\u062a\u200c\u0648\u062c\u0648 \u0641\u0642\u0637 \u062f\u0631 \u0631\u062f\u06cc\u0641\u200c\u0647\u0627\u06cc \u0628\u0627\u0631\u06af\u0630\u0627\u0631\u06cc\u200c\u0634\u062f\u0647", x$shown, x$total)),
    t$table(class = paste(classes, collapse = " "), if (!is.null(cap)) t$caption(cap), header, body), pager),
    if (cfg$tables$show_total) t$p(class = "rv-muted rv-table-total", sprintf("\u0646\u0645\u0627\u06cc\u0634 %s \u0631\u062f\u06cc\u0641 \u0627\u0632 \u0645\u062c\u0645\u0648\u0639 %s \u0631\u062f\u06cc\u0641.", x$shown, x$total)),
    lapply(node$notes, function(s) t$p(class = "rv-muted rv-table-note", s)))
}

.rv_render <- function(node, cfg, index) {
  t <- htmltools::tags; recur <- function(x) .rv_render(x, cfg, index)
  switch(node$type,
    section = {
      e <- .rv_entry(index, node$id); title <- if (cfg$document$number_sections) paste(e$number, node$title) else node$title
      heading <- t[[paste0("h", min(e$depth + 1L, 6L))]](title)
      t$section(id = node$id, class = if (e$depth == 1L) "rv-section" else "rv-subsection", heading, lapply(node$children, recur))
    },
    group = htmltools::tagList(lapply(node$children, recur)),
    paragraphs = htmltools::tagList(lapply(node$text, function(s) t$p(s))),
    link = t$p(t$a(href = node$href, target = if (node$new_tab) "_blank" else NULL, rel = if (node$new_tab) "noopener noreferrer" else NULL, node$label)),
    ref = { e <- .rv_entry(index, node$target); if (is.null(e)) stop("Unknown reference.", call. = FALSE); t$p(t$a(href = paste0("#", node$target), if (is.null(node$label)) .rv_label(e) else node$label)) },
    box = {
      style <- paste0("--rv-box-color:", node$color, ";", if (!is.null(node$background)) paste0("--rv-box-bg:", node$background, ";"))
      label <- t$span(class = "rv-box-title", if (nzchar(node$icon)) t$span(class = "rv-box-icon", `aria-hidden` = "true", node$icon), node$title)
      if (node$collapsible) t$details(class = "rv-box", style = style, open = if (node$open) "open" else NULL, t$summary(label), t$div(class = "rv-box-body", lapply(node$children, recur))) else t$aside(class = "rv-box", style = style, t$div(class = "rv-box-heading", label), t$div(class = "rv-box-body", lapply(node$children, recur)))
    },
    math = {
      if (!cfg$math$enabled) stop("Math is disabled.", call. = FALSE)
      s <- if (node$display) paste0("\\[", node$latex, "\\]") else paste0("\\(", node$latex, "\\)")
      t$div(id = node$id, class = "rv-math", dir = "ltr", t$div(s), if (!is.null(node$id) || !is.null(node$caption)) t$p(class = "rv-muted", dir = "auto", .rv_caption(node, index)))
    },
    code = t$div(class = "rv-code-card", t$div(class = "rv-code-toolbar", t$span(class = "rv-code-language", node$language), if (!is.null(node$title)) t$span(class = "rv-code-title", node$title), if (isTRUE(node$copy)) t$button(type = "button", class = "rv-copy-button", `data-copy` = node$text, `aria-label` = "Copy code", "\u06a9\u067e\u06cc \u06a9\u062f")), t$pre(class = "rv-code", dir = "ltr", t$code(node$text))),
    tabs = {
      tab_ids <- paste0(node$id, "-", seq_along(node$tabs))
      t$div(class = "rv-tabs", `data-selected` = node$selected,
        t$div(class = "rv-tab-list", role = "tablist", lapply(seq_along(node$tabs), function(i) t$button(type = "button", class = if (i == node$selected) "rv-tab-button is-active" else "rv-tab-button", id = paste0(tab_ids[i], "-button"), role = "tab", `aria-selected` = if (i == node$selected) "true" else "false", `aria-controls` = paste0(tab_ids[i], "-panel"), tabindex = if (i == node$selected) "0" else "-1", node$tabs[[i]]$label))),
        lapply(seq_along(node$tabs), function(i) t$section(class = "rv-tab-panel", id = paste0(tab_ids[i], "-panel"), role = "tabpanel", `aria-labelledby` = paste0(tab_ids[i], "-button"), hidden = if (i != node$selected) "hidden" else NULL, lapply(node$tabs[[i]]$children, recur))))
    },
    table = .rv_html_table(node, cfg, index),
    keyvalue = {
      labels <- vapply(node$rows, `[[`, character(1), "label"); vals <- vapply(node$rows, function(r) .rv_cell(r$value, cfg, r$role), character(1))
      .rv_html_table(rview_table(data.frame("\u0648\u06cc\u0698\u06af\u06cc" = labels, "\u0645\u0642\u062f\u0627\u0631" = unname(vals)), caption = node$caption), cfg, index)
    },
    stats = t$div(class = "rv-stats", lapply(seq_along(node$values), function(i) t$div(class = "rv-stat", t$div(class = "rv-muted", names(node$values)[i]), t$div(class = "rv-stat-value", .rv_cell(node$values[[i]], cfg, node$roles[i]))))),
    image = t$figure(id = node$id, class = "rv-figure", t$img(src = base64enc::dataURI(data = node$bytes, mime = "image/png"), alt = .rv_alt(node$alt, index$lang)), if (!is.null(node$id) || !is.null(node$caption)) t$figcaption(.rv_caption(node, index))),
    grid = htmltools::tagList(if (!is.null(node$title)) t$h3(node$title), t$div(class = "rv-grid", style = paste0("--rv-grid-cols:", node$columns, ";"), lapply(node$children, recur))),
    native = {
      t$div(id = node$id, class = "rv-native", `aria-label` = if (is.null(node$alt)) NULL else node$alt, node$html, if (!is.null(node$caption)) t$p(class = "rv-muted", .rv_caption(node, index)))
    }, stop("Unknown node: ", node$type, call. = FALSE))
}
rview_render <- function(x, config = list(), ...) {
  cfg <- .rv_resolve(config); node <- rview_content(x, cfg, ...)
  index <- .rv_index(list(sections = list(.rv_node("section", title = "Preview", id = NULL, children = list(node)))), TRUE)
  rendered <- .rv_render(index$nodes[[1]]$children[[1]], cfg, index)
  if (.rv_has_interactive_tables(list(node))) htmltools::tagList(rendered, .rv_table_script()) else rendered
}
.rv_toc <- function(entries, cfg) {
  t <- htmltools::tags; es <- Filter(function(e) e$type == "section" && e$depth <= cfg$document$toc_depth, entries)
  build <- function(depth = 0L, prefix = "") {
    selected <- Filter(function(e) {
      p <- strsplit(e$number, ".", fixed = TRUE)[[1]]; parent <- if (length(p) == 1L) "" else paste(utils::head(p, -1L), collapse = ".")
      e$depth == depth + 1L && parent == prefix
    }, es)
    if (!length(selected)) return(NULL)
    t$ol(lapply(selected, function(e) t$li(t$a(href = paste0("#", e$id), if (cfg$document$number_sections) paste(e$number, e$title) else e$title), build(e$depth, e$number))))
  }; build()
}
.rv_css <- function() {
  path <- system.file("css", "rview.css", package = "RView")
  if (!nzchar(path)) path <- file.path("inst", "css", "rview.css")
  if (!file.exists(path)) stop("RView CSS not found.", call. = FALSE)
  paste(readLines(path, encoding = "UTF-8", warn = FALSE), collapse = "\n")
}
.rv_math_head <- function(cfg) {
  t <- htmltools::tags
  setup <- t$script(htmltools::HTML("window.MathJax={tex:{inlineMath:[['\\\\(','\\\\)']],displayMath:[['\\\\[','\\\\]']],processEscapes:true},svg:{fontCache:'local'}};"))
  if (grepl("^https://", cfg$math$script)) htmltools::tagList(setup, t$script(src = cfg$math$script, defer = "defer")) else {
    path <- normalizePath(cfg$math$script, winslash = "/", mustWork = TRUE)
    htmltools::attachDependencies(setup, htmltools::htmlDependency("rview-mathjax", "3.2.2", src = c(file = dirname(path)), script = basename(path), all_files = TRUE))
  }
}
.rv_footer <- function(report) {
  f <- report$config$footer; t <- htmltools::tags
  t$footer(class = "rv-footer", if (!is.null(f$author)) t$p(class = "rv-author", paste0(if (!is.null(f$author_label)) paste0(f$author_label, ": ") else "", f$author)),
    if (!is.null(f$website)) t$p(t$a(href = f$website, if (is.null(f$link_label)) f$website else f$link_label)),
    if (!is.null(f$email)) t$p(t$a(href = paste0("mailto:", f$email), f$email)),
    if (!is.null(f$phone)) t$p(t$a(href = paste0("tel:", gsub("[^+0-9]", "", f$phone)), f$phone)), if (!is.null(f$note)) t$p(f$note), t$p(class = "rv-muted", "\u0633\u0627\u062e\u062a\u0647\u200c\u0634\u062f\u0647 \u0628\u0627 RView"))
}
.rv_has_interactive_tables <- function(nodes) {
  any(vapply(nodes, function(node) {
    if (identical(node$type, "table") && isTRUE(node$interactive)) return(TRUE)
    if (!is.null(node$children) && .rv_has_interactive_tables(node$children)) return(TRUE)
    if (!is.null(node$tabs) && any(vapply(node$tabs, function(tab) .rv_has_interactive_tables(tab$children), logical(1)))) return(TRUE)
    FALSE
  }, logical(1)))
}
.rv_table_script <- function() {
  path <- system.file("js", "tables.js", package = "RView")
  if (!nzchar(path)) path <- file.path("inst", "js", "tables.js")
  if (!file.exists(path)) stop("Table script missing.", call. = FALSE)
  htmltools::tags$script(htmltools::HTML(paste(readLines(path, encoding = "UTF-8", warn = FALSE), collapse = "\n")))
}
.rv_html <- function(report) {
  if (!inherits(report, "rview") || !identical(report$schema_version, 3L)) stop("Recreate report objects with the current RView version.", call. = FALSE)
  cfg <- report$config; index <- .rv_index(report, TRUE); t <- htmltools::tags
  custom <- unlist(lapply(names(cfg$colors), function(n) if (!is.null(cfg$colors[[n]])) paste0("--rv-", n, ":", cfg$colors[[n]], ";") else NULL))
  css <- paste(.rv_css(), paste0("body.rview{", paste(custom, collapse = ""), "}"), .rv_font_css(cfg), sep = "\n")
  toc <- if (cfg$document$toc) .rv_toc(index$entries, cfg) else NULL
  objects <- function(kind, title) {
    es <- Filter(function(e) e$type == kind, index$entries)
    if (!length(es)) return(NULL)
    t$nav(class = "rv-object-list", `aria-label` = title, t$h2(title), t$ul(lapply(es, function(e) t$li(t$a(href = paste0("#", e$id), paste0(.rv_label(e), if (!is.null(e$title)) paste0(" \u2014 ", e$title) else ""))))))
  }
  js <- if (cfg$header$motion == "animated") t$script(htmltools::HTML("document.querySelectorAll('.rv-motion-toggle').forEach(function(b){b.addEventListener('click',function(){var h=b.closest('.rv-hero');var p=h.classList.toggle('rv-motion-paused');b.setAttribute('aria-pressed',String(p));b.textContent=p?'\u0627\u062f\u0627\u0645\u0647 \u062d\u0631\u06a9\u062a':'\u062a\u0648\u0642\u0641 \u062d\u0631\u06a9\u062a';});});")) else NULL

  interactive_js <- t$script(htmltools::HTML("(function(){function copyText(text){if(navigator.clipboard&&window.isSecureContext)return navigator.clipboard.writeText(text);var x=document.createElement('textarea');x.value=text;x.style.position='fixed';x.style.opacity='0';document.body.appendChild(x);x.select();var ok=document.execCommand('copy');x.remove();return ok?Promise.resolve():Promise.reject();}document.querySelectorAll('.rv-copy-button').forEach(function(b){b.addEventListener('click',function(){var old=b.textContent;copyText(b.getAttribute('data-copy')||'').then(function(){b.textContent='\u06a9\u067e\u06cc \u0634\u062f \u2713';b.classList.add('is-copied');setTimeout(function(){b.textContent=old;b.classList.remove('is-copied');},1600);}).catch(function(){b.textContent='\u06a9\u067e\u06cc \u0646\u0634\u062f';});});});document.querySelectorAll('.rv-tabs').forEach(function(w){var buttons=Array.from(w.querySelectorAll('[role=tab]')).filter(function(x){return x.closest('.rv-tabs')===w;}),panels=Array.from(w.querySelectorAll('[role=tabpanel]')).filter(function(x){return x.closest('.rv-tabs')===w;});function activate(i){buttons.forEach(function(b,j){var on=i===j;b.classList.toggle('is-active',on);b.setAttribute('aria-selected',String(on));b.tabIndex=on?0:-1;panels[j].hidden=!on;});}buttons.forEach(function(b,i){b.addEventListener('click',function(){activate(i);});b.addEventListener('keydown',function(e){if(e.key==='ArrowLeft'||e.key==='ArrowRight'){e.preventDefault();var n=(i+(e.key==='ArrowRight'?1:-1)+buttons.length)%buttons.length;activate(n);buttons[n].focus();}});});});var top=document.querySelector('.rv-back-to-top');if(top){window.addEventListener('scroll',function(){top.hidden=window.scrollY<500;},{passive:true});top.addEventListener('click',function(){window.scrollTo({top:0,behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'auto':'smooth'});});}})();"))

  # htmltools::save_html() creates the outer <!doctype html>, <html>, <head>
  # and <body> elements itself. Returning tags$html() here would nest a second
  # complete document inside that wrapper and can break browser parsing.
  # Keep head and body as sibling fragments; save_html() moves the head content
  # into the document head while retaining the body attributes and content.
  htmltools::tagList(
    t$head(
      t$meta(charset = "utf-8"),
      t$meta(name = "viewport", content = "width=device-width, initial-scale=1"),
      t$title(report$title),
      t$style(htmltools::HTML(css)),
      if (index$has_math) .rv_math_head(cfg)
    ),
    t$body(
      dir = .rv_direction(report$direction, report$lang),
      class = paste("rview", paste0("rv-", report$theme), paste0("rv-", cfg$document$density), paste0("rv-layout-", cfg$header$layout)),
      t$a(class = "rv-skip", href = "#rv-main", "\u0631\u0641\u062a\u0646 \u0628\u0647 \u0645\u062d\u062a\u0648\u0627\u06cc \u06af\u0632\u0627\u0631\u0634"),
      .rv_header_html(report),
      t$div(
        class = paste("rv-layout", if (is.null(toc)) "rv-single" else ""),
        if (!is.null(toc)) t$nav(class = "rv-toc", `aria-label` = "\u0641\u0647\u0631\u0633\u062a \u06af\u0632\u0627\u0631\u0634", t$strong("\u0641\u0647\u0631\u0633\u062a"), toc),
        t$main(
          id = "rv-main", tabindex = "-1",
          if (cfg$document$list_figures) objects("figure", "\u0641\u0647\u0631\u0633\u062a \u0634\u06a9\u0644\u200c\u0647\u0627"),
          if (cfg$document$list_tables) objects("table", "\u0641\u0647\u0631\u0633\u062a \u062c\u062f\u0648\u0644\u200c\u0647\u0627"),
          lapply(index$nodes, .rv_render, cfg = cfg, index = index)
        )
      ),
      .rv_footer(report),
      t$button(type = "button", class = "rv-back-to-top", hidden = "hidden", `aria-label` = "Back to top", "\u2191"),
      if (.rv_has_interactive_tables(index$nodes)) .rv_table_script(),
      js, interactive_js
    )
  )
}
