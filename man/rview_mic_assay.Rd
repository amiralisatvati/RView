\encoding{UTF-8}
\name{rview_mic_assay}
\alias{rview_mic_assay}
\title{Build a MIC assay report}
\description{
Build a client-facing RView report from a MIC assay analysis. The report
combines a growth-inhibition plot, group-comparison statistics, provisional
MIC90 screening, optional sub-MIC and control-quality tables, and narrative
interpretation.\cr\strong{فارسی:} این تابع نمودار، جدول‌های آماری و MIC90، ممیزی کنترل‌ها
و متن تفسیر را در یک گزارش HTML فارسی یا انگلیسی ترکیب می‌کند.
}
\usage{
rview_mic_assay(
  plot,
  statistics,
  mic90,
  summary_text,
  method_text,
  quality_text,
  sub_mic = NULL,
  control_qc = NULL,
  statistics_roles = NULL,
  sub_mic_roles = NULL,
  control_qc_roles = NULL,
  title = "MIC assay report",
  author = NULL,
  lang = "fa",
  theme = "light",
  config = list(),
  plot_width = 11,
  plot_height = 6.5,
  plot_dpi = 220,
  plot_caption = NULL,
  interactive = FALSE,
  page_size = 10L
)
}
\arguments{
\item{plot}{A supported plot object, such as a ggplot object, recorded plot, or histogram.}
\item{statistics}{A data frame containing group-comparison statistics.}
\item{mic90}{A data frame containing provisional MIC90 screening results.}
\item{summary_text}{Character paragraphs for the executive summary.}
\item{method_text}{Character paragraphs describing the analysis methods.}
\item{quality_text}{Character paragraphs describing limitations and quality-control findings.}
\item{sub_mic}{Optional data frame containing summaries for concentrations below the candidate MIC90.}
\item{control_qc}{Optional data frame auditing measured positive and negative control wells.}
\item{statistics_roles}{Optional named vector assigning RView display roles to columns in \code{statistics}.}
\item{sub_mic_roles}{Optional named vector assigning RView display roles to columns in \code{sub_mic}.}
\item{control_qc_roles}{Optional named vector assigning RView display roles to columns in \code{control_qc}.}
\item{title}{Report title.}
\item{author}{Optional report author.}
\item{lang}{Report language. Persian is the default.}
\item{theme}{An RView theme.}
\item{config}{An optional RView configuration list.}
\item{plot_width}{Plot width in inches.}
\item{plot_height}{Plot height in inches.}
\item{plot_dpi}{Plot resolution in dots per inch.}
\item{plot_caption}{Optional caption displayed below the plot.}
\item{interactive}{Whether report tables should be interactive.}
\item{page_size}{Number of rows per interactive table page.}
}
\value{
An object of class \code{rview}, ready to be displayed or saved with
\code{rv_save()}.
}
\details{
The function composes report sections using RView's existing report,
table, plot, and callout components. It does not calculate inhibition,
perform statistical tests, or estimate MIC values; those analyses must be
provided in the supplied data frames and narrative text. MIC90 values should
be labeled as provisional screening candidates when based on an operational
mean-inhibition threshold rather than a formal MIC endpoint.\cr\strong{فارسی:}
محاسبات مهار رشد، آزمون آماری و تعیین MIC در این تابع انجام نمی‌شوند؛ خروجی این
تحلیل‌ها باید به‌صورت جدول و متن به تابع داده شوند. کاندید MIC90 نیز باید به‌عنوان
شاخص غربالگری موقت گزارش شود.
}
\seealso{\code{\link{rv}}, \code{\link{rv_save}}, \code{\link{rview_plot}},
\code{\link{rview_table}}, \code{\link{rview_report}}}
\examples{
if (requireNamespace("ggplot2", quietly = TRUE)) {
  p <- ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) +
    ggplot2::geom_point()
  s <- data.frame(
    Comparison = "Nano vs loaded",
    Mean_Nano = 42,
    Mean_Loaded = 71,
    P_adjusted = 0.032
  )
  m <- data.frame(
    Bacteria = "Example",
    Group = "Loaded",
    MIC90_candidate = 500
  )
  r <- rview_mic_assay(
    plot = p,
    statistics = s,
    mic90 = m,
    summary_text = "The loaded formulation had higher mean inhibition.",
    method_text = "Welch tests were adjusted with Holm correction.",
    quality_text = "Review all flagged blanks before final interpretation.",
    lang = "en"
  )
  class(r)
}
}
