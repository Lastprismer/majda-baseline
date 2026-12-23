# Someone asked me to look into BermudaScope. I ran a baseline.

[中文](README.zh-CN.md) · [First prompt](experiment/chat/chat-1.txt) · [All four rounds](experiment/chat/README.md) · [Codex trace](experiment/codex/README.md) · [Lean statement](lean/Majda/Problem101.lean#L26)

I work in AI. I don't know this area of mathematics. Codex even set up Lean for me.

When someone asked me to look into Alibaba's BermudaScope, a result on a 17-year-old question caught my eye. **How far could I get with the general-purpose models I already use? How much help would they need from me?**

I tried it once. I found the references the model needed. When it gave me a proof I couldn't follow, I handed the workspace to Codex and asked for a Lean 4 formalization. Here are the inputs, the work in between, and what you can check for yourself.

## Start with two pages

Open [Problem 10.1 on page 44 of the BermudaScope paper](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44) alongside [these twelve lines of Lean](lean/Majda/Problem101.lean#L26-L37).

Can a solution stay in one fixed compact set while its spatial gradient blows up in finite time, even with the stronger initial regularity in Majda's original question?

**The formalized example gives a yes.** You can watch it happen at a single point. At the origin, the length of the spatial derivative is

$$
\lVert \partial_x U(t,0)\rVert = \frac{\sqrt{2}}{1-t}, \qquad 0\le t<1.
$$

The comparison came later. On **5 December 2026**, I asked first about Li (2009), then about Majda (1984). The [Lean development from that day](lean/Majda/Counterexample.lean#L71) addresses the universal last sentence of Majda's (3.31). On **23 December**, while preparing this repository, we [derived the spatial-gradient statement](lean/Majda/Problem101.lean) explicitly from the earlier proof. The `dec05-proof` tag preserves the earlier Lean sources.

The BermudaScope example works on the whole three-dimensional state space. This one uses an open neighborhood, as allowed in Problem 10.1. The meaning of *typically* in Majda and additional requirements such as strictly convex entropy remain separate questions. [Compare the hypotheses and conclusions line by line.](COMPARISON.md)

## Follow the experiment

| What to look for | Where to look |
| --- | --- |
| How much of the solution was in the prompt? | [First prompt](experiment/chat/chat-1.txt) and [answer](experiment/chat/reply-1.txt). That first wave-packet argument was never formalized here. |
| What changed when the model got the book? | [Round two](experiment/chat/reply-2.txt) left the scope uncertain. [Round three](experiment/chat/reply-3.txt) corrected the section number, checked the hypotheses and gave the [main construction](math/implicit_flux_counterexample.md). |
| What went wrong in Lean? | At [event 462](experiment/codex/events.jsonl#L462) the build succeeds and the axiom audit fails. At [465](experiment/codex/events.jsonl#L465) Codex fixes a type annotation and reruns the checks. |
| What was left unfinished? | [Round four](experiment/chat/chat-4.txt) includes a request for Qu (2011) and my reply. The [supplements](math/supplement/README.md) include the follow-up calculations and their limits. |

I remember selecting **GPT-6 Pro** in ChatGPT. The saved Chinese `reasoning-*.txt` files contain the progress summaries and activity labels I could see. They cannot authenticate the backend or recover a full tool history. A separate planning chat saw the public wave-packet idea before helping draft the first prompt. That prompt contains no recipe. The experiment wasn't blind. [Inputs, chronology and limitations](experiment/README.md)

The local Codex records are more detailed. **17 minutes 49 seconds** covers formalization alone, starting with written proofs and a working Lean setup. GPT-6.2 Astra delegated to 15 Astra and Sol subagents. The 475 redacted events include 339 commands with 78 nonzero exits. [Timing, cached tokens and redactions](experiment/codex/README.md)

I'd like to see one more comparison in AI research demos. **Give a general-purpose model the same problem and materials. What happens?** Here's one run you can examine. It cannot establish a success rate, a platform advantage or independent discovery.

## Check it yourself

Run this from the repository root and open `trace.html` in a browser. The offline viewer requires Python 3.9 or later. It displays the recorded commands without executing them.

```sh
python3 experiment/codex/replay.py --html trace.html
```

To check the proof on Linux with Git, Bash, Python 3 and Elan installed, run

```sh
cd lean
./run exe cache get
./verify
```

[Lean setup](lean/README.md) · [Verification logs for both versions](verification/README.md) · [Manuscripts and symbolic checks](math/README.md)

The most useful review would identify a specific mismatch between the printed hypotheses and the Lean definitions. A page number, a definition or a reproducing example would help.

Original contributions are available under the [MIT license](LICENSE). Third-party quotations and referenced works retain their own terms. The book, paper PDFs and raw private sessions are omitted.
