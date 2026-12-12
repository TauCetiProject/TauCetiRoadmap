# Roadmap: Expander Graphs Part II
**Summary.** This roadmap develops the theory of expander graphs, in particular vertex expansion. It uses as a reference the existing Lean repo LeanExpanderGraph [1], which formalises results from the literature on expander graphs, most notably Ref [2]. The ultimate objective is to formalise the result that random regular graphs are good vertex expanders with constant probability.

The roadmap is divided into three layers: 
- *Finite Multidigraph foundations* the definitions and results needed to represent finite directed graphs with parallel edges, and to develop their associated random walks.
- *Vertex expansion theory*  the definition of vertex expansion.
- *Random Regular Graphs are good vertex expanders* the probabilistic and combinatorial arguments establishing that random regular bipartite graphs, and subsequently random regular graphs, are good expanders with constant probability.

The accompanying Suggested.lean file provides selected Lean definitions and headline theorem signatures. It is not intended to prescribe every intermediate definition or supporting lemma needed to complete the roadmap.

## Conventions

### Mathematical conventions

- Graphs are finite directed multigraphs unless explicitly stated otherwise.
- Parallel edges are permitted and must be counted with their multiplicities where appropriate.
- An edge `(u, v)` is directed from `u` to `v`.
- The neighbourhood used in this project is the outgoing neighbourhood.
- Regular directed graphs are such that there exists some `r` such that in-degree = `r` and out-degree = `r` at every vertex.
- All probability statements must specify their underlying finite sample space and probability distribution.
- A self-loop contributes two to the degree of its vertex (two arcs `v \to v`), so that undirected graphs correspond to symmetric regular multidigraphs.

### Formalisation principles

- Reuse existing results from Mathlib, Tau Ceti and LeanExpanderGraph wherever appropriate.
- Avoid duplicating existing definitions and results without a mathematical or architectural reason.
- Supporting lemmas, intermediate definitions and API refinements are left to the implementing agent unless explicitly identified as mathematical milestones.
- The definitions and theorem signatures in Suggested.lean are indicative interfaces, not an exhaustive inventory of the required formalisation.
- Mathematical hypotheses and constants should follow the cited source results. Any generalisation or change of conventions must be justified.
- All developments should compile against the Lean toolchain and dependency revisions pinned by the repository.

## Layer 1: Finite Multidigraph Foundations

The purpose of this layer is to establish the graph-theoretic and linear-algebraic foundations required for the subsequent theory of expansion. The notion of MultiDiGraph in Ref. [4], namely as a non-negative integer valued matrix, does not suffice and neither does that in Ref. [5], namely a collection of arrows. Instead, the random models are defined on finite sample spaces of random data (function tuples M, matchings σ of half-edges), which map by an explicit function to graphs with an explicit finite edge type. A matrix quotients away the edge identities that the counting is done over. A symmetric regular multigraph can be presented as an involutive rotation map, as in ExpanderConstructions [6, Conventions and 1.1]; this suffices for the graphs of Section 3.2 and is used there. It does not cover Section 3.1, where the graph is not symmetric and the right-hand degrees vary, so Layer 1 keeps a directed carrier with an explicit finite edge type, shared by both sections and by the vertex-expansion definitions.

### 1.1  Multidigraphs, degree and regularity

Develop a representation of finite directed multigraphs which permits parallel edges. ```Suggested.lean``` gives a suitable structure.

The formalisation should cover:

- Finite vertex and edge sets.
- An edge map assigning an ordered pair of endpoints to each edge.
- Incoming and outgoing edges.
- In-degree and out-degree.
- Regular directed multidigraphs, where there is some `r` such that every vertex has in-degree = `r` and out-degree = `r`.
- The representation should preserve edge multiplicities. Distinct edges with identical endpoints must remain distinguishable.

### 1.2 Neighbourhoods and cuts

Develop the neighbourhood constructions required for the expansion definitions.

The formalisation should distinguish between:

- The set of distinct outgoing neighbours of a vertex or vertex set.
- Multiset neighbourhoods, where multiplicities are retained.
- Directed edges leaving a vertex subset.
- Directed edges between two specified vertex subsets.

Note that the distinction between set cardinality and edge multiplicity is important for the subsequent expansion arguments.

### 1.3 Adjacency matrices and random walk matrices

Define the adjacency matrix of a finite multidigraph, with entries counting the number of directed edges between each ordered pair of vertices. This is included for building the basic API of multidigraph.

The formalisation should include:

- Adjacency matrix row sum is equal to out-degree of that vertex.
- Adjacency matrix column sum is equal to in-degree of that vertex.
- Regularity is equivalent to constant row and column sums.
- Define the random-walk transition matrix by normalising the adjacency matrix by the out-degree.

