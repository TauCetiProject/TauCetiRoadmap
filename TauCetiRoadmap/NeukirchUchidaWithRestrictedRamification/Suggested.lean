module

public import Mathlib
public import TauCeti.Analysis.AbsoluteValue.Place
public import TauCeti.NumberTheory.Chebotarev.Density.Chebotarev
public import TauCeti.NumberTheory.Cyclotomic.ZpExtension
public import TauCeti.NumberTheory.LocalField.AbsoluteRamificationIndex
public import TauCeti.NumberTheory.NumberField.AbsoluteGaloisGroup.Frobenius.Basic
public import TauCeti.NumberTheory.NumberField.DirichletDensityBounds
public import TauCeti.NumberTheory.NumberField.RestrictedRamification.Basic
public import TauCeti.Topology.Algebra.Group.Profinite.Demushkin.Basic
public import TauCeti.Topology.Algebra.Group.Profinite.Sylow.Basic

/-!
# The Neukirch–Uchida theorem with restricted ramification: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for headline milestones; discharging them finishes neither a
layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti: groups of `p`-decomposition type (0.2) and
the openness of such a subgroup in another (0.2(ii)); `p`-Sylow subgroups of the absolute Galois
group of an `ℓ`-adic field are of `p`-decomposition type (0.3(a)); the absolute Galois group of a
`p`-adic field has no closed subgroup of `p`-decomposition type (0.4, for `κ' = κ̄`); the recovery of
the decomposition groups at `S` when `S` almost contains `cs(M/K)` (1.5); Theorem A (5.1); the
conditions (F) and `(⋆_l)` (7.5–7.6); and Theorem B (9.3), in its symmetric form (9.4), with the
sets `P_S` and `cs(K/ℚ)` of rational primes, in its density form (9.5) and in the forms of 9.6
with `K_{i,0} = ℚ`. Galois closures in `AlgebraicClosure ℚ` are `IntermediateField.normalClosure`.
Theorem B and 9.6 assume their one-sided hypotheses for `i = 1`; the case `i = 2` is the same
theorem for `σ.symm`.

`K_S` is Tau Ceti's `RestrictedRamification.maxUnramifiedOutside K (AlgebraicClosure K) S`, and
`G_{K,S}` its `galoisGroupS`. Primes of `K_S` are nonarchimedean `AbsoluteValue.Place`s, as in
DecompositionGroupsOfNumberFields, and the decomposition group of `𝔓` is
`MulAction.stabilizer G_{K,S} 𝔓`. A place `𝔓` lies over `v ∈ HeightOneSpectrum (𝓞 K)` when the
elements of `𝓞 K` that are small at `𝔓` are those of `v`. Almost inclusion of sets of primes is
restated from StableSetsOfPrimes rather than imported, since roadmap files import only Mathlib and
Tau Ceti.

The compactness and total disconnectedness of a closed subgroup of `G_κ` are taken as instance
arguments, which the Krull topology supplies.

Not stated here: the technical condition and Ivanov's Theorem 3.5 and Corollary 3.6 (1.3–1.4), which
need `⟨⟨H⟩⟩_U` and supernatural indices of the cohomological argument; the local correspondence
and its invariants (Layer 2), which need DecompositionGroupsOfNumberFields §4.2, not declared at the
pin; the `ℤ_l`-ranks of Layers 3–4, which need IntegralIwasawaTheory §2.7a, not declared at the
pin; and the rest of Layers 7–8, which need the module `X_S` of IntegralIwasawaTheory §2.3 and, for
the quotient `G_{K,S} ↠ Gal(K_∞/K)`, the inclusion `K_∞ ⊆ K_S` of a `ℤ_l`-extension [NSW,
Prop. 10.3.20(ii)], neither declared at the pin.

For (F) and `(⋆_l)`, `K_{∞,0}` is Tau Ceti's `cyclotomicZpExtension l K (AlgebraicClosure K)`, the
fixed field of the torsion of `Gal(K(μ_{l^∞})/K)` inside `cyclotomicTower l K (AlgebraicClosure K)`,
which `TauCeti.nonempty_zpExtension_cyclotomicZpExtension` makes a `ZpExtension` of a number field
`K`, and the Frobenius elements at `T` are read through Tau Ceti's arithmetic Frobenius lifts
`TauCeti.GaloisRep.frobeniusSet T` in `G_K`.

