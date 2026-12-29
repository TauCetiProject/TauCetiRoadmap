# Roadmap: surgery theory of smooth and PL manifolds

**Summary.** Surgery theory decides when a space is homotopy equivalent to a closed manifold, and
classifies the manifolds within a homotopy type. Its objects are Poincaré complexes: finite
complexes whose universal cover satisfies Poincaré duality over the group ring `ℤ[π]`, twisted by
an orientation character `w : π → {±1}`. Every compact smooth or PL manifold is one. A
degree-one normal map `f : M → X` from a manifold to a Poincaré complex comes with a stable bundle
`ν` over X and a stable isomorphism between the stable normal bundle of M and `f*ν`. Such a map
can be modified by surgeries on embedded spheres. Below the middle dimension there is no
obstruction: f can be made highly connected. In the middle dimension the obstruction is an element
`σ(f) ∈ L^s_n(ℤ[π], w)` of Wall's L-group. These groups are defined algebraically: from quadratic
forms over `ℤ[π]` when n is even, from formations when n is odd. They are four-periodic, and come
in decorations `L^s`, `L^h` and `L^p` according to how Whitehead torsion and projective classes
are controlled. Over the trivial group, `L_n(ℤ)` is `ℤ`, `0`, `ℤ/2`, `0` for
`n ≡ 0, 1, 2, 3 (mod 4)`: the first is detected by the signature divided by eight, the third by the
Kervaire–Arf invariant.

The main theorem, for `n ≥ 5`, is Wall's: a degree-one normal map from a compact n-manifold to a
simple Poincaré complex, already a simple homotopy equivalence on the boundary, is normally
bordant relative to the boundary to a simple homotopy equivalence exactly when `σ(f) = 0`. Every
element of `L^s_(n+1)` is realized by a normal bordism from a given closed n-manifold to a
manifold simple homotopy equivalent to it. Normal maps to a closed manifold X correspond to
homotopy classes of maps `X → G/O` (smooth) or `X → G/PL` (PL), where `G/O` and `G/PL` are the
homotopy fibres of the comparison of stable vector bundles and stable PL bundles with stable
spherical fibrations. Together these give the surgery exact sequence: for a closed smooth or PL
manifold X of dimension `n ≥ 5` with fundamental group π,

```text
L^s_(n+1)(ℤ[π], w) ⟶ S^s_CAT(X) ⟶ [X, G/CAT] ⟶ L^s_n(ℤ[π], w),
```

where `S^s_CAT(X)` is the set of simple homotopy equivalences `M → X` from closed CAT manifolds, up
to CAT isomorphism over X up to homotopy. The group `L^s_(n+1)` acts on the structure set and its
orbits are the fibres of the normal-invariant map. The π-π theorem is a case where the obstruction
group vanishes: if X is a simple Poincaré pair of dimension at least six whose boundary inclusion
is an isomorphism on fundamental groups, every degree-one normal map to it is normally bordant to a
simple homotopy equivalence of pairs.

The roadmap then computes. The homotopy groups of `G/PL` are those of `L_n(ℤ)` in every degree,
and the surgery obstruction `π_n(G/PL) → L_n(ℤ)` is an isomorphism except in degree four, where it
is multiplication by two by Rokhlin's theorem. Shaneson's splitting reads
`L^s_n(ℤ[π × ℤ]) ≅ L^s_n(ℤ[π]) ⊕ L^h_(n−1)(ℤ[π])`, with the second summand realized geometrically
by crossing with a circle; hence `L_n(ℤ[ℤ^r])` is the sum over `0 ≤ i ≤ r` of `C(r, i)` copies of
`L_(n−i)(ℤ)`. The last layer classifies PL homotopy tori, after Wall and Hsiang–Shaneson. For
`n + k ≥ 5`, the PL structures on `Tⁿ × Dᵏ` relative to the boundary form a set in natural
bijection with `H^(3−k)(Tⁿ; ℤ/2)`. The bijection is natural for the linear coverings and linear
automorphisms of `Tⁿ`, which act on the right through the matrix in `M_n(ℤ)` that defines them.
Pulling back along the covering that squares every coordinate multiplies the group by `2^(3−k)`.
So for `k ≠ 3` every homotopy equivalence `W → Tⁿ × Dᵏ` that is a PL homeomorphism on the boundary
becomes homotopic relative to the boundary to a PL homeomorphism after that pullback, and every
closed PL manifold homotopy equivalent to `Tⁿ` has a `2ⁿ`-fold covering PL homeomorphic to `Tⁿ`.
For `k = 3` the set is `ℤ/2` and no finite covering changes it. This is the input that Kirby and
Siebenmann's torus trick needs.

In Tau Ceti, GeometryOfNumbersAndQuadraticArithmetic supplies `L_n(ℤ)` through the signature over
eight and the Arf invariant, TopologicalKTheory the stable orthogonal group, StableHomotopyKTheory
and StringOrientation the low stable stems and J, and HermitianKTheoryOfPoincareCategories the
quadratic L-theory with which the algebraic L-groups here are compared. TopologicalManifolds
consumes the classification of homotopy tori, `G/PL` and the PL classifying spaces. FourManifolds
needs the decorated L-groups, `BG`, `G/PL` through dimension five and Shaneson's splitting, which it
lists among its own supplier requirements without citing this roadmap; the sections below state
them.

Layer 0 states the Whitehead group, Whitehead torsion and the smooth s-cobordism theorem. Layer 1
builds the PL topology that surgery needs, ending with the PL s-cobordism theorem.
Layer 2 builds microbundles, PL bundles, stable normal bundles, transversality, Pontryagin–Thom and
immersion theory. Layer 3 builds spherical fibrations, the classifying spaces `BO → BPL → BG`, their
fibres and the smoothing theory of PL manifolds. Layer 4 sets up Poincaré complexes and the Spivak
normal fibration, and Layer 5 normal maps and normal invariants. Layer 6 is surgery below the
middle dimension. Layer 7 defines the decorated L-groups. Layer 8 constructs the surgery
obstruction, and Layer 9 proves realization and the π-π theorem. Layer 10 assembles the surgery
exact sequence. Layer 11 computes the homotopy of `G/PL`. Layer 12 proves Shaneson's splitting,
and Layer 13 classifies PL homotopy tori.

## Conventions

- **Categories.** CAT is Diff or PL. A smooth manifold is a Mathlib `ChartedSpace` with
  `IsManifold (𝓡 n) ⊤` (or `𝓡∂ n` with boundary). A PL manifold is a charted space with
  `HasGroupoid M (TauCeti.PLGroupoid I)`, as in GeometricTopology §1.6. No bundled manifold record
  is introduced. Manifolds are Hausdorff and second countable. Compact means compact with possibly
  nonempty boundary; closed means compact with empty boundary. A smooth manifold is a PL manifold
  through its Whitehead triangulation, unique up to PL homeomorphism (GeometricTopology §11.3).
- **Dimensions.** `n` is the dimension of the source manifold of a normal map. Every geometric
  theorem states its own dimension bound; there is no global bound.
- **Group rings and involutions.** `ℤ[π]` is Mathlib's `MonoidAlgebra ℤ π`. An orientation character
  is a homomorphism `w : π → ℤˣ`. The w-twisted involution is `Σ n_g g ↦ Σ n_g w(g) g⁻¹`, an
  anti-automorphism of order two. This is the involution of Ranicki (*Algebraic L-theory and
  topological manifolds*, Example 1.4). Modules are left modules; free modules have row vectors, and
  a matrix A acts by `x ↦ xA`. The dual of a left module P is `P* = Hom(P, R)`, made a left module
  through the involution: `(r·f)(x) = f(x) r̄`. For a matrix A, `A*` is the conjugate transpose,
  Mathlib's `Matrix.conjTranspose` for the `star` of the involution.
- **Signs.** `ε ∈ {+1, −1}`. In dimension `2k` and `2k + 1` the forms and formations are
  `(−1)^k`-quadratic, so `L_n` and `L_(n+4)` are the same group by definition. Four-periodicity of
  Ranicki's chain-level groups is a theorem (§7.5).
- **Decorations.** For a ring with involution R, a decoration is a subgroup `X ⊆ K₁(R)` that
  contains the class of `−1` and is closed under the involution of §7.1. `K₁` is Tau Ceti's
  `TauCeti.AlgebraicK1`. For `R = ℤ[π]`, the decoration `s` is the subgroup generated by the classes
  of the units `±g`, `g ∈ π`, so that `K₁(ℤ[π])/s` is the Whitehead group `Wh(π)` of §0.1; the
  decoration `h` is all of `K₁(R)`. The decoration `p` uses
  finitely generated projective modules (§7.4). Over `ℤ[ℤ^r]` the three agree (§12.3).
- **Fundamental groups and orientation characters.** A Poincaré complex X is connected with a base
  point; `π = π₁(X)` is Mathlib's `FundamentalGroup`, and `w = w₁(X)` is the character by which
  loops act on the orientation local system. For a manifold this is the orientation character of
  AlgebraicTopology §6.3. L-groups of a disconnected target are the sums over its components.
- **Stable objects.** Stable bundles and fibrations are taken over finite CW complexes or compact
  polyhedra and are colimits along stabilization by trivial summands. `BO` is TopologicalKTheory
  T1.6a's stable real Grassmannian, and `O` its stable orthogonal group with `ΩBO ≃ O`
  (TopologicalKTheory T7.1). `BPL` and `BG` are constructed in §§2.1 and 3.1; the maps
  `BO → BPL → BG` and the fibres of §3.2 are actual maps and homotopy fibres, not spaces with
  prescribed homotopy groups. The stable stems are `π^s_n = colim_k π_(n+k)(S^k)`
  (GeneralizedCohomology §2.5).
- **Structure sets.** `S^s_CAT(X)` and `S^h_CAT(X)` are defined in §10.1 following Wall (§10 of the
  second edition, whose page numbers are used throughout): two homotopy equivalences `f : M → X`
  and `f′ : M′ → X` represent the same element when there is a CAT isomorphism `g : M → M′` with
  `f′ ∘ g` homotopic to f, relative to the boundary in relative problems.
- **Normal invariants.** `T_CAT(X)` is the set of normal bordism classes of degree-one CAT normal
  maps to X (§5.1). Its identification with `[X, G/CAT]` when X is a CAT manifold (§5.3) uses the
  identity of X as base point.

## Layer 0: Whitehead torsion and the smooth s-cobordism theorem

Surgery up to simple homotopy equivalence uses the Whitehead group, the torsion of a homotopy
equivalence of finite complexes and the smooth s-cobordism theorem. This layer states them as far
as the later layers use them. They belong in WhiteheadTorsionAndSCobordism: §0.1 in its Layer 1,
§0.2 in its Layer 2, §0.3 in its Layer 3 and §0.4 in its Layer 5. Lück, *A basic introduction to
surgery theory*, is cited in the author's version of 27 October 2004, by its numbering and
printed pages.

### 0.1 The Whitehead group

For a group π, define `Wh(π)` as the quotient of `K₁(ℤ[π])` by the subgroup generated by the
classes of the `1 × 1` matrices `(±g)`, `g ∈ π`, and `K̃₁(R)` as the quotient of `K₁(R)` by the
class of `(−1)` (Lück, §2.1, pp. 24–25). Prove:

- **Functoriality.** A homomorphism `φ : π → π′` induces `φ_* : Wh(π) → Wh(π′)` through the map of
  `K₁` of the ring map `ℤ[φ]`, which sends `±g` to `±φ(g)`; `id_* = id` and
  `(ψ ∘ φ)_* = ψ_* ∘ φ_*`.
- **Inner automorphisms act trivially.** Conjugation by `h ∈ π` induces the identity of `Wh(π)`: on
  matrices it is conjugation by the invertible matrix `hI`, which is trivial in `K₁`. Hence the
  groups `Wh(π₁(Y, y))` of a path-connected space Y are identified along paths by isomorphisms that
  do not depend on the path, and `Wh(π₁Y)` needs no base point (Lück, §2.2, p. 31).
- **The trivial group.** `Wh(1) = 0`, since `K₁(ℤ) = {±1}`.
- **Free abelian groups.** `Wh(T) = 0` for a free abelian group T of finite rank, since
  `K₁(ℤ[T])` consists of the classes of the units `±t`, `t ∈ T` (Bass, Heller and Swan, *The
  Whitehead group of a polynomial extension*, Publ. Math. IHÉS 22 (1964), Theorems 1 and 2,
  pp. 62–63, and the corollaries on p. 63). Route: for `ℤ[ℤ^r] = A[t, t⁻¹]` with
  `A = ℤ[ℤ^(r−1)]`, GeneralAlgebraicKTheory §10.5 gives `K₁(A[t, t⁻¹]) ≅ K₁(A) ⊕ K₀(A) ⊕ NK₁(A)²`;
  Bass, Heller and Swan's Theorem 1 gives `NK₁(A) = 0` for the left regular ring A, and
  GeneralAlgebraicKTheory §10.12a gives `K₀(A) = ℤ · [A]`, whose image is spanned by `[t]`; induct
  on r.
- **Products with ℤ.** For every group π,
  `Wh(π × ℤ) ≅ Wh(π) ⊕ K̃₀(ℤ[π]) ⊕ NK₁(ℤ[π]) ⊕ NK₁(ℤ[π])`, where `K̃₀(ℤ[π])` is the quotient of
  `K₀(ℤ[π])` by the classes of free modules. Route: apply GeneralAlgebraicKTheory §10.5 to
  `R = ℤ[π]` and `ℤ[π × ℤ] = R[t, t⁻¹]`; the trivial units `±g tᵏ` have classes `[±g] + k[t]`,
  and `[t]` spans the image, in the summand `K₀(R)`, of the classes `ℤ · [R]` of free modules.

*Needs:* AlgebraicKTheory §§1.3, 2.1 and 2.3; GeneralAlgebraicKTheory §§10.5 and 10.12a; Mathlib
`MonoidAlgebra`, `MonoidAlgebra.mapDomainRingHom`.

**Checks.**

- For `π = ℤ/2 = {1, t}`, the determinant `K₁(ℤ[π]) → ℤ[π]ˣ` sends `[t]` to `t ∉ {±1}`, so `[t]` is
  nonzero in `K̃₁(ℤ[π])`, while it is zero in `Wh(π)`: dividing by the class of `−1` alone does not
  give the Whitehead group.
- For `π = 1` the formula for products with ℤ gives `Wh(ℤ) = Wh(1) ⊕ K̃₀(ℤ) ⊕ NK₁(ℤ)² = 0`,
  since projective ℤ-modules are free and ℤ is regular, in agreement with the free abelian case.

### 0.2 Torsion of based free chain complexes

Let R be a ring with invariant basis number; every `ℤ[π]` is one, through the augmentation to ℤ.
For a finite contractible chain complex C of finitely generated free left R-modules with ordered
bases, choose a chain contraction γ, so that `dγ + γd = id`, and define
`τ(C) = [(d + γ)_odd] ∈ K̃₁(R)`, the class of the matrix of `d + γ` from the sum of the odd terms to
the sum of the even terms. For a chain homotopy equivalence `f : C → D` of finite based free
complexes, define `τ(f)` as the torsion of its mapping cone with the concatenated bases (Lück,
Definition 2.6 and (2.7)–(2.8), p. 28). Prove:

- `(d + γ)_odd` is invertible, and `τ(C)` does not depend on γ (Lück, p. 28).
- **Sum formula.** For a map of short exact sequences of finite based free complexes, each basis in
  the middle the image of the basis on the left followed by lifts of the basis on the right, if two
  of the three vertical maps f, g, h are chain homotopy equivalences then so is the third, and
  `τ(f) − τ(g) + τ(h) = 0` (Lück, Lemma 2.9(1), p. 29).
- **Homotopy and composition.** Chain homotopic equivalences have equal torsion, and
  `τ(g ∘ f) = τ(g) + τ(f)` (Lück, Lemma 2.9(2)–(3), p. 29).
- **Group rings.** Over `ℤ[π]`, bases given up to order, signs and translation by elements of π
  give a torsion in `Wh(π)`. A chain homotopy equivalence of such complexes is simple when its
  torsion in `Wh(π)` is zero.

*Needs:* §0.1; AlgebraicKTheory §§1.1–1.3 and 2.1; Mathlib `ChainComplex`, `ModuleCat`,
`Module.Basis`, `Homotopy`, `HomologicalComplex.homotopyCofiber`.

**Checks.**

- The complex `R --a--> R` in degrees 1 and 0, a a unit, has `τ = [a]`: with `γ₀ = a⁻¹` the map
  `(d + γ)_odd` is d itself. The inverse convention gives `[a⁻¹]`, and for `R = ℚ` and `a = 2` the
  two differ in `K̃₁(ℚ) = ℚˣ/{±1}`.
- `ℤ --2--> ℤ` is not contractible, its homology being `ℤ/2` in degree 0, and has no torsion.

### 0.3 Whitehead torsion of homotopy equivalences

For a homotopy equivalence `f : X → Y` of connected finite CW complexes, made cellular, lift f to
the universal covers and define `τ(f) ∈ Wh(π₁Y)` as the torsion (§0.2) of the induced chain
homotopy equivalence of cellular chain complexes of free left `ℤ[π₁Y]`-modules, based by a lift
and an orientation of each cell; for a disconnected Y take the sum over the components (Lück,
(2.12) and Definition 2.13, p. 31). For a finite CW pair `(K, L)` with K connected whose inclusion
is a homotopy equivalence, `τ(K, L) ∈ Wh(π₁K)` is the torsion of the inclusion, which by the sum
formula of §0.2 is the torsion of the acyclic based complex `C_*(K̃, L̃)`. A homotopy equivalence
of finite CW complexes is simple when its torsion is zero; by Whitehead's theorem these are the
maps homotopic to finite composites of elementary expansions and collapses (Lück, Definition 2.17,
p. 34, and Theorem 2.21, p. 37), a characterization the later layers do not use. Prove that `τ(f)`
does not depend on the cellular approximation, the lifts, the orientations or the base points,
and the formulas (Lück, Theorem 2.1(1)–(4), pp. 23–24):

- **Sum formula** for homotopy equivalences of cellular pushouts of finite CW complexes.
- **Homotopy invariance and composition.** Homotopic equivalences have equal torsion, and
  `τ(g ∘ f) = g_* τ(f) + τ(g)`.
- **Product formula.** For homotopy equivalences `f : X′ → X` and `g : Y′ → Y` of connected finite
  CW complexes, `τ(f × g) = χ(X) · j_* τ(g) + χ(Y) · i_* τ(f)`, where `i : X → X × Y` and
  `j : Y → X × Y` are the inclusions at base points.
- **Subdivision.** A subdivision of a finite simplicial complex has torsion zero, and so has a PL
  homeomorphism of compact polyhedra. Route: induction over the simplices with the sum formula,
  each term being the torsion of a homotopy equivalence of contractible complexes, which lies in
  `Wh(1) = 0`.

*Needs:* §§0.1–0.2; AlgebraicTopology §§4.1–4.3, 4.5, 5.8 and 7.1–7.3; Tau Ceti
`TauCeti.cwComplexPreimage`; Mathlib `Topology.CWComplex`, `IsCoveringMap`.

**Checks.**

