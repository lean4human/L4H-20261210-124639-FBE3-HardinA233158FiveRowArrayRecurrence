# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s OEIS A233158 recurrence for five-row three-state arrays

## Original statement

    For every positive integer $n$, let $a(n)$ count all labelled $5\times n$ arrays $x=(x_{i,j})$ with entries in $\{0,1,2\}$ satisfying both conditions
    $$
    \begin{aligned}
    x_{i,j}+x_{i,j+1}&\ne 2 &&(1\le i\le 5,\ 1\le j<n),\\
    x_{i,j+1}+x_{i+1,j}&\ne 2 &&(1\le i<5,\ 1\le j<n).
    \end{aligned}
    $$
    Prove that the following empirical recurrence recorded in OEIS A233158 holds for every integer $m>11$.
    
    $$
    \begin{aligned}
    a(m)={}&16a(m-1)-64a(m-2)+76a(m-3)+17a(m-4)\\
    &-84a(m-5)+48a(m-6)-8a(m-7).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, OEIS A233158, entry dated 5 December 2013. NAME, OFFSET (1,1), COMMENTS (row 5 of A233155), and FORMULA (the single recurrence labelled “Empirical”, for n>11).

## Definitions and assumptions

    Rows and columns are ordered, and distinct labelled arrays are counted separately. Only horizontal neighbours and antidiagonal neighbours are constrained, with no wraparound. The entry sums and the signed recurrence are ordinary integer arithmetic. OEIS A233158 starts at width $1$ ($a(1)=243$). The Lean target shifts the recurrence index to $m=n+12$ for $n\in\mathbb N$.