Suggested home: `TauCeti/NumberTheory/NumberField/Anabelian/RestrictedRamification/`.
-/

@[expose] public section

open IsDedekindDomain NumberField AbsoluteValue TauCeti TauCeti.RestrictedRamification

namespace TauCetiRoadmap.NeukirchUchidaWithRestrictedRamification

/-! ## Conventions -/

/-- `S ⊂~ T`: the primes of `S` outside `T` have Dirichlet density zero [NSW, Def. 9.1.2], as in
StableSetsOfPrimes. -/
def AlmostSubset {K : Type*} [Field K] [NumberField K] (S T : Set (HeightOneSpectrum (𝓞 K))) :
    Prop :=
  (S \ T).HasDirichletDensity 0

/-! ## 0.2 Groups of `p`-decomposition type -/

section DecompositionType

variable (p : ℕ) [Fact p.Prime] (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [TotallyDisconnectedSpace G]

/-- **Ivanov 2017, Definition 3.1.** A profinite group is of `p`-decomposition type if it is a
non-abelian Demushkin group of rank `2`. The roadmap uses it for odd `p` only, where it is
`ℤ_p ⋊ ℤ_p` with faithful action (§0.2); every theorem below assumes `p ≠ 2`. -/
def IsOfDecompositionType : Prop :=
  ∃ hG : IsDemushkin p G, demushkinRank hG = 2 ∧ ∃ a b : G, a * b ≠ b * a

variable {p G}

/-- **§0.2(ii).** A closed subgroup of `p`-decomposition type of a group of `p`-decomposition
type is open. -/
theorem isOpen_of_isOfDecompositionType (hp : p ≠ 2) (hG : IsOfDecompositionType p G)
    (H : Subgroup G) [CompactSpace H] (hH : IsOfDecompositionType p H) :
    IsOpen (H : Set G) :=
  sorry

end DecompositionType

/-! ## 0.3–0.4 Local Galois groups -/

section Local

variable {ℓ p : ℕ} [Fact ℓ.Prime] [Fact p.Prime]

/-- **§0.3(a)** [Shimizu 2023+, Lemma 2.3]. For an `ℓ`-adic field `κ` and an odd prime `p ≠ ℓ`,
the `p`-Sylow subgroups of `G_κ` are of `p`-decomposition type. -/
theorem isOfDecompositionType_of_isProPSylow (hp : p ≠ 2) (hpℓ : p ≠ ℓ)
    (κ : Type*) [Field κ] [ValuativeRel κ] [TopologicalSpace κ] [IsNonarchimedeanLocalField κ]
    [FinitePadicExtension κ ℓ] (P : Subgroup (Field.absoluteGaloisGroup κ)) [CompactSpace P]
    [TotallyDisconnectedSpace P] (hP : IsProPSylow p P) :
    IsOfDecompositionType p P :=
  sorry

/-- **§0.4** [Ivanov 2017, Lemma 3.3, for `κ' = κ̄`]. The absolute Galois group of a `p`-adic field,
`p` odd, has no closed subgroup of `p`-decomposition type. -/
theorem not_isOfDecompositionType (hp : p ≠ 2)
    (κ : Type*) [Field κ] [ValuativeRel κ] [TopologicalSpace κ] [IsNonarchimedeanLocalField κ]
    [FinitePadicExtension κ p] (H : Subgroup (Field.absoluteGaloisGroup κ)) [CompactSpace H]
    [TotallyDisconnectedSpace H] :
    ¬ IsOfDecompositionType p H :=
  sorry

end Local

/-! ## 7.5–7.6 The conditions (F) and `(⋆_l)` -/

section Frobenius

variable (l : ℕ) [Fact l.Prime] {K : Type*} [Field K] [NumberField K]

variable (K) in
/-- The cyclotomic `ℤ_l`-extension `K_{∞,0}` as an intermediate field of `AlgebraicClosure K`: Tau
Ceti's `cyclotomicZpExtension l K (AlgebraicClosure K)`, a `ℤ_l`-extension of `K` by
`TauCeti.nonempty_zpExtension_cyclotomicZpExtension`, lifted from the tower `K(μ_{l^∞})`. -/
noncomputable abbrev cyclotomicZpExtensionLift : IntermediateField K (AlgebraicClosure K) :=
  IntermediateField.lift (cyclotomicZpExtension l K (AlgebraicClosure K))

/-- **(F), §7.5** [Shimizu 2022, Def. 1.12]. For every `T ⊆ S ∖ S_l` with finite complement, the
Frobenius elements at `T` generate an open subgroup of `Gal(K_∞K_{∞,0}/K)`, where `K_∞` is `E` and
`K_{∞,0}` is `cyclotomicZpExtensionLift l K`. It is stated in `G_K`: the closed subgroup generated
by the Frobenius lifts `TauCeti.GaloisRep.frobeniusSet T` and `Gal(K̄/K_∞K_{∞,0})` is the preimage
of the closed subgroup of `Gal(K_∞K_{∞,0}/K)` generated by their restrictions when `K_∞/K` is
Galois, and it is open exactly when that subgroup is. -/
def FrobeniusOpen (S : Set (HeightOneSpectrum (𝓞 K)))
    (E : IntermediateField K (AlgebraicClosure K)) : Prop :=
  ∀ T ⊆ {v ∈ S | (l : 𝓞 K) ∉ v.asIdeal}, ({v ∈ S | (l : 𝓞 K) ∉ v.asIdeal} \ T).Finite →
    IsOpen ((Subgroup.closure (TauCeti.GaloisRep.frobeniusSet T) ⊔
      ((E ⊔ cyclotomicZpExtensionLift l K).fixingSubgroup :
        Subgroup (Field.absoluteGaloisGroup K))).topologicalClosure :
      Set (Field.absoluteGaloisGroup K))

/-- **`(⋆_l)`, §7.6** [Shimizu 2022, Def. 1.16]. Every `ℤ_l`-extension `K_∞/K`, taken inside
`AlgebraicClosure K`, and `S` satisfy (F). -/
def StarCondition (S : Set (HeightOneSpectrum (𝓞 K))) : Prop :=
  ∀ E : IntermediateField K (AlgebraicClosure K), Nonempty (ZpExtension l K E) →
    FrobeniusOpen l S E

end Frobenius

/-! ## 1.5, 5.1 and 9.3–9.6 Isomorphisms of `G_{K,S}` -/

section Global

/-- The primes of `K_S` above a set `S` of primes of `K`: nonarchimedean places `𝔓` of `K_S` such
that the elements of `𝓞 K` with `𝔓(x) < 1` are those of some `v ∈ S`. -/
abbrev PrimesOver (K : Type*) [Field K] [NumberField K] (S : Set (HeightOneSpectrum (𝓞 K))) :=
  {w : Place (maxUnramifiedOutside K (AlgebraicClosure K) S) //
    IsNonarchimedean w.val ∧ ∃ v ∈ S, ∀ x : 𝓞 K,
      w (algebraMap K (maxUnramifiedOutside K (AlgebraicClosure K) S) x) < 1 ↔ x ∈ v.asIdeal}

variable {K₁ K₂ : Type*} [Field K₁] [NumberField K₁] [Field K₂] [NumberField K₂]
  {S₁ : Set (HeightOneSpectrum (𝓞 K₁))} {S₂ : Set (HeightOneSpectrum (𝓞 K₂))}
  (M₁ : IntermediateField K₁ (AlgebraicClosure K₁)) [FiniteDimensional K₁ M₁] [IsGalois K₁ M₁]
  [NumberField M₁]
  (M₂ : IntermediateField K₂ (AlgebraicClosure K₂)) [FiniteDimensional K₂ M₂] [IsGalois K₂ M₂]
  [NumberField M₂]

/-- **§1.5, recovery of the decomposition groups.** If `S_i` almost contains the primes completely
split in a finite Galois `M_i/K_i`, an isomorphism `G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}` carries the
decomposition groups at the primes of `K_{1,S₁}` above `S₁` onto those at the primes of `K_{2,S₂}`
above `S₂`, through a unique bijection of primes. -/
theorem existsUnique_equiv_map_stabilizer
    (h₁ : AlmostSubset (Chebotarev.frobeniusPrimeSet K₁ M₁ 1) S₁)
    (h₂ : AlmostSubset (Chebotarev.frobeniusPrimeSet K₂ M₂ 1) S₂)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    ∃! e : PrimesOver K₁ S₁ ≃ PrimesOver K₂ S₂,
      ∀ 𝔓, (MulAction.stabilizer (galoisGroupS K₁ (AlgebraicClosure K₁) S₁) 𝔓.1).map
          σ.toMulEquiv.toMonoidHom =
        MulAction.stabilizer (galoisGroupS K₂ (AlgebraicClosure K₂) S₂) (e 𝔓).1 :=
  sorry

/-- **Theorem A (§5.1).** If `S_i` almost contains the primes completely split in a finite Galois
`M_i/K_i` for `i = 1, 2`, and `G_{K₁,S₁}` and `G_{K₂,S₂}` are isomorphic as topological groups,
then `K₁` and `K₂` are isomorphic. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv
    (h₁ : AlmostSubset (Chebotarev.frobeniusPrimeSet K₁ M₁ 1) S₁)
    (h₂ : AlmostSubset (Chebotarev.frobeniusPrimeSet K₂ M₂ 1) S₂)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

/-- `P_S`: the rational primes all of whose primes in `K` lie in `S`. -/
def ratPrimesBelow (K : Type*) [Field K] [NumberField K] (S : Set (HeightOneSpectrum (𝓞 K))) :
    Set (HeightOneSpectrum (𝓞 ℚ)) :=
  {w | ∀ v : HeightOneSpectrum (𝓞 K), w.asIdeal.map (algebraMap (𝓞 ℚ) (𝓞 K)) ≤ v.asIdeal → v ∈ S}

/-- `cs(K/ℚ)`: the rational primes unramified in `K` all of whose primes in `K` have degree one. -/
def splitRatPrimes (K : Type*) [Field K] [NumberField K] : Set (HeightOneSpectrum (𝓞 ℚ)) :=
  {w | ∀ v : HeightOneSpectrum (𝓞 K), w.asIdeal.map (algebraMap (𝓞 ℚ) (𝓞 K)) ≤ v.asIdeal →
    Ideal.absNorm v.asIdeal = Ideal.absNorm w.asIdeal ∧
      ¬ w.asIdeal.map (algebraMap (𝓞 ℚ) (𝓞 K)) ≤ v.asIdeal ^ 2}

/-- **Theorem B, symmetric form (§9.4)** [Shimizu 2022, Cor. 5.2]. If `P_{S₁} ∩ P_{S₂}` is
nonempty and, for both `i`, `P_{S_i} ∩ cs(K_i/ℚ)` has positive upper Dirichlet density, and
`G_{K₁,S₁}` and `G_{K₂,S₂}` are isomorphic as topological groups, then `K₁` and `K₂` are
isomorphic. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv_of_ratPrimesBelow
    (hne : (ratPrimesBelow K₁ S₁ ∩ ratPrimesBelow K₂ S₂).Nonempty)
    (h₁ : ¬ NumberField.Set.IsUpperDirichletDensityBound
      (ratPrimesBelow K₁ S₁ ∩ splitRatPrimes K₁) 0)
    (h₂ : ¬ NumberField.Set.IsUpperDirichletDensityBound
      (ratPrimesBelow K₂ S₂ ∩ splitRatPrimes K₂) 0)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

/-- **Theorem B, density form (§9.5)** [Shimizu 2022, Thm. 5.8]. If
`δ_sup(S₁) + δ_inf(S₂) > 2 − 1/[K̃₁K̃₂ : ℚ]`, where `K̃ᵢ` is the Galois closure of `Kᵢ` in `ℚ̄`, and
`G_{K₁,S₁}` and `G_{K₂,S₂}` are isomorphic as topological groups, then `K₁` and `K₂` are
isomorphic. The inequality is stated through one-sided bounds: some lower density bound `b` of
`S₂` has `2 − 1/[K̃₁K̃₂ : ℚ] − b` not an upper density bound of `S₁`. This is equivalent, since
`δ_inf(S₂)` is itself a lower bound and the upper bounds of `S₁` are the reals `≥ δ_sup(S₁)`. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv_of_density
    (h : ∃ b : ℝ, NumberField.Set.IsLowerDirichletDensityBound S₂ b ∧
      ¬ NumberField.Set.IsUpperDirichletDensityBound S₁
        (2 - 1 / (Module.finrank ℚ ↥(IntermediateField.normalClosure ℚ K₁ (AlgebraicClosure ℚ) ⊔
          IntermediateField.normalClosure ℚ K₂ (AlgebraicClosure ℚ)) : ℝ) - b))
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

/-- **Theorem B (§9.3)** [Shimizu 2022, Thm. 5.1], for `i = 1`; the case `i = 2` is this theorem
for `σ.symm`. If (a) `#P_{S_i} ≥ 2` for `i = 1, 2`, (b) `P_{S₁} ∩ cs(K₁/ℚ)` has positive upper
Dirichlet density and (c) some `l ∈ P_{S₁} ∩ P_{S₂}` has `S₂` satisfying `(⋆_l)`, and `G_{K₁,S₁}`
and `G_{K₂,S₂}` are isomorphic as topological groups, then `K₁` and `K₂` are isomorphic. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv_of_starCondition
    (ha₁ : 2 ≤ (ratPrimesBelow K₁ S₁).encard) (ha₂ : 2 ≤ (ratPrimesBelow K₂ S₂).encard)
    (hb : ¬ NumberField.Set.IsUpperDirichletDensityBound
      (ratPrimesBelow K₁ S₁ ∩ splitRatPrimes K₁) 0)
    (hc : ∃ l : ℕ, ∃ _ : Fact l.Prime, ∃ w ∈ ratPrimesBelow K₁ S₁ ∩ ratPrimesBelow K₂ S₂,
      (l : 𝓞 ℚ) ∈ w.asIdeal ∧ StarCondition l S₂)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

/-- `T₀(K)`: the primes of `K` above a set `T₀` of rational primes. -/
def primesAboveRat (K : Type*) [Field K] [NumberField K] (T₀ : Set (HeightOneSpectrum (𝓞 ℚ))) :
    Set (HeightOneSpectrum (𝓞 K)) :=
  {v | ∃ w ∈ T₀, w.asIdeal.map (algebraMap (𝓞 ℚ) (𝓞 K)) ≤ v.asIdeal}

/-- **§9.6, Thm. 5.5** [Shimizu 2022], with `K_{1,0} = ℚ`, for `i = 1`; the case `i = 2` is this
theorem for `σ.symm`. Let `#P_{S_i} ≥ 2` for `i = 1, 2`, let `T₀` be a set of rational primes with
`T₀(K₁) ⊆ S₁`, and let some `l ∈ P_{S₁} ∩ P_{S₂}` have `S₂` satisfying `(⋆_l)`. If `T₀(K̃₁K̃₂)`,
for `N = K̃₁K̃₂` the compositum of the Galois closures in `AlgebraicClosure ℚ`, has positive upper
Dirichlet density and `K₁` or `K₂` has a complex place, then `G_{K₁,S₁} ≅ G_{K₂,S₂}` implies
`K₁ ≅ K₂`. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv_of_compositum_of_isComplex
    (ha₁ : 2 ≤ (ratPrimesBelow K₁ S₁).encard) (ha₂ : 2 ≤ (ratPrimesBelow K₂ S₂).encard)
    (T₀ : Set (HeightOneSpectrum (𝓞 ℚ))) (hT₀ : primesAboveRat K₁ T₀ ⊆ S₁)
    (hc : ∃ l : ℕ, ∃ _ : Fact l.Prime, ∃ w ∈ ratPrimesBelow K₁ S₁ ∩ ratPrimesBelow K₂ S₂,
      (l : 𝓞 ℚ) ∈ w.asIdeal ∧ StarCondition l S₂)
    (N : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField N]
    (hN : N = IntermediateField.normalClosure ℚ K₁ (AlgebraicClosure ℚ) ⊔
      IntermediateField.normalClosure ℚ K₂ (AlgebraicClosure ℚ))
    (hd : ¬ NumberField.Set.IsUpperDirichletDensityBound (primesAboveRat N T₀) 0)
    (hcx : (∃ w : InfinitePlace K₁, w.IsComplex) ∨ ∃ w : InfinitePlace K₂, w.IsComplex)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

/-- **§9.6, Cor. 5.6** [Shimizu 2022], with `K_{1,0} = ℚ`, for `i = 1`; the case `i = 2` is this
theorem for `σ.symm`. Under (a), `T₀(K₁) ⊆ S₁` and (c) as in
`nonempty_ringEquiv_of_continuousMulEquiv_of_compositum_of_isComplex`, if `T₀(K₁)` has positive
upper Dirichlet density, `K₁/ℚ` and `K₂/ℚ` are Galois and `K₁` or `K₂` is totally imaginary, then
`G_{K₁,S₁} ≅ G_{K₂,S₂}` implies `K₁ ≅ K₂`. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv_of_isGalois_of_isTotallyComplex
    (ha₁ : 2 ≤ (ratPrimesBelow K₁ S₁).encard) (ha₂ : 2 ≤ (ratPrimesBelow K₂ S₂).encard)
    (T₀ : Set (HeightOneSpectrum (𝓞 ℚ))) (hT₀ : primesAboveRat K₁ T₀ ⊆ S₁)
    (hc : ∃ l : ℕ, ∃ _ : Fact l.Prime, ∃ w ∈ ratPrimesBelow K₁ S₁ ∩ ratPrimesBelow K₂ S₂,
      (l : 𝓞 ℚ) ∈ w.asIdeal ∧ StarCondition l S₂)
    (hd : ¬ NumberField.Set.IsUpperDirichletDensityBound (primesAboveRat K₁ T₀) 0)
    [IsGalois ℚ K₁] [IsGalois ℚ K₂] (htc : IsTotallyComplex K₁ ∨ IsTotallyComplex K₂)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

/-- **§9.6, Thm. 5.7** [Shimizu 2022], with `K_{1,0} = ℚ`, for `i = 1`; the case `i = 2` is this
theorem for `σ.symm`. Under (a), `T₀(K₁) ⊆ S₁` and (c) as in
`nonempty_ringEquiv_of_continuousMulEquiv_of_compositum_of_isComplex`, if `1/2` is not an upper
Dirichlet density bound of `T₀(K₁)` and `K₁/ℚ` and `K₂/ℚ` are Galois, then
`G_{K₁,S₁} ≅ G_{K₂,S₂}` implies `K₁ ≅ K₂`. -/
theorem nonempty_ringEquiv_of_continuousMulEquiv_of_isGalois
    (ha₁ : 2 ≤ (ratPrimesBelow K₁ S₁).encard) (ha₂ : 2 ≤ (ratPrimesBelow K₂ S₂).encard)
    (T₀ : Set (HeightOneSpectrum (𝓞 ℚ))) (hT₀ : primesAboveRat K₁ T₀ ⊆ S₁)
    (hc : ∃ l : ℕ, ∃ _ : Fact l.Prime, ∃ w ∈ ratPrimesBelow K₁ S₁ ∩ ratPrimesBelow K₂ S₂,
      (l : 𝓞 ℚ) ∈ w.asIdeal ∧ StarCondition l S₂)
    (hd : ¬ NumberField.Set.IsUpperDirichletDensityBound (primesAboveRat K₁ T₀) (1 / 2))
    [IsGalois ℚ K₁] [IsGalois ℚ K₂]
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) :=
  sorry

end Global

end TauCetiRoadmap.NeukirchUchidaWithRestrictedRamification