- The identity of a finite CW complex has torsion zero, and a homotopy equivalence of simply
  connected complexes has torsion in `Wh(1) = 0`.
- For P the circle, `χ(P) = 0`, so `f × id_P` has torsion zero for every f; for P the 2-sphere it
  has torsion `2 i_* τ(f)`.

### 0.4 The smooth s-cobordism theorem

A smooth h-cobordism `(W; M₀, M₁)` is a compact connected smooth manifold W whose boundary is the
disjoint union of closed manifolds `M₀` and `M₁`, both inclusions being homotopy equivalences. Its
torsion `τ(W, M₀) ∈ Wh(π₁W)` is that of §0.3 for a smooth triangulation of the pair; by the
uniqueness of smooth triangulations up to PL homeomorphism (GeometricTopology §11.3) and the
subdivision formula of §0.3 it does not depend on the triangulation. The relative form allows
`∂W = M₀ ∪ (∂M₀ × [0, 1]) ∪ M₁` with a fixed product structure on the vertical part, a cornered
triad of CerfTheory §1.3. Prove the smooth s-cobordism theorem: if `dim W ≥ 6`, then W is
diffeomorphic to `M₀ × [0, 1]` by a diffeomorphism that is the identity on `M₀` (and on the vertical
part) exactly when `τ(W, M₀) = 0` (Kervaire, *Le théorème de Barden–Mazur–Stallings*, Théorème,
p. 32; Lück, Theorem 1.1, p. 1; both treat closed oriented `M₀`). Route: an ordered handle
decomposition of W on `M₀` (CerfTheory §§3.2a and 3.5); its handle chain complex of free
`ℤ[π₁W]`-modules, based by lifts and orientations of the cores, with differential the equivariant
intersection numbers of attaching spheres with belt spheres in the universal cover, isomorphic as a
based complex to the cellular complex of the universal cover relative to the preimage of `M₀`;
trading to handles of two adjacent indices with the Whitney trick in the universal cover (Lück,
Normal Form Lemma 1.24, p. 16); realizing elementary row operations on the remaining matrix by
handle slides and changes of lifts, and stabilization by creating cancelling pairs, so that
`τ(W, M₀) = 0` lets all handles cancel (Lück, Lemma 1.27, p. 19). The argument runs in the universal
cover and needs no orientation of W, and in the relative form the handles stay away from the
vertical boundary (CerfTheory §1.2).

*Needs:* §§0.1–0.3; CerfTheory §§1.2, 1.3, 3.1, 3.2, 3.2a and 3.5; GeometricTopology §§1.3, 1.5,
3.3 and 11.3; AlgebraicTopology §§4.1–4.3.

**Checks.**

- For `M₀ × [0, 1]` with no handles the handle complex is zero and `τ = 0`. Creating a cancelling
  pair adds a summand `ℤ[π] --(±g)--> ℤ[π]` of torsion `[±g]`, which is zero in `Wh(π)` and, for
  `π = ℤ/2` and `g = t`, nonzero in `K̃₁(ℤ[π])` (§0.1): the torsion is a diffeomorphism invariant
  only in `Wh(π)`.
- For `π₁W` trivial or free abelian, `Wh(π₁W) = 0` (§0.1), so every such h-cobordism of dimension
  at least six is a product.

### Dependencies

Layer 0 uses AlgebraicKTheory §§1.1–1.3, 2.1 and 2.3, GeneralAlgebraicKTheory §§10.5 and 10.12a,
AlgebraicTopology §§4.1–4.3, 4.5, 5.8 and 7.1–7.3, CerfTheory §§1.2, 1.3, 3.1, 3.2, 3.2a and 3.5
and GeometricTopology §§1.3, 1.5, 3.3 and 11.3.

## Layer 1: PL topology for surgery

GeometricTopology §1.6 gives PL manifolds through charts, PL maps and PL inverses, and
GeometricTopology §11.3 combinatorial triangulations and Whitehead triangulations of smooth
manifolds. This layer adds the PL techniques that surgery uses. Results taken from
Rourke–Sanderson, *Introduction to piecewise-linear topology* (Springer, 1972), are cited by
chapter.

### 1.1 Polyhedra, PL embeddings and general position

Define compact polyhedra in a PL manifold as images of finite simplicial complexes under PL
embeddings. A PL embedding is an injective PL map that is a PL homeomorphism onto its image, with
the PL inverse of GeometricTopology §1.6. A PL embedding of a PL manifold in codimension at least
three is locally flat, and in codimension two it need not be, by GeometricTopology §2.1 (the PL
criterion by codimension, through Zeeman's unknotting theorem). Prove general position
(Rourke–Sanderson, Chapter 5). A PL map `f : P → M` from a compact polyhedron of dimension p to a
PL manifold of dimension m is homotopic, by an arbitrarily small homotopy, to a PL map whose
singular set has dimension at most `2p − m`. Two compact polyhedra of dimensions p and q can be
moved by an ambient PL isotopy to meet in dimension at most `p + q − m`. Consequently if `2p < m`
every map `P → M` is homotopic to a PL embedding, and if `2p = m` to a PL map whose singularities
are finitely many double points in the interior at which the two sheets meet transversely.

*Needs:* GeometricTopology §§1.6, 2.1 and 11.3.

**Checks.**

- The curves `S¹ × {1}` and `{1} × S¹` in `T²` (`p = q = 1`, `m = 2`) cannot be isotoped apart,
  since their homological intersection number is one; general position makes them meet in finitely
  many points, matching the bound `p + q − m = 0`.

### 1.2 Regular neighbourhoods and collars

For a compact polyhedron P in the interior of a PL manifold M, define regular neighbourhoods as
second derived neighbourhoods in a triangulation of M in which P is a full subcomplex. Prove
existence, uniqueness up to ambient PL isotopy fixing P, that a regular neighbourhood collapses to
P, and that a regular neighbourhood of a collapsible polyhedron in a PL m-manifold is a PL m-ball
(Rourke–Sanderson, Chapter 3). Prove the relative version for a polyhedron meeting `∂M` in a
subpolyhedron, the annulus theorem for nested regular neighbourhoods, and the existence and
uniqueness of PL collars on the boundary of a PL manifold (Rourke–Sanderson, Chapters 2 and 3).

*Needs:* §1.1; GeometricTopology §11.3.

**Checks.**

- A regular neighbourhood of a PL embedded circle in a PL 3-manifold is a solid torus or a solid
  Klein bottle, and both occur: the core circle of a solid Klein bottle has the solid Klein bottle
  as its regular neighbourhood.
- Collapsibility cannot be weakened to contractibility. Mazur's contractible 4-manifold is a
  regular neighbourhood of a contractible 2-dimensional spine in itself, and its boundary is not
  simply connected, so it is not a ball.

### 1.3 PL handle decompositions and the Whitney trick

Define PL handles `Dᵏ × D^(m−k)` attached along PL embeddings `∂Dᵏ × D^(m−k) → ∂N`. Prove that
every compact PL manifold, relative to a compact PL submanifold of its boundary, has a handle
decomposition with handles attached in order of increasing index (Rourke–Sanderson, Chapter 6).
For a compact PL cobordism `(W; M₀, M₁)` with W connected, define the handle chain complex, a
based complex of free `ℤ[π₁W]`-modules, and identify it up to simple chain equivalence with the
cellular chains of the universal cover relative to the preimage of `M₀`. Prove handle
cancellation, handle trading and handle slides in the PL category. Prove the Whitney trick in the
following three forms, the first two for PL submanifolds with PL Whitney discs, the third for
immersions in either category, with PL or smooth Whitney discs.

- Pairs of intersection points. Let M be a connected PL manifold of dimension `m = p + q ≥ 5`
  with `p ≥ 2` and `q ≥ 3`, and P and Q closed connected locally flat PL submanifolds of the
  interior of M of dimensions p and q, meeting transversely in finitely many points; if `p = 2`,
  suppose that `π₁(M ∖ Q) → π₁(M)` is injective. Let x and y be points of `P ∩ Q` joined by arcs
  α in P and β in Q that meet `P ∩ Q` only at x and y, such that the loop `α ∪ β` is
  null-homotopic in M and the intersection signs at x and y, for orientations of P along α, of Q
  along β and of M along `α ∪ β`, are opposite. Then an ambient PL isotopy of M, supported near a
  Whitney disc bounded by `α ∪ β` and fixed near the other points of `P ∩ Q`, moves P to meet Q in
  `(P ∩ Q) ∖ {x, y}`. The route is Milnor's construction of the Whitney disc and the Whitney move
  in the smooth category (*Lectures on the h-cobordism theorem*, §6, Theorem 6.6, p. 71).
- Vanishing equivariant intersection number. Suppose in addition that P and Q are orientable and
  that the images of `π₁P` and `π₁Q` in `π₁M` are trivial. Choose lifts P̃ and Q̃ to the universal
  cover M̃ and orientations of P̃, Q̃ and M̃, and put `λ(P̃, Q̃) = Σ_(g ∈ π₁M) (P̃ · g⁻¹Q̃) g` in
  `ℤ[π₁M]`, with `P̃ · g⁻¹Q̃` the integral intersection number. If `λ(P̃, Q̃) = 0`, an ambient PL
  isotopy of M makes P and Q disjoint: the points of `P ∩ Q` pair off with opposite signs and equal
  group elements, and each pair satisfies the hypotheses of the first form, the arcs lifting to P̃
  and to a translate of Q̃ (Lück, proof of the Homology Lemma 1.22, pp. 14–15, in the smooth
  category).
- Pairs of double points. Let `f : N → M` be a CAT immersion, CAT = PL or Diff, of a closed
  connected k-manifold in a CAT manifold of dimension 2k, `k ≥ 3`, with finitely many double points,
  each transverse. Let d and e be double points, and suppose there are disjoint arcs `u₀` and `u₁`
  in N, `u₀` from a preimage of d to a preimage of e and `u₁` between the other two preimages,
  meeting the preimages of double points only at their ends, such that `f ∘ u₀` and `f ∘ u₁` are
  homotopic relative to their end points and the signs of d and e, with the sheet through `u₀` taken
  first and for orientations of N along `u₀` and `u₁` and of M along `f(u₀ ∪ u₁)`, are opposite.
  Then f is regularly homotopic to an immersion whose double points are those of f other than d
  and e, by composing f near `u₀` with an ambient isotopy supported near a Whitney disc bounded by
  `f(u₀ ∪ u₁)` (Lück, proof of Theorem 4.8, pp. 84–85, in the smooth category).

In each form the Whitney disc is embedded by general position because `2·2 < m`. Its interior
misses P because `2 + p < m`, misses Q because `2 + q < m` when `p ≥ 3` and by the hypothesis on
`π₁(M ∖ Q)` when `p = 2`, and misses `f(N)` because `2 + k < 2k`. The PL route is the smooth
argument carried out with PL discs, general position (§1.1) and regular neighbourhoods (§1.2); the
smooth route of the third form uses transversality (TangentialBordism §2.1), tubular neighbourhoods
(GeometricTopology §1.5) and isotopy extension (GeometricTopology §3.3).

The handle API is the PL form of CerfTheory §3.2a and of the smooth handle chain complex: the same
ordered decompositions, attaching and belt spheres, and based handle complex, now with PL
attaching maps.

*Needs:* §§0.2 and 1.1–1.2; CerfTheory §3.2a; AlgebraicTopology §4.3; TangentialBordism §2.1;
GeometricTopology §§1.5 and 3.3.

**Checks.**

- A decomposition of `D^m` with one 0-handle has handle complex `ℤ` in degree 0; introducing a
  cancelling pair of a 1-handle and a 2-handle adds the elementary complex `ℤ → ℤ` given by `1`,
  whose torsion is zero.
- The bound `m ≥ 5` is used: in dimension four the Whitney disc can meet the two submanifolds, and
  the trick fails.
- Connectedness is used: in `S³ × S³` let P be `S³ × a` together with `S³ × b` with the reversed
  orientation, and `Q = c × S³`. The two points of `P ∩ Q` have opposite signs, but no arc in P
  joins them, and no isotopy separates P from Q, since `[S³ × a] · [Q] = 1`.

### 1.4 The PL h- and s-cobordism theorems

Prove the PL s-cobordism theorem. Let `(W; M₀, M₁)` be a compact connected PL h-cobordism with
`dim W ≥ 6`. Then W is PL homeomorphic to `M₀ × [0, 1]` relative to `M₀` exactly when `τ(W, M₀) = 0`
in `Wh(π₁W)`. For a closed connected PL manifold `M₀` of dimension at least five, every element of
`Wh(π₁M₀)` is the torsion of an h-cobordism on `M₀`, and two h-cobordisms on `M₀` are PL
homeomorphic relative to `M₀` exactly when their torsions agree. The relative form allows
`∂W = M₀ ∪ (∂M₀ × [0, 1]) ∪ M₁` with a product structure on the vertical part. Route: §1.3's handle
decomposition, trading to two adjacent indices, the PL Whitney trick, and the algebraic reduction of
the smooth case (Lück, Normal Form Lemma 1.24, p. 16, and Lemma 1.27, p. 19; for uniqueness, the
gluing argument on p. 33 with the gluing formula of Lemma 2.16(1), p. 32, which follows from §0.3),
whose arguments use only the handle moves and the based handle complex (Rourke–Sanderson, Chapter 6,
for the simply connected PL h-cobordism theorem; Kervaire, *Le théorème de Barden–Mazur–Stallings*,
Comment. Math. Helv. 40 (1965), for the torsion). Deduce the PL h-cobordism theorem for groups with
`Wh(π) = 0`, in particular for free abelian groups (§0.1).

*Needs:* §§0.1–0.3 and 1.3.

**Checks.**

- The product `M₀ × [0, 1]` has torsion zero.
- The dimension bound is needed: Wall records an argument of Siebenmann and Hsiang showing that
  the s-cobordism theorem fails for PL s-cobordisms of `T³` or of `T⁴`, that is, in at least one
  of the dimensions four and five (Wall, §15A, p. 236).

### 1.5 The Alexander trick and the PL Poincaré conjecture in dimensions at least six

Prove the Alexander trick: every PL homeomorphism of `S^(m−1)` extends conewise to a PL
homeomorphism of `D^m`, and every PL homeomorphism h of `D^m` that is the identity on the boundary
is PL isotopic to the identity relative to the boundary (Lurie, *Topics in geometric topology*,
lecture notes, MIT 18.937, 2009, Lecture 22, Theorem 3). Route: with `D^m = [−1, 1]^m` and the
maximum norm, put `h_t(x) = t·h(x/t)` for `|x| ≤ t` and `h_t(x) = x` otherwise; on
`{(x, t) : |x| ≤ t}` the map `(x, t) ↦ (h_t(x), t)` is the cone from `(0, 0)` on h over
`D^m × 1`, it agrees with the identity where `|x| = t` because h fixes `∂D^m`, and so it is a
level-preserving PL homeomorphism from the identity to h. Prove the PL Poincaré conjecture for
`m ≥ 6`: a closed PL m-manifold homotopy equivalent to `S^m` is PL homeomorphic to `S^m`. Route:
remove the interiors of two disjoint PL balls (§1.2) to obtain a simply connected h-cobordism of
dimension m (Seifert–van Kampen, Hurewicz and Whitehead from AlgebraicTopology §§1.4, 8.3 and
8.5), apply §1.4 with `Wh(1) = 0`, and cone off the boundary by the Alexander trick. Prove the
relative form: a compact contractible PL m-manifold W, `m ≥ 6`, with a PL homeomorphism
`∂W → S^(m−1)`, is PL homeomorphic to `D^m` by a homeomorphism extending the given one.

*Needs:* §§0.1, 1.2 and 1.4; AlgebraicTopology §§1.4, 8.3 and 8.5.

**Checks.**

- The conewise extension of the antipodal map of `S^(m−1)`, triangulated as the boundary of the
  cross-polytope, is `x ↦ −x` on `D^m`.
- The smooth analogue of the Alexander trick fails: the conewise extension of a diffeomorphism of
  `S^(m−1)` is in general only a PL homeomorphism of `D^m`, smooth away from the cone point. The
  groups `Γ_m` measure this failure.

### Dependencies

Layer 1 uses §§0.1–0.3, GeometricTopology §§1.5, 1.6, 2.1, 3.3 and 11.3, AlgebraicTopology §§1.4,
4.3, 8.3 and 8.5, CerfTheory §3.2a and TangentialBordism §2.1.

## Layer 2: microbundles, PL bundles, transversality and immersions

### 2.1 Microbundles, PL microbundles and their classifying spaces

Define Milnor's microbundles over a space B: a space E with maps `i : B → E` and `j : E → B`,
`j ∘ i = id`, locally trivial as a germ near `i(B)` with fibre the germ of `(ℝⁿ, 0)`. Morphisms are
germs of maps near the zero section (Milnor, *Microbundles I*, Topology 3 (1964), §2). This roadmap
owns the microbundle carrier: a microbundle is the general topological notion above, and a PL
microbundle over a polyhedron is one whose total space germ, zero section, projection and local
trivializations are PL. The group `TOP(n)`, its classifying space and the map `BPL → BTOP` are
built by TopologicalManifolds on this same carrier.

Define the tangent microbundle of a manifold, `M → M × M → M` with the diagonal, and prove that it
is a PL microbundle when M is PL (Milnor, *Microbundles I*, §2). Define `PL(n)` as the simplicial
group of germs at 0 of PL homeomorphisms of `(ℝⁿ, 0)` and `BPL(n)` as its classifying space
(realization from AlgebraicTopology §4.7). Prove the Kuiper–Lashof theorem: every PL microbundle of
fibre dimension n over a polyhedron contains a PL `ℝⁿ`-bundle, unique up to isomorphism
(Kuiper–Lashof, *Microbundles and bundles I*, Invent. Math. 1 (1966)). Hence isomorphism classes of
PL microbundles over a compact polyhedron P correspond to `[P, BPL(n)]`. Define stabilization
`BPL(n) → BPL(n + 1)`, the colimit `BPL`, Whitney sum, and the map `BO(n) → BPL(n)` sending a vector
bundle to its Whitehead-triangulated total space (GeometricTopology §11.3, with Lashof–Rothenberg's
triangulation of vector bundles).

*Needs:* GeometricTopology §§1.6 and 11.3; TopologicalKTheory §T1.6a; AlgebraicTopology §§4.7 and
8.8.

**Checks.**

- The product microbundle `B × ℝⁿ` is a PL microbundle over every polyhedron B, classified by a
  constant map.
- The tangent microbundle of the boundary of the 3-simplex, a PL 2-sphere, is stably trivial and
  not trivial, since its Euler number is 2.

### 2.2 Stable normal PL bundles

Prove that every compact PL manifold `M^m` has a PL embedding in `ℝ^(m+k)` for `k ≥ m + 1` (§1.1
with `2m < m + k`), unique up to PL isotopy for `k ≥ m + 2`. Prove that after adding a trivial
summand such an embedding has a normal PL microbundle, unique up to stable isomorphism
(Haefliger–Wall, *Piecewise linear bundles in the stable range*, Topology 4 (1965)). Its stable
class `ν_M` is the stable inverse of the tangent PL microbundle. For a smooth manifold the PL stable
normal bundle is the image of the smooth one under `BO → BPL`. Prove the relative versions for
manifolds with boundary and manifold triads, the normal bundle of `∂M` being the restriction.

*Needs:* §§1.1, 1.2 and 2.1; TangentialBordism §5.1.

**Checks.**

- For `M = S^m` with the boundary-of-a-simplex PL structure the stable normal bundle is trivial.
- `ℂP²` has stable normal bundle with `w₂ ≠ 0`; Stiefel–Whitney classes are defined for PL bundles
  through the Thom class, so its PL normal bundle is not trivial either.

### 2.3 PL transversality

Prove PL transversality. Let ξ be a PL `ℝᵏ`-bundle over a compact polyhedron B with Thom space
`T(ξ)`, and `f : M → T(ξ)` a map from a compact PL manifold that is already transverse to the zero
section near `∂M`. Then f is homotopic relative to `∂M` to a map transverse to the zero section,
and `N = f⁻¹(B)` is a locally flat PL submanifold of codimension k whose normal PL bundle is
`(f|N)*ξ` (Williamson, *Cobordism of combinatorial manifolds*, Ann. of Math. 83 (1966), §1;
Rourke–Sanderson, *Block bundles I*, Ann. of Math. 87 (1968), for the block-bundle version). The
smooth case is TangentialBordism §2.1. Prove transversality of a map to a manifold along a
submanifold with trivial normal bundle, in particular along a coordinate subtorus of a torus.

*Needs:* §§2.1–2.2; TangentialBordism §2.1.

**Checks.**

- The constant map to the base point of `T(ξ)` is transverse with empty preimage.
- For ξ the trivial line bundle over a point, `T(ξ) = S¹`; a PL map `S¹ → S¹` of degree d made
  transverse has at least `|d|` preimage points of the zero section, with signed count d.

### 2.4 Pontryagin–Thom for normal maps

For a finite simplicial complex X with a stable CAT bundle ν of rank k, define the bordism group
`Ω_m(X, ν)` of triples `(M, φ, F)`: M a closed CAT m-manifold, `φ : M → X`, and F a stable
trivialization of `τ_M ⊕ φ*ν` (Wall, §1, p. 10). Prove Wall's Lemma 10.1A: the Pontryagin–Thom
construction gives a natural isomorphism `Ω_m(X, ν) ≅ π_(m+k)(T(ν))` for k large (Wall, §10,
pp. 107–108). When X is a Poincaré complex with `w₁(ν) = w₁(X)`, identify the degree of φ with the
image of the class under the Hurewicz map and the Thom isomorphism
`H_(m+k)(T(ν)) ≅ H_m(X; ℤ^w)`. Prove the relative forms, Lemmas 10.1B and 10.1C. Route: the
embedding of M in `ℝ^(m+k)` (§2.2), whose normal bundle F identifies with `φ*ν`, for the forward
map, and transversality (§2.3) for the inverse. The smooth case is TangentialBordism §§5.1–5.5
applied to ν.

*Needs:* §§2.2–2.3; TangentialBordism §§5.1–5.5; AlgebraicTopology §6.3.

**Checks.**

- For X a point and ν trivial, `Ω_m(X, ν)` is stably framed bordism, and the correspondence is
  StringOrientation §2.3's identification `Ω^fr_m ≅ π^s_m`.
- For `X = S^m` with ν trivial, the identity of `S^m` with the framing of `S^m ⊂ ℝ^(m+1)`
  corresponds to a class whose Hurewicz image generates `H_m(S^m)`: it has degree one.

### 2.5 Immersions in the surgery range

Prove the immersion classification in the form Wall uses (Wall, §1, p. 11, the Proposition in the
proof of Theorem 1.1, after Haefliger). Let V and M be CAT manifolds, `v = dim V ≤ m = dim M`, and
suppose V has a handle decomposition with no handle of index greater than `m − 2`. Then regular
homotopy classes of immersions homotopic to a map `f : V → M` correspond bijectively, by the
derivative, to stable homotopy classes of stable bundle monomorphisms `τ_V → f*τ_M`. In the smooth
case this is the Smale–Hirsch theorem (Hirsch, *Immersions of manifolds*, Trans. Amer. Math. Soc.
93 (1959)). In the PL case it is the Haefliger–Poenaru theorem with PL microbundles
(Haefliger–Poenaru, *La classification des immersions combinatoires*, Publ. Math. IHÉS 23 (1964)).
Prove Whitney's normal form for immersions `S^q → M^(2q)` in general position (finitely many
transverse double points), and that introducing a local kink changes the number of double points by
one. For q even it changes the Euler number of the normal bundle by `±2`. For odd `q ≥ 3` that
Euler number is zero: the normal bundle is an orientable bundle of odd rank over the simply
connected `S^q`, so its Euler class is 2-torsion in `H^q(S^q; ℤ) = ℤ`.

