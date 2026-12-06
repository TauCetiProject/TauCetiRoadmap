import Mathlib
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
import TauCeti.Geometry.Manifold.SmoothEmbedding.SmoothAmbientIsotopy.Basic
import TauCeti.KnotTheory.KnotGroup
import TauCeti.KnotTheory.TorusKnot

/-!
# Tangles, long knots and satellites: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap.

The forms stated here are:

* long knots in `ℝ³` as smooth embeddings of `ℝ` that agree with the first coordinate axis
  outside a compact set, their compactly supported ambient isotopy, and the closure theorem
  (README §2.1);
* the two-parallel-strand group `F(a, b) ∗_{ab = μ} G` of a knot group `G` as a Mathlib
  `Monoid.PushoutI`, with the injectivity of its vertex groups (README §3.3);
* the torus-knot group `⟨u, v | uᵖ = v^q⟩` and its identification with the knot group of
  Tau Ceti's `TauCeti.torusKnot` (README §4.1);
* the two-generator group of the double twist knot `J(k, 2n)` (README §6.2), Riley's normal
  form for nonabelian `SL₂` representations, Riley's criterion, and the integrality of the
  Riley polynomial (README §6.4).

The centre and central quotient of the torus-knot group are GeometricTopology §8.5.2's and are
not restated here. The remaining headline results of the README are not stated because the
declarations they are about do not exist yet and are themselves targets: the relative tangle
carriers of Layer 1; the concatenation of long knots (README §2.1), whose embedding property is
part of the construction; the meridian and longitude classes in `TauCeti.SmoothCircleEmbedding.KnotGroup`
(README §4.1, §5.2); the satellite construction of GeometricTopology §4.11 and the pattern
carriers of Layer 5 (amalgam, Schubert's genus formula, Seifert's Alexander polynomial
formula); and the smooth knots `J(k, l)` of README §6.1.

Words in `FreeGroup (Fin 2)` use the generators `a = FreeGroup.of 0` and `b = FreeGroup.of 1`
and are read in Mathlib's multiplication order (README, Conventions).
-/

noncomputable section

open Metric
open scoped Manifold ContDiff

namespace TauCetiRoadmap.TanglesLongKnotsAndSatellites

/-! ## Layer 2: long knots -/

section LongKnots

/-- Euclidean three-space. -/
abbrev R3 : Type := EuclideanSpace ℝ (Fin 3)

/-- The first coordinate axis `t ↦ (t, 0, 0)`, the standard long unknot. -/
def axis (t : ℝ) : R3 := EuclideanSpace.single 0 t

/-- A **long knot**: a smooth embedding of `ℝ` in `ℝ³` that agrees with the first coordinate
axis outside a compact set (README §2.1). -/
structure LongKnot where
  /-- The underlying smooth embedding. -/
  toEmbedding : TauCeti.SmoothEmbedding 𝓘(ℝ, ℝ) (𝓡 3) ∞ ℝ R3
  /-- Outside `[-r, r]` the embedding is the axis. -/
  eventually_axis : ∃ r : ℝ, ∀ t : ℝ, r ≤ |t| → toEmbedding t = axis t

