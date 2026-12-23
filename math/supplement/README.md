# 第二轮与第四轮附件 · Historical supplements

- [第二轮有限点反例](majda_finite_point_counterexample.md)采用 Cauchy–Kowalevski 延拓，当时尚未取得原著全文。后来的[主报告](../majda_1984_resolution.md)已取代此版本，用三个标量方程和统一压缩映射选定通量，并把原猜想定位到 §3.2，印刷页 89，(3.31)。
- [第四轮中文报告](round4_research_report_zh.md)讨论凸熵、可约性和特征族间的相互作用。第十一节列的是当时的研究档案，本选集只收录其中的[八阶展开手稿](irreducible_entropy_frontier.md)和六份脚本。报告中的 Lean 审计数字属于当时的版本。第四轮没有解决附加严格凸熵后的普遍延拓问题。

The [main report](../majda_1984_resolution.md) supersedes the early CK construction. The [English finite-jet note](irreducible_entropy_frontier.md) records compatibility through degree six. Nonzero degree-seven residuals rule out exact constant spectrum for the displayed polynomial pair.

## 复核 · Reproduction

在本目录运行，保留 Python 断言。两份八阶展开脚本需放在同一目录，独立复核脚本会读取另一份脚本中的多项式定义。

```sh
for script in scripts/verify_*.py; do
    python3 -B "$script" || exit 1
done
```

本次以 Python 3.12.0、SymPy 1.14.0 重跑，七份脚本均通过。

| 脚本 | 实际核验内容 |
| --- | --- |
| [第二轮反例](scripts/verify_majda_r3_counterexample.py) | 三个守恒律残差为零，中心梯度模平方为 $2/(1-t)^2$ |
| [结构公式](scripts/verify_structure_dictionary.py) | 特征标架系数、三个 Frobenius 障碍与波源项 |
| [凸熵障碍](scripts/verify_entropy_obstruction.py) | 混合 Hessian 系数及指定点的符号 |
| [凸熵模型](scripts/verify_convex_entropy_nonrich_model.py) | 谱、熵对、特征标架、半线性化与估计中的恒等式 |
| [反馈族](scripts/verify_feedback_family.py) | 广义谱、半线性共轭与熵对 |
| [八阶展开](scripts/verify_irreducible_entropy_frontier.py)及[独立复算](scripts/verify_finite_jet_independent.py) | 三个行列式的零至六次项全部消失，七次项均非零 |

这些符号计算未验证解析存在性、全局正则性或有限传播等论证，也没有重跑 Lean 审计。
