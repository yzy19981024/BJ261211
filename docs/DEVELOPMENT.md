# 开发与维护约定

## 目录职责

- `app/main.py`：FastAPI 应用、路由装配、健康检查和首页。
- `app/config.py`：统一配置数据路径、上传目录、备份目录和上传限制。
- `app/database.py`：SQLite 连接、结构初始化、迁移和一致性备份。
- `app/routes/imports.py`：Excel 上传批次、隐藏/恢复、按批次清理数据。
- `app/routes/quotes.py`：多货号精确/模糊查询、历史查询、报价修改/删除。
- `app/routes/database.py`：数据库记录管理、分页、批量删除、四种导出、备份/恢复/删除。
- `app/routes/settings.py`：界面设置读写、背景媒体上传/删除/访问。
- `app/routes/quote_sheet.py`：报价单 xlsx 导出与临时下载。
- `app/services/pricing.py`：报价价格/折扣唯一计算入口。
- `app/services/excel_service.py`：Excel 字段、别名、导入解析和导出模板。
- `app/services/quote_service.py`：最新报价、历史报价和模糊查询。
- `app/services/ui_settings.py`：`ui_settings.json` 与 `uploads/ui/` 的本地设置存储。
- `templates/`、`static/`：页面结构、样式和交互。
- `desktop.py`：桌面窗口、本地服务生命周期和用户数据目录。
- `tools/check_environment.py`：环境/依赖版本检查与修复；仅在需要时运行。

## 日常迭代规则

1. 先明确本次功能和受影响文件。
2. 只修改对应业务逻辑，不顺手更改依赖、启动方式、数据路径或构建配置。
3. 查看 Git 差异，只运行与本次改动相关的测试。
4. 不要求每次重新创建虚拟环境、不重新安装依赖、不重新构建所有平台。
5. 环境/依赖/版本检查仅在出现环境错误、首次部署、依赖变更或正式构建时运行。
6. 按用户明确要求，普通功能测试不强制建立虚拟数据库；直接使用本地现有数据库进行必要的只读或非破坏性验证，减少测试准备工作。涉及删除/覆盖等操作时，先明确操作范围，不做无意义的重复备份流程。
7. 数据库结构变更、启动生命周期变更和发布前，才扩大测试范围。
8. 任何修改都要更新 `PROJECT_STATE.md`；业务规则变化同步更新 `docs/PRODUCT_RULES.md`。
9. 每次成功运行后，把已验证的环境/依赖版本、测试命令和结果记录到 `PROJECT_STATE.md` 与 `AI_HANDOFF.md`，作为固定基线；后续不重复环境检查，除非环境异常、依赖变更或正式发布。
10. 新问题先记录到 `docs/ISSUES.md`（编号、文件/行号、状态、下一步）；后续按记录精准处理，不重复通读无关代码。

## 环境基线

- Python：3.11.x（构建工作流）；本地检查脚本允许 3.11.x/3.12.x。
- FastAPI：0.167.0
- Starlette：1.10.0
- Pydantic：2.14.4
- Uvicorn：0.56.0
- OpenPyXL：3.1.5
- PySide6：6.8.3
- PyInstaller：6.18.0
- python-multipart 与 Jinja2 使用兼容版本范围，具体安装版本由环境检查脚本显示。
- `requirements*.txt` 的注释保持 ASCII，避免 Windows pip 以 cp1252 读取时报 `UnicodeDecodeError`。
- Windows 批处理入口统一设置 `chcp 65001`、`PYTHONUTF8=1`、`PYTHONIOENCODING=utf-8`，避免中文输出在 cp1252 控制台/管道中报 `UnicodeEncodeError`。
- macOS 构建使用 `--codesign-identity "-"` 并执行 `codesign --verify --deep --strict`；不要恢复 `--collect-all PySide6`，否则会收进 Assistant.app 等嵌套应用导致签名失败。

核心版本来自此前项目运行/构建记录。未能从历史记录恢复的辅助依赖精确版本不伪造，保持兼容范围。

## 环境脚本

- macOS：双击 `check_environment.command`
- Windows：双击 `check_environment.bat`
- 命令行检查：`.venv` 中的 Python 执行 `tools/check_environment.py --check`
- 自动修复：执行 `tools/check_environment.py --repair`
- 同时检查桌面构建依赖：增加 `--desktop`

脚本只在用户主动运行时检查/修复当前项目 `.venv`。正常启动和普通功能更新不触发依赖安装或升级。

## Git 提交规则

- 仓库建议保持私有：`BJ261211`。
- 基线提交后建立版本 Tag；新功能按小步提交。
- 不使用 `git add .`；逐个指定本次变更文件。
- 提交前检查 `git status --short` 与 `git diff --stat`、`git diff`。
- 不把数据库、上传文件、备份、`.venv`、密钥或客户资料提交到 Git。
- 依赖升级、数据库迁移、桌面构建配置变更必须单独提交并可回滚。
