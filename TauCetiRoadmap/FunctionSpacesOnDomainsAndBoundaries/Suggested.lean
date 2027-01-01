module

public import Mathlib
public import TauCeti.Analysis.Sobolev.Wkp.Zero
public import TauCeti.Analysis.Sobolev.Wkp.Restriction
public import TauCeti.Analysis.Sobolev.LipschitzDomain.Trace.Frontier
public import TauCeti.Analysis.Sobolev.LipschitzDomain.GlobalExtension
public import TauCeti.Analysis.Sobolev.LipschitzDomain.RellichKondrachov
public import TauCeti.Analysis.Sobolev.LipschitzDomain.PartitionOfUnity
public import TauCeti.Analysis.Sobolev.LipschitzDomain.SurfaceMeasure.Basic
public import TauCeti.Analysis.Sobolev.Trace.Epigraph.Basic
public import TauCeti.Analysis.Sobolev.Trace.Epigraph.Extension
public import TauCeti.Analysis.Sobolev.Trace.Extension
public import TauCeti.Analysis.Sobolev.W1p.Morrey
public import TauCeti.Analysis.Sobolev.W1p.ChangeOfVariables
public import TauCeti.Analysis.Sobolev.W1p.Density
public import TauCeti.Analysis.Sobolev.Poincare.Wirtinger.W1p
public import TauCeti.Analysis.Sobolev.Embedding
public import TauCeti.Analysis.InnerProductSpace.LaxMilgram
public import TauCeti.MeasureTheory.Integral.SchurTest
public import TauCeti.Analysis.Sobolev.Fractional.Basic
public import TauCeti.Analysis.Sobolev.LipschitzDomain.Trace.Infinity
public import TauCeti.Analysis.FunctionalSpaces.BesovSpace.Basic
public import TauCeti.Analysis.Normed.Interpolation.KFunctional
public import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Map
public import TauCeti.Analysis.Normed.Interpolation.RealMethod.Basic

/-!
# Function spaces on domains and boundaries: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can state, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs and the definitions they need. These are suggested forms;
the README's other statements are targets of the same standing, stated in prose.

Conventions (README, Conventions). The ambient space is `Ambient E = WithLp 2 (ℝ × E)` for a
finite-dimensional real inner product space `E`, the space of Tau Ceti's Lipschitz domains and
trace; the dimension is `d = finrank ℝ E + 1`. Domains are `Opens (Ambient E)` where Sobolev
spaces need them and sets elsewhere. The surface measure is `boundaryMeasure Ω`, the
`finrank ℝ E`-dimensional Euclidean Hausdorff measure on `frontier Ω`, as in
BoundaryIntegralEquationsAndBoundaryElements. Energies and weighted integrals are `ℝ≥0∞`-valued, so
that a divergent integral is `⊤` and not `0`; the distance to the boundary is
`infEDist x Ωᶜ`.

The Gagliardo energy is `TauCeti.slobodeckijEnergy` (OperatorsOnBochnerSpaces §6.3). The
spaces `W^{s,p}(Ω)` and `W^{s,p}(∂Ω)` are stated as sets of `Lᵖ` classes of finite energy; the
linear right inverses of the trace are stated as linear maps on the ambient `Lᵖ` space whose
restriction to the space of finite energy is the bounded right inverse, and their values off that
subspace carry no meaning. Extension operators of every order and exponent are stated as families
indexed by `k` and `p`, with **universality** (`IsUniversalExtension`): members of the family agree
wherever their inputs agree. `IsCkOneDomainWith` restates the `C^{k,1}` domains of PDE §9.1 and
EllipticSystemsAndElasticity §7.1 in chart form, to keep the file self-contained.

Partial forms. `w1p_value_mem_fractionalSobolevSet` states the bounded Lipschitz case of the
first-order embedding, `eLpNorm_le_slobodeckij` the exponent `q = p*_s`,
`eLpNorm_le_boundarySobolev` the case `s p < d − 1` at the exponent `q_s`,
`isCompact_closure_slobodeckij_ball` and `isCompact_closure_boundarySobolev_ball` the case `q = p`,
`isCompactOperator_frontierTrace` the trace into `Lᵖ(σ)`, `frontierTrace_surjective_one` the
surjectivity without the bound, `not_exists_frontierTrace_le_half_one` the failure at `ε = 1/2`,
and `lintegral_div_dist_rpow_le_of_one_lt` the Hardy inequality for `s p > 1` on test functions;
each README item says so.

