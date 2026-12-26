# Roadmap: Whitehead torsion, simple homotopy and the s-cobordism theorem

**Summary.** The Whitehead group of a group π is the abelian group
`Wh(π) = K₁(ℤ[π]) / ⟨±g : g ∈ π⟩`, the algebraic K₁ of the integral group ring modulo the classes
of the trivial units. An acyclic chain complex of finitely generated free `ℤ[π]`-modules with
preferred bases up to the action of `±π` has a torsion in `Wh(π)`, an alternating product of the
determinants of its differentials made precise in K₁. Applied to the cellular chain complex of the
universal cover, this gives the Whitehead torsion `τ(f) ∈ Wh(π₁ Y)` of a homotopy equivalence
`f : X → Y` of finite connected CW complexes.

The first main theorem is Whitehead's: `f` is a simple homotopy equivalence, homotopic to a
composite of elementary expansions and collapses of cells, exactly when `τ(f) = 0`; and every
element of `Wh(π₁ X)` is the torsion of a homotopy equivalence out of X. The second is Chapman's
topological invariance: every homeomorphism of finite CW complexes is a simple homotopy
equivalence, so the torsion of a homotopy equivalence depends only on the underlying spaces, and
a compact smooth manifold has a well-defined simple homotopy type.

The third is the smooth s-cobordism theorem of Barden, Mazur and Stallings. Let `(W; M₀, M₁)` be
a compact connected smooth h-cobordism of dimension at least six, so that both inclusions
`Mᵢ → W` are homotopy equivalences. Then W is diffeomorphic to `M₀ × [0, 1]`, by a diffeomorphism
that is the identity on `M₀`, exactly when the torsion `τ(W, M₀) ∈ Wh(π₁ W)` vanishes. Moreover,
for a closed connected `M₀` of dimension at least five, every element of `Wh(π₁ M₀)` is the
torsion of an h-cobordism on `M₀`, and two h-cobordisms on `M₀` are diffeomorphic relative to `M₀`
exactly when their torsions agree. Since `Wh(1) = Wh(ℤⁿ) = 0`, an h-cobordism of dimension at
least six with free abelian fundamental group is a product; since `Wh(ℤ/5)` is infinite, there
are h-cobordisms of every dimension at least six that are not products.

The roadmap builds on [AlgebraicKTheory](../AlgebraicKTheory/README.md), which supplies K₁ of a
ring, elementary matrices and Whitehead's lemma, on
[AlgebraicTopology](../AlgebraicTopology/README.md) for cellular chains, CW pairs and covering
spaces, and on [CerfTheory](../CerfTheory/README.md) for ordered handle decompositions of a Morse
function and the single handle moves. It feeds the PseudoIsotopy roadmap, which consumes the
handle chain complex, the Whitney trick with fundamental group and handle trading of Layer 5.

Layer 0 states the facts about cell-like maps and Hilbert cube manifolds that Layer 4 uses.
Layer 1 defines the Whitehead group and computes it for the trivial group, torsion-free abelian
groups and `ℤ/5`. Layer 2 defines the torsion of a based acyclic chain complex over a ring and
proves its algebraic properties. Layer 3 builds the torsion of CW pairs and homotopy equivalences
and proves Whitehead's theorem. Layer 4 proves Chapman's topological invariance through Hilbert
cube manifolds. Layer 5 develops the handle theory of h-cobordisms with arbitrary fundamental
group and proves the s-cobordism theorem with its realization and classification.

## Conventions

1. **Rings and modules.** Rings are associative and unital. Modules are left modules; a free
   module `Rⁿ` has row vectors, and the homomorphism `Rᵐ → Rⁿ` with matrix A (an `m × n` matrix)
   is `x ↦ x A`, so that the i-th row of A is the image of the i-th basis vector and the matrix
   of `g ∘ f` is `A_f A_g`. Since K₁ is abelian, the class of a composite is the sum of the
   classes in either order.
2. **K₁.** `K₁(R)` is Tau Ceti's `TauCeti.AlgebraicK1 R`, the abelianization of the stable
   general linear group (AlgebraicKTheory §2.1). Tau Ceti writes it multiplicatively; this
   roadmap writes `K₁` and `Wh` additively in prose and multiplicatively in Lean.
   `[A] ∈ K₁(R)` is the class of an invertible matrix A, `TauCeti.AlgebraicK1.mk`, and
   `TauCeti.AlgebraicK1.ofUnits` sends a unit u to the class of the `1 × 1` matrix `(u)`.
   The reduced group is `K̃₁(R) = K₁(R) / ⟨[−1]⟩`.
3. **Group rings.** `ℤ[π]` is Mathlib's `MonoidAlgebra ℤ π`, with `MonoidAlgebra.of ℤ π` the
   inclusion of π. The trivial units are `±g`, `g ∈ π`. A homomorphism `φ : π → π'` induces
   `ℤ[π] → ℤ[π']` (`MonoidAlgebra.mapDomainRingHom`), hence `φ_* : Wh(π) → Wh(π')`. An
   orientation character `w : π → {±1}` gives the involution `Σ n_g g ↦ Σ n_g w(g) g⁻¹` of
   `ℤ[π]`, the transpose-conjugate on matrices, and the involution `τ ↦ τ̄` of `Wh(π)`.
4. **Torsion convention.** For a based acyclic complex C with chain contraction δ,
   `τ(C) = [(d + δ)_odd] ∈ K̃₁(R)`, the class of the matrix of
   `d + δ : C_odd → C_even` in the given bases. The two-term complex `R --a--> R` in degrees 1
   and 0, a a unit, has `τ = [a]`. This is Milnor's convention in *Whitehead torsion*, §3,
   p. 365; Tau Ceti's field-valued `HomologicalComplex.reidemeisterTorsion` is its inverse: for
   that complex over a field it is `a⁻¹` (§2.3 compares the two).
5. **CW complexes and covers.** CW complexes are Mathlib's `Topology.RelCWComplex` and
   `Topology.CWComplex` on Hausdorff spaces, with AlgebraicTopology's cellular chains (§§4.1–4.3)
   and Tau Ceti's lifted CW structure on a covering space (`TauCeti.cwComplexPreimage`). For a
   connected finite CW complex X with base point, `p : X̃ → X` is its universal cover and π acts on
   X̃ on the left by deck transformations, so the cellular chains `C_*(X̃)` are free left
   `ℤ[π]`-modules. A preferred basis is a choice of one lift and one orientation of each cell;
   other choices change the basis by matrices of trivial units and permutations.
6. **h-cobordisms.** A smooth h-cobordism `(W; M₀, M₁)` is a compact connected smooth manifold W
   with boundary the disjoint union of the closed manifolds `M₀` and `M₁`, both inclusions being
   homotopy equivalences. This roadmap states it directly, without orientations or collars:
   `M₀` is an open and closed subset of the boundary with Tau Ceti's boundary manifold structure
   (`TauCeti.boundaryChartedSpace`), and `M₁` its complement. The dimension of W is `n + 1`.
   The relative form allows `∂W = M₀ ∪ (∂M₀ × [0, 1]) ∪ M₁` with a fixed product structure on
   the vertical part, as a cornered triad of CerfTheory §1.3. "Diffeomorphic rel `M₀`" means by
   a diffeomorphism that is the identity on `M₀` (and on the vertical part in the relative form).
