# Opinion Trade 排行榜查看器

一个美观的网页应用，用于查看Opinion Trade平台的各种排行榜数据。

## 功能特点

- 🏆 **多种排行榜**: 支持交易量、积分、利润三种排行榜类型
- ⏰ **时间范围选择**: 支持全部时间、1天、7天、30天等不同时间范围
- 👤 **用户头像**: 自动加载用户的头像，支持缓存优化
- 💰 **数据格式化**: 使用K（千）和M（百万）单位显示大数字
- 🔍 **用户详情**: 点击任意用户查看详细信息悬浮窗
- 👤 **Profile链接**: 直接跳转到用户的Opinion Trade profile页面
- 💼 **钱包详情**: 跳转到BSCScan查看用户的多签钱包地址
- 🔄 **实时刷新**: 一键刷新获取最新数据
- 📊 **数据导出**: 支持导出CSV文件（排名、用户名、钱包地址、多签地址）
- 📱 **响应式设计**: 支持移动端和桌面端
- ⚡ **后台加载**: 头像和多签地址后台异步加载，提升用户体验

## 使用方法

### 本地开发

#### 1. 启动本地服务器

```bash
cd /path/to/opiniondashboard
python3 -m http.server 3000
```

#### 2. 打开浏览器

访问 `http://localhost:3000/leaderboard.html`

### 部署到 GitHub Pages

#### 快速部署（推荐）

1. **在 GitHub 上创建仓库**
   - 访问 [GitHub.com](https://github.com) 并创建新仓库
   - 仓库名建议：`opinion-trade-leaderboard`

2. **运行部署脚本**
   ```bash
   ./deploy.sh YOUR_GITHUB_USERNAME
   ```
   例如：
   ```bash
   ./deploy.sh johndoe
   ```

3. **启用 GitHub Pages**
   - 访问你的仓库页面
   - 点击 **Settings** > **Pages**
   - 选择 **"Deploy from a branch"**
   - 选择分支 **master** 和文件夹 **/(root)**
   - 点击 **Save**

4. **访问你的网站**
   部署完成后，网站将在以下地址可用：
   ```
   https://YOUR_USERNAME.github.io/opinion-trade-leaderboard/leaderboard.html
   ```

#### 手动部署

如果自动脚本有问题，请参考 `GITHUB_SETUP.md` 中的详细手动部署指南。

### 3. 交互操作

- **查看排行榜**: 页面自动加载并显示排行榜数据
- **切换类型**: 使用下拉菜单切换交易量/积分/利润排行榜
- **切换时间**: 选择不同的时间范围（全部时间/1天/7天/30天）
- **查看用户详情**: 点击任意用户卡片打开悬浮窗
- **访问Profile**: 在悬浮窗中点击"👤 查看Profile"按钮
- **查看钱包**: 在悬浮窗中点击"💰 钱包详情"按钮
- **导出数据**: 点击"📥 导出CSV"按钮下载当前排行榜数据

## 数据来源

- **实时数据**: 直接通过API获取最新的排行榜数据、用户信息和头像
- **缓存机制**: 用户头像会被缓存以提升性能
- **多签地址**: 动态获取用户的多签钱包地址

## 文件结构

```
/Users/liujunchi/codes/makebet/opiniondashboard/
├── leaderboard.html      # 主网页文件
└── README.md            # 使用说明
```

## API接口

- 排行榜数据: `https://proxy.opinion.trade:8443/api/bsc/api/v2/leaderboard`
- 用户信息: `https://proxy.opinion.trade:8443/api/bsc/api/v2/user/{address}/profile`

## 技术栈

- **HTML5**: 页面结构
- **CSS3**: 现代化样式设计
- **JavaScript (ES6+)**: 交互逻辑和API调用
- **Fetch API**: HTTP请求处理
