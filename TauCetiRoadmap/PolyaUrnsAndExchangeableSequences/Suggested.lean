import Mathlib
import TauCeti.Probability.Exchangeability.ConditionallyIID.CoinFlips
import TauCeti.Probability.Distributions.BetaBinomial.Basic
import TauCeti.Probability.Distributions.Categorical.Basic
import TauCeti.Probability.Distributions.DirichletMultinomial.Basic

/-!
# Pólya urns and exchangeable sequences: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's targets
against the pinned Mathlib and Tau Ceti, with the six definitions they need, every theorem with
`sorry` and every definition with a real body.

The urn has a nonempty finite colour type `ι` and initial weights `a : ι → ℝ`, all positive.
After each draw one unit of the drawn colour is added. The draw process is described by the
probabilities of its finite prefixes (`polyaWordProb`), so no conditional probability enters the
definition. The headlines are the Dirichlet-mixture form of the law of the draws
(`isPolyaUrn_iff_pathLaw_eq`), the recognition of an urn from its one-step predictive
probabilities (`isPolyaUrn_of_condExp_indicator`), the merging of colours
(`IsPolyaUrn.comp_surjective`), the almost sure convergence of the colour proportions to a limit
with law `dirichletMeasure a` (`IsPolyaUrn.exists_tendsto_dirichletMeasure`) and the Dirichlet
posterior of that limit given the draws (`IsPolyaUrn.cond_map_weightVector_eq_dirichletMeasure`).
The two-colour statements in the language of Tau Ceti's coin flips and Beta laws close the file.
-/

open MeasureTheory ProbabilityTheory Filter Topology Finset Convexity
open scoped unitInterval NNReal

noncomputable section

namespace TauCetiRoadmap.PolyaUrnsAndExchangeableSequences

open TauCeti.Probability

variable {ι : Type*} [Fintype ι] [DecidableEq ι] [MeasurableSpace ι] [MeasurableSingletonClass ι]

/-! ## Conventions -/

