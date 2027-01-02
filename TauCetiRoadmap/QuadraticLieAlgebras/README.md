# Roadmap: quadratic Lie algebras and bi-invariant metrics

**Summary.** Which Lie groups carry a metric invariant under both left and right translations? This
is a question of geometry, and it has an algebraic answer: a connected Lie group has a bi-invariant
semi-Riemannian metric exactly when its Lie algebra is *quadratic*, that is, has a nondegenerate
symmetric invariant bilinear form `B`. Positive-definite metrics exist only for products of
abelian and compact semisimple algebras; allowing indefinite signature opens a much larger class,
including solvable and nilpotent groups. Each such group is a semi-Riemannian symmetric space with
explicit connection, curvature and geodesics, so classifying quadratic Lie algebras classifies a
basic family of homogeneous geometries. Among them are the oscillator groups, examples of the
Lorentzian symmetric spaces studied by Cahen and Wallach (1970), and, in the nilpotent case,
Ricci-flat metrics that are not flat. The same forms are the input of Chern–Simons theory (Witten
1989) and of the symplectic structure on moduli spaces of flat connections over surfaces (Atiyah
and Bott 1983; Goldman 1984).

This roadmap builds the geometry and the structure theory that describes which spaces occur. Its
headline theorems are:

- for a real quadratic Lie algebra, the form `B` defines a bi-invariant metric on every connected
  Lie group with that Lie algebra, and on its local group in exponential coordinates it is
  `g_x(u, v) = B(u, (2 (cosh (ad x) - 1) / (ad x)²) v)`;
- the Medina–Revoy theorem: over a field of characteristic zero, a finite-dimensional
  indecomposable quadratic Lie algebra is simple, one-dimensional, or a double extension of a
  quadratic Lie algebra by a simple or a one-dimensional Lie algebra;
- the Lorentzian classification: a real indecomposable quadratic Lie algebra of Lorentzian
  signature is one-dimensional, `sl(2, ℝ)`, or an oscillator algebra;
- a description of the nilpotent case: the nilpotent quadratic Lie algebras with
  `d` generators and nilpotency index `t` are exactly the quotients `n_{d,t} / rad B` of the free
  `t`-step nilpotent Lie algebra by the radical of a symmetric invariant form `B`, possibly
  degenerate, with `rad B ⊆ [n_{d,t}, n_{d,t}]` and `C^t(n_{d,t}) ⊄ rad B`, where `C^t` is the
  `t`-th term of the lower central series, counted from `C^1 = n_{d,t}`.

The roadmap builds on Mathlib's invariant forms (`Mathlib/Algebra/Lie/InvariantForm.lean`); on Tau
Ceti's Levi decomposition, used for double extensions by simple algebras;
NilpotentLieHeightsAndFiltrations supplies free nilpotent Lie algebras; SemiRiemannianFoundations
supplies metrics, connections and geodesics; RepresentationTheory/LieGroups supplies the
exponential map, the Baker–Campbell–Hausdorff germ and Lie's third theorem.

Layer 0 is the basic theory of invariant forms and quadratic Lie algebras. Layer 1 constructs
double extensions. Layer 2 proves the structure theorem and classifies the
Lorentzian case. Layer 3 treats nilpotent algebras through
free nilpotent ones. Layer 4 is the geometry.

## Conventions

- **Invariance.** `B ⁅x, y⁆ z = -B y ⁅x, z⁆`, Mathlib's `LinearMap.BilinForm.lieInvariant`. For
  symmetric `B` this is `B ⁅x, y⁆ z = B x ⁅y, z⁆`.
- **Data, not a class.** A Lie algebra carries many invariant scalar products, so a quadratic
  structure, `InvariantScalarProduct` in `Suggested.lean`, is a structure bundling the form with its
  symmetry, invariance and nondegeneracy, and is passed explicitly. Symmetric invariant forms are
  Tau Ceti's `TauCeti.LieModule.invariantForms K L L`.
- **Radical.** `rad B` is `LieAlgebra.InvariantForm.orthogonal B hB ⊤`, a Lie ideal.
- **Isometry** means a Lie algebra isomorphism preserving the forms.
- **Indecomposable** means nonzero and not isometric to an orthogonal direct sum of two nonzero
  quadratic Lie algebras.
