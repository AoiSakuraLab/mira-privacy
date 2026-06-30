param(
  [Parameter(Mandatory = $true)]
  [string]$RepoPath,

  [string]$CommitMessage = "Add Mira Voice privacy policy site"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $RepoPath)) {
  throw "RepoPath does not exist: $RepoPath"
}

if (-not (Test-Path (Join-Path $RepoPath ".git"))) {
  throw "RepoPath is not a Git repository: $RepoPath"
}

$SourcePath = Split-Path -Parent $MyInvocation.MyCommand.Path
$Files = @(
  "index.html",
  "privacy.html",
  "privacy.md",
  "faq.html",
  "404.html",
  "styles.css",
  ".nojekyll",
  "README.md"
)

foreach ($File in $Files) {
  Copy-Item -Path (Join-Path $SourcePath $File) -Destination (Join-Path $RepoPath $File) -Force
}

git -C $RepoPath status --short
git -C $RepoPath add $Files

$HasChanges = git -C $RepoPath status --porcelain
if ($HasChanges) {
  git -C $RepoPath commit -m $CommitMessage
  git -C $RepoPath push
  Write-Host "Published changes. Check GitHub Pages after the build finishes."
} else {
  Write-Host "No changes to commit."
}
