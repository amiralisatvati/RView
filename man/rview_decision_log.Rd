\encoding{UTF-8}
\name{rview_decision_log}
\alias{rview_decision_log}
\title{Decision card (long form of rv_decision)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_decision_log", "desc")}}
\usage{
rview_decision_log(
  decision,
  alternatives,
  rationale,
  revisit,
  title = NULL
)
}
\arguments{
\item{decision}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_decision_log", "decision")}}
\item{alternatives}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_decision_log", "alternatives")}}
\item{rationale}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_decision_log", "rationale")}}
\item{revisit}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_decision_log", "revisit")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_decision_log", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_decision_log", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_decision_log(
  "Log transform",
  alternatives = "None",
  rationale = "Skewed residuals",
  revisit = "Next quarter"
)
}
