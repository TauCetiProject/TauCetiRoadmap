import Mathlib
import TauCeti.Combinatorics.Enumerative.Partition.Conjugate
import TauCeti.Combinatorics.Young.BetaNumbers
import TauCeti.Combinatorics.Young.HookLength.Basic

/-!
# Partition function asymptotics: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the results of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need. The README's other targets (forms of a headline, coefficient
restatements, special cases and corollaries) are stated there in prose with their locators or
proof routes, and are not stated here.

The headline theorems, each with `sorry`, are those the README's Summary names:
`Nat.Partition.mul_card_restricted_eq_sum` (1.2),
`PowerSeries.X_mul_derivative_pentagonalSeries` (1.3), `YoungDiagram.exists_frobenius_eq` (2.2),
`Nat.Partition.card_selfConjugates_eq_card_oddDistincts` and
`Nat.Partition.hasProd_selfConjugates` (2.3), `Nat.Partition.card_selfConjugates_durfeeSize`
(2.4), `partitionGenFun_mul_eulerFunction` (3.1), `card_partition_le_exp` (3.2),
`partitionGenFun_modular` (3.3), `log_partitionGenFun_exp_neg_bounds` (3.4),
`isEquivalent_coeff_of_saddleCone` (4.3), `isEquivalent_card_partition` (5.1),
`isEquivalent_card_distincts` (5.2) and `isEquivalent_card_selfConjugates` (5.3).

The other statements with `sorry` are API of the owned definitions and lemmas of the routes,
which later statements use: the counts of 1.1, the Durfee-size facts of 2.1, the API of 3.1, the
real-axis bound of 3.2, the relation to eta of 3.3, the bounds of 3.5, the major arc of 4.2, and
the generating functions and minor-arc bounds of 5.2 and 5.3. They are targets as well.

Three lemmas are proved and are not targets: `YoungDiagram.durfeeSize_transpose` (2.1) and the
bridges `YoungDiagram.frobeniusArms_eq_image_armLength` and
`YoungDiagram.frobeniusLegs_eq_image_legLength` (2.2) from the set form of the Frobenius
coordinates to the coordinates of SymmetricFunctions §2.3, which are stated with Tau Ceti's
`YoungDiagram.armLength` and `YoungDiagram.legLength`. The strict decrease of the coordinates,
their size formula, their injectivity and their exchange under transposition are owned by
SymmetricFunctions §2.3 and are not stated here.

Conventions (README, Conventions): `p(n)` is `Fintype.card (Nat.Partition n)`; partitions with
parts restricted by a predicate are Mathlib's `Nat.Partition.restricted`; `σ(k)` is
`ArithmeticFunction.sigma 1 k`. The analytic generating function `partitionGenFun q` is the sum
`∑ p(n) qⁿ`, convergent on the open unit disc and `0` (the `tsum` junk value) off it. Points of
the right half-plane are written `z = t + iθ`, with `q = e^(-z)` on the punctured unit disc.
Square roots are Mathlib's principal `Complex.sqrt`, and `z ^ (β : ℂ)` is the principal power.

No definition of another roadmap is needed: the partition series of
QSeriesPartitionsAndMockModularForms 3.5 is written in Mathlib's vocabulary, and the Frobenius
coordinates of SymmetricFunctions §2.3 in Tau Ceti's.

The definitions below (`YoungDiagram.durfeeSize`, `YoungDiagram.frobeniusArms`,
`YoungDiagram.frobeniusLegs`, `Nat.Partition.selfConjugates`, `partitionGenFun`, `saddleCone`)
are owned by this roadmap and stated with their intended bodies; in Tau Ceti they live in the
namespace `TauCeti`. The extensions of Mathlib's namespaces are written
`TauCetiRoadmap.PartitionFunctionAsymptotics.Nat.Partition` and
`TauCetiRoadmap.PartitionFunctionAsymptotics.YoungDiagram`; inside them Mathlib's declarations
are reached with `_root_`. The section numbers in docstrings are those of the README. A `#check`
after a section records a declaration of Mathlib or Tau Ceti that the README names for that
section and that no statement here mentions.
-/