- **Generality.** §0.1 holds over a commutative ring; §0.2 and Layer 1 are over a field.
  Layer 2 is over a field of characteristic zero, not assumed algebraically closed, in finite
  dimension. Layer 4 is over `ℝ` in finite dimension.
- **Lower central series.** Mathlib's `LieModule.lowerCentralSeries K L L k` starts at `k = 0`, so
  `C^t(L)` is `lowerCentralSeries K L L (t - 1)`.
- **Curvature.** `R(X, Y)Z = ∇_X ∇_Y Z - ∇_Y ∇_X Z - ∇_[X,Y] Z`.

## Layer 0: invariant forms and quadratic Lie algebras

### 0.1 Radicals, orthogonals and quotients

Let `B` be a symmetric invariant form over a commutative ring, possibly degenerate. The orthogonal
of an ideal, and so `rad B`, is an ideal by construction (Mathlib
`LieAlgebra.InvariantForm.orthogonal`), and the pullback of `B` along a homomorphism is invariant
(Tau Ceti `LinearMap.BilinForm.lieInvariant.compl₁₂`). Prove that `B` descends to `L ⧸ I` exactly
when `I ≤ rad B`; that the descended form is symmetric, invariant, and nondegenerate exactly when
`I = rad B`; and that the pullback along a surjective homomorphism has radical the preimage of
`rad B`.

*Source:* Medina–Revoy, §1.1, p. 554; Benito–de-la-Concepción–Laliena, Proposition 4.1 (descent).

*Needs:* Mathlib `LinearMap.BilinForm.lieInvariant`, `LieAlgebra.InvariantForm.orthogonal`; Tau Ceti
`LinearMap.BilinForm.lieInvariant.compl₁₂`.

### 0.2 Quadratic Lie algebras

Define quadratic structures and isometries, the orthogonal direct sum, restriction to a
nondegenerate ideal, and base change, whose invariance is Tau Ceti
`LinearMap.BilinForm.lieInvariant.baseChange`. That `center L` is the orthogonal of `[L, L]` is
Tau Ceti `LinearMap.BilinForm.orthogonal_derivedSeries_one_eq_center`. In finite dimension prove:
`dim (center L) + dim [L, L] = dim L`; a nondegenerate ideal `I` gives an isometry of
`L` with `I ⊕ Iᗮ`; hence every finite-dimensional quadratic Lie algebra is an orthogonal direct
sum of indecomposable ones. A symmetric invariant form on `L` is the same datum as a homomorphism of
`L`-modules `L → L*` equal to its transpose, and it is nondegenerate iff that map is injective; for
finite-dimensional `L`, a quadratic structure exists iff there is an isomorphism of `L`-modules
`L ≃ L*` whose associated bilinear form is symmetric.

*Source:* Medina–Revoy, Proposition 1.2 and the remark after it, pp. 554–555 (the dimension
formula), and Corollaire 1.4, p. 555 (the decomposition).

*Needs:* §0.1; Mathlib `LinearMap.BilinForm.orthogonal`; Tau Ceti
`TauCeti.LieModule.invariantForms`, `LinearMap.BilinForm.orthogonal_derivedSeries_one_eq_center`,
`LinearMap.BilinForm.lieInvariant.baseChange`.

**Checks.**
- In characteristic zero the Killing form of a semisimple algebra is a quadratic structure, as is
  every nondegenerate symmetric form on an abelian algebra.
- The two-dimensional non-abelian algebra `⁅x, y⁆ = y` admits none: its centre is zero and its
  derived algebra is one-dimensional. The Heisenberg algebra of dimension three admits none.

## Layer 1: double extensions

### 1.1 The construction

Let `(w, B_w)` be a quadratic Lie algebra, `b` a finite-dimensional Lie algebra with a symmetric
invariant form `γ`, possibly zero, and `π : b →ₗ⁅K⁆ LieDerivation K w w` a homomorphism into
derivations skew-adjoint for `B_w`. Set `φ(x, y)(a) = B_w(π a x, y)`. On `b × w × b*` define

`⁅(a, x, f), (a', x', f')⁆ = (⁅a, a'⁆, ⁅x, x'⁆ + π a x' - π a' x, a · f' - a' · f + φ(x, x'))`,

where `a · f = -f ∘ ad a` is the coadjoint action, and

