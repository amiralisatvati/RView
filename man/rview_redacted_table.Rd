\encoding{UTF-8}
\name{rview_redacted_table}
\alias{rview_redacted_table}
\title{Public table copy (long form of rv_public)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_redacted_table", "desc")}}
\usage{
rview_redacted_table(x, remove, caption = NULL, interactive = FALSE)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_redacted_table", "x")}}
\item{remove}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_redacted_table", "remove")}}
\item{caption}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_redacted_table", "caption")}}
\item{interactive}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_redacted_table", "interactive")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_redacted_table", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_redacted_table(data.frame(id = 1:2, score = c(5, 6)), remove = "id")
}
