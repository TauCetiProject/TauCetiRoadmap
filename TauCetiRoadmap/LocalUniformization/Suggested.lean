module

import Mathlib
import TauCeti.RingTheory.Valuation.Center
import TauCeti.RingTheory.RegularLocalRing.GRing
import TauCeti.RingTheory.RegularLocalRing.Locus
import TauCeti.AlgebraicGeometry.Blowup.IdealSheaf
import TauCeti.AlgebraicGeometry.Morphisms.Modification.Basic

/-!
# Local uniformization: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few simple
definitions needed to state them.

A valuation of a field `K` is a Mathlib `ValuationSubring K`. Values are multiplicative, as in
Mathlib: an element of the valuation ring has value at most `1`, so the README's additive
inequalities appear reversed. The rational rank of the value group `Γ_V` is the rank over `ℤ` of
`Additive V.ValueGroupˣ`, which is `dim_ℚ (ℚ ⊗ Γ_V)`. A valuation `V` *dominates* a local ring `R`
mapping to `K` when `R` lands in `V` and the centre of `V` on `R` (Tau Ceti's
`Valuation.centerIdeal`) is the maximal ideal (`Dominates`); in the Abhyankar inequality, where the
residue fields are compared, domination is given as a local homomorphism `R → V` compatible with
the maps to `K`. Real valuations are Mathlib `AddValuation`s with values in `WithTop ℝ`. A centre of
`V` on an integral scheme `X` with function field `K` is a morphism `Spec V ⟶ X` restricting on
`Spec K` to the generic point (`IsCentre`); the centre point is the image of the closed point.
Quasi-excellence is the notion of SchemeAndStackFoundations §0.21, restated here on Tau Ceti's
`TauCeti.Excellence.IsGRing` and `TauCeti.Excellence.regularLocus` (`IsQuasiExcellentRing`,
`IsQuasiExcellentScheme`).

Headline theorems stated below:

* the Abhyankar inequality for Noetherian local domains, with its equality case (Layer 0);
* existence and uniqueness of monomial valuations of regular local rings, with weights in
  `ℝ_{≥0}`, in every residue characteristic (Layer 1);
* the equivalence of local uniformization by local blow-ups, by a blow-up along a nonzero ideal
  sheaf of finite type and by a modification (Layer 3);
* smooth local uniformization of valuations without transcendence defect with separable residue
  field (Knaf–Kuhlmann), with monomial elements and a centre of dimension the rational rank
  (Layer 5);
* local uniformization of function fields of characteristic zero (Zariski), and the cofinal form
  on Noetherian quasi-excellent `ℚ`-schemes (Layer 6);
* local uniformization, and its cofinal form, on Noetherian quasi-excellent schemes of dimension at
  most three (Layer 6);
* the reduction of local uniformization to valuations of height one, for classes of Noetherian
  local domains (Novacoski–Spivakovsky) and, in the cofinal form, for classes of Noetherian
  quasi-excellent schemes (Temkin) (Layer 7).

Not statable at the pins: the logarithmic forms (README §§3.3, 6.2 and 7.3), which ask the
reduced preimage of a boundary together with the centre of a blow-up to be a strict normal
crossings divisor at a point of a regular scheme. Neither Mathlib nor Tau Ceti has strict normal
crossings divisors on schemes (SchemeAndStackFoundations §4.17 plans them; Tau Ceti's
`TauCeti.SmoothPair.AlgebraicChart` is an étale chart over a field), so no logarithmic statement is
made here.
-/

namespace TauCetiRoadmap.LocalUniformization

open IsLocalRing CategoryTheory AlgebraicGeometry

universe u

/-! ## Layer 0: valuations dominating Noetherian local domains -/

