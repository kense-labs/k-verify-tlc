# k-verify-tlc

K 语言的状态模型运行接口库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按指定超时启动 TLC 1.7.4 并核对英文完成标记、有效状态数和不变量反例。设置 JAVA、TLA2TOOLS_JAR 可运行真实双模型测试。

## 使用

```k
import verify_tlc from "kense-labs/k-verify-tlc@main";
```

[实际接口](verify_tlc.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为退出码、通过标记、零或正状态与反例的 16 种组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
