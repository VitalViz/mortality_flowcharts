# Mortality data preparation tools

A Shiny app that brings together the mortality data flowcharts and data tools, one tab each:

- Flowcharts 1, 2, 3a and 3b: fact of death, cause of death (MCCD), and verbal autopsy (CCVA and PCVA)
- Data tools 0.1 to 0.3: mortality data, population data and summary statistics
- Annexes A2 to A4: age redistribution, completeness (Adair-Lopez) and adjustment

The pages in `www/` run in the browser. The app never receives what users type, and nothing is saved, so users should download their CSV files before leaving.

## Files

- `app.R`: the Shiny app (needs `shiny` and `bslib` 0.5.0 or newer)
- `www/`: the ten flowchart and tool pages (must stay next to `app.R`)
- `make-manifest.R`: creates `manifest.json`, which Posit Connect Cloud needs
- `DEPLOY-CONNECT-CLOUD.md`: step-by-step publishing guide

## Run locally

In R, from this folder: `shiny::runApp()`

## Publish

See [DEPLOY-CONNECT-CLOUD.md](DEPLOY-CONNECT-CLOUD.md). Run `make-manifest.R` and commit `manifest.json` before publishing.
