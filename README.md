# k-collab-mention

K1907 · 提及索引 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作正文 @username 提及词法解析器，提取合法标识符并区分邮箱中间的 @ 符号（仅独立边界的 @ 计为有效提及）。

## 架构与安装

根门面 [`collab_mention.k`](collab_mention.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_mention;`：

```sh
k add kense-labs/k-collab-mention --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_mention.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：独立 @ 提及、邮箱地址排除、非法空 @ 与无提及文本共 16 组提及解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
