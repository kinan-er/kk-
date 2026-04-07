# 湖南华讯博视科技发展有限责任公司官方网站

## 项目概述
这是一个为湖南华讯博视科技发展有限责任公司设计的官方网站，基于Word文档提供的公司简介内容创建。网站采用冷色调设计，体现高科技公司的简洁干练风格。

## 设计特点

### 1. 视觉风格
- **冷色调配色方案**：以蓝色系为主，营造高科技感
- **简洁现代的设计**：无冗余元素，突出内容
- **响应式布局**：适配各种设备屏幕
- **流畅动画效果**：增强用户体验

### 2. 色彩方案
- 主色调：#0a84ff（科技蓝）
- 辅助色：#00c6ff（亮青蓝）
- 强调色：#6c63ff（紫蓝色）
- 背景色：#121212（深灰黑）
- 文字色：#f8f9fa（浅灰白）

### 3. 技术特性
- 纯HTML5/CSS3/JavaScript开发
- 响应式设计（支持移动设备）
- 平滑滚动和动画效果
- SEO优化（结构化数据、meta标签）
- 无障碍访问支持

## 网站结构
1. **首页** - 公司标语和导航
2. **企业概况** - 公司基本信息和统计数据
3. **技术领域** - 三个核心技术方向
4. **产品体系** - 四大产品类别
5. **团队构成** - 人才结构和专业分工
6. **资质与合作** - 认证体系和合作伙伴
7. **经营理念** - 公司价值观和文化
8. **联系我们** - 联系方式和服务理念

## 文件结构
```
project/
├── index.html          # 主页面
├── css/
│   └── style.css      # 样式文件
├── js/
│   └── script.js      # 交互脚本
├── README.md          # 说明文档
└── docx_content.txt   # Word文档提取内容
```

## 如何运行
1. 直接双击 `index.html` 在浏览器中打开
2. 或使用本地服务器（如Python的http.server）：
   ```bash
   python -m http.server 8000
   ```
   然后在浏览器访问 `http://localhost:8000`

## GitHub Pages 部署

### 方法一：手动部署到GitHub
1. 访问 https://github.com 并登录
2. 点击右上角"+" → "New repository"
3. 设置仓库名（如：`hxbs-tech-website`）
4. 选择Public（公开仓库）
5. 不要添加README.md（因为已有）
6. 点击Create repository创建

在本地终端执行：
```bash
# 添加远程仓库
git remote add origin https://github.com/你的用户名/hxbs-tech-website.git

# 推送代码
git push -u origin master
```

7. 进入GitHub仓库设置：
   - 进入Settings → Pages
   - Source选择"Deploy from a branch"
   - Branch选择"master"或"main"（根据你的分支名）
   - Folder选择"/ (root)"
   - 点击Save

等待几分钟，获得公开网址：`https://你的用户名.github.io/hxbs-tech-website/`

### 方法二：使用部署脚本
运行项目中的 `deploy_to_github.ps1` 脚本，按照提示操作。

## 网站访问地址
部署成功后，网站将可通过以下地址访问：
- GitHub Pages：`https://你的用户名.github.io/仓库名/`
- 可绑定自定义域名：`www.hxbs-tech.com`

## 内容来源
网站所有文案内容来自文档：`C:/Users/intel/Documents/华讯简介.docx`

## 功能特性
- 平滑滚动导航
- 移动端适配菜单
- 滚动动画效果
- 互动式元素
- 视觉层次分明

## 优化建议
1. 未来可以添加：
   - 图片轮播展示
   - 产品详细页
   - 案例展示
   - 新闻动态
   - 在线咨询表单

2. 性能优化：
   - 图片懒加载
   - 代码压缩
   - 浏览器缓存

## 版权信息
© 2014-2026 湖南华讯博视科技发展有限责任公司
本网站设计仅供展示使用