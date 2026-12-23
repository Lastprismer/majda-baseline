# 有人让我调研百慕大，我跑了个 baseline

[English](README.md) · [第一条提示词](experiment/chat/chat-1.txt) · [四轮聊天](experiment/chat/README.md) · [Codex 操作记录](experiment/codex/README.md) · [Lean 定理](lean/Majda/Problem101.lean#L26)

我做 AI，不懂这块数学，连 Lean 都是 Codex 帮我装的。

有人让我调研阿里的 BermudaScope。我看到他们拿一个悬了 17 年的问题做展示，第一反应是，**把题目交给我平时用的通用模型，它能做到哪一步？我得帮多少忙？**

于是我试了一次。模型要原著，我就去找原著。它给了证明，我看不懂，就把工作区交给 Codex，请它用 Lean 4 验。这里把当时给了什么、模型做了什么、最后能验到哪儿都摊开。

## GPT 这个对照组，究竟走到了哪一步？

**第一轮，GPT 给出了同一条梯度估计的反例手稿。继续追问后，它换了构造，回答了百慕大论文最后留下的一个问题。** 后一个例子由 Codex 做成了 Lean 4 证明。

把解想成一条随时间变化的曲线。高度始终有界，斜率能不能在有限时间内变得任意大？Li 在 2009 年讨论的梯度估计，是研究 Majda 1984 年猜想的一条途径。两者对初始曲线的要求不同。

| 走到哪一步 | 结果 |
| --- | --- |
| **百慕大**研究 [Li 2009 的梯度估计](https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf#page=8) | 要求初始的高度和斜率都有界。他们把许多波包放在相隔很远的地方。固定看一个位置，斜率始终有界。放眼整条实线，越来越远的波包会变得任意陡。 |
| **GPT 第一轮**做[同一道题](experiment/chat/chat-1.txt) | [手稿](math/li_constant_spectrum_counterexample.md)也用波包拼接。具体方程和误差估计不同，每个波包内部放大斜率的机制很相似。这一稿没有做 Lean 形式化。 |
| **GPT 第二、三轮**追到 [Majda 1984 原著](math/majda_1984_resolution.md) | 换了一套方程和解。初值满足原著更严格的条件，而且一直盯着 **同一个位置** $x=0$，就能看到斜率趋于无穷。[Lean 核验的是这个构造](lean/Majda/Counterexample.lean#L73)。 |

**多出来的数学结果在哪儿？** [百慕大自己的说明](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/README_zh.md)写得很清楚。他们的初值在每个地方都可以很光滑，但把同样大小的窗口沿实线移动，窗口内二阶导数的平方积分却没有共同上界。原著要求这种统一控制。所以百慕大的反例否定了那条估计，原著的问题还在。

翻到[论文第 44 页](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44)，命题 9.1 说明他们的例子为什么不满足条件。紧接着的 **Problem 10.1** 问，满足条件的反例存在吗？[这里的 12 行 Lean 定理陈述](lean/Majda/Problem101.lean#L26-L37)给出的答案是**存在**。这个新例子同时满足两套初值条件，一次就能回答两个问题。

看解的[第三个分量](lean/Majda/Blowup.lean#L15-L20)就能体会这个例子。它的值始终在 $-1$ 和 $1$ 之间。在原点，它的值一直是零。当时间取 0、0.9、0.99、0.999 时，斜率依次是 1、10、100、1000。[三个分量合起来的空间导数长度](lean/Majda/CenterRate.lean#L14-L16)恰好是 $\sqrt{2}/(1-t)$。难的是证明同一套符合原著条件的方程确实会产生这个解。

**2026 年 12 月 5 日**的[原版证明](lean/Majda/Counterexample.lean#L89-L93)给出了 Majda (3.31) 末句“任何光滑初值都不会发生这种灾变”的反例。**12 月 23 日**整理时，才把已有结果写成[直接对应第 10.1 问的定理](lean/Majda/Problem101.lean#L38-L44)。原版标签为 `dec05-proof`。

**相对这篇论文，推进在于补上了初值条件，还把爆破落实到了一个固定位置。** 百慕大的方程在整个三维状态空间满足要求，这里换了方程，只在第 10.1 问允许的一个开邻域内保证这些性质。一个反例也回答不了原著中 *typically* 所指的“通常如何”。这里不主张学术首创。[看两种方法有多像、后来又怎么分开](COMPARISON.md#逐条对照)

## 想复盘的话，从这里开始

| 你想知道什么 | 原始材料 |
| --- | --- |
| 正式提示给了多少解题思路？ | [第一轮原文](experiment/chat/chat-1.txt)和[第一轮答复](experiment/chat/reply-1.txt)。可以对照[首稿里的波包放大机制](math/li_constant_spectrum_counterexample.md#L186-L217)。 |
| 补文献有什么用？ | [第二轮](experiment/chat/reply-2.txt)还在猜原书的适用范围。[第三轮](experiment/chat/reply-3.txt)拿到原著，改了章节定位，核对假设，给出了后来的[主构造](math/majda_1984_resolution.md)。 |
| Codex 中途出过什么错？ | [第 462 条](experiment/codex/events.jsonl#L462)编译成功，公理审计脚本却报错。[第 465 条](experiment/codex/events.jsonl#L465)修完类型标注，重跑通过。 |
| 后来还试过什么？ | [第四轮对话](experiment/chat/chat-4.txt)里有模型索要 Qu 2011 和我补文献的往返。[后续手稿](math/supplement/README.md)保留了做到一半的方向。 |

网页端我记得选的是 **GPT-6 Pro**。保存下来的 `reasoning-*.txt` 是界面上能看到的进度摘要和活动标签，无法凭它核实后台模型或还原每次工具调用。另一条帮我拟提示的对话提前看过公开的波包思路。正式提示没写这个做法，整个实验也谈不上盲测。[完整经过和限制](experiment/README.md)

本地 Codex 的记录更细。**17 分 49 秒**只计已有书面证明和 Lean 环境之后的形式化。主代理 GPT-6.2 Astra 调了 15 个子代理，包含 Astra 和 Sol。475 条脱敏事件里有 339 次命令，78 次非零退出。[时间、用量与脱敏说明](experiment/codex/README.md)里也列了缓存命中。

我想在看 AI 科研产品的演示时多看到一栏，**同一个问题，给通用模型同样的材料，结果如何？** 这里有一次可供检查的尝试。它给不出重复成功率、平台增益或独立发现的证据。

## 自己验

在仓库根目录运行下列命令，用浏览器打开生成的 `trace.html`。只需要 Python 3.9 以上版本，无需联网。回放器只展示历史操作，不执行里面的命令。

```sh
python3 experiment/codex/replay.py --html trace.html
```

有 Git、Bash、Python 3 和 Elan 的 Linux 环境可以直接验证证明。

```sh
cd lean
./run exe cache get
./verify
```

[Lean 环境说明](lean/README.md) · [两版复验记录](verification/README.md) · [数学手稿和符号检查](math/README.md)

最欢迎挑出具体哪条原文条件和 Lean 定义对不上。请附页码、定义或一个能复现问题的例子。

仓库中的原创贡献采用 [MIT 许可](LICENSE)。引用的第三方材料保留原权利归属。原书、论文 PDF 和私人会话原件未打包。
