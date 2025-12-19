# 登录页本地预览与截图指南

使用本指南可以在本地快速预览 `index.html` / `login.html`，并生成界面截图用于评审。

## 启动本地静态服务
在仓库根目录执行：

```bash
python -m http.server 8000
```

浏览器访问 <http://localhost:8000/> 即可查看登录页。按下 `Ctrl+C` 可关闭服务。

### 常见“Not Found”排查
- **未在仓库根目录启动服务**：确认运行 `python -m http.server 8000` 时当前目录是包含 `index.html` 的仓库根目录。若误入其他目录会导致 404。
- **访问了错误路径**：默认首页是 `/` 或 `/index.html`，如果浏览器地址栏出现 `/login`、`/login.html/` 等多余路径，请改为 <http://localhost:8000/> 或 <http://localhost:8000/index.html> 再刷新。
- **端口被占用/防火墙拦截**：当终端提示端口占用，换用空闲端口（例如 `python -m http.server 8080`），并在浏览器访问对应端口。若启用了安全软件/防火墙，请允许本机访问。
- **服务未正常启动或已退出**：终端窗口必须保持开启且无报错。如果看到异常信息或意外退出，重新执行启动命令；若缺少 Python，请先安装或使用其他静态服务器（如 `npx serve .`）。
- **浏览器缓存异常**：遇到仍显示 404，可在无痕模式打开或清除缓存后重试，确保加载的是最新本地文件。

## 自动化截图（可选）
如需生成预览图，可在新终端安装 Playwright（如未安装）并截图：

```bash
pip install playwright
python -m playwright install chromium
python - <<'PY'
from playwright.sync_api import sync_playwright

with sync_playwright() as p:
    browser = p.chromium.launch()
    page = browser.new_page(viewport={"width": 1280, "height": 720})
    page.goto("http://localhost:8000/", wait_until="networkidle")
    page.screenshot(path="login-preview.png", full_page=True)
    browser.close()
PY
```

生成的 `login-preview.png` 会保存在仓库根目录，可直接发送评审。
