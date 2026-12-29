module

public import Mathlib
public import TauCeti.FieldTheory.Galois.GaloisSet.Basic
public import TauCeti.FieldTheory.IntermediateField.Isomorphic
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Classification
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.EtaleAlgebra
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.EtaleWeight
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Finite
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Main
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Mass
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.OrbitWeight
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.SplittingSymbol
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.SubfieldCount
public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Transitive
public import TauCeti.NumberTheory.LocalField.Unramified.IntermediateField

/-!
# Bhargava's mass formula for étale algebras over a local field: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification.

Every target of Layers 0–3 is a theorem of the pinned Tau Ceti (README, *Exact supplier
contracts*, *From Tau Ceti*). This file states the headline targets of those layers on Tau Ceti's
objects — `TauCeti.GaloisSet` with its weight `TauCeti.GaloisSet.discriminantExponent` and
splitting symbol `TauCeti.GaloisSet.splittingSymbol`, the orbit weight
`TauCeti.orbitDiscriminantExponent`, the mass `TauCeti.etaleMass`, the étale weight
`TauCeti.etaleDiscriminantExponent`, the totalized invariants
`IntermediateField.discriminantExponent` and `IntermediateField.inertiaDegree` of a subextension of
`SeparableClosure K`, and `TauCeti.splittingSymbolAut`, `TauCeti.splittingSymbolExponent` and
`TauCeti.ramificationPartition` — and closes each by the library's theorem: Bhargava's formula
`etaleMass_eq`, its form over étale algebras `tsum_etaleDiscriminantExponent_eq`, and its
refinements by splitting type (`etaleMass_splittingSymbol`) and by ramification partition
(`etaleMass_ramificationPartition`).

Layer 4, the wreath-product masses of Kedlaya (`wreathMass_two`, for `W(B_n)`) and Wood
(`exists_wreathMass_eq_aeval`, for `S_m ≀ S_n`), is in part in the pinned Tau Ceti. It has the
layer's definitions of 4.1 and 4.2, the same as those below: `TauCeti.RelativeGaloisSet`, and
`TauCeti.WreathGaloisSet` with `TauCeti.WreathGaloisSet.mulAction` (`Relative.lean` and
`Wreath.lean` under `TauCeti/FieldTheory/Galois/GaloisSet/`), and, under
`TauCeti/NumberTheory/LocalField/EtaleMassFormula/`, `TauCeti.subgroupOrbitDiscriminantExponent`
(`OrbitWeight.lean`), `TauCeti.RelativeGaloisSet.discriminantExponent` (`Relative.lean`),
`TauCeti.WreathGaloisSet.conductor` and `TauCeti.wreathMass` (`WreathMass.lean`), with the base
Galois set `TauCeti.WreathGaloisSet.base` (`Wreath.lean`), which acts on `Fin n` in the same way,
in place of `WreathGaloisSet.baseMulAction`. Of the theorems it has `tsum_relativeGaloisSet` as
stated (`TauCeti.tsum_relativeGaloisSet`, `EtaleMassFormula/Relative.lean`) and `wreathMass_one` as
stated, under the name `TauCeti.wreathMass_one_left` (`WreathMass.lean`); it has neither
`WreathGaloisSet.IsBaseTransitive` nor `wreathTransitiveMass`, and none of `natCard_base_fibre`,
`wreathTransitiveMass_eq`, `wreathMass_recursion`, `wreathMass_two` and
`exists_wreathMass_eq_aeval`. This file states every definition of the layer on Tau Ceti's
Layer 0–3 objects and every theorem of the layer with `sorry`.

Suggested home: `TauCeti/NumberTheory/LocalField/EtaleMassFormula/`.
-/

@[expose] public section

open ValuativeRel
open scoped ENNReal Nat

namespace TauCetiRoadmap.EtaleMassFormula

open TauCeti

universe u

variable {K : Type u} [Field K] [ValuativeRel K] [TopologicalSpace K]
  [IsNonarchimedeanLocalField K]

