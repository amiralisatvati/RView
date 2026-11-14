# Bilingual help engine (English / Persian).
# All text lives in R/sysdata.rda (object `.rv_help_db`), built from
# data-raw/help.R. This file is pure ASCII on purpose.

.rv_help_langs <- c("fa", "en")

.rv_pick_lang <- function(lang) {
  if (!is.character(lang) || length(lang) != 1L || is.na(lang)) stop("lang must be \"fa\" or \"en\".", call. = FALSE)
  x <- tolower(trimws(lang))
  if (x %in% c("fa", "fas", "per", "persian", "farsi")) return("fa")
  if (x %in% c("en", "eng", "english")) return("en")
  stop("lang must be \"fa\" or \"en\".", call. = FALSE)
}

.rv_help_lang <- function() {
  opt <- getOption("RView.lang")
  if (is.character(opt) && length(opt) == 1L && !is.na(opt) && tolower(opt) %in% .rv_help_langs) return(tolower(opt))
  loc <- tryCatch(c(Sys.getenv("LANGUAGE"), Sys.getenv("LANG"), Sys.getlocale("LC_COLLATE")), error = function(e) "")
  if (any(grepl("^(fa|persian)", tolower(loc)))) "fa" else "en"
}

.rv_h <- function(x, lang) {
  if (is.null(x)) return("")
  out <- x[[lang]]
  if (is.null(out) || is.na(out)) "" else out
}

.rv_ui <- function(key, lang) .rv_h(.rv_help_db$ui[[key]], lang)

rv_lang <- function(lang = NULL) {
  if (is.null(lang)) return(.rv_help_lang())
  lang <- .rv_pick_lang(lang)
  old <- .rv_help_lang()
  options(RView.lang = lang)
  message(.rv_ui("lang_set", lang))
  invisible(old)
}

# ---- text converters --------------------------------------------------------

# Paragraphs are separated by a blank line; `code` is inline code.
.rv_paras <- function(x) {
  x <- trimws(x)
  if (!nzchar(x)) return(character())
  trimws(strsplit(x, "\n[ \t]*\n")[[1]])
}

.rv_html_text <- function(x) {
  p <- vapply(.rv_paras(x), function(s) {
    s <- htmltools::htmlEscape(gsub("\\s*\n\\s*", " ", s))
    paste0("<p>", gsub("`([^`]+)`", "<code>\\1</code>", s), "</p>")
  }, character(1), USE.NAMES = FALSE)
  htmltools::HTML(paste(p, collapse = "\n"))
}

.rv_html_inline <- function(x) {
  s <- htmltools::htmlEscape(gsub("\\s*\n\\s*", " ", trimws(x)))
  htmltools::HTML(gsub("`([^`]+)`", "<code>\\1</code>", s))
}

.rv_rd_escape <- function(x) {
  x <- gsub("\\", "\\\\", x, fixed = TRUE)
  x <- gsub("%", "\\%", x, fixed = TRUE)
  x <- gsub("{", "\\{", x, fixed = TRUE)
  gsub("}", "\\}", x, fixed = TRUE)
}

.rv_rd_text <- function(x) {
  p <- vapply(.rv_paras(x), function(s) {
    s <- .rv_rd_escape(gsub("\\s*\n\\s*", " ", s))
    gsub("`([^`]+)`", "\\\\code{\\1}", s)
  }, character(1), USE.NAMES = FALSE)
  paste(p, collapse = "\n\n")
}

# Persian text is shown right-to-left in HTML help; other formats ignore it.
.rv_rd_wrap <- function(x, lang) {
  if (!nzchar(x) || lang != "fa") return(enc2utf8(x))
  enc2utf8(paste0("\\if{html}{\\out{<div dir=\"rtl\" lang=\"fa\" style=\"text-align:right\">}}", x, "\\if{html}{\\out{</div>}}"))
}

# ---- lookups -----------------------------------------------------------------

.rv_topic <- function(topic) .rv_help_db$topics[[topic]]