Stated in the README only, since this file states headlines only: the Banach-space structure of
`W^{s,p}(Ω)` and `W^{s,p}(∂Ω)`; the monotonicity, localization, multipliers, changes of variables
and density of Layers 1 and 2, the `ℝ^d` inequality and the cases `s p ≥ d` of §1.3, the cases
`s p ≥ d − 1` of §2.3, and the agreement at `p = 2` of §2.1; the chart description of §2.2; the
Gårding bound of §4.3; the `C^{j,1}` domains, the normal field and the boundary spaces of order
`s ≥ 1` of §5.1, the higher-order traces of §5.2 and the changes of variables of §5.3 (they need
the normal traces `γ_j` and the boundary spaces of order `s ≥ 1`); the Whitney decomposition of
§6.1 and the deductions of §6.4; the interpolation identities of Layer 7 and §8.2 (they need the
spaces `W^{s,p}(Ω)` as Banach spaces, which this file states as sets) and `H^{1/2}_{00} = H̃^{1/2}`
with its density; the identification of `W^{s,p}(Ω)`, non-integer `s > 1`, with `B^s_{p,p}(Ω)` in
§7.3 (it needs restriction spaces, as Layer 9 does); §8.3 and §8.4 (they need PDE §1.8's `W^{1,2}_Γ`
and BoundaryIntegralEquationsAndBoundaryElements §1.2's `H^{−1/2}`); Layer 9's local means,
Rychkov's operator, restriction spaces, duality and traces (they need restriction spaces of
`BesselPotentialSpace` and of PDE §7.2's Besov spaces); and the measure of the boundary of an
`(ε, δ)` domain in §10.1.

One declaration carries a proof and is a Check, not a target:
`IsCkOneDomainWith.isLipschitzDomainWith`. The `#check` lines at the end pin the Mathlib and
Tau Ceti declarations of the README's supplier contracts.

Suggested home: `TauCeti/Analysis/Sobolev/Fractional/` for Layers 1, 7 and 8,
`TauCeti/Analysis/Sobolev/LipschitzDomain/` for Layers 2–6 and 9, and
`TauCeti/Analysis/Sobolev/Extension/` for Layer 10.
-/

@[expose] public section

noncomputable section

open Filter Topology Set MeasureTheory TopologicalSpace Module TauCeti Metric
open scoped NNReal ENNReal ContDiff

namespace TauCetiRoadmap.FunctionSpacesOnDomainsAndBoundaries

/-! ## Conventions -/

/-- The ambient Euclidean space `ℝ × E` of Tau Ceti's Lipschitz domains. -/
abbrev Ambient (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] := WithLp 2 (ℝ × E)

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-! ## Layer 1: Sobolev–Slobodeckij spaces on open sets -/

section Slobodeckij

/-- **`W^{s,p}(Ω)` for `0 < s < 1`** (README 1.1): the `Lᵖ(Ω)` classes of finite energy. -/
def fractionalSobolevSet (Ω : Opens (Ambient E)) (s : ℝ) (p : ℝ≥0∞) :
    Set (Lp ℝ p (volume.restrict (Ω : Set (Ambient E)))) :=
  {u | slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p ⇑u ≠ ⊤}

/-- **`W^{m+1+τ,p}(Ω)`** (README 1.1): the `u ∈ W^{m+1,p}(Ω)` whose derivatives of order `m + 1`
have finite energy of order `τ`. -/
def higherFractionalSobolevSet (Ω : Opens (Ambient E)) (m : ℕ) (τ : ℝ) (p : ℝ≥0∞)
    [Fact (1 ≤ p)] : Set (Wkp volume Ω p (m + 1)) :=
  {u | slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) τ p
    ⇑(Wkp.iteratedGradient m u) ≠ ⊤}

/-- **Extension of order `0 < s < 1`** (README 1.2): a bounded linear extension operator from a
bounded Lipschitz domain, bounded for the `W^{s,p}` norms. -/
theorem exists_extension_slobodeckij {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞)) :
    ∃ (ext : Lp ℝ p (volume.restrict (Ω : Set (Ambient E))) →L[ℝ]
        Lp ℝ p (volume : Measure (Ambient E))) (C : ℝ≥0),
      (∀ u, (⇑(ext u) : Ambient E → ℝ) =ᵐ[volume.restrict (Ω : Set (Ambient E))] ⇑u) ∧
      ∀ u ∈ fractionalSobolevSet Ω s p,
        ‖ext u‖ₑ + slobodeckijEnergy volume s p ⇑(ext u) ^ (1 / p.toReal) ≤
          C * (‖u‖ₑ + slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p ⇑u ^
            (1 / p.toReal)) := by
  sorry

/-- **The first-order embedding** (README 1.3) on a bounded Lipschitz domain:
`W^{1,p}(Ω) ⊆ W^{s,p}(Ω)` with `‖u‖_{W^{s,p}(Ω)} ≤ C ‖u‖_{W^{1,p}(Ω)}` for `0 < s < 1`. -/
theorem w1p_value_mem_fractionalSobolevSet {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞)) :
    ∃ C : ℝ≥0, ∀ u : W1p volume Ω p,
      W1p.value u ∈ fractionalSobolevSet Ω s p ∧
        ‖W1p.value u‖ₑ + slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p
            ⇑(W1p.value u) ^ (1 / p.toReal) ≤ C * ‖u‖ₑ := by
  sorry

/-- **The fractional Sobolev inequality** (README 1.3) on a bounded Lipschitz domain, for
`s p < d`, at the exponent `p*_s = d p / (d - s p)`. -/
theorem eLpNorm_le_slobodeckij {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞)) (hsp : s * p.toReal < finrank ℝ E + 1) :
    ∃ C : ℝ≥0, ∀ u ∈ fractionalSobolevSet Ω s p,
      eLpNorm (⇑u)
          (ENNReal.ofReal ((finrank ℝ E + 1) * p.toReal / (finrank ℝ E + 1 - s * p.toReal)))
          (volume.restrict (Ω : Set (Ambient E))) ≤
        C * (‖u‖ₑ + slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p ⇑u ^
          (1 / p.toReal)) := by
  sorry

/-- **Compactness** (README 1.3) on a bounded Lipschitz domain: balls of `W^{s,p}(Ω)` have compact
closure in `Lᵖ(Ω)`. -/
theorem isCompact_closure_slobodeckij_ball {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞)) (R : ℝ≥0) :
    IsCompact (closure {u : Lp ℝ p (volume.restrict (Ω : Set (Ambient E))) |
      ‖u‖ₑ + slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p ⇑u ^
        (1 / p.toReal) ≤ R}) := by
  sorry

/-- **The slit disk** (README 1.3): for `d = 2` and `s p ≥ 1` some `u ∈ W^{1,p}` of the slit disk
has infinite energy of order `s`, so the first-order embedding
(`w1p_value_mem_fractionalSobolevSet`) needs a Lipschitz boundary. -/
theorem exists_notMem_fractionalSobolevSet_slitDisk (hd : finrank ℝ E = 1)
    {Ω : Opens (Ambient E)}
    (hΩ : (Ω : Set (Ambient E)) = ball 0 1 \ {x | 0 ≤ x.fst ∧ x.snd = 0})
    {s : ℝ} (hs1 : s < 1) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞))
    (hsp : 1 ≤ s * p.toReal) :
    ∃ u : W1p volume Ω p, W1p.value u ∉ fractionalSobolevSet Ω s p := by
  sorry

