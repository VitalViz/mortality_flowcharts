# Publishing on Posit Connect Cloud

This folder is the app, ready to publish. It contains:

- `app.R`: the Shiny app
- `www/`: the ten flowchart and tool pages (must stay next to `app.R`)
- `make-manifest.R`: creates `manifest.json`, which Connect Cloud requires for R apps
- `.gitignore`: keeps editor junk out of your repository

I could not run R where I built this, so `manifest.json` is not included and the app has not been run on Connect Cloud. Step 1 creates the file on your computer.

## Step 1: Create manifest.json (about 2 minutes)

1. Open `make-manifest.R` in RStudio.
2. Choose **Session > Set Working Directory > To Source File Location**.
3. Click **Source**. It installs `shiny`, `bslib` and `rsconnect` if you lack them, then writes `manifest.json`.
4. Check that `manifest.json` now sits next to `app.R`.

## Step 2: Put the folder on GitHub

Use a new repository, separate from your GitHub Pages one, so the two do not mix.

1. On GitHub, create a new repository, for example `mortality-data-shiny`. Public is simplest.
2. Choose **Add file > Upload files**.
3. Open this folder on your computer, select **everything inside it** (`app.R`, `www`, `manifest.json`, `make-manifest.R`, `.gitignore`), and drag it onto the page. Do not drag the folder itself.
4. Check that `app.R` and `manifest.json` are listed at the top level of the repository, then choose **Commit changes**.

## Step 3: Publish on Connect Cloud

1. Go to https://connect.posit.cloud and sign in (a free account works).
2. Choose **Publish**, then **Shiny**.
3. Connect your GitHub account if asked, and allow access to the new repository.
4. Choose the repository and branch (`main`), and set the primary file to `app.R`.
5. Choose **Publish** and wait for the build. The first build takes a few minutes while it installs packages.
6. Open the address it gives you and click through a few tabs.

Connect Cloud can republish automatically when you push changes to GitHub. If you edit a page in `www`, upload the new file to the repository and it should update. If you change `app.R` or its packages, run `make-manifest.R` again and upload the new `manifest.json`.

## If you work in RStudio instead of GitHub

Connect Cloud also accepts a publish from RStudio, which creates the manifest for you. Posit's guide is at https://docs.posit.co/connect-cloud/how-to/r/shiny-r.html

## Troubleshooting

- **"Not Found" in a tab:** the `www` folder is not directly beside `app.R` in the repository.
- **The build fails on packages:** open the publish log on Connect Cloud. Rerun `make-manifest.R` with a current R and bslib 0.5.0 or newer, and upload the new `manifest.json`.
- **The page loads but the tabs are blank:** the repository is missing some `www` files. Check that all ten `.html` files are there.
- **Sharing:** check the content's Sharing setting on Connect Cloud to see who can open it. Some plans can restrict access.

## Adding it to GitBook

GitBook's Embed block may only give you a link card for a Connect Cloud address, as it did for GitHub Pages. If so, use a normal link in GitBook that opens the app in a new tab.
