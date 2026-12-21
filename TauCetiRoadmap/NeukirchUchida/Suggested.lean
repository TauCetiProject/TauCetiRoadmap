module

public import Mathlib.Algebra.MonoidAlgebra.Defs
public import Mathlib.FieldTheory.Galois.Infinite
public import Mathlib.FieldTheory.IsSepClosed
public import Mathlib.FieldTheory.PolynomialGaloisGroup
public import Mathlib.NumberTheory.NumberField.DedekindZeta
public import Mathlib.Topology.Algebra.ContinuousMonoidHom

/-!
# The Neukirch–Uchida theorem: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for headline milestones; discharging them finishes neither a
layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti: the corresponding field `F^σ` (0.1), the
normal-field theorem (0.3), the membership criterion for twisted augmentation ideals (1.1), the
coefficient count (1.2), Uchida's lemma in relative form (2.2), the theorem for solvably closed
Galois extensions (3.1–3.2), its absolute and ambient forms (3.3) and `Aut(G(Ω/ℚ)) ≅ G(Ω/ℚ)` (3.4).

Solvably closed fields are `IsSolvablyClosed`, restated below with the body of
DecompositionGroupsOfNumberFields §0.1 so that this file imports no other roadmap's module; once
that definition is in Tau Ceti, this copy is replaced by an import. Arithmetic equivalence is the
equation `NumberField.dedekindZeta F = NumberField.dedekindZeta F'`; no new predicate is
introduced for it.

Not stated here:

* the consequences of arithmetic equivalence (0.2), which are FiniteGroupInvariants §7.4 applied
  verbatim;
* the auxiliary `𝔽_p[H]^{n+1} ⋊ H`-extension (1.3), an instance of
  InverseGaloisAndArithmeticFundamentalGroups §IG.4.3, which has no declaration at the pin;
* the finite level of Uchida's lemma (2.1), an input to 2.2 rather than a headline result;
* the outer form (3.3), which is the absolute form read modulo inner automorphisms.

Suggested home: `TauCeti/NumberTheory/NumberField/Anabelian/`.
-/

@[expose] public section

namespace TauCetiRoadmap.NeukirchUchida

/-- A field is **solvably closed** when every separable polynomial whose Galois group is solvable
splits. This is `TauCetiRoadmap.DecompositionGroupsOfNumberFields.IsSolvablyClosed`
(DecompositionGroupsOfNumberFields §0.1), restated with the same body. -/
def IsSolvablyClosed (F : Type*) [Field F] : Prop :=
  ∀ p : Polynomial F, p.Separable → Group.IsSolvable p.Gal → p.Splits

/-! ## 0.1 Corresponding subextensions -/

/-- The intermediate field `F^σ` of `Ω_L/L` corresponding to an intermediate field `F` of `Ω_K/K`
under `σ : G(Ω_K/K) ≃ₜ* G(Ω_L/L)`: the fixed field of `σ(G(Ω_K/F))`. -/
noncomputable def correspond {K Ω_K L Ω_L : Type*} [Field K] [Field Ω_K] [Algebra K Ω_K] [Field L]
    [Field Ω_L] [Algebra L Ω_L] (σ : (Ω_K ≃ₐ[K] Ω_K) ≃ₜ* (Ω_L ≃ₐ[L] Ω_L))
    (F : IntermediateField K Ω_K) : IntermediateField L Ω_L :=
  IntermediateField.fixedField (F.fixingSubgroup.map σ.toMulEquiv.toMonoidHom)

/-! ## 0.3 Normal fields -/

/-- **Neukirch's normal-field theorem** [Neukirch 1969, Theorem 2 and Satz 14, for `Ω = ℚ̄`;
Neukirch 1977, Lemma 4 and the closing Bemerkung, for solvably closed `Ω`]: for `Ω` solvably
closed and Galois over `ℚ`, every open normal subgroup of `G(Ω/ℚ)` is characteristic. -/
theorem map_eq_of_isOpen_of_normal {Ω : Type*} [Field Ω] [CharZero Ω] [IsGalois ℚ Ω]
    (hΩ : IsSolvablyClosed Ω) (σ : (Ω ≃ₐ[ℚ] Ω) ≃ₜ* (Ω ≃ₐ[ℚ] Ω)) (N : Subgroup (Ω ≃ₐ[ℚ] Ω))
    [N.Normal] (hN : IsOpen (N : Set (Ω ≃ₐ[ℚ] Ω))) :
    N.map σ.toMulEquiv.toMonoidHom = N :=
  sorry

/-! ## Layer 1: group-ring algebra -/

section GroupRing

variable {H : Type*} [Group H] [Fintype H] {p : ℕ} [Fact p.Prime]

