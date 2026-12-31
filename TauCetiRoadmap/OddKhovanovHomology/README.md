# Roadmap: Odd and unified Khovanov homology

**Summary.** Odd Khovanov homology (Ozsváth–Rasmussen–Szabó) replaces the commutative circle
algebra `ℤ[X₁, …, X_c]/(X_i²)` of Khovanov's construction by the exterior algebra on the circles
of a resolution. The edge maps then commute only up to sign around the faces of the cube of
resolutions, and a sign assignment, which exists and is unique up to isomorphism, turns the cube
into a complex. The resulting homology is a link invariant with the same graded Euler
characteristic and the same mod-two reduction as Khovanov homology, but it is a different
invariant: the trefoil has odd homology of rank `6` against `4`, and the torus knot `T(3, 4)` has
reduced odd rational homology of rank `3` against `5`. Putyra observed that the even and odd
theories are the two specializations of one *unified* theory over the covering ring
`ℤ_π = ℤ[π]/(π² − 1)`, and this roadmap builds that unified theory and obtains both
specializations from it. Diagrams are Tau Ceti's planar oriented PD-codes, and the gradings are
those of the KhovanovHomology roadmap.

The headline theorems are these.

- *The unified complex and its specializations.* For a planar oriented PD-code `D` with arrows at
  its crossings and a type `Y` sign assignment, the unified complex `C(D; ℤ_π)` is a bounded
  bigraded complex of finite free `ℤ_π`-modules. Base change along `π ↦ 1` gives Tau Ceti's
  Khovanov complex, base change along `π ↦ −1` gives the odd complex of
  Ozsváth–Rasmussen–Szabó, the two agree after reduction mod two, and `C(D; ℤ_π)` is their
  pullback over the common reduction (Putyra–Shumakovitch).
- *Invariance.* Up to isomorphism the complex does not depend on the arrows or the sign
  assignment, and if two planar oriented diagrams are Reidemeister equivalent their unified
  complexes are chain homotopy equivalent over `ℤ_π`, hence over every commutative ring with an
  element `p` with `p² = 1`. The odd complexes built from the two types of sign assignment,
  type `X` and type `Y`, are isomorphic (Migdail–Wehrli, correcting a proof of
  Ozsváth–Rasmussen–Szabó).
- *Structure of the odd theory.* Odd Khovanov homology satisfies the skein exact sequence, mirror
  duality `Kh_odd(D!) ≅ Kh_odd(D)*` at the chain level (Lubawski–Putyra) and the universal
  coefficient sequences. Its reduced theory needs no basepoint, and for a diagram with at least one
  component the unreduced homology is two shifted copies of it:
  `Kh_odd^{i,j}(D) ≅ Kh̃_odd^{i,j−1}(D) ⊕ Kh̃_odd^{i,j+1}(D)`.
- *Quasi-alternating links.* For a quasi-alternating link `L`, reduced odd Khovanov homology is
  free abelian of rank `det(L)`, with all generators in one class of `δ = j − 2i` mod `4`. The
  same holds for marked reduced even Khovanov homology.
- *Odd arc algebras.* For `n ≥ 2` the odd arc algebras of Naisse–Vaz are not associative. They
  are quasi-associative over the grading groupoid with an explicit associator, and after
  extending scalars to `ℤ[i]` and twisting they become one associative algebra, determined up to
  isomorphism.
- *Functoriality.* The unified complex is functorial under link cobordisms in `ℝ³ × [0, 1]` up to
  chain homotopy and the units `{±1, ±π}`, so odd Khovanov homology is functorial up to sign;
  it is not functorial in `S³ × [0, 1]` (Migdail–Wehrli).
- *Branched double covers.* There is a spectral sequence over `𝔽₂` from the reduced Khovanov
  homology of the mirror, which is also reduced odd Khovanov homology mod two, to `HF̂` of the
  branched double cover (Ozsváth–Szabó).

The neighbouring roadmaps are KhovanovHomology, which owns diagrams, the planar calculus, the even
theory, the universal coefficient theorem, Smith normal form and the movie presentation of link
cobordisms; TemperleyLieb, which supplies the planar matchings and the closed diagrams of the arc
algebras; GeometricTopology, which supplies link exteriors and Dehn filling; and HeegaardFloer,
which supplies `HF̂`, polygon maps and the hypercube machinery of the surgery spectral sequence.

Layer 1 builds the covering ring and the skew exterior algebra with its merge, split, birth and
death maps. Layer 2 builds arrows, the face scalar, sign assignments and the unified complex, and
its specializations. Layer 3 proves invariance. Layer 4 proves the structural theorems: coefficients,
Euler characteristic, skein sequence, the reduced theory, mirror duality and orientation reversal.
Layer 5 computes, and proves the quasi-alternating theorem. Layer 6 builds the odd arc algebras.
Layer 7 proves functoriality and its failure in `S³ × [0, 1]`. Layer 8 states the branched double
cover spectral sequence and its rank inequality. Each subsection's *Needs:* paragraph lists its
inputs.

## Conventions

1. **Diagrams.** A diagram is a `TauCeti.OrientedPDCode n` whose underlying code satisfies
   `TauCeti.PDCode.IsPlanar`, as in KhovanovHomology, Conventions 1. A *state* is a subset `S` of
   the crossings, the crossings smoothed the second way; Tau Ceti's Boolean state
   `TauCeti.PDCode.cubeState S` is `true` (the `A`-smoothing, the `0`-resolution) off `S`. Its
   circles are `TauCeti.PDCode.ResolvedCircle D (cubeState S)`, and `n₊`, `n₋` are
   `TauCeti.OrientedPDCode.positiveCrossingCount` and
   `TauCeti.OrientedPDCode.negativeCrossingCount`. The `0`-resolution here is that of
   Ozsváth–Rasmussen–Szabó (their Figure 3, `L₀`) and of Migdail–Wehrli (§3.1: its arcs veer to
   the left as one approaches the crossing along the overstrand).
2. **Gradings.** As in KhovanovHomology, Conventions 2. The complex is a cochain complex with
   differential of bidegree `(1, 0)`. The state `S` sits in cochain degree `|S| − n₋` with quantum
   shift `|S| + n₊ − 2n₋`, and in the vertex algebra of `c` circles a monomial of length `b` has
   quantum degree `c − 2b` and superdegree `b mod 2`. These are the gradings of
   Ozsváth–Rasmussen–Szabó (§1.3: `M = M₀ − n₋`, `Q = Q₀ + n₊ − 2n₋ + M₀`, with `Λʳ` of quantum
   degree `dim − 2r`) and of Migdail–Wehrli (§3.3). At `π = 1` the generator of a circle is
   Khovanov's `X`, of quantum degree `−1`.
3. **Coefficients.** The covering ring is `CoveringRing = ℤ[π]/(π² − 1)`, written `ℤ_π`. A
   *parameter pair* `(R, p)` is a commutative ring `R` with `p ∈ R`, `p² = 1`; it receives the ring
   map `ℤ_π → R`, `π ↦ p`. Every construction is made over `ℤ_π` and transported to `(R, p)` by
   base change; the *even* theory is `(R, 1)` and the *odd* theory is `(R, −1)`. The units of
   `ℤ_π` are `±1, ±π`.
4. **Arrows.** An *arrow* at a crossing `c` is Ozsváth–Rasmussen–Szabó's (their Figure 3): a
   vector at `c` joining the two arcs of the `0`-resolution. Turned by a quarter turn clockwise it
   joins the two arcs of the `1`-resolution; its tail and head there are the *tail arc* and *head
   arc* of `c`. The data is a function `o : Fin n → Bool`: the value `true` at `c` means that the
   arrow has its tail on the arc of the `0`-resolution through slot `0` of `c`, and `false` that
   its head is there. For a split edge at `c`, the *tail circle* and *head circle* are the circles
   of the target state through the tail and head arcs.
5. **Faces and types.** Face scalars `σ` take values in `{1, π}`. The unified complex uses the
   *type `Y`* convention of Putyra and Migdail–Wehrli (Migdail–Wehrli, Figure 6): on ladybug faces
   of kind `X` the scalar is `1` and on those of kind `Y` it is `π`. A sign assignment is a
   function `ε` from the edges of the cube to `{±1, ±π}` with
   `ε(e₁)ε(e₂) = −σ · ε(e₃)ε(e₄)` around each face, where `e₁e₂` and `e₃e₄` are the two paths
   (Migdail–Wehrli, equation (31)). At `π = −1` these are Ozsváth–Rasmussen–Szabó's type `Y`
   edge assignments (Definition 1.1).
6. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
   namespace `TauCetiRoadmap.OddKhovanovHomology`; every other target of this roadmap is described
   in prose. Library declarations are written with their full names. Universes and the
   integral-to-large-coefficient transport follow KhovanovHomology, Conventions 5.

## Layer 1: the covering ring and the skew exterior algebra

### 1.1 The covering ring

Define `CoveringRing` as Mathlib's `AdjoinRoot` of `X² − 1` over `ℤ`, with generator `π` the root,
so that `π² = 1`. Define the even and odd specializations `CoveringRing.toEven` (`π ↦ 1`) and
`CoveringRing.toOdd` (`π ↦ −1`), and the mod-two specialization (`π ↦ 1` in `𝔽₂`), by
`AdjoinRoot.lift`, and prove that the even and odd specializations followed by reduction mod two
are both the mod-two specialization. Prove the pullback description
(Putyra–Shumakovitch, Lemma 2.1): `x ↦ (toEven x, toOdd x)` is injective
(`CoveringRing.injective_toEven_prod_toOdd`) with image the pairs `(a, b)` with `a ≡ b mod 2`
(`CoveringRing.exists_toEven_toOdd_iff`), the preimage being `(a + b)/2 + ((a − b)/2)π`; hence
`ℤ_π` is the pullback of `ℤ → 𝔽₂ ← ℤ` in commutative rings. Prove that the group of units is
`{±1, ±π}`, that `ℤ_π` is free of rank two over `ℤ` with basis `1, π`, and that `1 − π` and
`1 + π` annihilate each other. For a parameter pair `(R, p)` construct the ring map `ℤ_π → R`.

*Needs:* Mathlib `AdjoinRoot`, `AdjoinRoot.lift`, `AdjoinRoot.powerBasis'`, `Int.ModEq`.

