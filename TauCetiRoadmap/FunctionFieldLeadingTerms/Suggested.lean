module

public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.NumberTheory.Padics.RingHoms

/-!
# Function-field leading terms, part I: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

The headline theorems of the roadmap are:

* rationality and independence of `ℓ` on every base (README 4.23): for a separated scheme `X` of
  finite type over a finite field, an abelian scheme `A` over `X` and a prime `ℓ` other than the
  characteristic, the Euler product of `det(1 − T^(deg x)·σ_x | V_ℓ A_x̄)⁻¹` over the closed points
  has rational coefficients independent of `ℓ`, is the series of a fraction over `ℚ`, and is the
  alternating product of the characteristic polynomials of Frobenius on `H^i_c(X ⊗ k̄, V_ℓ A)`;
* the length of a twisted square (README 3.22), stated below as `ellLength_twoTerm`;
* the étale twisted length test (README 5.24): for a smooth affine curve `U` over `𝔽_q`, an abelian
  scheme `A` over `U` and `ℓ ∤ q`, for all large `m`, with `n = m²` and `z = 1 + ℓ^m`, the difference
  of the lengths of the kernels of `1 − z·Frob` on `H¹_c` and `H²_c` of `U ⊗ 𝔽̄_q` with coefficients
  `A[ℓ^n]` is the `ℓ`-adic valuation of the incomplete L-function at `z`, which is `v_ℓ(a) + r·m` for
  its lead `(r, a)`; its last equality, the `ℓ`-adic reading of a lead (README 1.3(b)), is stated
  below as `Fraction.IsLead.valuation_eval_probe`;
* the formal library's route (README 4.15(a), 5.20(b)): the class of cells gives the class of the
  twisted length test on Selmer frames and, with the tame class and the Frobenius-polynomial
  hypothesis, an L-fraction of every abelian scheme over the torus `Spec 𝔽_p[T, T⁻¹]`.

Not statable at the pins, and not stated here:

* README 4.23 needs the action of the geometric Frobenius on the Tate modules of the points of the
  fibres of an abelian scheme at the closed points of `X`, the Euler product over the closed points
  of a scheme, and compactly supported `ℓ`-adic cohomology of `X ⊗ k̄` with its Frobenius; the pins
  have abelian schemes and the Tate module of an abelian group, but none of these.
* README 5.24 reads its value on the incomplete L-function of README 4.23, which is not statable, and
  needs the compactly supported étale cohomology of `U ⊗ 𝔽̄_q` with coefficients `A[ℓ^n]` and its
  geometric Frobenius; the pins have étale sheaf cohomology, its pull-back and extension by zero along
  an open immersion, but not compactly supported cohomology with its Frobenius.
* README 4.15(a) and 5.20(b) need functors with an operator on étale sheaves with their fibre and
  compact models, pockets over the torus and its ends with their compact complexes, frames of Selmer
  conditions, and the geometric Frobenius polynomials of the fibres of a commutative group over a
  finite field; the pins have none of them.
-/

@[expose] public section

namespace TauCetiRoadmap.FunctionFieldLeadingTerms

open Polynomial

/-! ## Layer 1: Fractions and the two classes on the torus -/

/-- A fraction over a commutative ring `R` (README 1.1(a)): a pair of polynomials, the numerator and
the denominator, each with constant term `1`. Product, inverse, maps, cross-equality, series and
ghost components are the README's. -/
structure Fraction (R : Type*) [CommRing R] where
  /-- The numerator. -/
  num : R[X]
  /-- The denominator. -/
  den : R[X]
  /-- The numerator has constant term `1`. -/
  num_coeff_zero : num.coeff 0 = 1
  /-- The denominator has constant term `1`. -/
  den_coeff_zero : den.coeff 0 = 1

namespace Fraction

/-- The value `num(x)/den(x)` of a fraction over a field at `x` (README 1.1(a)), read as `0` where the
denominator vanishes. -/
noncomputable def eval {K : Type*} [Field K] (L : Fraction K) (x : K) : K :=
  L.num.eval x / L.den.eval x

/-- `(r, a)` is a lead of the fraction `L` over a field (README 1.3(a)): `num = (1 − X)^m·P` and
`den = (1 − X)^n·Q` with `P(1) ≠ 0 ≠ Q(1)`, `r = m − n` and `a = P(1)/Q(1)`, so that `L` has order `r`
at `X = 1` and leading coefficient `a` in powers of `1 − X`. -/
def IsLead {K : Type*} [Field K] (L : Fraction K) (r : ℤ) (a : K) : Prop :=
  ∃ (m n : ℕ) (P Q : K[X]), L.num = (1 - X) ^ m * P ∧ L.den = (1 - X) ^ n * Q ∧
    P.eval 1 ≠ 0 ∧ Q.eval 1 ≠ 0 ∧ r = (m : ℤ) - n ∧ a = P.eval 1 / Q.eval 1

