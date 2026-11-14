.rv_asset <- function(path) {
  .rv_image_path(path); ext <- tolower(tools::file_ext(path))
  mime <- switch(ext, png = "image/png", jpg = "image/jpeg", jpeg = "image/jpeg", webp = "image/webp", gif = "image/gif")
  base64enc::dataURI(file = path, mime = mime)
}
.rv_font_css <- function(cfg) {
  f <- cfg$typography; face <- ""; family <- ""
  if (!is.null(f$file)) {
    ext <- tolower(tools::file_ext(f$file)); mime <- switch(ext, woff2 = "font/woff2", woff = "font/woff", ttf = "font/ttf", otf = "font/otf")
    fmt <- switch(ext, woff2 = "woff2", woff = "woff", ttf = "truetype", otf = "opentype")
    face <- paste0("@font-face{font-family:'RViewLocal';src:url('", base64enc::dataURI(file = f$file, mime = mime), "') format('", fmt, "');font-style:normal;font-display:swap;}")
    family <- "'RViewLocal',"
  }
  paste0(face, "body.rview{--rv-font:", family, "'", f$family, "','Vazirmatn','Vazir',Tahoma,'Segoe UI',sans-serif;font-size:", f$base_size, "px;}")
}
.rv_social_icon <- function(type) {
  t <- htmltools::tags
  paths <- list(
    github = "M12 2C6.48 2 2 6.58 2 12.26c0 4.53 2.87 8.37 6.84 9.73.5.1.68-.22.68-.49v-1.7c-2.78.62-3.37-1.22-3.37-1.22-.45-1.19-1.11-1.51-1.11-1.51-.91-.64.07-.63.07-.63 1 .07 1.53 1.06 1.53 1.06.9 1.59 2.36 1.13 2.94.86.09-.67.35-1.13.64-1.39-2.22-.26-4.56-1.14-4.56-5.07 0-1.12.39-2.03 1.03-2.75-.1-.26-.45-1.3.1-2.71 0 0 .84-.28 2.75 1.05A9.2 9.2 0 0 1 12 7.1c.85 0 1.7.12 2.5.35 1.9-1.33 2.74-1.05 2.74-1.05.55 1.41.2 2.45.1 2.71.64.72 1.03 1.63 1.03 2.75 0 3.94-2.34 4.8-4.57 5.06.36.32.68.94.68 1.9v2.68c0 .27.18.6.69.49A10.27 10.27 0 0 0 22 12.26C22 6.58 17.52 2 12 2Z",
    linkedin = "M5.2 3.5a2.2 2.2 0 1 1 0 4.4 2.2 2.2 0 0 1 0-4.4ZM3.3 9.5h3.8v11.2H3.3V9.5Zm6.1 0H13v1.5h.1c.5-.9 1.7-1.9 3.5-1.9 3.8 0 4.5 2.5 4.5 5.7v5.9h-3.8v-5.2c0-1.2 0-2.8-1.8-2.8s-2.1 1.3-2.1 2.7v5.3H9.4V9.5Z",
    website = "M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20Zm6.9 9h-3.1a15.7 15.7 0 0 0-1.3-5.2 8.03 8.03 0 0 1 4.4 5.2ZM12 4.1c.9 1.3 1.6 3.8 1.8 6.9h-3.6c.2-3.1.9-5.6 1.8-6.9ZM4.1 13h3.1c.1 1.9.6 3.7 1.3 5.2A8.03 8.03 0 0 1 4.1 13Zm3.1-2H4.1a8.03 8.03 0 0 1 4.4-5.2A15.7 15.7 0 0 0 7.2 11Zm2 2h5.6c-.2 3.1-.9 5.6-1.8 6.9-.9-1.3-1.6-3.8-1.8-6.9Zm6.6 5.2c.7-1.5 1.2-3.3 1.3-5.2h3.1a8.03 8.03 0 0 1-4.4 5.2Z",
    email = "M3 5h18v14H3V5Zm9 7 7-5H5l7 5Zm-7 5h14V9l-7 5-7-5v8Z",
    whatsapp = "M12 2a9.8 9.8 0 0 0-8.4 14.8L2.5 22l5.4-1.4A10 10 0 1 0 12 2Zm0 18a8 8 0 0 1-4.1-1.1l-.3-.2-3.2.8.9-3.1-.2-.3A8 8 0 1 1 12 20Zm4.4-5.9c-.2-.1-1.4-.7-1.6-.8-.2-.1-.4-.1-.5.1-.2.2-.6.8-.8.9-.1.2-.3.2-.5.1-.2-.1-1-.4-1.9-1.2-.7-.6-1.2-1.4-1.3-1.6-.1-.2 0-.3.1-.4l.4-.5c.1-.1.2-.2.2-.4.1-.1 0-.3 0-.4l-.7-1.7c-.2-.4-.4-.4-.5-.4h-.5c-.2 0-.4.1-.6.3-.2.2-.8.8-.8 1.9s.8 2.2.9 2.3c.1.2 1.6 2.4 3.8 3.3.5.2.9.4 1.2.4.5.2 1 .2 1.3.1.4-.1 1.4-.6 1.6-1.1.2-.5.2-1 .1-1.1-.1-.1-.2-.2-.4-.3Z",
    telegram = "M21.8 3.2 18.6 20c-.2 1.2-.9 1.5-1.9.9l-5.2-3.8-2.5 2.4c-.3.3-.5.5-1 .5l.4-5.3 9.7-8.8c.4-.4-.1-.6-.6-.2L5.5 13.3.4 11.7c-1.1-.3-1.1-1.1.2-1.6L20.4 2.5c.9-.3 1.7.2 1.4.7Z",
    instagram = "M7 2h10a5 5 0 0 1 5 5v10a5 5 0 0 1-5 5H7a5 5 0 0 1-5-5V7a5 5 0 0 1 5-5Zm0 2a3 3 0 0 0-3 3v10a3 3 0 0 0 3 3h10a3 3 0 0 0 3-3V7a3 3 0 0 0-3-3H7Zm5 3a5 5 0 1 1 0 10 5 5 0 0 1 0-10Zm0 2a3 3 0 1 0 0 6 3 3 0 0 0 0-6Zm5.5-3a1.2 1.2 0 1 1 0 2.4 1.2 1.2 0 0 1 0-2.4Z",
    youtube = "M23 7.1a3 3 0 0 0-2.1-2.1C19 4.5 12 4.5 12 4.5s-7 0-8.9.5A3 3 0 0 0 1 7.1 31 31 0 0 0 .5 12a31 31 0 0 0 .5 4.9 3 3 0 0 0 2.1 2.1c1.9.5 8.9.5 8.9.5s7 0 8.9-.5a3 3 0 0 0 2.1-2.1 31 31 0 0 0 .5-4.9 31 31 0 0 0-.5-4.9ZM9.5 15.8V8.2l6.5 3.8-6.5 3.8Z",
    x = "M18.9 2H22l-6.8 7.8L23.2 22h-6.3L12 14.9 5.8 22H2.6l7.3-8.4L1.8 2h6.5l4.5 6.7L18.9 2Zm-1.1 18h1.7L7.3 3.9H5.5L17.8 20Z"
  )
  path <- paths[[type]]
  if (is.null(path)) path <- "M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20Z"
  t$svg(viewBox = "0 0 24 24", width = "19", height = "19", `aria-hidden` = "true", focusable = "false", t$path(d = path, fill = "currentColor"))
}

