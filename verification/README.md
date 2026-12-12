# 有限域契约验证

- 实现提交 `2f3b7d362f8cf264bbd02a01228a897dd686328a`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按指定超时启动 TLC 1.7.4 并核对英文完成标记、有效状态数和不变量反例。设置 JAVA、TLA2TOOLS_JAR 可运行真实双模型测试。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 1 个，为假的有 15 个。
- 输入边界为退出码、通过标记、零或正状态与反例的 16 种组合。
- 契约文件 SHA-256 为 `4f6c6c34643b20aa06ba38e029b2d9e28c2953695e1135349cef4099ff55ef77`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if code != 0 || find(text, "Model checking completed. No error has been found.") < 0 { return 0; }` 改为 `    if code == 1 || find(text, "Model checking completed. No error has been found.") < 0 { return 0; }` 后，第 11 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