.rv_arg_text <- function(topic, arg, lang) {
  t <- .rv_topic(topic)
  x <- if (!is.null(t$args[[arg]])) t$args[[arg]] else .rv_help_db$args[[arg]]
  .rv_h(x, lang)
}

.rv_value_text <- function(topic, lang) {
  t <- .rv_topic(topic); v <- t$value
  if (is.character(v) && length(v) == 1L && !is.null(.rv_help_db$values[[v]])) v <- .rv_help_db$values[[v]]
  .rv_h(v, lang)
}

# ---- Rd bridge: called when help pages are displayed (stage = render) ---------

.rd_part <- function(topic, part) {
  lang <- .rv_help_lang(); t <- .rv_topic(topic)
  if (is.null(t)) return("")
  out <- switch(part,
    desc = paste0(
      "\\strong{", .rv_rd_escape(.rv_h(t$title, lang)), "}\n\n", .rv_rd_text(.rv_h(t$desc, lang)),
      "\n\n", .rv_rd_text(.rv_ui("switch_hint", lang))),
    value = .rv_rd_text(.rv_value_text(topic, lang)),
    details = {
      tip <- .rv_h(t$tip, lang)
      paste(c(.rv_rd_text(.rv_h(t$details, lang)), if (nzchar(tip)) paste0("\\strong{", .rv_rd_escape(.rv_ui("tip", lang)), ":} ", .rv_rd_text(tip))), collapse = "\n\n")
    },
    "")
  .rv_rd_wrap(out, lang)
}

.rd_arg <- function(topic, arg) {
  lang <- .rv_help_lang()
  .rv_rd_wrap(.rv_rd_text(.rv_arg_text(topic, arg, lang)), lang)
}

# ---- usage (always taken from the real function) --------------------------------

.rv_default <- function(fm, n) {
  if (identical(fm[[n]], quote(expr = ))) "" else paste(deparse(fm[[n]], width.cutoff = 500L), collapse = " ")
}

.rv_usage <- function(name, width = 72L) {
  f <- get0(name, envir = asNamespace("RView"), inherits = FALSE)
  if (!is.function(f)) return(paste0(name, "()"))
  fm <- formals(f)
  parts <- vapply(names(fm), function(n) {
    d <- .rv_default(fm, n)
    if (nzchar(d)) paste0(n, " = ", d) else n
  }, character(1))
  one <- paste0(name, "(", paste(parts, collapse = ", "), ")")
  if (!length(parts) || nchar(one, "chars") <= width) return(one)
  paste0(name, "(\n", paste0("  ", parts, collapse = ",\n"), "\n)")
}

# ---- the HTML guide ---------------------------------------------------------------

.rv_help_asset <- function(file) {
  path <- system.file("guide", file, package = "RView")
  if (!nzchar(path)) path <- file.path("inst", "guide", file)
  if (!file.exists(path)) stop("RView help asset missing: ", file, call. = FALSE)
  paste(readLines(path, encoding = "UTF-8", warn = FALSE), collapse = "\n")
}

.rv_both <- function(fa, en, tag = "span", class = NULL, ...) {
  t <- htmltools::tags
  htmltools::tagList(
    t[[tag]](class = paste(c("fa", class), collapse = " "), lang = "fa", dir = "rtl", fa, ...),
    t[[tag]](class = paste(c("en", class), collapse = " "), lang = "en", dir = "ltr", en, ...))
}

.rv_bi <- function(x, inline = FALSE) {
  f <- if (inline) .rv_html_inline else .rv_html_text
  .rv_both(f(.rv_h(x, "fa")), f(.rv_h(x, "en")), tag = if (inline) "span" else "div")
}

.rv_pre <- function(code) htmltools::tags$pre(htmltools::HTML(paste0("<code>", htmltools::htmlEscape(code), "</code>")))

.rv_copy_code <- function(code, label_key = "copy") {
  t <- htmltools::tags
  t$div(class = "code", .rv_pre(code),
    t$button(type = "button", class = "copy", `data-copied` = .rv_ui("copied", "en"), `data-copied-fa` = .rv_ui("copied", "fa"),
      .rv_both(.rv_ui(label_key, "fa"), .rv_ui(label_key, "en"))))
}

