# 结构化子进程调用接口

导入名为 `proc_command`。

## 公开函数

- `argument(argv: u8[>..]&, s: const u8[:]) -> bool` — 校验非空且无内嵌 NUL 的参数并追加至 NUL 分隔的 `argv` 缓冲区。
- `argv_valid(argv: const u8[:]) -> bool` — 校验 `argv` 缓冲区是否非空、以 NUL 结尾且无空参数（连续 NUL）。
- `argv_count(argv: const u8[:]) -> i64` — 返回有效 `argv` 中的参数数量；空缓冲区返回 `0`，非法缓冲区返回 `-1`。
- `argv_get(argv: const u8[:], index: i64, out: u8[>..]&) -> bool` — 按下标提取 `argv` 中的第 `index` 个参数并追加至 `out`。
- `start_in_dir(argv: const u8[:], cwd: const u8[:], overrides: const u8[:]) -> i64` — 在指定工作目录 `cwd` 下无 shell 启动子进程并返回句柄。
- `start(argv: const u8[:], overrides: const u8[:]) -> i64` — 在当前目录无 shell 启动子进程并返回句柄。
- `collect(id: i64, out: u8[>..]&, err: u8[>..]&, timeout_ms: i64) -> i32` — 轮询并收集子进程标准输出/标准错误，超时强杀并返回退出码。
- `run(argv: const u8[:], overrides: const u8[:], out: u8[>..]&, err: u8[>..]&, timeout_ms: i64) -> i32` — 组合 `start` 与 `collect` 的便捷接口。

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「用参数数组传入一个包含空格的参数并回显」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
