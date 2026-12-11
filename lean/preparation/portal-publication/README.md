# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alofi and Dukes’s conjecture on unimodality of the complete bipartite lacking polynomial

## Original statement

    For every pair of integers $m,n\ge 2$, let $D=\deg L_{m,n}$ and write $L_{m,n}(x)=\sum_{k=0}^{D} a_kx^k$. Prove that the coefficient sequence is unimodal. More precisely, there is an integer $p$ with $0\le p\le D$ such that
    
    $$
    a_k\le a_{k+1}\quad(0\le k<p),
    \qquad
    a_k\ge a_{k+1}\quad(p\le k<D).
    $$
    
    Both inequalities are weak, and the peak may be at either endpoint.

## Source or original work

    Amal Alofi and Mark Dukes pose this in part two of Conjecture 13 on page 9 of their 2024 preprint A note on the lacking polynomial of the complete bipartite graph. They prove log-concavity in Theorem 12 when either part has size two. They credit Chan, Marckert, and Selig for the orientation criterion and the lacking polynomial.

## Definitions and assumptions

    Take disjoint labeled parts $A,B$ of the complete bipartite graph $K_{m,n}$ with $|A|=m$ and $|B|=n$. Fix a sink $s\in A$. Write $d(v)$ for the degree of a vertex. A stable configuration $c$ assigns each non-sink vertex $v$ an integer with $0\le c(v)<d(v)$. It is stochastically recurrent if there is an orientation $O$ of all edges, including the edges at the sink, with $\operatorname{in}_O(v)\ge d(v)-c(v)$ for every $v\ne s$. Here $\operatorname{in}_O(v)$ counts edges directed into $v$.
    
    For each recurrent configuration put $\ell(c)=\sum_{v\ne s}(d(v)-c(v)-1)$. The lacking polynomial $L_{m,n}(x)=\sum_{c\in\operatorname{Sto}(K_{m,n})}x^{\ell(c)}$ counts each recurrent configuration once, regardless of how many orientations witness recurrence.
