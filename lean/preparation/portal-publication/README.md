# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zelinsky–Zhang Question 1 on primitive non-deficiency and KL-primitivity

## Original statement

    Are there infinitely many positive integers $n$ that are both primitive non-deficient and $\mathrm{KL}$-primitive?
    
    Write $\sigma(n)=\sum_{d\mid n} d$ and let $\varphi$ be Euler’s totient function. Define
    $$
    \mathrm{KL}(n)=\sum_{d\mid n}d\log\!\left(\frac{d}{2\varphi(d)}\right).
    $$
    A positive integer $n$ is primitive non-deficient if $\sigma(n)\ge 2n$ and $\sigma(d)<2d$ for every positive proper divisor $d$ of $n$. It is $\mathrm{KL}$-primitive if $\mathrm{KL}(n)\ge 0$ and $\mathrm{KL}(d)<0$ for every positive proper divisor $d$ of $n$.

## Source or original work

    Joshua Zelinsky and Kyle Zhang, Kullback–Leibler divergence and primitive non-deficient numbers, arXiv:2501.04209v2 (6 February 2025), DOI 10.48550/arXiv.2501.04209. arXiv:2501.04209v2, §4, Question 1 and Definition 1, printed p. 12. The divisor sum and equation (6) are in §1, p. 2. The definition of primitive non-deficiency is in §1, p. 3, following the discussion on p. 2.

## Definitions and assumptions

    Both sums run over the positive divisors, including $1$ and $n$. The proper-divisor conditions use $1\le d<n$ with $d\mid n$. The logarithm is natural.
