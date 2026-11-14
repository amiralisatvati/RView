\encoding{UTF-8}
\name{theme_rview}
\alias{theme_rview}
\title{Matching ggplot2 theme}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("theme_rview", "desc")}}
\usage{
theme_rview(
  base_size = 12,
  base_family = "Vazirmatn",
  primary = "#0f766e"
)
}
\arguments{
\item{base_size}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("theme_rview", "base_size")}}
\item{base_family}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("theme_rview", "base_family")}}
\item{primary}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("theme_rview", "primary")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("theme_rview", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
if (requireNamespace("ggplot2", quietly = TRUE)) {
  p <- ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) + ggplot2::geom_point() + theme_rview()
  class(p)
}
}
