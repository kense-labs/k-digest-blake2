# 有限域契约验证

- 实现提交 `0f961f989cff6eb94e801237ad257640df8d34aa`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.rfc-editor.org/rfc/rfc7693 实现顺序模式 BLAKE2s 与 BLAKE2b。支持可选密钥、变长摘要、分段输入和完成后重置。拒绝未知算法与超限长度。累计字节计数限 64 位，未实现盐、个性化参数和树哈希，未验证恒定时序或安全擦除。
- [独立判据及枚举](model.k) 生成 480 个观察值，期望为真的有 176 个，为假的有 304 个。
- 输入边界为两种算法、八个含块边界的消息长度、五种密钥和六种输出长度。以 Python hashlib 固定字节为独立判据，检查整块、分段、拒绝与保留输出。另测 abc、跨块密钥模式、非法初始化不改变旧上下文和重复结束。
- 契约文件 SHA-256 为 `f1b9d6f942fc833f5aa1a8325bb172241072dab0541fa0c14314da5e6453af70`。

## 结果

```text
states: 959 generated, 480 distinct, 0 left on queue, depth 2
actions (times enabled): Done=479 Evaluate=479
VERDICT: PASS
states: 961 generated, 481 distinct, 0 left on queue, depth 2
actions (times enabled): Done=480 Evaluate=480
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `0x01010000` 改为 `0x01010001` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