Establish the fundamental properties of this matrix, particularly for regular directed graphs.

### 1.4 Multidigraphs and simple graphs

Allow simple graph (Mathlib) to be treated as a multidigraph

- A simple graph as a symmetric multidigraph: one arc per dart.
- Adjacency matrices of simple graph and simple graph treated as a multidigraph are the same
- Degree of simple graph and simple graph treated as a multidigraph are the same


## Layer 2: Vertex Expansion Theory

The purpose of this layer is to define vertex expansion and bipartite vertex expansion. The formalisation should support the general parameters, rather than only one particular choice.

- Define vertex expansion, as in Ref [2, Def 4.1], in terms of the growth of outgoing neighbourhoods of sufficiently small vertex subsets. Note that Ref [2, Def 4.1] has a minor error the orientation is reversed relative to [2].
- Define bipartite vertex expansion as in [3, Def 27]

## Layer 3: Random regular graphs are good expanders

The purpose of this layer is to establish the existence of good expanders through probabilistic constructions.

The principal mathematical reference for random regular bipartite graphs being good expanders is Ref [3, Section 5.1]

The principal mathematical reference for random regular graphs being good expanders is Ref [2, Theorem 4.2]

The probabilistic foundations required for these results form part of this layer. A separate general-purpose probability library is not an objective of this roadmap.

### 3.1 Random regular bipartite graphs are good expanders

The first objective is to establish the bipartite random graph result.

Following Ref [3, Section 5.1], consider a bipartite multigraph with: n vertices in the left part. n vertices in the right part.
Every left vertex having degree r, counted with multiplicity. No restriction that the right vertices have equal degrees.

The objective is to formalise Ref [3, Theorem 31], that at least 2/3 of random regular bipartite graphs are bipartite expanders with (K = n/(e³r⁴), A = r − 2, probability 2/3)

The existing construction in ```Suggested.lean```, using ```Ω```, ```allM```, ```allGraphs``` and ```allGraphsH```, provides a starting point for this development.

In particular, the probability statement should be interpreted with respect to the finite sample space of the construction. If uniformity over the function tuples and uniformity over distinct resulting graphs are used interchangeably, the required correspondence must be justified.

### 3.2 Random regular graphs are good expanders

The second objective is to establish the corresponding result for general random regular graphs, following Ref [2, Theorem 4.2].

**Model.** Random regular graphs are taken in the *pairing (configuration) model*:

- Each of the `N` vertices carries `D` half-edges, so the half-edges form `[N]\times[D]`.
- A perfect matching of the half-edges is a fixed-point-free involution `\sigma`.
- The graph of σ is the multigraph of the rotation map σ in the sense of ExpanderConstructions [6, 1.1], in the fixed-point-free case. The symmetry of its adjacency counts and the constant row sums are taken from [6]. This roadmap adds only: (i) the identification of the adjacency matrix of pairingGraph N D σ with adjCount σ; (ii) in-degree D for an arbitrary permutation σ; (iii) the sample space; (iv) the expansion theorem.


**Sample space.** The sample space is the finite set of perfect matchings of the `N D` half-edges, with the uniform distribution. It is nonempty exactly when `ND` is even, and this is the admissibility condition on `N`. This distribution is uniform over matchings, not over multigraphs: graphs with loops or repeated edges receive different weights. The sample space is nonempty exactly when `N * D` is even, and if so has size `(ND − 1)‼`.

**Target.** For every integer `D \ge 3` there is a constant `\alpha > 0` and `N_0` such that, for all `N \ge N_0` with `ND` even, a uniformly random matching yields a graph that is an `(\alpha N,\ D - 1.01)` vertex expander with probability at least `1/2`.

Source and status. [2, Theorem 4.2] states the result for "a random $D$-regular undirected graph" without fixing a model and without proof; [2] proves only a bipartite variant (Theorem 4.4), and that argument does not transfer to the pairing model, because there a set $S$ spanning a path already has $|N(S)| = (D-1)|S| + 2$ with no unlikely event. So [2] supplies the statement only. No published proof for the pairing model has been located; the route below is supplied by this roadmap. It is elementary (counting and union bounds), and Section 3.1 is not a lemma for it.

Setting. Fix $D \ge 3$ and $N$ with $ND$ even. Let $P = [N] \times [D]$ be the half-edges and $\sigma$ a uniformly random perfect matching of $P$. For $S \subseteq [N]$ with $|S| = s$ let $H = H(S)$ be the $Ds$ half-edges at vertices of $S$. Then $N(S)$ is the set of vertices of $\{\sigma(p) : p \in H\}$. The graph fails to be an $(\alpha N, D - 1.01)$ vertex expander iff some $S$ with $1 \le s \le \alpha N$ has $\Delta(S) := Ds - |N(S)| > 1.01\,s$.

