import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Data.ZMod.Defs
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
* the torus-knot group `⟨u, v | uᵖ = v^q⟩`, its centre and central quotient, and its
  identification with the knot group of Tau Ceti's `TauCeti.torusKnot` (README §4.1, §4.2);
* the two-generator group of the double twist knot `J(k, 2n)` (README §6.2) and Riley's
  criterion for its nonabelian `SL₂` representations (README §6.4).

The relative tangle carriers of Layer 1, the satellite construction of GeometricTopology §4.11
and the amalgam theorems of Layer 5 need the relative tangle and pattern carriers that the
README builds; they are specified there and not stated here.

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

/-- **Closure of long knots** (README §2.1). The closure map induces a bijection from isotopy
classes of long knots to smooth ambient isotopy classes of oriented knots in `S³`. The README
specifies the map (inverse stereographic projection followed by closing the arc through the
point at infinity); this form records only its two properties. -/
theorem exists_closure_bijective :
    ∃ cl : LongKnot →
        TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1),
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
group (README §3.3). -/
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

/-- For coprime `p, q ≥ 2`, the centre of the torus-knot group is generated by `uᵖ`
(README §4.2). -/
theorem center_torusKnotGroup (p q : ℕ) (hp : 2 ≤ p) (hq : 2 ≤ q) (h : Nat.Coprime p q) :
    Subgroup.center (TorusKnotGroup p q) =
      Subgroup.zpowers (PresentedGroup.of 0 ^ (p : ℤ)) := by
  sorry

/-- For coprime `p, q ≥ 2`, the quotient of the torus-knot group by its centre is the free
product `C_p ∗ C_q` (README §4.2). -/
theorem nonempty_torusKnotGroup_quotient_center_mulEquiv (p q : ℕ) (hp : 2 ≤ p) (hq : 2 ≤ q)
    (h : Nat.Coprime p q) :
    Nonempty (TorusKnotGroup p q ⧸ Subgroup.center (TorusKnotGroup p q) ≃*
      Monoid.Coprod (Multiplicative (ZMod p)) (Multiplicative (ZMod q))) := by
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
vanishes: the relation `a wₖⁿ = wₖⁿ b` reads `v a = b v` for `v = wₖ⁻ⁿ`. -/
theorem exists_lift_doubleTwist_iff {K : Type*} [Field K] [CharZero K] (k n : ℤ) (l : Kˣ)
    (u : K) :
    (∃ ρ : DoubleTwistGroup k n →* Matrix.SpecialLinearGroup (Fin 2) K,
        ρ.comp (PresentedGroup.mk _) = rileyRep l u) ↔
      rileyValue (doubleTwistWord k ^ (-n)) l u = 0 := by
  sorry

end DoubleTwist

end TauCetiRoadmap.TanglesLongKnotsAndSatellites
