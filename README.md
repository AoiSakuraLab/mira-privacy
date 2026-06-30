# Mira Voice GitHub Pages site

This folder contains a static GitHub Pages site for Mira Voice.

## Files

- `index.html`: simple landing page.
- `privacy.html`: Google Play privacy policy page with English, Chinese, and Japanese sections.
- `privacy.md`: editable plain Markdown copy of the English policy.
- `faq.html`: minimal FAQ page.
- `styles.css`: shared responsive styling.
- `.nojekyll`: disables Jekyll processing for predictable static hosting.
- `deploy_to_new_repo.ps1`: Windows PowerShell helper for publishing this site to a separate GitHub repository.
- `deploy_to_existing_pages.ps1`: optional helper for copying into an existing Pages repository.

## Recommended setup: separate repository

Use a normal project repository instead of your personal `username.github.io` repository.

Recommended repository name:

```text
mira-voice-site
```

Recommended privacy policy URL after publishing:

```text
https://<your-github-username>.github.io/mira-voice-site/privacy.html
```

For example, if the GitHub owner is `AoiSakuraLab`, the URL will usually be:

```text
https://aoisakuralab.github.io/mira-voice-site/privacy.html
```

This is a GitHub Pages project site. The source files stay in a separate repository, while GitHub Pages serves them under the owner domain plus the repository path.

## Manual deployment steps

1. On GitHub, create a new public repository named `mira-voice-site`.
2. Do **not** initialize it with README, `.gitignore`, or license if you want to use the script below.
3. Unzip this package.
4. Run the PowerShell script from the unzipped `mira-voice-pages` folder:

```powershell
cd "<unzipped-folder>\mira-voice-pages"
.\deploy_to_new_repo.ps1 `
  -GitHubOwner "AoiSakuraLab" `
  -RepoName "mira-voice-site" `
  -LocalBasePath "C:\Users\Sakura\Desktop"
```

5. On GitHub, open the new repository.
6. Go to Settings → Pages.
7. Source: Deploy from a branch.
8. Branch: `main`.
9. Folder: `/root`.
10. Save.
11. After publishing finishes, open:

```text
https://aoisakuralab.github.io/mira-voice-site/privacy.html
```

Use that URL in Google Play Console → Policy → App content → Privacy policy.

## If you already created the repo with README

If the GitHub repository already has a README or other first commit, clone it first, then copy the files manually:

```powershell
cd "C:\Users\Sakura\Desktop"
git clone https://github.com/AoiSakuraLab/mira-voice-site.git
Copy-Item -Path "<unzipped-folder>\mira-voice-pages\*" -Destination ".\mira-voice-site" -Recurse -Force
cd .\mira-voice-site
git add index.html privacy.html privacy.md faq.html 404.html styles.css .nojekyll README.md deploy_to_new_repo.ps1 deploy_to_existing_pages.ps1
git commit -m "Add Mira Voice privacy policy site"
git push
```

Then enable Pages from Settings → Pages → Deploy from a branch → `main` → `/root`.

## Notes before release

Before publishing, check that the policy still matches the actual APK:

- If the APK includes analytics, crash reporting, ads, cloud sync, account login, or an external feedback SDK, update the policy and Google Play Data safety form.
- If the APK automatically uploads audio, screenshots, logs, device identifiers, or model outputs, update the policy and Data safety form.
- If feedback uses a third-party form, add the service name and the data it receives.

Debug-only features are not mentioned in the policy because they are not shown in the release view.
