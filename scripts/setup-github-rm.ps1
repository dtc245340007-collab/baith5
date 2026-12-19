<#
.SYNOPSIS
    Tự động đồng bộ 21 Labels, 3 Milestones và 12 Issues dự án TMS lên GitHub repository (Mục 5.3).
.DESCRIPTION
    Script sử dụng GitHub REST API (không cần cài GitHub CLI `gh`).
    Hỗ trợ chế độ -DryRun để kiểm tra trước khi chạy thật và -UpdatePlaceholders để tự động thay OWNER trong các file repo.
.EXAMPLE
    .\scripts\setup-github-rm.ps1 -Owner "ten-github-cua-ban" -UpdatePlaceholders -DryRun
.EXAMPLE
    $env:GITHUB_TOKEN = "ghp_xxxxxxxxxxxx"
    .\scripts\setup-github-rm.ps1 -Owner "ten-github-cua-ban" -UpdatePlaceholders
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Owner,

    [Parameter(Mandatory = $false)]
    [string]$Repo = "tms-requirements",

    [Parameter(Mandatory = $false)]
    [string]$Token = $env:GITHUB_TOKEN,

    [switch]$UpdatePlaceholders,
    [switch]$SkipIssues,
    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Đảm bảo TLS 1.2 trên Windows PowerShell 5.1
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$BaseUrl = "https://api.github.com/repos/$Owner/$Repo"

function Write-Step([string]$Message) {
    Write-Host "`n=== $Message ===" -ForegroundColor Cyan
}

function Invoke-GitHubApi {
    param(
        [string]$Method,
        [string]$Endpoint,
        [object]$Body = $null
    )

    $uri = "$BaseUrl$Endpoint"
    $headers = @{
        "Authorization"        = "Bearer $Token"
        "Accept"               = "application/vnd.github+json"
        "X-GitHub-Api-Version" = "2022-11-28"
        "User-Agent"           = "tms-requirements-setup-script"
    }

    if ($null -ne $Body) {
        $json = $Body | ConvertTo-Json -Depth 10 -Compress
        $utf8Bytes = [System.Text.Encoding]::UTF8.GetBytes($json)
        return Invoke-RestMethod -Uri $uri -Method $Method -Headers $headers -Body $utf8Bytes -ContentType "application/json; charset=utf-8"
    }
    else {
        return Invoke-RestMethod -Uri $uri -Method $Method -Headers $headers
    }
}

# 1. Cập nhật placeholder OWNER trong các file tài liệu/cấu hình (nếu được yêu cầu)
if ($UpdatePlaceholders) {
    Write-Step "Cập nhật OWNER -> $Owner trong repo"
    $filesToUpdate = @(
        (Join-Path $RepoRoot "README.md"),
        (Join-Path $RepoRoot ".github\ISSUE_TEMPLATE\config.yml"),
        (Join-Path $RepoRoot "wiki\Traceability.md")
    )
    foreach ($file in $filesToUpdate) {
        if (Test-Path $file) {
            $raw = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
            if ($raw.Contains("github.com/OWNER/")) {
                if ($DryRun) {
                    Write-Host "[DryRun] Sẽ thay github.com/OWNER/ -> github.com/$Owner/ trong $file" -ForegroundColor Yellow
                }
                else {
                    $updated = $raw.Replace("github.com/OWNER/", "github.com/$Owner/")
                    [System.IO.File]::WriteAllText($file, $updated, (New-Object System.Text.UTF8Encoding($false)))
                    Write-Host "[OK] Đã cập nhật $file" -ForegroundColor Green
                }
            }
        }
    }
}

# Kiểm tra dữ liệu cấu hình cục bộ
$labelsPath = Join-Path $RepoRoot "config\labels.json"
$milestonesPath = Join-Path $RepoRoot "config\milestones.json"
$manifestPath = Join-Path $RepoRoot "issues\manifest.json"

