# Roadmap: Lattice-point enumeration in rational cones and polytopes

**Summary.** For an integer matrix `Φ`, the nonnegative integer solutions of `Φ α = 0` form a
monoid `E_Φ`, the lattice points of the rational cone `C_Φ` of nonnegative real solutions. This
roadmap triangulates such cones, decomposes their lattice points into translates of half-open
parallelepipeds, and proves the two theorems that govern their generating functions; it then
homogenizes rational polytopes into such cones and derives Ehrhart theory, and it applies both to
magic squares.

The headline theorems are the following.
- *Stanley's denominator theorem.* The generating function `E(x) = ∑_(α ∈ E_Φ) x^α` is rational
  with least denominator `D(x) = ∏ (1 − x^β)`, the product over the completely fundamental
  solutions `β`, which are the primitive generators of the rays of `C_Φ`. When `Φ α = 0` has a
  solution with all coordinates positive, the same holds for the sum `Ē(x)` over the positive
  solutions.
- *Stanley's reciprocity theorem.* If `Φ α = 0` has a solution with all coordinates positive,
  then `Ē(x) = (−1)^d E(1/x)` as rational functions, where `d` is the dimension of `C_Φ`. For a
  linear form that is positive on the nonzero solutions, the numbers of solutions of each level
  then have rational generating functions related in the same way.
- *Ehrhart's theorem and Ehrhart–Macdonald reciprocity.* For a nonempty rational polytope `P` of
  dimension `d`, the number `L_P(m)` of integer points of `mP` agrees for every `m ≥ 0` with a
  quasipolynomial of degree `d` whose period divides the least common denominator of the vertices;
  its generating function has a pole of order exactly `d + 1` at `1`; and
  `L_P(−m) = (−1)^d L_(relint P)(m)` for every `m > 0`. For a lattice polytope `L_P` is a
  polynomial whose leading coefficient is the volume of `P` in its affine span, normalized so
  that a fundamental domain of the integer points of the span has volume one.
- *Magic squares.* For `n ≥ 1` the number `H_n(r)` of `n × n` matrices over `ℕ` with all row and
  column sums `r` is a polynomial in `r` of degree `(n − 1)²`, vanishing at `−1, …, −(n − 1)`,
  with `H_n(−n − r) = (−1)^(n−1) H_n(r)`; the symmetric ones are counted by a quasipolynomial of
  period two and degree `C(n, 2)` with the analogous symmetry. Both follow from the monoid of
  magic squares alone, whose completely fundamental elements are the permutation matrices; the
  Birkhoff polytope then identifies `H_n` with an Ehrhart polynomial.

The roadmap rests on Tau Ceti's toric library, which supplies cones with a lattice, their rays and
primitive generators, and fans, and on
[ConeComplexesAndSubdivisions](../ConeComplexesAndSubdivisions/README.md), which supplies the
simplicial subdivision of a cone without new rays. From
[SymbolicMethodAndCombinatorialClasses](../SymbolicMethodAndCombinatorialClasses/README.md) it
takes the involution `x ↦ 1/x` on rational functions in one and several variables, the values of
rational series as rational functions, and quasipolynomials with their generating functions and
reciprocity; from [HadamardProductsAndDFiniteSeries](../HadamardProductsAndDFiniteSeries/README.md)
the rational series in several variables. Its half-open parallelepipeds are used by the
vector-partition counting of [TensorProductCombinatorics](../TensorProductCombinatorics/README.md),
and its magic squares by the line-sum matrices of
[ExponentialStructuresAndPartitionLattice](../ExponentialStructuresAndPartitionLattice/README.md).

Layer 1 builds cones with a lattice, their triangulations without new rays, and the Möbius
function of the face poset of a triangulation. Layer 2 builds the solution monoid and solution cone
of an integer system, the passage between equations and inequalities by slack variables, and the
decomposition of the monoid along a triangulation. Layer 3 enumerates lattice points of simplicial
cones by half-open parallelepipeds and proves the denominator theorem. Layer 4 proves Stanley's
reciprocity theorem and only then specializes it along a positive grading. Layer 5 homogenizes
rational polytopes and proves the theorems of Ehrhart and Macdonald, with the relative volume.
Layer 6 treats magic squares: their definition, their monoid with its polynomiality and symmetry,
and the Birkhoff polytope.

## Conventions

- **Rings.** `R` is a commutative ring and `K` a field. Identities between generating functions
  are identities of formal power series with denominators cleared, over every commutative ring
  where they hold; statements about rational functions are made in the fraction field only where
  a quotient is the content.