*Needs:* §§1.1 and 2.1–2.2; GeometricTopology §1.5; TangentialBordism §2.1.

**Checks.**

- Immersions of `S¹` in `ℝ²` up to regular homotopy are classified by the turning number, an
  integer (Whitney–Graustein), while the stable count `π₁(O) = ℤ/2` sees only its parity. Here
  `S¹` has a handle of index `1 > m − 2 = 0`, so the hypothesis fails, and it is necessary.
- The figure-eight immersion of `S¹` in `ℝ²` has one double point and turning number 0, so it is
  not regularly homotopic to the embedded circle, whose turning number is ±1.

### Dependencies

Layer 2 uses Layer 1, GeometricTopology §§1.5, 1.6 and 11.3, TangentialBordism §§2.1 and 5.1–5.5,
TopologicalKTheory §T1.6a, StringOrientation §2.3 and AlgebraicTopology §§4.7, 6.3 and 8.8.

## Layer 3: spherical fibrations, classifying spaces and smoothing

### 3.1 Spherical fibrations and BG

Define `G_n` as the topological monoid of self homotopy equivalences of `S^(n−1)` in the
compact-open topology, compactly generated (AlgebraicTopology §4.8), and `BG_n` by the bar
construction. Define spherical fibrations, fibre homotopy equivalence, fibrewise join, Thom spaces
and Thom classes, and Stiefel–Whitney classes `w_i(ξ) = Φ⁻¹ Sq^i Φ(1)` through the mod 2 Thom
isomorphism Φ (TangentialBordism §4.3). Prove that `BG_n` classifies `S^(n−1)`-fibrations over CW
complexes up to fibre homotopy equivalence (Stasheff, *A classification theorem for fibre spaces*,
Topology 2 (1963)). Define `BG` as the colimit along fibrewise suspension, the map `BPL(n) → BG_n`
that deletes the zero section of a PL `ℝⁿ`-bundle, and `BO(n) → BPL(n) → BG_n` compatibly with
stabilization. Prove `π_i(BG) ≅ π^s_(i−1)` for `i ≥ 2` and `π₁(BG) = ℤ/2`. Define the stable
J-homomorphism `J : π_(i−1)(O) → π^s_(i−1)` as the map `π_i(BO) → π_i(BG)` under these
identifications and `π_i(BO) ≅ π_(i−1)(O)` (TopologicalKTheory T7.1). Prove that J is an
isomorphism `π₁(O) = ℤ/2 → π₁^s = ℤ/2`: the rotation loop of `SO(2)`, whose image generates
`π₁(O)`, goes to the class of the Hopf construction on the multiplication of the unit circle, the
Hopf map, whose stable class η generates `π₁^s` (StableHomotopyKTheory §7.1). Prove that in degree
three J agrees up to sign with the J of StringOrientation §2.3, which maps `π₃(O) = ℤ` onto
`π₃^s = ℤ/24` with kernel `24ℤ`.

*Needs:* §2.1; TopologicalKTheory §§T1.6a and T7.1; GeneralizedCohomology §2.5; StableHomotopyKTheory
§7.1; StringOrientation §2.3; TangentialBordism §4.3; AlgebraicTopology §§4.8 and 8.8.

**Checks.**

- `π₂(BG) = π₁^s = ℤ/2` and `π₂(BO) = π₁(O) = ℤ/2`, and J is an isomorphism there; `π₄(BG) =
  π₃^s = ℤ/24` and `π₄(BO) = ℤ`, and J is onto with kernel `24ℤ` (StringOrientation §2.3).
- `π₁(BG_n) = ℤ/2` for `n ≥ 2`, detected by the degree ±1 of a self map of `S^(n−1)`; a definition
  using only degree-one maps would give `BSG`, which is simply connected.

### 3.2 The fibres G/O, G/PL and PL/O, their group structures and the loop space G/PL

Define `G/O`, `G/PL` and `PL/O` as the homotopy fibres of `BO → BG`, `BPL → BG` and `BO → BPL`,
with the fibre sequence `PL/O → G/O → G/PL`. Prove that Whitney sum of bundles and fibrewise join of
spherical fibrations give homotopy associative and homotopy commutative H-space structures on `BO`,
`BPL` and `BG`, and that the maps between them are H-maps. Define a CAT reduction of a stable
spherical fibration ξ over a finite CW complex K as a pair `(ν, h)` of a stable CAT bundle and a
fibre homotopy equivalence `h : ν → ξ ⊕ εʳ`, up to stable equivalence, and write `R(ξ)` for the set
of reductions. Give `[K, G/CAT]` its group structure as Wall does (Wall, §10, pp. 112–113):
`[K, G/CAT]` is `R(ε)` for the trivial fibration ε, direct sum `R(ξ) × R(η) → R(ξ ⊕ η)` is
associative and commutative, and the inverse-bundle argument (choose a bundle τ with
`τ ⊕ ν ≅ εᵐ` and add the identity reduction of τ) gives inverses. Prove by the same argument that
when `R(ξ)` is nonempty it is a torsor for `R(ε) = [K, G/CAT]`, naturally in K.

Prove that `G/PL` is a loop space: there is a pointed space Y and a homotopy equivalence `G/PL ≃ ΩY`
(Boardman–Vogt, *Homotopy everything H-spaces*, Bull. Amer. Math. Soc. 74 (1968), cited by Wall,
§15A, p. 232). Route, not taken from Wall or Boardman–Vogt. Let `PL₀(n)` be the simplicial group of
PL homeomorphisms of `ℝⁿ` fixing the origin: its k-simplices are the PL homeomorphisms of
`Δᵏ × ℝⁿ` over `Δᵏ` that are the identity on `Δᵏ × 0`. Let `|PL₀(n)|` be its realization and
`F(n)` the monoid of based self homotopy equivalences of `Sⁿ = (ℝⁿ)⁺`. A homeomorphism of
`Δᵏ × ℝⁿ` over `Δᵏ` is proper, so it extends to a homeomorphism of `Δᵏ × Sⁿ` over `Δᵏ` fixing
`Δᵏ × ∞`. This one-point compactification `|PL₀(n)| → F(n)` sends product to smash product
strictly, since `(ℝⁿ × ℝᵐ)⁺ = (ℝⁿ)⁺ ∧ (ℝᵐ)⁺`, so it is a strict monoidal functor between the
symmetric monoidal topological categories with objects `n ∈ ℕ` and these automorphism spaces.
Rectify both to permutative categories and apply the Γ-space machine of GeneralizedCohomology §2.8.
By the group-completion theorem cited there the zeroth spaces are `ℤ × (colim B|PL₀(n)|)⁺` and
`ℤ × (colim BF(n))⁺`; the plus constructions do nothing, since both colimits are H-spaces under the
sum and hence simple. Prove that `colim B|PL₀(n)|` is the `BPL` of §2.1 and that `colim BF(n)` is
the `BG` of §3.1, compatibly with the maps from `BPL`. For the first, restriction to germs along
`Δᵏ × 0` is a homomorphism `PL₀(n) → PL(n)` to the germ group of §2.1, compatible with products.
`BPL₀(n) = B|PL₀(n)|` classifies PL `ℝⁿ`-bundles with zero section over compact polyhedra, and by
the Kuiper–Lashof theorem of §2.1 every PL microbundle contains such a bundle, unique up to
isomorphism. So the induced H-map `colim BPL₀(n) → BPL` is a bijection on `[P, −]` for every
compact polyhedron P; as both spaces are simple, taking P a sphere shows that it is a weak
equivalence. For the second,
`colim F(n) ≃ colim G(n)` by suspension of the unbased self-equivalences of `S^(n−1)`. Then `G/PL`
is the zeroth space of the fibre of the induced map of connective Ω-spectra, hence the loop space of
its first space. Only the existence of Y is used (§§13.1–13.2). The group structure of the previous
paragraph is not compared with the loop-space one; where both appear, on `[ΣK, G/PL]`, they agree
with the suspension structure by the Eckmann–Hilton argument.

Prove the extension lemma for tori. Let ΩY be a loop space, `k ≥ 0`, and `K ⊆ Tⁿ` a subcomplex
that is a union of coordinate subtori `T^A`, `A ⊆ {1, …, n}`, where `T^A` has coordinates outside A
equal to the base point; K contains the base point `T^∅`. Then restriction
`[Σᵏ(Tⁿ₊), ΩY] → [Σᵏ(K₊), ΩY]` is onto. Route, not taken from a source; Wall uses only its last
sentence.
Since `[Σᵏ(K₊), ΩY] = [Σ^(k+1)(K₊), Y]` and `Σ(X₊) ≃ ΣX ∨ S¹` naturally for based X, it suffices
that `ΣK → ΣTⁿ` has a left homotopy inverse. For each nonempty A compose the projection
`Tⁿ → T^A` with the collapse of the fat wedge of `T^A`, a map `Tⁿ → S^|A|`; suspend these maps and
add them with the co-H structure, to obtain `ΣTⁿ → ⋁_(A≠∅) S^(|A|+1)`. It is an isomorphism on
integral homology between simply connected complexes, because the cellular differentials of the
torus vanish, hence a homotopy equivalence. On K the components with `T^A ⊄ K` are constant, since
for `T^B ⊆ K` and `A ⊄ B` the image of `T^B` in `T^A` lies in the fat wedge. The remaining
components give a homology isomorphism of simply connected complexes, hence an equivalence, from
`ΣK` to the subwedge indexed by the nonempty A with `T^A ⊆ K`, because `H̃_*(K)` is free on the
cells `e^A ⊆ K`, `A ≠ ∅`. The projection of the full wedge onto that subwedge, a co-H map, followed
by the inverse equivalence, is the retraction. In particular `ΣTⁿ` is homotopy equivalent to a
wedge of `C(n, i)` spheres of dimension `i + 1`, `1 ≤ i ≤ n`.

*Needs:* §§2.1 and 3.1; GeneralizedCohomology §2.8; AlgebraicTopology §§4.4, 4.5 and 4.8.

**Checks.**

- `G/PL` is connected: `π₁(BPL) → π₁(BG)` is a bijection, both groups being `ℤ/2` detected by
  `w₁`.
- The loop-space hypothesis is used: the identity of `S¹ ∨ S¹`, the union of the two coordinate
  circles of `T²`, does not extend over `T²`, since the two generators of the free group
  `π₁(S¹ ∨ S¹)` do not commute; `S¹ ∨ S¹` is not an H-space.
- For `n = 2` and K one coordinate circle, every map `K → ΩY` extends over `T²` through the
  projection `T² → K`, as the lemma says.

### 3.3 Smoothing PL manifolds: PL/O and the groups Γ_i

Define `Γ_i` as the group of isotopy classes of orientation-preserving diffeomorphisms of `S^(i−1)`
modulo those that extend to diffeomorphisms of `D^i`. Define a smoothing of a PL manifold M as a
smooth structure on the underlying space whose Whitehead triangulation (GeometricTopology §11.3) is
PL compatible with M, and concordance of smoothings. Prove the Hirsch–Mazur classification: a PL
manifold M admits a smoothing exactly when its stable PL tangent bundle `M → BPL` lifts to BO, and
concordance classes of smoothings correspond bijectively to vertical homotopy classes of lifts, a
torsor for `[M, PL/O]` when nonempty (Hirsch–Mazur, *Smoothings of piecewise linear manifolds*, Ann.
of Math. Studies 80 (1974), Part I, with the Cairns–Hirsch product theorem for the step from `M × ℝ`
to M). Prove `π_i(PL/O) ≅ Γ_i` for `i ≥ 1` and that `PL/O` is connected, through smoothings of `S^i`
relative to a disc and the clutching description of `Γ_i` (Hirsch–Mazur, Part I; Munkres,
*Obstructions to the smoothing of piecewise-differentiable homeomorphisms*, Ann. of Math. 72
(1960)). Prove `Γ_i = 0` for `i ≤ 4`: `Γ₁ = Γ₂ = 0` because `Diff⁺(S⁰)` is trivial and `Diff⁺(S¹)`
is connected, `Γ₃ = 0` from Smale's `Diff(S²) ≃ O(3)`, and `Γ₄ = 0` from Cerf's theorem
(GeometricTopology §3.4; CerfTheory §5.3). Hence `PL/O` is 4-connected, `BO → BPL` is 5-connected,
and `G/O → G/PL` is an isomorphism on `π_i` for `i ≤ 4` and onto for `i = 5`. Deduce by obstruction
theory (AlgebraicTopology §8.9) that every PL manifold of dimension at most five admits a smoothing,
and that any two smoothings of a PL manifold of dimension at most four are concordant.

Define the first Pontryagin class of a stable PL bundle ξ over a CW complex K: lift `ξ` restricted
to the 5-skeleton to a stable vector bundle, which is possible since `BO → BPL` is 5-connected, and
take `p₁ ∈ H⁴(K^(5); ℤ) = H⁴(K; ℤ)` of the lift (CharacteristicClasses §3.3). Prove it is
independent of the lift, because any two lifts agree on the 4-skeleton and `H⁴(K) → H⁴(K^(4))` is
injective; that it is natural for cellular maps; that it is additive modulo 2-torsion; and that for
a PL manifold of dimension at most four it is `p₁` of the tangent bundle of any smoothing.

For `i ≥ 5` the identification of `Γ_i` with the Kervaire–Milnor group `Θ_i` and the vanishing of
`Γ₅` and `Γ₆` belong to TopologicalManifolds; this section uses only `i ≤ 4`.

*Needs:* §§2.1 and 3.2; GeometricTopology §§3.4 and 11.3; CerfTheory §5.3; TopologicalKTheory
§T1.6a; CharacteristicClasses §3.3; AlgebraicTopology §8.9.

**Checks.**

- The obstructions to smoothing M lie in `H^(i+1)(M; Γ_i)`, and the first group not shown to
  vanish here is `H⁶(M; Γ₅)`, which is zero when `dim M ≤ 5`.
- `p₁` of the stable PL tangent bundle of the boundary of the 5-simplex is 0, and for the PL
  manifold underlying `ℂP²` it is `3h²`, as for its smooth structure.
- Kervaire's closed PL 10-manifold admits no smoothing (Kervaire, *A manifold which does not admit
  any differentiable structure*, Comment. Math. Helv. 34 (1960)), so `PL/O` is not contractible and
  the vanishing range cannot be extended without the input of the second paragraph.

### 3.4 Low homotopy of G/O and G/PL

