import Mathlib
import TauCeti.Analysis.Convex.FiniteMean
import TauCeti.Probability.Distributions.FisherSnedecor.Basic
import TauCeti.Probability.Distributions.Wishart.Basic

/-!
# Wilks' Λ and multivariate analysis of variance: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions they
need; every definition has a real body.

The headlines are: the law of Wilks' ratio `det E / det (E + H)` for independent Gaussian-Gram
(Wishart) matrices `E` and `H` of a common positive definite scale, as a product of independent
beta variables (`hasLaw_wilksLambda_wilksMeasure`); its specialisation to the Gaussian linear
model and to the one-way layout (`hasLaw_wilksLambda_linearModel`, `hasLaw_wilksLambda_oneWay`);
the likelihood-ratio characterisation (`exists_isGreatest_sampleLikelihood_div_eq`); the symmetry
of Wilks' law (`wilksMeasure_symm`); and the exact `F` laws when the dimension or the hypothesis
degrees of freedom is one or two (`map_wilksMeasure_one_eq_fisherSnedecor`,
`map_wilksMeasure_two_eq_fisherSnedecor`).

Conventions: an observation is a row `Y r : EuclideanSpace ℝ (Fin p)` indexed by a finite type
`ι`; a column is the vector `r ↦ Y r j` of `EuclideanSpace ℝ ι`; the Gaussian-Gram law of degree
`ν` and scale `S` is Tau Ceti's `wishartGramMeasure ν S`, carried by the symmetric matrices.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Module TauCeti.Probability
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.WilksLambdaAndMANOVA

/-! ## Layer 1: sums of squares and products -/

section Definitions

variable {p : ℕ}

/-- 1.1: Wilks' ratio `det E / det (E + H)` of an error matrix `E` and a hypothesis matrix `H`.
When `det (E + H) = 0` it is `0` by Lean's division convention. -/
def wilksLambda (E H : Matrix (Fin p) (Fin p) ℝ) : ℝ :=
  E.det / (E + H).det

/-- 1.1: the matrix of sums of squares and products of the columns of a sample projected onto a
subspace `K` of the observation space: its `(j, k)` entry is `⟪P_K yⱼ, P_K yₖ⟫` for the columns
`yⱼ = (r ↦ Y r j)`. -/
def projectedSSCP {ι : Type*} [Fintype ι] (K : Submodule ℝ (EuclideanSpace ℝ ι))
    (Y : ι → EuclideanSpace ℝ (Fin p)) : selfAdjoint.submodule ℝ (Matrix (Fin p) (Fin p) ℝ) :=
  ⟨Matrix.gram ℝ fun j ↦ K.starProjection (WithLp.toLp 2 fun r ↦ Y r j),
    Matrix.isHermitian_iff_isSelfAdjoint.1 (Matrix.isHermitian_gram ℝ _)⟩

/-- 2.1: Wilks' law `Λ(p, ν, q)`, the law of the product of `p` independent beta variables, the
`i`-th (counted from `0`) with parameters `(ν - i) / 2` and `q / 2`. -/
def wilksMeasure (p ν q : ℕ) : Measure ℝ :=
  (Measure.pi fun i : Fin p ↦ betaMeasure (((ν : ℝ) - (i : ℕ)) / 2) ((q : ℝ) / 2)).map
    fun x ↦ ∏ i, x i

end Definitions

section OneWay

