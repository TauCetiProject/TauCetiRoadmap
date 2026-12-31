module

public import Mathlib
public import TauCeti.Topology.Algebra.Group.LowerCentralSeries
public import TauCeti.Topology.Algebra.Group.Profinite.MaximalProP

/-!
# Two-step nilpotent Galois groups of imaginary quadratic fields: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification.

Stated here, against the pinned Mathlib and Tau Ceti: the class-two quotients `G^2` and `G^2(ℓ)`
(0.1), the product decomposition (0.2), the cup-product comparison (0.3), admissibility of an
imaginary quadratic field at `ℓ` and of the five fields (3.2), and the theorems of Layer 3: KP
Thm. 1.2 (with its odd and dyadic halves, 1.7 and 2.9), Cor. 1.3, Thm. 1.1, Thm. 8.1 with its
consequence for `ker χ₋₁` over every number field, Thm. 1.4, and Cor. 1.5.

Not stated here: the vertices, characters, labels, auxiliary fields `K(S₀, m)` and groups
`H(S₀, m)` of Layers 1 and 2, and the statements that `G_K^2(ℓ)` is a weakly Rado group. They are
specified in `README.md`; their Lean forms are instances of DecoratedRadoGroups' `DecoratedGraph`
and `TwoNilpotentGroupOn`, which are roadmap signatures and not yet Tau Ceti declarations, and the
Kummer and Frobenius coordinates need the arithmetic of ClassFieldTheory. Also not stated: 0.4,
which uses DecoratedRadoGroups' `IsFreeOnAbelianization`. The cyclotomic half of Thm. 1.4,
`map_ker_cyc`, is stated through Mathlib's `cyclotomicCharacter`; its proof applies
DecoratedRadoGroups' `map_ker_χOne` to the groups of 1.3 and 2.6.

Suggested home: `TauCeti/NumberTheory/NumberField/ClassTwoGaloisGroup/`, with Layer 0 in
`TauCeti/Topology/Algebra/Group/Profinite/ClassTwo/`.
-/

@[expose] public section

open NumberField

namespace TauCetiRoadmap.TwoStepNilpotentGaloisGroups

/-! ## Layer 0: class-two quotients -/

section Layer0

