# Ioff 筛选规则

Ioff 筛选应在数据处理阶段完成，输出 selected/removed 清单。

建议配置项：

- `rule_name`
- `decade_threshold`
- `min_curves_per_group`
- `max_curves_per_group`
- 是否按每个 `L/W` 组独立筛选
- 是否强制各组保留相同曲线数

注意：如果强制每组相同数量，必须记录补足或截断规则，不能在 Origin 阶段临时决定。

