\encoding{UTF-8}
\name{rview_box}
\alias{rview_box}
\title{Box (long form of rv_box)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_box", "desc")}}
\usage{
rview_box(
  ...,
  title = NULL,
  type = "info",
  color = NULL,
  icon = NULL,
  background = NULL,
  collapsible = FALSE,
  open = TRUE
)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "...")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "title")}}
\item{type}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "type")}}
\item{color}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "color")}}
\item{icon}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "icon")}}
\item{background}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "background")}}
\item{collapsible}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "collapsible")}}
\item{open}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_box", "open")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_box", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_box(rview_text("Remember to check the data."), type = "tip", collapsible = TRUE)
}
