\encoding{UTF-8}
\name{rview_threshold_lab}
\alias{rview_threshold_lab}
\title{Threshold slider (long form of rv_threshold)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_threshold_lab", "desc")}}
\usage{
rview_threshold_lab(
  values,
  threshold = 0,
  min = NULL,
  max = NULL,
  step = NULL,
  title = NULL
)
}
\arguments{
\item{values}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_threshold_lab", "values")}}
\item{threshold}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_threshold_lab", "threshold")}}
\item{min}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_threshold_lab", "min")}}
\item{max}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_threshold_lab", "max")}}
\item{step}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_threshold_lab", "step")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_threshold_lab", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_threshold_lab", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_threshold_lab(mtcars$mpg, threshold = 20)
}
