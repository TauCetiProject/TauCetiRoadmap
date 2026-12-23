import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.NumberField.InfinitePlace.TotallyRealComplex
import TauCeti.NumberTheory.QuadraticForm.Global.ProductFormula
import TauCeti.NumberTheory.Multiquadratic.FundamentalDiscriminant.OfSquarefree
import TauCeti.NumberTheory.NumberField.NarrowClassGroup.Basic
import TauCeti.NumberTheory.FundamentalDiscriminant
import TauCeti.NumberTheory.HilbertSymbol.Conic
import TauCeti.Data.Rat.SquarefreePart
import TauCeti.NumberTheory.Multiquadratic.Prime.Discriminant.Basic

/-!
# Rédei reciprocity and eight ranks of quadratic class groups: target signatures

Conic fields `ℚ(√a, √b, √(x + y√a))`, minimal ramification, the Rédei symbol as a sum of
splitting defects, its reciprocity law, the eight-rank formula for narrow class groups of
quadratic fields, the rational biquadratic symbol and the negative Pell criterion. Section
numbers refer to the README of this folder, which is the roadmap; this file states its headline
theorems against the pinned APIs and is not an exhaustive checklist. Every headline is
statable. Conic solubility is Tau Ceti's `TauCeti.conicSymbol`, square classes and radicands are
`Rat.squarefreePart`, and `p*` is `TauCeti.Multiquadratic.oddPrimeDiscriminant`. `twoPowRank`
writes out the prime-power rank of ArithmeticStatisticsPartIV §3.10, which has no Lean
declaration there.
-/

open NumberField IsDedekindDomain
open scoped nonZeroDivisors

namespace TauCetiRoadmap.RedeiReciprocityAndEightRanks

open TauCeti.Multiquadratic (fundamentalDiscriminant oddPrimeDiscriminant)

/-! ## Layer 1: Conic fields -/

/-- §1.1 `F` is the conic field `ℚ(√a, √b, √(x + y√a))` of the point `(x, y, z)` of
`x² − ay² − bz² = 0`. -/
def IsConicFieldOf (a b : ℤ) (x y z : ℚ) (F : Type) [Field F] [NumberField F] : Prop :=
  (x, y, z) ≠ 0 ∧ x ^ 2 - a * y ^ 2 - b * z ^ 2 = 0 ∧
  ∃ sa sb r : F, sa ^ 2 = a ∧ sb ^ 2 = b ∧ r ^ 2 = x + y * sa ∧
    IntermediateField.adjoin ℚ {sa, sb, r} = ⊤

/-- §1.2 A conic field is Galois over `ℚ` of degree `8` (or `4` when `a = b`), cyclic of degree
`4` over `ℚ(√ab)`, and the conic field of `(b, a)` at `(2x, 2z, 2y)`. -/
theorem isGalois_and_isCyclic_of_isConicFieldOf {a b : ℤ} (ha : Squarefree a) (hb : Squarefree b)
    (ha1 : a ≠ 1) (hb1 : b ≠ 1) {x y z : ℚ} (F : Type) [Field F] [NumberField F]
    (hF : IsConicFieldOf a b x y z F) :
    IsGalois ℚ F ∧ Module.finrank ℚ F = (if a = b then 4 else 8) ∧
      IsConicFieldOf b a (2 * x) (2 * z) (2 * y) F ∧
      ∀ sa sb : F, sa ^ 2 = a → sb ^ 2 = b →
        IsCyclic (F ≃ₐ[IntermediateField.adjoin ℚ {sa * sb}] F) ∧
        Module.finrank (IntermediateField.adjoin ℚ {sa * sb}) F = 4 := by
  sorry

/-! ## Layer 2: Minimal ramification -/

/-- §2.1 `ℚ(√d) ⊂ F` is unramified over `p`: the ramification index of `p` in `F` is that of
`p` in `ℚ(√d)`. -/
def IsUnramifiedOverQuadAt (d : ℤ) (F : Type) [Field F] [NumberField F] (p : ℕ) : Prop :=
  (Ideal.span {(p : ℤ)}).ramificationIdxIn (𝓞 F) =
    if (p : ℤ) ∣ fundamentalDiscriminant d then 2 else 1