7. **Torsion of an h-cobordism.** `τ(W, M₀) ∈ Wh(π₁ W)` is the torsion of the inclusion
   `M₀ → W` for any smooth triangulation, or equivalently (§5.1) of the based handle chain
   complex of any handle decomposition of W on `M₀`. Base points and identifications of
   fundamental groups are along paths; the conjugation action is trivial on `Wh` (§1.1), so the
   torsion is independent of these choices.

## Layer 0: cell-like maps and Hilbert cube manifolds

This layer states the facts about cell-like maps and Hilbert cube manifolds that Layer 4 uses.
They belong to the roadmaps CellLikeMapsAndNearHomeomorphisms (its Layers 1 and 3),
HilbertCubeAndZSets (its Layer 1) and HilbertCubeManifolds (its Layers 1, 3 and 4).

### 0.1 Cell-like maps and near-homeomorphisms

Spaces are metrizable, maps are continuous, and metric ANRs are those of AlgebraicTopology §8.11.
A map `f : X → Y` is a *near-homeomorphism* when for every open cover `𝒰` of Y there is a
homeomorphism `h : X ≃ₜ Y` such that for each x some member of `𝒰` contains `f x` and `h x`; for
compact metric X and Y this says that f is a uniform limit of homeomorphisms. A compact space K is
*cell-like* when it is nonempty and every map from K to a metric ANR is null-homotopic, and a map
is *cell-like* when it is proper and surjective and its fibres are cell-like. Prove that a compact
contractible space is cell-like, by composing a contraction with the map, and that for a cell-like
f and a space K the product `f × id_K` is cell-like, its fibres being those of f times a point.

*Needs:* Mathlib `Homeomorph`, `IsProperMap`, `ContinuousMap.Nullhomotopic`, `ContractibleSpace`;
AlgebraicTopology §8.11.

### 0.2 Hilbert cube manifolds

The Hilbert cube is `Q = ℕ → unitInterval` with the product topology. A *Q-manifold* is a second
countable Hausdorff space in which every point has an open neighbourhood homeomorphic to an open
subset of Q (a `ChartedSpace Q` structure). Prove:

- `Q × Q` is homeomorphic to Q, by regrouping the coordinates along a bijection `ℕ ⊕ ℕ ≃ ℕ`;
- Q is a metric ANR: `x ↦ (((n + 1) x n + 1) / 2)ₙ` is a homeomorphism onto Q from the compact
  convex subset `{x | ∀ n, |x n| ≤ 1 / (n + 1)}` of `ℓ²`, to which maps from closed subsets of
  metric spaces extend by Dugundji's theorem (AlgebraicTopology §8.11);
- **Edwards's theorems**: if M is a Q-manifold and `π : M → X` is a cell-like map onto a locally
  compact metric ANR, then `π × id_Q : M × Q → X × Q` is a near-homeomorphism; and `X × Q` is a
  Q-manifold for every locally compact separable metric ANR X (Toruńczyk, *On CE-images of the
  Hilbert cube and characterization of Q-manifolds*, p. 31 and §1, (F), p. 34, where both are
  stated as Edwards's, with references to Chapman's *Lectures on Hilbert cube manifolds*, §§43–44).

*Needs:* §0.1; Mathlib `unitInterval`, `ChartedSpace`, `lp`; AlgebraicTopology §8.11.

**Checks.**
- For the Cantor set C, `C × Q` is not a Q-manifold: its components `{c} × Q` are not open, while
  Q is locally connected. The ANR hypothesis of Edwards's second theorem is needed.

## Layer 1: the Whitehead group

### 1.1 Trivial units, `K̃₁` and `Wh(π)`

Define the trivial unit `s · g` of `ℤ[π]` for `s ∈ {±1}` and `g ∈ π` (`trivialUnit`), the
subgroup of `K₁(ℤ[π])` generated by the classes of the `1 × 1` matrices `(±g)`
(`trivialUnitsSubgroup`) and the quotient `Wh(π)` (`WhiteheadGroup`), with its quotient map
from `K₁(ℤ[π])` and from `K̃₁(ℤ[π])` (Milnor, *Whitehead torsion*, §6, p. 373). Prove:

- **Functoriality.** A homomorphism `φ : π → π'` induces `φ_* : Wh(π) → Wh(π')` through
  `TauCeti.AlgebraicK1.map` of `ℤ[φ]`, since `ℤ[φ](±g) = ±φ(g)`; `id_* = id` and
  `(ψ ∘ φ)_* = ψ_* ∘ φ_*` (Milnor, *Whitehead torsion*, p. 373).
- **Inner automorphisms act trivially.** Conjugation by `h ∈ π` induces the identity on
  `Wh(π)`: on `K₁` it is conjugation of matrices by the unit `h`, trivial in K₁ by Whitehead's
  lemma (AlgebraicKTheory §1.3; Milnor, *Whitehead torsion*, Lemma 6.1, p. 373). Hence
  `Wh(π₁(X, x))` for a path-connected X is independent of the base point up to a canonical
  isomorphism, the change of base point along a path.
- **The involution.** For an orientation character w, the anti-automorphism of `ℤ[π]` of
  Conventions 3 induces an involution of `Wh(π)` (transpose-conjugate on matrices, which sends
  elementary matrices to elementary matrices and trivial units to trivial units; Milnor,
  *Whitehead torsion*, p. 373, for the trivial character, and the Remark on p. 398 for a
  nontrivial one).
- **Filtered colimits.** `Wh` commutes with filtered colimits of groups (K₁ commutes with
  filtered colimits of rings, AlgebraicKTheory §2.1, and `ℤ[colim π_i] = colim ℤ[π_i]`).

*Needs:* AlgebraicKTheory §§1.1–1.3, 2.1; Tau Ceti `TauCeti.AlgebraicK1`,
`TauCeti.AlgebraicK1.ofUnits`, `TauCeti.AlgebraicK1.map`; Mathlib `MonoidAlgebra`,
`MonoidAlgebra.mapDomainRingHom`.

**Checks.**
- `[−1]` and the classes `[g]` lie in the kernel of `K₁(ℤ[π]) → Wh(π)`, while `[−1] ≠ 0` in
  `K₁(ℤ[π])` (it maps to `−1 ∈ K₁(ℤ) = {±1}` under the augmentation): the quotient by the
  trivial units is not the identity even for `π = 1`.
- For `π = ℤ/2 = {1, t}`, the unit `t` has class of order dividing two in `K₁(ℤ[π])` and is
  trivial in `Wh(π)`; a definition dividing only by `[−1]` would keep it.

### 1.2 The trivial group

Prove `Wh(1) = 0` (`subsingleton_whiteheadGroup_unit`): `ℤ[1] = ℤ`, `K₁(ℤ) = {±1}` by the
determinant (AlgebraicKTheory §2.3, `kOne_int`), and `±1` are trivial units. For every π the
map `Wh(1) → Wh(π)` induced by `1 → π` is split by the map induced by `π → 1`, so `Wh(1) = 0` is
the statement that the summand of `Wh(π)` coming from the trivial group vanishes.

*Needs:* §1.1; AlgebraicKTheory §2.3.

### 1.3 Torsion-free abelian groups

