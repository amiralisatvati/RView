\encoding{UTF-8}
\name{rview_math}
\alias{rview_math}
\title{Add a formula}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_math", "desc")}}
\usage{
rview_math(latex, display = TRUE, id = NULL, caption = NULL)
}
\arguments{
\item{latex}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_math", "latex")}}
\item{display}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_math", "display")}}
\item{id}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_math", "id")}}
\item{caption}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_math", "caption")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_math", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
m <- rview_math("\\\\bar{x} = \\\\frac{1}{n}\\\\sum_{i=1}^{n} x_i", id = "mean", caption = "Sample mean")
class(m)
}
