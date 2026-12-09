# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Siudzińska’s three volume-ratio conjectures for generalized Pauli eigenvalue regions

## Original statement

    For each integer $d\ge 2$, write $x=(x_1,\ldots,x_{d+1})\in\mathbb R^{d+1}$ and $s(x)=\sum_{i=1}^{d+1}x_i$. Define
    $$
    \begin{aligned}
    P_d &= \left\{x:\forall i,\ -\frac{1}{d-1}\le x_i\le 1\right\},\\
    C_d &= \left\{x:-\frac{1}{d-1}\le s(x),\quad \forall j,\ s(x)\le 1+dx_j\right\},\\
    G_d &= C_d\cap\{x:\forall i,\ x_i\ge 0\},\\
    E_d &= G_d\cap\{x:s(x)\le 1\}.
    \end{aligned}
    $$
    These are the box of necessary positivity conditions, the completely positive region, its nonnegative-eigenvalue part, and the entanglement-breaking region within that part in the paper's $N=d+1$ coordinate model, where $N$ is the number of mutually unbiased bases.
    
    For a region $A$ let $V_d(A)=(\sqrt{d-1}/d)^{d+1}\operatorname{Leb}_{d+1}(A)$, with $\operatorname{Leb}_{d+1}$ the ordinary Lebesgue measure. Write $V_P(d)=V_d(P_d)$, $V_{CP}(d)=V_d(C_d)$, $V_G(d)=V_d(G_d)$, and $V_{EB}(d)=V_d(E_d)$. Prove that all three identities hold for every integer $d\ge 2$.
    $$
    \frac{V_{CP}(d)}{V_P(d)}=\frac{d}{(d+1)!},\qquad
    \frac{V_G(d)}{V_{CP}(d)}=\frac{d^2-1}{d^2}\left(\frac{d-1}{d}\right)^d,\qquad
    \frac{V_{EB}(d)}{V_G(d)}=\frac{1}{d+1}.
    $$

## Source or original work

    Katarzyna Siudzińska, Geometry of generalized Pauli channels, Phys. Rev. A 101, 062323 (2020), DOI 10.1103/PhysRevA.101.062323. arXiv:2002.04657v2 (15 April 2020). arXiv:2002.04657v2, §4.2, printed and PDF pp. 3–4, Eqs. (23), (27), and (29). The regions and weight are specified by §3 Eq. (14), §4.1 Eqs. (20) and (22), §4.2 Eqs. (26) and (28), and Appendix A Eq. (A1).

## Definitions and assumptions

    Take $d\in\mathbb N$ with $d\ge 2$. The four volumes use the same Hilbert–Schmidt density in the $d+1$ real eigenvalue coordinates, and $V_P(d)$ is the upper-bound normalization volume from the necessary positivity inequalities.
