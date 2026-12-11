# 问题跟踪（精准定位，避免重复通读）

更新规则：
- 每轮先读本文件；只打开与当前问题相关的文件/行，除非需要确认调用关系。
- 新问题先记录编号、位置、现象、下一步，再修改代码。
- 位置使用相对路径和行号；行号变化时以函数名/关键字为准并顺手更新。
- 状态：`open` / `doing` / `fixed` / `pending-user` / `wontfix`。

## Open

- ISSUE-007 `[open]` [database.py](../app/database.py#L144-L177)：旧库回填仍重复实现 `_num`/`_factor`/`_fmt` 和推荐公式，与 `pricing.py` 有漂移风险。下一步：单独重构并补迁移测试。
- ISSUE-009 `[open]` [app.js](../static/app.js#L68)：历史按钮把 `encodeURIComponent` 结果拼进单引号内联 `onclick`，单引号未编码，存在存储型 XSS 风险。下一步：改为 `data-*` + 事件委托。
- ISSUE-010 `[open]` [check_environment.py](../tools/check_environment.py#L95-L101)：`--repair` 未校验当前解释器是否项目 `.venv`，直接对系统 Python 运行可能改动全局环境。下一步：增加 `.venv` 校验。
- ISSUE-012 `[open]` [desktop.py](../desktop.py#L150-L160)：桌面就绪检查请求 `/` 而不是 `/health`；模板异常会误报启动失败。下一步：改用 `/health`。
- ISSUE-016 `[open]` [config.py](../app/config.py#L14-L17)、[imports.py](../app/routes/imports.py#L20)：`UPLOAD_DIR`/`MAX_UPLOAD_MB` 未实际使用，上传上限硬编码 30MB；README 提到 `uploads/`。下一步：统一配置或修正文档。

## Pending user

- ISSUE-013 `[pending-user]` [quote_service.py](../app/services/quote_service.py#L15)：最新报价按文本日期/时间排序；混合 `2026/12/10` 与 `2026-12-10` 可能错序。需确认导入格式是否统一。
- ISSUE-014 `[pending-user]` [database.py](../app/database.py#L95-L96)、[database.py](../app/database.py#L137-L158)：旧库迁移备份/回填路径未在数据库副本验证，存在事务/锁风险；不得直接对正式库测试。
- ISSUE-015 `[pending-user]` [PROJECT_STATE.md](../PROJECT_STATE.md#L43)：V1.1 开发标准/V1.0 验收目录未随包提供，无法核对验收状态。
- ISSUE-017 `[pending-user]` [app.js](../static/app.js#L88-L104)：历史弹窗只展示部分字段；“完整历史报价”是否要求展示全部字段待确认。
- ISSUE-018 `[pending-user]` `origin` 已配置并推送，但远程仓库是否私有、提交身份是否保留占位身份待确认。
- ISSUE-023 `[pending-user]` macOS 目前只有 ad-hoc 签名，未做 Apple Developer ID 公证；首次打开仍需清除 quarantine 或“仍要打开”。彻底免提示需要 Developer ID 证书和 notarization。

## Fixed

- ISSUE-001 `[fixed]` [quotes.py](../app/routes/quotes.py#L23-L45)：多货号拆分/单货号限制；已恢复多货号精确查询（分隔符、去重、最多200）并新增模糊查询。
- ISSUE-002 `[fixed]` [pricing.py](../app/services/pricing.py#L51-L62)、[pricing.py](../app/services/pricing.py#L81-L84)：市场价为 0 仍补算采购价；已改为不补算，推荐销售价格为空。
- ISSUE-003 `[fixed]` [pricing.py](../app/services/pricing.py#L51-L62)：无法解析的采购价被覆盖；已保留原文。
- ISSUE-004 `[fixed]` [app.js](../static/app.js#L74-L90)：复制改为 `参数名:参数值` 单行、字段间两个空格，支持 ↑/↓ 排序；失败不再误报成功。
- ISSUE-005 `[fixed]` [start_mac.command](../start_mac.command)、[check_environment.command](../check_environment.command)：Git 模式已改为 `100755`；双击行为仍需实机确认。
- ISSUE-006 `[fixed]` [GIT_START.md](../GIT_START.md#L5-L15)：远程已配置/已推送的过期说明已修正。
- ISSUE-008 `[fixed]` [.gitignore](../.gitignore#L1-L10)：已补 `*.db-wal`、`*.db-shm`、`.env`。
- ISSUE-011 `[fixed]` [app.js](../static/app.js#L195-L236)、[database.py](../app/routes/database.py#L29-L45)：数据库列表改为每页 20 条，增加第一页/上一页/下一页/最后一页图形按钮和页码；后端返回筛选后总数。
- ISSUE-019 `[fixed]` [index.html](../templates/index.html#L9-L11)、[style.css](../static/style.css#L1)：输入框恢复原有高度，仅取消多货号识别。
- ISSUE-024 `[fixed]` [desktop.py](../desktop.py#L104-L125)：一键复制无效；已开启 `JavascriptCanAccessClipboard` 并保留 JS 降级，打包版启动冒烟通过，复制交互待用户验收。
- ISSUE-025 `[fixed]` [desktop.py](../desktop.py#L127-L146)、[index.html](../templates/index.html#L14)：模板无下载；已连接 `downloadRequested` 并弹保存对话框，交互待用户验收。
- ISSUE-026 `[fixed]` [app.js](../static/app.js#L203-L215)、[desktop.py](../desktop.py#L127-L146)：导出无文件；已改为直接 URL 下载并复用下载处理，交互待用户验收。
- ISSUE-027 `[fixed]` [app.js](../static/app.js#L305-L365)、[index.html](../templates/index.html#L11-L12)、[style.css](../static/style.css#L56-L65)：默认模糊查询、顶部固定/渐变/左对齐、返回顶部、透明度可调；源代码渲染和 JavaScript 语法通过，交互待用户验收。
- ISSUE-020 `[fixed]` [requirements.txt](../requirements.txt)、[requirements-desktop.txt](../requirements-desktop.txt)：中文注释导致 Windows pip 以 cp1252 读取时报 `UnicodeDecodeError`；已改为 ASCII 注释，依赖版本未变。
- ISSUE-021 `[fixed]` [build_windows.bat](../build_windows.bat#L1-L6)、[check_environment.bat](../check_environment.bat#L1-L6)、[start_windows.bat](../start_windows.bat#L1-L6)：Windows 控制台/管道以 cp1252 输出中文时报 `UnicodeEncodeError`；已统一设置 `chcp 65001`、`PYTHONUTF8=1`、`PYTHONIOENCODING=utf-8`。
- ISSUE-022 `[fixed]` [build_mac.sh](../build_mac.sh#L10-L31)：macOS `.app` 只有主可执行文件的 ad-hoc 签名，bundle 封印不完整，下载后报“已损坏”；已加 `--codesign-identity "-"`、移除 `--collect-all PySide6`（避免 Assistant.app 符号链接循环），并在构建后执行 `codesign --verify --deep --strict`。