`B((a, x, f), (a', x', f')) = γ(a, a') + B_w(x, x') + f(a') + f'(a)`.

Prove that this is a quadratic Lie algebra of dimension `dim w + 2 dim b`, that `b*` is an
isotropic ideal with orthogonal `w × b*`, that `w × b* / b*` is isometric to `w`, and that `b` is a
subalgebra. In `Suggested.lean`, `cocycle` is `φ`, `bracket` is this bracket and `bracket_leibniz` is
its Jacobi identity.

*Source:* Medina–Revoy, §0.2, pp. 553–554, and §2.2, pp. 556–557.

*Needs:* §0.2; Mathlib `LieDerivation`, `Module.Dual`.

**Checks.**
- `w = 0`, `γ = 0`: the result is `b ⋉ b*`, the coadjoint semidirect product, with the pairing.
- `b = K e`, `w = K² = ⟨p, q⟩` with the standard form, `π e` the rotation `p ↦ q ↦ -p`: with `c`
  the dual vector of `e`, `⁅e, p⁆ = q`, `⁅e, q⁆ = -p`, `⁅p, q⁆ = c`. This is the *diamond* (or
  oscillator) algebra, solvable, not nilpotent, indecomposable.

### 1.2 Recognition

Let `L` be a finite-dimensional quadratic Lie algebra, `I` an isotropic ideal and `s` a subalgebra
with `L = s ⊕ Iᗮ` as vector spaces. Prove that `I` is central in `Iᗮ`, that `Iᗮ ⧸ I` is quadratic,
that `B` identifies `I` with `s*`, and that `L` is isometric to the double extension of `Iᗮ ⧸ I` by
`s` with `γ = B` restricted to `s`. The action of `s` on `Iᗮ ⧸ I` is the adjoint one.

*Source:* Medina–Revoy, §2.1, pp. 555–556.

*Needs:* §§0.1, 1.1.

### 1.3 One-dimensional extensions

Prove that a finite-dimensional quadratic Lie algebra with a nonzero isotropic central element is
a double extension by the one-dimensional algebra. Deduce that every solvable quadratic Lie algebra
of dimension at least two which is indecomposable is such an extension of a solvable quadratic Lie
algebra of dimension two less.

*Source:* Medina–Revoy, §2.3, p. 557.

*Needs:* §1.2.

## Layer 2: the structure theorem

### 2.1 Minimal ideals

Let `L` be indecomposable, finite-dimensional quadratic, neither simple nor one-dimensional. Prove
that a minimal nonzero ideal `I` is isotropic and abelian, that `Iᗮ` is a maximal ideal, and that
`L ⧸ Iᗮ` is simple or one-dimensional.

*Source:* Medina–Revoy, Proposition 1.3, p. 555.

*Needs:* §0.2.

### 2.2 The Medina–Revoy theorem

Over a field of characteristic zero, prove that a finite-dimensional indecomposable quadratic Lie
algebra is simple, one-dimensional, or isometric to a double extension of a quadratic Lie algebra
by a simple or a one-dimensional Lie algebra. In the simple case the complement `s` of §1.2 is a
simple factor of a Levi subalgebra. Deduce the inductive description: the finite-dimensional
quadratic Lie algebras form the smallest class closed under isometry which contains `0`, the
simple and the one-dimensional quadratic Lie algebras, and is closed under orthogonal direct sums
and double extensions by simple or one-dimensional Lie algebras. The solvable ones are obtained
from `0` and the one-dimensional ones using one-dimensional double extensions and orthogonal sums.

In `Suggested.lean` this is `medina_revoy`, with `IsIndecomposable`.

*Source:* Medina–Revoy, Théorèmes I–III, p. 554, proved in §§2.1 and 2.3;
Figueroa-O'Farrill–Stanciu, Theorem 3.9.

*Needs:* §§1.2, 1.3, 2.1; Tau Ceti `LieAlgebra` Levi decomposition
(`TauCeti/Algebra/Lie/LeviDecomposition/Solvable.lean`, `TauCeti.exists_leviComplement`).

### 2.3 The Lorentzian classification