end Slobodeckij

/-! ## Layer 2: spaces on Lipschitz boundaries -/

section Boundary

/-- The surface measure of `Ω`: the `finrank ℝ E`-dimensional Euclidean Hausdorff measure on
`frontier Ω`, the measure of Tau Ceti's `W1p.frontierTrace`. -/
def boundaryMeasure (Ω : Set (Ambient E)) : Measure (Ambient E) :=
  (μHE[finrank ℝ E] : Measure (Ambient E)).restrict (frontier Ω)

/-- The **boundary energy** `∫∫ |g x - g y|ᵖ / |x - y| ^ (d - 1 + s p) dσ dσ` (README 2.1). -/
def boundaryEnergy (Ω : Set (Ambient E)) (s : ℝ) (p : ℝ≥0∞) (g : Ambient E → ℝ) : ℝ≥0∞ :=
  ∫⁻ x, ∫⁻ y, ‖g x - g y‖ₑ ^ p.toReal / ‖x - y‖ₑ ^ ((finrank ℝ E : ℝ) + s * p.toReal)
    ∂boundaryMeasure Ω ∂boundaryMeasure Ω

/-- **`W^{s,p}(∂Ω)`** (README 2.1): the `Lᵖ(σ)` classes of finite boundary energy. -/
def boundarySobolevSet (Ω : Set (Ambient E)) (s : ℝ) (p : ℝ≥0∞) :
    Set (Lp ℝ p (boundaryMeasure Ω)) :=
  {g | boundaryEnergy Ω s p ⇑g ≠ ⊤}

/-- **Minkowski's inequality for the boundary energy** (README 2.1). -/
theorem boundaryEnergy_add_rpow_le (Ω : Set (Ambient E)) [SFinite (boundaryMeasure Ω)] {s : ℝ}
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ (∞ : ℝ≥0∞)) {f g : Ambient E → ℝ}
    (hf : AEStronglyMeasurable f (boundaryMeasure Ω))
    (hg : AEStronglyMeasurable g (boundaryMeasure Ω)) :
    boundaryEnergy Ω s p (f + g) ^ (1 / p.toReal) ≤
      boundaryEnergy Ω s p f ^ (1 / p.toReal) + boundaryEnergy Ω s p g ^ (1 / p.toReal) := by
  sorry

/-- **The boundary Sobolev inequality** (README 2.3), for `s p < d − 1`, at the exponent
`q_s = (d − 1) p / (d − 1 − s p)`. -/
theorem eLpNorm_le_boundarySobolev {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω) {s : ℝ} (hs0 : 0 < s)
    (hs1 : s < 1) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞))
    (hsp : s * p.toReal < finrank ℝ E) :
    ∃ C : ℝ≥0, ∀ g ∈ boundarySobolevSet Ω s p,
      eLpNorm (⇑g)
          (ENNReal.ofReal ((finrank ℝ E : ℝ) * p.toReal / ((finrank ℝ E : ℝ) - s * p.toReal)))
          (boundaryMeasure Ω) ≤
        C * (‖g‖ₑ + boundaryEnergy Ω s p ⇑g ^ (1 / p.toReal)) := by
  sorry

/-- **Compactness** (README 2.3): balls of `W^{s,p}(∂Ω)` have compact closure in `Lᵖ(σ)`. -/
theorem isCompact_closure_boundarySobolev_ball {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω) {s : ℝ} (hs0 : 0 < s)
    (hs1 : s < 1) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞)) (R : ℝ≥0) :
    IsCompact (closure {g : Lp ℝ p (boundaryMeasure Ω) |
      ‖g‖ₑ + boundaryEnergy Ω s p ⇑g ^ (1 / p.toReal) ≤ R}) := by
  sorry

end Boundary

/-! ## Layers 3 and 4: Gagliardo's trace theorem and the compact trace -/

section Trace

variable {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E)))
    {p : ℝ≥0∞} [Fact (1 ≤ p)]

include hΩ hb

/-- **The trace estimate** (README 3.1): for `1 < p < ∞` the trace lies in `W^{1-1/p,p}(∂Ω)`,
with its norm bounded by the `W^{1,p}(Ω)` norm. -/
theorem frontierTrace_mem_boundarySobolev (hp1 : 1 < p) (hp : p ≠ (∞ : ℝ≥0∞)) :
    ∃ C : ℝ≥0, ∀ u : W1p volume Ω p,
      W1p.frontierTrace hp hΩ hb u ∈
          boundarySobolevSet (Ω : Set (Ambient E)) (1 - 1 / p.toReal) p ∧
        ‖W1p.frontierTrace hp hΩ hb u‖ₑ + boundaryEnergy (Ω : Set (Ambient E))
            (1 - 1 / p.toReal) p ⇑(W1p.frontierTrace hp hΩ hb u) ^ (1 / p.toReal) ≤
          C * ‖u‖ₑ := by
  sorry

/-- **The linear lifting** (README 3.1): for `1 < p < ∞`, a linear map whose restriction to
`W^{1-1/p,p}(∂Ω)` is a bounded right inverse of the trace. -/
theorem exists_traceLifting (hp1 : 1 < p) (hp : p ≠ (∞ : ℝ≥0∞)) :
    ∃ (R : Lp ℝ p (boundaryMeasure (Ω : Set (Ambient E))) →ₗ[ℝ] W1p volume Ω p) (C : ℝ≥0),
      ∀ g ∈ boundarySobolevSet (Ω : Set (Ambient E)) (1 - 1 / p.toReal) p,
        W1p.frontierTrace hp hΩ hb (R g) = g ∧
          ‖R g‖ₑ ≤ C * (‖g‖ₑ + boundaryEnergy (Ω : Set (Ambient E)) (1 - 1 / p.toReal) p ⇑g ^
            (1 / p.toReal)) := by
  sorry

