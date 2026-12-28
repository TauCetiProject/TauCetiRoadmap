module

public import Mathlib
public import TauCeti.NumberTheory.ModularForms.QExpansion.Laurent
public import TauCeti.Analysis.Complex.ModularForms.LevelOne.JInputs

/-!
# Actual finite principal parts for every integral weight

README.md is the roadmap: it specifies the source qualifications, suppliers,
implementation layers and analytic proof obligations. All five named headline
theorems are stated below; none is omitted because it cannot yet be stated.
The specialized realization, Levelt and pullback targets of README §§1.2a–1.2d
remain analytic implementation obligations rather than separate headlines here.
README Layer 4 gives auxiliary bounded-space parameterization and finite equality,
with independent congruence and normal finite-index kernel specializations.
These auxiliary targets are specified in the README, not as Lean statements here.
The production namespace and module names in the README are proposed locations;
this acceptance file uses the `TauCetiRoadmap` namespace.

The local function predicate is the holomorphy/covariance/growth dictionary of
ModularFormsPartII §7.3, without its central-one or semisimple-T clauses. Central
compatibility is an explicit headline hypothesis. No roadmap Lean module is imported.
Definitions have explicit bodies. Closure, Laurent linearity, index/existence and
perfect pairing are theorem obligations. Exact carrier and coefficient identities
fix the quantified linear maps to the actual functions and coefficients.
-/

noncomputable section

public section
open UpperHalfPlane Matrix
open scoped BigOperators MatrixGroups Manifold ModularForm

namespace TauCetiRoadmap.PrincipalPartsOfVectorValuedModularForms

/-! ## Layer 1: actual carriers and finite principal parts -/

/-- Full-group finite-dimensional complex representation in fixed coordinates. -/
abbrev Rep (d : ℕ) := SL(2, ℤ) →* GL (Fin d) ℂ
/-- Actual functions on the upper half-plane, with d complex coordinates. -/
abbrev Values (d : ℕ) := ℍ → Fin d → ℂ
/-- Actual integral-weight weak form dictionary; no imposed central-one clause. -/
def NativeWeak {d : ℕ} (k : ℤ) (ρ : Rep d) (F : Values d) : Prop :=
  (∀ j, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) fun τ => F τ j) ∧
  (∀ (γ : SL(2, ℤ)) (τ : ℍ), F (γ • τ) =
    ((((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℂ) * (τ : ℂ) +
      ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℂ)) ^ k) •
      ((ρ γ : Matrix (Fin d) (Fin d) ℂ) *ᵥ F τ)) ∧
  ∀ j, ∀ a b C : ℝ, 0 < C → ∃ A B : ℝ, ∀ τ : ℍ,
    a ≤ τ.re → τ.re ≤ b → C ≤ τ.im → ‖F τ j‖ ≤ A * Real.exp (B * τ.im)

