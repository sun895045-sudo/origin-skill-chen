# Origin 模板说明

模板只用于最终排版和导出，不参与数据筛选、gm 计算或 Ion 统计。

模板要求：

- ID-gm 双 y 轴图。
- 左轴：`|ID| (A)`，log 坐标。
- 右轴：`gm (mS)`，线性坐标。
- 横轴：`VG (V)`。
- 模板中的旧曲线必须在脚本中清空后再添加新曲线。
- 若模板内左轴单位仍为 `mA`，必须改为 `A`。

本次使用过的模板：

`<your-origin-template-dir>/user_id_gm.otpu`
