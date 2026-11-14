\encoding{UTF-8}
\name{rview_missing_map}
\alias{rview_missing_map}
\title{Missing-data table (long form of rv_missing)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_missing_map", "desc")}}
\usage{
rview_missing_map(x, title = NULL)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_missing_map", "x")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_missing_map", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_missing_map", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_missing_map(data.frame(a = c(1, NA)))
}