/-- **The Abhyankar inequality for local rings** (README §0.3; Huneke–Swanson, Theorem 6.6.7).
Let `R` be a Noetherian local domain with fraction field `K` and `V` a valuation ring of `K`
dominating `R` (a local homomorphism `R → V` compatible with `K`). Then the rational rank of the
value group of `V` plus the transcendence degree of `κ_V` over `κ_R` is at most `dim R`. -/
theorem rationalRank_add_trdeg_le_ringKrullDim {R K : Type*} [CommRing R] [IsDomain R]
    [IsNoetherianRing R] [IsLocalRing R] [Field K] [Algebra R K] [IsFractionRing R K]
    (V : ValuationSubring K) [Algebra R V] [IsScalarTower R V K] [IsLocalHom (algebraMap R V)] :
    ((Module.rank ℤ (Additive V.ValueGroupˣ) +
        Algebra.trdeg (ResidueField R) (ResidueField V)).toENat : WithBot ℕ∞) ≤
      ringKrullDim R := by
  sorry

/-- **The equality case of the Abhyankar inequality** (README §0.3; Huneke–Swanson, Theorem
6.6.7). In the setting of `rationalRank_add_trdeg_le_ringKrullDim`, if the rational rank plus the
residual transcendence degree equals `dim R`, then the value group of `V` is a free abelian group of
finite rank and `κ_V` is a finitely generated field extension of `κ_R`. -/
theorem free_and_fg_of_rationalRank_add_trdeg_eq {R K : Type*} [CommRing R] [IsDomain R]
    [IsNoetherianRing R] [IsLocalRing R] [Field K] [Algebra R K] [IsFractionRing R K]
    (V : ValuationSubring K) [Algebra R V] [IsScalarTower R V K] [IsLocalHom (algebraMap R V)]
    (h : ((Module.rank ℤ (Additive V.ValueGroupˣ) +
        Algebra.trdeg (ResidueField R) (ResidueField V)).toENat : WithBot ℕ∞) =
      ringKrullDim R) :
    Module.Free ℤ (Additive V.ValueGroupˣ) ∧ Module.Finite ℤ (Additive V.ValueGroupˣ) ∧
      (⊤ : IntermediateField (ResidueField R) (ResidueField V)).FG := by
  sorry

/-! ## Layer 1: regular local rings and monomial valuations -/