variable (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The **class-two quotient** `G^2 = G / γ̄₃` (0.1): the quotient by the third term of KP's
closed lower central series, which is Tau Ceti's 0-based `pLowerCentralSeries 0 G 2`. -/
abbrev classTwoQuotient : Type _ := G ⧸ TauCeti.pLowerCentralSeries 0 G 2

variable (ℓ : ℕ)

/-- The **maximal pro-`ℓ` class-two quotient** `G^2(ℓ)` (0.1). -/
abbrev classTwoProP : Type _ := TauCeti.maximalProPQuotient ℓ (classTwoQuotient G)

/-- The projection `G → G^2(ℓ)`, as a function. -/
def toClassTwoProP (g : G) : classTwoProP G ℓ :=
  TauCeti.maximalProPQuotient.mk ℓ (classTwoQuotient G) (QuotientGroup.mk g)

/-- **0.1.** For profinite `G`, `G^2(ℓ)` is also `G(ℓ) / γ̄₃(G(ℓ))`. -/
theorem nonempty_classTwoProP_equiv [CompactSpace G] [TotallyDisconnectedSpace G]
    [Fact ℓ.Prime] :
    Nonempty (classTwoProP G ℓ ≃ₜ*
      classTwoQuotient (TauCeti.maximalProPQuotient ℓ G)) :=
  sorry

/-- **0.2.** A profinite group of class at most `2` is the product of its maximal pro-`ℓ`
quotients. -/
theorem nonempty_continuousMulEquiv_pi_maximalProPQuotient [CompactSpace G]
    [TotallyDisconnectedSpace G] (hG : commutator G ≤ Subgroup.center G) :
    Nonempty (G ≃ₜ* ((p : Nat.Primes) → TauCeti.maximalProPQuotient (p : ℕ) G)) :=
  sorry

/-- The value of a character in `Multiplicative`, read additively. -/
local notation "⟪" x "⟫" => Multiplicative.toAdd x

/-- A function `G × G → M` is a **continuous coboundary** (trivial action): it is
`(g, h) ↦ φ g + φ h - φ (g h)` for a continuous `φ`, the convention of Mathlib's
`groupCohomology.d₁₂`. A `2`-cocycle is a continuous coboundary exactly when its class in
continuous `H²(G, M)` vanishes. -/
def IsContCoboundary {H M : Type*} [Group H] [TopologicalSpace H] [AddCommGroup M]
    [TopologicalSpace M] (c : H → H → M) : Prop :=
  ∃ φ : H → M, Continuous φ ∧ ∀ g h, c g h = φ g + φ h - φ (g * h)

/-- **0.3 (3).** The cup product of two characters of `G^2(ℓ)` with values in `ℤ/ℓ^k` vanishes
in `G^2(ℓ)` exactly when its inflation to `G` vanishes. -/
theorem isContCoboundary_cup_comp_iff [CompactSpace G] [TotallyDisconnectedSpace G]
    [Fact ℓ.Prime] (k : ℕ)
    (ψ ψ' : classTwoProP G ℓ →ₜ* Multiplicative (ZMod (ℓ ^ k))) :
    IsContCoboundary (fun g h : G => ⟪ψ (toClassTwoProP G ℓ g)⟫ * ⟪ψ' (toClassTwoProP G ℓ h)⟫) ↔
      IsContCoboundary (fun x y : classTwoProP G ℓ => ⟪ψ x⟫ * ⟪ψ' y⟫) :=
  sorry

end Layer0

/-! ## Admissible imaginary quadratic fields -/

section Admissible

variable (ℓ : ℕ) (K : Type*) [Field K] [NumberField K]

/-- `K` is **admissible at `ℓ`** (Conventions): `ℓ` does not divide the class number, `2` is inert
in `K` if `ℓ = 2`, and `K ⊗_ℚ ℚ₃` has no primitive cube root of unity if `ℓ = 3`. -/
def IsAdmissible : Prop :=
  ¬ ℓ ∣ classNumber K ∧
    (ℓ = 2 → (Ideal.span {(2 : 𝓞 K)}).IsPrime) ∧
    (ℓ = 3 → ¬ ∃ ζ : TensorProduct ℚ K ℚ_[3], IsPrimitiveRoot ζ 3)

/-- **3.2.** The five fields `ℚ(√−p)`, `p ∈ {11, 19, 43, 67, 163}`, are admissible at every
prime. -/
theorem isAdmissible_of_discr [Fact ℓ.Prime] (hK : Module.finrank ℚ K = 2) {p : ℕ}
    (hp : p ∈ ({11, 19, 43, 67, 163} : Finset ℕ)) (hD : discr K = -p) :
    IsAdmissible ℓ K :=
  sorry

end Admissible

/-! ## Layer 3: the theorems -/

section Theorems

/-- **KP Thm. 6.6** (1.7): the odd half of Theorem 1.2, a milestone from which
`nonempty_continuousMulEquiv_classTwoProP` is assembled (3.1). -/
theorem nonempty_continuousMulEquiv_classTwoProP_of_odd (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : ℓ ≠ 2)
    (K₁ K₂ : Type*) [Field K₁] [NumberField K₁] [IsTotallyComplex K₁] [Field K₂]
    [NumberField K₂] [IsTotallyComplex K₂] (h₁ : Module.finrank ℚ K₁ = 2)
    (h₂ : Module.finrank ℚ K₂ = 2) (hK₁ : IsAdmissible ℓ K₁) (hK₂ : IsAdmissible ℓ K₂) :
    Nonempty (classTwoProP (Field.absoluteGaloisGroup K₁) ℓ ≃ₜ*
      classTwoProP (Field.absoluteGaloisGroup K₂) ℓ) :=
  sorry

/-- **KP Thm. 7.10** (2.9): the dyadic half of Theorem 1.2, a milestone from which
`nonempty_continuousMulEquiv_classTwoProP` is assembled (3.1). -/
theorem nonempty_continuousMulEquiv_classTwoProP_two
    (K₁ K₂ : Type*) [Field K₁] [NumberField K₁] [IsTotallyComplex K₁] [Field K₂]
    [NumberField K₂] [IsTotallyComplex K₂] (h₁ : Module.finrank ℚ K₁ = 2)
    (h₂ : Module.finrank ℚ K₂ = 2) (hK₁ : IsAdmissible 2 K₁) (hK₂ : IsAdmissible 2 K₂) :
    Nonempty (classTwoProP (Field.absoluteGaloisGroup K₁) 2 ≃ₜ*
      classTwoProP (Field.absoluteGaloisGroup K₂) 2) :=
  sorry

/-- **KP Thm. 1.2** (3.1): for imaginary quadratic fields admissible at `ℓ`, the maximal pro-`ℓ`
two-step nilpotent quotients of the absolute Galois groups are isomorphic. -/
theorem nonempty_continuousMulEquiv_classTwoProP (ℓ : ℕ) [Fact ℓ.Prime]
    (K₁ K₂ : Type*) [Field K₁] [NumberField K₁] [IsTotallyComplex K₁] [Field K₂]
    [NumberField K₂] [IsTotallyComplex K₂] (h₁ : Module.finrank ℚ K₁ = 2)
    (h₂ : Module.finrank ℚ K₂ = 2) (hK₁ : IsAdmissible ℓ K₁) (hK₂ : IsAdmissible ℓ K₂) :
    Nonempty (classTwoProP (Field.absoluteGaloisGroup K₁) ℓ ≃ₜ*
      classTwoProP (Field.absoluteGaloisGroup K₂) ℓ) :=
  sorry

/-- **KP Cor. 1.3** (3.3): the fields `ℚ(√−p)`, `p ∈ {11, 19, 43, 67, 163}`, have isomorphic
two-step nilpotent Galois groups. -/
theorem nonempty_continuousMulEquiv_classTwoQuotient_heegner
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
    (hK : Module.finrank ℚ K = 2) (hL : Module.finrank ℚ L = 2) {p q : ℕ}
    (hp : p ∈ ({11, 19, 43, 67, 163} : Finset ℕ)) (hq : q ∈ ({11, 19, 43, 67, 163} : Finset ℕ))
    (hDK : discr K = -p) (hDL : discr L = -q) :
    Nonempty (classTwoQuotient (Field.absoluteGaloisGroup K) ≃ₜ*
      classTwoQuotient (Field.absoluteGaloisGroup L)) :=
  sorry

/-- **KP Thm. 1.1** (3.3): two non-isomorphic number fields with isomorphic two-step nilpotent
Galois groups. -/
theorem exists_isEmpty_ringEquiv_nonempty_classTwoQuotient :
    ∃ (K L : Type) (_ : Field K) (_ : Field L) (_ : NumberField K) (_ : NumberField L),
      IsEmpty (K ≃+* L) ∧
        Nonempty (classTwoQuotient (Field.absoluteGaloisGroup K) ≃ₜ*
          classTwoQuotient (Field.absoluteGaloisGroup L)) :=
  sorry

/-- The value of a character in `Multiplicative`, read additively. -/
local notation "⟪" x "⟫" => Multiplicative.toAdd x

variable {K : Type*} [Field K] [NumberField K]

/-- `χ` **lifts to `ℤ/4`**: it is the reduction of a continuous character with values in `ℤ/4`. -/
def LiftsToZModFour (χ : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 2)) : Prop :=
  ∃ ψ : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 4),
    ∀ σ, ⟪χ σ⟫ = ZMod.castHom (show 2 ∣ 4 by norm_num) (ZMod 2) ⟪ψ σ⟫

/-- An element of `G_K` as an automorphism of `AlgebraicClosure K`. -/
abbrev galAct (σ : Field.absoluteGaloisGroup K) : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K := σ

/-- `χ` is the character `χ₋₁` of `K(√−1)/K`: it is trivial exactly on the Galois elements that
fix the square roots of `−1`. -/
def IsChiNegOne (χ : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 2)) : Prop :=
  ∀ σ : Field.absoluteGaloisGroup K,
    χ σ = 1 ↔ ∀ x : AlgebraicClosure K, x ^ 2 = -1 → galAct σ x = x

/-- **3.4**, the property of `χ₋₁`: `χ₋₁ ∪ χ = 0` exactly when `χ` lifts to `ℤ/4`. -/
theorem isContCoboundary_cup_iff_of_isChiNegOne
    {χm : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 2)} (hχm : IsChiNegOne χm)
    (χ : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 2)) :
    IsContCoboundary (fun g h => ⟪χm g⟫ * ⟪χ h⟫) ↔ LiftsToZModFour χ :=
  sorry

