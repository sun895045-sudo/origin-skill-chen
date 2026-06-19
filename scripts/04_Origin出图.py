"""04_Origin出图.py

职责：读取已整理 selected 表，用 originpro 调用 Origin 完成最终排版和导出。
禁止：读取原始 Transfer、重新筛选 Ioff、重新计算 gm。
"""

from pathlib import Path


def run_origin_export(config_path: str | Path) -> None:
    raise NotImplementedError(
        "TODO: load config, read selected ID/gm tables, open Origin template, "
        "write workbook, clear old plots, add ID/gm curves, export PNG/PDF/OPJU."
    )


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument("--config", required=True)
    args = parser.parse_args()
    run_origin_export(args.config)

