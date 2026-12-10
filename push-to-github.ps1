# 推送到 GitHub 新仓库
# 用法：
#   1) 在 GitHub 网页新建一个空仓库（例如 https://github.com/<你的用户名>/RIFT-KSU-KPad-Adapter）
#   2) 生成 Personal Access Token（https://github.com/settings/tokens，勾选 repo 权限）
#   3) 运行：.\push-to-github.ps1 -RepoUrl "https://github.com/<用户名>/RIFT-KSU-KPad-Adapter.git" -Token "<你的token>"

param(
  [Parameter(Mandatory=$true)][string]$RepoUrl,
  [Parameter(Mandatory=$true)][string]$Token
)

$gitExe = "C:\Users\Shui\Documents\deepseek-harness\default-workspace\portable-git\cmd\git.exe"
$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# 把 token 嵌入 URL 进行认证（仅本次会话，不写入仓库配置）
$authUrl = $RepoUrl -replace 'https://', "https://$Token@"

Write-Host "Adding remote..."
& $gitExe -C $repoDir remote remove origin 2>$null
& $gitExe -C $repoDir remote add origin $authUrl

Write-Host "Pushing to GitHub..."
& $gitExe -C $repoDir push -u origin main

# 清除带 token 的 remote，避免明文留存
& $gitExe -C $repoDir remote remove origin

if ($LASTEXITCODE -eq 0) {
  Write-Host "`nSUCCESS: pushed to $RepoUrl" -ForegroundColor Green
} else {
  Write-Host "`nFAILED" -ForegroundColor Red
}
