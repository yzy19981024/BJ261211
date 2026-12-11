@echo off
setlocal
chcp 65001 >nul
set PYTHONUTF8=1
set PYTHONIOENCODING=utf-8
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
  echo 未找到 Python Launcher。请先安装 Python 3.11 或 3.12。
  pause
  exit /b 1
)
if exist ".venv\Scripts\python.exe" (
  ".venv\Scripts\python.exe" -c "import sys; raise SystemExit(0 if sys.version_info[:2] in ((3,11),(3,12)) else 1)"
  if errorlevel 1 (
    echo 发现旧虚拟环境的 Python 版本不兼容，正在重建项目 .venv……
    rmdir /s /q .venv
  )
)
if not exist ".venv\Scripts\python.exe" (
  py -3.11 -m venv .venv
  if errorlevel 1 py -3.12 -m venv .venv
  if errorlevel 1 goto :failed
)
".venv\Scripts\python.exe" tools\check_environment.py --repair --desktop
if errorlevel 1 goto :failed
echo 环境检查与修复完成。
pause
exit /b 0
:failed
echo 环境检查或修复失败，请查看上方提示。
pause
exit /b 1
