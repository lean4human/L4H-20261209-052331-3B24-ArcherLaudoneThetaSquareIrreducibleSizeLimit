# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone’s question on the size of irreducible permutations fixed by the square of the fundamental bijection

## Original statement

    Let $S_n$ be the set of permutations of $[n]=\{1,\ldots,n\}$. For $\pi\in S_n$, write each disjoint cycle with its largest element first, order the cycles by increasing largest element, and erase the parentheses. Read the resulting list as the one-line notation of the fundamental bijection $\theta(\pi)$. Call $\pi$ irreducible if $\pi(\{1,\ldots,k\})\ne\{1,\ldots,k\}$ for every integer $1\le k<n$.
    
    Is it true that for every integer $n\ge 10$ there are no irreducible permutations $\pi\in S_n$ satisfying $\theta(\theta(\pi))=\pi$?

## Source or original work

    Kassie Archer and Robert P. Laudone. Pattern avoidance and the fundamental bijection. arXiv:2407.06338v1 (2024). arXiv:2407.06338v1, §6, printed p. 20, first paragraph after Proposition 6.2. The authors ask whether “for n ≥ 10 there are no irreducible permutations τ ∈ Sₙ with θ²(τ) = τ.” The definitions of the fundamental bijection and irreducibility are in §2, pp. 2–3.

## Definitions and assumptions

    The question ranges over all permutations of $[n]$. Include cycles of length one when forming $\theta(\pi)$.