Compute `π_i(G/O)` for `i ≤ 6` from the exact sequence
`π_i(O) → π_i(G) → π_i(G/O) → π_(i−1)(O) → π_(i−1)(G)`, where `π_i(G) = π_i^s` for `i ≥ 1` and
`π₀(O) → π₀(G)` is the bijection of `{±1}`, with `π_i(O) = ℤ/2, ℤ/2, 0, ℤ, 0, 0, 0` for
`i = 0, …, 6` (TopologicalKTheory T7.1), the stems `π₁^s = π₂^s = ℤ/2` (StableHomotopyKTheory
§7.1), `π₃^s = ℤ/24` (StringOrientation §2.3), `π₄^s = π₅^s = 0` and `π₆^s = ℤ/2`
(StableHomotopyKTheory §7.36; Ravenel, *Complex cobordism and stable homotopy groups of spheres*,
2nd ed., the table after Definition 1.1.6, p. 3, and Theorem 3.2.11 with Corollary 3.2.12,
pp. 72–74) and the J of §3.1: `π_i(G/O) = 0, ℤ/2, 0, ℤ, 0, ℤ/2` for `i = 1, …, 6`. Here
`π₄(G/O) ≅ ℤ` maps isomorphically onto the kernel `24ℤ` of `J : π₃(O) = ℤ → π₃^s = ℤ/24`. By §3.3,
`π_i(G/PL) ≅ π_i(G/O)` for `i ≤ 4` and `π₅(G/PL) = 0`.

*Needs:* §§3.1–3.3; TopologicalKTheory §T7.1; StableHomotopyKTheory §§7.1 and 7.36;
StringOrientation §2.3.

**Checks.**

- `π₁(G/O) = 0`: `π₁(O) → π₁^s` is the isomorphism J of `ℤ/2`, and `π₀(O) → π₀(G)` is injective.
- `π₃(G/O) = 0`: J maps `π₃(O) = ℤ` onto `π₃^s = ℤ/24`, and `π₂(O) = 0`.

### Dependencies

Layer 3 uses Layers 1–2, TopologicalKTheory §§T1.6a and T7.1, StableHomotopyKTheory §§7.1 and 7.36,
StringOrientation §2.3, GeometricTopology §§3.4 and 11.3, CerfTheory §5.3, TangentialBordism §4.3,
CharacteristicClasses §3.3, GeneralizedCohomology §§2.5 and 2.8 and AlgebraicTopology §§4.4, 4.5,
4.8, 8.8 and 8.9.

## Layer 4: Poincaré complexes and the Spivak normal fibration

### 4.1 Poincaré complexes, pairs and n-ads

Define, following Wall §2, a Poincaré complex of formal dimension n: a connected finite CW complex
X with orientation character `w : π₁X → ℤˣ` and a class `[X] ∈ H_n(X; ℤ^w)` such that cap product
with `[X]` is a chain homotopy equivalence `C^(n−*)(X̃) → C_*(X̃)` of free `ℤ[π]`-module complexes,
the cochains made left modules through the w-twisted involution. It is simple when this
equivalence has torsion zero in `Wh(π)` (§0.2). Define Poincaré pairs
`(X, ∂X)`, requiring cap product `C^(n−*)(X̃) → C_*(X̃, ∂X̃)` to be an equivalence and each
component of `∂X` to be a Poincaré complex of dimension `n − 1` with the induced class, and
Poincaré n-ads (Wall, §2, pp. 21–23). Prove that `[X]` is unique up to sign and that w is
determined by X, that products of Poincaré n-ads are Poincaré (Wall, Lemma 2.10), and that gluing
Poincaré pairs along a common boundary gives a Poincaré complex (Wall, Proposition 2.7).

*Needs:* §§0.2–0.3; AlgebraicTopology §§2.6, 4.3, 6.1–6.4 and 8.18.

**Checks.**

- `ℝP²` with w the nontrivial character is a Poincaré complex of dimension 2; with w trivial it is
  not, since `H₂(ℝP²; ℤ) = 0`.
- `S¹ ∨ S¹` is a Poincaré complex of no dimension: dimension 1 would force
  `H₁(X; ℤ) ≅ H⁰(X; ℤ^w)`, which is ℤ or 0 according as w is trivial or not, and
  `H₁(S¹ ∨ S¹; ℤ) = ℤ²`.
- For the Klein bottle `H₂(K; ℤ) = 0`, and the fundamental class lives in `H₂(K; ℤ^w)` for the
  nontrivial orientation character.

### 4.2 Manifolds are simple Poincaré complexes

Prove Wall's Theorem 2.1: a compact triangulated homology manifold, in particular a compact PL
manifold, is a simple Poincaré complex (pair, n-ad) of formal dimension its dimension (Wall, §2,
p. 23, through the dual cell decomposition). For a compact smooth manifold use its Whitehead
triangulation (GeometricTopology §11.3); the simple homotopy type does not depend on the choice, by
the subdivision invariance of torsion (§0.3). Deduce that a finite
complex simple homotopy equivalent to a compact PL manifold is a simple Poincaré complex.

*Needs:* §§0.3 and 4.1; GeometricTopology §11.3; AlgebraicTopology §6.4.

**Checks.**

- The boundary of the `(n+1)`-simplex is a simple Poincaré complex of dimension n with trivial w;
  cap product carries the dual-cell basis to the cell basis up to sign.
- The lens spaces `L(7, 1)` and `L(7, 2)` are homotopy equivalent, both simple Poincaré complexes,
  and not simple homotopy equivalent (Reidemeister torsion), so simple Poincaré duality does not
  determine the simple homotopy type.

### 4.3 The Spivak normal fibration

Prove Spivak's theorem. For a Poincaré complex X of formal dimension n, embed a finite complex
homotopy equivalent to X in `ℝ^(n+k)`, k large, with a compact regular neighbourhood `(N, ∂N)`
(§1.2), and convert `∂N → N ≃ X` into a fibration. Its fibre is homotopy equivalent to `S^(k−1)`,
and the collapse `S^(n+k) → N/∂N` is a class `α ∈ π_(n+k)(T(ν_X))` of degree one, meaning that its
Hurewicz image corresponds to `[X]` under the Thom isomorphism. Such a pair `(ν_X, α)` of a
spherical fibration and a degree-one class is unique up to stable fibre homotopy equivalence
carrying one class to the other, and the equivalence is unique up to fibre homotopy (Spivak,
*Spaces satisfying Poincaré duality*, Topology 6 (1967); Wall, *Poincaré complexes I*, Ann. of
Math. 86 (1967); Wall, §10, p. 108). For a compact CAT manifold, `ν_X` is the spherical fibration
of the stable normal bundle of §2.2.

*Needs:* §§1.2, 2.2, 3.1 and 4.1; AlgebraicTopology §§6.4 and 8.3.

**Checks.**

- For `X = S^n`, `ν_X` is trivial and α is the class of the identity in `π^s_n(S^n)`.
- The Spivak fibration remembers a stable vector bundle only up to fibre homotopy: the stable
  vector bundle over `S⁴` with clutching class `24 ∈ π₃(O) = ℤ` is nontrivial, and its sphere
  bundle is fibre homotopy trivial because `J(24) = 0` in `π₃^s = ℤ/24`.

### 4.4 Degree-one maps, Umkehr maps and surgery kernels

For a degree-one map `f : M → X` of Poincaré complexes (or pairs) with `w_M = w_X ∘ f_*`, define
the Umkehr map `f^! : C_*(X̃) → C_*(M̃)` as the composite of the duality equivalences with the dual
of f, and prove `f_* f^! ≃ id`. Define the kernel modules `K_i(f) = ker(f_* : H_i(M̃) → H_i(X̃))`
and `K^i(f)`. Prove that `K_*(f)` is a direct summand of `H_*(M̃)`, that cap product with `[M]`
induces isomorphisms `K^(n−i)(f) → K_i(f)`, and that if f is k-connected then `K_i(f) = 0` for
`i < k` and `K_k(f) ≅ π_(k+1)(f)` (Wall, Lemma 2.2). When `n = 2k` or `2k + 1` and f is
k-connected, prove that `K_k(f)` is stably free with a preferred stable basis class, simple when M
and X are simple Poincaré complexes (Wall, Lemmas 2.3–2.6, pp. 25–27).

*Needs:* §§0.2 and 4.1–4.2; AlgebraicTopology §§8.4 and 8.18.

**Checks.**

- For the identity of X the kernel vanishes.
- For the degree-one collapse `f : T² → S²`, `K₁(f) = ℤ²` with the intersection form of the torus,
  and `K₀ = K₂ = 0`.
- A map `S² → S²` of degree two admits no such splitting: `f_* f^!` would be multiplication by two
  on `H₂`.

### Dependencies

Layer 4 uses §§0.2–0.3, Layers 1–3, AlgebraicTopology §§2.6, 4.3, 6.1–6.4, 8.3, 8.4 and 8.18 and
GeometricTopology §11.3.

## Layer 5: normal maps and normal invariants

### 5.1 Degree-one CAT normal maps and normal bordism

Define a degree-one CAT normal map `(f, b) : M → X` to a Poincaré complex (pair, n-ad) X: a
compact CAT manifold (n-ad) M, a map f of degree one with `w_M = w_X ∘ f_*`, a stable CAT bundle ν
over X, and a stable trivialization of `τ_M ⊕ f*ν`, equivalently a stable bundle map `ν_M → ν`
covering f (Wall, §1, pp. 9–10, and §10, p. 110). Define normal bordism, also relative to a part of
the boundary on which f is already a homotopy equivalence, and the sets `T_CAT(X)` and
`T_CAT(X, ∂X)` of normal bordism classes. Prove compatibility with gluing, with products with
closed manifolds and with restriction to boundaries, and that a homotopy equivalence `f : M → X`
of CAT manifolds is a normal map with `ν = (f⁻¹)*ν_M` for a homotopy inverse `f⁻¹`.

*Needs:* §§2.2, 2.4 and 4.1.

**Checks.**

- The identity of a closed CAT manifold X is a normal map with `ν = ν_X`.
- The collapse `T² → S²` is a degree-one normal map with ν trivial, using the Lie group framing of
  `T²`.
- The identity of `ℂP²` with ν trivial is not a normal map, since `w₂(ν_(ℂP²)) ≠ 0`.

### 5.2 Normal invariants as reductions of the Spivak fibration

Prove Wall's Proposition 10.2: for a Poincaré complex (n-ad) X, the Pontryagin–Thom correspondence
of §2.4 and the uniqueness of §4.3 give a natural bijection between `T_CAT(X)` and the set of CAT
reductions of `ν_X` (Wall, §10, pp. 109–110). Hence `T_CAT(X)` is nonempty exactly when the
classifying map `X → BG` of `ν_X` lifts to `BCAT`, and it is then a torsor for `[X, G/CAT]` (§3.2).
Prove the relative version with a prescribed reduction on `∂X`.

*Needs:* §§2.4, 3.2, 4.3 and 5.1.

**Checks.**

- For `X = S^n`, `T_CAT(S^n)` is in bijection with `π_n(G/CAT)` once the identity is chosen as
  base point.
- `T_Diff(X)` can be empty: Gitler and Stasheff give a Poincaré complex of dimension five whose
  Spivak fibration has no vector bundle reduction (Gitler–Stasheff, *The first exotic class of BF*,
  Topology 4 (1965)).

### 5.3 Normal invariants of manifolds and of homotopy equivalences

For a CAT manifold (n-ad) X, use the identity normal map as base point and prove Wall's Lemma 10.6:
natural bijections `T_Diff(X) ≅ [X, G/O]` and `T_PL(X) ≅ [X, G/PL]`, and relative to `∂X` with the
homotopy classes relative to `∂X` of maps sending `∂X` to the base point (Wall, §10, p. 113).
Define the normal invariant `η(f) ∈ [X, G/CAT]` of a homotopy equivalence `f : M → X` of CAT
manifolds as the class of the normal map of §5.1. Prove Sullivan's geometric description (Wall,
pp. 113–114): approximate `(f, 0) : M → X × Dᵏ` by an embedding with normal disc bundle E, observe
that the complement of the interior of E is an s-cobordism when f is simple and `dim X + k ≥ 6`,
expand the tube to `X × Dᵏ`, and read off a fibre homotopy trivialization from the projection
`X × S^(k−1) → S^(k−1)`. Prove that the smooth and PL normal invariants are compatible with
`G/O → G/PL`.

Prove three compatibilities of the bijection `T_CAT(X, ∂X) ≅ [X/∂X, G/CAT]`, for a compact CAT
manifold X of dimension m.

- Restriction. Let `Y ⊆ X` be a compact CAT submanifold of codimension c with trivial normal bundle,
  meeting `∂X` in `∂Y` transversally. Making a normal map transverse to Y (§2.3) and restricting it
  to the preimage of Y corresponds to restricting the classifying map to `Y/∂Y`. Route: the
  reduction of `ν_X` restricts to the reduction of `ν_X|_Y = ν_Y ⊕ εᶜ`.
- Pinch. Let `D ⊆ int X` be an m-disc. The pinch map `X/∂X → X/∂X ∨ Sᵐ` gives an action of
  `π_m(G/CAT) = T_CAT(Dᵐ, ∂Dᵐ)` on `[X/∂X, G/CAT]`, and it corresponds to replacing a normal map
  over D, made a CAT isomorphism there, by its connected sum with a normal map over `(Dᵐ, ∂Dᵐ)`.
- Coverings. For a finite covering `p : X̃ → X`, pulling a normal map back along p corresponds to
  composing the classifying map with p, since `p*ν_X = ν_X̃`.

None of these is stated in Wall; the routes are not taken from a source.

*Needs:* §§0.4, 1.4, 2.3, 3.2, 5.1 and 5.2.

**Checks.**

- `η(id_X) = 0`, and `η(f) = 0` for a CAT isomorphism f, which is normally bordant to the identity
  through its mapping cylinder.
- The bijection depends on the base point: composing normal maps with a self homotopy equivalence
  h of X acts on `[X, G/CAT]` by `x ↦ η(h) + (h⁻¹)*x`, in the group structure of §3.2, since the
  bundle of `h ∘ f` is `(h⁻¹)*ν`. It sends the base point to `η(h)`, and it is not a translation in
  general: the swap s of `S⁴ × S⁴` is a PL isomorphism, so `η(s) = 0`, while `s*` exchanges the
  pullbacks of a nonzero class of `π₄(G/PL)` along the two projections, which differ on `S⁴ × pt`.
- For `X = Sᵐ` and `Y` a point, restriction sends every normal invariant to the trivial one, and
  the pinch action of `π_m(G/CAT)` on `[Sᵐ, G/CAT] = π_m(G/CAT)` is addition.

### Dependencies

Layer 5 uses §0.4 and Layers 1–4.

## Layer 6: surgery below the middle dimension

### 6.1 Surgery on a normal map

Prove Wall's Theorem 1.1. Let M be a CAT manifold of dimension m, `φ : M → X` a map, ν a CAT
bundle over X and F a stable trivialization of `τ_M ⊕ φ*ν`. Every `α ∈ π_(r+1)(φ)` with
`r ≤ m − 2` determines a regular homotopy class of immersions `Sʳ × D^(m−r) → M` (§2.5), and an
embedding can be used to do surgery on α, extending the normal data over the trace, exactly when it
lies in this class. Prove the Corollary: if `m > 2r`, surgery on α is possible (§1.1). The smooth
trace is `M × [0, 1]` with a handle of index `r + 1` attached along the framed sphere
(GeometricTopology §1.3), the surgered manifold is its upper boundary, whose underlying space is
Tau Ceti's `TauCeti.SphereSurgery`, and the PL trace uses §1.3's PL handle attachment. Prove the
relative form for
manifolds with boundary, Theorem 1.3, with handle subtraction along discs
`(Dʳ × D^(m−r), S^(r−1) × D^(m−r)) → (M, ∂M)` (Wall, §1, pp. 13–14). Compute the effect of a
surgery on `π₁`, on the homology of the universal cover and on the kernel modules of §4.4.

*Needs:* §§1.3, 2.5, 4.4 and 5.1; GeometricTopology §1.3; Tau Ceti `TauCeti.SphereSurgery`.

**Checks.**

- Surgery on a null-homotopic embedded circle in a closed 5-manifold, with the framing that extends
  over a disc in a chart, produces the connected sum with `S² × S³` and does not change `π₁`.
- Surgery on `S¹ × {pt}` in `S¹ × S⁴` with the product framing gives `S⁵`.

### 6.2 Making a normal map highly connected

Prove Wall's Theorem 1.2: for a normal map from a compact CAT manifold to a finite simplicial
complex X, with `m ≥ 2k`, finitely many surgeries on spheres of dimension less than k, keeping the
boundary fixed, make φ k-connected (Wall, §1, pp. 11–12). Prove Wall's Theorem 1.4 for pairs: a
class in the relative bordism group has a representative for which, when `n = 2k`, `N → Y` is
k-connected and `∂N → X` is `(k − 1)`-connected, and when `n = 2k + 1`, both are k-connected and the
pair map is homologically `(k + 1)`-connected (Wall, §1, p. 15).

*Needs:* §6.1; AlgebraicTopology §§8.4 and 8.18.

**Checks.**

- For `m = 4` the theorem applies with `k = 2` and makes a normal map 2-connected;
  middle-dimensional surgery is what fails in dimension four.
- The normal map `T² → S²` of §4.4 is 1-connected and its kernel `K₁ = ℤ²` cannot be removed below
  the middle dimension.

### Dependencies

Layer 6 uses Layers 1, 2, 4 and 5, GeometricTopology §1.3 and AlgebraicTopology §§8.4 and 8.18.

## Layer 7: algebraic L-groups

### 7.1 Rings with involution, twisted group rings and decorations

A ring with involution is a ring R with Mathlib's `StarRing R`. Define the twisted group ring
`ℤ[π]^w` as a type synonym of `MonoidAlgebra ℤ π` with `star (Σ n_g g) = Σ n_g w(g) g⁻¹`, and prove
the `StarRing` axioms: `star` is additive, involutive and anti-multiplicative, since
`w(gh)(gh)⁻¹ = w(h)h⁻¹ · w(g)g⁻¹`. A homomorphism `α : π → π′` with `w′ ∘ α = w` induces a morphism
of rings with involution. Define the involution on `K₁(R)` by `[A] ↦ [A*]`, well defined because
conjugate transposition preserves elementary matrices and `K₁(R)` is abelian. Define decorations as
in the Conventions, the decoration `h = K₁(R)`, and for `R = ℤ[π]^w` the decoration `s` generated by
the classes of `±g`; prove `s` is closed under the involution, since `[g]* = [w(g) g⁻¹]`. Prove that
`K₁(ℤ[π])/s` is `Wh(π)` (§0.1), so that the involution induces an involution of `Wh(π)`.
The formal carriers are `TwistedGroupRing π w`, a ring with this involution, and `Decoration`,
with `Decoration.h` and `Decoration.s`.

*Needs:* §0.1; Mathlib `MonoidAlgebra`, `StarRing`, `Matrix.conjTranspose`; Tau Ceti
`TauCeti.AlgebraicK1`.

**Checks.**

- For π trivial, `K₁(ℤ) = {±1}` and `s = h`.
- For `π = ℤ = ⟨t⟩`, `star t = t⁻¹` when w is trivial and `star t = −t⁻¹` when `w(t) = −1`; in both
  cases `star (star t) = t`.
- For π free abelian, `Wh(π) = 0` (§0.1), so `s = h`.

### 7.2 Quadratic forms and the even L-groups

