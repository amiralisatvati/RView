\encoding{UTF-8}
\name{rv_save}
\alias{rv_save}
\title{Save a report as HTML}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_save", "desc")}}
\usage{
rv_save(
  x,
  file = "report.html",
  single = FALSE,
  overwrite = FALSE,
  open = FALSE
)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_save", "x")}}
\item{file}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_save", "file")}}
\item{single}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_save", "single")}}
\item{overwrite}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_save", "overwrite")}}
\item{open}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_save", "open")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_save", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_save", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rv(Data = head(mtcars), title = "Cars", lang = "en")
out <- rv_save(r, tempfile(fileext = ".html"))
file.exists(out)
}