/-! ## Layer 0: Galois sets, their weight, and the mass -/

/-- **0.1** The fixed field of a stabilizer depends on the point only up to `K`-isomorphism, so the
orbit weight `TauCeti.orbitDiscriminantExponent` may be computed at any point of the orbit. -/
theorem discriminantExponent_fixedField_stabilizer_smul (X : Type*)
    [MulAction (SeparableClosure K ≃ₐ[K] SeparableClosure K) X]
    (σ : SeparableClosure K ≃ₐ[K] SeparableClosure K) (x : X) :
    IntermediateField.discriminantExponent (IntermediateField.fixedField
        (MulAction.stabilizer (SeparableClosure K ≃ₐ[K] SeparableClosure K) (σ • x))) =
      IntermediateField.discriminantExponent (IntermediateField.fixedField
        (MulAction.stabilizer (SeparableClosure K ≃ₐ[K] SeparableClosure K) x)) :=
  TauCeti.discriminantExponent_fixedField_stabilizer_smul K σ x

omit [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K] in
/-- **0.2** The degree of a stabilizer's fixed field is the orbit size. -/
theorem finrank_fixedField_stabilizer {n : ℕ} (ρ : GaloisSet K n) (i : Fin n) :
    letI := ρ.mulAction
    Module.finrank K
        (IntermediateField.fixedField
          (MulAction.stabilizer (SeparableClosure K ≃ₐ[K] SeparableClosure K) i)) =
      Nat.card (MulAction.orbit (SeparableClosure K ≃ₐ[K] SeparableClosure K) i) :=
  ρ.finrank_fixedField_stabilizer i

/-- **0.3** The weight of a transitive Galois set is the discriminant exponent of the fixed field
of the stabilizer of any point. -/
theorem discriminantExponent_of_isTransitive {n : ℕ} (ρ : GaloisSet K n) (hρ : ρ.IsTransitive)
    (i : Fin n) :
    ρ.discriminantExponent =
      (letI := ρ.mulAction
      IntermediateField.discriminantExponent (IntermediateField.fixedField
        (MulAction.stabilizer (SeparableClosure K ≃ₐ[K] SeparableClosure K) i))) :=
  ρ.discriminantExponent_of_isTransitive hρ i

omit [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K] in
/-- **0.3** The transitive bridge: for every weight `g` on subextensions and every label `i`, the
transitive Galois sets of size `n` weigh `(n − 1)!` times the subextensions of degree `n`. -/
theorem tsum_isTransitive {n : ℕ} (i : Fin n)
    (g : IntermediateField K (SeparableClosure K) → ℝ≥0∞) :
    ∑' ρ : {ρ : GaloisSet K n // ρ.IsTransitive},
        (letI := ρ.1.mulAction
        g (IntermediateField.fixedField
          (MulAction.stabilizer (SeparableClosure K ≃ₐ[K] SeparableClosure K) i))) =
      ((n - 1)! : ℝ≥0∞) *
        ∑' L : {L : IntermediateField K (SeparableClosure K) // Module.finrank K L = n}, g L.1 :=
  GaloisSet.tsum_isTransitive i g

/-- **0.4** The weight of a finite product of subextensions is the sum of their discriminant
exponents; the empty product, and infinite factors with their junk value `0`, are allowed. -/
theorem etaleDiscriminantExponent_pi {ι : Type*} [Fintype ι]
    (L : ι → IntermediateField K (SeparableClosure K)) :
    etaleDiscriminantExponent K (∀ i, L i) = ∑ i, (L i).discriminantExponent :=
  TauCeti.etaleDiscriminantExponent_pi K L

