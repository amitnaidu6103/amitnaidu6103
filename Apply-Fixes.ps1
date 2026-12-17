$ErrorActionPreference = "Stop"

$repoRoot = Get-Location
$readmePath = Join-Path $repoRoot "README.md"
$sourceCards = Join-Path $PSScriptRoot "assets\project-cards"
$targetCards = Join-Path $repoRoot "assets\project-cards"

if (-not (Test-Path $readmePath)) {
    throw "README.md was not found in the current folder. Open PowerShell in the root of your GitHub profile repository and run this script again."
}
if (-not (Test-Path $sourceCards)) {
    throw "Patch assets were not found. Keep the extracted assets folder beside Apply-Fixes.ps1."
}

New-Item -ItemType Directory -Force -Path $targetCards | Out-Null
# SVG files are already present in the repository.

$readme = Get-Content $readmePath -Raw -Encoding UTF8
$rawBase = "https://raw.githubusercontent.com/amitnaidu6103/amitnaidu6103/main/assets/project-cards/"

$map = @{
    "AWS ECS FARGATE CI/CD project card" = "aws-ecs-fargate-cicd-pipeline.svg"
    "SCALABLE WEB APP ON AWS project card" = "Scalable-web-application-aws.svg"
    "EVENT ANNOUNCEMENT SYSTEM project card" = "aws-event-announcement-system.svg"
    "FILE MANAGEMENT &amp; CONVERSION project card" = "aws-file-management-conversion.svg"
    "EC2 START / STOP AUTOMATION project card" = "aws-lambda-ec2-automation.svg"
    "FULL-STACK DEPLOYMENT project card" = "Automating-Fullstack-Deployment-Jenkins-and-AWS.svg"
}

foreach ($alt in $map.Keys) {
    $filename = $map[$alt]
    $pattern = '<img src="[^"]*assets/project-cards/[^"]*" width="100%" alt="' + [regex]::Escape($alt) + '"/>'
    $replacement = '<img src="' + $rawBase + $filename + '" width="100%" alt="' + $alt + '"/>'
    $readme = [regex]::Replace($readme, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $replacement })
}

Set-Content -Path $readmePath -Value $readme -Encoding UTF8

Write-Host "README image references repaired." -ForegroundColor Green
Write-Host "Six featured project SVG cards copied into assets\project-cards." -ForegroundColor Green
Write-Host "Next: run git status, git add README.md assets/, git commit, and git push." -ForegroundColor Cyan

