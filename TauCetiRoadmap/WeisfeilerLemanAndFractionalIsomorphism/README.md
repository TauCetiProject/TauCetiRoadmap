# Roadmap: Weisfeiler–Leman equivalence and fractional isomorphism

**Summary.** Colour refinement (the one-dimensional Weisfeiler–Leman method) colours the
vertices of a finite simple graph round by round, a vertex's new colour recording the multiset
of its neighbours' colours. Finite graphs `G` on `V` and `H` on `W` are *fractionally
isomorphic* when a nonnegative real `V × W` matrix `X` with all row and column sums `1`
satisfies `A_G X = X A_H`, a linear relaxation of a bijection `V ≃ W` carrying one graph onto
the other. This roadmap proves that the combinatorial, linear-algebraic and homomorphism-counting
descriptions of the graphs colour refinement cannot tell apart are the same, and which graphs it
identifies:

- **Tinhofer, Ramana–Scheinerman–Ullman.** For finite graphs `G` and `H`, fractional isomorphism,
  the existence of a common equitable colouring (equal class sizes and equal neighbour counts
  between colour classes), and colour refinement not distinguishing `G` from `H` are equivalent.
  Fractionally isomorphic graphs have the same main eigenvalues and, on nonempty vertex sets, the
  same largest adjacency eigenvalue.
- **Homomorphism counts.** Finite graphs `G` and `H` are fractionally isomorphic exactly when every
  finite tree has as many homomorphisms into `G` as into `H` (Dell–Grohe–Rattan), and equal
  homomorphism counts from all paths mean exactly that `A_G X = X A_H` has a real solution with unit
  row and column sums. Two finite graphs are isomorphic exactly when they receive equally many
  homomorphisms from every graph with at most as many vertices as the larger of the two (Lovász).
- **Identification.** A graph whose vertices colour refinement eventually separates, and every
  forest, is isomorphic to each graph fractionally isomorphic to it (Arvind–Köbler–Rattan–
  Verbitsky).

Layer 1 defines fractional isomorphism, common equitable colourings and the round-by-round
refinement relation, and proves their equivalence and the spectral consequences, using the
main eigenvalues of the roadmap GraphSpectra and the largest eigenvalue of SpectralGraphBounds.
Layer 2 counts homomorphisms, with Mathlib's `Nat.card` of graph homomorphisms and Tau Ceti's
counting lemmas. Layer 3 treats graphs that colour refinement identifies. The logical side of
the theory (counting logics, pebble games, the higher-dimensional algorithm and the
Cai–Fürer–Immerman construction) is not treated here; Scope says where it is formalized.

## Conventions

- **Graphs.** `G : SimpleGraph V` and `H : SimpleGraph W` are Mathlib simple graphs on finite
  types `V`, `W` with decidable adjacency; `A_G = G.adjMatrix ℝ`. Every target allows two
  vertex types; 1.3 and 1.4 also take `DecidableEq` on both, which their spectral definitions
  need.
- **Fractional isomorphism** (`FractionallyIsomorphic G H`): some `X : Matrix V W ℝ` has
  nonnegative entries, `X *ᵥ 1 = 1` and `1 ᵥ* X = 1` (all row and column sums `1`, Mathlib's
  `Matrix.mulVec` and `Matrix.vecMul`), and `A_G * X = X * A_H`. The relation is symmetric:
  `Xᵀ : Matrix W V ℝ` satisfies the same conditions with `A_H Xᵀ = Xᵀ A_G` (Mathlib
  `Matrix.transpose_mul`, `Matrix.mulVec_transpose`, `Matrix.vecMul_transpose`).
- **Common equitable colouring** (`IsCommonEquitableColouring G H χ ψ`, colourings `χ : V → ℕ`,
  `ψ : W → ℕ`): every colour `c` has as many vertices under `χ` as under `ψ`, and whenever
  `χ v = ψ w`, for every colour `c` the vertex `v` has as many `G`-neighbours of `χ`-colour `c` as
  `w` has `H`-neighbours of `ψ`-colour `c`. With `W = V`, `H = G` and `ψ = χ` this says that `χ`
  is an equitable colouring of `G` in the usual sense.
- **Colour refinement** is expressed without naming colours. `RefinementIndist G H k v w`, for
  `v` a vertex of `G` and `w` a vertex of `H`, holds for `k = 0`, and for `k + 1` when some
  bijection `e` from the neighbours of `v` to the neighbours of `w` has
  `RefinementIndist G H k u (e u)` for every neighbour `u`. By induction on `k` it implies the
  same relation at every smaller `k`, and it holds exactly when `k` rounds of colour refinement
  from the constant colouring, run on the disjoint union, give `v` and `w` the same colour (a
  round records a vertex's previous colour and the multiset of its neighbours' colours; by the
  first fact, recording the previous colour changes nothing).
  `RefinementIndistinguishable G H` says that for every `k` some bijection `σ` of the vertex sets
  has `RefinementIndist G H k v (σ v)` for all `v`: the colour histograms of every round agree,
  which is "colour refinement does not distinguish `G` and `H`". Colour refinement *separates
  the vertices of `G`* when `RefinementIndist G G k v w` for all `k` forces `v = w`.
