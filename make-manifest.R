# Creates manifest.json, the file Posit Connect Cloud needs to know which R
# packages to install. Run this once on your computer, and run it again
# whenever you change app.R or add packages.
#
# How to run: open this file in RStudio, then choose
# Session > Set Working Directory > To Source File Location, then click Source.

if (!file.exists("app.R") || !dir.exists("www")) {
  stop("Run this from the folder that contains app.R and the www folder.")
}
for (pkg in c("shiny", "bslib", "rsconnect")) {
  if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)
}
rsconnect::writeManifest(appDir = ".", appPrimaryDoc = "app.R")
cat("\nDone. You should now see manifest.json next to app.R:\n")
print(list.files())
