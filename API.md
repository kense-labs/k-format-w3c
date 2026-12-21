# 访问日志解析接口草案

建议导入名为 `format_w3c`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_access(src, out) -> i64
find_field_index(fields_line, field_name) -> i64
get_column(row, col_idx, out) -> bool
is_empty_value(val) -> bool
w3c_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 交换记录与编码设置，首个夹具使用「为访问日志解析构造最小有效交换记录与编码设置，调用 parse_access。对照组覆盖空列、特殊字符及混合换行」 |
| 成功 | 返回规范字段或编码文本，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。畸形字段返回行列信息 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