.rv_topic_card <- function(name, db) {
  t <- htmltools::tags; tp <- db$topics[[name]]
  fm <- formals(get(name, envir = asNamespace("RView")))
  arg_names <- names(fm)
  rows <- lapply(arg_names, function(a) {
    def <- .rv_default(fm, a)
    t$tr(t$td(class = "an", t$code(a)), t$td(class = "ad", if (nzchar(def)) t$code(def)),
      t$td(.rv_bi(list(en = .rv_arg_text(name, a, "en"), fa = .rv_arg_text(name, a, "fa")), inline = TRUE)))
  })
  group <- db$groups[[tp$group]]
  search <- tolower(paste(name, .rv_h(tp$title, "en"), .rv_h(tp$title, "fa"), .rv_h(tp$desc, "en"), .rv_h(tp$desc, "fa")))
  search <- gsub("[\u064a]", "\u06cc", gsub("[\u0643]", "\u06a9", search))
  t$article(class = "card", id = paste0("t-", name), `data-group` = tp$group, `data-search` = search,
    t$details(
      t$summary(t$code(class = "fn", paste0(name, "()")),
        t$span(class = "sum", .rv_bi(tp$title, inline = TRUE)),
        t$span(class = "chip", .rv_bi(group$name, inline = TRUE))),
      t$div(class = "body",
        .rv_bi(tp$desc),
        t$h4(.rv_both(.rv_ui("usage", "fa"), .rv_ui("usage", "en"))),
        t$div(class = "code", .rv_pre(.rv_usage(name))),
        if (length(rows)) htmltools::tagList(
          t$h4(.rv_both(.rv_ui("args", "fa"), .rv_ui("args", "en"))),
          t$div(class = "scroll", t$table(class = "args", t$tbody(rows)))),
        t$h4(.rv_both(.rv_ui("value", "fa"), .rv_ui("value", "en"))),
        .rv_bi(list(en = .rv_value_text(name, "en"), fa = .rv_value_text(name, "fa"))),
        if (!is.null(tp$tip)) t$div(class = "tip", t$strong(.rv_both(paste0(.rv_ui("tip", "fa"), ":"), paste0(.rv_ui("tip", "en"), ":"))), .rv_bi(tp$tip)),
        if (length(tp$example)) htmltools::tagList(
          t$h4(.rv_both(.rv_ui("example", "fa"), .rv_ui("example", "en"))),
          .rv_copy_code(paste(tp$example, collapse = "\n")))
      )))
}

