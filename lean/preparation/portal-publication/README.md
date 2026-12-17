# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Pach upper bound on unit distances between disjoint convex translates

## Original statement

    Show that $h(n)=O(n^{4/3})$. That is, there are constants $K>0$ and $N\in\mathbb{N}$ such that for every $n\ge N$, every admissible packing has at most $K n^{4/3}$ unit-distance pairs.

## Source or original work

    Paul Erdős and János Pach, Variations on the theme of repeated distances, Combinatorica 10(3), 261–269, 1990. Theorem 1 in Valtr’s 2005 report states the bound with attribution to Erdős and Pach.

## Definitions and assumptions

    For each packing, choose a nonempty compact convex set $C\subseteq\mathbb{R}^2$ and a finite set $X\subseteq\mathbb{R}^2$ with $|X|=n$. The translates $C+x$ for $x\in X$ are pairwise disjoint as sets. The common set $C$ may depend on the packing. Compact convex sets of any dimension are allowed.
    
    The Euclidean distance between two such sets is
    $$\delta(A,B)=\inf\{\|a-b\|_2:a\in A,\ b\in B\}.$$
    Count each unordered pair $\{x,y\}\subseteq X$ with $x\ne y$ and $\delta(C+x,C+y)=1$ once. Let $h(n)$ be the maximum of this count over admissible packings.