Here the field is `ℝ` and *Lorentzian* means that the maximal dimension of a negative-definite
subspace is one. For `0 < λ₁ ≤ … ≤ λ_m`, `m ≥ 1`, the *oscillator algebra* `d(λ)` is the double
extension, with `γ = 0`, of Euclidean `ℝ^{2m}` by `ℝ` acting through the skew map which is
rotation at speed `λᵢ` on the `i`-th coordinate plane. Prove that a finite-dimensional
indecomposable Lorentzian quadratic Lie algebra is isometric to exactly one of:

- `ℝ` with a negative form;
- `sl(2, ℝ)` with a positive multiple of the Killing form;
- an oscillator algebra `d(λ)`.

Prove that every `d(λ)` is indecomposable and Lorentzian, that the choice of `γ` does not change
the isometry class, and that `d(λ)` and `d(λ')` are isometric iff `λ'` is a positive multiple of
`λ`. Deduce that every finite-dimensional Lorentzian quadratic Lie algebra is the orthogonal sum of
one algebra in the list and a quadratic Lie algebra with a positive-definite form.

In the simple case, the endomorphisms of `L` commuting with the adjoint action form `ℝ` or `ℂ`. If
they form `ℂ`, then `B(ix, ix) = -B(x, x)` for every invariant form `B`, so `B` has equal positive
and negative indices; this excludes index one, as `dim L > 2`. If they form `ℝ`, then `B = cκ`. Take
a Cartan decomposition `L = k ⊕ p`, with `κ` negative on `k` and positive on `p`. If `c < 0` then
`dim p = 1`, so `[p, p] = 0` and `p` is an ideal, which is impossible. So `c > 0` and `k = ℝT`.
Then `J = ad T` is injective on `p` (its kernel is central) and skew for `κ`, and
`[y, y'] = ω(y, y') T` on `p` with `ω(y, y')` a nonzero multiple of `κ(J y, y')`. The Jacobi
identity gives `J (ω(y₁, y₂) y₃ + ω(y₂, y₃) y₁ + ω(y₃, y₁) y₂) = 0`, which forces `dim p ≤ 2`.
Hence `dim L = 3` and `L ≅ sl(2, ℝ)`.

A minimal ideal in the non-simple case is an isotropic line, so §2.2 gives a double extension by a
one-dimensional algebra of a positive-definite quadratic algebra `w`. Such a `w` is the orthogonal
sum of its centre and a compact semisimple ideal, on which the extending derivation is inner and
can be removed, so indecomposability forces `w` to be abelian.

*Source:* Medina–Revoy, §3.3, p. 558 (the construction of the oscillator algebras and their isometry
classes); Medina, *Groupes de Lie munis de métriques bi-invariantes* (the classification);
Figueroa-O'Farrill–Stanciu, Proposition 5.1 (inner derivations); the simple case
is the argument above.

*Needs:* §§1.1, 1.2, 2.1, 2.2; RepresentationTheory/LieGroups §7.1 (Cartan involution); Tau Ceti
`LinearMap.BilinForm.isCompl_center_derivedSeries_one_of_adjointClosed` and
`LinearMap.BilinForm.isSemisimple_derivedSeries_one_of_adjointClosed`; Mathlib
`LieDerivation.IsKilling.exists_eq_ad`.

**Checks.**
- `d(1)` is the diamond algebra of §1.1.
- The extension of `ℝ²` by the zero map is abelian and decomposable, so the speeds must be nonzero.
- `su(2)` has no Lorentzian invariant form: its invariant forms are multiples of the Killing form,
  which is definite.

## Layer 3: nilpotent quadratic Lie algebras

Throughout, `n_{d,t} = FreeLieAlgebra K (Fin d) ⧸ C^{t+1}`, `FreeNilpotent K d t` in
`Suggested.lean`, is the free `t`-step nilpotent Lie
algebra on `d` generators, `t ≥ 1`, over a field of characteristic zero. The *type* of a nilpotent
Lie algebra `n` is `dim n ⧸ [n, n]`, and its *index* is the least `t` with `C^{t+1}(n) = 0`.

### 3.1 The correspondence

