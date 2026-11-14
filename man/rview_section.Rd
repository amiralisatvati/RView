\encoding{UTF-8}
\name{rview_section}
\alias{rview_section}
\title{Section (long form of rv_section)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_section", "desc")}}
\usage{
rview_section(title, ..., id = NULL)
}
\arguments{
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_section", "title")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_section", "...")}}
\item{id}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_section", "id")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_section", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_section("Results", rview_text("Done."), id = "results")
}
