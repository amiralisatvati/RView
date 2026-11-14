.rv_scalar <- function(x, name, nullable = FALSE) {
  if (nullable && is.null(x)) return(NULL)
  if (!is.character(x) || length(x) != 1L || is.na(x) || !nzchar(trimws(x))) stop("Invalid text: ", name, call. = FALSE)
  x
}
.rv_flag <- function(x, name) {
  if (!is.logical(x) || length(x) != 1L || is.na(x)) stop("Invalid flag: ", name, call. = FALSE)
  x
}
.rv_num <- function(x, name, low = 0, high = Inf, integer = FALSE) {
  if (!is.numeric(x) || length(x) != 1L || !is.finite(x) || x < low || x > high || (integer && x != floor(x))) stop("Invalid numeric setting: ", name, call. = FALSE)
  x
}
.rv_color <- function(x, nullable = FALSE) {
  if (is.null(x) && nullable) return(NULL)
  .rv_scalar(x, "color")
  if (!grepl("^#[0-9A-Fa-f]{6}$", x)) stop("Use #RRGGBB colors.", call. = FALSE)
  x
}
.rv_id <- function(x, nullable = FALSE) {
  if (nullable && is.null(x)) return(NULL)
  .rv_scalar(x, "id")
  if (!grepl("^[A-Za-z][A-Za-z0-9_-]*$", x)) stop("IDs need an ASCII letter followed by letters, digits, _ or -.", call. = FALSE)
  x
}
.rv_url <- function(x, nullable = FALSE) {
  if (nullable && is.null(x)) return(NULL)
  .rv_scalar(x, "URL")
  if (any(vapply(c("<", ">", "\"", "'", "\\"), function(s) grepl(s, x, fixed = TRUE), logical(1)))) stop("Encode reserved URL characters.", call. = FALSE)
  if (!grepl("^(https?://[^[:space:]]+|mailto:[^[:space:]]+|tel:[+0-9().-]+|#[A-Za-z][A-Za-z0-9_-]*)$", x)) stop("Allowed URL schemes: http, https, mailto, tel or #id.", call. = FALSE)
  x
}
.rv_merge <- function(base, update, prefix = "") {
  if (!is.list(update) || (length(update) && (is.null(names(update)) || anyNA(names(update)) || any(!nzchar(names(update))) || anyDuplicated(names(update))))) stop("Use uniquely named lists.", call. = FALSE)
  unknown <- setdiff(names(update), names(base))
  if (length(unknown)) stop("Unknown option: ", prefix, paste(unknown, collapse = ", "), call. = FALSE)
  for (n in names(update)) {
    current <- base[[n]]
    incoming <- update[[n]]
    # Recurse only into named configuration objects. Unnamed lists are valid
    # collection values (for example header$links) and must be replaced as-is.
    # Empty named-config updates (the public defaults are list()) must not
    # erase the defaults. Unnamed collection fields such as header$links
    # are still replaced, including when the caller supplies list() to clear them.
    recurse <- is.list(current) && is.list(incoming) &&
      !is.null(names(current)) && (length(incoming) == 0L || !is.null(names(incoming)))
    if (recurse) {
      base[[n]] <- .rv_merge(current, incoming, paste0(prefix, n, "."))
    } else {
      base[n] <- list(incoming)
    }
  }
  base
}
rview_layouts <- function() c("office", "formal", "statistical", "academic", "website")
rview_themes <- function() c("light", "dark", "academic", "business", "minimal", "editorial", "ocean", "rose")
rview_fonts <- function() data.frame(family = c("Vazirmatn", "Vazir", "Sahel", "Shabnam", "Estedad", "Samim", "Tahoma"), bundled = FALSE, row.names = NULL)
rview_profile_link <- function(label, href, type = "custom", new_tab = TRUE) list(label = .rv_scalar(label, "label"), href = .rv_url(href), type = match.arg(type, c("linkedin", "github", "whatsapp", "telegram", "instagram", "youtube", "x", "phone", "email", "website", "custom")), new_tab = .rv_flag(new_tab, "new_tab"))
rview_header <- function(layout = "website", style = "auto", motion = "static", topbar = TRUE,
  label = "RView Report", topbar_text = NULL, author_label = NULL, organization = NULL,
  department = NULL, report_number = NULL, classification = NULL, logo = NULL,
  logo_alt = NULL, avatar = NULL, avatar_alt = NULL, links = list(), show_date = TRUE, show_author = TRUE) {
  list(layout = layout, style = style, motion = motion, topbar = topbar, label = label,
    topbar_text = topbar_text, author_label = author_label, organization = organization,
    department = department, report_number = report_number, classification = classification,
    logo = logo, logo_alt = logo_alt, avatar = avatar, avatar_alt = avatar_alt, links = links,
    show_date = show_date, show_author = show_author)
}
.rv_defaults <- function() list(
  numbers = list(digits = 4L, count_digits = 0L, percent_digits = 1L, p_digits = 3L,
    p_threshold = .001, missing = "NA", decimal_mark = ".", grouping_mark = "", scientific = FALSE),
  tables = list(max_rows = 100L, show_rownames = TRUE, show_total = TRUE),
  plots = list(width = 8, height = 5, dpi = 180L, background = "white"),
  document = list(toc = TRUE, toc_depth = 3L, number_sections = TRUE, density = "comfortable", list_figures = FALSE, list_tables = FALSE),
  colors = list(primary = NULL, accent = NULL, background = NULL, surface = NULL, text = NULL, muted = NULL, border = NULL, link = NULL),
  footer = list(author = NULL, author_label = "\u0646\u0648\u06cc\u0633\u0646\u062f\u0647", website = NULL, link_label = "\u0648\u0628\u200c\u0633\u0627\u06cc\u062a", email = NULL, phone = NULL, note = NULL),
  math = list(enabled = TRUE, script = "https://cdn.jsdelivr.net/npm/mathjax@3.2.2/es5/tex-svg.js"),
  header = rview_header(), typography = list(family = "Vazirmatn", file = NULL, base_size = 16L),
  dates = list(calendar = "gregorian", digits = "latin", timezone = "Asia/Tehran"))
