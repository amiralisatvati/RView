\encoding{UTF-8}
\name{rview_options}
\alias{rview_options}
\title{Session-wide defaults}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_options", "desc")}}
\usage{
rview_options(...)
}
\arguments{
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_options", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_options", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
old <- getOption("RView")
rview_options(digits = 2)
cur <- rview_options()
cur$numbers$digits
options(RView = old)   # restore
}
