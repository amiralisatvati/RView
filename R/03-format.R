.rv_plain <- function(x) paste(utils::capture.output(print(x)), collapse = "\n")
.rv_format <- function(x, cfg, role = "text") {
  if (is.null(x) || !length(x)) return("")
  n <- cfg$numbers
  if (inherits(x, "POSIXt")) out <- format(x, "%Y-%m-%d %H:%M:%S") else if (inherits(x, "Date")) out <- format(x, "%Y-%m-%d") else if (is.numeric(x) && !is.object(x)) {
    if (role == "pvalue") {
      out <- rep(n$missing, length(x)); valid <- is.finite(x) & x >= 0 & x <= 1; small <- valid & x < n$p_threshold
      out[small] <- paste0("<", format(n$p_threshold, scientific = FALSE, trim = TRUE, decimal.mark = n$decimal_mark))
      out[valid & !small] <- formatC(x[valid & !small], format = "f", digits = n$p_digits, decimal.mark = n$decimal_mark)
      out[!is.na(x) & !valid] <- "invalid p-value"; return(out)
    }
    if (role %in% c("count", "percent")) out <- formatC(x, format = "f", digits = if (role == "count") n$count_digits else n$percent_digits, decimal.mark = n$decimal_mark, big.mark = n$grouping_mark) else out <- format(x, digits = n$digits, trim = TRUE, scientific = n$scientific, decimal.mark = n$decimal_mark, big.mark = n$grouping_mark)
  } else out <- as.character(x)
  out[is.na(x)] <- n$missing
  if (is.numeric(x)) out[is.nan(x)] <- "NaN"
  out
}
.rv_cell <- function(x, cfg, role = "text") {
  if (is.null(x) || !length(x)) return("")
  if (is.list(x) || !is.null(dim(x))) return(.rv_plain(x))
  paste(.rv_format(x, cfg, role), collapse = ", ")
}
.rv_direction <- function(d, lang) if (d != "auto") d else if (grepl("^(fa|ar|he|ur)([-_]|$)", tolower(lang))) "rtl" else "ltr"
.rv_check_date <- function(date) {
  if (length(date) != 1L) stop("Supply one date.", call. = FALSE)
  if (!inherits(date, c("Date", "POSIXt"))) date <- as.Date(date)
  if (is.na(date)) stop("Invalid date.", call. = FALSE)
  date
}
rview_date <- function(date = Sys.Date(), calendar = "both", digits = "persian", timezone = "Asia/Tehran") {
  calendar <- match.arg(calendar, c("gregorian", "persian", "both")); digits <- match.arg(digits, c("latin", "persian")); date <- .rv_check_date(date)
  if (!timezone %in% c("UTC", "GMT", OlsonNames())) stop("Unknown timezone.", call. = FALSE)
  time <- if (inherits(date, "Date")) as.POSIXct(paste(as.character(date), "12:00:00"), tz = timezone) else as.POSIXct(date)
  greg <- format(time, "%Y-%m-%d", tz = timezone)
  if (calendar != "gregorian") {
    if (!requireNamespace("stringi", quietly = TRUE)) stop("Persian dates require stringi.", call. = FALSE)
    pers <- stringi::stri_datetime_format(time, format = "yyyy/MM/dd", tz = timezone, locale = "en_US@calendar=persian")
    if (substr(pers, 1, 4) == substr(greg, 1, 4)) stop("ICU did not apply the Persian calendar.", call. = FALSE)
  }
  out <- switch(calendar, gregorian = greg, persian = pers, both = paste0(pers, "  |  ", greg))
  out <- chartr("\u06f0\u06f1\u06f2\u06f3\u06f4\u06f5\u06f6\u06f7\u06f8\u06f9", "0123456789", out)
  if (digits == "persian") out <- chartr("0123456789", "\u06f0\u06f1\u06f2\u06f3\u06f4\u06f5\u06f6\u06f7\u06f8\u06f9", out)
  out
}
.rv_md <- function(x) vapply(as.character(x), function(s) {
  z <- strsplit(s, "", fixed = TRUE)[[1]]
  special <- c("\\", "`", "*", "_", "{", "}", "[", "]", "(", ")", "#", "+", "-", ".", "!", "|", "<", ">", "~", "^", "$", "@")
  z <- ifelse(z %in% special, paste0("\\", z), z)
  gsub("[\r\n]+", " ", paste0(z, collapse = ""))
}, character(1), USE.NAMES = FALSE)
.rv_yaml <- function(x) paste0("'", gsub("'", "''", gsub("[\r\n]+", " ", x), fixed = TRUE), "'")