**Checks.**
- `(1 + π)(1 − π) = 1 − π² = 0`, so `ℤ_π` is not a domain; `toEven (1 − π) = 0` and
  `toOdd (1 + π) = 0`.
- The pair `(1, 0)` is not in the image: `1 ≢ 0 mod 2`. The pair `(3, 1)` is the image of `2 + π`.

### 1.2 The skew exterior algebra

For a parameter pair `(R, p)` and a type `S` of circles, define `SkewExteriorAlgebra R p S` as
the quotient (`RingQuot`) of Mathlib's `FreeAlgebra R S` by the relations `SkewRel`:
`s · s = 0`, and `s · t = p • (t · s)` for `s ≠ t`, with generators `SkewExteriorAlgebra.gen`
satisfying these relations. This is Migdail–Wehrli's intrinsic vertex module `F(R)_gen`
(§3.3), with `p = π`. Prove, for `p² = 1`:

- `SkewExteriorAlgebra.prod_mul_prod`: two monomials of lengths `k` and `l` commute up to
  `p^(kl)`; so homogeneous elements of superdegrees `a` and `b` commute up to `p^(ab)`.
- `SkewExteriorAlgebra.exists_basis`: for a linear order on `S`, the ordered monomials
  `∏_{s ∈ T} gen s`, `T` a finite subset, form a basis indexed by `Finset S`. *Route.* Construct
  the left action on the free module with basis `Finset S`, with `gen s` acting on `T` by `0` for
  `s ∈ T` and by `p^(#{t ∈ T : t < s})` times `T ∪ {s}` otherwise; verify the relations using
  `p² = 1`; the module map from the algebra sends ordered monomials to the basis.
- `SkewExteriorAlgebra.nonempty_baseChange`: base change along `R → R'` gives the skew exterior
  algebra over `(R', image of p)`.
- The quantum grading (`c − 2b` on monomials of length `b` for `c = |S|` circles) and the
  superdegree grading `b mod 2` as Mathlib internal gradings, and functoriality: every map of
  finite sets `f : S → T` induces an algebra map `V(S) → V(T)` sending `gen s` to `gen (f s)`,
  since a relation `s · t = p • (t · s)` with `f s = f t` maps to `0 = 0`.

Freeness needs `p² = 1`: from `s · t = p • (t · s)` and `t · s = p • (s · t)` follows
`(1 − p²) • (s · t) = 0`.

*Needs:* §1.1; Mathlib `FreeAlgebra`, `RingQuot`, `RingQuot.mkAlgHom`, `RingQuot.liftAlgHom`,
`Module.Basis`, `Finset.sort`, `Algebra.TensorProduct`, `DirectSum.Decomposition`.

**Checks.**
- On two circles `a < b` the basis is `1, a, b, a·b`, and `b·a = p • (a·b)`. On `c` circles the
  rank is `2^c`, and the quantum degrees of the basis give `(q + q⁻¹)^c`.
- At `p = 1` and `p = −1` the products `(a + b)²` are `2ab` and `0`: the even algebra is
  commutative, the odd one has square-zero degree-one elements.

### 1.3 Merge, split, birth and death

Let `V(S)` be the skew exterior algebra on a finite set `S` of circles.

- *Merge.* For a map of finite sets `S → T` identifying exactly two circles `a, b` to one circle
  `m` and bijective elsewhere, the merge map is the induced algebra map `V(S) → V(T)` of §1.2; it
  is surjective with kernel the two-sided ideal generated by `gen a − gen b`.
- *Split.* For circles `a ≠ b` of `T` and the merge `μ : V(T) → V(S)` identifying them, the split
  map `V(S) → V(T)` sends `μ(y)` to `s_{a,b} · y`, where the *split element* is
  `s_{a,b} = gen a + p • gen b`. It is well defined: `s_{a,b} · gen a = s_{a,b} · gen b`
  (Migdail–Wehrli §3.3), and since the split element is homogeneous of superdegree one,
  `s_{a,b} · y = p^(deg y) • y · s_{a,b}` on monomials, so it annihilates the ideal generated by
  `gen a − gen b` on the left. Here `a` is the tail circle and `b` the head circle
  (Conventions 4). Reversing the arrow multiplies the split by `p`: `s_{b,a} = p • s_{a,b}` when
  `p² = 1`.
- *Birth and death.* Birth is the algebra map `V(S) → V(S ⊔ {c})` of the inclusion. Death
  `V(S ⊔ {c}) → V(S)` is the left contraction at `c`: every element is uniquely `y + gen c · z`
  with `y`, `z` in the image of `V(S)`, by `exists_basis`, and death sends it to `z`. The right
  contraction differs from it by `p` to the superdegree of `z`.

Prove: merges preserve superdegree and splits raise it by one; both lower the quantum degree by
one; merge, split, birth and death are compatible with base change; and the composite of a split
of `m` into `a, b` followed by the merge of `a, b` is left multiplication by `(1 + p) • gen m`.

At `p = −1` merge and split are those of Ozsváth–Rasmussen–Szabó (§1.2: the map induced by
`V(S₁) → V(S₁)/(a₁ − a₂)`, and `1 ↦ a₁ − a₂` with the arrow from `a₁` to `a₂`). At `p = 1` they are
Khovanov's multiplication and comultiplication.

*Needs:* §1.2.

**Checks.**
- Split then merge on one circle is `(1 + p) • gen m`: `2X` in the even theory, `0` in the odd one.
- At `p = 1`, the split of `1` is `a + b` and of `gen m` is `a·b`: Khovanov's
  `Δ(1) = 1 ⊗ X + X ⊗ 1`, `Δ(X) = X ⊗ X`. At `p = −1` the split of `gen m` is `(a − b)·a = −b·a = a·b`.

### 1.4 The even and odd specializations

Prove `SkewExteriorAlgebra.exists_algEquiv_exteriorAlgebra`: at `p = −1` the skew exterior algebra
is Mathlib's `ExteriorAlgebra R (S →₀ R)`, with `gen s ↦ ExteriorAlgebra.ι R (Finsupp.single s 1)`,
for every commutative ring `R`, including characteristic two, where the relation `s · s = 0` is
not implied by anticommutation. Prove `SkewExteriorAlgebra.exists_algEquiv_circleTensor`: for
finite `S`, at `p = 1` it is Tau Ceti's circle tensor `TauCeti.Khovanov.CircleTensor R S`, with
`gen s` the pure tensor that is `DualNumber.eps` at `s` and `1` elsewhere, so that the basis of
`exists_basis` is Tau Ceti's `TauCeti.Khovanov.circleBasis` (the subset `T` is the labelling with
`X` on `T`). Prove that under these equivalences the maps of §1.3 are Ozsváth–Rasmussen–Szabó's
maps on exterior algebras and Tau Ceti's merge and split maps on circle tensors, and that the
quantum gradings agree with Tau Ceti's `TauCeti.Khovanov.circleQuantumGrading`. Over `𝔽₂` the two
specializations coincide.

*Needs:* §§1.2–1.3; Mathlib `ExteriorAlgebra`, `ExteriorAlgebra.ι`, `ExteriorAlgebra.lift`,
`Module.Basis.ExteriorAlgebra`, `PiTensorProduct.tprod`, `DualNumber.eps`; Tau Ceti
`TauCeti.Khovanov.CircleTensor`, `TauCeti.Khovanov.circleBasis`,
`TauCeti.Khovanov.circleQuantumGrading`.

### Examples

- The unknot: `V({m}) = R ⊕ R·m`, in quantum degrees `1` and `−1`, for every `p`.
- Two circles: rank four, quantum degrees `2, 0, 0, −2`; at `p = −1` it is `Λ*(R²)`.

## Layer 2: arrows, faces, sign assignments and the unified complex

### 2.1 Arrows and vertex algebras

For a planar code `D`, arrows `o : Fin n → Bool` and a state `S`, let `V_S` be the skew
exterior algebra on the circles of `cubeState S` over `ℤ_π`. For an edge `S → S ∪ {c}` the circles
through `c` change by a merge or a split (KhovanovHomology §1.5, from Tau Ceti's
`TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`), and the circles avoiding
`c` correspond (`TauCeti.PDCode.unchangedCircleEquiv`, `TauCeti.PDCode.saddleResolvedCircleMap`).
Define the edge map `F_e : V_S → V_{S ∪ {c}}` as the merge or split of §1.3, the split using the
tail and head circles of `o` at `c`. Construct the tail arc of the `1`-resolution from the slot
data of Conventions 4, proving the slot formula for the quarter turn from the cyclic slot order of
Tau Ceti's PD-codes and the smoothing data `TauCeti.PDCode.smoothingTurn`.

*Needs:* §1.3; KhovanovHomology §1.5; Tau Ceti `TauCeti.PDCode.cubeState`,
`TauCeti.PDCode.ResolvedCircle`, `TauCeti.PDCode.circlesAt`,
`TauCeti.PDCode.unchangedCircleEquiv`, `TauCeti.PDCode.saddleResolvedCircleMap`,
`TauCeti.PDCode.smoothingTurn`.

### 2.2 Faces and the face scalar

A face is a state `S` and two crossings `c ≠ d` outside `S`, with paths `S → S ∪ {c} → S ∪ {c, d}`
and `S → S ∪ {d} → S ∪ {c, d}`. Using the classification of two-crossing face configurations of
KhovanovHomology §1.8, prove:

- *Non-ladybug faces.* If the face is not a ladybug (below), there is a unique `σ ∈ {1, π}` with
  `F_{d} ∘ F_{c} = σ · F_{c} ∘ F_{d}` on `V_S` over `ℤ_π`. Both composites are nonzero, and their
  value on `1` has a coefficient `±1` or `±π` on some basis monomial, so it is not annihilated by
  `1 − π` and `σ` is unique. The face is *commuting* if `σ = 1` and *`π`-commuting* if `σ = π`
  (Migdail–Wehrli, Figure 6; Putyra, Proposition 4.10 and Table 1).
