# Origin 连用经验

## 本次最后使用的方案

最终批量图使用旧模板：

`<your-origin-template-dir>/user_id_gm.otpu`

最后仍使用 `user_id_gm.otpu`，不是程序化仿 MATLAB 风格图。

## 已尝试模板路径

- `<your-origin-template-dir>/user_id_gm.otpu`

## 成功经验

- `originpro` 可以稳定启动 Origin。
- `op.new_graph(template=...)` 可以基于 `.otpu` 生成图。
- 必须先清空模板旧曲线，再添加新曲线。
- workbook 需要分别写入 ID 和 gm 数据。
- gm 单位必须在写入 Origin 前核对。本次最终判断 `gm_mS` 已经是 mS。
- 线宽可通过 plot 对象和 LabTalk 命令设置，本次最终批量线宽设为 `2`。

## 失败或不推荐经验

### 旧模板的问题

旧模板视觉上与 MATLAB 目标图差异较大，包括字体、轴位置、颜色关系和版式。但它是目前能稳定调用并批量导出 OPJU/PNG 的方案。

### 程序化仿 MATLAB 风格的问题

尝试过不用旧模板、用 `new_graph(template="doubley")` 程序化创建 MATLAB 风格图。数据口径能对上，但 Origin 默认对象接管不彻底：

- 字体仍显得像 Origin 默认。
- 轴标题位置不够稳定。
- 图框和网格难以快速复刻 MATLAB。
- 整体效果不适合作为最终版。

因此本轮最终放弃程序化 MATLAB 风格图，回到 `user_id_gm.otpu` 模板。

## 最终推荐方案

短期推荐：

1. 数据处理和筛选全部在 MATLAB/数据脚本阶段完成。
2. Origin 只读取 selected 表。
3. 使用 `user_id_gm.otpu` 模板进行批量导出。
4. 每次先做一个 L/W 单图测试，再批量。

长期推荐：

- 重新人工制作一个接近 MATLAB 风格的 `.otpu` 模板，再由脚本复用。
- 不建议继续在 Python/LabTalk 里逐项仿 MATLAB 样式。

## 下次调用步骤

1. 准备 selected ID/gm 表，字段包含 `VG_V`、`abs_ID_A`、`gm_mS`、`L_um`、`W_um`、`curve_key`、`file_name`。
2. 确认 `gm_mS` 是否已经是 mS。
3. 配置模板路径。
4. 用 originpro 创建模板图。
5. 写入 workbook。
6. 清空旧曲线。
7. 添加 ID 曲线和 gm 曲线。
8. 设置轴标签和单位。
9. 导出 PNG/PDF，保存 OPJU。
