module

public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.RingTheory.Radical.Basic
public import TauCeti.AlgebraicGeometry.EllipticCurve.TateAlgorithm.Reduction.Conductor
public import TauCeti.Analysis.SpecialFunctions.Elliptic.Period.Lattice

/-!
# Explicit consequences of abc: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need: the archimedean part of the height and the radical of an element of a
number field (Layer 1), the abc-type predicates `Q(ε, K)` over `ℚ` and `S(d, ε, C)` over number
fields of degree `d` (Layer 2), the tame exponent and the tame conductor of a Weierstrass equation
(Layers 4 and 5), and the divisor `T(x, k)` (Layer 8).

The headline theorems stated here:

* the slope `6 + 1/(m+1)` over number fields under `S(d, 1/(36m + 41), C)` (6.2);
* the lower bound `max(|c₄|³, |c₆|²)^(-1/6)` for the covolume of the period lattice of an elliptic
  equation over `ℂ` (7.1);
* the conductor exponents over `ℚ`, as `T(W) ∣ N(W) ∣ 1728·T(W)` (9.2);
* the modified Szpiro inequality over `ℚ` with the algorithmic conductor under `Q(ε, K)` (10.1(a)).

The headline theorems not statable at the pins:

* `12·h_Fal(E/F) ≤ δ(W) + h_∞(j) + log 1729` (7.2), the slope `1/2 + 1/(m+1)` for the Faltings
  height (7.3), and the bound for the Faltings height over `ℚ` (10.1(b)). Neither Mathlib nor Tau
  Ceti has the Faltings height of an elliptic curve (or of an abelian variety) over a number field:
  the metrized Hodge line of the Néron model and its Arakelov degree are missing. No formula-defined
  height is put in its place; the analytic input of these bounds, the covolume bound 7.1, is stated.
-/

@[expose] public section

noncomputable section

open IsDedekindDomain NumberField WeierstrassCurve UniqueFactorizationMonoid

universe u

namespace TauCetiRoadmap.ExplicitConsequencesOfAbc

/-! ## Layer 1: Heights and radicals on a number field -/

/-- **1.1** The archimedean part of the height of `x` in a number field `F` of degree `d`:
`h_∞(x) = (1/d)·Σ_w mult(w)·log⁺ w(x)`, the sum over the infinite places `w` of `F` with their
multiplicities `1` (real) and `2` (complex), equivalently `(1/d)·Σ_σ log⁺ |σ x|` over the `d`
embeddings `σ : F → ℂ` (`README.md`, Layer 1, 1.1). -/
def archimedeanHeight {F : Type*} [Field F] [NumberField F] (x : F) : ℝ :=
  (∑ w : InfinitePlace F, w.mult * Real.posLog (w x)) / Module.finrank ℚ F

open Classical in
/-- **1.3** The radical of an element `x ≠ 0, 1` of a number field `F` of degree `d`:
`rad_F(x) = (1/d)·Σ log N(v)`, the sum over the finite primes `v` of `F` at which `x` or `x − 1`
is not a unit, that is, has `v`-adic valuation different from `1`. At `x = 0` and `x = 1` the
sum is infinite and the finite-sum convention gives the value `0`, which no statement uses
(`README.md`, Layer 1, 1.3). -/
def logRadical {F : Type*} [Field F] [NumberField F] (x : F) : ℝ :=
  (∑ᶠ v : HeightOneSpectrum (𝓞 F),
      if v.valuation F x = 1 ∧ v.valuation F (x - 1) = 1 then (0 : ℝ)
      else Real.log (Ideal.absNorm v.asIdeal : ℝ)) / Module.finrank ℚ F

/-! ## Layer 2: abc-type predicates with explicit constants -/

/-- **2.2** The abc predicate `Q(ε, K)` over `ℚ`: `c ≤ K·rad(abc)^(1+ε)` for all coprime
positive integers `a`, `b` with `a + b = c`. It is the inner statement of
`TauCeti.abcConjecture_iff_nat` with the constant `K` fixed (`README.md`, Layer 2, 2.2). -/
def AbcBound (ε K : ℝ) : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
    (c : ℝ) ≤ K * ((radical (a * b * c) : ℕ) : ℝ) ^ (1 + ε)