- *Ladybug faces.* A face is a *ladybug* if `cubeState S` has a circle `m` through both `c` and
  `d`, both edges out of `S` split `m`, and both edges into `S ∪ {c, d}` merge back to one circle.
  Then both composites are left multiplication by `(1 + π)` times a generator, so every
  `σ ∈ {1, π}` satisfies the relation, since `π(1 + π) = 1 + π`. In the plane realization the two
  handles (the arrows at `c` and `d` of Conventions 4) lie on opposite sides of `m` with
  alternating endpoints. The ladybug is of *kind `X`* if, traversing `m` counterclockwise, the
  endpoints come in the order: tail of the inner arrow, tail of the outer arrow, head of the inner
  arrow, head of the outer arrow; otherwise it is of *kind `Y`* (Ozsváth–Rasmussen–Szabó,
  Figure 2). Prove that the kind does not depend on the choice of point at infinity: moving it
  across `m` exchanges inner and outer and reverses the counterclockwise order, and the
  defining order is preserved. Express sides and the counterclockwise order of `m` through the
  disc/band models of KhovanovHomology §1.6 and the orientation bits of KhovanovHomology §8.3.
- *Type `Y` face scalar.* Define `σ_Y` on every face: the scalar above on non-ladybug faces, `1`
  on ladybugs of kind `X` and `π` on ladybugs of kind `Y`. Define `σ_X` with the ladybug values
  exchanged.

Reversing the arrow at `c` multiplies the split edges at `c` by `π` (§1.3). A ladybug face has
exactly one split edge in each direction, so reversing one of its two arrows exchanges its kinds
`X` and `Y`; prove this also from the defining order.

*Needs:* §§1.3, 2.1; KhovanovHomology §§1.6, 1.8, 8.2–8.3.

**Checks.**
- Two disjoint circles each split by one crossing: the composites are `s_a · s_b · x` and
  `s_b · s_a · x` for split elements of superdegree one, so `σ = π`: the face anticommutes in the
  odd theory (type `A` of Ozsváth–Rasmussen–Szabó, Figure 2) and commutes in the even one.
- Two merges commute (`σ = 1`), being algebra maps induced by maps of finite sets.
- In a ladybug both composites send `1` to `(1 + π)` times the generator of the final circle,
  which is `0` at `π = −1`: Ozsváth–Rasmussen–Szabó's `F_{e₁} ∘ F_{e₂} = F_{e₃} ∘ F_{e₄} = 0` for
  types `X` and `Y`.

### 2.3 The cocycle property

Regard `σ_Y` as a cellular `2`-cochain on the cube `[0, 1]^n` with values in the multiplicative
group `{±1, ±π}`. Prove that it is a cocycle: on every `3`-dimensional subcube the number of faces
with `σ_Y = π` is even (Putyra, Proposition 5.1; Ozsváth–Rasmussen–Szabó, Lemma 2.1, for the odd
case, which counts faces of types `A` and `Y`, and of types `A` and `X` for `σ_X`;
Migdail–Wehrli, Lemma 2, recalls it). *Route.* A `3`-subcube is a state and three crossings;
classify the three-crossing configurations of the local planar calculus of KhovanovHomology §1.8
up to planar symmetry and verify the parity in each, using the kind rule of §2.2 for the ladybug
faces. The same holds for `σ_X`.

*Needs:* §2.2; KhovanovHomology §1.8.

**Checks.**
- Three crossings splitting three disjoint circles: all six faces are `π`-commuting, an even
  number. A cube with exactly one `π`-commuting face would admit no sign assignment, since the
  product of the six face conditions would be `π`.

### 2.4 Sign assignments: existence and uniqueness

A *sign assignment* (Conventions 5) is a cellular `1`-cochain `ε` with `δε = −σ_Y`. Prove: sign
assignments exist, since `−σ_Y` is a cocycle (§2.3; the constant `−1` is a cocycle because a
`3`-cube has six faces) and `H²` of the cube with coefficients in `{±1, ±π}` vanishes; and two
sign assignments differ by the coboundary of a `0`-cochain `η`, since `H¹` vanishes, so that
`η(S) · id` on the vertex `S` is an isomorphism of the complexes of §2.5 (Migdail–Wehrli, Lemma 2
and its proof; Ozsváth–Rasmussen–Szabó, Lemmas 1.2 and 2.2). Prove the relative statement
(Migdail–Wehrli, Lemma 5): for a cellular subcomplex `Q′` of the cube with `H¹(Q′) = 0`, a sign
assignment on `Q′` extends to the cube. Build the cellular cochains of the cube with coefficients
in a finite abelian group, its coboundary, and the vanishing of `H¹` and `H²` from an explicit
contraction of the cube.

*Needs:* §2.3; Mathlib `Finset`, `Multiplicative`.

**Checks.**
- On one crossing any `ε` is a sign assignment. On two crossings with `σ = π`, `ε ≡ 1` fails
  (`1 ≠ −π`), and changing one edge to `−π` succeeds.
- At `π = 1` all faces have `σ = 1`, and the cube sign `(-1)^(#{b ∈ S : b < a})` of
  KhovanovHomology §3.1 is a sign assignment: around a face exactly one of the four edges has the
  extra sign.

### 2.5 The unified complex

For `(D, o, ε)` define the *unified complex* `C(D, o, ε)`, a cochain complex of finite free
`ℤ_π`-modules graded by quantum degree, with

```
Cⁱ = ⊕[|S| − n₋ = i] V_S⟨|S| + n₊ − 2n₋⟩,      d = Σ_e ε(e) F_e,
```

and prove `d² = 0` from the face relation of §2.2 and the sign condition. Prove that `d` preserves
quantum degree, that the support is `[−n₋, n₊]` in cochain degree and finite in quantum degree,
and that each quantum component is a bounded complex of finite free `ℤ_π`-modules. Define the
complex over a parameter pair `(R, p)` by base change, and the *odd complex* as the case `p = −1`.
Construct the superdegree refinement: the shift `S(D, α)` of Migdail–Wehrli (32) makes the
differential even. The empty diagram has complex `ℤ_π` in bidegree `(0, 0)`; the crossing-free
unknot has `ℤ_π` in `(0, ±1)`.

*Needs:* §§2.1–2.4; Mathlib `CochainComplex`, `ModuleCat`, `CategoryTheory.GradedObject`.

**Checks.**
- For the positive kink (`n₊ = 1`) the complex is `V(2 circles)` in degree `0` and `V(1 circle)`
  in degree `1` with the merge, of ranks `4` and `2`; its homology is `ℤ_π` in `(0, ±1)`.

### 2.6 Specializations, the mod-two reduction and the pullback

Prove, for every `(D, o, ε)`:

- *Even.* Base change along `toEven` is isomorphic to `TauCeti.OrientedPDCode.khovanovComplex`
  over `ℤ`, by the comparison of §1.4 on vertices and uniqueness of sign assignments (§2.4), the
  cube sign being a sign assignment at `π = 1`; with any coefficients `R` by base change
  (`TauCeti.PDCode.resolutionCubeBaseChangeIso`).
- *Odd.* Base change along `toOdd` is Ozsváth–Rasmussen–Szabó's complex `(C(D), ∂_ε)` of §1.3,
  with the edge assignment obtained from `ε` by `±1, ±π ↦ ±1, ∓1`.
- *Mod two.* The odd and even complexes become isomorphic after `⊗ 𝔽₂`, both being the base change
  along the mod-two specialization (§1.1). With the universal coefficient sequence (§4.1) this gives
  Ozsváth–Rasmussen–Szabó, Proposition 1.6:
  `Tor(Kh^{i+1,j}, 𝔽₂) ⊕ Kh^{i,j} ⊗ 𝔽₂ ≅ Tor(Kh_odd^{i+1,j}, 𝔽₂) ⊕ Kh_odd^{i,j} ⊗ 𝔽₂`.
- *Pullback.* The map `C ↦ (C ⊗ ℤ, C ⊗ ℤ)` along `(toEven, toOdd)` identifies `C(D, o, ε)` with the
  pullback of the even and odd complexes over their common reduction mod two, and there are
  short exact sequences `0 → C_odd → C → C_even → 0` and `0 → C_even → C → C_odd → 0`
  (Putyra–Shumakovitch, Corollary 2.2 and (6), (7)). The terms are free `ℤ_π`-modules, so the
  pullback of rings of §1.1 is preserved; the kernel of `C → C_even` consists of the pairs
  `(0, 2y)`.

*Needs:* §§1.1, 1.4, 2.4–2.5; Tau Ceti `TauCeti.OrientedPDCode.khovanovComplex`,
`TauCeti.PDCode.resolutionCubeBaseChangeIso`; Mathlib `CategoryTheory.Limits.pullback`,
`CategoryTheory.ShortComplex.ShortExact`.

**Checks.**
- On a single circle the pullback is `{(a, b) ∈ ℤ² : a ≡ b mod 2}` in each of the two quantum
  degrees, which is `ℤ_π`, and the kernel of the projection to the even factor is `0 × 2ℤ ≅ ℤ`.

### 2.7 Comparison with chronological cobordisms

Putyra's construction (*A 2-category of chronological cobordisms and odd Khovanov homology*,
Definition 5.9) uses the ring `k = ℤ[X, Y, Z^{±1}]/(X² = Y² = 1)` and chronological cobordisms;
Lubawski–Putyra (Theorem 5.4, *the reduction of parameters*) prove that its complex of a diagram is
a direct sum of copies of the complex over `ℤ_π` with `X = Z = 1`, `Y = π`, and (Corollary 5.6)
that every specialization of `k` to `ℤ` gives the even or the odd theory. This roadmap therefore
builds the theory over `ℤ_π` only; it does not build Putyra's 2-category or the ring `k`. Prove
that the scalar `σ_Y` of §2.2 is Putyra's face cochain of his Table 1 specialized at
`X = Z = 1`, `Y = π`, as a check on §2.2.

*Needs:* §2.2.

### Examples

- The positive Hopf link, the closure of `σ₁²`: four states with `2, 1, 1, 2` circles, two merges
  out of the all-`0` state and two splits into the all-`1` state. Its single face consists of two
  circles joined by two handles; whether it is commuting or `π`-commuting depends on the two
  arrows (Ozsváth–Rasmussen–Szabó, Figure 2, where this configuration appears in both columns `A`
  and `C`), and reversing one arrow changes it.

## Layer 3: invariance

### 3.1 Independence of the sign assignment and of the arrows

