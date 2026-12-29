module

public import Mathlib
public import TauCeti.FieldTheory.FunctionField.Basic
public import TauCeti.FieldTheory.FunctionField.Place.Basic
public import TauCeti.FieldTheory.FunctionField.Place.Degree
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic

/-!
# Global fields, their adeles and ideles: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's headline
definitions and theorems against the pinned Mathlib and Tau Ceti, each theorem with `sorry`. The
README's other targets (API, permanence properties, comparisons and Checks) are stated there in
prose. It is read as suggested forms, never as an exhaustive checklist.

Names are the README's, without the prefix `Field.` that the README writes before `Place`.
`Place` here is the type of places of any field, defined below. Tau Ceti's `TauCeti.Place k F` is
another type: the normalized discrete valuations of `F` trivial on `k`, the places of a function
field `F/k`. The README's names under it are declarations of the pinned Tau Ceti, not of this
file: `TauCeti.Place.exists_forall_mem_ord_sub_eq` (weak approximation with prescribed orders,
README §0.2), `TauCeti.Place.finiteDimensional_residueField` (§1.3), and
`TauCeti.Place.restrict_bijective_of_isPurelyInseparable` and
`TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_eq_finrank_of_isFunctionField` (§1.6).

Points where this file differs in form from the README, with the same meaning:

* `Place.rep` chooses a representative of a place, and `Place.Completion` is Mathlib's
  `AbsoluteValue.Completion` of that representative. The README defines the completion from the
  uniform structure of the place (§§0.1, 0.2), which does not depend on a representative; the two
  are isomorphic as topological fields under `K`.
* `Place.normAbs` and `ideleNorm` are functions to `ℝ≥0`; the README's `K →*₀ ℝ≥0` and
  `(𝔸_K)ˣ →* ℝ≥0ˣ` bundle them with `Place.normAbs_mul` and `ideleNorm_mul`.
* Axiom 2 (README §1.2) is stated by the elementary predicates `IsDiscreteAbs` and
  `HasFiniteResidueField` on an absolute value.
* The diagonal map is the ring homomorphism `diagonal`; the README's `K`-algebra structure on the
  adele ring is `diagonal.toAlgebra`.
* The ring `O_S` of `S`-integers is `sIntegers S`, a subring of `K`.
* The README makes a number field a global field by an instance (§1.3), and proves that the
  completions of a global field and its adele ring are locally compact and its places countable
  (§§1.5, 2.2). Here these are the theorems `isGlobalField_of_numberField`,
  `IsGlobalField.locallyCompactSpace_completion`, `IsGlobalField.locallyCompactSpace_adeleRing`
  and `IsGlobalField.countable_place`. A declaration that uses one of them as an instance takes
  it as an instance binder: `[IsGlobalField K]` beside `[NumberField K]`,
  `[∀ v : Place K, LocallyCompactSpace v.Completion]` where the normalized absolute values at all
  places occur, and `[LocallyCompactSpace (AdeleRing K)]` for the Haar character of `𝔸_K`. In
  each theorem such a binder follows from the theorem's other hypotheses by these theorems.
* Compactness of `𝔸_K/K` and of the idele classes of norm one (README §§3.2, 3.4) are stated as
  the existence of a compact set meeting every coset. In self-duality (README §4.1) the additive
  group `𝔸_K` enters Mathlib's `PontryaginDual` through `Multiplicative`.

Not statable at the pins: the self-dual Haar measure on `𝔸_K`, for which `𝔸_K/K` has volume `1`,
and the factor `D_K^(1/2)` between the two multiplicative Haar measures on the ideles (README
§§4.2, 4.3). Both need the dual of a Haar measure on a locally compact abelian group, which
neither Mathlib nor Tau Ceti has at the pins.
-/

@[expose] public noncomputable section

namespace TauCetiRoadmap.GlobalFields

open Filter MeasureTheory NumberField
open scoped NNReal RestrictedProduct

universe u v

/-! ## Layer 0: places and absolute values on a field -/

section Places

variable (K : Type u) [Field K]

