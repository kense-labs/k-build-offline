# 有限域契约验证

- 实现提交 `21620f3b0cf991a7643723b629be7783b9f34d56`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为离线依赖源码归档器，校验声明依赖集合与已缓存集合完整覆盖性以及归档总大小上限，缺包或超限拒绝打包。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 16 个，为假的有 16 个。
- 输入边界为声明依赖掩码、缓存掩码与字节配额共 32 组归档验证。
- 契约文件 SHA-256 为 `021f5622653c3bee192a95392490206acf0aab90c95bc076b4487c2e92616db8`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if (cached_mask & required_mask) != required_mask {` 改为 `    if (cached_mask & required_mask) == 0 && required_mask != 0 {` 后，第 14 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
