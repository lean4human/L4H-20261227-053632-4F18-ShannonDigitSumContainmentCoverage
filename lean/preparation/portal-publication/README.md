# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Shannon’s sequence covering the digits of each preceding sum contain every positive integer?

## Original statement

    In Shannon’s sequence formed by choosing the least unused positive integer containing every digit of the preceding sum, does each positive integer $m$ occur as $a(n)$ for some $n\ge1$?

## Source or original work

    Scott R. Shannon asked this in his December 2023 entry. His numerical observations concern the first fifty thousand terms.

## Definitions and assumptions

    For a positive integer $x$, let $D(x)$ be the set of digits in its decimal expansion without leading zeros. Set $a(1)=1$. At each index $n\ge2$ put
    $$S_n=\sum_{1\le i<n}a(i).$$
    Take $a(n)$ to be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ for which $D(S_n)\subseteq D(k)$. Extra digits and repeated digits are allowed.
