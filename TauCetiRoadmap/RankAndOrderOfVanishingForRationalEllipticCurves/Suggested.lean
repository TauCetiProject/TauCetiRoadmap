module

public import Mathlib.AlgebraicGeometry.EllipticCurve.LFunction
public import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Periodic
public import Mathlib.Analysis.Meromorphic.Order
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.LSeries.RiemannZeta
public import Mathlib.NumberTheory.ModularForms.Basic
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import TauCeti.AlgebraicGeometry.EllipticCurve.BirchSwinnertonDyer.Statement
public import TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass
public import TauCeti.Analysis.Meromorphic.ZeroFree
public import TauCeti.NumberTheory.LSeries.Continuation
public import TauCeti.NumberTheory.LSeries.EntireExtension
public import TauCeti.NumberTheory.ModularForms.Fricke.Matrix

/-!
# Rank and order of vanishing for rational elliptic curves: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with the few definitions they need.

Stated here:
* the bridge between three readings of the order of a Dirichlet series at a point (1.2), and its
  instance for elliptic curves over `ℚ`: the internal and the meromorphic rank statements and
  Tau Ceti's weak Birch–Swinnerton-Dyer predicate are equivalent for every curve (2.4);
* modularity in coefficient form (3.2);
* the prime count with one constant on `[1, ∞)` under a zero-free half-plane of `ζ` (4.1 (a));
* the rank equality from the two joint statements and `P(1/2)` (6.3 (c)).

The joint statements (5.3, 5.4) are propositions defined here; they enter the last theorem as
hypotheses and are proved nowhere. Every headline of the roadmap is statable at the pins. The
form 6.3 (b) of the rank equality, without `P(1/2)` among its hypotheses, is 6.3 (c) together with
4.1 (c), which takes `P(1/2)` from the prime count with no hypothesis that
GeneralizedRiemannHypothesisFromWindowBounds §6.4 derives from `RiemannHypothesis`; it is stated
in the README only. The
weak assertion of EllipticCurvePeriodsAndModularParametrizations §3.7, which 2.4 and 6.3 also
reach, is a predicate of that roadmap and not of the pinned libraries; its content over `ℚ` is
the convex reading of 1.2 at `τ = 3/2` and `z₀ = 1`, which the bridge covers.
-/

@[expose] public section

noncomputable section

open Complex Polynomial Filter Topology
open scoped ModularForm

namespace TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves

/-! ## Layer 1: orders of Dirichlet series under continuation -/

/-- Reading (M) of 1.2: some function meromorphic on `ℂ` that agrees with `LSeries a` on a right
half-plane has meromorphic order `n` at `z₀`. -/
def HasMeromorphicOrderAt (a : ℕ → ℂ) (z₀ : ℂ) (n : ℕ) : Prop :=
  ∃ (σ : ℝ) (L : ℂ → ℂ), Meromorphic L ∧ (∀ s : ℂ, σ < s.re → L s = LSeries a s) ∧
    meromorphicOrderAt L z₀ = (n : ℤ)

/-- Reading (C) of 1.2: some continuation of `LSeries a` in the sense of Tau Ceti's
`LSeries.IsContinuationOn` is defined at `z₀`, and every such continuation defined at `z₀` has
order of vanishing `n` there. -/
def HasContinuationOrderAt (a : ℕ → ℂ) (z₀ : ℂ) (n : ℕ) : Prop :=
  (∃ (F : ℂ → ℂ) (U : Set ℂ), LSeries.IsContinuationOn a F U ∧ z₀ ∈ U) ∧
    ∀ ⦃F : ℂ → ℂ⦄ ⦃U : Set ℂ⦄, LSeries.IsContinuationOn a F U → z₀ ∈ U →
      analyticOrderAt F z₀ = n

/-- Reading (V_τ) of 1.2: every function analytic on an open convex set containing `z₀` and the
half-plane `Re s > τ`, equal to `LSeries a` on that half-plane, has order of vanishing `n` at
`z₀`. -/
def HasConvexContinuationOrderAt (a : ℕ → ℂ) (τ : ℝ) (z₀ : ℂ) (n : ℕ) : Prop :=
  ∀ ⦃U : Set ℂ⦄ ⦃F : ℂ → ℂ⦄, IsOpen U → Convex ℝ U → z₀ ∈ U → {s : ℂ | τ < s.re} ⊆ U →
    AnalyticOnNhd ℂ F U → (∀ s : ℂ, τ < s.re → F s = LSeries a s) → analyticOrderAt F z₀ = n

