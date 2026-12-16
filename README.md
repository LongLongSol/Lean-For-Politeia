# Lean For Πολιτεία

用 Lean 4 对柏拉图《理想国》（*Πολιτεία*）进行形式化推理蒸馏：剥离修辞与类比，只保留论证骨架、显式前提、被迫补全的隐含假设，以及无法从前提推出时的有限反模型与逻辑缺口。

## 方法约定

每段论证按 Stephanus 页码切分，包含四部分：

1. 原文定位与核心主张
2. 辩论双方明说的前提
3. 为通过 Lean 类型检查而显式标出的隐含假设
4. 形式化定理证明，以及去掉隐含假设后的有限反模型（反证该假设不可省略）

## 当前进度

- 第一卷（338c–354a）：苏格拉底与色拉叙马霍斯三幕交锋
  - 形式化代码：[Politeia/Book01/Thrasymachus.lean](Politeia/Book01/Thrasymachus.lean)
  - 拆解笔记：[Notes/Book01-Thrasymachus.md](Notes/Book01-Thrasymachus.md)

## 构建与核验

本仓库仅依赖 Lean 4 核心库（不引入 Mathlib），工具链锁定在 `lean-toolchain`（`leanprover/lean4:v4.37.0`）：

```bash
lake build
```
