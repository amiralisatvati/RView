\encoding{UTF-8}
\name{rv_builder}
\alias{rv_builder}
\title{Make your own rv() with your defaults}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_builder", "desc")}}
\usage{
rv_builder(
  title = NULL,
  author = NULL,
  lang = "fa",
  theme = "light",
  config = list(),
  interactive = TRUE
)
}
\arguments{
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_builder", "title")}}
\item{author}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_builder", "author")}}
\item{lang}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_builder", "lang")}}
\item{theme}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_builder", "theme")}}
\item{config}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_builder", "config")}}
\item{interactive}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_builder", "interactive")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_builder", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
my_rv <- rv_builder(author = "Ali", lang = "en", theme = "ocean")
r <- my_rv(Data = head(mtcars), title = "Cars")
class(r)
}
