# MIC assay report with RView
#
# Reads the raw OD workbook, calculates growth inhibition, performs Welch
# t-tests with Holm adjustment, screens provisional MIC90 candidates, and
# exports a Persian HTML report using RView.
#
# Required packages: RView, readxl, dplyr, ggplot2
# Optional for one-file HTML export: rmarkdown + Pandoc
# Run this script and select the workbook when prompted.

suppressPackageStartupMessages({
  library(RView)
  library(readxl)
  library(dplyr)
  library(ggplot2)
})

# 1. Input ---------------------------------------------------------------------
file <- file.choose()
if (!file.exists(file)) stop("The selected workbook does not exist.", call. = FALSE)
out_dir <- dirname(normalizePath(file, winslash = "/", mustWork = TRUE))

ctrl <- list(
  "S. aureus" = c(pos = 0.60, neg = 0.10),
  "B. cereus" = c(pos = 0.80, neg = 0.16)
)
sheets <- c("S. aureus" = 1, "B. cereus" = 2)
conc_nano <- c(16000, 8000, 4000, 2000, 1000, 500, 250, 125, 62.5, 31.25)
conc_cat  <- c(8000, 4000, 2000, 1000, 500, 250, 125, 62.5, 31.25, 15.625)
common <- intersect(conc_nano, conc_cat)
qc_conc <- 62.5

# 2. Helpers ------------------------------------------------------------------
inhibition <- function(x, blank, pos, neg) {
  den <- pos - neg
  if (any(!is.finite(den) | den <= 0)) {
    stop("Positive control must exceed negative control.", call. = FALSE)
  }
  pmin(pmax((1 - (x - blank) / den) * 100, 0), 100)
}

stars <- function(p) {
  dplyr::case_when(
    is.na(p) ~ "NA",
    p < 0.001 ~ "***",
    p < 0.01 ~ "**",
    p < 0.05 ~ "*",
    TRUE ~ "ns"
  )
}

safe_welch <- function(x, y) {
  x <- x[is.finite(x)]
  y <- y[is.finite(y)]
  if (length(x) < 2L || length(y) < 2L) return(NA_real_)
  tryCatch(stats::t.test(x, y, var.equal = FALSE)$p.value,
           error = function(e) NA_real_)
}

control_audit <- function(raw, rows, group, bacteria) {
  m <- as.matrix(raw[rows, 12:13])
  storage.mode(m) <- "numeric"
  data.frame(
    bacteria = bacteria,
    group = group,
    replicate = seq_len(nrow(m)),
    measured_positive = m[, 1],
    measured_negative = m[, 2],
    denominator = m[, 1] - m[, 2],
    valid = is.finite(m[, 1]) & is.finite(m[, 2]) & (m[, 1] > m[, 2])
  )
}

get_block <- function(raw, rows, blank_row, concs, group, bacteria, pos, neg) {
  if (nrow(raw) < max(rows, blank_row) || ncol(raw) < 13L) {
    stop("The sheet does not match the expected raw-data layout.", call. = FALSE)
  }
  m <- as.matrix(raw[rows, 2:11])
  storage.mode(m) <- "numeric"
  b <- as.numeric(raw[blank_row, 2:11])
  do.call(rbind, lapply(seq_along(concs), function(i) {
    data.frame(
      bacteria = bacteria, group = group, conc = concs[i],
      rep = seq_len(nrow(m)), od = as.numeric(m[, i]), blank = b[i],
      pos = unname(pos), neg = unname(neg)
    )
  }))
}

# 3. Import and calculate inhibition ------------------------------------------
all_results <- lapply(names(sheets), function(bact) {
  raw <- readxl::read_excel(
    file, sheet = unname(sheets[[bact]]), col_names = FALSE, skip = 2
  )
  nano <- get_block(raw, 1:3, 4, conc_nano, "Nano", bact,
                    ctrl[[bact]]["pos"], ctrl[[bact]]["neg"])
  cat_loaded <- get_block(raw, 6:8, 9, conc_cat, "Catechin-loaded", bact,
                          ctrl[[bact]]["pos"], ctrl[[bact]]["neg"])
  assay_data <- dplyr::bind_rows(nano, cat_loaded) %>%
    dplyr::mutate(inh = inhibition(od, blank, pos, neg))
  qc_data <- dplyr::bind_rows(
    control_audit(raw, 1:3, "Nano", bact),
    control_audit(raw, 6:8, "Catechin-loaded", bact)
  )
  list(data = assay_data, qc = qc_data)
})
dat <- dplyr::bind_rows(lapply(all_results, `[[`, "data"))
control_qc <- dplyr::bind_rows(lapply(all_results, `[[`, "qc"))