Prove the Bass–Heller–Swan theorems for a left regular ring A (left noetherian, every finitely
generated left module of finite projective dimension): `K₁(A) → K₁(A[t])` is an isomorphism
(Theorem 1, p. 62), and `K₁(A) ⊕ K₀(A) → K₁(A[t, t⁻¹])`, the first map induced by inclusion and
the second by `[P] ↦ [t · id on A[t, t⁻¹] ⊗ P]`, is an isomorphism (Theorem 2, p. 63). Deduce
their corollary (p. 63): for a free abelian group T of finite rank and a left regular A with
`K₀(A) ≅ ℤ` generated by `[A]`, `K₁(A[T]) ≅ T ⊕ K₁(A)`, the summand T embedded by
`t ↦ [(t)]`; and by their direct-limit remark, the same for every torsion-free abelian group T.
For `A = ℤ` this gives `K₁(ℤ[T]) = {±t}` and `Wh(T) = 0`
(`subsingleton_whiteheadGroup_of_isMulTorsionFree`). Route: GeneralAlgebraicKTheory §10.5 gives
the decomposition `K₁(A[t, t⁻¹]) ≅ K₁(A) ⊕ K₀(A) ⊕ NK₁(A) ⊕ NK₁(A)` for every ring; Theorem 1
is the vanishing `NK₁(A) = 0` for left regular A, proved by Bass–Heller–Swan through their
matrix criterion (§2), the passage to all finitely generated modules (§3) and, for left regular
rings, the comparison of K₁ computed with all modules and with projectives (Theorem 3, p. 69,
proved in §4); the iteration over several variables uses Hilbert's syzygy theorem (A left regular
implies `A[t]` and `A[t, t⁻¹]` left regular, p. 61) and the invariance of `K₀` of left regular
rings under `A ↦ A[t, t⁻¹]` (their corollary to Grothendieck's theorem, p. 61, proved in §§5–6),
which follows from GeneralAlgebraicKTheory §4.6 (`K₀ = G₀` for a left noetherian ring whose
finitely generated modules have finite projective resolutions) and §10.12a (polynomial and
Laurent invariance of noetherian `G₀`).

*Needs:* §1.1; GeneralAlgebraicKTheory §§4.6, 10.5, 10.12a; AlgebraicKTheory §§2.1–2.3; Mathlib
`LaurentPolynomial`, `IsNoetherianRing`.

**Checks.**
- For `T = ℤ` the unit `t` of `ℤ[t, t⁻¹]` has class of infinite order in `K₁` and is trivial in
  `Wh(ℤ)`; `Wh(ℤ) = 0` is the statement that every invertible matrix over `ℤ[t, t⁻¹]` is a product
  of elementary matrices and a diagonal matrix `diag(±tᵏ, 1, …, 1)` after stabilization.
- Torsion-freeness is needed: `Wh(ℤ/5) ≠ 0` (§1.4).

### 1.4 A nontrivial Whitehead group

Let `t` generate `ℤ/5` and `u = t + t⁴ − 1 ∈ ℤ[ℤ/5]`. Prove that u is a unit with inverse
`v = t² + t³ − 1`: with `a = t + t⁴`, `b = t² + t³` and `N = 1 + t + ⋯ + t⁴`, one has
`a + b = N − 1` and `ab = t³ + t⁴ + t⁶ + t⁷ = N − 1`, so `(a − 1)(b − 1) = ab − a − b + 1 = 1`.
Prove that the class of u in `Wh(ℤ/5)` has infinite order (`infinite_whiteheadGroup_zmod_five`;
Milnor, *Whitehead torsion*, Example 6.6, pp. 374–375):
the ring map `ℤ[ℤ/5] → ℂ`, `t ↦ ζ = e^(2πi/5)`, followed by the determinant
`K₁(ℂ) ≅ ℂˣ` (AlgebraicKTheory §2.3, `kOne_divisionRing`) and the absolute value, sends every
trivial unit to 1 and u to `|2 cos(2π/5) − 1| = (3 − √5)/2 ≠ 1`, so no power of `[u]` lies in the
trivial-unit subgroup.

*Needs:* §1.1; AlgebraicKTheory §2.3; Mathlib `Complex.exp`, `Real.cos`.

**Checks.**
- `2 cos(2π/5) = (√5 − 1)/2`, so the image of u is `(√5 − 3)/2`, of absolute value about
  `0.382`; the image of v is `−2 cos(π/5) − 1 = −(√5 + 3)/2`, and the product is 1.
- The analogous element for `ℤ/3` is not a unit: in `ℤ[ℤ/3]`, `t + t² − 1` maps to `1` under the
  augmentation but to `ζ₃ + ζ₃² − 1 = −2` under `t ↦ ζ₃`, which is not a unit of `ℤ[ζ₃]`. The
  construction needs the real unit `2 cos(2π/5) − 1` of `ℤ[ζ₅]` of absolute value different
  from one.

## Layer 2: torsion of based acyclic chain complexes

### 2.1 Based complexes and their torsion

Fix a ring R with invariant basis number (true for every `ℤ[π]`, by the augmentation to ℤ). A
based complex is a bounded chain complex C of finitely generated free left R-modules, each with
an ordered basis (Mathlib's `Basis`), as a `ChainComplex (ModuleCat R) ℤ`. Two bases of `Cᵢ` are
equivalent when the change-of-basis matrix has trivial class in `K̃₁(R)`. For an acyclic based
complex choose a chain contraction δ (`δd + dδ = id`; it exists because the cycles are stably
free and each sequence `0 → Zᵢ → Cᵢ → Zᵢ₋₁ → 0` splits) and define
`τ(C) = [(d + δ)_odd] ∈ K̃₁(R)` (Conventions 4). Prove:

- `(d + δ) : C_odd → C_even` is an isomorphism, its inverse being `(d + δ)` from `C_even` in the
  opposite direction composed with the unipotent `(1 + δ²)`-correction (Cohen, *A course in
  simple-homotopy theory*, §15), and `τ(C)` does not depend on δ: two contractions differ by a
  unipotent triangular change, trivial in K₁.
- Equivalent bases give the same torsion; replacing the basis `cᵢ` of `Cᵢ` by a basis `c′ᵢ`
  changes `τ(C)` by `(−1)^(i+1) [c′ᵢ/cᵢ]`, where `[c′ᵢ/cᵢ]` is the class of the matrix whose
  rows are the vectors of `c′ᵢ` written in the basis `cᵢ`.
- The equivalent definition by bases of boundaries: with `Bᵢ` the boundaries and `bᵢ` stable
  bases of them, `τ(C) = Σ (−1)ⁱ [bᵢ bᵢ₋₁ / cᵢ]`, the class of the change of basis from the given
  basis `cᵢ` to the basis formed by `bᵢ` and lifts of `bᵢ₋₁` (Milnor, *Whitehead torsion*, §3,
  p. 365, extended to stably free boundaries in §4, pp. 369–370). This is the definition by which
  Tau Ceti's field torsion is built.

*Needs:* §1.1; AlgebraicKTheory §§1.1–1.3, 2.1–2.2; Mathlib `ChainComplex`, `ModuleCat`,
`Basis`, `Homotopy`.

**Checks.**
- The two-term complex `R --a--> R`, a a unit, has `τ = [a]`; with the generator of the target
  replaced by `−1` times it, the torsion is `[−a] = [a]` in `K̃₁`.
- The sign of the basis change: over ℚ, replace the generator f of the target of `ℚ --a--> ℚ` by
  `2f`. The differential becomes `e ↦ (a/2) · (2f)`, so the torsion becomes `[a] − [2]`, as the
  rule with `(−1)^(0+1) [2]` predicts; the opposite sign would give `[a] + [2]`, which differs in
  `K̃₁(ℚ) = ℚˣ/{±1}`. Replacing a generator by its negative cannot see this sign, since
  `[−1] = 0` in `K̃₁`.
- A non-acyclic complex has no torsion: `ℤ --2--> ℤ` over ℤ has homology `ℤ/2` in degree 0.

### 2.2 Properties of the torsion

Prove:

- **Sum formula.** For a short exact sequence `0 → C' → C → C'' → 0` of acyclic based complexes
  with compatible bases (the basis of each `Cᵢ` is the basis of `C'ᵢ` followed by lifts of that
  of `C''ᵢ`), `τ(C) = τ(C') + τ(C'')` (Milnor, *Whitehead torsion*, Theorem 3.1, p. 365).
- **Shift and sum.** `τ(C[1]) = −τ(C)` and `τ(C ⊕ D) = τ(C) + τ(D)`.
- **Base change.** For a ring map `f : R → S`, `τ(S ⊗_R C) = f_* τ(C)`.
- **Torsion of a chain equivalence.** For a chain homotopy equivalence `f : C → D` of based
  complexes, `τ(f)` is the torsion of its mapping cone with the concatenated bases; it is additive
  under composition, `τ(g ∘ f) = τ(g) + τ(f)`, and depends only on the chain homotopy class of f.
- **Acyclic as zero map.** For an acyclic based C, `τ(0 → C) = τ(C)`.

*Needs:* §2.1; Mathlib `HomologicalComplex.mappingCone`, `ShortComplex.ShortExact`.

### 2.3 Comparison with determinants and with Tau Ceti's field torsion

For a commutative ring R the determinant `K₁(R) → Rˣ` (AlgebraicKTheory §2.3) sends `τ(C)` to
`±det((d + δ)_odd)`. For a field F with `K̃₁(F) = Fˣ / {±1}`, prove that the image of `τ(C)` is
the class modulo sign of the inverse of Tau Ceti's `HomologicalComplex.reidemeisterTorsion` of
C with the same bases. For a ring map `ρ : ℤ[π] → F`, the Reidemeister torsion of the
ρ-twisted complex is `det ρ_*(τ(C))⁻¹` up to `± ρ(π)`, so Reidemeister torsions are images of the
Whitehead torsion.

*Needs:* §§2.1–2.2; AlgebraicKTheory §2.3; Tau Ceti `HomologicalComplex.reidemeisterTorsion`,
`HomologicalComplex.reidemeisterTorsion_eq_det_zpow`.

**Checks.**
- For `F --a--> F` in degrees 1 and 0, `τ = [a]` while `reidemeisterTorsion = a⁻¹`
  (`HomologicalComplex.reidemeisterTorsion_eq_det_zpow`): the two conventions are inverse, and a
  comparison omitting the inverse fails already for `a = 2` over ℚ.

## Layer 3: torsion of CW complexes and simple homotopy equivalence

### 3.1 The torsion of a CW pair and of a homotopy equivalence

For a finite connected CW pair `(K, L)` such that `L → K` is a homotopy equivalence, with
universal cover `p : K̃ → K` and `L̃ = p⁻¹(L)`, the relative cellular complex `C_*(K̃, L̃)` is a
complex of free left `ℤ[π₁ K]`-modules, acyclic, with a preferred basis up to trivial units and
order (Conventions 5). Define `τ(K, L) ∈ Wh(π₁ K)` as the image of its torsion. For a cellular
homotopy equivalence `f : X → Y` of finite connected CW complexes, define
`τ(f) = f'_* τ(M_f, X) ∈ Wh(π₁ Y)` through the mapping cylinder `M_f` (a finite CW complex
containing X as a subcomplex, with the retraction `M_f → Y`; Milnor, *Whitehead torsion*, §7,
p. 382); for an arbitrary homotopy equivalence use a cellular approximation. Prove independence
of the cellular approximation, of the choices of lifts and orientations, and of base points.

*Needs:* §§1.1, 2.1–2.2; AlgebraicTopology §§4.1–4.3, 4.5, 5.8; Tau Ceti
`TauCeti.cwComplexPreimage`, `TauCeti.cellPreimageEquiv`; Mathlib `Topology.RelCWComplex`,
`IsCoveringMap`.

### 3.2 Formulas

Prove:

- **Composition.** `τ(g ∘ f) = τ(g) + g_* τ(f)`; homotopic maps have equal torsion (Milnor,
  *Whitehead torsion*, Lemmas 7.7–7.8, p. 382).
- **Sum formula.** Let `K = K₁ ∪ K₂` and `L = L₁ ∪ L₂` be connected finite CW complexes, unions
  of subcomplexes, with `K₀ = K₁ ∩ K₂` and `L₀ = L₁ ∩ L₂`, and let `f : K → L` be a cellular
  homotopy equivalence that restricts to homotopy equivalences `fᵢ : Kᵢ → Lᵢ` for `i = 0, 1, 2`.
  Then `τ(f) = j₁* τ(f₁) + j₂* τ(f₂) − j₀* τ(f₀)`, where `jᵢ : Lᵢ → L` are the inclusions and,
  for a disconnected `Lᵢ`, `jᵢ* τ(fᵢ)` is the sum over the components C of `Lᵢ` of the images of
  the torsions of the restrictions `Kᵢ ∩ f⁻¹(C) → C`.
- **Product formula.** For a finite connected CW complex P, `τ(f × id_P) = χ(P) · i_* τ(f)`.
- **Subdivision.** A subdivision of a finite CW complex (in particular of a finite simplicial
  complex) has identity of torsion zero (Milnor, *Whitehead torsion*, Theorem 7.1, p. 378).
- **Duality.** Let C be a based acyclic complex of free left `ℤ[π]`-modules, w an orientation
  character and m an integer. The dual complex `C^(m−*)` has in degree i the dual of `C_(m−i)`,
  made a left module through the involution of Conventions 3 for w, with the dual bases and the
  duals of the differentials. It is acyclic, and in `Wh(π)` its torsion is
  `τ(C^(m−*)) = (−1)^(m−1) τ̄(C)`, the bar being the involution of §1.1 for w. §5.5 applies it
  with `m = n + 1` to the handle chain complex of an h-cobordism of dimension `n + 1` and to that
  of the decomposition turned upside down, which are dual in this sense (Milnor, *Whitehead
  torsion*, Duality Theorem and its proof, pp. 394–397).

*Needs:* §3.1; AlgebraicTopology §§4.3, 7.1–7.3.

**Checks.**
- The identity of a finite CW complex has torsion zero; a homotopy equivalence of simply connected
  complexes has torsion in `Wh(1) = 0`.
- For P the circle, `χ(P) = 0`, so `f × id_{S¹}` has torsion zero for every f: this is the
  formula behind the vanishing of torsions after crossing with a circle.

### 3.3 Elementary expansions, simple homotopy equivalence and Whitehead's theorem

An elementary expansion of a CW complex L is `K = L ∪ eⁿ⁻¹ ∪ eⁿ` where `(Dⁿ, Dⁿ⁻¹)` is attached
along `Sⁿ⁻¹ = Dⁿ⁻¹₊ ∪ Dⁿ⁻¹₋` with `Dⁿ⁻¹₋` going into `Lⁿ⁻¹` and `Dⁿ⁻¹₊` onto the new cell; the
inverse is an elementary collapse. A homotopy equivalence of finite CW complexes is simple when
it is homotopic to a finite composite of expansions, collapses and their homotopy inverses.
Prove:

- **Whitehead's theorem.** A homotopy equivalence f of finite connected CW complexes is simple
  exactly when `τ(f) = 0`. Route: an elementary expansion has a two-term relative complex with
  differential `±g`, so simple equivalences have zero torsion; conversely reduce a pair `(K, L)`
  with `L → K` a homotopy equivalence to a pair whose cells lie in two adjacent dimensions by
  trading cells (expansions of trivial pairs and handle-like moves), and read the relative
  complex as an invertible matrix whose elementary reduction is realized by cell slides.
- **Realization.** For every finite connected CW complex L and `x ∈ Wh(π₁ L)` there is a finite CW
  complex `K ⊇ L` such that L is a strong deformation retract of K and `τ(K, L) = x`, with
  `K − L` consisting of cells in two adjacent dimensions `n − 1, n` for any `n ≥ 3`.
- **Classification of simple homotopy types.** For a finite connected CW complex X, the simple
  homotopy types of the finite CW complexes homotopy equivalent to X are in bijection with the
  orbits of `Wh(π₁ X)` under the action `h · x = τ(h) + h_* x` of the group of homotopy classes
  of homotopy self-equivalences h of X: a complex Y with a homotopy equivalence `g : Y → X` goes
  to the orbit of `τ(g)`, which does not depend on g by the composition formula of §3.2.

*Needs:* §§3.1–3.2; AlgebraicTopology §§4.5, 8.5, 8.18.

**Checks.**
- The inclusion of a point into the closed disc `D²`, with its standard structure (one 0-cell,
  one 1-cell, one 2-cell) is a single elementary expansion, the 2-cell running once over the new
  1-cell, and has torsion zero.
- The dunce hat is contractible and not collapsible (GeometricTopology §11.5), but the inclusion
  of a point is a simple homotopy equivalence, as `Wh(1) = 0`: simple homotopy equivalence is
  weaker than collapsibility.

## Layer 4: topological invariance

### 4.1 Hilbert cube manifolds

The Hilbert cube Q and Q-manifolds are those of §0.2. Prove that for every finite CW complex X,
`X × Q` is a compact Q-manifold: X embeds in some `ℝⁿ` as a retract of an open neighbourhood
(Hatcher, *Algebraic Topology*, Corollary A.10, p. 527), so X is a compact metric ANR, since open
subsets of `ℝⁿ` are metric ANRs and a retract of an ANE is an ANE (AlgebraicTopology §8.11, with
ANR ⇔ ANE); Edwards's second theorem (§0.2) then applies.

*Needs:* §0.2; Mathlib `Topology.CWComplex`; AlgebraicTopology §8.11.

### 4.2 Cell-like maps and simple homotopy equivalences

Prove that for an elementary collapse `K → L` of finite CW complexes, the induced
`K × Q → L × Q` is homotopic to a homeomorphism: the retraction `r : K → L` of the collapse is
cell-like, its fibres being compact and contractible (§0.1), so `r × id_Q` is a cell-like map from
the compact Q-manifold `K × Q` (§4.1) onto `L × Q`, a compact metric ANR as a product of two
(§§0.2 and 4.1, AlgebraicTopology §8.11). By Edwards's first theorem (§0.2), `r × id_Q × id_Q` is
a near-homeomorphism, hence so is `r × id_Q`, through `Q × Q ≅ Q` (§0.2) on both sides; and a
homeomorphism close enough to it is homotopic to it, as close maps into a metric ANR are
(AlgebraicTopology §8.11). Deduce that for a simple homotopy equivalence `f : X → Y` of finite CW
complexes, `f × id_Q` is homotopic to a homeomorphism.

*Needs:* §§0.1, 0.2, 3.3, 4.1; AlgebraicTopology §8.11.

### 4.3 Chapman's theorem

Prove Chapman's theorem: a homotopy equivalence `f : X → Y` of finite CW complexes is simple
exactly when `f × id_Q : X × Q → Y × Q` is homotopic to a homeomorphism. Consequently every
homeomorphism of finite CW complexes is a simple homotopy equivalence, and the Whitehead torsion
of a homotopy equivalence depends only on the underlying topological spaces and the homotopy
class of the map. Route (Chapman, *Topological invariance of Whitehead torsion*): the forward
direction is §4.2; for the converse, Chapman's handle-straightening in Q-manifolds shows that a
homeomorphism `X × Q → Y × Q` is homotopic to the product of a simple homotopy equivalence
`X → Y` with `id_Q`.

Corollaries: a compact topological manifold that admits a finite CW structure has a well-defined
simple homotopy type, and for compact smooth manifolds every smooth triangulation (GeometricTopology
§11.3, AlgebraicTopology §8.7) gives the same simple homotopy type, so the torsion of an
h-cobordism (Conventions 7) is well defined.

*Needs:* §§3.1–3.3, 4.1–4.2; GeometricTopology §11.3; AlgebraicTopology §8.7.

**Checks.**
- The lens spaces `L(7, 1)` and `L(7, 2)` are homotopy equivalent (`1 · 2 ≡ 3²` mod 7) and not
  homeomorphic: their Reidemeister torsions (§2.3) differ under every identification of the
  fundamental groups by the Franz independence lemma, so any homotopy equivalence between them
  has nonzero torsion (Milnor, *Whitehead torsion*, Lemma 12.5, p. 405, and Lemma 12.6, p. 406),
  and by Chapman's theorem no homeomorphism exists.

## Layer 5: handle theory of h-cobordisms and the s-cobordism theorem

### 5.1 The handle chain complex

Let `(W; V₀, V₁)` be a compact connected triad, or a cornered triad with frozen vertical boundary
(CerfTheory §1.3), with `π = π₁ W` and universal cover `W̃`, and fix an ordered handle
decomposition of W on `V₀` (CerfTheory §3.2a), on a cornered triad one with no handles meeting the
collar of the vertical boundary. Define the handle chain complex: in degree λ the free left
`ℤ[π]`-module on the λ-handles, a basis being a choice of a lift of each core to `W̃` and an
orientation; the differential is given by the equivariant intersection numbers
`Σ_{g ∈ π} (S̃⁻(q) · g S̃⁺(p)) g` of the attaching sphere of a (λ+1)-handle q with the translates
of the belt sphere of a λ-handle p in the intermediate level of `W̃`. Prove that it is a complex of
based free modules isomorphic, as a based complex, to the cellular complex of `W̃` relative to the
preimage of `V₀`, or of `V₀ ∪ ∂_vW` on a cornered triad, for the CW structure obtained by
collapsing each handle onto its core, so that its homology is `H_*(W̃, Ṽ₀)` (on a cornered triad
`∂_vW ≅ ∂V₀ × [0, 1]` deformation retracts onto `∂V₀ × {0} ⊆ V₀`). For an h-cobordism
`(W; M₀, M₁)`, closed or in the relative form of Conventions 6, it is acyclic, and prove that its
torsion is `τ(W, M₀)` as Conventions 7 defines it through a smooth triangulation (Milnor,
*Whitehead torsion*, Theorem 9.3, p. 391, for the decomposition of a self-indexing Morse function:
its torsion agrees with that of every smooth triangulation). Prove the effect of the single moves
of CerfTheory §3.2a: a handle slide of q over p adds `±g` times the row of p to the row of q, for
the group element g of the band; a cancelling pair adds or removes a summand
`ℤ[π] --±g--> ℤ[π]`; reordering on disjoint levels changes nothing; so all of them preserve the
torsion, giving a second proof that it is a diffeomorphism invariant.

Milnor states these results for triads without vertical boundary. Hatcher–Wagoner use the complex
and the effect of a slide, `e_q ↦ e_q ± g e_p`, for functions on `M × [0, 1]` equal to the
projection on `∂M × [0, 1]`, a cornered triad when `∂M` is nonempty (*Pseudo-isotopies of
compact manifolds*, Chapter I, §1, p. 17, for this space of functions; Chapter II, §1, Lemma 1.2,
p. 80, and §2, p. 98, for the complex and the slide, set up there on a manifold with two boundary
components and applied to `M × [0, 1]` from Important Remark 2.2, p. 99, on). On a general
cornered triad the proofs are those of the absolute case: the handles, their cores, attaching and
belt spheres and the bands of slides lie in the complement of the collar of `∂_vW`, where the
Morse datum is the product (CerfTheory §1.2, uniform interior).

*Needs:* §§2.1–2.2, 3.1–3.2; CerfTheory §§1.2–1.3, 3.1, 3.2, 3.2a, 3.5; GeometricTopology
§§1.3, 1.3.1 and 11.3; AlgebraicTopology §§4.1–4.3; Milnor, *h-cobordism*, Theorems 3.14 and 4.8.

**Checks.**
- For a product `M₀ × [0, 1]` with the empty decomposition the complex is zero and `τ = 0`.
- For a cancelling pair the complex is `ℤ[π] --±g--> ℤ[π]`, with torsion `[±g] = 0` in `Wh(π)` but
  possibly nonzero in `K₁(ℤ[π])`: the quotient by trivial units is needed.

### 5.2 The Whitney trick with fundamental group

Let V be a connected smooth manifold of dimension `p + q`, possibly with boundary (a level of a
cornered triad), and P and Q closed connected transverse submanifolds of its interior, of
dimensions p and q, P simply connected or, more generally, the inclusions `P → V` and `Q → V`
given with lifts to the universal cover. Two intersection points x, y of opposite sign with equal
group element (the loop through x and y, along P then Q, is null-homotopic in V) can be removed by
an ambient isotopy of V supported in a compact subset of the interior near a Whitney disc, provided
`p + q ≥ 5`, `q ≥ 3`, and either `p ≥ 3` or `p = 2` and `π₁(V − Q) → π₁(V)` is injective. Prove
the local Whitney move on an embedded framed Whitney disc, the existence of the disc from the
null-homotopy by general position in dimension `p + q ≥ 5`, its interior made disjoint from P and
Q, and the framing, as in Milnor, *h-cobordism*, Theorem 6.6 and Lemmas 6.7–6.13, pp. 71–84, with
simple connectivity of V replaced by the null-homotopy of the Whitney loop. When `∂V` is nonempty
the null-homotopy is first pushed off a collar of `∂V`, the inclusion of the interior being a
homotopy equivalence, and the rest of the construction takes place in the interior. Deduce: if the
equivariant intersection number of P and Q (with lifts) is a single `±g`, P can be isotoped to meet
Q transversally in one point. Hatcher–Wagoner place the obstruction to cancelling two critical
points of adjacent indices in `ℤ[π₁ V]` in this way (*Pseudo-isotopies of compact manifolds*,
Chapter V, §1, Proposition 1.2, p. 175, and its case `k = 0`, p. 176).

*Needs:* §5.1; GeometricTopology §§1.1, 1.5, 3.3; Milnor, *h-cobordism*, Theorems 6.4 and 6.6.

**Checks.**
- The hypothesis on group elements is needed: two intersection points of opposite sign whose
  Whitney loop represents a nontrivial element of `π₁ V` contribute `g − h` with `g ≠ h` to the
  equivariant intersection number, which is nonzero, and when these are the only intersection
  points no isotopy removes both, while the integer count `1 − 1 = 0` would suggest one does.
- For `π₁ V = 1` every Whitney loop is null-homotopic and the equivariant intersection number is
  the integer one, so the statement reduces to the simply connected Whitney trick (Milnor,
  *h-cobordism*, Theorem 6.6).

### 5.3 Handle trading and normal form

For an h-cobordism `(W; M₀, M₁)` of dimension `n + 1 ≥ 6`, closed or in the relative form of
Conventions 6 with all handles away from the collar of the vertical boundary, prove:

- **No 0- and 1-handles.** Cancel each 0-handle against a 1-handle (W is connected), and trade
  each 1-handle for a 3-handle: add a cancelling 2/3 pair, slide the 2-handle so that its
  attaching circle runs once over the 1-handle geometrically (possible because
  `π₁ M₀ → π₁ W` is onto and `n ≥ 5` lets circles be embedded), and cancel the 1-handle against it.
  Dually, by turning W upside down, remove the handles of index `n` and `n + 1`.
- **Two adjacent indices.** By trading as in Milnor, *h-cobordism*, Theorems 7.6, 7.8 and 8.1,
  with the equivariant intersection numbers of §5.1 in place of the integer ones and the Whitney
  trick of §5.2, reduce to a decomposition with handles of indices λ and `λ + 1` only, for any
  `2 ≤ λ ≤ n − 2`, whose handle chain complex is `ℤ[π]ᵏ --A--> ℤ[π]ᵏ` with A invertible and
  `[A] = ±τ(W, M₀)` in `Wh(π)`.
- **Realizing elementary operations.** Each elementary row operation on A (adding `±g` times a
  row to another) is realized by a handle slide, multiplying a row by `±g` by changing the lift
  and orientation, and stabilization `A ↦ A ⊕ (1)` by introducing a cancelling pair.

Milnor proves these for h-cobordisms without vertical boundary. In the relative form every move
used (creation and cancellation of pairs, slides, reordering, the Whitney trick of §5.2 in a level,
and turning W upside down, which exchanges `M₀` and `M₁` and keeps the product structure of the
vertical boundary) takes place away from the collar of the vertical boundary (CerfTheory §§1.3
and 3.2a), so the same proofs apply.

*Needs:* §§5.1–5.2; CerfTheory §§1.3, 3.2a, 3.5; Milnor, *h-cobordism*,
Theorems 7.6, 7.8 and 8.1.

### 5.4 The s-cobordism theorem

Prove the smooth s-cobordism theorem: for a compact smooth h-cobordism `(W; M₀, M₁)` of
dimension `n + 1 ≥ 6`, W is diffeomorphic to `M₀ × [0, 1]` rel `M₀` exactly when
`τ(W, M₀) = 0` (Milnor, *Whitehead torsion*, §10, p. 393); and the relative form, for a cornered
h-cobordism with a product structure on the vertical boundary `∂M₀ × [0, 1]`, by the same
argument with the handles kept away from the vertical boundary (CerfTheory §§1.2–1.3). Route: by
§5.3, `τ = 0` means A is a product of elementary matrices and trivial units after stabilization;
realize the reduction to the identity by slides and lift changes; then each `λ`-handle meets one
`(λ+1)`-handle algebraically once with group element 1, the Whitney trick makes the intersection
geometrically single, and CerfTheory §3.2a's cancellation removes all handles. The converse holds
because a product has torsion zero. State the corollary
`exists_diffeomorph_prod_Icc_of_hCobordism_of_subsingleton_whiteheadGroup` for `Wh(π₁ W) = 0`,
in particular for `π₁ W` trivial or torsion-free abelian (§§1.2–1.3).

*Needs:* §§1.2–1.3, 5.1–5.3; CerfTheory §§1.2, 1.3, 3.2a.

**Checks.**
- For `π₁ W = 1` this is the simply connected h-cobordism theorem with Milnor's hypotheses
  (Theorem 9.1, p. 107).
- The dimension bound is needed in this form: in dimension five (`n = 4`) the smooth statement
  fails even for `π₁ = 1` (Donaldson), and is replaced by Freedman's topological theorem for
  good groups (FourManifolds).

### 5.5 Realization, classification and duality

Prove, for a closed connected smooth manifold `M₀` of dimension `n ≥ 5`:

- **Realization.** For every `x ∈ Wh(π₁ M₀)` there is an h-cobordism `(W; M₀, M₁)` with
  `τ(W, M₀) = x`: attach to `M₀ × [0, 1]` trivially embedded 2-handles and then 3-handles whose
  attaching spheres realize a representing matrix (in `M₀ × {1}` with the 2-handles attached,
  `π₂` of the level contains free `ℤ[π]`-summands generated by the 2-spheres dual to the belt
  spheres, each a parallel copy of a core capped by a disc that its trivially embedded attaching
  circle bounds, meeting that belt sphere once; for `n ≥ 5` every element of these summands is
  represented by an embedded framed 2-sphere) (Milnor, *Whitehead torsion*, Existence
  Theorem 11.1 and Lemma 11.2, p. 398).
- **Classification.** Two h-cobordisms on `M₀` are diffeomorphic rel `M₀` exactly when their
  torsions agree (glue one to the inverse of the other and apply §5.4 with the composition
  formula of §3.2; Milnor, *Whitehead torsion*, Uniqueness Theorem 11.3, pp. 399–400).
- **Duality.** `τ(W, M₁) = (−1)ⁿ τ̄(W, M₀)`, transported to `Wh(π₁ M₁)` through the
  identifications of fundamental groups, for the involution of §1.1 with the orientation
  character of W (§3.2, duality, applied to the handle decomposition turned upside down; Milnor,
  *Whitehead torsion*, Duality Theorem, p. 394, for orientable W, and the Remark on p. 398).
- **Consequence.** If `Wh(π₁ M₀) ≠ 0` there are h-cobordisms on `M₀` that are not products
  (`exists_hCobordism_not_product_of_nontrivial_whiteheadGroup`): by realization there is one
  with nonzero torsion, and a product rel `M₀` has torsion zero. For `M₀` with `π₁ = ℤ/5` (for
  instance `L(5, 1) × S²`, of dimension five), the h-cobordisms with the torsions `k[u]` of §1.4
  are pairwise non-diffeomorphic rel `M₀`.

*Needs:* §§1.4, 3.2, 5.1–5.4; GeometricTopology §§1.3, 1.5.

**Checks.**
- A nontrivial h-cobordism of §5.5 with `M₀` of dimension `n ≥ 5` has `M₁` homotopy equivalent to
  `M₀`; `M₁` need not be diffeomorphic to `M₀` (Milnor's lens-space examples), and when it is, W
  can still be nontrivial rel `M₀`.
- With `n` even and the trivial orientation character the duality formula reads
  `τ(W, M₁) = τ̄(W, M₀)`. The sign governs the double `W ∪_{M₁} W`, W glued along `M₁` to a
  reversed copy of itself: its torsion rel `M₀` is `τ + (−1)ⁿ τ̄`. For W orientable with `π₁ W`
  finite abelian and n even, `τ̄ = τ`, so the double has torsion `2τ` (Milnor, *Whitehead
  torsion*, Lemma 11.4, p. 401, with Lemma 6.7, p. 375). It is then a product only when W is,
  provided `τ` does not have order two; this holds for every τ when `π₁ W` is cyclic, where
  `Wh(π₁ W)` is torsion-free (`SK₁(ℤ[ℤ/m]) = 0`, Bass, Milnor and Serre 1967). For other finite
  abelian groups `Wh(G)` can have torsion, namely `SK₁(ℤ[G])` (Alperin, Dennis and Stein, *SK₁ of
  finite abelian groups I*, 1985), and an element of order two there would give a non-product W
  whose double is a product. Inverse h-cobordisms compose to one
  of torsion zero by the composition formula alone, and so to the product by §5.4, without
  duality.

## Downstream consumers

The PseudoIsotopy roadmap consumes the handle chain complex, the Whitney trick with fundamental
group and handle trading of §§5.1–5.3, on triads and on cornered triads with frozen vertical
boundary, and refers to the s-cobordism theorem of §5.4. FourManifolds' identification
`Wh(1) = Wh(ℤ) = 0` is §§1.2–1.3.

## Scope and ownership

This roadmap owns: the Whitehead group, its functoriality, involution and the computations of
Layer 1, including the Bass–Heller–Swan theorems for left regular rings; the torsion of based
acyclic complexes over arbitrary rings and its comparison with Tau Ceti's field torsion (Layer 2);
Whitehead torsion of CW pairs and homotopy equivalences, its formulas, simple homotopy equivalence,
Whitehead's theorem and the realization theorem (Layer 3); the products of finite CW complexes
and of simple homotopy equivalences with the Hilbert cube, and Chapman's topological invariance
of torsion (Layer 4); the equivariant handle chain complex, the Whitney trick with fundamental
group, handle trading, the smooth s-cobordism theorem in dimensions at least six, closed and
relative, and the realization, classification and duality of h-cobordisms (Layer 5).

It does not own: K₁ of a ring, elementary matrices, Whitehead's lemma and `K₁(ℤ)`
(AlgebraicKTheory); the fundamental theorem `K₁(A[t, t⁻¹]) ≅ K₁(A) ⊕ K₀(A) ⊕ NK₁(A)²`, the
resolution theorem and the polynomial and Laurent invariance of noetherian `G₀`
(GeneralAlgebraicKTheory); CW complexes, cellular chains, lifted CW structures on covers and CW
type of manifolds (AlgebraicTopology); ordered handle decompositions,
handle moves and Cerf's one-parameter theory (CerfTheory); metric absolute neighbourhood retracts
and Dugundji's extension theorem (AlgebraicTopology §8.11); the theory of cell-like maps, of the
Hilbert cube and its Z-sets and of Q-manifolds (CellLikeMapsAndNearHomeomorphisms,
HilbertCubeAndZSets and HilbertCubeManifolds), of which Layer 0 states only what Layer 4 uses;
field-valued Reidemeister torsion and its dynamical applications
(Tau Ceti and MorseNovikov); the classification of lens spaces up to diffeomorphism, and up to
homeomorphism in dimension three (GeometricTopologyPartII); pseudo-isotopy and higher simple
homotopy theory (the PseudoIsotopy roadmap); the PL h- and s-cobordism theorems in dimensions at
least six (SurgeryTheory §1.4); the topological h- and s-cobordism theorems in dimensions at least
six, which need the topological handlebody theory of Kirby and Siebenmann (TopologicalManifolds
§7.3); and the five-dimensional topological s-cobordism theorem for good groups (FourManifolds).
The classification of lens spaces up to homeomorphism in dimensions at least five, which adds
Chapman's theorem of §4.3 to the torsion computation of the smooth classification, belongs to
TopologicalManifolds §7.5. Surgery theory, the surgery exact sequence and Wall's L-groups with
their simple decorations are outside this roadmap; their s-decorations consume Layers 1–3.

## Exact supplier contracts

### From Mathlib

`MonoidAlgebra`, `MonoidAlgebra.of`, `MonoidAlgebra.mapDomainRingHom`, `algebraMap`, `Units.map`,
`toUnits`, `Subgroup.closure`, `QuotientGroup`, `ChainComplex`, `ModuleCat`, `Basis`,
`HomologicalComplex.mappingCone`, `Homotopy`, `ShortComplex.ShortExact`, `Topology.CWComplex`,
`Topology.RelCWComplex`, `IsCoveringMap`, `FundamentalGroup`, `ContinuousMap.HomotopyEquiv`,
`LaurentPolynomial`, `IsNoetherianRing`, `IsMulTorsionFree`, `unitInterval`,
`ModelWithCorners.boundary`, `modelWithCornersEuclideanHalfSpace`, `Diffeomorph`, `Homeomorph`,
`IsProperMap`, `ContinuousMap.Nullhomotopic`, `ContractibleSpace`, `ChartedSpace`, `lp`.

### From Tau Ceti

`TauCeti.AlgebraicK1`, `TauCeti.AlgebraicK1.mk`, `TauCeti.AlgebraicK1.ofUnits`,
`TauCeti.AlgebraicK1.map`, `TauCeti.elementarySubgroup`,
`HomologicalComplex.reidemeisterTorsion`, `HomologicalComplex.reidemeisterTorsion_eq_det_zpow`,
`TauCeti.cwComplexPreimage`, `TauCeti.cellPreimageEquiv`, `TauCeti.boundaryChartedSpace`.

### From TauCetiRoadmap.AlgebraicKTheory

§§1.1–1.3 (elementary matrices, the stable general linear group, Whitehead's lemma), §§2.1–2.3
(K₁, the automorphism presentation, determinants, `kOne_int`, `kOne_divisionRing`).

### From TauCetiRoadmap.GeneralAlgebraicKTheory

§4.6 (the Resolution theorem: `K₀ = G₀` for a left noetherian ring whose finitely generated
modules have finite projective resolutions), §10.5 (the fundamental theorem with Nil terms) and
§10.12a (polynomial and Laurent invariance of noetherian `G₀`, and of regular `K₀` in finite left
global dimension), for §1.3.

### From TauCetiRoadmap.AlgebraicTopology

§§4.1–4.3 (cellular chains, differentials, comparison, lifted CW structures on covers), §4.5
(cofibrations and CW transport), §5.8 (pointed covers), §§7.1–7.3 (Euler characteristic), §8.5
and §8.18 (Whitehead's theorem, with local coefficients), §8.7 (CW type of compact manifolds).
§8.11 (metric ANRs and ANEs, ANR ⇔ ANE, Dugundji's extension theorem into convex subsets of
normed spaces, open subsets and finite products of ANRs, close maps into an ANR are homotopic),
for Layers 0 and 4.

### From TauCetiRoadmap.CerfTheory

§§1.2–1.3 (relative and cornered triads), §§3.1–3.2 (gradient-like fields, attaching and belt
spheres), §3.2a (ordered handle decompositions, reordering, creation and cancellation, handle
slides), §3.5 (realization of handle decompositions by Morse data).

### From TauCetiRoadmap.GeometricTopology

§1.1 (collars), §§1.3, 1.3.1 (handle attachment, Morse functions on triads), §1.5 (tubular
neighbourhoods), §3.3 (isotopy extension), §11.3 (smooth triangulations), §11.5 (collapse).

## References

- J. Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966) 358–426: §3, p. 365, for the
  sign convention of Conventions 4, with §4, pp. 369–370, for §2.1; Theorem 3.1, p. 365 (§2.2);
  §6, pp. 373–375, with Lemma 6.1, Theorem 6.4, Example 6.6 and Lemma 6.7 (§§1.1, 1.4); §7,
  Theorem 7.1, p. 378, and Lemmas 7.7–7.8, p. 382 (§§3.1–3.2); Theorem 9.3, p. 391 (§5.1); §10,
  the s-cobordism theorem, p. 393, and the Duality Theorem, p. 394, with the Remark on p. 398
  (§§3.2, 5.4–5.5); Existence Theorem 11.1 and Lemma 11.2, p. 398, Uniqueness Theorem 11.3,
  pp. 399–400, and Lemma 11.4, p. 401 (§5.5); Lemmas 12.5–12.6, pp. 405–406 (§4.3).
- J. Milnor, *Lectures on the h-cobordism theorem*, Princeton (1965): Theorems 3.14 and 4.8 (§5.1),
  Theorems 6.4, 6.6 and Lemmas 6.7–6.13, pp. 71–84 (§5.2), Theorems 7.6, 7.8 and 8.1, pp. 92–100
  (§5.3), Theorem 9.1, p. 107 (§5.4).
- M. Cohen, *A course in simple-homotopy theory*, Graduate Texts in Math. 10, Springer (1973):
  torsion of chain complexes and of CW pairs, Whitehead's theorem, the realization theorem.
- H. Bass, A. Heller and R. Swan, [*The Whitehead group of a polynomial
  extension*](http://www.numdam.org/item/PMIHES_1964__22__61_0/), Publ. Math. IHÉS 22 (1964)
  61–79: Theorem 1, p. 62, Theorem 2 and its corollaries, p. 63, with §§2–4 (Theorem 3, p. 69)
  and §§5–6 (Theorem 6, p. 78), for §1.3.
- A. Hatcher and J. Wagoner, [*Pseudo-isotopies of compact
  manifolds*](http://www.numdam.org/item/AST_1973__6__1_0/), Astérisque 6 (1973), cited in its
  own pagination: Chapter I, §1, p. 17, Chapter II, §1, Lemma 1.2, p. 80, and §2, pp. 98–99
  (§5.1); Chapter V, §1, Proposition 1.2, pp. 175–176 (§5.2).
- M. Kervaire, *Le théorème de Barden–Mazur–Stallings*, Comment. Math. Helv. 40 (1965) 31–42:
  the smooth s-cobordism theorem of §5.4.
- T. A. Chapman, *Topological invariance of Whitehead torsion*, Amer. J. Math. 96 (1974)
  488–497, and *Lectures on Hilbert cube manifolds*, CBMS Regional Conf. Ser. Math. 28, AMS
  (1976): Layer 4.
- H. Toruńczyk, [*On CE-images of the Hilbert cube and characterization of
  Q-manifolds*](https://eudml.org/doc/211103), Fund. Math. 106 (1980) 31–40: Edwards's theorems,
  p. 31 and §1, (F), p. 34 (§0.2).
- A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002): Appendix, Corollary A.10,
  p. 527 (§4.1).
- C. Moraga Ferrándiz, [*The s-cobordism theorem seen as a particular case of Latour's
  theorem*](https://arxiv.org/abs/1312.2564v2), arXiv:1312.2564v2: §1, Theorem 1 (functional
  formulation of the s-cobordism theorem) and footnote 1, p. 1 (W is a product exactly when the
  space of functions without critical points is nonempty), used in §5.4's converse.