/-- **0.4** Bhargava's left-hand side is the étale mass ([Bhargava 2007, Thm. 1.1]): for any
family `A` of étale `K`-algebras of degree `n` containing exactly one member of each
`K`-isomorphism class, `∑ 1 / (#Aut_K(A i) · q^{d(A i)}) = M_n(K)`. -/
theorem tsum_etaleDiscriminantExponent (n : ℕ) {ι : Type*} (A : ι → Type u)
    [∀ i, CommRing (A i)] [∀ i, Algebra K (A i)] [∀ i, Algebra.Etale K (A i)]
    (hdeg : ∀ i, Module.finrank K (A i) = n)
    (hinj : ∀ i j, Nonempty (A i ≃ₐ[K] A j) → i = j)
    (hsurj : ∀ (B : Type u) [CommRing B] [Algebra K B] [Algebra.Etale K B],
      Module.finrank K B = n → ∃ i, Nonempty (B ≃ₐ[K] A i)) :
    ∑' i, 1 / ((Nat.card (A i ≃ₐ[K] A i) : ℝ≥0∞) *
        (Nat.card 𝓀[K] : ℝ≥0∞) ^ etaleDiscriminantExponent K (A i)) =
      etaleMass K n :=
  TauCeti.tsum_etaleDiscriminantExponent K n A hdeg hinj hsurj

/-! ## Layer 1: extensions by their unramified part -/

/-- **1.1** The classification: over an unramified extension `F/K`, the `K`-isomorphism classes of
extensions of degree `[F : K] · e` and residue degree `[F : K]` are the `Gal(F/K)`-orbits on the
`F`-isomorphism classes of totally ramified extensions of `F` of degree `e`. -/
theorem nonempty_totallyRamifiedOrbitEquiv (F : Type u) [Field F] [ValuativeRel F]
    [TopologicalSpace F] [IsNonarchimedeanLocalField F] [Algebra K F] [ValuativeExtension K F]
    [IsUnramified K F] (e : ℕ) :
    Nonempty (MulAction.orbitRel.Quotient (F ≃ₐ[K] F) (TotallyRamifiedClass F e) ≃
      {c : FiniteExtensionClass K //
        c.finrank = Module.finrank K F * e ∧ c.inertiaDegree = Module.finrank K F}) :=
  ⟨totallyRamifiedOrbitEquiv K F e⟩

/-- **1.2** The automorphism count: with `U` the unramified extension of degree `f(L/K)`,
`#Aut_K(L) = #Aut_U(L) · #Stab([L])`. -/
theorem natCard_algEquiv_eq_mul (L : IntermediateField K (SeparableClosure K))
    [FiniteDimensional K L] :
    Nat.card (L ≃ₐ[K] L) =
      Nat.card (IntermediateField.extendScalars L.unramifiedExtension_inertiaDegree_le ≃ₐ[
          unramifiedExtension K (SeparableClosure K) L.inertiaDegree]
          IntermediateField.extendScalars L.unramifiedExtension_inertiaDegree_le) *
        Nat.card {τ : unramifiedExtension K (SeparableClosure K) L.inertiaDegree ≃ₐ[K]
            unramifiedExtension K (SeparableClosure K) L.inertiaDegree //
          ∃ σ : L ≃ₐ[K] L, ∀ x,
            (σ ⟨x.1, L.unramifiedExtension_inertiaDegree_le x.2⟩ : SeparableClosure K) = τ x} :=
  IntermediateField.natCard_algEquiv_eq_mul L

/-- **1.3** The residue degree is an invariant of the `K`-isomorphism class, junk case included. -/
theorem inertiaDegree_eq_of_algEquiv {L M : IntermediateField K (SeparableClosure K)}
    (e : L ≃ₐ[K] M) : L.inertiaDegree = M.inertiaDegree :=
  IntermediateField.inertiaDegree_eq_of_algEquiv e

/-- **1.3** The unramified part of a finite subextension is the unramified extension of degree
`f(L/K)`. -/
theorem inf_maximalUnramifiedExtension (L : IntermediateField K (SeparableClosure K))
    [FiniteDimensional K L] :
    L ⊓ maximalUnramifiedExtension K (SeparableClosure K) =
      unramifiedExtension K (SeparableClosure K) L.inertiaDegree :=
  IntermediateField.inf_maximalUnramifiedExtension L

