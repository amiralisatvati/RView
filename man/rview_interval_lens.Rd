\encoding{UTF-8}
\name{rview_interval_lens}
\alias{rview_interval_lens}
\title{Interval view (long form of rv_interval)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_interval_lens", "desc")}}
\usage{
rview_interval_lens(
  estimate,
  lower,
  upper,
  reference = 0,
  title = NULL
)
}
\arguments{
\item{estimate}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_interval_lens", "estimate")}}
\item{lower}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_interval_lens", "lower")}}
\item{upper}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_interval_lens", "upper")}}
\item{reference}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_interval_lens", "reference")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_interval_lens", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_interval_lens", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_interval_lens(estimate = 1, lower = 0.5, upper = 1.6, reference = 0)
}