Prove that complexes for two sign assignments with the same arrows are isomorphic (§2.4), and that
complexes for two choices of arrows are isomorphic: reversing the arrow at `c` multiplies the
split edges at `c` by `π` and exchanges the kinds of the ladybug faces containing `c`-edges
(§2.2), so `ε` multiplied by `π` on those split edges is a sign assignment for the new arrows
(Ozsváth–Rasmussen–Szabó, Lemma 2.3; Migdail–Wehrli, Lemma 3). Prove the scalar rigidity of
Migdail–Wehrli, Lemma 4: two cubical chain isomorphisms between the same complexes whose vertex
components are scalar multiples of identities agree up to one overall unit.

*Needs:* §§2.2, 2.4–2.5.

### 3.2 The local Reidemeister maps

For each oriented Reidemeister move of the native move relation (KhovanovHomology §§1.3, 4.2),
construct the chain maps and homotopies of Migdail–Wehrli, Lemmas 6, 7 and 8 between the unified
complexes of the two diagrams: for the first and second moves strong deformation retractions
built from the cancellation of contractible summands, and for the third move the two composites
`Φ_L`, `Φ_R` through the second-move retractions, which agree up to an overall unit. The proofs
work in the cube of the closed diagram, with the sign assignment on the larger cube extended from
the subcube by §2.4 (Migdail–Wehrli, Lemma 5), and do not use a planar algebra of tangles. Use the
local configurations of KhovanovHomology §1.8 and the cancellation and mapping-cone patterns of
KhovanovHomology §4.4 (Ozsváth–Rasmussen–Szabó, Propositions 3.1–3.3, for the odd case).

*Needs:* §§2.4–2.5, 3.1; KhovanovHomology §§1.3, 1.8, 4.2, 4.4; Tau Ceti
`TauCeti.OrientedPDCode.IsReidemeisterMove`; Mathlib `Homotopy`, `HomotopyEquiv`,
`CochainComplex.mappingCone`.

**Checks.**
- The positive kink and the crossing-free unknot: the kink complex has ranks `4, 2` and the
  unknot `2`; the first-move retraction removes the summand on which the merge is an isomorphism.

### 3.3 Invariance for diagrams

Prove *Reidemeister invariance*: if `D`, `D'` are planar oriented PD-codes with
`TauCeti.OrientedPDCode.ReidemeisterEquiv D D'`, then for all arrows and sign assignments, and each
quantum degree, the unified complexes are chain homotopy equivalent over `ℤ_π`, hence over every
parameter pair `(R, p)`, and the bigraded homology groups are isomorphic (Migdail–Wehrli, §3.7;
Putyra, Theorem 7.1; Ozsváth–Rasmussen–Szabó, Theorem 1.3, for the odd case). Define *odd
Khovanov homology* `Kh_odd^{i,j}(D; R)` as the homology of the odd complex.

*Needs:* §§3.1–3.2; KhovanovHomology §4.2; Tau Ceti `TauCeti.OrientedPDCode.ReidemeisterEquiv`;
Mathlib `HomotopyEquiv.toHomologyIso`.

### 3.4 Invariance for smooth links

Define the unified complex of a smooth link in `ℝ³` from a generic diagram, along the route of
KhovanovHomology §4.6 (the relative labelled Reidemeister theorem §8.6, the move dictionary §4.3,
the reparametrization theorem §8.8), and prove that different choices give chain homotopy
equivalent complexes.

*Needs:* §3.3; KhovanovHomology §§4.3, 4.6, 8.6, 8.8; Tau Ceti `TauCeti.SmoothLinkEmbedding`.

### 3.5 Type `X` and type `Y`

Define the type `X` complex with `σ_X`. Prove that over `ℤ_π` the type `X` and type `Y` complexes
are chain homotopy equivalent (Migdail–Wehrli, Theorem 2 and §3.8), and that the odd complexes of
the two types are isomorphic (Migdail–Wehrli, Lemma 13): they are homotopy equivalent bounded
complexes of finite free abelian groups with equal ranks, so they are isomorphic by the Smith
normal form of KhovanovHomology §6.1. This is Ozsváth–Rasmussen–Szabó, Lemma 2.4, whose published
proof is incorrect (Migdail–Wehrli, §1).

*Needs:* §§2.5, 3.3; KhovanovHomology §6.1.

## Layer 4: structural properties

### 4.1 Coefficients and universal coefficients

Base change of the unified complex along `ℤ_π → R` commutes with taking quantum components. For
the odd complex over `ℤ` apply the universal coefficient sequences of KhovanovHomology §5.2
(bounded complexes of finite free abelian groups): the tensor and `Tor` sequence for `Kh_odd(D; R)`
and the Hom/Ext sequence for the dual complex. For the unified complex, the pullback of §2.6 gives
the long exact sequences of the short exact sequences `0 → C_odd → C → C_even → 0` and
`0 → C_even → C → C_odd → 0`.

*Needs:* §§2.5–2.6; KhovanovHomology §5.2.

### 4.2 Euler characteristic

The terms of the odd and even complexes have the same ranks in every bidegree (§1.2), so over every
field the graded Euler characteristic of `Kh_odd(D)` equals that of Khovanov homology, which for a
nonempty diagram is `(q + q⁻¹)` times the Jones polynomial at `t^(1/2) = −q`
(`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`;
Ozsváth–Rasmussen–Szabó, Proposition 1.4).

