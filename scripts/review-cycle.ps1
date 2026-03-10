param(
  [string]$RepoPath = ".",
  [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"
Set-Location $RepoPath

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

try {
  git fetch origin
  git checkout $Branch
  git pull origin $Branch
} catch {
  $msg = "[$timestamp] Pull failed: $($_.Exception.Message)"
  Add-Content -Path "docs/review/review-log.md" -Value $msg
  throw
}

$changed = git diff --name-only HEAD~1 HEAD

Add-Content -Path "docs/review/review-log.md" -Value "`n[$timestamp] Review cycle for $Branch"
if (-not $changed) {
  Add-Content -Path "docs/review/review-log.md" -Value "- No changed files in latest commit."
  exit 0
}

$frontendChanged = $changed | Where-Object { $_ -like 'frontend/*' }
$backendChanged = $changed | Where-Object { $_ -like 'backend/*' }

if ($frontendChanged) {
  Add-Content -Path "docs/review/review-log.md" -Value "- Frontend changed files:"
  $frontendChanged | ForEach-Object { Add-Content -Path "docs/review/review-log.md" -Value "  - $_" }
}

if ($backendChanged) {
  Add-Content -Path "docs/review/review-log.md" -Value "- Backend changed files:"
  $backendChanged | ForEach-Object { Add-Content -Path "docs/review/review-log.md" -Value "  - $_" }
}

Add-Content -Path "docs/review/review-log.md" -Value "- Action: Manual architecture review required for listed files."