/-- **2.3** The abc predicate `S(d, ε, C)` over number fields of degree `d`, with the root
discriminant inside the bracket: for every number field `F` of degree `d` and every `x ∈ F` with
`x ≠ 0, 1`, `h(x) ≤ (1 + ε)·(rad_F(x) + log|disc F|/d) + C`, where `h` is the absolute
logarithmic height. The fields range over one universe, which is no restriction since `h`,
`rad_F` and `disc F` are invariant under field isomorphisms (`README.md`, Layer 2, 2.3). -/
def AbcBoundOfDegree (d : ℕ) (ε C : ℝ) : Prop :=
  ∀ (F : Type u) [Field F] [NumberField F], Module.finrank ℚ F = d →
    ∀ x : F, x ≠ 0 → x ≠ 1 →
      absLogHeight₁ x ≤ (1 + ε) * (logRadical x + Real.log |(discr F : ℝ)| / d) + C

/-! ## Layer 4: A Weierstrass equation over a discrete valuation ring -/

open Classical in
/-- **4.1** The tame exponent of a Weierstrass equation `W` over the fraction field `K` of a
discrete valuation ring `R`: `0`, `1` or `2` according as the chosen minimal model `W.minimal R`
has good, multiplicative or additive reduction (`README.md`, Layer 4, 4.1). -/
def tameExponent (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] (W : WeierstrassCurve K) : ℕ :=
  if HasGoodReduction R (W.minimal R) then 0
  else if HasMultiplicativeReduction R (W.minimal R) then 1 else 2

/-! ## Layer 5: Weighted sums over a number field -/

/-- **5.1** The tame conductor `𝔣(W) = ∏_v v^(f_v)` of a Weierstrass equation over the fraction
field `K` of a Dedekind domain `O`: the product over the height-one primes `v` of `O` of `v` to
the tame exponent of `W` over the localisation of `O` at `v` (`README.md`, Layer 5, 5.1). -/
def tameConductor (O : Type*) [CommRing O] [IsDedekindDomain O] {K : Type*} [Field K]
    [Algebra O K] [IsFractionRing O K] (W : WeierstrassCurve K) : Ideal O :=
  ∏ᶠ v : HeightOneSpectrum O, v.asIdeal ^ tameExponent (Localization.AtPrime v.asIdeal) W

/-- **5.1** `δ(W) = (1/d)·log N(𝔇)` for an elliptic equation `W` over a number field `F` of degree
`d`, with `𝔇` the minimal discriminant ideal (`README.md`, Layer 5, 5.1). -/
def logMinimalDiscriminant {F : Type*} [Field F] [NumberField F] (W : WeierstrassCurve F)
    [W.IsElliptic] : ℝ :=
  Real.log (Ideal.absNorm (minimalDiscriminantIdeal (𝓞 F) W) : ℝ) / Module.finrank ℚ F

/-- **5.1** `φ(W) = (1/d)·log N(𝔣(W))` for a Weierstrass equation `W` over a number field `F` of
degree `d`, with `𝔣(W)` the tame conductor over `𝓞 F` (`README.md`, Layer 5, 5.1). -/
def logTameConductor {F : Type*} [Field F] [NumberField F] (W : WeierstrassCurve F) : ℝ :=
  Real.log (Ideal.absNorm (tameConductor (𝓞 F) W) : ℝ) / Module.finrank ℚ F

/-! ## Layer 6: Szpiro-type bounds over number fields -/

/-- **6.2** Slope `6 + 1/(m+1)` under `S`: if `S(d, 1/(36m + 41), C)` holds with `C ≥ 0`, then
for every number field `F` of degree `d` and every elliptic `W` over `F`, each of `δ(W)`, `h(j)`
and `n(W) = δ(W) + h_∞(j)` is at most `(6 + 1/(m+1))·(φ(W) + d_F) + 7C + 56`, where
`d_F = log|disc F|/d` (`README.md`, Layer 6, 6.2). -/
theorem szpiro_of_abcBoundOfDegree {d m : ℕ} {C : ℝ} (hC : 0 ≤ C)
    (hS : AbcBoundOfDegree.{u} d (1 / (36 * m + 41)) C)
    (F : Type u) [Field F] [NumberField F] (hF : Module.finrank ℚ F = d)
    (W : WeierstrassCurve F) [W.IsElliptic] :
    logMinimalDiscriminant W ≤
        (6 + 1 / (m + 1)) * (logTameConductor W + Real.log |(discr F : ℝ)| / d) + 7 * C + 56 ∧
      absLogHeight₁ W.j ≤
        (6 + 1 / (m + 1)) * (logTameConductor W + Real.log |(discr F : ℝ)| / d) + 7 * C + 56 ∧
      logMinimalDiscriminant W + archimedeanHeight W.j ≤
        (6 + 1 / (m + 1)) * (logTameConductor W + Real.log |(discr F : ℝ)| / d) + 7 * C + 56 :=
  sorry

