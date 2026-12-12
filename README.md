# k-proc-command

K 语言的结构化子进程调用库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

用 K 标准库无 shell 启动进程，接收 NUL 分隔的环境覆盖，超时回收及输出采集。拒绝空参数和内嵌 NUL。

## 使用

```k
import proc_command from "kense-labs/k-proc-command@main";
```

[实际接口](proc_command.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0..3 字节参数，每字节取 NUL、空格、x、引号；检验参数边界与失败原子性，不建模进程调度。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
