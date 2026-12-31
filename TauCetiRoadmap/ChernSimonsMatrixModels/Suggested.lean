import Mathlib
import TauCeti.KnotTheory.BraidWord.Jones
import TauCeti.KnotTheory.Homfly.Jones
import TauCeti.KnotTheory.Homfly.Reduced
import TauCeti.KnotTheory.TemperleyLieb
import TauCeti.MeasureTheory.Integral.Determinant.Andreief
import TauCeti.QuantumGroups.QuantumInteger.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Alternant
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Bialternant

/-!
# Chern–Simons matrix integrals and torus-knot invariants: target signatures

**This file is not the roadmap and is not exhaustive.** The roadmap is `README.md`. This file
states representative definitions and headline theorems against the pinned Mathlib and Tau Ceti,
each with `sorry`.

All formulas are expressed in `v := Complex.exp (-g_s / 2)` (with `t := v ^ 2 = Complex.exp (-g_s)`)
using integer powers (`zpow`), avoiding complex fractional-power branch cuts.

The headlines stated below cover Layers 1–4:
* Layer 1: integrability, closed-form evaluation, nonvanishing criterion, and Seifert unknot
  invariance of the `SU(2)` Seifert and multi-component Wilson-loop integrals (`§1.2`, `§1.3`).
* Layer 2: branch-cut-free evaluation against Morton's colored torus-knot sum (for both `T(p, q)`
  and its mirror `T(p, -q)` on the rotated ray `θ + π/2`), universal and coprime reduced Laurent
  polynomiality (`§2.1`), and the coprime fundamental (`n = 2`) Jones formula including the
  physical Stokes ray `g_s = -2πi/(k+2)`, `θ = -π/4` (`§2.2`).
* Layer 3: direct bridge to `TauCeti.MarkovBraid.jonesTrace` and `TauCeti.TemperleyLieb.jonesDelta`
  on positive and mirror torus braids (`§3.1`), the exact Melvin–Morton–Rozansky semiclassical
  Alexander limit for all `Re(u) > 0` (`§3.2`), and the Hopf-link / `S³` partition evaluation at
  physical level `ℓ = k + 2` matching the type-`A₁` modular `(S, T)` formulas of
  `QuantumGroupModularData §4.3` (`§3.3`).
* Layer 4: closed-form evaluation of the `U(N)` Seifert matrix integral via Tau Ceti's
  `MeasureTheory.integral_det_mul_det` (`§4.1`), general Schur-polynomial Wilson loops `W_{U(N)}^λ`
  via Tau Ceti's `TauCeti.diagramSchurPoly` and finite Adams operations with `p ∣ κ_μ` plus
  all-`n` `U(2) → SU(2)` reduction (`§4.2`), fundamental Weyl-ratio corollary, and comparison with
  `TauCeti.MarkovBraid.reducedHomfly` at `sl_N` specializations (`§4.3`).

Two connections are intentionally omitted at the pins:
* Smooth ambient isotopy between `TauCeti.torusKnot` and closed torus braids (owned by
  `GeometricTopology §4.11`).
* The categorical colored Reshetikhin–Turaev invariant `RT_red` for general `λ` (owned by
  `DAHAQuantumInvariants §2.3`, whose explicit Adams/Schur formula agrees with `§4.2`).
-/

namespace TauCetiRoadmap.ChernSimonsMatrixModels

noncomputable section

open MeasureTheory Complex Finset TauCeti

/-! ## Layer 1: SU(2) Seifert integral, multi-component Wilson loops, unknots, and mirror symmetry -/

/-- Division-free Weyl character of the `n`-dimensional irreducible `SU(2)` representation
(`n = 1` trivial, `n = 2` fundamental `2 cosh z`). -/
def su2Character (n : ℕ) (z : ℂ) : ℂ :=
  ∑ m ∈ Finset.range n, Complex.exp ((((n : ℤ) - 1 - 2 * (m : ℤ)) : ℂ) * z)

/-- Quantum integer `[n]_v = ∑_{m=0}^{n-1} v^{2m - (n - 1)}` for `v ∈ ℂ` (division-free,
defined everywhere including `v = ±1`). -/
def quantumNat (n : ℕ) (v : ℂ) : ℂ :=
  ∑ m ∈ Finset.range n, v ^ (2 * (m : ℤ) - ((n : ℤ) - 1))

