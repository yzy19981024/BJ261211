# AI 会话交接摘要（每次迭代持续更新）

## 项目身份

- 项目与文件名：`BJ261211`。应用界面保留原有中文产品显示名称。
- 项目目录：`BJ261211`。
- 建议 GitHub 私有仓库 slug：`BJ261211`。
- 当前版本：1.0.0（新项目基线包）。
- 项目与旧仓库 `quote-lookup-desktop` 分离；压缩包内包含新初始化的本地 `.git` 仓库，不含旧历史和客户数据库。

## 用户明确的开发方式（优先级很高）

1. 已成功运行的环境和依赖固定下来；每次成功运行后把已验证版本、测试命令和结果写入本文件与 `PROJECT_STATE.md`。普通功能更新不重复环境/依赖/版本测试，只有出现相关问题或首次部署/依赖变更/发布时才运行环境脚本。
2. 减少冗余操作；普通功能测试不强制创建虚拟数据库。按用户当前要求使用本地现有数据进行普通功能验证，不重复搭建测试数据环境；避免无意义的备份和校验流程。
3. 免费版上下文有限，重要业务规则、架构、已做修改、未完成事项、错误根因、Git 基线和用户偏好必须持续写入本文件与 `PROJECT_STATE.md`；问题位置与状态记录在 `docs/ISSUES.md`，后续按编号精准处理，避免重复通读。
4. 以已知成功项目成果为基础，创建独立项目，不继续在旧仓库上反复修改。
5. 环境检查/修复独立放在 `tools/check_environment.py` 与双击脚本中，不放进日常启动流程。
6. 代码保持简洁、职责清晰，关键业务逻辑与数据流有详细中文注释，便于直接通过 Git 修改。
7. 每轮给用户一组简短操作，等待完整输出后再继续；不擅自提交、推送或改动旧仓库。

## 业务规则摘要

- 多货号精确查询（分隔符、去重、最多 200、每货号最新）＋单关键词模糊查询（仅货号/名称，每货号最新，最多 10 条）；结果为多卡片，每张都有复制、历史、原始聊天和复制预览。
- Excel 多批次上传；同 SHA-256 阻止重复导入；不同文件相同报价内容保留。
- 上传管理删除只隐藏记录，可恢复；数据库管理的按批次永久删除只删除该批次报价，保留来源元数据。
- 数据库支持手动新增、修改、单条删除、批量删除、来源筛选。
- 导出四种范围：全部有效数据、当前筛选、指定批次、手动勾选；工作簿有报价数据/导出信息/模板说明。
- 货号文本格式保留前导零；原始聊天文本不摘要、不截断。
- 报价计算规则详见 `docs/PRODUCT_RULES.md` 和 `app/services/pricing.py`。
- 复制格式为 `参数名:参数值`（英文冒号、冒号后无空格），单行、字段间两个空格；复制字段可选、可用 ↑/↓ 排序，只在本次运行有效；推荐系数 >0.90 高亮。
- 数据库备份/恢复、删除前备份等现有功能保留。

## 环境与打包基线

- Python 3.11 构建；本地环境检查允许 Python 3.11/3.12。
- FastAPI 0.167.0；Starlette 1.10.0；Pydantic 2.14.4；Uvicorn 0.56.0；OpenPyXL 3.1.5。
- 本地已验证测试环境：Python 3.12.12 + 项目 `.venv` + `requirements.txt`；7/7 单元测试与 `pip check` 通过。桌面构建依赖（PySide6/PyInstaller）尚未安装。
- 2026-12-11：macOS Intel 包已成功运行（用户确认）；环境、依赖、构建/启动配置锁定，非必要不再检查或修改。
- PySide6 6.8.3；PyInstaller 6.18.0（此前三平台构建曾成功使用该组合）。
- macOS Intel、macOS Apple Silicon、Windows x64 分别原生构建。
- 用户数据路径继续沿用 `QuoteLookup`，以兼容本地既有数据库：Mac `~/Library/Application Support/QuoteLookup`；Windows `%LOCALAPPDATA%\\QuoteLookup`。