Step 0: exposing the matching

(a) For disjoint pairs $\pi_1, \dots, \pi_m \subseteq P$: $\Pr[\pi_1, \dots, \pi_m \in \sigma] = 1/\big((ND-1)(ND-3)\cdots(ND-2m+1)\big) \le (ND-2m)^{-m}$.

(b) Sequential exposure. Fix an order on $P$. Repeatedly take the first unmatched $p$ and reveal $\sigma(p)$. Given the history, $\sigma(p)$ is uniform over the unmatched elements other than $p$; at step $j$ there are $ND - 2j + 1$ of them. Formally, perfect matchings of $P$ are in bijection with sequences $(c_1, \dots, c_{ND/2})$ with $c_j \in [ND - 2j + 1]$ (pair the first unmatched element with the $c_j$-th remaining one), so conditional probabilities become counting statements.

Step 1: the deficiency identity (deterministic, for a fixed $\sigma$ and $S$)

Call a pair $\{p, \sigma p\}$ internal if both elements lie in $H$ (loops included) and boundary if exactly one does. Let $t$ be the number of internal pairs and $c$ the number of vertices of $S$ incident to an internal pair. There are $Ds - 2t$ boundary pairs. Their other elements lie at vertices outside $S$ (all half-edges of $S$ are in $H$). Let $O$ be the set of these outside vertices and $r = (Ds - 2t) - |O|$ the number of repeats. A vertex of $S$ lies in $N(S)$ iff it is incident to an internal pair, so $N(S) = O \sqcup \{c \text{ vertices of } S\}$ and

$$|N(S)| = Ds - 2t - r + c, \qquad \Delta(S) = (t + r) + (t - c).$$
Step 2: dichotomy

If $\Delta(S) > 1.01\,s$ then (A) $t + r > 1.005\,s$ or (B) $t - c > 0.005\,s$.

Step 3: case (A), few repeats

Expose $\sigma$ on $H$ as in Step 0(b), always taking the first unmatched element of $H$. Call a step bad if its partner lies in $H$, or lies at an outside vertex already hit by an earlier step. Every internal pair is revealed in exactly one step with partner in $H$, and every repeat is a step of the second kind, so the number of bad steps is $b = t + r$. At step $j \le Ds$ the partner is uniform over at least $ND - 2Ds$ elements. At most $Ds$ of these lie in $H$, and at most $(D-1)Ds$ lie at previously hit outside vertices (there are at most $Ds$ of these, each with at most $D-1$ unmatched half-edges). So every step is bad with conditional probability at most

$$q = \frac{Ds}{N - 2s} \le \frac{2Ds}{N} \quad (s \le N/4),$$

whatever the history. Union-bounding over sets of $B$ step indices gives $\Pr[b \ge B] \le \binom{Ds}{B} q^B \le (eD)^B (2Ds/N)^B$ for $B \ge s$. Write $x = s/N$ and $a = 2eD^2$; assume $ax \le 1$. Then, summing over the $\binom{N}{s} \le (e/x)^s$ sets $S$:

$s \le 199$: use $B = s+1$ (valid since $b > 1.005\,s$ forces $b \ge s+1$): the expected number of $S$ in case (A) is at most $(ea)^s \cdot a\,s/N$.
$200 \le s \le \alpha N$: use $B = \lfloor 1.005\,s \rfloor + 1 \ge 1.005\,s$: at most $\big[e\,a^{1.005}\,x^{0.005}\big]^s$.
Step 4: case (B), dense sets

Let $U$ be the set of vertices of $S$ incident to an internal pair, $u = |U| = c \ge 1$. The internal pairs of $S$ are exactly the pairs of $\sigma$ with both elements at vertices of $U$, so $U$ spans $t$ pairs, with $t - u > 0.005\,s \ge 0.005\,u$; hence $t \ge m_u := u + \lfloor 0.005\,u \rfloor + 1$. For a fixed $U$ with $u \le N/4$ (if $m_u > Du/2$ the probability is $0$): the number of choices of $m = m_u$ disjoint pairs among the $Du$ half-edges of $U$ is at most $\binom{Du}{2}^m / m!$, each is in $\sigma$ with probability at most $(ND - 2m)^{-m}$ by Step 0(a), $m! \ge (m/e)^m$, $m \ge u$ and $ND - 2m \ge D(N - u) \ge 3DN/4$. Hence

$$\Pr[U \text{ spans} \ge m] \le \Big(\frac{eDu}{N}\Big)^m.$$

Summing over the $\binom{N}{u} \le (eN/u)^u$ sets $U$ (with $x = u/N$, $eDx \le 1$):

$u \le 199$: at most $(e^2 D)^u \cdot eD\,u/N$.
$u \ge 200$: at most $\big[e^2 D\,(eD)^{0.005}\,x^{0.005}\big]^u$.
Step 5: constants and summation

