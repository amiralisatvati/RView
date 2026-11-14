\encoding{UTF-8}
\name{rv_lang}
\alias{rv_lang}
\title{Choose the help language}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_lang", "desc")}}
\usage{
rv_lang(lang = NULL)
}
\arguments{
\item{lang}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_lang", "lang")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_lang", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_lang", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
old <- rv_lang("en")   # English help
rv_lang()              # "en"
rv_lang("fa")          # Persian help
rv_lang(old)           # go back
}
