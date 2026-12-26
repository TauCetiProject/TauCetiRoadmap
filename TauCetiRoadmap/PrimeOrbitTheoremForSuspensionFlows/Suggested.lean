import Mathlib
import TauCeti.Analysis.LaplaceTransform.Basic
import TauCeti.Dynamics.SymbolicDynamics.FiniteType

/-!
# Prime orbit theorem for suspension flows: target signatures

The roadmap is `README.md`; this file is not the roadmap and not an exhaustive checklist. It
states, each with `sorry`, the headline theorems of the README against the pinned Mathlib and
Tau Ceti, together with the simple definitions those statements need. Every headline is statable
at the pins and is stated here.

The base is the one-sided subshift of finite type `TauCeti.sftOneSided A` of a relation
`A : α → α → Bool` on a finite alphabet, with the shift `SymbolicDynamics.FullShift.shift 1`.
The roof is a locally constant function `r : α → α → ℝ`, read at the first two symbols and
positive on admissible pairs. The closed orbits of the suspension semiflow are the periodic
orbits of the shift, as cycles in Mathlib's sense (`Function.periodicOrbit`), each with the
length `orbitLength r`.

The Laplace transform of 4.1 is Tau Ceti's predicate `TauCeti.HasLaplace`, the one-sided
transform with convergence included.
-/

noncomputable section

open Filter Function MeasureTheory Set SymbolicDynamics.FullShift TauCeti
open scoped Topology

namespace TauCetiRoadmap.PrimeOrbitTheoremForSuspensionFlows

/-! ## Layer 0: Suspensions over a subshift of finite type -/

/-- 0.1. The Birkhoff sum `rⁿ(x) = ∑_{k < n} r (x k) (x (k + 1))` of the locally constant roof
`r` along the shift. -/
def roofSum {α : Type*} (r : α → α → ℝ) (n : ℕ) (x : ℕ → α) : ℝ :=
  birkhoffSum (shift (1 : ℕ)) (fun y : ℕ → α ↦ r (y 0) (y 1)) n x

/-- 0.1. The suspension semiflow under the roof `r`, on pairs `(x, y)` with `0 ≤ y < r (x 0) (x 1)`:
after time `t ≥ 0` the point `(x, y)` has moved to `(σⁿ x, y + t - rⁿ(x))`, where `n` is the
least `n` with `y + t < rⁿ⁺¹(x)`. -/
def suspensionSemiflow {α : Type*} (r : α → α → ℝ) (t : ℝ) (p : (ℕ → α) × ℝ) :
    (ℕ → α) × ℝ :=
  ((shift (1 : ℕ))^[sInf {n : ℕ | p.2 + t < roofSum r (n + 1) p.1}] p.1,
    p.2 + t - roofSum r (sInf {n : ℕ | p.2 + t < roofSum r (n + 1) p.1}) p.1)

/-- 0.2. The prime periodic orbits of the shift on `sftOneSided A`, as cycles. -/
def primeOrbits {α : Type*} (A : α → α → Bool) : Set (Cycle (ℕ → α)) :=
  {c | ∃ x ∈ sftOneSided A, x ∈ periodicPts (shift (1 : ℕ)) ∧
    periodicOrbit (shift (1 : ℕ)) x = c}

/-- 0.2. The length `ℓ(τ) = ∑_{y ∈ τ} r (y 0) (y 1)` of a periodic orbit `τ`: the least period
of the corresponding closed orbit of the suspension semiflow. -/
def orbitLength {α : Type*} (r : α → α → ℝ) (c : Cycle (ℕ → α)) : ℝ :=
  (c.toMultiset.map fun y ↦ r (y 0) (y 1)).sum

