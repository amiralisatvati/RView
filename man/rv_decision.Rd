\encoding{UTF-8}
\name{rv_decision}
\alias{rv_decision}
\title{Record a decision}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_decision", "desc")}}
\usage{
rv_decision(choice, why, revisit, alternatives, ...)
}
\arguments{
\item{choice}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_decision", "choice")}}
\item{why}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_decision", "why")}}
\item{revisit}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_decision", "revisit")}}
\item{alternatives}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_decision", "alternatives")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_decision", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_decision", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
dc <- rv_decision(
  choice = "Use a log transform",
  why = "Residuals were right-skewed",
  revisit = "If new data arrive",
  alternatives = c("Square root", "Robust regression"))
class(dc)
}