/-- Two long knots are **isotopic** when a compactly supported diffeotopy of `ℝ³` carries the
first onto the second as parametrized maps (README §2.1). -/
def LongKnot.Isotopic (K K' : LongKnot) : Prop :=
  ∃ (Φ : TauCeti.Diffeotopy (𝓡 3) ∞ R3) (C : Set R3), IsCompact C ∧
    (∀ (t : unitInterval) (x : R3), x ∉ C → Φ (t, x) = x) ∧
    ∀ s : ℝ, Φ.final (K.toEmbedding s) = K'.toEmbedding s

/-- The north pole `e₃` of `S³ ⊂ ℝ⁴`. -/
def northPole : sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 :=
  ⟨EuclideanSpace.single 3 1, by simp⟩

/-- `2x` for `x ∈ ℝ³`, as a point of the hyperplane `x₃ = 0` orthogonal to the north pole. -/
def twiceToEquator (x : R3) : (ℝ ∙ (northPole : EuclideanSpace ℝ (Fin 4)))ᗮ :=
  ⟨!₂[2 * x 0, 2 * x 1, 2 * x 2, 0], by
    rw [Submodule.mem_orthogonal_singleton_iff_inner_right]
    simp [northPole, EuclideanSpace.inner_single_left]⟩

/-- Inverse stereographic projection from the north pole,
`x ↦ (2x, ‖x‖² - 1) / (‖x‖² + 1)` (README, Conventions). -/
def invStereo (x : R3) : sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 :=
  stereoInvFun (norm_eq_of_mem_sphere northPole) (twiceToEquator x)

/-- The real parameter `t = i (1 + z) / (1 - z)` of a point `z ≠ 1` of the circle, inverting
`t ↦ (t - i) / (t + i)` (README §2.1). -/
def circleParam (z : Circle) : ℝ :=
  (Complex.I * (1 + (z : ℂ)) / (1 - (z : ℂ))).re

/-- **Closure of long knots** (README §2.1). The closure `cl K` is inverse stereographic
projection of `K`, reparametrized by `Circle` through `t ↦ (t - i) / (t + i)`; away from `z = 1`
this pins `cl K`, and by continuity it pins it everywhere. The closure induces a bijection from
isotopy classes of long knots to smooth ambient isotopy classes of oriented knots in `S³`. -/
theorem exists_closure_bijective :
    ∃ cl : LongKnot →
        TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1),
      (∀ K (z : Circle), z ≠ 1 → cl K z = invStereo (K.toEmbedding (circleParam z))) ∧
      (∀ K K', K.Isotopic K' ↔ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic (cl K) (cl K')) ∧
      ∀ J, ∃ K, TauCeti.SmoothEmbedding.SmoothAmbientIsotopic (cl K) J := by
  sorry

end LongKnots

/-! ## Layer 3: the two-parallel-strand group -/

section TwoStrand

variable (G : Type) [Group G]

/-- The vertex groups of the two-parallel-strand amalgam: `F(a, b)` at `0` and `G` at `1`. -/
abbrev twoStrandVertex : Fin 2 → Type
  | 0 => FreeGroup (Fin 2)
  | 1 => G

instance twoStrandVertex.instGroup : ∀ i : Fin 2, Group (twoStrandVertex G i)
  | 0 => inferInstanceAs (Group (FreeGroup (Fin 2)))
  | 1 => inferInstanceAs (Group G)

/-- The vertex maps of the two-parallel-strand amalgam: the edge group `ℤ` (written
multiplicatively) goes to `ab` in `F(a, b)` and to the meridian `μ` in `G`. -/
def twoStrandMaps (μ : G) : ∀ i : Fin 2, Multiplicative ℤ →* twoStrandVertex G i
  | 0 => zpowersHom (FreeGroup (Fin 2)) (FreeGroup.of 0 * FreeGroup.of 1)
  | 1 => zpowersHom G μ

/-- The **two-parallel-strand group** `F(a, b) ∗_{ab = μ} G` (README §3.3). For `G` the knot
group of `K` and `μ` a meridian, it is the fundamental group of the exterior of two parallel
strands of a long knot with closure `K`. -/
abbrev TwoStrandGroup (μ : G) : Type :=
  Monoid.PushoutI (twoStrandMaps G μ)

/-- If the meridian has infinite order, both vertex groups embed in the two-parallel-strand
group (README §3.3). This is a sanity check of `TwoStrandGroup`, not a headline result: it is
`Monoid.PushoutI.of_injective` once `n ↦ (ab)ⁿ` and `n ↦ μⁿ` are injective. -/
theorem twoStrandGroup_of_injective (μ : G) (hμ : orderOf μ = 0) (i : Fin 2) :
    Function.Injective (Monoid.PushoutI.of (φ := twoStrandMaps G μ) i) := by
  sorry

end TwoStrand

/-! ## Layer 4: torus-knot groups -/

section TorusKnotGroups

/-- The relator `uᵖ v⁻ᵠ`, with `u = FreeGroup.of 0` and `v = FreeGroup.of 1`. -/
def torusKnotRelator (p q : ℤ) : FreeGroup (Fin 2) :=
  FreeGroup.of 0 ^ p * (FreeGroup.of 1 ^ q)⁻¹

/-- The **torus-knot group** `⟨u, v | uᵖ = v^q⟩` (README §4.1). -/
abbrev TorusKnotGroup (p q : ℤ) : Type :=
  PresentedGroup ({torusKnotRelator p q} : Set (FreeGroup (Fin 2)))

/-- The knot group of Tau Ceti's `(p, q)` torus knot is the torus-knot group (README §4.1). -/
theorem nonempty_knotGroup_torusKnot_mulEquiv (p q : ℤ) (h : IsCoprime p q)
    (x : ((Set.range (TauCeti.torusKnot p q h))ᶜ :
      Set (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))) :
    Nonempty ((TauCeti.torusKnot p q h).KnotGroup x ≃* TorusKnotGroup p q) := by
  sorry

end TorusKnotGroups

/-! ## Layer 6: double twist knots and Riley's criterion -/

section DoubleTwist

/-- The word `w_k` of Macasieb–Petersen–van Luijk, equation (5): `(ab⁻¹)ᵐ(a⁻¹b)ᵐ` for `k = 2m`
and `(ab⁻¹)ᵐ ab (a⁻¹b)ᵐ` for `k = 2m + 1` (README §6.2). Integer division is Euclidean, so
`k = 2 (k / 2) + k % 2` with `k % 2 ∈ {0, 1}` for every integer `k`. -/
def doubleTwistWord (k : ℤ) : FreeGroup (Fin 2) :=
  let a := FreeGroup.of (0 : Fin 2)
  let b := FreeGroup.of (1 : Fin 2)
  let m := k / 2
  if k % 2 = 0 then (a * b⁻¹) ^ m * (a⁻¹ * b) ^ m
  else (a * b⁻¹) ^ m * (a * b) * (a⁻¹ * b) ^ m

/-- The relator `a wₖⁿ b⁻¹ wₖ⁻ⁿ` of the double twist knot `J(k, 2n)`. -/
def doubleTwistRelator (k n : ℤ) : FreeGroup (Fin 2) :=
  FreeGroup.of 0 * doubleTwistWord k ^ n * (FreeGroup.of 1)⁻¹ * (doubleTwistWord k ^ n)⁻¹

/-- The two-generator group `⟨a, b | a wₖⁿ = wₖⁿ b⟩` of `J(k, 2n)` (README §6.2). -/
abbrev DoubleTwistGroup (k n : ℤ) : Type :=
  PresentedGroup ({doubleTwistRelator k n} : Set (FreeGroup (Fin 2)))

variable {R : Type*} [CommRing R]

/-- Riley's upper triangular generator `[[λ, 1], [0, λ⁻¹]]`. -/
def rileyA (l : Rˣ) : Matrix.SpecialLinearGroup (Fin 2) R :=
  ⟨!![(l : R), 1; 0, ((l⁻¹ : Rˣ) : R)], by simp [Matrix.det_fin_two]⟩

/-- Riley's lower triangular generator `[[λ, 0], [-u, λ⁻¹]]`, normalized so that
`tr (A B⁻¹) = 2 + u`. -/
def rileyB (l : Rˣ) (u : R) : Matrix.SpecialLinearGroup (Fin 2) R :=
  ⟨!![(l : R), 0; -u, ((l⁻¹ : Rˣ) : R)], by simp [Matrix.det_fin_two]⟩

/-- The representation of the free group on `a, b` sending them to Riley's generators. -/
def rileyRep (l : Rˣ) (u : R) : FreeGroup (Fin 2) →* Matrix.SpecialLinearGroup (Fin 2) R :=
  FreeGroup.lift ![rileyA l, rileyB l u]

/-- The **Riley value** `W₁₁ + (λ⁻¹ - λ) W₁₂` of a word `w`, `W` its image under `rileyRep`
(README §6.4; Macasieb–Petersen–van Luijk, Proposition 2.2). -/
def rileyValue (w : FreeGroup (Fin 2)) (l : Rˣ) (u : R) : R :=
  let W := (rileyRep l u w : Matrix (Fin 2) (Fin 2) R)
  W 0 0 + (((l⁻¹ : Rˣ) : R) - l) * W 0 1

/-- **Riley's criterion for `J(k, 2n)`** (README §6.4). Over a field of characteristic zero,
Riley's assignment extends to the group of `J(k, 2n)` exactly when the Riley value of `wₖ⁻ⁿ`
vanishes: the relation `a wₖⁿ = wₖⁿ b` reads `v a = b v` for `v = wₖ⁻ⁿ`
(Macasieb–Petersen–van Luijk, Propositions 2.2 and 3.7). -/
theorem exists_lift_doubleTwist_iff {K : Type*} [Field K] [CharZero K] (k n : ℤ) (l : Kˣ)
    (u : K) :
    (∃ ρ : DoubleTwistGroup k n →* Matrix.SpecialLinearGroup (Fin 2) K,
        ρ.comp (PresentedGroup.mk _) = rileyRep l u) ↔
      rileyValue (doubleTwistWord k ^ (-n)) l u = 0 := by
  sorry

/-- **Riley's normal form** (README §6.4, item 1; Macasieb–Petersen–van Luijk, Proposition 2.1).
Over an algebraically closed field, a representation sending two conjugate elements to
noncommuting matrices is conjugate, on those two elements, to Riley's pair. -/
theorem exists_conj_rileyA_rileyB {G : Type*} [Group G] {K : Type*} [Field K] [IsAlgClosed K]
    (a b : G) (hab : IsConj a b) (ρ : G →* Matrix.SpecialLinearGroup (Fin 2) K)
    (hρ : ¬Commute (ρ a) (ρ b)) :
    ∃ (l : Kˣ) (u : K) (g : Matrix.SpecialLinearGroup (Fin 2) K),
      g * rileyA l * g⁻¹ = ρ a ∧ g * rileyB l u * g⁻¹ = ρ b := by
  sorry

/-- **Integrality of the Riley polynomial** (README §6.4, item 3). The Riley value of `wₖ⁻ⁿ` is
a universal integral polynomial in `u` and `y = λ² + λ⁻²`. -/
theorem exists_mvPolynomial_rileyValue_doubleTwist (k n : ℤ) :
    ∃ P : MvPolynomial (Fin 2) ℤ, ∀ (R : Type) [CommRing R] (l : Rˣ) (u : R),
      rileyValue (doubleTwistWord k ^ (-n)) l u =
        MvPolynomial.aeval ![u, ((l ^ 2 : Rˣ) : R) + ((l⁻¹ ^ 2 : Rˣ) : R)] P := by
  sorry

end DoubleTwist

end TauCetiRoadmap.TanglesLongKnotsAndSatellites
