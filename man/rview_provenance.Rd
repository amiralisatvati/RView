\encoding{UTF-8}
\name{rview_provenance}
\alias{rview_provenance}
\title{Data passport (long form of rv_source)}
\description{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_provenance", "desc")}}
\usage{
rview_provenance(source, steps, files = character(), title = NULL)
}
\arguments{
\item{source}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_provenance", "source")}}
\item{steps}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_provenance", "steps")}}
\item{files}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_provenance", "files")}}
\item{title}{\Sexpr[results=rd,stage=render]{RView:::.rd_arg("rview_provenance", "title")}}
}
\value{\Sexpr[results=rd,stage=render]{RView:::.rd_part("rview_provenance", "value")}}
\seealso{\code{\link{rv_help}}, \code{\link{rv_lang}}, \code{\link{rv}}, \code{\link{rv_save}}}
\examples{
rview_provenance("Clinic database", steps = c("Cleaned", "Merged"))
}
