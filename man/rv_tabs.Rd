\encoding{UTF-8}
\name{rv_tabs}
\alias{rv_tabs}
\title{Show content in tabs}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_tabs", "desc")}}
\usage{
rv_tabs(...)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_tabs", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_tabs", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
tabs <- rv_tabs(Cars = head(mtcars), Flowers = head(iris))
r <- rv(Compare = tabs, lang = "en")
class(r)
}