/-- **The bridge, 1.2 (a).** For every sequence `a`, point `z₀` and natural number `n`, the
meromorphic reading implies the continuation reading and the convex reading for every real `τ`.
No hypothesis on `a` is needed. -/
theorem hasContinuationOrderAt_of_hasMeromorphicOrderAt {a : ℕ → ℂ} {z₀ : ℂ} {n : ℕ}
    (h : HasMeromorphicOrderAt a z₀ n) :
    HasContinuationOrderAt a z₀ n ∧ ∀ τ : ℝ, HasConvexContinuationOrderAt a τ z₀ n := by
  sorry

/-- **The bridge, 1.2 (b), first clause.** If `LSeries a` has a meromorphic continuation from
some right half-plane, the continuation reading implies the meromorphic reading. -/
theorem hasMeromorphicOrderAt_of_hasContinuationOrderAt {a : ℕ → ℂ} {z₀ : ℂ} {n : ℕ}
    (hL : ∃ (σ : ℝ) (L : ℂ → ℂ), Meromorphic L ∧ ∀ s : ℂ, σ < s.re → L s = LSeries a s)
    (h : HasContinuationOrderAt a z₀ n) : HasMeromorphicOrderAt a z₀ n := by
  sorry

/-- **The bridge, 1.2 (b), second clause.** If `a` has an entire extension, the three readings
are equivalent for every real `τ` at least the abscissa of absolute convergence of `a`. -/
theorem hasMeromorphicOrderAt_iff_of_hasEntireExtension {a : ℕ → ℂ} {z₀ : ℂ} {n : ℕ}
    (ha : LSeries.HasEntireExtension a) {τ : ℝ} (hτ : LSeries.abscissaOfAbsConv a ≤ τ) :
    (HasMeromorphicOrderAt a z₀ n ↔ HasContinuationOrderAt a z₀ n) ∧
      (HasMeromorphicOrderAt a z₀ n ↔ HasConvexContinuationOrderAt a τ z₀ n) := by
  sorry

/-! ## Layer 2: the L-series of a rational elliptic curve and its L-functions -/

/-- `f` has the Euler product of `E` (Conventions): for `Re s > 3/2`, the family over the rational
primes `p ↦ P_p(E, p^(−s))^(−1)`, with `P_p(E, T)` the local polynomial of `E` over `ℚ_p`, has
product `f s`. -/
def HasEulerProduct (E : WeierstrassCurve ℚ) [E.IsElliptic] (f : ℂ → ℂ) : Prop :=
  ∀ s : ℂ, 3 / 2 < s.re →
    HasProd (fun p : Nat.Primes =>
      haveI : Fact (p : ℕ).Prime := ⟨p.2⟩
      (aeval ((p : ℂ) ^ (-s)) ((E.baseChange ℚ_[p]).localPolynomial ℤ_[p]))⁻¹) (f s)

/-- An L-function of `E` (2.2): an entire function with the Euler product of `E`. -/
def IsLFunction (E : WeierstrassCurve ℚ) [E.IsElliptic] (L : ℂ → ℂ) : Prop :=
  Differentiable ℂ L ∧ HasEulerProduct E L

/-- The meromorphic rank statement `HM_K(W)` (2.3), for a Weierstrass curve over a number field:
some meromorphic continuation of `W.LSeries` from `Re s > 3/2` has meromorphic order at `1`
equal to `Module.finrank ℤ W(K)`. -/
def MeromorphicRankStatement {K : Type*} [Field K] [NumberField K] [DecidableEq K]
    (W : WeierstrassCurve K) : Prop :=
  ∃ L : ℂ → ℂ, Meromorphic L ∧ (∀ s : ℂ, 3 / 2 < s.re → L s = W.LSeries s) ∧
    meromorphicOrderAt L 1 = ((Module.finrank ℤ W.toAffine.Point : ℕ) : ℤ)

/-- The internal rank statement `RI(E)` (2.3): `E` has exactly one L-function, and every
L-function of `E` has order of vanishing at `1` a natural number equal to the rank of `E(ℚ)`,
read as a cardinal. -/
def InternalRankStatement (E : WeierstrassCurve ℚ) [E.IsElliptic] : Prop :=
  (∃! L : ℂ → ℂ, IsLFunction E L) ∧
    ∀ L : ℂ → ℂ, IsLFunction E L → ∃ r : ℕ, analyticOrderAt L 1 = r ∧
      Module.rank ℤ E.toAffine.Point = r

/-- **The rank statements and the library's weak predicate, 2.4 (b)–(d).** For every elliptic
curve over `ℚ`, the internal rank statement, the meromorphic rank statement and Tau Ceti's weak
Birch–Swinnerton-Dyer predicate are equivalent. The implication from the meromorphic statement
to the weak predicate needs no input beyond 1.2 (a); the others use the L-function of the curve
(EllipticCurveModularity Layer R29.6) and the Mordell–Weil theorem. -/
theorem internalRankStatement_iff_meromorphicRankStatement (E : WeierstrassCurve ℚ)
    [E.IsElliptic] :
    (InternalRankStatement E ↔ MeromorphicRankStatement E) ∧
      (MeromorphicRankStatement E ↔ E.WeakBirchSwinnertonDyer) := by
  sorry

