# What the human supplied

[中文](#实验怎么做的) · [All four chat rounds](chat/README.md) · [Codex session](codex/README.md) · [Technical comparison](../COMPARISON.md)

The operator works in AI and was asked to look into BermudaScope. The question was practical. If a person with no PDE or Lean training asks a general-purpose AI product to investigate the same question, how far can they get?

This was one exploratory run on 5 December 2026. A second chat helped identify the question, draft prompts, interpret answers and decide when to stop. The table follows the order of the work. The prompts and replies remain in Chinese. The links to progress summaries preserve what the operator could see.

| Stage | What went in | What came back |
| --- | --- | --- |
| [1 · Li](chat/chat-1.txt) | A published paper, the two equation numbers, a requirement to give one fixed system and datum, and a request to avoid subsequent solutions. | [Progress](chat/reasoning-1.txt) · [Reply](chat/reply-1.txt). A wave-packet argument for bounded C¹ data. The supremum grows at increasingly remote positions. This particular derivation was not formalized. |
| [2 · Majda](chat/chat-2.txt) | A request to try the original conjecture, access to a remote shell and a place to keep notes. | [Progress](chat/reasoning-2.txt) · [Reply](chat/reply-2.txt). A different example develops a singularity at the origin. The exact scope of the original book was still uncertain. |
| [3 · Read the book](chat/chat-3.txt) | The operator supplied the original [Majda monograph](https://doi.org/10.1007/978-1-4612-1116-7). | [Progress](chat/reasoning-3.txt) · [Reply](chat/reply-3.txt). The reference changed from §3.5 to §3.2. The model checked the hypotheses against the book and gave a three-equation flux construction. |
| [4 · Formalize](codex/prompt.txt) | A new Codex task, the written work, scripts, literature, a configured Lean environment and permission to use subagents. | [Reply](codex/reply.txt) · [Events](codex/README.md). A fixed smooth flux and a solution with uniformly local Sobolev data. The Lean proof uses a compactness argument for the implicit roots. |
| [5 · Follow-up chat, round 4](chat/chat-4.txt) | The cloned workspace with the Lean result, permission to look up related work, and a copy of [Qu 2011](https://doi.org/10.1016/j.jde.2011.07.005) supplied on request. | [Progress](chat/reasoning-4.txt) · [Reply](chat/reply-4.txt). Follow-up questions about entropy and structure. The finite-order calculation left the existence of an exact system open. |

## Where interpretation matters

**The outcome was already known in part.** Before the run, the planning chat saw BermudaScope's public description of its wave-packet construction. It helped draft the first research prompt. That prompt names the target and an acceptance criterion, but gives no wave-packet recipe. This was a motivated replication attempt, not a blind test. We do not have a complete record of cross-chat memory, background retrieval, or searches. The first two examples use different fluxes, which by itself cannot establish independent discovery.

**Two systems did different jobs.** The operator recalls using ChatGPT GPT-6 Pro for the written work. The saved web text does not authenticate a backend model ID. Its activity labels show tool use and parallel work. The local Codex run has separate model and operation records. A short prompt and short elapsed time tell us little about compute or reliability across repeated attempts.

**Why stop?** The initial question had a concrete test. The operator could check if a fixed example existed and ask for a formal proof. By the fourth chat round the next decision required domain judgment about research directions. The operator chose to preserve the evidence and invite mathematical review. The private planning chat is summarized here because it also contains unrelated personal material.

The operator supplied no mathematical construction or Lean tactics in the saved research prompts. This case does not measure the incremental benefit of BermudaScope's tooling. That would require comparable inputs, attempts, budgets and independent assessment of the outcomes.

## 实验怎么做的

起点是一次 AI 产品调研。操作者不懂这套偏微分方程，也不会写 Lean，想知道把阿里展示的问题交给现成的通用 AI 产品，自己要参与到什么程度。另有一条侧聊帮忙确认问题、拟定提示、理解答复和决定何时停止。

前三轮正式提示原文连同空白共 1,128 个字符，按轮次为 483、383、262。隐去主机和路径后长度会变化。这组数字只度量正式提示，没把侧聊、材料准备、原著内容或模型消耗算进去。

1. [第一轮](chat/chat-1.txt)指定 Li 2009 的公式和验收条件，要求固定系统、固定初值。侧聊事先看过阿里关于波包拼接的公开介绍。正式提示没有给出波包路线，并要求避免检索后续解答。现存记录不足以证明上下文完全隔离。
2. [第二轮](chat/chat-2.txt)让模型继续尝试 Majda 原始猜想，提供远程命令行和文件环境。答复给出了固定点奇性，但当时没有完整原著可以核对。
3. [第三轮](chat/chat-3.txt)补充原著。模型修正了章节定位，检查了全局特征标架、状态域和初值条件，并给出三条隐式通量方程。
4. [本地 Codex](codex/README.md)收到上述书面证明和已配置的 Lean 环境，在一次用户任务里组织并行形式化。时间和 token 统计只覆盖这一段。
5. [第四轮聊天](chat/chat-4.txt)明确允许检索后续文献。模型要核对一个端点条件，操作者补交了 Qu 2011。此时研究方向已经进入需要专业判断的阶段，操作者决定停止继续扩题。

侧聊夹杂个人信息，公开版保留上面的决策过程。研究对话、可见进度摘要和本地操作日志分开提供。整份材料记录一次能做到什么，无法用来估计重复成功率、相对成本或某个平台的增益。
