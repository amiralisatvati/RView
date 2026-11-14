.rv_destination <- function(file, extension, overwrite) {
  .rv_scalar(file, "file"); .rv_flag(overwrite, "overwrite")
  pattern <- if (extension == "html") "\\.html?$" else paste0("\\.", extension, "$")
  if (!grepl(pattern, file, ignore.case = TRUE)) file <- paste0(file, ".", extension)
  dir.create(dirname(file), recursive = TRUE, showWarnings = FALSE)
  dest <- file.path(normalizePath(dirname(file), winslash = "/", mustWork = TRUE), basename(file))
  if (dir.exists(dest) || (file.exists(dest) && !overwrite)) stop("Destination exists; use overwrite = TRUE for a file.", call. = FALSE)
  dest
}
.rv_stage <- function(dest) { x <- tempfile(".rview-stage-", tmpdir = dirname(dest)); dir.create(x); x }
.rv_commit <- function(staged, dest, overwrite) {
  if (!file.exists(staged) || !isTRUE(file.info(staged)$size > 0)) stop("Missing or empty staged output.", call. = FALSE)
  if (file.exists(dest) && !overwrite) stop("Destination appeared during export.", call. = FALSE)
  backup <- NULL
  if (file.exists(dest)) { backup <- tempfile(".rview-backup-", tmpdir = dirname(dest)); if (!file.rename(dest, backup)) stop("Cannot back up destination.", call. = FALSE) }
  if (!file.rename(staged, dest)) {
    if (!is.null(backup) && !file.rename(backup, dest)) stop("Recovery copy retained at: ", backup, call. = FALSE)
    stop("Cannot commit output; previous file restored.", call. = FALSE)
  }
  if (!is.null(backup)) unlink(backup)
  invisible(dest)
}
.rv_in_dir <- function(path, code) { old <- setwd(path); on.exit(setwd(old), add = TRUE); force(code) }
rview_save <- function(report, file, self_contained = TRUE, overwrite = FALSE) {
  .rv_flag(self_contained, "self_contained"); dest <- .rv_destination(file, "html", overwrite)
  html <- .rv_html(report); stage <- .rv_stage(dest); on.exit(unlink(stage, recursive = TRUE), add = TRUE)
  deps <- length(htmltools::renderTags(html)$dependencies) > 0L
  if (.rv_index(report)$has_math && grepl("^https://", report$config$math$script)) warning("Remote MathJax may require internet even with self_contained = TRUE.", call. = FALSE)
  assets_name <- paste0("rview-assets-", basename(tempfile())); staged <- file.path(stage, basename(dest))
  .rv_in_dir(stage, htmltools::save_html(html, file = basename(dest), libdir = assets_name, lang = report$lang))
  if (self_contained && deps) {
    if (!requireNamespace("rmarkdown", quietly = TRUE) || !rmarkdown::pandoc_available()) stop("Use self_contained = FALSE or install rmarkdown and Pandoc.", call. = FALSE)
    output <- file.path(stage, "standalone.html")
    .rv_in_dir(stage, rmarkdown::pandoc_self_contained_html(basename(staged), basename(output))); staged <- output
  }
  moved <- NULL; done <- FALSE
  on.exit({ if (!done && !is.null(moved)) unlink(moved, recursive = TRUE) }, add = TRUE)
  assets <- file.path(stage, assets_name)
  if (!self_contained && dir.exists(assets)) {
    moved <- file.path(dirname(dest), assets_name)
    if (file.exists(moved) || !file.rename(assets, moved)) stop("Cannot commit assets.", call. = FALSE)
  }
  .rv_commit(staged, dest, overwrite); done <- TRUE; invisible(dest)
}
rview_export <- function(report, file = NULL, self_contained = TRUE, overwrite = FALSE, open_output = interactive()) {
  if (is.null(file)) {
    if (!interactive()) stop("Supply `file` when running non-interactively.", call. = FALSE)
    file <- readline("Enter the output HTML filename: ")
    if (!nzchar(file)) stop("An HTML output filename is required.", call. = FALSE)
  }
  output <- rview_save(report, file, self_contained = self_contained, overwrite = overwrite)
  output <- normalizePath(output, winslash = "/", mustWork = TRUE)
  if (isTRUE(open_output)) utils::browseURL(output)
  invisible(output)
}
rview_doctor <- function() {
  has <- function(x) requireNamespace(x, quietly = TRUE)
  data.frame(component = c("htmltools", "base64enc", "ragg", "gt", "gtsummary", "htmlwidgets", "stringi", "pandoc"),
    detected = c(has("htmltools"), has("base64enc"), has("ragg"), has("gt"), has("gtsummary"), has("htmlwidgets"), has("stringi"), has("rmarkdown") && rmarkdown::pandoc_available()),
    status = "detection only; rendering and offline behavior require separate tests", row.names = NULL)
}
