\encoding{UTF-8}
\name{rv_table}
\alias{rv_table}
\title{Add a table}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_table", "desc")}}
\usage{
rv_table(x, ..., interactive = TRUE)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_table", "x")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_table", "...")}}
\item{interactive}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_table", "interactive")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_table", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
t <- rv_table(head(iris), caption = "First rows", id = "iris")
r <- rv(Table = t, lang = "en")
class(r)
}
