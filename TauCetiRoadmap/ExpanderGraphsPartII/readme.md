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
- An edge $(u, v)$ is directed from $u$ to $v$.
- The neighbourhood used in this project is the outgoing neighbourhood.
- Regular directed graphs have equal in-degree and out-degree at every vertex.
- All probability statements must specify their underlying finite sample space and probability distribution.
- A self-loop contributes two to the degree of its vertex (two arcs $v \to v$), so that undirected graphs correspond to symmetric regular multidigraphs.

### Formalisation principles

- Reuse existing results from Mathlib, Tau Ceti and LeanExpanderGraph wherever appropriate.
- Avoid duplicating existing definitions and results without a mathematical or architectural reason.
- Supporting lemmas, intermediate definitions and API refinements are left to the implementing agent unless explicitly identified as mathematical milestones.
- The definitions and theorem signatures in Suggested.lean are indicative interfaces, not an exhaustive inventory of the required formalisation.
- Mathematical hypotheses and constants should follow the cited source results. Any generalisation or change of conventions must be justified.
- All developments should compile against the Lean toolchain and dependency revisions pinned by the repository.

## Layer 1: Finite Multidigraph Foundations

The purpose of this layer is to establish the graph-theoretic and linear-algebraic foundations required for the subsequent theory of expansion. The notion of MultiDiGraph in Ref. [4], namely as a non-negative integer valued matrix, does not suffice and neither does that in Ref. [5], namely a collection of arrows. Instead, the random models are defined on finite sample spaces of random data (function tuples M, matchings σ of half-edges), which map by an explicit function to graphs with an explicit finite edge type. A matrix quotients away the edge identities that the counting is done over. Also make sure the wording about [4] and [5] matches what they actually contain. 

### 1.1  Multidigraphs, degree and regularity

Develop a representation of finite directed multigraphs which permits parallel edges. ```Suggested.lean``` gives a suitable structure.

The formalisation should cover:

- Finite vertex and edge sets.
- An edge map assigning an ordered pair of endpoints to each edge.
- Incoming and outgoing edges.
- In-degree and out-degree.
- Regular directed multidigraphs, where every vertex has equal in-degree and out-degree.
- The representation should preserve edge multiplicities. Distinct edges with identical endpoints must remain distinguishable.

### 1.2 Neighbourhoods and cuts

Develop the neighbourhood constructions required for the expansion definitions.

The formalisation should distinguish between:

- The set of distinct outgoing neighbours of a vertex or vertex set.
- Multiset neighbourhoods, where multiplicities are retained.
- Directed edges leaving a vertex subset.
- Directed edges between two specified vertex subsets.
- The distinction between set cardinality and edge multiplicity is important for the subsequent expansion arguments.

### 1.3 Adjacency matrices and random walk matrices

Define the adjacency matrix of a finite multidigraph, with entries counting the number of directed edges between each ordered pair of vertices. This is included for building the basic API of multidigraph.

Develop the relationship between:

- Adjacency matrix row sums and out-degree.
- Adjacency matrix column sums and in-degree.
- Regularity and the corresponding matrix properties.
- Define the random-walk transition matrix by normalising the adjacency matrix by the out-degree.

Establish the fundamental properties of this matrix, particularly for regular directed graphs.

### 1.4 Multidigraphs and simple graphs

Allow simple graph (Mathlib) to be treated as a multidigraph

- A simple graph as a symmetric multidigraph: one arc per dart.
- Adjacency matrices of simple graph and simple graph treated as a multidigraph are the same
- Degree of simple graph and simple graph treated as a multidigraph are the same


## Layer 2: Vertex Expansion Theory

The purpose of this layer is to define vertex expansion and bipartite vertex expansion. The formalisation should support the general parameters, rather than only one particular choice.

- Define vertex expansion, as in Ref [2, Def 4.1], in terms of the growth of outgoing neighbourhoods of sufficiently small vertex subsets.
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

- Each of the $N$ vertices carries $D$ half-edges, so the half-edges form $[N]\times[D]$.
- A perfect matching of the half-edges is a fixed-point-free involution $\sigma$.
- The graph of $\sigma$ has one arc from the vertex of $p$ to the vertex of $\sigma(p)$ for each half-edge $p$. Each undirected edge is therefore a pair of opposite arcs, loops and parallel edges are permitted, and every vertex has in-degree and out-degree exactly $D$.

**Sample space.** The sample space is the finite set of perfect matchings of the $N D$ half-edges, with the uniform distribution. It is nonempty exactly when $ND$ is even, and this is the admissibility condition on $N$. This distribution is uniform over matchings, not over multigraphs: graphs with loops or repeated edges receive different weights.

**Target.** For every integer $D \ge 3$ there is a constant $\alpha > 0$ and $N_0$ such that, for all $N \ge N_0$ with $ND$ even, a uniformly random matching yields a graph that is an $(\alpha N,\ D - 1.01)$ vertex expander with probability at least $1/2$.

Suggested.lean provides `pairingGraph`, `allPairings`, `goodPairings` and the headline signature `random_regular_graphs_expand`, together with sanity lemmas (regularity, symmetry of the adjacency matrix, nonemptiness of the sample space). These fix the model and the statement; the proof strategy is left to the implementing agent.

If a different model is preferred (for example a union of random matchings), a transfer lemma between the models must be proved or the choice justified, since the statement is sensitive to the treatment of loops and parallel edges.

This result is a distinct milestone from the bipartite construction in Section 3.1.

## Scope and ownership

This roadmap owns the targets stated above. Spectral gap for multidigraphs and the relations between vertex, edge and spectral expansion for multidigraphs are left to future roadmaps, with 1.4 as the interface.

- Applications of expander graphs.
- Advanced pseudorandomness and derandomisation theory.

## Exact supplier contracts

### From Tau Ceti

None; [4] and [5] are cited for comparison only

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

