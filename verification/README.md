# 有限域契约验证

- 实现提交 `6ef79e056a7fd25f3977b02fab06b7520d039284`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为用 K 标准库无 shell 启动进程，接收 NUL 分隔的环境覆盖，超时回收及输出采集。拒绝空参数和内嵌 NUL。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 111 个，为假的有 145 个。
- 输入边界为0..3 字节参数，每字节取 NUL、空格、x、引号；检验参数边界与失败原子性，不建模进程调度。
- 契约文件 SHA-256 为 `4a57b7cc750342ca331becc5efddcd7d96ff75f11a7142cc30976765511e3b5b`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for c in s { if c == 0 { return false; } }` 改为 `    for c in s { if c == 255 { return false; } }` 后，第 64 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