/-- Bridge between the division-free `quantumNat` and `TauCeti.quantumInteger` away from `v² = 1`. -/
theorem quantumNat_eq_quantumInteger (n : ℕ) {v : ℂ} (hv : v ≠ 0) (hv2 : v ^ 2 ≠ 1) :
    quantumNat n v = TauCeti.quantumInteger v (n : ℤ) := by
  sorry

/-- Integrand of the `SU(2)` Seifert partition integral on the rotated ray `e^{iθ} ℝ`,
allowing signed `q : ℤ` (`q ≠ 0`) so both `T(p, q)` and its mirror `T(p, -q)` are covered. -/
def su2PartitionIntegrand (p : ℕ) (q : ℤ) (g_s : ℂ) (θ : ℝ) (y : ℝ) : ℂ :=
  Complex.exp (-(Complex.exp (2 * Complex.I * (θ : ℂ)) * (y : ℂ) ^ 2) /
      (((p : ℂ) * (q : ℂ)) * g_s)) *
    (4 * Complex.sinh (Complex.exp (Complex.I * (θ : ℂ)) * (y : ℂ) / (p : ℂ)) *
         Complex.sinh (Complex.exp (Complex.I * (θ : ℂ)) * (y : ℂ) / (q : ℂ)))

/-- `SU(2)` Seifert / `S³` Chern–Simons partition integral on `e^{iθ} ℝ`. -/
def su2PartitionIntegral (p : ℕ) (q : ℤ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  Complex.exp (Complex.I * (θ : ℂ)) * ∫ y : ℝ, su2PartitionIntegrand p q g_s θ y

/-- Multi-component `SU(2)` torus-link Wilson-loop integral inserting `∏_r χ_{n_r}(e^{iθ} y)`. -/
def su2MultiWilsonIntegral (p : ℕ) (q : ℤ) (ns : List ℕ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  Complex.exp (Complex.I * (θ : ℂ)) *
    ∫ y : ℝ, su2PartitionIntegrand p q g_s θ y *
      (ns.map fun n => su2Character n (Complex.exp (Complex.I * (θ : ℂ)) * (y : ℂ))).prod

/-- Single-knot `SU(2)` `n`-colored `(p, q)` torus-knot Wilson-loop integral on `e^{iθ} ℝ`. -/
def su2WilsonIntegral (p : ℕ) (q : ℤ) (n : ℕ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  su2MultiWilsonIntegral p q [n] g_s θ

/-- Canonically framed (`0`-framed) `n`-colored `SU(2)` Wilson-loop expectation value on `T(p, q)`,
removing the Seifert framing factor `exp((n² - 1)/4 * p * q * g_s)`. -/
def su2WilsonCan (p : ℕ) (q : ℤ) (n : ℕ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  Complex.exp (-((((n : ℤ) ^ 2 - 1 : ℤ) : ℂ) / 4) * ((p : ℂ) * (q : ℂ)) * g_s) *
    (su2WilsonIntegral p q n g_s θ / su2PartitionIntegral p q g_s θ)

/-- Unknot-normalized `n`-colored `SU(2)` torus-knot invariant from the matrix integral,
using the unknot `(1, Int.sign q)` so the denominator converges on the same admissible ray `θ`. -/
def su2NormalizedWilson (p : ℕ) (q : ℤ) (n : ℕ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  su2WilsonCan p q n g_s θ / su2WilsonCan 1 (Int.sign q) n g_s θ

/-- **Integrability of the multi-component `SU(2)` Wilson-loop integrand** on any admissible ray
`Re(e^{2iθ} / (p * q * g_s)) > 0` (`§1.2`). -/
theorem integrable_su2MultiWilsonIntegrand {p : ℕ} {q : ℤ} (hp : 1 ≤ p) (hq : q ≠ 0) (ns : List ℕ)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re) :
    Integrable
      (fun y : ℝ => su2PartitionIntegrand p q g_s θ y *
        (ns.map fun n => su2Character n (Complex.exp (Complex.I * (θ : ℂ)) * (y : ℂ))).prod)
      volume := by
  sorry

/-- **Closed-form evaluation** of the `SU(2)` Seifert partition integral (`§1.2`). -/
theorem su2PartitionIntegral_eq {p : ℕ} {q : ℤ} (hp : 1 ≤ p) (hq : q ≠ 0)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re) :
    let a : ℂ := Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)
    su2PartitionIntegral p q g_s θ =
      2 * Complex.exp (Complex.I * (θ : ℂ)) * ((Real.pi : ℂ) / a) ^ (1 / 2 : ℂ) *
        Complex.exp ((((p : ℂ) ^ 2 + (q : ℂ) ^ 2) / (4 * ((p : ℂ) * (q : ℂ)))) * g_s) *
        (Complex.exp (g_s / 2) - Complex.exp (-g_s / 2)) := by
  sorry

/-- **Exact nonvanishing criterion** for the `SU(2)` Seifert partition integral (`§1.2`). -/
theorem su2PartitionIntegral_ne_zero_iff {p : ℕ} {q : ℤ} (hp : 1 ≤ p) (hq : q ≠ 0)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re) :
    su2PartitionIntegral p q g_s θ ≠ 0 ↔ Complex.exp g_s ≠ 1 := by
  sorry

/-- **All Seifert unknot presentations** `(1, q)` evaluate to `[n]_v` (`§1.3`). -/
theorem su2WilsonCan_unknot_left {q : ℤ} {n : ℕ} (hq : q ≠ 0) (hn : 1 ≤ n)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / ((q : ℂ) * g_s)).re)
    (h1 : Complex.exp g_s ≠ 1) :
    su2WilsonCan 1 q n g_s θ = quantumNat n (Complex.exp (-g_s / 2)) := by
  sorry