# 4. Descriptive summaries and Welch tests ------------------------------------
summ <- dat %>%
  dplyr::group_by(bacteria, conc, group) %>%
  dplyr::summarise(
    n = sum(is.finite(inh)),
    m = mean(inh, na.rm = TRUE),
    s = if (sum(is.finite(inh)) > 1L) stats::sd(inh, na.rm = TRUE) else NA_real_,
    .groups = "drop"
  ) %>%
  dplyr::mutate(conc_f = factor(conc, levels = common))

stat <- dat %>%
  dplyr::filter(conc %in% common) %>%
  dplyr::group_by(bacteria, conc) %>%
  dplyr::summarise(
    nano_mean = mean(inh[group == "Nano"], na.rm = TRUE),
    cat_mean = if (dplyr::first(conc) == qc_conc) NA_real_ else
      mean(inh[group == "Catechin-loaded"], na.rm = TRUE),
    p_raw = if (dplyr::first(conc) == qc_conc) NA_real_ else
      safe_welch(inh[group == "Nano"], inh[group == "Catechin-loaded"]),
    .groups = "drop"
  ) %>%
  dplyr::group_by(bacteria) %>%
  dplyr::mutate(
    p_holm = {
      adjusted <- rep(NA_real_, length(p_raw))
      eligible <- conc != qc_conc & is.finite(p_raw)
      adjusted[eligible] <- stats::p.adjust(p_raw[eligible], method = "holm")
      adjusted
    },
    sig = dplyr::case_when(
      conc == qc_conc ~ "QC",
      is.na(p_holm) ~ "NA",
      TRUE ~ stars(p_holm)
    ),
    qc_status = ifelse(conc == qc_conc,
                       "از آزمون تأییدی کنار گذاشته شد: بلانک مشکوک",
                       "بدون هشدار ثبت‌شده"),
    label = dplyr::case_when(
      conc == qc_conc ~ "QC",
      is.na(p_holm) ~ "NA",
      sig == "ns" ~ "ns",
      TRUE ~ paste0(sig, " | P=", format.pval(p_holm, digits = 3, eps = 0.001))
    ),
    conc_f = factor(conc, levels = common)
  ) %>%
  dplyr::ungroup() %>%
  dplyr::arrange(bacteria, dplyr::desc(conc))

# 5. Provisional MIC90 and sub-MIC --------------------------------------------
# Operational screen: lowest concentration with mean inhibition >= 90%.
# This is not a formal MIC endpoint. Only the Catechin-loaded 62.5 ug/mL
# observation is excluded pending verification of its recorded blank (1.177).
# Nano data at 62.5 ug/mL remain eligible because their separate blank is valid.
mic90 <- summ %>%
  dplyr::filter(!(group == "Catechin-loaded" & conc == qc_conc)) %>%
  dplyr::group_by(bacteria, group) %>%
  dplyr::summarise(
    MIC90_candidate = if (any(m >= 90, na.rm = TRUE)) {
      min(conc[is.finite(m) & m >= 90], na.rm = TRUE)
    } else NA_real_,
    threshold = "Mean inhibition >= 90%",
    .groups = "drop"
  )

sub_mic_summary <- summ %>%
  dplyr::left_join(mic90 %>% dplyr::select(bacteria, group, MIC90_candidate),
                   by = c("bacteria", "group")) %>%
  dplyr::filter(!is.na(MIC90_candidate), conc < MIC90_candidate,
                !(group == "Catechin-loaded" & conc == qc_conc)) %>%
  dplyr::arrange(bacteria, group, dplyr::desc(conc))

