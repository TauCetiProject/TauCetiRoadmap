module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import TauCeti.Analysis.Normed.Ring.UnitBall
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperUnitriangular.Basic
public import TauCeti.Topology.MetricSpace.SphericallyComplete

/-!
# Resolution in positive characteristic, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, with the
few definitions needed to state them:

* a frame gap excludes strictly decreasing chains of subfields, `not_strictAnti_of_frame_gap`
  (README 4.3);
* algebraic frames with integral ratio, `exists_algebraic_frame` and
  `exists_algebraic_frame_of_isAlgClosed` (README 5.4(a) and (b));
* the deep statement through which 5.4 is reached, integral frame ratios over a relatively
  separably closed subfield, `norm_frame_ratio_le_one` (README 4.2).

A roadmap file cannot import another, so the notions of ResolutionInPositiveCharacteristicPartIV
that these statements use are restated here under names of this roadmap: the frame norm
`frameNorm` (its §1.2), p-sums `pSum`, p-spanning families `IsPSpanning`, p-bases of a subfield
with bounded distortion `IsPBasisOfDistortionLE` and orthonormal p-bases `IsOrthonormalPBasis`
(its §3.1, with DerivedDeRhamCohomology §0.23), frame actions `FrameAction` (its §5.1), and wound
stabilisers and wound reduction `FrameAction.WoundStabilizer`, `FrameAction.WoundReduction` (its
§5.2). Separated branches `HasSeparatedBranches` are README 3.1. Frames are Tau Ceti's
`TauCeti.upperUnitriangularGroup (Fin n) R`, a ring map acting through
`TauCeti.UpperUnitriangularGroup.map`; the residue ring of an ultrametric normed ring `R` is the
quotient of Tau Ceti's `Subring.unitClosedBall R` by `TauCeti.unitBallIdeal R`. A p-sum is indexed
by exponents `e : κ → Fin p`, the form of Tau Ceti's `TauCeti.pMonomial` over a finite index set.

Three headline theorems of the README are not statable at the pins, and nothing is stated in
their place:

