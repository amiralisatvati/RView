\encoding{UTF-8}
\name{rview_report}
\alias{rview_report}
\title{Report from several objects}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_report", "desc")}}
\usage{
rview_report(
  ...,
  title = "R Report",
  subtitle = NULL,
  author = NULL,
  theme = "light",
  direction = "auto",
  lang = "fa",
  config = list(),
  date = Sys.Date()
)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "...")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "title")}}
\item{subtitle}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "subtitle")}}
\item{author}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "author")}}
\item{theme}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "theme")}}
\item{direction}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "direction")}}
\item{lang}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "lang")}}
\item{config}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "config")}}
\item{date}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_report", "date")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_report", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rview_report(Data = head(mtcars), Summary = summary(mtcars$mpg), title = "Cars", lang = "en")
class(r)
}
