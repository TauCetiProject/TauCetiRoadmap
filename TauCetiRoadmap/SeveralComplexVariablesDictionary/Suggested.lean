module

public import Mathlib.Analysis.Analytic.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Add
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Manifold.Diffeomorph
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Geometry.Manifold.MFDeriv.Defs
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Invertible
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Homeomorph.Defs
public import TauCeti.Analysis.Complex.Conformal.Hyperbolic.Distance
public import TauCeti.Geometry.Manifold.FiberBundle.MapFiber
public import TauCeti.Geometry.Manifold.RegularValue.Level.Basic
public import TauCeti.Topology.CWComplex.Classical.FiniteCWType

/-!
# Several complex variables, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, with the
few definitions they need.

Stated here:

* Layer 3, the Kobayashi pseudodistance (README §3.1), defined on a complex manifold through
  chains of holomorphic discs (`HolomorphicDiscChain`, `kobayashiPseudodist`) and Tau Ceti's
  Poincaré distance `TauCeti.hyperbolicDist`: it is the largest extended pseudodistance that every
  holomorphic disc contracts (`isGreatest_kobayashiPseudodist`), every holomorphic map contracts
  it (`kobayashiPseudodist_map_le`), and on the polydisc it is the largest of the Poincaré
  distances of the coordinates (`kobayashiPseudodist_polydisc`).
* Layer 3, the Shilov boundary (README §3.5): closed boundaries and the Shilov boundary of a set
  of continuous functions on a compact space (`IsClosedBoundary`, `shilovBoundary`);
  Shilov's theorem that for a subalgebra of `C(K, ℂ)` separating points the Shilov boundary is
  itself a closed boundary (`isClosedBoundary_shilovBoundary`); and, for a bounded domain `D` of
  `ℂⁿ` with `n ≥ 1`, the inclusion of the Shilov boundary of the algebra `A(D)`
  (`boundedDomainAlgebra`) in the topological boundary of `D`
  (`shilovBoundary_boundedDomainAlgebra_subset_frontier`).
* Layer 4: the conic structure of a complex analytic set germ (README §4.2, `conicStructure`),
  and two of Milnor's theorems on the Milnor fibre of a holomorphic germ, read in a chart
  (README §4.3): its diffeomorphism type does not depend on the radii nor on the chart, for the
  smooth structure of a regular level (`milnorFibre_diffeomorph`), and it has the homotopy type
  of a finite CW complex (`milnorFibre_finiteCWType`), so that its Euler characteristic
  `TauCeti.eulerChar` is defined.
* Layer 4, Milnor's fibration theorem in Milnor's form (README §4.4,
  `milnorFibration_sphere`): for a germ `f` vanishing at `0`, the map `f/|f|` on a small sphere
  off the zero set of `f` is a smooth locally trivial fibration over the circle, read on the unit
  sphere, in the sense of Tau Ceti's smooth atlases of trivializations of a map
  (`TauCeti.MapFiber.Atlas.IsContMDiff`).

Not statable at the pins:

* Layer 1 (README §§1.2–1.10): the projectivized cotangent bundle as a complex contact manifold,
  the sheaves of formal and convergent microdifferential operators with their symbol calculus and
  the invertibility of operators with nowhere vanishing principal symbol, Kashiwara's theorem on
  the existence and uniqueness of the microdifferential algebroid of a complex contact manifold,
  the local existence of quantized contact transformations, the uniqueness of the WKB algebroid
  of a holomorphic symplectic manifold, and the comparison of holonomy with algebraic `D`-modules.
  The pins have the cotangent bundle of a manifold (Tau Ceti's `TauCeti.CotangentBundle`, which for
  a complex model is `T*X`), but no projectivization of a holomorphic vector bundle, no complex
  contact structure (Tau Ceti's contact distributions are real), no sheaf of microdifferential
  operators and no stack of `ℂ`-linear categories (algebroid); Mathlib's
  `CategoryTheory.Pseudofunctor.IsStack` carries no linear structure.
* Layer 4, the transversality of small spheres and the independence of the diffeomorphism type of
  the link and of its contact structure (README §4.2), stated for every germ of pure dimension
  with at most an isolated singular point: they need the smooth structure of the regular locus of
  a complex analytic set, which the pins lack. The atlas of a regular level reaches only a germ
  presented as a regular level of a map, as an isolated hypersurface singularity is off its
  singular point, and the targets are stated for every germ.
* Layer 4, the existence of resolutions of normal surface singularities and the finiteness and
  independence of the geometric genus (README §4.6): the pins have complex spaces
  (`TauCeti.ComplexAnalyticSpace`), sheaf cohomology and higher direct images of abelian sheaves,
  but no singular locus of a complex space, hence no resolution of one (a proper holomorphic map
  from a complex manifold with Hausdorff underlying space that is biholomorphic off the singular
  locus).

The other definitions of the roadmap (Layer 2 and the rest of Layer 3) are README targets: they
are not needed to state a headline theorem. The tube form and the isolated case of Milnor's
fibration theorem (README §4.4), which refine Milnor's form on the closed tube, are README targets
as well.
-/

@[expose] public section

namespace TauCetiRoadmap.SeveralComplexVariablesDictionary

open Metric Set TopologicalSpace
open scoped ContDiff Manifold ENNReal

/-! ## Layer 3: Bounded domains, symmetric domains and boundary geometry -/

/-- README §3.1: a chain of holomorphic discs from `p` to `q` in a complex manifold `M` modelled
on `E`: maps `f i : ℂ → M`, holomorphic on the open unit disc, and points `a i`, `b i` of the
disc with `f 0 (a 0) = p`, `f i (b i) = f (i + 1) (a (i + 1))` and `f k (b k) = q` (Demailly,
*Recent results on the Kobayashi and Green–Griffiths–Lang conjectures*, §1.A, (1.1′)). -/
structure HolomorphicDiscChain (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E]
    (M : Type*) [TopologicalSpace M] [ChartedSpace E M] (p q : M) where
  /-- The chain has `k + 1` discs. -/
  k : ℕ
  /-- The discs. -/
  disc : Fin (k + 1) → ℂ → M
  /-- The point of the `i`-th disc where the chain enters it. -/
  a : Fin (k + 1) → ℂ
  /-- The point of the `i`-th disc where the chain leaves it. -/
  b : Fin (k + 1) → ℂ
  holomorphic : ∀ i, MDifferentiableOn 𝓘(ℂ, ℂ) 𝓘(ℂ, E) (disc i) (ball 0 1)
  a_mem : ∀ i, a i ∈ ball (0 : ℂ) 1
  b_mem : ∀ i, b i ∈ ball (0 : ℂ) 1
  start : disc 0 (a 0) = p
  link : ∀ i : Fin k, disc i.castSucc (b i.castSucc) = disc i.succ (a i.succ)
  finish : disc (Fin.last k) (b (Fin.last k)) = q

/-- README §3.1: the Kobayashi pseudodistance `d_M(p, q) ∈ [0, ∞]` of a complex manifold, the
infimum over the chains of holomorphic discs from `p` to `q` of the sum of the Poincaré
distances `ρ(a i, b i)`; it is `∞` when no chain joins `p` to `q`. The Poincaré distance is Tau
Ceti's `TauCeti.hyperbolicDist`, `ρ(z, w) = artanh (|z − w| / |1 − w̄ z|)`. -/
noncomputable def kobayashiPseudodist (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E]
    {M : Type*} [TopologicalSpace M] [ChartedSpace E M] (p q : M) : ℝ≥0∞ :=
  ⨅ c : HolomorphicDiscChain E M p q,
    ENNReal.ofReal (∑ i, TauCeti.hyperbolicDist (c.a i) (c.b i))

/-- README §3.1: the Kobayashi pseudodistance is an extended pseudodistance that every holomorphic
disc contracts for the Poincaré distance, and it is the largest such: every extended
pseudodistance `δ` on `M` with `δ (f a) (f b) ≤ ρ(a, b)` for all holomorphic discs `f` and all
points `a`, `b` of the disc satisfies `δ ≤ d_M`, by the triangle inequality along chains (the
definition is Demailly, *Recent results on the Kobayashi and Green–Griffiths–Lang conjectures*,
§1.A, (1.1′′)). -/
theorem isGreatest_kobayashiPseudodist {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {M : Type*} [TopologicalSpace M] [ChartedSpace E M] :
    IsGreatest
      {δ : M → M → ℝ≥0∞ | (∀ x, δ x x = 0) ∧ (∀ x y, δ x y = δ y x) ∧
        (∀ x y z, δ x z ≤ δ x y + δ y z) ∧
        ∀ f : ℂ → M, MDifferentiableOn 𝓘(ℂ, ℂ) 𝓘(ℂ, E) f (ball 0 1) →
          ∀ a ∈ ball (0 : ℂ) 1, ∀ b ∈ ball (0 : ℂ) 1,
            δ (f a) (f b) ≤ ENNReal.ofReal (TauCeti.hyperbolicDist a b)}
      (kobayashiPseudodist E (M := M)) := by
  sorry

/-- README §3.1: holomorphic maps between complex manifolds do not increase the Kobayashi
pseudodistance, `d_N(F p, F q) ≤ d_M(p, q)` (Demailly, (1.4)). -/
theorem kobayashiPseudodist_map_le {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [NormedAddCommGroup E'] [NormedSpace ℂ E'] {M N : Type*} [TopologicalSpace M]
    [ChartedSpace E M] [TopologicalSpace N] [ChartedSpace E' N] {F : M → N}
    (hF : MDifferentiable 𝓘(ℂ, E) 𝓘(ℂ, E') F) (p q : M) :
    kobayashiPseudodist E' (F p) (F q) ≤ kobayashiPseudodist E p q := by
  sorry

/-- README §3.1: on the polydisc `Δⁿ`, the open unit ball of `ℂⁿ` for the supremum norm, the
Kobayashi pseudodistance is the largest of the Poincaré distances of the coordinates. For
`n = 1` this is `d_Δ = ρ`, and for `n = 2` the bidisc formula. -/
theorem kobayashiPseudodist_polydisc (n : ℕ)
    (z w : (⟨ball 0 1, isOpen_ball⟩ : TopologicalSpace.Opens (Fin n → ℂ))) :
    kobayashiPseudodist (Fin n → ℂ) z w =
      ⨆ i, ENNReal.ofReal (TauCeti.hyperbolicDist ((z : Fin n → ℂ) i) ((w : Fin n → ℂ) i)) := by
  sorry

/-- README §3.5: a closed boundary of a set `A` of continuous functions on `K` is a closed subset
of `K` on which every function of `A` attains the maximum of its modulus on `K`. -/
def IsClosedBoundary {K : Type*} [TopologicalSpace K] (A : Set C(K, ℂ)) (S : Set K) : Prop :=
  IsClosed S ∧ ∀ f ∈ A, ∃ x ∈ S, ∀ y, ‖f y‖ ≤ ‖f x‖

/-- README §3.5: the Shilov boundary of `A`, the intersection of all closed boundaries. -/
def shilovBoundary {K : Type*} [TopologicalSpace K] (A : Set C(K, ℂ)) : Set K :=
  ⋂₀ {S | IsClosedBoundary A S}

/-- README §3.5, Shilov's theorem: for a nonempty compact Hausdorff space `K` and a subalgebra
`A` of `C(K, ℂ)` separating the points of `K` (a uniform algebra, for instance), the Shilov
boundary is itself a closed boundary, hence the smallest one (Choi–Jung, *Boundaries for
Gelfand transform images of Banach algebras of holomorphic functions*, §2, after Shilov). -/
theorem isClosedBoundary_shilovBoundary {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [Nonempty K] (A : Subalgebra ℂ C(K, ℂ)) (hA : A.SeparatesPoints) :
    IsClosedBoundary (A : Set C(K, ℂ)) (shilovBoundary (A : Set C(K, ℂ))) := by
  sorry

/-- README §3.5: for a set `D ⊆ ℂⁿ`, the algebra `A(D)` of the continuous functions on the
closure of `D` that agree there with a function holomorphic on `D`. For an open `D` these are the
functions continuous on `D̄` and holomorphic on `D`. -/
def boundedDomainAlgebra {n : ℕ} (D : Set (EuclideanSpace ℂ (Fin n))) :
    Subalgebra ℂ C(closure D, ℂ) where
  carrier := {f | ∃ g : EuclideanSpace ℂ (Fin n) → ℂ, DifferentiableOn ℂ g D ∧
    ∀ x : closure D, g x = f x}
  mul_mem' := by
    rintro f₁ f₂ ⟨g₁, hg₁, h₁⟩ ⟨g₂, hg₂, h₂⟩
    exact ⟨g₁ * g₂, hg₁.mul hg₂, fun x => by simp [h₁ x, h₂ x]⟩
  add_mem' := by
    rintro f₁ f₂ ⟨g₁, hg₁, h₁⟩ ⟨g₂, hg₂, h₂⟩
    exact ⟨g₁ + g₂, hg₁.add hg₂, fun x => by simp [h₁ x, h₂ x]⟩
  algebraMap_mem' c := ⟨fun _ => c, differentiableOn_const c, fun x => by simp⟩

/-- README §3.5: for a bounded domain `D ⊆ ℂⁿ` with `n ≥ 1`, the Shilov boundary of `A(D)` lies in
the topological boundary `∂D`, by the maximum modulus principle. (Kim, *Rationality of proper
holomorphic maps between bounded symmetric domains of the first kind*, §§1 and 2.1, uses the name
Shilov boundary for the closed boundary orbit of a bounded symmetric domain.) -/
theorem shilovBoundary_boundedDomainAlgebra_subset_frontier {n : ℕ} (hn : 1 ≤ n)
    {D : Set (EuclideanSpace ℂ (Fin n))} (hDo : IsOpen D) (hDc : IsConnected D)
    (hDb : Bornology.IsBounded D) :
    shilovBoundary (boundedDomainAlgebra D : Set C(closure D, ℂ)) ⊆
      {x | (x : EuclideanSpace ℂ (Fin n)) ∈ frontier D} := by
  sorry

/-! ## Layer 4: Isolated hypersurface singularities, links and Milnor fibrations -/

/-- README §4.2, the conic structure theorem (Milnor for an isolated singular point,
Burghelea–Verona in general): let `V ⊆ ℂᴺ` be the common zero set of finitely many functions
holomorphic near `0` and vanishing at `0`. For every small `ε > 0` there is a homeomorphism of the
closed ball `B̄_ε` onto itself carrying `V ∩ B̄_ε` onto the cone over the link `L = V ∩ S_ε`, the
union of `0` and the segments from `0` to the points of `L` (Seade, *On Milnor's fibration theorem
and its offspring after 50 years*, Theorems 3.1 and 3.2 (2)). -/
theorem conicStructure {N k : ℕ} (g : Fin k → EuclideanSpace ℂ (Fin N) → ℂ)
    (hg : ∀ i, AnalyticAt ℂ (g i) 0) (hg0 : ∀ i, g i 0 = 0) :
    ∃ ε₀ > 0, ∀ ε, 0 < ε → ε ≤ ε₀ →
      ∃ Φ : closedBall (0 : EuclideanSpace ℂ (Fin N)) ε ≃ₜ closedBall 0 ε,
        Φ '' {x : closedBall (0 : EuclideanSpace ℂ (Fin N)) ε | ∀ i, g i x = 0} =
          {x : closedBall (0 : EuclideanSpace ℂ (Fin N)) ε | (x : EuclideanSpace ℂ (Fin N)) = 0 ∨
            ∃ t ∈ Icc (0 : ℝ) 1, ∃ z ∈ sphere (0 : EuclideanSpace ℂ (Fin N)) ε,
              (∀ i, g i z = 0) ∧ (x : EuclideanSpace ℂ (Fin N)) = (t : ℂ) • z} := by
  sorry

/-- README §4.3, Milnor's theorem on the independence of the diffeomorphism type of the Milnor
fibre, read in a chart. Let `f` be holomorphic near a point `x` of `ℂⁿ⁺¹`, and let `φ` be a
holomorphic map near `x'` with `φ x' = x` and invertible derivative at `x'` (a change of chart).
For small radii `ε`, `ε'` there is `δ₀ > 0` such that for `0 < |δ|, |δ'| < δ₀` the value
`f x + δ` of `f` on the ball `B_ε(x)` and the value `f (φ x') + δ'` of `f ∘ φ` on `B_ε'(x')` are
regular, so that the Milnor fibres `B_ε(x) ∩ f⁻¹(f x + δ)` and `B_ε'(x') ∩ (f ∘ φ)⁻¹(f (φ x') + δ')`
are smooth manifolds of real dimension `2n` for Tau Ceti's regular-level atlases
`TauCeti.regularLevelChartedSpace` (the charted-space structures `c₁`, `c₂`), and these two
manifolds are diffeomorphic. With `φ` the
identity this is the independence of `ε` and `δ` (Seade, *On Milnor's fibration theorem and its
offspring after 50 years*, §4, the proof of Theorem 4.2 and the paragraph after it). -/
theorem milnorFibre_diffeomorph {n : ℕ} (f : EuclideanSpace ℂ (Fin (n + 1)) → ℂ)
    (x : EuclideanSpace ℂ (Fin (n + 1))) (hf : AnalyticAt ℂ f x)
    (φ : EuclideanSpace ℂ (Fin (n + 1)) → EuclideanSpace ℂ (Fin (n + 1)))
    (x' : EuclideanSpace ℂ (Fin (n + 1))) (hφ : AnalyticAt ℂ φ x') (hφx : φ x' = x)
    (hφ' : (fderiv ℂ φ x').IsInvertible) :
    ∃ ε₀ > 0, ∀ ε ε', 0 < ε → ε < ε₀ → 0 < ε' → ε' < ε₀ → ∃ δ₀ > 0, ∀ δ δ' : ℂ,
      δ ≠ 0 → ‖δ‖ < δ₀ → δ' ≠ 0 → ‖δ'‖ < δ₀ →
      ∃ (h₁ : ∀ y : (⟨ball x ε, isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))),
          f y = f x + δ → ContMDiffAt 𝓘(ℝ, EuclideanSpace ℂ (Fin (n + 1))) 𝓘(ℝ, ℂ) 1
            (fun y : (⟨ball x ε, isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) ↦
              f y) y)
        (r₁ : TauCeti.IsRegularValue 𝓘(ℝ, EuclideanSpace ℂ (Fin (n + 1))) 𝓘(ℝ, ℂ)
          (fun y : (⟨ball x ε, isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) ↦ f y)
          (f x + δ))
        (h₂ : ∀ y : (⟨ball x' ε', isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))),
          f (φ y) = f (φ x') + δ' → ContMDiffAt 𝓘(ℝ, EuclideanSpace ℂ (Fin (n + 1))) 𝓘(ℝ, ℂ) 1
            (fun y : (⟨ball x' ε', isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) ↦
              f (φ y)) y)
        (r₂ : TauCeti.IsRegularValue 𝓘(ℝ, EuclideanSpace ℂ (Fin (n + 1))) 𝓘(ℝ, ℂ)
          (fun y : (⟨ball x' ε', isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) ↦
            f (φ y)) (f (φ x') + δ')),
        ∀ [c₁ : ChartedSpace (Fin (2 * n) → ℝ)
            {y : (⟨ball x ε, isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) //
              f y = f x + δ}]
          [c₂ : ChartedSpace (Fin (2 * n) → ℝ)
            {y : (⟨ball x' ε', isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) //
              f (φ y) = f (φ x') + δ'}],
          c₁ = TauCeti.regularLevelChartedSpace h₁ r₁ (n := 2 * n) (by
            rw [finrank_real_of_complex, finrank_euclideanSpace_fin, Complex.finrank_real_complex]
            omega) →
          c₂ = TauCeti.regularLevelChartedSpace h₂ r₂ (n := 2 * n) (by
            rw [finrank_real_of_complex, finrank_euclideanSpace_fin, Complex.finrank_real_complex]
            omega) →
          Nonempty (Diffeomorph 𝓘(ℝ, Fin (2 * n) → ℝ) 𝓘(ℝ, Fin (2 * n) → ℝ)
            {y : (⟨ball x ε, isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) //
              f y = f x + δ}
            {y : (⟨ball x' ε', isOpen_ball⟩ : Opens (EuclideanSpace ℂ (Fin (n + 1)))) //
              f (φ y) = f (φ x') + δ'} ∞) := by
  sorry

/-- README §4.3, Milnor's finiteness theorem, read in a chart: for a function `f` holomorphic near
a point `x` of `ℂⁿ⁺¹`, for every small `ε > 0` there is `δ₀ > 0` such that for `0 < |δ| < δ₀` the
Milnor fibre `B_ε(x) ∩ f⁻¹(f(x) + δ)` has the homotopy type of a finite CW complex, so that its
Euler characteristic `TauCeti.eulerChar` is defined (Seade, §6, after Example 6.1). -/
theorem milnorFibre_finiteCWType {n : ℕ} (f : EuclideanSpace ℂ (Fin (n + 1)) → ℂ)
    (x : EuclideanSpace ℂ (Fin (n + 1))) (hf : AnalyticAt ℂ f x) :
    ∃ ε₀ > 0, ∀ ε, 0 < ε → ε < ε₀ → ∃ δ₀ > 0, ∀ δ : ℂ, δ ≠ 0 → ‖δ‖ < δ₀ →
      TauCeti.FiniteCWType ↥(ball x ε ∩ f ⁻¹' {f x + δ}) := by
  sorry

/-- README §4.4, Milnor's fibration theorem in Milnor's form, read on the unit sphere: let `f` be
holomorphic near `0` in `ℂⁿ⁺¹` with `f 0 = 0`. For every small `ε > 0`, the map
`φ(z) = f(εz)/|f(εz)|` from the open subset of the unit sphere where `f(ε ·)` does not vanish to
the unit circle is a smooth locally trivial fibration whose fibre `F` is a smooth manifold of real
dimension `2n`: it has an atlas of trivializations (Tau Ceti's `TauCeti.MapFiber.Atlas`) that are
diffeomorphisms onto their images (`TauCeti.MapFiber.Atlas.IsContMDiff`). The scaling `z ↦ εz`
carries the unit sphere onto `S_ε` and `φ` onto `f/|f| : S_ε ∖ L_V → S¹`. The instance argument is
the real dimension `2n + 2` of `ℂⁿ⁺¹`, which Mathlib's atlas of the sphere asks for (Seade, *On
Milnor's fibration theorem and its offspring after 50 years*, Theorem 4.1). -/
theorem milnorFibration_sphere {n : ℕ} (f : EuclideanSpace ℂ (Fin (n + 1)) → ℂ)
    (hf : AnalyticAt ℂ f 0) (hf0 : f 0 = 0)
    [Fact (Module.finrank ℝ (EuclideanSpace ℂ (Fin (n + 1))) = 2 * n + 1 + 1)] :
    ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε < ε₀ →
      ∃ (hW : IsOpen {z : sphere (0 : EuclideanSpace ℂ (Fin (n + 1))) 1 |
          f ((ε : ℂ) • (z : EuclideanSpace ℂ (Fin (n + 1)))) ≠ 0})
        (φ : (⟨_, hW⟩ : Opens (sphere (0 : EuclideanSpace ℂ (Fin (n + 1))) 1)) → Circle),
        (∀ z, (φ z : ℂ) =
          f ((ε : ℂ) • ((z : sphere (0 : EuclideanSpace ℂ (Fin (n + 1))) 1) :
            EuclideanSpace ℂ (Fin (n + 1)))) /
          ‖f ((ε : ℂ) • ((z : sphere (0 : EuclideanSpace ℂ (Fin (n + 1))) 1) :
            EuclideanSpace ℂ (Fin (n + 1))))‖) ∧
        ∃ (F : Type) (_ : TopologicalSpace F)
          (_ : ChartedSpace (EuclideanSpace ℝ (Fin (2 * n))) F)
          (_ : IsManifold (𝓡 (2 * n)) ∞ F) (A : TauCeti.MapFiber.Atlas F φ),
          A.IsContMDiff ∞ (𝓡 1) (𝓡 (2 * n)) (𝓡 (2 * n + 1)) := by
  sorry

end TauCetiRoadmap.SeveralComplexVariablesDictionary