- **Counts.** `hom(F, G) = Nat.card (F →g G)`, and `inj(F, G)` is the `Nat.card` of the subtype
  of injective homomorphisms (Tau Ceti `SimpleGraph.card_injective_hom_eq_labelledCopyCount`
  identifies it with Mathlib's `labelledCopyCount`). Test graphs `F`, trees and paths have vertex
  type `Fin n`; the path with `k` edges is Mathlib's `pathGraph (k + 1)`. A tree is Mathlib's
  `IsTree` (connected and acyclic, so nonempty), a forest is `IsAcyclic`.
- **Spectra.** `largestEigenvalue` is SpectralGraphBounds 1.1 (index `0` of Mathlib's
  `eigenvalues₀` of `A_G`, on a nonempty vertex type) and `IsMainEigenvalue` is GraphSpectra
  3.9 (some eigenvector for `θ` is not orthogonal to the all-ones vector); `Suggested.lean`
  carries verbatim copies.

## Layer 1: fractional isomorphism and colour refinement

### 1.0 Definitions

`FractionallyIsomorphic`, `IsCommonEquitableColouring`, `RefinementIndist` and
`RefinementIndistinguishable`, as in the Conventions.

**Checks.**
- On one vertex type the definition is Mathlib's: for `W = V`, `FractionallyIsomorphic G H`
  holds exactly when some `X ∈ doublyStochastic ℝ V` has `A_G X = X A_H`, because
  `mem_doublyStochastic` states membership as nonnegative entries, `X *ᵥ 1 = 1` and
  `1 ᵥ* X = 1` (it is `Iff.rfl`); rewriting with it and reassociating the conjunctions proves
  the equivalence.
- A solution forces `|V| = |W|`: the sum of all entries of `X` is `|V|` by rows and `|W|` by
  columns. So a graph on an empty type and one on a one-point type are not fractionally
  isomorphic. Two graphs on empty types are, through the empty matrix: `X *ᵥ 1` and `1` are
  functions on an empty type, hence equal.
- The class sizes in a common equitable colouring are needed. On two vertices, let `G` be one
  edge and `H` the graph without edges, `χ = 0` and `ψ = 1`. No `v`, `w` have `χ v = ψ w`, so
  the neighbour condition holds vacuously, but colour `0` has `2` vertices under `χ` and none
  under `ψ`. The graphs are not fractionally isomorphic: `A_G X` has row sums `1` and `X A_H = 0`.
  Summing the class sizes over all colours that occur shows that a common equitable colouring
  also forces `|V| = |W|`.
- `RefinementIndist G H 1 v w` holds exactly when `v` and `w` have equal degree.

### 1.1 Common equitable colourings

**Theorem** (`fractionallyIsomorphic_iff_exists_isCommonEquitableColouring`). Two finite graphs
`G` on `V` and `H` on `W` are fractionally isomorphic if and only if they have a common equitable
colouring with colours in `ℕ`.

Source: [GKMS, Theorems 4.1 and 5.2] for matrices; [GKMS, abstract] and [AKRV, §1] attribute
the graph case to Tinhofer, Ramana–Scheinerman–Ullman and Godsil. (Proved here. Prior work:
formal-papers-2021 proves it for graphs encoded as relational structures; see Scope.)

Route. (⇐) Write `n_c` for the number of `χ`-vertices of colour `c` (equal to the number of
`ψ`-vertices) and set `X v w = 1/n_{χ v}` for `v ∈ V`, `w ∈ W` if `χ v = ψ w` and `0`
otherwise. The row of `v` has `n_{χ v} ≥ 1` nonzero entries (the `ψ`-vertices of colour `χ v`),
so it sums to `1`; columns likewise. For colours `c`, `d` that occur, let `b(c, d)` be the
number of neighbours of colour `d` of a vertex of colour `c`; by the neighbour condition it is
the same for every such vertex of `G` and of `H`. Then
`(A_G X) v w = b(χ v, ψ w)/n_{ψ w}` and `(X A_H) v w = b(ψ w, χ v)/n_{χ v}`, and these agree
because counting the edges of `G` between the classes `c` and `d` from both ends gives
`n_c b(c, d) = n_d b(d, c)`.
(⇒) Let `X : Matrix V W ℝ` be a fractional isomorphism; transposing, `Xᵀ A_G = A_H Xᵀ`. On the
disjoint union `V ⊕ W`, let `M = A_G ⊕ A_H` and let `Z` have blocks `X` from `V` to `W` and `Xᵀ`
from `W` to `V`; then `Z` is symmetric, nonnegative with all row sums `1`, and `M Z = Z M`.
Colour each vertex by the connected component of the graph `z ~ z'` iff `Z z z' > 0` that
contains it (enumerated by `ℕ`). Every row of `Z` has a positive entry, so every component
meets both `V` and `W`. For a component `Q` let `f(z)` be the number of `M`-neighbours of `z` in
`Q`; summing `M Z = Z M` over the columns in `Q`, and using that the support of row `z` of `Z`
lies in the component of `z`, gives `f(z) = Σ_{z'} Z z z' f(z')`. So `f` is a weighted average
of its values on the support of row `z`; at a vertex where `f` is largest on a component, all
support neighbours share that value, and connectedness makes `f` constant on each component.
This is the neighbour condition. For the class sizes, the entries of `X` in the block
`(Q ∩ V) × (Q ∩ W)` sum to `|Q ∩ V|` by rows and to `|Q ∩ W|` by columns.

*Needs:* 1.0; Mathlib `Matrix.mulVec`, `Matrix.vecMul`, `Matrix.transpose_mul`.

### 1.2 Tinhofer's theorem

**Theorem** (`fractionallyIsomorphic_iff_refinementIndistinguishable`). Two finite graphs are
fractionally isomorphic if and only if colour refinement does not distinguish them.

Source: [DGR, Theorem 1, (ii) ⇔ (iii)], due to Tinhofer; [AKRV, §1]. (Proved here, from 1.1.
Prior work: formal-papers-2021 proves it with iterated degree sequences of relational
structures; see Scope.)

Route. By 1.1 it suffices to compare `RefinementIndistinguishable G H` with common equitable
colourings. (Colourings ⇒ refinement.) If `χ ψ` is a common equitable colouring and
`χ v = ψ w`, then `RefinementIndist G H k v w` for every `k`, by induction: for each colour `c`
the neighbours of `v` of colour `c` and those of `w` of colour `c` are equinumerous, and
bijections between them assemble into the required `e`. Bijections between the colour classes
of equal size assemble into `σ : V ≃ W` with `χ v = ψ (σ v)`.
(Refinement ⇒ colourings.) Define `RefinementIndist` for each of the four pairs of graphs
`(G, G)`, `(G, H)`, `(H, G)`, `(H, H)`; together they form a relation `≈ₖ` on the disjoint union
`V ⊕ W`. By induction on `k` it is an equivalence relation (identity, inverse and composite
bijections), and `≈ₖ₊₁` refines `≈ₖ`. It has at most `|V| + |W|` classes, so for some
`k ≤ |V| + |W|` the relations `≈ₖ` and `≈ₖ₊₁` coincide; then `≈ₖ₊₁` and `≈ₖ₊₂` coincide too,
since each is obtained from the previous one by the same rule. Let `K = |V| + |W|` and colour
each vertex
by its `≈_K` class (enumerated by `ℕ`). Two vertices in one class are `≈_{K+1}`-related, so a
bijection of their neighbourhoods preserves `≈_K` classes: this is the neighbour condition. The
bijection `σ` given for `k = K` maps the vertices of each class in `G` onto those of the same
class in `H`: these are the class sizes.

*Needs:* 1.0, 1.1.

### 1.3 Main eigenvalues

**Theorem** (`FractionallyIsomorphic.isMainEigenvalue_iff`). If `G` and `H` are fractionally
isomorphic, then a real `θ` is a main eigenvalue of `G` if and only if it is one of `H`.

(Proved here.) Route. Let `X : Matrix V W ℝ` be a fractional isomorphism, and let `x : W → ℝ`
be an eigenvector of `A_H` for `θ` with `𝟙 · x ≠ 0`. Then `X x : V → ℝ` has
`A_G (X x) = X A_H x = θ X x`, and `𝟙 · (X x) = (𝟙ᵀ X) · x = 𝟙 · x ≠ 0` because the column sums
of `X` are `1` (Mathlib `Matrix.dotProduct_mulVec`); so `X x` is an eigenvector of `A_G` for `θ`
not orthogonal to `𝟙`. The converse is the same argument with `Xᵀ : Matrix W V ℝ`, using
`Xᵀ A_G = A_H Xᵀ`.

**Checks.**
- Non-main eigenvalues may differ. `C₆` and two disjoint triangles `2C₃` are both `2`-regular
  with six vertices, so `X = J/6` (all entries `1/6`) is a fractional isomorphism. Their spectra
  are `2, 1, 1, -1, -1, -2` and `2, 2, -1, -1, -1, -1`; the only main eigenvalue of each is `2`
  (for a regular graph `𝟙` is an eigenvector, and eigenvectors for other eigenvalues are
  orthogonal to it), while `1` is an eigenvalue of `C₆` only.

*Needs:* 1.0; GraphSpectra 3.9 (`IsMainEigenvalue`, copied); Mathlib
`Matrix.dotProduct_mulVec`, `Matrix.transpose_mul`, `Matrix.vecMul_transpose`.

### 1.4 The largest eigenvalue

**Theorem** (`FractionallyIsomorphic.largestEigenvalue_eq`). Fractionally isomorphic graphs on
nonempty finite vertex sets `V` and `W` have the same largest adjacency eigenvalue. (Both types
are assumed nonempty because `largestEigenvalue` needs it on each side; by the Checks of 1.0 a
fractional isomorphism forces `|V| = |W|`, so either assumption gives the other.)

(Proved here.) Route. First, for every graph `G` on a nonempty `V` the largest eigenvalue `λ₁`
has an eigenvector with nonnegative entries, not all zero. Tau Ceti's
`Matrix.exists_mulVec_eq_smul_of_nonneg` gives `r ≥ 0` and `v ≥ 0`, `v ≠ 0`, with `A_G v = r v`,
and `r` the spectral radius of `A_G` viewed over `ℂ`. As an eigenvalue, `r` lies in
`spectrum ℝ A_G`, the range of the eigenvalues (Mathlib `spectrum_real_eq_range_eigenvalues`),
so `r ≤ λ₁` (`eigenvalues₀_antitone`). Conversely, for an eigenvector `u` of `λ₁` the vector
`|u|` of absolute values satisfies `λ₁ |u| ≤ |λ₁| |u| = |A_G u| ≤ A_G |u|` entrywise, so Tau
Ceti's `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` bounds `ENNReal.ofReal λ₁` by the
spectral radius `ENNReal.ofReal r`, whence `λ₁ ≤ r` (trivially if `λ₁ < 0`, since `r ≥ 0`).
So `r = λ₁`. Now let `X : Matrix V W ℝ` be a fractional isomorphism and `v : W → ℝ` such an
eigenvector of `A_H` for `λ₁(H)`. Then `y = X v : V → ℝ` has nonnegative entries,
`𝟙 · y = 𝟙 · v > 0` (column sums `1`), and `A_G y = λ₁(H) y`, so `λ₁(H)` is an eigenvalue of
`A_G` and `λ₁(H) ≤ λ₁(G)`. With `Xᵀ : Matrix W V ℝ` the reverse inequality follows.

**Checks.**
- The smallest eigenvalue is not preserved: `C₆` and `2C₃` (Checks of 1.3) have smallest
  eigenvalues `-2` and `-1`; their largest is `2`.

*Needs:* 1.0; SpectralGraphBounds 1.1 (`largestEigenvalue`, copied); Tau Ceti
`Matrix.exists_mulVec_eq_smul_of_nonneg`, `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`;
Mathlib `Matrix.IsHermitian.spectrum_real_eq_range_eigenvalues`,
`Matrix.IsHermitian.eigenvalues₀_antitone`, `Matrix.dotProduct_mulVec`, `Matrix.transpose_mul`.

### Examples

- Two `d`-regular graphs with the same number `n ≥ 1` of vertices are fractionally isomorphic
  through the `V × W` matrix `X = J/n`, since `A_G J = d J = J A_H`. So `C₆` and `2C₃` are, and
  so are `cycleGraph 7` on `Fin 7` and the disjoint union `cycleGraph 3 ⊕g cycleGraph 4` on
  `Fin 3 ⊕ Fin 4` (Mathlib `SimpleGraph.sum`), written `C₇` and `C₃ ⊔ C₄` below.
- Any two graphs on empty vertex types are fractionally isomorphic (Checks of 1.0), and both
  sides of 1.1 and 1.2 hold: the empty colourings and the empty bijection. When `|V| ≠ |W|`
  both sides of 1.1 and 1.2 fail (Checks of 1.0; `RefinementIndistinguishable` asks for
  `σ : V ≃ W`).
- On graphs with at most six vertices, colour refinement merges two isomorphism classes into
  one in exactly four cases, all on six vertices (`152` refinement classes against `156`
  isomorphism classes); by 1.2 these four pairs are exactly the fractionally isomorphic
  non-isomorphic pairs with at most six vertices.

### Dependencies

Mathlib `Matrix.mulVec`, `Matrix.vecMul` and their transpose lemmas (and `doublyStochastic` in
a Check of 1.0); Mathlib spectral theory of Hermitian matrices; Tau
Ceti `LinearAlgebra/Matrix/PerronFrobenius/Nonnegative`; SpectralGraphBounds 1.1 and GraphSpectra
3.9 (definitions copied).

## Layer 2: homomorphism counts

### 2.1 Trees

**Theorem** (`forall_isTree_card_hom_eq_iff`). Two finite graphs are fractionally isomorphic if
and only if `hom(T, G) = hom(T, H)` for every finite tree `T`. (The one-vertex tree gives
`|V| = |W|`.)

Source: [DGR, Theorem 1, (i) ⇔ (iii)], proved in [DGR, §3]; [DJR, introduction] notes that it is
also the case `k = 1` of a theorem of Dvořák (2010) relating homomorphism counts from graphs of
tree width at most `k` to the `k`-dimensional Weisfeiler–Leman algorithm. Prior work:
formal-papers-2021 proves it with oriented trees as relational structures; see Scope.

Route. By 1.2 it suffices to compare tree counts with `RefinementIndistinguishable G H`. Write
`≈ₖ` for the relation of the route of 1.2 on `V ⊕ W` (an equivalence relation), and, for a
rooted tree `(T, r)` and a vertex `x` of `G` or of `H`, `hom_r(T, x)` for the number of
homomorphisms sending `r` to `x`. If `r` has children `c₁, …, c_m` with subtrees
`T₁, …, T_m`, then `hom_r(T, x) = Π_i Σ_{y ~ x} hom_{c_i}(T_i, y)`; gluing two rooted trees at
their roots multiplies these functions; and `hom(T, G) = Σ_v hom_r(T, v)`. Homomorphism counts
are invariant under isomorphism of the test graph, so every tree may be relabelled by `Fin n`.
(Refinement ⇒ trees.) By induction on the depth `d` of `(T, r)` (the largest distance from
`r`), `x ≈_d y` implies `hom_r(T, x) = hom_r(T, y)`: the bijection of neighbourhoods that
`x ≈_d y` provides pairs the terms of each inner sum, and the subtrees `T_i` have depth below
`d`. Summing over `v` and using a bijection `σ` with `v ≈_d σ v` gives `hom(T, G) = hom(T, H)`.
(Trees ⇒ refinement.) Call a function on `V ⊕ W` *expressible at depth `k`* when it
is a real linear combination of functions `hom_r(T, ·)` with `(T, r)` of depth at most `k`;
these functions are closed under products (gluing) and include the constant `1` (the
one-vertex tree), and by the first half they are constant on the classes of `≈ₖ`. By induction
on `k`, the indicator `1_C` of every `≈ₖ`-class `C` is expressible at depth `k`. For `k = 0` it
is the constant `1`. For the step, let `x` and `y` lie in different `≈ₖ₊₁`-classes. For some
`≈ₖ`-class `C`, `x` and `y` have different numbers of neighbours in `C`: otherwise bijections
between these neighbour sets, class by class, would give `x ≈ₖ₊₁ y`. Writing `1_C` as
`Σ_T a_T hom_r(T, ·)` at depth `k`, the number of neighbours of `x` in `C` is
`Σ_T a_T hom_r(T⁺, x)`, where `T⁺` adds a new root joined to `r`; so a function `g_{x,y}`
expressible at depth `k + 1` separates `x` from `y`. For a class `D` with representative `x`,
the product over representatives `y` of the other classes of
`(g_{x,y} − g_{x,y}(y)) / (g_{x,y}(x) − g_{x,y}(y))` is expressible at depth `k + 1` and equals
`1_D`. Summing `1_D` over the vertices of `G`, and over those of `H`, expresses the sizes of `D`
in `V` and in `W` as one linear combination of the numbers `hom(T, G)`, respectively
`hom(T, H)`; equal tree counts make the sizes equal, and bijections class by class give `σ` with
`v ≈ₖ σ v` for every `v`.

**Checks.**
- For a tree `T` with `m` edges and a `d`-regular graph on `n` vertices, `hom(T, G) = n dᵐ`
  (choose the image of a root, then each child among `d` neighbours). So `C₆` and `2C₃` give
  `6 · 2ᵐ` for every tree, while the triangle (not a tree) has `hom(C₃, C₆) = 0` and
  `hom(C₃, 2C₃) = 12`.

*Needs:* 1.2, and the equivalence relation `≈ₖ` of its route; Mathlib `SimpleGraph.IsTree`,
`SimpleGraph.Hom`.

### 2.2 Paths

**Theorem** (`forall_card_hom_pathGraph_eq_iff`). For two finite graphs `G` on `V` and `H` on
`W`, `hom(P, G) = hom(P, H)` for every path `P` if and only if some real `X : Matrix V W ℝ` (not
necessarily nonnegative) satisfies `A_G X = X A_H`, `X 𝟙 = 𝟙` and `𝟙ᵀ X = 𝟙ᵀ`. (The path with
no edge gives `|V| = |W|` on the left; on the right the sum of all entries of `X` does.)

Source: [DGR, Theorem 2], with its proof in [DGR, §4].

Route. `hom(P_k, G)` for the path with `k` edges is the number of walks of length `k`,
`𝟙ᵀ A_Gᵏ 𝟙`: a homomorphism from `pathGraph (k + 1)` is the sequence of its `k + 1` values, which
is a walk of length `k`, so the count is GraphSpectra's `walkCount k` (Mathlib
`SimpleGraph.adjMatrix_pow_apply_eq_card_walk`, summed). If `X` exists,
`A_Gᵏ X = X A_Hᵏ` and `𝟙ᵀ A_Gᵏ 𝟙 = 𝟙ᵀ A_Gᵏ X 𝟙 = 𝟙ᵀ X A_Hᵏ 𝟙 = 𝟙ᵀ A_Hᵏ 𝟙`. Conversely, expanding
`𝟙` in eigenvectors gives `𝟙ᵀ Aᵏ 𝟙 = Σ_θ ‖u_θ‖² θᵏ` over the main eigenvalues, where
`u_θ = P_θ 𝟙` is the component of `𝟙` in the `θ`-eigenspace (GraphSpectra 3.9, with
`‖u_θ‖² = n β_θ²`). Equal sums for `k = 0, …, |V| + |W| − 1` force the same main eigenvalues
and the same `‖u_θ‖`: the difference of the two sums is `Σ_μ c_μ μᵏ` over the at most
`|V| + |W|` distinct main eigenvalues `μ` of `G` and `H`, and the Vandermonde matrix `(μᵏ)` is
invertible (Mathlib `Matrix.det_vandermonde_ne_zero_iff`), so every `c_μ` vanishes. With
`v_θ : W → ℝ` the components of `𝟙` for `A_H`, the `V × W` matrix
`X = Σ_θ u_θ v_θᵀ / ‖u_θ‖²` is a solution: `A_G X = Σ θ u_θ v_θᵀ/‖u_θ‖² = X A_H` (using that
`A_H` is symmetric), `X 𝟙 = Σ u_θ (v_θ · 𝟙)/‖u_θ‖² = Σ u_θ = 𝟙` since
`v_θ · 𝟙 = ‖v_θ‖² = ‖u_θ‖²` (the eigenspaces are orthogonal), and `𝟙ᵀ X = Σ v_θᵀ = 𝟙ᵀ` likewise.

