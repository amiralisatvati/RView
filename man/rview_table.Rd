\encoding{UTF-8}
\name{rview_table}
\alias{rview_table}
\title{Table with full control}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_table", "desc")}}
\usage{
rview_table(
  x,
  roles = NULL,
  caption = NULL,
  notes = character(),
  id = NULL,
  style = c("default", "academic", "minimal", "striped", "compact", "bordered"),
  interactive = FALSE,
  page_size = 10L,
  striped = TRUE,
  hover = TRUE,
  align = NULL,
  widths = NULL,
  header_groups = NULL
)
}
\arguments{
\item{x}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "x")}}
\item{roles}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "roles")}}
\item{caption}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "caption")}}
\item{notes}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "notes")}}
\item{id}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "id")}}
\item{style}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "style")}}
\item{interactive}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "interactive")}}
\item{page_size}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "page_size")}}
\item{striped}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "striped")}}
\item{hover}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "hover")}}
\item{align}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "align")}}
\item{widths}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "widths")}}
\item{header_groups}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_table", "header_groups")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_table", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_table", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
df <- data.frame(group = c("A", "B"), n = c(120, 98), p = c(0.0004, 0.2))
tb <- rview_table(df, roles = c(n = "count", p = "pvalue"),
                  caption = "Groups", id = "groups", interactive = TRUE)
r <- rview_report(Groups = tb, lang = "en")
class(r)
}
