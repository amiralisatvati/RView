# Run after installing this RView source package:
# source(system.file("examples", "real-analysis.R", package = "RView"), encoding = "UTF-8")
library(RView)
d <- datasets::mtcars
fit <- stats::lm(mpg ~ wt + hp, data = d)
ci <- stats::confint(fit)
r <- rv(
  Overview = rv_box(rv_text(paste("Cars:", nrow(d), "| mean mpg:", round(mean(d$mpg), 2))), type = "result"),
  Data = rv_table(data.frame(car = rownames(d), d, row.names = NULL)),
  Model = fit,
  Quality = rv_missing(d),
  Threshold = rv_threshold(d$mpg, cutoff = 20),
  Interval = rv_interval(unname(stats::coef(fit)["wt"]), ci["wt", 1], ci["wt", 2]),
  title = "Weight, horsepower and mpg", lang = "en")
# Export with a user-selected destination. No automatic overwrite.
out <- tempfile("rview-analysis-", fileext = ".html")
rv_save(r, out)
message(out)
# Optional author header: config = rview_config(header = rview_header(links = rview_author_links()))