Prove that a nilpotent Lie algebra of type `d` and index `t` is a quotient `n_{d,t} ⧸ I` with
`I ≤ [n_{d,t}, n_{d,t}]` and `C^t(n_{d,t}) ⊄ I`, and conversely. Then prove that quadratic
structures on such a quotient correspond, by pullback, to symmetric invariant forms `B` on
`n_{d,t}` with `rad B = I`. Hence every nilpotent quadratic Lie algebra of type `d` and index `t`
is `n_{d,t} ⧸ rad B` with the descended form, for a symmetric invariant `B` with
`rad B ≤ [n_{d,t}, n_{d,t}]` and `C^t(n_{d,t}) ⊄ rad B`; and every such `B` gives one. In
`Suggested.lean` the two directions are `exists_surjective_freeNilpotent` and
`quadratic_quotient_freeNilpotent`.

*Source:* Benito–de-la-Concepción–Laliena, Proposition 4.1 and Theorem 4.2.

*Needs:* §§0.1–0.2; NilpotentLieHeightsAndFiltrations §5.3.

### 3.2 Isometry classes

For forms `B`, `B'` as in §3.1 prove that the two quotients are isometric iff there is an
automorphism `θ` of `n_{d,t}` with `B'(x, y) = B(θ x, θ y)`. The proof lifts an isomorphism of
quotients to an endomorphism of `n_{d,t}`, which is an automorphism because it is invertible modulo
`[n_{d,t}, n_{d,t}]`.

*Source:* Benito–de-la-Concepción–Laliena, Corollary 4.3.

*Needs:* §3.1.

**Checks.**
- `d = 2`, `t = 2`: every invariant form on the Heisenberg algebra has the centre in its radical,
  so there is no nilpotent quadratic Lie algebra of type 2 and index 2.
- `d = 2`, `t = 3`: with `z = ⁅x, y⁆`, `u = ⁅z, x⁆`, `v = ⁅z, y⁆`, the symmetric invariant forms
  are four-dimensional, with parameters `B(x, x)`, `B(x, y)`, `B(y, y)` and `λ = B(z, z)`, and
  `B(y, u) = λ = -B(x, v)`. The conditions hold iff `λ ≠ 0`, and then `rad B = 0`. Isometry
  classes are parametrized by `Kˣ ⧸ (Kˣ)²`.
- `d = 3`, `t = 2`: `n_{3,2} ≅ V ⊕ Λ²V` with `dim V = 3`, and pairing `V` with `Λ²V` by the
  determinant is a quadratic structure. There is one isometry class.

The Checks for `d = 2` are Benito–de-la-Concepción–Laliena, Corollary 5.3, and that for `d = 3` is
Theorem 5.5(i) with Corollary 5.7(i).

## Layer 4: the geometry

Here `L` is a finite-dimensional real quadratic Lie algebra with form `B`, and `G` is a Lie group
with Lie algebra `L`.

### 4.1 The metric on the group

The left translate of `B` and its smoothness are Tau Ceti `TauCeti.leftInvariantBilinearForm` and
`TauCeti.contMDiff_leftInvariantBilinearForm`, and on a connected group the `Ad`-invariance of `B`
is equivalent to its invariance under `L`, by `TauCeti.Lie.lieInvariant_iff_adjoint_invariant`; none
of these assumes positivity. Prove that the left translate is symmetric and nondegenerate, of the
signature of `B`; that it is right-invariant, hence bi-invariant, iff `B` is `Ad`-invariant; and that
inversion is then an isometry. Conversely the value at `1` of a bi-invariant metric on a connected group is a
quadratic structure on its Lie algebra, and the two constructions are inverse. The first statement
for connected `G` is `exists_biInvariant_metric` in `Suggested.lean`.

*Source:* Ovando, §4; O'Neill, Chapter 11.

*Needs:* §0.2; RepresentationTheory/LieGroups §§0.1, 0.2, 1.1–1.3; Tau Ceti
`TauCeti.Manifold.ContMDiffNondegenerateMetric`, `TauCeti.leftInvariantBilinearForm`,
`TauCeti.contMDiff_leftInvariantBilinearForm` and `TauCeti.Lie.lieInvariant_iff_adjoint_invariant`.

### 4.2 The metric on the local group

