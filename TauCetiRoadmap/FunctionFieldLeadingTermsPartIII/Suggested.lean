module

public import Mathlib.Algebra.Polynomial.Laurent
public import Mathlib.Data.Int.Interval
public import Mathlib.GroupTheory.Torsion
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Filter.AtTopBot.Defs

/-!
# Function-field leading terms, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states against the pinned Mathlib
the headline theorems of the roadmap that the pinned libraries can carry, each with `sorry`:

* Dwork's trace formula on windows (README 2.6(a)), on Mathlib's `LaurentPolynomial`, with the
  window matrix as its one definition;
* the readouts at every prime (README 3.9(e)), on abelian groups, with the readout of
  README 3.9(b) as its one definition.

Two headline theorems are not statable at the pins, and nothing is stated in their place.

* The determinant theorem at `p` (README 2.8(b)): the pinned Tau Ceti has the weak completion
  of `ℤ[T, T⁻¹]` (`TauCeti.Dagger.weakCompletion`), but neither pinned library has frames with
  their Weil complexes, run complexes and scores (README 1.2), the window comparison relation on
  slots of Witt vectors (CrystalsAndSyntomicWindowsPartVI §3.6(d)), or the Laurent coefficients
  and the Teichmüller evaluation of an element of the weak completion (CrystalsAndSyntomicWindows
  §1.1, clauses (d) and (e)).
* The input over the torus (README 3.10, with its forms README 3.12): neither pinned library has
  families of dual abelian schemes over the torus with Néron models over the projective line,
  the Tate–Shafarevich group as a group of étale cohomology classes, heights, regulators and
  volumes of Néron models, or the twelve classes the statement assumes.
-/

@[expose] public section

namespace TauCetiRoadmap.FunctionFieldLeadingTermsPartIII

open LaurentPolynomial

/-! ## Layer 2: Windows of overconvergent Laurent matrices at the characteristic -/

/-- The window matrix of README 2.6(a): for a ring map `f : S →+* R`, a natural number `q` and a
matrix `V` of Laurent polynomials over `S`, the matrix on `I × {a : ℤ | -M < a < M}` whose entry at
`((i, a), (j, b))` is `f` of the coefficient of `T ^ (a - q * b)` in `V i j`. -/
noncomputable def windowMatrix {S R I : Type*} [CommRing S] [CommRing R] (f : S →+* R)
    (q M : ℕ) (V : Matrix I I (LaurentPolynomial S)) :
    Matrix (I × Finset.Ioo (-(M : ℤ)) M) (I × Finset.Ioo (-(M : ℤ)) M) R :=
  Matrix.of fun x y => f ((V x.1 y.1).coeff ((x.2 : ℤ) - q * (y.2 : ℤ)))

/-- **Dwork's trace formula on windows** (README 2.6(a)). Let `f : S →+* R` be a map of commutative
rings, `q > 1` and `c < M`, `V` a square matrix of Laurent polynomials over `S` whose coefficients
vanish in degrees of absolute value above `c`, `d > 0`, and `t` a finite family of units of `R`
whose `k`-th power sums are `q ^ d - 1` when `q ^ d - 1` divides `k` and `0` otherwise. Then the sum
over the family of the traces of `V(t_s) V(t_s ^ q) ⋯ V(t_s ^ (q ^ (d - 1)))`, where `V(u)` applies
`f` to the coefficients and evaluates at `u`, is `(q ^ d - 1)` times the trace of the `d`-th power
of the window matrix. It is the case of one variable of Dwork's trace formula for Laurent
polynomials, PadicDifferentialEquationsAndRigidCohomology §RD.6.100. -/
theorem dwork_trace_formula_window {S R I ι : Type*} [CommRing S] [CommRing R] [Fintype I]
    [DecidableEq I] [Fintype ι] (f : S →+* R) {q M c d : ℕ} (hq : 1 < q) (hcM : c < M)
    (hd : 0 < d) (V : Matrix I I (LaurentPolynomial S))
    (hV : ∀ i j (k : ℤ), c < k.natAbs → (V i j).coeff k = 0) (t : ι → Rˣ)
    (ht : ∀ k : ℤ, ∑ s, ((t s ^ k : Rˣ) : R) =
      if ((q ^ d : ℕ) : ℤ) - 1 ∣ k then ((q ^ d : ℕ) : R) - 1 else 0) :
    ∑ s, ((List.range d).map fun r => V.map (eval₂ f (t s ^ q ^ r))).prod.trace =
      (((q ^ d : ℕ) : R) - 1) * (windowMatrix f q M V ^ d).trace := by
  sorry