* the factorisation of a transported frame (README 8.4). Bounded series are at the pins (Tau
  Ceti's `PowerSeries.HasGaussNorm.subring D 1`, a normed commutative ring), and a motion with
  trivial reduction (ResolutionInPositiveCharacteristicPartIV §2.2) is a condition on a ring map
  into them. But the statement is made through integral additive substitutions with their twisted
  maps, coordinates and polynomial rings (README 6.1 and 6.2), the coefficientwise reduction of
  frames over bounded series (ResolutionInPositiveCharacteristicPartIV §2.1), and the polynomial
  translation ratio (README 7.1). None of these is at the pins, and stating 8.4 would encode
  Layer 6 and 7.1 of the README here rather than add a few simple definitions;
* the wound reduction of the data of Cartier data (README 10.3) and the frame ratio criterion
  (README 10.4) need defect fields, complete coordinate bases and their Cartier data with the
  Plücker frame action (ResolutionInPositiveCharacteristicPartIV §§7.1, 8.1 and 8.3), which are not
  at the pins, besides the notions through which 8.4 is stated.
-/

@[expose] public section

noncomputable section

open TauCeti

namespace TauCetiRoadmap.ResolutionInPositiveCharacteristicPartVI

universe u

/-! ## Notions restated from ResolutionInPositiveCharacteristicPartIV -/

section Frames

/-- The *frame norm* of a frame `g ∈ U_n(R)` over a normed commutative ring
(ResolutionInPositiveCharacteristicPartIV §1.2): the least `r ≥ 1` with `‖g_ij‖ ≤ r^(j − i)` for
all `i < j`, that is `max(1, max_(i<j) ‖g_ij‖^(1/(j − i)))`. -/
def frameNorm {R : Type*} [NormedCommRing R] {n : ℕ} (g : upperUnitriangularGroup (Fin n) R) :
    ℝ :=
  max 1 (⨆ (i : Fin n) (j : Fin n) (_ : i < j),
    ‖((g : GL (Fin n) R) : Matrix (Fin n) (Fin n) R) i j‖ ^ ((1 : ℝ) / ((j : ℕ) - (i : ℕ) : ℕ)))

end Frames

section PBases

variable {M : Type*} {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- The *p-sum* `Σ_e c_e^p x^e` of a finite family `x` with coefficients `c`, over the exponents
`e : κ → Fin p` and the p-monomials `x^e = ∏ x_i^(e_i)` (DerivedDeRhamCohomology §0.23). -/
def pSum [CommRing M] (p : ℕ) (x : κ → M) (c : (κ → Fin p) → M) : M :=
  ∑ e, c e ^ p * ∏ i, x i ^ (e i : ℕ)

/-- A finite family `x` of a field `M` *p-spans* the subfield `K` if every element of `K` is a
p-sum of `x` with coefficients in `K` (DerivedDeRhamCohomology §0.23). -/
def IsPSpanning [Field M] (p : ℕ) (K : Subfield M) (x : κ → M) : Prop :=
  ∀ z ∈ K, ∃ c : (κ → Fin p) → M, (∀ e, c e ∈ K) ∧ pSum p x c = z

/-- A finite family `x` of a normed field `M` is a *p-basis of the subfield `K` of distortion at
most `a`* (ResolutionInPositiveCharacteristicPartIV §3.1): its members are nonzero elements of
`K` that p-span `K`, and every term of a p-sum with coefficients in `K` has norm at most `a` times
the norm of the p-sum. Nonzero members of finite distortion are p-independent, so such a family is
a p-basis of `K`. -/
def IsPBasisOfDistortionLE [NormedField M] (p : ℕ) (K : Subfield M) (x : κ → M) (a : ℝ) :
    Prop :=
  (∀ i, x i ∈ K) ∧ (∀ i, x i ≠ 0) ∧ IsPSpanning p K x ∧
    ∀ c : (κ → Fin p) → M, (∀ e, c e ∈ K) →
      ∀ e, ‖c e ^ p * ∏ i, x i ^ (e i : ℕ)‖ ≤ a * ‖pSum p x c‖

/-- An *orthonormal p-basis* of a normed field `M` (ResolutionInPositiveCharacteristicPartIV
§3.1): a finite p-basis of elements of norm `1` with distortion `1`. -/
def IsOrthonormalPBasis [NormedField M] (p : ℕ) (x : κ → M) : Prop :=
  (∀ i, ‖x i‖ = 1) ∧ IsPBasisOfDistortionLE p ⊤ x 1

end PBases

section Actions

/-- A *frame action* of `U_n` on `ι`-tuples (ResolutionInPositiveCharacteristicPartIV §5.1): a
rank function on `ι` and, for every commutative ring `R`, an action of `U_n(R)` on `R^ι` that is
natural in `R` and triangular, a coordinate moving by an amount that depends only on the
coordinates of smaller rank. -/
structure FrameAction (n : ℕ) (ι : Type*) where
  /-- The rank of a coordinate. -/
  rank : ι → ℕ
  /-- The action of `U_n(R)` on `R^ι`. -/
  act : ∀ {R : Type u} [CommRing R], upperUnitriangularGroup (Fin n) R → (ι → R) → ι → R
  /-- The identity frame acts trivially. -/
  one_act : ∀ {R : Type u} [CommRing R] (x : ι → R), act 1 x = x
  /-- The action of a product is the composite of the actions. -/
  mul_act : ∀ {R : Type u} [CommRing R] (g h : upperUnitriangularGroup (Fin n) R) (x : ι → R),
    act (g * h) x = act g (act h x)
  /-- Naturality: a ring map `f : R → S` carries the action of `g` to that of `f(g)`. -/
  map_act : ∀ {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S)
    (g : upperUnitriangularGroup (Fin n) R) (x : ι → R),
    f ∘ act g x = act (UpperUnitriangularGroup.map f g) (f ∘ x)
  /-- Triangularity: the amount by which a coordinate moves depends only on the coordinates of
  smaller rank. -/
  triangular : ∀ {R : Type u} [CommRing R] (g : upperUnitriangularGroup (Fin n) R)
    (x y : ι → R) (i : ι), (∀ j, rank j < rank i → x j = y j) →
    act g x i - x i = act g y i - y i

namespace FrameAction

variable {n : ℕ} {ι : Type*}

/-- A tuple `x ∈ R^ι` has *wound stabiliser* for a frame action
(ResolutionInPositiveCharacteristicPartIV §5.2) if every frame `g` over `R[X]` with `g(0) = 1`
that fixes `x`, read as constant polynomials, is `1`. -/
def WoundStabilizer (U : FrameAction.{u} n ι) {R : Type u} [CommRing R] (x : ι → R) : Prop :=
  ∀ g : upperUnitriangularGroup (Fin n) (Polynomial R),
    UpperUnitriangularGroup.map (Polynomial.evalRingHom 0) g = 1 →
      U.act g (fun i ↦ Polynomial.C (x i)) = (fun i ↦ Polynomial.C (x i)) → g = 1

/-- A tuple `x` over an ultrametric normed commutative ring with `‖1‖ = 1` has *wound reduction*
(ResolutionInPositiveCharacteristicPartIV §5.2) if it is integral and its residue tuple in the
residue ring `O_R / O_R°°` has wound stabiliser. -/
def WoundReduction (U : FrameAction.{u} n ι) {R : Type u} [NormedCommRing R]
    [IsUltrametricDist R] [NormOneClass R] (x : ι → R) : Prop :=
  ∃ hx : ∀ i, ‖x i‖ ≤ 1, U.WoundStabilizer fun i ↦
    Ideal.Quotient.mk (unitBallIdeal R) ⟨x i, Subring.mem_unitClosedBall.mpr (hx i)⟩

end FrameAction

end Actions

/-! ## Layer 3: Branch distances -/

/-- A frame `g` over a normed field `D` has *separated branches over the subfield `C` with gap
`Δ`* (README 3.1) if any two contractive ring maps `σ, τ` of `D` into an ultrametric normed field
that agree on `C` and have `‖σ(g)/τ(g)‖ < Δ` are equal. -/
def HasSeparatedBranches {D : Type u} [NormedField D] (C : Subfield D) {n : ℕ}
    (g : upperUnitriangularGroup (Fin n) D) (Δ : ℝ) : Prop :=
  ∀ (T : Type u) [NormedField T] [IsUltrametricDist T] (σ τ : D →+* T),
    (∀ x, ‖σ x‖ ≤ ‖x‖) → (∀ x, ‖τ x‖ ≤ ‖x‖) → (∀ x ∈ C, σ x = τ x) →
      frameNorm (UpperUnitriangularGroup.map σ g * (UpperUnitriangularGroup.map τ g)⁻¹) < Δ →
        σ = τ

/-! ## Layer 4: Frame ratios under pairs of embeddings -/

/-- **Integral frame ratios over a relatively separably closed subfield** (README 4.2). Let `M`
be complete, ultrametric, of characteristic `p`, with all radii and infinite residue field; `H` a
complete subfield containing every element of `M` separable over it; `x` a finite family of `H`
that p-spans `H` and is an orthonormal p-basis of `M`; `y` a finite tuple over `H`; and `g` a frame
over `M` with `g·y` of wound reduction for a frame action `U`. Then `‖f(g)/f′(g)‖ ≤ 1` for all
contractive ring maps `f, f′` of `M` into a complete, algebraically closed, ultrametric normed
field that agree on `H`. -/
theorem norm_frame_ratio_le_one {M : Type u} [NormedField M] [IsUltrametricDist M]
    [CompleteSpace M] (p : ℕ) [Fact p.Prime] [CharP M p]
    (hMr : ∀ r : ℝ, 0 < r → ∃ z : M, ‖z‖ = r)
    (hMκ : Infinite (Subring.unitClosedBall M ⧸ unitBallIdeal M))
    (H : Subfield M) (hH : IsComplete (H : Set M)) (hHsep : ∀ z : M, IsSeparable H z → z ∈ H)
    {κ : Type*} [Fintype κ] [DecidableEq κ] (x : κ → M) (hxH : ∀ i, x i ∈ H)
    (hxs : IsPSpanning p H x) (hxo : IsOrthonormalPBasis p x)
    {n : ℕ} {ι : Type*} [Finite ι] (U : FrameAction.{u} n ι) (y : ι → M) (hy : ∀ i, y i ∈ H)
    (g : upperUnitriangularGroup (Fin n) M) (hg : U.WoundReduction (U.act g y))
    (T : Type u) [NormedField T] [IsUltrametricDist T] [CompleteSpace T] [IsAlgClosed T]
    (f f' : M →+* T) (hf : ∀ z, ‖f z‖ ≤ ‖z‖) (hf' : ∀ z, ‖f' z‖ ≤ ‖z‖)
    (hff' : ∀ z ∈ H, f z = f' z) :
    frameNorm (UpperUnitriangularGroup.map f g * (UpperUnitriangularGroup.map f' g)⁻¹) ≤ 1 :=
  sorry

/-- **A frame gap excludes strictly decreasing chains of subfields** (README 4.3). Let `Z` be a
complete, algebraically closed, ultrametric normed field of characteristic `p`; `D` a complete
subfield of `Z` with all radii and infinite residue field; `H` and `C_0, C_1, …` complete
subfields of `D` with `H ⊆ C_i`, `D` finite-dimensional and separable over every `C_i`; `z` a
finite orthonormal p-basis of `D`; and `b` a finite family of `H` that p-spans `H` such that for
every `a > 1`, for all large `i`, `b` is a p-basis of `C_i` of distortion at most `a`. Let `y` be a
finite tuple over `H` and `g` a frame over `D` with `g·y` of wound reduction for a frame action
`U`, with separated branches over every `C_i` with a gap `Δ > 1`. Then `(C_i)` is not strictly
decreasing. -/
theorem not_strictAnti_of_frame_gap {Z : Type u} [NormedField Z] [IsUltrametricDist Z]
    [CompleteSpace Z] [IsAlgClosed Z] (p : ℕ) [Fact p.Prime] [CharP Z p]
    (D : Subfield Z) (H : Subfield D) (C : ℕ → Subfield D)
    (hD : IsComplete (D : Set Z)) (hH : IsComplete (H : Set D))
    (hC : ∀ i, IsComplete (C i : Set D)) (hHC : ∀ i, H ≤ C i)
    (hDr : ∀ r : ℝ, 0 < r → ∃ w : D, ‖w‖ = r)
    (hDκ : Infinite (Subring.unitClosedBall D ⧸ unitBallIdeal D))
    (hfin : ∀ i, FiniteDimensional (C i) D) (hsep : ∀ i, Algebra.IsSeparable (C i) D)
    {κ : Type*} [Fintype κ] [DecidableEq κ] (z : κ → D) (hz : IsOrthonormalPBasis p z)
    {β : Type*} [Fintype β] [DecidableEq β] (b : β → D) (hbH : ∀ k, b k ∈ H)
    (hb : IsPSpanning p H b)
    (hbC : ∀ a : ℝ, 1 < a → ∀ᶠ i in Filter.atTop, IsPBasisOfDistortionLE p (C i) b a)
    {n : ℕ} {ι : Type*} [Finite ι] (U : FrameAction.{u} n ι) (y : ι → D) (hy : ∀ i, y i ∈ H)
    (g : upperUnitriangularGroup (Fin n) D) (hg : U.WoundReduction (U.act g y))
    (Δ : ℝ) (hΔ : 1 < Δ) (hgap : ∀ i, HasSeparatedBranches (C i) g Δ) :
    ¬ StrictAnti C :=
  sorry

/-! ## Layer 5: Confinement and algebraic frames -/

/-- **Algebraic frames with integral ratio** (README 5.4(a)). Let `D` be spherically complete and
ultrametric with all radii and infinite residue field, `M` complete, ultrametric, of
characteristic `p`, `f : D → M` a contractive ring map, `b` a finite family p-spanning `D`, `x` a
finite orthonormal p-basis of `M` containing every `f(b_k)`, and `H` the subfield generated by
`f(D)` and `x`. If `y` is a finite tuple over `H` and `g` a frame over `M` with `g·y` of wound
reduction for a frame action `U`, some frame `g′` over `M` has `‖g′/g‖ ≤ 1` and all entries
algebraic over `H`. -/
theorem exists_algebraic_frame {D : Type*} {M : Type u} [NormedField D] [IsUltrametricDist D]
    [SphericallyCompleteSpace D] [NormedField M] [IsUltrametricDist M] [CompleteSpace M]
    (p : ℕ) [Fact p.Prime] [CharP M p]
    (hDr : ∀ r : ℝ, 0 < r → ∃ w : D, ‖w‖ = r)
    (hDκ : Infinite (Subring.unitClosedBall D ⧸ unitBallIdeal D))
    (f : D →+* M) (hf : ∀ w, ‖f w‖ ≤ ‖w‖)
    {β : Type*} [Fintype β] [DecidableEq β] (b : β → D) (hb : IsPSpanning p ⊤ b)
    {κ : Type*} [Fintype κ] [DecidableEq κ] (x : κ → M) (hx : IsOrthonormalPBasis p x)
    (hbx : ∀ k, ∃ i, f (b k) = x i)
    {n : ℕ} {ι : Type*} [Finite ι] (U : FrameAction.{u} n ι) (y : ι → M)
    (hy : ∀ i, y i ∈ Subfield.closure (Set.range f ∪ Set.range x))
    (g : upperUnitriangularGroup (Fin n) M) (hg : U.WoundReduction (U.act g y)) :
    ∃ g' : upperUnitriangularGroup (Fin n) M, frameNorm (g' * g⁻¹) ≤ 1 ∧
      ∀ i j, IsAlgebraic (Subfield.closure (Set.range f ∪ Set.range x))
        (((g' : GL (Fin n) M) : Matrix (Fin n) (Fin n) M) i j) :=
  sorry

/-- **Algebraic frames over an algebraically closed field** (README 5.4(b)). If `M` is complete,
ultrametric, algebraically closed and of characteristic `p`, `H` a subfield with all radii, `y` a
finite tuple over `H` and `g` a frame over `M` with `g·y` of wound reduction for a frame action
`U`, some frame `g′` over `M` has `‖g′/g‖ ≤ 1` and all entries algebraic over `H`. -/
theorem exists_algebraic_frame_of_isAlgClosed {M : Type u} [NormedField M] [IsUltrametricDist M]
    [CompleteSpace M] [IsAlgClosed M] (p : ℕ) [Fact p.Prime] [CharP M p]
    (H : Subfield M) (hHr : ∀ r : ℝ, 0 < r → ∃ w ∈ H, ‖w‖ = r)
    {n : ℕ} {ι : Type*} [Finite ι] (U : FrameAction.{u} n ι) (y : ι → M) (hy : ∀ i, y i ∈ H)
    (g : upperUnitriangularGroup (Fin n) M) (hg : U.WoundReduction (U.act g y)) :
    ∃ g' : upperUnitriangularGroup (Fin n) M, frameNorm (g' * g⁻¹) ≤ 1 ∧
      ∀ i j, IsAlgebraic H (((g' : GL (Fin n) M) : Matrix (Fin n) (Fin n) M) i j) :=
  sorry

end TauCetiRoadmap.ResolutionInPositiveCharacteristicPartVI
