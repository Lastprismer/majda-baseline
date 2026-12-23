# Verification on 23 December 2026 · 整理时复验

Each run started with a separate Git clone of the indicated commit and an empty project build directory. Both reused the same installed Lean 4.34.0 and precompiled Mathlib at `5ed2965256430c3649e86755f9576b54eca72435` on Linux. The checkout and build of the project were fresh. A network install on a second machine remains untested.

| Lean source | Transcript of `./verify` | Audited declarations | Replayed project modules |
| --- | --- | ---: | ---: |
| `79d2ac3` · `dec05-proof` | [December 5 sources](dec05.log) | 299 | 19 |
| `2cd0ce0` · with `Majda.problem10_1` | [Spatial-gradient comparison](problem101.log) | 301 | 20 |

Both runs checked the determinant, the central time and space rates, and a reversed flux that gives a nonzero residual. Both printed the theorem types and checked transitive axiom dependencies in the `Majda` namespace against `propext`, `Classical.choice` and `Quot.sound`. The second version also compares the list of modules reported by `leanchecker` with the source tree. The tag refers to the older source version. The packaging commits were made on December 23.

For a negative control, we inserted `axiom Majda.deliberateNegativeControl : False` after the imports in a disposable copy of [Axioms.lean](../lean/scripts/Axioms.lean). The audit exited with an error naming this disallowed axiom. No change was made to the project sources.

[Run the checks](../lean/README.md) · [Review what is formalized](../COMPARISON.md) · [Historical December 5 logs](../experiment/codex/checks/)

两版分别检出，项目模块从零编译，复用同一台机器上的 Lean 与预编译 Mathlib。尚未验证另一台机器从网络安装依赖的全过程。两次检查都含样例、反转通量符号的反例检查、公理审计和内核重放。另用临时文件引入禁止的额外公理，确认审计会明确报错。表里的计数是命名空间下的声明数和项目模块数。定理陈述与文献的对应仍需读者核对。

[主手稿的三个脚本](../math/README.md)及[附件中的七个脚本](../math/supplement/README.md)以 Python 3.12.0、SymPy 1.14.0 运行通过。它们各自检查有限的代数与符号计算，不能代替对手稿其余分析论证的审读。