/-! ## Layer 7: The covolume of the period lattice and the Faltings height -/

/-- **7.1** A lower bound for the covolume: the period lattice of an elliptic Weierstrass
equation `W` over `ℂ` has covolume at least `max(|c₄|³, |c₆|²)^(-1/6)`
(`README.md`, Layer 7, 7.1). -/
theorem covolume_periodLattice_ge (W : WeierstrassCurve ℂ) [W.IsElliptic] :
    (max (‖W.c₄‖ ^ 3) (‖W.c₆‖ ^ 2)) ^ (-(1 / 6 : ℝ)) ≤ ZLattice.covolume W.periodLattice :=
  sorry

/-! ## Layer 8: Minimal pairs and modified Szpiro over ℚ -/

/-- **8.1** The divisor `T(x, k) = ∏_(p ∣ k) p^(1 + [p ∣ x])` of integers `x` and `k ≠ 0`. At
`k = 0` the product is empty and the value `1` is used by no statement
(`README.md`, Layer 8, 8.1). -/
def tameDivisor (x k : ℤ) : ℕ :=
  ∏ p ∈ k.natAbs.primeFactors, p ^ (if (p : ℤ) ∣ x then 2 else 1)

/-! ## Layer 9: The algorithmic conductor exponent over ℚ -/

/-- **9.2** The conductor of a globally minimal equation over `ℚ` lies between `T(W)` and
`1728·T(W)`: for an elliptic `E` over `ℚ`, globally minimal over `ℤ`, and an integral equation
`W₀` over `ℤ` with base change `E`, the norm `N(W)` of the algorithmic conductor satisfies
`T(c₄, Δ) ∣ N(W) ∣ 1728·T(c₄, Δ)`. Together with the exponents `0` and `1` at the primes of good
and of multiplicative reduction, which are
`WeierstrassCurve.IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff` and
`WeierstrassCurve.IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff`, this is equivalent to:
the algorithmic Ogg exponent at a prime `p` dividing `Δ` and `c₄` lies between `2` and
`2 + ord_p 1728` (`README.md`, Layer 9, 9.2). -/
theorem tameDivisor_dvd_conductor_and_conductor_dvd_mul (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (hE : IsGlobalMinimal ℤ E) {W₀ : WeierstrassCurve ℤ} (hW₀ : W₀.baseChange ℚ = E) :
    tameDivisor W₀.c₄ W₀.Δ ∣ Ideal.absNorm (algorithmicConductor ℤ E) ∧
      Ideal.absNorm (algorithmicConductor ℤ E) ∣ 1728 * tameDivisor W₀.c₄ W₀.Δ :=
  sorry

/-! ## Layer 10: Conductor, Faltings height and Tamagawa product over ℚ -/

/-- **10.1(a)** Modified Szpiro over `ℚ` with the conductor: if `Q(ε, K)` holds with
`0 < ε < 1/5` and `K ≥ 1`, then every elliptic `E` over `ℚ` that is globally minimal over `ℤ`
satisfies `max(|c₄|³, c₆², 1728|Δ|) ≤ 6¹²·(K·(36·N(E))^(1+ε))^(6/(1−5ε))`, where `N(E)` is the
norm of the algorithmic conductor (`README.md`, Layer 10, 10.1). -/
theorem modifiedSzpiro_of_abcBound {ε K : ℝ} (hε₀ : 0 < ε) (hε : ε < 1 / 5) (hK : 1 ≤ K)
    (hQ : AbcBound ε K) (E : WeierstrassCurve ℚ) [E.IsElliptic] (hE : IsGlobalMinimal ℤ E) :
    ((max (max (|E.c₄| ^ 3) (E.c₆ ^ 2)) (1728 * |E.Δ|) : ℚ) : ℝ) ≤
      6 ^ 12 * (K * (36 * (Ideal.absNorm (algorithmicConductor ℤ E) : ℝ)) ^ (1 + ε)) ^
        (6 / (1 - 5 * ε)) :=
  sorry

end TauCetiRoadmap.ExplicitConsequencesOfAbc
