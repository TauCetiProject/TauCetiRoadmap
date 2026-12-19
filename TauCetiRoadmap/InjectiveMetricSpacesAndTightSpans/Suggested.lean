import Mathlib
import TauCeti.Topology.MetricSpace.Length

/-!
# Injective metric spaces and tight spans: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives suggested Lean forms of the
roadmap's theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.

The headline theorems are the Aronszajn–Panitchpakdi equivalences: a pseudometric space is
hyperconvex exactly when it is injective for `1`-Lipschitz maps, exactly when every extremal
function on it is a distance function (`tfae_hyperconvex`), and a metric space is hyperconvex
exactly when it is an absolute `1`-Lipschitz retract (`isAbsoluteLipschitzRetract_iff_hyperconvex`);
hyperconvex spaces are complete, geodesic and contractible
(`Hyperconvex.completeSpace_isGeodesicSpace_contractibleSpace`) and, when bounded and metric,
have the fixed-point property for `1`-Lipschitz self-maps (`Hyperconvex.exists_isFixedPt`);
Isbell's tight span contains the space isometrically (`TightSpan.isometry_embed`), is hyperconvex
(`hyperconvex_tightSpan`), is an injective envelope on which every `1`-Lipschitz self-map fixing
the space is the identity (`isInjectiveEnvelope_embed`), and is the unique injective envelope up
to a unique isometry (`IsInjectiveEnvelope.existsUnique_isometryEquiv`); and the tight span of a
`δ`-hyperbolic space is `δ`-hyperbolic, within `δ` of the space when that is geodesic
(`isFourPointHyperbolic_tightSpan`).

Hyperconvexity is stated with families of balls indexed by subsets of `Y × ℝ`, so it does not
depend on a universe; injectivity and absolute retracts quantify over spaces of one universe, and
the theorems say for which universes they agree with hyperconvexity.
-/

namespace TauCetiRoadmap.InjectiveMetricSpacesAndTightSpans

open Set Metric
open scoped ENNReal UniformConvergence

universe u v

/-! ## Layer 1: admissible and extremal functions -/

section Functions

variable {X : Type*} [PseudoMetricSpace X]

/-- 1.1 A real function `f` on a pseudometric space is *admissible* when
`dist x y ≤ f x + f y` for all `x` and `y`. -/
def IsAdmissible (f : X → ℝ) : Prop :=
  ∀ x y, dist x y ≤ f x + f y

/-- 1.1 A *Katětov function* is an admissible `1`-Lipschitz function. -/
def IsKatetov (f : X → ℝ) : Prop :=
  IsAdmissible f ∧ LipschitzWith 1 f

/-- 1.1 An *extremal function* is a minimal admissible function, for the pointwise order. -/
def IsExtremal (f : X → ℝ) : Prop :=
  Minimal IsAdmissible f

/-- 1.1 Every admissible function lies above an extremal function. -/
theorem IsAdmissible.exists_isExtremal_le {s : X → ℝ} (hs : IsAdmissible s) :
    ∃ f, IsExtremal f ∧ f ≤ s := by
  sorry

/-- 1.2 A function is extremal exactly when it is a Katětov function and, for every point `p`
and every `ε > 0`, some `q` has `f p + f q < dist p q + ε`. -/
theorem isExtremal_iff {f : X → ℝ} :
    IsExtremal f ↔ IsKatetov f ∧ ∀ p, ∀ ε > 0, ∃ q, f p + f q < dist p q + ε := by
  sorry

end Functions

/-! ## Layer 2: hyperconvexity and injectivity -/

/-- Layer 2. A pseudometric space `Y` is *hyperconvex* when every family of closed balls, given as a
set `S` of centre–radius pairs with `dist c c' ≤ r + r'` for all pairs `(c, r)` and `(c', r')`
of `S`, has a common point. The empty family makes a hyperconvex space nonempty. -/
def Hyperconvex (Y : Type*) [PseudoMetricSpace Y] : Prop :=
  ∀ S : Set (Y × ℝ), (∀ a ∈ S, ∀ b ∈ S, dist a.1 b.1 ≤ a.2 + b.2) →
    ∃ y : Y, ∀ a ∈ S, dist y a.1 ≤ a.2

/-- Layer 2. A pseudometric space `Y` is *injective* for pseudometric spaces of universe `v` when
every `1`-Lipschitz map from a subset `s` of such a space to `Y` extends to a `1`-Lipschitz map
on the whole space. The map is given on the subspace `s`, so the case `s = ∅` asks for a map
from the whole space into `Y`. -/
def IsInjectiveMetric (Y : Type u) [PseudoMetricSpace Y] : Prop :=
  ∀ (X : Type v) [PseudoMetricSpace X] (s : Set X) (f : s → Y), LipschitzWith 1 f →
    ∃ g : X → Y, LipschitzWith 1 g ∧ ∀ x : s, g x = f x