sub_mic_replicates <- dat %>%
  dplyr::left_join(mic90 %>% dplyr::select(bacteria, group, MIC90_candidate),
                   by = c("bacteria", "group")) %>%
  dplyr::filter(!is.na(MIC90_candidate), conc < MIC90_candidate,
                !(group == "Catechin-loaded" & conc == qc_conc)) %>%
  dplyr::arrange(bacteria, group, dplyr::desc(conc), rep)

# 6. Plot ---------------------------------------------------------------------
plot_summ <- summ %>%
  dplyr::filter(
    conc %in% common,
    !(group == "Catechin-loaded" & conc == qc_conc)
  )

p <- ggplot2::ggplot(
  plot_summ,
  ggplot2::aes(conc_f, m, fill = group)
) +
  ggplot2::geom_col(position = ggplot2::position_dodge(0.8), width = 0.72,
                    colour = "black", linewidth = 0.25) +
  ggplot2::geom_errorbar(
    ggplot2::aes(ymin = pmax(m - s, 0), ymax = pmin(m + s, 100)),
    position = ggplot2::position_dodge(0.8), width = 0.20,
    linewidth = 0.45, na.rm = TRUE
  ) +
  ggplot2::geom_text(
    data = stat, inherit.aes = FALSE,
    ggplot2::aes(conc_f, 106, label = label),
    size = 2.7, lineheight = 0.9, vjust = 0
  ) +
  ggplot2::facet_wrap(~bacteria, nrow = 1) +
  ggplot2::scale_fill_manual(
    values = c("Nano" = "#4C72B0", "Catechin-loaded" = "#DD8452")
  ) +
  ggplot2::scale_y_continuous(
    breaks = seq(0, 100, 20), limits = c(0, 125),
    expand = ggplot2::expansion(mult = c(0, 0))
  ) +
  ggplot2::labs(
    x = "Concentration (µg/mL)", y = "Growth inhibition (%)", fill = NULL,
    title = "MIC assay: Nano vs Catechin-loaded",
    subtitle = "Mean ± SD; Welch t-test; Holm-adjusted P-values",
    caption = "62.5 µg/mL catechin blank requires verification; point marked QC."
  ) +
  ggplot2::theme_classic(base_size = 11) +
  ggplot2::theme(
    legend.position = "top",
    strip.background = ggplot2::element_rect(fill = "white", colour = "black"),
    strip.text = ggplot2::element_text(face = "bold"),
    axis.text.x = ggplot2::element_text(angle = 40, hjust = 1),
    plot.title = ggplot2::element_text(face = "bold")
  )

# 7. Tables for RView ----------------------------------------------------------
stat_report <- data.frame(
  bacteria = stat$bacteria,
  concentration = stat$conc,
  nano_mean = stat$nano_mean,
  catechin_mean = stat$cat_mean,
  p_raw = stat$p_raw,
  p_holm = stat$p_holm,
  significance = stat$sig,
  qc_status = stat$qc_status,
  check.names = FALSE
)
names(stat_report) <- c(
  "باکتری", "غلظت (µg/mL)", "میانگین Nano (%)",
  "میانگین Catechin-loaded (%)", "P خام", "P اصلاح‌شده (Holm)",
  "معنی‌داری", "وضعیت کنترل کیفیت"
)
roles_stat <- stats::setNames(
  c("text", "estimate", "percent", "percent", "pvalue", "pvalue", "text", "text"),
  names(stat_report)
)

mic90_report <- data.frame(
  bacteria = mic90$bacteria,
  group = dplyr::recode(mic90$group, "Nano" = "نانو",
                        "Catechin-loaded" = "نانوذره بارگذاری‌شده با کاتچین"),
  candidate = mic90$MIC90_candidate,
  threshold = mic90$threshold,
  check.names = FALSE
)
names(mic90_report) <- c("باکتری", "نمونه", "کاندید MIC90 (µg/mL)", "معیار غربالگری")

