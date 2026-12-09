# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shchukin–van Loock conjecture on tightness of the zero higher-order Einstein–Podolsky–Rosen bound

## Original statement

    Let $\lvert r,s\rangle$ denote the orthonormal occupation basis of two bosonic modes, with $r,s\ge 0$ integers. On finite linear combinations of these vectors, let $\hat a$ be the first mode's annihilation operator and $\hat b^\dagger$ the second mode's creation operator.
    
    Show that for every integer $n\ge 1$, each $\sigma\in\{1,-1\}$ and every real $\varepsilon>0$, there exists a finitely supported state $\psi=\sum_{r,s\ge 0}\psi_{r,s}\lvert r,s\rangle$ with complex coefficients such that
    $$
    \|\psi\|^2=1,\qquad \|(\hat a^n+\sigma(\hat b^\dagger)^n)\psi\|^2<\varepsilon.
    $$
    On this finite domain the squared norm on the left of the second relation equals the expectation of $((\hat a^\dagger)^n+\sigma\hat b^n)(\hat a^n+\sigma(\hat b^\dagger)^n)$ from Eq. (79b). Thus the zero bound is sharp for each order and sign.

## Source or original work

    E. Shchukin and P. van Loock, Higher-order EPR correlations and inseparability conditions for continuous variables, arXiv:1511.08444v1 (26 November 2015). §III.B, “Approach two,” p. 10, final paragraph before §IV, tightness clause of the conjecture. Theorem 5, Eq. (79b), is on p. 9.

## Definitions and assumptions

    The squared norm is $\|\psi\|^2=\sum_{r,s\ge 0}|\psi_{r,s}|^2$. The operator powers act by linear extension of the following basis actions.
    $$
    \hat a^n\lvert r,s\rangle =
    \begin{cases}
    \sqrt{\dfrac{r!}{(r-n)!}}\,\lvert r-n,s\rangle & r\ge n,\\
    0 & r<n,
    \end{cases}
    \qquad
    (\hat b^\dagger)^n\lvert r,s\rangle =
    \sqrt{\dfrac{(s+n)!}{s!}}\,\lvert r,s+n\rangle .
    $$