/-! ## Layer 2: Morton's colored sum, Laurent polynomiality, and fundamental Jones formula -/

/-- Branch-cut-free Morton finite sum in integer powers (`zpow`) of `v`. -/
def mortonSum (p q n : ℕ) (v : ℂ) : ℂ :=
  (v - v⁻¹)⁻¹ *
    ∑ m ∈ Finset.range n,
      v ^ ((p : ℤ) * (q : ℤ) * ((n : ℤ) - 1 + 2 * (m : ℤ) * ((n : ℤ) - 1 - (m : ℤ)))) *
        (v ^ (((p : ℤ) - (q : ℤ)) * (2 * (m : ℤ) - ((n : ℤ) - 1)) + 1) -
         v ^ (((p : ℤ) + (q : ℤ)) * (2 * (m : ℤ) - ((n : ℤ) - 1)) - 1))

/-- **Exact evaluation against Morton's sum** for all `p, q, n ≥ 1` (`§2.1`). -/
theorem su2WilsonCan_eq_mortonSum {p q n : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) (hn : 1 ≤ n)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0) (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / g_s).re)
    (h1 : Complex.exp g_s ≠ 1) :
    su2WilsonCan p (q : ℤ) n g_s θ = mortonSum p q n (Complex.exp (-g_s / 2)) := by
  sorry

/-- **Mirror evaluation against Morton's sum** for `T(p, -q)` on the admissible mirror ray
`θ + π/2` (`§2.1`): negating `q` inverts `v ↦ v⁻¹ = exp (g_s / 2)`. -/
theorem su2WilsonCan_mirror_eq_mortonSum {p q n : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) (hn : 1 ≤ n)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0) (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / g_s).re)
    (h1 : Complex.exp g_s ≠ 1) :
    su2WilsonCan p (-(q : ℤ)) n g_s (θ + Real.pi / 2) = mortonSum p q n (Complex.exp (g_s / 2)) := by
  sorry

/-- **Universal Laurent polynomiality** (`§2.1`): `v - v⁻¹` divides Morton's numerator in
`ℤ[v, v⁻¹]` for all `p, q, n ≥ 1` without requiring coprimality. -/
theorem mortonSum_isLaurentPolynomial {p q n : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) (hn : 1 ≤ n) :
    ∃ P : LaurentPolynomial ℤ, ∀ (v : ℂ) (hv : v ≠ 0), v ^ 2 ≠ 1 →
      mortonSum p q n v = LaurentPolynomial.eval₂ (algebraMap ℤ ℂ) (Units.mk0 v hv) P := by
  sorry

/-- **Coprime reduced Laurent polynomiality** (`§2.1`): for coprime `p, q ≥ 1`, `[n]_v` divides
`mortonSum p q n v` in `ℤ[v, v⁻¹]` and the quotient lies in `ℤ[t, t⁻¹]` at `t = v²`. -/
theorem mortonSum_div_quantumNat_isLaurentPolynomial {p q n : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hn : 1 ≤ n) (hcop : Nat.Coprime p q) :
    ∃ Q : LaurentPolynomial ℤ, ∀ (v : ℂ) (hv : v ≠ 0), v ^ 2 ≠ 1 → quantumNat n v ≠ 0 →
      mortonSum p q n v / quantumNat n v =
        LaurentPolynomial.eval₂ (algebraMap ℤ ℂ) (Units.mk0 (v ^ 2) (pow_ne_zero 2 hv)) Q := by
  sorry

