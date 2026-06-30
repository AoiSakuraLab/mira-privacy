param(
  [Parameter(Mandatory = $true)]
  [string]$GitHubOwner,

  [Parameter(Mandatory = $true)]
  [string]$RepoName,

  [string]$LocalBasePath = "$env:USERPROFILE\Desktop",

  [string]$CommitMessage = "Add Mira Voice privacy policy site"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw "git is not available on PATH. Install Git for Windows or open this script from a shell where git works."
}

$SourcePath = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetPath = Join-Path $LocalBasePath $RepoName
$RemoteUrl = "https://github.com/$GitHubOwner/$RepoName.git"
$Files = @(
  "index.html",
  "privacy.html",
  "privacy.md",
  "faq.html",
  "404.html",
  "styles.css",
  ".nojekyll",
  "README.md",
  "deploy_to_new_repo.ps1",
  "deploy_to_existing_pages.ps1"
)

if (-not (Test-Path $TargetPath)) {
  New-Item -ItemType Directory -Path $TargetPath | Out-Null
}

foreach ($File in $Files) {
  Copy-Item -Path (Join-Path $SourcePath $File) -Destination (Join-Path $TargetPath $File) -Force
}

if (-not (Test-Path (Join-Path $TargetPath ".git"))) {
  git -C $TargetPath init
  git -C $TargetPath branch -M main
  git -C $TargetPath remote add origin $RemoteUrl
} else {
  $ExistingRemote = git -C $TargetPath remote get-url origin 2>$null
  if (-not $ExistingRemote) {
    git -C $TargetPath remote add origin $RemoteUrl
  }
}

git -C $TargetPath status --short
git -C $TargetPath add $Files

$HasChanges = git -C $TargetPath status --porcelain
if ($HasChanges) {
  git -C $TargetPath commit -m $CommitMessage
  git -C $TargetPath push -u origin main
  Write-Host "Published to $RemoteUrl"
  Write-Host "Enable GitHub Pages from Settings -> Pages -> Deploy from a branch -> main -> /root."
  Write-Host "Privacy policy URL should be: https://$($GitHubOwner.ToLower()).github.io/$RepoName/privacy.html"
} else {
  Write-Host "No changes to commit."
}
