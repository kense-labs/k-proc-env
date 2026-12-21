# 环境变量快照接口

导入名为 `proc_env`。

## 公开函数

- `env_diagnostic(key: const u8[:]) -> const u8[:]` — 校验 POSIX 环境变量名，合法返回空串，否则返回错误原因。
- `is_valid_key(key: const u8[:]) -> bool` — 判断环境变量名是否合法。
- `snapshot_env(key: const u8[:], out: u8[>..]&) -> bool` — 读取合法环境变量的值并追加至 `out`。
- `has_env(key: const u8[:]) -> bool` — 判断合法环境变量是否存在。
- `snapshot_or(key: const u8[:], fallback: const u8[:], out: u8[>..]&) -> bool` — 存在时追加环境变量值，不存在时追加 `fallback`；键名非法返回 `false`。
- `format_override(out: u8[>..]&, key: const u8[:], val: const u8[:]) -> bool` — 校验并编码 `KEY=VAL\0` 格式的环境覆盖项。
- `parse_override(entry: const u8[:], key_out: u8[>..]&, val_out: u8[>..]&) -> bool` — 解析 `KEY=VAL` 条目并校验键名合法性。

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「为环境变量快照构造最小有效进程描述与事件，调用 snapshot_env。对照组覆盖正常退出和超时子进程」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