/-- Equivalence of nontrivial real absolute values (README §0.1): Mathlib's setoid of
`AbsoluteValue.IsEquiv`, restricted to the nontrivial absolute values. -/
def placeSetoid : Setoid {v : AbsoluteValue K ℝ // v.IsNontrivial} :=
  Setoid.comap Subtype.val inferInstance

/-- **Places** of a field (README §0.1, `Field.Place`): classes of nontrivial absolute values. -/
def Place : Type u := Quotient (placeSetoid K)

variable {K}

/-- The place of a nontrivial absolute value. -/
def Place.mk (v : AbsoluteValue K ℝ) (hv : v.IsNontrivial) : Place K :=
  Quotient.mk (placeSetoid K) ⟨v, hv⟩

/-- A representative of a place. -/
def Place.rep (v : Place K) : AbsoluteValue K ℝ := (Quotient.out v).1

/-- A place is archimedean when its absolute values are (README §0.1). -/
def Place.IsArchimedean (v : Place K) : Prop := ¬ IsNonarchimedean (v.rep : K → ℝ)

/-- The completion `K_v` at a place (README §0.2). -/
abbrev Place.Completion (v : Place K) : Type u := v.rep.Completion

/-- **Weak approximation** (README §0.2): `K` is dense in a finite product of completions at
distinct places. -/
theorem Place.denseRange_pi {ι : Type*} [Finite ι] (v : ι → Place K)
    (hv : Function.Injective v) :
    DenseRange fun x : K => fun i => algebraMap K (v i).Completion x := by
  sorry

/-- An absolute value is discrete: its values below `1` stay away from `1`. -/
def IsDiscreteAbs (v : AbsoluteValue K ℝ) : Prop :=
  ∃ c : ℝ, c < 1 ∧ ∀ x, v x < 1 → v x ≤ c

/-- A nonarchimedean absolute value has finite residue field: finitely many classes of
`{v ≤ 1}` modulo `{v < 1}`. -/
def HasFiniteResidueField (v : AbsoluteValue K ℝ) : Prop :=
  ∃ s : Finset K, ∀ x, v x ≤ 1 → ∃ y ∈ s, v (x - y) < 1

/-- **Axiom 2** of Artin and Whaples for one absolute value (README §1.2): archimedean, or
discrete with finite residue field. -/
def SatisfiesAxiomTwo (v : AbsoluteValue K ℝ) : Prop :=
  ¬ IsNonarchimedean (v : K → ℝ) ∨
    (IsNonarchimedean (v : K → ℝ) ∧ IsDiscreteAbs v ∧ HasFiniteResidueField v)

/-- A place is locally compact when its completion is (README §0.3). -/
def Place.IsLocallyCompact (v : Place K) : Prop := LocallyCompactSpace v.Completion

/-- README §0.3, `isLocallyCompact_iff`: a place is locally compact exactly when it is
archimedean, or discrete with finite residue field. -/
theorem Place.isLocallyCompact_iff (v : Place K) :
    v.IsLocallyCompact ↔ SatisfiesAxiomTwo v.rep := by
  sorry

/-- The normalized absolute value on the completion at a locally compact place: the Haar
character of multiplication (README §0.3). -/
def Place.normAbsCompletion (v : Place K) [LocallyCompactSpace v.Completion]
    (x : v.Completion) : ℝ≥0 :=
  open Classical in
  if hx : x = 0 then 0 else distribHaarChar v.Completion (Units.mk0 x hx)

/-- The **normalized absolute value** `‖x‖_v` at a locally compact place (README §0.3). -/
def Place.normAbs (v : Place K) [LocallyCompactSpace v.Completion] (x : K) : ℝ≥0 :=
  v.normAbsCompletion (algebraMap K v.Completion x)

theorem Place.normAbs_mul (v : Place K) [LocallyCompactSpace v.Completion] (x y : K) :
    v.normAbs (x * y) = v.normAbs x * v.normAbs y := by
  sorry

/-- README §0.3, `normAbs_eq_rpow`: the normalized absolute value is a positive power of the
absolute values of the place. -/
theorem Place.normAbs_eq_rpow (v : Place K) [LocallyCompactSpace v.Completion] :
    ∃ c : ℝ, 0 < c ∧ ∀ x : K, (v.normAbs x : ℝ) = v.rep x ^ c := by
  sorry

end Places

/-! ## Layer 1: the axioms of Artin and Whaples -/

section Axioms

variable {K : Type u} [Field K]

/-- A **product formula family** (README §1.1): pairwise inequivalent nontrivial absolute values
with positive exponents, satisfying the product formula. This is Axiom 1 of Artin and Whaples. -/
structure IsProductFormulaFamily {ι : Type*} (v : ι → AbsoluteValue K ℝ) (e : ι → ℝ) : Prop where
  isNontrivial : ∀ i, (v i).IsNontrivial
  not_isEquiv : Pairwise fun i j => ¬ (v i).IsEquiv (v j)
  exponent_pos : ∀ i, 0 < e i
  finite_mulSupport : ∀ x : K, x ≠ 0 → (Function.mulSupport fun i => v i x).Finite
  finprod_eq_one : ∀ x : K, x ≠ 0 → ∏ᶠ i, v i x ^ e i = 1

end Axioms

/-- A **global field** (README §1.2): a field with a product formula family one of whose members
is archimedean, or discrete with finite residue field. -/
class IsGlobalField (K : Type u) [Field K] : Prop where
  exists_family : ∃ (ι : Type u) (v : ι → AbsoluteValue K ℝ) (e : ι → ℝ),
    IsProductFormulaFamily v e ∧ ∃ i, SatisfiesAxiomTwo (v i)

section Characterization

variable {K : Type u} [Field K]

/-- README §1.3: a number field is a global field. -/
theorem isGlobalField_of_numberField [NumberField K] : IsGlobalField K := by
  sorry

/-- README §1.3: a function field over a finite field is a global field. No separability is
assumed. This is a theorem and not an instance: `k` is not determined by `K`. -/
theorem isGlobalField_of_isFunctionField (k : Type*) [Field k] [Finite k] [Algebra k K]
    (h : TauCeti.IsFunctionField k K) : IsGlobalField K := by
  sorry

/-- **The characterization theorem** (README §1.4; Artin and Whaples 1945, Theorem 3). -/
theorem IsGlobalField.numberField_or_isFunctionField [IsGlobalField K] :
    NumberField K ∨
      ∃ (p : ℕ) (_ : Fact p.Prime) (_ : Algebra (ZMod p) K),
        TauCeti.IsFunctionField (ZMod p) K := by
  sorry

/-- README §1.5: every place of a global field is locally compact. -/
theorem IsGlobalField.locallyCompactSpace_completion [IsGlobalField K] (v : Place K) :
    LocallyCompactSpace v.Completion := by
  sorry

/-- README §1.5: the places of a global field are countable. -/
theorem IsGlobalField.countable_place [IsGlobalField K] : Countable (Place K) := by
  sorry

theorem IsGlobalField.finite_isArchimedean [IsGlobalField K] :
    {v : Place K | v.IsArchimedean}.Finite := by
  sorry

theorem IsGlobalField.finite_mulSupport_normAbs [IsGlobalField K]
    [∀ v : Place K, LocallyCompactSpace v.Completion] {x : K} (hx : x ≠ 0) :
    (Function.mulSupport fun v : Place K => v.normAbs x).Finite := by
  sorry

/-- **The product formula** for the normalized absolute values (README §1.5). -/
theorem IsGlobalField.finprod_normAbs_eq_one [IsGlobalField K]
    [∀ v : Place K, LocallyCompactSpace v.Completion] {x : K} (hx : x ≠ 0) :
    ∏ᶠ v : Place K, v.normAbs x = 1 := by
  sorry

/-- README §1.5: the places of a number field are those of GlobalNumberFields, with the same
normalized absolute values. The local compactness binder follows from `[NumberField K]` by
`isGlobalField_of_numberField` and `IsGlobalField.locallyCompactSpace_completion`. -/
theorem exists_placeEquivNumberField [NumberField K]
    [∀ v : Place K, LocallyCompactSpace v.Completion] :
    ∃ e : Place K ≃ TauCeti.GlobalNumberFields.Place K,
      ∀ (v : Place K) (x : K),
        (v.normAbs x : ℝ) = TauCeti.GlobalNumberFields.normalizedAbsValue (e v) x := by
  sorry

/-- README §1.5: the places of a function field over a finite field are those of
`TauCeti.Place`, with `‖x‖_v = |k|^(−deg(P) ord_P x)`. The local compactness binder follows from
`h` by `isGlobalField_of_isFunctionField` and `IsGlobalField.locallyCompactSpace_completion`. -/
theorem exists_placeEquivFunctionField (k : Type*) [Field k] [Finite k] [Algebra k K]
    (h : TauCeti.IsFunctionField k K) [∀ v : Place K, LocallyCompactSpace v.Completion] :
    ∃ e : Place K ≃ TauCeti.Place k K,
      ∀ (v : Place K) (x : K), x ≠ 0 →
        (v.normAbs x : ℝ) = (Nat.card k : ℝ) ^ (-((e v).degree : ℤ) * (e v).ord x) := by
  sorry

/-- README §1.6: a finite extension of a global field is global, separable or not. -/
theorem IsGlobalField.of_finiteDimensional (K : Type u) (L : Type v) [Field K] [Field L]
    [Algebra K L] [FiniteDimensional K L] [IsGlobalField K] : IsGlobalField L := by
  sorry

/-- README §1.6: a field over which a global field is finite is global. -/
theorem IsGlobalField.of_finiteDimensional_top (K : Type u) (L : Type v) [Field K] [Field L]
    [Algebra K L] [FiniteDimensional K L] [IsGlobalField L] : IsGlobalField K := by
  sorry

/-- **Uniqueness of the product formula** (README §3.6): a nonempty product formula family on a
global field consists of all places, with the normalized absolute values up to one exponent. -/
theorem IsProductFormulaFamily.eq_normAbs_rpow [IsGlobalField K]
    [∀ v : Place K, LocallyCompactSpace v.Completion] {ι : Type*} [Nonempty ι]
    {v : ι → AbsoluteValue K ℝ} {e : ι → ℝ} (h : IsProductFormulaFamily v e) :
    (Function.Bijective fun i => Place.mk (v i) (h.isNontrivial i)) ∧
      ∃ c : ℝ, 0 < c ∧ ∀ (i : ι) (x : K),
        v i x ^ e i = ((Place.mk (v i) (h.isNontrivial i)).normAbs x : ℝ) ^ c := by
  sorry

end Characterization

/-! ## Layer 2: completions, adeles and ideles -/

section Adeles

variable {K : Type u} [Field K]

/-- The reference subring `B_v` of `K_v` (README, Conventions): the valuation ring at a
nonarchimedean place and all of `K_v` at an archimedean place. -/
def Place.integerSubring (v : Place K) : Subring v.Completion :=
  open Classical in
  if h : IsNonarchimedean (norm : v.Completion → ℝ) then
    { carrier := {x | ‖x‖ ≤ 1}
      mul_mem' := fun {a b} ha hb => by
        have h₁ : ‖a * b‖ = ‖a‖ * ‖b‖ := norm_mul a b
        have h₂ : ‖a‖ * ‖b‖ ≤ 1 * 1 := mul_le_mul ha hb (norm_nonneg b) zero_le_one
        simpa [h₁] using h₂
      one_mem' := by simp
      add_mem' := fun {a b} ha hb => (h a b).trans (max_le ha hb)
      zero_mem' := by simp
      neg_mem' := fun {a} ha => by simpa using ha }
  else ⊤

/-- README §2.2: the reference subrings are open. At a nonarchimedean place `B_v` is the closed
unit ball of an ultrametric field, which is open; elsewhere it is all of `K_v`. -/
instance Place.fact_isOpen_integerSubring :
    Fact (∀ v : Place K, IsOpen (v.integerSubring : Set v.Completion)) := by
  refine ⟨fun v => ?_⟩
  unfold Place.integerSubring
  split_ifs with h
  · have := IsUltrametricDist.isUltrametricDist_of_isNonarchimedean_norm h
    convert IsUltrametricDist.isOpen_closedBall (0 : v.Completion) one_ne_zero using 1
    ext x
    simp
  · simp

variable (K) in
/-- The **adele ring** `𝔸_K` (README §2.2): the restricted product of the completions at all
places with respect to the `B_v`. -/
abbrev AdeleRing : Type u := Πʳ v : Place K, [v.Completion, v.integerSubring]

/-- README §2.2: an element of a global field is integral at all but finitely many places. -/
theorem IsGlobalField.eventually_mem_integerSubring [IsGlobalField K] (x : K) :
    ∀ᶠ v : Place K in cofinite, algebraMap K v.Completion x ∈ v.integerSubring := by
  sorry

/-- The diagonal map `K → 𝔸_K` (README §2.2). -/
def diagonal [IsGlobalField K] : K →+* AdeleRing K where
  toFun x := ⟨fun v => algebraMap K v.Completion x, IsGlobalField.eventually_mem_integerSubring x⟩
  map_one' := by ext v; exact map_one (algebraMap K v.Completion)
  map_mul' x y := by ext v; exact map_mul (algebraMap K v.Completion) x y
  map_zero' := by ext v; exact map_zero (algebraMap K v.Completion)
  map_add' x y := by ext v; exact map_add (algebraMap K v.Completion) x y

/-- README §2.2: the adele ring of a global field is locally compact. -/
theorem IsGlobalField.locallyCompactSpace_adeleRing [IsGlobalField K] :
    LocallyCompactSpace (AdeleRing K) := by
  sorry

/-- README §2.3: for a number field the adele ring is Mathlib's. The binder `[IsGlobalField K]`
follows from `[NumberField K]` by `isGlobalField_of_numberField`. -/
theorem exists_adeleRingEquivNumberField [NumberField K] [IsGlobalField K] :
    ∃ e : AdeleRing K ≃+* NumberField.AdeleRing (𝓞 K) K,
      Continuous e ∧ Continuous e.symm ∧
        ∀ x : K, e (diagonal x) = algebraMap K (NumberField.AdeleRing (𝓞 K) K) x := by
  sorry

variable (K) in
/-- The **idele group** (README §2.4): the units of the adele ring with the units topology. -/
abbrev IdeleGroup : Type u := (AdeleRing K)ˣ

/-- The principal idele of a nonzero element. -/
def principalIdele [IsGlobalField K] : Kˣ →* IdeleGroup K := Units.map (diagonal (K := K))

end Adeles

/-! ## Layer 3: the arithmetic of a global field in its adeles -/

section Arithmetic

variable {K : Type u} [Field K] [IsGlobalField K]

/-- The **idele norm** `|a| = ∏_v ‖a_v‖_v` (README §3.1). -/
def ideleNorm [∀ v : Place K, LocallyCompactSpace v.Completion] (a : IdeleGroup K) : ℝ≥0 :=
  ∏ᶠ v : Place K, v.normAbsCompletion ((a : AdeleRing K) v)

theorem ideleNorm_mul [∀ v : Place K, LocallyCompactSpace v.Completion] (a b : IdeleGroup K) :
    ideleNorm (a * b) = ideleNorm a * ideleNorm b := by
  sorry

theorem continuous_ideleNorm [∀ v : Place K, LocallyCompactSpace v.Completion] :
    Continuous (ideleNorm (K := K)) := by
  sorry

/-- **The product formula for ideles** (README §3.1): the norm is `1` on `K^×`. -/
theorem ideleNorm_principalIdele [∀ v : Place K, LocallyCompactSpace v.Completion] (x : Kˣ) :
    ideleNorm (principalIdele x) = 1 := by
  sorry

/-- README §3.1, `ideleNorm_eq_distribHaarChar`: the idele norm is the factor by which
multiplication scales Haar measure on the adele ring. The binder
`[LocallyCompactSpace (AdeleRing K)]` follows from `IsGlobalField.locallyCompactSpace_adeleRing`. -/
theorem ideleNorm_eq_distribHaarChar [∀ v : Place K, LocallyCompactSpace v.Completion]
    [LocallyCompactSpace (AdeleRing K)] (a : IdeleGroup K) :
    ideleNorm a = distribHaarChar (AdeleRing K) a := by
  sorry

/-- README §3.1: in characteristic zero the idele norm is onto the positive reals. -/
theorem range_ideleNorm_of_charZero [∀ v : Place K, LocallyCompactSpace v.Completion] [CharZero K] :
    Set.range (ideleNorm (K := K)) = {t | 0 < t} := by
  sorry

/-- README §3.1: in characteristic `p` the image of the idele norm is `q^ℤ`, where `q` is the
cardinality of the field of constants, the algebraic closure of `𝔽_p` in `K`. -/
theorem range_ideleNorm_of_charP [∀ v : Place K, LocallyCompactSpace v.Completion]
    (p : ℕ) [Fact p.Prime] [Algebra (ZMod p) K] :
    Set.range (ideleNorm (K := K)) =
      Set.range fun n : ℤ => (Nat.card (integralClosure (ZMod p) K) : ℝ≥0) ^ n := by
  sorry

/-- README §3.2: `K` is discrete in its adele ring. -/
theorem discreteTopology_range_diagonal : DiscreteTopology (diagonal (K := K)).range := by
  sorry

/-- README §3.2: `𝔸_K/K` is compact, in the form `𝔸_K = K + W` with `W` compact. -/
theorem exists_isCompact_forall_exists_sub_diagonal_mem :
    ∃ W : Set (AdeleRing K), IsCompact W ∧ ∀ a : AdeleRing K, ∃ x : K, a - diagonal x ∈ W := by
  sorry

/-- **The adelic Minkowski lemma** (README §3.3). -/
theorem exists_ne_zero_forall_normAbs_le [∀ v : Place K, LocallyCompactSpace v.Completion] :
    ∃ C : ℝ≥0, ∀ a : IdeleGroup K, C < ideleNorm a →
      ∃ x : K, x ≠ 0 ∧ ∀ v : Place K,
        v.normAbs x ≤ v.normAbsCompletion ((a : AdeleRing K) v) := by
  sorry

/-- **Strong approximation** (README §3.3), explicit form: away from one place `v₀`, an element
of `K` approximates given targets at finitely many places and is integral elsewhere. -/
theorem exists_forall_norm_sub_lt_and_mem_integerSubring (v₀ : Place K) (S : Finset (Place K))
    (hS : v₀ ∉ S) (y : ∀ v : Place K, v.Completion) {ε : ℝ} (hε : 0 < ε) :
    ∃ x : K, (∀ v ∈ S, ‖algebraMap K v.Completion x - y v‖ < ε) ∧
      ∀ v : Place K, v ∉ S → v ≠ v₀ → algebraMap K v.Completion x ∈ v.integerSubring := by
  sorry

/-- **Compactness of the idele classes of norm one** (README §3.4), in the form: a compact set
of ideles meets every class of norm one. -/
theorem exists_isCompact_forall_normOne_exists_principalIdele_mul_mem
    [∀ v : Place K, LocallyCompactSpace v.Completion] :
    ∃ W : Set (IdeleGroup K), IsCompact W ∧
      ∀ a : IdeleGroup K, ideleNorm a = 1 → ∃ x : Kˣ, principalIdele x * a ∈ W := by
  sorry

/-- README §3.5: a Dedekind domain whose fraction field is a global field has finite class
group. -/
theorem IsGlobalField.finite_classGroup (A : Type*) [CommRing A] [IsDedekindDomain A]
    [Algebra A K] [IsFractionRing A K] : Finite (ClassGroup A) := by
  sorry

/-- The ring `O_S` of `S`-integers (README, Conventions): the elements of `K` that lie in `B_v`
at every place `v` outside `S`. -/
def sIntegers (S : Finset (Place K)) : Subring K :=
  ⨅ (v : Place K) (_ : v ∉ S), v.integerSubring.comap (algebraMap K v.Completion)

/-- **The `S`-unit theorem** (README §3.5): for a finite nonempty set `S` of places containing
the archimedean ones, the unit group of `O_S` is finitely generated of rank `|S| − 1`. -/
theorem sUnits_rank (S : Finset (Place K)) (hS : S.Nonempty)
    (harch : ∀ v : Place K, v.IsArchimedean → v ∈ S) :
    Module.Finite ℤ (Additive (sIntegers S)ˣ) ∧
      Module.finrank ℤ (Additive (sIntegers S)ˣ) = S.card - 1 := by
  sorry

end Arithmetic

/-! ## Layer 4: duality and measures -/

section Duality

variable {K : Type u} [Field K] [IsGlobalField K]

/-- README §4.1: there is a nontrivial continuous character of `𝔸_K` trivial on `K`. -/
theorem exists_addChar_adeleRing :
    ∃ ψ : AddChar (AdeleRing K) Circle,
      Continuous ψ ∧ (∃ a, ψ a ≠ 1) ∧ ∀ x : K, ψ (diagonal x) = 1 := by
  sorry

/-- **Self-duality of the adele ring** (README §4.1): for a nontrivial continuous character `ψ`
trivial on `K`, the map `a ↦ (x ↦ ψ (a * x))` is an isomorphism of topological groups from `𝔸_K`
onto its Pontryagin dual, and the character `x ↦ ψ (a * x)` is trivial on `K` exactly when `a`
lies in `K`. -/
theorem adeleRing_selfDual (ψ : AddChar (AdeleRing K) Circle) (hψ : Continuous ψ)
    (hψ₁ : ∃ a, ψ a ≠ 1) (hψK : ∀ x : K, ψ (diagonal x) = 1) :
    ∃ e : Multiplicative (AdeleRing K) ≃ₜ* PontryaginDual (Multiplicative (AdeleRing K)),
      (∀ a x : AdeleRing K, e (Multiplicative.ofAdd a) (Multiplicative.ofAdd x) = ψ (a * x)) ∧
      ∀ a : AdeleRing K,
        (∀ x : K, ψ (a * diagonal x) = 1) ↔ a ∈ (diagonal (K := K)).range := by
  sorry

end Duality

end TauCetiRoadmap.GlobalFields