$labels = [System.IO.File]::ReadAllText($labelsPath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
$milestones = [System.IO.File]::ReadAllText($milestonesPath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
$issuesManifest = [System.IO.File]::ReadAllText($manifestPath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json

if ($DryRun) {
    Write-Step "CHẾ ĐỘ DRY-RUN (không gửi request lên GitHub)"
    Write-Host "Target Repo : https://github.com/$Owner/$Repo"
    Write-Host "Labels      : $($labels.Count) nhãn sẽ được tạo/cập nhật"
    Write-Host "Milestones  : $($milestones.Count) mốc thời gian sẽ được tạo"
    Write-Host "Issues      : $($issuesManifest.Count) issues sẽ được tạo theo thứ tự #1..#$($issuesManifest.Count)"
    exit 0
}

if ([string]::IsNullOrWhiteSpace($Token)) {
    throw "Thiếu GitHub Personal Access Token! Hãy truyền tham số -Token hoặc đặt biến môi trường `$env:GITHUB_TOKEN (quyền: repo)."
}

# 2. Tạo / cập nhật 21 Labels (Bảng 5.5)
Write-Step "Bước 3 (5.3.4): Đồng bộ $($labels.Count) Labels"
foreach ($label in $labels) {
    $payload = @{
        name        = $label.name
        color       = $label.color
        description = $label.description
    }
    try {
        $null = Invoke-GitHubApi -Method "POST" -Endpoint "/labels" -Body $payload
        Write-Host "[CREATED] Label '$($label.name)' (#$($label.color))" -ForegroundColor Green
    }
    catch {
        $encoded = [Uri]::EscapeDataString($label.name)
        $null = Invoke-GitHubApi -Method "PATCH" -Endpoint "/labels/$encoded" -Body $payload
        Write-Host "[UPDATED] Label '$($label.name)' (#$($label.color))" -ForegroundColor DarkGreen
    }
}

# 3. Tạo 3 Milestones (Bảng 5.6)
Write-Step "Bước 5 (5.3.6): Đồng bộ $($milestones.Count) Milestones"
$existingMilestones = Invoke-GitHubApi -Method "GET" -Endpoint "/milestones?state=all&per_page=100"
$milestoneMap = @{}
foreach ($em in $existingMilestones) {
    $milestoneMap[$em.title] = $em.number
}

foreach ($ms in $milestones) {
    if ($milestoneMap.ContainsKey($ms.title)) {
        Write-Host "[EXISTS]  Milestone '$($ms.title)' (#$($milestoneMap[$ms.title]))" -ForegroundColor DarkGreen
    }
    else {
        $payload = @{
            title       = $ms.title
            state       = "open"
            description = $ms.description
            due_on      = $ms.due_on
        }
        $created = Invoke-GitHubApi -Method "POST" -Endpoint "/milestones" -Body $payload
        $milestoneMap[$ms.title] = $created.number
        Write-Host "[CREATED] Milestone '$($ms.title)' (#$($created.number))" -ForegroundColor Green
    }
}

# 4. Tạo 12 Issues theo đúng thứ tự #1..#12 để bảo toàn liên kết traceability
if (-not $SkipIssues) {
    Write-Step "Bước 4 & 8 (5.3.5 / 5.3.9): Tạo $($issuesManifest.Count) Issues TMS"
    $existingIssues = Invoke-GitHubApi -Method "GET" -Endpoint "/issues?state=all&per_page=100"
    $existingTitles = @{}
    foreach ($ei in $existingIssues) {
        if (-not $ei.PSObject.Properties["pull_request"]) {
            $existingTitles[$ei.title] = $ei.number
        }
    }

    foreach ($item in ($issuesManifest | Sort-Object number)) {
        if ($existingTitles.ContainsKey($item.title)) {
            Write-Host "[EXISTS]  #$($existingTitles[$item.title]) $($item.title)" -ForegroundColor DarkGreen
            continue
        }

        $bodyPath = Join-Path $RepoRoot $item.file
        $bodyText = [System.IO.File]::ReadAllText($bodyPath, [System.Text.Encoding]::UTF8)

        $payload = @{
            title  = $item.title
            body   = $bodyText
            labels = @($item.labels)
        }
        if ($item.milestone -and $milestoneMap.ContainsKey($item.milestone)) {
            $payload["milestone"] = [int]$milestoneMap[$item.milestone]
        }

        $createdIssue = Invoke-GitHubApi -Method "POST" -Endpoint "/issues" -Body $payload
        Write-Host "[CREATED] #$($createdIssue.number) $($item.title)" -ForegroundColor Green

        if ($item.state -eq "closed") {
            $null = Invoke-GitHubApi -Method "PATCH" -Endpoint "/issues/$($createdIssue.number)" -Body @{ state = "closed" }
            Write-Host "          -> Đã đóng issue #$($createdIssue.number) để mô phỏng trạng thái Done." -ForegroundColor Yellow
        }

        Start-Sleep -Milliseconds 400
    }
}

Write-Step "HOÀN TẤT ĐỒNG BỘ LÊN GITHUB"
Write-Host "Các bước hoàn thiện trên giao diện Web GitHub (xem chi tiết trong docs/HUONG_DAN_THUC_HANH.md):" -ForegroundColor White
Write-Host "  1. Tạo GitHub Project Kanban tên 'TMS — Requirement Tracker' với 6 cột: Backlog, In Analysis, Specified, In Development, In Review, Done."
Write-Host "  2. Thêm cả 12 issues vào board và kéo về đúng cột theo config/kanban-board.json."
Write-Host "  3. Bật Built-in Automation (Tab Workflows của Project): Auto-add (label:use-case -> Backlog), Item closed -> Done, PR merged -> In Review, Item reopened -> In Analysis."
Write-Host "  4. Vào tab Wiki của repo, tạo trang 'Traceability' và dán nội dung file wiki/Traceability.md."
Write-Host "  5. Vào tab Actions -> 'Check Traceability' -> nhấn 'Run workflow' để kiểm chứng báo cáo traceability."