/-- **KP Thm. 8.1** (3.4): a character `χ₀` with `χ₀ ∪ χ = 0` exactly for the `χ` that lift to
`ℤ/4` is `χ₋₁`. -/
theorem isChiNegOne_of_cup
    {χ₀ : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 2)}
    (h : ∀ χ : Field.absoluteGaloisGroup K →ₜ* Multiplicative (ZMod 2),
      IsContCoboundary (fun g h => ⟪χ₀ g⟫ * ⟪χ h⟫) ↔ LiftsToZModFour χ) :
    IsChiNegOne χ₀ :=
  sorry

/-- **KP Thm. 8.1, in particular** (3.4), which gives the `χ₋₁` half of KP Thm. 1.4(b) (3.5): for
every number field `K`, every automorphism of `G_K^2(2)` preserves the kernel of `χ₋₁`. -/
theorem map_ker_chiNegOne
    (χ : classTwoProP (Field.absoluteGaloisGroup K) 2 →ₜ* Multiplicative (ZMod 2))
    (hχ : ∀ σ : Field.absoluteGaloisGroup K,
      χ (toClassTwoProP (Field.absoluteGaloisGroup K) 2 σ) = 1 ↔
        ∀ x : AlgebraicClosure K, x ^ 2 = -1 → galAct σ x = x)
    (α : classTwoProP (Field.absoluteGaloisGroup K) 2 ≃ₜ*
      classTwoProP (Field.absoluteGaloisGroup K) 2) :
    (χ.toMonoidHom.ker).map α.toMulEquiv.toMonoidHom = χ.toMonoidHom.ker :=
  sorry