*Needs:* §2.6; Tau Ceti `TauCeti.OrientedPDCode.khovanovEulerChar`,
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`,
`TauCeti.OrientedPDCode.jonesPolynomial`.

### 4.3 The skein exact sequence

For a crossing `c` of `D`, the cube of `D` is the union of the cubes of the two vertex resolutions
`D₀`, `D₁` (`TauCeti.PDCode.resolveCrossing D c true` and `… false`, KhovanovHomology §1.7), and a
sign assignment for `D` restricts to sign assignments on both. Prove the short exact sequence of
unnormalized unified complexes `0 → C̄(D₁)⟨1⟩[−1] → C̄(D) → C̄(D₀) → 0`, its identification with a
mapping cone, and the normalized long exact sequence with the shifts `a_r`, `b_r` of KhovanovHomology
§5.1 and of Tau Ceti's `TauCeti.OrientedPDCode.khovanovHomologySkeinι`
(Ozsváth–Rasmussen–Szabó, Proposition 1.5; Shumakovitch, Theorem 3.3.A, for the explicit shifts).

*Needs:* §§2.4–2.5; KhovanovHomology §§1.7, 5.1; Tau Ceti `TauCeti.PDCode.resolveCrossing`,
`TauCeti.PDCode.resolveCrossingResolvedCircleEquiv`,
`TauCeti.OrientedPDCode.khovanovHomologySkeinι`; Mathlib `CochainComplex.mappingCone`.

### 4.4 The reduced theories

- *Marked reduction, unified.* For a mark `x` (`TauCeti.PDCode.Mark`) with circle `a_x` at each
  state (`TauCeti.PDCode.Mark.resolvedCircle`), `C^{(x)} = gen a_x · C` is a subcomplex: merges
  are algebra maps sending `gen a_x` to the generator of the marked circle; the split element
  `p`-commutes with `gen a_x` when `a_x` is not split; and when the marked circle splits into
  `a, b`, `s · gen a = gen a · gen b` and `s · gen b = gen b · (p • gen a)` for
  `s = gen a + p • gen b`. Define the marked reduced complex `C^{(x)}⟨1⟩`. At
  `p = 1` it is Tau Ceti's `TauCeti.OrientedPDCode.reducedKhovanovComplex`.
- *Basepoint-free reduction, odd.* At `p = −1`, let `Λ°` be the subalgebra generated by the kernel
  of the augmentation `Σ nᵢ aᵢ ↦ Σ nᵢ` of the degree-one part; merges and splits preserve it (the
  split element `a − b` has augmentation `0`), giving a subcomplex `C°(D)`
  (Ozsváth–Rasmussen–Szabó, §4). Prove that left multiplication by `gen a_x` is an isomorphism `C°(D) ≅ C^{(x)}(D)`
  for every mark (Ozsváth–Rasmussen–Szabó, Lemma 4.1). Define *reduced odd Khovanov homology*
  `Kh̃_odd(D)` as the homology of `C°(D)` with the quantum shift making the unknot `ℤ` in `(0, 0)`.
- *The splitting.* For a diagram `D` with at least one component, prove
  `C_odd(D) ≅ C°(D)⟨1⟩ ⊕ C°(D)⟨−1⟩` as bigraded complexes, after the normalizing shift, hence
  `Kh_odd^{i,j}(D) ≅ Kh̃_odd^{i,j−1}(D) ⊕ Kh̃_odd^{i,j+1}(D)`
  (Ozsváth–Rasmussen–Szabó, Proposition 1.7). *Route* (Ozsváth–Rasmussen–Szabó, proof of
  Proposition 1.7). Let `D ⊔ O` be `D` with a crossing-free circle `O` added. With the mark on `O`,
  `C^{(x)}(D ⊔ O) ≅ C(D)`; with the mark on `D`, `C^{(x)}(D ⊔ O) ≅ C^{(x)}(D)⟨1⟩ ⊕ C^{(x)}(D)⟨−1⟩`;
  and both are `C°(D ⊔ O)` by Lemma 4.1. The first isomorphism multiplies every split edge by `p`,
  which preserves the sign condition because a face has an even number of split edges (both paths
  change the circle count by the same amount), so it is an isomorphism by §2.4.
- *Invariance.* The homology `Kh̃_odd` is a link invariant. Reidemeister equivalence preserves the
  number of components (`TauCeti.OrientedPDCode.ReidemeisterEquiv.componentCount_eq`), and the
  empty diagram is the only diagram with none. For diagrams with at least one component, by the
  splitting and §3.3 the bigraded groups `Kh̃_odd^{i,j−1} ⊕ Kh̃_odd^{i,j+1}` are invariant, and by
  induction from the least quantum degree and cancellation of finitely generated abelian groups
  (`A ⊕ B ≅ A ⊕ C` implies `B ≅ C`) so is `Kh̃_odd`. The complex `C°(D)` is then invariant up to
  homotopy, being a bounded complex of finite free abelian groups (KhovanovHomology §6.1). The skein
  sequence of §4.3 restricts to `C°`.

The splitting holds only for the odd theory: at `p = 1` the right-handed trefoil has `ℤ/2` in
`Kh^{3,7}` and none in its reduced homology (KhovanovHomology §6.3), and the basepoint-free
subalgebra is not preserved, the split element `a + b` having augmentation `2`.

*Needs:* §§2.5, 3.3, 4.3; KhovanovHomology §§5.7–5.8, 6.1; Tau Ceti `TauCeti.PDCode.Mark`,
`TauCeti.PDCode.Mark.resolvedCircle`, `TauCeti.OrientedPDCode.reducedKhovanovComplex`,
`TauCeti.OrientedPDCode.ReidemeisterEquiv.componentCount_eq`.

**Checks.**
- The odd unknot is `ℤ` in `(0, ±1)` and its reduced homology is `ℤ` in `(0, 0)`, consistent with
  the splitting. The two-component crossing-free unlink has odd homology `ℤ` in `(0, ±2)` and `ℤ²`
  in `(0, 0)`, and reduced odd homology `ℤ` in `(0, ±1)`.
- The empty diagram is why the splitting needs a component: its odd complex is `ℤ` in `(0, 0)`
  (§2.5), of rank one, while `Λ°` of no circles is `ℤ`, so `C°(∅)⟨1⟩ ⊕ C°(∅)⟨−1⟩` has rank two.

### 4.5 Mirror duality

For the mirror `D.mirror` (`TauCeti.OrientedPDCode.mirror`) prove the chain-level duality of
Lubawski–Putyra, Theorem 5.9: `C(D.mirror) ≅ C(D)*` over `ℤ_π`, with `(C*)ⁱ = Hom(C⁻ⁱ, ℤ_π)`, for
compatible choices of arrows and sign assignments; the resolutions of the mirror exchange `0` and
`1`, so the cube is reversed and merges and splits are exchanged. Specialize: the odd complex of
the mirror is the dual of the odd complex, so over a field `Kh_odd^{i,j}(D.mirror)` is dual to
`Kh_odd^{−i,−j}(D)`, and over `ℤ` free summands move from `(i, j)` to `(−i, −j)` and torsion
summands to `(1 − i, −j)` (KhovanovHomology §5.4 for the integral bookkeeping). At `p = 1` this is
Tau Ceti's `TauCeti.OrientedPDCode.khovanovComplexMirrorIso`.

*Needs:* §§2.5, 3.1, 4.1; KhovanovHomology §5.4; Tau Ceti `TauCeti.OrientedPDCode.mirror`,
`TauCeti.PDCode.isPlanar_mirror`, `TauCeti.OrientedPDCode.khovanovComplexMirrorIso`; Mathlib
`Module.Dual`.

### 4.6 Orientation reversal

The unnormalized unified complex depends only on the unoriented code. Prove that reversing the
orientation of all components leaves the complex unchanged, and that reversing one component with
diagram linking count `l` (KhovanovHomology §5.5) shifts bidegrees by `(−2l, −6l)` (Putyra,
Proposition 8.2, `Kh(T')^r ≅ Kh(T)^{r−2ℓ}{−6ℓ}` in his conventions).

*Needs:* §2.5; KhovanovHomology §5.5.

## Layer 5: computations and quasi-alternating links

### 5.1 Small links

Compute, from the explicit complexes, the odd homology of the empty link, the crossing-free
unknots and unlinks, the positive and negative Hopf links and both trefoils, using the native
diagrams of KhovanovHomology §6.2 (`TauCeti.rightHandedTrefoilPDCode`, closures
`TauCeti.BraidWord.closure`). The right-handed trefoil has `Kh_odd(ℤ) = ℤ` in each of `(0, 1)`,
`(0, 3)`, `(2, 5)`, `(2, 7)`, `(3, 7)`, `(3, 9)`, free of rank `6`, and `Kh̃_odd = ℤ` in `(0, 2)`,
`(2, 6)`, `(3, 8)`; the positive Hopf link has `ℤ` in `(0, 0)`, `(0, 2)`, `(2, 4)`, `(2, 6)`.

*Needs:* §§3.3, 4.4; KhovanovHomology §§6.1–6.3; Tau Ceti `TauCeti.rightHandedTrefoilPDCode`,
`TauCeti.BraidWord.closure`.

**Checks.**
- The trefoil's odd homology over `𝔽₂` has dimension one in the six bidegrees listed, which is
  Khovanov homology over `𝔽₂` (KhovanovHomology §5.2, Checks), as §2.6 requires; over `ℤ` the
  even theory has `ℤ/2` in `(3, 7)` and rank `4`, the odd theory no torsion and rank `6`
  (Ozsváth–Rasmussen–Szabó, §5).
- The Euler characteristic `q + q³ + q⁵ − q⁹` of the even trefoil is also that of the odd
  trefoil: the classes in `(2, 7)` and `(3, 7)` cancel.

### 5.2 The determinant and the rank bound

Define the determinant `determinant D`, written `det(D)`, of an oriented PD-code `D` as the
absolute value of `TauCeti.OrientedPDCode.jonesPolynomial D`, a Laurent polynomial in
`T = t^(1/2)`, evaluated at `T = i` (so `t = −1`); it is a Reidemeister invariant and does not
depend on the orientation, a change of orientation multiplying the Jones polynomial by a power of
`t^(1/2)`. For a diagram `D` with at least one component, §§4.2 and 4.4 give that the graded
Euler characteristic of `Kh̃_odd(D)` over a field is the Jones polynomial at
`t^(1/2) = −q` (the factor `q + q⁻¹` is cancelled in the domain `ℤ[q, q⁻¹]`). Evaluating at
`q = −i` gives, over every field `F`, `dim_F Kh̃_odd(D; F) ≥ det(D)`, with equality exactly when
every generator has the same `δ = j − 2i` modulo `4`: the term of bidegree `(i, j)` contributes
`(−1)^i (−i)^j = i^{−δ}`.

*Needs:* §§4.2, 4.4; Tau Ceti `TauCeti.OrientedPDCode.jonesPolynomial`; Mathlib
`LaurentPolynomial`, `Complex` with its norm.

**Checks.**
- For the right-handed trefoil `δ = 2, 2, 2` on the three reduced generators, and `det = 3`.
- The figure-eight knot has `det = 5`.

### 5.3 Quasi-alternating links

Define the class `IsQuasiAlternating` of quasi-alternating diagrams (Ozsváth–Szabó, *On the
Heegaard Floer homology of branched double-covers*, Definition 3.1) as the least class of planar
oriented diagrams, closed under Reidemeister equivalence, that contains the crossing-free unknot
(either orientation) and contains `D` whenever
`D` has a crossing `c` whose vertex resolutions `D₀`, `D₁` (oriented arbitrarily) are in the class,
with `det(D₀) ≠ 0`, `det(D₁) ≠ 0` and `det(D) = det(D₀) + det(D₁)`. Prove: for a quasi-alternating
diagram `D`,

- over every field `F`, `dim_F Kh̃_odd(D; F) = det(D)`, and all generators have the same `δ` modulo
  `4`;
- `Kh̃_odd(D; ℤ)` is free abelian of rank `det(D)`, and `Kh_odd(D; ℤ)` is free of rank `2 det(D)`.

*Route.* Induction on the class. The unknot has `Kh̃_odd = ℤ` and determinant `1`. In the
inductive step the skein sequence of §§4.3–4.4 gives
`dim Kh̃_odd(D) ≤ dim Kh̃_odd(D₀) + dim Kh̃_odd(D₁) = det(D₀) + det(D₁) = det(D)`, and §5.2 gives the
reverse inequality and the condition on `δ`. Since the dimension over `ℚ` equals the dimension over
every `𝔽_p`, the universal coefficient sequence (§4.1) leaves no `p`-torsion; the unreduced
statement follows from the splitting of §4.4.

Prove `free_reducedKhovanovHomology_of_isQuasiAlternating`, the same statement for the marked
reduced even theory (Manolescu–Ozsváth, Theorem 1): for a planar quasi-alternating diagram `D` and
every mark `x`, the homology of Tau Ceti's `TauCeti.OrientedPDCode.reducedKhovanovComplex` over `ℤ`
is free in every bidegree, of total rank `det(D)`, and all its nonzero bidegrees `(i, j)` have the
same `δ = j − 2i` modulo `4`. The route is the one above, with the even skein sequence of
KhovanovHomology §5.1 restricted to the marked subcomplex, the reduced complex and its short exact
sequence `0 → C̃⟨−1⟩ → C → C̃⟨1⟩ → 0` of KhovanovHomology §5.8, which with
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial` gives the Euler
characteristic of §5.2, and the based invariance of KhovanovHomology §5.9.

Prove that the closure of `σ₁^m` on two strands, `m ≥ 1`, is quasi-alternating with determinant
`m`: for `m = 1` it is the unknot after one first move; for `m ≥ 2` one resolution at a crossing
is the closure of `σ₁^{m−1}`, the other an unknot after `m − 1` first moves, and
`m = (m − 1) + 1`.

*Needs:* §§4.1, 4.3–4.4, 5.2; KhovanovHomology §§1.7, 5.1, 5.8–5.9, 6.4; Tau Ceti
`TauCeti.BraidWord.closure`, `TauCeti.PDCode.resolveCrossing`, `TauCeti.OrientedPDCode.unknot`,
`TauCeti.OrientedPDCode.ReidemeisterEquiv`, `TauCeti.PDCode.Mark`,
`TauCeti.OrientedPDCode.reducedKhovanovComplex`,
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`; Mathlib `Module.Free`,
`Module.finrank`, `finsum`, `HomologicalComplex.homology`, `ZMod`.

**Checks.**
- The right-handed trefoil: `det = 3 = 2 + 1` from `T(2, 2)` and the unknot; `Kh̃_odd` is `ℤ³`
  and `Kh_odd` is `ℤ⁶`, while its even unreduced homology has torsion.
- For `m ≥ 1`, `T(2, m)` has `Kh̃_odd(ℤ)` free of rank `m` and `Kh_odd(ℤ)` free of rank `2m`. Its
  even homology has `ℤ/2` summands for `m ≥ 3` and is free for `m = 1` (the unknot) and `m = 2`
  (the Hopf link) (KhovanovHomology §6.4).

### 5.4 The torus knot `T(3, 4)`

Prove, from an explicit diagram (the closure of `(σ₁σ₂)⁴` on three strands) and the Smith normal
form of KhovanovHomology §6.1, that reduced odd rational homology of `T(3, 4)` has Poincaré
polynomial `q⁶ + q¹⁰t² + q¹⁶t⁵`, of rank `3`, while reduced even rational homology has
`q⁶ + q¹⁰t² + q¹²t³ + q¹²t⁴ + q¹⁶t⁵`, of rank `5` (Ozsváth–Rasmussen–Szabó, §5, with
`t` the cochain degree and `q` the quantum degree). So odd and even Khovanov homology are
different invariants. Since `det(T(3, 4)) = 3`, the odd rank meets the bound of §5.2 and the even
one does not.

*Needs:* §§4.4, 5.2; KhovanovHomology §6.1; Tau Ceti `TauCeti.BraidWord.closure`.

**Checks.**
- The Euler characteristics agree: the even classes `q¹²t³` and `q¹²t⁴` cancel, leaving
  `q⁶ + q¹⁰ − q¹⁶` for both.

## Layer 6: odd arc algebras

### 6.1 Closed diagrams and contraction cobordisms

Let `Bⁿ` be the crossingless matchings of `2n` points, Tau Ceti's `TauCeti.PlanarMatching (2n)`.
For `a, b ∈ Bⁿ` let `W(b)a` be the closed diagram obtained by gluing `a` to the reflection of `b`,
with circles the cycles of the union of the two matchings (TemperleyLieb §§2.1, 3.3, the
composite of a cup diagram with a cap diagram; KhovanovHomology §1.8, Checks). A *contraction
choice* `C` (Naisse–Vaz, §3) assigns to each `a, b, c` a chronological contraction `C_cba` from
`W(c)b ⊔ W(b)a` to `W(c)a`: an order of the `n` saddles contracting each arc of `b` with its
mirror arc, never contracting an arc before an arc surrounding it, together with an arrow at each
saddle. Each saddle is a merge or a split by the planar dichotomy of KhovanovHomology §1.8, so
`C_cba` has a value on skew exterior algebras, the composite of the maps of §1.3; at `p = 1` it
does not depend on the order or the arrows. Remark 3.1 of Naisse–Vaz gives a choice for every
`n`: contract from left to right and orient splits from left to right.

*Needs:* §1.3; TemperleyLieb §§2.1, 3.3; KhovanovHomology §1.8; Tau Ceti
`TauCeti.PlanarMatching`, `TauCeti.TLDiagram`.

### 6.2 The arc algebra with parameter

For a parameter pair `(R, p)` and a contraction choice `C`, define the graded `R`-module
`⊕_{a,b ∈ Bⁿ} V(W(b)a)⟨−n⟩` with multiplication `V(W(c)b) ⊗ V(W(b′)a) → V(W(c)a)` zero for
`b ≠ b′`, and otherwise `x ⊗ y ↦ C_cba(x · y)`, where `x · y` is the product in the skew exterior
algebra of `W(c)b ⊔ W(b)a` with the circles of `W(c)b` first (Naisse–Vaz, (5)). The shift `⟨−n⟩`
puts each `1_a` in quantum degree `0`; the grading is the negative of Khovanov's and Naisse–Vaz's,
whose generator of a circle has degree `+1`. Its unit is `Σ_a 1_a`. At `p = −1` this is
Naisse–Vaz's odd arc algebra `OH^n_C` (Definition 3.3); at `p = 1` it does not depend on `C` and is
Khovanov's arc algebra `Hⁿ` (Khovanov, *A functor-valued invariant of tangles*, §2.4), associative
by §6.4. Prove, at `p = −1`:

- for `n ≥ 2` and every `C` the multiplication is not associative: there are `x, y, z` with
  `(xy)z = −x(yz) ≠ 0` (Naisse–Vaz, Proposition 3.2);
- `OH^n_C ⊗ 𝔽₂ ≅ Hⁿ ⊗ 𝔽₂` as graded algebras (Naisse–Vaz, Proposition 3.6), both being the
  construction at `(𝔽₂, 1)`;
- `⊕_a a(OH^n_C)a ≅ ⊕_a Λ*ℤⁿ` is a subalgebra (Naisse–Vaz, Proposition 3.7), since `C_aaa`
  consists of `n` merges.

*Needs:* §6.1.

**Checks.**
- For `n = 1` there is one matching, `W(a)a` is one circle, and the algebra is `Λ*ℤ = ℤ[x]/(x²)`
  for every `p`, associative.
- In the example of Naisse–Vaz, Proposition 3.2 (`n = 2`), `yz = α(b₁ − b₂)`, `x(yz) = −αb₁b₂`
  and `(xy)z = αb₁b₂`, with `α = ±1` set by the arrow of the split in `C_bab`.

### 6.3 Quasi-associativity and the twisted algebra

Let `Gⁿ` be the groupoid with objects `Bⁿ` and exactly one morphism between any two objects, and
`Gⁿ × ℤ` its product with the group `ℤ` of quantum degrees. Define a quasialgebra over a groupoid
`G` (Naisse–Vaz, Definition 5.3): a `G`-graded nonassociative algebra with a normalized
`3`-cocycle `φ` on composable triples of `G`, with values in the units, and `(xy)z = φ x(yz)` on
homogeneous elements. Prove:

- the associator cochain `ψ_C` of Naisse–Vaz, with values in `ℤ/4ℤ`, is a `3`-cocycle (Lemma 5.8),
  and `OH^n_C` is a quasialgebra over the subgroupoid `Gⁿ × ℤ₂` of Definition 5.2 with associator
  `φ_C = ψ_C/2` (Theorem 5.9);
- every normalized `3`-cocycle on `Gⁿ × ℤ` with values in `ℤ/4ℤ` is a coboundary, since `|N(Gⁿ)|`
  is a simplex and `H³` of the nerve of `Gⁿ × ℤ` with `ℤ/4ℤ` coefficients vanishes (Lemmas 5.11,
  5.12); prove this by an explicit contracting homotopy of the normalized cochains of the nerve of
  the indiscrete groupoid and the cochains of `ℤ`, without general simplicial cohomology;
- for every `C` there is a twist `τ_C` with values in `ℤ/4ℤ ≅ ℤ[i]^×` such that
  `(OH^n_C ⊗ ℤ[i])_{τ_C}` is associative (Theorem 5.13, with Proposition 5.10);
- if `φ_C = φ_{C′}` the quasialgebras `OH^n_C` and `OH^n_{C′}` are isomorphic (Proposition 5.17),
  and all twisted algebras are isomorphic for all choices of `C`, `C′` and twists
  (Proposition 5.18, Corollary 5.19), defining `OH^n_τ`;
- for `n ≥ 2`, `Hⁿ ⊗ ℤ[i]`, `OH^n_τ` and `OH^n_C ⊗ ℤ[i]` are pairwise non-isomorphic as graded
  algebras: the last is not associative, and the first two have different centres in quantum
  degree `−2` (degree `2` in Naisse–Vaz's grading): that of `Hⁿ ⊗ ℤ[i]` is nonzero there (§6.4),
  while in `OH^n_τ` the homogeneous elements of that degree in each `a(OH^n_τ)a` anticommute, and
  its centre is zero there (Proposition 5.21).

The statement of Naisse–Vaz, Theorem 5.13, writes `N₂(G² × ℤ)`; the twist is on `N₂(Gⁿ × ℤ)`, as
in its proof.

*Needs:* §§6.2, 6.4; Mathlib `GaussianInt`, `ZMod`.

### 6.4 Khovanov's arc algebra

At `p = 1` the algebra of §6.2 is Khovanov's arc algebra `Hⁿ`. The two facts about `Hⁿ` that
§§6.2–6.3 use are stated here; they belong with Khovanov's arc algebra, in Layer 2 of the
KhovanovArcAlgebras roadmap. Prove, at `p = 1` and over every commutative ring `R`:

- *Associativity* (Khovanov, *A functor-valued invariant of tangles*, §2.4): the multiplication of
  §6.2 is associative. *Route.* At `p = 1` each merge and split of §1.3 is linear over the vertex
  algebra of the circles it does not meet, and the value of a sequence of saddles at distinct arcs
  does not depend on their order, as for a single contraction in §6.1. For `x ∈ V(W(d)c)`,
  `y ∈ V(W(c)b)` and `z ∈ V(W(b)a)`, both `(xy)z` and `x(yz)` are therefore the `2n` saddles
  contracting `c` and `b`, in two orders, applied to `x · y · z`.
- *A central element of degree `−2`*: for `n ≥ 1` and each of the `2n` points `k`, let `x_{a,k}` be
  the generator of the circle of `W(a)a` through `k`. Then `Σ_a x_{a,k}` is central, nonzero and
  of quantum degree `−2`. *Route.* The `n` saddles of `C_bba` and of `C_baa` are merges, each
  meeting a circle of `W(b)b`, respectively `W(a)a`, not met before; so for `h ∈ V(W(b)a)` both
  `x_{b,k} · h` and `h · x_{a,k}` are the product of `h` with the generator of the circle of
  `W(b)a` through `k`, and these agree because the vertex algebra is commutative at `p = 1`. The
  element is a sum of basis monomials of distinct summands (§1.2), and one generator on the `n`
  circles of `W(a)a` has degree `n − 2`, shifted by `⟨−n⟩`.

*Needs:* §§1.2–1.3, 6.1–6.2.

## Layer 7: cobordism maps and functoriality

### 7.1 Elementary cobordism maps

Use the link cobordisms, movies and movie presentation theorem of KhovanovHomology §§7.1–7.5. To a
birth assign the vertexwise birth map of §1.3; to a death the vertexwise death map multiplied by
`π^{S(D, α)}`, the superdegree shift of §2.5 (Migdail–Wehrli, §3.9.2); to a saddle the edge maps of
the cube of the diagram with one extra crossing between the two subcubes, with the sign assignment
extended by §2.4, multiplied by `(−1)^{deg α}` (Migdail–Wehrli, §3.9.3), well defined up to a unit
because `H¹` of the quotient of the cube by the two subcubes is `ℤ_π^×`; and to Reidemeister
events the maps of §3.2. Prove that these are chain maps of degree `(0, χ)`, and the special forms
for a saddle between a disjoint union and a connected sum.

*Needs:* §§1.3, 2.4–2.5, 3.2; KhovanovHomology §§7.1–7.5.

### 7.2 Functoriality up to units

Prove that the assignment is invariant, up to chain homotopy and a unit in `{±1, ±π}`, under the
fifteen movie moves and the interchange of distant events (Migdail–Wehrli, Theorem 5; Lemma 14,
that the bracket of a diagram has no nontrivial automorphisms induced by Reidemeister moves on
the tangles considered, replaces Bar-Natan's simple tangles). Obtain a functor from the category
of collared link cobordisms in `ℝ³ × [0, 1]` (KhovanovHomology §7.1) to the homotopy category of
complexes of `ℤ_π`-modules modulo the units `{±1, ±π}` (Migdail–Wehrli, Theorem 1), built as the
projective homotopy category of KhovanovHomology §7.8 with the unit group `ℤ_π^×` in place of
`{±1}`. Specialize: odd Khovanov homology is functorial up to sign (Corollary 1), and at `π = 1`
this recovers the functoriality of KhovanovHomology §7.8. This answers Putyra's conjecture
(Putyra, Conjecture 12.1).

*Needs:* §7.1; KhovanovHomology §§7.5, 7.8; Mathlib `HomotopyCategory`, `CategoryTheory.Quotient`.

### 7.3 Failure in `S³ × [0, 1]` and handle attachment

Prove Migdail–Wehrli, Theorem 3: there is an infinite family of link cobordisms in `ℝ³ × [0, 1]`
that are pairwise ambient isotopic in `S³ × [0, 1]` but induce different maps on odd Khovanov
homology, and these maps are not invariant under ribbon moves. Prove that attaching an unknotted
handle to a cobordism (connected sum with an unlinked torus) induces the zero map on odd Khovanov
homology: locally it is a split of a component followed by the merge of the two pieces, which acts
on that component by `(1 + π)` times its generator (§1.3), zero at `π = −1`; in the even theory it
is multiplication by `2X`.

*Needs:* §7.2.

## Layer 8: branched double covers and the Ozsváth–Szabó spectral sequence

### 8.1 Branched double covers of links

Construct the branched double cover `Σ(L)` of a smooth link `L ⊂ S³`: the double cover of the
exterior (GeometricTopology §5.1) classified by the homomorphism `H₁(S³ ∖ L) → ℤ/2` sending every
meridian to `1`, followed by Dehn filling of each boundary torus along the lift of the meridian
(GeometricTopology §5.2). Prove: it is a closed oriented `3`-manifold, well defined up to
diffeomorphism and invariant under isotopy of `L`; `Σ(unknot) = S³`; for the `k`-component unlink
`Σ = #^{k−1}(S¹ × S²)`; for a knot it agrees with the double branched cover of GeometricTopology
§4.4, whose first homology has order the determinant. For
a crossing of a diagram of `L` with resolutions `L₀`, `L₁`, the three manifolds
`(Σ(L), Σ(L₀), Σ(L₁))` are obtained from one manifold with torus boundary, the branched double
cover of the complement of a ball meeting `L` in two arcs, by three fillings, so they form a triad
(Ozsváth–Szabó, Proposition 2.1).

*Needs:* GeometricTopology §§1.4, 4.4, 5.1–5.2; Tau Ceti `TauCeti.SmoothLinkEmbedding`.

### 8.2 The spectral sequence

State and prove, with `𝔽₂` coefficients:

- *Link surgeries spectral sequence* (Ozsváth–Szabó, Theorem 4.1): for a framed link in a closed
  `3`-manifold, a spectral sequence with `E¹ = ⊕_{I ∈ {0,1}^ℓ} HF̂(Y(I))`, `d¹` the sum of the
  `2`-handle maps, converging to `HF̂` of the `∞`-surgery, built from the higher polygon maps and
  hypercube differential of HeegaardFloer §8.2 (R2a) with the polygon gluing of HeegaardFloer §7.3
  and the triangle maps and surgery exact triangles of HeegaardFloer §6.9.
- `HF̂(#^k(S¹ × S²); 𝔽₂)` is free of rank one over `Λ* H₁(#^k(S¹ × S²); 𝔽₂)`, generated by a
  class `Θ`, and the `2`-handle maps between such manifolds are as follows (Ozsváth–Szabó,
  Proposition 6.1), using the exterior-degree computation of HeegaardFloer §6.9. When the
  surgery removes an `S¹ × S²` summand, the map sends `ξ · Θ` to the image of `ξ` under the
  quotient of exterior algebras by the class of the attaching curve, times a generator of the
  target. When it adds one, it sends `ξ · Θ` to `ξ ∧ [K″]` times a generator of the target, where
  `ξ` is included in the larger exterior algebra and `[K″]` generates the kernel of `H₁` of the
  target to `H₁` of the cobordism.
- *The branched double cover spectral sequence* (Ozsváth–Szabó, Proposition 6.2, Theorem 6.3, and
  Theorem 1.1): for a diagram `D` of `L` with `ℓ` crossings, apply the link surgeries spectral
  sequence to the framed link in `Σ(L)` with one component for each crossing, whose surgeries
  `Σ(L)(I)`, `I ∈ {0, 1}^ℓ`, are the branched double covers of the complete resolutions of `D`
  (the triad of §8.1 at each crossing; Ozsváth–Szabó, §2 and the proof of Theorem 6.3). Its `E¹`
  page with `d¹` is isomorphic to the reduced Khovanov complex of the mirror of `D` over `𝔽₂`, so
  `E²` is reduced Khovanov homology of the mirror with `𝔽₂` coefficients, and the spectral
  sequence converges to `HF̂(Σ(L); 𝔽₂)`.
  Ozsváth–Szabó's resolutions `L₀`, `L₁` are those of Khovanov exchanged (their §1).

By §§2.6 and 4.4, reduced Khovanov homology over `𝔽₂` is also reduced odd Khovanov homology over
`𝔽₂`: the vertex algebra of the `E¹` page is an exterior algebra, which is the shape that
Ozsváth–Rasmussen–Szabó's integral conjecture (Conjecture 1.9: a spectral sequence from reduced odd
Khovanov homology over `ℤ` to `HF̂(Σ(L); ℤ)`) generalizes. Prove the upper half of Ozsváth–Szabó,
Corollary 1.2: `rk HF̂(Σ(L); 𝔽₂) ≤ rk Kh̃(L; 𝔽₂)`, the mirror having the same total rank (§4.5).

*Needs:* §§2.6, 4.4–4.5, 8.1; HeegaardFloer §§6.8–6.9, 7.3, 8.2.

**Checks.**
- For the unknot both sides have rank one: `Kh̃ = 𝔽₂` and `HF̂(S³) = 𝔽₂`.
- For the right-handed trefoil `Kh̃(𝔽₂)` has rank `3` and `Σ` is the lens space `L(3, 1)` with
  `HF̂` of rank `3` (HeegaardFloer, Examples), so the spectral sequence collapses at `E²`.

## Scope and ownership

This roadmap owns the covering ring and the skew exterior algebra as the vertex algebra of
Khovanov-type theories; the unified complex over `ℤ_π`, its face scalar, sign assignments and
specializations; odd Khovanov homology, reduced and unreduced, with its invariance and structure
theorems; the quasi-alternating class and the determinant as used here; the parameterized arc
algebras and the odd arc algebras with their quasi-associativity; cobordism maps for the unified
theory; branched double covers of links, and the statement and proof route of the Ozsváth–Szabó
spectral sequence.

It consumes, and does not rebuild: from KhovanovHomology, diagrams, states, circles and the local
planar calculus (Layer 1, §§1.5–1.8), the plane geometry and Reidemeister theorem (Layer 8), the
even complex and its skein, coefficient, mirror, reduced and Smith normal form theory (Layers 3–6),
and link cobordisms with their movie presentation (Layer 7); from TemperleyLieb, planar matchings
and the diagram category; from GeometricTopology, link exteriors and Dehn filling; from
HeegaardFloer, `HF̂`, its triangle and polygon maps and the hypercube differential.

Not planned here:

- *Putyra's chronological cobordism 2-category and the ring `k = ℤ[X, Y, Z^{±1}]/(X² = Y² = 1)`*:
  the theory over `k` is a sum of copies of the theory over `ℤ_π` (Lubawski–Putyra, Theorem 5.4),
  so the `ℤ_π` theory loses nothing.
- *σ-thinness and the comparison with even homology for alternating links*
  (Ozsváth–Rasmussen–Szabó, Proposition 5.2 and Proposition 1.8; Shumakovitch, Theorem 3.2.D):
  pinning the diagonal to `δ = −σ(L)` needs a diagrammatic formula for the signature
  (Gordon–Litherland), and no roadmap owns one; §5.3 proves the rank and the class of `δ`
  mod `4` without it. Likewise the spanning-tree formula for the determinant of an alternating
  diagram behind Ozsváth–Szabó, Lemma 3.2.
- *The lower bound `det(L) ≤ rk HF̂(Σ(L); 𝔽₂)`* of Ozsváth–Szabó, Corollary 1.2: it needs
  `χ(HF̂(Y)) = |H₁(Y; ℤ)|` for rational homology spheres, which belongs in HeegaardFloer.
- *Mutation invariance* of odd Khovanov homology (Bloom, *Odd Khovanov homology is mutation
  invariant*, Theorem 1): Tau Ceti has Conway mutation only for smooth knots
  (`TauCeti.conwayMutation`) and no mutation of PD-codes.
- *Scaduto's spectral sequence* from reduced odd Khovanov homology to framed instanton homology of
  the branched double cover (Scaduto, *Instantons and odd Khovanov homology*, Theorem 1.1); the
  InstantonFloerTheory roadmap cites Scaduto for other results and is the natural owner.
- *Odd tangle invariants and super foams*: Naisse–Putyra's covering arc algebras and tangle
  invariant, Schelstraete–Vaz's super `gl₂`-foams, Vaz's invariant; the super Kac–Moody
  2-categories of Ellis–Lauda and Brundan–Ellis, which motivate an odd categorification but do not
  construct odd Khovanov homology. TwoKacMoodyAlgebras excludes odd and super analogues.
- *Further odd structures*: the odd center of the arc algebras and odd Springer cohomology
  (Naisse–Vaz, Theorem 4.1), the odd Khovanov homotopy type, odd annular Khovanov homology and its
  `gl(1|1)` action (Grigsby–Wehrli), Bockstein and other homological operations
  (Putyra–Shumakovitch), and Hochschild homology of odd arc algebras.

Related roadmaps, not consumed: KhovanovArcAlgebras, AnnularKhovanovHomology,
EquivariantKhovanovHomology and GlNLinkHomologyFunctoriality. Their scope does not include odd or
unified theories. §6.4 states the two facts about Khovanov's arc algebra that Layer 6 uses, its
associativity and a central element of quantum degree `−2`; they belong in Layer 2 of
KhovanovArcAlgebras.

## Exact supplier contracts

### From Mathlib

- `AdjoinRoot`, `AdjoinRoot.lift`, `AdjoinRoot.powerBasis'`, `Int.ModEq` (§1.1).
- `FreeAlgebra`, `RingQuot`, `RingQuot.mkAlgHom`, `RingQuot.liftAlgHom`, `Module.Basis`,
  `Finset.sort`, `Algebra.TensorProduct`, `DirectSum.Decomposition` (§1.2).
- `ExteriorAlgebra`, `ExteriorAlgebra.ι`, `ExteriorAlgebra.lift`, `Module.Basis.ExteriorAlgebra`,
  `PiTensorProduct.tprod`, `DualNumber.eps` (§1.4).
- `CochainComplex`, `ModuleCat`, `CategoryTheory.GradedObject`, `CategoryTheory.Limits.pullback`,
  `CategoryTheory.ShortComplex.ShortExact`, `Homotopy`, `HomotopyEquiv`,
  `HomotopyEquiv.toHomologyIso`, `CochainComplex.mappingCone` (Layers 2–4).
- `Module.Dual`, `LaurentPolynomial`, `Complex` with its norm (Layers 4–5); `Module.Free`,
  `Module.finrank`, `finsum`, `HomologicalComplex.homology`, `ZMod` (§5.3); `GaussianInt`, `ZMod`
  (Layer 6); `HomotopyCategory`, `CategoryTheory.Quotient` (Layer 7).

### From Tau Ceti

- Diagrams: `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`,
  `TauCeti.OrientedPDCode.positiveCrossingCount`, `TauCeti.OrientedPDCode.negativeCrossingCount`,
  `TauCeti.OrientedPDCode.IsReidemeisterMove`, `TauCeti.OrientedPDCode.ReidemeisterEquiv`,
  `TauCeti.OrientedPDCode.ReidemeisterEquiv.componentCount_eq`, `TauCeti.OrientedPDCode.unknot`,
  `TauCeti.OrientedPDCode.mirror`, `TauCeti.PDCode.isPlanar_mirror`,
  `TauCeti.OrientedPDCode.jonesPolynomial`, `TauCeti.rightHandedTrefoilPDCode`,
  `TauCeti.BraidWord.closure`, `TauCeti.SmoothLinkEmbedding`.
- States and circles: `TauCeti.PDCode.cubeState`, `TauCeti.PDCode.ResolvedCircle`,
  `TauCeti.PDCode.circlesAt`, `TauCeti.PDCode.unchangedCircleEquiv`,
  `TauCeti.PDCode.saddleResolvedCircleMap`,
  `TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`,
  `TauCeti.PDCode.smoothingTurn`, `TauCeti.PDCode.resolveCrossing`,
  `TauCeti.PDCode.resolveCrossingResolvedCircleEquiv`, `TauCeti.PDCode.Mark`,
  `TauCeti.PDCode.Mark.resolvedCircle`.
- The even theory: `TauCeti.Khovanov.CircleTensor`, `TauCeti.Khovanov.circleBasis`,
  `TauCeti.Khovanov.circleQuantumGrading`, `TauCeti.OrientedPDCode.khovanovComplex`,
  `TauCeti.PDCode.resolutionCubeBaseChangeIso`, `TauCeti.OrientedPDCode.khovanovEulerChar`,
  `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`,
  `TauCeti.OrientedPDCode.khovanovHomologySkeinι`, `TauCeti.OrientedPDCode.reducedKhovanovComplex`,
  `TauCeti.OrientedPDCode.khovanovComplexMirrorIso`.
- Planar matchings: `TauCeti.PlanarMatching`, `TauCeti.TLDiagram`.

### From TauCetiRoadmap.KhovanovHomology

- §§1.3, 1.5–1.8: move words, merges and splits, disc/band models, vertex resolution, and the
  local planar calculus with its two-crossing face configurations (Layers 2–3, 6).
- §§4.2–4.4, 4.6, 8.2–8.3, 8.6, 8.8: the planar move relation, the move dictionary, cancellation,
  smooth-link invariance, complement regions and orientation bits (Layers 2–3).
- §§5.1–5.2, 5.4–5.5, 5.7–5.9, 6.1–6.4: skein sequence, universal coefficients, mirror, linking
  count, reduced theory, Smith normal form and computations (Layers 3–5).
- §§7.1–7.5, 7.8: link cobordisms, movies, the movie presentation and the projective functor
  (Layer 7).

### From TauCetiRoadmap.TemperleyLieb

- §2.1 (the diagram category, composition with closed circles) and §3.3 (reflection), for the
  closed diagrams `W(b)a` of Layer 6.

### From TauCetiRoadmap.GeometricTopology

- §1.4 (connected sum), §4.4 (determinant and branched double covers of knots), §5.1 (link
  exteriors), §5.2 (Dehn filling), for Layer 8.

### From TauCetiRoadmap.HeegaardFloer

- §6.8 (`HF̂` over `𝔽₂`), §6.9 (triangle maps, surgery exact triangles, `#^r(S¹ × S²)` with its
  exterior-algebra degrees), §7.3 (polygon gluing), §8.2 R2a (higher polygon maps and the
  hypercube differential), for Layer 8.

## References

- P. S. Ozsváth, J. Rasmussen, Z. Szabó, *Odd Khovanov homology*, Algebr. Geom. Topol. 13 (2013),
  1465–1488, arXiv:0710.4300v1. Definition 1.1, Lemma 1.2, Theorem 1.3, Propositions 1.4–1.8,
  Conjecture 1.9, Lemmas 2.1–2.4, Propositions 3.1–3.3, Lemma 4.1, Definition 5.1, Proposition 5.2,
  Figures 2 and 3, §5.
- K. Putyra, *A 2-category of chronological cobordisms and odd Khovanov homology*, Banach Center
  Publ. 103 (2014), 291–355, arXiv:1310.1895v2. Proposition 4.10, Proposition 5.1, Table 1,
  Definition 5.9, Theorem 7.1, Proposition 8.2, Conjecture 12.1.
- W. Lubawski, K. Putyra, *Mirror links have dual odd and generalized Khovanov homology*,
  Algebr. Geom. Topol. 16 (2016), 2021–2044, arXiv:1407.5987v1. Theorem 5.4, Corollary 5.6,
  Theorem 5.9.
- K. Putyra, A. Shumakovitch, *Knot invariants arising from homological operations on Khovanov
  homology*, J. Knot Theory Ramifications 25 (2016), arXiv:1601.00798v1. Lemma 2.1, Corollary 2.2,
  sequences (6) and (7), Corollary 6.1.
- J. Migdail, S. Wehrli, *Functoriality of odd and generalized Khovanov homology in `ℝ³ × I`*,
  arXiv:2410.23455v2. Theorems 1–3 and 5, Corollary 1, Lemmas 2–8, 13 and 14, equations (31) and
  (32), Figures 3 and 6, §§2.5, 3.1, 3.3, 3.7–3.9.
- A. Shumakovitch, *Patterns in odd Khovanov homology*, J. Knot Theory Ramifications 20 (2011),
  203–222, arXiv:1101.5607v3. Theorems 3.2.D and 3.3.A.
- G. Naisse, P. Vaz, *Odd Khovanov's arc algebra*, Fund. Math. 241 (2018), 143–178,
  arXiv:1604.05246v3. §3 (Remark 3.1, Proposition 3.2, Definition 3.3, Propositions 3.6–3.7),
  Theorem 4.1, Definitions 5.2–5.3, Lemmas 5.8, 5.11, 5.12, Proposition 5.10, Theorems 5.9 and 5.13,
  Propositions 5.17, 5.18, 5.21, Corollary 5.19.
- M. Khovanov, *A functor-valued invariant of tangles*, Algebr. Geom. Topol. 2 (2002), 665–741,
  §2.4.
- P. S. Ozsváth, Z. Szabó, *On the Heegaard Floer homology of branched double-covers*, Adv. Math.
  194 (2005), 1–33, arXiv:math/0309170v1. Theorem 1.1, Corollary 1.2, Proposition 2.1,
  Definition 3.1, Lemma 3.2, Theorem 4.1, Propositions 6.1–6.2, Theorem 6.3.
- C. Manolescu, P. Ozsváth, *On the Khovanov and knot Floer homologies of quasi-alternating
  links*, Proceedings of Gökova Geometry-Topology Conference 2007 (2008), 60–81, arXiv:0708.3249.
  Theorem 1.
- J. Bloom, *Odd Khovanov homology is mutation invariant*, Math. Res. Lett. 17 (2010), 1–10,
  arXiv:0903.3746v2. Theorem 1.
- C. Scaduto, *Instantons and odd Khovanov homology*, J. Topol. 8 (2015), 744–810,
  arXiv:1401.2093v3. Theorem 1.1.
- G. Naisse, K. Putyra, *Odd Khovanov homology for tangles*, arXiv:2003.14290v1.
- L. Schelstraete, P. Vaz, *Odd Khovanov homology and higher representation theory*,
  arXiv:2311.14394v3.
- A. P. Ellis, A. D. Lauda, *An odd categorification of `U_q(sl₂)`*, Quantum Topol. 7 (2016),
  329–433, arXiv:1307.7816v2.
- J. Brundan, A. P. Ellis, *Monoidal supercategories*, Comm. Math. Phys. 351 (2017), 1045–1089,
  arXiv:1603.05928v3; *Super Kac–Moody 2-categories*, Proc. Lond. Math. Soc. 115 (2017), 925–973,
  arXiv:1701.04133v2.
- J. E. Grigsby, S. M. Wehrli, *An action of `gl(1|1)` on odd annular Khovanov homology*,
  arXiv:1806.05718.
