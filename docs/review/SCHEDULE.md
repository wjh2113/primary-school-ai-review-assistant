# 30-Minute Review Cycle Setup

## Script
- `scripts/review-cycle.ps1`

## Run manually
```powershell
powershell -ExecutionPolicy Bypass -File scripts/review-cycle.ps1 -RepoPath . -Branch main
```

## Windows Task Scheduler (recommended)
- Trigger: repeat every 30 minutes, indefinitely
- Action:
  - Program: `powershell.exe`
  - Arguments: `-ExecutionPolicy Bypass -File E:\openclaw\workspace\projects\primary-school-ai-review-assistant\scripts\review-cycle.ps1 -RepoPath E:\openclaw\workspace\projects\primary-school-ai-review-assistant -Branch main`
- Start in: `E:\openclaw\workspace\projects\primary-school-ai-review-assistant`

## Notes
- Requires GitHub remote configured and valid credentials.
- Review output goes to `docs/review/review-log.md`.
