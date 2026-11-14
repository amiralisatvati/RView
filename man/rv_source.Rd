\encoding{UTF-8}
\name{rv_source}
\alias{rv_source}
\title{Data passport}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_source", "desc")}}
\usage{
rv_source(source, steps, ...)
}
\arguments{
\item{source}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_source", "source")}}
\item{steps}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_source", "steps")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_source", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_source", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
src <- rv_source("Survey 2024, exported from the clinic database",
  steps = c("Removed duplicate IDs", "Dropped rows with missing age"))
class(src)
}
