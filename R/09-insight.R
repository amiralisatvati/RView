.rv_i_text <- function(x, name, empty = FALSE) {
  if (!is.character(x) || anyNA(x) || (!empty && (!length(x) || any(!nzchar(trimws(x)))))) stop(name, " must be text.", call. = FALSE)
  x
}
.rv_i_numbers <- function(x, name) {
  if (!is.numeric(x) || is.complex(x) || !length(x) || any(!is.finite(x)) || is.null(names(x)) || anyNA(names(x)) || any(!nzchar(names(x))) || anyDuplicated(names(x))) stop(name, " must be uniquely named finite numbers.", call. = FALSE)
  x
}
.rv_i_table <- function(x) {
  t <- htmltools::tags
  t$div(class = "rvi-scroll", t$table(class = "rvi-table", t$thead(t$tr(lapply(names(x), function(n) t$th(n, scope = "col")))),
    t$tbody(lapply(seq_len(nrow(x)), function(i) t$tr(lapply(x, function(col) t$td(if (is.na(col[i])) "NA" else as.character(col[i]))))))))
}
.rv_i_card <- function(kind, title, ..., data = NULL) {
  t <- htmltools::tags; path <- system.file("insight", package = "RView")
  if (!nzchar(path)) path <- file.path("inst", "insight")
  dep <- htmltools::htmlDependency("rview-insight", "1.0.0", src = c(file = path), script = "insight.js", stylesheet = "insight.css", all_files = FALSE)
  html <- htmltools::attachDependencies(t$section(class = "rvi-card", `data-rvi-kind` = kind, t$h3(.rv_scalar(title, "title")), ...), dep)
  n <- .rv_node("native", html = html, label = kind, alt = title, id = NULL, caption = NULL)
  n$insight_data <- data; n
}
rview_claim <- function(claim, evidence, counterevidence = character(), status = c("unverified", "supported", "mixed"), title = NULL) {
  if (is.null(title)) title <- "Claim / \u0627\u062f\u0639\u0627 \u0648 \u0634\u0648\u0627\u0647\u062f"
  claim <- .rv_scalar(claim, "claim"); evidence <- .rv_i_text(evidence, "evidence"); counterevidence <- .rv_i_text(counterevidence, "counterevidence", TRUE); status <- match.arg(status); t <- htmltools::tags
  .rv_i_card("claim", title, t$p(claim), t$p(status), t$details(open = "open", t$summary("Evidence / \u0634\u0648\u0627\u0647\u062f"), t$ul(lapply(evidence, t$li))),
    t$details(t$summary("Counterevidence / \u0634\u0648\u0627\u0647\u062f \u0645\u062e\u0627\u0644\u0641"), if (length(counterevidence)) t$ul(lapply(counterevidence, t$li)) else t$p("None supplied / \u0648\u0627\u0631\u062f \u0646\u0634\u062f\u0647")),
    t$small("Author-supplied status, not fact-checking. / \u0648\u0636\u0639\u06cc\u062a \u0646\u0648\u06cc\u0633\u0646\u062f\u0647\u061b \u0646\u0647 \u0631\u0627\u0633\u062a\u06cc\u200c\u0622\u0632\u0645\u0627\u06cc\u06cc \u062e\u0648\u062f\u06a9\u0627\u0631."))
}
rview_assumption_gate <- function(assumptions, checked = rep(FALSE, length(assumptions)), title = NULL) {
  if (is.null(title)) title <- "Assumption gate / \u062f\u0631\u0648\u0627\u0632\u0647\u0654 \u0641\u0631\u0636\u200c\u0647\u0627"
  assumptions <- .rv_i_text(assumptions, "assumptions")
  if (!is.logical(checked) || length(checked) != length(assumptions) || anyNA(checked)) stop("Invalid checked flags.", call. = FALSE)
  t <- htmltools::tags
  .rv_i_card("gate", title, lapply(seq_along(assumptions), function(i) t$label(class = "rvi-check", t$input(type = "checkbox", class = "rvi-assumption", checked = if (checked[i]) "checked" else NULL), assumptions[i])),
    t$p(class = "rvi-output", role = "status", `aria-live` = "polite", paste(sum(checked), "/", length(checked))), t$small("Reader checklist; not validation; not saved. / \u0686\u06a9\u200c\u0644\u06cc\u0633\u062a \u062e\u0648\u0627\u0646\u0646\u062f\u0647\u061b \u0646\u0647 \u0627\u0639\u062a\u0628\u0627\u0631\u0633\u0646\u062c\u06cc\u061b \u0628\u062f\u0648\u0646 \u0630\u062e\u06cc\u0631\u0647."))
}
rview_threshold_lab <- function(values, threshold = 0, min = NULL, max = NULL, step = NULL, title = NULL) {
  if (is.null(title)) title <- "Threshold lab / \u0622\u0632\u0645\u0627\u06cc\u0634\u06af\u0627\u0647 \u0622\u0633\u062a\u0627\u0646\u0647"
  if (!is.numeric(values) || is.complex(values) || !length(values) || any(!is.finite(values))) stop("values must be finite numbers.", call. = FALSE)
  .rv_num(threshold, "threshold", -Inf, Inf)
  if (is.null(min)) min <- base::min(c(values, threshold))
  if (is.null(max)) max <- base::max(c(values, threshold))
  if (min == max) { min <- min - 1; max <- max + 1 }
  .rv_num(min, "min", -Inf, Inf); .rv_num(max, "max", min, Inf)
  if (min >= max || threshold < min || threshold > max) stop("Invalid threshold range.", call. = FALSE)
  if (is.null(step)) step <- (max - min) / 100
  .rv_num(step, "step", .Machine$double.eps, Inf); t <- htmltools::tags
  .rv_i_card("threshold", title, t$label("Threshold / \u0622\u0633\u062a\u0627\u0646\u0647 ", t$input(type = "range", class = "rvi-threshold", min = min, max = max, step = step, value = threshold)),
    t$p(class = "rvi-output", role = "status", `aria-live` = "polite", paste(sum(values >= threshold), "/", length(values))),
    t$details(t$summary("Published values / \u0645\u0642\u0627\u062f\u06cc\u0631 \u0645\u0646\u062a\u0634\u0631\u0634\u062f\u0647"), t$ul(lapply(values, function(v) t$li(`data-rvi-value` = as.character(v), as.character(v))))),
    t$small("All values embedded; counts >= threshold, no model refit. / \u0647\u0645\u0647\u0654 \u0645\u0642\u0627\u062f\u06cc\u0631 \u062f\u0631 \u0641\u0627\u06cc\u0644 \u0647\u0633\u062a\u0646\u062f\u061b \u0641\u0642\u0637 \u0634\u0645\u0627\u0631\u0634\u060c \u0646\u0647 \u0628\u0631\u0627\u0632\u0634 \u0645\u062f\u0644."), data = list(values = values, threshold = threshold))
}
rview_missing_map <- function(x, title = NULL) {
  if (is.null(title)) title <- "Blind spots / \u0646\u0642\u0627\u0637 \u06a9\u0648\u0631 \u062f\u0627\u062f\u0647"
  if (!is.data.frame(x) || anyDuplicated(names(x))) stop("x must be a data frame with unique names.", call. = FALSE)
  missing <- vapply(x, function(z) sum(is.na(z)), numeric(1))
  d <- data.frame(column = names(x), missing = unname(missing), total = rep(nrow(x), ncol(x)), percent = if (nrow(x)) 100 * unname(missing) / nrow(x) else rep(NA_real_, ncol(x)))
  .rv_i_card("missing", title, .rv_i_table(d), htmltools::tags$small("NA/NaN only; not blanks or Inf. / \u0641\u0642\u0637 NA \u0648 NaN\u061b \u0646\u0647 \u0631\u0634\u062a\u0647\u0654 \u062e\u0627\u0644\u06cc \u0648 \u0628\u06cc\u200c\u0646\u0647\u0627\u06cc\u062a."), data = d)
}
rview_revision_diff <- function(before, after, tolerance = 0, title = NULL) {
  if (is.null(title)) title <- "Revision radar / \u0631\u0627\u062f\u0627\u0631 \u062a\u063a\u06cc\u06cc\u0631"
  before <- .rv_i_numbers(before, "before"); after <- .rv_i_numbers(after, "after"); .rv_num(tolerance, "tolerance", 0)
  keys <- union(names(before), names(after)); b <- unname(before[keys]); a <- unname(after[keys])
  state <- ifelse(is.na(b), "added", ifelse(is.na(a), "removed", ifelse(abs(a-b) > tolerance, "changed", "unchanged")))
  d <- data.frame(metric = keys, before = b, after = a, delta = a-b, status = state)
  .rv_i_card("revision", title, .rv_i_table(d), htmltools::tags$small("Absolute tolerance / \u062a\u0644\u0648\u0631\u0627\u0646\u0633 \u0645\u0637\u0644\u0642"), data = d)
}
rview_interval_lens <- function(estimate, lower, upper, reference = 0, title = NULL) {
  if (is.null(title)) title <- "Interval lens / \u0644\u0646\u0632 \u0639\u062f\u0645\u200c\u0642\u0637\u0639\u06cc\u062a"
  for (n in c("estimate", "lower", "upper", "reference")) .rv_num(get(n), n, -Inf, Inf)
  if (lower > estimate || estimate > upper) stop("Require lower <= estimate <= upper.", call. = FALSE)
  crossing <- lower <= reference && reference <= upper; lo <- min(lower, reference); hi <- max(upper, reference); span <- hi-lo
  if (!is.finite(span)) stop("Interval range too large.", call. = FALSE)
  if (!span) span <- 1
  pos <- function(v) 8 + 84 * (v-lo)/span; t <- htmltools::tags
  visual <- t$div(class = "rvi-interval", role = "img", `aria-label` = paste(estimate, lower, upper, reference),
    t$span(class = "rvi-band", style = sprintf("left:%.5f%%;width:%.5f%%", pos(lower), pos(upper)-pos(lower))),
    t$span(class = "rvi-reference", style = sprintf("left:%.5f%%", pos(reference))), t$span(class = "rvi-dot", style = sprintf("left:%.5f%%", pos(estimate))))
  .rv_i_card("interval", title, visual, t$p(paste0(estimate, " [", lower, ", ", upper, "]; reference = ", reference)),
    t$p(if (crossing) "Includes reference / \u0634\u0627\u0645\u0644 \u0645\u0631\u062c\u0639" else "Excludes reference / \u0641\u0627\u0642\u062f \u0645\u0631\u062c\u0639"),
    t$small("Supplied bounds; not an estimated CI or test. / \u062d\u062f\u0648\u062f \u0648\u0631\u0648\u062f\u06cc\u200c\u0627\u0646\u062f\u061b \u0646\u0647 \u0645\u062d\u0627\u0633\u0628\u0647\u0654 \u0641\u0627\u0635\u0644\u0647\u0654 \u0627\u0637\u0645\u06cc\u0646\u0627\u0646 \u06cc\u0627 \u0622\u0632\u0645\u0648\u0646."), data = list(crosses_reference = crossing))
}
rview_provenance <- function(source, steps, files = character(), title = NULL) {
  if (is.null(title)) title <- "Data passport / \u06af\u0630\u0631\u0646\u0627\u0645\u0647\u0654 \u062f\u0627\u062f\u0647"
  source <- .rv_scalar(source, "source"); steps <- .rv_i_text(steps, "steps")
  if (!is.character(files) || anyNA(files) || any(!file.exists(files)) || any(dir.exists(files))) stop("Invalid local files.", call. = FALSE)
  t <- htmltools::tags; hashes <- if (length(files)) data.frame(file = basename(files), md5 = unname(tools::md5sum(files))) else NULL
  .rv_i_card("provenance", title, t$p(source), t$ol(lapply(steps, t$li)), if (!is.null(hashes)) .rv_i_table(hashes),
    t$small("MD5 is not authenticity proof. Names/hashes published, not paths/content. / \u0647\u0634 \u0627\u062b\u0628\u0627\u062a \u0627\u0635\u0627\u0644\u062a \u0646\u06cc\u0633\u062a\u061b \u0646\u0627\u0645 \u0648 \u0647\u0634 \u0645\u0646\u062a\u0634\u0631 \u0645\u06cc\u200c\u0634\u0648\u062f\u060c \u0646\u0647 \u0645\u0633\u06cc\u0631 \u0648 \u0645\u062d\u062a\u0648\u0627."), data = hashes)
}
rview_decision_log <- function(decision, alternatives, rationale, revisit, title = NULL) {
  if (is.null(title)) title <- "Decision capsule / \u06a9\u067e\u0633\u0648\u0644 \u062a\u0635\u0645\u06cc\u0645"
  decision <- .rv_scalar(decision, "decision"); alternatives <- .rv_i_text(alternatives, "alternatives"); rationale <- .rv_scalar(rationale, "rationale"); revisit <- .rv_scalar(revisit, "revisit"); t <- htmltools::tags
  .rv_i_card("decision", title, t$p(decision), t$dl(t$dt("Why / \u0686\u0631\u0627"), t$dd(rationale), t$dt("Revisit / \u0628\u0627\u0632\u0646\u06af\u0631\u06cc"), t$dd(revisit)), t$details(t$summary("Alternatives / \u06af\u0632\u06cc\u0646\u0647\u200c\u0647\u0627"), t$ul(lapply(alternatives, t$li))))
}
rview_tradeoff <- function(scores, weights = rep(1, ncol(scores)), title = NULL) {
  if (is.null(title)) title <- "Trade-off arena / \u0645\u06cc\u062f\u0627\u0646 \u0645\u0635\u0627\u0644\u062d\u0647"
  if (!is.matrix(scores) || !is.numeric(scores) || is.complex(scores) || nrow(scores) < 2 || ncol(scores) < 1 || any(!is.finite(scores)) || any(scores < 0 | scores > 100) || is.null(rownames(scores)) || is.null(colnames(scores)) || anyNA(rownames(scores)) || anyNA(colnames(scores)) || anyDuplicated(rownames(scores)) || anyDuplicated(colnames(scores)) || any(!nzchar(rownames(scores))) || any(!nzchar(colnames(scores)))) stop("scores: named numeric matrix, 2+ alternatives, 0..100; higher is better.", call. = FALSE)
  if (!is.numeric(weights) || length(weights) != ncol(scores) || any(!is.finite(weights)) || any(weights < 0 | weights > 100)) stop("Invalid weights (0..100).", call. = FALSE)
  t <- htmltools::tags
  controls <- lapply(seq_len(ncol(scores)), function(j) t$label(class = "rvi-check", colnames(scores)[j], t$input(type = "range", class = "rvi-weight", min = 0, max = 100, step = "any", value = weights[j])))
  tab <- t$div(class = "rvi-scroll", t$table(class = "rvi-table", t$thead(t$tr(t$th("Alternative / \u06af\u0632\u06cc\u0646\u0647"), lapply(colnames(scores), t$th), t$th("Weighted score / \u0627\u0645\u062a\u06cc\u0627\u0632"))),
    t$tbody(lapply(seq_len(nrow(scores)), function(i) t$tr(class = "rvi-option", `data-rvi-name` = rownames(scores)[i], t$th(rownames(scores)[i], scope = "row"),
      lapply(scores[i, ], function(v) t$td(class = "rvi-score", `data-rvi-score` = as.character(v), v)), t$td(class = "rvi-total", if (sum(weights)) round(sum(scores[i, ] * weights)/sum(weights), 2) else "\u2014"))))))
  .rv_i_card("tradeoff", title, controls, tab, t$p(class = "rvi-output", role = "status", `aria-live` = "polite", "Adjust weights / \u0648\u0632\u0646\u200c\u0647\u0627 \u0631\u0627 \u062a\u063a\u06cc\u06cc\u0631 \u062f\u0647\u06cc\u062f"),
    t$small("Comparable benefit scores 0..100; weighted mean, not validated advice. / \u0627\u0645\u062a\u06cc\u0627\u0632 \u0647\u0645\u200c\u0645\u0642\u06cc\u0627\u0633 \u0628\u0627 \u0628\u06cc\u0634\u062a\u0631=\u0628\u0647\u062a\u0631\u061b \u0645\u06cc\u0627\u0646\u06af\u06cc\u0646 \u0648\u0632\u0646\u06cc\u060c \u0646\u0647 \u062a\u0648\u0635\u06cc\u0647\u0654 \u0645\u0639\u062a\u0628\u0631."), data = list(scores = scores, weights = weights))
}
rview_redacted_table <- function(x, remove, caption = NULL, interactive = FALSE) {
  if (is.null(caption)) caption <- "Public copy / \u0646\u0633\u062e\u0647\u0654 \u0639\u0645\u0648\u0645\u06cc"
  if (!is.data.frame(x) || anyDuplicated(names(x))) stop("x needs unique column names.", call. = FALSE)
  remove <- .rv_i_text(remove, "remove")
  if (any(!remove %in% names(x))) stop("Unknown columns.", call. = FALSE)
  keep <- setdiff(names(x), remove)
  if (!length(keep)) stop("At least one public column is required.", call. = FALSE)
  public <- x[keep]; rownames(public) <- NULL
  n <- rview_table(public, caption = caption, interactive = interactive)
  n$notes <- "Only selected columns/row names removed; not general anonymization. / \u0641\u0642\u0637 \u0633\u062a\u0648\u0646\u200c\u0647\u0627\u06cc \u0627\u0646\u062a\u062e\u0627\u0628\u06cc \u0648 \u0646\u0627\u0645 \u0631\u062f\u06cc\u0641 \u062d\u0630\u0641 \u0634\u062f\u0646\u062f\u061b \u0646\u0627\u0634\u0646\u0627\u0633\u200c\u0633\u0627\u0632\u06cc \u06a9\u0627\u0645\u0644 \u0646\u06cc\u0633\u062a."
  n
}
