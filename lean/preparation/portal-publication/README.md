# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do three group invariants determine the number of good involutions? (Ta, Problem 11.6)

## Original statement

    For any two finite nonabelian groups $G$ and $K$ satisfying $|G|=|K|$, $|Z(G)|=|Z(K)|$, and $k(G)=k(K)$, must $|\operatorname{Good}(\operatorname{Conj}G)|=|\operatorname{Good}(\operatorname{Conj}K)|$? If so, is there an exact formula for this count in terms of $|G|$, $|Z(G)|$, and $k(G)$?

## Source or original work

    Lực Ta, Good involutions of conjugation subquandles, arXiv:2505.08090v5 (4 August 2025), DOI 10.48550/arXiv.2505.08090. §11, Problem 11.6, p. 27. See also Example 2.6 (p. 5), Definition 3.8 (p. 7), and Appendix B (p. 30).

## Definitions and assumptions

    Here $Z(G)$ is the center and $k(G)$ is the number of conjugacy classes of $G$. The conjugation quandle $\operatorname{Conj}G$ has underlying set $G$ and conjugation maps $s_x(y)=xyx^{-1}$. Its set $\operatorname{Good}(\operatorname{Conj}G)$ consists of all functions $\rho:G\to G$ satisfying $\rho^2=\operatorname{id}_G$, $\rho\circ s_x=s_x\circ\rho$, and $s_{\rho(x)}=s_x^{-1}$ for every $x\in G$. The count distinguishes individual functions. The definitions for $K$ are the same.
