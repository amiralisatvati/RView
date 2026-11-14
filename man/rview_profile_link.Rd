\encoding{UTF-8}
\name{rview_profile_link}
\alias{rview_profile_link}
\title{Link button for the header}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_profile_link", "desc")}}
\usage{
rview_profile_link(label, href, type = "custom", new_tab = TRUE)
}
\arguments{
\item{label}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_profile_link", "label")}}
\item{href}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_profile_link", "href")}}
\item{type}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_profile_link", "type")}}
\item{new_tab}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_profile_link", "new_tab")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_profile_link", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
lk <- rview_profile_link("My site", "https://example.org", type = "website")
h <- rview_header(links = list(lk))
class(h)
}
