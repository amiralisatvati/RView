\encoding{UTF-8}
\name{rv_check}
\alias{rv_check}
\title{Assumptions checklist}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_check", "desc")}}
\usage{
rv_check(..., checked = NULL, title = NULL)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_check", "...")}}
\item{checked}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_check", "checked")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_check", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_check", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
ck <- rv_check("Residuals look normal", "Observations are independent", "No extreme outliers",
              checked = c(TRUE, FALSE, FALSE))
class(ck)
}
