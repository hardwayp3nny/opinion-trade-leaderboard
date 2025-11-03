# GitHub Pages 部署指南

## 📋 前置要求

1. **GitHub 账户**: 确保你有 GitHub 账户
2. **Git 已安装**: 确保本地已安装 Git

## 🚀 部署步骤

### 步骤 1: 在 GitHub 上创建新仓库

1. 打开浏览器访问 [GitHub.com](https://github.com)
2. 点击右上角的 "+" 按钮，选择 "New repository"
3. 填写仓库信息：
   - **Repository name**: `opinion-trade-leaderboard` (或你喜欢的名字)
   - **Description**: `Opinion Trade 排行榜查看器 - 美观的区块链交易数据展示`
   - **Visibility**: 选择 "Public" (公开) 或 "Private" (私有)
4. **不要**勾选 "Add a README file"
5. 点击 "Create repository"

### 步骤 2: 获取仓库 URL

创建仓库后，复制仓库的 URL，应该类似：
```
https://github.com/YOUR_USERNAME/opinion-trade-leaderboard.git
```

### 步骤 3: 推送到 GitHub

在终端中运行以下命令（替换 YOUR_USERNAME 为你的 GitHub 用户名）：

```bash
# 添加远程仓库
git remote add origin https://github.com/YOUR_USERNAME/opinion-trade-leaderboard.git

# 推送到 GitHub
git push -u origin master
```

### 步骤 4: 启用 GitHub Pages

1. 进入你的 GitHub 仓库页面
2. 点击顶部菜单的 "Settings" 标签
3. 在左侧菜单中找到并点击 "Pages"
4. 在 "Source" 下拉菜单中选择 "Deploy from a branch"
5. 在 "Branch" 部分：
   - **Branch**: 选择 "master" 或 "main"
   - **Folder**: 选择 "/ (root)"
6. 点击 "Save"

### 步骤 5: 等待部署完成

- GitHub Pages 通常需要 1-2 分钟来部署
- 部署完成后，你会看到类似这样的 URL：
  ```
  https://YOUR_USERNAME.github.io/opinion-trade-leaderboard/
  ```

## 🔧 故障排除

### 问题 1: 推送失败
如果遇到权限问题，尝试使用 SSH 而不是 HTTPS：

```bash
# 生成 SSH key（如果还没有的话）
ssh-keygen -t ed25519 -C "your_email@example.com"

# 添加到 GitHub（复制公钥到 GitHub Settings > SSH and GPG keys）
cat ~/.ssh/id_ed25519.pub

# 使用 SSH URL
git remote set-url origin git@github.com:YOUR_USERNAME/opinion-trade-leaderboard.git
git push -u origin master
```

### 问题 2: 页面显示 404
- 确保选择了正确的分支和文件夹 (root)
- 等待几分钟让部署完成
- 检查仓库是否为公开的（私有仓库需要 GitHub Pro）

### 问题 3: 样式或功能不工作
- 检查浏览器控制台是否有错误
- 确认所有文件都已正确推送
- 确保 `leaderboard.html` 在仓库根目录

## 🎯 访问你的网站

部署完成后，你可以通过以下 URL 访问网站：
```
https://YOUR_USERNAME.github.io/REPOSITORY_NAME/leaderboard.html
```

例如：
```
https://johndoe.github.io/opinion-trade-leaderboard/leaderboard.html
```

## 📝 自定义域名（可选）

如果你想使用自定义域名：

1. 在仓库 Settings > Pages 中
2. 在 "Custom domain" 字段中输入你的域名
3. 配置 DNS 记录指向 GitHub Pages

## 🔄 更新网站

当你修改代码后，推送更新：

```bash
git add .
git commit -m "Update: 你的修改描述"
git push
```

GitHub Pages 会自动重新部署更新。

## 🎉 完成！

现在你的 Opinion Trade 排行榜查看器已经成功托管在 GitHub Pages 上，可以通过互联网访问了！
