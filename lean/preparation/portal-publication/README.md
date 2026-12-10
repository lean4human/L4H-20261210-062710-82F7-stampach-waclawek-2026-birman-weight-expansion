# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Štampach–Waclawek Conjecture 5.6(iii) on the alternative Birman weight

## Original statement

    For a positive integer $\ell$ and a real number $p>1$, define the sequence $\widetilde{g}$ on the integers by
    $$
    \widetilde{g}_n=
    \begin{cases}
    n^{1-1/p}\displaystyle\prod_{j=1}^{\ell-1}(n-j), & n\ge 0,\\
    0, & n<0.
    \end{cases}
    $$
    
    For a sequence $u$, let $(\nabla u)_n=u_n-u_{n-1}$ and $(\operatorname{div}u)_n=u_{n+1}-u_n$. These operators are iterated by composition. For real $v$ and $a>0$, let $v^{\langle a\rangle}=v|v|^{a-1}$ when $v\ne0$ and $0^{\langle a\rangle}=0$. For integers $n\ge\ell$ put
    $$
    \widetilde{\rho}^{(\ell,p)}_n=
    \frac{(-1)^\ell\bigl[\operatorname{div}^{\ell}
    (m\mapsto ((\nabla^{\ell}\widetilde{g})_m)^{\langle p-1\rangle})\bigr]_n}
    {(\widetilde{g}_n)^{p-1}}.
    $$
    
    The conjecture asserts that for every such $\ell$ and $p$ there is a single sequence of real coefficients $(c_k)_{k\ge 0}$ with $c_k\ge0$ for all $k$ and $c_0=((1-1/p)_\ell)^p$ such that the series on the right converges and the following equality holds.
    $$
    n^{\ell p}\widetilde{\rho}^{(\ell,p)}_n=\sum_{k=0}^{\infty}\frac{c_k}{n^k}
    \qquad\text{for every }n\ge\ell.
    $$
    
    Here $(a)_\ell=\prod_{j=0}^{\ell-1}(a+j)$ is the rising factorial.

## Source or original work

    František Štampach and Jakub Waclawek, Optimal discrete p-Hardy–Rellich–Birman inequalities, arXiv:2605.25238v1 (2026). Conjecture 5.6(iii), printed and PDF p. 28. The alternative weight is defined by (2.16)–(2.17), p. 9. The series normalization is in (2.15), p. 8.

## Definitions and assumptions

    The order $\ell$ is a positive integer, $p$ is real with $p>1$, and the series is evaluated at integer indices $n\ge\ell$. The product defining $\widetilde{g}$ is $1$ when $\ell=1$.
