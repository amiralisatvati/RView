\encoding{UTF-8}
\name{rv_diff}
\alias{rv_diff}
\title{What changed between two versions?}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_diff", "desc")}}
\usage{
rv_diff(old, new, ...)
}
\arguments{
\item{old}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_diff", "old")}}
\item{new}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_diff", "new")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_diff", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_diff", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
df <- rv_diff(old = c(mean = 10.2, sd = 2.1), new = c(mean = 10.9, sd = 2.1, n = 40), tolerance = 0.1)
}
