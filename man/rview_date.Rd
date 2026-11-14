\encoding{UTF-8}
\name{rview_date}
\alias{rview_date}
\title{Format a date (Gregorian / Persian)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_date", "desc")}}
\usage{
rview_date(
  date = Sys.Date(),
  calendar = "both",
  digits = "persian",
  timezone = "Asia/Tehran"
)
}
\arguments{
\item{date}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_date", "date")}}
\item{calendar}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_date", "calendar")}}
\item{digits}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_date", "digits")}}
\item{timezone}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_date", "timezone")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_date", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_date(as.Date("2024-03-20"), calendar = "gregorian")
if (requireNamespace("stringi", quietly = TRUE)) rview_date(as.Date("2024-03-20"), "persian")
}