/-- **Gagliardo's trace theorem** (README 3.1): for `1 < p < ∞` the range of the trace is
`W^{1-1/p,p}(∂Ω)`. -/
theorem range_frontierTrace_eq_boundarySobolevSet (hp1 : 1 < p) (hp : p ≠ (∞ : ℝ≥0∞)) :
    Set.range (W1p.frontierTrace hp hΩ hb) =
      boundarySobolevSet (Ω : Set (Ambient E)) (1 - 1 / p.toReal) p := by
  sorry

omit [Fact (1 ≤ p)] in
/-- **The endpoint `p = 1`** (README 3.2): the trace maps `W^{1,1}(Ω)` onto `L¹(σ)`. -/
theorem frontierTrace_surjective_one :
    Function.Surjective (W1p.frontierTrace (p := 1) ENNReal.one_ne_top hΩ hb) := by
  sorry

/-- **The trace Sobolev inequality** (README 3.4): for `1 ≤ p < d` the trace lies in
`L^{(d-1)p/(d-p)}(σ)`. -/
theorem eLpNorm_frontierTrace_le_traceExponent (hp : p ≠ (∞ : ℝ≥0∞))
    (hpd : p.toReal < finrank ℝ E + 1) :
    ∃ C : ℝ≥0, ∀ u : W1p volume Ω p,
      eLpNorm (W1p.frontierTrace hp hΩ hb u)
          (ENNReal.ofReal ((finrank ℝ E : ℝ) * p.toReal / (finrank ℝ E + 1 - p.toReal)))
          (boundaryMeasure (Ω : Set (Ambient E))) ≤ C * ‖u‖ₑ := by
  sorry

/-- **The multiplicative trace inequality** (README 4.1). -/
theorem exists_multiplicative_trace_le (hp : p ≠ (∞ : ℝ≥0∞)) :
    ∃ C : ℝ, ∀ u : W1p volume Ω p,
      ‖W1p.frontierTrace hp hΩ hb u‖ ^ p.toReal ≤
        C * (‖W1p.value u‖ ^ p.toReal + ‖W1p.value u‖ ^ (p.toReal - 1) * ‖W1p.gradient u‖) := by
  sorry

/-- **The `ε`-trace inequality** (README 4.1): for `1 < p < ∞`,
`‖Tu‖ᵖ ≤ ε ‖∇u‖ᵖ + C_ε ‖u‖ᵖ`. -/
theorem exists_frontierTrace_le_eps (hp1 : 1 < p) (hp : p ≠ (∞ : ℝ≥0∞)) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, ∀ u : W1p volume Ω p,
      ‖W1p.frontierTrace hp hΩ hb u‖ ^ p.toReal ≤
        ε * ‖W1p.gradient u‖ ^ p.toReal + C * ‖W1p.value u‖ ^ p.toReal := by
  sorry

omit [Fact (1 ≤ p)] in
/-- **The `ε`-trace inequality fails at `p = 1`** (README 4.1), already for `ε = 1/2`, on every
nonempty bounded Lipschitz domain. -/
theorem not_exists_frontierTrace_le_half_one (hne : (Ω : Set (Ambient E)).Nonempty) :
    ¬ ∃ C : ℝ, ∀ u : W1p volume Ω 1,
      ‖W1p.frontierTrace (p := 1) ENNReal.one_ne_top hΩ hb u‖ ≤
        1 / 2 * ‖W1p.gradient u‖ + C * ‖W1p.value u‖ := by
  sorry

/-- **Compactness of the trace** (README 4.2) into `Lᵖ(σ)`, for `1 < p < ∞`. -/
theorem isCompactOperator_frontierTrace (hp1 : 1 < p) (hp : p ≠ (∞ : ℝ≥0∞)) :
    IsCompactOperator (W1p.frontierTrace hp hΩ hb) := by
  sorry

omit [Fact (1 ≤ p)] in
/-- **No compactness at `p = 1`** (README 4.2), for `d ≥ 2` and nonempty `Ω`. -/
theorem not_isCompactOperator_frontierTrace_one (hd : 0 < finrank ℝ E)
    (hne : (Ω : Set (Ambient E)).Nonempty) :
    ¬ IsCompactOperator (W1p.frontierTrace (p := 1) ENNReal.one_ne_top hΩ hb) := by
  sorry

/-- **An equivalent norm with a boundary term** (README 4.3), on a bounded connected Lipschitz
domain, for a bounded weight `β ≥ 0` of positive integral. -/
theorem exists_norm_le_gradient_add_boundary (hc : IsConnected (Ω : Set (Ambient E)))
    (hp : p ≠ (∞ : ℝ≥0∞)) {β : Ambient E → ℝ} (hβm : Measurable β) (hβ0 : ∀ x, 0 ≤ β x)
    (hβb : ∃ M, ∀ x, β x ≤ M) (hβpos : 0 < ∫ x, β x ∂boundaryMeasure (Ω : Set (Ambient E))) :
    ∃ C : ℝ, ∀ u : W1p volume Ω p,
      ‖u‖ ^ p.toReal ≤ C * (‖W1p.gradient u‖ ^ p.toReal +
        ∫ x, β x * |W1p.frontierTrace hp hΩ hb u x| ^ p.toReal
          ∂boundaryMeasure (Ω : Set (Ambient E))) := by
  sorry

end Trace

section TraceTop

/-- **The endpoint `p = ∞`** (README 3.3), the converse direction: on a bounded open set, every
function that is `K`-Lipschitz on the frontier is the boundary value of a `W^{1,∞}` function,
the restriction of a `K`-Lipschitz function on `ℝ^d` (McShane), with
`‖u‖_{W^{1,∞}(Ω)} ≤ ‖g‖_∞ + K diam Ω + K`. -/
theorem exists_w1pTop_eqOn_frontier_of_lipschitzOnWith {Ω : Opens (Ambient E)}
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) {K : ℝ≥0} {g : Ambient E → ℝ}
    (hg : LipschitzOnWith K g (frontier (Ω : Set (Ambient E)))) :
    ∃ (u : W1p volume Ω (∞ : ℝ≥0∞)) (f : Ambient E → ℝ), LipschitzWith K f ∧
      EqOn f g (frontier (Ω : Set (Ambient E))) ∧
        ⇑(W1p.value u) =ᵐ[volume.restrict (Ω : Set (Ambient E))] f ∧
        ∀ M : ℝ, 0 ≤ M → (∀ x ∈ frontier (Ω : Set (Ambient E)), |g x| ≤ M) →
          ‖u‖ ≤ M + K * Metric.diam (Ω : Set (Ambient E)) + K := by
  sorry

