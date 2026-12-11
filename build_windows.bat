@echo off
REM 仅在 Windows 原生机器执行桌面构建；日常功能更新无需运行。
setlocal
chcp 65001 >nul
set PYTHONUTF8=1
set PYTHONIOENCODING=utf-8
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo 请先运行“check_environment.bat”准备桌面构建依赖。
  exit /b 1
)
".venv\Scripts\python.exe" tools\check_environment.py --check --desktop
if errorlevel 1 goto :failed
".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean --windowed --name "BJ261211" ^
  --add-data "templates;templates" ^
  --add-data "static;static" ^
  --collect-all PySide6 ^
  --collect-all shiboken6 ^
  --collect-all uvicorn ^
  --hidden-import PySide6.QtWebEngineWidgets ^
  --hidden-import PySide6.QtWebEngineCore ^
  --hidden-import jinja2 ^
  --hidden-import multipart ^
  desktop.py
if errorlevel 1 goto :failed
if exist "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" (
  "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" setup_windows.iss
  if errorlevel 1 goto :failed
) else if exist "%ProgramFiles%\Inno Setup 6\ISCC.exe" (
  "%ProgramFiles%\Inno Setup 6\ISCC.exe" setup_windows.iss
  if errorlevel 1 goto :failed
) else (
  echo 未安装 Inno Setup，已生成 dist\BJ261211\BJ261211.exe 目录版。
)
echo 构建完成。
pause
exit /b 0
:failed
echo 构建失败，请查看上方错误。
pause
exit /b 1