omit [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K] in
/-- **1.3** The orbit count for every finite subextension: the `K`-isomorphism class of `L` inside
`SeparableClosure K` has `[L : K] / #Aut_K(L)` members, in multiplied form. -/
theorem ncard_isomorphic_mul_natCard_algEquiv_eq_finrank
    (L : IntermediateField K (SeparableClosure K)) [FiniteDimensional K L] :
    {M : IntermediateField K (SeparableClosure K) | Nonempty (L ≃ₐ[K] M)}.ncard *
      Nat.card (L ≃ₐ[K] L) = Module.finrank K L :=
  IntermediateField.ncard_isomorphic_mul_natCard_algEquiv_of_isSepClosed K L (SeparableClosure K)

/-! ## Layer 2: the transitive mass by residue degree -/

/-- **2.2** The subfield count: the subextensions of `SeparableClosure K` of degree `f * e` and
residue degree `f` satisfy `∑ q^{-d(L/K)} = e · q^{-f(e-1)}`; Serre's Theorem 1 over `K_f`, read
over `K`. -/
theorem tsum_inertiaDegree_eq {f : ℕ} (hf : f ≠ 0) (e : ℕ) :
    ∑' L : {L : IntermediateField K (SeparableClosure K) //
        Module.finrank K L = f * e ∧ L.inertiaDegree = f},
      1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ L.1.discriminantExponent =
      e / (Nat.card 𝓀[K] : ℝ≥0∞) ^ (f * (e - 1)) :=
  TauCeti.tsum_inertiaDegree_eq hf e

/-- **2.3** The transitive mass by residue degree: the Galois sets of size `f * e` with splitting
symbol `{(f, e)}` have mass `q^{-f(e-1)} / f`. -/
theorem etaleMass_isTransitive_splittingSymbol (f e : ℕ) (hf : 0 < f) (he : 0 < e) :
    ((f * e)! : ℝ≥0∞)⁻¹ *
        ∑' ρ : {ρ : GaloisSet K (f * e) // ρ.splittingSymbol = {(f, e)}},
          1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ ρ.1.discriminantExponent =
      1 / ((f : ℝ≥0∞) * (Nat.card 𝓀[K] : ℝ≥0∞) ^ (f * (e - 1))) :=
  TauCeti.etaleMass_isTransitive_splittingSymbol f e hf he

/-! ## Layer 3: Bhargava's mass formulas -/

/-- **3.1** Mass formula for a fixed splitting type ([Bhargava 2007, Prop. 2.1]). -/
theorem etaleMass_splittingSymbol (n : ℕ) (σ : Multiset (ℕ × ℕ))
    (hσ : ∀ x ∈ σ, 0 < x.1 ∧ 0 < x.2) (hn : (σ.map fun x => x.1 * x.2).sum = n) :
    (n ! : ℝ≥0∞)⁻¹ *
        ∑' ρ : {ρ : GaloisSet K n // ρ.splittingSymbol = σ},
          1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ ρ.1.discriminantExponent =
      1 / ((splittingSymbolAut σ : ℝ≥0∞) *
        (Nat.card 𝓀[K] : ℝ≥0∞) ^ splittingSymbolExponent σ) :=
  TauCeti.etaleMass_splittingSymbol n σ hσ hn

/-- **3.2** Mass formula for a fixed ramification partition ([Bhargava 2007, Prop. 2.2]): for a
partition `π` of `k` into at most `n − k` parts, the mass is `q^{-k}`. -/
theorem etaleMass_ramificationPartition (n k : ℕ) (π : k.Partition)
    (hπ : π.parts.card ≤ n - k) :
    (n ! : ℝ≥0∞)⁻¹ *
        ∑' ρ : {ρ : GaloisSet K n // ramificationPartition ρ.splittingSymbol = π.parts},
          1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ ρ.1.discriminantExponent =
      1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ k :=
  TauCeti.etaleMass_ramificationPartition n k π hπ

