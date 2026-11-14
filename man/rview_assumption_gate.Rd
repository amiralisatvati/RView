\encoding{UTF-8}
\name{rview_assumption_gate}
\alias{rview_assumption_gate}
\title{Assumptions checklist (long form of rv_check)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_assumption_gate", "desc")}}
\usage{
rview_assumption_gate(
  assumptions,
  checked = rep(FALSE, length(assumptions)),
  title = NULL
)
}
\arguments{
\item{assumptions}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_assumption_gate", "assumptions")}}
\item{checked}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_assumption_gate", "checked")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_assumption_gate", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_assumption_gate", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_assumption_gate(c("Normal residuals", "Independent data"), checked = c(TRUE, FALSE))
}
