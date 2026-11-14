\encoding{UTF-8}
\name{rv_help}
\alias{rv_help}
\title{Open the illustrated help guide}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_help", "desc")}}
\usage{
rv_help(topic = NULL, lang = NULL, open = interactive())
}
\arguments{
\item{topic}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_help", "topic")}}
\item{lang}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_help", "lang")}}
\item{open}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rv_help", "open")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_help", "value")}}
\details{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rv_help", "details")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
path <- rv_help("rv_table", lang = "en")   # writes the guide
file.exists(path)

# In your own session just run:
# rv_help()
}
