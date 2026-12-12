# k-digest-blake2

K0307 · 可配置摘要 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc7693 实现顺序模式 BLAKE2s 与 BLAKE2b。支持可选密钥、变长摘要、分段输入和完成后重置。拒绝未知算法与超限长度。累计字节计数限 64 位，未实现盐、个性化参数和树哈希，未验证恒定时序或安全擦除。

## 使用与验证

在消费项目运行 `k add kense-labs/k-digest-blake2` 和 `k lock`，然后在源码中使用 `import digest_blake2;`。

[实现](digest_blake2.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两种算法、八个含块边界的消息长度、五种密钥和六种输出长度。以 Python hashlib 固定字节为独立判据，检查整块、分段、拒绝与保留输出。另测 abc、跨块密钥模式、非法初始化不改变旧上下文和重复结束。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
