module

import Mathlib
import TauCeti.FieldTheory.FunctionField.Basic
import TauCeti.FieldTheory.FunctionField.ConstantField
import TauCeti.FieldTheory.FunctionField.Divisor.Principal
import TauCeti.FieldTheory.FunctionField.RiemannRoch.Genus
import TauCeti.FieldTheory.FunctionField.Differential.CanonicalDivisor
import TauCeti.FieldTheory.FunctionField.Differential.Dimension
import TauCeti.FieldTheory.FunctionField.Hyperelliptic.Basic
import TauCeti.FieldTheory.FunctionField.ConstantExtension.RiemannRoch
import TauCeti.FieldTheory.FunctionField.Automorphism.FixedField
import TauCeti.FieldTheory.FunctionField.Different.Hurwitz
import TauCeti.FieldTheory.Galois.FixedField
import TauCeti.Analysis.Complex.RiemannSurface.FunctionField
import TauCeti.Analysis.Complex.RiemannSurface.Degree
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Manifold
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.Basic
import TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup
import TauCeti.GroupTheory.Index.Basic
import TauCeti.AlgebraicGeometry.Fibers
import TauCeti.AlgebraicGeometry.Scheme.BaseAlgebra

/-!
# Canonical models, plane models and gonality: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti APIs, with their supporting simple definitions.
The headlines are gonality and its extension laws; Hilbert polynomials and arithmetic genus;
canonical embedding, Max Noether and Petri (including the cubic exceptions); plane genus;
Clifford equality, Brill–Noether existence and the gonality bound; the Castelnuovo–Severi
corollaries (uniqueness of the bielliptic involution and of the trigonal pencil, gonality four
for a double cover of a pointless conic); quotient and bielliptic criteria with the descent of
the hyperelliptic and bielliptic involutions along an algebraic closure; Frey's criterion; the
analytic gonality of a compact Riemann surface as the gonality of its meromorphic function field;
Abramovich's unconditional bound for congruence modular curves; and the specialization of gonality
along a smooth proper model over a discrete valuation ring.

The following headlines cannot yet be stated on the intended carriers at these pins:
* The hyperelliptic canonical-ring presentation (§3.7) lacks the Veronese subring of a graded
  algebra as a graded algebra, through which Tau Ceti's `Divisor.sectionRing` of a canonical
  divisor is compared with the weighted cover ring; local delta and ordinary-singularity formulas
  (§§4.4–4.6) lack the image-curve local normalization and conductor comparison.
* Thom–Porteous and its Jacobian Chern calculation (§§5.3–5.4) lack the degeneracy-locus
  and Chow/numerical-cycle interfaces on Picard varieties.
* Finiteness of isolated points and the AV-isolation criteria (§§7.3–7.6) lack the symmetric
  powers, degree-d Picard scheme and Abel-image subscheme with their function-field comparison.
* Li–Yau's gonality form (§8.4) lacks a Riemannian metric on a Riemann surface compatible with
  its complex structure, with the variational `λ₁` of that metric; the finite-area form (§8.5)
  and the *SelbergBound* form of Abramovich's bound (§8.6) lack the hyperbolic metric on `Γ\ℍ`
  with its variational `λ₁`. The unconditional form of §8.6 is stated: it is Abramovich's
  Theorem 0.1 itself.
* The closed-immersion criterion and scheme Noether theorem (§9.1) and the smooth-image
  comparison (§9.2) lack the morphism from the regular projective
  model to `ℙⁿ_k` attached to a model datum, with its divisor and genus comparisons. Tau Ceti
  has the regular projective model and its functor, but embeds it only by the complete linear
  system of a pole divisor whose section ring is generated in degree one.
No abstract predicate or weakened scalar statement replaces these headlines.

The carrier is `TauCeti.IsFunctionField k F`, with exact constants stated explicitly where
needed. Geometric extension statements use native field towers and `constantCompositum`.
A `Model` is birational by its generation law. Arithmetic genus and delta are integers.
Layer 8 is stated on Tau Ceti's Riemann surfaces (a `ChartedSpace ℂ` with an analytic atlas),
their meromorphic function field `RiemannSurface.MeromorphicFunction`, the degree of a finite
holomorphic map, and the cusp compactification `Subgroup.CompactifiedQuotient`. Layer 9 is stated
on Tau Ceti's generic and special fibres `genericFiber` and `specialFiber` of a scheme over a
discrete valuation ring.
-/


open TauCeti AlgebraicGeometry
open scoped IntermediateField Manifold ContDiff MatrixGroups

namespace TauCetiRoadmap.CanonicalModelsAndGonality

universe u v

variable {k : Type u} {F : Type v} [Field k] [Field F] [Algebra k F]

/-! ## Layer 1: gonality -/

/-- `README.md`, Layer 1, 1.1. The **gonality** of `F / k`: the least degree `[F : k(x)]` of `F`
over a rational subfield. It is positive for a one-variable function field. Outside that hypothesis,
it can be zero for algebraic extensions or for extensions of transcendence degree two. -/
noncomputable def gonality (k F : Type*) [Field k] [Field F] [Algebra k F] : ℕ :=
  sInf {n : ℕ | ∃ x : F, Transcendental k x ∧ Module.finrank k⟮x⟯ F = n}

/-- `README.md`, Layer 1, 1.2: **the pencil description**. The gonality is the least degree of a
divisor whose Riemann–Roch space has dimension at least two. -/
theorem gonality_eq_sInf_degree (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) :
    gonality k F =
      sInf {n : ℕ | ∃ D : Divisor k F, Divisor.degree D = n ∧ 2 ≤ Divisor.dim D} := by
  sorry

