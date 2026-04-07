# Gitee（码云）部署指南 - 国内可访问的公开网址

针对无法访问GitHub的情况，我们提供Gitee部署方案。Gitee是国内最大的代码托管平台，访问速度快，无需特殊网络。

## 🎯 为什么选择Gitee？

| 特性 | Gitee | GitHub |
|------|-------|--------|
| **访问速度** | ⚡ 国内极快 | 🐢 可能较慢或无法访问 |
| **网络要求** | ✅ 无需翻墙 | ❌ 可能需要科学上网 |
| **语言界面** | 🇨🇳 全中文 | 🇺🇸 英文为主 |
| **Pages功能** | ✅ 支持 | ✅ 支持 |
| **免费额度** | ✅ 充足 | ✅ 充足 |

## 🚀 快速部署步骤

### 第一步：注册Gitee账号
1. **访问**：https://gitee.com
2. **注册**：使用手机号或邮箱注册
3. **登录**：完成注册后登录

### 第二步：运行一键部署脚本
1. **找到文件**：项目根目录下的 `deploy_to_gitee.ps1`
2. **运行脚本**：
   - 右键点击文件
   - 选择"使用PowerShell运行"
3. **按提示操作**：
   - 输入Gitee用户名
   - 按照提示创建仓库

### 第三步：创建Gitee仓库
按照脚本提示，在Gitee网站：
1. 点击"+" → "新建仓库"
2. 仓库名：`hxbs-tech-website`
3. 选择"公开"
4. 不初始化README.md
5. 点击"创建"

### 第四步：启用Gitee Pages
1. **访问仓库设置**：
   ```
   https://gitee.com/你的用户名/hxbs-tech-website/pages
   ```
2. **开启Pages**：
   - 点击"启动Gitee Pages"
   - 分支：master
   - 部署目录：/ (根目录)
   - 点击"更新"

### 第五步：获取公开网址
等待1-5分钟，访问：
```
https://你的用户名.gitee.io/hxbs-tech-website/
```

## 🔗 示例网址
如果你的Gitee用户名是 `hxbs-tech`，那么：
```
https://hxbs-tech.gitee.io/hxbs-tech-website/
```

## 📱 测试部署
部署后请测试：
1. ✅ 网站可正常访问
2. ✅ 所有图片显示正常
3. ✅ 响应式布局工作正常
4. ✅ 导航菜单功能正常

## 🔄 网站更新流程
如需更新网站内容：

```bash
# 1. 修改本地文件
# 2. 提交更改
git add .
git commit -m "更新说明"

# 3. 推送到Gitee
git push gitee master

# 4. Gitee Pages会自动重新部署
```

## ⚡ Gitee Pages特点
- **国内访问极快**：服务器在国内，访问延迟低
- **自动HTTPS**：免费SSL证书
- **支持自定义域名**：可绑定 `www.hxbs-tech.com`
- **自动构建**：代码推送后自动部署
- **免费额度**：个人用户完全够用

## 🔧 常见问题解决

### Q1：Gitee Pages部署失败？
- 检查仓库是否为"公开"
- 检查是否有 `index.html` 文件
- 等待更长时间（首次部署可能需要5分钟）

### Q2：如何绑定自定义域名？
1. 在Gitee Pages设置中填写域名
2. 在域名服务商添加CNAME记录：
   ```
   你的域名 CNAME 你的用户名.gitee.io
   ```

### Q3：同时使用GitHub和Gitee？
可以设置两个远程仓库：
```bash
# GitHub远程仓库
git remote add github https://github.com/用户名/仓库名.git

# Gitee远程仓库  
git remote add gitee https://gitee.com/用户名/仓库名.git

# 推送到两个仓库
git push github master
git push gitee master
```

## 📊 性能对比
| 指标 | Gitee Pages | GitHub Pages |
|------|-------------|--------------|
| 国内访问速度 | 50-100ms | 200-500ms |
| 国外访问速度 | 200-300ms | 50-100ms |
| 稳定性 | 高 | 高 |
| 功能完整性 | 完整 | 完整 |

## 🎉 成功标志
✅ 可通过 `https://用户名.gitee.io/hxbs-tech-website/` 访问  
✅ 国内用户访问速度快  
✅ 所有功能正常工作  
✅ HTTPS安全连接  

---

**立即开始部署，让国内用户快速访问您的公司网站！**

部署时间：2026年4月7日
Gitee官方文档：https://gitee.com/help/articles/4136
