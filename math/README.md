# 数学手稿与核验脚本 · Manuscripts and symbolic checks

**[主报告 · Main report](majda_1984_resolution.md)**（中文）｜**[English construction](implicit_flux_counterexample.md)**

这组文件记录 AI 研究实验中形成的论证与内部审读。手稿保留当时的判断和研究顺序，文中“本轮”“此前”以及未检索后续解答的说明均指写作当时。以主报告为准。公开选集调整了文件路径，未附原书和全部探索性证书。早期 CK 手稿与第四轮材料见[附件选集](supplement/README.md)。内部审读不等于同行评审，本选集不主张文献优先权。

These historical AI research notes address the universal clause in Majda’s (3.31). The main report, §§1–6, argues that one fixed system and smooth datum give a solution confined to a compact subset of the state domain with $|u_x(t,0)|=\sqrt{2}/(1-t)$ for $0\le t<1$. Section 7 adds compactly supported data. The argument leaves the meaning of “typically” and perturbative stability open. The audits are internal reviews. No priority claim is made.

See the [historical supplements](supplement/README.md) for the early CK argument and the later entropy investigation.

## 阅读路线 · Reading guide

- **原著与主反例**　[原著假设核对](original_hypotheses_audit.md)记录了从旧构造到新通量的审读过程。主报告 §§1–6 给出最短反证链。[免 CK 的英文手稿](implicit_flux_counterexample.md)用三个标量方程和统一压缩映射选定解析通量，无需 Cauchy–Kowalevski 定理。
- **复核与加强**　[对抗审读](adversarial_audit_round3.md)前半涉及早期 CK 稿，§4 起可对照新构造。[紧支撑初值](explicit_compact_datum_round3.md)详列主报告 §7 的截断长度和估计。[两个结构性限制](scope_obstructions_shortproof_round3.md)解释填补状态域中心圆盘和引入正定熵 Hessian 的障碍。
- **Extensions**　[Analytic profiles](family_of_counterexamples_round3.md) vary within a specified profile class. The [Nash flux](algebraic_flux_counterexample.md) and its [audit](nash_flux_theory_audit_round3.md) concern a different system with $|u_x(t,0)|=1/(1-t)$. The cutoff constants in §7 belong to the main example.
- **早期 Li 问题 · Earlier Li example**　[常特征速度守恒律](li_constant_spectrum_counterexample.md)中，梯度上确界在空间无穷远处发散，初值导数有界但不一致连续。Every fixed compact spatial interval remains regular through $t=1$. This example is independent of the finite-point construction.

## 复现 · Run from this directory

在 `math/` 中使用装有 SymPy 的 Python 3，保留断言。Tested with Python 3.12.0 and SymPy 1.14.0. Run without `-O` or `PYTHONOPTIMIZE` because the checks use assertions.

```sh
python3 -B scripts/verify_majda_implicit_flux.py
python3 -B scripts/verify_nash_counterexample.py
python3 -B scripts/verify_li_counterexample.py
```

| Script | 核验范围 · What is checked |
| --- | --- |
| [Majda](scripts/verify_majda_implicit_flux.py) | 超曲面导数、参考矩阵与逆、压缩常数不等式、PDE 残差及中心梯度 · derivatives, matrix identities, contraction bounds, PDE residuals and center gradient |
| [Nash](scripts/verify_nash_counterexample.py) | 轮廓、六维行列式、消元、正性估计中的有理数和中心导数 · profile, Jacobians, elimination, rational bounds and center derivatives |
| [Li](scripts/verify_li_counterexample.py) | 矩阵不变量、通量低阶展开、基点特征值和 Fourier 校正 · matrix invariants, flux expansion, base-point eigenvalues and Fourier corrector |

脚本通过只意味着所列有限恒等式或不等式通过。解析分支的存在与唯一性、能量估计、有限传播和拼接等仍须查阅手稿。These scripts do not formalize the full analytic arguments. For the separate Lean development, see [lean/](../lean/).

## 原始文献 · Primary texts

- A. Majda, [*Compressible Fluid Flow and Systems of Conservation Laws in Several Space Variables*](https://doi.org/10.1007/978-1-4612-1116-7), Springer, 1984. [Chapter 3](https://doi.org/10.1007/978-1-4612-1116-7_3), §3.2, printed p. 89, (3.31). See p. 81, (3.2a–b) for breakdown and escape, and pp. 1, 9–10, 14, 30–32, 50–51 for hypotheses.
- Tatsien Li, [*Mechanism of the Formation of Singularities for Quasilinear Hyperbolic Systems*](https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf), *International Journal of Numerical Analysis and Modeling* 6(3), 2009, pp. 520–531, §4, (4.14)–(4.15).
