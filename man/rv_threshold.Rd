\encoding{UTF-8}
\name{rv_threshold}
\alias{rv_threshold}
\title{Threshold slider}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_threshold", "desc")}}
\usage{
rv_threshold(x, cutoff = 0, ...)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_threshold", "x")}}
\item{cutoff}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_threshold", "cutoff")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_threshold", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_threshold", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
th <- rv_threshold(mtcars$mpg, cutoff = 20)
class(th)
}
