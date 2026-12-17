# RView 1.0.0 — release candidate

## فارسی

نویسنده: Amirali Satvati — دانشجوی کارشناسی آمار دانشگاه فردوسی مشهد.
علاقه‌مند به تحلیل داده، مدل‌سازی آماری و مصورسازی با R و Python.

این نسخه از فایل‌های اولیه و تغییرات ثبت‌شده در گفتگو بازسازی شده است؛
برابری بایت‌به‌بایت با آرشیوهای توسعه‌ای قبلی ادعا نمی‌شود.
شمارهٔ درخواستی 1.0.0 است، اما اجرای R و تأیید انتشار هنوز انجام نشده‌اند.

### استفاده

```r
install.packages(c("htmltools", "base64enc"))
install.packages(file.choose(), repos = NULL, type = "source")
library(RView)
r <- rv(Data = head(mtcars), Notes = "Review results", title = "My report")
rv_save(r, "report.html")
```

فقط RView نصب می‌شود؛ RViewEasy دیگر وابستگی نیست. توابع کوتاه و اصلی هر دو
داخل همین پکیج‌اند. در صورت نصب قبلی RViewEasy، آن را در نشست جدید بارگذاری نکنید.
نام‌های فارسی و انگلیسی آرگومان‌ها یکی نیستند: نام API انگلیسی می‌ماند؛
توضیح Help برای هر آرگومان فارسی و انگلیسی است. Help دوزبانه به معنی ترجمهٔ
کامل متن رابط HTML نیست. ?rv و ?rview_table را ببینید.

خروجی پیش‌فرض rv_save چندفایلی است؛ پوشهٔ assets را کنار HTML نگه دارید.
تک‌فایلی‌کردن وابستگی‌ها ممکن است به rmarkdown/Pandoc نیاز داشته باشد؛ منابع
شبکه‌ای مثل MathJax همچنان تضمین آفلاین ندارند. نمونهٔ واقعی در
inst/examples/real-analysis.R قرار دارد.

### راهنما (فارسی / انگلیسی)

```r
library(RView)
rv_lang("fa")        # یا "en": زبان همهٔ صفحه‌های راهنما
?rv_table            # راهنمای معمولی R، به زبان انتخابی شما
rv_help()            # راهنمای تصویری با جست‌وجو، مثال‌های قابل‌کپی و دکمهٔ تعویض زبان
rv_help("rv_table")  # پرش مستقیم به یک تابع
```

برای شروع فقط دو تابع لازم است: `rv()` و `rv_save()`. بقیه اختیاری‌اند. اگر زبان را انتخاب نکنید، روی
سیستم فارسی، راهنما فارسی و در غیر این صورت انگلیسی است. برای ماندگاری:
`options(RView.lang = "fa")` را در `.Rprofile` بگذارید. متن راهنما در `data-raw/parts/` است و با
`Rscript data-raw/help.R` دوباره ساخته می‌شود.

### نمونهٔ تحلیل MIC و گزارش زیستی

یک مثال آماده برای محاسبهٔ درصد مهار رشد، آزمون Welch با اصلاح Holm،
غربالگری کاندید MIC90 و ساخت گزارش فارسی HTML در مسیر
`inst/examples/mic-assay-rview-report.R` قرار دارد.

پس از نصب RView و وابستگی‌های مثال، اسکریپت را اجرا کنید:

```r
install.packages(c("readxl", "dplyr", "ggplot2"))
source(system.file("examples", "mic-assay-rview-report.R", package = "RView"),
       encoding = "UTF-8")
```

اسکریپت محل فایل اکسل خام را می‌پرسد و گزارش HTML و فایل‌های CSV را کنار
فایل ورودی ذخیره می‌کند. کاندید MIC90 فقط یک آستانهٔ غربالگری بر پایهٔ
میانگین مهار ۹۰ درصدی است و جایگزین تعیین MIC استاندارد نیست.

برای ساخت گزارش از خروجی‌های تحلیل خودتان نیز تابع عمومی `rview_mic_assay()`
در دسترس است؛ کافی است نمودار، جدول آزمون‌ها، جدول کاندید MIC90 و متن تفسیر
را به آن بدهید و شیء گزارش را با `rv_save()` ذخیره کنید.

### معرفی نویسنده

```r
rview_author("fa")
rview_author("en")
rview_author_links()
```

