param(
  [string]$RepoPath = "E:\openclaw\workspace\projects\primary-school-ai-review-assistant",
  [string]$Branch = "main",
  [string]$TaskName = "PrimarySchoolAIReview30Min"
)

$scriptPath = Join-Path $RepoPath "scripts\review-cycle.ps1"
$action = "powershell.exe -ExecutionPolicy Bypass -File `"$scriptPath`" -RepoPath `"$RepoPath`" -Branch `"$Branch`""

schtasks /Create /TN $TaskName /SC MINUTE /MO 30 /TR $action /F | Out-Null
Write-Output "Scheduled task '$TaskName' created."