sub_mic_report <- data.frame(
  bacteria = sub_mic_summary$bacteria,
  group = dplyr::recode(sub_mic_summary$group, "Nano" = "نانو",
                        "Catechin-loaded" = "نانوذره بارگذاری‌شده با کاتچین"),
  concentration = sub_mic_summary$conc,
  n = sub_mic_summary$n,
  mean_inhibition = sub_mic_summary$m,
  sd = sub_mic_summary$s,
  check.names = FALSE
)
names(sub_mic_report) <- c(
  "باکتری", "نمونه", "غلظت (µg/mL)", "تعداد تکرار",
  "میانگین مهار (%)", "انحراف معیار"
)
roles_sub <- stats::setNames(
  c("text", "text", "estimate", "count", "percent", "estimate"),
  names(sub_mic_report)
)

# 8. Automatically generated report text --------------------------------------
primary_sig <- stat %>%
  dplyr::filter(conc != qc_conc, !is.na(p_holm), p_holm < 0.05)
qc_rows <- stat %>% dplyr::filter(conc == qc_conc)

sig_text <- if (nrow(primary_sig)) {
  paste(vapply(seq_len(nrow(primary_sig)), function(i) {
    z <- primary_sig[i, ]
    higher <- if (z$cat_mean > z$nano_mean) "نمونه بارگذاری‌شده با کاتچین" else "نانوذره"
    sprintf(
      "%s در غلظت %s µg/mL: میانگین مهار Nano برابر %.2f%% و Catechin-loaded برابر %.2f%% بود؛ مهار بیشتر در گروه %s مشاهده شد (P اصلاح‌شده = %s).",
      z$bacteria, z$conc, z$nano_mean, z$cat_mean, higher,
      format.pval(z$p_holm, digits = 3, eps = 0.0001)
    )
  }, character(1)), collapse = "\n")
} else "پس از اصلاح Holm، اختلاف معنی‌داری در مقایسه‌های بدون هشدار کنترل کیفیت مشاهده نشد."

qc_result <- if (nrow(qc_rows)) {
  paste(vapply(seq_len(nrow(qc_rows)), function(i) {
    z <- qc_rows[i, ]
    sprintf(
      "در %s و غلظت 62.5 µg/mL به دلیل بلانک غیرعادی، آزمون مقایسه‌ای انجام نشد و P-value گزارش نمی‌شود؛ این مشاهده تا زمان بازبینی داده خام کنار گذاشته شده است.",
      z$bacteria
    )
  }, character(1)), collapse = "\n")
} else "غلظت 62.5 µg/mL برای کنترل کیفیت علامت‌گذاری شده است."

mic_text <- paste(vapply(seq_len(nrow(mic90)), function(i) {
  z <- mic90[i, ]
  group_name <- if (z$group == "Nano") "نانو" else "نانوذره بارگذاری‌شده با کاتچین"
  value <- if (is.na(z$MIC90_candidate)) "به آستانه 90 درصد نرسید" else paste0(z$MIC90_candidate, " µg/mL")
  paste0(z$bacteria, "، ", group_name, ": ", value)
}, character(1)), collapse = "؛ ")

summary_text <- c(
  "در این مطالعه، درصد مهار رشد دو باکتری B. cereus و S. aureus پس از مواجهه با نانوذره خالص (Nano) و نانوذره بارگذاری‌شده با کاتچین (Catechin-loaded) در غلظت‌های مختلف بررسی شد. نتایج به‌صورت میانگین ± انحراف معیار و با سه تکرار در هر گروه گزارش شده‌اند.",
  "مقایسه دو گروه در غلظت‌های مشترک با آزمون t ولچ انجام شد. برای کنترل خطای مقایسه‌های متعدد، مقادیر P با روش Holm درون هر باکتری و در میان 8 غلظت قابل ارزیابی اصلاح شدند. غلظت 62.5 به دلیل هشدار کنترل کیفیت از آزمون تأییدی کنار گذاشته شد.",
  paste0("نتیجه مقایسه‌های بدون هشدار کنترل کیفیت: ", sig_text),
  paste0("نتیجه غلظت دارای هشدار کنترل کیفیت: ", qc_result),
  paste0("کاندیدهای غربالگری بر اساس میانگین مهار حداقل 90 درصد: ", mic_text, ".")
)