/-- `README.md`, Layer 1, 1.3(a): gonality one means rational. -/
theorem gonality_eq_one_iff (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) :
    gonality k F = 1 ↔ Nonempty (F ≃ₐ[k] RatFunc k) := by
  sorry

/-- `README.md`, Layer 1, 1.3(b): a divisor of degree one bounds the gonality by `g + 1`. -/
theorem gonality_le_genus_add_one (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    {D : Divisor k F} (hD : Divisor.degree D = 1) : gonality k F ≤ genus k F + 1 := by
  sorry

/-- `README.md`, Layer 1, 1.3(c): the canonical pencil bounds the gonality by `2g − 2`. -/
theorem gonality_le_two_mul_genus_sub_two (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : 2 ≤ genus k F) :
    gonality k F ≤ 2 * genus k F - 2 := by
  sorry

/-- `README.md`, Layer 1, 1.4. The **index**: the positive generator of the image of the degree
map on divisors (`sInf` of the positive degrees). -/
noncomputable def index (k F : Type*) [Field k] [Field F] [Algebra k F] : ℕ :=
  sInf {n : ℕ | 0 < n ∧ ∃ D : Divisor k F, Divisor.degree D = n}

/-- `README.md`, Layer 1, 1.4(a): in genus zero the gonality is one when the index is one and two
otherwise (the index of a genus-zero field divides two). -/
theorem gonality_of_genus_eq_zero (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (hg : genus k F = 0) : gonality k F = if index k F = 1 then 1 else 2 := by
  sorry

/-- `README.md`, Layer 1, 1.4(b): in genus one the gonality is `max 2 index`. -/
theorem gonality_of_genus_eq_one (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (hg : genus k F = 1) : gonality k F = max 2 (index k F) := by
  sorry

/-- `README.md`, Layer 1, 1.5(b): over a perfect field, gonality two in genus at least two is
Tau Ceti's hyperelliptic predicate (whose separability clause is automatic there). -/
theorem gonality_eq_two_iff_isHyperellipticFunctionField [PerfectField k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) (hg : 2 ≤ genus k F) :
    gonality k F = 2 ↔ IsHyperellipticFunctionField k F := by
  sorry

/-- `README.md`, Layer 1, 1.10: for a geometrically disconnected curve the `k`-gonality is the
degree of the constant field times the gonality over the constant field. -/
theorem gonality_eq_finrank_mul_gonality_algebraicClosure (hF : IsFunctionField k F) :
    gonality k F =
      Module.finrank k (algebraicClosure k F) * gonality (algebraicClosure k F) F := by
  sorry

section FiniteMaps

variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [IsScalarTower k F F']
  [FiniteDimensional F F']

/-- `README.md`, Layer 1, 1.6: gonality is monotone along finite maps (Poonen, Prop. A.1(vii)),
proved with the norm of divisors and the symmetric functions of the fibre. -/
theorem gonality_le_gonality_of_finiteDimensional (hF : IsFunctionField k F)
    (hF' : IsFunctionField k F') (hex : IsIntegrallyClosedIn k F)
    (hex' : IsIntegrallyClosedIn k F') : gonality k F ≤ gonality k F' := by
  sorry

/-- `README.md`, Layer 1, 1.6: composing with a pencil of the base. -/
theorem gonality_le_finrank_mul_gonality (hF : IsFunctionField k F)
    (hF' : IsFunctionField k F') : gonality k F' ≤ Module.finrank F F' * gonality k F := by
  sorry

end FiniteMaps

/-- `README.md`, Layer 1, 1.8: **the finite-field point-count bound**. Over a field with `q`
elements, the rational places number at most `[F : k(x)] · (q + 1)`. -/
theorem card_degree_eq_one_le [Finite k] (hF : IsFunctionField k F) {x : F}
    (hx : Transcendental k x) :
    Nat.card {P : Place k F // P.degree = 1} ≤ Module.finrank k⟮x⟯ F * (Nat.card k + 1) := by
  sorry

section ConstantExtension

variable {k' : Type*} {F' : Type*} [Field k'] [Field F'] [Algebra k k'] [Algebra k F']
  [Algebra k' F'] [Algebra F F'] [IsScalarTower k k' F'] [IsScalarTower k F F']

/-- `README.md`, Layer 1, 1.7: gonality does not increase under a constant-field extension
(Tau Ceti's compositum setup: `F'` is generated by `F` and `k'`). -/
theorem gonality_le_gonality_of_constantCompositum_eq_top (hF : IsFunctionField k F)
    (hF' : IsFunctionField k' F') (h : constantCompositum F k' F' = ⊤) :
    gonality k' F' ≤ gonality k F := by
  sorry

/-- Gonality is invariant under extension between algebraically closed constant fields,
including transcendental extensions, on the native compositum carrier (README §1.7;
Poonen, Proposition A.1(ii)). -/
theorem gonality_eq_of_isAlgClosed [IsAlgClosed k] [IsAlgClosed k']
    (hF : IsFunctionField k F) (hF' : IsFunctionField k' F')
    (hex : IsIntegrallyClosedIn k F) (hex' : IsIntegrallyClosedIn k' F')
    (h : constantCompositum F k' F' = ⊤) : gonality k' F' = gonality k F := by
  sorry

/-- The number of rational places over a finite field is bounded by geometric gonality
 times one plus the field cardinality (README §1.8); the algebraic closure is supplied as
an algebraic, algebraically closed constant extension. -/
theorem card_degree_eq_one_le_geometric_gonality [Finite k] [IsAlgClosed k']
    [Algebra.IsAlgebraic k k'] (hF : IsFunctionField k F)
    (hF' : IsFunctionField k' F') (hex : IsIntegrallyClosedIn k F)
    (hex' : IsIntegrallyClosedIn k' F') (h : constantCompositum F k' F' = ⊤) :
    Nat.card {P : Place k F // P.degree = 1} ≤ gonality k' F' * (Nat.card k + 1) := by
  sorry

end ConstantExtension

/-! ## Layer 2: linear systems and projective models -/

/-- `README.md`, Layer 2, 2.1. A **projective model** of `F` in `ℙⁿ`: coordinates in `F`, not all
zero, whose ratios generate `F` over `k` (the model is birational). Scaling by `Fˣ` gives the same projective
coordinates; changes in `GL_{n+1}(k)` give projectively equivalent image curves. -/
structure Model (k F : Type*) [Field k] [Field F] [Algebra k F] (n : ℕ) where
  /-- The homogeneous coordinates, as elements of the function field. -/
  coords : Fin (n + 1) → F
  /-- Not all coordinates vanish. -/
  coords_ne_zero : coords ≠ 0
  /-- The ratios of coordinates generate the function field: the model is birational. -/
  generates :
    IntermediateField.adjoin k {y : F | ∃ i j, coords j ≠ 0 ∧ y = coords i / coords j} = ⊤

/-- `README.md`, Layer 2, 2.1 (non-vacuity): the projective line `(x : 1)` is a model of `k(x)`.
The `generates` law is discharged by `RatFunc.adjoin_X`. -/
noncomputable example : Model k (RatFunc k) 1 where
  coords := ![RatFunc.X, 1]
  coords_ne_zero := by
    intro h
    have := congrFun h 1
    simp at this
  generates := by
    refine top_le_iff.mp ?_
    rw [← RatFunc.adjoin_X (K := k)]
    refine IntermediateField.adjoin_le_iff.mpr ?_
    rintro _ rfl
    refine IntermediateField.subset_adjoin k _ ⟨0, 1, by simp, by simp⟩

namespace Model

variable {n : ℕ}

open Classical in
/-- `README.md`, Layer 2, 2.1. The **divisor of a model**: the least divisor `D` with every
coordinate in `L(D)`, that is `⨆_{i, xᵢ ≠ 0} (−div xᵢ)` in the `Finsupp` lattice. -/
noncomputable def divisor (hF : IsFunctionField k F) (x : Model k F n) : Divisor k F :=
  (Finset.univ.filter fun i => x.coords i ≠ 0).sup'
    (by
      obtain ⟨i, hi⟩ := Function.ne_iff.mp x.coords_ne_zero
      exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ i, hi⟩⟩)
    fun i => if h : x.coords i = 0 then 0 else -Divisor.principal hF (Units.mk0 _ h)

/-- `README.md`, Layer 2, 2.1. The **degree** of a model: the degree of its divisor, which is
the degree of the image curve (README §2.7). -/
noncomputable def degree (hF : IsFunctionField k F) (x : Model k F n) : ℤ :=
  Divisor.degree (x.divisor hF)

/-- `README.md`, Layer 2, 2.2. The **homogeneous ideal** of a model: generated by the homogeneous
polynomials vanishing at the coordinates. -/
noncomputable def homogeneousIdeal (x : Model k F n) : Ideal (MvPolynomial (Fin (n + 1)) k) :=
  Ideal.span {G | (∃ d, G.IsHomogeneous d) ∧ MvPolynomial.aeval x.coords G = 0}

/-- `README.md`, Layer 2, 2.2. The **Hilbert function**: the dimension of the space `S_m` of
values at the coordinates of the homogeneous polynomials of degree `m`, a subspace of `L(m·D)`. -/
noncomputable def hilbertFunction (x : Model k F n) (m : ℕ) : ℕ :=
  Module.finrank k (Submodule.map (MvPolynomial.aeval x.coords).toLinearMap
    (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k m))

/-- `README.md`, Layer 2, 2.3: **the Hilbert polynomial**. For large `m` the Hilbert function
is `m · deg + 1 − p_a` for a unique integer `p_a`, the arithmetic genus of the model. -/
theorem exists_arithmeticGenus (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (x : Model k F n) :
    ∃ p : ℤ, ∃ N : ℕ, ∀ m, N ≤ m → (x.hilbertFunction m : ℤ) = m * x.degree hF + 1 - p := by
  sorry

open Classical in
/-- `README.md`, Layer 2, 2.3. The **arithmetic genus** `p_a` of a model: the integer `p` with
`hilbertFunction x m = m · deg x + 1 − p` for all large `m` when such an integer exists, and `0`
otherwise. It is read off without choice: when `hilbertFunction x m − m · deg x` is constant from
some `N` on, take the least such `N` and set `p = 1 − (hilbertFunction x N − N · deg x)`. For a
function field with exact constants such an `N` always exists (`exists_arithmeticGenus`), so the
junk value is never taken there. -/
noncomputable def arithmeticGenus (hF : IsFunctionField k F) (x : Model k F n) : ℤ :=
  if h : ∃ N : ℕ, ∀ m, N ≤ m →
      (x.hilbertFunction m : ℤ) - m * x.degree hF = x.hilbertFunction N - N * x.degree hF then
    1 - ((x.hilbertFunction (Nat.find h) : ℤ) - Nat.find h * x.degree hF)
  else 0

/-- `README.md`, Layer 2, 2.3: the genus is at most the arithmetic genus of every model. -/
theorem genus_le_arithmeticGenus (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (x : Model k F n) : (genus k F : ℤ) ≤ x.arithmeticGenus hF := by
  sorry

/-- `README.md`, Layer 2, 2.3. The **deficiency** `δ = p_a − g` of a model. -/
noncomputable def delta (hF : IsFunctionField k F) (x : Model k F n) : ℤ :=
  x.arithmeticGenus hF - genus k F

end Model

/-- `README.md`, Layer 2, 2.4. A complete linear system is **base-point-free** when removing any
place lowers `ℓ`. -/
def IsBasePointFree (D : Divisor k F) : Prop :=
  ∀ P : Place k F, Divisor.dim (D - WeilDivisor.ofPoint P) < Divisor.dim D

/-- `README.md`, Layer 2, 2.4. A divisor is **very ample** when, over every finite constant
extension `k' / k` (Tau Ceti's compositum setup, `k'` exact in `F'`), every effective divisor `E`
of degree at most two imposes `deg E` independent conditions on the conorm of `D`. Quantifying
only over divisors of `F` itself is not very ampleness: see the README's convention table. -/
def IsVeryAmple (D : Divisor k F) : Prop :=
  ∀ (k' : Type u) (F' : Type v) [Field k'] [Field F'] [Algebra k k'] [Algebra k F']
    [Algebra k' F'] [Algebra F F'] [IsScalarTower k k' F'] [IsScalarTower k F F']
    [FiniteDimensional k k'] [FiniteDimensional F F'],
    constantCompositum F k' F' = ⊤ → IsIntegrallyClosedIn k' F' →
      ∀ E : Divisor k' F', 0 ≤ E → Divisor.degree E ≤ 2 →
        (Divisor.dim (Divisor.conorm k' F' D - E) : ℤ) + Divisor.degree E = Divisor.dim D

/-- `README.md`, Layer 2, 2.5: degree at least `2g` is base-point-free. -/
theorem isBasePointFree_of_two_mul_genus_le (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) {D : Divisor k F}
    (hD : 2 * (genus k F : ℤ) ≤ Divisor.degree D) : IsBasePointFree D := by
  sorry

/-- `README.md`, Layer 2, 2.5: degree at least `2g + 1` is very ample, over a perfect field. -/
theorem isVeryAmple_of_two_mul_genus_add_one_le [PerfectField k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) {D : Divisor k F}
    (hD : 2 * (genus k F : ℤ) + 1 ≤ Divisor.degree D) : IsVeryAmple D := by
  sorry

/-! ## Layer 3: the canonical map and canonical models -/

/-- `README.md`, Layer 3, 3.2: **the canonical system has no base points** in genus at least
one, at places of every degree. -/
theorem isBasePointFree_of_isRiemannRochDivisor (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : 1 ≤ genus k F) {W : Divisor k F}
    (hW : W.IsRiemannRochDivisor (genus k F)) : IsBasePointFree W := by
  sorry

/-- `README.md`, Layer 3, 3.3. The **canonical field**: the subfield generated by the ratios
`a / b` of elements of `L(W)`, `b ≠ 0`, over the canonical divisors `W` (the Riemann–Roch divisors
for the genus). For a function field with exact constants any two canonical divisors differ by a
principal divisor `(h)`, and `L(W + (h)) = h⁻¹ L(W)` has the same ratios, so one `W` gives the
whole set. -/
noncomputable def canonicalField (k F : Type*) [Field k] [Field F] [Algebra k F] :
    IntermediateField k F :=
  IntermediateField.adjoin k {y : F | ∃ W : Divisor k F, W.IsRiemannRochDivisor (genus k F) ∧
    ∃ a ∈ riemannRochSpace W, ∃ b ∈ riemannRochSpace W, b ≠ 0 ∧ y = a / b}

/-- `README.md`, Layer 3, 3.4: **Noether's theorem**, over an algebraically closed field (the
geometric statement; the general form is the README's). For `g ≥ 2` the canonical divisor is
very ample iff `F` is not hyperelliptic iff the gonality is at least three iff the canonical
map is birational. -/
theorem noether [IsAlgClosed k] (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (hg : 2 ≤ genus k F) {W : Divisor k F} (hW : W.IsRiemannRochDivisor (genus k F)) :
    (IsVeryAmple W ↔ ¬ IsHyperellipticFunctionField k F) ∧
      (¬ IsHyperellipticFunctionField k F ↔ 3 ≤ gonality k F) ∧
      (3 ≤ gonality k F ↔ canonicalField k F = ⊤) := by
  sorry

/-- Over a perfect constant field, the canonical system is very ample exactly when its
ratio field is the whole function field; these conditions are equivalent to geometric
nonhyperellipticity (README §3.4). -/
theorem noether_iff_canonicalField [PerfectField k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : 2 ≤ genus k F) {W : Divisor k F}
    (hW : W.IsRiemannRochDivisor (genus k F)) :
    IsVeryAmple W ↔ canonicalField k F = ⊤ := by
  sorry

/-- `README.md`, Layer 3, 3.5: for a hyperelliptic function field the canonical field is the
rational subfield of index two, and has genus zero. -/
theorem finrank_canonicalField_eq_two (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (hhyp : IsHyperellipticFunctionField k F) :
    Module.finrank (canonicalField k F) F = 2 ∧ genus k (canonicalField k F) = 0 := by
  sorry

/-- `README.md`, Layer 3, 3.6: a function field of even genus whose canonical field has index
two (a geometrically hyperelliptic curve of even genus) is hyperelliptic over `k`. -/
theorem isHyperellipticFunctionField_of_even_genus [PerfectField k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : 2 ≤ genus k F) (heven : Even (genus k F))
    (hK : Module.finrank (canonicalField k F) F = 2) : IsHyperellipticFunctionField k F := by
  sorry

/-- `README.md`, Layer 3, 3.7: **Max Noether's theorem**. Over a perfect field, when the canonical field is the whole field
(equivalently the curve is not geometrically hyperelliptic), for genus at least three, `L(m·W)` is spanned by `m`-fold products of elements of `L(W)`. -/
theorem noether_projectiveNormality [PerfectField k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : 3 ≤ genus k F)
    (htop : canonicalField k F = ⊤) {W : Divisor k F}
    (hW : W.IsRiemannRochDivisor (genus k F)) (m : ℕ) (hm : 1 ≤ m) :
    Submodule.span k {y : F | ∃ f : Fin m → riemannRochSpace W, y = ∏ i, (f i : F)} =
      riemannRochSpace (m • W) := by
  sorry

/-- `README.md`, Layer 3, 3.3: when the canonical field is `F`, the ratios of a basis of `L(W)`
generate `F`, for every canonical divisor `W` (the field they generate is the canonical field). -/
theorem adjoin_basis_div_eq_top (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    {n : ℕ} {W : Divisor k F} (hW : W.IsRiemannRochDivisor (genus k F))
    (b : Module.Basis (Fin (n + 1)) k (riemannRochSpace W))
    (htop : canonicalField k F = ⊤) :
    IntermediateField.adjoin k {y : F | ∃ i j, (b j : F) ≠ 0 ∧ y = (b i : F) / (b j : F)} = ⊤ := by
  sorry

/-- `README.md`, Layer 3, 3.3. The **canonical model**: the model given by a basis of `L(W)` for
an effective canonical divisor, when the canonical field is the whole of `F`. -/
noncomputable def canonicalModel (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    {n : ℕ} (_hn : n + 1 = genus k F) {W : Divisor k F}
    (hW : W.IsRiemannRochDivisor (genus k F))
    (b : Module.Basis (Fin (n + 1)) k (riemannRochSpace W))
    (htop : canonicalField k F = ⊤) : Model k F n where
  coords i := (b i : F)
  coords_ne_zero h := b.ne_zero 0 (Subtype.ext (congrFun h 0))
  generates := adjoin_basis_div_eq_top hF hex hW b htop

/-- `README.md`, Layer 3, 3.3: the canonical model has degree `2g − 2` and divisor `W`. -/
theorem canonicalModel_divisor (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    {n : ℕ} (hn : n + 1 = genus k F) {W : Divisor k F} (hW : W.IsRiemannRochDivisor (genus k F))
    (hW0 : 0 ≤ W) (b : Module.Basis (Fin (n + 1)) k (riemannRochSpace W))
    (htop : canonicalField k F = ⊤) :
    (canonicalModel hF hex hn hW b htop).divisor hF = W := by
  sorry

/-- `README.md`, Layer 3, 3.8: **Petri's theorem**. For genus at least four, unless `F` is
trigonal or a plane quintic of genus six (a plane model of degree five with `δ = 0`), the
homogeneous ideal of the canonical model is generated by its quadrics. -/
theorem petri [IsAlgClosed k] (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    {n : ℕ} (hn : n + 1 = genus k F) (hg : 4 ≤ genus k F) {W : Divisor k F}
    (hW : W.IsRiemannRochDivisor (genus k F))
    (b : Module.Basis (Fin (n + 1)) k (riemannRochSpace W))
    (htop : canonicalField k F = ⊤) (htrig : gonality k F ≠ 3)
    (hquintic : ¬ (genus k F = 6 ∧ ∃ x : Model k F 2, x.degree hF = 5 ∧ x.delta hF = 0)) :
    (canonicalModel hF hex hn hW b htop).homogeneousIdeal =
      Ideal.span {G | G.IsHomogeneous 2 ∧ G ∈ (canonicalModel hF hex hn hW b htop).homogeneousIdeal} := by
  sorry

/-- Petri's degree bound including trigonal curves and plane quintics: in genus at least
four the canonical ideal is generated by quadrics and cubics (README §3.8;
Saint-Donat, unnumbered theorem p.157 and §§4.11–4.13, pp.174–175). -/
theorem petri_quadrics_and_cubics [IsAlgClosed k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) {n : ℕ} (hn : n + 1 = genus k F)
    (hg : 4 ≤ genus k F) {W : Divisor k F}
    (hW : W.IsRiemannRochDivisor (genus k F))
    (b : Module.Basis (Fin (n + 1)) k (riemannRochSpace W))
    (htop : canonicalField k F = ⊤) :
    (canonicalModel hF hex hn hW b htop).homogeneousIdeal =
      Ideal.span {G | (G.IsHomogeneous 2 ∨ G.IsHomogeneous 3) ∧
        G ∈ (canonicalModel hF hex hn hW b htop).homogeneousIdeal} := by
  sorry

/-! ## Layer 4: plane models -/

/-- `README.md`, Layer 4, 4.3. A homogeneous equation in three variables is **smooth** when its
Jacobian ideal contains a power of the irrelevant ideal: the ideal form of "no common zero of
`G` and its partial derivatives in `ℙ²(k̄)`". -/
def IsSmoothPlaneEquation (G : MvPolynomial (Fin 3) k) : Prop :=
  ∃ N : ℕ, ∀ i : Fin 3, MvPolynomial.X i ^ N ∈
    Ideal.span ({G} ∪ Set.range fun j => MvPolynomial.pderiv j G)

/-- `README.md`, Layer 4, 4.1: the homogeneous ideal of a plane model is generated by one
irreducible homogeneous polynomial, of degree the degree of the model. -/
theorem Model.exists_generator (hF : IsFunctionField k F) (x : Model k F 2) :
    ∃ G : MvPolynomial (Fin 3) k, Irreducible G ∧ G.IsHomogeneous (x.degree hF).toNat ∧
      x.homogeneousIdeal = Ideal.span {G} := by
  sorry

/-- `README.md`, Layer 4, 4.2: **the genus–degree formula with deficiency**,
`2g = (d − 1)(d − 2) − 2δ` for a plane model of degree `d`. -/
theorem Model.two_mul_genus_eq (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (x : Model k F 2) :
    2 * (genus k F : ℤ) = (x.degree hF - 1) * (x.degree hF - 2) - 2 * x.delta hF := by
  sorry

/-- `README.md`, Layer 4, 4.3: a smooth plane model has `δ = 0`, so `2g = (d − 1)(d − 2)`. -/
theorem Model.delta_eq_zero_of_isSmoothPlaneEquation (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (x : Model k F 2) {G : MvPolynomial (Fin 3) k}
    (hG : x.homogeneousIdeal = Ideal.span {G}) (hs : IsSmoothPlaneEquation G) :
    x.delta hF = 0 := by
  sorry

/-! ## Layer 5: Clifford's equality case and Brill–Noether -/

/-- `README.md`, Layer 5, 5.1: **Clifford's equality case**. A special divisor of positive degree
attaining Clifford's bound lives on a hyperelliptic field. -/
theorem isHyperellipticFunctionField_of_two_mul_dim_eq [IsAlgClosed k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) {D : Divisor k F}
    (h0 : 0 < Divisor.degree D) (h1 : Divisor.degree D < 2 * (genus k F : ℤ) - 2)
    (heq : 2 * (Divisor.dim D : ℤ) = Divisor.degree D + 2) :
    IsHyperellipticFunctionField k F := by
  sorry

/-- `README.md`, Layer 5, 5.4: **Brill–Noether existence** (Kempf, Kleiman–Laksov): when
`ρ = g − (r+1)(g − d + r) ≥ 0` there is a divisor of degree `d` with `ℓ ≥ r + 1`. -/
theorem exists_dim_ge_of_brillNoether [IsAlgClosed k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (d r : ℕ)
    (hρ : ((r : ℤ) + 1) * (genus k F - d + r) ≤ genus k F) :
    ∃ D : Divisor k F, Divisor.degree D = d ∧ r + 1 ≤ Divisor.dim D := by
  sorry

/-- `README.md`, Layer 5, 5.4: **the Brill–Noether gonality bound** `gon ≤ ⌊(g + 3)/2⌋`. -/
theorem gonality_le_genus_add_three_div_two [IsAlgClosed k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) : gonality k F ≤ (genus k F + 3) / 2 := by
  sorry

/-- `README.md`, Layer 5, 5.2(b): over a perfect field, a geometrically hyperelliptic function
field of genus at least three (its canonical field has index two) whose canonical conic has no
rational point (index two) has gonality four over `k`: the conic's pencil composes to degree
four, and a pencil of degree three would give `g ≤ 2` by Castelnuovo–Severi (the LMFDB's model
type `7`). -/
theorem gonality_eq_four_of_index_canonicalField_eq_two [PerfectField k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) (hg : 3 ≤ genus k F)
    (hK : Module.finrank (canonicalField k F) F = 2)
    (hi : index k (canonicalField k F) = 2) : gonality k F = 4 := by
  sorry

/-- `README.md`, Layer 5, 5.2(f): over a perfect field, a function field of genus at least five
has at most one rational subfield of index three (the trigonal pencil is unique): two of them
would be linearly disjoint of prime degree and Castelnuovo–Severi would give `g ≤ 4`. -/
theorem adjoin_eq_adjoin_of_finrank_adjoin_eq_three [PerfectField k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (hg : 5 ≤ genus k F) {x z : F}
    (hx : Module.finrank k⟮x⟯ F = 3) (hz : Module.finrank k⟮z⟯ F = 3) : k⟮z⟯ = k⟮x⟯ := by
  sorry

/-! ## Layer 6: quotient curves, bielliptic and cyclic trigonal curves -/

/-- `README.md`, Layer 6, 6.4. **Bielliptic over `k`**: a subgroup of order two of the
`k`-automorphisms (the group `⟨σ⟩` of an involution defined over `k`) whose quotient has genus
one. -/
def IsBielliptic (k F : Type*) [Field k] [Field F] [Algebra k F] : Prop :=
  ∃ H : Subgroup (F ≃ₐ[k] F), Nat.card H = 2 ∧ genus k (IntermediateField.fixedField H) = 1

/-- `README.md`, Layer 6, 6.6. **Cyclic trigonal**: a subgroup of order three of the
`k`-automorphisms with rational quotient. -/
def IsCyclicTrigonal (k F : Type*) [Field k] [Field F] [Algebra k F] : Prop :=
  ∃ H : Subgroup (F ≃ₐ[k] F), Nat.card H = 3 ∧
    Nonempty (IntermediateField.fixedField H ≃ₐ[k] RatFunc k)

/-- `README.md`, Layer 6, 6.3: **fixed points of an involution**. Away from characteristic two the
tame different of `F / F^H`, for `H = ⟨σ⟩` of order two, is the fixed-point divisor of `σ`, of
degree `2g + 2 − 4 g_H`. -/
theorem degree_tameDifferent_of_natCard_eq_two (h2 : (2 : k) ≠ 0) (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) (H : Subgroup (F ≃ₐ[k] F)) [Finite H]
    (hH : Nat.card H = 2) :
    Divisor.degree (Divisor.tameDifferent k F (hF.fixedField H)) =
      2 * (genus k F : ℤ) + 2 - 4 * genus k (IntermediateField.fixedField H) := by
  sorry

/-- `README.md`, Layer 6, 6.4: the LMFDB's third condition, an involution over `k` with exactly
`2g − 2` fixed points, is bielliptic over `k`, away from characteristic two. -/
theorem isBielliptic_iff_exists_degree_tameDifferent (h2 : (2 : k) ≠ 0) (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) :
    IsBielliptic k F ↔ ∃ (H : Subgroup (F ≃ₐ[k] F)) (_ : Finite H), Nat.card H = 2 ∧
      Divisor.degree (Divisor.tameDifferent k F (hF.fixedField H)) = 2 * (genus k F : ℤ) - 2 := by
  sorry

/-- `README.md`, Layer 5, 5.2(c): hyperelliptic and bielliptic together force `g ≤ 3`
(Castelnuovo–Severi, consumed from AlgebraicCurves Layer 8; the separable extension it needs is
`F / k(x)`, separable by the hyperelliptic predicate, so there is no characteristic clause). -/
theorem genus_le_three_of_isHyperelliptic_of_isBielliptic [PerfectField k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F)
    (hhyp : IsHyperellipticFunctionField k F) (hbi : IsBielliptic k F) : genus k F ≤ 3 := by
  sorry

/-- `README.md`, Layer 5, 5.2(d): for `g ≥ 6` the bielliptic involution is unique: two subgroups
of order two with genus-one quotients coincide (`F / F^{H₁}` is Galois, hence separable, in every
characteristic). -/
theorem eq_of_isBielliptic_of_six_le_genus [PerfectField k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) (hg : 6 ≤ genus k F)
    {H₁ H₂ : Subgroup (F ≃ₐ[k] F)} (h₁ : Nat.card H₁ = 2) (h₂ : Nat.card H₂ = 2)
    (hg₁ : genus k (IntermediateField.fixedField H₁) = 1)
    (hg₂ : genus k (IntermediateField.fixedField H₂) = 1) : H₁ = H₂ := by
  sorry

/-- `README.md`, Layer 5, 5.2(e): a bielliptic field of genus at least five has gonality four
over an algebraically closed field, in every characteristic. -/
theorem gonality_eq_four_of_isBielliptic [IsAlgClosed k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) (hg : 5 ≤ genus k F)
    (hbi : IsBielliptic k F) : gonality k F = 4 := by
  sorry

/-- `README.md`, Layer 6, 6.6: cyclic trigonal implies gonality at most three. -/
theorem gonality_le_three_of_isCyclicTrigonal (hF : IsFunctionField k F)
    (hct : IsCyclicTrigonal k F) : gonality k F ≤ 3 := by
  sorry

section Descent

variable {k' : Type*} {F' : Type*} [Field k'] [Field F'] [Algebra k k'] [Algebra k F']
  [Algebra k' F'] [Algebra F F'] [IsScalarTower k k' F'] [IsScalarTower k F F']

/-- `README.md`, Layer 6, 6.5: **descent of the bielliptic involution**. Over a perfect field, for
genus at least six, `F` is bielliptic over `k` exactly when it is bielliptic over an algebraic
closure (`k'` algebraically closed and algebraic over `k`, `F'` the compositum): the geometric
bielliptic involution is unique (5.2(d)), hence stable under the semilinear Galois action, hence
defined over `k`. -/
theorem isBielliptic_iff_of_six_le_genus [PerfectField k] [IsAlgClosed k']
    [Algebra.IsAlgebraic k k'] (hF : IsFunctionField k F) (hF' : IsFunctionField k' F')
    (hex : IsIntegrallyClosedIn k F) (hex' : IsIntegrallyClosedIn k' F')
    (h : constantCompositum F k' F' = ⊤) (hg : 6 ≤ genus k F) :
    IsBielliptic k' F' ↔ IsBielliptic k F := by
  sorry

/-- `README.md`, Layer 6, 6.5: **descent of the hyperelliptic involution**. Over a perfect field,
for genus at least two, `F` is hyperelliptic over an algebraic closure exactly when some subgroup
of order two of the `k`-automorphisms has a quotient of genus zero (the hyperelliptic involution
is defined over `k`; its quotient is the canonical conic of 3.5, rational or not). -/
theorem isHyperellipticFunctionField_iff_exists_genus_fixedField_eq_zero [PerfectField k]
    [IsAlgClosed k'] [Algebra.IsAlgebraic k k'] (hF : IsFunctionField k F)
    (hF' : IsFunctionField k' F') (hex : IsIntegrallyClosedIn k F)
    (hex' : IsIntegrallyClosedIn k' F') (h : constantCompositum F k' F' = ⊤)
    (hg : 2 ≤ genus k F) :
    IsHyperellipticFunctionField k' F' ↔
      ∃ H : Subgroup (F ≃ₐ[k] F), Nat.card H = 2 ∧
        genus k (IntermediateField.fixedField H) = 0 := by
  sorry

end Descent

/-! ## Layer 7: points of low degree -/

/-- `README.md`, Layer 7, 7.2. A place is **`ℙ¹`-parametrized** when its complete linear system
is positive-dimensional. -/
def IsP1Parametrized (P : Place k F) : Prop :=
  2 ≤ Divisor.dim (WeilDivisor.ofPoint P)

/-- `README.md`, Layer 7, 7.2: a point of degree below the gonality is `ℙ¹`-isolated. -/
theorem not_isP1Parametrized_of_degree_lt_gonality (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) {P : Place k F} (h : P.degree < gonality k F) :
    ¬ IsP1Parametrized P := by
  sorry

/-- `README.md`, Layer 7, 7.2: a point of degree at least `g + 1` is `ℙ¹`-parametrized. -/
theorem isP1Parametrized_of_genus_add_one_le (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) {P : Place k F} (h : genus k F + 1 ≤ P.degree) :
    IsP1Parametrized P := by
  sorry

/-- `README.md`, Layer 7, 7.2: a `ℙ¹`-parametrized point lies in an infinite family of places of
degree at most its own (over an infinite field; no Hilbert irreducibility is used). -/
theorem infinite_setOf_degree_le_of_isP1Parametrized [Infinite k] (hF : IsFunctionField k F)
    (hex : IsIntegrallyClosedIn k F) {P : Place k F} (h : IsP1Parametrized P) :
    Set.Infinite {Q : Place k F | Q.degree ≤ P.degree} := by
  sorry

/-- `README.md`, Layer 7, 7.4: **Frey's criterion**. Over a number field, infinitely many points
of degree at most `d` force the gonality to be at most `2d` (Faltings on `W_d`, consumed from the
heights roadmap §5.9, and the Abramovich–Harris lemma). -/
theorem gonality_le_two_mul_of_infinite_setOf_degree_le [NumberField k]
    (hF : IsFunctionField k F) (hex : IsIntegrallyClosedIn k F) (d : ℕ)
    (h : Set.Infinite {P : Place k F | P.degree ≤ d}) : gonality k F ≤ 2 * d := by
  sorry

/-! ## Layer 8: Abramovich's bound -/

/-- `README.md`, Layer 8, 8.1. The **analytic gonality** of a Riemann surface `X`: the least
degree of a finite holomorphic map `X → ℙ¹(ℂ)` (holomorphic, taking two values, with finite
fibres). On a compact connected Riemann surface these are exactly the nonconstant holomorphic
maps to the Riemann sphere. -/
noncomputable def analyticGonality (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] : ℕ :=
  sInf (Set.range fun f : RiemannSurface.FiniteHolomorphicMap X (OnePoint ℂ) =>
    RiemannSurface.degree f)

/-- `README.md`, Layer 8, 8.2: the analytic gonality of a compact connected Riemann surface is
the gonality of its field `M(X)` of meromorphic functions over `ℂ` (the degree theorem
`[M(X) : ℂ(f)] = deg f` and the exact constants of `M(X)` are the Belyi-maps roadmap's §§9.2–9.4). -/
theorem analyticGonality_eq_gonality (X : Type*) [TopologicalSpace X] [T2Space X]
    [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) ω X] [CompactSpace X] [ConnectedSpace X] :
    analyticGonality X = gonality ℂ (RiemannSurface.MeromorphicFunction X) := by
  sorry

/-- `README.md`, Layer 8, 8.6: **Abramovich's bound**, unconditional form (Abramovich 1996,
Theorem 0.1). For a congruence subgroup `Γ ≤ SL₂(ℤ)` with image `Γ̄` in `PSL₂(ℤ)`, the modular
curve `X(Γ)` (the cusp compactification of `Γ̄ \ ℍ`) has analytic gonality at least
`(7/800) · [PSL₂(ℤ) : Γ̄]`, where `[PSL₂(ℤ) : Γ̄] = [SL₂(ℤ) : ±Γ]`. -/
theorem le_analyticGonality_compactifiedQuotient (Γ : Subgroup SL(2, ℤ))
    (hΓ : CongruenceSubgroup.IsCongruenceSubgroup Γ) :
    (7 / 800 : ℝ) * Γ.withCenter.index ≤
      analyticGonality (Γ.map sl2zToPSL2R).CompactifiedQuotient := by
  sorry

/-! ## Layer 9: models as schemes -/

/-- `README.md`, Layer 9, 9.3: **gonality under good reduction**. Let `R` be a discrete valuation
ring with fraction field `K` and perfect residue field `κ`, and `f : 𝒳 ⟶ Spec R` smooth and
proper with integral generic and special fibres, the generic fibre having a function field with
exact constants over `K`. Then the `κ`-gonality of the special fibre is at most the `K`-gonality
of the generic fibre: the closure of the pole divisor of a pencil specializes to a divisor of the
same degree with at least two sections. -/
theorem gonality_specialFiber_le {R K : Type u} [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] [Field K] [Algebra R K] [IsFractionRing R K]
    [PerfectField (IsLocalRing.ResidueField R)]
    (X : Scheme.{u}) (f : X ⟶ Spec (.of R)) [Smooth f] [IsProper f]
    [IsIntegral (genericFiber R K f).left] [IsIntegral (specialFiber R f).left]
    (hF : IsFunctionField K (genericFiber R K f).left.functionField)
    (hex : IsIntegrallyClosedIn K (genericFiber R K f).left.functionField) :
    gonality (IsLocalRing.ResidueField R) (specialFiber R f).left.functionField ≤
      gonality K (genericFiber R K f).left.functionField := by
  sorry

end TauCetiRoadmap.CanonicalModelsAndGonality