noncomputable section

open Finset Filter Asymptotics Complex
open scoped Topology Real PowerSeries.WithPiTopology

namespace TauCetiRoadmap.PartitionFunctionAsymptotics

/-! ## Layer 1: divisor sums and the logarithmic derivative -/

namespace Nat.Partition

/-! ### 1.1 Multiplicities of a part -/

/-- Removing `j` copies of a permitted part `d`: the partitions of `n` with parts in `p` and at
least `j` parts equal to `d` are counted by the partitions of `n - j d` with parts in `p`.
(README 1.1) -/
theorem card_restricted_le_count {n d : ℕ} (j : ℕ) (p : ℕ → Prop) [DecidablePred p]
    (hd : 0 < d) (hpd : p d) :
    #{μ ∈ _root_.Nat.Partition.restricted n p | j ≤ μ.parts.count d} =
      if j * d ≤ n then #(_root_.Nat.Partition.restricted (n - j * d) p) else 0 := by
  sorry

/-- The total number of parts equal to a permitted part `d` over the partitions of `n` with parts
in `p` is `∑_{1 ≤ j ≤ n / d} p_S(n - j d)`. (README 1.1) -/
theorem sum_count_parts_restricted {n d : ℕ} (p : ℕ → Prop) [DecidablePred p] (hd : 0 < d)
    (hpd : p d) :
    ∑ μ ∈ _root_.Nat.Partition.restricted n p, μ.parts.count d =
      ∑ j ∈ Icc 1 (n / d), #(_root_.Nat.Partition.restricted (n - j * d) p) := by
  sorry

-- Route tool of 1.1.
#check @Multiset.le_count_iff_replicate_le

/-! ### 1.2 The divisor-sum recurrence -/

/-- **Divisor-sum recurrence for restricted partitions** (DLMF 26.10.11): with `σ_S(k)` the sum
of the divisors of `k` in `S`, `n p_S(n) = ∑_{k=1}^{n} σ_S(k) p_S(n - k)`. (README 1.2) -/
theorem mul_card_restricted_eq_sum (n : ℕ) (p : ℕ → Prop) [DecidablePred p] :
    n * #(_root_.Nat.Partition.restricted n p) =
      ∑ k ∈ Icc 1 n, (∑ d ∈ k.divisors.filter p, d) *
        #(_root_.Nat.Partition.restricted (n - k) p) := by
  sorry

-- Route tools of 1.2 and of its cases.
#check @Nat.Partition.parts_sum
#check @ArithmeticFunction.sigma_one_apply
#check @Nat.Partition.card_odds_eq_card_distincts
#check @PowerSeries.coeff_mul
#check @PowerSeries.coeff_derivative

end Nat.Partition

/-! ### 1.3 The logarithmic derivative of the Euler product -/

/-- **Logarithmic derivative of the Euler product**: `X E′ = -E ∑ σ(k) Xᵏ` for
`E = ∏_{k ≥ 1} (1 - Xᵏ)`, Mathlib's `pentagonalSeries`, over every commutative ring.
(README 1.3) -/
theorem PowerSeries.X_mul_derivative_pentagonalSeries (R : Type*) [CommRing R] :
    _root_.PowerSeries.X * _root_.PowerSeries.derivative (R := R)
        (_root_.PowerSeries.pentagonalSeries R) =
      -(_root_.PowerSeries.pentagonalSeries R *
        _root_.PowerSeries.mk fun k => (ArithmeticFunction.sigma 1 k : R)) := by
  sorry

-- Route tools of 1.3, and Mathlib's analytic logarithmic derivative of eta (README, Scope).
#check @PowerSeries.WithPiTopology.hasProd_one_sub_X_pow
#check @PowerSeries.map
#check @ModularForm.logDeriv_eta_eq_E2
#check @EisensteinSeries.E2

/-! ## Layer 2: Durfee squares, Frobenius coordinates and self-conjugate partitions -/

namespace YoungDiagram

/-! ### 2.1 The Durfee square -/

