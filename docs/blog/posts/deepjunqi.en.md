# DeepJunqi: A Childhood Dream Come True

> Published December 8, 2026

> In the winter of 2026, my friends and I finished DeepJunqi and released it as open source. When I was a boy, I loved Junqi and lost at it often. When AlphaGo came along, I began to dream of building an AI for Junqi. Ten years went by, and the idea stayed with me. For nearly two years I worked on it in fits and starts, and now it is done. The funny thing is that when I loved to play, I couldn’t build it. Now that I’ve built it, I hardly feel like playing. It was my younger self’s wish I had fulfilled. I wanted to set down how it happened.

On December 8, 2026, we open-sourced [DeepJunqi](https://github.com/JimZhouZZY/DeepJunqi), a reinforcement learning AI for Junqi, a Chinese strategy board game. It supports two-player and four-player variants with hidden pieces. I worked mainly on the two-player version.

In informal games against our testers, it played roughly on par with them.

Whatever its actual playing strength, finishing it meant that I’d finally made a childhood dream come true. That’s why I’m writing about it.

## How it began

I first played Junqi in 2013 or 2014, when I had just started primary school.

I loved the game, but I was terrible at it. I got absolutely crushed on QQ Junqi all the time. I knew next to nothing about programming back then, but I remembered those losses.

Then [AlphaGo](https://deepmind.google/research/alphago/) burst onto the scene in 2016, and I thought, wouldn’t it be great if Junqi had an AI like that? Even then I could see a crucial difference between Junqi and Go. In Junqi you don’t even know what your opponent’s pieces are. That looked like a hard problem.

[AlphaZero](https://deepmind.google/blog/alphazero-shedding-new-light-on-chess-shogi-and-go/) followed, and then [AlphaStar](https://deepmind.google/blog/alphastar-grandmaster-level-in-starcraft-ii-using-multi-agent-reinforcement-learning/). In those years, AI kept breaking new ground in games. From Go, chess, and shogi to StarCraft, it seemed as though there was something exciting to read about every few months. Game AI was a hot topic.

I wanted Junqi to have its turn. At the time I had too little knowledge and too little compute to do anything about it.

So I shelved the idea.

## Gathering the pieces

Later, I learned to program and took part in competitive programming. Along the way I came across classic game AI algorithms such as minimax and alpha–beta pruning. They didn’t have much to do with my contest preparation, but I kept reading about them out of curiosity.

The release of [ChatGPT](https://openai.com/index/chatgpt/) in late 2022 kicked off another wave of AI. Over the next few years, I became more interested in generative AI and all sorts of other things. I still remembered wanting to build a Junqi AI.

There were a few amusing detours along the way.

For example, the [2024 THUWC](https://lixuannan.github.io/posts/44036) had an engineering problem that asked contestants to build a bot for a gravity-based four-in-a-row game. The contest material covered everything from traditional search to Monte Carlo tree search, neural networks, and reinforcement learning.

I also remember someone at a competitive programming camp asking what people made of lxl’s remark that “deep learning is just a pile of tricks.” I can’t remember whether it was the 2023 THUSC or the 2024 WC. (That made me laugh.)

Over the years I picked up bits of deep learning from all sorts of places. Looking back, I’d been gathering the pieces I needed for this project for years without realizing it.

By January 2025, I felt I had some grasp of reinforcement learning, or at least I thought I did. What I seemed to be missing was a concrete approach and a few papers to get me started.

## 2025: The first attempts

*The last days of old-school programming and the beginning of AI-assisted coding.*

[DeepSeek-R1](https://api-docs.deepseek.com/zh-cn/news/news250120/) came out on January 20, 2025.

LLMs from that period look quite limited today, but I was already eager to try one on things I’d wanted to build and never managed to finish.

A Junqi AI was naturally on that list.

I decided to start with DeepNash, described in [*Mastering the Game of Stratego with Model-Free Multiagent Reinforcement Learning*](https://arxiv.org/abs/2206.15378). DeepMind had already achieved strong results in 2022 on Stratego, an imperfect-information game quite similar to Junqi. I may have seen the news at the time, but January 2025 was when I finally sat down to look at the work.

I suspected that DeepNash’s training runs were large enough to be hard to reproduce. It took me much longer to appreciate just how large they were. I also had to learn how much deep learning depends on implementation tricks. Knowing how a handful of algorithms work only gets you so far.

I remember seeing a PPO implementation on GitHub, probably [DRL-code-pytorch](https://github.com/Lizhi-sjtu/DRL-code-pytorch). Its author described ten tricks that affected PPO’s performance and compared training runs with those tricks enabled and disabled in an [accompanying article](https://2048ai.net/68245b64a5baf817cf4bec16.html). With all of them turned off, PPO did pretty badly.

So in my first attempt, I put in as many of those tricks as I could.

Around the time Andrej Karpathy [coined the term “vibe coding”](https://x.com/karpathy/status/1886192184808149383), I was already trying to get as much coding help out of LLMs as I could.

My version of vibe coding looked quite different then. I used DeepSeek-R1 in a chat window. It wrote code, I copied and pasted it, and we talked through how to implement things. Then I checked every line and every condition for ending a game by hand.

I remember getting stuck on a reward mask for ages. In DeepNash, piece selection and movement shared a network, and I kept agonizing over how to assign rewards between the two. Then there was the buffer to organize, along with all the other implementation details.

It was my last school break before the *gaokao*, China’s college entrance exam, so I couldn’t spend much time on it.

Fast-forward to after the exam. I finally had a laptop with an RTX 5060. I was optimistic. Now that I actually had a GPU, surely I could train the thing.

I’d gotten my hopes up a little too soon.

## Back to it every break

Nearly every school break after that, I’d remember the project, dust it off, and tinker with it again. Most attempts went nowhere in particular.

Then, during the winter break of my first year of university, I finally made a breakthrough with the open-piece version of Junqi.

It could beat a random policy.

The hidden-piece version still couldn’t.

That summer I tried a different approach. With help from AI, I iteratively evolved heuristic operators, in the spirit of [AlphaEvolve](https://deepmind.google/blog/alphaevolve-a-gemini-powered-coding-agent-for-designing-advanced-algorithms/). This worked quite well and gave me a fairly strong AI for the open-piece version. I lost count of how many billions of tokens that took.

I tried the same thing with hidden pieces. It improved, but fell well short of what I’d hoped for.

In July 2026, I briefly tried the Ataraxos approach from [*Superhuman AI for Stratego Using Self-Play Reinforcement Learning and Test-Time Search*](https://arxiv.org/abs/2511.07312v1). I didn’t scale up the run, and I stopped training.

Looking back, all the runs up to then probably added up to fewer than a billion environment steps.

I picked up the project again a few more times. By then I had a reasonably strong baseline for the open-piece game, and ordinary RL was finally working as expected.

I fixed a lot of baffling bugs and learned some painful lessons. It really does pay to try several learning rates. Sometimes just changing the order in which you update the learning policies can make a surprisingly big difference.

In hindsight, maybe many of those problems just came down to running at too small a scale.

The real turning point came in November 2026.

## November 2026

In November I resolved to give the open-piece version a serious training run. The model made quite a bit of progress. Then I realized I didn’t find that version of the game all that interesting, and I stopped.

To me, the methods for perfect-information games already seemed fairly mature, with much of the remaining work coming down to scale. I was more excited to see imperfect-information games get to that point. Ataraxos seemed like a good start. The work later appeared in *Nature* as [*Scalable decision-making for games of imperfect information*](https://www.nature.com/articles/s41586-026-11036-y).

Just then, LTY, a friend and high school classmate, told me that people he knew were also making a Junqi AI.

I was surprised and delighted. Junqi is the sort of game virtually nobody in my generation cares about. I never expected to find anyone else working on this.

Well, here we were. We might as well get training.

They happened to be working on four-player Junqi, and we were working on the two-player game. Both groups had adapted their training pipelines from the [open-source Ataraxos implementation](https://github.com/AtaraxosAI/stratego).

We began with a warm start from a heuristic policy. After about 3,000 updates, the model was crushing the original heuristic. Then it hit a plateau.

By then I had a feeling it might actually work this time.

Next we tried a cold start.

After two hours the model still played like a random policy. I made a few changes and went to bed. I was feeling pretty discouraged.

When I woke up the next morning, the model was winning 80% of its games against the random policy.

The cold start had actually worked.

In nearly two years of trying, I’d never managed that with hidden pieces.

Training went fairly normally after that. We still had plenty of technical problems and more plateaus to work through, but we dealt with them one by one. With AI coding agents, sorting out those problems was much easier than it used to be.

This time we finally scaled up the training, too.

Over roughly twenty days of development and experiments, we trained for about 40 billion environment steps in total. Running on eight A100s, we reached a throughput of about 12,000 environment steps per second per GPU.

## DeepJunqi

At around 7,000 updates, I started testing the trained model against human players. It still had rough edges, but it was already roughly as strong as a typical Junqi player.

We kept training, fixing problems, and adjusting the algorithm. By about 16,000 updates, the model had improved further, though it was gradually hitting another plateau.

Several of us know how to play Junqi, and the model was already holding its own against our testers. In some informal games on Junqi websites, it also seemed about evenly matched with human players.

On December 8, 2026, we decided to open-source DeepJunqi.

[DeepJunqi on GitHub](https://github.com/JimZhouZZY/DeepJunqi)

## Afterword

The funny and slightly sad thing is that I hardly play Junqi anymore.

Even after the training worked, I found I had little desire to open a Junqi website and get lost in the game the way I did as a kid.

Maybe I’d simply carried that old wish with me.

Ten years passed between AlphaGo in 2016 and DeepJunqi today. Nearly two years passed between my first attempt with DeepSeek-R1 and the open-source release.

Sometimes you spend a long time finishing something you no longer need, just because the person you used to be wanted so badly to see it through.

Anyway, I suppose I can finally call it even with all those opponents who crushed me on QQ Junqi.

December 8, 2026.

**P.S.** Right after we released the project, someone told us they’d built something similar. It felt a little like putting out a call for other people with a rare condition.
