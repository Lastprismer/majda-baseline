# What does the proof answer?

[中文对照](#逐条对照) · [BermudaScope manuscript, p. 44](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44) · [Lean statement](lean/Majda/Problem101.lean#L26) · [Verification](lean/README.md)

The comparison uses BermudaScope commit [741a733](https://github.com/BermudaScope-AI/MajdaGradientBlowup/tree/741a7332556bbdbc01896792cf5228c1a8dfb7ae). It was written after the December 5 experiment. The prompts originally asked about the estimate in Li and then the conjecture in Majda. They did not name Problem 10.1.

## Three questions

1. **Li, 2009.** In the constant-speed setting, does a uniform bound on the state control the spatial gradient up to a fixed finite time, given bounded C¹ data? See [§4, p. 527, (4.14)–(4.15)](https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf#page=8). BermudaScope gives a negative answer and treats the uniqueness hypothesis separately in Lemma 2.4. The [first chat manuscript](math/li_constant_spectrum_counterexample.md) also proposes a wave-packet construction. This repository does not formalize that first argument or the general uniqueness theorem.
2. **BermudaScope, Problem 10.1.** Does such an example exist with the additional uniformly local Sobolev regularity in the original problem? The question allows an open state domain. The answer here is yes, witnessed by the later example with blowup at the origin. The exact Lean statement is given below by reference to its definitions.
3. **Majda, 1984.** [Chapter 3](https://doi.org/10.1007/978-1-4612-1116-7_3), §3.2, p. 89, (3.31) ends with a universal statement excluding the catastrophe defined in (3.2a), p. 81, for any smooth data. [The December 5 theorem](lean/Majda/Counterexample.lean#L90) negates that clause in a particular dimension. The earlier word *typically* is left uninterpreted. A single example cannot determine a separate genericity claim.

## How similar was the first attempt?

There are **three constructions** in this comparison. BermudaScope's example and GPT's first attempt address the estimate formulated in Proposition 2.2. The example checked in Lean here came from the follow-up.

In both wave-packet arguments, three waves interact inside each packet. The packets themselves stay separated. Each one can produce a large but finite slope. Putting infinitely many into a single initial datum lets the supremum diverge while every fixed observer sees a bounded slope. Compare [BermudaScope, Lemma 7.3](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=42) with [round 1, §§5–6](math/li_constant_spectrum_counterexample.md#L490-L623).

There is a precise overlap. In [BermudaScope, p. 23, equation (64)](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=23) write $a=(b_1/16,b_2/32,b_3/16)$. Substitution gives

$$
(\partial_t-\partial_x)a_1=a_2a_3,\quad
\partial_t a_2=a_1a_3,\quad
(\partial_t+\partial_x)a_3=a_1a_2.
$$

These are exactly the evolution equations in [round 1, equation (11)](math/li_constant_spectrum_counterexample.md#L186-L217), up to names. The cutoff and initial amplitudes differ. The paper rescales the packets in space and time. The first manuscript varies a small parameter in the initial amplitudes, [chooses the frequencies](math/li_constant_spectrum_counterexample.md#L490-L513) and controls errors by [lifting the problem to a line times a circle](math/li_constant_spectrum_counterexample.md#L311-L328). Its [algebraically defined flux on a small ball](math/li_constant_spectrum_counterexample.md#L41-L85) differs from the paper's global flux. This is evidence of a shared mechanism, with no conclusion about how the overlap arose.

The [first manuscript, §7.2](math/li_constant_spectrum_counterexample.md#L635-L644) gives pairs of points arbitrarily close together where the initial slopes differ by nearly 8. This also excludes $H^2_{\rm ul}$. On any sufficiently short interval the Cauchy–Schwarz inequality would bound the change of slope by a uniform constant times the square root of the interval length.

The [round 2 answer](experiment/chat/reply-2.txt#L1-L29) switches to a single explicit solution. [Round 3](math/implicit_flux_counterexample.md) constructs a flux around its range and [checks the hypotheses against the book](math/majda_1984_resolution.md#L17-L33). The third component alone shows what changed.

$$
U_3(t,x)=\frac{x}{\sqrt{(1-t)^2+x^2}},\qquad
U_3(t,0)=0,\qquad \partial_x U_3(t,0)=\frac{1}{1-t}.
$$

The full solution stays in one compact set. At $t=0$ it has bounded values and bounded first derivative, so the same example also refutes Proposition 2.2. The extra step is that it does so **inside** the initial data class in Problem 10.1. The question permits a different system. We do not show that replacing the initial data alone would work for BermudaScope’s flux.

The [first manuscript](math/li_constant_spectrum_counterexample.md#L24-L31) and this Lean development do not separately prove the original PDE uniqueness premise in Li's wording. The paper treats that premise in Lemma 2.4. Neither Proposition 2.2 nor Problem 10.1 requires an independent uniqueness theorem.

## Comparing the two formal developments

| Property | BermudaScope Theorem 3.1 | This repository's final example |
| --- | --- | --- |
| Space and state | One spatial variable, three components | Same |
| Characteristic speeds | −1, 0, 1 | −1, 0, 1 |
| Flux | A global coordinate change using log cosh, Definition 4.1 | Three implicit equations on an open neighborhood of a compact surface |
| State domain | All of $\mathbb R^3$ | A particular open set. No claim of extension to all of $\mathbb R^3$ |
| Data | Bounded C¹, outside $H^2_{\rm ul}$, Proposition 9.1 | Smooth and in $H^2_{\rm ul}$ |
| Location | Supremum over increasingly distant packets, Remark 3.4 | The gradient diverges at $x=0$ |
| Formal dependencies | Four explicit analytic inputs in the [verification guide](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/VERIFICATION.md) | The displayed existential theorem takes no external analysis lemmas as parameters |

The four inputs in BermudaScope are theorem arguments. An axiom report alone cannot tell a reader whether a theorem takes hypotheses. Both the signature and the dependencies matter. The two examples have different advantages. In particular the global state domain in Theorem 3.1 is a real extra property.

## From the formula to the theorem

Let $\tau=1-t>0$ and $w=\tau+ix$. Choose the logarithm in the right half-plane. The solution is

$$
U(t,x)=\left(\Re(w^i),\Im(w^i),\frac{x}{\sqrt{\tau^2+x^2}}\right).
$$

At the origin the first two coordinates rotate around a circle. The third stays at zero, but its spatial derivative is $1/\tau$. In fact the exact spatial derivative norm at the center is $\sqrt{2}/\tau$. The challenge is to find a *single* smooth flux for the whole evolution.

The [written construction](math/majda_1984_resolution.md) specifies a root ball and quantitative contraction bounds. [Lean](lean/Majda/Flux.lean#L29) uses the same equations and glues local inverses near a compact graph. This is enough for smoothness and a single-valued branch. Neither the explicit tube width nor every strengthening in the manuscript is part of the formal proof.

| Requirement in Problem 10.1 | Where to check it |
| --- | --- |
| $N=1$, $m=3$, integer $s=2>3/2$, $T_0=1$ | [State and speeds](lean/Majda/Basic.lean#L7) and [specialized quantifiers](lean/Majda/Problem101.lean#L26) |
| Open domain and smooth $F$ with $A=DF$ | [Flux existence](lean/Majda/Flux.lean#L29), [actual directional derivative and eigenframe](lean/Majda/Hypotheses.lean#L16) |
| Strict hyperbolicity, symmetrizability and total linear degeneracy | [Directional spectrum and simple roots](lean/Majda/Problem101.lean#L29), [positive symmetrizer and uniform bounds](lean/Majda/Hypotheses.lean#L33) |
| Uniformly local data | [BookH2](lean/Majda/Sobolev.lean#L75) requires localized weak derivatives through order two, with an integrated square bound uniform over translations |
| Classical solution, one initial trace, one compact set for all times | [Conservation law](lean/Majda/Counterexample.lean#L21), [trace and ranges](lean/Majda/Problem101.lean#L33) |
| Spatial gradient alone has infinite left limsup | [Third component, exact essential norm](lean/Majda/Blowup.lean#L64) and [full vector lower bound and limit](lean/Majda/Problem101.lean#L13) |

The final step matters. Majda's (3.2a) uses a sum of time and space norms. A divergent sum does not identify which term diverges. Here the third *spatial* derivative component already has essential supremum $1/(1-t)$. The full vector norm dominates it. This establishes the requested conclusion even with a limit in place of a limsup.

The exhibited solution has [no continuous continuation at the terminal point](lean/Majda/Blowup.lean#L132). Ruling out every other conceivable trajectory from the same data is a separate uniqueness statement. The compactly supported variant, extensions to entropy assumptions, and global hyperbolicity on a convex state domain are outside this Lean result.

## Related work

Gao, Lu, Tao and Yin submitted [*A counterexample to 3D Majda conjecture*](https://arxiv.org/abs/2612.36492) on December 22, 2026. Their preprint deals with a three-dimensional Chaplygin gas. [Section 1.4](https://arxiv.org/pdf/2612.36492#page=12) describes their use of ChatGPT and Lean. This is a distinct physical system and space dimension. We make no claim of priority or independent validation of that preprint.

## 逐条对照

### 先分清三个例子

| 对照项 | 百慕大论文 | GPT 第一轮手稿 | GPT 后续构造，Codex 形式化 |
| --- | --- | --- | --- |
| 核心做法 | 放大高频波包，缩放后放到相隔很远的地方 | 也拼接波包，改变各包的初始振幅和频率 | 先写下会在原点变陡的显式解，再构造满足要求的通量 |
| 同一地点看得到发散吗 | 每个固定位置都有自己的上界 | 每个固定有界区间都能光滑越过终点 | 能，在 $x=0$ 就能看到 |
| 初值满足哪个条件 | 有界 $C^1$，不属于 $H^2_{\rm ul}$ | 有界 $C^1$，一阶导数不一致连续，也不属于 $H^2_{\rm ul}$ | 光滑、有界 $C^1$，且属于 $H^2_{\rm ul}$ |
| 保证方程结构成立的状态域 | 整个 $\mathbb R^3$ | 一个小开球 | 包含全部解值的开邻域 |
| 在本仓库里怎么核对 | [原论文](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf)和[对方的验证说明](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/VERIFICATION.md) | [手稿](math/li_constant_spectrum_counterexample.md)与[部分符号计算](math/scripts/verify_li_counterexample.py) | [主报告](math/majda_1984_resolution.md)、[Lean 定理](lean/Majda/Problem101.lean#L26-L37)和[复验日志](verification/problem101.log) |

三者都在整条实线 $x\in\mathbb R$ 上求解。表中的三维“状态域”说的是解的三个分量允许取哪些值，和空间位置 $x$ 的范围是两回事。

### 第一轮到底有多像？

相似之处可以直接算出来。把[百慕大论文第 23 页式 (64)](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=23)的三个振幅分别除以 16、32、16，演化方程就和[第一轮手稿式 (11)](math/li_constant_spectrum_counterexample.md#L186-L217)相同。上方英文部分列出了换算结果。每个波包内部都有三列波相互作用，不同波包之间始终隔开。两边选的初始振幅、[具体通量](math/li_constant_spectrum_counterexample.md#L41-L85)和[误差控制方法](math/li_constant_spectrum_counterexample.md#L311-L328)有区别。首稿证明了初值的一阶导数[不一致连续](math/li_constant_spectrum_counterexample.md#L635-L644)。首稿中有些点对的距离趋于零，斜率差却趋于 8。若有原著要求的二阶导数平方积分统一界，由柯西–施瓦茨不等式，短区间两端的斜率差至多是区间长度的平方根乘以一个固定常数，必趋于零。

第一轮手稿针对的是论文命题 2.2 表述的那条估计。[Li 原文](https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf#page=8)还提到每个较短时间段上经典解的唯一性。百慕大在引理 2.4 另作论证，首轮手稿和本仓库的 Lean 均未单独证明原方程的这一唯一性命题。命题 2.2 与第 10.1 问的陈述都不要求另证唯一性。

### 后两轮为什么算推进？

[第二轮答复开头](experiment/chat/reply-2.txt#L1-L29)已经给出固定位置爆破的例子。[第三轮拿到原著](math/majda_1984_resolution.md#L17-L33)后核对假设，给出后来形式化的通量构造。只看解的第三个分量就能看到变化。

$$
U_3(t,x)=\frac{x}{\sqrt{(1-t)^2+x^2}},\qquad
U_3(t,0)=0,\qquad \partial_x U_3(t,0)=\frac{1}{1-t}.
$$

当时间趋近 1 时，原点的第三个分量始终是零，斜率却没有上界。真正需要证明的是，整个三分量解确实满足[同一个守恒律](lean/Majda/Counterexample.lean#L56-L62)，全程留在同一个紧集里，并且初值过得了原著的门槛。

原著要求整数 $s>1+N/2$。一个空间维度时，最小可取 $s=2$。可以把 [$H^2_{\rm ul}$](lean/Majda/Sobolev.lean#L71-L80) 理解为拿一个固定大小的光滑窗口沿实线移动，截取后的函数以及一、二阶导数的平方积分之和，所有窗口共用一个上界。[百慕大论文第 44 页的命题 9.1](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44)说明他们的初值缺这一条。否定有界 $C^1$ 下的估计，仍容许原著要求的那一类初值全部表现良好。

这里的初值同时满足两套条件。因此，同一个后续例子既反驳命题 2.2 的梯度估计，又肯定回答第 10.1 问。第二步是相对这篇论文的推进。第 10.1 问只要求存在一个合格的系统，允许一般开状态域，也没有指定沿用论文里的通量。我们没有证明把百慕大那套方程保留不变、只换初值也能做到。

### 原著里的哪一句被推翻了？

[原书第 89 页](https://doi.org/10.1007/978-1-4612-1116-7_3)的 (3.31) 前面用了 *typically*，最后一句却说任何光滑初值都不会发生 (3.2a) 的灾变。在原著允许的一个维数里举出一个合格反例，就足以推翻[最后这句全称断言](lean/Majda/Counterexample.lean#L89-L93)。至于何谓“通常”、发生这种事的初值有多少，一个反例无法判断。

12 月 5 日的证明已经处理了原著 (3.2a) 中时间导数和空间导数的范数之和。第 10.1 问只看空间导数。12 月 23 日的[对照证明](lean/Majda/Problem101.lean#L11-L19)使用原有的[第三分量空间导数本质上确界](lean/Majda/Blowup.lean#L63-L94)，单独推出整个空间梯度范数趋于无穷。这里说的推进只相对于所引论文。学术优先权、独立发现和产品优劣都需要另外的证据。