For `x : L` let `θ_x = (1 - exp (-ad x)) / ad x`, the entire function of `ad x`, and define on `L`
the field of forms `g_x(u, v) = B(θ_x u, θ_x v)`; these are `leftTrivialization` and, by the first
identity below, `expMetric` in `Suggested.lean`. The series `θ_x`, its summability and its identities
with `exp` are Tau Ceti `oneSubExpNegDivSelf` at `ad x`. The first identity is
`form_leftTrivialization`, and the pullback along `exp` is `expMetric_eq_pullback`. Prove that
`g_x(u, v) = B(u, (2 (cosh (ad x) - 1) / (ad x)²) v)`, that `g_0 = B`, that `g_{-x} = g_x`, and
that `g_x` is nondegenerate iff `ad x` has no eigenvalue in `2πiℤ ∖ {0}`. On this open set `g` is a
smooth metric, and it is the pullback by `exp : L → G` of the metric of §4.1. Deduce that on a
neighbourhood of `0` the left and right translations of the Baker–Campbell–Hausdorff local group
are local isometries of `g`. For nilpotent `L`, `g` is a polynomial metric on all of `L`,
bi-invariant for the Baker–Campbell–Hausdorff group law.

*Source:* S. Helgason, Chapter II, Theorem 1.7, for `θ_x` as the differential of `exp`; the formula
for `g_x` follows from it, since `θ_x` has adjoint `θ_{-x}` for `B`.

*Needs:* §4.1; RepresentationTheory/LieGroups §§1.4, 3.3, 4.2, 5.3; Tau Ceti
`TauCeti.lieLocalBCH`, `mulInvariantExp` and `oneSubExpNegDivSelf`.

**Checks.**
- Abelian `L`: `g` is the constant metric `B`.
- `g_x(u, v) = B(u, v) + B(u, (ad x)² v) / 12 + O(‖x‖⁴)`.
- `L = su(2)` with `B` minus the Killing form: `g` degenerates on the spheres where the eigenvalues
  of `ad x` are `±2πik`.

### 4.3 Connection, curvature and geodesics

For left-invariant fields prove `∇_X Y = ⁅X, Y⁆ / 2` and `R(X, Y)Z = -⁅⁅X, Y⁆, Z⁆ / 4`; that
`Ric = -κ / 4` with `κ` the Killing form; that the geodesics through `1` are the one-parameter
subgroups, so the metric is geodesically complete; and that it is flat iff `⁅⁅L, L⁆, L⁆ = 0`.

*Source:* Ovando, §4; O'Neill, Chapter 11.

*Needs:* §4.1; SemiRiemannianFoundations §§2.4, 2.5, 3.2; RepresentationTheory/LieGroups §0.3.

**Checks.**
- The diamond algebra of §1.1 with `γ = 0` gives a Lorentzian metric, of signature `(3, 1)`.
- `n_{2,3}` gives a metric which is not flat.

### 4.4 Symmetric spaces and Ricci-flat examples

Prove that a connected Lie group with a bi-invariant metric is a semi-Riemannian symmetric space:
`y ↦ x y⁻¹ x` is an isometry fixing `x` with differential `-1` there, and `∇R = 0`. For nilpotent
`L` prove `Ric = 0`; hence the metric is Ricci-flat, and it is flat only when `L` has nilpotency
index at most two. For a discrete subgroup `Γ` of `G`, the metric descends to `Γ \ G`, which is
locally symmetric with the same curvature.

*Source:* Ovando, §4; O'Neill, Chapter 11. Ricci-flatness is §4.3 with the Killing form of a
nilpotent algebra, which is zero.

*Needs:* §§4.1, 4.3.

**Checks.**
- The simply connected group of `n_{2,3}` is a five-dimensional Ricci-flat symmetric space which
  is not flat.
- For a compact semisimple algebra with `B = -κ`, `Ric = g / 4`: positive, not zero.

## Scope and ownership

This roadmap owns quadratic structures on Lie algebras, double extensions, the structure theorem,
the free nilpotent description of nilpotent quadratic algebras, and the bi-invariant metric defined
by a quadratic structure. Compact Lie-algebra metrics obtained by averaging belong to
RepresentationTheory/LieGroups Layer 5A, and the geometry of the compact semisimple case, with minus the
Killing form, is its §7.4. The positive-definite case of §§4.1 and 4.3 is RiemannianGeometry §1.3 and
Tau Ceti's (`TauCeti.leftInvariantMetric_inner_mfderiv_mul_right`,
`CovariantDerivative.IsLeviCivitaConnection.apply_mulInvariantVectorField` and `curvatureTensor_one`,
and the Ricci tensor in `TauCeti/Geometry/Manifold/Riemannian/LieGroup/Ricci.lean`), while §§4.1 and
4.3 here treat every signature; invariant forms as levels of
affine algebras belong to AffineLieAlgebras.