- **Vectors and their generating functions.** `ι` is a finite type of coordinates. Vectors are
  functions `α : ι → ℕ` (or `ι → ℤ`, `ι → ℚ`, `ι → ℝ`), so that `Matrix.mulVec` applies. The
  generating function `genFun R G` of `G ⊆ (ι → ℕ)` is the `MvPowerSeries ι R` whose coefficient at
  `d : ι →₀ ℕ` is `1` if `Finsupp.equivFunOnFinite d ∈ G` and `0` otherwise; `x^γ` is the monomial
  at `Finsupp.equivFunOnFinite.symm γ`. Rationality in several variables is
  `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3. The value of a rational
  series as a rational function, the involution `r ↦ r(1/x)` of the field of rational functions
  (`invVars`, in one variable `invX`), and the value `F(1/x)` of a rational series are those of
  SymbolicMethodAndCombinatorialClasses §2.4.
- **Quasipolynomials** are those of SymbolicMethodAndCombinatorialClasses §2.8: functions
  `ℤ → R` with constituents `c : ZMod N → R[X]`, `N ≥ 1`, and `g(n) = c(n mod N)(n)`. A function
  on `ℕ` *agrees with* a quasipolynomial `q` when `f(n) = q(n)` for every `n ≥ 0`, including
  `n = 0`.
- **Cones.** Cones are Mathlib's `PointedCone ℝ V`; faces are `PointedCone.IsFaceOf`; "pointed"
  in the sense of the sources is `ConvexCone.Salient` (Mathlib's `ConvexCone.Pointed` only says
  `0 ∈ C`). The dimension of a cone is `Module.finrank ℝ (Submodule.span ℝ C)`, a ray is a face of
  dimension `1`, and the rays of a cone are Tau Ceti's `TauCeti.Toric.ToricRay`. Cones carry a
  lattice `i : N →+ V` with `TauCeti.Toric.IsIntegralLattice i`; the standard lattice of `ι → ℝ` is
  `(Int.castAddHom ℝ).compLeft ι`, whose lattice points are the vectors `ι → ℤ`. A toric cone is
  `TauCeti.Toric.IsToricCone i σ`.
- **Triangulations.** A triangulation of a cone `C` is a Tau Ceti fan `Φ : TauCeti.Toric.Fan i`
  all of whose cones are simplicial (`PointedCone.IsSimplicial`) and whose support
  `TauCeti.Toric.Fan.support` is `C` (§1.2). No separate triangulation structure is introduced.
- **Polytopes.** Polytopes live in `ι → ℝ`. A polytope is the convex hull of a finite set, the
  shape of Mathlib's `IsPolytope` (Mathlib PR #42647); a rational polytope is the convex hull of a
  finite set of rational points, and a lattice polytope that of a finite set of integer points.
  The vertices of `P` are `Set.extremePoints ℝ P`, its relative interior is
  `intrinsicInterior ℝ P`, and its dimension is `Module.finrank ℝ (affineSpan ℝ P).direction`,
  used only for `P ≠ ∅`. For `m ∈ ℕ`, `mP` is the pointwise scaling `(m : ℝ) • P`, so `0P = {0}`
  for nonempty `P`.
- **Counts.** Counts are `Nat.card` of subtypes, with finiteness proved, not assumed. The counts
  `L_P(m)`, `L_(relint P)(m)` and `H_n(r)` are defined for every `m, r ≥ 0`.
- **Möbius functions and gradings.** Möbius functions are Mathlib's `IncidenceAlgebra.mu ℤ`.
  Gradings follow GradedPosetsAndGeometricLattices §1.1: a grading is a `GradeMinOrder ℕ P`
  instance, and *graded of rank `n`* means that every maximal element has grade `n`. Mathlib's
  `GradeBoundedOrder ℕ` is not used: on a poset with a top element it would ask the top to be sent
  to a maximal element of `ℕ`.

## Layer 1: cones with a lattice and their triangulations

### 1.1 Cones with a lattice

Faces of cones (`PointedCone.IsFaceOf`, `PointedCone.Face`), simplicial cones and their faces
(Tau Ceti `PointedCone.faceOrderIsoSet`), faces of finitely generated cones as zero sets of
nonnegative functionals (Tau Ceti `PointedCone.IsFaceOf.exists_nonneg_linear_inf_ker`), the rays
of a toric cone and their primitive generators, which span it (Tau Ceti
`TauCeti.Toric.primitiveGenerator`, `TauCeti.Toric.IsToricCone.hull_primitiveGenerator`), and the
lattice points of a cone (Tau Ceti `PointedCone.latticePoints`) are available. Prove the remaining
facts the roadmap uses:
- the standard lattice `(Int.castAddHom ℝ).compLeft ι` of `ι → ℝ` is an integral lattice
  (`TauCeti.Toric.isIntegralLattice_of_basis` with the standard bases);
- a cone `{x : ℓ_k(x) ≥ 0 for all k}` cut out by finitely many functionals with integer
  coefficients, in particular `{x : x ≥ 0, A x = 0}` for an integer matrix `A`, is lattice-rational
  for the standard lattice
  (`TauCeti.Toric.IsIntegralLattice.isLatticeRational_iff_exists_dual_image`), and toric when it is
  salient;
- a face of a finite-dimensional cone with the same dimension is the cone itself;
- the boundary `∂C` of a finitely generated cone, defined as the union of its facets (faces of
  dimension `dim C − 1` when `dim C ≥ 1`; the zero cone has none, so `∂0 = ∅`), is the union of its
  proper faces, a point of `C` lies in `∂C` iff some proper face contains it, and `C ∖ ∂C` is the
  relative interior `intrinsicInterior ℝ C`;
- a toric cone has finitely many rays, and is simplicial iff its primitive generators are linearly
  independent; its faces are then the cones spanned by subsets of them.

*Source:* EC1 §4.5, pp. 549–550; Beck–Robins §3.2, pp. 62–64; Barvinok Ch. 4, pp. 27–39.

*Needs:* Tau Ceti `TauCeti.Toric.isIntegralLattice_of_basis`,
`TauCeti.Toric.IsIntegralLattice.isLatticeRational_iff_exists_dual_image`,
`TauCeti.Toric.primitiveGenerator`, `TauCeti.Toric.IsToricCone.hull_primitiveGenerator`,
`PointedCone.faceOrderIsoSet`, `PointedCone.IsFaceOf.exists_nonneg_linear_inf_ker`,
`PointedCone.latticePoints`; Mathlib `PointedCone.IsFaceOf`, `PointedCone.IsSimplicial`,
`ConvexCone.Salient`, `intrinsicInterior`.

*Suggested form:* `isIntegralLattice_intCast` in `Suggested.lean`.

**Checks.**

- The quadrant `ℝ²_(≥0)` has four faces and two rays; its boundary is the union of the two axes
  and contains the zero cone.
- The cone over the unit square, spanned by `(0,0,1), (1,0,1), (0,1,1), (1,1,1)`, has four rays
  and four facets in dimension three and is not simplicial.
- Non-example: Mathlib's `ConvexCone.Pointed` holds for the half-plane `{x₂ ≥ 0}`, which is not
  salient.

### 1.2 Triangulations

For a lattice `i` with `TauCeti.Toric.IsIntegralLattice i`, a fan `Φ : TauCeti.Toric.Fan i` is a
triangulation of a cone `C` (`Fan.IsTriangulation Φ C`) if every cone of `Φ` is simplicial and
`Φ.support = C`. Prove, for a triangulation `Φ` of a toric cone `C`:
- every point of `C` lies in a unique cone of `Φ` minimal for inclusion (its carrier), which is
  the cone in whose relative interior the point lies; the relative interiors of the cones of `Φ`
  partition `C`;
- `σ ≤ τ` for cones of `Φ` implies `σ.IsFaceOf τ` (Tau Ceti `TauCeti.Toric.Fan.isFaceOf_of_le`);
- every cone of `Φ` maximal for inclusion has dimension `dim C` (purity);
- every ray of `C` is a cone of `Φ`.

**EC1 Lemma 4.5.1.** Every toric cone `C` has a triangulation whose rays (cones of dimension `1`)
are exactly the rays of `C` (`exists_isTriangulation`). Derive it from ConeComplexesAndSubdivisions
§8.1, the simplicial subdivision with the same rays of a finite cone complex by star subdivisions
at the primitive generators of all rays, applied to the complex of the fan of faces
`TauCeti.Toric.Fan.ofCone C` (ConeComplexesAndSubdivisions §1.4), and read the result as a fan
`Φ` with `TauCeti.Toric.Fan.IsSubdivision Φ (Fan.ofCone C)` (ConeComplexesAndSubdivisions §2.1);
its support is `C` by `TauCeti.Toric.Fan.support_ofCone`.

*Source:* EC1 §4.5, pp. 550–551, Lemma 4.5.1; Beck–Robins Thm 3.1, p. 60 (for polytopes, no
new vertices); Barvinok Ch. 16, pp. 137–148 <!-- UNVERIFIED: Barvinok's treatment of
triangulations without new rays inside Ch. 16 -->.

*Needs:* §1.1; ConeComplexesAndSubdivisions §§1.4, 2.1, 8.1; Tau Ceti `TauCeti.Toric.Fan`,
`TauCeti.Toric.Fan.support`, `TauCeti.Toric.Fan.support_ofCone`, `TauCeti.Toric.Fan.ofCone`,
`TauCeti.Toric.Fan.isFaceOf_of_le`, `TauCeti.Toric.Fan.inf_mem`, `TauCeti.Toric.Fan.IsSubdivision`.

*Suggested form:* `Fan.IsTriangulation` and `exists_isTriangulation` in `Suggested.lean`.

**Checks.**

- The cone over the unit square has exactly two triangulations without new rays, one for each
  diagonal; each has `1 + 4 + 5 + 2 = 12` cones.
- Non-example: the four maximal cones of the two triangulations together, with their faces, do
  not form a fan: a maximal cone of one meets a maximal cone of the other in a three-dimensional
  cone that is a face of neither.

### 1.3 The face poset of a triangulation

For a triangulation `Φ` of a toric cone `C` of dimension `d`, let `Γ̂ = WithTop Φ.cones`, ordered
by inclusion with a top `1̂` adjoined; it is finite, hence locally finite. A cone `σ` of `Φ` is a
boundary cone if `σ ⊆ ∂C`, and an interior cone otherwise. Prove (EC1 Lemma 4.5.2):
- (a) `Γ̂` is graded of rank `d + 1`: the grade `dim σ` on `Φ` and `d + 1` at `1̂` is a
  `GradeMinOrder ℕ Γ̂` instance whose only maximal element `1̂` has grade `d + 1`; every maximal
  chain has `d + 2` elements;
- (b) `μ(σ, τ) = (−1)^(dim τ − dim σ)` for `σ ≤ τ` in `Φ`, the interval `[σ, τ]` being boolean;
- the Euler relations: `∑_(τ ∈ Φ, σ ≤ τ) (−1)^(dim τ)` is `(−1)^d` for an interior cone `σ` and
  `0` for a boundary cone;
- (c) `μ(σ, 1̂) = (−1)^(d − dim σ + 1)` for an interior cone `σ`;
- (d) `μ(σ, 1̂) = 0` for a boundary cone `σ`.

Route for the Euler relations: fix a vector `q` in the relative interior of `C` off the spans of
all cones of dimension `< d`; for each cone `π ⊇ σ` exactly one maximal cone `τ ⊇ π` meets the
direction `q` modulo the span of `π` when `q ∈ C + span π`, and none otherwise; summing over `π`
with signs gives the relation, and `C + span σ = span C` exactly for interior `σ`.

*Source:* EC1 Lemma 4.5.2, p. 551; Beck–Robins Thm 5.2 (the Euler relation for polytopes), p. 102.

*Needs:* §1.2; GradedPosetsAndGeometricLattices §1.1; MobiusFunctionsOfLattices §§1.1–1.2; Tau Ceti
`OrderIso.mu_map`; Mathlib `IncidenceAlgebra.mu`, `WithTop`, `GradeMinOrder`.

*Suggested form:* `mu_coe_coe`, `mu_coe_top_of_interior`, `mu_coe_top_of_boundary` in
`Suggested.lean`.

**Checks.**

- The quadrant with its four faces: `μ(C, 1̂) = −1 = (−1)^(2 − 2 + 1)`, and the two rays and the
  zero cone are boundary cones with `μ = 0`.
- The square cone with a diagonal (`d = 3`): the diagonal is an interior cone,
  `∑_(τ ⊇ diag) (−1)^(dim τ) = 1 − 2 = −1 = (−1)³` and `μ(diag, 1̂) = 1`; the zero cone is a
  boundary cone, `1 − 4 + 5 − 2 = 0` and `μ(0, 1̂) = 0`.
- Non-example for the grading class: already for the quadrant there is no `GradeBoundedOrder ℕ Γ̂`,
  since `1̂` is maximal and `ℕ` has no maximal element.

### Dependencies

Tau Ceti's cones, rays, primitive generators and fans; ConeComplexesAndSubdivisions §§1.4, 2.1,
8.1; GradedPosetsAndGeometricLattices §1.1; MobiusFunctionsOfLattices §§1.1–1.2.

## Layer 2: linear homogeneous Diophantine systems

### 2.1 The solution monoid and the solution cone

Let `Φ : Matrix κ ι ℤ` with finite `κ`, `ι`. Define the monoid `E_Φ = {α : ι → ℕ | Φ α = 0}` as
an `AddSubmonoid (ι → ℕ)` (`solutionMonoid`), the positive solutions
`Ē_Φ = {α ∈ E_Φ | αᵢ > 0 for all i}` (`positiveSolutions`), and the solution cone
`C_Φ = {x : ι → ℝ | x ≥ 0, Φ x = 0}` (`solutionCone`); `E_Φ` is *positive* if `Ē_Φ ≠ ∅`. Prove:
- `C_Φ` is a toric cone for the standard lattice (§1.1; salient because `x ≥ 0` and `−x ≥ 0` force
  `x = 0`), and `α ∈ E_Φ` iff the image of `α` lies in `C_Φ`;
- `E_Φ` is saturated (`AddSubmonoid.NSMulSaturated`) and finitely generated;
- if `E_Φ` is not positive, some coordinate vanishes on all of `E_Φ`;
- if `E_Φ` is positive, `dim C_Φ = #ι − rank Φ` (rank over `ℚ`), and `∂C_Φ` is the set of points
  of `C_Φ` with a zero coordinate;
- the faces of `C_Φ` correspond to supports: `F ↦ ⋃_(x ∈ F) supp x` is an order isomorphism from
  the faces of `C_Φ` onto `{supp α | α ∈ E_Φ}` ordered by inclusion;
