\encoding{UTF-8}
\name{rview_config}
\alias{rview_config}
\title{Report settings}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_config", "desc")}}
\usage{
rview_config(
  numbers = list(),
  tables = list(),
  plots = list(),
  document = list(),
  colors = list(),
  footer = list(),
  math = list(),
  header = list(),
  typography = list(),
  dates = list()
)
}
\arguments{
\item{numbers}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "numbers")}}
\item{tables}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "tables")}}
\item{plots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "plots")}}
\item{document}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "document")}}
\item{colors}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "colors")}}
\item{footer}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "footer")}}
\item{math}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "math")}}
\item{header}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "header")}}
\item{typography}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "typography")}}
\item{dates}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_config", "dates")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_config", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_config", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
cfg <- rview_config(
  numbers = list(digits = 3),
  document = list(toc = FALSE),
  colors = list(primary = "#7c3aed"))
r <- rv(Data = head(mtcars), config = cfg, lang = "en")
class(r)
}