/-- Layer 2. A metric space `Y` is an *absolute `1`-Lipschitz retract* for metric spaces of universe
`v` when every isometric embedding `ι` of `Y` into such a space has a `1`-Lipschitz left
inverse. -/
def IsAbsoluteLipschitzRetract (Y : Type u) [MetricSpace Y] : Prop :=
  ∀ (Z : Type v) [MetricSpace Z] (ι : Y → Z), Isometry ι →
    ∃ ρ : Z → Y, LipschitzWith 1 ρ ∧ ∀ y, ρ (ι y) = y

/-- 2.1 A hyperconvex space is injective for pseudometric spaces of every universe. -/
theorem Hyperconvex.isInjectiveMetric {Y : Type u} [PseudoMetricSpace Y] (hY : Hyperconvex Y) :
    IsInjectiveMetric.{u, v} Y := by
  sorry

/-- 2.2 For a pseudometric space `Y`, the following are equivalent: `Y` is hyperconvex; `Y` is
injective for pseudometric spaces of universe `max u v`; every extremal function on `Y` is the
distance function of a point. -/
theorem tfae_hyperconvex (Y : Type u) [PseudoMetricSpace Y] :
    List.TFAE [Hyperconvex Y, IsInjectiveMetric.{u, max u v} Y,
      ∀ f : Y → ℝ, IsExtremal f → ∃ p : Y, f = fun x => dist x p] := by
  sorry

/-- 2.3 A metric space is an absolute `1`-Lipschitz retract for metric spaces of universe
`max u v` exactly when it is hyperconvex. -/
theorem isAbsoluteLipschitzRetract_iff_hyperconvex (Y : Type u) [MetricSpace Y] :
    IsAbsoluteLipschitzRetract.{u, max u v} Y ↔ Hyperconvex Y := by
  sorry

/-! ## Layer 3: properties of hyperconvex spaces -/

/-- 3.1 A hyperconvex pseudometric space is complete, geodesic and contractible. -/
theorem Hyperconvex.completeSpace_isGeodesicSpace_contractibleSpace {Y : Type*}
    [PseudoMetricSpace Y] (hY : Hyperconvex Y) :
    CompleteSpace Y ∧ TauCeti.IsGeodesicSpace Y ∧ ContractibleSpace Y := by
  sorry

/-- 3.2 Every `1`-Lipschitz self-map of a bounded hyperconvex metric space has a fixed point. -/
theorem Hyperconvex.exists_isFixedPt {Y : Type*} [MetricSpace Y] (hY : Hyperconvex Y)
    (hb : Bornology.IsBounded (univ : Set Y)) {s : Y → Y} (hs : LipschitzWith 1 s) :
    ∃ y, Function.IsFixedPt s y := by
  sorry

/-! ## Layer 4: the tight span -/

section TightSpan

variable {X : Type u} [PseudoMetricSpace X]