.rv_help_page <- function(lang = .rv_help_lang(), topic = NULL) {
  db <- .rv_help_db; t <- htmltools::tags
  ui2 <- function(key, tag = "span") .rv_both(.rv_ui(key, "fa"), .rv_ui(key, "en"), tag = tag)
  steps <- lapply(db$steps, function(s) {
    t$div(class = "step", t$span(class = "num", s$n), t$h3(.rv_bi(s$title, inline = TRUE)), .rv_bi(s$text),
      .rv_copy_code(s$code))
  })
  group_ids <- names(db$groups)
  chips <- c(list(t$button(type = "button", class = "gchip on", `data-g` = "all", ui2("all"))),
    lapply(group_ids, function(g) t$button(type = "button", class = "gchip", `data-g` = g, .rv_bi(db$groups[[g]]$name, inline = TRUE))))
  sections <- lapply(group_ids, function(g) {
    members <- names(Filter(function(z) identical(z$group, g), db$topics))
    t$section(class = "group", id = paste0("g-", g), `data-group` = g,
      t$h2(.rv_bi(db$groups[[g]]$name, inline = TRUE)), .rv_bi(db$groups[[g]]$desc),
      lapply(members, .rv_topic_card, db = db))
  })
  faq <- lapply(db$faq, function(q) t$details(class = "faq", t$summary(.rv_bi(q$q, inline = TRUE)), .rv_bi(q$a)))
  author <- tryCatch(rview_author("en"), error = function(e) NULL)
  htmltools::tagList(
    t$head(t$meta(charset = "utf-8"), t$meta(name = "viewport", content = "width=device-width, initial-scale=1"),
      t$title("RView Help / \u0631\u0627\u0647\u0646\u0645\u0627\u06cc RView"),
      t$style(htmltools::HTML(.rv_help_asset("help.css")))),
    t$body(class = paste0("lang-", lang), dir = if (lang == "fa") "rtl" else "ltr", `data-lang` = lang, `data-topic` = if (is.null(topic)) NULL else topic,
      t$header(class = "top",
        t$a(class = "brand", href = "#top", t$span(class = "logo", "R"), t$span("RView")),
        t$input(id = "q", type = "search", autocomplete = "off", class = "search",
          placeholder = paste0(.rv_ui("search", "en"), " / ", .rv_ui("search", "fa"))),
        t$div(class = "switch", role = "group", `aria-label` = "Language / Zaban",
          t$button(type = "button", `data-set` = "fa", class = if (lang == "fa") "on", "\u0641\u0627\u0631\u0633\u06cc"),
          t$button(type = "button", `data-set` = "en", class = if (lang == "en") "on", "English")),
        t$button(type = "button", id = "mode", class = "mode", `aria-label` = "Theme", "\u25d0")),
      t$main(id = "top",
        t$section(class = "hero",
          t$h1(.rv_both(.rv_ui("hero_title", "fa"), .rv_ui("hero_title", "en"))),
          .rv_both(.rv_ui("hero_text", "fa"), .rv_ui("hero_text", "en"), tag = "p", class = "lead"),
          t$div(class = "steps", steps)),
        t$nav(class = "chips", `aria-label` = "Groups", chips),
        t$p(id = "empty", class = "empty", hidden = "hidden", ui2("none")),
        sections,
        t$section(class = "group", id = "faq",
          t$h2(ui2("faq")), faq),
        t$footer(class = "foot",
          t$p(ui2("foot")),
          if (!is.null(author)) t$p(class = "links",
            t$a(href = author$website, target = "_blank", rel = "noopener noreferrer", "Website"),
            t$a(href = author$github, target = "_blank", rel = "noopener noreferrer", "GitHub"),
            t$a(href = author$linkedin, target = "_blank", rel = "noopener noreferrer", "LinkedIn")))),
      t$script(htmltools::HTML(.rv_help_asset("help.js")))))
}

rv_help <- function(topic = NULL, lang = NULL, open = interactive()) {
  lang <- if (is.null(lang)) .rv_help_lang() else .rv_pick_lang(lang)
  if (!is.null(topic)) {
    if (!is.character(topic) || length(topic) != 1L || is.na(topic)) stop("topic must be a function name such as \"rv\".", call. = FALSE)
    topic <- sub("\\(\\)$", "", trimws(topic))
    if (is.null(.rv_help_db$topics[[topic]])) {
      near <- agrep(topic, names(.rv_help_db$topics), max.distance = 0.3, value = TRUE)
      stop("No help topic named \"", topic, "\".", if (length(near)) paste0(" Did you mean: ", paste(utils::head(near, 3), collapse = ", "), "?") else " Call rv_help() to browse all topics.", call. = FALSE)
    }
  }
  dir <- tempfile("rview-help-"); dir.create(dir)
  file <- file.path(dir, "rview-help.html")
  htmltools::save_html(.rv_help_page(lang, topic), file = file, lang = lang)
  if (isTRUE(open)) {
    if (is.null(topic)) getOption("viewer", utils::browseURL)(file) else {
      p <- normalizePath(file, winslash = "/")
      utils::browseURL(paste0("file://", if (grepl("^[A-Za-z]:", p)) "/", p, "#t-", topic))
    }
  }
  invisible(file)
}

.onAttach <- function(libname, pkgname) {
  packageStartupMessage("RView ", as.character(utils::packageVersion("RView")), "  |  rv_help()  |  rv_lang(\"fa\" / \"en\")")
}