**Checks.**
- The solution need not be nonnegative, and equal path counts do not give fractional
  isomorphism. On seven vertices let `G` be `C₆` with an isolated vertex and `H` the tree made of
  a centre joined to three paths with two edges each. Both have `7` walks of length `0` and
  `6 · 2ᵏ` of length `k ≥ 1`: for both, `𝟙 = u₂ + u₀` with `‖u₂‖² = 6` and `‖u₀‖² = 1` (for `H`,
  `u₂` is `3/2` at the centre, `1` at the middle vertices and `1/2` at the leaves). The solution of
  the route has, in the row of the isolated vertex, `−1/2` at the centre, `0` at the middle
  vertices and `1/2` at the leaves. The graphs are not fractionally isomorphic: `G` has a vertex of
  degree `0` and `H` has none, so no `σ` has `RefinementIndist G H 1 v (σ v)` for all `v` (1.2).

*Needs:* GraphSpectra 3.9 (walk counts through main angles, `walkCount_eq_sum_mainAngle`);
Mathlib `SimpleGraph.pathGraph`, `SimpleGraph.adjMatrix_pow_apply_eq_card_walk`,
`Matrix.det_vandermonde_ne_zero_iff`.

### 2.3 Homomorphisms and injective homomorphisms

**Theorem** (`forall_card_hom_eq_iff_forall_card_injective_hom_eq`). For every `k`, two finite
graphs `G` and `H` satisfy `hom(F, G) = hom(F, H)` for every graph `F` with at most `k` vertices
if and only if they satisfy `inj(F, G) = inj(F, H)` for every such `F`.

