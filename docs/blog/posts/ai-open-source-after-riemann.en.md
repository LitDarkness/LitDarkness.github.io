# After the Riemann Hypothesis, Can China’s Open-Weight AI Catch Up?

> Published November 24, 2026

I write this with mixed feelings. Theo’s video, [*If you like Open Models, I’m sorry*](https://www.youtube.com/watch?v=B2rFx4Fy1us), shaped much of this essay. It also captured how I felt.

Something startling happened in AI a few days ago. On November 20, Levent Alpöge released a proof of the Riemann hypothesis developed with Claude. The following day, the Lean community reported that it had verified the formal statement and proof. At the same time, the gap between open-weight and closed models in frontier mathematics had become strikingly wide. [Alpöge’s announcement](https://alpo.ge/remark.pdf) · [Lean community verification](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/)

For readers who haven’t followed every AI development this year, it helps to start in May.

## From unit distances to the Riemann hypothesis

On May 20, OpenAI announced a counterexample to Erdős’s conjectured upper bound of $n^{1+o(1)}$ for the planar unit distance problem. It was one of OpenAI’s early results on a recognized mathematical conjecture. Over the next few months, new models kept getting better at mathematics. Work followed on a counterexample to the Jacobian conjecture in dimension three and on the existence of a complex structure on the six-sphere. [Unit distances](https://openai.com/index/model-disproves-discrete-geometry-conjecture/) · [Jacobian conjecture](https://arxiv.org/abs/2608.00222) · [The six-sphere](https://cbirkbeck.github.io/hopf-s6-blueprint/Overview/The-problem/)

September 8 marked a turning point. OpenAI announced proofs for cases C and D of the three-dimensional Navier–Stokes Millennium Prize problem and released the Lean formalizations. The two proofs construct smooth initial data and forcing, in the whole space and on a periodic domain respectively, for which the required global smooth solution cannot exist. On October 6, OpenAI released a set of mathematical preprints on GitHub, some accompanied by formalizations. [Navier–Stokes announcement](https://openai.com/index/navier-stokes-solution/) · [Lean repository](https://github.com/openai/NavierStokesAndEuler) · [October results](https://github.com/openai/math)

Then, on November 20, Alpöge released the proof developed with Claude. The Lean library ran to about 17 million lines. The Lean community issued a joint statement the next day reporting that it had formally verified the proof. [Alpöge’s original announcement](https://alpo.ge/remark.pdf) · [Joint statement](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) · [Independent verification record](https://math.mit.edu/~drew/grh/)

One reason people care about mathematical ability in AI is that tools such as Lean 4 let us check a proof end to end. Another reason comes from how humans learn mathematics. Mastering it takes rigorous reasoning, and that skill can carry over into other domains. We have often treated mathematics as a test of raw intellect, whereas many engineering tasks depend heavily on specialized know-how. In that sense, mathematical reasoning has seemed more fundamental.

That is where the leading AI models have arrived, in my view. AI played a crucial role in the Riemann hypothesis proof. By any reasonable standard I can think of, the best models are now stronger at mathematics than most people and the vast majority of mathematicians.

If we judge AI by the standards we use for people, I think its biggest remaining gaps are in domain knowledge. On the mathematical measure of raw reasoning, it is already superhuman. That is how I read [this post by Alexandr Wang](https://x.com/alexandr_wang/status/2124636606959345776?a=E7cE9PABoPwPE_PRQcw&s=46). The post is recent, but to me the Navier–Stokes result had already made the point.

Where does open-weight AI stand? These benchmarks give a quick sense of the gap.

![FrontierMath Tier 4 results](/blog/posts/ai-open-source-01.png)

![FrontierMath Erdős results](/blog/posts/ai-open-source-02.png)

| Epoch AI benchmark | Closed models | Chinese open-weight models |
| --- | --- | --- |
| FrontierMath Tier 4 (v2) | GPT-6.2 Astra and Claude Fable 5.2 scored 100%. GPT-6.1 Sol had already solved the full set. | DeepSeek-V4.1-Flash 26.8%, Kimi K3.1 Pro 66% |
| FrontierMath Erdős | GPT-6.2 Astra 7/68, GPT-6.1 Sol 3/68 | Kimi K3 (July release) 0/68 |

[GPT-6.2 Astra results](https://epoch.ai/models/gpt-6-2-astra) · [Tier 4 leaderboard](https://ai.info/tracker/benchmarks/frontiermath-tier-4) · [Erdős leaderboard](https://www.benchleader.com/benchmarks/frontiermath_erdos)

The public record of major mathematical results gives me much the same impression. China’s open-weight models are well behind.

## From DeepSeek-R1 to today

**DeepSeek-R1 was the closest I remember open-weight models coming to the closed frontier. For a moment, it even felt slightly ahead. Closed models overtook it, and the gap has kept widening.** At launch, DeepSeek reported scores on AIME 2024 and MATH-500 that were slightly higher than those of OpenAI o1-1217. [DeepSeek-R1 evaluation results](https://github.com/deepseek-ai/DeepSeek-R1#evaluation-results)

I doubt I’ll ever forget what it felt like to try DeepSeek-R1 in January 2025. I asked it:

~~~text
User:
How many r's are there in "strawbery"
~~~

I had misspelled the word on purpose. DeepSeek got stuck in a loop, wondering whether I was testing it and whether to answer two or three. It just kept thinking.

Today I’d call that a bug and laugh at the model for overthinking it. At the time I was astonished, and even a little frightened. Something about the way it got stuck felt very human.

I haven’t felt open-weight models come that close to closed AI since. Here’s why I think the gap is growing and will keep growing under current conditions.

## Compute and recursive self-improvement

Compute is the biggest factor. I doubt the supply of talented researchers in China is any smaller than what American frontier labs can draw on. The researchers in China have far less compute at their disposal.

Someone recently found what they identified as pre-normalization compute data in the source of a chart on OpenAI’s 2023 GPT-4 release page. Converting from petaflop-days gives an estimate of $1.235\times10^{25}$ FLOP for GPT-4 training. That is on the same order of magnitude as Epoch AI’s estimate of $9.7\times10^{24}$ FLOP for DeepSeek-V4-Pro.

GPT-4 came out in 2023, and DeepSeek-V4-Pro in 2026. Epoch AI estimates GPT-6 Astra’s training compute at $9.4\times10^{26}$ FLOP, roughly 97 times its estimate for DeepSeek-V4-Pro. [GPT-4 release page](https://openai.com/index/gpt-4-research/) · [Chart source and conversion](https://ridgerzhu.com/gpt4-scaling-ladder/) · [DeepSeek-V4-Pro estimate](https://epoch.ai/models/deepseek-v4-pro) · [GPT-6 Astra estimate](https://epoch.ai/models/gpt-6-astra)

By this rough comparison, the gap between Chinese AI labs and the leading frontier labs is about two orders of magnitude.

There are precedents in machine learning. After AlphaZero, the KataGo paper reported reaching a comparable learning target with about one-fiftieth as much computation as the method it compared against. After DeepNash came Ataraxos, which reduced the number of self-play games to about one-thirtieth. The papers give a sense of how much work those efficiency gains took. The initial breakthroughs opened the way for valuable optimization, and it is difficult to imagine the optimizations arriving first. [KataGo paper](https://arxiv.org/abs/1902.10565) · [Ataraxos paper](https://www.nature.com/articles/s41586-026-11036-y) · [Ataraxos and DeepNash comparison](https://www.cs.cmu.edu/~sandholm/cs15-888F26/L12_deep_rl.html)

The same logic applies in AI labs. More compute lets a team run more experiments in parallel, train bigger models, and afford more failed attempts when exploring an unfamiliar direction.

Recursive self-improvement (RSI) could widen that gap further. AI tools are already speeding up AI research. [METR assessment](https://metr.org/blog/2026-11-05-anthropic-ai-rd-acceleration-assessment/)

![METR assessment of AI R&D acceleration](/blog/posts/ai-open-source-03.png)

![METR chart on progress in model capabilities](/blog/posts/ai-open-source-04.png)

As the charts show, METR estimated that by October, Anthropic’s pace of improvement on well-defined tasks was nearly twice the pace it measured from March 2024 to October 2025.

METR also describes an informal survey in which employees estimated how much AI improved their productivity. To my eye, those estimates grew faster than exponentially. The trend curves even on the logarithmic scale used in the chart.

![Anthropic staff estimates of AI-assisted productivity](/blog/posts/ai-open-source-05.png)

A trend like that would let the teams already ahead build on their lead.

Closed models also have a larger user base, which gives their developers more real-world data to train future models. Open-weight teams may have to turn to data gathered through intermediaries, model distillation, or practices I see as more questionable. Even when they can collect ordinary rollouts, the underlying reasoning traces are often out of reach.

> **A note on distillation.** Alongside reports from Anthropic and OpenAI, there have been community observations. In mid-July, a user calling DeepSeek’s official API through OpenCode reported that some sessions returned Claude-like reasoning summaries and that early responses had a system fingerprint different from the public V4 at the time. A July 20 community post collected small-sample fingerprint tests in which some common responses resembled those of certain Claude models. Comparisons on [WhichAI](https://www.whichai.dev/) can leave me with a similar impression, for instance when looking at Kimi K3.1 Pro and GPT-6 Astra. [July 20 community tests](https://www.cocoloop.cn/t/topic/12175) · [Anthropic report](https://www.anthropic.com/threat-intelligence-report-september-2026)

Distillation is getting harder, and there’s a ceiling to how far it can help a team catch up. Anthropic’s terms restrict the use of Claude outputs to train competing products, while Anthropic itself is using Claude in its research. Outside teams can train on the outputs they have access to. Inside Anthropic, researchers can work directly with the latest internal models. I would expect that gap to widen. [Anthropic’s terms FAQ](https://support.claude.com/en/articles/12326764-can-i-use-my-outputs-to-train-an-ai-model) · [METR assessment of internal R&D](https://metr.org/blog/2026-11-05-anthropic-ai-rd-acceleration-assessment/)

There is another tendency I dislike, whether deliberate or incidental: *benchmaxxing*. The following example helps explain why some Google and open-weight models looked strong on Artificial Analysis yet felt much less useful in practice.

MaxxBench modifies some DeepSWE tasks. DeepSeek-V4.1-Flash-1017 fell from 77.0% to 59.0%, while Claude Haiku 5.5 went from 59.9% to 59.8%. To me, touting benchmark scores like these as evidence of real-world performance is tantamount to cheating. [MaxxBench comparison](https://unlap.ai/maxxbench/)

I can see why scores might help raise money. Users still need a product that works better for them.

I also worry about teams getting locked into distillation. If researchers put more effort into extracting behavior from the best closed models, they have less time to develop new algorithms, build better reinforcement learning environments, and gather better data. I have doubts about how long that approach can produce models people actually want to use.

![MaxxBench comparison chart](/blog/posts/ai-open-source-06.png)

## Where will the next R1 come from?

The two factors I keep coming back to are compute and AI-assisted research. I see little reason to expect either gap to narrow in the short term.

Compute lets a lab try more directions at once, and better internal models help its researchers decide which directions to pursue next. **Each advantage magnifies the other.** A team with more compute can bring better models into more experiments. As those models improve, the same compute budget can yield more useful results.

By the time another team catches up to today’s public model, the leading lab may already have completed another round of research with its internal models.

The outlook for open-weight AI seems bleak to me. I hope my judgment is wrong, and I would love to see the open community come out with something exciting.

Right now, I find it hard to be optimistic.
