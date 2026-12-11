# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rosenzweig–Stanfill conjecture on the parity of the second residue term

## Original statement

    Let $T_m(\alpha)$ be the second term inside the brackets of the residue formula in Equation One dot Thirteen, defined below. Prove that for every nonnegative integer $m$ and every real angle $0<\alpha<\pi$,
    
    $$
    T_m(\alpha)=0\quad\text{if m is odd},\qquad T_m(\alpha)\ne 0\quad\text{if m is even}.
    $$

## Source or original work

    Bart Rosenzweig and Jonathan Stanfill, On the fundamental solutions of two nonlocal parabolic equations related to logarithmic Laplacians, preprint of 2 June 2026. Open Problem One dot Six, part two, on printed page four.

## Definitions and assumptions

    With the factor one half from the second line, the term inside the brackets is
    
    $$
    T_m(\alpha)=\frac12\sum_{\ell=0}^{m}(-1)^\ell\ell!\,p_{m-\ell,S_2}(-m)
      \sum_{k=0}^{\lfloor\ell/2\rfloor}\frac{(1/2)_k^2}{(k!)^2}\,b_{\ell-2k,k}(\alpha).
    $$
    
    Here $(a)_k=\prod_{v=0}^{k-1}(a+v)$ is the rising factorial. The common prefactor in the residue formula is nonzero and can be omitted for both conclusions.
    
    Write $B_k$ for the Bernoulli numbers with $B_1=-1/2$. Definition One dot One gives
    
    $$
    p_{n,S_2}(t)=\sum_{k=0}^{n}\frac{(-1)^k}{k!}\,
      \widehat B_{n,k}(s_1,\ldots,s_{n-k+1})\,t^k,\qquad s_k=-\frac{B_k}{k}\quad(k\ge 1).
    $$
    
    For $0\le k\le n$, the partial ordinary Bell polynomial in Equations One dot Twenty and One dot Twenty-One is given by
    
    $$
    \widehat B_{n,k}(z_1,\ldots,z_{n-k+1})
      =\sum_{\substack{j_1,\ldots,j_{n-k+1}\ge 0\\\sum_{u=1}^{n-k+1}j_u=k\\
       \sum_{u=1}^{n-k+1}u j_u=n}}
       \frac{k!}{\prod_{u=1}^{n-k+1}j_u!}\prod_{u=1}^{n-k+1}z_u^{j_u}.
    $$
    
    The summation indices $j_u$ are integers. Empty products are one and empty sums are zero.
    
    For nonnegative integers $i,j,k$, Equation One dot Fourteen gives the convolution
    
    $$
    b_{i,k}(\alpha)=\sum_{j=0}^{\lfloor i/2\rfloor} d_{k+j,k}(\alpha)c_{i-2j}(\alpha),\qquad
      d_{j,0}(\alpha)=\delta_{j,0}.
    $$
    
    Here $\delta_{j,0}$ is the Kronecker delta. For $j\ge k\ge 1$, the finite difference formula is
    
    $$
    d_{j,k}(\alpha)=\frac{1}{(2j)!}
      \sum_{\ell=k}^{j}\binom{\ell-1}{k-1}
          \frac{(-1)^{\ell-k}}{4^\ell\sin^{2\ell}\alpha}
      \sum_{v=0}^{2\ell}(-1)^v\binom{2\ell}{v}(\ell-v)^{2j}.
    $$
    
    For $j\ge 0$ and $\ell\ge 1$, use the equivalent formula for the angular coefficients from Remark Two dot Twelve
    
    $$
    r_\ell(\alpha)=\frac{(-1)^\ell(2^\ell-2\cos(2\alpha))}{\ell!},\qquad
    c_j(\alpha)=\frac{1}{2\sin\alpha}\sum_{n=0}^{j}
       \frac{(-1)^n(2n)!}{16^n(n!)^2\sin^{2n}\alpha}
       \widehat B_{j,n}(r_1(\alpha),\ldots,r_{j-n+1}(\alpha)).
    $$
    
    These are the coefficients of $s^j$ in the expansion at zero from Lemma Two dot Eleven,
    
    $$
    Q_\alpha(s)=\bigl(1-2e^{-s}\cos(2\alpha)+e^{-2s}\bigr)^{-1/2}.
    $$
    
    This formula for $c_j$ applies throughout the open interval, including $\alpha=\pi/2$.
