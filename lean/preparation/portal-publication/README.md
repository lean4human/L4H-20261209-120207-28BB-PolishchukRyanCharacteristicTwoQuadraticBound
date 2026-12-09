# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Polishchuk–Ryan’s quadratic one-sided subspace bound in characteristic two

## Original statement

    For every division ring $k$ of characteristic two, do there exist arbitrarily large positive integers $r$ for which a finite group $G$ acts linearly on a finite-dimensional $k$-vector space $V$ and has an orbit $\mathcal O=G\cdot A$ of subspaces with the following properties?
    
    1. The orbit contains at least two distinct subspaces. For every ordered pair of distinct members $B,C\in\mathcal O$, one has $d(B,C)=r$.
    2. For every $G$-invariant subspace $W\subseteq V$ such that $d(W,B)\le r$ for all $B\in\mathcal O$, one has $d(B,W)=r^2$ for all $B\in\mathcal O$.

## Source or original work

    Alexander Polishchuk and Jack Ryan, Almost Invariant Elements in Modular Lattices and Subspaces, arXiv:2612.00906v1 (1 December 2026). §1, Summary of main results, item (3), p. 3, first bullet, “the case char k = 2” in the parenthetical on the remaining gaps. §6.1, Theorem 6.1, p. 14, gives the orbit formulation in characteristic different from two. §2.1, p. 4, defines directed distance.

## Definitions and assumptions

    The division ring $k$ may be noncommutative. For subspaces $U,Z\subseteq V$, the directed distance is $d(U,Z)=\dim_k(U/(U\cap Z))=\dim_k U-\dim_k(U\cap Z)$. The linear action is given by a homomorphism $G\to\operatorname{GL}_k(V)$, and $W$ is invariant when $gW=W$ for every $g\in G$. The zero subspace always satisfies the first directed bound. Arbitrarily large radii means that for every integer $R\ge 0$ a witness can be chosen with $r>R$.
