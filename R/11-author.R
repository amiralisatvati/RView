rview_author <- function(lang = c("fa", "en")) {
  lang <- match.arg(lang)
  list(name = "Amirali Satvati",
    biography = if (lang == "fa") "\u062f\u0627\u0646\u0634\u062c\u0648\u06cc \u06a9\u0627\u0631\u0634\u0646\u0627\u0633\u06cc \u0622\u0645\u0627\u0631 \u062f\u0627\u0646\u0634\u06af\u0627\u0647 \u0641\u0631\u062f\u0648\u0633\u06cc \u0645\u0634\u0647\u062f\u061b \u0639\u0644\u0627\u0642\u0647\u200c\u0645\u0646\u062f \u0628\u0647 \u062a\u062d\u0644\u06cc\u0644 \u062f\u0627\u062f\u0647\u060c \u0645\u062f\u0644\u200c\u0633\u0627\u0632\u06cc \u0622\u0645\u0627\u0631\u06cc \u0648 \u0645\u0635\u0648\u0631\u0633\u0627\u0632\u06cc \u062f\u0627\u062f\u0647\u200c\u0647\u0627 \u0628\u0627 R \u0648 Python." else "B.Sc. Statistics student at Ferdowsi University of Mashhad, interested in data analysis, statistical modeling, and data visualization with R and Python.",
    website = "https://amiralisatvati.github.io/",
    github = "https://github.com/amiralisatvati",
    linkedin = "https://www.linkedin.com/in/amirali-satvati/")
}
rview_author_links <- function() {
  a <- rview_author("en")
  list(rview_profile_link("Website", a$website, "website"), rview_profile_link("GitHub", a$github, "github"), rview_profile_link("LinkedIn", a$linkedin, "linkedin"))
}