Fix a ring with involution R, `ε ∈ {±1}` and a decoration X. An ε-quadratic form of rank r is a
matrix `ψ ∈ M_r(R)` up to the relation `ψ ∼ ψ + χ − εχ*`. Its symmetrization is `λ = ψ + εψ*` and
its quadratic refinement is `μ(x) = xψx*` in `R/{a − εā}`; prove that `(λ, μ)` determines ψ up to
the relation, recovering Wall's hermitian forms (Wall, §5, Theorem 5.2; Ranicki, *Algebraic and
geometric surgery*, Proposition 11.9). The form is nonsingular when λ is invertible, and X-simple
when moreover the class of λ in `K₁(R)` lies in X. An X-isometry from `(r, ψ)` to `(r, ψ′)` is an
invertible A with class in X and `Aψ′A* ∼ ψ`. The hyperbolic form of rank `2r` is `ψ = (0 I; 0 0)`
in block form; sums are block sums. Define `L^X_(2k)(R)` as the abelian group generated by
X-isometry classes of nonsingular X-simple `(−1)^k`-quadratic forms, modulo the relations of sums
and `[H] = 0` for hyperbolic H. Prove Wall's Lemma 5.3, that a simple form is hyperbolic exactly
when it has a based lagrangian, and Lemma 5.4, that `ψ ⊕ (−ψ)` is hyperbolic (Wall, §5, p. 47;
Ranicki, *Algebraic and geometric surgery*, Proposition 11.56). Deduce that every element is the
class of a single form and that `[ψ] = 0` exactly when ψ is stably hyperbolic. The formal group is
`EvenLGroup R ε X`, generated by the forms `SplitQuadraticForm R ε X r` modulo these relations.

*Needs:* §7.1; Mathlib `Matrix`, `FreeAddCommGroup`.

**Checks.**

- For `R = ℤ` and `ε = +1`, the form `ψ = (1)` has `λ = (2)`, which is not invertible, so it is not
  an element; the `E₈` form, given by an upper triangular ψ with `ψ + ψ*` the `E₈` matrix, is.
- The zero form of rank 0 represents zero, and the hyperbolic form of rank 2 has signature 0.

### 7.3 Formations and the odd L-groups

Define a based ε-quadratic formation of rank r as a nonsingular form together with two based
lagrangians, normalized as `(H_ε(R^r); R^r ⊕ 0, G)` with `G = (R^r ⊕ 0)α` for an X-isometry α of the
hyperbolic form (Ranicki, *Algebraic and geometric surgery*, Definition 12.1 and Proposition 12.3).
Define isomorphisms of formations, sums, boundary formations, those admitting a lagrangian
complementary to both (Ranicki, Proposition 12.19), and trivial formations, those whose two
lagrangians are complementary, such as `(H_ε(R^r); R^r ⊕ 0, 0 ⊕ R^r)`. Ranicki's formations there
are unbased; the based version, with every change of basis of a lagrangian and every complement
required to have class in X, is an adaptation made here, matching Wall's simple unitary groups for
`X = s`. Define
`L^X_(2k+1)(R)` as the group of cobordism classes of `(−1)^k`-quadratic X-based formations, with
inverse
`−(K, λ, μ; F, G) = (K, −λ, −μ; F, G)` (Ranicki, Definition 12.23 and Proposition 12.21). Prove that
it agrees with Wall's odd group, the stable special unitary group `SU(Λ)` modulo the subgroup
`RU(Λ)` generated by `TU(Λ)` and the element σ (Wall, §6, Lemma 6.2 and Theorem 6.3). The formal
group is `OddLGroup R ε X`, generated by the based formations `SplitFormation R ε X r` modulo the
relations of isomorphism and sum and the vanishing of boundary and trivial formations.

Formations already exist in two other roadmaps, and neither is the object needed here.
GeometryOfNumbersAndQuadraticArithmetic §6.8 defines formations of symmetric spaces in an exact
category, without quadratic refinement, bases or decorations, and Wall formations of quadratic
forms over a commutative ring, without bases or decorations, which §7.6 compares with the
formations here over ℤ. HermitianKTheoryOfPoincareCategories
§4.5a describes odd genuine L-groups by symmetric, even and quadratic formations on projective
modules, again without bases. The formations of this section are quadratic, over a ring with
involution that need not be commutative, and based, with both lagrangians carrying bases whose
change-of-basis classes lie in the decoration X; for `X = s` this is what makes the group Wall's
`L^s`. For `X = h`, forgetting bases and regarding free modules as projective gives a homomorphism
to the quadratic formation group of HermitianKTheoryOfPoincareCategories §4.5a; prove that it is
well defined.

*Needs:* §§7.1–7.2; HermitianKTheoryOfPoincareCategories §4.5a.

**Checks.**

- The formation `(H_ε(F); F, F)` is a boundary and represents zero.
- For `R = ℤ`, `L_(2k+1)(ℤ) = 0` (§7.6).

### 7.4 Functoriality, the Rothenberg sequences and the projective groups

Prove that a morphism of rings with involution `f : R → S` with `f_*(X) ⊆ Y` induces homomorphisms
`L^X_n(R) → L^Y_n(S)`, functorially. For `X = s` or `X = h`, both invariant under conjugation and
containing the classes of `±g`, prove that conjugation by `g ∈ π` acts on `L^X_n(ℤ[π]^w)` as
multiplication by `w(g)`: the scalar matrix `gI`, acting on `ℤ[π]^r` by `x ↦ xg`, has class
`[g]^r ∈ s` and is an isometry from `g ψ ḡ` to ψ in the sense of §7.2, and `g ψ ḡ = w(g) g ψ g⁻¹`.
For a general decoration in the sense of the Conventions the conjugate decoration may differ from X,
and the statement is not claimed. This argument is not taken from a source.

Define the transfer for a subgroup `π′ ⊆ π` of finite index d, with `w′` the restriction of w:
`L^X_n(ℤ[π]^w) → L^(X′)_n(ℤ[π′]^(w′))` for `(X, X′) = (s, s′)` and `(h, h′)`. Restrict scalars along
`ℤ[π′] ⊆ ℤ[π]`, under which `ℤ[π]` is free with basis a set of coset representatives, and compose
forms with the `ℤ[π′]`-linear projection `ℤ[π] → ℤ[π′]` that keeps the coefficients of elements of
`π′`, which commutes with the involutions; for formations, restrict the form and both lagrangians.
Prove that this is well defined and additive, that a change of coset representatives changes bases
by monomial matrices with entries in `±π′`, whose classes lie in `s′`, and that it carries `s` into
`s′`, since in the coset basis the scalar matrix `gI`, acting by `x ↦ xg`, is such a monomial
matrix. Prove transitivity for `π″ ⊆ π′ ⊆ π`. Since `s` maps into `s′`, the `K₁` transfer descends
to a transfer `Wh(π) → Wh(π′)`. Wall treats the geometric transfer (Wall, §17A, p. 252) and uses it
in Theorem 15A.2; the algebraic definition is that of Lück and Ranicki (*Surgery transfer*, in
*Algebraic topology, Göttingen 1987*, Lecture Notes in Math. 1361 (1988)), from which no theorem
numbers are taken. Define the projective groups `L^p_n(R)` from finitely generated projective
modules, and for decorations `X ⊆ Y` prove the Rothenberg exact sequence

```text
… → L^X_n(R) → L^Y_n(R) → Ĥ^n(ℤ/2; Y/X) → L^X_(n−1)(R) → …,
```

with the Tate cohomology of the involution on `Y/X`, and its analogue
`… → L^h_n(R) → L^p_n(R) → Ĥ^n(ℤ/2; K̃₀(R)) → L^h_(n−1)(R) → …` (Ranicki, *Exact sequences in the
algebraic theory of surgery*, Princeton Math. Notes 26 (1981), §9; Wall, §17D, pp. 259–261, for
Shaneson's form of the sequence for `L^s → L^h` with `Ĥ(ℤ/2; Wh π)`). Deduce that the natural maps
between `L^s`, `L^h` and `L^p` are isomorphisms when `Wh(π) = 0` and `K̃₀(ℤ[π]) = 0`.

*Needs:* §§7.1–7.3; GeneralAlgebraicKTheory §10.12a.

**Checks.**

- For trivial π, `Wh(1) = 0` and `K̃₀(ℤ) = 0`, so `L^s_n(ℤ) = L^h_n(ℤ) = L^p_n(ℤ)`.
- Conjugation by g with `w(g) = −1` acts on `L^h_0(ℤ[π]^w)` by negation, and composing twice gives
  the identity, as it must, since conjugation by `g²` has `w(g²) = 1`.
- For `π = ℤ ⊇ π′ = mℤ` with trivial w, the transfer sends the image of `E₈ ∈ L₀(ℤ)` in
  `L₀(ℤ[ℤ])` to m times the image of `E₈` in `L₀(ℤ[mℤ])`, since `ℤ[ℤ]` restricted to `ℤ[mℤ]` is
  free of rank m and the form is extended from ℤ.

### 7.5 Quadratic Poincaré complexes and the comparison with Poincaré categories

Define Ranicki's n-dimensional quadratic Poincaré complexes `(C, ψ)` over R: finite free based
chain complexes with a quadratic structure ψ in the homotopy orbits of the transposition on
`C ⊗_R C`, nonsingular when `(1 + T)ψ₀ : C^(n−*) → C` is an equivalence. Define cobordism and the
groups `L^X_n(R)` for `n ≥ 0` with X-simple complexes, and prove that they agree with the groups of
§§7.2–7.3 (Ranicki, *Algebraic L-theory and topological manifolds*, Definitions 1.5–1.8 and
Example 1.11; Ranicki, *The algebraic theory of surgery I*, Proc. London Math. Soc. 40 (1980), for
the comparison with forms and formations). Prove four-periodicity by the double skew-suspension
(Ranicki, *Algebraic L-theory and topological manifolds*, Proposition 1.10). Prove the comparison
with Poincaré categories: for `X = h`, `L^h_n(R) ≅ π_n L(D^f(R), Q^q_R)` for every n, using the
identification of Ranicki's quadratic groups with quadratic L-theory
(HermitianKTheoryOfPoincareCategories §4.12), the free variant (HermitianKTheoryOfPoincareCategories
§4.6), and periodicity (HermitianKTheoryOfPoincareCategories §1.6) for negative n; and
`L^p_n(R) ≅ π_n L(D^p(R), Q^q_R)`.

*Needs:* §§7.2–7.4; HermitianKTheoryOfPoincareCategories §§1.6, 3.1, 4.4, 4.5, 4.5a, 4.6 and 4.12.

**Checks.**

- A 0-dimensional quadratic Poincaré complex concentrated in degree 0 is a nonsingular quadratic
  form, and the comparison sends it to its class in §7.2.
- For a principal ideal domain R, `D^f(R) = D^p(R)` and the comparison identifies `L^h_n(R)` with
  `L^p_n(R)`, consistent with `K̃₀(R) = 0` in §7.4.

### 7.6 The L-groups of the integers

Prove that the algebraic groups `L^h_(2k)(ℤ)` and `L^h_(2k+1)(ℤ)` of §§7.2–7.3 are isomorphic to
the Wall groups of ℤ of GeometryOfNumbersAndQuadraticArithmetic §6.8 for the sign `(−1)^k`, its
group of forms and its group of formations, by the dictionary between split quadratic matrices on
`ℤ^r` and integral forms with quadratic refinement (`λ = ψ + εψ*` and `μ(x) = xψx*`) and between
based formations over ℤ and formations. Deduce from that section that `L_n(ℤ) = ℤ, 0, ℤ/2, 0` for
`n ≡ 0, 1, 2, 3 (mod 4)`, detected by the signature divided by eight and by the Arf invariant.
These values are the formal statements `nonempty_evenLGroup_int_one_addEquiv_int`,
`nonempty_evenLGroup_int_neg_one_addEquiv_zmod_two` and `subsingleton_oddLGroup_int`.

*Needs:* §§7.2–7.3; GeometryOfNumbersAndQuadraticArithmetic §6.8.

**Checks.**

- `E₈` represents a generator of `L₀(ℤ)`, and the form on `ℤ²` with `ε = −1` and `ψ = (1 1; 0 1)`,
  whose quadratic refinement takes the value 1 on all three nonzero classes mod 2, represents the
  generator of `L₂(ℤ)`.
- `E₈ ⊕ E₈` and the hyperbolic form `H(ℤ^8)` have the same rank and different classes in `L₀(ℤ)`,
  since their signatures are 16 and 0.

### Dependencies

Layer 7 uses §0.1, HermitianKTheoryOfPoincareCategories
§§1.6, 3.1, 4.4, 4.5, 4.5a, 4.6 and 4.12, GeneralAlgebraicKTheory §10.12a and
GeometryOfNumbersAndQuadraticArithmetic §6.8.

## Layer 8: the surgery obstruction

### 8.1 Intersections and self-intersections of immersed spheres

For a CAT manifold `M^(2k)` with `π = π₁M`, orientation character w and `k ≥ 2`, define the
equivariant intersection pairing `λ` and the self-intersection `μ` with values in
`Q_k = ℤ[π]^w/{a − (−1)^k ā}` on a module G mapping to the regular homotopy classes of immersed
k-spheres with paths to the base point, counted with signs and group elements at the double points
(Wall, §5, Theorem 5.2). Prove Wall's Theorem 5.2: λ is sesquilinear and `(−1)^k`-hermitian,
`λ(x, x) = μ(x) + (−1)^k μ(x)‾ + χ_N(x)` with `χ_N(x)` the Euler number of the normal bundle,
`μ(x + y) − μ(x) − μ(y) = λ(x, y)`, and `μ(xg) = ḡ μ(x) g = w(g) g⁻¹ μ(x) g` for `g ∈ π`.
Deduce from these relations, for a general `a = Σ_g n_g g`,

```text
μ(xa) = ā μ(x) a + χ_N(x) (Σ_g C(n_g, 2) w(g) + Σ_(g<h) n_g n_h w(g) g⁻¹ h)   in Q_k,
```

with `C(n, 2) = n(n − 1)/2` for every integer n and `<` a total order of π, on which the class
does not depend. Route: `q(a) = μ(xa) − ā μ(x) a` vanishes on π and satisfies
`q(a + b) = q(a) + q(b) + χ_N(x) ā b`, because `(−1)^k ā μ(x)‾ b` and `b̄ μ(x) a` have the same
class in `Q_k`; in particular `q(−g) = w(g) χ_N(x)`. So `μ(xa) = ā μ(x) a` for every a when
`χ_N(x) = 0`, as for the immersions with trivial normal bundle of §6.1 that §8.2 uses; otherwise
Wall's (v) needs the correction term, which is Teichner's (recorded in a footnote to Wall's
Theorem 5.2). For `k ≥ 3` the class x is represented by an embedding exactly when `μ(x) = 0`: when
`μ(x) = 0` the double points pair off, after reordering sheets, with opposite signs and equal group
elements, and the form of the Whitney trick of §1.3 for pairs of double points removes them pair
by pair (Lück, Theorem 4.8, p. 84).

*Needs:* §§1.3, 2.5, 6.1 and 7.1.

**Checks.**

- For the diagonal sphere x in `S² × S²` (π trivial, `k = 2`), `λ(x, x) = 2`, `μ(x) = 0` and
  `χ_N(x) = 2`.
- For that x and `a = 2`, `μ(2x) = 2μ(x) + λ(x, x) = 2` while `ā μ(x) a = 0`; the correction
  term `C(2, 2) χ_N(x) = 2` accounts for the difference, so the uncorrected formula fails.
- For k even a local kink changes μ by `±1` and `χ_N` by `∓2`, keeping `λ(x, x)` unchanged (§2.5).
  For k odd, `χ_N = 0`, and the change of μ by `±1` is invisible in `μ(x) − μ(x)‾`.

### 8.2 The even-dimensional obstruction

Prove Wall's Theorem 5.6. Let `(X, W)` be a connected simple Poincaré pair of formal dimension
`n = 2k`, `k ≥ 2`, and `(f, b) : (M, ∂M) → (X, W)` a degree-one normal map that is a simple homotopy
equivalence on the boundary. After surgery relative to `∂M` making f k-connected (§6.2), the kernel
`K_k(M)` with λ and μ of §8.1 is a nonsingular simple `(−1)^k`-quadratic form (Wall, Lemma 5.1 and
Theorem 5.2), and its class `θ(f, b) ∈ L^s_(2k)(ℤ[π]^w)` depends only on the normal bordism class
relative to `∂M`. If `k ≥ 3`, the class contains a simple homotopy equivalence exactly when
`θ = 0`, by surgery on a based lagrangian of a stabilization (Wall, §5). Prove the h-version with
`L^h` and homotopy equivalences (Ranicki, *Algebraic and geometric surgery*, Theorem 11.74).

*Needs:* §§4.4, 6.2, 7.2 and 8.1.

**Checks.**

- For the normal map `T² → S²` of §5.1, below the range of the theorem but with the form defined,
  the kernel is the hyperbolic symmetric form on `ℤ²` with a quadratic refinement of Arf invariant
  1 for the Lie group framing.
- In dimension 4 (`k = 2`) the obstruction is defined but its vanishing is not shown to suffice: the
  Whitney trick of §1.3 needs `k ≥ 3`.

### 8.3 The odd-dimensional obstruction

Prove Wall's Theorem 6.4. Let `(X, W)` be a simple Poincaré pair of formal dimension
`n = 2k + 1 ≥ 5` and `(f, b)` a degree-one normal map that is a simple homotopy equivalence on the
boundary. After making f k-connected, a Heegaard splitting along embedded copies of
`S^k × D^(k+1)` gives a simple `(−1)^k`-quadratic formation, the kernel formation, whose class
`θ(f, b) ∈ L^s_(2k+1)(ℤ[π]^w)` depends only on the normal bordism class relative to `∂M`, and the
class contains a simple homotopy equivalence exactly when `θ = 0` (Wall, §6; Ranicki, *Algebraic and
geometric surgery*, Definitions 12.6–12.7, Propositions 12.8–12.13 and Theorem 12.29). Prove the
h-version with `L^h`.

*Needs:* §§4.4, 6.2, 7.3 and 8.1.

**Checks.**

- For a simple homotopy equivalence the kernel vanishes and so does θ.
- For `π = 1`, `L_(2k+1)(ℤ) = 0` (§7.6), so every odd-dimensional simply connected normal map
  with `n ≥ 5` is normally bordant to a homotopy equivalence.

### 8.4 The main theorem and the obstruction in every dimension

Prove Wall's Theorem 3.2. Let X be a simple Poincaré n-ad, M a compact manifold n-ad and
`(f, b) : M → X` a degree-one normal map. There is an obstruction `θ(f, b) ∈ L^s_n(ℤ[π₁X]^w)`
depending only on the normal bordism class, vanishing if the class contains a simple homotopy
equivalence, and conversely its vanishing suffices when `n ≥ 5`. Relative to a part of the boundary
on which f is already a simple homotopy equivalence, the obstruction lies in the L-group of the
corresponding face, and the obstruction of the restriction to the remaining boundary is `∂θ`. The
obstruction is natural for inclusions (Wall, §3, pp. 36–37).

Define, for every `n ≥ 0`, the algebraic surgery obstruction `σ(f, b) ∈ L^h_n(ℤ[π₁X]^w)` (and in
`L^s_n` for simple X) as the class of Ranicki's quadratic kernel: the quadratic Poincaré complex on
the algebraic mapping cone of the Umkehr map of §4.4, with quadratic structure from the stable
bundle map b (Ranicki, *The algebraic theory of surgery II*, Proc. London Math. Soc. 40 (1980)).
Prove that σ agrees with θ of §§8.2–8.3 when both are defined, that it is a normal bordism
invariant in every dimension, and that it is natural for change of group along a homomorphism
`π₁X → π′` compatible with the orientation characters, in particular for the augmentation to the
trivial group when w is trivial, which gives the simply connected obstruction
`σ₁(f, b) ∈ L_n(ℤ)`.

Prove that the obstruction commutes with the transfer of §7.4. Let `(f, b) : M → X` be a degree-one
normal map that is a simple homotopy equivalence on the boundary, `p : X̃ → X` a finite covering
with `π₁X̃ = π′ ⊆ π`, and `(f̃, b̃) : M̃ → X̃` the pulled-back normal map. Then `θ(f̃, b̃)` is the
transfer of `θ(f, b)`. Route: M and M̃ have the same universal cover, so the kernel modules of `f̃`
are those of f with scalars restricted to `ℤ[π′]`, and the intersection and self-intersection forms
of `f̃` are those of f followed by the projection `ℤ[π] → ℤ[π′]` of §7.4, since a double point of an
immersed sphere in M̃ is a double point in M whose group element lies in `π′`. The same holds for
the quadratic kernel of the algebraic obstruction. This is the algebraic form of Wall's geometric
transfer (Wall, §17A, p. 252); the route is not taken from a source.

*Needs:* §§7.4–7.5 and 8.2–8.3.

**Checks.**

- For the identity normal map σ is zero in every dimension.
- The transfer to the trivial subgroup of a finite group π, applied to the obstruction of a normal
  map to X, is the simply connected obstruction of the pulled-back normal map to the universal
  cover; for the `E₈` normal map over `S⁸` and the trivial covering this is the identity of
  `L₈(ℤ)`.

### 8.5 Additivity, products and the simply connected formulas

Prove additivity: if a normal map is the union of two normal maps along a common part of the
boundary on which both are homotopy equivalences, its obstruction is the sum of their images
(Wall, §10, in the proof of Theorem 10.5). Prove the simply connected formulas for closed oriented
X: if `n = 4j`, `σ₁(f, b) = (sign M − sign X)/8`, and if `n = 4j + 2`, `σ₁(f, b)` is the
Kervaire–Arf invariant of the kernel. Route: the kernel form of §8.2 is the orthogonal complement,
in the intersection form of M, of the image of the Umkehr map of §4.4, which carries the
intersection form of X, and §7.6 identifies its class. Prove the same
formulas for a normal map of compact pairs that is a homotopy equivalence on the boundary, through
Novikov additivity of the signature. Prove that the simply connected obstruction is unchanged by
the product with `ℂP²`: `σ₁((f, b) × id_(ℂP²)) = σ₁(f, b)`.

Prove the four-dimensional characteristic-class formula. Let `(f, b) : M → P` be a degree-one PL
normal map of closed oriented PL 4-manifolds with bundle ξ over P. Smooth M and P (§3.3); by the
Hirzebruch signature theorem `sign = ⟨p₁/3, [ ]⟩` (IndexTheory §7.2) and `ν_M = f*ξ`,

```text
σ₁(f, b) = (sign M − sign P)/8 = −⟨p₁(ξ) − p₁(ν_P), [P]⟩/24,
```

with `p₁` of PL bundles as in §3.3. In particular, if P is stably parallelizable,
`σ₁(f, b) = −⟨p₁(ξ), [P]⟩/24`. Deduce multiplicativity: for a finite covering `P̃ → P` of degree d,
the pulled-back normal map has `σ₁ = d σ₁(f, b)`, since `p₁` is natural and the fundamental class
of `P̃` maps to `d[P]`. For smooth normal maps of closed smooth 4j-manifolds prove multiplicativity
under finite coverings in every j by the same argument with the full L-class. The formula is Wall's
Proposition 13B.8, `θ = ⅛⟨ℓ(M) f*(x) g*ℓ(G/PL), [M]⟩`, in dimension four, with `g*ℓ₁(G/PL)`
replaced by `(p₁(ν_P) − p₁(ξ))/3`, which turns Wall's `1/8` into `1/24`; the specialization and the
route are not taken from a source.

*Needs:* §§3.3, 4.4, 7.6 and 8.4; IndexTheory §7.2; CharacteristicClasses §3.3; AlgebraicTopology
§6.4.

**Checks.**

- Let `M = ℂP² # 8(−ℂP²)` and `f : M → ℂP²` the degree-one map determined by the class
  `(3, 1, …, 1) ∈ H²(M)` (Kirby–Taylor, *A survey of 4-manifolds through the eyes of surgery*, §2).
  It is a normal map for the stable bundle `ξ = 21H`, 21 copies of the Hopf bundle, with `w₂ = h`
  and `p₁ = 21h²`: `f*ξ` has `w₂(M)` and `p₁(ν_M) = −p₁(M) = −3 sign M = 21`, and stable bundles
  over M are determined by `w₂` and `p₁`. Then `σ₁ = (−7 − 1)/8 = −1`, and the formula above gives
  `−(21 − (−3))/24 = −1`.
- A normal map `M → S⁴` from a closed PL 4-manifold has `σ₁ = sign M/8`, and M is spin, since its
  `w₂` is pulled back from a fibre homotopy trivial bundle, so `σ₁` is even by Rokhlin's theorem
  (IndexTheory §7.5) after smoothing M (§3.3).

### Dependencies

Layer 8 uses Layers 1–7, IndexTheory §§7.2 and 7.5, CharacteristicClasses §3.3 and
AlgebraicTopology §6.4.

## Layer 9: realization and the π-π theorem

### 9.1 Wall realization

Prove Wall's Theorems 5.8, 6.5 and 10.4. Let X be a compact CAT manifold of dimension `m ≥ 5` with
fundamental group π and orientation character w, possibly with boundary, and
`x ∈ L^s_(m+1)(ℤ[π]^w)`. There is a degree-one normal map
`(N; ∂₋N, ∂₊N) → (X × I; X × 0 ∪ ∂X × I, X × 1)` which is a CAT isomorphism on `∂₋N`, a simple
homotopy equivalence on `∂₊N`, and has obstruction x relative to the boundary, and the set of normal
bordism classes of such maps maps bijectively to `L^s_(m+1)(ℤ[π]^w)` by θ (Wall, §§5–6 and §10,
pp. 111–112). For `m + 1 = 2k` the construction attaches trivial `(k − 1)`-handles and then
k-handles along the given form; for `m + 1 = 2k + 1` it realizes an element of `SU(Λ)` by handles of
index k and `k + 1`, which needs `k ≥ 3` (Wall, Theorem 6.5 and the remark after it). Prove the
h-version.

*Needs:* §§1.3, 6.1 and 8.2–8.4.

**Checks.**

- The element 0 is realized by the product `X × I` with its identity normal map.
- Realizing the generator of `L₈(ℤ)` on `S⁷` by plumbing eight copies of the tangent disc bundle of
  `S⁴` along `E₈` gives a boundary that is a homotopy 7-sphere; it is PL homeomorphic to `S⁷` by
  §1.5, and the normal map closes up to a normal map over `S⁸`.

### 9.2 The π-π theorem

Prove Wall's Theorem 3.3. Let `(X, ∂X)` be a simple Poincaré pair with X and `∂X` connected and
nonempty, `dim X ≥ 6`, and `π₁(∂X) → π₁(X)` an isomorphism. Then every degree-one normal map
`(M, ∂M) → (X, ∂X)` is normally bordant to a simple homotopy equivalence of pairs, and the result
is unique up to CAT isomorphism within its normal bordism class (Corollary 3.3.1). Route: Wall's
direct proof in §4, or the vanishing of the relative L-group of the identity of π (Wall, Theorem 3.1
and Corollary 3.1.1) together with §8.4, and the s-cobordism theorem (§§0.4 and 1.4) for
uniqueness. Prove the triad version with a part of the
boundary already a simple homotopy equivalence.

*Needs:* §§0.4, 1.4, 6.2 and 8.4.

**Checks.**

- For `X = Dⁿ`, `n ≥ 6`, the hypotheses hold and every normal map to `(Dⁿ, S^(n−1))` is normally
  bordant to a homotopy equivalence of pairs, whose boundary is then a homotopy sphere.
- The hypothesis `∂X ≠ ∅` cannot be dropped: the `E₈` normal map over `S⁸` of §9.1 has nonzero
  obstruction and is normally bordant to no homotopy equivalence.

### Dependencies

Layer 9 uses §0.4 and Layers 1, 6 and 8.

## Layer 10: the surgery exact sequence

### 10.1 Structure sets

For a simple Poincaré complex or pair X and CAT, define the structure set `S^s_CAT(X)` of simple
homotopy equivalences `f : M → X` from compact CAT manifolds, modulo CAT isomorphisms over X up to
homotopy (Conventions), and `S^s_CAT(X, ∂X)` for pairs whose boundary carries a fixed CAT manifold
structure, with homotopies relative to the boundary. Define `S^h_CAT` with homotopy equivalences.
The identity of a CAT manifold is a base point. Prove that in dimension at least five, with the
boundary fixed, two simple homotopy equivalences represent the same element exactly when they are
s-cobordant over X, by §§0.4 and 1.4.

*Needs:* §§0.4, 1.4 and 4.2.

**Checks.**

- `S^s_PL(S^n)` is a point for `n ≥ 6` (§1.5).
- A self homotopy equivalence of X that is not homotopic to a CAT isomorphism represents an
  element different from the base point, although its source is X itself.

### 10.2 Exactness at the normal invariants

Prove Wall's Theorem 10.3: for a simple Poincaré complex X of dimension `n ≥ 5`, the sequence of
pointed sets `S^s_CAT(X) → T_CAT(X) → L^s_n(ℤ[π]^w)` is exact, meaning that the image of η is
`θ⁻¹(0)`; for a pair with a manifold structure on the boundary, `S^s_CAT(X, ∂X) → T_CAT(X, ∂X) →
L^s_n` is exact for `n ≥ 5`; and the sequence for a pair without fixing the boundary is exact for
`n ≥ 6` (Wall, §10, p. 110).

*Needs:* §§5.2, 8.4 and 10.1.

**Checks.**

- For a closed simply connected X of dimension `4j ≥ 8`, θ of an element of `T_CAT(X)` is
  `(sign M − sign X)/8`, and a normal map with nonzero signature defect is not in the image of η.
- Exactness does not make `S^s_CAT(X)` a group or η a homomorphism; it describes the fibre over the
  base point only.

### 10.3 The action of L_(n+1)

Prove Wall's Theorem 10.5. For a simple Poincaré complex X of dimension `n ≥ 5`, with a prescribed
structure on `∂X` in the relative case, `L^s_(n+1)(ℤ[π]^w)` acts on `S^s_CAT(X, ∂X)` by realization
(§9.1) on a representing manifold, and two elements have the same image under η exactly when they
lie in one orbit. Prove Wall's Theorem 10.8: for a CAT manifold X of dimension `n ≥ 5` the
four-term sequence

```text
S(X × I, ∂) → [Σ(X/∂X), G/CAT] → L^s_(n+1)(ℤ[π]^w) → S^s_CAT(X, ∂X)
```

is exact in Wall's sense, the stabilizer of the base point being the image of θ (Wall, §10,
p. 115). Together with Theorems 10.3 and 10.5 this gives the surgery exact sequence

