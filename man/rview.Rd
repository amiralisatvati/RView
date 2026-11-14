\encoding{UTF-8}
\name{rview}
\alias{rview}
\title{Report from one object}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview", "desc")}}
\usage{
rview(
  x,
  title = "R Output",
  subtitle = NULL,
  author = NULL,
  theme = "light",
  direction = "auto",
  lang = "fa",
  section_title = NULL,
  config = list(),
  date = Sys.Date()
)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "x")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "title")}}
\item{subtitle}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "subtitle")}}
\item{author}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "author")}}
\item{theme}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "theme")}}
\item{direction}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "direction")}}
\item{lang}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "lang")}}
\item{section_title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "section_title")}}
\item{config}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "config")}}
\item{date}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview", "date")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
fit <- lm(mpg ~ wt, data = mtcars)
r <- rview(fit, title = "Simple regression", lang = "en")
class(r)
}
