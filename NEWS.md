# RView 1.0.0 (pre-release review build)

## Help system (new)

- `rv_lang("fa" / "en")` switches every help page (`?rv`, `?rv_table`, ...) between Persian and English.
  Default: Persian on Persian systems, English elsewhere. Keep it with `options(RView.lang = "fa")`.
- `rv_help()` opens an illustrated, searchable HTML guide with a Persian / English switch, dark mode,
  copy buttons and runnable examples. `rv_help("rv_table")` jumps to one function.
- All 62 help pages were rewritten: one language per view, a specific sentence for each of the
  122 argument names, and examples that run in `R CMD check`.
- Help text lives in `data-raw/parts/*.R`; `Rscript data-raw/help.R` rebuilds `R/sysdata.rda` and `man/`.

## Fixes

- R code is now pure ASCII (`R CMD check` WARNING removed); Persian strings use `\u` escapes.
- Persian default arguments were removed from function signatures (`title`, `alt`, `logo_alt`...):
  they are now `NULL` and resolved inside the function, so `rv(lang = "en")` gets the title "Report"
  and plot / logo alt text follows the report language. This also keeps the PDF manual buildable.
- A recorded plot made on a png()/pdf() device without `dev.control("enable")` now explains the fix.
- Test fixed: it recorded an empty plot in non-interactive sessions.

## Earlier in this build

- Integrated 18 short rv helpers; removed the separate Easy package dependency.
- Included ten Insight constructors and local interaction assets.
- Added opt-in bilingual author profile and links.
- Added bilingual help for all 60 exports and all 122 distinct parameter names.
- Repaired DOM sorting, raw decimal/date/Infinity sorting, grouped-header indices,
  truncated-search disclosure, stripe/hover CSS, grouped sticky headers, print
  handling, repeated tab conversion and nested tab control selection.
- Duplicate table names now error rather than silently repeating a column.
- Synthetic row-name headings avoid collisions with existing column names.
- R tests (testthat) pass on R 4.3.3; Node mock-DOM tests pass.
- Maintainer email, license and R/browser checks remain publication blockers.
