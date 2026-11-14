\encoding{UTF-8}
\name{rview_themes}
\alias{rview_themes}
\title{List the color themes}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_themes", "desc")}}
\usage{
rview_themes()
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_themes", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rv(Data = head(mtcars), theme = rview_themes()[2], lang = "en")
}