method_text <- c(
  "درصد مهار رشد از رابطه (1 - (OD نمونه - OD بلانک) / (کنترل مثبت - کنترل منفی)) × 100 محاسبه شد. مقادیر نهایی به بازه صفر تا 100 درصد محدود شدند.",
  "مقایسه آماری برای 8 غلظت قابل ارزیابی در هر باکتری انجام شد. مقدار P در غلظت 62.5 µg/mL محاسبه نشد، زیرا بلانک گروه Catechin-loaded در این غلظت نیازمند تأیید است. اصلاح Holm فقط بر 8 مقایسه معتبر هر باکتری اعمال شد.",
  "برای بازتولید تحلیل قبلی، کنترل‌های ثابت استفاده شدند: برای S. aureus کنترل مثبت 0.60 و منفی 0.10؛ برای B. cereus کنترل مثبت 0.80 و منفی 0.16. مقادیر کنترل مثبت و منفی اندازه‌گیری‌شده در فایل خام نیز جداگانه ممیزی شده‌اند و در جدول کنترل کیفیت آمده‌اند. این مقادیر ثابت باید با پروتکل آزمایش تطبیق داده شوند.",
  "کاندید MIC90 در این گزارش، کمترین غلظتی است که میانگین مهار آن به 90 درصد یا بیشتر رسیده است. این شاخص غربالگری جایگزین تعیین MIC استاندارد بر پایه مهار قابل مشاهده رشد نیست."
)

quality_text <- c(
  "در فایل خام، مقدار بلانک نمونه Catechin-loaded در غلظت 62.5 µg/mL برابر 1.177 ثبت شده است که با مقادیر بلانک در غلظت‌های مجاور اختلاف زیادی دارد. فقط مشاهده Catechin-loaded در این غلظت از نمودار، آزمون مقایسه‌ای، اصلاح Holm، کاندید MIC90 و جدول زیر-MIC کنار گذاشته شده است؛ مشاهده Nano در همین غلظت با بلانک اختصاصی خود حفظ شده است.",
  "بنابراین برای مقایسه دو گروه در 62.5 µg/mL نتیجه معنی‌داری گزارش نمی‌شود. نتیجه آماری و غربالگری باید پس از تأیید بلانک و کنترل‌های آزمایشگاهی نهایی شوند.",
  "در تکرار سوم گروه Catechin-loaded برای S. aureus، کنترل مثبت اندازه‌گیری‌شده 0.546 و کنترل منفی 0.549 است؛ در نتیجه مخرج نرمال‌سازی منفی می‌شود. در این اسکریپت برای بازتولید تحلیل قبلی از کنترل‌های ثابت استفاده شده، اما این تکرار اندازه‌گیری‌شده باید پیش از تحلیل نهایی بررسی شود.",
  "این تحلیل از کنترل‌های ثابت تعیین‌شده در اسکریپت استفاده می‌کند و نه از کنترل‌های مستقل اندازه‌گیری‌شده برای هر تکرار. تغییر این فرض می‌تواند درصد مهار و نتایج بعدی را تغییر دهد."
)

# 9. Build the client-facing HTML report with RView ----------------------------
cfg <- rview_config(
  numbers = list(digits = 2, percent_digits = 1, p_digits = 5, p_threshold = 0.00001),
  tables = list(max_rows = 100, show_rownames = FALSE),
  document = list(toc = TRUE, number_sections = TRUE, density = "comfortable"),
  colors = list(primary = "#0f766e", accent = "#f59e0b"),
  header = rview_header(
    layout = "formal", label = "گزارش تحلیل آماری و زیستی",
    organization = "MIC Assay", department = "Nano vs Catechin-loaded",
    classification = "گزارش نتایج آزمایشگاهی", show_author = FALSE
  ),
  typography = list(family = "Vazirmatn", base_size = 16)
)

