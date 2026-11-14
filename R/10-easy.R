.rv_easy_call <- function(name, args) {
  f <- get0(name, envir = asNamespace("RView"), inherits = FALSE)
  if (!is.function(f)) stop("RView function not found: ", name, call. = FALSE)
  do.call(f, args)
}
.rv_easy_flags <- function(...) {
  if (any(!vapply(list(...), function(x) is.logical(x) && length(x) == 1L && !is.na(x), logical(1)))) stop("Flags must be TRUE/FALSE.", call. = FALSE)
}
.rv_easy_merge <- function(a, b) {
  valid <- function(x) is.list(x) && (!length(x) || (!is.null(names(x)) && !anyNA(names(x)) && all(nzchar(names(x))) && !anyDuplicated(names(x))))
  if (!valid(a) || !valid(b)) stop("Use uniquely named config lists.", call. = FALSE)
  for (n in names(b)) {
    if (is.list(a[[n]]) && is.list(b[[n]]) && !is.null(names(a[[n]])) && (!length(b[[n]]) || !is.null(names(b[[n]])))) a[n] <- list(.rv_easy_merge(a[[n]], b[[n]]))
    else a[n] <- list(b[[n]])
  }
  a
}
rv <- function(..., title = NULL, author = NULL, lang = "fa", theme = "light", config = list(), interactive = TRUE) {
  .rv_easy_flags(interactive)
  if (is.null(title)) title <- if (grepl("^(fa|ar|he|ur)([-_]|$)", tolower(lang))) "\u06af\u0632\u0627\u0631\u0634" else "Report"
  content <- list(...)
  if (!length(content)) stop("Supply at least one object.", call. = FALSE)
  content <- lapply(content, function(x) {
    if (is.data.frame(x) || is.matrix(x)) rv_table(x, interactive = interactive)
    else if (is.character(x) && is.null(dim(x))) rv_text(x) else x
  })
  nms <- names(content)
  if (!is.null(nms)) for (i in seq_along(content)) if (!is.na(nms[i]) && nzchar(nms[i])) {
    if (inherits(content[[i]], "rview_node") && identical(content[[i]]$type, "section")) content[[i]]$title <- nms[i]
    else content[[i]] <- rview_section(nms[i], content[[i]])
  }
  names(content) <- NULL
  do.call(rview_report, c(content, list(title = title, author = author, lang = lang, theme = theme, config = config)))
}
rv_save <- function(x, file = "report.html", single = FALSE, overwrite = FALSE, open = FALSE) {
  .rv_easy_flags(single, overwrite, open)
  if (!inherits(x, "rview")) x <- rv(x)
  rview_export(x, file = file, self_contained = single, overwrite = overwrite, open_output = open)
}
rv_table <- function(x, ..., interactive = TRUE) { .rv_easy_flags(interactive); .rv_easy_call("rview_table", c(list(x = x, interactive = interactive), list(...))) }
rv_section <- function(title, ...) rview_section(title, ...)
rv_tabs <- function(...) rview_tabs(...)
rv_text <- function(text) rview_text(text)
rv_box <- function(..., type = "info") rview_box(..., type = type)
rv_builder <- function(title = NULL, author = NULL, lang = "fa", theme = "light", config = list(), interactive = TRUE) {
  .rv_easy_flags(interactive)
  defaults <- list(title = title, author = author, lang = lang, theme = theme, config = .rv_easy_merge(list(), config), interactive = interactive)
  force(defaults)
  function(..., title = defaults$title, author = defaults$author, lang = defaults$lang, theme = defaults$theme, config = list(), interactive = defaults$interactive)
    rv(..., title = title, author = author, lang = lang, theme = theme, config = .rv_easy_merge(defaults$config, config), interactive = interactive)
}
rv_claim <- function(text, evidence, against = character(), ...) rview_claim(text, evidence, counterevidence = against, ...)
rv_check <- function(..., checked = NULL, title = NULL) {
  if (is.null(title)) title <- "Analysis assumptions / \u0641\u0631\u0636\u200c\u0647\u0627\u06cc \u062a\u062d\u0644\u06cc\u0644"
  inputs <- list(...)
  if (!length(inputs) || any(!vapply(inputs, is.character, logical(1)))) stop("Supply text assumptions.", call. = FALSE)
  assumptions <- unlist(inputs, use.names = FALSE)
  if (is.null(checked)) checked <- rep(FALSE, length(assumptions))
  rview_assumption_gate(assumptions, checked = checked, title = title)
}
rv_threshold <- function(x, cutoff = 0, ...) rview_threshold_lab(x, threshold = cutoff, ...)
rv_missing <- function(x, ...) rview_missing_map(x, ...)
rv_diff <- function(old, new, ...) rview_revision_diff(old, new, ...)
rv_interval <- function(value, low, high, reference = 0, ...) rview_interval_lens(value, low, high, reference = reference, ...)
rv_source <- function(source, steps, ...) rview_provenance(source, steps, ...)
rv_decision <- function(choice, why, revisit, alternatives, ...) rview_decision_log(decision = choice, alternatives = alternatives, rationale = why, revisit = revisit, ...)
rv_rank <- function(scores, weights = NULL, ...) { if (is.null(weights)) rview_tradeoff(scores, ...) else rview_tradeoff(scores, weights = weights, ...) }
rv_public <- function(x, hide, ...) rview_redacted_table(x, remove = hide, ...)
