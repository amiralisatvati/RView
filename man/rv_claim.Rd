\encoding{UTF-8}
\name{rv_claim}
\alias{rv_claim}
\title{Claim and its evidence}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_claim", "desc")}}
\usage{
rv_claim(text, evidence, against = character(), ...)
}
\arguments{
\item{text}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_claim", "text")}}
\item{evidence}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_claim", "evidence")}}
\item{against}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_claim", "against")}}
\item{\dots}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_claim", "...")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_claim", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
cl <- rv_claim("Heavier cars use more fuel",
  evidence = c("Correlation of mpg and weight is -0.87"),
  against = "Engine type also matters",
  status = "supported")
class(cl)
}
