# k-proc-env

K 语言的环境变量快照库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按指定变量名读取环境快照，独立持有值，区分空值与不存在。

## 使用

```k
import proc_env from "kense-labs/k-proc-env@main";
```

[实际接口](proc_env.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为枚举单字节名称的 ASCII 范围，异常时保留已有输出。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