.rv_header_html <- function(report) {
  c <- report$config; h <- c$header; t <- htmltools::tags
  style <- if (h$style == "auto") switch(h$layout, office = "letterhead", formal = "simple", statistical = "split", academic = "letterhead", website = "hero") else h$style
  motion <- h$motion
  author <- if (!is.null(h$author_label)) h$author_label else report$author
  date <- if (h$show_date) rview_date(report$created, c$dates$calendar, c$dates$digits, c$dates$timezone) else NULL
  badges <- Filter(Negate(is.null), list(if (!is.null(h$report_number)) paste("\u0634\u0645\u0627\u0631\u0647 \u06af\u0632\u0627\u0631\u0634:", h$report_number), h$classification, if (!is.null(date)) paste("\u062a\u0627\u0631\u06cc\u062e:", date)))
  htmltools::tagList(
    if (h$topbar) t$div(class = "report-header", t$span(if (is.null(h$topbar_text)) report$title else h$topbar_text), if (h$show_author && !is.null(author)) t$span(class = "header-label", dir = "auto", author)),
    t$header(class = paste("rv-hero", paste0("rv-header-", style), paste0("rv-motion-", motion)),
      t$div(class = "rv-hero-decoration", `aria-hidden` = "true"),
      t$div(class = "rv-brand-inner",
        t$div(class = "rv-brand-images", if (!is.null(h$logo)) t$img(class = "rv-brand-logo", src = .rv_asset(h$logo), alt = .rv_alt(h$logo_alt, report$lang, "logo")), if (!is.null(h$avatar)) t$img(class = "rv-brand-avatar", src = .rv_asset(h$avatar), alt = .rv_alt(h$avatar_alt, report$lang, "avatar"))),
        t$div(class = "rv-brand-copy", if (!is.null(h$label)) t$p(class = "rv-eyebrow", h$label), if (!is.null(h$organization)) t$p(class = "rv-organization", h$organization), if (!is.null(h$department)) t$p(class = "rv-department", h$department),
          t$h1(report$title), if (!is.null(report$subtitle)) t$p(class = "rv-hero-subtitle", report$subtitle), if (h$show_author && !is.null(report$author)) t$p(paste("\u0646\u0648\u06cc\u0633\u0646\u062f\u0647:", report$author)),
          t$div(class = "rv-header-badges", lapply(badges, function(s) t$span(s))), if (motion == "animated") t$button(type = "button", class = "rv-motion-toggle", `aria-pressed` = "false", "\u062a\u0648\u0642\u0641 \u062d\u0631\u06a9\u062a")))),
    if (length(h$links)) t$nav(class = "profile-container", `aria-label` = "\u067e\u06cc\u0648\u0646\u062f\u0647\u0627\u06cc \u0646\u0648\u06cc\u0633\u0646\u062f\u0647", lapply(h$links, function(l) t$a(class = paste("profile-btn", paste0("btn-", l$type)), href = l$href, target = if (l$new_tab) "_blank" else NULL, rel = if (l$new_tab) "noopener noreferrer" else NULL, .rv_social_icon(l$type), t$span(l$label)))))
}