Source: the key step of Lovász's proof as described in [DJR, §3, "Generic and degenerate
elements"]. (Proved here. Prior work: formal-papers-2022 proves it for Mathlib simple graphs;
see Scope.)

Route. Every homomorphism `f : F → G` factors uniquely through the partition `π` of `V(F)` into
the fibres of `f`, as an injective homomorphism from the quotient graph `F/π` (vertices the
blocks, two blocks adjacent when some edge of `F` joins them) into `G`; when `π` puts both ends
of an edge of `F` in one block, no such `f` exists and the term is `0`. Hence
`hom(F, G) = Σ_π inj(F/π, G)`, the sum over partitions `π` with no edge inside a block, and
`F/π` has fewer vertices than `F` unless `π` is discrete, in which case `F/π ≅ F`. Both counts
are invariant under isomorphism of `F`, so each `F/π` may be relabelled by some `Fin m`,
`m ≤ k`. Induction on the number of vertices, solving the identity for `inj(F, G)`, gives
(⇒), and the identity itself gives (⇐).

*Needs:* Mathlib `SimpleGraph.Hom`, `Nat.card`; Tau Ceti
`SimpleGraph.card_injective_hom_eq_labelledCopyCount` (to read `inj` as Mathlib's
`labelledCopyCount`).

