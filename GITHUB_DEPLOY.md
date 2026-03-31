# GitHub Pages 部署指南

## 快速部署（推荐）

### 方式一：使用部署脚本（Mac/Linux）

1. **打开终端**，进入项目目录：
```bash
cd "/Users/chenxi/Downloads/CC—北影节"
```

2. **运行部署脚本**：
```bash
./deploy.sh
```

3. **按提示操作**：
   - 输入你的 GitHub 用户名
   - 确认部署
   - 如果提示创建仓库，访问 https://github.com/new 创建同名仓库
   - 再次运行脚本

4. **完成！** 访问 `https://你的用户名.github.io/bjiff2026`

---

### 方式二：手动部署（适合Windows或脚本失败时）

#### 第一步：创建 GitHub 仓库

1. 访问 https://github.com/new
2. **Repository name**: `bjiff2026`
3. 选择 **Public** (公开)
4. **不要勾选** "Add a README file"
5. 点击 **Create repository**

#### 第二步：上传文件

在仓库页面，点击 **"uploading an existing file"** 链接：

1. 拖拽或选择 `index.html` 文件
2. Commit message 填写: `Initial commit`
3. 点击 **Commit changes**

#### 第三步：启用 GitHub Pages

1. 点击仓库的 **Settings** 标签
2. 左侧菜单选择 **Pages**
3. **Source** 选择 "Deploy from a branch"
4. **Branch** 选择 "main" (或 "master")，文件夹选 "/ (root)"
5. 点击 **Save**

#### 第四步：访问网站

等待 2-5 分钟后，访问：
```
https://你的用户名.github.io/bjiff2026
```

---

## 更新网站

如果修改了文件，需要重新上传：

1. 访问 GitHub 仓库
2. 点击 `index.html` 文件
3. 点击右上角的 **...** → "Edit"
4. 粘贴新内容
5. 点击 **Commit changes**

---

## 常见问题

### Q: 网站显示 404
- 等待 5 分钟再试
- 检查 Settings > Pages 配置正确
- 确认仓库是 Public

### Q: 中文显示乱码
- 已添加 `<meta charset="UTF-8">`，一般不会出现
- 如仍有问题，尝试刷新或换浏览器

### Q: 协作不同步
- 确保两人访问的是同一个网址
- 检查浏览器是否支持 JavaScript
- 尝试刷新页面

---

## 需要帮助？

查看 GitHub Pages 官方文档：
https://docs.github.com/en/pages

或在 GitHub 社区提问：
https://github.com/orgs/community/discussions