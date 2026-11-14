\encoding{UTF-8}
\name{rview_tabs}
\alias{rview_tabs}
\title{Tabs (long form of rv_tabs)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_tabs", "desc")}}
\usage{
rview_tabs(..., labels = NULL, selected = 1L)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_tabs", "...")}}
\item{labels}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_tabs", "labels")}}
\item{selected}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_tabs", "selected")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_tabs", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_tabs(A = rview_text("one"), B = rview_text("two"))
}