/-- The side of the Durfee square of a Young diagram: the number of its diagonal cells. -/
def durfeeSize (μ : _root_.YoungDiagram) : ℕ :=
  #{c ∈ μ.cells | c.1 = c.2}

/-- The diagonal cells of `μ` are `(i, i)` for `i < durfeeSize μ`. (README 2.1) -/
theorem mk_mem_iff_lt_durfeeSize (μ : _root_.YoungDiagram) (i : ℕ) :
    (i, i) ∈ μ ↔ i < durfeeSize μ := by
  sorry

/-- The Durfee square is the number of rows `i` (counted from `0`) of length greater than `i`.
(README 2.1) -/
theorem durfeeSize_eq_card_lt_rowLen (μ : _root_.YoungDiagram) :
    durfeeSize μ = #{i ∈ range (μ.colLen 0) | i < μ.rowLen i} := by
  sorry

/-- Transposition preserves the Durfee square. Proved; not a target. (README 2.1) -/
theorem durfeeSize_transpose (μ : _root_.YoungDiagram) :
    durfeeSize μ.transpose = durfeeSize μ := by
  unfold durfeeSize
  congr 1
  ext ⟨i, j⟩
  simp only [mem_filter, _root_.YoungDiagram.mem_cells, _root_.YoungDiagram.mem_transpose]
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨h, rfl⟩
  · rintro ⟨h, rfl⟩
    exact ⟨h, rfl⟩

/-- The Durfee square fits in the diagram. (README 2.1) -/
theorem durfeeSize_sq_le_card (μ : _root_.YoungDiagram) : durfeeSize μ ^ 2 ≤ μ.card := by
  sorry

-- Route tools of 2.1.
#check @YoungDiagram.mem_iff_lt_rowLen
#check @YoungDiagram.card_transpose

/-! ### 2.2 Frobenius coordinates in set form -/

/-- The arms of the diagonal hooks of `μ`, as a finite set: the numbers `rowLen i - i - 1` for
`i < durfeeSize μ`. They are the values of the sequence `aᵢ` of SymmetricFunctions §2.3
(`frobeniusArms_eq_image_armLength`). -/
def frobeniusArms (μ : _root_.YoungDiagram) : Finset ℕ :=
  (range (durfeeSize μ)).image fun i => μ.rowLen i - i - 1

/-- The legs of the diagonal hooks of `μ`, as a finite set: the arms of its transpose. They are
the values of the sequence `bᵢ` of SymmetricFunctions §2.3
(`frobeniusLegs_eq_image_legLength`). -/
def frobeniusLegs (μ : _root_.YoungDiagram) : Finset ℕ :=
  frobeniusArms μ.transpose

/-- The arms in set form are the arm lengths `aᵢ = armLength μ (i, i)`, `i < r`, of the Frobenius
coordinates of SymmetricFunctions §2.3. Proved; not a target. (README 2.2) -/
theorem frobeniusArms_eq_image_armLength (μ : _root_.YoungDiagram) :
    frobeniusArms μ = (range (durfeeSize μ)).image fun i => μ.armLength (i, i) := by
  simp [frobeniusArms, _root_.YoungDiagram.armLength_def]

/-- The legs in set form are the leg lengths `bᵢ = legLength μ (i, i)`, `i < r`, of the Frobenius
coordinates of SymmetricFunctions §2.3. Proved; not a target. (README 2.2) -/
theorem frobeniusLegs_eq_image_legLength (μ : _root_.YoungDiagram) :
    frobeniusLegs μ = (range (durfeeSize μ)).image fun i => μ.legLength (i, i) := by
  simp [frobeniusLegs, frobeniusArms, durfeeSize_transpose, _root_.YoungDiagram.legLength_def]