variable (K)

/-- **3.3** Bhargava's mass formula ([Bhargava 2007, Thm. 1.1, Prop. 2.3, and the Appendix for an
arbitrary non-archimedean local field]): `M_n(K) = ∑_{k ≤ n} q(k, n − k) q^{-k}`, with `q(k, m)`
the number of partitions of `k` into at most `m` parts. -/
theorem etaleMass_eq (n : ℕ) :
    etaleMass K n =
      ∑ k ∈ Finset.range (n + 1),
        (((Finset.univ : Finset k.Partition).filter fun π => π.parts.card ≤ n - k).card :
            ℝ≥0∞) / (Nat.card 𝓀[K] : ℝ≥0∞) ^ k :=
  TauCeti.etaleMass_eq K n

/-- **3.3** Bhargava's mass formula over étale algebras: for any family `A` of étale
`K`-algebras of degree `n` containing exactly one member of each `K`-isomorphism class,
`∑ 1 / (#Aut_K(A i) · q^{d(A i)}) = ∑_{k ≤ n} q(k, n − k) q^{-k}`. -/
theorem tsum_etaleDiscriminantExponent_eq (n : ℕ) {ι : Type*} (A : ι → Type u)
    [∀ i, CommRing (A i)] [∀ i, Algebra K (A i)] [∀ i, Algebra.Etale K (A i)]
    (hdeg : ∀ i, Module.finrank K (A i) = n)
    (hinj : ∀ i j, Nonempty (A i ≃ₐ[K] A j) → i = j)
    (hsurj : ∀ (B : Type u) [CommRing B] [Algebra K B] [Algebra.Etale K B],
      Module.finrank K B = n → ∃ i, Nonempty (B ≃ₐ[K] A i)) :
    ∑' i, 1 / ((Nat.card (A i ≃ₐ[K] A i) : ℝ≥0∞) *
        (Nat.card 𝓀[K] : ℝ≥0∞) ^ etaleDiscriminantExponent K (A i)) =
      ∑ k ∈ Finset.range (n + 1),
        (((Finset.univ : Finset k.Partition).filter fun π => π.parts.card ≤ n - k).card :
            ℝ≥0∞) / (Nat.card 𝓀[K] : ℝ≥0∞) ^ k :=
  TauCeti.tsum_etaleDiscriminantExponent_eq K n A hdeg hinj hsurj

/-- **3.3** The finiteness dichotomy, which is why every mass is a sum in `ℝ≥0∞`: there are
infinitely many Galois sets of size `n` exactly when `K` has equal characteristic `p` and
`p ≤ n`. -/
theorem infinite_galoisSet_iff (n : ℕ) :
    Infinite (GaloisSet K n) ↔ ringChar K = ringChar 𝓀[K] ∧ ringChar 𝓀[K] ≤ n :=
  TauCeti.infinite_galoisSet_iff n

/-! ## Layer 4: wreath products `S_m ≀ S_n` -/

/-- The **subgroup orbit weight**: `orbitDiscriminantExponent` for an action of a subgroup `H` of
`Gal(K^sep/K)`, the sum over the `H`-orbits of the discriminant exponent over `K` of the fixed field
of the stabilizer, read as a subgroup of `Gal(K^sep/K)`. -/
noncomputable def subgroupOrbitDiscriminantExponent
    (H : Subgroup (SeparableClosure K ≃ₐ[K] SeparableClosure K)) (X : Type*) [MulAction H X] : ℕ :=
  ∑ᶠ O : MulAction.orbitRel.Quotient H X,
    (IntermediateField.fixedField
      ((MulAction.stabilizer H (Quotient.out O : X)).map H.subtype)).discriminantExponent

variable {K}

