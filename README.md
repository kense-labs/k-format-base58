# k-format-base58

K0346 · 可读字符编码 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

使用 Bitcoin Base58 字母表编解码字节串，逐个保留前导零。可选忽略 CR、LF 与 CRLF，超输入位数额度或非法字符返回一基行列。未实现带校验和的地址格式，进制转换最坏为平方时间。

## 架构与安装

公开接口与实现位于 [`format_base58.k`](format_base58.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import format_base58;`：

```sh
k add kense-labs/k-format-base58 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](format_base58.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0–3 个前导零与 0–12 字节内容交叉五种正常和错误情况。对照 Python base58 的固定向量验证输出、非法字符、行列和额度不足时保留。另测 Hello World、特殊分隔符、零字节及重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
