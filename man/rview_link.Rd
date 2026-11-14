\encoding{UTF-8}
\name{rview_link}
\alias{rview_link}
\title{Add a link}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_link", "desc")}}
\usage{
rview_link(label, href, new_tab = FALSE)
}
\arguments{
\item{label}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_link", "label")}}
\item{href}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_link", "href")}}
\item{new_tab}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_link", "new_tab")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_link", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
l <- rview_link("R project", "https://www.r-project.org/", new_tab = TRUE)
}