/-- The twisted augmentation ideal `I(S, χ) = Σ_{s ∈ S} (s − χ(s)) · 𝔽_p[H]`. -/
noncomputable def twistedAugmentation (S : Subgroup H) (χ : S →* (ZMod p)ˣ) :
    Submodule (ZMod p) (MonoidAlgebra (ZMod p) H) :=
  Submodule.span (ZMod p) {x | ∃ (s : S) (y : MonoidAlgebra (ZMod p) H),
    x = (MonoidAlgebra.of (ZMod p) H s - ((χ s : ZMod p) • 1)) * y}

/-- **Membership criterion** (1.1): `x ∈ I(S, χ)` if and only if `e_χ · x = 0`, where
`e_χ = Σ_{s ∈ S} χ(s)⁻¹ s`. -/
theorem mem_twistedAugmentation_iff (S : Subgroup H) [Fintype S] (χ : S →* (ZMod p)ˣ)
    (x : MonoidAlgebra (ZMod p) H) :
    x ∈ twistedAugmentation S χ ↔
      (∑ s : S, (((χ s)⁻¹ : (ZMod p)ˣ) : ZMod p) • MonoidAlgebra.of (ZMod p) H s) * x = 0 :=
  sorry

/-- **The coefficient count** (1.2), augmentation part: if `h · Σ_{t ∈ T₁} (t − 1) ∈ I(T₂, 1)`
and `#H < p`, then `h T₁ h⁻¹ ≤ T₂`. -/
theorem map_conj_le_of_mul_mem (hp : Fintype.card H < p) {T₁ T₂ : Subgroup H} [Fintype T₁]
    (h : H)
    (hmem : MonoidAlgebra.of (ZMod p) H h * ∑ t : T₁, (MonoidAlgebra.of (ZMod p) H t - 1) ∈
      twistedAugmentation T₂ 1) :
    T₁.map (MulAut.conj h).toMonoidHom ≤ T₂ :=
  sorry

/-- **The coefficient count** (1.2), twisted part: if `h · (s − χ₁(s)) ∈ I(S₂, χ₂)`, then
`h s = s' h` for some `s' ∈ S₂` with `χ₂(s') = χ₁(s)`. -/
theorem exists_mul_eq_of_mul_mem {S₁ S₂ : Subgroup H} (χ₁ : S₁ →* (ZMod p)ˣ)
    (χ₂ : S₂ →* (ZMod p)ˣ) (h : H) (s : S₁)
    (hmem : MonoidAlgebra.of (ZMod p) H h *
        (MonoidAlgebra.of (ZMod p) H s - ((χ₁ s : ZMod p) • 1)) ∈ twistedAugmentation S₂ χ₂) :
    ∃ s' : S₂, h * s = s' * h ∧ χ₂ s' = χ₁ s :=
  sorry

end GroupRing

/-! ## 2.2 Uchida's lemma in relative form -/