/-- Conventions. The probability that a Pólya urn with initial weights `a` produces the word `w`
of length `n` as its first `n` draws: the product over the draws of the current weight
`a (w i) + #{j < i | w j = w i}` of the colour drawn divided by the current total weight
`∑ c, a c + i`. -/
def polyaWordProb (a : ι → ℝ) {n : ℕ} (w : Fin n → ι) : ℝ :=
  ∏ i : Fin n,
    (a (w i) + (#{j | j < i ∧ w j = w i} : ℕ)) / (∑ c, a c + ((i : ℕ) : ℝ))

/-- Conventions. `X` is the draw sequence of a Pólya urn with positive initial weights `a` under
`μ`: its draws are measurable and every prefix word has the probability `polyaWordProb a w`.
The case `n = 0` makes `μ` a probability measure. -/
structure IsPolyaUrn {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (X : ℕ → Ω → ι)
    (a : ι → ℝ) : Prop where
  pos : ∀ c, 0 < a c
  measurable : ∀ i, Measurable (X i)
  word : ∀ (n : ℕ) (w : Fin n → ι),
    μ.real {ω | ∀ i : Fin n, X i.val ω = w i} = polyaWordProb a w

/-- Conventions. The weight vector of a point of the standard simplex, as a point of the
Euclidean space on which Tau Ceti's `dirichletMeasure` lives. -/
def weightVector (p : StdSimplex ℝ≥0 ι) : EuclideanSpace ℝ ι :=
  (EuclideanSpace.equiv ι ℝ).symm fun c => (p.weights c : ℝ)

/-- Conventions. The Dirichlet mixture of i.i.d. categorical draws: draw `x` from
`dirichletMeasure a`, then draw i.i.d. colours with law `categoricalMeasure x`. Where the weights
`(x c).toNNReal` do not sum to `1` (only off the simplex, a null set for `dirichletMeasure a`), the
cell weights are those of the point `p₀`. -/
def polyaUrnLaw (p₀ : StdSimplex ℝ≥0 ι) (a : ι → ℝ) : Measure (ℕ → ι) :=
  (dirichletMeasure a).bind fun x =>
    Measure.infinitePi fun _ : ℕ => categoricalMeasure
      (p₀.extendWeights fun c => (x c).toNNReal)

/-- Conventions. The filtration of the draws strictly before time `n`:
`σ(X 0, …, X (n - 1))`, trivial at `n = 0`. -/
def drawFiltration {Ω : Type*} [mΩ : MeasurableSpace Ω] (X : ℕ → Ω → ι)
    (hX : ∀ i, Measurable (X i)) : Filtration ℕ mΩ where
  seq n := ⨆ i < n, MeasurableSpace.comap (X i) inferInstance
  mono' _ _ h := biSup_mono fun _ hi => lt_of_lt_of_le hi h
  le' _ := iSup₂_le fun i _ => (hX i).comap_le

/-- Conventions. The proportion of colour `c` in the urn after `n` draws:
`(a c + #{i < n | X i = c}) / (∑ j, a j + n)`. -/
def urnProportion {Ω : Type*} (a : ι → ℝ) (X : ℕ → Ω → ι) (c : ι) (n : ℕ) (ω : Ω) : ℝ :=
  (a c + (#{i ∈ range n | X i ω = c} : ℕ)) / (∑ j, a j + (n : ℝ))

/-! ## Layer 1: the law of the draws -/

/-- 1.1. The word probability depends only on the colour counts `kᶜ` of the word:
`∏ c, (a c)⁽ᵏᶜ⁾ / (∑ c, a c)⁽ⁿ⁾` with rising factorials (`ascPochhammer`). No hypothesis on
`a`. -/
theorem polyaWordProb_eq (a : ι → ℝ) {n : ℕ} (w : Fin n → ι) :
    polyaWordProb a w =
      (∏ c, (ascPochhammer ℝ #{i | w i = c}).eval (a c)) /
        (ascPochhammer ℝ n).eval (∑ c, a c) := by
  sorry

/-- 1.2. The draws of a Pólya urn are exchangeable. -/
theorem IsPolyaUrn.exchangeable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) : Exchangeable μ X := by
  sorry

/-- 1.3. The vector of colour counts among the first `n` draws has the Dirichlet-multinomial
law with `n` trials and parameters `a`. -/
theorem IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure [Nonempty ι] {Ω : Type*}
    [MeasurableSpace Ω] {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a)
    (n : ℕ) :
    μ.map (fun ω c => #{i ∈ range n | X i ω = c}) = dirichletMultinomialMeasure n a := by
  sorry

/-- 1.4. For a nonempty proper set `s` of colours, the number of draws with colour in `s` among
the first `n` has the beta-binomial law `BetaBin(n, ∑ c ∈ s, a c, ∑ c ∈ sᶜ, a c)`. -/
theorem IsPolyaUrn.map_card_eq_betaBinomialMeasure {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) (n : ℕ)
    {s : Finset ι} (hs : s.Nonempty) (hsc : sᶜ.Nonempty) :
    μ.map (fun ω => #{i ∈ range n | X i ω ∈ s}) =
      betaBinomialMeasure n (∑ c ∈ s, a c) (∑ c ∈ sᶜ, a c) := by
  sorry

/-- 1.5. Merging colours along a surjection `f` gives a Pólya urn whose initial weights are the
sums of the merged weights. -/
theorem IsPolyaUrn.comp_surjective {κ : Type*} [Fintype κ] [DecidableEq κ] [MeasurableSpace κ]
    [MeasurableSingletonClass κ] {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) {f : ι → κ}
    (hf : Function.Surjective f) :
    IsPolyaUrn μ (fun i ω => f (X i ω)) (fun j => ∑ c with f c = j, a c) := by
  sorry

/-! ## Layer 2: the predictive rule and the Dirichlet mixture -/

/-- 2.1. The predictive rule: given the first `n` draws, the next draw has colour `c` with
conditional probability `urnProportion a X c n = (a c + #{i < n | X i = c}) / (∑ j, a j + n)`. -/
theorem IsPolyaUrn.condExp_indicator_eq {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) (c : ι) (n : ℕ) :
    μ[{ω | X n ω = c}.indicator (fun _ => (1 : ℝ)) | drawFiltration X h.measurable n]
      =ᵐ[μ] urnProportion a X c n := by
  sorry

/-- 2.2. Recognition of a Pólya urn from its one-step predictive probabilities, for any
filtration `𝓖` to which the draws are adapted with one step of delay: if, given `𝓖 n`, the
draw `X n` has colour `c` with conditional probability `urnProportion a X c n`, then `X` is the
draw sequence of a Pólya urn with weights `a`. -/
theorem isPolyaUrn_of_condExp_indicator {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {X : ℕ → Ω → ι} {a : ι → ℝ} (ha : ∀ c, 0 < a c)
    (𝓖 : Filtration ℕ mΩ) (hX : ∀ i, Measurable[𝓖 (i + 1)] (X i))
    (hpred : ∀ n c, μ[{ω | X n ω = c}.indicator (fun _ => (1 : ℝ)) | 𝓖 n]
      =ᵐ[μ] urnProportion a X c n) :
    IsPolyaUrn μ X a := by
  sorry

/-- 2.3. A measurable `ι`-valued process is the draw sequence of a Pólya urn with positive
weights `a` if and only if its path law is the Dirichlet mixture `polyaUrnLaw p₀ a`, for any
fallback point `p₀`. -/
theorem isPolyaUrn_iff_pathLaw_eq {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (ha : ∀ c, 0 < a c)
    (hX : ∀ i, Measurable (X i)) (p₀ : StdSimplex ℝ≥0 ι) :
    IsPolyaUrn μ X a ↔ pathLaw μ X = polyaUrnLaw p₀ a := by
  sorry

/-- 2.4. Draws that are conditionally i.i.d. with law `categoricalMeasure Θ` given a random
point `Θ` of the simplex with law `Dir(a)` form the draw sequence of a Pólya urn with weights
`a`. -/
theorem isPolyaUrn_of_conditionallyIIDWith [Nonempty ι] {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (ha : ∀ c, 0 < a c)
    (hX : ∀ i, Measurable (X i)) {Θ : Ω → StdSimplex ℝ≥0 ι}
    (hlaw : μ.map (fun ω => weightVector (Θ ω)) = dirichletMeasure a)
    (hc : ConditionallyIIDWith μ X fun ω => ⟨categoricalMeasure (Θ ω), inferInstance⟩) :
    IsPolyaUrn μ X a := by
  sorry

/-! ## Layer 3: the proportions and their limit -/

/-- 3.1. The proportion of each colour is a martingale for the filtration of past draws. -/
theorem IsPolyaUrn.martingale_urnProportion {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) (c : ι) :
    Martingale (urnProportion a X c) (drawFiltration X h.measurable) μ := by
  sorry

/-- 3.2. Blackwell–MacQueen. The colour proportions and the colour frequencies converge almost
surely, jointly in all colours, to a random point `Θ` of the simplex, and `Θ` has law
`dirichletMeasure a`. -/
theorem IsPolyaUrn.exists_tendsto_dirichletMeasure [Nonempty ι] {Ω : Type*}
    [MeasurableSpace Ω] {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) :
    ∃ Θ : Ω → StdSimplex ℝ≥0 ι, Measurable Θ ∧
      (∀ᵐ ω ∂μ, ∀ c, Tendsto (fun n => urnProportion a X c n ω) atTop
        (𝓝 ((Θ ω).weights c : ℝ))) ∧
      (∀ᵐ ω ∂μ, ∀ c, Tendsto (fun n : ℕ => (#{i ∈ range n | X i ω = c} : ℝ) / n) atTop
        (𝓝 ((Θ ω).weights c : ℝ))) ∧
      μ.map (fun ω => weightVector (Θ ω)) = dirichletMeasure a := by
  sorry

/-- 3.3. Given the limit `Θ` of the colour proportions, the draws are conditionally i.i.d. with
law `categoricalMeasure Θ`. -/
theorem IsPolyaUrn.conditionallyIIDWith_limit {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a)
    {Θ : Ω → StdSimplex ℝ≥0 ι} (hΘ : Measurable Θ)
    (hlim : ∀ᵐ ω ∂μ, ∀ c, Tendsto (fun n => urnProportion a X c n ω) atTop
      (𝓝 ((Θ ω).weights c : ℝ))) :
    ConditionallyIIDWith μ X fun ω => ⟨categoricalMeasure (Θ ω), inferInstance⟩ := by
  sorry

/-- 3.4. The proportion of colour `c` after `n` draws is the conditional expectation of its
almost sure limit given the first `n` draws. -/
theorem IsPolyaUrn.urnProportion_ae_eq_condExp {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a) (c : ι) {θ : Ω → ℝ}
    (hlim : ∀ᵐ ω ∂μ, Tendsto (fun n => urnProportion a X c n ω) atTop (𝓝 (θ ω))) (n : ℕ) :
    urnProportion a X c n =ᵐ[μ] μ[θ | drawFiltration X h.measurable n] := by
  sorry

/-- 3.5. The posterior of the limit given the draw history: conditionally on the first `n`
draws being the word `w`, the limit `Θ` of the colour proportions has law
`Dir(a + k(w))`, where `k(w) c` is the number of letters `c` in `w`. -/
theorem IsPolyaUrn.cond_map_weightVector_eq_dirichletMeasure [Nonempty ι] {Ω : Type*}
    [MeasurableSpace Ω] {μ : Measure Ω} {X : ℕ → Ω → ι} {a : ι → ℝ} (h : IsPolyaUrn μ X a)
    {Θ : Ω → StdSimplex ℝ≥0 ι} (hΘ : Measurable Θ)
    (hlim : ∀ᵐ ω ∂μ, ∀ c, Tendsto (fun n => urnProportion a X c n ω) atTop
      (𝓝 ((Θ ω).weights c : ℝ)))
    {n : ℕ} (w : Fin n → ι) :
    (μ[|{ω | ∀ i : Fin n, X i.val ω = w i}]).map (fun ω => weightVector (Θ ω)) =
      dirichletMeasure fun c => a c + (#{i | w i = c} : ℕ) := by
  sorry

/-! ## Layer 4: two colours, coin flips and Beta laws -/

/-- 4.1. Bayes–Laplace rule of succession. Coins that are conditionally i.i.d. with bias `Θ`
given `Θ`, where `Θ` has law `Beta(a true, a false)`, form the draw sequence of a Pólya urn with
weights `a`: given `k` heads in `n` flips, the next flip is a head with probability
`(a true + k) / (a true + a false + n)`. -/
theorem isPolyaUrn_of_conditionallyIIDWith_coinKernel {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → Bool} {a : Bool → ℝ} (ha : ∀ c, 0 < a c)
    (hX : ∀ i, Measurable (X i)) {Θ : Ω → I}
    (hlaw : μ.map (fun ω => (Θ ω : ℝ)) = betaMeasure (a true) (a false))
    (hc : ConditionallyIIDWith μ X fun ω => coinKernel (Θ ω)) :
    IsPolyaUrn μ X a := by
  sorry

/-- 4.2. For a two-colour urn, the proportion of `true` and the frequency of `true` converge
almost surely to a common limit `Θ` in `[0, 1]` with law `Beta(a true, a false)`, and given `Θ`
the draws are conditionally i.i.d. coin flips with bias `Θ`. -/
theorem IsPolyaUrn.exists_tendsto_betaMeasure {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {X : ℕ → Ω → Bool} {a : Bool → ℝ} (h : IsPolyaUrn μ X a) :
    ∃ Θ : Ω → I, Measurable Θ ∧
      (∀ᵐ ω ∂μ, Tendsto (fun n => urnProportion a X true n ω) atTop (𝓝 (Θ ω : ℝ))) ∧
      (∀ᵐ ω ∂μ, Tendsto (fun n : ℕ => (#{i ∈ range n | X i ω = true} : ℝ) / n) atTop
        (𝓝 (Θ ω : ℝ))) ∧
      μ.map (fun ω => (Θ ω : ℝ)) = betaMeasure (a true) (a false) ∧
      ConditionallyIIDWith μ X fun ω => coinKernel (Θ ω) := by
  sorry

end TauCetiRoadmap.PolyaUrnsAndExchangeableSequences
