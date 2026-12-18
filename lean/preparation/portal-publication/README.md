# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    He–Post greedy queue limits for all binary words with at most two runs

## Original statement

    Here a run is a maximal block of equal bits. Determine the normalized greedy queue limit for each word $w\in\Sigma_2=\{0^a1^b,1^a0^b\mid a,b\ge 0\}$. The exponents in this word notation are nonnegative integers. If $w$ is nonempty, write $w=i^a(1-i)^b$ with $i\in\{0,1\}$, $a\ge 1$ and $b\ge 0$. Prove that the normalized limit exists for every such word and has the following value
    $$
    c(w)=\lim_{t\to\infty}\frac{q_{2t+a+b}(w)}{q_{2t}(\epsilon)}
    =\sum_{h=0}^{\infty}\frac{h^{a-1}(h+1)^b}{(h+1)^a(h+2)^{b+1}}.
    $$
    Here $t,h$ are nonnegative integers and powers have natural exponents, with $0^0=1$. The case $b=0$ gives the single-run words. For the empty word $\epsilon$, the value is
    $$
    c(\epsilon)=\lim_{t\to\infty}\frac{q_{2t}(\epsilon)}{q_{2t}(\epsilon)}=1.
    $$

## Source or original work

    Xiaoyu He and Logan Post, Asymptotically half of binary words are shuffle squares, arXiv:2512.12077v1 (2025), Section 5, page 21, the general question following Conjecture 5.5. Section 2.1 defines the greedy rule and its probabilities.

## Definitions and assumptions

    Start with an empty queue and read the input bits from left to right. If the queue is nonempty and its head equals the incoming bit, delete the head. Otherwise append the bit at the tail. Let $q_n(w)$ be the probability that the final queue is $w$ for a uniform input among the $2^n$ binary words of length $n$.

## Source attribution

Authors: Xiaoyu He, Logan Post

Location: arXiv version 1, Section 5, page 21. The paragraph defining the normalized limit and the unnumbered general question immediately after Conjecture 5.5.

Trureturing's tendsto_twoRuns gives the exact series for both leading bits and every positive first run and nonnegative second run. Its card_ending_empty gives the empty-return count, whose positivity yields the empty-word value one.

Previous manuscript commit: `a247daed091f2eb3f222c237fceba725138be52f`

## 中文题名

He–Post 两段以内二进制词的贪心队列极限

## 中文题面

一段指由同一个位组成的极大连续块。求 $\Sigma_2=\{0^a1^b,1^a0^b\mid a,b\ge 0\}$ 中每个词 $w$ 的归一化贪心队列极限。词的幂指数为非负整数。若 $w$ 非空，写成 $w=i^a(1-i)^b$，其中 $i\in\{0,1\}$、$a\ge 1$、$b\ge 0$。证明全域上归一化极限均存在，非空词的值为
$$
c(w)=\lim_{t\to\infty}\frac{q_{2t+a+b}(w)}{q_{2t}(\epsilon)}
=\sum_{h=0}^{\infty}\frac{h^{a-1}(h+1)^b}{(h+1)^a(h+2)^{b+1}}.
$$
这里 $t,h$ 是非负整数，幂的指数为自然数，且约定 $0^0=1$。$b=0$ 对应单段词。空词 $\epsilon$ 的值为
$$
c(\epsilon)=\lim_{t\to\infty}\frac{q_{2t}(\epsilon)}{q_{2t}(\epsilon)}=1.
$$

## 中文假设

从空队列开始，由左向右读取输入。若队列非空且新读入的位等于队首，就删去队首。其余情况把新读入的位追加到队尾。从长为 $n$ 的全部 $2^n$ 个二进制词中均匀抽取输入，记最终队列为 $w$ 的概率为 $q_n(w)$。

## 中文来源说明

Xiaoyu He、Logan Post，《Asymptotically half of binary words are shuffle squares》，arXiv:2512.12077v1（2025），第 5 节第 21 页，猜想 5.5 之后的一般问题。贪心规则和概率见第 2.1 节。
