# k-format-base58

K0346 · 可读字符编码 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

使用 Bitcoin Base58 字母表编解码字节串，逐个保留前导零。可选忽略 CR、LF 与 CRLF，超输入位数额度或非法字符返回一基行列。未实现带校验和的地址格式，进制转换最坏为平方时间。

## 使用与验证

在消费项目运行 `k add kense-labs/k-format-base58` 和 `k lock`，然后在源码中使用 `import format_base58;`。

[实现](format_base58.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

0–3 个前导零与 0–12 字节内容交叉五种正常和错误情况。对照 Python base58 的固定向量验证输出、非法字符、行列和额度不足时保留。另测 Hello World、特殊分隔符、零字节及重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