/-- **Monomial valuations** (README §1.2; Jonsson–Mustaţă, Proposition 3.1; Mustaţă–Nicaise,
Proposition 2.4.4). Let `R` be a regular local ring with fraction field `K`, `y₁, …, y_d` a regular
system of parameters (`d = dim R` elements generating the maximal ideal) and `α ∈ ℝ_{≥0}^d`. There
is exactly one real valuation `v` of `K` that is nonnegative on `R`, takes the value `αᵢ` at `yᵢ`
and is bounded above on `R` by every real valuation with these two properties. It gives every
finite sum `Σ_{β ∈ s} c_β y^β` of unit multiples of distinct monomials the least weight
`min_{β ∈ s} ⟨α, β⟩`. -/
theorem existsUnique_monomialValuation {R K : Type*} [CommRing R] [IsRegularLocalRing R]
    [Field K] [Algebra R K] [IsFractionRing R K] {d : ℕ} (y : Fin d → R)
    (hy : Ideal.span (Set.range y) = maximalIdeal R) (hd : ringKrullDim R = d)
    (α : Fin d → ℝ) (hα : ∀ i, 0 ≤ α i) :
    ∃! v : AddValuation K (WithTop ℝ),
      (∀ r : R, 0 ≤ v (algebraMap R K r)) ∧
      (∀ i, v (algebraMap R K (y i)) = (α i : WithTop ℝ)) ∧
      (∀ w : AddValuation K (WithTop ℝ), (∀ r : R, 0 ≤ w (algebraMap R K r)) →
        (∀ i, w (algebraMap R K (y i)) = (α i : WithTop ℝ)) →
          ∀ r : R, v (algebraMap R K r) ≤ w (algebraMap R K r)) ∧
      ∀ (s : Finset (Fin d → ℕ)) (hs : s.Nonempty) (c : (Fin d → ℕ) → Rˣ),
        v (algebraMap R K (∑ β ∈ s, (c β : R) * ∏ i, y i ^ β i)) =
          ((s.inf' hs fun β ↦ ∑ i, α i * (β i : ℝ) : ℝ) : WithTop ℝ) := by
  sorry

/-! ## Layer 2: local blow-ups along a valuation -/

section Local

variable {K : Type*} [Field K]

/-- A valuation `V` of `K` *dominates* a local ring `R` mapping to `K` (README, Conventions and
§0.1): every element of `R` has value at most `1` (lies in `V`), and the centre of `V` on `R`, the
prime of elements of value below `1`, is the maximal ideal of `R`. -/
def Dominates (V : ValuationSubring K) (R : Type*) [CommRing R] [IsLocalRing R] [Algebra R K] :
    Prop :=
  ∃ h : ∀ r : R, V.valuation (algebraMap R K r) ≤ 1,
    Valuation.centerIdeal R V.valuation h = maximalIdeal R

/-- `S` is a *local blow-up* of `R` along `V` (README §2.1; Novacoski–Spivakovsky, Definition
2.8): `S = R[s]_V`, the localization of the subring `R[s]` of `K` at the centre of `V`, for a finite
`s ⊆ V`. The condition that `R[s]` lies in `V` is the condition that the centre is defined. -/
def IsLocalBlowup (R : Type*) [CommRing R] [Algebra R K] (V : ValuationSubring K)
    (S : LocalSubring K) : Prop :=
  ∃ (s : Finset K) (h : ∀ a : (Algebra.adjoin R (s : Set K)).toSubring,
      V.valuation (algebraMap _ K a) ≤ 1),
    haveI := Valuation.isPrime_centerIdeal h
    S = LocalSubring.ofPrime _ (Valuation.centerIdeal _ V.valuation h)

/-! ## Layer 3: the local uniformization properties -/

/-- `V` has *local uniformization* on `R` (README §3.1; Novacoski–Spivakovsky, Definition 2.20):
some local blow-up of `R` along `V` is a regular local ring. -/
def HasLocalUniformization (R : Type*) [CommRing R] [Algebra R K] (V : ValuationSubring K) :
    Prop :=
  ∃ S : LocalSubring K, IsLocalBlowup R V S ∧ IsRegularLocalRing S.toSubring

end Local

/-- A *centre* of a valuation `V` of the function field `K` of an integral scheme `X` (README,
Conventions): a morphism `c : Spec V ⟶ X` whose restriction to `Spec K` is the generic point. The
centre point is the image of the closed point; it is unique when `X` is separated. -/
def IsCentre {X : Scheme.{u}} [IsIntegral X] (V : ValuationSubring X.functionField)
    (c : Spec (CommRingCat.of V) ⟶ X) : Prop :=
  Spec.map (CommRingCat.ofHom (algebraMap V X.functionField)) ≫ c =
    X.fromSpecStalk (genericPoint X)

/-- **The forms of local uniformization on a scheme** (README §3.2). Let `X` be an integral
Noetherian scheme and `c` a centre of the valuation `V` of its function field, with centre point
`x`. The following are equivalent: `V` has local uniformization on `O_{X,x}`; for some nonzero
ideal sheaf of finite type the lift of `c` to the blow-up of `X` along it lands at a regular point;
for some modification of `X` the lift of `c` lands at a regular point. -/
theorem hasLocalUniformization_tfae {X : Scheme.{u}} [IsIntegral X] [IsNoetherian X]
    (V : ValuationSubring X.functionField) (c : Spec (CommRingCat.of V) ⟶ X)
    (hc : IsCentre V c) :
    List.TFAE [
      HasLocalUniformization (X.presheaf.stalk (c (closedPoint V))) V,
      ∃ I : X.IdealSheafData, I ≠ ⊥ ∧ (∀ U : X.affineOpens, (I.ideal U).FG) ∧
        ∃ g : Spec (CommRingCat.of V) ⟶ I.blowup, g ≫ I.blowupToBase = c ∧
          IsRegularLocalRing (I.blowup.presheaf.stalk (g (closedPoint V))),
      ∃ (Y : Scheme.{u}) (f : Y ⟶ X) (_ : TauCeti.AlgebraicGeometry.IsModification f)
        (g : Spec (CommRingCat.of V) ⟶ Y), g ≫ f = c ∧
          IsRegularLocalRing (Y.presheaf.stalk (g (closedPoint V)))] := by
  sorry

/-- A valuation with centre `c` on an integral scheme `X` is *uniformizable* (README §3.3;
Temkin 2024, Definition 2.1.9 (1)) when its desingularizations are cofinal among the blow-ups of
`X`: for every blow-up of `X` along a nonzero ideal sheaf of finite type there is a further such
blow-up of `X`, factoring through it, at which the lift of `c` lands at a regular point. -/
def IsUniformizable {X : Scheme.{u}} [IsIntegral X] (V : ValuationSubring X.functionField)
    (c : Spec (CommRingCat.of V) ⟶ X) : Prop :=
  ∀ I : X.IdealSheafData, I ≠ ⊥ → (∀ U : X.affineOpens, (I.ideal U).FG) →
    ∃ (J : X.IdealSheafData) (_ : J ≠ ⊥) (_ : ∀ U : X.affineOpens, (J.ideal U).FG)
      (h : J.blowup ⟶ I.blowup) (g : Spec (CommRingCat.of V) ⟶ J.blowup),
      h ≫ I.blowupToBase = J.blowupToBase ∧ g ≫ J.blowupToBase = c ∧
        IsRegularLocalRing (J.blowup.presheaf.stalk (g (closedPoint V)))

/-! ## Layer 5: valuations without transcendence defect -/

/-- **Smooth local uniformization of valuations without transcendence defect** (README §5.1;
Knaf–Kuhlmann 2005, Theorem 1.1). Let `F/k` be a finitely generated field extension, `V ⊇ k` a
valuation of `F` without transcendence defect (`trdeg(F/k) = rr(Γ_V) + trdeg(κ_V/k)`) whose residue
field is separably generated over `k`, and `Z ⊆ V` finite. Then there is a local ring `S` of a
`k`-model of `F` (a local `k`-subalgebra of `F`, essentially of finite type, with fraction field
`F`) dominated by `V`, smooth over `k`, containing `Z`, of dimension the rational rank of `Γ_V`,
with a regular system of parameters in which every nonzero element of `Z` is a unit of `S` times a
monomial. -/
theorem exists_smooth_model_of_abhyankar {k F : Type*} [Field k] [Field F] [Algebra k F]
    (hF : (⊤ : IntermediateField k F).FG) (V : ValuationSubring F) [Algebra k V]
    [IsScalarTower k V F]
    (hV : Algebra.trdeg k F =
      Module.rank ℤ (Additive V.ValueGroupˣ) + Algebra.trdeg k (ResidueField V))
    [Algebra.IsSeparablyGenerated k (ResidueField V)] (Z : Finset F) (hZ : ∀ z ∈ Z, z ∈ V) :
    ∃ (S : Subalgebra k F) (_ : IsLocalRing S),
      Algebra.EssFiniteType k S ∧ IsFractionRing S F ∧ Dominates V S ∧
      Algebra.FormallySmooth k S ∧ (∀ z ∈ Z, z ∈ S) ∧
      ∃ (n : ℕ) (u : Fin n → S), Module.rank ℤ (Additive V.ValueGroupˣ) = n ∧
        ringKrullDim S = n ∧ Ideal.span (Set.range u) = maximalIdeal S ∧
        ∀ z ∈ Z, z ≠ 0 → ∃ (w : Sˣ) (e : Fin n → ℕ),
          z = ((w : S) : F) * ∏ i, ((u i : S) : F) ^ e i := by
  sorry

/-! ## Layer 6: characteristic zero and dimension at most three -/

/-- **Zariski's local uniformization in characteristic zero** (README §6.1; Kuhlmann 2000,
Theorem 15.1). Let `F/k` be a finitely generated field extension in characteristic zero, `V ⊇ k`
a valuation of `F` and `Z ⊆ V` finite. Then there is a local ring `S` of a `k`-model of `F`,
dominated by `V`, smooth over `k` and containing `Z`. -/
theorem exists_smooth_model_of_charZero {k F : Type*} [Field k] [CharZero k] [Field F]
    [Algebra k F] (hF : (⊤ : IntermediateField k F).FG) (V : ValuationSubring F) [Algebra k V]
    [IsScalarTower k V F] (Z : Finset F) (hZ : ∀ z ∈ Z, z ∈ V) :
    ∃ (S : Subalgebra k F) (_ : IsLocalRing S),
      Algebra.EssFiniteType k S ∧ IsFractionRing S F ∧ Dominates V S ∧
      Algebra.FormallySmooth k S ∧ ∀ z ∈ Z, z ∈ S := by
  sorry

/-- A ring is *quasi-excellent* (SchemeAndStackFoundations §0.21):
a Noetherian G-ring (Tau Ceti's `TauCeti.Excellence.IsGRing`) all of whose finite type algebras
have an open regular locus (the J-2 condition). -/
def IsQuasiExcellentRing (R : Type u) [CommRing R] : Prop :=
  TauCeti.Excellence.IsGRing R ∧ ∀ (B : Type u) [CommRing B] [Algebra R B],
    Algebra.FiniteType R B → IsOpen (TauCeti.Excellence.regularLocus B)

/-- A scheme is *quasi-excellent* (SchemeAndStackFoundations §0.21):
the ring of sections over every affine open is quasi-excellent. -/
def IsQuasiExcellentScheme (X : Scheme.{u}) : Prop :=
  ∀ U : X.affineOpens, IsQuasiExcellentRing Γ(X, U)

/-- **The cofinal form in characteristic zero** (README §6.2; Temkin 2024, Remark 2.1.11 (iii)–(iv),
after Zariski). Every valuation with a centre on an integral Noetherian quasi-excellent scheme over
`ℚ` (all of whose residue fields have characteristic zero) is uniformizable. The logarithmic form
of README §6.2 is not stated (module docstring). -/
theorem isUniformizable_of_charZero {X : Scheme.{u}} [IsIntegral X] [IsNoetherian X]
    (hX : IsQuasiExcellentScheme X) (hℚ : ∀ x : X, CharZero (X.residueField x))
    (V : ValuationSubring X.functionField) (c : Spec (CommRingCat.of V) ⟶ X)
    (hc : IsCentre V c) : IsUniformizable V c := by
  sorry

/-- **Local uniformization in dimension at most three** (README §6.4). Let `X` be an integral
Noetherian quasi-excellent scheme of dimension at most three. Every valuation with a centre `c` on
`X` has local uniformization on the local ring at the centre point. -/
theorem hasLocalUniformization_of_dim_le_three {X : Scheme.{u}} [IsIntegral X] [IsNoetherian X]
    (hX : IsQuasiExcellentScheme X) (hdim : topologicalKrullDim X ≤ 3)
    (V : ValuationSubring X.functionField) (c : Spec (CommRingCat.of V) ⟶ X)
    (hc : IsCentre V c) : HasLocalUniformization (X.presheaf.stalk (c (closedPoint V))) V := by
  sorry

/-- **The cofinal form in dimension at most three** (README §6.4, through Temkin 2024, Remark
2.1.11 (ii), README §3.3). Every valuation with a centre on an integral Noetherian quasi-excellent
scheme of dimension at most three is uniformizable. The logarithmic form is not stated (module
docstring). -/
theorem isUniformizable_of_dim_le_three {X : Scheme.{u}} [IsIntegral X] [IsNoetherian X]
    (hX : IsQuasiExcellentScheme X) (hdim : topologicalKrullDim X ≤ 3)
    (V : ValuationSubring X.functionField) (c : Spec (CommRingCat.of V) ⟶ X)
    (hc : IsCentre V c) : IsUniformizable V c := by
  sorry

/-! ## Layer 7: reduction to height one -/

/-- **Reduction of local uniformization to height one** (README §7.1; Novacoski–Spivakovsky 2014,
Theorem 1.1). Let `𝒩` be a class of Noetherian local domains, closed under isomorphism, under
quotients by prime ideals and under localizations at primes of finitely generated subalgebras
`A[s]` of the fraction field. If every valuation of height one dominating a member of `𝒩` has local
uniformization on it, so has every valuation dominating a member of `𝒩`. This is the
local-uniformization form of README §7.1; its monomialization forms are README targets. -/
theorem hasLocalUniformization_of_height_one
    (𝒩 : ∀ (A : Type u) [CommRing A], Prop)
    (h𝒩 : ∀ (A : Type u) [CommRing A], 𝒩 A → IsDomain A ∧ IsLocalRing A ∧ IsNoetherianRing A)
    (hequiv : ∀ (A B : Type u) [CommRing A] [CommRing B], (A ≃+* B) → 𝒩 A → 𝒩 B)
    (hquot : ∀ (A : Type u) [CommRing A] (p : Ideal A), p.IsPrime → 𝒩 A → 𝒩 (A ⧸ p))
    (hloc : ∀ (A : Type u) [CommRing A] [IsDomain A], 𝒩 A →
      ∀ (s : Finset (FractionRing A)) (q : Ideal (Algebra.adjoin A (s : Set (FractionRing A))))
        [q.IsPrime], 𝒩 (Localization.AtPrime q))
    (hone : ∀ (A : Type u) [CommRing A] [IsDomain A] [IsLocalRing A]
      (V : ValuationSubring (FractionRing A)), 𝒩 A → Dominates V A → ringKrullDim V = 1 →
        HasLocalUniformization A V)
    (A : Type u) [CommRing A] [IsDomain A] [IsLocalRing A] (V : ValuationSubring (FractionRing A))
    (hA : 𝒩 A) (hV : Dominates V A) : HasLocalUniformization A V := by
  sorry

/-- **Temkin's reduction of uniformizability to height one** (README §7.3; Temkin 2024, Theorem
2.3.1, cofinal form). Let `𝒮` be a class of Noetherian quasi-excellent schemes closed under
modifications and closed immersions. If every valuation of height one with a centre on an integral
member of `𝒮` is uniformizable, so is every valuation with a centre on an integral member of `𝒮`.
The logarithmic form is not stated (module docstring). -/
theorem isUniformizable_of_height_one (𝒮 : Scheme.{u} → Prop)
    (h𝒮 : ∀ X, 𝒮 X → IsNoetherian X ∧ IsQuasiExcellentScheme X)
    (hmod : ∀ (X Y : Scheme.{u}) (f : Y ⟶ X), TauCeti.AlgebraicGeometry.IsModification f →
      𝒮 X → 𝒮 Y)
    (hcl : ∀ (X Y : Scheme.{u}) (f : Y ⟶ X), IsClosedImmersion f → 𝒮 X → 𝒮 Y)
    (hone : ∀ (X : Scheme.{u}) [IsIntegral X] (V : ValuationSubring X.functionField)
      (c : Spec (CommRingCat.of V) ⟶ X), IsCentre V c → 𝒮 X → ringKrullDim V = 1 →
        IsUniformizable V c)
    (X : Scheme.{u}) [IsIntegral X] (V : ValuationSubring X.functionField)
    (c : Spec (CommRingCat.of V) ⟶ X) (hc : IsCentre V c) (hX : 𝒮 X) : IsUniformizable V c := by
  sorry

end TauCetiRoadmap.LocalUniformization