- **slack variables:** for `Ψ : Matrix λ ι ℤ`, the map `(α, γ) ↦ α` is a monoid isomorphism from
  the solution monoid of the block matrix `[[Φ, 0], [Ψ, −1]]` (columns `ι ⊕ λ`,
  `Matrix.fromBlocks`) onto `{α : ι → ℕ | Φ α = 0, Ψ α ≥ 0}`; it maps the solutions with all
  coordinates positive onto those `α` with all coordinates positive and `Ψ α > 0`
  coordinatewise, and it preserves completely fundamental elements (§3.2) and every level
  `α ↦ ∑ aᵢαᵢ` that does not involve the slack coordinates.
Write `E(x)`, `Ē(x)` for `genFun R E_Φ` and `genFun R Ē_Φ`.

*Source:* EC1 §4.5, pp. 548–551; Beck–Robins §§3.2–3.3, pp. 62–67 (rational cones and their integer points);
Barvinok Ch. 4, pp. 27–39 <!-- UNVERIFIED: statement-level locator in Barvinok Ch. 4 -->.

*Needs:* §1.1; Mathlib `Matrix.mulVec`, `Matrix.rank`, `Matrix.fromBlocks`,
`AddSubmonoid.NSMulSaturated`, `Finsupp.equivFunOnFinite`, `MvPowerSeries`.

*Suggested form:* `solutionMonoid`, `positiveSolutions`, `solutionCone`,
`isToricCone_solutionCone`, `genFun`, `finrank_span_solutionCone` in `Suggested.lean`.

**Checks.**

- `Φ = (1, −1)`: `E = {(a, a)}`, positive, `dim C = 1 = 2 − 1`, `E(x) = 1/(1 − x₁x₂)`.
- `Φ = (1, 1)`: `E = {0}`, not positive, and both coordinates vanish on `E`.
- The empty system on `ι = Fin m`: `C` is the orthant, `E = ℕ^m`, `Ē = (ℕ_(>0))^m`.
- Slack variables: the inequality `t − 2a ≥ 0` on `(a, t)` becomes `t − 2a − s = 0` on
  `(a, t, s)`; the solutions with `a, t, s ≥ 1` correspond to the `(a, t)` with `a ≥ 1` and
  `2a < t`, and the completely fundamental elements `(0, 1, 1)`, `(1, 2, 0)` to `(0, 1)`, `(1, 2)`.

### 2.2 The lattice-point decomposition

For a triangulation `Φ'` of `C_Φ` and a cone `σ` of `Φ'`, let `E_σ` be the vectors of `E_Φ` whose
image lies in `σ` (a submonoid), and `Ē_σ` those lying in no cone of `Φ'` strictly contained in
`σ`. Prove:
- `E_Φ` is the disjoint union of the `Ē_σ`, `σ ∈ Φ'`, and `E_σ` is the disjoint union of the `Ē_τ`
  for `τ ≤ σ` (§1.2);
- if `E_Φ` is positive, `Ē_Φ` is the disjoint union of the `Ē_σ` over the interior cones `σ`;
- the generating function of a finite disjoint union is the sum of the generating functions;
- **EC1 Lemma 4.5.4**, over every commutative ring: (4.17) `E(x) = −∑_(σ ∈ Φ') μ(σ, 1̂) E_σ(x)`,
  and, for `E_Φ` positive, (4.18) `Ē(x) = ∑_(σ interior) Ē_σ(x)`.

*Source:* EC1 Lemma 4.5.4, pp. 551–552; Beck–Robins §4.2, proof of Thm 4.3, p. 92 (the same
patching of simplicial cones).

*Needs:* §§1.2–1.3, 2.1; Mathlib `IncidenceAlgebra.sum_Icc_mu_left`.

*Suggested form:* `genFun_solutionMonoid_eq_sum_mu` in `Suggested.lean`.

**Checks.**

- The empty system on `Fin 2` with the four faces of the quadrant: `μ(C, 1̂) = −1` and the other
  three cones are boundary cones, so (4.17) reads `E = E_C` and (4.18) reads `Ē = Ē_C`.
- `Φ = (1, 1, −1, −1)` (`a + b = c + d`): `C_Φ` is the non-simplicial cone with the four rays
  through `e_a + e_c, e_a + e_d, e_b + e_c, e_b + e_d`; a triangulation has two maximal cones, and
  (4.17) subtracts the generating function of the lattice points of their common two-dimensional
  face.

### Dependencies

Layer 1; Mathlib's matrices and power series.

## Layer 3: simplicial monoids and the denominator theorem

### 3.1 Simplicial monoids and half-open parallelepipeds

For a finite family `α : κ → (ι → ℕ)` define the simplicial monoid
`M(α) = {γ | n γ = ∑ c_k α_k for some n ≥ 1, c : κ → ℕ}`, its interior `M̄(α)` (all `c_k ≥ 1`),
and the half-open parallelepipeds `D(α) = {γ | γ = ∑ b_k α_k, 0 ≤ b_k < 1}` and
`D̄(α) = {γ | γ = ∑ b_k α_k, 0 < b_k ≤ 1}` (coefficients in `ℚ`, `γ` with natural coordinates).
The family is a family of quasigenerators of `F ⊆ (ι → ℕ)` if the `α_k` are linearly independent
over `ℚ` and `F = M(α)`. Prove:
- `D(α)` and `D̄(α)` are finite, for every finite family;
- quasigenerators of `F` are unique up to reindexing and positive rational rescaling, and `M̄(α)`
  depends only on `F`;
- **EC1 Lemma 4.5.6:** for a triangulation of `C_Φ` and a cone `σ` of it, `E_σ` is a simplicial
  monoid; any family of nonzero lattice points, one on each ray of `σ`, is a family of
  quasigenerators (for instance the primitive generators); and the interior is `Ē_σ`;
- **EC1 Lemma 4.5.7 (tiling):** for quasigenerators, `(β, a) ↦ β + ∑ a_k α_k` is a bijection
  `D(α) × (κ → ℕ) ≃ M(α)` and `D̄(α) × (κ → ℕ) ≃ M̄(α)`;
- **EC1 Cor 4.5.8**, over every commutative ring, denominators cleared: (4.24)
  `M(α)(x) · ∏_k (1 − x^(α_k)) = ∑_(β ∈ D(α)) x^β`, and (4.25) the same for `M̄(α)` and `D̄(α)`;
- **EC1 Lemma 4.5.12**, for every finite family (no independence needed):
  `D̄(α) = {∑_k α_k − β | β ∈ D(α)}`.

This is the fundamental-parallelepiped enumeration of simplicial lattice cones; for a unimodular
family `D(α) = {0}`.

*Source:* EC1 Lemmas 4.5.6, 4.5.7, Cor 4.5.8, Lemma 4.5.12, pp. 553–557; Beck–Robins §3.3,
Thm 3.5, pp. 66–67 (integer-point transform of a simplicial cone through its half-open
parallelepiped); Barvinok Ch. 13, pp. 107–120 <!-- UNVERIFIED: statement-level locator in
Barvinok Ch. 13 -->.

*Needs:* §§2.1–2.2; Mathlib `LinearIndependent`, `MvPowerSeries`.

*Suggested form:* `simplicialMonoid`, `simplicialInterior`, `parallelepiped`,
`parallelepipedBar`, `parallelepiped_finite`, `genFun_simplicialMonoid_mul_prod`,
`parallelepipedBar_eq_image` in `Suggested.lean`.

**Checks.**

- The unit vectors of `ℕ^ι` are quasigenerators of `ℕ^ι`, with `D = {0}` and `D̄ = {𝟙}`.
- `α = ((1, 1))` in `ℕ²`: `D = {0}` and `M(α)(x) = 1/(1 − x₁x₂)`.
- `α = ((2, 0), (0, 1))`: `M(α) = ℕ²` (rescaling is allowed), `D = {(0,0), (1,0)}`,
  `ℕ²(x)(1 − x₁²)(1 − x₂) = 1 + x₁`, and `D̄ = {(2,1), (1,1)} = (2,1) − D`.
- Non-example: `((1, 0), (1, 0))` is linearly dependent, so it is not a family of quasigenerators,
  although its `M` is the monoid `ℕ × 0`.

### 3.2 Completely fundamental elements and the denominator theorem

For an additive monoid `M` and `F ⊆ M`, `β` is completely fundamental in `F` if `β ∈ F`, `β ≠ 0`,
and whenever `nβ = a + a'` with `n ≥ 1` and `a, a' ∈ F`, then `a = iβ` and `a' = (n − i)β` for
some `0 ≤ i ≤ n`; `CF(F)` is their set. Prove:
- **EC1 Prop 4.5.10:** `CF(E_Φ)` is each of: the `β ∈ E_Φ ∖ 0` of minimal support among nonzero
  elements and not of the form `nβ'` with `n > 1` and `β' ∈ E_Φ`; the `β ∈ E_Φ` lying on a ray of
  `C_Φ` and not of that form; the primitive generators of the rays of `C_Φ`
  (`TauCeti.Toric.primitiveGenerator`, whose coordinates are nonnegative); and `⋃_σ CF(E_σ)` for a
  triangulation of `C_Φ` with the same rays as `C_Φ`. (Item (iii) of the book's statement reads
  "for some `n ≥ 1`"; the correct condition is `n > 1`, as in item (iv).)
- `CF(E_Φ)` is finite and spans `span C_Φ`; for quasigenerators of a simplicial monoid `F`,
  `CF(F)` is a family of quasigenerators of which every other family is a positive integer
  rescaling;
- for `γ : ι → ℕ` nonzero and not of the form `nγ'` with `n > 1`, `1 − x^γ` is irreducible in
  `MvPolynomial ι K`;
- **EC1 Theorem 4.5.11:** with `D(x) = ∏_(β ∈ CF(E_Φ)) (1 − x^β)`, over every commutative ring
  `E(x) · D` and `Ē(x) · D` are polynomials; over a field `K`, if `Q · E(x)` is a polynomial for
  some nonzero `Q ∈ K[x]`, then `D ∣ Q`; and, when `E_Φ` is positive, likewise for `Ē(x)`. In
  particular `E(x)` and `Ē(x)` are rational (`MvPowerSeries.IsRational`).

