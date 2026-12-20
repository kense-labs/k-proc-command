# k-proc-command

K0121 · 结构化子进程调用 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

用 K 标准库无 shell 启动进程，接收 NUL 分隔的环境覆盖，超时回收及输出采集。拒绝空参数和内嵌 NUL。

## 架构与安装

公开接口与实现位于 [`proc_command.k`](proc_command.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_command;`：

```sh
k add kense-labs/k-proc-command --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_command.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0..3 字节参数，每字节取 NUL、空格、x、引号；检验参数边界与失败原子性，不建模进程调度。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
