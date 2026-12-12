# 有限域契约验证

- 实现提交 `b1c14d7e7989395d79ed8fb4fb04ce52f1ce69b6`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按指定变量名读取环境快照，独立持有值，区分空值与不存在。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 53 个，为假的有 75 个。
- 输入边界为枚举单字节名称的 ASCII 范围，异常时保留已有输出。
- 契约文件 SHA-256 为 `6e82d2c6dcf47b2d1133241b394e4c801799e30d2313b5987f2e4d18a1f67324`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if !(c == 95 || (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || (i > 0 && c >= 48 && c <= 57)) { return "bad name"; } }` 改为 `        if !(c == 95 || (c >= 65 && c < 90) || (c >= 97 && c <= 122) || (i > 0 && c >= 48 && c <= 57)) { return "bad name"; } }` 后，第 90 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
