\encoding{UTF-8}
\name{rview_content}
\alias{rview_content}
\title{How objects are converted (S3 generic)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_content", "desc")}}
\usage{
rview_content(x, config = rview_options(), ...)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_content", "x")}}
\item{config}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_content", "config")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_content", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_content", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
node <- rview_content(head(mtcars))
class(node)
}
