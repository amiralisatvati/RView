\encoding{UTF-8}
\name{rview_header}
\alias{rview_header}
\title{Report header}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_header", "desc")}}
\usage{
rview_header(
  layout = "website",
  style = "auto",
  motion = "static",
  topbar = TRUE,
  label = "RView Report",
  topbar_text = NULL,
  author_label = NULL,
  organization = NULL,
  department = NULL,
  report_number = NULL,
  classification = NULL,
  logo = NULL,
  logo_alt = NULL,
  avatar = NULL,
  avatar_alt = NULL,
  links = list(),
  show_date = TRUE,
  show_author = TRUE
)
}
\arguments{
\item{layout}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "layout")}}
\item{style}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "style")}}
\item{motion}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "motion")}}
\item{topbar}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "topbar")}}
\item{label}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "label")}}
\item{topbar_text}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "topbar_text")}}
\item{author_label}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "author_label")}}
\item{organization}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "organization")}}
\item{department}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "department")}}
\item{report_number}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "report_number")}}
\item{classification}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "classification")}}
\item{logo}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "logo")}}
\item{logo_alt}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "logo_alt")}}
\item{avatar}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "avatar")}}
\item{avatar_alt}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "avatar_alt")}}
\item{links}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "links")}}
\item{show_date}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "show_date")}}
\item{show_author}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_header", "show_author")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_header", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_header", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
h <- rview_header(layout = "formal", organization = "My University", report_number = "R-12")
cfg <- rview_config(header = h)
class(cfg)
}