/-- A **Galois set of size `m` over a subextension `L`**: a continuous action of
`Gal(K^sep/L) = L.fixingSubgroup` on `Fin m`. -/
noncomputable abbrev RelativeGaloisSet (L : IntermediateField K (SeparableClosure K)) (m : ℕ) :
    Type u :=
  {χ : L.fixingSubgroup →* Equiv.Perm (Fin m) // IsOpen (χ.ker : Set L.fixingSubgroup)}

/-- The weight over `K` of a Galois set over `L`: the subgroup orbit weight of its action. -/
noncomputable def RelativeGaloisSet.discriminantExponent
    {L : IntermediateField K (SeparableClosure K)} {m : ℕ} (χ : RelativeGaloisSet L m) : ℕ :=
  letI := MulAction.compHom (Fin m) χ.1
  subgroupOrbitDiscriminantExponent K L.fixingSubgroup (Fin m)

/-- **Bhargava's formula over a finite subextension**, read over `K`: for `L` finite over `K` with
residue degree `f`, the Galois sets of size `m` over `L` weighted by
`q^{-(d_K(χ) − m · d(L/K))} = q_L^{-d_L(χ)}` have mass `∑_{k ≤ m} q(k, m − k) q^{-f k}`. The proof
transports `Gal(K^sep/L)` to `Gal(L^sep/L)` through `IsSepClosure.equiv`, rewrites each orbit's
exponent by the tower law `d(M/K) = [M : L] d(L/K) + f · d(M/L)`, and applies `etaleMass_eq` over
`L`, whose residue field has `q^f` elements. -/
theorem tsum_relativeGaloisSet (L : IntermediateField K (SeparableClosure K))
    [FiniteDimensional K L] (m : ℕ) :
    (m ! : ℝ≥0∞)⁻¹ *
        ∑' χ : RelativeGaloisSet L m,
          1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^
            (χ.discriminantExponent - m * L.discriminantExponent) =
      ∑ k ∈ Finset.range (m + 1),
        (((Finset.univ : Finset k.Partition).filter fun π => π.parts.card ≤ m - k).card :
            ℝ≥0∞) / (Nat.card 𝓀[K] : ℝ≥0∞) ^ (L.inertiaDegree * k) :=
  sorry

variable (K)

/-- A **wreath Galois set** for `S_m ≀ S_n`: a continuous action of `Gal(K^sep/K)` on
`Fin n × Fin m` that maps fibres of `Prod.fst` to fibres, as a homomorphism to
`Equiv.Perm (Fin n × Fin m)` with open kernel. Its image lies in the wreath product `S_m ≀ S_n`,
the stabilizer of the fibre partition. -/
noncomputable abbrev WreathGaloisSet (m n : ℕ) : Type u :=
  {ρ : (SeparableClosure K ≃ₐ[K] SeparableClosure K) →* Equiv.Perm (Fin n × Fin m) //
    IsOpen (ρ.ker : Set (SeparableClosure K ≃ₐ[K] SeparableClosure K)) ∧
      ∀ g x y, x.1 = y.1 → (ρ g x).1 = (ρ g y).1}

namespace WreathGaloisSet

variable {K} {m n : ℕ}

/-- The action of `Gal(K^sep/K)` on `Fin n × Fin m` that a wreath Galois set is. -/
noncomputable abbrev mulAction (ρ : WreathGaloisSet K m n) :
    MulAction (SeparableClosure K ≃ₐ[K] SeparableClosure K) (Fin n × Fin m) :=
  MulAction.compHom (Fin n × Fin m) ρ.1

/-- The **base action** on `Fin n`, the image of `ρ` in `S_n`: `g` sends `i` to the fibre that
contains the image of `(i, 0)`, hence of every point of the fibre over `i`. -/
@[instance_reducible]
noncomputable def baseMulAction [NeZero m] (ρ : WreathGaloisSet K m n) :
    MulAction (SeparableClosure K ≃ₐ[K] SeparableClosure K) (Fin n) where
  smul g i := ((ρ.1 g) (i, 0)).1
  one_smul i := by
    change ((ρ.1 1) (i, 0)).1 = i
    simp
  mul_smul g h i := by
    change ((ρ.1 (g * h)) (i, 0)).1 = ((ρ.1 g) (((ρ.1 h) (i, 0)).1, 0)).1
    rw [map_mul, Equiv.Perm.mul_apply]
    exact ρ.2.2 g _ _ rfl

/-- The **counting function** of [Wood 2008, (4)–(5)]: `c(ρ) = d(X) − (m − 1) · d(Y)` for the
action on `X = Fin n × Fin m` and its base `Y = Fin n`. Orbit by orbit of the base, with `L_i` the
fixed field of a base stabilizer and `M_i / L_i` the étale algebra of degree `m` on its fibre, it is
`∑ d(L_i/K) + f(L_i/K) · d(M_i/L_i)` by the tower law, so the truncated subtraction is exact. For
`m = 2` it is the Artin conductor of the signed permutation representation of `W(B_n)`
([Kedlaya 2007, Lemma 8.4]). -/
noncomputable def conductor [NeZero m] (ρ : WreathGaloisSet K m n) : ℕ :=
  (letI := ρ.mulAction
  orbitDiscriminantExponent K (Fin n × Fin m)) -
    (m - 1) * (letI := ρ.baseMulAction
    orbitDiscriminantExponent K (Fin n))

/-- A wreath Galois set is **base-transitive** when its base action is transitive. -/
def IsBaseTransitive [NeZero m] (ρ : WreathGaloisSet K m n) : Prop :=
  letI := ρ.baseMulAction
  MulAction.IsPretransitive (SeparableClosure K ≃ₐ[K] SeparableClosure K) (Fin n)

/-- **The fibre count** ([Wood 2008, Lemma 2.2], for a transitive base): over a transitive Galois
set `ρ₀` of size `n` with `L` the fixed field of the stabilizer of `0`, and a Galois set `χ` of size
`m` over `L`, the wreath Galois sets with base `ρ₀` acting on the fibre over `0` by `χ` number
`(m!)^(n−1)`: one choice of a labelling of each other fibre. -/
theorem natCard_base_fibre [NeZero m] (hn : 0 < n) (ρ₀ : GaloisSet K n) (hρ₀ : ρ₀.IsTransitive)
    (χ : RelativeGaloisSet (letI := ρ₀.mulAction
      IntermediateField.fixedField (MulAction.stabilizer
        (SeparableClosure K ≃ₐ[K] SeparableClosure K) (⟨0, hn⟩ : Fin n))) m) :
    Nat.card {ρ : WreathGaloisSet K m n //
      (∀ g i, ((ρ.1 g) (i, 0)).1 = ρ₀.1 g i) ∧
        ∀ h j, (ρ.1 h.1) (⟨0, hn⟩, j) = (⟨0, hn⟩, χ.1 h j)} = (m !) ^ (n - 1) :=
  sorry

end WreathGaloisSet

/-- **The wreath mass** `W_{m,n}(K) = (1 / ((m!)^n n!)) ∑_ρ q^{-c(ρ)}` over the wreath Galois sets,
in `ℝ≥0∞`: Kedlaya's total mass of `(K, S_m ≀ S_n)` ([Kedlaya 2007, Def. 2.2], which divides by
`|Γ|`; [Wood 2008] does not). -/
noncomputable def wreathMass (m n : ℕ) [NeZero m] : ℝ≥0∞ :=
  ((m ! : ℝ≥0∞) ^ n * n !)⁻¹ *
    ∑' ρ : WreathGaloisSet K m n, 1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ ρ.conductor

