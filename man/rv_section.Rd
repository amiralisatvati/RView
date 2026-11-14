\encoding{UTF-8}
\name{rv_section}
\alias{rv_section}
\title{Group content into a section}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_section", "desc")}}
\usage{
rv_section(title, ...)
}
\arguments{
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_section", "title")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_section", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_section", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
s <- rv_section("Results", rv_text("All good."), rv_section("Details", rv_text("More...")))
r <- rv(s, lang = "en")
class(r)
}
