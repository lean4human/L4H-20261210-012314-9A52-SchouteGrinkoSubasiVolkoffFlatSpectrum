# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schoute–Grinko–Subaşı–Volkoff Conjecture 4.6 on flat-spectrum probe probabilities

## Original statement

    For each positive integer $n$, consider the qubit probe $\Phi_n$ for $n$ parallel reflections. Let $j_k=n/2-k$ for $k=0,\ldots,\lfloor n/2\rfloor$. Conjecture 4.6 asserts that there exist probabilities $q_k$ for these spin sectors such that, for every $J\in\{n\bmod 2,n\bmod 2+2,\ldots,n\}$,
    $$
    \frac{2J+1}{\binom{n+2}{2}}
    =\sum_{0\le k\le\lfloor n/2\rfloor,\;J\le 2j_k}
    \frac{q_k}{2j_k+1}\left|\sum_{m=-j_k}^{j_k} C^{J0}_{j_k m,\,j_k(-m)}\right|^2.
    $$
    The magnetic index $m$ runs in unit steps and $C^{J0}_{j_k m,\,j_k(-m)}$ is the real Clebsch–Gordan coefficient coupling the two spin-$j_k$ states to total spin $J$ and magnetic index $0$. Equation (181) makes this system equivalent to $\lVert |v_J\rangle\rVert^2=1/\binom{n+2}{2}$ for every such $J$.

## Source or original work

    Eddie Schoute, Dmitry Grinko, Yiğit Subaşı and Tyler Volkoff, Quantum Programmable Reflections, arXiv:2411.03648v2 (17 June 2026). §4.2.1, Conjecture 4.6 and equations (181)–(183), printed p. 36.

## Definitions and assumptions

    The coefficients use the Condon–Shortley convention. For each $n$, the same real weights $q_k\ge 0$ with $\sum_{k=0}^{\lfloor n/2\rfloor} q_k=1$ must satisfy all of the equations.
