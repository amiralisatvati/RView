\encoding{UTF-8}
\name{rview_ref}
\alias{rview_ref}
\title{Link to a section, table, figure or formula}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_ref", "desc")}}
\usage{
rview_ref(id, label = NULL)
}
\arguments{
\item{id}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_ref", "id")}}
\item{label}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_ref", "label")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_ref", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
r <- rview_report(
  Data = rview_table(head(mtcars), caption = "Cars", id = "cars"),
  Text = rview_text("See the table above."),
  Link = rview_ref("cars"),
  lang = "en")
class(r)
}
