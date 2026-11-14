\encoding{UTF-8}
\name{rview_claim}
\alias{rview_claim}
\title{Claim card (long form of rv_claim)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_claim", "desc")}}
\usage{
rview_claim(
  claim,
  evidence,
  counterevidence = character(),
  status = c("unverified", "supported", "mixed"),
  title = NULL
)
}
\arguments{
\item{claim}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_claim", "claim")}}
\item{evidence}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_claim", "evidence")}}
\item{counterevidence}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_claim", "counterevidence")}}
\item{status}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_claim", "status")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_claim", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_claim", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_claim("It works", evidence = "Tests pass", status = "supported")
}