The leastness for `Ē` needs positivity: for `Φ = (0, 0, 1)` the positive solutions are empty,
`Ē(x) = 0`, and its least denominator is `1` (third Check).

*Source:* EC1 Prop 4.5.10, Theorem 4.5.11, pp. 555–557; Beck–Robins Thm 3.5, p. 66 with the
triangulation of Thm 3.1 (rationality with the ray generators as denominator); Barvinok Ch. 13,
pp. 107–120 <!-- UNVERIFIED: statement-level locator in Barvinok Ch. 13 -->.

*Needs:* §§1.2, 2.1–2.2, 3.1; HadamardProductsAndDFiniteSeries §2.3; Tau Ceti
`TauCeti.Toric.primitiveGenerator`; Mathlib `Irreducible`, `UniqueFactorizationMonoid`.

*Suggested form:* `IsCompletelyFundamental`, `finite_completelyFundamental`,
`exists_genFun_solutionMonoid_mul_prod`, `exists_genFun_positiveSolutions_mul_prod`,
`prod_dvd_of_mul_genFun`, `prod_dvd_of_mul_genFun_positiveSolutions` in `Suggested.lean`.

**Checks.**

- `Φ = (1, −1)`: `CF(E) = {(1, 1)}` and `E(x) = 1/(1 − x₁x₂)`.
- `Φ = (1, 1, −2)` (`a + b = 2c`): `C_Φ` is simplicial with rays through `(2,0,1)` and `(0,2,1)`,
  `CF(E) = {(2,0,1), (0,2,1)}` (not `(1,1,1)`, which is interior), and
  `E(x) = (1 + x₁x₂x₃)/((1 − x₁²x₃)(1 − x₂²x₃))`.
- `Φ = (0, 0, 1)`: `CF(E) = {e₁, e₂}`, `E(x)(1 − x₁)(1 − x₂) = 1`, `Ē = ∅`; `Ē(x) · 1 = 0` is a
  polynomial and `D = (1 − x₁)(1 − x₂)` does not divide `1`, so the leastness for `Ē` fails without
  positivity.
- `Φ = (1, 1, −1, −1)`: `CF(E)` is the four vectors `e_a + e_c, e_a + e_d, e_b + e_c, e_b + e_d`,
  and `E(x) = (1 − x₁x₂x₃x₄)/∏_(β ∈ CF)(1 − x^β)`: the least denominator has four factors
  although `dim C_Φ = 3`.
- Non-example: without `β ≠ 0`, `0` would be completely fundamental and `D` would contain the
  factor `1 − x⁰ = 0`.

### Dependencies

Layers 1–2; HadamardProductsAndDFiniteSeries §2.3; Tau Ceti primitive generators.

## Layer 4: reciprocity, then specialization

### 4.1 Stanley's reciprocity theorem

Over a field `K`, with the values and the involution `invVars` of SymbolicMethodAndCombinatorialClasses
§2.4:
- **EC1 Lemma 4.5.13:** for quasigenerators `α : κ → (ι → ℕ)`,
  `M̄(α)(x) = (−1)^#κ · M(α)(1/x)` as rational functions; from (4.24), (4.25), Lemma 4.5.12 and the
  identity `(1 − x^β)(1/x) = −x^(−β)(1 − x^β)` of SymbolicMethodAndCombinatorialClasses §2.4;
- **EC1 Theorem 4.5.14:** if `E_Φ` is positive and `d = dim C_Φ`, then `Ē(x) = (−1)^d E(1/x)`, that
  is, the value of `Ē` is `(−1)^d` times `invVars` of the value of `E`; route: (4.17), (4.18),
  Lemma 4.5.13 on each `E_σ`, and Lemma 4.5.2 (c)–(d);
- **EC1 Cor 4.5.16:** for `E_Φ` positive and `γ : ι → ℤ`, `E(1/x) = (−1)^d x^γ E(x)` iff
  `Ē_Φ = γ + E_Φ` as subsets of `ι → ℤ`.

*Source:* EC1 Lemma 4.5.13, Theorem 4.5.14, Cor 4.5.16, pp. 557–558; Beck–Robins Thm 4.2,
pp. 90–91 (simplicial cones) and Thm 4.3, p. 92 (rational cones); Stanley, *Combinatorial reciprocity
theorems* (1974).

*Needs:* §§1.3, 2.2, 3.1–3.2; SymbolicMethodAndCombinatorialClasses §2.4.

*Suggested form:* `frac_simplicialInterior`, `frac_positiveSolutions`,
`invVars_frac_eq_iff` in `Suggested.lean`.

**Checks.**

- `Φ = (1, −1)`: `Ē = (1,1) + E`, and `Ē(x) = x₁x₂/(1 − x₁x₂) = −E(1/x)`.
- `Φ = (1, 1, −2)`: `Ē = (1,1,1) + E` and `E(1/x) = x₁x₂x₃ E(x)` (`d = 2`).
- `Φ = (1, 1, −1, −1)`: `Ē = 𝟙 + E` (`d = 3`), so `E(1/x) = −x₁x₂x₃x₄ E(x)`.
- The empty system on `Fin m`: `Ē = 𝟙 + ℕ^m` and `(∏ xᵢ)/∏(1 − xᵢ) = (−1)^m ∏ 1/(1 − xᵢ⁻¹)`.

### 4.2 Specialization along a positive grading

For `a : ι → ℤ` let the level of `α` be `L(α) = ∑ aᵢαᵢ`. The grading is *positive* on `E_Φ` if
`L(α) > 0` for every nonzero `α ∈ E_Φ`. Let `g(r)` and `ḡ(r)` count the elements of `E_Φ` and
`Ē_Φ` of level `r`, and `G(λ) = ∑ g(r)λʳ`, `Ḡ(λ) = ∑ ḡ(r)λʳ`. Let
`sp_a : MvPolynomial ι K →ₐ[K] RatFunc K` send `xᵢ` to `λ^(aᵢ)` (an integer power). Prove:
- **finite coefficients:** every level set `{α ∈ E_Φ | L(α) = r}`, `r ∈ ℕ`, is finite and some
  `r > 0` has a nonempty one (the hypothesis of EC1 Lemma 4.5.17) iff the grading is positive on
  `E_Φ` and `E_Φ ≠ 0`; under positivity every level set is finite. Finiteness alone does not give
  positivity: for `Φ = (1, −1)` and `a = (−1, 0)` every level `r ≥ 0` has a finite level set;
- under positivity, `sp_a(D) = ∏_(β ∈ CF(E_Φ)) (1 − λ^(L(β)))`, nonzero, with every `L(β) ≥ 1`;
- over every commutative ring, `G(λ) · ∏_(β ∈ CF)(1 − λ^(L(β))) = P(λ)` for a polynomial `P` of
  degree `< ∑ L(β)` when `E_Φ ≠ 0`; and `Ḡ(λ) · ∏_(β ∈ CF)(1 − λ^(L(β)))` is a polynomial of
  degree `≤ ∑ L(β)`; hence `G` and `Ḡ` are rational, with values `sp_a(N)/sp_a(D)` for any
  presentation `N/D` of `E(x)` with `sp_a(D) ≠ 0`;
- **pole order:** for `E_Φ ≠ 0` and coprime `N, D ∈ ℚ[λ]` with `D(0) ≠ 0` and `G · D = N`,
  `λ = 1` is a root of `D` of multiplicity exactly `dim C_Φ`, and every root of `D` in `ℂ` has
  multiplicity at most `dim C_Φ`. Route: by §2.2 `G = ∑_σ Ḡ_σ` over the cones of a triangulation;
  by (4.25) `Ḡ_σ(λ) = (∑_(β ∈ D̄_σ) λ^(L(β)))/∏_k (1 − λ^(L(α_k)))` with `dim σ` factors, so
  `(1 − λ)^(dim σ) Ḡ_σ(λ)` tends at `λ = 1` to `#D̄_σ / ∏_k L(α_k) > 0`; the terms of maximal
  dimension add without cancellation;
- `sp_a(r)(1/λ) = sp_(−a)(r)` for every polynomial `r`;
- for `E_Φ` positive and `d = dim C_Φ`, `Ḡ(λ) = (−1)^d G(1/λ)` as rational functions (from §4.1),
  and if `Ē_Φ = γ + E_Φ` then `G(1/λ) = (−1)^d λ^(L(γ)) G(λ)`.

*Source:* EC1 Lemma 4.5.17, p. 559, and Theorem 4.6.8 (c)–(d), p. 567, for the pole order;
Beck–Robins Lemma 3.10, p. 70 and Thm 4.4, p. 93 (the specialization `z ↦ (1, …, 1, z)` of the
cone over a polytope).

*Needs:* §§2.2, 3.1–3.2, 4.1; SymbolicMethodAndCombinatorialClasses §2.4; Mathlib
`MvPolynomial.aeval`, `RatFunc.intDegree`, `Polynomial.rootMultiplicity`, `IsCoprime`.

*Suggested form:* `finite_level_iff`, `exists_levelSeries_mul_prod`,
`rootMultiplicity_one_levelSeries` in `Suggested.lean`.

**Checks.**

- `ι = Fin 1`, the empty system, `a = (1)`: `G = 1/(1 − λ)`, `Ḡ = λ/(1 − λ) = −G(1/λ)`. Here
  `Ḡ · (1 − λ) = λ` has degree `1 = ∑ L(β)`: the strict bound of `G` fails for `Ḡ`.
- `Φ = (1, −1)`, `a = (1, 1)`: `g(r) = 1` for even `r` and `0` for odd `r`, `G = 1/(1 − λ²)`,
  `Ḡ = λ²/(1 − λ²) = −G(1/λ)`; `D = 1 − λ²` has the simple root `1`, and `dim C_Φ = 1`.
