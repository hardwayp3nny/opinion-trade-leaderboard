#!/bin/bash

# Opinion Trade Leaderboard - GitHub Pages 部署脚本
# 使用方法: ./deploy.sh YOUR_GITHUB_USERNAME

if [ $# -eq 0 ]; then
    echo "❌ 请提供你的 GitHub 用户名"
    echo "用法: ./deploy.sh YOUR_GITHUB_USERNAME"
    exit 1
fi

USERNAME=$1
REPO_NAME="opinion-trade-leaderboard"
REPO_URL="https://github.com/${USERNAME}/${REPO_NAME}.git"

echo "🚀 开始部署到 GitHub Pages..."
echo "📝 用户名: $USERNAME"
echo "📁 仓库: $REPO_NAME"
echo "🔗 URL: $REPO_URL"

# 检查是否已经配置了远程仓库
if git remote get-url origin 2>/dev/null | grep -q "github.com"; then
    echo "⚠️  远程仓库已存在，更新 URL..."
    git remote set-url origin "$REPO_URL"
else
    echo "➕ 添加远程仓库..."
    git remote add origin "$REPO_URL"
fi

# 推送代码
echo "📤 推送代码到 GitHub..."
if git push -u origin master; then
    echo "✅ 代码推送成功！"
    echo ""
    echo "🌐 你的网站将在以下地址可用："
    echo "https://${USERNAME}.github.io/${REPO_NAME}/leaderboard.html"
    echo ""
    echo "📋 接下来请手动操作："
    echo "1. 访问你的 GitHub 仓库: https://github.com/${USERNAME}/${REPO_NAME}"
    echo "2. 点击 Settings > Pages"
    echo "3. 选择 'Deploy from a branch'"
    echo "4. 选择分支 'master' 和文件夹 '/ (root)'"
    echo "5. 点击 Save"
    echo ""
    echo "⏱️  部署通常需要 1-2 分钟完成"
else
    echo "❌ 推送失败，请检查："
    echo "1. GitHub 用户名是否正确"
    echo "2. 仓库是否已创建: https://github.com/${USERNAME}/${REPO_NAME}"
    echo "3. 网络连接是否正常"
    echo "4. 如果是权限问题，请查看 GITHUB_SETUP.md 中的 SSH 配置指南"
fi
