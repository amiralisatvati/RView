\encoding{UTF-8}
\name{rv}
\alias{rv}
\title{Build a report in one step}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv", "desc")}}
\usage{
rv(
  ...,
  title = NULL,
  author = NULL,
  lang = "fa",
  theme = "light",
  config = list(),
  interactive = TRUE
)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "...")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "title")}}
\item{author}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "author")}}
\item{lang}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "lang")}}
\item{theme}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "theme")}}
\item{config}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "config")}}
\item{interactive}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv", "interactive")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rv(
  Data  = head(mtcars),
  Notes = "Light cars use less fuel.",
  title = "My first report", lang = "en"
)
class(r)

# Save it (to a temporary file here):
rv_save(r, tempfile(fileext = ".html"))
}
