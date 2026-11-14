\encoding{UTF-8}
\name{rview_plot_grid}
\alias{rview_plot_grid}
\title{Several plots side by side}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_plot_grid", "desc")}}
\usage{
rview_plot_grid(..., columns = 2L, title = NULL)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot_grid", "...")}}
\item{columns}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot_grid", "columns")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_plot_grid", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_plot_grid", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
g <- rview_plot_grid(hist(mtcars$mpg, plot = FALSE), hist(mtcars$wt, plot = FALSE), columns = 2)
class(g)
}
