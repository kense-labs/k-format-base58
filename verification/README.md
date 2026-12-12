# 有限域契约验证

- 实现提交 `a70c62284fc8ece59bad198aeb32032f4185e07b`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为使用 Bitcoin Base58 字母表编解码字节串，逐个保留前导零。可选忽略 CR、LF 与 CRLF，超输入位数额度或非法字符返回一基行列。未实现带校验和的地址格式，进制转换最坏为平方时间。
- [独立判据及枚举](model.k) 生成 260 个观察值，期望为真的有 104 个，为假的有 156 个。
- 输入边界为0–3 个前导零与 0–12 字节内容交叉五种正常和错误情况。对照 Python base58 的固定向量验证输出、非法字符、行列和额度不足时保留。另测 Hello World、特殊分隔符、零字节及重放。
- 契约文件 SHA-256 为 `6b66ee27cdab6c8453eea9145f27b78cf2418113dcbe373fe71a489bc1182d13`。

## 结果

```text
states: 519 generated, 260 distinct, 0 left on queue, depth 2
actions (times enabled): Done=259 Evaluate=259
VERDICT: PASS
states: 521 generated, 261 distinct, 0 left on queue, depth 2
actions (times enabled): Done=260 Evaluate=260
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `accumulate(digits, 58, 256, v)` 改为 `accumulate(digits, 57, 256, v)` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
