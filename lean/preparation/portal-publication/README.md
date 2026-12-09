# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sobolewski–Ulas Conjecture 5.7 for binary digit Hankel determinants at t = −2

## Original statement

    For each nonnegative integer $u=\sum_{j\ge 0}\varepsilon_j2^j$ with binary digits $\varepsilon_j$, define
    $$
    S(u,t)=\sum_{j\ge 0}\varepsilon_j t^j,\qquad H(n,t)=\det\bigl[S(i+j,t)\bigr]_{0\le i,j<n}.
    $$
    Put $n_k=\lceil 2^{k+2}/3\rceil$ for $k\ge 0$. Prove that for every integer $n\ge 2$,
    $$
    H(n,-2)\ne 0 \quad\Longleftrightarrow\quad \exists k\in\mathbb{Z}_{\ge 0},\ n\in\{n_k-1,n_k,n_k+1\}.
    $$

## Source or original work

    Bartosz Sobolewski and Maciej Ulas, Hankel determinants of weighted binary sums of digits, arXiv:2607.09376v1, §5.1, p. 31, the sentence immediately after Conjecture 5.7.

## Definitions and assumptions

    The binary digits are indexed from the least significant position and are eventually zero. The determinant at $t=-2$ is computed over $\mathbb{Z}$. Its value in $\mathbb{C}$ is the image of that integer.
