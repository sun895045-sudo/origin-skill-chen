---
name: OECT_Transfer_Origin自动绘图Skill
description: Use this skill when processing OECT Transfer data into cleaned ID/gm/Ion tables, applying Ioff screening, generating MATLAB-style figures, and optionally using Origin/originpro with an Origin template for final ID-gm plot export. Trigger when the user asks for Transfer曲线处理, Ioff筛选, gm计算, Ion汇总, MATLAB出图, Origin自动绘图, OPJU导出, or Transfer批量绘图.
---

# OECT Transfer + Origin 自动绘图

## 什么时候使用

当用户要从 OECT Transfer 原始数据批量得到 `|ID|`、`|IG|`、`gm`、`Ion`、Ioff 筛选结果、MATLAB 图或 Origin 图时使用本 Skill。

典型输入：

- Transfer 原始数据文件夹路径
- 输出文件夹路径
- `L_um` / `W_um` 尺寸列表
- 图形风格：`MATLAB` 或 `Origin`
- 是否使用 Origin 模板；若使用，提供 `.otpu` 路径
- Ioff 筛选规则
- 是否生成 Ion 汇总图

## 总流程

1. 读取原始 Transfer 数据。
2. 从文件名或目录名识别 `L_um`、`W_um`、器件编号、扫描段。
3. 截取指定扫描方向，保留可复现的 sweep/segment 标识。
4. 计算 `abs_ID_A`、`abs_IG_A`、`gm_mS`。
5. 按 Ioff 规则生成 selected/removed 清单。
6. 输出清洗后的 ID 表、gm 表、Ion 表、筛选结果汇总。
7. 用 MATLAB 生成 MATLAB 风格图。
8. 可选：用 Origin 读取已整理 selected 表，进行最终排版和导出 PNG/PDF/OPJU。

## 职责边界

- MATLAB / 数据处理脚本负责：读取、清洗、扫描方向截取、`|ID|`、`|IG|`、`gm`、`Ion`、Ioff 筛选。
- Origin 只负责：最终排版、按模板成图、导出 PNG/PDF/OPJU。
- Origin 图必须读取已经整理好的 selected 表，不能在 Origin 阶段重新筛选或重新计算 gm。
- 不要每次重新发明 Origin 连用逻辑；优先复用 `scripts/04_Origin出图.py` 中的 originpro 启动、写 workbook、清空旧曲线、添加曲线、导出流程。

## 字段规范

清洗数据表至少包含：

- `file_name`
- `curve_key`
- `L_um`
- `W_um`
- `VG_V`
- `ID_A`
- `IG_A`
- `abs_ID_A`
- `abs_IG_A`
- `gm_mS`
- `selected_or_removed`

Ion 表至少包含：

- `L_um`
- `W_um`
- `curve_key`
- `Ion_A`
- `Ioff_A`
- `selected_or_removed`

## Origin 模板

模板路径由配置项 `origin.template_path` 指定。若 `origin.use_template=true`：

1. 用 `originpro` 启动 Origin。
2. `op.new_graph(template=template_path)` 创建图。
3. 写入 workbook。
4. 清空模板旧曲线。
5. 分别添加 ID 和 gm selected 曲线。
6. 设置坐标轴单位：左轴 `|ID| (A)`，右轴 `gm (mS)`。
7. 导出 PNG/PDF，保存 OPJU。

若 `origin.use_template=false`，用脚本程序化创建图，但必须先做单图测试，不得直接批量。

## 禁止事项

- 禁止 Origin 阶段读取原始 Transfer 数据。
- 禁止 Origin 阶段重新计算 gm。
- 禁止 Origin 阶段重新筛选 Ioff。
- 禁止把 `gm_mS` 错当作 `uS` 或额外乘 1000；单位必须在写入 Origin 前核对。
- 禁止在没有用户确认前删除中间文件。
- 禁止把临时审计宽表当作最终数据源。
- 禁止把 ID-gm、ID-IG、Ion 图混在同一输出逻辑中。

## 需要查阅的文档

- 输入格式：`docs/输入数据格式规范.md`
- 输出规范：`docs/输出文件规范.md`
- Origin 经验：`docs/Origin连用经验.md`
- Ioff 规则：`docs/Ioff筛选规则.md`
- 常见问题：`docs/常见问题.md`