مشخصات نویسنده به گزارش سایر کاربران تحمیل نمی‌شود. افزودن لینک‌ها به هدر
اختیاری است: config=rview_config(header=rview_header(links=rview_author_links())).
املای فارسی نام خانوادگی تأیید نشده و حدس زده نشده است.

### دو مانع انتشار عمومی

1. ایمیل واقعی نگه‌دارنده هنوز داده نشده؛ DESCRIPTION عمداً از
   maintainer@example.invalid به‌عنوان جای‌نگهدار استفاده می‌کند.
2. مجوز اصلی/انتخاب مجوز تأیید نشده؛ LICENSE فعلی فقط اعلام توقف انتشار است،
   نه اعطای مجوز. پیش از انتشار باید جایگزین شود.

## English

RView integrates 30 original public functions, 10 Insight components,
18 short-interface helpers and two opt-in author profile helpers.
Load library(RView) only. No dependency on the separate RViewEasy package.

The requested version field is 1.0.0; this archive is a pre-release REVIEW BUILD,
not a certified release. It was reconstructed from the 13 supplied original
files and recorded development changes, not from the previous downloadable
archives. Placeholder maintainer email and unresolved licensing block public
publication. No new license for the original sources has been invented.

Website: https://amiralisatvati.github.io/
GitHub: https://github.com/amiralisatvati
LinkedIn: https://www.linkedin.com/in/amirali-satvati/

### Help in two languages

```r
rv_lang("en")        # or "fa": language of every help page
?rv_table            # normal R help, in your chosen language
rv_help()            # illustrated guide: search, copy-ready examples, Persian / English switch
rv_help("rv_table")  # jump straight to one function
```

Two functions are enough to start: `rv()` and `rv_save()`. Without a choice, help is Persian on a
Persian system and English otherwise. Keep it with `options(RView.lang = "fa")` in `.Rprofile`.
The help text lives in `data-raw/parts/`; rebuild it with `Rscript data-raw/help.R`.

### MIC assay report example

A ready-to-run example for growth-inhibition calculations, Welch tests with
Holm adjustment, provisional MIC90 screening, and a Persian HTML report is
available at `inst/examples/mic-assay-rview-report.R`.

After installing RView and the example dependencies, run:

```r
install.packages(c("readxl", "dplyr", "ggplot2"))
source(system.file("examples", "mic-assay-rview-report.R", package = "RView"),
       encoding = "UTF-8")
```

The script prompts for the raw workbook and saves the HTML report and CSV
outputs beside it. MIC90 is presented only as a 90%-mean-inhibition screening
threshold, not as a formal MIC endpoint.

For custom analyses, the exported `rview_mic_assay()` function can also
compose the report directly from a plot, statistics table, MIC90 table, and
written interpretation. Save the returned report with `rv_save()`.

### Limits

Claim status is supplied by the author, not fact-checked. Checkboxes do not
validate assumptions or persist. Threshold observations and tradeoff scores
are embedded in HTML. Interval bounds are supplied, not estimated. Weighted
means are not validated recommendations. MD5 is not authenticity proof.
Column omission is not general anonymization or a check of the entire report.
Inline math still has a block container. Not all interface strings are localized.

### Validation

Run on R 4.3.3 (Ubuntu): `R CMD build` (including the PDF manual), `R CMD check` with 0 errors,
0 warnings (1 NOTE: optional packages ragg, gt, gtsummary, htmlwidgets not installed on the test
machine), 846 testthat expectations in 42 test blocks, all examples, `tools::checkRd` and Rd rendering of all 64 pages
in both languages, JavaScript behavior tests (jsdom) for the help guide, and the Node DOM tests for
tables and Insight cards. NOT run: `--as-cran` (needs internet), tests with the optional packages
above, Pandoc single-file bundling, real-browser rendering and printing of reports.
See inst/release/PRE_RELEASE_REPORT.md and VALIDATION.json.

### Next checks on a machine with R

```r
install.packages(c("htmltools", "base64enc", "testthat"))
# Install the local archive, then:
library(RView)
stopifnot(as.character(packageVersion("RView")) == "1.0.0")
source(system.file("examples", "real-analysis.R", package = "RView"), encoding = "UTF-8")
# For full check, source inst/release/run-checks.R from the extracted source,
# or installed package, then select the archive when asked.
```

For development from an extracted source folder, testthat::test_local("RView").
The existing orphan test for an absent Markdown renderer was replaced by a test
of the actual HTML math renderer; no Markdown exporter is claimed.