/-- **Coprime fundamental Jones specialization** (`§2.2`): for coprime `p, q ≥ 1` and
`exp (2 * g_s) ≠ 1`, the unknot-normalized `n = 2` matrix integral equals Jones's torus-knot
rational expression at `t = exp (-g_s)`. -/
theorem su2NormalizedWilson_two_eq_torusJones {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hcop : Nat.Coprime p q) {g_s : ℂ} {θ : ℝ}
    (hg : g_s ≠ 0) (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / g_s).re)
    (h2 : Complex.exp (2 * g_s) ≠ 1) :
    su2NormalizedWilson p (q : ℤ) 2 g_s θ =
      let t : ℂ := Complex.exp (-g_s)
      t ^ ((p - 1) * (q - 1) / 2) *
        (1 - t ^ (p + 1) - t ^ (q + 1) + t ^ (p + q)) / (1 - t ^ 2) := by
  sorry

/-- **Physical-level Stokes-ray evaluation** (`§2.2`): at `g_s = -2πi / (k + 2)`, `θ = -π/4`
for every integer level `k ≥ 1`. -/
theorem su2NormalizedWilson_two_physicalLevel {p q k : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hcop : Nat.Coprime p q) (hk : 1 ≤ k) :
    su2NormalizedWilson p (q : ℤ) 2 (-(2 * Real.pi * Complex.I) / ((k : ℂ) + 2)) (-Real.pi / 4) =
      let t : ℂ := Complex.exp (2 * Real.pi * Complex.I / ((k : ℂ) + 2))
      t ^ ((p - 1) * (q - 1) / 2) *
        (1 - t ^ (p + 1) - t ^ (q + 1) + t ^ (p + q)) / (1 - t ^ 2) := by
  sorry

/-! ## Layer 3: SU(2) topological and modular bridges -/

/-- Positive single-twist braid `(σ_0 σ_1 ⋯ σ_{p-2})` in `TauCeti.BraidGroup p`. -/
def torusStepBraid (p : ℕ) : BraidGroup p :=
  (List.finRange (p - 1)).foldl
    (fun (acc : BraidGroup p) (i : Fin (p - 1)) => acc * BraidGroup.sigma i) 1

/-- Signed `(p, q)` torus braid wrapped as a `TauCeti.MarkovBraid` (`p ≥ 1`, `q : ℤ`),
unifying positive torus knots `T(p, q)` and their mirrors `T(p, -q)` with no `p + 1` shift. -/
def torusMarkovBraid (p : ℕ) (hp : 1 ≤ p) (q : ℤ) : MarkovBraid :=
  ⟨p - 1, (Nat.sub_add_cancel hp).symm ▸ (torusStepBraid p ^ q)⟩

/-- **Unnormalized bridge to Tau Ceti's Jones trace** (`§3.1`) for both `T(p, q)` and mirror
`T(p, -q)`: `jonesDelta (exp (g_s / 4)) = -[2]_v`, producing the exact minus sign relative to
`su2WilsonCan`. -/
theorem su2WilsonCan_two_eq_neg_jonesTrace {p : ℕ} {q : ℤ} (hp : 1 ≤ p) (hq : q ≠ 0)
    (hcop : Nat.Coprime p q.natAbs) {g_s : ℂ} {θ : ℝ}
    (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re)
    (h1 : Complex.exp g_s ≠ 1) :
    su2WilsonCan p q 2 g_s θ =
      -MarkovBraid.jonesTrace (torusMarkovBraid p hp q)
        (Units.mk0 (Complex.exp (g_s / 4)) (Complex.exp_ne_zero _)) := by
  sorry

/-- **Normalized bridge to Tau Ceti's Jones trace** (`§3.1`): exact equality with no sign flip. -/
theorem su2NormalizedWilson_two_eq_jonesTrace_div_delta {p : ℕ} {q : ℤ} (hp : 1 ≤ p) (hq : q ≠ 0)
    (hcop : Nat.Coprime p q.natAbs) {g_s : ℂ} {θ : ℝ}
    (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re)
    (h2 : Complex.exp (2 * g_s) ≠ 1) :
    let a : ℂˣ := Units.mk0 (Complex.exp (g_s / 4)) (Complex.exp_ne_zero _)
    su2NormalizedWilson p q 2 g_s θ =
      MarkovBraid.jonesTrace (torusMarkovBraid p hp q) a / TemperleyLieb.jonesDelta a := by
  sorry

