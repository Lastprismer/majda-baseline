# Checking the Lean proof

[中文证明笔记与原书对应](notes/proof.md) · [System assumptions](Majda/Hypotheses.lean) · [Main theorem](Majda/Counterexample.lean)

With Git, Python 3, Bash and [Elan](https://github.com/leanprover/elan) available on Linux, run these commands from the repository root.

```sh
cd lean
./run exe cache get
./verify
```

The first command after `cd` obtains the Mathlib cache. The project selects Lean 4.34.0 and pins Mathlib to `5ed2965256430c3649e86755f9576b54eca72435`. Allow network access and sufficient space for the toolchain and dependencies. No book, Python math package or AI account is needed. To reuse an existing offline installation, set `MAJDA_LEAN_ENV` to an absolute directory containing `lean-4.34.0-linux/bin` and the pinned `mathlib` checkout with its compiled packages. Omit the cache command in that case.

`./verify` builds the project, tests the determinant and two sample rates, checks a sign reversal that breaks the PDE, checks the transitive axiom dependencies of declarations in the Majda namespace, and replays the project modules with `leanchecker`. Generated logs go to ignored `lean/logs/`. The [archived checks](../experiment/codex/checks/) are separate. The three allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. Inspect the *types* of the main theorems as well as their axiom lists.

## December 5 development

- [Counterexample.lean](Majda/Counterexample.lean) defines a classical solution and extension, gives the witness `Majda.majda_counterexample`, and proves `Majda.not_universalNoCatastrophe331`. The normalized dimensions are one space variable and three state components. The terminal time is one.
- [Flux](Majda/Flux.lean) builds a single smooth flux around a compact cylinder. [Frame](Majda/Frame.lean), [Spectral](Majda/Spectral.lean) and [Coercive](Majda/Coercive.lean) certify properties of its actual derivative.
- [Sobolev](Majda/Sobolev.lean) and [LocalTime](Majda/LocalTime.lean) check the localized data condition and time regularity. [Solution](Majda/Solution.lean) computes the residual along the prescribed surface.
- [Blowup](Majda/Blowup.lean), [CenterRate](Majda/CenterRate.lean) and [Catastrophe](Majda/Catastrophe.lean) address essential suprema, the fixed spatial point, and the time-plus-space quantity in Majda (3.2a).

The nonextension result concerns the exhibited solution. General uniqueness for every possible solution with the same data is outside this proof. No perturbative stability, genericity, compactly supported variant or global hyperbolicity on all state space is asserted here.

## December 23 comparison

[Problem101.lean](Majda/Problem101.lean) derives `Majda.problem10_1` from the earlier witness. It states the conclusion for the **spatial derivative alone**. It also records the exact directional spectrum and multiplicities. Its helper proves the left limit, which implies the requested limsup. The [comparison guide](../COMPARISON.md) maps each hypothesis. The original proof snapshot is tagged `dec05-proof`. Tags here identify packaged sources, not publication timestamps.

## 复验

在仓库根目录运行上方三行命令。已有符合版本要求的本地预编译环境时可按上面的说明使用 `MAJDA_LEAN_ENV`。本次生成的日志与 12 月 5 日的历史记录分开存放。请同时审阅定理类型、定义与公理依赖。源码中的开域、初值、紧值域和不可延拓性各有独立的定义，原著页码见[证明笔记](notes/proof.md)。
