#!/bin/bash
# 仅在 Mac 原生机器执行桌面构建；日常功能更新无需运行。
set -euo pipefail
cd "$(dirname "$0")"
if [[ ! -x ".venv/bin/python" ]]; then
  echo "请先运行 ./check_environment.command 准备桌面构建依赖。"
  exit 1
fi
.venv/bin/python tools/check_environment.py --check --desktop
.venv/bin/python -m PyInstaller --noconfirm --clean --windowed \
  --name "BJ261211" \
  --osx-bundle-identifier "com.baojia.xiaoguanjia" \
  --add-data "templates:templates" \
  --add-data "static:static" \
  --collect-all PySide6 \
  --collect-all shiboken6 \
  --collect-all uvicorn \
  --hidden-import PySide6.QtWebEngineWidgets \
  --hidden-import PySide6.QtWebEngineCore \
  --hidden-import jinja2 \
  --hidden-import multipart \
  desktop.py
hdiutil create -volname "BJ261211" -srcfolder "dist/BJ261211.app" \
  -ov -format UDZO "dist/BJ261211_Mac.dmg"
echo "构建完成：dist/BJ261211_Mac.dmg"
