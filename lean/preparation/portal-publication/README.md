# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Hansen–Vukičević conjecture for subgroup generating bipartite graphs (Das–Erfanian–Nath, Problem 3.10)

## Original statement

    Does the subgroup generating bipartite graph \(\mathcal{B}(G)\) of every finite group \(G\) satisfy the Hansen–Vukičević inequality?
    
    \[\frac{M_1(\mathcal{B}(G))}{|V(\mathcal{B}(G))|}\le \frac{M_2(\mathcal{B}(G))}{|E(\mathcal{B}(G))|}.\]
    
    Problem 3.10 asks whether a finite group with a counterexample graph exists. The Lean target states the inequality for every finite group.

## Source or original work

    Shrabani Das, Ahmad Erfanian, and Rajat Kanti Nath, Zagreb indices of subgroup generating bipartite graph, arXiv:2501.06124v1 (10 January 2025). DOI 10.48550/arXiv.2501.06124. §3, Problem 3.10, printed p. 13.

## Definitions and assumptions

    Let \(L(G)\) be the set of all subgroups of the finite group \(G\). The vertex set of \(\mathcal{B}(G)\) is the disjoint union \((G\times G)\sqcup L(G)\). The pair \((a,b)\) is adjacent precisely to the subgroup \(\langle a,b\rangle\). Pairs are ordered and may have equal entries. All subgroups are included, including isolated vertices. The group \(G\) may be trivial.
    
    For a finite simple graph \(X\), let \(d_X(v)\) denote the degree of \(v\). The two Zagreb indices count each vertex and each unordered edge once, respectively.
    
    \[M_1(X)=\sum_{v\in V(X)} d_X(v)^2,\qquad M_2(X)=\sum_{\{u,v\}\in E(X)} d_X(u)d_X(v).\]
    
    For \(\mathcal{B}(G)\) the denominators are \(|G|^2+|L(G)|\) and \(|G|^2\), both positive.
