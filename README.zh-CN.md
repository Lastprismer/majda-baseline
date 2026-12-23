# 有人让我调研百慕大，我跑了个 baseline

[English](README.md) · [第一条提示词](experiment/chat/chat-1.txt) · [四轮聊天](experiment/chat/README.md) · [Codex 操作记录](experiment/codex/README.md) · [Lean 定理](lean/Majda/Problem101.lean#L26)

我做 AI，不懂这块数学，连 Lean 都是 Codex 帮我装的。

有人让我调研阿里的 BermudaScope。我看到他们拿一个悬了 17 年的问题做展示，第一反应是，**把题目交给我平时用的通用模型，它能做到哪一步？我得帮多少忙？**

于是我试了一次。模型要原著，我就去找原著。它给了证明，我看不懂，就把工作区交给 Codex，请它用 Lean 4 验。这里把当时给了什么、模型做了什么、最后能验到哪儿都摊开。

## 最值得翻的两页

先看百慕大[论文第 44 页的 Problem 10.1](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44)，再看这个仓库里 [12 行的 Lean 定理陈述](lean/Majda/Problem101.lean#L26-L37)。

他们问，如果把初值条件加回 Majda 原著要求的那一档，还能不能出现这种现象——解一直待在一个固定的紧集里，空间梯度却在有限时间内变得无穷大？

**这份形式化给出的答案是能。** 甚至不用满世界找越来越陡的地方。盯住原点，那里空间导数的长度就是

$$
\lVert \partial_x U(t,0)\rVert = \frac{\sqrt{2}}{1-t}, \qquad 0\le t<1.
$$

这两页之间隔着一次事后对照。**2026 年 12 月 5 日**，实际提问从 Li 2009 开始，后来才追到 Majda 1984。当天的 [Lean 证明](lean/Majda/Counterexample.lean#L71)针对原著 (3.31) 末句的全称断言。**12 月 23 日**整理仓库时，另加一份[对照证明](lean/Majda/Problem101.lean)，把只涉及空间梯度的结论直接写出来。原版保留在 `dec05-proof` 标签下。

两边的构造各有条件。百慕大的例子覆盖整个三维状态空间，这里的例子只保证在一个开邻域中满足要求。原著里 *typically* 怎么解释、加上严格凸熵会如何，都留在这个结果之外。[逐项对照、原始文献和未覆盖的结论](COMPARISON.md)

## 想复盘的话，从这里开始

| 你想知道什么 | 原始材料 |
| --- | --- |
| 正式提示给了多少解题思路？ | [第一轮原文](experiment/chat/chat-1.txt)和[第一轮答复](experiment/chat/reply-1.txt)。最早那个波包构造没有做 Lean 形式化。 |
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
