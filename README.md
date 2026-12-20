# k-proc-env

K0123 · 环境变量快照 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按指定变量名读取环境快照，独立持有值，区分空值与不存在。

## 架构与安装

公开接口与实现位于 [`proc_env.k`](proc_env.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_env;`：

```sh
k add kense-labs/k-proc-env --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_env.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举单字节名称的 ASCII 范围，异常时保留已有输出。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