/-- §2.1 Two-minimality: `F = ℚ(√d, √e, r)` with `r² ∈ 1 + 2ℤ[√d]`. -/
def IsTwoMinimalAt (d e : ℤ) (F : Type) [Field F] [NumberField F] : Prop :=
  ∃ (sd se r : F) (u v : ℤ), sd ^ 2 = d ∧ se ^ 2 = e ∧ r ^ 2 = (2 * u + 1) + 2 * v * sd ∧
    r ∉ IntermediateField.adjoin ℚ {sd, se}

/-- §2.1 `F` is the conic field of `(x, y, z)` and is minimally ramified for `(a, b)`. -/
def IsMinRamifiedOf (a b : ℤ) (x y z : ℚ) (F : Type) [Field F] [NumberField F] : Prop :=
  IsConicFieldOf a b x y z F ∧
  (∀ p : ℕ, p.Prime → p ≠ 2 → ¬ ((p : ℤ) ∣ a ∧ (p : ℤ) ∣ b) →
    IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) F p) ∧
  ((a % 4 = 1 ∧ b % 4 = 1) ∨ a % 8 = 1 ∨ b % 8 = 1 →
    IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) F 2) ∧
  (a % 4 = 3 ∧ b % 8 = 5 → IsTwoMinimalAt a b F) ∧
  (b % 4 = 3 ∧ a % 8 = 5 → IsTwoMinimalAt b a F)

/-- §2.1 `F` is minimally ramified for `(a, b)` at some point of the conic. -/
def IsMinRamified (a b : ℤ) (F : Type) [Field F] [NumberField F] : Prop :=
  ∃ x y z : ℚ, IsMinRamifiedOf a b x y z F

/-- §2.2 Odd twists (Proposition 7.2 of [St], there for `a ≠ b`). -/
theorem odd_twist {a b : ℤ} (ha : Squarefree a) (hb : Squarefree b) (ha1 : a ≠ 1) (hb1 : b ≠ 1)
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hpb : ¬ (p : ℤ) ∣ b) {x y z : ℚ}
    (F F' : Type) [Field F] [NumberField F] [Field F'] [NumberField F']
    (hF : IsConicFieldOf a b x y z F)
    (hF' : IsConicFieldOf a b (oddPrimeDiscriminant p * x) (oddPrimeDiscriminant p * y)
      (oddPrimeDiscriminant p * z) F') :
    ((p : ℤ) ∣ a → IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) F p) ∧
    (¬ (p : ℤ) ∣ a → (IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) F p ↔
      ¬ IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) F' p)) := by
  sorry

/-- §2.3 Dyadic twists (Proposition 7.3 of [St], there for `a ≠ b`). -/
theorem dyadic_twist {a b : ℤ} (ha : Squarefree a) (hb : Squarefree b) (ha1 : a ≠ 1)
    (hb1 : b ≠ 1) (hb4 : b % 4 = 1) {x y z : ℚ}
    (F : ℤ → Type) [∀ t, Field (F t)] [∀ t, NumberField (F t)]
    (hF : ∀ t : ℤ, t ≠ 0 → IsConicFieldOf a b (t * x) (t * y) (t * z) (F t)) :
    (a % 4 = 1 → ∃! t : ℤ, t ∈ ({1, -1, 2, -2} : Set ℤ) ∧
      IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) (F t) 2) ∧
    (a % 4 ≠ 1 → b % 8 = 1 → {t : ℤ | t ∈ ({1, -1, 2, -2} : Set ℤ) ∧
      IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) (F t) 2}.ncard = 2) ∧
    (a % 4 ≠ 1 → b % 8 = 5 → a % 4 = 3 ∧
      ∀ t : ℤ, t ≠ 0 →
        ¬ IsUnramifiedOverQuadAt (Rat.squarefreePart ((a * b : ℤ) : ℚ)) (F t) 2) := by
  sorry

