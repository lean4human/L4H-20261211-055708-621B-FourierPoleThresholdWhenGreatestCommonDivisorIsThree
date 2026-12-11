# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bera–Sarbicki–Chruściński’s conjecture on the Fourier pole threshold when the greatest common divisor is three

## Original statement

    For every pair of natural numbers $n,k$ with $1\le k<n$ and $\gcd(n,k)=3$, let $v_1,v_2\in\mathbb C^n$ have coordinates
    $$
    (v_r)_j=\frac{\exp(2\pi\mathrm{i}rj/3)}{\sqrt n}
    \qquad (r\in\{1,2\},\ 0\le j<n).
    $$
    For every $\alpha,\beta\in\mathbb C$ with $|\alpha|^2+|\beta|^2=1$ and $\alpha=0$ or $\beta=0$, put $v=\alpha v_1+\beta v_2$. Is $n-k$ the greatest nonnegative real $\lambda$ for which $\tau_{n,k}-\lambda H_v$ is positive?

## Source or original work

    Anindita Bera, Gniewomir Sarbicki and Dariusz Chruściński, arXiv preprint 2309.09621, version one, September 18, 2023. The pole assertion is Equation Twelve of Conjecture Two on page three. It is repeated as Equation Thirty-Five of Conjecture Three on page seven.

## Definitions and assumptions

    On $M_n(\mathbb C)$, let $\varepsilon$ be the projection onto the diagonal and let $S$ be the cyclic shift $Se_j=e_{j+1\bmod n}$ of the standard basis. With $*$ denoting conjugate transpose, define
    $$
    \tau_{n,k}(X)=(n-k)\varepsilon(X)+\sum_{t=1}^{k}\varepsilon\bigl(S^t X(S^t)^*\bigr)-X,
    \qquad
    H_v(X)=(vv^*)\circ X,
    $$
    where $\circ$ denotes the entrywise Hadamard product. A map is positive if it sends every positive semidefinite matrix to a positive semidefinite matrix. The conjectured value $n-k$ must itself make the map positive and bound every other nonnegative parameter that makes the map positive.
