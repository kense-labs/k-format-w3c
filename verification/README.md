# 有限域契约验证

- 实现提交 `54774416b9cfd93c26dc76c76b7c46c865b33fd9`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为W3C Extended Log Format 访问日志解析，校验 #Fields: 列头定义并按列数严格核验每条日志记录，保留空占位符 "-"。
- [独立判据及枚举](model.k) 生成 17 个观察值，期望为真的有 5 个，为假的有 12 个。
- 输入边界为覆盖合法 #Fields 与多行记录、缺失 #Fields 头、列数不匹配与空行注释共 24 组样本。
- 契约文件 SHA-256 为 `aaf28a60cd74f8eeade2b6ea261d8754ef10057bf9a7344db0bd272f90aa4e90`。

## 结果

```text
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if col_cnt != field_count {` 改为 `if col_cnt > field_count + 99 {` 后，第 10 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