## Exact supplier contracts

### From Mathlib

`LinearMap.BilinForm.lieInvariant`, `LieAlgebra.InvariantForm.orthogonal` and
`LieDerivation.IsKilling.exists_eq_ad`.

### From Tau Ceti

`LinearMap.BilinForm.orthogonal_derivedSeries_one_eq_center`,
`LinearMap.BilinForm.lieInvariant.compl₁₂`, `LinearMap.BilinForm.lieInvariant.baseChange`,
`TauCeti.LieModule.invariantForms`,
`LinearMap.BilinForm.isCompl_center_derivedSeries_one_of_adjointClosed`,
`LinearMap.BilinForm.isSemisimple_derivedSeries_one_of_adjointClosed`,
`TauCeti.exists_leviComplement`, `TauCeti.Manifold.ContMDiffNondegenerateMetric`, `TauCeti.lieLocalBCH`,
`TauCeti.leftInvariantBilinearForm`, `TauCeti.contMDiff_leftInvariantBilinearForm`,
`TauCeti.Lie.lieInvariant_iff_adjoint_invariant`, `mulInvariantExp` and `oneSubExpNegDivSelf`; and,
for the positive-definite case, the declarations named under Scope and ownership.

### From NilpotentLieHeightsAndFiltrations

§5.3: the free nilpotent Lie algebra and its universal property.

### From SemiRiemannianFoundations

§§2.4–2.5 and §3.2: the Levi-Civita connection, curvature, Ricci contraction and geodesics of a
metric of arbitrary signature.

### From RepresentationTheory/LieGroups

§§0.1–0.3 and 1.1–1.4: the Lie algebra, the exponential map, one-parameter subgroups, adjoint
representations and the derivative of the exponential. §7.1: the Cartan involution of a real
semisimple Lie algebra. §§3.3, 4.2 and 5.3: the Baker–Campbell–Hausdorff germ, a
Lie group for each finite-dimensional real Lie algebra, and global nilpotent coordinates.

## References

- A. Medina, P. Revoy, *Algèbres de Lie et produit scalaire invariant*, Ann. Sci. École Norm. Sup.
  (4) 18 (1985), 553–561.
- J. M. Figueroa-O'Farrill, S. Stanciu, *On the structure of symmetric self-dual Lie algebras*, J.
  Math. Phys. 37 (1996), 4121–4134.
- M. F. Atiyah, R. Bott, *The Yang-Mills equations over Riemann surfaces*, Philos. Trans. Roy.
  Soc. London Ser. A 308 (1983), 523–615.
- P. Benito, D. de-la-Concepción, J. Laliena, *Free nilpotent and nilpotent quadratic Lie
  algebras*, Linear Algebra Appl. 519 (2017), [arXiv:1604.02923](https://arxiv.org/abs/1604.02923).
- M. Cahen, N. Wallach, *Lorentzian symmetric spaces*, Bull. Amer. Math. Soc. 76 (1970), 585–591.
- G. Favre, L. J. Santharoubane, *Symmetric, invariant, non-degenerate bilinear form on a Lie
  algebra*, J. Algebra 105 (1987), 451–464.
- B. O'Neill, *Semi-Riemannian Geometry*, Academic Press, 1983, Chapter 11.
- W. M. Goldman, *The symplectic nature of fundamental groups of surfaces*, Adv. Math. 54 (1984),
  200–225.
- A. Medina, *Groupes de Lie munis de métriques bi-invariantes*, Tôhoku Math. J. (2) 37 (1985),
  405–421.
- S. Helgason, *Differential Geometry, Lie Groups, and Symmetric Spaces*, Academic Press, 1978.
- G. P. Ovando, *Lie algebras with ad-invariant metrics. A survey*,
  [arXiv:1512.03997](https://arxiv.org/abs/1512.03997).
- J. Milnor, *Curvatures of left invariant metrics on Lie groups*, Adv. Math. 21 (1976), 293–329.
- E. Witten, *Quantum field theory and the Jones polynomial*, Comm. Math. Phys. 121 (1989),
  351–399.
