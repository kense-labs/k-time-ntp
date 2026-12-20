# 有限域契约验证

- 实现提交 `9c3011209b7d9fd81c2e6d376819e50e02bf5d3f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为RFC 5905 NTP 四时间戳校时计算器，校验层级(1..15)、服务端模式与闰秒告警，计算时钟偏移与往返时延。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 3 个，为假的有 37 个。
- 输入边界为层级 0..16、模式 3..4、闰秒指示 0/3 与四时间戳组合，校验偏移公式 ((t2-t1)+(t3-t4))/2 与非负时延约束。
- 契约文件 SHA-256 为 `9708ef9e59eeb872826fe7c440b3de289f4f8716cd9a14a6605eebb886aec845`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if s.stratum < 1 || s.stratum > 15` 改为 `if s.stratum < 0 || s.stratum > 15` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
