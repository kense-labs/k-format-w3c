# k-format-w3c

K0358 · 访问日志解析 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

W3C Extended Log Format 访问日志解析，校验 #Fields: 列头定义并按列数严格核验每条日志记录，保留空占位符 "-"。

## 架构与安装

根门面 [`format_w3c.k`](format_w3c.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import format_w3c;`：

```sh
k add kense-labs/k-format-w3c --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](format_w3c.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖合法 #Fields 与多行记录、缺失 #Fields 头、列数不匹配与空行注释共 24 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
