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

    Alexander Polishchuk and Jack Ryan, Almost Invariant Elements in Modular Lattices and Subspaces, arXiv:2612.00906v1 (1 December 2026). The first bullet under item three of the main results summary on page three leaves characteristic two open in the discussion of the asymptotically optimal one-sided bound. Here the asymptotic question is formulated using exact orbit witnesses at arbitrarily large radii. Theorem 6.1 on page fourteen gives the model for division rings of characteristic different from two. Section 2.1 on page four defines directed distance.

## Definitions and assumptions

    The division ring $k$ may be noncommutative. For subspaces $U,Z\subseteq V$, the directed distance is $d(U,Z)=\dim_k(U/(U\cap Z))=\dim_k U-\dim_k(U\cap Z)$. The linear action is given by a homomorphism $G\to\operatorname{GL}_k(V)$, and $W$ is invariant when $gW=W$ for every $g\in G$. The zero subspace always satisfies the first directed bound. Arbitrarily large radii means that for every integer $R\ge 0$ a witness can be chosen with $r>R$.

## Source attribution

Authors: Alexander Polishchuk, Jack Ryan

Location: In arXiv:2612.00906v1, see the first bullet under item three of the main results summary in section one on page three. The parenthetical leaves characteristic two open in the asymptotic one-sided bound. Theorem 6.1 on page fourteen gives the orbit model in other characteristics, and section 2.1 on page four defines directed distance. Printed and PDF page numbers coincide.

David Kazhdan and Alexander Polishchuk suggested a possible linear improvement for the one-sided bound, as recalled in section one on page two. Alexander Polishchuk and Jack Ryan identify the characteristic-two gap on page three, and their Theorem 6.1 gives the exact quadratic obstruction in other characteristics. The author contribution statement on page four credits Jack Ryan with the lower bounds in section six and the paper’s Lean formalizations. The later Trureturing proof adapts the authors’ companion formalization to the action on projective points. Its exact orbit theorem applies over every division ring of characteristic two for every odd prime-power radius. Positive powers of three give arbitrarily large witness radii. The Lean file acknowledges Zarhin’s and Mortimer’s work on the permutation module.

Previous manuscript commit: `354192bfff3aeeaf616122769079d3e9be9d2751`

## 中文题面

对每个特征为二的除环 $k$，是否存在任意大的正整数 $r$，使得某个有限群 $G$ 线性作用在有限维 $k$-向量空间 $V$ 上，并有一条满足以下条件的子空间轨道 $\mathcal O=G\cdot A$？

1. 轨道至少包含两个不同的子空间。对轨道中任意两个不同成员组成的有序对 $B,C$，有 $d(B,C)=r$。
2. 对任意 $G$-不变子空间 $W\subseteq V$，若对所有 $B\in\mathcal O$ 都有 $d(W,B)\le r$，则对所有 $B\in\mathcal O$ 都有 $d(B,W)=r^2$。

## 中文来源说明

Alexander Polishchuk 与 Jack Ryan，《Almost Invariant Elements in Modular Lattices and Subspaces》，arXiv:2612.00906v1（2026 年 12 月 1 日）。论文第 3 页主要结果综述第 3 项第一条在讨论渐近最优的单侧界时指出，特征二的情形仍然未决。本站题面将其表述为在任意大的半径上构造满足精确距离条件的轨道。第 14 页定理 6.1 给出特征异于二时的轨道命题。第 4 页第 2.1 节定义有向距离。

## Mathematical value

An exact quadratic reverse distance at arbitrarily large radii rules out a uniform affine-linear reverse bound over every division ring of characteristic two, even for finite-group orbits. The forward distance from the invariant subspace to every orbit member is required to stay within the orbit radius.

## 中文价值说明

在任意大的半径上迫使反向距离恰为半径的平方，说明在每个特征二除环上，即使只考虑有限群轨道，也不存在统一的仿射线性反向距离上界。这里要求从不变子空间到每个轨道成员的正向距离至多为轨道半径。