/-- The base-transitive part of the wreath mass. -/
noncomputable def wreathTransitiveMass (m n : ℕ) [NeZero m] : ℝ≥0∞ :=
  ((m ! : ℝ≥0∞) ^ n * n !)⁻¹ *
    ∑' ρ : {ρ : WreathGaloisSet K m n // ρ.IsBaseTransitive},
      1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ ρ.1.conductor

/-- **The wreath product over one point is the symmetric group**: `S_1 ≀ S_n = S_n`, so the wreath
mass for `m = 1` is the étale mass. -/
theorem wreathMass_one (n : ℕ) : wreathMass K 1 n = etaleMass K n :=
  sorry

/-- **The transitive wreath mass** ([Kedlaya 2007, (8.5.2)] for `m = 2`; [Wood 2008, (7)]): the
base-transitive part is `∑_{f ∣ n} (1/f) q^{-(n−f)} ∑_{k ≤ m} q(k, m − k) q^{-f k}`. Split the sum
by the base `ρ₀` and the fibre action `χ` over `L`, the fixed field of the base stabilizer
(`natCard_base_fibre`), where `c(ρ) = d(L/K) + (d_K(χ) − m · d(L/K))`; evaluate the `χ`-sum by
`tsum_relativeGaloisSet`, then the `ρ₀`-sum by `tsum_isTransitive` and `tsum_inertiaDegree_eq`. -/
theorem wreathTransitiveMass_eq (m n : ℕ) [NeZero m] (hn : 0 < n) :
    wreathTransitiveMass K m n =
      ∑ f ∈ n.divisors,
        1 / ((f : ℝ≥0∞) * (Nat.card 𝓀[K] : ℝ≥0∞) ^ (n - f)) *
          ∑ k ∈ Finset.range (m + 1),
            (((Finset.univ : Finset k.Partition).filter fun π => π.parts.card ≤ m - k).card :
                ℝ≥0∞) / (Nat.card 𝓀[K] : ℝ≥0∞) ^ (f * k) :=
  sorry