end TraceTop

/-! ## Layer 5: `C^{k,1}` domains -/

section CkOne

/-- A **`C^{k,1}` domain** with constant `L` (README, Conventions and 5.1): PDE §1.6's Lipschitz
predicate with `C^k` chart graph functions whose `k`-th derivative is `L`-Lipschitz; for `k = 1`
the domains of PDE §9.1, for `k ≥ 2` those of EllipticSystemsAndElasticity §7.1, restated here
in chart form. -/
def IsCkOneDomainWith (k : ℕ) (Ω : Set (Ambient E)) (L : ℝ≥0) : Prop :=
  IsOpen Ω ∧ ∀ x ∈ frontier Ω, ∃ (e : Ambient E ≃ᵃⁱ[ℝ] Ambient E) (φ : E → ℝ) (a b : ℝ),
    e x = 0 ∧ Ω.IsLipschitzChartWith L e φ a b ∧ ContDiff ℝ k φ ∧
      LipschitzWith L (iteratedFDeriv ℝ k φ)

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
/-- Check (README 5.1): a `C^{k,1}` domain is a Lipschitz domain with the same constant. -/
theorem IsCkOneDomainWith.isLipschitzDomainWith {k : ℕ} {Ω : Set (Ambient E)} {L : ℝ≥0}
    (h : IsCkOneDomainWith k Ω L) : Ω.IsLipschitzDomainWith L := by
  obtain ⟨hopen, hcharts⟩ := h
  refine (_root_.Set.isLipschitzDomainWith_iff Ω L).2 ⟨hopen, fun x hx ↦ ?_⟩
  obtain ⟨e, φ, a, b, hx0, hc, -, -⟩ := hcharts x hx
  exact (_root_.Set.isLipschitzDomainAtWith_iff Ω L x).2 ⟨e, φ, a, b, hx0, hc⟩

end CkOne

/-! ## Layer 6: Stein's extension operator -/

section Stein

/-- **Universal extension** (README 6.4): a family of extension operators
`W^{k,p}(Ω) → W^{k,p}(ℝ^d)`, one for each order `k` and exponent `p`, each extending its input,
which agree almost everywhere wherever their inputs agree almost everywhere on `Ω`. -/
def IsUniversalExtension (Ω : Opens (Ambient E))
    (ext : ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)],
      Wkp volume Ω p k →L[ℝ] Wkp volume (⊤ : Opens (Ambient E)) p k) : Prop :=
  (∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)] (u : Wkp volume Ω p k),
      ⇑(Wkp.value k (ext k p u)) =ᵐ[volume.restrict (Ω : Set (Ambient E))] ⇑(Wkp.value k u)) ∧
    ∀ (k k' : ℕ) (p p' : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ p')] (u : Wkp volume Ω p k)
      (u' : Wkp volume Ω p' k'),
      ⇑(Wkp.value k u) =ᵐ[volume.restrict (Ω : Set (Ambient E))] ⇑(Wkp.value k' u') →
        ⇑(Wkp.value k (ext k p u)) =ᵐ[volume] ⇑(Wkp.value k' (ext k' p' u'))

/-- **The regularized distance** (README 6.1): a function comparable with the distance to a
closed set, smooth off it, whose `k`-th derivatives are bounded by `dist ^ (1 - k)`, with
constants depending only on the dimension. -/
theorem exists_regularizedDistance :
    ∃ (c₁ c₂ : ℝ) (B : ℕ → ℝ), 0 < c₁ ∧ ∀ F : Set (Ambient E), IsClosed F → F.Nonempty →
      ∃ δ : Ambient E → ℝ, ContDiffOn ℝ ∞ δ Fᶜ ∧ ∀ x ∉ F,
        c₁ * infDist x F ≤ δ x ∧ δ x ≤ c₂ * infDist x F ∧
          ∀ k : ℕ, ‖iteratedFDeriv ℝ k δ x‖ ≤ B k * infDist x F ^ (1 - (k : ℝ)) := by
  sorry

/-- **Stein's function** (README 6.2): continuous on `[1, ∞)`, rapidly decreasing, with integral
`1` and vanishing moments of every order `k ≥ 1`. -/
theorem exists_steinFunction :
    ∃ ψ : ℝ → ℝ, ContinuousOn ψ (Ici 1) ∧
      (∀ N : ℕ, ∃ C : ℝ, ∀ t, 1 ≤ t → |ψ t| ≤ C * t ^ (-(N : ℝ))) ∧
      (∀ k : ℕ, IntegrableOn (fun t ↦ t ^ k * ψ t) (Ioi 1)) ∧
      ∫ t in Ioi 1, ψ t = 1 ∧ ∀ k : ℕ, 1 ≤ k → ∫ t in Ioi 1, t ^ k * ψ t = 0 := by
  sorry

/-- **Stein's operator on a special Lipschitz domain** (README 6.3): for every `L`, constants
`C k` such that every domain `{(y, x) : y > φ x}` above an `L`-Lipschitz graph has a universal
extension family whose members of order `k` have norm at most `C k`, for every `p`. -/
theorem steinExtension_bounded (L : ℝ≥0) :
    ∃ C : ℕ → ℝ≥0, ∀ {φ : E → ℝ}, LipschitzWith L φ → ∀ {D : Opens (Ambient E)},
      (D : Set (Ambient E)) = {x | φ x.snd < x.fst} →
      ∃ ext : ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)],
          Wkp volume D p k →L[ℝ] Wkp volume (⊤ : Opens (Ambient E)) p k,
        IsUniversalExtension D ext ∧
          ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)] (u : Wkp volume D p k),
            ‖ext k p u‖ ≤ C k * ‖u‖ := by
  sorry

