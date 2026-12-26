import Mathlib
import TauCeti.GroupTheory.GroupExtension.Basic
import TauCeti.GroupTheory.GroupExtension.Of.FactorSet

/-!
# Kottwitz gerbs and global isocrystals: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states, on Mathlib and Tau Ceti carriers, the gerb of a factor set and the automorphisms of a
gerb (§§1.2–1.3), the gerb condition and the representations of a gerb with a commutative band
(§§1.2, 2.1), the even rank of a representation of odd weight of the real gerb with two Checks
(§4.2) and the global weights with the product formula (§5.2). The classification of gerbs by
factor sets is already in Tau Ceti and is not restated.

The other headlines are stated in the README only, since their carriers do not exist in Mathlib or
Tau Ceti at the pins:

* the canonical classes of Tate, localization and the endomorphism algebras of simple objects
  (§§3.1, 5.1, 5.4) need the canonical gerb `E(K/F)`, whose class `α₃(K/F)` is constructed in §3.1,
  and the category `Isoc_F` of §3.3;
* the limit gerb with its canonical class, the comparison of `B(F,G)` with tensor functors
  `Rep(G) → Isoc_F`, the determination of the class by its localizations, the fibre functors and
  the gerb of Weil numbers (§§6.1–6.6) need the limit gerb `E_F` and `Isoc_F`;
* the localization, the duality and the comparison of the global rigid gerb with `E_F` (Layer 7)
  need the global rigid gerb of §7.3;
* the comparison of `Isoc_F` with isoshtukas over a global function field (§§8.2–8.3) needs
  `Isoc_F` and the category of isoshtukas.

Every declaration carries its own hypotheses. No definition here rests on an admitted proof.
-/

namespace TauCetiRoadmap.KottwitzGerbsAndGlobalIsocrystals

open groupCohomology

/-! ### Layer 1: gerbs with a commutative band -/

section Layer1

variable {Γ A : Type*} [Group Γ] [CommGroup A] [MulDistribMulAction Γ A]

/-- The gerb of a factor set (README §1.2): the extension `1 → A → E_α → Γ → 1` of Tau Ceti's
`FactorSet.groupExtension`. For `Γ = Gal(K/F)` and `A = D(K)` this is a Galois gerb for `K/F`
bound by `D` (Kottwitz 2014, §2.2, pp. 7–8). -/
abbrev gerbOfFactorSet (α : TauCeti.FactorSet Γ A) : GroupExtension A α.Extension Γ :=
  α.groupExtension

