\encoding{UTF-8}
\name{rv_text}
\alias{rv_text}
\title{Add text}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_text", "desc")}}
\usage{
rv_text(text)
}
\arguments{
\item{text}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_text", "text")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_text", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rv(Intro = rv_text(c("First paragraph.", "Second paragraph.")), lang = "en")
class(r)
}