/-- Exact scalar central action for the whole specified representation. -/
def CentralCompatible {d : ℕ} (k : ℤ) (ρ : Rep d) : Prop :=
  ((ρ (-1) : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
    ((-1 : ℂ) ^ k) • (1 : Matrix (Fin d) (Fin d) ℂ)

/-- Exactness fixes the carrier to the actual predicate; mere containment or span is insufficient. -/
def ExactWeakCarrier {d : ℕ} (k : ℤ) (ρ : Rep d)
    (W : Submodule ℂ (Values d)) : Prop := ∀ F, F ∈ W ↔ NativeWeak k ρ F

/-- Closure is a theorem target, not an admitted field of a definition. -/
theorem weakSpace_exists {d : ℕ} (k : ℤ) (ρ : Rep d) :
    ∃ W : Submodule ℂ (Values d), ExactWeakCarrier k ρ W := by sorry

/-- A chosen diagonal eigenbasis and logarithms, without a canonical choice claim. -/
structure Exponent {d : ℕ} (ρ : Rep d) where
  value : Fin d → ℂ
  t_eq : ((ρ ModularGroup.T : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
    Matrix.diagonal (fun j => Complex.exp (2 * Real.pi * Complex.I * value j))

/-- Polynomials in q^-1, including degree zero: finite support, not an infinite product. -/
abbrev PrincipalParts (d : ℕ) := Fin d → (ℕ →₀ ℂ)

/-- Actual demodulated function at width one. -/
def gaugeFunction {d : ℕ} {ρ : Rep d} (e : Exponent ρ)
    (F : Values d) (j : Fin d) : ℍ → ℂ :=
  fun τ => Complex.exp (-2 * Real.pi * Complex.I * e.value j * (τ : ℂ)) * F τ j

/-- Native Laurent coefficient of the actual demodulated function. -/
def gaugeCoeff {d : ℕ} {ρ : Rep d} (e : Exponent ρ)
    (F : Values d) (j : Fin d) (n : ℤ) : ℂ :=
  (TauCeti.UpperHalfPlane.laurentQExpansion 1 (gaugeFunction e F j)).coeff n

/-- Formal Laurent support is bounded below for every function. Identifying it with the actual
function's analytic expansion is a separate theorem and is not used for this finite-support fact. -/
theorem principalSupport_finite {d : ℕ} {ρ : Rep d} (e : Exponent ρ)
    (F : Values d) (j : Fin d) :
    (Function.support (fun m : ℕ => gaugeCoeff e F j (-(m : ℤ)))).Finite := by
  obtain ⟨N, hN⟩ := TauCeti.UpperHalfPlane.exists_neg_le_meromorphicOrderAt_cuspFunction
    1 (gaugeFunction e F j)
  refine (Set.finite_Iic N).subset ?_
  intro m hm
  change m ≤ N
  by_contra hmn
  change gaugeCoeff e F j (-(m : ℤ)) ≠ 0 at hm
  apply hm
  unfold gaugeCoeff
  exact TauCeti.UpperHalfPlane.laurentQExpansion_coeff_eq_zero_of_lt_neg
    (h := 1) (f := gaugeFunction e F j) (k := N) (n := -(m : ℤ)) hN (by omega)

/-- Actual finite principal-part function; its definition uses no admitted support input. -/
def principalPart {d : ℕ} {ρ : Rep d} (e : Exponent ρ) (F : Values d) : PrincipalParts d :=
  fun j => Finsupp.ofSupportFinite (fun m => gaugeCoeff e F j (-(m : ℤ)))
    (principalSupport_finite e F j)

/-- Pointwise exactness fixes a linearization to actual coefficient extraction. -/
def ExactPrincipalMap {d : ℕ} {ρ : Rep d} (e : Exponent ρ)
    (W : Submodule ℂ (Values d)) (P : W →ₗ[ℂ] PrincipalParts d) : Prop :=
  ∀ F, P F = principalPart e F.val

/-- Native Laurent additivity on actual cusp-meromorphic forms is an implementation theorem,
not a sorry-filled definition of a linear map. -/
theorem principalPart_linearization {d : ℕ} (k : ℤ) (ρ : Rep d) (e : Exponent ρ)
    (W : Submodule ℂ (Values d)) (hW : ExactWeakCarrier k ρ W) :
    ∃ P : W →ₗ[ℂ] PrincipalParts d, ExactPrincipalMap e W P := by sorry

/-- Gauged-holomorphic actual forms, with constants permitted. For exponent η this is M^η. -/
def HolomorphicWeak {d : ℕ} (k : ℤ) (ρ : Rep d) (e : Exponent ρ) (Y : Values d) : Prop :=
  NativeWeak k ρ Y ∧ ∀ j n, n < 0 → gaugeCoeff e Y j n = 0

/-- Exact dual carrier; no span enlargement or abstract replacement of the actual forms. -/
def ExactHolomorphicCarrier {d : ℕ} (k : ℤ) (ρ : Rep d) (e : Exponent ρ)
    (H : Submodule ℂ (Values d)) : Prop := ∀ Y, Y ∈ H ↔ HolomorphicWeak k ρ e Y

/-- Holomorphic-space closure is a theorem target. -/
theorem holomorphicSpace_exists {d : ℕ} (k : ℤ) (ρ : Rep d) (e : Exponent ρ) :
    ∃ H : Submodule ℂ (Values d), ExactHolomorphicCarrier k ρ e H := by sorry

/-! ## Layer 2: index, chosen exponents and polynomial reconstruction -/

/-- Positive elliptic eigenvalue labels at i. -/
def alphaOne {d : ℕ} (k : ℤ) (ρ : Rep d) : ℕ :=
  Module.finrank ℂ (LinearMap.ker
    (Complex.exp (Real.pi * Complex.I * (k : ℂ) / 2) • Matrix.toLin'
      ((ρ ModularGroup.S : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) + LinearMap.id))

/-- Positive cubic eigenvalue labels for U=S*T^-1, scaled by exp(2πik/3). -/
def beta {d : ℕ} (k : ℤ) (ρ : Rep d) (j : ℕ) : ℕ :=
  Module.finrank ℂ (LinearMap.ker
    (Complex.exp (2 * Real.pi * Complex.I * (k : ℂ) / 3) • Matrix.toLin'
      ((ρ (ModularGroup.S * ModularGroup.T⁻¹) : GL (Fin d) ℂ) :
        Matrix (Fin d) (Fin d) ℂ) -
      Complex.exp (2 * Real.pi * Complex.I * (j : ℂ) / 3) • LinearMap.id))

/-- Inclusive-principal-part index constant, with no additional +d. -/
def ellipticIndexConstant {d : ℕ} (k : ℤ) (ρ : Rep d) : ℂ :=
  (k : ℂ) * d / 12 - (alphaOne k ρ : ℂ) / 2 -
    ((beta k ρ 1 : ℂ) + 2 * (beta k ρ 2 : ℂ)) / 3

/-- First headline: actual linearization exists and its finite kernel/cokernel have the stated
index. All integral weights are included with their actual central sign. -/
theorem principalPart_finite_index {d : ℕ} (k : ℤ) (ρ : Rep d)
    (hc : CentralCompatible k ρ) (hd : 0 < d) (e : Exponent ρ)
    (W : Submodule ℂ (Values d)) (hW : ExactWeakCarrier k ρ W) :
    ∃ P : W →ₗ[ℂ] PrincipalParts d, ExactPrincipalMap e W P ∧
      FiniteDimensional ℂ (LinearMap.ker P) ∧
      FiniteDimensional ℂ ((PrincipalParts d) ⧸ P.range) ∧
      ((Module.finrank ℂ (LinearMap.ker P) : ℂ) -
        (Module.finrank ℂ ((PrincipalParts d) ⧸ P.range) : ℂ)) =
        -(∑ j, e.value j) + ellipticIndexConstant k ρ := by sorry

/-- Second headline: a chosen bijective exponent, not trace-only sufficiency for a prescribed
exponent. e₀ supplies the fixed diagonal eigenbasis. -/
theorem exists_bijective_exponent {d : ℕ} (k : ℤ) (ρ : Rep d)
    (hc : CentralCompatible k ρ) (hd : 0 < d) (e₀ : Exponent ρ)
    (W : Submodule ℂ (Values d)) (hW : ExactWeakCarrier k ρ W) :
    ∃ e : Exponent ρ, ∃ P : W →ₗ[ℂ] PrincipalParts d,
      ExactPrincipalMap e W P ∧ Function.Bijective P := by sorry

/-- Third headline: free rank-d polynomial coordinates in the actual function space, with
closure and uniqueness. The native scalar j has constant term 744. This is the existence
form; README §2.2 also requires identification with the specified principal-part preimages. -/
theorem polynomial_fundamental_basis {d : ℕ} (k : ℤ) (ρ : Rep d)
    (hc : CentralCompatible k ρ) (hd : 0 < d) (e₀ : Exponent ρ) :
    ∃ X : Fin d → Values d, (∀ j, NativeWeak k ρ (X j)) ∧
      (∀ p : Fin d → Polynomial ℂ,
        NativeWeak k ρ (fun τ => ∑ j, (p j).eval (TauCeti.ModularForm.j τ) • X j τ)) ∧
      ∀ F : Values d, NativeWeak k ρ F → ∃! p : Fin d → Polynomial ℂ,
        ∀ τ, F τ = ∑ j, (p j).eval (TauCeti.ModularForm.j τ) • X j τ := by sorry

/-! ## Layer 3: constant-term obstruction and cokernel duality -/

/-- Finite bilinear constant-term pairing; degree-zero principal coefficients participate. -/
def obstructionPairing {d : ℕ} {ρD : Rep d} (eD : Exponent ρD)
    (p : PrincipalParts d) (Y : Values d) : ℂ :=
  ∑ j, (p j).sum (fun m c => c * gaugeCoeff eD Y j (m : ℤ))

/-- Fourth headline: exact actual image and the holomorphic M^(-λ) obstruction. It is not
ker P_(-λ), which equals M^(I-λ). Contravariant duality is bilinear, not Hermitian. -/
theorem principalPart_image_iff_dual_obstruction {d : ℕ} (k : ℤ) (ρ : Rep d)
    (hc : CentralCompatible k ρ) (hd : 0 < d) (e : Exponent ρ)
    (W : Submodule ℂ (Values d)) (hW : ExactWeakCarrier k ρ W) (ρD : Rep d)
    (hcontra : ∀ γ, ((ρD γ : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
      (((ρ γ)⁻¹ : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ).transpose)
    (eD : Exponent ρD) (hvalue : ∀ j, eD.value j = -e.value j) :
    ∃ P : W →ₗ[ℂ] PrincipalParts d, ExactPrincipalMap e W P ∧
      ∀ p : PrincipalParts d, (∃ F : W, P F = p) ↔
        ∀ Y : Values d, HolomorphicWeak (2 - k) ρD eD Y →
          obstructionPairing eD p Y = 0 := by sorry

/-- Fifth headline: actual cokernel paired perfectly with the algebraic dual of the exact
holomorphic dual carrier. Exactness rules out replacing it by an enlarged span. -/
theorem principalPart_cokernel_duality {d : ℕ} (k : ℤ) (ρ : Rep d)
    (hc : CentralCompatible k ρ) (hd : 0 < d) (e : Exponent ρ)
    (W : Submodule ℂ (Values d)) (hW : ExactWeakCarrier k ρ W) (ρD : Rep d)
    (hcontra : ∀ γ, ((ρD γ : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
      (((ρ γ)⁻¹ : GL (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ).transpose)
    (eD : Exponent ρD) (hvalue : ∀ j, eD.value j = -e.value j)
    (H : Submodule ℂ (Values d)) (hH : ExactHolomorphicCarrier (2 - k) ρD eD H) :
    ∃ P : W →ₗ[ℂ] PrincipalParts d, ExactPrincipalMap e W P ∧
      FiniteDimensional ℂ H ∧
      ∃ E : ((PrincipalParts d) ⧸ P.range) ≃ₗ[ℂ] Module.Dual ℂ H,
        ∀ p Y, E (Submodule.Quotient.mk p) Y = obstructionPairing eD p Y.val := by sorry

end TauCetiRoadmap.PrincipalPartsOfVectorValuedModularForms