variable {p : ℕ} {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- 1.2: the group space of a one-way layout `g`: the span of the indicator vectors of the
groups `{r | g r = j}`. -/
def groupSpace (g : ι → G) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  Submodule.span ℝ (Set.range fun j : G ↦ WithLp.toLp 2 fun r ↦ if g r = j then (1 : ℝ) else 0)

/-- 1.2: the line of constant vectors in the observation space. -/
def constantSpace (ι : Type*) [Fintype ι] : Submodule ℝ (EuclideanSpace ℝ ι) :=
  ℝ ∙ (WithLp.toLp 2 fun _ : ι ↦ (1 : ℝ))

/-- 1.2: the mean of the observations of group `j`. -/
def groupMeanVec (g : ι → G) (Y : ι → EuclideanSpace ℝ (Fin p)) (j : G) :
    EuclideanSpace ℝ (Fin p) :=
  TauCeti.finiteMean ℝ fun r : {r // g r = j} ↦ Y r

/-- 1.2: the within-groups matrix `∑ᵣ (Yᵣ - Ȳ_{g r})(Yᵣ - Ȳ_{g r})ᵀ`. -/
def withinSSCP (g : ι → G) (Y : ι → EuclideanSpace ℝ (Fin p)) :
    selfAdjoint.submodule ℝ (Matrix (Fin p) (Fin p) ℝ) :=
  wishartGram fun r ↦ Y r - groupMeanVec g Y (g r)

/-- 1.2: the between-groups matrix `∑ᵣ (Ȳ_{g r} - Ȳ)(Ȳ_{g r} - Ȳ)ᵀ`, with `Ȳ` the grand mean. -/
def betweenSSCP (g : ι → G) (Y : ι → EuclideanSpace ℝ (Fin p)) :
    selfAdjoint.submodule ℝ (Matrix (Fin p) (Fin p) ℝ) :=
  wishartGram fun r ↦ groupMeanVec g Y (g r) - TauCeti.finiteMean ℝ Y

/-- 1.2: the one-way decomposition. The within-groups matrix is the matrix of the columns
projected onto the orthogonal complement of the group space, the between-groups matrix is the
one projected onto the part of the group space orthogonal to the constants, and their sum is the
scatter matrix `∑ᵣ (Yᵣ - Ȳ)(Yᵣ - Ȳ)ᵀ`. -/
theorem withinSSCP_betweenSSCP_eq (g : ι → G) (Y : ι → EuclideanSpace ℝ (Fin p)) :
    withinSSCP g Y = projectedSSCP (groupSpace g)ᗮ Y ∧
      betweenSSCP g Y = projectedSSCP (groupSpace g ⊓ (constantSpace ι)ᗮ) Y ∧
      withinSSCP g Y + betweenSSCP g Y = wishartGram fun r ↦ Y r - TauCeti.finiteMean ℝ Y := by
  sorry

end OneWay

section Likelihood

variable {p : ℕ} {ι : Type*} [Fintype ι]

/-- 1.3: the Gaussian likelihood of the mean rows `M` and the covariance `C` at the sample `Y`,
the product over `r` of `((2π)ᵖ det C)^(-1/2) exp (-⟪Yᵣ - Mᵣ, C⁻¹ (Yᵣ - Mᵣ)⟫ / 2)`. -/
def sampleLikelihood (M : ι → EuclideanSpace ℝ (Fin p)) (C : Matrix (Fin p) (Fin p) ℝ)
    (Y : ι → EuclideanSpace ℝ (Fin p)) : ℝ :=
  ∏ r, (√((2 * Real.pi) ^ p * C.det))⁻¹ *
    Real.exp (-⟪Y r - M r, (C⁻¹).toEuclideanLin (Y r - M r)⟫ / 2)

/-- 1.3: the Gaussian model with mean columns in the subspace `L` and a positive definite
covariance. -/
def gaussianModel (L : Submodule ℝ (EuclideanSpace ℝ ι)) :
    Set ((ι → EuclideanSpace ℝ (Fin p)) × Matrix (Fin p) (Fin p) ℝ) :=
  {θ | (∀ j, (WithLp.toLp 2 fun r ↦ θ.1 r j) ∈ L) ∧ θ.2.PosDef}

/-- 1.3: the likelihood ratio. For subspaces `L₀ ≤ L` and a sample whose error matrix
`E = projectedSSCP Lᗮ Y` is positive definite, the likelihood attains its maximum over each of the
two Gaussian models, and the maximum under `L₀` divided by the maximum under `L` is `Λ ^ (N / 2)`,
with `Λ = wilksLambda E H`, `H = projectedSSCP (L ⊓ L₀ᗮ) Y` and `N` the number of rows. -/
theorem exists_isGreatest_sampleLikelihood_div_eq {L₀ L : Submodule ℝ (EuclideanSpace ℝ ι)}
    (hL : L₀ ≤ L) (Y : ι → EuclideanSpace ℝ (Fin p))
    (hE : (projectedSSCP Lᗮ Y : Matrix (Fin p) (Fin p) ℝ).PosDef) :
    ∃ ℓ₀ ℓ : ℝ,
      IsGreatest ((fun θ ↦ sampleLikelihood θ.1 θ.2 Y) '' gaussianModel L) ℓ ∧
      IsGreatest ((fun θ ↦ sampleLikelihood θ.1 θ.2 Y) '' gaussianModel L₀) ℓ₀ ∧
      ℓ₀ / ℓ = wilksLambda (projectedSSCP Lᗮ Y : Matrix (Fin p) (Fin p) ℝ)
        (projectedSSCP (L ⊓ L₀ᗮ) Y) ^ ((Fintype.card ι : ℝ) / 2) := by
  sorry

end Likelihood

/-! ## Layer 2: Wilks' law -/

section WilksLaw

/-- 2.1: the Mellin transform of Wilks' law. For `1 ≤ q` and `s > -(ν - p + 1) / 2`,
`E Λˢ = ∏ᵢ Γ(aᵢ + s) Γ(aᵢ + q/2) / (Γ(aᵢ) Γ(aᵢ + q/2 + s))` with `aᵢ = (ν - i) / 2`. For
`ν < p` both sides are `0`: the law is the zero measure, and the factor with `aᵢ = 0` vanishes
because `Γ 0 = 0`. -/
theorem integral_rpow_wilksMeasure {p ν q : ℕ} (hq : 1 ≤ q) {s : ℝ}
    (hs : -(((ν : ℝ) - p + 1) / 2) < s) :
    ∫ x, x ^ s ∂wilksMeasure p ν q =
      ∏ i : Fin p,
        Real.Gamma (((ν : ℝ) - (i : ℕ)) / 2 + s) * Real.Gamma (((ν : ℝ) - (i : ℕ)) / 2 + q / 2) /
          (Real.Gamma (((ν : ℝ) - (i : ℕ)) / 2) *
            Real.Gamma (((ν : ℝ) - (i : ℕ)) / 2 + q / 2 + s)) := by
  sorry

/-- 2.2: the symmetry of Wilks' law: `Λ(p, ν, q) = Λ(q, ν + q - p, p)` for `1 ≤ p` and
`1 ≤ q`. For `ν < p` both sides are the zero measure. -/
theorem wilksMeasure_symm {p ν q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) :
    wilksMeasure p ν q = wilksMeasure q (ν + q - p) p := by
  sorry

/-- 2.3: the exact `F` laws when the hypothesis degrees of freedom or the dimension is one. For
`1 ≤ p ≤ ν`, `((ν - p + 1) / p) (1 - Λ) / Λ` has Snedecor's law `F(p, ν - p + 1)` under
`Λ(p, ν, 1)`; for `1 ≤ ν` and `1 ≤ q`, `(ν / q) (1 - Λ) / Λ` has law `F(q, ν)` under
`Λ(1, ν, q)`. Outside these ranges (but with `1 ≤ p` in the first identity) both sides are the
zero measure, so no further hypothesis is stated. -/
theorem map_wilksMeasure_one_eq_fisherSnedecor {p ν q : ℕ} :
    (1 ≤ p →
      (wilksMeasure p ν 1).map (fun x ↦ ((ν : ℝ) - p + 1) / p * ((1 - x) / x)) =
        fisherSnedecorMeasure p ((ν : ℝ) - p + 1)) ∧
    ((wilksMeasure 1 ν q).map (fun x ↦ (ν : ℝ) / q * ((1 - x) / x)) =
        fisherSnedecorMeasure q ν) := by
  sorry

/-- 2.4: the exact `F` laws when the dimension or the hypothesis degrees of freedom is two. For
`2 ≤ ν` and `1 ≤ q`, `((ν - 1) / q) (1 - √Λ) / √Λ` has law `F(2q, 2(ν - 1))` under
`Λ(2, ν, q)`; for `1 ≤ p ≤ ν`, `((ν - p + 1) / p) (1 - √Λ) / √Λ` has law `F(2p, 2(ν - p + 1))`
under `Λ(p, ν, 2)`. Outside these ranges (but with `1 ≤ p` in the second identity) both sides
are the zero measure, so no further hypothesis is stated. -/
theorem map_wilksMeasure_two_eq_fisherSnedecor {p ν q : ℕ} :
    ((wilksMeasure 2 ν q).map (fun x ↦ ((ν : ℝ) - 1) / q * ((1 - √x) / √x)) =
        fisherSnedecorMeasure (2 * q) (2 * ((ν : ℝ) - 1))) ∧
    (1 ≤ p →
      (wilksMeasure p ν 2).map (fun x ↦ ((ν : ℝ) - p + 1) / p * ((1 - √x) / √x)) =
        fisherSnedecorMeasure (2 * p) (2 * ((ν : ℝ) - p + 1))) := by
  sorry

end WilksLaw

/-! ## Layer 3: Gaussian samples -/

section Gaussian

variable {p : ℕ} {ι : Type*} [Fintype ι] {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 3.1: the matrix form of Cochran's theorem. Let the rows of `Y` be independent with laws
`N(μ r, S)` and let `K a` be pairwise orthogonal subspaces of the observation space that
annihilate the mean columns. Then the matrices `projectedSSCP (K a) Y` are independent, and the
`a`-th has the Gaussian-Gram law of degree `dim K a` and scale `S`. -/
theorem hasLaw_pi_projectedSSCP {Y : Ω → ι → EuclideanSpace ℝ (Fin p)}
    {μ : ι → EuclideanSpace ℝ (Fin p)} {S : Matrix (Fin p) (Fin p) ℝ}
    (hY : HasLaw Y (Measure.pi fun r ↦ multivariateGaussian (μ r) S) P)
    {κ : Type*} [Fintype κ] (K : κ → Submodule ℝ (EuclideanSpace ℝ ι))
    (hK : Pairwise fun a b ↦ K a ⟂ K b)
    (hμ : ∀ a j, (K a).starProjection (WithLp.toLp 2 fun r ↦ μ r j) = 0) :
    HasLaw (fun ω a ↦ projectedSSCP (K a) (Y ω))
      (Measure.pi fun a ↦ wishartGramMeasure (finrank ℝ (K a)) S) P := by
  sorry

/-- 3.2: Wilks' theorem. If `W` and `B` are independent with Gaussian-Gram laws of degrees `ν`
and `q` and a common positive definite scale, `p ≤ ν` and `1 ≤ q`, then
`det W / det (W + B)` has Wilks' law `Λ(p, ν, q)`. -/
theorem hasLaw_wilksLambda_wilksMeasure
    {W B : Ω → selfAdjoint.submodule ℝ (Matrix (Fin p) (Fin p) ℝ)} {ν q : ℕ}
    {S : Matrix (Fin p) (Fin p) ℝ} (hS : S.PosDef) (hW : HasLaw W (wishartGramMeasure ν S) P)
    (hB : HasLaw B (wishartGramMeasure q S) P) (hWB : IndepFun W B P) (hp : p ≤ ν)
    (hq : 1 ≤ q) :
    HasLaw (fun ω ↦ wilksLambda (W ω : Matrix (Fin p) (Fin p) ℝ) (B ω)) (wilksMeasure p ν q) P := by
  sorry

/-- 3.3: Wilks' test in the Gaussian linear model. Let the rows of `Y` be independent with laws
`N(μ r, S)`, `S` positive definite, with mean columns in `L₀ ≤ L`. If `p + dim L ≤ N` and
`dim L₀ < dim L`, then `wilksLambda (projectedSSCP Lᗮ Y) (projectedSSCP (L ⊓ L₀ᗮ) Y)` has
Wilks' law `Λ(p, N - dim L, dim L - dim L₀)`, whatever `S` and the mean. -/
theorem hasLaw_wilksLambda_linearModel {Y : Ω → ι → EuclideanSpace ℝ (Fin p)}
    {μ : ι → EuclideanSpace ℝ (Fin p)} {S : Matrix (Fin p) (Fin p) ℝ} (hS : S.PosDef)
    (hY : HasLaw Y (Measure.pi fun r ↦ multivariateGaussian (μ r) S) P)
    {L₀ L : Submodule ℝ (EuclideanSpace ℝ ι)} (hL : L₀ ≤ L)
    (hμ : ∀ j, (WithLp.toLp 2 fun r ↦ μ r j) ∈ L₀)
    (hN : p + finrank ℝ L ≤ Fintype.card ι) (hq : finrank ℝ L₀ < finrank ℝ L) :
    HasLaw (fun ω ↦ wilksLambda (projectedSSCP Lᗮ (Y ω) : Matrix (Fin p) (Fin p) ℝ)
        (projectedSSCP (L ⊓ L₀ᗮ) (Y ω)))
      (wilksMeasure p (Fintype.card ι - finrank ℝ L) (finrank ℝ L - finrank ℝ L₀)) P := by
  sorry

/-- 3.4: one-way multivariate analysis of variance. Let the rows of `Y` be independent with the
common law `N(m, S)`, `S` positive definite, let `g` be a layout with `k ≥ 2` nonempty groups and
`p + k ≤ N`. Then `wilksLambda (withinSSCP g Y) (betweenSSCP g Y)` has Wilks' law
`Λ(p, N - k, k - 1)`. -/
theorem hasLaw_wilksLambda_oneWay {G : Type*} [DecidableEq G]
    {Y : Ω → ι → EuclideanSpace ℝ (Fin p)} {m : EuclideanSpace ℝ (Fin p)}
    {S : Matrix (Fin p) (Fin p) ℝ} (hS : S.PosDef)
    (hY : HasLaw Y (Measure.pi fun _ : ι ↦ multivariateGaussian m S) P) (g : ι → G)
    (hk : 2 ≤ (Finset.univ.image g).card)
    (hN : p + (Finset.univ.image g).card ≤ Fintype.card ι) :
    HasLaw (fun ω ↦ wilksLambda (withinSSCP g (Y ω) : Matrix (Fin p) (Fin p) ℝ)
        (betweenSSCP g (Y ω)))
      (wilksMeasure p (Fintype.card ι - (Finset.univ.image g).card)
        ((Finset.univ.image g).card - 1)) P := by
  sorry

end Gaussian

end TauCetiRoadmap.WilksLambdaAndMANOVA
