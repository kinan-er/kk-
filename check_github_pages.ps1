# GitHub Pages 状态检查脚本
Write-Host "========================================" -ForegroundColor Green
Write-Host "    GitHub Pages 状态检查工具" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# 配置信息
$github_username = "kinan-er"
$repo_name = "kk-"

Write-Host "GitHub用户: $github_username" -ForegroundColor White
Write-Host "仓库名称: $repo_name" -ForegroundColor White
Write-Host ""

Write-Host "第一步：检查本地Git状态" -ForegroundColor Yellow
git status
Write-Host ""

Write-Host "第二步：检查远程连接" -ForegroundColor Yellow
git remote -v
Write-Host ""

Write-Host "第三步：检查最新提交" -ForegroundColor Yellow
git log --oneline -3
Write-Host ""

Write-Host "第四步：GitHub Pages 状态" -ForegroundColor Yellow
Write-Host "请打开浏览器访问以下链接检查Pages状态：" -ForegroundColor White
Write-Host "1. Pages设置页面：" -ForegroundColor White
Write-Host "   https://github.com/kinan-er/kk-/settings/pages" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. 网站预览页面：" -ForegroundColor White
Write-Host "   https://kinan-er.github.io/kk-/" -ForegroundColor Cyan
Write-Host ""

Write-Host "第五步：快速诊断" -ForegroundColor Yellow
Write-Host "如果网站未显示，请检查：" -ForegroundColor White
Write-Host "1. 是否已启用GitHub Pages（参考第一步链接）" -ForegroundColor White
Write-Host "2. 仓库是否为Public（公开仓库）" -ForegroundColor White
Write-Host "3. 是否有index.html文件在根目录" -ForegroundColor White
Write-Host "4. 是否等待了足够时间（首次部署需要2-5分钟）" -ForegroundColor White
Write-Host ""

Write-Host "第六步：测试网站内容" -ForegroundColor Yellow
Write-Host "当前网站包含以下文件：" -ForegroundColor White
dir -Name *.html, *.css, *.js, *.png, *.txt
Write-Host ""

Write-Host "✅ 网站已准备好部署！" -ForegroundColor Green
Write-Host "现在请访问上面的链接启用GitHub Pages。" -ForegroundColor White
Write-Host ""

Read-Host "按Enter键退出..."