/-- **Stein's extension theorem** (README 6.4): a bounded Lipschitz domain has a universal
extension family. -/
theorem exists_steinExtension {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) :
    ∃ ext : ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)],
        Wkp volume Ω p k →L[ℝ] Wkp volume (⊤ : Opens (Ambient E)) p k,
      IsUniversalExtension Ω ext := by
  sorry

end Stein

/-! ## Layer 7: interpolation on Lipschitz domains (§7.3, intrinsic norms of every order) -/

/-- **Stein's operator on fractional spaces** (README 7.3): on a bounded Lipschitz domain there is
a universal extension family that maps `W^{m+1+τ,p}(Ω)` boundedly into `W^{m+1+τ,p}(ℝ^d)` for
`0 < τ < 1` and `1 < p < ∞`. -/
theorem steinExtension_bounded_fractional {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) :
    ∃ ext : ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)],
        Wkp volume Ω p k →L[ℝ] Wkp volume (⊤ : Opens (Ambient E)) p k,
      IsUniversalExtension Ω ext ∧
        ∀ (m : ℕ) (τ : ℝ), 0 < τ → τ < 1 → ∀ (p : ℝ≥0∞) [Fact (1 ≤ p)], 1 < p → p ≠ (∞ : ℝ≥0∞) →
          ∃ C : ℝ≥0, ∀ u ∈ higherFractionalSobolevSet Ω m τ p,
            ext (m + 1) p u ∈ higherFractionalSobolevSet (⊤ : Opens (Ambient E)) m τ p ∧
              ‖ext (m + 1) p u‖ₑ + slobodeckijEnergy volume τ p
                  ⇑(Wkp.iteratedGradient m (ext (m + 1) p u)) ^ (1 / p.toReal) ≤
                C * (‖u‖ₑ + slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) τ p
                  ⇑(Wkp.iteratedGradient m u) ^ (1 / p.toReal)) := by
  sorry

/-! ## Layer 8: the spaces of Lions and Magenes -/

section LionsMagenes

variable {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E)))
    {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp1 : 1 < p)
    (hp : p ≠ (∞ : ℝ≥0∞))

include hΩ hb hs0 hs1 hp1 hp

/-- **The fractional Hardy inequality** (README 8.1), for `s p < 1`:
`∫_Ω |u|ᵖ d^{-s p} ≤ C ‖u‖ᵖ_{W^{s,p}(Ω)}`. -/
theorem lintegral_div_dist_rpow_le (hsp : s * p.toReal < 1) :
    ∃ C : ℝ≥0, ∀ u ∈ fractionalSobolevSet Ω s p,
      ∫⁻ x in (Ω : Set (Ambient E)), ‖u x‖ₑ ^ p.toReal /
          infEDist x (Ω : Set (Ambient E))ᶜ ^ (s * p.toReal) ≤
        C * (‖u‖ₑ + slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p ⇑u ^
          (1 / p.toReal)) ^ p.toReal := by
  sorry

/-- **The fractional Hardy inequality for `s p > 1`** (README 8.1), on test functions; by density
it holds on `W^{s,p}_0(Ω)`. -/
theorem lintegral_div_dist_rpow_le_of_one_lt (hsp : 1 < s * p.toReal) :
    ∃ C : ℝ≥0, ∀ φ : Ambient E → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      tsupport φ ⊆ (Ω : Set (Ambient E)) →
      ∫⁻ x in (Ω : Set (Ambient E)), ‖φ x‖ₑ ^ p.toReal /
          infEDist x (Ω : Set (Ambient E))ᶜ ^ (s * p.toReal) ≤
        C * (eLpNorm φ p (volume.restrict (Ω : Set (Ambient E))) +
          slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p φ ^ (1 / p.toReal)) ^
            p.toReal := by
  sorry

/-- **Zero extension** (README 8.1): the extension of `u ∈ W^{s,p}(Ω)` by zero has finite energy
on `ℝ^d` exactly when `∫_Ω |u|ᵖ d^{-s p} < ∞`. -/
theorem slobodeckijEnergy_indicator_ne_top_iff {u : Lp ℝ p (volume.restrict (Ω : Set (Ambient E)))}
    (hu : u ∈ fractionalSobolevSet Ω s p) :
    slobodeckijEnergy volume s p ((Ω : Set (Ambient E)).indicator ⇑u) ≠ ⊤ ↔
      ∫⁻ x in (Ω : Set (Ambient E)), ‖u x‖ₑ ^ p.toReal /
          infEDist x (Ω : Set (Ambient E))ᶜ ^ (s * p.toReal) ≠ ⊤ := by
  sorry

/-- **Density of test functions** (README 8.1): `C_c^∞(Ω)` is dense in `W^{s,p}(Ω)` exactly when
`s ≤ 1/p`. -/
theorem dense_testFunctions_iff (hne : (Ω : Set (Ambient E)).Nonempty) :
    (∀ u ∈ fractionalSobolevSet Ω s p, ∀ ε : ℝ≥0∞, 0 < ε →
        ∃ φ : Ambient E → ℝ, ContDiff ℝ ∞ φ ∧ HasCompactSupport φ ∧
          tsupport φ ⊆ (Ω : Set (Ambient E)) ∧
          eLpNorm (⇑u - φ) p (volume.restrict (Ω : Set (Ambient E))) +
              slobodeckijEnergy (volume.restrict (Ω : Set (Ambient E))) s p (⇑u - φ) ^
                (1 / p.toReal) < ε) ↔
      s ≤ 1 / p.toReal := by
  sorry

end LionsMagenes

