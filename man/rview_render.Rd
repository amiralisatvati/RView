\encoding{UTF-8}
\name{rview_render}
\alias{rview_render}
\title{Render one object to HTML}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_render", "desc")}}
\usage{
rview_render(x, config = list(), ...)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_render", "x")}}
\item{config}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_render", "config")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_render", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_render", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
html <- rview_render(head(mtcars))
inherits(html, "shiny.tag.list") || inherits(html, "shiny.tag")
}