### 2.4 Lovász's theorem

**Theorem** (`nonempty_iso_iff_forall_card_hom_eq`). Two finite graphs `G` and `H` are
isomorphic if and only if `hom(F, G) = hom(F, H)` for every graph `F` with at most
`max(|V(G)|, |V(H)|)` vertices.

Source: [DGR, §1], attributing the theorem to Lovász (1967). (Proved here. Prior work:
formal-papers-2022 proves the nontrivial direction for nonempty Mathlib simple graphs; see
Scope.)

Route. (⇒) Composition with an isomorphism is a bijection of homomorphism sets. (⇐) By 2.3 with
`k = max(|V(G)|, |V(H)|)`, `inj(F, G) = inj(F, H)` for every `F` with at most `k` vertices. Take
`F` a copy of `G` on `Fin |V(G)|`: `inj(G, H) = inj(G, G) ≥ 1`; likewise `inj(H, G) ≥ 1`. Injective
maps both ways give `|V(G)| = |V(H)|`, so an injective homomorphism `f : G → H` is a bijection on
vertices, and it maps edges injectively to edges, so `|E(G)| ≤ |E(H)|`; by symmetry equality
holds, so `f` maps the edges of `G` onto those of `H` and `f⁻¹` is a homomorphism.

**Checks.**
- The bound cannot be lowered to one less than the order. `K₂` and the graph with two vertices
  and no edge have `hom(F, ·) = 2` for the one-vertex graph and `1` for the empty graph, but are
  not isomorphic; they differ at `F = K₂` (`2` against `0`).
- With the minimum of the two orders in place of the maximum the statement fails: the empty
  graph and the one-vertex graph agree on the only test graph with `0` vertices.
