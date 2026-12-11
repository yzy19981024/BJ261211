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
  --codesign-identity "-" \
  --add-data "templates:templates" \
  --add-data "static:static" \
  --collect-all uvicorn \
  --hidden-import PySide6.QtWebEngineWidgets \
  --hidden-import PySide6.QtWebEngineCore \
  --hidden-import jinja2 \
  --hidden-import multipart \
  desktop.py
# 不要恢复 --collect-all PySide6：它会收进 PySide6 自带的 Assistant.app 等嵌套应用，
# 导致 bundle 签名时出现符号链接循环；PySide6 hooks 会收集实际导入的 Qt 组件。
# PyInstaller 只在主可执行文件上做 ad-hoc 签名时，bundle 资源封印不完整，
# 下载后会被 macOS 误报为“已损坏”。--codesign-identity "-" 会给整个 bundle 做 ad-hoc 签名。
echo "校验应用签名..."
codesign --verify --deep --strict --verbose=2 "dist/BJ261211.app"
DMG_PATH="dist/BJ261211_Mac.dmg"
VOLNAME="BJ261211"
if [[ -n "${GITHUB_RUN_NUMBER:-}" ]]; then
  # CI 上使用唯一卷名，避免并发/残留挂载导致 Resource busy。
  VOLNAME="BJ261211-${GITHUB_RUN_NUMBER}"
fi
rm -f "$DMG_PATH" 2>/dev/null || true
created=0
for attempt in 1 2 3 4 5; do
  # GitHub macOS runner 偶发 hdiutil Resource busy，重试并清理同名挂载。
  if hdiutil create -volname "$VOLNAME" -srcfolder "dist/BJ261211.app" \
      -fs HFS+ -ov -format UDZO "$DMG_PATH"; then
    created=1
    break
  fi
  rm -f "$DMG_PATH" 2>/dev/null || true
  echo "hdiutil create 失败（第 ${attempt} 次），$((attempt * 3)) 秒后重试..."
  sleep $((attempt * 3))
done
if [[ "$created" -ne 1 ]]; then
  echo "DMG 创建失败：dist/BJ261211_Mac.dmg"
  exit 1
fi
echo "构建完成：dist/BJ261211_Mac.dmg"