stat_table <- rview_table(
  stat_report, roles = roles_stat,
  caption = "مقایسه Nano و Catechin-loaded در غلظت‌های مشترک",
  style = "academic", interactive = TRUE, page_size = 10
)
mic_table <- rview_table(
  mic90_report,
  caption = "کاندید غربالگری بر اساس میانگین مهار حداقل 90 درصد",
  style = "academic", interactive = FALSE
)
sub_table <- if (nrow(sub_mic_report)) {
  rview_table(
    sub_mic_report, roles = roles_sub,
    caption = "خلاصه مهار در غلظت‌های پایین‌تر از کاندید MIC90",
    style = "academic", interactive = TRUE, page_size = 10
  )
} else {
  rv_text("برای گروه‌هایی که کاندید MIC90 ندارند، غلظت زیر-MIC بر اساس این آستانه قابل محاسبه نیست.")
}

control_report <- data.frame(
  bacteria = control_qc$bacteria,
  group = control_qc$group,
  replicate = control_qc$replicate,
  positive_OD = control_qc$measured_positive,
  negative_OD = control_qc$measured_negative,
  denominator = control_qc$denominator,
  status = ifelse(control_qc$valid, "قابل قبول", "نامعتبر؛ بازبینی شود"),
  check.names = FALSE
)
names(control_report) <- c(
  "باکتری", "گروه", "تکرار", "کنترل مثبت (OD)",
  "کنترل منفی (OD)", "اختلاف کنترل‌ها", "وضعیت"
)

items <- list(
  "خلاصه اجرایی" = rv_box(rv_text(summary_text), type = "result", title = "خلاصه نتایج"),
  "نمودار مهار رشد" = rview_plot(
    p, width = 11, height = 6.5, dpi = 220,
    alt = "مقایسه درصد مهار رشد Nano و Catechin-loaded در دو باکتری",
    caption = "میانگین ± انحراف معیار؛ آزمون Welch و مقادیر P اصلاح‌شده با Holm"
  ),
  "نتایج آزمون آماری" = stat_table,
  "ممیزی کنترل‌های آزمایش" = rview_table(
    control_report,
    caption = "کنترل‌های مثبت و منفی اندازه‌گیری‌شده در فایل خام؛ ممیزی مستقل از کنترل‌های ثابت",
    style = "academic", interactive = FALSE
  ),
  "غربالگری MIC90" = mic_table,
  "غلظت‌های زیر کاندید" = sub_table,
  "روش محاسبه" = rv_text(method_text),
  "محدودیت‌ها و کنترل کیفیت" = rv_box(
    rv_text(quality_text), type = "warning",
    title = "موارد لازم برای تأیید پیش از نتیجه‌گیری نهایی"
  )
)

report <- do.call(rv, c(items, list(
  title = "گزارش آزمون مهار رشد باکتریایی (MIC Assay)",
  author = NULL, lang = "fa", theme = "light", config = cfg,
  interactive = FALSE
)))

# 10. Export ------------------------------------------------------------------
report_file <- file.path(out_dir, "MIC_Assay_RView_Report.html")
assets_before <- list.dirs(out_dir, recursive = FALSE, full.names = TRUE)
has_pandoc <- requireNamespace("rmarkdown", quietly = TRUE) &&
  isTRUE(rmarkdown::pandoc_available())

rv_save(report, file = report_file, single = has_pandoc,
        overwrite = TRUE, open = TRUE)

write.csv(dat, file.path(out_dir, "MIC_replicate_data.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
write.csv(stat, file.path(out_dir, "MIC_statistics.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
write.csv(control_qc, file.path(out_dir, "MIC_control_quality.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
write.csv(mic90, file.path(out_dir, "MIC90_screening_candidates.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
write.csv(sub_mic_summary, file.path(out_dir, "Sub_MIC_summary.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
write.csv(sub_mic_replicates, file.path(out_dir, "Sub_MIC_replicates.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")

cat("\nRView report saved to:\n", normalizePath(report_file, winslash = "/", mustWork = TRUE), "\n")
if (!has_pandoc) {
  assets_after <- list.dirs(out_dir, recursive = FALSE, full.names = TRUE)
  new_assets <- setdiff(assets_after, assets_before)
  if (length(new_assets)) {
    cat("\nSend the HTML file together with this assets folder:\n",
        paste(new_assets, collapse = "\n"), "\n")
  }
  cat("\nFor a single-file HTML, install rmarkdown and Pandoc, then run again.\n")
}
cat("\nAnalysis CSV files were also saved in:\n", out_dir, "\n")