- `Φ = (1, 1, −2)`, `a = (0, 0, 1)` (level `c`): `G = (1 + λ)/(1 − λ)² = 1, 3, 5, 7, …`; the root
  `1` has multiplicity `2 = dim C_Φ`.
- Non-example: `a = (1, −1)` for `Φ = (1, −1)` has `L(1, 1) = 0`: every element of `E` has level
  `0`, the level set of `0` is infinite, and `sp_a(1 − x₁x₂) = 0`.

### Dependencies

Layers 1–3; SymbolicMethodAndCombinatorialClasses §2.4.

## Layer 5: Ehrhart theory of rational polytopes

### 5.1 Rational polytopes

A set `P ⊆ ι → ℝ` is a rational polytope (`IsRationalPolytope`) if it is the convex hull of a
finite set of rational points, and a lattice polytope (`IsLatticePolytope`) if it is the convex
hull of a finite set of integer points; the empty set is both. Prove:
- the vertices of `convexHull ℝ s` lie in `s` (Mathlib `extremePoints_convexHull_subset`), are
  finite for finite `s`, and `P = convexHull ℝ (Set.extremePoints ℝ P)` for every polytope (Mathlib
  `closure_convexHull_extremePoints` for compact convex sets); so `P` is rational iff it is a
  polytope with rational vertices, and a lattice polytope iff its vertices are integral;
- for `P` rational, `P` is a bounded rational polyhedron `{x | ⟨δ_k, x⟩ ≤ a_k}` with
  `δ_k ∈ ℚ^ι`, `a_k ∈ ℚ`, and conversely: every bounded set cut out by finitely many rational
  inequalities is a rational polytope. Tau Ceti has the theorem over `ℝ`
  (`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`); what is added is rationality. For
  the converse, a vertex is the unique solution of a square subsystem of the tight inequalities,
  so it is rational by Cramer's rule. For the first direction, apply the cone form over `ℚ` to
  the cone generated by the `(p, 1)`, `p` a vertex: the resulting rational inequalities also cut
  out the real cone, since membership in a cone with rational generators of a point over an
  extension field is decided by the same inequalities (Fourier–Motzkin elimination uses only the
  coefficients). In the affine span of a nonempty rational polytope, `P` is cut out by
  one rational inequality for each facet;
- the affine span of a nonempty rational polytope is defined over `ℚ`: its direction `W` has a
  basis of integer vectors, `W ∩ ℤ^ι` is a full lattice in `W`, and the integer points of the span
  form a translate of it when nonempty;
- `den α` for `α : ι → ℚ`, the lcm of the denominators `Rat.den` of the coordinates, is the least
  `q ≥ 1` with `q α ∈ ℤ^ι`; the *denominator* of `P` is the lcm of `den` over its vertices.

*Source:* EC1 §4.6, pp. 566–567; Beck–Robins §3.8, p. 80; Barvinok Ch. 4, pp. 27–39
<!-- UNVERIFIED: statement-level locator in Barvinok Ch. 4 -->.

*Needs:* Tau Ceti `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`,
`PointedCone.fg_iff_dualFG`; Mathlib `convexHull`, `Set.extremePoints`,
`extremePoints_convexHull_subset`, `closure_convexHull_extremePoints`, `affineSpan`,
`intrinsicInterior`, `IsZLattice`, `Rat.den`.

*Suggested form:* `IsRationalPolytope`, `IsLatticePolytope`, `den`, `polytopeDim` in
`Suggested.lean`.

**Checks.**

- `[0, 1/2] ⊆ ℝ` has vertices `0` and `1/2`, with `den = 1, 2`.
- `den (1/2, 1/4) = 4`, the lcm of the denominators, not their product `8`.
- Non-example: `[0, √2] ⊆ ℝ` is a polytope that is not rational, since its vertex `√2` is not.

### 5.2 Integer points of dilates and homogenization

Define `L_P(m)` (`latticeCount P m`) as the number of integer points of `mP` and
`L_(relint P)(m)` (`relintLatticeCount P m`) as that of `m · intrinsicInterior ℝ P`, for `m ∈ ℕ`.
Prove, for a rational polytope `P`:
- both counts are finite; they are invariant under translation of `P` by an integer vector;
  `L_P(0) = L_(relint P)(0) = 1` for `P ≠ ∅`;
- **the cone over `P`:** for `P ≠ ∅` in the nonnegative orthant, the set
  `E_P = {(γ, t) ∈ ℕ^ι × ℕ | γ ∈ tP}` is a submonoid, and for every rational description
  `P = {x | ⟨δ_k, x⟩ ≤ a_k}` it equals `{(γ, t) | ⟨δ_k, γ⟩ ≤ a_k t}` (EC1 Lemma 4.6.6, which needs
  `P ≠ ∅`). By §2.1 (slack variables) `E_P` is isomorphic to a solution monoid, and its span has
  dimension `dim P + 1`;
- **EC1 Lemma 4.6.7** (for `P ≠ ∅`): `CF(E_P) = {((den α)α, den α) | α a vertex of P}`;
- **the integer system of `P`:** for a nonempty rational polytope `P` of dimension `d` there are an
  integer matrix `Φ` with columns indexed by a finite type `ι'` and a coordinate `t₀ ∈ ι'` such
  that `E_Φ` is positive, `dim C_Φ = d + 1`, the grading `α ↦ α_(t₀)` is positive on `E_Φ`, the
  completely fundamental elements of `E_Φ` have levels `den α` for the vertices `α` of `P`,
  `L_P(m) = #{α ∈ E_Φ | α_(t₀) = m}` for every `m ≥ 0`, and
  `L_(relint P)(m) = #{α ∈ Ē_Φ | α_(t₀) = m}` for every `m ≥ 1`. Route: translate `P` by an integer
  vector into `{x | xᵢ ≥ 1}`; describe `P` inside its rational affine span by integer equations and
  by the facet inequalities relative to the span, one for each facet (§5.1); homogenize with the
  variable `t₀`, and give each facet inequality a slack variable. A point of `tP`, `t ≥ 1`, then
  has all coordinates positive except possibly slacks, and the slack of a facet is positive
  exactly off that facet, so the positive solutions at level `t` are the integer points of
  `t · intrinsicInterior ℝ P`.

The integer system uses facet inequalities relative to the affine span and a translation off the
coordinate hyperplanes: for the monoid of an arbitrary description of a polytope that is not
full-dimensional, or that meets a coordinate hyperplane, the positive elements are not the integer
points of the dilated relative interior (second Check). This is the argument the proof of EC1
Theorem 4.6.9 needs.

*Source:* EC1 Lemmas 4.6.6, 4.6.7 and the proof of Theorem 4.6.9, pp. 566–568; Beck–Robins §3.4,
pp. 68–70 (the cone over a polytope) and §4.3, p. 93; Ardila §5.4, proof of Thm 5.4.1 (polytopes of
any dimension).

*Needs:* §§2.1, 3.2, 5.1; Mathlib `intrinsicInterior`, `affineSpan`, `Nat.card`.

*Suggested form:* `latticeCount`, `relintLatticeCount`, `latticeCount_zero` in `Suggested.lean`.

**Checks.**

- Non-example for `P ≠ ∅` in Lemmas 4.6.6 and 4.6.7: for the empty polytope
  `{x ∈ ℝ² | x₁ ≤ −1, −x₁ ≤ 0}` the monoid `{(γ, t) | ⟨δ_k, γ⟩ ≤ a_k t}` is
  `{((0, c), 0) | c ∈ ℕ}`, which is not `{(γ, t) | γ ∈ t∅} = {(0, 0)}`, and it has the
  completely fundamental element `((0, 1), 0)`, while the empty set has no vertex.
- The segment `[0, 1] × {0} ⊆ ℝ²`, described by `x₂ ≤ 0, −x₂ ≤ 0, 0 ≤ x₁ ≤ 1`: in the monoid of
  this description both slacks of `x₂` vanish identically, so its positive part is empty, while
  `L_(relint P)(2) = 1`; the integer system of the last item has `L_(relint P)(m) = m − 1`.
- `P = [0, 1/2]`: `CF(E_P) = {(0, 1), (1, 2)}` by Lemma 4.6.7.
- A point: for `P = {p}` with `p ∈ ℤ^ι`, `L_P(m) = L_(relint P)(m) = 1` for every `m ≥ 0`,
  including `m = 0`.

### 5.3 Ehrhart quasipolynomials and reciprocity

For a nonempty rational polytope `P` of dimension `d` with vertex set `V`, and its Ehrhart series
`Ehr_P(λ) = ∑_(m ≥ 0) L_P(m)λᵐ` (constant term `1`), prove (EC1 Theorem 4.6.8):
- (a) over `ℤ`, `Ehr_P(λ) · ∏_(α ∈ V)(1 − λ^(den α)) = N(λ)` with `deg N < ∑_(α ∈ V) den α`;
- (b) `L_P` agrees with a quasipolynomial of degree exactly `d` whose period divides the
  denominator `lcm_(α ∈ V) den α` of `P`; the agreement holds at every `m ≥ 0`, including `m = 0`;
- (c) for coprime `N, D ∈ ℚ[λ]` with `D(0) ≠ 0` and `Ehr_P · D = N`, `λ = 1` is a root of `D` of
  multiplicity exactly `d + 1`;
- (d) every root of `D` in `ℂ` has multiplicity at most `d + 1`.

Prove **Ehrhart–Macdonald reciprocity** (EC1 Theorem 4.6.9): if `q` is the quasipolynomial of
(b), then `L_P(−m) := q(−m)` satisfies `q(−m) = (−1)^d L_(relint P)(m)` for every `m > 0`.

