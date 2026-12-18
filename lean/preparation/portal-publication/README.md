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