/-- **Exact Melvin–Morton–Rozansky semiclassical limit** (`§3.2`): for coprime `p, q ≥ 1` and
every complex `u` with `Re(u) > 0`, `Ŵ_{p,q}^{(n)}(u / n; θ)` converges to the reciprocal
Conway-normalized Alexander polynomial `1 / Δ_{T(p,q)}(e^u)`. -/
theorem su2NormalizedWilson_tendsto_inv_alexander {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hcop : Nat.Coprime p q) {u : ℂ} {θ : ℝ}
    (hu : 0 < u.re) (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / u).re) :
    Filter.Tendsto
      (fun n : ℕ => su2NormalizedWilson p (q : ℤ) (n + 1) (u / ((n : ℂ) + 1)) θ)
      Filter.atTop
      (nhds (Complex.sinh ((p : ℂ) * u / 2) * Complex.sinh ((q : ℂ) * u / 2) /
        (Complex.sinh (u / 2) * Complex.sinh (((p : ℂ) * (q : ℂ)) * u / 2)))) := by
  sorry

/-- Zero-self-framed `SU(2)` Hopf-link expectation value `⟨H_{a,b}⟩_can` (`d = 2`, `p = q = 1`). -/
def su2HopfCan (a b : ℕ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  Complex.exp (-((((a : ℤ) * ((a : ℤ) + 2) + (b : ℤ) * ((b : ℤ) + 2) : ℤ) : ℂ) / 4) * g_s) *
    (su2MultiWilsonIntegral 1 1 [a + 1, b + 1] g_s θ / su2PartitionIntegral 1 1 g_s θ)

/-- **Exact Hopf-link evaluation** (`§3.3`): `⟨H_{a,b}⟩_can = sinh((a+1)(b+1) g_s / 2) / sinh(g_s / 2)`. -/
theorem su2HopfCan_eq_sinh_ratio (a b : ℕ) {g_s : ℂ} {θ : ℝ}
    (hg : g_s ≠ 0) (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / g_s).re)
    (h1 : Complex.exp g_s ≠ 1) :
    su2HopfCan a b g_s θ =
      Complex.sinh ((((a : ℂ) + 1) * ((b : ℂ) + 1)) * g_s / 2) / Complex.sinh (g_s / 2) := by
  sorry

/-- **Bridge from the `S³` partition integral to type-`A₁` `normalizedS`** (`§3.3`, matching
`QuantumGroupModularData §4.3` at `ℓ = k + 2`). -/
theorem su2PartitionIntegral_unknot_physicalLevel_eq_normalizedS (k : ℕ) :
    let ℓ : ℝ := (k : ℝ) + 2
    su2PartitionIntegral 1 1 (-(2 * Real.pi * Complex.I) / (ℓ : ℂ)) (-Real.pi / 4) =
      -(4 * Real.pi * Complex.I) * Complex.exp (-Complex.I * Real.pi / 4) *
        Complex.exp (-Complex.I * Real.pi / (ℓ : ℂ)) *
        ((Real.sqrt (2 / ℓ) * Real.sin (Real.pi / ℓ) : ℝ) : ℂ) := by
  sorry

/-- **Bridge from the Hopf-link integral to type-`A₁` modular `(S, T)` data** (`§3.3`, matching
`QuantumGroupModularData §4.3` `normalizedS` and `inverseTwist` on `Fin (k + 1)`). -/
theorem su2HopfIntegral_physicalLevel_eq_modular (k : ℕ) (a b : Fin (k + 1)) :
    let ℓ : ℝ := (k : ℝ) + 2
    su2MultiWilsonIntegral 1 1 [a.val + 1, b.val + 1]
        (-(2 * Real.pi * Complex.I) / (ℓ : ℂ)) (-Real.pi / 4) =
      -(4 * Real.pi * Complex.I) * Complex.exp (-Complex.I * Real.pi / 4) *
        Complex.exp (-Complex.I * Real.pi / (ℓ : ℂ)) *
        Complex.exp (-Complex.I * Real.pi * ((a.val : ℂ) * ((a.val : ℂ) + 2)) / (2 * (ℓ : ℂ))) *
        Complex.exp (-Complex.I * Real.pi * ((b.val : ℂ) * ((b.val : ℂ) + 2)) / (2 * (ℓ : ℂ))) *
        ((Real.sqrt (2 / ℓ) *
          Real.sin (((a.val : ℝ) + 1) * ((b.val : ℝ) + 1) * Real.pi / ℓ) : ℝ) : ℂ) := by
  sorry

