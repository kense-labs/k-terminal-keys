# 有限域契约验证

- 实现提交 `66bc06d7c459d7d0fc2c35a9d62dd1732418eb76`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为终端 ANSI/CSI 键盘事件流解码器，解析普通字符、Ctrl 组合与 ESC[A..D 方向键，对截断转义序列返回不完整诊断而不破坏后续流。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 14 个，为假的有 10 个。
- 输入边界为空输入、普通字符、控制码、完整与截断 CSI 序列共 40 组按键解码验证。
- 契约文件 SHA-256 为 `0a18af80eab7985e054ae4641f4d09438cec09dd34c2b356c6ffa40300d5edac`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if raw[1] != 91 {` 改为 `        if false {` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