/-- **Uchida's lemma, relative form** [Corato–Saïdi, Thm 4.10]. Let `σ : G(Ω_K/K) ≃ₜ* G(Ω_L/L)`
carry `G(Ω_K/Ω'_K)` onto `G(Ω_L/Ω'_L)`. Suppose (A) every finite abelian extension of a finite
subextension of `Ω'_L/L` embeds in `Ω_L`, and (E) corresponding finite subextensions of `Ω_K/K`
and `Ω_L/L` are arithmetically equivalent. Then the isomorphism `σ'` induced on `G(Ω'_K/K)` comes
from a field isomorphism `τ : Ω'_L ≃ Ω'_K` carrying `L` onto `K`. -/
theorem exists_ringEquiv_of_dedekindZeta_eq {K Ω_K L Ω_L : Type*} [Field K] [NumberField K]
    [Field Ω_K] [CharZero Ω_K] [Algebra K Ω_K] [IsGalois K Ω_K] [Field L] [NumberField L]
    [Field Ω_L] [CharZero Ω_L] [Algebra L Ω_L] [IsGalois L Ω_L]
    (Ω'_K : IntermediateField K Ω_K) [IsGalois K Ω'_K]
    (Ω'_L : IntermediateField L Ω_L) [IsGalois L Ω'_L]
    (σ : (Ω_K ≃ₐ[K] Ω_K) ≃ₜ* (Ω_L ≃ₐ[L] Ω_L))
    (hσ : Ω'_K.fixingSubgroup.map σ.toMulEquiv.toMonoidHom = Ω'_L.fixingSubgroup)
    (hA : ∀ F : IntermediateField L Ω_L, F ≤ Ω'_L → FiniteDimensional L F →
      ∀ (E : Type) [Field E] [Algebra F E] [FiniteDimensional F E] [IsGalois F E],
        (∀ a b : E ≃ₐ[F] E, a * b = b * a) → Nonempty (E →ₐ[F] Ω_L))
    (hE : ∀ (F : IntermediateField K Ω_K) [NumberField F] [NumberField (correspond σ F)],
      NumberField.dedekindZeta F = NumberField.dedekindZeta (correspond σ F)) :
    ∃ τ : Ω'_L ≃+* Ω'_K,
      (algebraMap L Ω'_L).range.map τ.toRingHom = (algebraMap K Ω'_K).range ∧
      ∀ g : Ω_K ≃ₐ[K] Ω_K, ((σ g).restrictNormal Ω'_L).toRingEquiv =
        τ.trans ((g.restrictNormal Ω'_K).toRingEquiv.trans τ.symm) :=
  sorry

/-! ## Layer 3: the theorems -/

/-- **The Neukirch–Uchida theorem** (3.1–3.2) [NSW 12.2.1]: for solvably closed Galois
extensions `Ω_i/k_i` of number fields, every isomorphism `σ : G(Ω₁/k₁) ≃ₜ* G(Ω₂/k₂)` is induced by
a unique field isomorphism `τ : Ω₂ ≃ Ω₁` carrying `k₂` onto `k₁`. -/
theorem existsUnique_ringEquiv {k₁ Ω₁ k₂ Ω₂ : Type*} [Field k₁] [NumberField k₁] [Field Ω₁]
    [CharZero Ω₁] [Algebra k₁ Ω₁] [IsGalois k₁ Ω₁] [Field k₂] [NumberField k₂] [Field Ω₂]
    [CharZero Ω₂] [Algebra k₂ Ω₂] [IsGalois k₂ Ω₂] (hΩ₁ : IsSolvablyClosed Ω₁)
    (hΩ₂ : IsSolvablyClosed Ω₂) (σ : (Ω₁ ≃ₐ[k₁] Ω₁) ≃ₜ* (Ω₂ ≃ₐ[k₂] Ω₂)) :
    ∃! τ : Ω₂ ≃+* Ω₁, (algebraMap k₂ Ω₂).range.map τ.toRingHom = (algebraMap k₁ Ω₁).range ∧
      ∀ g : Ω₁ ≃ₐ[k₁] Ω₁, (σ g).toRingEquiv = τ.trans (g.toRingEquiv.trans τ.symm) :=
  sorry

/-- **The absolute form** (3.3), the lean-eval problem `neukirch_uchida`: for separable closures
`K₁'`, `K₂'` of number fields, every topological isomorphism `Gal(K₁'/K₁) ≃* Gal(K₂'/K₂)` is
induced by a unique ring isomorphism `K₂' ≃+* K₁'` carrying `K₂` onto `K₁`. -/
theorem existsUnique_ringEquiv_of_isSepClosure {K₁ K₂ K₁' K₂' : Type*} [Field K₁] [Field K₂]
    [Field K₁'] [Field K₂'] [NumberField K₁] [NumberField K₂] [Algebra K₁ K₁'] [Algebra K₂ K₂']
    [IsSepClosure K₁ K₁'] [IsSepClosure K₂ K₂'] (ϕ : Gal(K₁'/K₁) ≃* Gal(K₂'/K₂))
    (he : IsHomeomorph ϕ) :
    ∃! σ : K₂' ≃+* K₁', (algebraMap K₂ K₂').range.map σ.toRingHom = (algebraMap K₁ K₁').range ∧
      ∀ g : Gal(K₁'/K₁), ϕ g = σ.trans (g.toRingEquiv.trans σ.symm) :=
  sorry

/-- **The ambient form** (3.3) [Uchida 1976, Theorem]: for `Ω` solvably closed and Galois over
`ℚ`, every topological isomorphism of open subgroups of `G(Ω/ℚ)` is conjugation by a unique
element of `G(Ω/ℚ)`. -/
theorem existsUnique_conj_of_isOpen {Ω : Type*} [Field Ω] [CharZero Ω] [IsGalois ℚ Ω]
    (hΩ : IsSolvablyClosed Ω) (G₁ G₂ : Subgroup (Ω ≃ₐ[ℚ] Ω))
    (h₁ : IsOpen (G₁ : Set (Ω ≃ₐ[ℚ] Ω))) (h₂ : IsOpen (G₂ : Set (Ω ≃ₐ[ℚ] Ω)))
    (σ : G₁ ≃ₜ* G₂) :
    ∃! g : Ω ≃ₐ[ℚ] Ω, ∀ x : G₁, ((σ x : G₂) : Ω ≃ₐ[ℚ] Ω) = g * x * g⁻¹ :=
  sorry

/-- **Every automorphism of `G(Ω/ℚ)` is inner** (3.4) [NSW 12.2.3; Uchida 1976, Cor. 1]: for `Ω`
solvably closed and Galois over `ℚ`, every topological automorphism of `G(Ω/ℚ)` is conjugation by
a unique element. -/
theorem existsUnique_conj {Ω : Type*} [Field Ω] [CharZero Ω] [IsGalois ℚ Ω]
    (hΩ : IsSolvablyClosed Ω) (φ : (Ω ≃ₐ[ℚ] Ω) ≃ₜ* (Ω ≃ₐ[ℚ] Ω)) :
    ∃! g : Ω ≃ₐ[ℚ] Ω, ∀ x, φ x = g * x * g⁻¹ :=
  sorry

end TauCetiRoadmap.NeukirchUchida