/-! ## Layer 4: U(N) matrix model, general Schur Wilson loops, colored RT, and sl_N HOMFLY -/

/-- Weyl vector `ρ_i = (N - 1) / 2 - i` for `i : Fin N` (`0`-indexed). -/
def weylRho (N : ℕ) (i : Fin N) : ℂ :=
  ((N : ℂ) - 1) / 2 - (i.val : ℂ)

/-- Quadratic Casimir invariant `κ_λ = ∑_i λ_i (λ_i - 2i - 1)` (`0`-indexed) of a Young diagram
`λ` with at most `N` rows. -/
def casimirKappa (N : ℕ) (lam : YoungDiagram) : ℤ :=
  ∑ i : Fin N, (lam.rowLen i : ℤ) * ((lam.rowLen i : ℤ) - 2 * (i.val : ℤ) - 1)

/-- Single-row Young diagram of length `k` (`(k)` for `k ≥ 1`, empty diagram `⊥` for `k = 0`). -/
def singleRowDiagram (k : ℕ) : YoungDiagram where
  cells := (Finset.range k).image (fun j => (0, j))
  isLowerSet := by
    rintro ⟨r₁, c₁⟩ ⟨r₂, c₂⟩ hle hmem
    simp only [Finset.mem_coe, Finset.mem_image, Finset.mem_range] at hmem ⊢
    rcases hmem with ⟨j, hj, hpair⟩
    cases hpair
    rcases hle with ⟨hr, hc⟩
    have hr0 : r₂ = 0 := Nat.eq_zero_of_le_zero hr
    exact ⟨c₂, lt_of_le_of_lt hc hj, Prod.ext hr0.symm rfl⟩

/-- Integrand of the `U(N)` Seifert matrix integral on `ℝ^N` with `a_N = e^{2iθ} / (2pq g_s)`. -/
def uNPartitionIntegrand (N p : ℕ) (q : ℤ) (g_s : ℂ) (θ : ℝ) (y : Fin N → ℝ) : ℂ :=
  Complex.exp (-(Complex.exp (2 * Complex.I * (θ : ℂ)) / (2 * ((p : ℂ) * (q : ℂ)) * g_s)) *
      ∑ i : Fin N, (y i : ℂ) ^ 2) *
    ∏ i : Fin N, ∏ j ∈ Finset.univ.filter (fun j : Fin N => i < j),
      (4 * Complex.sinh (Complex.exp (Complex.I * (θ : ℂ)) * ((y i : ℂ) - (y j : ℂ)) / (2 * (p : ℂ))) *
           Complex.sinh (Complex.exp (Complex.I * (θ : ℂ)) * ((y i : ℂ) - (y j : ℂ)) / (2 * (q : ℂ))))

