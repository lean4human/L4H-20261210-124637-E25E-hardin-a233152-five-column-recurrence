# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin's five-column recurrence for OEIS A233152

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 5$ arrays with entries in $\{0,1,2\}$ in which no horizontal or antidiagonal neighboring pair has values that sum to $2$.
    
    Does the empirical recurrence in OEIS A233152 hold for every integer $n\ge 3$?
    $$
    a(n)=15a(n-1)-18a(n-2).
    $$

## Source or original work

    R. H. Hardin, OEIS A233152, The On-Line Encyclopedia of Integer Sequences. Entry dated 5 December 2013. The first line of FORMULA labels the recurrence empirical. NAME gives the array constraint and OFFSET starts at 1. [OEIS A233152](https://oeis.org/A233152#:~:text=Empirical%3A%20a%28n%29%20%3D%2015%2Aa%28n%2D1%29%20%2D%2018%2Aa%28n%2D2%29.)

## Definitions and assumptions

    Rows run from $1$ through $n$ and columns from $1$ through $5$. The constrained pairs are $(i,j),(i,j+1)$ for $1\le i\le n$ and $1\le j<5$, and $(i,j+1),(i+1,j)$ for $1\le i<n$ and $1\le j<5$. All arrays are counted with their given positions and labels, without symmetry identifications. The recurrence is an equality in $\mathbb{Z}$. The first two counts listed in the entry are $a(1)=48$ and $a(2)=648$.
