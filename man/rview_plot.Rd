\encoding{UTF-8}
\name{rview_plot}
\alias{rview_plot}
\title{Add a plot}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_plot", "desc")}}
\usage{
rview_plot(
  plot,
  width = NULL,
  height = NULL,
  dpi = NULL,
  alt = NULL,
  caption = NULL,
  id = NULL
)
}
\arguments{
\item{plot}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "plot")}}
\item{width}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "width")}}
\item{height}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "height")}}
\item{dpi}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "dpi")}}
\item{alt}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "alt")}}
\item{caption}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "caption")}}
\item{id}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot", "id")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_plot", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_plot", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
h <- hist(mtcars$mpg, plot = FALSE)
p <- rview_plot(h, width = 6, height = 4, alt = "Histogram of mpg", caption = "Fuel use")
class(p)
}
