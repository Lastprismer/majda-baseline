# Someone asked me to look into BermudaScope. I ran a baseline.

[中文](README.zh-CN.md) · [First prompt](experiment/chat/chat-1.txt) · [All four rounds](experiment/chat/README.md) · [Codex trace](experiment/codex/README.md) · [Lean statement](lean/Majda/Problem101.lean#L26)

I work in AI. I don't know this area of mathematics. Codex even set up Lean for me.

When someone asked me to look into Alibaba's BermudaScope, a result on a 17-year-old question caught my eye. **How far could I get with the general-purpose models I already use? How much help would they need from me?**

I tried it once. I found the references the model needed. When it gave me a proof I couldn't follow, I handed the workspace to Codex and asked for a Lean 4 formalization. Here are the inputs, the work in between, and what you can check for yourself.

## How far did GPT get?

**In round one, GPT wrote down a counterexample to the same gradient estimate. In the next two rounds it changed constructions and answered a question the BermudaScope paper leaves open.** Codex formalized the second construction in Lean 4.

Picture a curve changing over time. Can its slope grow arbitrarily large in finite time while its height stays bounded? Li's 2009 estimate offered one route to Majda's 1984 conjecture. They put different restrictions on the starting curve.

| Stage | Result |
| --- | --- |
| **BermudaScope** takes up [Li's 2009 gradient estimate](https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf#page=8) | The initial height and slope must be bounded. The authors put wave packets far apart. At each fixed location the slope stays bounded. Across the whole line, ever more distant packets produce arbitrarily large slopes. |
| **GPT, round 1** tackles [the same estimate](experiment/chat/chat-1.txt) | The [manuscript](math/li_constant_spectrum_counterexample.md) also assembles wave packets. The equations and error estimates differ, but the amplification mechanism inside each packet is closely related. This argument was never formalized here. |
| **GPT, rounds 2 and 3** pursues [Majda's 1984 conjecture](math/majda_1984_resolution.md) | A different system and solution meet the stronger initial conditions in the book. You can watch the slope diverge at **one fixed point**, $x=0$. [This is the construction checked in Lean.](lean/Majda/Counterexample.lean#L73) |

**What did the follow-up add?** [BermudaScope's own account](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/README.md) explains the gap. Their initial data are smooth around each point. But slide a window of fixed width along the line and the integral of the squared second derivative inside it has no common bound. Majda's hypothesis requires such uniform control. An example outside that class leaves the original claim intact.

On [page 44 of their paper](https://github.com/BermudaScope-AI/MajdaGradientBlowup/blob/741a7332556bbdbc01896792cf5228c1a8dfb7ae/paper/paper.pdf#page=44), Proposition 9.1 establishes the exclusion. **Problem 10.1** then asks whether a counterexample inside the class exists. [These twelve lines of Lean](lean/Majda/Problem101.lean#L26-L37) give a **yes**. The new example meets both sets of initial conditions, so it answers both questions.

Look at the [third component](lean/Majda/Blowup.lean#L15-L20) of the solution. It stays between $-1$ and $1$. At the origin its value stays at zero. Its slope grows from 1 to 10, 100 and 1000 as time goes from 0 to 0.9, 0.99 and 0.999. The [spatial derivative of the full vector](lean/Majda/CenterRate.lean#L14-L16) has length $\sqrt{2}/(1-t)$ there. The hard part is showing that a single system satisfying the book's hypotheses actually produces this solution.

The [proof from 5 December 2026](lean/Majda/Counterexample.lean#L89-L93) gives a counterexample to the universal last sentence of Majda's (3.31), which rules out this catastrophe for every smooth datum. On **23 December**, while preparing the repository, we [derived the exact Problem 10.1 statement](lean/Majda/Problem101.lean#L38-L44) from that work. The `dec05-proof` tag preserves the earlier Lean sources.

**The advance over the paper is a counterexample with the required initial regularity and blowup at a fixed point.** BermudaScope's system has the required properties on the whole three-dimensional state space. Ours has them on an open neighborhood, which Problem 10.1 permits. One example also leaves the word *typically* in Majda's conjecture open to interpretation. We make no claim of priority. [Compare the methods and the hypotheses.](COMPARISON.md)

## Follow the experiment

| What to look for | Where to look |
| --- | --- |
| How much of the solution was in the prompt? | [First prompt](experiment/chat/chat-1.txt) and [answer](experiment/chat/reply-1.txt). Compare the prompt with the [wave-packet equations](math/li_constant_spectrum_counterexample.md#L186-L217). |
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