/-- The automorphisms of a gerb with commutative band over `A` and `Γ` are the `1`-cocycles of
`Γ` in `A`: the cocycle `u` gives the automorphism `e ↦ u(g) e` for `e` over `g` (README §1.3). The
hypothesis `GroupExtension.InducesAction` says that conjugation in `E` induces the given
action. -/
theorem exists_equiv_self_equiv_cocycles {E : Type*} [Group E] (S : GroupExtension A E Γ)
    (hS : S.InducesAction) :
    ∃ Φ : S.Equiv S ≃ {u : Γ → A // IsMulCocycle₁ u}, ∀ (φ : S.Equiv S) (e : E),
      φ.toMulEquiv e = S.inl ((Φ φ).val (S.rightHom e)) * e := by
  sorry

end Layer1

/-! ### Layer 2: representations -/

section Layer2

/-- The points `D(K) = Hom(X, Kˣ)` of the group of multiplicative type with character group
`X` (README §1.1). -/
abbrev BandPoints (X K : Type*) [AddCommGroup X] [Field K] : Type _ :=
  Multiplicative (X →+ Additive Kˣ)

/-- The value `d(x) ∈ K` of a point `d ∈ D(K)` at a character `x ∈ X`. -/
def BandPoints.eval {X K : Type*} [AddCommGroup X] [Field K] (d : BandPoints X K) (x : X) : K :=
  ((Additive.toMul ((Multiplicative.toAdd d) x) : Kˣ) : K)

/-- Two points of `D(K)` with the same values at all characters are equal. -/
theorem BandPoints.ext {X K : Type*} [AddCommGroup X] [Field K] {d d' : BandPoints X K}
    (h : ∀ x : X, BandPoints.eval d x = BandPoints.eval d' x) : d = d' :=
  Multiplicative.toAdd.injective <| AddMonoidHom.ext fun x =>
    Additive.toMul.injective <| Units.ext (h x)

/-- The Galois action `(σ d)(x) = σ (d (σ⁻¹ x))` on `D(K)` (README §1.1). It is not a global
instance: Mathlib already has `Multiplicative.mulDistribMulAction` on this type, which acts by
`σ ∘ d` and ignores the action on `X`. -/
@[reducible]
def BandPoints.galoisAction (F K X : Type*) [Field F] [Field K] [Algebra F K] [AddCommGroup X]
    [DistribMulAction (K ≃ₐ[F] K) X] :
    MulDistribMulAction (K ≃ₐ[F] K) (BandPoints X K) where
  smul σ d := Multiplicative.ofAdd <| (Units.map (σ : K →* K)).toAdditive.comp <|
    (Multiplicative.toAdd d).comp (DistribSMul.toAddMonoidHom X σ⁻¹)
  one_smul d := BandPoints.ext fun x => by
    change BandPoints.eval d ((1 : K ≃ₐ[F] K)⁻¹ • x) = BandPoints.eval d x
    rw [inv_one, one_smul]
  mul_smul σ τ d := BandPoints.ext fun x => by
    change σ (τ (BandPoints.eval d ((σ * τ)⁻¹ • x))) =
      σ (τ (BandPoints.eval d (τ⁻¹ • σ⁻¹ • x)))
    rw [mul_inv_rev, mul_smul]
  smul_mul σ d d' := BandPoints.ext fun x =>
    map_mul σ (BandPoints.eval d (σ⁻¹ • x)) (BandPoints.eval d' (σ⁻¹ • x))
  smul_one σ := BandPoints.ext fun _ => map_one σ

/-- The gerb condition of README §1.2 for an extension `S` of `Gal(K/F)` by `D(K)`: conjugation
in `E` induces the Galois action `BandPoints.galoisAction` on `D(K)`. -/
def IsGaloisGerb {F K X : Type*} [Field F] [Field K] [Algebra F K] [AddCommGroup X]
    [DistribMulAction (K ≃ₐ[F] K) X] {E : Type*} [Group E]
    (S : GroupExtension (BandPoints X K) E (K ≃ₐ[F] K)) : Prop :=
  letI := BandPoints.galoisAction F K X
  S.InducesAction

/-- A representation of a Galois gerb `1 → D(K) → E → Gal(K/F) → 1` on a finite-dimensional
`K`-space `V` (README §2.1): `E` acts semilinearly over its image in `Gal(K/F)`, `D(K)` acts
through a grading of `V` by characters `x ∈ X`, and an element over `σ` maps the weight space of
`x` into the weight space of `σ x`. The structure is defined for any extension `S`; the theorems
of README §2.1 assume `IsGaloisGerb S`. -/
structure GerbRep (F K X : Type*) [Field F] [Field K] [Algebra F K] [AddCommGroup X]
    [DistribMulAction (K ≃ₐ[F] K) X] [DecidableEq X] {E : Type*} [Group E]
    (S : GroupExtension (BandPoints X K) E (K ≃ₐ[F] K))
    (V : Type*) [AddCommGroup V] [Module K V] [FiniteDimensional K V] where
  /-- The action of the gerb by additive maps; they are bijective because `E` is a group. -/
  act : E →* AddMonoid.End V
  /-- An element over `σ` acts `σ`-semilinearly. -/
  semilinear : ∀ (e : E) (c : K) (v : V), act e (c • v) = S.rightHom e c • act e v
  /-- The weight spaces of the band. -/
  weightSpace : X → Submodule K V
  /-- `V` is the internal direct sum of its weight spaces. -/
  isInternal : DirectSum.IsInternal weightSpace
  /-- `d ∈ D(K)` acts on the weight space of `x` by the scalar `d(x)`. -/
  band_act : ∀ (x : X) (d : BandPoints X K) (v : V), v ∈ weightSpace x →
    act (S.inl d) v = BandPoints.eval d x • v
  /-- An element over `σ` maps the weight space of `x` into the weight space of `σ x`. -/
  map_weightSpace : ∀ (e : E) (x : X) (v : V), v ∈ weightSpace x →
    act e v ∈ weightSpace (S.rightHom e • x)

end Layer2

/-! ### Layer 4: the real place -/

section Layer4

open Quaternion

/-- A representation of odd weight of the real gerb has even rank (README §4.2): a lift `e` of
complex conjugation acts semilinearly, and `e²` acts by a negative real number. The real gerb is a
non-split Galois gerb for `ℂ/ℝ` with character group `ℤ`. The action of `Gal(ℂ/ℝ)` on `ℤ` is an
explicit argument, since no global instance exists. -/
theorem even_finrank_of_odd_weight
    (action : DistribMulAction (ℂ ≃ₐ[ℝ] ℂ) ℤ) {E : Type*} [Group E]
    (S : GroupExtension (BandPoints ℤ ℂ) E (ℂ ≃ₐ[ℝ] ℂ)) :
    letI := action
    ∀ (hS : IsGaloisGerb S) (hns : IsEmpty S.Splitting)
      {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : GerbRep ℝ ℂ ℤ S V) (n : ℤ) (hn : Odd n)
      (hV : ρ.weightSpace n = ⊤), Even (Module.finrank ℂ V) := by
  sorry

/-- Check of README §4.2: no object of odd weight of the real gerb has rank one, since a vector
`v` with `j v = c v` would give `j² v = c · conj c · v = −v`. This is only the fact about `ℂ`
that the argument uses; it mentions no gerb. -/
theorem not_exists_mul_conj_eq_neg_one : ¬ ∃ c : ℂ, c * (starRingEnd ℂ) c = -1 := by
  rintro ⟨c, hc⟩
  rw [Complex.mul_conj] at hc
  have h : Complex.normSq c = -1 := by exact_mod_cast hc
  linarith [Complex.normSq_nonneg c]

/-- Check of README §4.2 for the endomorphisms of the weight-one object `ℍ` of the real gerb: an
`ℝ`-linear map commuting with left multiplication by `ℍ` is right multiplication by one
quaternion. This is only the fact about `ℍ`; it mentions no gerb. -/
theorem exists_eq_mul_right_of_commute (f : ℍ[ℝ] →ₗ[ℝ] ℍ[ℝ])
    (hf : ∀ a x : ℍ[ℝ], f (a * x) = a * f x) : ∃ b : ℍ[ℝ], ∀ x, f x = x * b :=
  ⟨f 1, fun x => by simpa using hf x 1⟩

end Layer4

/-! ### Layer 5: global weights -/

section Layer5

open NumberField IsDedekindDomain

/-- The places of a number field: finite places and infinite places. -/
abbrev Place (K : Type*) [Field K] [NumberField K] : Type _ :=
  HeightOneSpectrum (𝓞 K) ⊕ InfinitePlace K

/-- A weight of the global band fixed by `Gal(K̄/K)` (README §5.2; Kottwitz 2014, §10.6,
pp. 47–48): finitely many local slopes with sum zero, in `½ℤ` at real places and in `ℤ` at
complex places. -/
structure GlobalWeight (K : Type*) [Field K] [NumberField K] where
  /-- The local slope at each place. -/
  slope : Place K →₀ ℚ
  /-- The product formula: the local slopes sum to zero. -/
  sum_eq_zero : slope.sum (fun _ q => q) = 0
  /-- The archimedean slopes lie in `½ℤ`, and in `ℤ` at complex places. -/
  arch : ∀ w : InfinitePlace K, ∃ n : ℤ, slope (Sum.inr w) = n / 2 ∧ (w.IsComplex → Even n)

/-- The weight of the Hamilton quaternions over `ℚ` (README §5.4, Checks): slope `1/2` at `2`
and `−1/2` at the real place. This is a sanity check of the definition `GlobalWeight`, not a
target about quaternion algebras. -/
theorem exists_hamiltonWeight : ∃ (w : GlobalWeight ℚ) (v : HeightOneSpectrum (𝓞 ℚ)),
    v.asIdeal = Ideal.span {(2 : 𝓞 ℚ)} ∧
      w.slope = Finsupp.single (Sum.inl v) (1 / 2) +
        Finsupp.single (Sum.inr Rat.infinitePlace) (-1 / 2) := by
  sorry

end Layer5

end TauCetiRoadmap.KottwitzGerbsAndGlobalIsocrystals