section HalfZeroZero

/-- **`H^{1/2}_{00}(Ω)`** (README 8.2): the classes in `H^{1/2}(Ω)` with `∫_Ω |u|² / d < ∞`. -/
def halfZeroZeroSet (Ω : Opens (Ambient E)) :
    Set (Lp ℝ 2 (volume.restrict (Ω : Set (Ambient E)))) :=
  {u | u ∈ fractionalSobolevSet Ω (1 / 2) 2 ∧
    ∫⁻ x in (Ω : Set (Ambient E)), ‖u x‖ₑ ^ (2 : ℝ) / infEDist x (Ω : Set (Ambient E))ᶜ ≠ ⊤}

/-- **`H^{1/2}_{00}(Ω) ≠ H^{1/2}(Ω)`** (README 8.2): on a nonempty bounded Lipschitz domain the
constant `1` lies in `H^{1/2}(Ω)` and not in `H^{1/2}_{00}(Ω)`. -/
theorem one_notMem_halfZeroZero {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E))) (hne : (Ω : Set (Ambient E)).Nonempty)
    {u : Lp ℝ 2 (volume.restrict (Ω : Set (Ambient E)))}
    (hu : ⇑u =ᵐ[volume.restrict (Ω : Set (Ambient E))] fun _ ↦ 1) :
    u ∈ fractionalSobolevSet Ω (1 / 2) 2 ∧ u ∉ halfZeroZeroSet Ω := by
  sorry

end HalfZeroZero

/-! ## Layer 9: Besov spaces on the boundary -/

/-- The **Besov norm of order `α` on the boundary** (README 9.5), after Jonsson and Wallin:
`‖g‖_{Lᵖ(σ)}` plus the `ℓ^q` norm over `ν ≥ 0` of
`2^{ν α} (2^{ν (d - 1)} ∫∫_{|x - y| < 2^{-ν}} |g x - g y|ᵖ dσ dσ)^{1/p}`. -/
def boundaryBesovENorm (Ω : Set (Ambient E)) (α : ℝ) (p q : ℝ≥0∞) (g : Ambient E → ℝ) :
    ℝ≥0∞ :=
  let a : ℕ → ℝ≥0∞ := fun ν ↦ (2 : ℝ≥0∞) ^ ((ν : ℝ) * α) *
    ((2 : ℝ≥0∞) ^ ((ν : ℝ) * (finrank ℝ E : ℝ)) *
      ∫⁻ x, ∫⁻ y in ball x ((2 : ℝ) ^ (-(ν : ℝ))), ‖g x - g y‖ₑ ^ p.toReal
        ∂boundaryMeasure Ω ∂boundaryMeasure Ω) ^ (1 / p.toReal)
  eLpNorm g p (boundaryMeasure Ω) +
    if q = (∞ : ℝ≥0∞) then ⨆ ν, a ν else (∑' ν, a ν ^ q.toReal) ^ (1 / q.toReal)

/-- **At `q = p` the boundary Besov norm is that of `W^{α,p}(∂Ω)`** (README 9.5), up to
constants, on a bounded Lipschitz domain and for `0 < α < 1`. -/
theorem boundaryBesovENorm_equiv {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω) {α : ℝ} (hα0 : 0 < α)
    (hα1 : α < 1) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ (∞ : ℝ≥0∞)) :
    ∃ c C : ℝ≥0, 0 < c ∧ ∀ g : Lp ℝ p (boundaryMeasure Ω),
      c * (‖g‖ₑ + boundaryEnergy Ω α p ⇑g ^ (1 / p.toReal)) ≤ boundaryBesovENorm Ω α p p ⇑g ∧
        boundaryBesovENorm Ω α p p ⇑g ≤
          C * (‖g‖ₑ + boundaryEnergy Ω α p ⇑g ^ (1 / p.toReal)) := by
  sorry

/-! ## Layer 10: extension beyond Lipschitz domains -/

section Rough

/-- An **`(ε, δ)` domain** (README 10.1; Jones 1981): an open set in which any two points at
distance below `δ` are joined by a path in it of length at most `|x - y| / ε` whose points `z`
satisfy `d(z) ≥ ε |x - z| |y - z| / |x - y|`. -/
def IsEpsDeltaDomain (ε : ℝ) (δ : ℝ≥0∞) (Ω : Set (Ambient E)) : Prop :=
  IsOpen Ω ∧ ∀ x ∈ Ω, ∀ y ∈ Ω, edist x y < δ → ∃ γ : Path x y, (∀ t, γ t ∈ Ω) ∧
    eVariationOn γ univ ≤ ENNReal.ofReal (dist x y / ε) ∧
    ∀ t, ENNReal.ofReal (ε * dist x (γ t) * dist y (γ t) / dist x y) ≤ infEDist (γ t) Ωᶜ

/-- **Lipschitz domains are `(ε, δ)` domains** (README 10.1). -/
theorem _root_.Set.IsLipschitzDomainWith.isEpsDeltaDomain {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω) :
    ∃ (ε : ℝ) (δ : ℝ≥0∞), 0 < ε ∧ ε ≤ 1 ∧ 0 < δ ∧
      TauCetiRoadmap.FunctionSpacesOnDomainsAndBoundaries.IsEpsDeltaDomain ε δ Ω := by
  sorry

