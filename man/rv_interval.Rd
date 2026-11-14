\encoding{UTF-8}
\name{rv_interval}
\alias{rv_interval}
\title{Estimate with its interval}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_interval", "desc")}}
\usage{
rv_interval(value, low, high, reference = 0, ...)
}
\arguments{
\item{value}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_interval", "value")}}
\item{low}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_interval", "low")}}
\item{high}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_interval", "high")}}
\item{reference}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_interval", "reference")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_interval", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_interval", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
fit <- lm(mpg ~ wt, data = mtcars)
ci <- confint(fit)["wt", ]
iv <- rv_interval(coef(fit)[["wt"]], ci[[1]], ci[[2]], reference = 0)
class(iv)
}
