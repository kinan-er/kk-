# 快速部署指南：将网站变成公开网址

本文档提供三种方式将华讯博视公司网站部署为公开网址。

## 方案一：GitHub Pages（最推荐）

### 优点：
- ✅ **完全免费**
- ✅ **操作简单**，只需几分钟
- ✅ **支持自定义域名**
- ✅ **全球CDN加速**
- ✅ **自动SSL证书**

### 部署步骤：

1. **准备GitHub账号**
   - 访问 https://github.com
   - 注册新账号或登录

2. **创建新仓库**
   - 点击右上角"+" → "New repository"
   - 仓库名：`hxbs-tech-website`（建议）
   - 选择Public（公开）
   - 不要添加README.md（因为已有）
   - 点击Create repository

3. **使用部署脚本**
   在项目目录下运行：
   ```powershell
   .\deploy_to_github.ps1
   ```
   按照脚本提示操作。

4. **启用GitHub Pages**
   - 访问：`https://github.com/你的用户名/hxbs-tech-website/settings/pages`
   - Source选择"Deploy from a branch"
   - Branch选择"master"
   - Folder选择"/ (root)"
   - 点击Save

5. **等待部署完成**
   - 等待1-3分钟
   - 访问：`https://你的用户名.github.io/hxbs-tech-website/`

### 最终网址：
```
https://你的用户名.github.io/hxbs-tech-website/
```

---

## 方案二：Vercel（最简单）

### 优点：
- ✅ **无需Git知识**
- ✅ **拖拽上传**
- ✅ **自动部署**

### 部署步骤：

1. **访问Vercel**
   - 访问 https://vercel.com
   - 使用GitHub账号登录

2. **创建新项目**
   - 点击"Add New" → "Project"
   - 拖拽项目文件夹上传
   - 或连接GitHub仓库

3. **自动部署**
   - Vercel会自动检测并部署
   - 获得类似 `https://hxbs-tech-website.vercel.app` 的网址

---

## 方案三：腾讯云COS（国内访问快）

### 适合：
- 🇨🇳 **国内用户访问**
- 🏢 **已有腾讯云账号**
- ⚡ **追求访问速度**

### 部署步骤：

1. **登录腾讯云控制台**
   - 访问 https://console.cloud.tencent.com/cos
   - 创建存储桶

2. **配置静态网站托管**
   - 开启静态网站功能
   - 设置索引页为 `index.html`
   - 开启公开访问

3. **上传文件**
   - 将网站所有文件上传到存储桶
   - 获得访问地址：`https://bucket-name.cos.ap-beijing.myqcloud.com`

---

## 下一步：绑定自定义域名

### GitHub Pages绑定域名：
1. 在仓库Settings → Pages
2. 填写Custom domain：`www.hxbs-tech.com`
3. 在域名服务商添加CNAME记录：
   ```
   www  CNAME  你的用户名.github.io
   ```

### 国内备案提醒：
- 如果使用国内服务器（如腾讯云），需要ICP备案
- 备案时间：约7-20个工作日
- 备案后可使用 `.cn` 或 `.com.cn` 域名

---

## 网站维护

### 更新网站内容：
1. 修改本地文件
2. 运行：
   ```bash
   git add .
   git commit -m "更新说明"
   git push
   ```
3. GitHub Pages会自动重新部署

### 查看部署状态：
- GitHub：仓库 → Actions 标签页
- Vercel：项目 → Deployments

---

## 技术支持

如遇问题，请检查：
1. ✅ 文件路径是否正确（相对路径）
2. ✅ 图片是否已上传（logo.png）
3. ✅ GitHub仓库是否为Public
4. ✅ GitHub Pages是否已启用

---

## 成功部署的标志

✅ 网站可通过公开网址访问  
✅ 所有图片正常显示  
✅ 响应式布局正常工作  
✅ 导航菜单功能正常  

---

**🎉 恭喜！您的公司网站现已上线，可供全球访问。**

