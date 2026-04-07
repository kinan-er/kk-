# Gitee（码云）一键部署脚本
# 作者：华讯博视科技发展有限责任公司
# 功能：帮助用户将网站部署到Gitee Pages（国内可访问）

Write-Host "========================================" -ForegroundColor Green
Write-Host "    Gitee Pages 部署助手" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "第一步：检查Git配置" -ForegroundColor Yellow
$git_email = git config user.email
$git_name = git config user.name

if (-not $git_email -or $git_email -eq "user@example.com") {
    Write-Host "⚠️  Git邮箱未配置或使用默认值" -ForegroundColor Red
    $email = Read-Host "请输入您的邮箱"
    git config user.email $email
}

if (-not $git_name) {
    Write-Host "⚠️  Git用户名未配置" -ForegroundColor Red
    $name = Read-Host "请输入您的用户名"
    git config user.name $name
}

Write-Host "✓ Git配置完成" -ForegroundColor Green
Write-Host ""

Write-Host "第二步：注册Gitee账号" -ForegroundColor Yellow
Write-Host "请按照以下步骤操作：" -ForegroundColor White
Write-Host "1. 访问 https://gitee.com" -ForegroundColor White
Write-Host "2. 点击右上角'注册'按钮" -ForegroundColor White
Write-Host "3. 使用手机号或邮箱注册" -ForegroundColor White
Write-Host "4. 完成注册并登录" -ForegroundColor White
Write-Host ""

$gitee_username = Read-Host "请输入您的Gitee用户名"
$repo_name = "hxbs-tech-website"

Write-Host ""
Write-Host "第三步：创建Gitee仓库" -ForegroundColor Yellow
Write-Host "请在Gitee网站上操作：" -ForegroundColor White
Write-Host "1. 点击右上角'+' → '新建仓库'" -ForegroundColor White
Write-Host "2. 仓库名称：$repo_name" -ForegroundColor White
Write-Host "3. 路径会自动填写" -ForegroundColor White
Write-Host "4. 仓库介绍：华讯博视科技发展有限责任公司官方网站" -ForegroundColor White
Write-Host "5. 选择公开（开源）" -ForegroundColor White
Write-Host "6. 选择'不使用README.md初始化仓库'" -ForegroundColor White
Write-Host "7. 点击'创建'" -ForegroundColor White
Write-Host ""

Write-Host "第四步：连接到Gitee远程仓库" -ForegroundColor Yellow
$remote_url = "https://gitee.com/$gitee_username/$repo_name.git"

# 检查是否已有远程仓库
$existing_remote = git remote -v
if ($existing_remote) {
    Write-Host "检测到已有远程仓库配置..." -ForegroundColor Yellow
    Write-Host "当前远程仓库：" -ForegroundColor White
    $existing_remote
    Write-Host ""
}

Write-Host "添加Gitee远程仓库（命名为gitee）..." -ForegroundColor White
git remote add gitee $remote_url

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Gitee远程仓库已添加: $remote_url" -ForegroundColor Green
} else {
    Write-Host "❌ 添加远程仓库失败，可能已存在" -ForegroundColor Red
    Write-Host "您可以运行: git remote set-url gitee $remote_url" -ForegroundColor White
}

Write-Host ""
Write-Host "第五步：推送代码到Gitee" -ForegroundColor Yellow
Write-Host "正在推送代码到Gitee..." -ForegroundColor White
git push gitee master

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ 代码推送成功！" -ForegroundColor Green
} else {
    Write-Host "❌ 代码推送失败，请检查网络连接和仓库权限" -ForegroundColor Red
    Write-Host "您可以手动执行: git push gitee master" -ForegroundColor White
    exit 1
}

Write-Host ""
Write-Host "第六步：启用Gitee Pages" -ForegroundColor Yellow
Write-Host "请在浏览器中访问：" -ForegroundColor White
Write-Host "https://gitee.com/$gitee_username/$repo_name/pages" -ForegroundColor Cyan
Write-Host "然后进行以下设置：" -ForegroundColor White
Write-Host "1. 点击'启动Gitee Pages'" -ForegroundColor White
Write-Host "2. 选择部署分支：master" -ForegroundColor White
Write-Host "3. 部署目录：/ (根目录)" -ForegroundColor White
Write-Host "4. 点击'更新'" -ForegroundColor White
Write-Host ""

Write-Host "第七步：等待部署完成" -ForegroundColor Yellow
Write-Host "Gitee Pages部署需要1-5分钟。" -ForegroundColor White
Write-Host "部署完成后，您的网站将可通过以下地址访问：" -ForegroundColor White
Write-Host "🔗 https://$gitee_username.gitee.io/$repo_name/" -ForegroundColor Green -BackgroundColor Black
Write-Host ""

Write-Host "🎉 恭喜！网站部署到Gitee Pages已完成" -ForegroundColor Cyan
Write-Host ""

Write-Host "第八步：国内访问优化（可选）" -ForegroundColor Yellow
Write-Host "Gitee Pages在国内访问速度极快，无需特殊网络。" -ForegroundColor White
Write-Host "如需绑定自定义域名：" -ForegroundColor White
Write-Host "1. 在Gitee Pages设置中填写域名" -ForegroundColor White
Write-Host "2. 在域名服务商添加CNAME记录" -ForegroundColor White
Write-Host ""

Write-Host "后续操作提示：" -ForegroundColor Yellow
Write-Host "1. 如需更新网站，只需修改文件后执行：" -ForegroundColor White
Write-Host "   git add ." -ForegroundColor Gray
Write-Host "   git commit -m '更新说明'" -ForegroundColor Gray
Write-Host "   git push gitee master" -ForegroundColor Gray
Write-Host "2. Gitee Pages会自动重新部署" -ForegroundColor White
Write-Host "3. 如需同时推送到GitHub和Gitee，可设置两个远程仓库" -ForegroundColor White
Write-Host ""

Read-Host "按Enter键退出..."