\encoding{UTF-8}
\name{rv_rank}
\alias{rv_rank}
\title{Compare options with weights}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_rank", "desc")}}
\usage{
rv_rank(scores, weights = NULL, ...)
}
\arguments{
\item{scores}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_rank", "scores")}}
\item{weights}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_rank", "weights")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_rank", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_rank", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
s <- rbind(PlanA = c(cost = 70, speed = 40), PlanB = c(cost = 50, speed = 90))
rk <- rv_rank(s, weights = c(60, 40))
class(rk)
}