/-- `U(N)` Seifert / `S³` Chern–Simons partition integral on `(e^{iθ} ℝ)^N`. -/
def uNPartitionIntegral (N p : ℕ) (q : ℤ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  (Complex.exp (Complex.I * (N : ℂ) * (θ : ℂ)) /
      ((Nat.factorial N : ℂ) * (2 * (Real.pi : ℂ)) ^ N)) *
    ∫ y : Fin N → ℝ, uNPartitionIntegrand N p q g_s θ y

/-- General colored `U(N)` torus-knot Wilson-loop integral inserting Tau Ceti's Schur polynomial
`TauCeti.diagramSchurPoly N ℂ lam` evaluated at `r ↦ exp(e^{iθ} y_r)`. -/
def uNWilsonSchurIntegral (N p : ℕ) (q : ℤ) (lam : YoungDiagram) (g_s : ℂ) (θ : ℝ) : ℂ :=
  (Complex.exp (Complex.I * (N : ℂ) * (θ : ℂ)) /
      ((Nat.factorial N : ℂ) * (2 * (Real.pi : ℂ)) ^ N)) *
    ∫ y : Fin N → ℝ, uNPartitionIntegrand N p q g_s θ y *
      MvPolynomial.eval
        (fun r : Fin N => Complex.exp (Complex.exp (Complex.I * (θ : ℂ)) * (y r : ℂ)))
        (TauCeti.diagramSchurPoly N ℂ lam)

/-- Canonically framed colored `U(N)` Wilson-loop expectation value
(`C_2^{U(N)}(λ) = (κ_λ + N|λ|) / 2`). -/
def uNWilsonSchurCan (N p : ℕ) (q : ℤ) (lam : YoungDiagram) (g_s : ℂ) (θ : ℝ) : ℂ :=
  Complex.exp (-(((casimirKappa N lam : ℂ) + (N : ℂ) * (lam.card : ℂ)) / 2) *
      ((p : ℂ) * (q : ℂ)) * g_s) *
    (uNWilsonSchurIntegral N p q lam g_s θ / uNPartitionIntegral N p q g_s θ)

/-- Fundamental `U(N)` Wilson-loop expectation value (specialization of `uNWilsonSchurCan` to `□`). -/
def uNWilsonFundCan (N p : ℕ) (q : ℤ) (g_s : ℂ) (θ : ℝ) : ℂ :=
  uNWilsonSchurCan N p q (singleRowDiagram 1) g_s θ

/-- **Closed-form Andréief evaluation** of the `U(N)` Seifert partition integral (`§4.1`,
consuming Tau Ceti's `MeasureTheory.integral_det_mul_det`). -/
theorem uNPartitionIntegral_eq {N p : ℕ} {q : ℤ} (hN : 1 ≤ N) (hp : 1 ≤ p) (hq : q ≠ 0)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re) :
    let aN : ℂ := Complex.exp (2 * Complex.I * (θ : ℂ)) / (2 * ((p : ℂ) * (q : ℂ)) * g_s)
    let rhoSq : ℂ := (N : ℂ) * ((N : ℂ) ^ 2 - 1) / 12
    uNPartitionIntegral N p q g_s θ =
      (Complex.exp (Complex.I * (θ : ℂ)) * ((Real.pi : ℂ) / aN) ^ ((1 : ℂ) / 2) /
          (2 * (Real.pi : ℂ))) ^ N *
        Complex.exp ((((p : ℂ) ^ 2 + (q : ℂ) ^ 2) / (2 * ((p : ℂ) * (q : ℂ)))) * g_s * rhoSq) *
        ∏ i : Fin N, ∏ j ∈ Finset.univ.filter (fun j : Fin N => i < j),
          (2 * Complex.sinh ((((j.val : ℤ) - (i.val : ℤ)) : ℂ) * g_s / 2)) := by
  sorry

/-- **General colored `U(N)` Schur evaluation via finite Adams operations** (`§4.2`, consuming
Tau Ceti's `TauCeti.diagramSchurPoly` and `TauCeti.diagramSchurPoly_mul_alternant`): proves both
`p ∣ κ_μ` for every surviving term (keeping the formula branch-cut-free in `v`) and the exact
Rosso–Jones / Mariño sum matching `DAHAQuantumInvariants §2.3` (`RT_red`). -/
theorem uNWilsonSchurCan_eq_adamsSum {N p : ℕ} {q : ℤ} (hN : 1 ≤ N) (hp : 1 ≤ p) (hq : q ≠ 0)
    (lam : YoungDiagram) (hlam : lam.colLen 0 ≤ N)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re)
    (hreg : ∀ m ∈ Finset.Icc 1 (N - 1), Complex.exp ((m : ℂ) * g_s) ≠ 1)
    (S : Finset YoungDiagram) (c : YoungDiagram → ℤ)
    (hS : ∀ μ ∈ S, μ.colLen 0 ≤ N ∧ μ.card = p * lam.card)
    (hadams : ∀ x : Fin N → ℂ,
      MvPolynomial.eval (fun i => x i ^ p) (TauCeti.diagramSchurPoly N ℂ lam) =
        ∑ μ ∈ S, (c μ : ℂ) * MvPolynomial.eval x (TauCeti.diagramSchurPoly N ℂ μ)) :
    (∀ μ ∈ S, c μ ≠ 0 → (p : ℤ) ∣ casimirKappa N μ) ∧
    uNWilsonSchurCan N p q lam g_s θ =
      let v : ℂ := Complex.exp (-g_s / 2)
      v ^ ((p : ℤ) * q * casimirKappa N lam +
          (N : ℤ) * q * ((p : ℤ) - 1) * (lam.card : ℤ)) *
        ∑ μ ∈ S, (c μ : ℂ) * v ^ (-q * (casimirKappa N μ / (p : ℤ))) *
          MvPolynomial.eval (fun i => Complex.exp (weylRho N i * g_s))
            (TauCeti.diagramSchurPoly N ℂ μ) := by
  sorry

/-- **All-`n` `U(2)` to `SU(2)` center-of-mass reduction** (`§4.2`): for every color `n ≥ 1`,
the `U(2)` canonical framing `C_2^{U(2)}((n-1)) = n(n-1)/2` removes the exact `U(1)` shift
`exp((n-1)²/4 * p * q * g_s)` and reproduces `su2WilsonCan p q n`. -/
theorem uNWilsonSchurCan_two_eq_su2 {p n : ℕ} {q : ℤ} (hp : 1 ≤ p) (hq : q ≠ 0) (hn : 1 ≤ n)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re)
    (h1 : Complex.exp g_s ≠ 1) :
    uNWilsonSchurCan 2 p q (singleRowDiagram (n - 1)) g_s θ = su2WilsonCan p q n g_s θ := by
  sorry

