# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Caro–Graswald Conjecture 4.19 on the maximal index for the arithmetic and geometric mean matrices

## Original statement

    For every positive integer $d$, is $2d-5$ the greatest integer $m$ in $[0,d^2]$ for which
    $$
    A_m(p)+G_m(p)\le d
    $$
    holds for every probability vector $p$ in dimension $d$?

## Source or original work

    Matthias C. Caro and Benedikt R. Graswald, Necessary Criteria for Markovian Divisibility of Linear Maps, arXiv:2009.06666v3 (30 October 2022). Journal reference J. Math. Phys. 62, 042203 (2021), DOI 10.1063/5.0031760. arXiv:2009.06666v3, §4.2.2, Conjecture 4.19, printed and PDF p. 18. Remark 4.18 on the same page gives the Ky Fan reduction.

## Definitions and assumptions

    Let $d$ be a positive integer. For each $p=(p_1,\ldots,p_d)\in\mathbb{R}_{\ge0}^d$ with $\sum_{i=1}^d p_i=1$, form the two matrices
    $$
    a_{ij}=\frac{p_i+p_j}{2},\qquad g_{ij}=\sqrt{p_ip_j}\qquad (1\le i,j\le d).
    $$
    Let $a_k^\downarrow$ and $g_k^\downarrow$ be the $k$-th largest entries after sorting the two matrices independently. Count every ordered position $(i,j)$, including diagonal positions and repeated values. For each integer $0\le m\le d^2$, put
    $$
    A_m(p)=\sum_{k=1}^{m}a_k^\downarrow,\qquad G_m(p)=\sum_{k=1}^{m}g_k^\downarrow,
    $$
    with empty sums at $m=0$.