/-- **KP Thm. 1.4**, the cyclotomic half (3.5; 1.7, 2.9): for `K` imaginary quadratic and
admissible at `ℓ`, every automorphism of `G_K^2(ℓ)` preserves `ker π_cyc`. The subgroup `N` is
`ker π_cyc`, described by its preimage in `G_K`: the `σ` whose `ℓ`-adic cyclotomic character has
finite order in `ℤ_ℓ^×`. -/
theorem map_ker_cyc (ℓ : ℕ) [Fact ℓ.Prime] [IsTotallyComplex K] (hK : Module.finrank ℚ K = 2)
    (hKℓ : IsAdmissible ℓ K) (N : Subgroup (classTwoProP (Field.absoluteGaloisGroup K) ℓ))
    (hN : ∀ σ : Field.absoluteGaloisGroup K, toClassTwoProP _ ℓ σ ∈ N ↔
      IsOfFinOrder (cyclotomicCharacter (AlgebraicClosure K) ℓ (galAct σ).toRingEquiv))
    (α : classTwoProP (Field.absoluteGaloisGroup K) ℓ ≃ₜ*
      classTwoProP (Field.absoluteGaloisGroup K) ℓ) :
    N.map α.toMulEquiv.toMonoidHom = N :=
  sorry

/-- **KP Cor. 1.5** (3.6): `G^2` of `ℚ(√−7)` is not isomorphic to `G^2` of any of the five fields
of 3.2. -/
theorem isEmpty_continuousMulEquiv_classTwoQuotient_sqrt_neg_seven
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L]
    (hK : Module.finrank ℚ K = 2) (hL : Module.finrank ℚ L = 2) (hDK : discr K = -7) {p : ℕ}
    (hp : p ∈ ({11, 19, 43, 67, 163} : Finset ℕ)) (hDL : discr L = -p) :
    IsEmpty (classTwoQuotient (Field.absoluteGaloisGroup K) ≃ₜ*
      classTwoQuotient (Field.absoluteGaloisGroup L)) :=
  sorry

end Theorems

end TauCetiRoadmap.TwoStepNilpotentGaloisGroups