Route: the integer system of §5.2 with the grading `α ↦ α_(t₀)`, whose level series is `Ehr_P`;
§4.2 gives (a) with the levels `den α` of Lemma 4.6.7, (c) and (d) with `dim C_Φ = d + 1`, and
`Ehr_(relint P)(λ) = (−1)^(d+1) Ehr_P(1/λ)`. The quasipolynomial, its period and its agreement at
`m = 0` come from (a) and the strict degree bound by SymbolicMethodAndCombinatorialClasses §2.9
(products of denominators), its degree from (c), (d) and the multiplicities of
SymbolicMethodAndCombinatorialClasses §2.9, and reciprocity from the identity
`∑_(m ≥ 1) q(−m)λᵐ = −Ehr_P(1/λ)` of SymbolicMethodAndCombinatorialClasses §2.9.

*Source:* EC1 Theorems 4.6.8 and 4.6.9, pp. 567–568; Beck–Robins Thm 3.23, p. 80 and Thm 4.1,
p. 90; Ardila §5.4, Thm 5.4.1 and the note after it; Barvinok Ch. 18, pp. 155–165
<!-- UNVERIFIED: statement-level locator in Barvinok Ch. 18 -->; Ehrhart (1962); Macdonald (1971).

*Needs:* §§4.2, 5.1–5.2; SymbolicMethodAndCombinatorialClasses §§2.8–2.9; Mathlib
`Polynomial.rootMultiplicity`, `IsCoprime`, `Polynomial.map`.

*Suggested form:* `exists_ehrhartSeries_mul_prod`, `exists_quasipolynomial_latticeCount`,
`rootMultiplicity_one_ehrhart`, `relintLatticeCount_eq` in `Suggested.lean`.

**Checks.**

- The unit square: `L_P(m) = (m + 1)²`, `L_(relint P)(m) = (m − 1)² = (−1)² (−m + 1)²`.
- `P = [0, 1/2]`: `L_P(m) = ⌊m/2⌋ + 1 = m/2 + 3/4 + (−1)ᵐ/4`, `Ehr_P = 1/((1 − λ)(1 − λ²))` with
  `∏_V (1 − λ^(den α)) = (1 − λ)(1 − λ²)`, and `L_(relint P)(m) = ⌈m/2⌉ − 1 = −q(−m)`:
  `L_(relint P)(3) = 1`, `q(−3) = −1`.
- The pole at `1` has order `d + 1` even when other poles exist: for `[0, 1/2]`,
  `D = (1 − λ)²(1 + λ)`.
- The rational point `P = {1/2}` (`d = 0`): `L_P = 1, 0, 1, 0, …` agrees with
  `q(m) = (1 + (−1)ᵐ)/2` of period `2 = den(1/2)`, including `q(0) = 1`, and
  `L_(relint P)(m) = q(m) = q(−m)`.

### 5.4 Lattice polytopes and relative volume

For a nonempty lattice polytope `P` of dimension `d`, prove (EC1 Cor 4.6.11, in its correct form):
- (a) there is a polynomial `p ∈ ℚ[m]` of degree exactly `d` with `p(m) = L_P(m)` for all `m ≥ 0`;
- (b) `L_(relint P)(m)` agrees for `m ≥ 1` with a polynomial of degree `d`;
- (c) `L_(relint P)(m) = (−1)^d p(−m)` for `m ≥ 1`, that is `L_P(−m) = (−1)^d L_(relint P)(m)`.
(The book prints `i(P, n) = (−1)^d ī(P, n)`; the first Check shows that form false.)

**Relative volume.** For a nonempty rational polytope `P` with direction `W` of its affine span,
let `μ_W` be the Haar measure on `W` for which the full lattice `W ∩ ℤ^ι` (§5.1) has covolume `1`:
`Module.Basis.addHaar` of the real basis of `W` given by any `ℤ`-basis of `W ∩ ℤ^ι` (Mathlib
`Module.Basis.ofZLatticeBasis`). Prove that it does not depend on the basis (two bases differ by a
matrix of determinant `±1`), and define the relative volume `ν(P) = μ_W(P − p₀)` for any
`p₀ ∈ P`, independent of `p₀`; for full-dimensional `P` it is the Lebesgue measure of `P`.
Prove **EC1 Prop 4.6.13**: the leading coefficient of the Ehrhart polynomial of a nonempty lattice
polytope is `ν(P)` (route: `L_P(m)/mᵈ` counts the points of `P − p₀` in `m⁻¹(W ∩ ℤ^ι)`,
`p₀ ∈ P ∩ ℤ^ι` a vertex, and Mathlib's `ZLattice.covolume.tendsto_card_div_pow''` gives the limit
`ν(P)`); and **EC1 Cor 4.6.14**: `ν(P)` is determined by any `d` of the values `L_P(k)` and
`L_(relint P)(k)`, `k ≥ 1`; in uniqueness form, if two nonempty lattice polytopes of dimension `d`
have equal values on a set of `d` such indices, their relative volumes agree.

*Source:* EC1 Cor 4.6.11, Prop 4.6.13, Cor 4.6.14, pp. 569–570; Beck–Robins Thm 3.8, p. 68,
Cor 3.20, p. 77, and §5.4, pp. 106–108 (relative volume); Ardila §5.4, Thm 5.4.1 and Prop 5.4.2
(normalized volume of a polytope of lower dimension).

*Needs:* §§5.1–5.3; SymbolicMethodAndCombinatorialClasses §2.3; Mathlib
`Module.Basis.ofZLatticeBasis`, `Module.Basis.addHaar`, `ZLattice.covolume`,
`ZLattice.covolume.tendsto_card_div_pow''`, `MeasureTheory.Measure.addHaar_preimage_linearMap`.

*Suggested form:* `exists_ehrhartPolynomial`, `leadingCoeff_ehrhartPolynomial_of_full` in
`Suggested.lean`.

**Checks.**

- Correct form of Cor 4.6.11: for `P = [0, 1]`, `L_P(m) = m + 1` and `L_(relint P)(m) = m − 1`, so
  `L_P(−m) = 1 − m = (−1)¹ L_(relint P)(m)`, while the printed `i(P, n) = (−1)^d ī(P, n)` fails at
  `n = 1` (`2 ≠ 0`).
- The standard triangle `conv{0, e₁, e₂}`: `L_P = C(m + 2, 2)`, leading coefficient `1/2 = ν`.
- Normalization: the segment from `(0, 0)` to `(2, 2)` has `L_P = 2m + 1` and `ν = 2`; the lattice
  of its line is `ℤ(1, 1)`, and the Euclidean length `2√2` is the wrong normalization.
- A lattice point `P = {p}`: the Ehrhart polynomial is `1`, and `ν(P) = 1` (`W = 0`, where the
  Haar measure normalized on the lattice `0` is the unit point mass).

### Dependencies

Layers 2–4; SymbolicMethodAndCombinatorialClasses §§2.3, 2.8–2.9; Tau Ceti's convex polyhedra;
Mathlib's convex geometry and Haar measures.

## Layer 6: magic squares and the Birkhoff polytope

### 6.1 Magic squares

A magic square of size `n` and line sum `r` is a matrix `A : Matrix (Fin n) (Fin n) ℕ` with every
row sum and every column sum `r`. Let `H_n(r)` (`magicCount n r`) count them, `S_n(r)`
(`symmetricMagicCount n r`) count the symmetric ones, and `H̄_n(r)`, `S̄_n(r)` those with all
entries positive; let `E_n` and `E^s_n` be the sets of all magic squares and of the symmetric
ones, over all `r`. Prove:
- the sets counted are finite, and `E_n`, `E^s_n` are submonoids of `Matrix (Fin n) (Fin n) ℕ`
  (`magicSquares`, `symmetricMagicSquares`);
- `H̄_n(r) = H_n(r − n)` and `S̄_n(r) = S_n(r − n)` for `r ≥ n` (subtract the all-ones matrix), and
  both are `0` for `n ≥ 1` and `r < n`;
- a magic square with line sum `r ≥ 1` dominates a permutation matrix entrywise (Birkhoff–von
  Neumann applied to `A/r`: Mathlib `exists_eq_sum_perm_of_mem_doublyStochastic`); hence `E_n` is
  generated by the permutation matrices;
- the magic squares of line sum `r` are the matrices `A ≥ 0` with `A/r` doubly stochastic, for
  `r ≥ 1` (Mathlib `doublyStochastic`).

This section uses no Ehrhart theory.

*Source:* EC1 §4.6, pp. 561–562; Beck–Robins §6.1, Example 6.1, p. 115 (`H_2(r) = r + 1`).

*Needs:* Mathlib `Matrix`, `Equiv.Perm.permMatrix`, `doublyStochastic`,
`exists_eq_sum_perm_of_mem_doublyStochastic`.

*Suggested form:* `magicCount`, `symmetricMagicCount`, `magicSquares`, `symmetricMagicSquares`
in `Suggested.lean`.

**Checks.**

- `H_1(r) = 1`, `H_2(r) = r + 1`, `H_3(1) = 6`, `H_3(2) = 21`; `S_2(r) = r + 1`, `S_3(1) = 4`.
- `H̄_2(2) = H_2(0) = 1` (only the all-ones matrix) and `H̄_2(1) = 0`.
- `n = 0`: the empty matrix is the only one, of every line sum, so `H_0(r) = 1` for every `r`.

### 6.2 The monoid of magic squares

Read `E_n` as the solution monoid (§2.1) of the system "every row and column sum equals the first
row sum" on the coordinates `Fin n × Fin n`, and `E^s_n` likewise on the coordinates `i ≤ j`, with
the level `L(A) = ` the line sum, a positive grading (§4.2) for `n ≥ 1`. Prove, for `n ≥ 1`:
- **EC1 Lemma 4.6.1:** `CF(E_n)` is the set of the `n!` permutation matrices;
- **EC1 Lemma 4.6.3:** `CF(E^s_n) ⊆ {P_σ | σ = σ⁻¹} ∪ {P_σ + P_σᵗ | σ ∈ S_n}`, of levels `1` and
  `2`;
