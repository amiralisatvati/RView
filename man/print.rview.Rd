\encoding{UTF-8}
\name{print.rview}
\alias{print.rview}
\title{Preview a report}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("print.rview", "desc")}}
\usage{\method{print}{rview}(x, ...)}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("print.rview", "x")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("print.rview", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("print.rview", "value")}}
\examples{
r <- rv(Data = head(mtcars), lang = "en")
# print(r)   # opens the preview
}
