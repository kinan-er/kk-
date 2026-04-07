# GitHub仓库连接和部署脚本
# 适用于已创建GitHub仓库的情况

Write-Host "========================================" -ForegroundColor Green
Write-Host "    GitHub仓库连接助手" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "第一步：检查Git配置" -ForegroundColor Yellow
$git_email = git config user.email
$git_name = git config user.name

Write-Host "当前Git邮箱: $git_email" -ForegroundColor White
Write-Host "当前Git用户名: $git_name" -ForegroundColor White
Write-Host ""

Write-Host "第二步：连接GitHub远程仓库" -ForegroundColor Yellow
Write-Host "使用您提供的GitHub信息：" -ForegroundColor White
Write-Host ""

$github_username = "kinan-er"
$repo_name = "kk-"

Write-Host "GitHub用户名: $github_username" -ForegroundColor White
Write-Host "仓库名: $repo_name" -ForegroundColor White
Write-Host ""

$remote_url = "https://github.com/$github_username/$repo_name.git"

Write-Host ""
Write-Host "正在添加远程仓库：$remote_url" -ForegroundColor White

# 添加远程仓库
git remote add origin $remote_url

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ 远程仓库已成功添加！" -ForegroundColor Green
} else {
    Write-Host "⚠️  添加远程仓库失败，可能已存在" -ForegroundColor Yellow
    Write-Host "正在更新远程仓库URL..." -ForegroundColor White
    git remote set-url origin $remote_url
    Write-Host "✓ 远程仓库URL已更新" -ForegroundColor Green
}

Write-Host ""
Write-Host "第三步：推送代码到GitHub" -ForegroundColor Yellow
Write-Host "正在推送代码到GitHub..." -ForegroundColor White

Write-Host "当前分支：" -ForegroundColor White
git branch --show-current

Write-Host ""
Write-Host "开始推送..." -ForegroundColor White
git push -u origin master

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ 代码推送成功！" -ForegroundColor Green
    Write-Host ""
    Write-Host "第四步：启用GitHub Pages" -ForegroundColor Yellow
    Write-Host "请在浏览器中访问：" -ForegroundColor White
    Write-Host "https://github.com/$github_username/$repo_name/settings/pages" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "按照以下设置启用GitHub Pages：" -ForegroundColor White
    Write-Host "1. Source选择 'Deploy from a branch'" -ForegroundColor White
    Write-Host "2. Branch选择 'master'" -ForegroundColor White
    Write-Host "3. Folder选择 '/ (root)'" -ForegroundColor White
    Write-Host "4. 点击 Save" -ForegroundColor White
    Write-Host ""
    Write-Host "第五步：等待部署完成" -ForegroundColor Yellow
    Write-Host "部署需要1-3分钟，完成后访问：" -ForegroundColor White
    Write-Host "🔗 https://$github_username.github.io/$repo_name/" -ForegroundColor Green -BackgroundColor Black
} else {
    Write-Host "❌ 代码推送失败" -ForegroundColor Red
    Write-Host ""
    Write-Host "常见问题解决：" -ForegroundColor Yellow
    Write-Host "1. 检查网络连接" -ForegroundColor White
    Write-Host "2. 确认GitHub仓库是否存在" -ForegroundColor White
    Write-Host "3. 确认有推送权限" -ForegroundColor White
    Write-Host ""
    Write-Host "手动推送命令：" -ForegroundColor White
    Write-Host "git push -u origin master" -ForegroundColor Gray
}

Write-Host ""
Write-Host "第六步：验证部署" -ForegroundColor Yellow
Write-Host "启用GitHub Pages后，等待1-3分钟，然后访问：" -ForegroundColor White
Write-Host "https://$github_username.github.io/$repo_name/" -ForegroundColor Cyan
Write-Host "查看网站是否正常显示。" -ForegroundColor White
Write-Host ""

Write-Host "后续更新操作：" -ForegroundColor Yellow
Write-Host "如需更新网站，只需执行：" -ForegroundColor White
Write-Host "1. git add ." -ForegroundColor Gray
Write-Host "2. git commit -m '更新说明'" -ForegroundColor Gray
Write-Host "3. git push" -ForegroundColor Gray
Write-Host ""

Write-Host "🎉 连接流程完成！" -ForegroundColor Cyan
Write-Host "现在请打开浏览器启用GitHub Pages。" -ForegroundColor White
Write-Host ""

Read-Host "按Enter键退出..."