/-- 4.1 The *tight span* (Isbell's injective hull) of `X`: the extremal functions on `X`, as
functions with the uniform extended distance `edist f g = ⨆ x, edist (f x) (g x)` of Mathlib's
`X →ᵤ ℝ`. The Katětov condition is recorded beside extremality (1.2 shows that it follows); it
makes the distance finite, so the tight span is a metric space. -/
def TightSpan (X : Type u) [PseudoMetricSpace X] : Type u :=
  {f : X →ᵤ ℝ // IsKatetov (UniformFun.toFun f) ∧ IsExtremal (UniformFun.toFun f)}

namespace TightSpan

/-- 4.1 The tight span is a metric space: the uniform distance of two Katětov functions `f, g`
is at most `f p + g p` for any point `p`, hence finite. -/
noncomputable instance : MetricSpace (TightSpan X) :=
  letI : EMetricSpace (TightSpan X) := by unfold TightSpan; infer_instance
  EMetricSpace.toMetricSpace fun f g => by
    have key : ∃ C : ℝ, ∀ x, |UniformFun.toFun f.1 x - UniformFun.toFun g.1 x| ≤ C := by
      rcases isEmpty_or_nonempty X with hX | ⟨⟨p⟩⟩
      · exact ⟨0, fun x => isEmptyElim x⟩
      · refine ⟨UniformFun.toFun f.1 p + UniformFun.toFun g.1 p, fun x => abs_le.2 ⟨?_, ?_⟩⟩
        · have h1 := f.2.1.1 x p
          have h2 := (g.2.1.2.dist_le_mul x p)
          rw [Real.dist_eq, NNReal.coe_one, one_mul] at h2
          linarith [(abs_le.1 h2).2]
        · have h1 := g.2.1.1 x p
          have h2 := (f.2.1.2.dist_le_mul x p)
          rw [Real.dist_eq, NNReal.coe_one, one_mul] at h2
          linarith [(abs_le.1 h2).2]
    obtain ⟨C, hC⟩ := key
    refine ne_top_of_le_ne_top (ENNReal.ofReal_ne_top (r := C)) ?_
    show edist f.1 g.1 ≤ _
    refine UniformFun.edist_le.2 fun x => ?_
    rw [edist_dist, Real.dist_eq]
    exact ENNReal.ofReal_le_ofReal (hC x)

/-- 4.1 The extremal function represented by a point of the tight span. -/
noncomputable def toFun (f : TightSpan X) : X → ℝ :=
  UniformFun.toFun (f : {f : X →ᵤ ℝ // IsKatetov (UniformFun.toFun f) ∧
    IsExtremal (UniformFun.toFun f)}).1

/-- 4.1 A point of the tight span is read as the extremal function it represents. -/
noncomputable instance : CoeFun (TightSpan X) (fun _ => X → ℝ) :=
  ⟨toFun⟩

/-- 4.1 The embedding of `X` into its tight span, sending `p` to the distance function
`x ↦ dist x p`: it is `1`-Lipschitz and admissible by the triangle inequality, and it is
extremal, since an admissible `g ≤ dist · p` has `g p ≤ 0`, hence
`g x ≥ dist x p - g p ≥ dist x p`. -/
noncomputable def embed (p : X) : TightSpan X :=
  ⟨UniformFun.ofFun fun x => dist x p,
    ⟨fun x y => by simpa [dist_comm] using dist_triangle x p y, LipschitzWith.dist_left p⟩,
    ⟨fun x y => by simpa [dist_comm] using dist_triangle x p y, fun g hg hle x => by
      have h1 := hg p x
      have h2 : g p ≤ 0 := by simpa using hle p
      show dist x p ≤ g x
      linarith [dist_comm p x]⟩⟩

end TightSpan

/-- 4.1 The tight span carries the supremum distance. -/
theorem TightSpan.dist_eq_iSup (f g : TightSpan X) : dist f g = ⨆ x, |f x - g x| := by
  sorry

/-- 4.1 The distance from a point `f` of the tight span to the embedded point `embed p` is the
value `f p`. -/
theorem TightSpan.dist_embed (f : TightSpan X) (p : X) : dist f (TightSpan.embed p) = f p := by
  sorry

/-- 4.1 The embedding of `X` into its tight span preserves distances. -/
theorem TightSpan.isometry_embed : Isometry (TightSpan.embed (X := X)) := by
  sorry

/-- 4.2 Isbell's theorem: the tight span of every pseudometric space is hyperconvex. -/
theorem hyperconvex_tightSpan : Hyperconvex (TightSpan X) := by
  sorry

/-- 4.3 An isometric map `e : X → E` into a metric space is an *injective envelope* when `E` is
hyperconvex and no hyperconvex subspace of `E` containing `e '' X`, other than `E`, exists. -/
def IsInjectiveEnvelope {X : Type*} {E : Type*} [PseudoMetricSpace X] [MetricSpace E]
    (e : X → E) : Prop :=
  Isometry e ∧ Hyperconvex E ∧ ∀ S : Set E, range e ⊆ S → Hyperconvex S → S = univ

/-- 4.3 The embedding of `X` into its tight span is an injective envelope, and a `1`-Lipschitz
self-map of the tight span that fixes every point `embed x` is the identity. -/
theorem isInjectiveEnvelope_embed :
    IsInjectiveEnvelope (TightSpan.embed (X := X)) ∧
      ∀ L : TightSpan X → TightSpan X, LipschitzWith 1 L →
        (∀ x, L (TightSpan.embed x) = TightSpan.embed x) → L = id := by
  sorry

/-- 4.4 Uniqueness of the injective envelope: for every injective envelope `e : X → E`, in any
universe, exactly one isometry of the tight span onto `E` carries `embed x` to `e x`. -/
theorem IsInjectiveEnvelope.existsUnique_isometryEquiv {E : Type v} [MetricSpace E] {e : X → E}
    (he : IsInjectiveEnvelope e) :
    ∃! ι : TightSpan X ≃ᵢ E, ∀ x, ι (TightSpan.embed x) = e x := by
  sorry

/-- 4.5 A pseudometric space is `δ`-hyperbolic, in the four-point form, when
`dist w x + dist y z ≤ max (dist w y + dist x z) (dist x y + dist w z) + δ` for all points. -/
def IsFourPointHyperbolic (δ : ℝ) (Y : Type*) [PseudoMetricSpace Y] : Prop :=
  ∀ w x y z : Y, dist w x + dist y z ≤ max (dist w y + dist x z) (dist x y + dist w z) + δ

/-- 4.5 For `δ ≥ 0`, the tight span of a `δ`-hyperbolic space is `δ`-hyperbolic, and if the space
is nonempty and geodesic, every point of the tight span is within `δ + ε` of the embedded space,
for every `ε > 0`. -/
theorem isFourPointHyperbolic_tightSpan {δ : ℝ} (hδ : 0 ≤ δ) (hX : IsFourPointHyperbolic δ X) :
    IsFourPointHyperbolic δ (TightSpan X) ∧
      (Nonempty X → TauCeti.IsGeodesicSpace X →
        ∀ f : TightSpan X, ∀ ε > 0, ∃ x : X, dist f (TightSpan.embed x) ≤ δ + ε) := by
  sorry

end TightSpan

end TauCetiRoadmap.InjectiveMetricSpacesAndTightSpans
