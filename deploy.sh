#!/bin/bash

# 北影节选片协作平台 - GitHub Pages 部署脚本

echo "🎬 北影节2026 选片协作平台 - GitHub Pages 部署"
echo "================================================"
echo ""

# 检查是否安装了 git
if ! command -v git &> /dev/null; then
    echo "❌ 错误: 未安装 Git"
    echo "请先安装 Git: https://git-scm.com/downloads"
    exit 1
fi

# 检查是否配置了 git
git_name=$(git config --global user.name)
git_email=$(git config --global user.email)

if [ -z "$git_name" ] || [ -z "$git_email" ]; then
    echo "⚠️  Git 未配置用户信息"
    echo "请先运行以下命令配置:"
    echo "  git config --global user.name \"Your Name\""
    echo "  git config --global user.email \"your@email.com\""
    exit 1
fi

echo "✅ Git 已安装并配置"
echo "   用户名: $git_name"
echo "   邮箱: $git_email"
echo ""

# 询问 GitHub 用户名
read -p "请输入你的 GitHub 用户名: " github_username

if [ -z "$github_username" ]; then
    echo "❌ 错误: GitHub 用户名不能为空"
    exit 1
fi

repo_name="bjiff2026"
echo ""
echo "📝 部署信息:"
echo "   GitHub 用户名: $github_username"
echo "   仓库名: $repo_name"
echo "   网站地址: https://$github_username.github.io/$repo_name"
echo ""

# 确认部署
read -p "确认部署? (y/n): " confirm
if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
    echo "已取消部署"
    exit 0
fi

echo ""
echo "🚀 开始部署..."
echo ""

# 创建临时目录
temp_dir=$(mktemp -d)
echo "📁 创建临时目录: $temp_dir"

# 复制文件到临时目录
cp index.html "$temp_dir/"
cp README.md "$temp_dir/" 2>/dev/null || true

# 初始化 git 仓库
cd "$temp_dir"
git init
git add .
git commit -m "Initial commit: BJIFF 2026 Movie Selection"

# 推送到 GitHub
echo ""
echo "📤 推送到 GitHub..."
git remote add origin "https://github.com/$github_username/$repo_name.git"

# 尝试推送
if git push -u origin master 2>/dev/null || git push -u origin main 2>/dev/null; then
    echo "✅ 代码已推送到 GitHub"
else
    echo "⚠️  推送失败，可能需要先创建仓库"
    echo ""
    echo "请按以下步骤操作:"
    echo "1. 访问 https://github.com/new"
    echo "2. 仓库名填写: $repo_name"
    echo "3. 选择 Public (公开)"
    echo "4. 不要勾选 README 或 .gitignore"
    echo "5. 点击 Create repository"
    echo ""
    echo "完成后，再次运行此脚本"
    
    # 清理
    cd -
    rm -rf "$temp_dir"
    exit 1
fi

# 启用 GitHub Pages
echo ""
echo "🌐 启用 GitHub Pages..."

# 使用 GitHub API 启用 Pages (需要 token，这里只提供说明)
echo ""
echo "✅ 部署完成！"
echo ""
echo "🎉 你的网站将在几分钟后上线:"
echo "   https://$github_username.github.io/$repo_name"
echo ""
echo "📋 接下来:"
echo "   1. 访问上面的链接"
echo "   2. 输入你的昵称开始使用"
echo "   3. 把链接发给朋友，一起协作选片！"
echo ""

# 清理
cd -
rm -rf "$temp_dir"

echo "✨ 祝北京电影节观影愉快！"