/-- **The orbit recursion** (the exponential formula, in recursion form): splitting off the base
orbit of `0`, of size `k`, gives `n · W_n = ∑_{k=1}^{n} k · T_k · W_{n−k}` with `T_k` the transitive
wreath mass. The counting function adds over base orbits. -/
theorem wreathMass_recursion (m n : ℕ) [NeZero m] :
    (n : ℝ≥0∞) * wreathMass K m n =
      ∑ k ∈ Finset.Icc 1 n, (k : ℝ≥0∞) * wreathTransitiveMass K m k * wreathMass K m (n - k) :=
  sorry

/-- **Kedlaya's mass formula for `W(B_n) = S_2 ≀ S_n`** ([Kedlaya 2007, Thm. 8.5 and
Remark 8.6]): `W_{2,n}(K) = ∑_{j ≤ n} M_j(K) · P(n − j) · q^{-(n−j)}`, with `P` the partition
function; equivalently `∑_n W_{2,n} xⁿ = ∏_i (1 − xⁱ q^{-i})⁻¹ (1 − xⁱ q^{1−i})⁻¹`. -/
theorem wreathMass_two (n : ℕ) :
    wreathMass K 2 n =
      ∑ j ∈ Finset.range (n + 1),
        etaleMass K j * (Fintype.card (n - j).Partition : ℝ≥0∞) /
          (Nat.card 𝓀[K] : ℝ≥0∞) ^ (n - j) :=
  sorry

/-- **Wood's mass formula for `S_m ≀ S_n`** ([Wood 2008, Thm. 1.1], for one wreath product of
symmetric groups): the wreath mass is a polynomial in `q^{-1}` independent of the local field. Wood
states integer coefficients; they are natural numbers because the generating function is a product
of binomial series with natural-number coefficients. -/
theorem exists_wreathMass_eq_aeval (m n : ℕ) [NeZero m] :
    ∃ P : Polynomial ℕ, ∀ (F : Type u) [Field F] [ValuativeRel F] [TopologicalSpace F]
      [IsNonarchimedeanLocalField F],
      wreathMass F m n = Polynomial.aeval ((Nat.card 𝓀[F] : ℝ≥0∞)⁻¹) P :=
  sorry

end TauCetiRoadmap.EtaleMassFormula