/-- **Jones' extension theorem** (README 10.2): for `ε, δ, r > 0` and `k ≥ 1`, constants `C p`
such that every `(ε, δ)` domain whose connected components have diameter at least `r` has one
family of extension operators of order `k`, indexed by `p`, whose members agree wherever their
inputs agree and have norm at most `C p`. -/
theorem exists_jonesExtension {ε : ℝ} {δ : ℝ≥0∞} {r : ℝ} (hε : 0 < ε) (hδ : 0 < δ) (hr : 0 < r)
    (k : ℕ) (hk : 1 ≤ k) :
    ∃ C : ℝ≥0∞ → ℝ≥0, ∀ {Ω : Opens (Ambient E)}, IsEpsDeltaDomain ε δ (Ω : Set (Ambient E)) →
      (∀ x ∈ (Ω : Set (Ambient E)),
        ENNReal.ofReal r ≤ ediam (connectedComponentIn (Ω : Set (Ambient E)) x)) →
      ∃ ext : ∀ (p : ℝ≥0∞) [Fact (1 ≤ p)],
          Wkp volume Ω p k →L[ℝ] Wkp volume (⊤ : Opens (Ambient E)) p k,
        (∀ (p : ℝ≥0∞) [Fact (1 ≤ p)] (u : Wkp volume Ω p k),
          ⇑(Wkp.value k (ext p u)) =ᵐ[volume.restrict (Ω : Set (Ambient E))] ⇑(Wkp.value k u)) ∧
        (∀ (p p' : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ p')] (u : Wkp volume Ω p k)
          (u' : Wkp volume Ω p' k),
          ⇑(Wkp.value k u) =ᵐ[volume.restrict (Ω : Set (Ambient E))] ⇑(Wkp.value k u') →
            ⇑(Wkp.value k (ext p u)) =ᵐ[volume] ⇑(Wkp.value k (ext p' u'))) ∧
        ∀ (p : ℝ≥0∞) [Fact (1 ≤ p)] (u : Wkp volume Ω p k), ‖ext p u‖ ≤ C p * ‖u‖ := by
  sorry

/-- The **outward cusp** `{(y, x) : 0 < y < 1, |x| < y^β}` (README 10.3). -/
def cuspSet (β : ℝ) : Set (Ambient E) :=
  {x | 0 < x.fst ∧ x.fst < 1 ∧ ‖x.snd‖ < x.fst ^ β}

/-- **The cusp has no extension operator** (README 10.3): for `β > 1`, `d ≥ 2` and
`1 ≤ p < (d - 1) β + 1`, some `u ∈ W^{1,p}` of the cusp is the restriction of no function of
`W^{1,p}(ℝ^d)`. -/
theorem not_exists_extension_cusp {β : ℝ} (hβ : 1 < β) (hd : 0 < finrank ℝ E)
    {Ω : Opens (Ambient E)} (hΩ : (Ω : Set (Ambient E)) = cuspSet β) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp : p ≠ (∞ : ℝ≥0∞)) (hpβ : p.toReal < (finrank ℝ E : ℝ) * β + 1) :
    ∃ u : W1p volume Ω p, ¬ ∃ U : W1p volume (⊤ : Opens (Ambient E)) p,
      ⇑(W1p.value U) =ᵐ[volume.restrict (Ω : Set (Ambient E))] ⇑(W1p.value u) := by
  sorry

end Rough

-- Supplier contracts

#check @MeasureTheory.lintegral_liminf_le
#check @MeasureTheory.eLpNorm_add_le
#check @MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul
#check @LipschitzWith.ae_differentiableAt
#check @BoundedContinuousFunction.arzela_ascoli
#check @MeasureTheory.Measure.euclideanHausdorffMeasure
#check @ContinuousLinearMap.isOpenMap
#check @LipschitzOnWith.extend_real
#check @Real.young_inequality_of_nonneg
#check @Metric.infDist
#check @Metric.infEDist
#check @Metric.ediam
#check @ContDiffBump
#check @iteratedFDeriv
#check @Complex.GammaIntegral
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
#check @MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto
#check @InnerProductSpace.toDual
#check @BesselPotentialSpace
#check @TemperedDistribution.MemSobolev
#check @Path
#check @eVariationOn
#check @TauCeti.Wkp
#check @TauCeti.Wkp.value
#check @TauCeti.Wkp.valueL
#check @TauCeti.Wkp.iteratedGradient
#check @TauCeti.Wkp.iteratedGradientL
#check @TauCeti.IteratedGradient
#check @TauCeti.Wkp.restrictL
#check @TauCeti.Wkp0
#check @TauCeti.Wkp0.ofTestFunctionₗ
#check @TauCeti.W1p
#check @TauCeti.W1p.value
#check @TauCeti.W1p.gradient
#check @TauCeti.W1p0
#check @Set.IsLipschitzDomainWith
#check @Set.isLipschitzDomainWith_iff
#check @Set.isLipschitzDomainAtWith_iff
#check @Set.IsLipschitzChartWith
#check @Set.IsLipschitzChartWith.lintegral_frontier_inter_eq
#check @Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity
#check @TauCeti.W1p.frontierTrace
#check @TauCeti.W1p.normalEpigraphEquivL
#check @TauCeti.W1p.normalEpigraphExtensionL
#check @TauCeti.W1p.extendByReflectionL
#check @TauCeti.W1p.denseRange_ofTestFunctionₗ_top
#check @TauCeti.W1p.denseRange_restrictL_ofTestFunctionₗ_top
#check @TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith
#check @TauCeti.W1p.exists_value_ae_eq_const_of_gradient_eq_zero
#check @TauCeti.W1p.compL
#check @TauCeti.W1p.morreyRepresentative
#check @TauCeti.W1p0.sobolevEmbeddingL
#check @TauCeti.lintegral_rpow_lintegral_mul_le
#check @IsCoercive.solutionOfFunctional
#check @TauCeti.slobodeckijEnergy
#check @TauCeti.FractionalSobolev
#check @TauCeti.W1p.frontierTraceTop
#check @TemperedDistribution.MemBesov
#check @TauCeti.CompatibleCouple
#check @TauCeti.CompatibleCouple.kFunctional
#check @TauCeti.CompatibleCouple.ComplexMethodSpace
#check @TauCeti.CompatibleCouple.KMethodSpace
#check @TauCeti.CompatibleCouple.ComplexMethodSpace.leftInverse_map
#check @TauCeti.CompatibleCouple.kMethod_eq_map_of_leftInverse

end TauCetiRoadmap.FunctionSpacesOnDomainsAndBoundaries