.rv_choose <- function(x, choices, name) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !x %in% choices) stop("Invalid ", name, call. = FALSE)
  x
}
.rv_image_path <- function(x) {
  .rv_scalar(x, "image path")
  if (!file.exists(x) || dir.exists(x)) stop("Local image not found: ", x, call. = FALSE)
  ext <- tolower(tools::file_ext(x))
  if (!ext %in% c("png", "jpg", "jpeg", "webp", "gif")) stop("Use PNG, JPEG, WebP or GIF images.", call. = FALSE)
  x
}
.rv_validate <- function(c) {
  for (n in c("digits", "count_digits", "percent_digits", "p_digits")) .rv_num(c$numbers[[n]], n, if (n == "digits") 1 else 0, 15, TRUE)
  .rv_num(c$numbers$p_threshold, "p_threshold", .Machine$double.xmin, .1)
  .rv_scalar(c$numbers$missing, "missing"); .rv_flag(c$numbers$scientific, "scientific")
  .rv_choose(c$numbers$decimal_mark, c(".", ","), "decimal_mark")
  g <- c$numbers$grouping_mark
  if (!is.character(g) || length(g) != 1L || is.na(g) || nchar(g) > 1L || identical(g, c$numbers$decimal_mark)) stop("Invalid grouping_mark.", call. = FALSE)
  .rv_num(c$tables$max_rows, "max_rows", 1, .Machine$integer.max, TRUE)
  .rv_flag(c$tables$show_rownames, "show_rownames"); .rv_flag(c$tables$show_total, "show_total")
  .rv_num(c$plots$width, "width", .1, 100); .rv_num(c$plots$height, "height", .1, 100)
  .rv_num(c$plots$dpi, "dpi", 36, 1200, TRUE); .rv_scalar(c$plots$background, "background")
  for (n in c("toc", "number_sections", "list_figures", "list_tables")) .rv_flag(c$document[[n]], n)
  .rv_num(c$document$toc_depth, "toc_depth", 1, 5, TRUE)
  .rv_choose(c$document$density, c("comfortable", "compact"), "density")
  lapply(c$colors, .rv_color, nullable = TRUE)
  for (n in c("author", "author_label", "link_label", "email", "phone", "note")) .rv_scalar(c$footer[[n]], n, TRUE)
  .rv_url(c$footer$website, TRUE)
  if (!is.null(c$footer$email) && !grepl("^[^[:space:]@]+@[^[:space:]@]+$", c$footer$email)) stop("Invalid email.", call. = FALSE)
  if (!is.null(c$footer$phone) && !grepl("^[+0-9() .-]+$", c$footer$phone)) stop("Invalid phone number; use digits, spaces, parentheses, dots, hyphens and an optional leading +.", call. = FALSE)
  .rv_flag(c$math$enabled, "math.enabled"); .rv_scalar(c$math$script, "math.script")
  if (!grepl("^https://[^[:space:]]+$", c$math$script) && !file.exists(c$math$script)) stop("Math script needs HTTPS or an existing local file.", call. = FALSE)
  h <- c$header
  .rv_choose(h$layout, rview_layouts(), "layout"); .rv_choose(h$style, c("auto", "simple", "hero", "split", "letterhead"), "header.style")
  .rv_choose(h$motion, c("static", "animated"), "motion")
  for (n in c("topbar", "show_date", "show_author")) .rv_flag(h[[n]], n)
  for (n in c("label", "topbar_text", "author_label", "organization", "department", "report_number", "classification")) .rv_scalar(h[[n]], n, TRUE)
  .rv_scalar(h$logo_alt, "logo_alt", TRUE); .rv_scalar(h$avatar_alt, "avatar_alt", TRUE)
  for (n in c("logo", "avatar")) if (!is.null(h[[n]])) .rv_image_path(h[[n]])
  if (!is.list(h$links)) stop("links must be a list.", call. = FALSE)
  for (l in h$links) {
    if (!is.list(l) || !all(c("label", "href", "type", "new_tab") %in% names(l))) stop("Invalid profile link.", call. = FALSE)
    .rv_scalar(l$label, "label"); .rv_url(l$href); .rv_flag(l$new_tab, "new_tab")
    .rv_choose(l$type, c("linkedin", "github", "whatsapp", "telegram", "instagram", "youtube", "x", "phone", "email", "website", "custom"), "profile type")
  }
  f <- c$typography; .rv_scalar(f$family, "font family"); .rv_num(f$base_size, "base_size", 12, 24, TRUE)
  if (any(vapply(c("'", "\"", ";", "{", "}", "<", ">", "\\"), function(z) grepl(z, f$family, fixed = TRUE), logical(1)))) stop("Unsupported font-family characters.", call. = FALSE)
  if (!is.null(f$file) && (!is.character(f$file) || length(f$file) != 1L || is.na(f$file) || !file.exists(f$file) || !tolower(tools::file_ext(f$file)) %in% c("woff2", "woff", "ttf", "otf"))) stop("Invalid local font file.", call. = FALSE)
  .rv_choose(c$dates$calendar, c("gregorian", "persian", "both"), "calendar")
  .rv_choose(c$dates$digits, c("latin", "persian"), "date digits")
  .rv_scalar(c$dates$timezone, "timezone")
  if (!c$dates$timezone %in% c("UTC", "GMT", OlsonNames())) stop("Unknown timezone.", call. = FALSE)
  c
}
rview_config <- function(numbers = list(), tables = list(), plots = list(), document = list(),
  colors = list(), footer = list(), math = list(), header = list(), typography = list(), dates = list()) {
  .rv_validate(.rv_merge(.rv_defaults(), list(numbers = numbers, tables = tables, plots = plots,
    document = document, colors = colors, footer = footer, math = math, header = header, typography = typography, dates = dates)))
}
.rv_resolve <- function(config = list()) {
  global <- getOption("RView", list())
  if (!is.list(global)) stop("options('RView') must be a list.", call. = FALSE)
  legacy <- intersect(names(global), c("digits", "max_rows", "show_rownames")); mapped <- list()
  for (n in legacy) {
    if (n == "digits") mapped$numbers <- list(digits = global[[n]]) else {
      # `x$a[["b"]] <- v` on a NULL `x$a` yields an atomic vector, not a list.
      if (is.null(mapped$tables)) mapped$tables <- list()
      mapped$tables[[n]] <- global[[n]]
    }
  }
  global[legacy] <- NULL
  .rv_validate(.rv_merge(.rv_merge(.rv_merge(.rv_defaults(), global), mapped), config))
}
rview_options <- function(...) {
  updates <- list(...); c <- .rv_resolve()
  if (!length(updates)) return(c)
  if (is.null(names(updates)) || anyNA(names(updates)) || any(!nzchar(names(updates))) || anyDuplicated(names(updates))) stop("Use uniquely named options.", call. = FALSE)
  mapped <- list()
  for (n in intersect(names(updates), c("digits", "max_rows", "show_rownames"))) {
    if (is.null(updates[[n]])) stop("Legacy options cannot be NULL.", call. = FALSE)
    if (n == "digits") mapped$numbers <- list(digits = updates[[n]]) else {
      if (is.null(mapped$tables)) mapped$tables <- list()
      mapped$tables[[n]] <- updates[[n]]
    }
    updates[n] <- NULL
  }
  c <- .rv_validate(.rv_merge(.rv_merge(c, updates), mapped)); options(RView = c); invisible(c)
}