/-- 0.2. The prime orbit counting function `π(T)`: the number of prime orbits of length at
most `T`. -/
def primeOrbitCount {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (T : ℝ) : ℕ :=
  {c ∈ primeOrbits A | orbitLength r c ≤ T}.ncard

/-- 0.2. The weighted sum `∑_{x ∈ Fix σⁿ} exp (-s rⁿ(x))` over the points of `sftOneSided A`
fixed by `σⁿ`. -/
def periodicWeightSum {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (n : ℕ) (s : ℂ) : ℂ :=
  ∑ᶠ x ∈ {x : ℕ → α | x ∈ sftOneSided A ∧ IsPeriodicPt (shift (1 : ℕ)) n x},
    Complex.exp (-(s * roofSum r n x))

/-- 0.2. The zeta function `ζ(s) = exp (∑_{n ≥ 1} (1/n) ∑_{x ∈ Fix σⁿ} exp (-s rⁿ(x)))` of the
suspension semiflow. -/
def flowZeta {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (s : ℂ) : ℂ :=
  Complex.exp (∑' n : ℕ, periodicWeightSum A r (n + 1) s / (n + 1))

/-- 0.2. The orbit Chebyshev function `ψ(T) = ∑_{n ≥ 1} (1/n) ∑ rⁿ(x)`, the inner sum over the
points `x` of `sftOneSided A` fixed by `σⁿ` with `rⁿ(x) ≤ T`. -/
def orbitChebyshev {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (T : ℝ) : ℝ :=
  ∑' n : ℕ, (∑ᶠ x ∈ {x : ℕ → α | x ∈ sftOneSided A ∧ IsPeriodicPt (shift (1 : ℕ)) (n + 1) x ∧
    roofSum r (n + 1) x ≤ T}, roofSum r (n + 1) x) / ((n : ℝ) + 1)

/-- 0.3. The weighted transition matrix `M(s)`, with entry `exp (-s r i j)` on admissible pairs
and `0` elsewhere. -/
def weightedMatrix {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (s : ℂ) : Matrix α α ℂ :=
  Matrix.of fun i j ↦ if A i j then Complex.exp (-(s * r i j)) else 0

/-- 0.3. The determinant `D(s) = det (1 - M(s))`. -/
def flowDet {α : Type*} [Fintype α] [DecidableEq α] (A : α → α → Bool) (r : α → α → ℝ)
    (s : ℂ) : ℂ :=
  (1 - weightedMatrix A r s).det

/-- 0.3. The entropy `h` of the roof: the infimum of the real `σ` at which the spectral radius
of `M(σ)` is at most `1`. -/
def roofEntropy {α : Type*} [Fintype α] (A : α → α → Bool) (r : α → α → ℝ) : ℝ :=
  sInf {σ : ℝ | spectralRadius ℂ (weightedMatrix A r σ) ≤ 1}

/-- 0.4. All periodic sums `rⁿ(x)`, `σⁿ x = x`, lie in `aℤ`. -/
def PeriodicSumsIn {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (a : ℝ) : Prop :=
  ∀ n : ℕ, ∀ x ∈ sftOneSided A, IsPeriodicPt (shift (1 : ℕ)) n x →
    ∃ k : ℤ, roofSum r n x = a * k

/-- 0.4. The roof is non-lattice: its periodic sums lie in no `aℤ` with `a > 0`. -/
def IsNonLattice {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) : Prop :=
  ∀ a : ℝ, 0 < a → ¬ PeriodicSumsIn A r a

/-- 0.4. The roof is lattice with span `a`: `a > 0` is the largest number such that all
periodic sums lie in `aℤ`. -/
def IsLatticeSpan {α : Type*} (A : α → α → Bool) (r : α → α → ℝ) (a : ℝ) : Prop :=
  0 < a ∧ PeriodicSumsIn A r a ∧ ∀ b : ℝ, 0 < b → PeriodicSumsIn A r b → b ≤ a

/-! ## Layer 1: Closed orbits and the trace formula -/

/-- 1.1. Over a point `x` of `sftOneSided A`, at height `0 ≤ y < r (x 0) (x 1)`, the
suspension semiflow returns at time `T > 0` exactly when `x` is periodic and `T` is a positive
multiple of `r^p(x)`, `p` the least period of `x`. -/
theorem suspensionSemiflow_eq_self_iff {α : Type*} {A : α → α → Bool} {r : α → α → ℝ}
    (hr : ∀ i j, A i j = true → 0 < r i j) {x : ℕ → α} (hx : x ∈ sftOneSided A) {y T : ℝ}
    (hy₀ : 0 ≤ y) (hy : y < r (x 0) (x 1)) (hT : 0 < T) :
    suspensionSemiflow r T (x, y) = (x, y) ↔
      x ∈ periodicPts (shift (1 : ℕ)) ∧
        ∃ k : ℕ, 0 < k ∧ T = k * roofSum r (minimalPeriod (shift (1 : ℕ)) x) x := by
  sorry

/-- 1.2. The weighted trace formula: for `n ≥ 1`,
`∑_{x ∈ Fix σⁿ} exp (-s rⁿ(x)) = tr (M(s)ⁿ)`. -/
theorem periodicWeightSum_eq_trace {α : Type*} [Fintype α] [DecidableEq α] (A : α → α → Bool)
    (r : α → α → ℝ) {n : ℕ} (hn : 0 < n) (s : ℂ) :
    periodicWeightSum A r n s = (weightedMatrix A r s ^ n).trace := by
  sorry

/-! ## Layer 2: Entropy and the zeta function -/

/-- 2.1. For any relation `A` and `r > 0` on admissible pairs, `h ≥ 0` and `ρ(M(σ)) < 1` for
every real `σ > h`. -/
theorem roofEntropy_nonneg_and_spectralRadius_lt_one {α : Type*} [Fintype α]
    {A : α → α → Bool} {r : α → α → ℝ} (hr : ∀ i j, A i j = true → 0 < r i j) :
    0 ≤ roofEntropy A r ∧
      ∀ σ : ℝ, roofEntropy A r < σ → spectralRadius ℂ (weightedMatrix A r σ) < 1 := by
  sorry

/-- 2.2. For irreducible `A` and `r > 0` on admissible pairs: `ρ(M(h)) = 1`, `ρ(M(σ)) < 1`
exactly for `σ > h` and `ρ(M(σ)) > 1` exactly for `σ < h` (so `h` is the only real `σ` with
`ρ(M(σ)) = 1`), and `h > 0` exactly when some symbol has two successors. -/
theorem roofEntropy_spec {α : Type*} [Fintype α] [Nonempty α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) :
    spectralRadius ℂ (weightedMatrix A r (roofEntropy A r)) = 1 ∧
      (∀ σ : ℝ, spectralRadius ℂ (weightedMatrix A r σ) < 1 ↔ roofEntropy A r < σ) ∧
      (∀ σ : ℝ, 1 < spectralRadius ℂ (weightedMatrix A r σ) ↔ σ < roofEntropy A r) ∧
      (0 < roofEntropy A r ↔ ∃ i j k, j ≠ k ∧ A i j = true ∧ A i k = true) := by
  sorry

/-- 2.3. For any relation `A` and `r > 0` on admissible pairs: on `Re s > h` the series
defining `log ζ(s)` converges, `D(s) ≠ 0` and `ζ(s) = D(s)⁻¹`. -/
theorem flowZeta_eq_inv_flowDet {α : Type*} [Fintype α] [DecidableEq α]
    {A : α → α → Bool} {r : α → α → ℝ} (hr : ∀ i j, A i j = true → 0 < r i j) {s : ℂ}
    (hs : roofEntropy A r < s.re) :
    Summable (fun n : ℕ ↦ periodicWeightSum A r (n + 1) s / (n + 1)) ∧
      flowDet A r s ≠ 0 ∧ flowZeta A r s = (flowDet A r s)⁻¹ := by
  sorry

/-- 2.4. The abscissa of absolute convergence is `h`: for real `σ`, the series
`∑_{n ≥ 1} (1/n) ∑_{x ∈ Fix σⁿ} exp (-σ rⁿ(x))` converges exactly when `σ > h`. -/
theorem summable_periodicSums_iff {α : Type*} [Fintype α] [Nonempty α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) (σ : ℝ) :
    Summable (fun n : ℕ ↦ (∑ᶠ x ∈ {x : ℕ → α | x ∈ sftOneSided A ∧
        IsPeriodicPt (shift (1 : ℕ)) (n + 1) x}, Real.exp (-(σ * roofSum r (n + 1) x))) /
        ((n : ℝ) + 1)) ↔ roofEntropy A r < σ := by
  sorry

/-- 2.5. The Euler product `ζ(s) = ∏_τ (1 - exp (-s ℓ(τ)))⁻¹` over the prime orbits, for
any relation `A`, `r > 0` on admissible pairs and `Re s > h`. -/
theorem hasProd_flowZeta {α : Type*} [Fintype α]
    {A : α → α → Bool} {r : α → α → ℝ} (hr : ∀ i j, A i j = true → 0 < r i j) {s : ℂ}
    (hs : roofEntropy A r < s.re) :
    HasProd (fun c : primeOrbits A ↦ (1 - Complex.exp (-(s * orbitLength r c)))⁻¹)
      (flowZeta A r s) := by
  sorry

/-! ## Layer 3: The determinant on the line `Re s = h` -/

/-- 3.1. `D` has a simple zero at `h`. -/
theorem flowDet_roofEntropy {α : Type*} [Fintype α] [DecidableEq α] [Nonempty α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) :
    flowDet A r (roofEntropy A r) = 0 ∧ deriv (flowDet A r) (roofEntropy A r) ≠ 0 := by
  sorry

/-- 3.2. For real `t`, `D(h + it) = 0` exactly when `t rⁿ(x) ∈ 2πℤ` for every periodic point
`x`, `σⁿ x = x`. -/
theorem flowDet_eq_zero_iff {α : Type*} [Fintype α] [DecidableEq α] [Nonempty α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) (t : ℝ) :
    flowDet A r (roofEntropy A r + t * Complex.I) = 0 ↔
      ∀ n : ℕ, ∀ x ∈ sftOneSided A, IsPeriodicPt (shift (1 : ℕ)) n x →
        ∃ k : ℤ, t * roofSum r n x = 2 * Real.pi * k := by
  sorry

/-! ## Layer 4: The prime orbit theorem -/

/-- 4.1. For any relation `A`, `r > 0` on admissible pairs and `Re s > h`, the Laplace
transform of `ψ` at `s` is `D'(s) / (s D(s))`. -/
theorem hasLaplace_orbitChebyshev {α : Type*} [Fintype α] [DecidableEq α]
    {A : α → α → Bool} {r : α → α → ℝ} (hr : ∀ i j, A i j = true → 0 < r i j) {s : ℂ}
    (hs : roofEntropy A r < s.re) :
    TauCeti.HasLaplace (fun t : ℝ ↦ (orbitChebyshev A r t : ℂ)) s
      (deriv (flowDet A r) s / (s * flowDet A r s)) := by
  sorry

/-- 4.2. For a non-lattice roof, `ψ(T) e^{-hT} → 1/h`. -/
theorem tendsto_orbitChebyshev {α : Type*} [Fintype α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) (hnl : IsNonLattice A r) :
    Tendsto (fun T : ℝ ↦ orbitChebyshev A r T / Real.exp (roofEntropy A r * T)) atTop
      (𝓝 (roofEntropy A r)⁻¹) := by
  sorry

/-- 4.3. The prime orbit theorem: for a non-lattice roof, `π(T) · hT / e^{hT} → 1`. -/
theorem primeOrbitTheorem {α : Type*} [Fintype α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) (hnl : IsNonLattice A r) :
    Tendsto (fun T : ℝ ↦ (primeOrbitCount A r T : ℝ) * (roofEntropy A r * T) /
      Real.exp (roofEntropy A r * T)) atTop (𝓝 1) := by
  sorry

/-! ## Layer 5: Counting with a lattice of lengths -/

/-- 5.1. The prime orbit theorem for a primitive transition matrix with spectral radius `μ`, on
at least two symbols: the number `π_n` of prime orbits of length `n` satisfies
`n π_n / μⁿ → 1`. -/
theorem tendsto_card_primeOrbits_primitive {α : Type*} [Fintype α] [DecidableEq α]
    [Nontrivial α] {A : α → α → Bool} (hA : (sftTransitionMatrix ℝ A).IsPrimitive) {μ : ℝ}
    (hμ : spectralRadius ℂ ((sftTransitionMatrix ℝ A).map ((↑) : ℝ → ℂ)) = ENNReal.ofReal μ) :
    Tendsto (fun n : ℕ ↦ (n : ℝ) * {c ∈ primeOrbits A | c.length = n}.ncard / μ ^ n) atTop
      (𝓝 1) := by
  sorry

/-- 5.2. For a lattice roof with span `a` and some symbol with two successors, the number
`p_m` of prime orbits of length `am` satisfies `m p_m / e^{ham} → 1`. -/
theorem tendsto_card_primeOrbits_lattice {α : Type*} [Fintype α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) (hbr : ∃ i j k, j ≠ k ∧ A i j = true ∧ A i k = true)
    {a : ℝ} (ha : IsLatticeSpan A r a) :
    Tendsto (fun m : ℕ ↦ (m : ℝ) * {c ∈ primeOrbits A | orbitLength r c = a * m}.ncard /
      Real.exp (roofEntropy A r * a * m)) atTop (𝓝 1) := by
  sorry

/-- 5.3. For a lattice roof with span `a` and some symbol with two successors, with
`M = ⌊T / a⌋₊`, `π(T) · M / e^{haM} → e^{ha} / (e^{ha} - 1)`. -/
theorem primeOrbitTheorem_lattice {α : Type*} [Fintype α]
    {A : α → α → Bool} {r : α → α → ℝ} (hA : (sftTransitionMatrix ℝ A).IsIrreducible)
    (hr : ∀ i j, A i j = true → 0 < r i j) (hbr : ∃ i j k, j ≠ k ∧ A i j = true ∧ A i k = true)
    {a : ℝ} (ha : IsLatticeSpan A r a) :
    Tendsto (fun T : ℝ ↦ (primeOrbitCount A r T : ℝ) * ⌊T / a⌋₊ /
      Real.exp (roofEntropy A r * a * ⌊T / a⌋₊)) atTop
      (𝓝 (Real.exp (roofEntropy A r * a) / (Real.exp (roofEntropy A r * a) - 1))) := by
  sorry

end TauCetiRoadmap.PrimeOrbitTheoremForSuspensionFlows