/-! ## Layer 3: modularity in coefficient form -/

/-- The sequence `c_q(k)` of 3.1 attached to a trace `t` and a determinant `d`:
`c_q(0) = 1`, `c_q(1) = t` and `c_q(k + 2) = t c_q(k + 1) − d c_q(k)`. -/
def traceRecurrence (t d : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => t
  | k + 2 => t * traceRecurrence t d (k + 1) - d * traceRecurrence t d k

/-- The coefficients `c(n)` of 3.1 attached to a level `N` and traces `t_q`: `c(0) = 0` and, for
`n ≥ 1`, `c(n) = ∏_q c_q(v_q(n))`, with determinant `d_q = q` for `q ∤ N` and `0` for `q ∣ N`. -/
def coeffOfTraces (N : ℕ) (t : ℕ → ℤ) (n : ℕ) : ℤ :=
  if n = 0 then 0 else
    n.factorization.prod fun q k => traceRecurrence (t q) (if q ∣ N then 0 else (q : ℤ)) k

/-- `E` is modular in coefficient form (3.1): there are a level `N > 0` and integer traces `t_q`
such that (i) the local polynomial of `E` over `ℚ_q` is `1 − t_q T + d_q T²` for every prime `q`;
(ii) `t_q² ≤ 4q` for every prime `q`, and for `q ∣ N`, `abs t_q ≤ 1` with `t_q ≠ 0` exactly when
`v_q(N) = 1`; (iii) some weight-two cusp form on `Γ₀(N)` has `q`-expansion `Σ c(n) qⁿ` and is
carried to plus or minus itself by the slash with the Fricke matrix `!![0, -1; N, 0]`, Mathlib's
slash with its determinant factor. -/
def IsModularInCoefficientForm (E : WeierstrassCurve ℚ) [E.IsElliptic] : Prop :=
  ∃ (N : ℕ) (_ : NeZero (N : ℝ)) (t : ℕ → ℤ),
    (∀ (q : ℕ) [Fact q.Prime], (E.baseChange ℚ_[q]).localPolynomial ℤ_[q] =
      1 - C (t q) * X + C (if q ∣ N then 0 else (q : ℤ)) * X ^ 2) ∧
    (∀ q : ℕ, q.Prime → t q ^ 2 ≤ 4 * q) ∧
    (∀ q : ℕ, q.Prime → q ∣ N → |t q| ≤ 1 ∧ (t q ≠ 0 ↔ N.factorization q = 1)) ∧
    ∃ f : CuspForm ((CongruenceSubgroup.Gamma0 N).map (Matrix.SpecialLinearGroup.mapGL ℝ)) 2,
      (∀ z : UpperHalfPlane,
        HasSum (fun n : ℕ => (coeffOfTraces N t n : ℂ) * Function.Periodic.qParam 1 z ^ n)
          (f z)) ∧
      ((⇑f ∣[(2 : ℤ)] TauCeti.frickeGL ℝ N) = ⇑f ∨ (⇑f ∣[(2 : ℤ)] TauCeti.frickeGL ℝ N) = -⇑f)

/-- **Modularity in coefficient form, 3.2.** Every elliptic curve over `ℚ` is modular in
coefficient form. The proof takes for `N` the level of the attached newform and for `t_q` its
`q`-th coefficient (EllipticCurveModularity Layers R29.3, R29.4 and R29.6). -/
theorem isModularInCoefficientForm (E : WeierstrassCurve ℚ) [E.IsElliptic] :
    IsModularInCoefficientForm E := by
  sorry

/-! ## Layer 4: an effective count of primes -/

/-- The prime count `P(σ)` of 4.1: there is `C > 0` with
`abs(θ(y) − y) ≤ C y^σ (1 + log y)²` for every `y ≥ 1`. -/
def UniformPrimeCount (σ : ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ y : ℝ, 1 ≤ y →
    |Chebyshev.theta y - y| ≤ C * y ^ σ * (1 + Real.log y) ^ 2

/-- **The prime count with one constant, 4.1 (a).** For `1/2 ≤ σ < 1`, if `ζ` is zero-free right
of `σ`, then `P(σ)` holds. -/
theorem uniformPrimeCount_of_zeroFreeRightOf {σ : ℝ} (hσ : 1 / 2 ≤ σ) (hσ₁ : σ < 1)
    (h : TauCeti.ZeroFreeRightOf σ riemannZeta) : UniformPrimeCount σ := by
  sorry

/-! ## Layer 5: the radial bound and the two joint statements -/

/-- The rank bound `RB(E)` (5.1): every L-function of `E` has order of vanishing at `1` a natural
number at least the rank of `E(ℚ)`. -/
def RankBound (E : WeierstrassCurve ℚ) [E.IsElliptic] : Prop :=
  ∀ L : ℂ → ℂ, IsLFunction E L → ∃ r : ℕ, analyticOrderAt L 1 = r ∧
    Module.rank ℤ E.toAffine.Point ≤ r

/-- The zero-free statement `ZF(E)` (5.1): every L-function of `E` is nonzero on `Re s > 1`. -/
def ZeroFree (E : WeierstrassCurve ℚ) [E.IsElliptic] : Prop :=
  ∀ L : ℂ → ℂ, IsLFunction E L → ∀ s : ℂ, 1 < s.re → L s ≠ 0

/-- The radial bound `Rad(E)` (5.1): some function with the Euler product of `E` is
differentiable and nonzero on `Re s > 1`, and for every natural `r` at most the rank of `E(ℚ)` and
every real `c < r`, `c < x Re(R′(1 + x)/R(1 + x))` for all small real `x > 0`. -/
def RadialBound (E : WeierstrassCurve ℚ) [E.IsElliptic] : Prop :=
  ∃ R : ℂ → ℂ, HasEulerProduct E R ∧ (∀ s : ℂ, 1 < s.re → DifferentiableAt ℂ R s ∧ R s ≠ 0) ∧
    ∀ r : ℕ, (r : Cardinal) ≤ Module.rank ℤ E.toAffine.Point → ∀ c : ℝ, c < r →
      ∀ᶠ x : ℝ in 𝓝[>] 0, c < x * (deriv R (1 + x) / R (1 + x)).re

/-- The arithmetic joint statement (5.3): if `P(1/2)` holds, every elliptic curve over `ℚ`
satisfies the rank bound, the zero-free statement and the radial bound. A proposition, used only
as a hypothesis. -/
def ArithmeticJointStatement : Prop :=
  UniformPrimeCount (1 / 2) → ∀ (E : WeierstrassCurve ℚ) [E.IsElliptic],
    RankBound E ∧ ZeroFree E ∧ RadialBound E

/-- The short-model joint statement (5.4): assume modularity in coefficient form, the conclusion of
the arithmetic joint statement and `P(1/2)`; then for integers `A, B` with `4A³ + 27B² ≠ 0` and
every `a > 0`, if some elliptic curve over `ℚ` carried to `y² = x³ + Ax + B` (Tau Ceti's
`WeierstrassCurve.shortCurve`) has an L-function of order `a` at `1`, the rational points of
`y² = x³ + Ax + B` contain `a` independent points. A proposition, used only as a hypothesis. -/
def ShortModelJointStatement : Prop :=
  (∀ (E : WeierstrassCurve ℚ) [E.IsElliptic], IsModularInCoefficientForm E) →
  (∀ (E : WeierstrassCurve ℚ) [E.IsElliptic], RankBound E ∧ ZeroFree E ∧ RadialBound E) →
  UniformPrimeCount (1 / 2) →
  ∀ A B : ℤ, 4 * A ^ 3 + 27 * B ^ 2 ≠ 0 → ∀ a : ℕ, 0 < a →
    (∃ (E : WeierstrassCurve ℚ) (_ : E.IsElliptic),
      (∃ u : WeierstrassCurve.VariableChange ℚ,
        u • E = WeierstrassCurve.shortCurve (A : ℚ) (B : ℚ)) ∧
      ∃ L : ℂ → ℂ, IsLFunction E L ∧ analyticOrderAt L 1 = a) →
    ∃ P : Fin a → (WeierstrassCurve.shortCurve (A : ℚ) (B : ℚ)).toAffine.Point,
      LinearIndependent ℤ P

/-! ## Layer 6: the rank equality from the joint statements -/

/-- **The rank equality from the joint statements, 6.3 (c).** If the arithmetic and the
short-model joint statements hold and `P(1/2)` holds, then every elliptic curve over `ℚ` satisfies
the internal and the meromorphic rank statements and Tau Ceti's weak Birch–Swinnerton-Dyer
predicate. The hypothesis `P(1/2)` is not discharged here, so the statement does not rest on the
Riemann hypothesis. -/
theorem rankEquality_of_jointStatements_of_uniformPrimeCount (hA : ArithmeticJointStatement)
    (hS : ShortModelJointStatement) (hP : UniformPrimeCount (1 / 2)) (E : WeierstrassCurve ℚ)
    [E.IsElliptic] :
    InternalRankStatement E ∧ MeromorphicRankStatement E ∧ E.WeakBirchSwinnertonDyer := by
  sorry

end TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves
