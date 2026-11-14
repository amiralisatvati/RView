\encoding{UTF-8}
\name{rview_tradeoff}
\alias{rview_tradeoff}
\title{Weighted comparison (long form of rv_rank)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_tradeoff", "desc")}}
\usage{
rview_tradeoff(scores, weights = rep(1, ncol(scores)), title = NULL)
}
\arguments{
\item{scores}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_tradeoff", "scores")}}
\item{weights}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_tradeoff", "weights")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_tradeoff", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_tradeoff", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_tradeoff(rbind(A = c(x = 60, y = 80), B = c(x = 90, y = 40)))
}