## 已知历史问题及避免重犯

- Starlette 模板调用旧 API 曾导致 `TypeError: unhashable type: 'dict'`；本项目入口改为 `TemplateResponse(request=request, name="index.html")`。
- PyInstaller 6.13.0 收集 PySide6 Qt3DAnimation 资源时发生资源冲突；升级到 6.18.0 后此前三平台构建成功。不要随意降级或改收集参数。
- 曾经三平台构建成功，之后旧仓库 workflow 被缩减为 Intel-only；新仓库要独立维护三平台 workflow。
- 不能把 GitHub Actions 绿色或产物存在说成最终安装包实机验收通过。
- 正常功能更新不要重新安装全部依赖或重新构建三平台。

## 当前新项目包状态

- 已从 `quote_lookup_v3.0.2_github_source_no_customer_data.zip` 提取代码作为重建参考。
- 已将项目目录统一命名为 `BJ261211`，项目文件路径均使用 ASCII 英文，整理业务说明、开发说明和会话交接文档。
- 已增加独立环境检查/修复脚本，日常启动不自动检查依赖。
- 已修正 FastAPI 首页的 Starlette 模板调用方式，并添加 `/health`。
- 已移除任何数据库文件；保留空 `data/` 目录。
- 基线曾执行 Python 语法编译、应用模块导入、核心报价/Excel 往返测试（5/5）、JavaScript 语法检查和 Actions YAML 解析，均通过。
- 2026-12-11 迭代：改为单货号查询（输入框保持原大小）；市场价为 0 不补算采购价/推荐价（含旧库回填条件）；保留无法解析的采购价原文；复制改为 `参数名:参数值` 单行、字段间两个空格，支持 ↑/↓ 排序；macOS 启动脚本已设为可执行，`.gitignore` 已补 WAL/SHM/.env。本地 Python 3.12.12 `.venv` 安装 runtime 依赖；7/7 单元测试、`pip check`、`app.main` 导入、Python/JavaScript 语法检查均通过；未启动应用/数据库。
- 2026-12-11 构建修复：`requirements*.txt` 注释改为 ASCII，解决 Windows pip 以 cp1252 读取时的 `UnicodeDecodeError`；依赖版本未变。
- 2026-12-11 构建修复：Windows 批处理统一设置 `chcp 65001`、`PYTHONUTF8=1`、`PYTHONIOENCODING=utf-8`，解决中文输出时的 `UnicodeEncodeError`。
- 2026-12-11 macOS 构建修复：`build_mac.sh` 加 `--codesign-identity "-"` 并校验 bundle；移除 `--collect-all PySide6`，避免 Assistant.app 符号链接循环。本地已构建并通过 `codesign --verify --deep --strict`；DMG 需在 CI/非沙箱 macOS 生成。当前为 ad-hoc 签名，未公证，首次打开仍需 `xattr` 或“仍要打开”。
- 2026-12-12 第一阶段：显示名改为“一方报价管理系统”；桌面版开启 JS 剪贴板、增加下载保存对话框；多货号精确＋单关键词模糊查询（仅货号/名称、每货号最新、最多10条）；多结果卡片共享复制设置并显示复制预览；导出改为直接 URL。7/7 测试、临时库查询断言、Mac 构建/签名/临时 HOME 启动冒烟通过；复制/下载的界面交互待用户验收。
- 新项目包尚未完成 Windows 实机运行和三平台打包验收；macOS Intel 已由用户确认可运行。
- 本地 Git 仓库为 `main` 分支；`origin` 已配置并已推送；远程仓库是否私有待确认；尚无版本 Tag。

## 后续迭代必须更新

每次完成工作，更新 `PROJECT_STATE.md` 和本文件：修改文件、功能状态、测试结果、Git commit/tag、未解决问题、下一步。只记录实际做过的事，不把计划写成已完成。
