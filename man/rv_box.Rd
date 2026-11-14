\encoding{UTF-8}
\name{rv_box}
\alias{rv_box}
\title{Add a colored box}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_box", "desc")}}
\usage{
rv_box(..., type = "info")
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_box", "...")}}
\item{type}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_box", "type")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_box", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
b <- rv_box(rv_text("Check the residuals first."), type = "warning", title = "Careful")
r <- rv(Notes = b, lang = "en")
class(r)
}
