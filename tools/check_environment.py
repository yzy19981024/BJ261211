#!/usr/bin/env python3
"""一方报价管理系统环境检查与修复脚本。

日常功能更新不需要运行本脚本。只有环境/依赖报错、首次部署或准备桌面构建时，
才运行一次。默认只检查；增加 --repair 才会按锁定版本安装/校正依赖。
脚本只操作当前 Python 环境，不升级系统 Python，也不触碰报价数据库。
"""
from __future__ import annotations

import argparse
import importlib.metadata as metadata
import platform
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RUNTIME_REQUIREMENTS = ROOT / "requirements.txt"
DESKTOP_REQUIREMENTS = ROOT / "requirements-desktop.txt"
EXPECTED = {
    "fastapi": "0.167.0",
    "starlette": "1.10.0",
    "pydantic": "2.14.4",
    "uvicorn": "0.56.0",
    "openpyxl": "3.1.5",
}
OPTIONAL_IMPORTS = {"python-multipart": "multipart", "jinja2": "jinja2"}


def run(command: list[str]) -> int:
    """执行外部命令并原样显示输出，返回退出码。"""
    print("$", " ".join(command))
    return subprocess.call(command, cwd=ROOT)


def python_version_ok() -> bool:
    version = sys.version_info
    return version.major == 3 and version.minor in (11, 12)


def inspect_environment(desktop: bool) -> list[str]:
    errors: list[str] = []
    print(f"项目：BJ261211 {ROOT}")
    print(f"Python：{sys.version.split()[0]}")
    print(f"系统：{platform.system()} {platform.release()} / {platform.machine()}")
    if not python_version_ok():
        errors.append("Python 版本需为 3.11.x 或 3.12.x")

    for package, expected in EXPECTED.items():
        try:
            actual = metadata.version(package)
        except metadata.PackageNotFoundError:
            actual = "未安装"
        status = "正常" if actual == expected else f"需要 {expected}"
        print(f"{package}: {actual}（{status}）")
        if actual != expected:
            errors.append(f"{package} 版本不匹配：当前 {actual}，要求 {expected}")

    for package, module in OPTIONAL_IMPORTS.items():
        try:
            metadata.version(package)
            __import__(module)
            print(f"{package}: 已安装")
        except (metadata.PackageNotFoundError, ImportError):
            errors.append(f"缺少运行依赖：{package}")

    if desktop:
        for package, expected in {"PySide6": "6.8.3", "PyInstaller": "6.18.0"}.items():
            try:
                actual = metadata.version(package)
            except metadata.PackageNotFoundError:
                actual = "未安装"
            print(f"{package}: {actual}（要求 {expected}）")
            if actual != expected:
                errors.append(f"{package} 版本不匹配：当前 {actual}，要求 {expected}")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description="检查或修复一方报价管理系统运行/桌面构建环境")
    parser.add_argument("--check", action="store_true", help="只检查当前环境，不安装或修改依赖")
    parser.add_argument("--repair", action="store_true", help="按项目锁定依赖自动安装/校正")
    parser.add_argument("--desktop", action="store_true", help="同时检查/安装 PySide6 与 PyInstaller")
    args = parser.parse_args()

    if not python_version_ok():
        print("错误：请使用 Python 3.11 或 3.12 运行本脚本。")
        return 2

    errors = inspect_environment(args.desktop)
    pip_check_failed = run([sys.executable, "-m", "pip", "check"]) != 0
    if pip_check_failed:
        errors.append("pip check 未通过")

    if errors and args.repair:
        print("\n发现环境差异，开始按项目依赖文件修复……")
        requirements = [str(RUNTIME_REQUIREMENTS)]
        if args.desktop:
            requirements = [str(DESKTOP_REQUIREMENTS)]
        if run([sys.executable, "-m", "pip", "install", "-r", *requirements]) != 0:
            print("依赖安装失败。")
            return 1
        errors = inspect_environment(args.desktop)
        # 仅在实际执行修复后再次确认依赖关系；正常检查不会重复运行。
        if run([sys.executable, "-m", "pip", "check"]) != 0:
            errors.append("pip check 修复后仍未通过")

    if errors:
        print("\n环境仍有问题：")
        for error in errors:
            print("-", error)
        print("请确认当前使用的是项目 .venv 中的 Python，再运行 --repair。")
        return 1

    print("\n环境检查通过。此结果只代表当前 Python 环境依赖符合项目锁定版本。")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