Let $C = 2e^2D^2\,(2eD^2)^{0.005}$ (it dominates both brackets above) and

$$\alpha = \min\{\,1/(2eD^2),\ 1/4,\ (2C)^{-200}\,\}, \qquad \rho = C\alpha^{0.005} \le 1/2.$$

This gives $ax \le 1$, $eDx \le 1$ and $s, u \le N/4$ throughout. For $s \ge 200$ we have $0.005\,s \ge 1$ and $x \le \alpha$, so $x^{0.005 s} \le x\,\alpha^{0.005 s - 1}$ and therefore $[Cx^{0.005}]^s \le \frac{s}{\alpha N}\rho^s$; moreover $\sum_{s \ge 1} s\rho^s = \rho/(1-\rho)^2 \le 2$. Adding Steps 3 and 4:

$$\Pr[\text{not an } (\alpha N, D - 1.01) \text{ vertex expander}] \le \frac{K_1 + K_2 + 4/\alpha}{N}, \quad K_1 = 2\cdot 10^4\, a\,(ea)^{199}, \ K_2 = 2\cdot 10^4\, eD\,(e^2D)^{199}.$$

Take $N_0 = \lceil 2(K_1 + K_2 + 4/\alpha) \rceil$. For $N \ge N_0$ with $ND$ even the failure probability is at most $1/2$, which is the target. (The constants are crude; only existence of $\alpha$ and $N_0$ depending on $D$ is claimed.)

Milestones for the implementer
M0. Counting lemma for matchings (Step 0(a)) and the exposure encoding, or a direct inductive counting proof of the conditional bound in Step 3.
M1. The deficiency identity (Step 1) for a fixed $\sigma$ and $S$.
M2. The bad-step bound (Step 3).
M3. The dense-set bound (Step 4).
M4. The real-analysis summation (Step 5).
M5. Assembly into random_regular_graphs_expand.

Suggested.lean provides `pairingGraph`, `allPairings`, `goodPairings` and the headline signature `random_regular_graphs_expand`, together with sanity lemmas (regularity, symmetry of the adjacency matrix, nonemptiness of the sample space). These fix the model and the statement; the proof strategy is left to the implementing agent.

If a different model is preferred (for example a union of random matchings), a transfer lemma between the models must be proved or the choice justified, since the statement is sensitive to the treatment of loops and parallel edges.

This result is a distinct milestone from the bipartite construction in Section 3.1.

## Scope and ownership

This roadmap owns the targets stated above. Spectral gap for multidigraphs and the relations between vertex, edge and spectral expansion for multidigraphs are left to future roadmaps, with 1.4 as the interface.

Also left to future roadmaps:

- Applications of expander graphs.
- Advanced pseudorandomness and derandomisation theory.

## Exact supplier contracts

### From Tau Ceti

- TauCeti.Combinatorics.Enumerative.PerfectMatching 
- TauCeti.IsPerfectMatching
- From ExpanderConstructions [6, Conventions and 1.1]: the involutive rotation map, adjCount, and symmetry and constant row sums of adjCount R for involutive R. Used in Section 3.2. 

[4] and [5] are cited for comparison only

### From Mathlib

The development should make use of existing Mathlib facilities wherever possible.

The principal areas of Mathlib likely to be relevant are:

- Finite combinatorics: Finset, Fintype, finite functions, powersets and cardinality.
- Linear algebra: matrices, finite-dimensional vector spaces, inner products and operator norms.
- Real analysis: norms, inequalities, suprema, convergence and real-valued bounds.
- Graph theory: existing finite graph and multigraph-related constructions where applicable.
- Probability: finite probability distributions, independence, expectations and probability inequalities.
- Enumerative combinatorics: binomial coefficients, finite sums, products and counting arguments.

These are indicative dependency areas, not a requirement to introduce new abstractions or imports. Contributors should first identify and reuse existing Mathlib results.

The repository's pinned Mathlib revision is authoritative. Any proposed dependency or API should be checked against that revision.

## References
[1] https://github.com/sjh227/LeanExpanderGraph 

[2] https://people.seas.harvard.edu/%7Esalil/cs225/spring09/lecnotes/Chap4.pdf

[3] https://github.com/sjh227/LeanExpanderGraph/blob/main/Formalising_Expander_Graphs.pdf 

[4] https://github.com/TauCetiProject/TauCetiRoadmap/tree/main/TauCetiRoadmap/ExpanderGraphs

[5] https://github.com/TauCetiProject/TauCetiRoadmap/tree/main/TauCetiRoadmap/DirectedMatrixTreeAndBEST

[6] https://github.com/TauCetiProject/TauCetiRoadmap/tree/main/TauCetiRoadmap/ExpanderConstructions 

