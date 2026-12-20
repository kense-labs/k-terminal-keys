# k-terminal-keys

K1243 · 键盘事件解码 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端 ANSI/CSI 键盘事件流解码器，解析普通字符、Ctrl 组合与 ESC[A..D 方向键，对截断转义序列返回不完整诊断而不破坏后续流。

## 架构与安装

根门面 [`terminal_keys.k`](terminal_keys.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import terminal_keys;`：

```sh
k add kense-labs/k-terminal-keys --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](terminal_keys.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：空输入、普通字符、控制码、完整与截断 CSI 序列共 40 组按键解码验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
