# What does the proof answer?

[中文对照](#逐条对照) · [BermudaScope manuscript, p. 44](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44) · [Lean statement](lean/Majda/Problem101.lean#L26) · [Verification](lean/README.md)

The comparison uses BermudaScope commit [741a733](https://github.com/BermudaScope-AI/MajdaGradientBlowup/tree/741a7332556bbdbc01896792cf5228c1a8dfb7ae). It was written after the December 5 experiment. The prompts originally asked about the estimate in Li and then the conjecture in Majda. They did not name Problem 10.1.

## Three questions

1. **Li, 2009.** In the constant-speed setting, does a uniform bound on the state control the spatial gradient up to a fixed finite time, given bounded C¹ data? See [§4, p. 527, (4.14)–(4.15)](https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf#page=8). BermudaScope gives a negative answer and treats the uniqueness hypothesis separately in Lemma 2.4. The [first chat manuscript](math/li_constant_spectrum_counterexample.md) also proposes a wave-packet construction. This repository does not formalize that first argument or the general uniqueness theorem.
2. **BermudaScope, Problem 10.1.** Does such an example exist with the additional uniformly local Sobolev regularity in the original problem? The question allows an open state domain. The answer here is yes, witnessed by the later example with blowup at the origin. The exact Lean statement is given below by reference to its definitions.
3. **Majda, 1984.** [Chapter 3](https://doi.org/10.1007/978-1-4612-1116-7_3), §3.2, p. 89, (3.31) ends with a universal statement excluding the catastrophe defined in (3.2a), p. 81, for any smooth data. [The December 5 theorem](lean/Majda/Counterexample.lean#L90) negates that clause in a particular dimension. The earlier word *typically* is left uninterpreted. A single example cannot determine a separate genericity claim.

## Two constructions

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

百慕大论文在第 44 页问，满足 Majda 原著 Sobolev 初值条件的一维反例是否存在。它允许一般开状态域。12 月 5 日的构造取一个空间维、三个状态分量、$s=2$ 和终止时间 1。12 月 23 日整理时，单独增加了 [`problem10_1`](lean/Majda/Problem101.lean#L26)，直接复用原有证明给出这个实例。

这里有两处容易混淆。其一，百慕大例子的通量在整个三维状态空间成立，我们只在一个开邻域中证明所需结构。其二，原著的灾变公式用时空导数范数之和，而第 10.1 问只看空间导数。新定理由第三分量空间导数的本质上确界 $1/(1-t)$ 直接推出整向量空间梯度发散。固定点 $x=0$ 的欧氏长度是 $\sqrt{2}/(1-t)$。原著中未定义的泛型性问题和严格凸熵等额外条件仍需分开讨论。