- Among graphs with at most five vertices, these two pairs are the only non-isomorphic pairs
  that agree on every `F` with fewer than `max(|V(G)|, |V(H)|)` vertices.

*Needs:* 2.3; Mathlib `SimpleGraph.Iso`, `Fintype.card_le_of_injective`.

### Examples

- `C₆` and `2C₃` agree on all trees (2.1) and differ at the triangle; by 2.4 some test graph with
  at most six vertices separates them, here `C₃`.

### Dependencies

Layer 1 (1.2 for 2.1); Mathlib graph homomorphisms, `pathGraph`, `IsTree`, walk counting and
Vandermonde determinants; Tau Ceti `Combinatorics/SimpleGraph/Counting`; GraphSpectra 3.9
(statement cited in the route of 2.2).

## Layer 3: graphs identified by colour refinement

### 3.1 Separated vertices

**Theorem** (`nonempty_iso_of_refinementIndist_injective`). If colour refinement separates the
vertices of `G`, then every finite graph `H` that is fractionally isomorphic to `G` is
isomorphic to `G`.

Source: [AKRV, §1, item 3 of the list of amenable classes, and §5, first paragraph]. (Proved
here.)

Route. By 1.1 take a common equitable colouring `χ ψ`. Then `χ χ` is a common equitable
colouring of `G` with itself: if `χ v = χ v'`, pick `w` with `ψ w = χ v` (it exists by the class
sizes); both `v` and `v'` have, in every colour, as many neighbours as `w`. With `H = G` and
`ψ = χ` the first half of the route of 1.2 then shows that `χ v = χ v'` implies
`RefinementIndist G G k v v'` for all `k`, so `χ` is injective; by the class sizes `ψ` is
injective with the same image. Let `σ = ψ⁻¹ ∘ χ`, a bijection `V ≃ W`. For vertices `u`, `v` of
`G` take the colour `c = χ u` in the neighbour condition at `v` and `σ v`: the number of
neighbours of `v` of colour `c` is `1` if `G.Adj v u` and `0` otherwise, and the corresponding
count at `σ v` is `1` exactly when `H.Adj (σ v) (σ u)`, since `σ u` is the only vertex of
`ψ`-colour `c`.
So `σ` is an isomorphism.

**Checks.**
- The hypothesis is needed: in `C₆` all vertices stay together forever, and `2C₃` is fractionally
  isomorphic to `C₆` (Layer 1, Examples) but not isomorphic (it is disconnected).

*Needs:* 1.1; the first half of the route of 1.2 (written out there).

### 3.2 Forests

**Theorem** (`IsAcyclic.nonempty_iso_of_fractionallyIsomorphic`). Every graph fractionally
isomorphic to a forest is isomorphic to it.

Source: [AKRV, Corollary 10] ("all forests are amenable", with amenability defined in [AKRV, §1]
as being distinguished by colour refinement from every non-isomorphic graph), proved there from
the criterion [AKRV, §4, Theorem 9]; [AKRV, §1] credits trees to Edmonds.

Route. The source derives it from a characterisation of all graphs that colour refinement
identifies; the route below is direct. By 1.2, `RefinementIndistinguishable G H`; write `≈ₖ` for
the equivalence relation of the route of 1.2 on `V ⊕ W`, and `n = |V|`, which equals `|W|`
(Checks of 1.0).

1. *Removing a parent.* If `x ≈ₖ₊₁ y`, `p ~ x`, `q ~ y` and `p ≈ₖ q`, then some bijection from
   the neighbours of `x` other than `p` to the neighbours of `y` other than `q` preserves `≈ₖ`.
   Take the bijection `e` that `x ≈ₖ₊₁ y` provides; if `e p ≠ q`, exchange the images of `p` and
   of `p' = e⁻¹ q`, which is allowed because `p' ≈ₖ q ≈ₖ p ≈ₖ e p`.
