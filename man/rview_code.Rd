\encoding{UTF-8}
\name{rview_code}
\alias{rview_code}
\title{Show a code block}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_code", "desc")}}
\usage{
rview_code(code, language = "r", copy = TRUE, title = NULL)
}
\arguments{
\item{code}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_code", "code")}}
\item{language}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_code", "language")}}
\item{copy}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_code", "copy")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_code", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_code", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
cb <- rview_code("fit <- lm(mpg ~ wt, data = mtcars)", title = "Model")
class(cb)
}
