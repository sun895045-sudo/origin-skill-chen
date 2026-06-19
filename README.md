# OECT Transfer + Origin 自动绘图 Skill

这是 OECT Transfer 数据处理、筛选、MATLAB 出图和 Origin 最终排版导出的复用框架。

当前目录只提供可复用框架和经验沉淀，不代表已经重新运行数据处理。

This repository does not include raw experimental data, processed result tables,
Origin project files, or proprietary Origin templates. Users should provide their
own Transfer data folder and optional `.otpu` template path in the YAML config.

推荐入口：

1. 复制 `config/默认配置.yaml` 为本次项目配置。
2. 检查原始数据路径、输出路径、L/W 列表、Ioff 规则。
3. MATLAB 端运行 `scripts/99_一键运行入口.m`。
4. 如果需要 Origin 图，MATLAB 处理完成后运行 `scripts/04_Origin出图.py`。

## License

MIT