2. *Non-backtracking walks.* A walk `x₀ x₁ … x_m` is non-backtracking when `x_{i+1} ≠ x_{i−1}`
   for all `i`. Let `N_j(x)` be the rooted tree of non-backtracking walks from `x` of length at
   most `j` (a walk's parent is the walk one step shorter), and `B_j(p → x)` the subtree of those
   from `x` whose first step does not go to `p`. By induction on `j`, using step 1 and that
   `≈ₖ₊₁` implies `≈ₖ`: if `x ≈_{j+1} y`, `p ≈_j q`, `p ~ x` and `q ~ y`, then
   `B_j(p → x) ≅ B_j(q → y)` as rooted trees: for `j = 0` both are single vertices; for
   `j ≥ 1` match the children `u` and `e u` by step 1, so that `u ≈_j e u`, and apply the
   induction hypothesis for `j − 1` to `u ≈_j e u` and `x ≈_{j−1} y`, which gives
   `B_{j−1}(x → u) ≅ B_{j−1}(y → e u)`. The same matching of the children of the root, now
   over all neighbours, shows that `x ≈_{j+1} y` implies `N_j(x) ≅ N_j(y)`.
3. *Cycles give long walks; forests do not.* In a component that contains a cycle, every vertex
   starts a non-backtracking walk of every length: follow a shortest path to the cycle, then go
   round the cycle (its length is at least `3`). In an acyclic graph every non-backtracking walk
   is a path (a repeated vertex would close a cycle), so `N_j(x)` for `j ≥ n` is the component of
   `x` rooted at `x`, and no non-backtracking walk has length `n`.
4. *Counting.* Take `σ` with `v ≈_{n+1} σ v` for all `v`. By steps 2 and 3, `σ v` has no
   non-backtracking walk of length `n`, so its component in `H` is a tree, and that tree rooted
   at `σ v` is isomorphic to the component of `v` in `G` rooted at `v`. So for each tree `T` the
   bijection `σ` maps the vertices of `G` lying in components isomorphic to `T` onto those of `H`;
   dividing by `|T|`, `G` and `H` have equally many components isomorphic to `T`, and an
   isomorphism is assembled component by component.

**Checks.**
- Acyclicity is needed: `C₇` on `Fin 7` and `C₃ ⊔ C₄` on `Fin 3 ⊕ Fin 4` are `2`-regular with seven
  vertices, hence fractionally isomorphic (Layer 1, Examples), and not isomorphic ([AKRV, §5] gives
  the same pair).
- On graphs with at most seven vertices, every forest is alone in its colour-refinement class.

*Needs:* 1.2, and the equivalence relation `≈ₖ` of its route; Mathlib `SimpleGraph.IsAcyclic`,
`SimpleGraph.Walk`.

### Examples

- A graph whose vertices colour refinement separates has no automorphism other than the
  identity, since an automorphism maps each vertex to one indistinguishable from it. Every graph
  on two to five vertices has a nontrivial automorphism, and the eight graphs on six vertices
  without one are all separated by colour refinement; by 3.1 each of them is isomorphic to every
  graph fractionally isomorphic to it.

### Dependencies

Layer 1 (1.1 and the route of 1.2 for 3.1, 1.2 for 3.2); Mathlib `IsAcyclic` and walks.

## Scope and ownership

This roadmap owns fractional isomorphism of graphs, common equitable colourings of two graphs,
the round-by-round relation `RefinementIndist`, and the theorems 1.1–1.4, 2.1–2.4, 3.1 and 3.2.

Already in the libraries or on main, and therefore not targets:

- doubly stochastic matrices, their closure under products and transposes, and Birkhoff's
  theorem (Mathlib);
- homomorphism and injective-homomorphism counts and their identification with labelled copy
  counts (Tau Ceti `Combinatorics/SimpleGraph/Counting`);
- walk counts from main angles and main eigenvalues (GraphSpectra 3.9), and the largest
  eigenvalue and its bounds (SpectralGraphBounds Layer 1); the definitions used here are copied
  verbatim;
- homomorphism densities of graphons, and the injectivity of the densities on graphons up to
  weak isomorphism (the completed DenseGraphLimits), a different statement from 2.4, which
  counts homomorphisms exactly.

Not treated here: equitable partitions of a single matrix, quotient matrices and normalized
compressions, which belong to the open roadmap EquitableOperatorReduction (1.1 builds its matrix
directly and uses no quotient); the logical and game
characterisations and the higher-dimensional algorithm; homomorphism counts from graphs of
bounded tree width; compact graphs and Birkhoff-type integrality of fractional automorphism
polytopes; the theorem of Babai, Erdős and Selkow that colour refinement separates the vertices
of almost every graph; algorithms and running times.

**Prior formalization.** Five of the ten theorems are already proved in Lean, in other
encodings or for other test classes: 1.1, 1.2 and 2.1 in formal-papers-2021, 2.3 and 2.4 in
formal-papers-2022 (both google-deepmind, Apache-2.0, AI-generated formalizations of published
papers, without `sorry`). No repository read for this roadmap proves 1.3, 1.4, 2.2, 3.1 or 3.2.
Nothing is taken from these developments; the definitions here are stated directly on Mathlib's
`SimpleGraph`.

- [formal-papers-2021](https://github.com/google-deepmind/formal-papers-2021) (Apache-2.0),
  `other/lipics-mfcs-2021-27/`, a formalization of Butti and Dalmau's MFCS 2021 paper on
  fractional isomorphism of relational structures. `theorem_2_graph` (in `FTreeEquitable.lean`)
  proves, for finite symmetric irreflexive binary relational structures (`IsGraphStructure`),
  that fractional isomorphism, equal iterated degree sequences, a common equitable partition,
  equal homomorphism counts from every finite ftree, and a doubly stochastic `X` with
  `X A = B X` are equivalent. These are 1.1, 1.2 and 2.1 in another encoding: fractional
  isomorphism and common equitable partitions are defined on the factor graph (vertices together
  with the directed edge tuples), iterated degrees are computed there rather than by bijections
  of neighbourhoods as in `RefinementIndist`, and the test structures of 2.1 are ftrees (one
  tuple per edge, so oriented trees) rather than Mathlib trees. The directory
  `arxiv/2107.02956/` of the same repository formalizes the arXiv version of the paper
  (`fractionalIso_iff_commonEquitablePartition`, `fractionalIso_iff_graphAdjComm`). Passing
  between that encoding and `SimpleGraph` is not done there.
- [formal-papers-2022](https://github.com/google-deepmind/formal-papers-2022) (Apache-2.0),
  `other/lipics-mfcs-2022-32/…/MorphismEquiv.lean`, a formalization of Chen, Flum, Liu and Xun's
  MFCS 2022 paper on homomorphism counts, works with Mathlib simple graphs. It proves 2.3
  (`embCount_eq_of_forall_homCount_eq`, `homCount_eq_of_forall_embCount_eq`, test graphs on
  `Fin n` with `n > 0`, injective homomorphisms counted as Mathlib's `G.Copy H`), and
  `lovasz_isomorphism_theorem`: nonempty finite `G` and `H` with equal counts from every
  nonempty graph with at most `min(|V(G)|, |V(H)|)` vertices are isomorphic, a stronger bound
  than the maximum in 2.4. The converse and the cases with an empty vertex type are what 2.4
  adds.
- [formal-papers](https://github.com/google-deepmind/formal-papers) (PaperLib, Apache-2.0)
  defines `SimpleGraph.AreFractionallyIsomorphic` with the same matrix conditions as
  `FractionallyIsomorphic` here and proves one direction of 1.1 for an equitable partition with
  a common quotient matrix (`AreFractionallyIsomorphic.of_isEquitablePartition`,
  `Combinatorics/DenseGraphLimits/FractionalIsomorphism/Equitable.lean`). Its tree
  characterisation (`TreeMoments.lean`) is for graphons.

Colour refinement and the Weisfeiler–Leman algorithm are also formalized in Lean in
cslib-frontier, and message-passing networks with their Weisfeiler–Leman bound in atlas-lean;
these repositories do not state fractional isomorphism, a homomorphism-count characterisation,
Lovász's theorem, or the identification of forests.

- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; read at commit
  2fa0fb67). `CslibFrontier/Foundations/Combinatorics/SimpleGraph/ColorRefinement.lean` (Samuel
  Schlesinger) defines colour refinement from an arbitrary initial colouring
  (`SimpleGraph.refinementColoring`, colours in a type of nested multisets), equitable colourings
  and partitions of one graph (`IsEquitable`, `IsEquitablePartition`), the stable colouring and
  colour histograms, and proves that the stable partition is the coarsest equitable partition
  refining the initial one (`isGreatest_ker_stableColoring`), stabilization after `|V| - k₀` rounds
  (`ker_refinementColoring_eq`), isomorphism invariance (`Iso.colorHistogram_eq`), agreement of two
  graphs' histograms in every round once they agree at round `|V| + |W|`
  (`forall_colorHistogram_eq_iff`) and equal histograms of `d`-regular graphs of equal order
  (`IsRegularOfDegree.colorHistogram_eq`). `…/SimpleGraph/WeisfeilerLeman.lean` and
  `CslibFrontier/Logics/FirstOrder/FiniteVariable/` treat the `k`-dimensional algorithm, counting
  logics, bijective pebble games and the Cai–Fürer–Immerman construction. The relation
  `RefinementIndist` here compares neighbourhoods by bijections instead of naming colours, and
  common equitable colourings compare two graphs; an implementer may adapt the stabilization
  argument of `ker_refinementColoring_eq` for the second half of the route of 1.2.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f99a5a5dc):
  `CSLibExt/MachineLearning/NeuralNetworks/GraphMessagePassingWL.lean`,
  `graphEmbedding_eq_of_wlColors_eq`, equal Weisfeiler–Leman colour multisets give equal
  message-passing graph embeddings.
- [ilg-wl](https://github.com/lukeyf/ilg-wl) (read at commit 98a1acb) verifies refinement
  procedures on line graphs and pairs of vertices (`verification/ILGProof/`); and the verified
  canonical-labelling search of [lean-pool](https://github.com/LeanPool/lean-pool)
  (`LeanPool/IsoGraph/Canon/`, Apache-2.0, read at commit c948577d) refines ordered partitions
  as part of a program. Neither concerns the statements here.

## Exact supplier contracts

### From Mathlib

- `Matrix.mulVec` (`M *ᵥ v`) and `Matrix.vecMul` (`v ᵥ* M`) for `M : Matrix m n α`, with
  `Matrix.dotProduct_mulVec : v ⬝ᵥ (A *ᵥ w) = (v ᵥ* A) ⬝ᵥ w`,
  `Matrix.mulVec_transpose : Aᵀ *ᵥ x = x ᵥ* A`, `Matrix.vecMul_transpose : x ᵥ* Aᵀ = A *ᵥ x`
  and `Matrix.transpose_mul : (M * N)ᵀ = Nᵀ * Mᵀ`.
- `doublyStochastic (R n : Type*) [Fintype n] [DecidableEq n] [Semiring R] [PartialOrder R]
  [IsOrderedRing R] : Submonoid (Matrix n n R)` and
  `mem_doublyStochastic : M ∈ doublyStochastic R n ↔ (∀ i j, 0 ≤ M i j) ∧ M *ᵥ 1 = 1 ∧ 1 ᵥ* M = 1`
  (by `Iff.rfl`), used in a Check of 1.0.
- `SimpleGraph.sum` (`G ⊕g H : SimpleGraph (V ⊕ W)`), used in the Examples of Layer 1.
- `SimpleGraph.adjMatrix`, `SimpleGraph.isHermitian_adjMatrix`,
  `SimpleGraph.adjMatrix_pow_apply_eq_card_walk` (`(Aⁿ) u v` counts walks of length `n`).
- `Matrix.IsHermitian.eigenvalues₀`, `Matrix.IsHermitian.eigenvalues₀_antitone`,
  `Matrix.IsHermitian.spectrum_real_eq_range_eigenvalues`.
- `SimpleGraph.pathGraph`, `SimpleGraph.IsTree`, `SimpleGraph.IsAcyclic`, `SimpleGraph.Hom`,
  `SimpleGraph.Iso`, `SimpleGraph.Walk`, `Fintype.card_le_of_injective`.
- `Matrix.det_vandermonde_ne_zero_iff`: the Vandermonde determinant of `v : Fin n → R` over a
  domain is nonzero exactly when `v` is injective.

### From Tau Ceti

- `Matrix.exists_mulVec_eq_smul_of_nonneg [Nonempty n] (hA : ∀ i j, 0 ≤ A i j)`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`, `A : Matrix n n ℝ`): some
  `r ≥ 0` is the spectral radius of `A` over `ℂ` and has an eigenvector `v ≥ 0`, `v ≠ 0`.
- `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec (hA : ∀ i j, 0 ≤ A i j) (hy : 0 ≤ y)
  (hy0 : y ≠ 0) (h : t • y ≤ A *ᵥ y)` (same file): `ENNReal.ofReal t` is at most that spectral
  radius.
- `SimpleGraph.card_injective_hom_eq_labelledCopyCount (F : SimpleGraph V) (G : SimpleGraph W)`
  (`TauCeti/Combinatorics/SimpleGraph/Counting.lean`, `[Fintype V] [Fintype W]`).

### From TauCetiRoadmap.SpectralGraphBounds

- 1.1 `adjEigenvalues`, `largestEigenvalue` (definitions, copied verbatim).

### From TauCetiRoadmap.GraphSpectra

- 3.9 `adjEigenspace`, `onesVec`, `IsMainEigenvalue` (definitions, copied verbatim), and
  `walkCount_eq_sum_mainAngle` (`N_h = n Σ_θ β_θ² θʰ` over the distinct eigenvalues).

## References

- [AKRV] V. Arvind, J. Köbler, G. Rattan, O. Verbitsky, *Graph isomorphism, color refinement,
  and compactness*, arXiv:1502.01255v3 (2015).
- [DGR] H. Dell, M. Grohe, G. Rattan, *Lovász meets Weisfeiler and Leman*, ICALP 2018,
  arXiv:1802.08876v2.
- [DJR] A. Dawar, T. Jakl, L. Reggio, *Lovász-type theorems and game comonads*,
  arXiv:2105.03274v1.
- [GKMS] M. Grohe, K. Kersting, M. Mladenov, E. Selman, *Dimension reduction via colour
  refinement*, arXiv:1307.5697v2.
