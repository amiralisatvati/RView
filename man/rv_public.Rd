\encoding{UTF-8}
\name{rv_public}
\alias{rv_public}
\title{Public copy of a table}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_public", "desc")}}
\usage{
rv_public(x, hide, ...)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_public", "x")}}
\item{hide}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_public", "hide")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_public", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_public", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
d <- data.frame(id = 1:3, name = c("A", "B", "C"), score = c(5, 7, 6))
pb <- rv_public(d, hide = c("id", "name"))
class(pb)
}
