\encoding{UTF-8}
\name{rview_save}
\alias{rview_save}
\title{Save a report (long form)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_save", "desc")}}
\usage{
rview_save(report, file, self_contained = TRUE, overwrite = FALSE)
}
\arguments{
\item{report}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_save", "report")}}
\item{file}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_save", "file")}}
\item{self_contained}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_save", "self_contained")}}
\item{overwrite}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_save", "overwrite")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_save", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rview_report(Data = head(mtcars), lang = "en")
out <- rview_save(r, tempfile(fileext = ".html"), self_contained = FALSE)
file.exists(out)
}