/-- Every pair of finite sets of naturals of equal cardinality is the Frobenius coordinates of a
diagram. (README 2.2) -/
theorem exists_frobenius_eq {A B : Finset ℕ} (h : #A = #B) :
    ∃ μ : _root_.YoungDiagram, frobeniusArms μ = A ∧ frobeniusLegs μ = B := by
  sorry

-- Route tool of 2.2, and the beta numbers of a Check of 2.2.
#check @Finset.sort
#check @YoungDiagram.betaNumber

end YoungDiagram

namespace Nat.Partition

/-! ### 2.3 Self-conjugate partitions -/

/-- The self-conjugate partitions of `n`: those equal to their conjugate. -/
def selfConjugates (n : ℕ) : Finset n.Partition :=
  {μ | μ.conjugate = μ}

/-- **Self-conjugate partitions** (Stanley EC1, Proposition 1.8.4; Charalambides, Theorem 10.8):
they are equinumerous with the partitions into distinct odd parts. (README 2.3) -/
theorem card_selfConjugates_eq_card_oddDistincts (n : ℕ) :
    #(selfConjugates n) = #(_root_.Nat.Partition.oddDistincts n) := by
  sorry

/-- **Generating function of self-conjugate partitions** (Stanley EC1, (1.80)):
`∑ sc(n) Xⁿ = ∏_{i ≥ 0} (1 + X^{2i+1})` in the coefficientwise topology. (README 2.3) -/
theorem hasProd_selfConjugates (R : Type*) [CommSemiring R] [TopologicalSpace R] [T2Space R] :
    HasProd (fun i : ℕ => (1 + PowerSeries.X ^ (2 * i + 1) : PowerSeries R))
      (PowerSeries.mk fun n => (#(selfConjugates n) : R)) := by
  sorry

-- Route tools of 2.3.
#check @Nat.Partition.hasProd_genFun
#check @YoungDiagram.equivPartition
#check @YoungDiagram.ofPartition_conjugate

/-! ### 2.4 Durfee squares of self-conjugate partitions -/

/-- Self-conjugate partitions of `n` with Durfee square of side `k` correspond to partitions of
`(n - k²) / 2` into parts at most `k`. (README 2.4) -/
theorem card_selfConjugates_durfeeSize (n k : ℕ) :
    #{μ ∈ selfConjugates n |
        PartitionFunctionAsymptotics.YoungDiagram.durfeeSize
          (_root_.YoungDiagram.ofPartition μ) = k} =
      if k ^ 2 ≤ n ∧ Even (n - k ^ 2) then
        #(_root_.Nat.Partition.restricted ((n - k ^ 2) / 2) (· ≤ k))
      else 0 := by
  sorry

-- Route tools of 2.4 and of its remark.
#check @Nat.Partition.conjugate_parts
#check @YoungDiagram.colLen_ofPartition
#check @Nat.Partition.hasProd_powerSeriesMk_card_restricted

end Nat.Partition

/-! ## Layer 3: the partition generating function on the unit disc -/

/-- The partition generating function `P(q) = ∑ p(n) qⁿ`; it converges for `‖q‖ < 1`, and off
the open unit disc its value is the junk value `0` of a non-summable `tsum`. -/
def partitionGenFun (q : ℂ) : ℂ :=
  ∑' n : ℕ, (Fintype.card (_root_.Nat.Partition n) : ℂ) * q ^ n

/-! ### 3.1 Basic analytic API -/

/-- `P` is holomorphic on the open unit disc. (README 3.1) -/
theorem differentiableOn_partitionGenFun :
    DifferentiableOn ℂ partitionGenFun (Metric.ball 0 1) := by
  sorry

/-- `P` is the reciprocal of Mathlib's Euler function on the open unit disc:
`P(q) φ(q) = 1` with `φ(q) = ∏_{k ≥ 1} (1 - qᵏ)`. (README 3.1) -/
theorem partitionGenFun_mul_eulerFunction {q : ℂ} (hq : ‖q‖ < 1) :
    partitionGenFun q * eulerFunction q = 1 := by
  sorry

/-- On `[0, 1)`, `P` is real and at least `1`. (README 3.1) -/
theorem partitionGenFun_ofReal {x : ℝ} (h0 : 0 ≤ x) (h1 : x < 1) :
    (partitionGenFun x).im = 0 ∧ 1 ≤ (partitionGenFun x).re := by
  sorry

/-- `‖P(q)‖ ≤ P(‖q‖)`. (README 3.1) -/
theorem norm_partitionGenFun_le (q : ℂ) :
    ‖partitionGenFun q‖ ≤ ‖partitionGenFun (‖q‖ : ℂ)‖ := by
  sorry

/-- `P` is close to `1` near `0`: `‖P(q) - 1‖ ≤ exp (‖q‖ / (1 - ‖q‖)²) - 1`. (README 3.1) -/
theorem norm_partitionGenFun_sub_one_le {q : ℂ} (hq : ‖q‖ < 1) :
    ‖partitionGenFun q - 1‖ ≤ Real.exp (‖q‖ / (1 - ‖q‖) ^ 2) - 1 := by
  sorry

-- Route tools of 3.1.
#check @FormalMultilinearSeries.ofScalars
#check @HasFPowerSeriesOnBall.differentiableOn
#check @hasProd_eulerFunction
#check @tprod_one_add_ne_zero_of_summable
#check @Complex.hasSum_taylorSeries_neg_log

/-! ### 3.2 Elementary bounds -/

/-- **The elementary bound on the real axis**: `P(e^{-t}) ≤ exp (π² / (6t))` for `t > 0`.
(README 3.2) -/
theorem norm_partitionGenFun_exp_neg_le {t : ℝ} (ht : 0 < t) :
    ‖partitionGenFun (Real.exp (-t))‖ ≤ Real.exp (π ^ 2 / (6 * t)) := by
  sorry

/-- **The saddle-point bound**: `p(n) ≤ exp (π √(2n/3))` for every `n`. (README 3.2) -/
theorem card_partition_le_exp (n : ℕ) :
    (Fintype.card (_root_.Nat.Partition n) : ℝ) ≤ Real.exp (π * √(2 * n / 3)) := by
  sorry

-- Route tools of 3.2.
#check @hasSum_zeta_two
#check @Real.add_one_le_exp

/-! ### 3.3 The Dedekind eta function and the modular transformation -/

/-- **`P` and the Dedekind eta function**: `η(iz / 2π) P(e^{-z}) = e^{-z/24}` for `Re z > 0`.
(README 3.3) -/
theorem eta_mul_partitionGenFun {z : ℂ} (hz : 0 < z.re) :
    ModularForm.eta (I * z / (2 * π)) * partitionGenFun (cexp (-z)) = cexp (-z / 24) := by
  sorry

/-- **Modular transformation of the partition generating function** (Flajolet–Sedgewick (70)):
for `Re z > 0`, `P(e^{-z}) = √(z / 2π) exp (π² / (6z) - z / 24) P(e^{-4π²/z})`. (README 3.3) -/
theorem partitionGenFun_modular {z : ℂ} (hz : 0 < z.re) :
    partitionGenFun (cexp (-z)) =
      Complex.sqrt (z / (2 * π)) * cexp (π ^ 2 / (6 * z) - z / 24) *
        partitionGenFun (cexp (-(4 * π ^ 2 / z))) := by
  sorry

-- Route tool of 3.3.
#check @ModularForm.eta_comp_eq_csqrt_I_inv

/-! ### 3.4 The modular estimate of `log P(e^{-t})` -/

/-- **The modular estimate** (Flajolet–Sedgewick (67), with an exponentially small error): for
`t > 0` the difference `log P(e^{-t}) - (π² / (6t) + ½ log (t / 2π) - t / 24)` lies between `0`
and `e^{-s} / (1 - e^{-s})²`, `s = 4π² / t`. (README 3.4) -/
theorem log_partitionGenFun_exp_neg_bounds {t : ℝ} (ht : 0 < t) :
    0 ≤ Real.log ‖partitionGenFun (Real.exp (-t))‖ -
        (π ^ 2 / (6 * t) + Real.log (t / (2 * π)) / 2 - t / 24) ∧
      Real.log ‖partitionGenFun (Real.exp (-t))‖ -
          (π ^ 2 / (6 * t) + Real.log (t / (2 * π)) / 2 - t / 24) ≤
        Real.exp (-(4 * π ^ 2 / t)) / (1 - Real.exp (-(4 * π ^ 2 / t))) ^ 2 := by
  sorry

/-! ### 3.5 The minor-arc bound -/

/-- **Minor-arc comparison**: `‖P(q)‖ ≤ P(‖q‖) exp (Re (q / (1 - q)) - ‖q‖ / (1 - ‖q‖))`.
(README 3.5) -/
theorem norm_partitionGenFun_le_mul_exp {q : ℂ} (hq : ‖q‖ < 1) :
    ‖partitionGenFun q‖ ≤
      ‖partitionGenFun (‖q‖ : ℂ)‖ * Real.exp ((q / (1 - q)).re - ‖q‖ / (1 - ‖q‖)) := by
  sorry

/-- **Explicit minor-arc bound**: for `0 < t ≤ 1/20` and `t ≤ |θ| ≤ π`,
`‖P(e^{-(t+iθ)})‖ ≤ P(e^{-t}) exp (1 - 1 / (11t))`. (README 3.5) -/
theorem norm_partitionGenFun_exp_neg_le_of_le_abs {t θ : ℝ} (ht0 : 0 < t) (ht : t ≤ 1 / 20)
    (hθ1 : t ≤ |θ|) (hθ2 : |θ| ≤ π) :
    ‖partitionGenFun (cexp (-(t + θ * I)))‖ ≤
      ‖partitionGenFun (Real.exp (-t))‖ * Real.exp (1 - 1 / (11 * t)) := by
  sorry

-- Route tool of 3.5.
#check @Real.cos_le_one_sub_mul_cos_sq

/-! ## Layer 4: the circle method for generating functions of modular type -/

/-- The closed cone `{z | Re z > 0, |Im z| ≤ Re z}` of the right half-plane, along which the
major arcs approach `0`. -/
def saddleCone : Set ℂ :=
  {z | 0 < z.re ∧ |z.im| ≤ z.re}

/-! ### 4.2 The major arc -/

/-- **The Gaussian major arc**: if `h` is continuous on the cone and tends to `1` at `0` along
it, then with `tₙ = √(A/n)` and `z = tₙ + iθ`,
`∫_{-tₙ}^{tₙ} z^β e^{A/z + nz} h(z) dθ ∼ √π A^{β/2+1/4} e^{2√(An)} n^{-β/2-3/4}`.
(README 4.2) -/
theorem isEquivalent_integral_majorArc {A β : ℝ} (hA : 0 < A) {h : ℂ → ℂ}
    (hcont : ContinuousOn h saddleCone) (hlim : Tendsto h (𝓝[saddleCone] 0) (𝓝 1)) :
    (fun n : ℕ => ∫ θ in -√(A / n)..√(A / n),
        ((√(A / n) : ℂ) + θ * I) ^ (β : ℂ) *
          cexp (A / ((√(A / n) : ℂ) + θ * I) + n * ((√(A / n) : ℂ) + θ * I)) *
          h ((√(A / n) : ℂ) + θ * I)) ~[atTop]
      fun n : ℕ => ((√π * A ^ (β / 2 + 1 / 4) * Real.exp (2 * √(A * n)) /
        (n : ℝ) ^ (β / 2 + 3 / 4) : ℝ) : ℂ) := by
  sorry

-- Route tools of 4.1 (a prose target) and 4.2.
#check @intervalIntegral.hasSum_integral_of_dominated_convergence
#check @integral_exp_mul_complex
#check @MeasureTheory.tendsto_integral_filter_of_dominated_convergence
#check @integral_gaussian
#check @Complex.norm_cpow_le

/-! ### 4.3 The coefficient theorem -/

/-- **Coefficients of generating functions of modular type**: if `F(z) = ∑ aₙ e^{-nz}` on
`Re z > 0`, `F(z) ∼ C z^β e^{A/z}` as `z → 0` in the cone, and `F` is smaller by a factor
`e^{-c/t}` on the minor arcs `t ≤ |θ| ≤ π`, then
`aₙ ∼ C A^{β/2+1/4} e^{2√(An)} / (2 √π n^{β/2+3/4})`. (README 4.3) -/
theorem isEquivalent_coeff_of_saddleCone {a : ℕ → ℂ} {F : ℂ → ℂ} {A β : ℝ} {C : ℂ}
    (hA : 0 < A)
    (hF : ∀ z : ℂ, 0 < z.re → HasSum (fun n => a n * cexp (-z) ^ n) (F z))
    (hmajor : Tendsto (fun z => F z / (C * z ^ (β : ℂ) * cexp (A / z)))
      (𝓝[saddleCone] 0) (𝓝 1))
    (hminor : ∃ c > (0 : ℝ), ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ θ : ℝ, t ≤ |θ| → |θ| ≤ π →
      ‖F (t + θ * I)‖ ≤ ‖C‖ * t ^ β * Real.exp ((A - c) / t)) :
    a ~[atTop] fun n : ℕ => C * ((A ^ (β / 2 + 1 / 4) * Real.exp (2 * √(A * n)) /
      (2 * √π * (n : ℝ) ^ (β / 2 + 3 / 4)) : ℝ) : ℂ) := by
  sorry

/-! ## Layer 5: asymptotic counts -/

/-! ### 5.1 The Hardy–Ramanujan formula -/

/-- **Hardy–Ramanujan** (Flajolet–Sedgewick, Proposition VIII.6; DLMF 27.14.8):
`p(n) ∼ exp (π √(2n/3)) / (4 n √3)`. (README 5.1) -/
theorem isEquivalent_card_partition :
    (fun n : ℕ => (Fintype.card (_root_.Nat.Partition n) : ℝ)) ~[atTop]
      fun n : ℕ => Real.exp (π * √(2 * n / 3)) / (4 * n * √3) := by
  sorry

-- The asymptotic equivalence and the real powers of the README's Conventions.
#check @Asymptotics.IsEquivalent
#check @Real.rpow

/-! ### 5.2 Partitions into distinct parts -/

/-- The generating function of partitions into distinct parts is `P(q) / P(q²)` on the unit
disc. (README 5.2) -/
theorem hasSum_card_distincts_mul_pow {q : ℂ} (hq : ‖q‖ < 1) :
    HasSum (fun n => (#(_root_.Nat.Partition.distincts n) : ℂ) * q ^ n)
      (partitionGenFun q / partitionGenFun (q ^ 2)) := by
  sorry

/-- **Minor-arc comparison for distinct parts**, with `D(q) = P(q) / P(q²)`:
`‖D(q)‖ ≤ D(‖q‖) exp (Re (q / (1 - q²)) - ‖q‖ / (1 - ‖q‖²))`. (README 5.2) -/
theorem norm_partitionGenFun_div_le_mul_exp {q : ℂ} (hq : ‖q‖ < 1) :
    ‖partitionGenFun q / partitionGenFun (q ^ 2)‖ ≤
      ‖partitionGenFun (‖q‖ : ℂ) / partitionGenFun ((‖q‖ : ℂ) ^ 2)‖ *
        Real.exp ((q / (1 - q ^ 2)).re - ‖q‖ / (1 - ‖q‖ ^ 2)) := by
  sorry

/-- **Explicit minor-arc bound for distinct parts**: for `0 < t ≤ 1/20` and `t ≤ |θ| ≤ π`,
`‖D(e^{-(t+iθ)})‖ ≤ D(e^{-t}) exp (1 - 1 / (22t))`. (README 5.2) -/
theorem norm_partitionGenFun_div_exp_neg_le_of_le_abs {t θ : ℝ} (ht0 : 0 < t) (ht : t ≤ 1 / 20)
    (hθ1 : t ≤ |θ|) (hθ2 : |θ| ≤ π) :
    ‖partitionGenFun (cexp (-(t + θ * I))) / partitionGenFun (cexp (-(t + θ * I)) ^ 2)‖ ≤
      ‖partitionGenFun (Real.exp (-t)) / partitionGenFun ((Real.exp (-t) : ℂ) ^ 2)‖ *
        Real.exp (1 - 1 / (22 * t)) := by
  sorry

/-- **Distinct parts** (Flajolet–Sedgewick, Note VIII.24; DLMF 26.10.16):
`Q(n) ∼ exp (π √(n/3)) / (4 · 3^{1/4} n^{3/4})`. (README 5.2) -/
theorem isEquivalent_card_distincts :
    (fun n : ℕ => (#(_root_.Nat.Partition.distincts n) : ℝ)) ~[atTop]
      fun n : ℕ => Real.exp (π * √(n / 3)) / (4 * 3 ^ (1 / 4 : ℝ) * (n : ℝ) ^ (3 / 4 : ℝ)) := by
  sorry

-- Route tools of 5.2 and 5.3.
#check @Nat.Partition.hasProd_powerSeriesMk_card_countRestricted
#check @Nat.Partition.countRestricted_two
#check @PowerSeries.expand
#check @PowerSeries.coeff_expand
#check @hasSum_eulerFunction_pentagonalSeries
#check @tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm

/-! ### 5.3 Self-conjugate partitions -/

/-- The generating function of self-conjugate partitions is `P(q) P(q⁴) / P(q²)²` on the unit
disc. (README 5.3) -/
theorem hasSum_card_selfConjugates_mul_pow {q : ℂ} (hq : ‖q‖ < 1) :
    HasSum (fun n => (#(Nat.Partition.selfConjugates n) : ℂ) * q ^ n)
      (partitionGenFun q * partitionGenFun (q ^ 4) / partitionGenFun (q ^ 2) ^ 2) := by
  sorry

/-- **Minor-arc comparison for self-conjugate partitions**, with `S(q) = P(q) P(q⁴) / P(q²)²`:
`‖S(q)‖ ≤ S(‖q‖) exp ((Re (q / (1 - q²)) - ‖q‖ / (1 - ‖q‖²)) / 6)`. (README 5.3) -/
theorem norm_selfConjugates_genFun_le_mul_exp {q : ℂ} (hq : ‖q‖ < 1) :
    ‖partitionGenFun q * partitionGenFun (q ^ 4) / partitionGenFun (q ^ 2) ^ 2‖ ≤
      ‖partitionGenFun (‖q‖ : ℂ) * partitionGenFun ((‖q‖ : ℂ) ^ 4) /
          partitionGenFun ((‖q‖ : ℂ) ^ 2) ^ 2‖ *
        Real.exp (((q / (1 - q ^ 2)).re - ‖q‖ / (1 - ‖q‖ ^ 2)) / 6) := by
  sorry

/-- **Explicit minor-arc bound for self-conjugate partitions**: for `0 < t ≤ 1/20` and
`t ≤ |θ| ≤ π`, `‖S(e^{-(t+iθ)})‖ ≤ S(e^{-t}) exp (1 - 1 / (132t))`. (README 5.3) -/
theorem norm_selfConjugates_genFun_exp_neg_le_of_le_abs {t θ : ℝ} (ht0 : 0 < t)
    (ht : t ≤ 1 / 20) (hθ1 : t ≤ |θ|) (hθ2 : |θ| ≤ π) :
    ‖partitionGenFun (cexp (-(t + θ * I))) * partitionGenFun (cexp (-(t + θ * I)) ^ 4) /
        partitionGenFun (cexp (-(t + θ * I)) ^ 2) ^ 2‖ ≤
      ‖partitionGenFun (Real.exp (-t)) * partitionGenFun ((Real.exp (-t) : ℂ) ^ 4) /
          partitionGenFun ((Real.exp (-t) : ℂ) ^ 2) ^ 2‖ *
        Real.exp (1 - 1 / (132 * t)) := by
  sorry

/-- **Self-conjugate partitions**: `sc(n) ∼ exp (π √(n/6)) / (2 · 24^{1/4} n^{3/4})`.
(README 5.3) -/
theorem isEquivalent_card_selfConjugates :
    (fun n : ℕ => (#(Nat.Partition.selfConjugates n) : ℝ)) ~[atTop]
      fun n : ℕ => Real.exp (π * √(n / 6)) / (2 * 24 ^ (1 / 4 : ℝ) * (n : ℝ) ^ (3 / 4 : ℝ)) := by
  sorry

end TauCetiRoadmap.PartitionFunctionAsymptotics
