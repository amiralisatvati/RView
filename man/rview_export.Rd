\encoding{UTF-8}
\name{rview_export}
\alias{rview_export}
\title{Save and open (long form)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_export", "desc")}}
\usage{
rview_export(
  report,
  file = NULL,
  self_contained = TRUE,
  overwrite = FALSE,
  open_output = interactive()
)
}
\arguments{
\item{report}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_export", "report")}}
\item{file}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_export", "file")}}
\item{self_contained}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_export", "self_contained")}}
\item{overwrite}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_export", "overwrite")}}
\item{open_output}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_export", "open_output")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_export", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rview_report(Data = head(mtcars), lang = "en")
out <- rview_export(r, tempfile(fileext = ".html"), self_contained = FALSE, open_output = FALSE)
file.exists(out)
}
