# GitHub Pages 一键部署脚本
# 作者：华讯博视科技发展有限责任公司
# 功能：帮助用户将网站部署到GitHub Pages

Write-Host "========================================" -ForegroundColor Green
Write-Host "    GitHub Pages 部署助手" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "第一步：检查Git配置" -ForegroundColor Yellow
$git_email = git config user.email
$git_name = git config user.name

if (-not $git_email -or $git_email -eq "user@example.com") {
    Write-Host "⚠️  Git邮箱未配置或使用默认值" -ForegroundColor Red
    $email = Read-Host "请输入您的GitHub邮箱"
    git config user.email $email
}

if (-not $git_name) {
    Write-Host "⚠️  Git用户名未配置" -ForegroundColor Red
    $name = Read-Host "请输入您的用户名"
    git config user.name $name
}

Write-Host "✓ Git配置完成" -ForegroundColor Green
Write-Host ""

Write-Host "第二步：检查当前Git状态" -ForegroundColor Yellow
git status
Write-Host ""

Write-Host "第三步：创建GitHub仓库" -ForegroundColor Yellow
Write-Host "请按照以下步骤操作：" -ForegroundColor White
Write-Host "1. 访问 https://github.com" -ForegroundColor White
Write-Host "2. 登录您的账号" -ForegroundColor White
Write-Host "3. 点击右上角'+' → 'New repository'" -ForegroundColor White
Write-Host "4. 设置仓库名（建议：hxbs-tech-website）" -ForegroundColor White
Write-Host "5. 选择Public（公开仓库）" -ForegroundColor White
Write-Host "6. 不要添加README.md（因为已有）" -ForegroundColor White
Write-Host "7. 点击Create repository创建" -ForegroundColor White
Write-Host ""

$repo_name = Read-Host "请输入GitHub仓库名（如：hxbs-tech-website）"
$github_username = Read-Host "请输入您的GitHub用户名"

Write-Host ""
Write-Host "第四步：连接到GitHub远程仓库" -ForegroundColor Yellow
$remote_url = "https://github.com/$github_username/$repo_name.git"

# 检查是否已有远程仓库
$existing_remote = git remote -v
if ($existing_remote) {
    Write-Host "⚠️  检测到已有远程仓库，将更新为新的..." -ForegroundColor Yellow
    git remote remove origin 2>$null
}

git remote add origin $remote_url
Write-Host "✓ 远程仓库已添加: $remote_url" -ForegroundColor Green
Write-Host ""

Write-Host "第五步：推送代码到GitHub" -ForegroundColor Yellow
Write-Host "正在推送代码..." -ForegroundColor White
git push -u origin master

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ 代码推送成功！" -ForegroundColor Green
} else {
    Write-Host "❌ 代码推送失败，请检查网络连接和仓库权限" -ForegroundColor Red
    Write-Host "您可以手动执行: git push -u origin master" -ForegroundColor White
    exit 1
}

Write-Host ""
Write-Host "第六步：启用GitHub Pages" -ForegroundColor Yellow
Write-Host "请在浏览器中访问：" -ForegroundColor White
Write-Host "https://github.com/$github_username/$repo_name/settings/pages" -ForegroundColor Cyan
Write-Host "然后进行以下设置：" -ForegroundColor White
Write-Host "1. Source选择 'Deploy from a branch'" -ForegroundColor White
Write-Host "2. Branch选择 'master'（或您的主分支名）" -ForegroundColor White
Write-Host "3. Folder选择 '/ (root)'" -ForegroundColor White
Write-Host "4. 点击 Save" -ForegroundColor White
Write-Host ""

Write-Host "第七步：等待部署完成" -ForegroundColor Yellow
Write-Host "GitHub Pages部署需要1-3分钟。" -ForegroundColor White
Write-Host "部署完成后，您的网站将可通过以下地址访问：" -ForegroundColor White
Write-Host "🔗 https://$github_username.github.io/$repo_name/" -ForegroundColor Green -BackgroundColor Black
Write-Host ""

Write-Host "🎉 恭喜！网站部署流程已完成" -ForegroundColor Cyan
Write-Host ""
Write-Host "后续操作提示：" -ForegroundColor Yellow
Write-Host "1. 如需更新网站，只需修改文件后执行：" -ForegroundColor White
Write-Host "   git add ." -ForegroundColor Gray
Write-Host "   git commit -m '更新说明'" -ForegroundColor Gray
Write-Host "   git push" -ForegroundColor Gray
Write-Host "2. GitHub Pages会自动重新部署" -ForegroundColor White
Write-Host "3. 如需绑定自定义域名，请参考README.md" -ForegroundColor White
Write-Host ""

Read-Host "按Enter键退出..."