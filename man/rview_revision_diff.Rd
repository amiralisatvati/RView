\encoding{UTF-8}
\name{rview_revision_diff}
\alias{rview_revision_diff}
\title{Version comparison (long form of rv_diff)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_revision_diff", "desc")}}
\usage{
rview_revision_diff(before, after, tolerance = 0, title = NULL)
}
\arguments{
\item{before}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_revision_diff", "before")}}
\item{after}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_revision_diff", "after")}}
\item{tolerance}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_revision_diff", "tolerance")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_revision_diff", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_revision_diff", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_revision_diff(c(a = 1, b = 2), c(a = 1, b = 3))
}
