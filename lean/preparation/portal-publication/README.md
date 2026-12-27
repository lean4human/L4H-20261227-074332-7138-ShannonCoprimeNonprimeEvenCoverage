# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Shannon’s sequence with coprime nonprime sums and products contain every positive even integer?

## Original statement

    Does every positive even integer $k$ occur as $a(n)$ for some $n\ge1$ in Shannon’s sequence with coprime nonprime sums and products?

## Source or original work

    Scott R. Shannon proposed this conjecture on February 21, 2026 after reporting finite evidence. The first ten thousand terms are his.

## Definitions and assumptions

    Set $a(1)=1$ and for $j\ge1$ write
    $$S_j=\sum_{i=1}^j a(i),\qquad P_j=\prod_{i=1}^j a(i).$$
    For each $n\ge2$, take $a(n)$ to be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ such that
    $$\gcd(S_{n-1}+k,P_{n-1}k)=1$$
    and neither $S_{n-1}+k$ nor $P_{n-1}k$ is prime. Both quantities include the candidate. The search ranges over all unused positive integers.
