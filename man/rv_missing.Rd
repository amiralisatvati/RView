\encoding{UTF-8}
\name{rv_missing}
\alias{rv_missing}
\title{Where is data missing?}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_missing", "desc")}}
\usage{
rv_missing(x, ...)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_missing", "x")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_missing", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_missing", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
d <- data.frame(a = c(1, NA, 3), b = c("x", "y", NA))
ms <- rv_missing(d)
class(ms)
}