- `dim C_(E_n) = (n − 1)² + 1` and `dim C_(E^s_n) = C(n, 2) + 1`; the all-ones matrix `J` gives
  `Ē_n = J + E_n` and `Ē^s_n = J + E^s_n`, with `L(J) = n`;
- **EC1 Prop 4.6.2:** `H_n` agrees with a polynomial in `r` of degree `(n − 1)²`; the polynomial
  vanishes at `−1, −2, …, −(n − 1)`, and `H_n(−n − r) = (−1)^(n−1) H_n(r)` as polynomials;
- **EC1 Prop 4.6.4:** `S_n(r) = P(r) + (−1)^r Q(r)` for all `r ≥ 0` with `P, Q ∈ ℚ[r]` unique and
  `deg P = C(n, 2)`; the extension `S(t) = P(t) + (−1)^t Q(t)` to `t ∈ ℤ` vanishes at
  `t = −1, …, −(n − 1)` and satisfies `S(−n − t) = (−1)^C(n,2) S(t)`.

Route, through the monoid alone: §4.2 with the denominators `(1 − λ)^(n!)` and
`(1 − λ)^a (1 − λ²)^b` from the two lemmas gives, by SymbolicMethodAndCombinatorialClasses §2.9,
a polynomial and a quasipolynomial of period `2`; the pole order `dim C` of §4.2 gives the degrees
(and `deg P = C(n, 2)`, since the constituents' leading coefficients are those of the pole at
`1`); §4.2's `G(1/λ) = (−1)^(dim C) λⁿ G(λ)` with the reciprocity identity of
SymbolicMethodAndCombinatorialClasses §2.9 gives the symmetry and, comparing the coefficients of
`λ¹, …, λ^(n−1)`, the zeros.

*Source:* EC1 Lemmas 4.6.1, 4.6.3, Props 4.6.2, 4.6.4, pp. 561–565; Beck–Robins Thms 6.2 and 6.3,
p. 117; Stanley, *Linear homogeneous Diophantine equations and magic labelings of graphs* (1973).

*Needs:* §§2.1, 3.2, 4.1–4.2, 6.1; SymbolicMethodAndCombinatorialClasses §§2.8–2.9; Mathlib
`Equiv.Perm.permMatrix`, `exists_eq_sum_perm_of_mem_doublyStochastic`.

*Suggested form:* `completelyFundamental_magicSquares`, `exists_magicCount_polynomial`,
`exists_symmetricMagicCount_eq` in `Suggested.lean`.

**Checks.**

- `H_3(r) = (r + 1)(r + 2)(r² + 3r + 4)/8 = C(r + 2, 2) + 3C(r + 3, 4)`: zeros at `−1, −2`, and
  `H_3(−3 − r) = H_3(r)`.
- `S_2(r) = r + 1`. `S_3(r) = 1, 4, 11, 23, 42, …` for `r = 0, 1, 2, …`, and
  `S_3(r) = (4r³ + 18r² + 28r + 15 + (−1)^r)/16`: `Q = 1/16 ≠ 0`, so `S_3` is not a polynomial;
  `S(−1) = S(−2) = 0` and `S(−3 − t) = −S(t)`.
- `n = 3`: `CF(E^s_3)` consists of the four involution matrices (identity and three
  transpositions) and the matrix `P_c + P_cᵗ` of a `3`-cycle `c` (zero diagonal, ones elsewhere),
  of level `2`.
- Non-example for `n ≥ 1` in Lemma 4.6.1: for `n = 0` the only matrix is empty, `CF(E_0) = ∅`, but
  there is one permutation matrix.

### 6.3 The Birkhoff polytope and its symmetric analogue

Let `Ω_n` be Mathlib's `doublyStochastic ℝ (Fin n)`, read in `Fin n × Fin n → ℝ`, and `Σ_n` its
subset of symmetric matrices. Prove:
- `Ω_n` is a nonempty lattice polytope with vertices the permutation matrices (Mathlib
  `doublyStochastic_eq_convexHull_permMatrix`, `extremePoints_doublyStochastic`); `dim Ω_n =
  (n − 1)²` for `n ≥ 1`; `x ∈ rΩ_n` iff `x ≥ 0` with all line sums `r`; and its relative interior
  is the set of points of `Ω_n` with all entries positive;
- `Σ_n` is a nonempty rational polytope, the convex hull of the points `(P_σ + P_σᵗ)/2`, `σ ∈ S_n`,
  each of denominator dividing `2`; `dim Σ_n = C(n, 2)`; and its relative interior is the set of
  points of `Σ_n` with all entries positive;
- `L_(Ω_n)(r) = H_n(r)` and `L_(Σ_n)(r) = S_n(r)`, and for `r ≥ 1`,
  `L_(relint Ω_n)(r) = H̄_n(r)` and `L_(relint Σ_n)(r) = S̄_n(r)`; so Prop 4.6.2 is also Ehrhart
  reciprocity (§5.4) for `Ω_n`, and Prop 4.6.4's period `2` is the denominator of `Σ_n` (§5.3);
- the leading coefficient of `H_n` is the relative volume `ν(Ω_n)` (§5.4).

*Source:* EC1 §4.6, pp. 561–565 and 571; Beck–Robins §6.2, pp. 115–118 (the Birkhoff–von
Neumann polytope, Thms 6.2–6.3 and Cor 6.4).

*Needs:* §§5.1–5.4, 6.1–6.2; Mathlib `doublyStochastic`, `doublyStochastic_eq_convexHull_permMatrix`,
`extremePoints_doublyStochastic`, `Equiv.Perm.permMatrix`, `intrinsicInterior`.

**Checks.**

- `Ω_1 = {(1)}` has dimension `0`, and `Ω_2` is the segment between the two permutation matrices;
  `ν(Ω_2) = 1 = ` the leading coefficient of `H_2(r) = r + 1`.
- `Σ_3` has the vertex `(P_c + P_cᵗ)/2` for a `3`-cycle `c`, the matrix with `0` on the diagonal
  and `1/2` off it, which is not integral.
- Non-example for `r ≥ 1`: `L_(relint Ω_1)(0) = 1` while `H̄_1(0) = 0`.
- `ν(Ω_3) = 1/8`, the leading coefficient of `H_3`.

### Dependencies

§6.1 uses Mathlib only. §6.2 uses Layers 2–4 and SymbolicMethodAndCombinatorialClasses §§2.8–2.9.
§6.3 uses Layer 5.

## Worked examples

- **The segment `[0, 1/2]` through every layer.** Its cone `E_P = {(γ, t) | 2γ ≤ t}` is
  isomorphic to the solution monoid of `t − 2γ − s = 0` (§§2.1, 5.2), `CF(E_P) = {(0, 1), (1, 2)}`,
  `L_P(m) = ⌊m/2⌋ + 1` with constituents `m/2 + 1` and `(m + 1)/2`, Ehrhart series
  `1/((1 − λ)(1 − λ²))` (§5.3), and `L_(relint P)(m) = −q(−m)` (§5.3).
- **`a + b = c + d`.** The cone over a square (§1.1) with two triangulations (§1.2), the Möbius
  values `1 − 4 + 5 − 2 = 0` at the zero cone (§1.3), four completely fundamental elements and the
  denominator of degree four (§3.2), and the shift `Ē = 𝟙 + E` (§4.1).
- **Magic squares of size three.** `H_3(r) = C(r + 2, 2) + 3C(r + 3, 4)` from the six permutation
  matrices (§6.2), of degree `4 = (3 − 1)²`, with leading coefficient `1/8 = ν(Ω_3)` (§6.3).

## Downstream consumers

- TensorProductCombinatorics §1.5 uses §3.1 for the fundamental-parallelepiped enumeration of
  simplicial lattice cones.
- ExponentialStructuresAndPartitionLattice uses §6.1 (magic squares and `H_n(r)`) for its
  matrices with prescribed line sums.

## Scope and ownership

This roadmap owns: triangulations of toric cones as simplicial Tau Ceti fans without new rays and
the Möbius function of their face posets (Layer 1); the solution monoid and cone of an integer
system, slack variables and the decomposition along a triangulation (Layer 2); simplicial monoids,
half-open parallelepipeds, completely fundamental elements and the denominator theorem (Layer 3);
Stanley's reciprocity theorem and its specialization along positive gradings, with the pole order
(Layer 4); rational and lattice polytopes with their integer-point counts, the theorems of Ehrhart
and Macdonald, relative volume and the leading coefficient (Layer 5); magic squares, their monoid
and the Birkhoff polytope (Layer 6).

Left to named roadmaps: the involution `x ↦ 1/x` in one and several variables, the values of
rational series as rational functions, sequences on `ℤ` annihilated at the shift, Popoviciu's
reciprocity, and quasipolynomials with their generating functions and reciprocity
(SymbolicMethodAndCombinatorialClasses §§2.4–2.9); rational series in several variables
(HadamardProductsAndDFiniteSeries §2.3); the Minkowski–Weyl theorem over `ℝ` (Tau Ceti), of which
§5.1 states the rational form for polytopes only; cones, rays, primitive generators and fans (Tau Ceti's
toric library) and simplicial subdivisions of cone complexes (ConeComplexesAndSubdivisions §8.1),
of which §1.2 uses the case of the fan of faces of one cone. The Hilbert series of an affine
semigroup ring, the count of its elements of degree `n` as lattice points of `nP`, and the degree
of a projective toric variety are GroebnerGeometry §§2.6–2.7, proved there through the semigroup
ring; §5.4 is the Ehrhart theorem for lattice polytopes in `ℝ^ι` with the relative volume
normalized in `W ∩ ℤ^ι`. Unimodular vector-partition functions are TensorProductCombinatorics §1.5,
which consumes §3.1. The minimal Hilbert basis of a pointed cone is IntegerHullsAndChvatalGomoryCuts
§1.4, a different set from the completely fundamental elements of §3.2.

