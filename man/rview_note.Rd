\encoding{UTF-8}
\name{rview_note}
\alias{rview_note}
\title{Quick note or warning}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_note", "desc")}}
\usage{
rview_note(text, type = "info")
}
\arguments{
\item{text}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_note", "text")}}
\item{type}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_note", "type")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_note", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
n <- rview_note("Data collected in 2024.", type = "warning")
}