/-- **Closed-form Weyl-ratio evaluation** of the fundamental `U(N)` Wilson loop (`§4.2` corollary). -/
theorem uNWilsonFundCan_eq_weylSum {N p : ℕ} {q : ℤ} (hN : 1 ≤ N) (hp : 1 ≤ p) (hq : q ≠ 0)
    {g_s : ℂ} {θ : ℝ} (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re)
    (hreg : ∀ m ∈ Finset.Icc 1 (N - 1), Complex.exp ((m : ℂ) * g_s) ≠ 1) :
    uNWilsonFundCan N p q g_s θ =
      Complex.exp (-(((N : ℂ) - 1) / 2) * ((p : ℂ) * (q : ℂ)) * g_s) *
        ∑ r : Fin N, Complex.exp ((q : ℂ) * g_s * weylRho N r) *
          ∏ j ∈ Finset.univ.erase r,
            (Complex.sinh ((((j.val : ℤ) - (r.val : ℤ) + (p : ℤ)) : ℂ) * g_s / 2) /
             Complex.sinh ((((j.val : ℤ) - (r.val : ℤ)) : ℂ) * g_s / 2)) := by
  sorry

/-- **Bridge to Tau Ceti's reduced HOMFLY polynomial** at `sl_N` specialization (`§4.3`):
`a = exp (N * g_s / 2)`, `z = exp (g_s / 2) - exp (-g_s / 2)`, unified for both `T(p, q)` and
mirror `T(p, -q)`. -/
theorem uNWilsonFundCan_div_qDim_eq_reducedHomfly {N p : ℕ} {q : ℤ} (hN : 2 ≤ N) (hp : 1 ≤ p)
    (hq : q ≠ 0) (hcop : Nat.Coprime p q.natAbs) {g_s : ℂ} {θ : ℝ}
    (hg : g_s ≠ 0)
    (hre : 0 < (Complex.exp (2 * Complex.I * (θ : ℂ)) / (((p : ℂ) * (q : ℂ)) * g_s)).re)
    (hreg : ∀ m ∈ Finset.Icc 1 N, Complex.exp ((m : ℂ) * g_s) ≠ 1) :
    let v : ℂ := Complex.exp (-g_s / 2)
    let aUnit : ℂˣ := Units.mk0 (Complex.exp ((N : ℂ) * g_s / 2)) (Complex.exp_ne_zero _)
    let zUnit : ℂˣ := Units.mk0 (Complex.exp (g_s / 2) - Complex.exp (-g_s / 2))
      (sub_ne_zero.mpr (by
        intro h
        have h1 : Complex.exp g_s = 1 := by
          have := congrArg (· * Complex.exp (g_s / 2)) h
          simpa [← Complex.exp_add, neg_div, neg_add_cancel] using this
        exact hreg 1 (Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩) (by simpa using h1)))
    uNWilsonFundCan N p q g_s θ / quantumNat N v =
      LaurentPolynomial.eval₂
        (LaurentPolynomial.eval₂ (algebraMap ℚ ℂ) zUnit) aUnit
        ((torusMarkovBraid p hp q).reducedHomfly ℚ) := by
  sorry

end

end TauCetiRoadmap.ChernSimonsMatrixModels