```text
S(X × I, ∂) → [Σ(X/∂X), G/CAT] → L^s_(n+1)(ℤ[π]^w) → S^s_CAT(X, ∂X) → [X/∂X, G/CAT] → L^s_n(ℤ[π]^w),
```

which collects the three theorems as Wall does. Prove the h-version and the comparison of the s-
and h-sequences through the Rothenberg sequence of §7.4.

Prove naturality for finite coverings. Let `p : X̃ → X` be a finite covering of compact CAT
manifolds of dimension `n ≥ 5` with `π₁X̃ = π′ ⊆ π`. Pulling back homotopy equivalences along p
defines `p* : S^s_CAT(X, ∂X) → S^s_CAT(X̃, ∂X̃)`, and with `p*` on normal invariants (§5.3) and the
transfer τ on L-groups (§7.4) the maps of the sequence commute: `η(p* s) = p* η(s)`,
`θ(p* x) = τ(θ(x))` (§8.4), and `p*(y · s) = τ(y) · p* s` for `y ∈ L^s_(n+1)(ℤ[π]^w)`, because the
pullback of a normal bordism realizing y on s realizes `τ(y)` on `p* s`. That `p*` preserves simple
homotopy equivalences is the transfer formula for Whitehead torsion: for a homotopy equivalence f of
finite complexes over X, the torsion of the pulled-back equivalence over X̃ is the image of the
torsion of f under the transfer `Wh(π) → Wh(π′)` of §7.4, because the cellular chain complexes of
the universal covers agree, with scalars restricted to `ℤ[π′]`. For `π = ℤⁿ` this is vacuous, since
`Wh(ℤⁿ) = 0`. Wall uses this diagram in the proof of Theorem 15A.2 (Wall, §15A, p. 234); its proof
here, including the torsion formula, is not taken from a source.

*Needs:* §§0.2–0.3, 5.3, 7.4, 8.4, 9.1 and 10.1–10.2.

**Checks.**

- For `X = S^n`, `n ≥ 6`, `S^s_PL(S^n)` is a point, so the PL sequence shows that
  `π_(n+1)(G/PL) → L_(n+1)(ℤ)` is onto and `π_n(G/PL) → L_n(ℤ)` is injective.
- For the identity covering, `τ` and `p*` are identities, and the naturality square is the
  sequence itself.

### 10.4 Group structures and the homomorphism property

Prove Wall's Proposition 10.7: for a CAT manifold X, θ restricted to `[Σ(X/∂X), G/CAT]`, the normal
invariants of `X × I` relative to `X × ∂I ∪ ∂X × I`, is a homomorphism for the group structure from
the suspension, which agrees with the group structure of §3.2 on this set by the Eckmann–Hilton
argument (Wall, §10, p. 114). Wall notes
that θ is not a homomorphism on `[X, G/CAT]` in general, with the quaternionic projective plane as
the simplest example (Wall, §10, p. 114).

*Needs:* §§3.2, 8.5 and 10.3.

**Checks.**

- On `π_n(G/CAT) = [ΣS^(n−1), G/CAT]` the obstruction is a homomorphism for every `n ≥ 1`.
- On `[ℍP², G/PL]` the obstruction `(sign M − sign ℍP²)/8` is computed through the Hirzebruch
  formula from the Pontryagin classes of the normal invariant, and the term `p₁²` in the
  L-polynomial makes it fail to be additive.

### Dependencies

Layer 10 uses §§0.2–0.4 and Layers 1, 3, 5, 7, 8 and 9.

## Layer 11: the homotopy of G/PL

### 11.1 The homotopy groups

