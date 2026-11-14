\encoding{UTF-8}
\name{rview_add}
\alias{rview_add}
\title{Add a section to a report}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_add", "desc")}}
\usage{
rview_add(report, x, title = NULL)
}
\arguments{
\item{report}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_add", "report")}}
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_add", "x")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_add", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_add", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rview_report(Data = head(mtcars), lang = "en")
r <- rview_add(r, summary(mtcars$mpg), title = "Summary")
length(r$sections)
}