/-! ## Layer 3: Readouts and the input over the torus -/

/-- The readout of README 3.9(b) for an abelian group `S`, a prime `ℓ`, `r, m ∈ ℕ` and integers
`x`, `y`, `reg`, `u`: for every `t` with `12 t < m`, `⌊√m⌋ ≤ t`, `1 < m`, `reg + ⌊√m⌋ r ≤ t`,
`y ≤ t`, and either the `ℓ`-primary part `S[ℓ^∞]` finite of `ℓ`-adic length at most `t` or
`u + x + ⌊√m⌋ r ≤ t`, the group `S[ℓ^∞]` is finite and `u = len_ℓ S[ℓ^∞] - x + reg`, the length
being the `ℓ`-adic valuation of the order. -/
def Readout (S : Type*) [AddCommGroup S] (ℓ r m : ℕ) (x y reg u : ℤ) : Prop :=
  ∀ t : ℕ, 12 * t < m → Nat.sqrt m ≤ t → 1 < m → reg + (Nat.sqrt m * r : ℕ) ≤ t → y ≤ t →
    ((Finite (AddCommGroup.primaryComponent S ℓ) ∧
        padicValNat ℓ (Nat.card (AddCommGroup.primaryComponent S ℓ)) ≤ t) ∨
      u + x + (Nat.sqrt m * r : ℕ) ≤ t) →
    Finite (AddCommGroup.primaryComponent S ℓ) ∧
      u = (padicValNat ℓ (Nat.card (AddCommGroup.primaryComponent S ℓ)) : ℤ) - x + reg

/-- **The readouts at every prime** (README 3.9(e)). Let `X`, `Y` be finitely generated abelian
groups, `S` a torsion abelian group with `S[ℓ₀^∞]` finite for some prime `ℓ₀`, `a`, `d`, `ν`
positive rationals, `r ∈ ℕ` and `R ∈ ℤ`. If for every prime `ℓ` and all large `m` the readout of
`S` holds for `x = len_ℓ (tor X)`, `y = len_ℓ (tor Y)`, `reg = v_ℓ(d)` and
`u = v_ℓ(a) - v_ℓ(ν) + len_ℓ (tor Y) + m (R - r)`, then `R = r`, `S` is finite and
`a = d · #S · ν / (#tor X · #tor Y)`. -/
theorem readouts_at_every_prime {X Y S : Type*} [AddCommGroup X] [AddCommGroup Y]
    [AddCommGroup S] [AddGroup.FG X] [AddGroup.FG Y] (hS : IsAddTorsion S)
    (ℓ₀ : ℕ) (hℓ₀ : ℓ₀.Prime) (hfin : Finite (AddCommGroup.primaryComponent S ℓ₀))
    {a d ν : ℚ} (ha : 0 < a) (hd : 0 < d) (hν : 0 < ν) (r : ℕ) (R : ℤ)
    (h : ∀ ℓ : ℕ, ℓ.Prime → ∀ᶠ m in Filter.atTop,
      Readout S ℓ r m (padicValNat ℓ (Nat.card (AddCommGroup.torsion X)))
        (padicValNat ℓ (Nat.card (AddCommGroup.torsion Y))) (padicValRat ℓ d)
        (padicValRat ℓ a - padicValRat ℓ ν + padicValNat ℓ (Nat.card (AddCommGroup.torsion Y)) +
          m * (R - r))) :
    R = r ∧ Finite S ∧
      a = d * Nat.card S * ν / (Nat.card (AddCommGroup.torsion X) *
        Nat.card (AddCommGroup.torsion Y)) := by
  sorry

end TauCetiRoadmap.FunctionFieldLeadingTermsPartIII