Prove that `θ : π_i(G/PL) → L_i(ℤ)` is an isomorphism for every `i ≥ 1` with `i ≠ 4`, and that
`π₄(G/PL) ≅ ℤ` with θ multiplication by two onto `2ℤ ⊂ L₄(ℤ) = ℤ`; `G/PL` is connected (§3.2).
Route. For `i ≤ 5`, §3.4 gives the groups. On `π₂`, θ is the Arf invariant of the framed torus of
§5.1, an isomorphism. On `π₄`, θ is `σ₁ = sign M/8` of a closed smooth 4-manifold M with a normal
map to `S⁴`, which is spin, so its image lies in `2ℤ` by Rokhlin's theorem (IndexTheory §7.5). For
the value on the generator, let `c = ⟨p₁, [S⁴]⟩` for a generator of `π₄(BO) = ℤ`. The
quaternionic Hopf line over `S⁴` has `p₁ = −2` (GeneralizedCohomology §§4.5 and 5.0), so c
divides 2. The generator of `π₄(G/PL) ≅ π₄(G/O)` maps to 24 times a generator of `π₃(O)` (§3.4),
so its normal map `M → S⁴` has bundle ξ with `⟨p₁(ξ), [S⁴]⟩ = ±24c`, and §8.5 gives `σ₁ = ∓c`.
Rokhlin's theorem forces c even, so `c = ±2`, θ of the generator is `±2`, and θ is injective on
`π₄` with image `2ℤ` (Wall, §15A, p. 232, records the factor two; Kirby–Taylor, §2, derive it from
Rokhlin's theorem). For `i = 6`, θ is injective by §10.3 with `S^s_PL(S⁶) = *` (§1.5), and onto
because the collapse `S³ × S³ → S⁶`, a normal map through the framing of the Lie group `S³ × S³`,
has `θ = 1`. Prove this, by a route not taken from a source: the kernel is the hyperbolic form on
`H₃(S³ × S³) = ℤ²`, and μ is 1 on `S³ × pt` and on `pt × S³`, since on each factor the Lie
framing differs from the framing that extends over `D⁴` by left multiplication of unit
quaternions, the clutching map of the quaternionic Hopf line, a generator of `π₃(O) = ℤ`, while
every element of `π₃(SO(3))` maps into `2π₃(O)` because rank-three bundles over `S⁴` have `p₁`
divisible by four (CharacteristicClasses §7.5). For `i ≥ 7`, θ is injective since
`S^s_PL(S^i) = *`, and onto since every element of `L_i(ℤ)` is realized on `S^(i−1)` (§9.1) by a
normal bordism whose other end is a PL homotopy sphere of dimension at least six, hence PL standard
(§1.5), so the bordism closes up to a normal map over `S^i`. The maps are homomorphisms by §10.4.

*Needs:* §§1.5, 3.4, 6.1, 7.6, 8.2, 8.5, 9.1, 10.3 and 10.4; IndexTheory §7.5; GeneralizedCohomology
§§4.5 and 5.0; TopologicalKTheory §T7.1; CharacteristicClasses §7.5.

**Checks.**

- `π₈(G/PL) ≅ ℤ`, generated by the closed-up `E₈` plumbing over `S⁸` of §9.1, with `θ = 1`.
- `π₄(G/PL) → L₄(ℤ)` is not onto: a normal map over `S⁴` has spin source, so the `E₈` form is not
  its kernel.
- The generator of `π₄(G/PL)` is represented by a normal map from a smooth 4-manifold of signature
  `±16`, up to sign the signature of the K3 surface, with `⟨p₁(TM), [M]⟩ = ±48`; the K3 surface
  itself has `σ = −16` and `p₁ = −48` (IndexTheory §7.2).

### 11.2 The Postnikov stage through dimension five

Prove that the first two stages of the Postnikov tower of `G/PL` are `K(ℤ, 4) → G/PL[4] →
K(ℤ/2, 2)` with k-invariant `δSq²ι₂ ∈ H⁵(K(ℤ/2, 2); ℤ)`, the integral Bockstein of `Sq²`, and that
the resulting map `G/PL → K(ℤ/2, 2) ×_(δSq²) K(ℤ, 4)` is 5-connected (Kirby–Taylor, *A survey of
4-manifolds through the eyes of surgery*, §2, display (6), stated there for `G/O`, after Sullivan;
`G/O → G/PL` is 5-connected by §3.3). Route, following Kirby–Taylor: the k-invariant is nonzero
because the normal map of §8.5 over `ℂP²` has odd `σ₁` while normal maps over `S⁴` have even `σ₁`
(§11.1); `H⁵(K(ℤ/2, 2); ℤ) ≅ ℤ/4`; the k-invariants of an H-space are primitive (§3.2), and the only
primitive classes are 0 and 2, the latter being `δSq²ι₂`; and `π₅(G/PL) = 0` (§3.4). Deduce the
computation of Kirby–Taylor, §2, Lemma 7 and the displays before it, for a connected 4-dimensional
Poincaré pair `(X, ∂X)`: `[Σ(X/∂X), G/PL] ≅ H¹(X, ∂X; ℤ/2) ⊕ H³(X, ∂X; ℤ)`, and `[X/∂X, G/PL]` is an
extension of `H²(X, ∂X; ℤ/2)` by `H⁴(X, ∂X; ℤ)`, split when the Wu class `v₂(X)` vanishes and as
described in Lemma 7 otherwise. Prove that the degree-4 component is detected by θ on the top
cell, that is, by `σ₁` over a disc of X.

*Needs:* §§3.2, 3.3, 3.4, 8.5 and 11.1; AlgebraicTopology §§8.8c, 8.9 and 8.20.

**Checks.**

- For `X = S⁴` the computation gives `π₄(G/PL) = ℤ`, and for `X = S²` it gives `ℤ/2`, consistent
  with §11.1.
- For `X = ℂP²`, orientable with `v₂ ≠ 0`, the subgroup of `H²(ℂP²; ℤ/2)` of classes with zero
  square is trivial, and Lemma 7 gives `[ℂP², G/PL] ≅ ℤ`, not `ℤ/2 ⊕ ℤ`.

### Dependencies

Layer 11 uses Layers 1, 3 and 6–10, IndexTheory §7.5, GeneralizedCohomology §§4.5 and 5.0,
TopologicalKTheory §T7.1, CharacteristicClasses §7.5 and AlgebraicTopology §§8.8c, 8.9 and 8.20.

## Layer 12: Shaneson's splitting

### 12.1 The algebraic splitting

Let π be a group with orientation character w, and extend w to `π × ℤ` trivially on ℤ. Prove the
splittings

```text
L^s_n(ℤ[π × ℤ]) ≅ L^s_n(ℤ[π]) ⊕ L^h_(n−1)(ℤ[π]),
L^h_n(ℤ[π × ℤ]) ≅ L^h_n(ℤ[π]) ⊕ L^p_(n−1)(ℤ[π]),
```

where the first summand is the image of the inclusion `π → π × ℤ`, split by the projection, and the
second map is the algebraic transversality map that cuts a quadratic Poincaré complex over the
Laurent ring along a fundamental domain of ℤ (Shaneson, *Wall's surgery obstruction groups for G ×
Z*, Ann. of Math. 90 (1969); Ranicki, *Algebraic L-theory IV. Polynomial extension rings*, Comment.
Math. Helv. 49 (1974), and *Lower K- and L-theory*, LMS Lecture Note Ser. 178 (1992), for the
decorated algebraic form). The decoration shift comes from the Bass–Heller–Swan splitting of
`Wh(π × ℤ)` into `Wh(π)`, `K̃₀(ℤ[π])` and Nil terms (§0.1; GeneralAlgebraicKTheory §10.5).
HermitianKTheoryOfPoincareCategories §7.3 proves the Ranicki–Shaneson splitting for symmetric and
genuine symmetric structures under a `K₀` hypothesis, and not for the quadratic structure; the
decorated quadratic statement is proved here. The formal statements of the first splitting are
`nonempty_evenLGroup_prod_int_addEquiv` and `nonempty_oddLGroup_prod_int_addEquiv`.

*Needs:* §§0.1 and 7.4–7.5; GeneralAlgebraicKTheory §§10.5 and 10.12a.

**Checks.**

- For `π = 1`: `L_n(ℤ[ℤ]) ≅ L_n(ℤ) ⊕ L_(n−1)(ℤ) = ℤ, ℤ, ℤ/2, ℤ/2` for `n ≡ 0, 1, 2, 3 (mod 4)`,
  Wall's table (Wall, Theorem 13A.8 and the table after it).
- For π with `K̃₀(ℤ[π]) = 0`, for instance π free abelian (GeneralAlgebraicKTheory §10.12a),
  `L^p = L^h` by §7.4, and the second splitting reads
  `L^h_n(ℤ[π × ℤ]) ≅ L^h_n(ℤ[π]) ⊕ L^h_(n−1)(ℤ[π])`.

### 12.2 The geometric splitting: crossing with a circle and cutting along a fibre

Prove that the product with `S¹` realizes the second summand: for a normal map `(f, b)` of
dimension `n − 1` with target fundamental group π that is a homotopy equivalence on the boundary,
`σ((f, b) × id_(S¹))` is the image of `σ(f, b) ∈ L^h_(n−1)(ℤ[π])` in `L^s_n(ℤ[π × ℤ])`; the torsion
vanishes because `χ(S¹) = 0` (§0.3). Prove that the projection to the
second summand is computed by transversality for normal maps that are closed or a CAT isomorphism
on the boundary: for such a normal map `M → Y` with `π₁Y = π × ℤ` and a CAT map `Y → S¹` inducing
the projection, whose fibre `Y₀` over a point has `π₁Y₀ = π`, make the normal map transverse to `Y₀`
(§2.3); the restricted normal map is again closed or a CAT isomorphism on the boundary, and its
obstruction is the second component (Wall, §13B, Proposition 13B.8, for closed problems). Prove
that both are compatible with the algebraic maps of §12.1.

For a normal map that is only a homotopy equivalence on the boundary, the second component is
defined by §12.1 alone. Identifying it with the obstruction of a transverse preimage would need the
boundary homotopy equivalence to be split along the fibre first, which is codimension-one splitting
(Wall, §12B) and is not a target here.

*Needs:* §§0.3, 2.3, 5.3, 8.4, 8.5 and 12.1.

**Checks.**

- The `E₈` normal map over `S⁸` times `S¹` has obstruction `(0, 1)` in
  `L₉(ℤ[ℤ]) ≅ L₉(ℤ) ⊕ L₈(ℤ)`: its transverse preimage over a point of `S¹` is the `E₈` normal map.
- A normal map pulled back from `Y′` along `Y′ × S¹ → Y′` has obstruction in the second summand
  only, since it is a product with `S¹`.

### 12.3 L-groups of free abelian groups

Prove Wall's Theorem 13A.8: for `π = ℤ^r` with trivial w,
`L_n(ℤ[ℤ^r]) ≅ ⊕_(0 ≤ i ≤ r) L_(n−i)(ℤ)^(C(r, i))`, and the decorations s, h and p agree because
`Wh(ℤ^r) = 0` and `K̃₀(ℤ[ℤ^r]) = 0` (§0.1; GeneralAlgebraicKTheory §10.12a). Index the summands by
subsets `A ⊆ {1, …, r}`. For a normal map to `Y = T^r × N`, N a simply connected compact CAT
manifold and `dim Y = n`, that is closed or a CAT isomorphism on the boundary, the A-component of
the obstruction is obtained by making the map transverse to `T^A × N` and taking the simply
connected obstruction `σ₁ ∈ L_(n−r+|A|)(ℤ)` of the restricted normal map, which has dimension
`n − r + |A|` (iterating §12.2 and the augmentation of §8.4). Layer 13 uses `N = Dᵏ`. The formal
statements of the computation, with the summands indexed in the same way, are
`nonempty_evenLGroup_freeAbelian_addEquiv` and `nonempty_oddLGroup_freeAbelian_addEquiv`.

*Needs:* §§0.1, 7.4, 8.4 and 12.1–12.2; GeneralAlgebraicKTheory §10.12a.

**Checks.**

- `L₀(ℤ[ℤ²]) ≅ L₀(ℤ) ⊕ L₃(ℤ)² ⊕ L₂(ℤ) = ℤ ⊕ ℤ/2`.
- For `r = 0` the formula is `L_n(ℤ)`, and for each r the rank of `L_n(ℤ[ℤ^r]) ⊗ ℚ` is the number
  of subsets A with `n − r + |A| ≡ 0 (mod 4)`.

### Dependencies

Layer 12 uses §§0.1 and 0.3, Layers 2, 5, 7 and 8 and GeneralAlgebraicKTheory §§10.5 and 10.12a.

## Layer 13: PL homotopy tori

Write `Tⁿ = ℝⁿ/ℤⁿ`, with coordinate subtori `T^A`, `A ⊆ {1, …, n}`, and `I_j ⊆ L_j(ℤ)` for the
image of `θ : π_j(G/PL) → L_j(ℤ)`, so that `I_j = L_j(ℤ)` for `j ≥ 1`, `j ≠ 4`, `I_4 = 2ℤ` and
`I_0 = 0` (§11.1). For `P ∈ M_n(ℤ)` with `det P ≠ 0` write `p_P : Tⁿ → Tⁿ` for the map induced by
`x ↦ Px`, a covering of degree `|det P|`, and `p_m = p_(mI)`. Every finite connected covering of
`Tⁿ` is isomorphic to some `p_P`, and for `P ∈ GL_n(ℤ)` the map `p_P` is a linear automorphism.

### 13.1 The standard PL torus and the normal invariants of tori

Define the standard PL structure on `Tⁿ`: the PL manifold structure for which the quotient map
`ℝⁿ → Tⁿ` is a local PL homeomorphism, with charts the restrictions of local inverses of the
quotient map to open cubes of side less than 1 (GeometricTopology §1.6). Prove that it exists and is
unique, that the coordinate subtori are PL submanifolds with trivial normal bundle, that every `p_P`
is a PL covering map, and that the cell structure with one cell `e^A` for each A is a PL cell
structure.

For `k ≥ 0`, identify the normal invariants of `Tⁿ × Dᵏ` relative to the boundary with
`[Σᵏ(Tⁿ₊), G/PL]` (§5.3), and define `Φ : [Σᵏ(Tⁿ₊), G/PL] → ∏_(A ⊆ {1,…,n}) L_(|A|+k)(ℤ)` by sending
a normal map, a PL isomorphism on the boundary, to the family of simply connected obstructions `σ₁`
of its restrictions over `T^A × Dᵏ` (§§2.3 and 5.3). Prove that Φ is injective with image
`∏_A I_(|A|+k)`.

Route, by induction over the subcomplexes `K ⊆ Tⁿ` that are unions of coordinate subtori, adding the
subtori `T^B` in order of increasing `|B|`. For such K and `g : Σᵏ(K₊) → G/PL` define `Φ_K(g)` as
the family, over the `T^A ⊆ K`, of `σ₁` of the normal map over `T^A × Dᵏ` relative to the boundary
classified by the restriction of g to `Σᵏ(T^A₊)` (§5.3 for the manifold `T^A × Dᵏ`); `Φ = Φ_(Tⁿ)`.
Each step adds one cell `e^B`, with quotient sphere `S^(|B|+k)` after `Σᵏ`. By the Puppe sequence,
two maps `Σᵏ(K′₊) → G/PL`, `K′ = K ∪ T^B`, with the same restriction to K differ by the pinch action
of some `α ∈ π_(|B|+k)(G/PL)` along `Σᵏ(K′₊) → Σᵏ(K′₊) ∨ S^(|B|+k)`. Restricted to `Σᵏ(T^B₊)` this
cell pinch is the pinch of the top cell of `T^B × Dᵏ` relative to the boundary, which is homotopic
to the pinch of a small disc in its interior. By the pinch compatibility of §5.3 the action is
therefore the connected sum with a normal map over that disc, so by additivity (§8.5) it changes
`σ₁` over `T^B × Dᵏ` by `θ(α)` and changes no component indexed by a subtorus of K. Injectivity of θ
on homotopy groups (§11.1) gives injectivity of `Φ_(K′)` from that of `Φ_K`. Every map from `Σᵏ(K₊)`
extends over `Σᵏ(Tⁿ₊)` by the extension lemma of §3.2, since `G/PL` is a loop space; the pinch
action then moves `σ₁` over `T^B × Dᵏ` by any element of `I_(|B|+k)`. Finally `σ₁` over `T^B × Dᵏ`
always lies in `I_(|B|+k)`. This is clear except for `|B| + k = 4` and `|B| + k = 0`. For
`|B| + k = 0` the normal map is over a point. For `|B| + k = 4`, gluing the normal map to the
identity of `T^B × Dᵏ` along the boundary gives a closed PL 4-manifold of signature `8σ₁`,
smoothable (§3.3) and spin, since its `w₂` is pulled back from a fibre homotopy trivial bundle, so
Rokhlin's theorem (IndexTheory §7.5) gives `16 | 8σ₁`. Prove that under §12.3's identification of
`L_(n+k)(ℤ[ℤⁿ])` with `∏_A L_(|A|+k)(ℤ)`, the obstruction θ on `[Σᵏ(Tⁿ₊), G/PL]` is Φ. This route
replaces Wall's use of Proposition 13B.8 and the characteristic classes of `G/PL` in the proof of
Lemma 15A.1; it is not taken from a source.

*Needs:* §§2.3, 3.2, 3.3, 5.3, 8.5, 11.1 and 12.3; GeometricTopology §1.6; IndexTheory §7.5;
AlgebraicTopology §§4.5 and 5.4.

**Checks.**

- For `n = 0`, Φ is `θ : π_k(G/PL) → L_k(ℤ)`, injective with image `I_k`.
- For `n = 4` and `k = 0`, the component of Φ at `A = {1, 2, 3, 4}` lies in `2ℤ`, and the component
  at `A = ∅` lies in `I_0 = 0` although `L_0(ℤ) = ℤ`: the corresponding summand of `L_4(ℤ[ℤ⁴])` is
  not hit by normal maps to `T⁴`.
- For `n = 1`, the standard PL structure on `T¹` is that of the boundary of a triangle, and
  `p_m` is a PL covering of degree m.

### 13.2 The classification of PL structures on Tⁿ × Dᵏ

Prove Wall's Lemma 15A.1 and Theorem 15A.2: for `n + k ≥ 5`, the maps
`θ : [Σᵏ(Tⁿ₊), G/PL] → L_(n+k)(ℤ[ℤⁿ])` are injective, and there are bijections

```text
S_PL(Tⁿ × Dᵏ, Tⁿ × S^(k−1)) ≅ H^(3−k)(Tⁿ; ℤ/2),
```

natural for the coverings `p_P`, where the right side is zero for `k ≥ 4` (Wall, §15A,
pp. 232–235). For `k = 0`, the sentence after the proof of Lemma 15A.1 on p. 233 writes
`H³(Tⁿ; ℤ)`; the correct group is `H³(Tⁿ; ℤ/2)`, as in the statements of Lemma 15A.1 and
Theorem 15A.2.

The bijection. Injectivity of θ in degrees k and `k + 1` is §13.1. By §10.3 every structure has
normal invariant in `θ⁻¹(0) = 0`, so it lies in the orbit of the base point, and the stabilizer of
every point is the image of `θ_(k+1)` on `[Σ^(k+1)(Tⁿ₊), G/PL]`, since L is abelian. Hence
`∂ : L_(n+k+1)(ℤ[ℤⁿ]) / θ_(k+1)(…) → S_PL(Tⁿ × Dᵏ, ∂)` is a bijection, and by §§12.3 and 13.1 the
quotient is `∏_(|A| = 3−k) L₄(ℤ)/2ℤ`. Identify this with
`Hom(H_(3−k)(Tⁿ; ℤ), ℤ/2) = H^(3−k)(Tⁿ; ℤ/2)` by sending the A-component to the value on `[T^A]`,
with `T^A` oriented by the order of its coordinates.

Naturality, following Wall's proof of Theorem 15A.2 (pp. 234–235). Fix P with `det P ≠ 0` and
identify `π′ = Pℤⁿ` with `ℤⁿ` through P. By §10.3 the transfer τ of §7.4 and the pullbacks `p_P*`
satisfy `∂ ∘ τ = p_P* ∘ ∂` and `τ ∘ θ_(k+1) = θ_(k+1) ∘ p_P*`, so `p_P*` on the structure set is the
map induced by τ on cokernels. Write `L = L_(n+k+1)(ℤ[ℤⁿ])`. Its torsion is the sum of the
components `L_j(ℤ) = ℤ/2` with `j ≡ 2 (mod 4)`, which lie in the image of `θ_(k+1)` because
`I_j = L_j(ℤ)` there, so the cokernel is the quotient of the components with `|A| = 3 − k` by `2ℤ`.
For `|A′| = 3 − k` the composite `λ_(A′)` of τ with the projection to the A′-component is a
homomorphism `L → ℤ`, and it is determined by its values on the image of `θ_(k+1)`, a subgroup of
finite index. Let f be a normal map over `Tⁿ × D^(k+1)` that is a PL isomorphism on the boundary,
closed up by the identity to a normal map over `Tⁿ × S^(k+1)` with bundle `ξ_f`. Its A-component
with `|A| = 3 − k` is σ₁ over the stably parallelizable 4-manifold `T^A × S^(k+1)`, which by §8.5 is
`−⟨p₁(ξ_f), [T^A × S^(k+1)]⟩/24`. The pulled-back normal map has bundle `(p_P × id)*ξ_f`, so

```text
λ_(A′)(θ(f)) = −⟨p₁(ξ_f), (p_P × id)_*[T^(A′) × S^(k+1)]⟩/24 = Σ_(|A| = 3−k) P_(A,A′) Φ_A(f),
```

where `P_(A,A′)` is the minor of P with rows A and columns A′, the coefficient of `[T^A]` in
`(p_P)_*[T^(A′)]`. Two homomorphisms `L → ℤ` that agree on a subgroup of finite index are equal, so
`λ_(A′) = Σ_A P_(A,A′) pr_A` on all of L. On the cokernel, `p_P*` therefore acts on
`Hom(H_(3−k)(Tⁿ; ℤ), ℤ/2)` by precomposition with `(p_P)_*`, which is `p_P*` on
`H^(3−k)(Tⁿ; ℤ/2)`. Wall evaluates the same composite on the image of θ through the characteristic
classes of `G/PL` in Proposition 13B.8; the first Pontryagin class of §3.3 and the four-dimensional
formula of §8.5 suffice here because only the components with `L₄(ℤ)` meet the cokernel.

*Needs:* §§3.3, 7.4, 8.4, 8.5, 10.3, 12.3 and 13.1; AlgebraicTopology §5.4.

**Checks.**

- For `k ≥ 4` the structure set is a point; for `n = 0` this is the relative PL Poincaré conjecture
  of §1.5 for `k ≥ 6`.
- For `n = 3` and `k = 2`, `S_PL(T³ × D², ∂) ≅ H¹(T³; ℤ/2) ≅ (ℤ/2)³`.
- For `n = 5` and `k = 0`, `S_PL(T⁵) ≅ H³(T⁵; ℤ/2) ≅ (ℤ/2)^10`, and all these fake tori have
  trivial normal invariant, hence are stably parallelizable.
- For `k = 0` and `n = 6` the torsion of `L₇(ℤ[ℤ⁶])` is the sum of the `L₂(ℤ) = ℤ/2` components
  indexed by `|A| = 1` and `|A| = 5`; these lie in the image of `θ₁`, so whatever τ does to them
  does not reach the cokernel.

### 13.3 Consequences for coverings and linear automorphisms

For a structure `h : W → Tⁿ × Dᵏ` relative to the boundary write `p_P* h` for the pulled-back
structure on the corresponding covering space of W. Prove, for `n + k ≥ 5`:

- `p_m*` acts on `H^(3−k)(Tⁿ; ℤ/2)` as multiplication by `m^(3−k)`. More generally, if every entry
  of P is even then `p_P*` is zero on `H^(3−k)(Tⁿ; ℤ/2)` for `k ≤ 2`. Hence for `k ≤ 2` and m even,
  `p_m* h` is homotopic relative to the boundary to a PL homeomorphism; for `k ≥ 4`, h itself is.
- Every closed PL manifold M homotopy equivalent to `Tⁿ`, `n ≥ 5`, has a covering of degree `2ⁿ`
  PL homeomorphic to `Tⁿ`: for a homotopy equivalence `h : M → Tⁿ`, the covering of M pulled back
  along `p₂` carries the structure `p₂* h = 0`, so its lift of h is homotopic to a PL
  homeomorphism. The formal statement is `exists_finitePLCover_two_pow_plHomeomorph_torus`.
- For `k = 3`, `p_P*` is the identity of `H⁰(Tⁿ; ℤ/2) = ℤ/2` for every P, so a nontrivial
  structure on `Tⁿ × D³` relative to the boundary stays nontrivial on every finite covering
  `p_P × id`.
- For `P ∈ GL_n(ℤ)`, `p_P` is a PL automorphism of `Tⁿ`, `p_P* h` is `(p_P × id)⁻¹ ∘ h`, and this
  acts on `H^(3−k)(Tⁿ; ℤ/2)` by `p_P*`, that is, through the action of `GL_n(ℤ)` on `Λ^(3−k)` of
  `H¹(Tⁿ; ℤ/2)`, which factors through `GL_n(ℤ/2)` (Wall, §15A, pp. 235–236).

These are the statements about homotopy tori that Kirby and Siebenmann's handle straightening uses
(Kirby–Siebenmann, *Foundational essays on topological manifolds, smoothings, and triangulations*,
Essay V). Wall's Lemma 15A.3, on restricting the
invariant of a homotopy equivalence split along `T^(n−1) ⊂ S¹ × T^(n−1)`, presupposes a
codimension-one splitting and is not a target.

*Needs:* §13.2; AlgebraicTopology §5.3.

**Checks.**

- For `k = 0`, `p₂*` multiplies `H³` by `8 ≡ 0 (mod 2)`, so every fake `Tⁿ` becomes standard on
  the `2ⁿ`-fold covering `p₂`.
- For `n = 2` and `k = 3`, the nontrivial element of `S_PL(T² × D³, ∂)` has invariant in
  `H⁰(T²; ℤ/2)` unchanged by `p_P*` for every P.
- The covering `p_P` with `P = diag(2ⁿ, 1, …, 1)` has degree `2ⁿ` and acts on `H³(Tⁿ; ℤ/2)` by
  fixing the dual basis elements `x_A` with `1 ∉ A` and killing those with `1 ∈ A`, so a covering of
  degree `2ⁿ` other than `p₂` need not make a fake torus standard.

### Dependencies

Layer 13 uses Layers 2, 3, 5, 7, 8 and 10–12, GeometricTopology §1.6, IndexTheory §7.5 and
AlgebraicTopology §§4.5, 5.3 and 5.4.

## Downstream consumers

- **TopologicalManifolds** consumes the classification of PL homotopy tori and its covering
  consequences (§§13.2–13.3) for the torus trick, the PL s-cobordism and Poincaré theorems
  (§§1.4–1.5), the microbundle carrier and `BPL` (§2.1), smoothing theory (§3.3), `G/PL` and its
  homotopy (§§3.2 and 11.1), and Shaneson's splitting (Layer 12), and states topological surgery on
  top of them.
- **PositivityOfUniversalPairings** uses surgery on a normal map (§6.1), to make a bordism between
  closed simply connected 4-manifolds simply connected, in its proof of Wall's h-cobordism theorem.
- **FourManifolds** needs the decorated L-groups with their chain-level model (§§7.1–7.5), `BG`,
  `G/PL`, `π_i(G/PL)` and the Postnikov stage through dimension five (§§3.1, 3.2, 11.1 and 11.2),
  and Shaneson's splitting for `π = ℤ` (§12.3). It lists them among its own supplier requirements
  without citing this roadmap; these sections state them.

## Scope and ownership

This roadmap owns: PL general position, regular neighbourhoods, PL handles, the Whitney trick,
the PL h- and s-cobordism theorems in dimension at least six and the PL Poincaré conjecture in
dimension at least six (Layer 1); the microbundle carrier, PL microbundles, `PL(n)`, `BPL(n)`,
`BPL`, the Kuiper–Lashof theorem, stable normal PL bundles, PL transversality, Pontryagin–Thom for
normal maps and immersion theory in the surgery range (Layer 2); `BG`, the fibres `G/O`, `G/PL` and
`PL/O`, the group structure on normal invariants, the loop space structure of `G/PL` and the
extension lemma for tori, the Hirsch–Mazur smoothing classification with `π_i(PL/O) = Γ_i` and
`Γ_i = 0` for `i ≤ 4`, the first Pontryagin class of PL bundles, the stable J-homomorphism as the
map `π_i(BO) → π_i(BG)` with its value in degree one, and `π_i(G/O)` for `i ≤ 6` (Layer 3); Poincaré
complexes, Spivak fibrations and surgery kernels (Layer 4); normal maps and normal invariants
(Layer 5); surgery below the middle dimension for arbitrary fundamental group (Layer 6); decorated
L-groups `L^s`, `L^h` and `L^p` of rings with involution and of twisted group rings, based
quadratic formations, Rothenberg sequences, the transfer for subgroups of finite index and the
chain-level model, and the comparison of its groups over ℤ with the Wall groups of ℤ (Layer 7); the
surgery obstruction, including the simply connected case (Layer 8); realization and the π-π
theorem (Layer 9); structure sets and the smooth and PL surgery exact sequences (Layer 10); the
homotopy of `G/PL` through its Postnikov stage in dimension five, with the Kervaire–Arf invariant
of the Lie-framed `S³ × S³` (Layer 11); Shaneson's
splitting with its geometric realization for closed problems and problems that are isomorphisms
on the boundary, and the L-groups of free abelian groups (Layer 12); and the standard PL torus and
the classification of PL homotopy tori and of PL structures on `Tⁿ × Dᵏ` relative to the boundary,
with its naturality for linear coverings and automorphisms (Layer 13).

Layer 0 states the Whitehead group, the torsion of based complexes and of homotopy equivalences of
finite CW complexes, and the smooth s-cobordism theorem, as far as the later layers use them. They
belong in WhiteheadTorsionAndSCobordism, which also owns the parts of that theory not stated here:
the realization, classification and duality of smooth h-cobordisms, Chapman's topological
invariance of torsion and the geometric theory of simple homotopy.

It consumes, without redefining: the stable orthogonal group, `BO` and the groups `π_i(O)`
(TopologicalKTheory); the stable stems as a colimit, the Γ-space machine and the quaternionic Hopf
line over `S⁴` (GeneralizedCohomology); `π₁^s`, `π₂^s` and `π₄^s` through `π₆^s`
(StableHomotopyKTheory); `π₃^s`, J in degree three and framed Pontryagin–Thom (StringOrientation);
the Wall groups of ℤ through the signature over eight and the Arf invariant
(GeometryOfNumbersAndQuadraticArithmetic); elementary matrices, `K₁` and its determinant
(AlgebraicKTheory); quadratic L-theory of Poincaré categories and odd groups by formations
(HermitianKTheoryOfPoincareCategories); smooth transversality and Pontryagin–Thom
(TangentialBordism); PL manifolds through charts, local flatness of PL embeddings in codimension at
least three, smooth handle attachment, isotopy extension, Whitehead triangulations, tubular
neighbourhoods, ordered handle decompositions with their moves and Cerf's theorem
(GeometricTopology, CerfTheory); the signature theorem and Rokhlin's theorem (IndexTheory);
Pontryagin classes of vector bundles and of adjoint bundles (CharacteristicClasses); the fundamental
theorem with Nil terms, `K₀` and its Laurent invariance (GeneralAlgebraicKTheory); and homotopy
theory (AlgebraicTopology). The symmetric formations and the unbased Wall formations of
GeometryOfNumbersAndQuadraticArithmetic §6.8 are not reused as carriers, for the reasons given in
§7.3.

Outside this roadmap: surgery in the topological category, `TOP(n)`, `BTOP`, `TOP/PL`, `G/TOP`,
the bordism theories `MSPL` and `MSTOP`, the identification `Γ_i ≅ Θ_i` for `i ≥ 5` and the values
`Γ₅ = Γ₆ = 0`, all owned by TopologicalManifolds; four-dimensional topological surgery
(FourManifolds); the smooth classification of homotopy tori, which needs the finiteness of every
`Γ_i`; the assembly map and the Novikov, Borel and Farrell–Jones conjectures; L-groups of nontrivial
finite groups; UNil, codimension-one splitting along non-separating submanifolds (Wall, §12B) and
Wall's Lemma 15A.3, which presupposes it; controlled surgery; and Sullivan's characteristic classes
of `G/PL` in all degrees, which §§13.1–13.2 replace by an induction over coordinate subtori and the
first Pontryagin class of §3.3.

## Exact supplier contracts

### From Mathlib

- `MonoidAlgebra ℤ π`, `MonoidAlgebra.mapDomainRingHom`, `FundamentalGroup`, `Matrix`,
  `Matrix.conjTranspose`, `Matrix.fromBlocks`, `StarRing`, `FreeAddCommGroup`, `ChainComplex`,
  `ModuleCat`, `Module.Basis`, `Homotopy`, `HomologicalComplex.homotopyCofiber`, `ChartedSpace`,
  `IsManifold`, `HasGroupoid`, `Topology.CWComplex`, `ContinuousMap.HomotopyEquiv`,
  `IsCoveringMap`, `AddCircle`.

### From Tau Ceti

- `TauCeti.AlgebraicK1`, `TauCeti.AlgebraicK1.mk`, `TauCeti.AlgebraicK1.ofUnits`
  (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stable.lean`) for `K₁` and decorations.
- `TauCeti.PLGroupoid` and `TauCeti.IsPLMap` (`TauCeti/Geometry/Manifold/PLGroupoid/`) for PL
  manifolds and PL maps.
- `TauCeti.SphereSurgery` (`TauCeti/Topology/Surgery/Basic.lean`) for the surgered manifold of
  §6.1.
- `TauCeti.cwComplexPreimage` (`TauCeti/Topology/CWComplex/Classical/Covering.lean`) for the CW
  structure of the universal cover in §0.3.

### From TauCetiRoadmap.TopologicalKTheory

- T1.6a: the stable real Grassmannian `BO` classifying stable vector bundles. T7.1: the stable
  orthogonal group O, `ΩBO ≃ O`, and `π_i(O) = ℤ/2, ℤ/2, 0, ℤ, 0, 0, 0` for `i = 0, …, 6`.

### From TauCetiRoadmap.StableHomotopyKTheory

- §7.1: the stable Hopf class η, with `π₁^s = ℤ/2` generated by η and `π₂^s = ℤ/2` generated by
  `η²`. §7.36: `π₄^s = π₅^s = 0` and `π₆^s = ℤ/2`.

### From TauCetiRoadmap.StringOrientation

- §2.3: `Ω^fr_n ≅ π^s_n`, `π₃^s = ℤ/24`, and the stable J on `π₃(O)`, onto with kernel `24ℤ`.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- §6.8: the Wall groups of ℤ, by forms with quadratic refinement for the even degrees and by
  formations for the odd degrees, with the signature over eight and the Arf invariant identifying
  the groups of forms with ℤ and ℤ/2 and the groups of formations zero.

### From TauCetiRoadmap.AlgebraicKTheory

- §§1.1–1.3 elementary matrices, the stable general linear group and Whitehead's lemma; §2.1
  `K₁(R)`, its functoriality in ring maps and the triviality of conjugation in it; §2.3 the
  determinant of a commutative ring and `K₁(ℤ) = {±1}`.

### From TauCetiRoadmap.HermitianKTheoryOfPoincareCategories

- §§1.6, 3.1, 4.4, 4.5, 4.5a, 4.6 and 4.12: L-groups of Poincaré categories, periodicity, low-degree
descriptions by forms and by unbased formations, the free variant `D^f(R)`, and the identification
of Ranicki's quadratic L-groups with quadratic L-theory.

### From TauCetiRoadmap.TangentialBordism

- §2.1 smooth relative transversality; §4.3 Thom and Wu classes; §§5.1–5.5 the normal classifier and
  Pontryagin–Thom.

### From TauCetiRoadmap.GeometricTopology

- §1.3 gluing along the boundary and handle attachment; §1.5 tubular neighbourhoods; §1.6 PL
  manifolds through charts; §2.1 local flatness of PL embeddings in codimension at least three, by
  Zeeman's unknotting theorem, and its failure in codimension two; §3.3 isotopy extension; §3.4
  `Diff(S²) ≃ O(3)` and Cerf's theorem; §11.3 smooth triangulations and combinatorial manifolds.

### From TauCetiRoadmap.CerfTheory

- §§1.2–1.3 relative and cornered triads; §§3.1–3.2 gradient-like fields, attaching and belt
  spheres; §3.2a ordered handle decompositions and the single handle moves; §3.5 realization of
  handle decompositions by Morse data; §5.3 Cerf's theorem `Γ₄ = 0`.

### From TauCetiRoadmap.IndexTheory

- §7.2 the Hirzebruch signature theorem, in dimension four `sign = ⟨p₁/3, [M]⟩`; §7.5 Rokhlin's
  theorem.

### From TauCetiRoadmap.CharacteristicClasses

- §3.3 integral Pontryagin classes, naturality, the Whitney formula modulo 2-torsion and
  `p_i ≡ w_(2i)² (mod 2)`; §7.5 `p₁(su(F)) = c₁(F)² − 4c₂(F)` for the adjoint bundle of a
  Hermitian rank-two bundle F.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.5 the stable stems `colim_k π_(n+k)(S^k)` with their Freudenthal stabilization; §2.8
  Γ-spaces, their connective spectra and the group-completion theorem, for the delooping of `G/PL`;
  §4.5 `p₁(Rξ) = −2c₂(Cξ)` for quaternionic bundles; §5.0 the quaternionic Hopf line over `S⁴`,
  with `⟨c₂, [S⁴]⟩ = 1`, generating `π₄` of the stable Spin classifier.

### From TauCetiRoadmap.GeneralAlgebraicKTheory

- §10.5 the fundamental theorem with Nil terms; §10.12a polynomial and Laurent invariance of `K₀`.

### From TauCetiRoadmap.AlgebraicTopology

- §§1.4, 2.6, 4.1–4.5, 4.7, 4.8, 5.3, 5.4, 5.8, 6.1–6.4, 7.1–7.3, 8.3, 8.4, 8.5, 8.8, 8.8c, 8.9,
8.18 and 8.20: van Kampen, local systems, cellular chains with local coefficients, pointed
quotients, cofibrations and cellular approximation, realizations, compact generation, covers and
transfer, pointed covers, torus homology, the Euler characteristic, duality, Hurewicz, Whitehead,
classifying spaces, Eilenberg–MacLane models, obstruction theory and Postnikov sections.

## References

- C. T. C. Wall, *Surgery on compact manifolds*, 2nd ed., ed. A. Ranicki, Math. Surveys Monogr. 69,
  Amer. Math. Soc. (1999). Page numbers refer to this edition.
- A. Ranicki, *Algebraic and geometric surgery*, Oxford Math. Monogr. (2002).
- A. Ranicki, *Algebraic L-theory and topological manifolds*, Cambridge Tracts in Math. 102 (1992).
- A. Ranicki, *The algebraic theory of surgery I, II*, Proc. London Math. Soc. 40 (1980).
- A. Ranicki, *Exact sequences in the algebraic theory of surgery*, Math. Notes 26, Princeton
  (1981).
- A. Ranicki, *Algebraic L-theory IV. Polynomial extension rings*, Comment. Math. Helv. 49 (1974);
  *Lower K- and L-theory*, LMS Lecture Note Ser. 178 (1992).
- J. Shaneson, *Wall's surgery obstruction groups for G × Z*, Ann. of Math. 90 (1969).
- W.-C. Hsiang and J. Shaneson, *Fake tori*, in *Topology of Manifolds* (Athens, Georgia, 1969),
  Markham (1970).
- R. Kirby and L. Taylor, *A survey of 4-manifolds through the eyes of surgery*, in *Surveys on
  Surgery Theory*, vol. 2, Ann. of Math. Stud. 149 (2001); arXiv:math/9803101.
- W. Lück and A. Ranicki, *Surgery transfer*, in *Algebraic topology, Göttingen 1987*, Lecture Notes
  in Math. 1361 (1988).
- J. M. Boardman and R. M. Vogt, *Homotopy everything H-spaces*, Bull. Amer. Math. Soc. 74 (1968).
- R. Kirby and L. Siebenmann, *Foundational essays on topological manifolds, smoothings, and
  triangulations*, Ann. of Math. Stud. 88 (1977).
- C. Rourke and B. Sanderson, *Introduction to piecewise-linear topology*, Springer (1972).
- M. Hirsch and B. Mazur, *Smoothings of piecewise linear manifolds*, Ann. of Math. Stud. 80 (1974).
- J. Milnor, *Microbundles I*, Topology 3 (1964); *Lectures on the h-cobordism theorem*, Princeton
  (1965).
- N. Kuiper and R. Lashof, *Microbundles and bundles I*, Invent. Math. 1 (1966).
- A. Haefliger and V. Poenaru, *La classification des immersions combinatoires*, Publ. Math. IHÉS
  23 (1964); A. Haefliger and C. T. C. Wall, *Piecewise linear bundles in the stable range*,
  Topology 4 (1965).
- M. Spivak, *Spaces satisfying Poincaré duality*, Topology 6 (1967).
- J. Stasheff, *A classification theorem for fibre spaces*, Topology 2 (1963).
- R. Williamson, *Cobordism of combinatorial manifolds*, Ann. of Math. 83 (1966).
- W. Browder, *Surgery on simply-connected manifolds*, Springer (1972).
- D. C. Ravenel, *Complex cobordism and stable homotopy groups of spheres*, 2nd ed., AMS Chelsea
  Publishing (2004).
- J. Lurie, *Topics in geometric topology*, lecture notes, MIT 18.937 (2009).
- W. Lück, *A basic introduction to surgery theory*, in *High-dimensional manifold theory*, ICTP
  Lect. Notes 9 (2002); cited in the author's version of 27 October 2004.
- H. Bass, A. Heller and R. Swan, *The Whitehead group of a polynomial extension*, Publ. Math.
  IHÉS 22 (1964).
- M. Kervaire, *Le théorème de Barden–Mazur–Stallings*, Comment. Math. Helv. 40 (1965).