Outside this roadmap: the transfer-matrix method (TransferMatrixMethod); the Ehrhart theory of
non-rational polytopes, mixed volumes, `h*`-vector inequalities, and algorithmic counting in fixed
dimension.

## Exact supplier contracts

### From Mathlib

- **Series and rational functions.** `MvPowerSeries`, `MvPolynomial`, `MvPolynomial.aeval`,
  `FractionRing`, `RatFunc`, `RatFunc.intDegree`, `PowerSeries.mk`.
- **Polynomials.** `Polynomial.rootMultiplicity`, `IsCoprime`, `Polynomial.map`, `Irreducible`,
  `UniqueFactorizationMonoid`.
- **Cones and orders.** `PointedCone`, `PointedCone.IsFaceOf`, `PointedCone.Face`,
  `PointedCone.IsSimplicial`, `PointedCone.hull`, `ConvexCone.Salient`, `IncidenceAlgebra.mu`,
  `IncidenceAlgebra.sum_Icc_mu_left`, `GradeMinOrder`.
- **Matrices and monoids.** `Matrix.mulVec`, `Matrix.rank`, `Matrix.fromBlocks`,
  `AddSubmonoid.NSMulSaturated`, `Finsupp.equivFunOnFinite`, `Equiv.Perm.permMatrix`,
  `doublyStochastic`, `doublyStochastic_eq_convexHull_permMatrix`,
  `extremePoints_doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`.
- **Convex geometry and measure.** `convexHull`, `Set.extremePoints`,
  `extremePoints_convexHull_subset`, `closure_convexHull_extremePoints`, `intrinsicInterior`,
  `affineSpan`, `AffineSubspace.direction`, `IsZLattice`, `ZLattice.covolume`,
  `ZLattice.covolume.tendsto_card_div_pow''`, `Module.Basis.ofZLatticeBasis`,
  `Module.Basis.addHaar`, `MeasureTheory.Measure.addHaar_preimage_linearMap`.

### From Tau Ceti

- **Cones** (`Geometry/Convex/Cone/`): `PointedCone.faceOrderIsoSet`,
  `PointedCone.IsFaceOf.exists_nonneg_linear_inf_ker`, `PointedCone.latticePoints`.
- **Toric cones and fans** (`Geometry/Toric/Algebraic/`): `TauCeti.Toric.IsIntegralLattice`,
  `TauCeti.Toric.isIntegralLattice_of_basis`,
  `TauCeti.Toric.IsIntegralLattice.isLatticeRational_iff_exists_dual_image`,
  `TauCeti.Toric.IsToricCone`, `TauCeti.Toric.ToricRay`, `TauCeti.Toric.primitiveGenerator`,
  `TauCeti.Toric.IsToricCone.hull_primitiveGenerator`, `TauCeti.Toric.Fan`,
  `TauCeti.Toric.Fan.support`, `TauCeti.Toric.Fan.inf_mem`, `TauCeti.Toric.Fan.isFaceOf_of_le`,
  `TauCeti.Toric.Fan.ofCone`, `TauCeti.Toric.Fan.support_ofCone`, `TauCeti.Toric.Fan.IsSubdivision`.
- **Möbius functions** (`Combinatorics/Enumerative/IncidenceAlgebra.lean`): `OrderIso.mu_map`.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 2.3 supplies the polynomial case of rational series: `f` of degree at most `p` iff
`(∑ f(n)xⁿ)(1 − x)^(p+1)` is a polynomial of degree at most `p`. Section 2.4 supplies the
involution `x ↦ 1/x` of `RatFunc K` (`invX`) and of the fraction field of `MvPolynomial σ K`
(`invVars`), with `invVars (1 − x^β) = −x^(−β)(1 − x^β)`, the value of a rational series in one
variable (`Sequences.IsRational.ratFunc`) and in several (`MvPowerSeries.IsRational.frac`), additive
and multiplicative and independent of the presentation, and the identification of the one-variable
case with `σ = Unit`. Section 2.8 supplies `quasipolynomials R N`, `IsQuasipolynomial`, uniqueness
of constituents in characteristic `0` and the degree. Section 2.9 supplies: a series
`(∑ f(n)xⁿ) · ∏_j (1 − x^(N_j)) = P` with `deg P < ∑ N_j` has coefficients agreeing at every
`n ≥ 0` with a quasipolynomial of period `lcm N_j` and degree at most `#J − 1`; over a field where
`X^N − 1` splits, the multiplicity of `γ⁻¹` as a root of a reduced denominator is `deg P_γ + 1`;
and, for a quasipolynomial `q` with `F = ∑_(n ≥ 0) q(n)xⁿ`, `∑_(n ≥ 1) q(−n)xⁿ = −F(1/x)`.

### From TauCetiRoadmap.HadamardProductsAndDFiniteSeries

Section 2.3 supplies `MvPowerSeries.IsRational`, its closure under sums and products, and
polynomials.

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

Section 1.4 supplies the cone complex of a Tau Ceti fan; Section 2.1 identifies the subdivisions of
the complex of a fan `Ψ` with the fans `Φ` with `TauCeti.Toric.Fan.IsSubdivision Φ Ψ`; Section 8.1
supplies, for a finite cone complex, a simplicial subdivision with the same rays.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

Sections 1.1 and 1.2 supply the invariance of the Möbius function under isomorphisms of intervals
and its product formula, hence `μ(A, B) = (−1)^#(B ∖ A)` in a boolean lattice.

### From TauCetiRoadmap.GradedPosetsAndGeometricLattices

Section 1.1 supplies the convention for gradings (`GradeMinOrder ℕ`, graded of rank `n` when every
maximal element has grade `n`) and the length of maximal chains.

## Provenance

The table maps sections to the files of the Axiom formalization of EC (paths under
`EnumerativeCombinatorics/Polyhedral/`) where a proof of the corresponding book statement can be
read. It is a reading aid: Axiom's definitions are not prescriptive, and several differ from this
roadmap's conventions (triangulations as Tau Ceti fans, rationality through
`MvPowerSeries.IsRational`, counts through `Nat.card`, quasipolynomials with constituents indexed
by `ZMod N`).

| Section | Axiom files |
|---|---|
| 1.1–1.3 | `PointedCone.lean`, `SimplicialCone.lean`, `TriangulationPoset.lean` |
| 2.1–2.2 | `SolutionMonoid.lean`, `TriangulationDecomposition.lean` |
| 3.1–3.2 | `SimplicialMonoid.lean`, `CompletelyFundamental.lean`, `MinimalSupport.lean`, `DenominatorLowestTerms.lean` |
| 4.1–4.2 | `SolutionReciprocity.lean`, `LevelSpecialization.lean`, `SpecializationDegree.lean` |
| 5.1–5.4 | `RationalPolytope.lean`, `EhrhartSystem.lean`, `EhrhartRationality.lean`, `EhrhartQuasipolynomial.lean`, `EhrhartPoles.lean`, `EhrhartReciprocity.lean`, `LatticeChart.lean`, `RelativeVolume.lean` |
| 6.1–6.3 | `MagicSquare.lean`, `BirkhoffPolytope.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge University Press,
  2012. Chapter 4, §§4.5–4.6: Lemmas 4.5.1–4.5.17, Theorems 4.5.11 and 4.5.14, Cor 4.5.16, Lemmas
  4.6.1, 4.6.3, 4.6.6, 4.6.7, Props 4.6.2, 4.6.4, Theorems 4.6.8, 4.6.9, Cor 4.6.11, Prop 4.6.13,
  Cor 4.6.14. Page numbers refer to the author's version of 15 July 2011
  (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with the printed
  edition.
- M. Beck and S. Robins, *Computing the Continuous Discretely: Integer-Point Enumeration in
  Polyhedra*, 2nd ed., Undergraduate Texts in Mathematics, Springer, New York, 2015. §§3.1–3.8
  (Thm 3.1, Thm 3.5, Thm 3.8, Lemma 3.10, Cor 3.20, Thm 3.23), Chapter 4 (Thms 4.1–4.4), Thm 5.2, §5.4,
  Chapter 6 (Thms 6.2, 6.3, Cor 6.4). Page numbers refer to the authors' electronic version
  (https://matthbeck.github.io/ccd.html).
- A. Barvinok, *Integer Points in Polyhedra*, Zurich Lectures in Advanced Mathematics, European
  Mathematical Society, Zürich, 2008. Chapters 4, 13, 16 and 18, with the page ranges of the
  publisher's table of contents.
- F. Ardila, *Algebraic and geometric methods in enumerative combinatorics*, in M. Bóna (ed.),
  *Handbook of Enumerative Combinatorics*, CRC Press, Boca Raton, 2015, pp. 3–172; arXiv:1409.2562.
  §5.4, Theorem 5.4.1 and Proposition 5.4.2 (numbering of the arXiv version; Handbook pp. 102–105
  <!-- UNVERIFIED: Handbook page range, taken from secondary information -->).
- E. Ehrhart, *Sur les polyèdres rationnels homothétiques à n dimensions*, C. R. Acad. Sci. Paris
  254 (1962), 616–618.
- I. G. Macdonald, *Polynomials associated with finite cell-complexes*, J. London Math. Soc. (2) 4
  (1971), 181–192.
- R. P. Stanley, *Linear homogeneous Diophantine equations and magic labelings of graphs*, Duke
  Math. J. 40 (1973), 607–632.
- R. P. Stanley, *Combinatorial reciprocity theorems*, Adv. Math. 14 (1974), 194–253.
- The Axiom formalization of R. P. Stanley's *Enumerative Combinatorics* in Lean 4,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
