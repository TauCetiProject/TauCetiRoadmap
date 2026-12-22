import Mathlib
import TauCeti.GroupTheory.GroupExtension.Of.FactorSet

/-!
# Kottwitz gerbs and global isocrystals: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states, on Mathlib and Tau Ceti carriers, the gerb of a factor set and its isomorphism
criterion (§§1.2–1.3), the gerb condition and the representations of a gerb with a commutative
band (§§1.2, 2.1), the quaternion checks at the real place (§4.2) and the global weights with the
product formula (§5.2). Localization, the canonical classes of Tate and the endomorphism algebras
of simple objects are stated in the README only.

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

/-- Two gerbs of factor sets are isomorphic over `A` and `Γ` exactly when the factor sets differ
by the coboundary of a cochain `u` (README §1.3; Kottwitz 2014, §2.9, p. 10). -/
theorem nonempty_equiv_gerbOfFactorSet_iff (α β : TauCeti.FactorSet Γ A) :
    Nonempty ((gerbOfFactorSet α).Equiv (gerbOfFactorSet β)) ↔
      ∃ u : Γ → A, ∀ g h : Γ, α (g, h) = β (g, h) * (u g * g • u h) / u (g * h) := by
  sorry

/-- The automorphisms of a gerb with commutative band over `A` and `Γ` are the `1`-cocycles of
`Γ` in `A`: the cocycle `u` gives the automorphism `e ↦ u(g) e` for `e` over `g` (README §1.3). The
hypothesis says that conjugation in `E` induces the given action. -/
theorem exists_equiv_self_equiv_cocycles {E : Type*} [Group E] (S : GroupExtension A E Γ)
    (hS : ∀ (e : E) (a : A), S.inl (S.rightHom e • a) = e * S.inl a * e⁻¹) :
    ∃ Φ : S.Equiv S ≃ {u : Γ → A // IsMulCocycle₁ u}, ∀ (φ : S.Equiv S) (e : E),
      φ.toMulEquiv e = S.inl ((Φ φ).1 (S.rightHom e)) * e := by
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

/-- The gerb condition of README §1.2 for an extension `S` of `Gal(K/F)` by `D(K)`: conjugation
by an element over `σ` is the Galois action on `D(K)`, that is `(σ d)(σ x) = σ (d x)`. -/
def IsGaloisGerb {F K X : Type*} [Field F] [Field K] [Algebra F K] [AddCommGroup X]
    [DistribMulAction (K ≃ₐ[F] K) X] {E : Type*} [Group E]
    (S : GroupExtension (BandPoints X K) E (K ≃ₐ[F] K)) : Prop :=
  ∀ (e : E) (d d' : BandPoints X K), S.inl d' = e * S.inl d * e⁻¹ →
    ∀ x : X, BandPoints.eval d' (S.rightHom e • x) = S.rightHom e (BandPoints.eval d x)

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

/-- No object of odd weight of the real gerb has rank one (README §4.2): a vector `v` with
`j v = c v` would give `j² v = c · conj c · v = −v`. -/
theorem not_exists_mul_conj_eq_neg_one : ¬ ∃ c : ℂ, c * (starRingEnd ℂ) c = -1 := by
  sorry

/-- The endomorphisms of the weight-one object `ℍ` of the real gerb (README §4.2): an `ℝ`-linear
map commuting with left multiplication by `ℍ` is right multiplication by one quaternion. -/
theorem exists_eq_mul_right_of_commute (f : ℍ[ℝ] →ₗ[ℝ] ℍ[ℝ])
    (hf : ∀ a x : ℍ[ℝ], f (a * x) = a * f x) : ∃ b : ℍ[ℝ], ∀ x, f x = x * b := by
  sorry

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
and `−1/2` at the real place. -/
theorem exists_hamiltonWeight : ∃ (w : GlobalWeight ℚ) (v : HeightOneSpectrum (𝓞 ℚ)),
    v.asIdeal = Ideal.span {(2 : 𝓞 ℚ)} ∧
      w.slope = Finsupp.single (Sum.inl v) (1 / 2) +
        Finsupp.single (Sum.inr Rat.infinitePlace) (-1 / 2) := by
  sorry

end Layer5

end TauCetiRoadmap.KottwitzGerbsAndGlobalIsocrystals