/-- The `ℓ`-adic reading of a lead (README 1.3(b)): if `(r, a)` is a lead of a fraction `L` over
`ℚ_ℓ`, then for all large `m` the value of `L` at the integer `1 + ℓ^m` is nonzero and has
`ℓ`-adic valuation `v_ℓ(a) + r·m`. (OAI26lib, LFunctions/Padic.lean, IsLead.padic.) -/
theorem IsLead.valuation_eval_probe {ℓ : ℕ} [Fact ℓ.Prime] {L : Fraction ℚ_[ℓ]} {r : ℤ}
    {a : ℚ_[ℓ]} (h : L.IsLead r a) :
    ∀ᶠ m : ℕ in Filter.atTop, L.eval (1 + (ℓ : ℚ_[ℓ]) ^ m) ≠ 0 ∧
      Padic.valuation (L.eval (1 + (ℓ : ℚ_[ℓ]) ^ m)) = Padic.valuation a + r * m := by
  sorry

end Fraction

/-! ## Layer 3: Lattices and lengths over `ℤ_ℓ` -/

/-- The `ℓ`-adic length `len_ℓ(H)` of a group (README, Conventions): the `ℓ`-adic valuation of its
order when it is finite, and `0` otherwise (`Nat.card` is `0` on an infinite type). -/
noncomputable def ellLength (ℓ : ℕ) (H : Type*) : ℕ := padicValNat ℓ (Nat.card H)

/-- The length identity for two-term complexes over `ℤ_ℓ` (README 3.22). Let `d : ℤ_ℓ^ι → ℤ_ℓ^κ` and
endomorphisms `F₁`, `F₂` satisfy `d·F₁ = F₂·d`. There is `m₀`, depending only on `F₁` and `F₂`, such
that for every such `d` and every `m ≥ m₀`, with `n = m²` and `z = 1 + ℓ^m`: `det(1 − zF₁)` and
`det(1 − zF₂)` are nonzero, and the `ℓ`-adic length of the kernel of `1 − z·F₁` on `ker(d mod ℓ^n)`
minus that of `1 − z·k` on `coker(d mod ℓ^n)`, `k` the endomorphism induced by `F₂`, is
`v_ℓ(det(1 − zF₁)) − v_ℓ(det(1 − zF₂))`. (OAI26lib, IntegralCellularCohomology/Twist.lean and
LeadingCoefficient/DetSquare.lean, the steps of the library's instance of the twisted length test.) -/
theorem ellLength_twoTerm {ℓ : ℕ} [Fact ℓ.Prime] {ι κ : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (F₁ : Matrix ι ι ℤ_[ℓ]) (F₂ : Matrix κ κ ℤ_[ℓ]) :
    ∃ m₀ : ℕ, ∀ d : Matrix κ ι ℤ_[ℓ], d * F₁ = F₂ * d → ∀ m : ℕ, m₀ ≤ m →
      ∀ k : ((κ → ZMod (ℓ ^ (m ^ 2))) ⧸
          LinearMap.range (d.map (PadicInt.toZModPow (m ^ 2))).mulVecLin) →ₗ[ZMod (ℓ ^ (m ^ 2))]
          ((κ → ZMod (ℓ ^ (m ^ 2))) ⧸
          LinearMap.range (d.map (PadicInt.toZModPow (m ^ 2))).mulVecLin),
        k ∘ₗ (LinearMap.range (d.map (PadicInt.toZModPow (m ^ 2))).mulVecLin).mkQ =
          (LinearMap.range (d.map (PadicInt.toZModPow (m ^ 2))).mulVecLin).mkQ ∘ₗ
            (F₂.map (PadicInt.toZModPow (m ^ 2))).mulVecLin →
        (1 - (1 + (ℓ : ℤ_[ℓ]) ^ m) • F₁).det ≠ 0 ∧ (1 - (1 + (ℓ : ℤ_[ℓ]) ^ m) • F₂).det ≠ 0 ∧
        (ellLength ℓ ↥(LinearMap.ker (d.map (PadicInt.toZModPow (m ^ 2))).mulVecLin ⊓
            LinearMap.ker ((1 - (1 + (ℓ : ℤ_[ℓ]) ^ m) • F₁).map
              (PadicInt.toZModPow (m ^ 2))).mulVecLin) : ℤ) -
          ellLength ℓ ↥(LinearMap.ker (LinearMap.id -
            (PadicInt.toZModPow (m ^ 2) (1 + (ℓ : ℤ_[ℓ]) ^ m)) • k)) =
          ((1 - (1 + (ℓ : ℤ_[ℓ]) ^ m) • F₁).det.valuation : ℤ) -
            ((1 - (1 + (ℓ : ℤ_[ℓ]) ^ m) • F₂).det.valuation : ℤ) := by
  sorry

end TauCetiRoadmap.FunctionFieldLeadingTerms