/-- §2.4 Minimally ramified fields exist whenever the conic has a point. -/
theorem exists_isMinRamified {a b : ℤ} (ha : Squarefree a) (hb : Squarefree b) (ha1 : a ≠ 1)
    (hb1 : b ≠ 1) (hab : TauCeti.conicSymbol ℚ (a : ℚ) b = 1) :
    ∃ (F : Type) (_ : Field F) (_ : NumberField F), IsMinRamified a b F := by
  sorry

/-! ## Layer 3: The Rédei symbol and reciprocity -/

/-- §3.1 Rédei admissibility of `(a, b, c)`. -/
def IsRedeiAdmissible (a b c : ℤ) : Prop :=
  Squarefree a ∧ Squarefree b ∧ Squarefree c ∧ a ≠ 1 ∧ b ≠ 1 ∧ c ≠ 1 ∧
  TauCeti.conicSymbol ℚ (a : ℚ) b = 1 ∧ TauCeti.conicSymbol ℚ (a : ℚ) c = 1 ∧
    TauCeti.conicSymbol ℚ (b : ℚ) c = 1 ∧
  Int.gcd (Int.gcd (fundamentalDiscriminant a) (fundamentalDiscriminant b) : ℤ)
    (fundamentalDiscriminant c) = 1

/-- §3.1 `0` when the primes of `F` above `p` have residue degree `1`, else `1`. -/
noncomputable def splitDefect (F : Type) [Field F] [NumberField F] (p : ℕ) : ZMod 2 :=
  if (Ideal.span {(p : ℤ)}).inertiaDegIn (𝓞 F) = 1 then 0 else 1

open Classical in
/-- §3.1 `1` when `c < 0` and `F` is not totally real, else `0`. -/
noncomputable def archDefect (F : Type) [Field F] (c : ℤ) : ZMod 2 :=
  if c < 0 ∧ ¬ IsTotallyReal F then 1 else 0

/-- §3.1 The Rédei value: the Rédei symbol `[a, b, c]` for `F` minimally ramified for
`(a, b)` and admissible `(a, b, c)`. -/
noncomputable def redeiValue (F : Type) [Field F] [NumberField F] (c : ℤ) : ZMod 2 :=
  (∑ p ∈ c.natAbs.primeFactors, splitDefect F p) + archDefect F c

open Classical in
/-- §3.2 The local comparison with Hilbert symbols of `ℚ(√a)` (Lemma 8.1 of [St]). -/
theorem redei_local {a b c : ℤ} (h : IsRedeiAdmissible a b c)
    (L : Type) [Field L] [NumberField L] (hL : Module.finrank ℚ L = 2) (α : L) (hα : α ^ 2 = a)
    {x y z x' y' z' : ℚ} (β γ : Lˣ) (hβ : (β : L) = x + y * α) (hγ : (γ : L) = x' + y' * α)
    (F F' : Type) [Field F] [NumberField F] [Field F'] [NumberField F']
    (hF : IsMinRamifiedOf a b x y z F) (hF' : IsMinRamifiedOf a c x' y' z' F') :
    (∀ p : ℕ, p.Prime →
      ((∏ᶠ (v : HeightOneSpectrum (𝓞 L)) (_ : (p : 𝓞 L) ∈ v.asIdeal),
          TauCeti.hilbertSymbol (v.unitAtFinitePlace β) (v.unitAtFinitePlace γ)) = 1 ↔
        (if (p : ℤ) ∣ c then splitDefect F p else 0) +
          (if (p : ℤ) ∣ b then splitDefect F' p else 0) = 0)) ∧
    ((∏ w : {w : InfinitePlace L // w.IsReal},
        TauCeti.hilbertSymbol (TauCeti.unitAtRealPlace w β) (TauCeti.unitAtRealPlace w γ)) = 1 ↔
      archDefect F c + archDefect F' b = 0) := by
  sorry

/-- §3.3 Rédei reciprocity `[a, b, c] = [a, c, b]` (Theorem 1.1 of [St]). -/
theorem redei_reciprocity {a b c : ℤ} (h : IsRedeiAdmissible a b c)
    (F F' : Type) [Field F] [NumberField F] [Field F'] [NumberField F']
    (hF : IsMinRamified a b F) (hF' : IsMinRamified a c F') :
    redeiValue F c = redeiValue F' b := by
  sorry

/-- §3.4 The symbol does not depend on the minimally ramified field (Corollary 8.2 of [St]). -/
theorem redeiValue_eq_of_isMinRamified {a b c : ℤ} (h : IsRedeiAdmissible a b c)
    (F F' : Type) [Field F] [NumberField F] [Field F'] [NumberField F']
    (hF : IsMinRamified a b F) (hF' : IsMinRamified a b F') :
    redeiValue F c = redeiValue F' c := by
  sorry

/-- §3.5 Linearity in the middle argument. -/
theorem redeiValue_mul_left {a b b' c : ℤ} (h : IsRedeiAdmissible a b c)
    (h' : IsRedeiAdmissible a b' c) (hbb : Rat.squarefreePart ((b * b' : ℤ) : ℚ) ≠ 1)
    (F₁ F₂ F₃ : Type) [Field F₁] [NumberField F₁] [Field F₂] [NumberField F₂]
    [Field F₃] [NumberField F₃]
    (h₁ : IsMinRamified a b F₁) (h₂ : IsMinRamified a b' F₂)
    (h₃ : IsMinRamified a (Rat.squarefreePart ((b * b' : ℤ) : ℚ)) F₃) :
    redeiValue F₃ c = redeiValue F₁ c + redeiValue F₂ c := by
  sorry

/-! ## Layer 4: Decompositions of the second kind and eight ranks -/

/-- §4.1 The prime `p` splits in `ℚ(√e)`. -/
def SplitsAt (e : ℤ) (p : ℕ) : Prop :=
  (p = 2 → e % 8 = 1) ∧ (p ≠ 2 → IsSquare (e : ZMod p) ∧ ¬ (p : ℤ) ∣ e)

/-- §4.1 `D = d₁ · (D / d₁)` is a decomposition of the second kind. -/
def IsSecondKind (D d₁ : ℤ) : Prop :=
  d₁ ∣ D ∧ Int.IsFundamentalDiscr d₁ ∧ Int.IsFundamentalDiscr (D / d₁) ∧ d₁ ≠ 1 ∧ d₁ ≠ D ∧
  (∀ p : ℕ, p.Prime → (p : ℤ) ∣ d₁ → SplitsAt (D / d₁) p) ∧
  (∀ p : ℕ, p.Prime → (p : ℤ) ∣ D / d₁ → SplitsAt d₁ p)

/-- §4.2 Second kind iff some conic field is unramified over `ℚ(√D)` at every prime
(Lemma 4.2 and Corollary 7.4 of [St]). -/
theorem isSecondKind_iff {D d₁ : ℤ} (hD : Int.IsFundamentalDiscr D) (hd : d₁ ∣ D)
    (h₁ : Int.IsFundamentalDiscr d₁) (h₂ : Int.IsFundamentalDiscr (D / d₁)) (hne : d₁ ≠ 1)
    (hne' : d₁ ≠ D) :
    IsSecondKind D d₁ ↔ ∃ (F : Type) (_ : Field F) (_ : NumberField F) (x y z : ℚ),
      IsConicFieldOf (Rat.squarefreePart (d₁ : ℚ)) (Rat.squarefreePart ((D / d₁ : ℤ) : ℚ))
        x y z F ∧
      ∀ p : ℕ, p.Prime → IsUnramifiedOverQuadAt (Rat.squarefreePart (D : ℚ)) F p := by
  sorry

/-- §4.3 `[d₁, d₂, −d] = 0` for a decomposition of the second kind (Proposition 7.10
of [St]). -/
theorem redeiValue_neg_mul_eq_zero {d D d₁ : ℤ} (hd : Squarefree d)
    (hD : D = fundamentalDiscriminant d) (h : IsSecondKind D d₁) (F : Type) [Field F]
    [NumberField F]
    (hF : IsMinRamified (Rat.squarefreePart (d₁ : ℚ)) (Rat.squarefreePart ((D / d₁ : ℤ) : ℚ)) F) :
    IsRedeiAdmissible (Rat.squarefreePart (d₁ : ℚ)) (Rat.squarefreePart ((D / d₁ : ℤ) : ℚ))
        (-d) ∧
      redeiValue F (-d) = 0 := by
  sorry

/-- §4.4 The prime-power rank `rk_(2^k)` of ArithmeticStatisticsPartIV §3.10: the base-`2`
logarithm of the number of elements of order dividing `2` among the `2^(k−1)`-th powers. -/
noncomputable def twoPowRank (G : Type*) [CommGroup G] (k : ℕ) : ℕ :=
  Nat.log 2 (Nat.card {g : G // g ^ 2 = 1 ∧ ∃ h : G, h ^ (2 ^ (k - 1)) = g})

/-- §4.4 The eight-rank formula: `rk₈ = rk₄ − rank` of the Rédei matrix. -/
theorem eightRank_eq {d : ℤ} (hd : Squarefree d) (hd1 : d ≠ 1) (K : Type) [Field K]
    [NumberField K] (hK : Module.finrank ℚ K = 2) (θ : K) (hθ : θ ^ 2 = d)
    (F : ℤ → Type) [∀ e, Field (F e)] [∀ e, NumberField (F e)]
    (hF : ∀ e, IsSecondKind (fundamentalDiscriminant d) e →
      IsMinRamified (Rat.squarefreePart (e : ℚ))
        (Rat.squarefreePart ((fundamentalDiscriminant d / e : ℤ) : ℚ)) (F e)) :
    twoPowRank (NarrowClassGroup K) 3 = twoPowRank (NarrowClassGroup K) 2 -
      Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (Set.range fun
        m : {m : ℕ // Squarefree m ∧ (m : ℤ) ∣ fundamentalDiscriminant d ∧
          ∃ 𝔪 : (Ideal (𝓞 K))⁰, (𝔪 : Ideal (𝓞 K)) ^ 2 = Ideal.span {(m : 𝓞 K)} ∧
            IsSquare (NarrowClassGroup.mk0 𝔪)} =>
        fun e : {e : ℤ // IsSecondKind (fundamentalDiscriminant d) e} =>
          redeiValue (F e.1) (m.1 : ℤ))) := by
  sorry

/-! ## Layer 5: Biquadratic symbols and negative Pell -/

open Classical in
/-- §5.1 The rational biquadratic symbol `(c/a)₄`, read additively. -/
noncomputable def quarticSymbol (c a : ℤ) : ZMod 2 :=
  (∑ p ∈ a.natAbs.primeFactors with p ≠ 2,
      if (c : ZMod p) ^ ((p - 1) / 4) = 1 then 0 else 1) +
    if 2 ∣ a ∧ c % 16 ≠ 1 then 1 else 0

/-- §5.1 `[a, a, c] = (c/a)₄`. -/
theorem redeiValue_self {a c : ℤ} (h : IsRedeiAdmissible a a c) (F : Type) [Field F]
    [NumberField F] (hF : IsMinRamified a a F) :
    redeiValue F c = quarticSymbol c a := by
  sorry

/-- §5.2 The negative Pell criterion (Theorem 10.1 of [St]). -/
theorem isTotallyReal_iff {D d₁ : ℤ} (hD : Int.IsFundamentalDiscr D) (hpos : 0 < D)
    (h3 : ∀ p : ℕ, p.Prime → (p : ℤ) ∣ D → p % 4 ≠ 3) (h : IsSecondKind D d₁)
    {x y z : ℚ} (F : Type) [Field F] [NumberField F]
    (hF : IsConicFieldOf (Rat.squarefreePart (d₁ : ℚ)) (Rat.squarefreePart ((D / d₁ : ℤ) : ℚ))
      x y z F)
    (hur : ∀ p : ℕ, p.Prime → IsUnramifiedOverQuadAt (Rat.squarefreePart (D : ℚ)) F p) :
    IsTotallyReal F ↔
      quarticSymbol (Rat.squarefreePart (d₁ : ℚ)) (Rat.squarefreePart ((D / d₁ : ℤ) : ℚ)) +
        quarticSymbol (Rat.squarefreePart ((D / d₁ : ℤ) : ℚ)) (Rat.squarefreePart (d₁ : ℚ)) =
          0 := by
  sorry

end TauCetiRoadmap.RedeiReciprocityAndEightRanks
