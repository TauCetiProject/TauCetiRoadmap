module

import Mathlib
import TauCeti.Algebra.Order.Group.ConvexSubgroup

/-!
# The defect of valued fields: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few simple
definitions needed to state them.

A valued field is a field `K` with a Mathlib `ValuationSubring K`, written `V`. An extension of
valued fields is a field extension `L/K` with a valuation subring `W` of `L` such that
`W.comap (algebraMap K L) = V`. The ramification index, residue degree and initial index of `W`
over `V` are computed from `W` alone, through the valuation `restrictValuation K W` that `W`
induces on `K`: its valuation subring is `W.comap (algebraMap K L)` and `W.valuation` extends it,
so that Mathlib's `Valuation.HasExtension` supplies the map of residue fields. The residue
characteristic exponent is `ringExpChar` of the residue field. For a valuation subring `U` of an
algebraic closure `Ω` of `K`, the henselization of `K` at `U` is the decomposition field: the
elements of the separable closure of `K` in `Ω` fixed by the stabilizer of `U` (Kuhlmann,
*Elimination of ramification I*, §1); the absolute inertia field is the analogous fixed field
of the inertia subgroup. Values are multiplicative, as in Mathlib: an element of a valuation
ring has value at most `1`, so the README's additive inequalities appear reversed.

Headline theorems stated below:

* the degree formula: the degree of a finite extension is the sum, over the prolongations, of the
  local degrees over the henselizations (Layer 1);
* Ostrowski's lemma: the defect of a finite extension at a prolongation is a power of the residue
  characteristic exponent (Layer 1); with the degree formula it gives Ostrowski's defect formula
  `[L : K] = Σ dᵢeᵢfᵢ`;
* a valued field is defectless exactly when its henselization is (Layer 2);
* a henselian defectless field is algebraically maximal (Layer 2);
* Kuhlmann's characterization: in positive characteristic, a valued field is henselian and
  defectless exactly when it is separable-algebraically maximal and inseparably defectless
  (Layer 5);
* an Artin–Schreier defect extension is independent exactly when its distance is the lower
  edge of a proper convex subgroup `H` of `Γ_K`, stated through the equivalent description of
  the set `v(ϑ − K)` as the elements of `Γ_K` below `H`, with `Γ_K/H` having no least positive
  element (Layer 5);
* a henselian field is a tame field exactly when it is algebraically maximal with `p`-divisible
  value group and perfect residue field (Layer 6);
* over a deeply ramified field, a Galois defect extension of prime degree always has
  independent defect (Layer 7);
* the generalized stability theorem, with its inseparable and separable forms, and inertial
  generation (Layer 8);
* henselian rationality of immediate function fields of transcendence degree one over a tame
  field (Layer 9);
* the finiteness criterion for the integral closure of a valuation ring and the criterion for
  essential finite generation of an extension of valuation rings (Layer 10).

Every headline theorem of the README is statable at the pins and is stated here; Ostrowski's
defect formula is carried by `finrank_eq_finsum_relfinrank_henselization` together with
`exists_relfinrank_henselization_sup_eq`.
-/

namespace TauCetiRoadmap.DefectOfValuedFields

open IsLocalRing IntermediateField

/-! ## Layer 0: invariants of an extension of valued fields -/

/-- The valuation that a valuation subring `W` of an extension field `L` induces on `K`: the
restriction of `W.valuation` along `algebraMap K L`. Its valuation subring is
`W.comap (algebraMap K L)`. -/
noncomputable abbrev restrictValuation (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) : Valuation K W.ValueGroup :=
  W.valuation.comap (algebraMap K L)

/-- The valuation of `W` extends the valuation it induces on `K`; this supplies the algebra
structures on the valuation rings and on the residue fields. -/
instance (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L] (W : ValuationSubring L) :
    (restrictValuation K W).HasExtension W.valuation :=
  ⟨.refl⟩

/-- The value group `Γ_K` of `K` inside the value group `Γ_L` of `W`: the subgroup of
`W.ValueGroupˣ` formed by the values of the nonzero elements of `K`. -/
noncomputable abbrev baseValueGroup (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) : Subgroup W.ValueGroupˣ :=
  MonoidWithZeroHom.valueGroup (restrictValuation K W : K →*₀ W.ValueGroup)

/-- The ramification index `e(W/V) = (Γ_L : Γ_K)`, zero when the index is infinite
(Kuhlmann 2010, Illinois J. Math., (1.2); Cutkosky–Novacoski §1). -/
noncomputable def ramificationIndex (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) : ℕ :=
  (baseValueGroup K W).index

/-- The residue degree `f(W/V) = [κ_L : κ_K]`, zero when the residue extension is infinite. -/
noncomputable def residueDegree (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) : ℕ :=
  Module.finrank (ResidueField (restrictValuation K W).valuationSubring)
    (ResidueField W.valuation.valuationSubring)

/-- The initial index `ε(W/V)`: the number of values `γ` of `L` with `0 ≤ γ` below every
positive value of `K`, in additive notation; multiplicatively, `γ ≤ 1` and `α < γ` for every
value `α < 1` of `K` (Cutkosky–Novacoski §1; Endler, *Valuation theory*, §18). -/
noncomputable def initialIndex (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) : ℕ :=
  Nat.card {γ : W.ValueGroupˣ // γ ≤ 1 ∧ ∀ α ∈ baseValueGroup K W, α < 1 → α < γ}

/-- An extension of valued fields is immediate when it induces bijections of value groups and
of residue fields: `e = f = 1`. -/
def IsImmediate (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) : Prop :=
  ramificationIndex K W = 1 ∧ residueDegree K W = 1

/-- An extension `L/K` is unibranched for `V` when `V` has at most one prolongation to `L`; for
an algebraic extension a prolongation exists, so it has exactly one. -/
def IsUnibranched {K : Type*} [Field K] (V : ValuationSubring K) (L : Type*) [Field L]
    [Algebra K L] : Prop :=
  ∀ W₁ W₂ : ValuationSubring L, W₁.comap (algebraMap K L) = V →
    W₂.comap (algebraMap K L) = V → W₁ = W₂

/-! ## Layer 1: the fundamental inequality and the defect -/

/-- The henselization of `K` at a valuation subring `U` of an algebraic closure `Ω` of `K`: the
decomposition field of `U`, the elements of the separable closure of `K` in `Ω` fixed by every
`K`-automorphism of `Ω` that stabilizes `U` (Kuhlmann, *Elimination of ramification I*, §1). -/
noncomputable def henselization (K : Type*) {Ω : Type*} [Field K] [Field Ω] [Algebra K Ω]
    (U : ValuationSubring Ω) : IntermediateField K Ω :=
  separableClosure K Ω ⊓ IntermediateField.fixedField (U.decompositionSubgroup K)

/-- The absolute inertia field of `K` at a valuation subring `U` of an algebraic closure `Ω` of
`K`: the elements of the separable closure of `K` in `Ω` fixed by the inertia subgroup of `U`
(Knaf–Kuhlmann 2005, §3). -/
noncomputable def inertiaField (K : Type*) {Ω : Type*} [Field K] [Field Ω] [Algebra K Ω]
    (U : ValuationSubring Ω) : IntermediateField K Ω :=
  separableClosure K Ω ⊓
    IntermediateField.fixedField ((U.inertiaSubgroup K).map (U.decompositionSubgroup K).subtype)

/-- **The degree formula.** Let `L ⊆ Kᵃ` be finite over `K` and choose, for each prolongation `W`
of `V` to `L`, a valuation subring `U W` of `Kᵃ` restricting to `W`. Then `[L : K]` is the sum over
the prolongations of the local degrees `[L·Kʰ : Kʰ]`, with `Kʰ` the henselization of `K` at `U W`;
each term does not depend on the choice of `U W`. With Ostrowski's lemma at each `U W` this is
Ostrowski's defect formula `[L : K] = Σ dᵢeᵢfᵢ` (Kuhlmann 2010, Illinois J. Math., (1.2);
Kuhlmann–Naseem (9), (10); Endler, *Valuation theory*, (17.5)). -/
theorem finrank_eq_finsum_relfinrank_henselization {K : Type*} [Field K] (V : ValuationSubring K)
    (L : IntermediateField K (AlgebraicClosure K)) [FiniteDimensional K L]
    (U : {W : ValuationSubring L // W.comap (algebraMap K L) = V} →
      ValuationSubring (AlgebraicClosure K))
    (hU : ∀ W, (U W).comap (algebraMap L (AlgebraicClosure K)) = W.1) :
    Module.finrank K L =
      ∑ᶠ W : {W : ValuationSubring L // W.comap (algebraMap K L) = V},
        (henselization K (U W)).relfinrank (henselization K (U W) ⊔ L) := by
  sorry

/-- **Ostrowski's lemma.** Let `U` be a valuation subring of `Kᵃ` and `L ⊆ Kᵃ` an extension of
`K` with `[L·Kʰ : Kʰ]` finite (an h-finite extension, for instance a finite one), with the
prolongation `W = U ∩ L` of `V = U ∩ K`. The degree `[L·Kʰ : Kʰ]` over the henselization is
`pⁿ·e(W/V)·f(W/V)` for some `n`, where `p` is the residue characteristic exponent: the defect
`d(W/V) = [L·Kʰ : Kʰ]/(e·f)` is a power of `p`, and `1` in residue characteristic zero
(Kuhlmann, *The defect*, (2.1); Kuhlmann–Naseem §2.2; Zariski–Samuel II, Chapter VI, Corollary
to Theorem 25). -/
theorem exists_relfinrank_henselization_sup_eq {K : Type*} [Field K]
    (U : ValuationSubring (AlgebraicClosure K)) (L : IntermediateField K (AlgebraicClosure K))
    (hL : (henselization K U).relfinrank (henselization K U ⊔ L) ≠ 0) :
    ∃ n : ℕ, (henselization K U).relfinrank (henselization K U ⊔ L) =
      ringExpChar (ResidueField (U.comap (algebraMap K (AlgebraicClosure K)))) ^ n *
        ramificationIndex K (U.comap (algebraMap L (AlgebraicClosure K))) *
        residueDegree K (U.comap (algebraMap L (AlgebraicClosure K))) := by
  sorry

/-- `K` is defectless in `L` for `V` when equality holds in the fundamental inequality:
`Σ e(W/V)·f(W/V) = [L : K]`, the sum over the prolongations `W` of `V` to `L`. It is meant
for finite `L`, which has finitely many prolongations. -/
def IsDefectlessIn {K : Type*} [Field K] (V : ValuationSubring K) (L : Type*) [Field L]
    [Algebra K L] : Prop :=
  ∑ᶠ W : {W : ValuationSubring L // W.comap (algebraMap K L) = V},
      ramificationIndex K W.1 * residueDegree K W.1 = Module.finrank K L

/-! ## Layer 2: defectless fields -/

/-- `(K, V)` is a defectless field when `K` is defectless in every finite extension; no
henselian hypothesis is included (Kuhlmann 2010, Illinois J. Math., §1). -/
def IsDefectlessField {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  ∀ L : IntermediateField K (AlgebraicClosure K), FiniteDimensional K L → IsDefectlessIn V L

/-- `(K, V)` is separably defectless when `K` is defectless in every finite separable
extension. -/
def IsSeparablyDefectlessField {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  ∀ L : IntermediateField K (AlgebraicClosure K), FiniteDimensional K L →
    Algebra.IsSeparable K L → IsDefectlessIn V L

/-- `(K, V)` is inseparably defectless when `K` is defectless in every finite purely
inseparable extension. -/
def IsInseparablyDefectlessField {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  ∀ L : IntermediateField K (AlgebraicClosure K), FiniteDimensional K L →
    IsPurelyInseparable K L → IsDefectlessIn V L

/-- `(K, V)` is algebraically maximal when it has no proper immediate algebraic extension
(the notion of AxKochenErshov §2.3); equivalently, no proper finite immediate one. -/
def IsAlgebraicallyMaximal {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  ∀ L : IntermediateField K (AlgebraicClosure K), FiniteDimensional K L →
    ∀ W : ValuationSubring L, W.comap (algebraMap K L) = V → IsImmediate K W → L = ⊥

/-- `(K, V)` is separable-algebraically maximal when it has no proper immediate
separable-algebraic extension (Kuhlmann 2010, Illinois J. Math., §1). -/
def IsSeparableAlgebraicallyMaximal {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  ∀ L : IntermediateField K (AlgebraicClosure K), FiniteDimensional K L →
    Algebra.IsSeparable K L →
    ∀ W : ValuationSubring L, W.comap (algebraMap K L) = V → IsImmediate K W → L = ⊥

/-- **The henselization criterion.** A valued field `(K, V)` is a defectless field exactly when
its henselization `Kʰ`, at any prolongation `U` of `V` to `Kᵃ` and with the valuation ring
`U ∩ Kʰ`, is (Kuhlmann 2010, Illinois J. Math., Theorem 1.1; Kuhlmann 2010, Trans. AMS,
Theorem 2.14; Knaf–Kuhlmann 2005, Lemma 3.2). -/
theorem isDefectlessField_iff_henselization {K : Type*} [Field K] (V : ValuationSubring K)
    (U : ValuationSubring (AlgebraicClosure K)) (hU : U.comap (algebraMap K _) = V) :
    IsDefectlessField V ↔
      IsDefectlessField (U.comap (algebraMap (henselization K U) (AlgebraicClosure K))) := by
  sorry

/-- **Henselian defectless fields are algebraically maximal** (Knaf–Kuhlmann 2005,
Corollary 3.3; Kuhlmann's book draft, Corollary 11.31). -/
theorem IsDefectlessField.isAlgebraicallyMaximal {K : Type*} [Field K] {V : ValuationSubring K}
    [HenselianLocalRing V] (h : IsDefectlessField V) : IsAlgebraicallyMaximal V := by
  sorry

/-! ## Layer 5: defect extensions of prime degree -/

/-- An Artin–Schreier defect extension `K(ϑ)/K` of characteristic `p`, with `U` a valuation
subring of `Kᵃ`, is dependent when there is an immediate purely inseparable extension `K(η)/K`
of degree `p` with `η ∼_K ϑ`. Both extensions being immediate, `η ∼_K ϑ` says that `v(ϑ − η)`
exceeds every value `v(ϑ − c)`, `c ∈ K`; multiplicatively, `U.valuation (ϑ - η)` lies below
them (Kuhlmann 2010, Illinois J. Math., §4.1). -/
def IsDependentArtinSchreier {K : Type*} [Field K] (p : ℕ)
    (U : ValuationSubring (AlgebraicClosure K)) (ϑ : AlgebraicClosure K) : Prop :=
  ∃ η : AlgebraicClosure K, η ^ p ∈ (⊥ : IntermediateField K (AlgebraicClosure K)) ∧
    η ∉ (⊥ : IntermediateField K (AlgebraicClosure K)) ∧
    IsImmediate K (U.comap (algebraMap K⟮η⟯ (AlgebraicClosure K))) ∧
    ∀ c : K, U.valuation (ϑ - η) < U.valuation (ϑ - algebraMap K _ c)

/-- **Independent Artin–Schreier defect.** Let `K` have characteristic `p > 0`, `U` a
valuation subring of `Kᵃ` over `V`, and `ϑ ∈ Kᵃ ∖ K` with `ϑᵖ − ϑ ∈ K` such that `K(ϑ)/K` is
unibranched and immediate, an Artin–Schreier defect extension. It is independent exactly when
there is a proper convex subgroup `H` of `Γ_K` such that `Γ_K/H` has no least positive element
and `v(ϑ − K)` is the set of elements of `Γ_K` below `H`; multiplicatively, `v(ϑ − K)` is the set
of elements above `H`, and every `α < H` has some `β < H` with `α < β·h` for all `h ∈ H`. This
is the statement that the distance of the extension is `H⁻`; without the condition on `Γ_K/H`
the set description admits dependent extensions (Kuhlmann 2010, Illinois J. Math., Proposition
4.2 and Lemma 2.14; Kuhlmann–Rzepka 2023, Lemma 2.1 and Proposition 3.7). -/
theorem not_isDependentArtinSchreier_iff {K : Type*} [Field K] (p : ℕ) [Fact p.Prime]
    [CharP K p] (V : ValuationSubring K) (U : ValuationSubring (AlgebraicClosure K))
    (hU : U.comap (algebraMap K _) = V) (ϑ : AlgebraicClosure K)
    (hAS : ϑ ^ p - ϑ ∈ (⊥ : IntermediateField K (AlgebraicClosure K)))
    (hϑ : ϑ ∉ (⊥ : IntermediateField K (AlgebraicClosure K)))
    (huni : IsUnibranched V K⟮ϑ⟯)
    (himm : IsImmediate K (U.comap (algebraMap K⟮ϑ⟯ (AlgebraicClosure K)))) :
    ¬ IsDependentArtinSchreier p U ϑ ↔
      ∃ H : TauCeti.ConvexSubgroup (baseValueGroup K U), (∃ γ, γ ∉ H) ∧
        (∀ α : baseValueGroup K U, (∀ h ∈ H, α < h) →
          ∃ β : baseValueGroup K U, (∀ h ∈ H, β < h) ∧ ∀ h ∈ H, α < β * h) ∧
        Set.range (fun c : K => U.valuation (ϑ - algebraMap K _ c)) =
          {x | ∃ α : baseValueGroup K U, ((α : U.ValueGroupˣ) : U.ValueGroup) = x ∧
            ∀ h ∈ H, h < α} := by
  sorry

/-- **Kuhlmann's characterization of henselian defectless fields.** A valued field of
characteristic `p > 0` is henselian and defectless exactly when it is
separable-algebraically maximal and inseparably defectless (Kuhlmann 2010, Illinois J. Math.,
Theorem 1.2). -/
theorem henselianLocalRing_and_isDefectlessField_iff {K : Type*} [Field K] (p : ℕ)
    [Fact p.Prime] [CharP K p] (V : ValuationSubring K) :
    (HenselianLocalRing V ∧ IsDefectlessField V) ↔
      (IsSeparableAlgebraicallyMaximal V ∧ IsInseparablyDefectlessField V) := by
  sorry

/-- A Galois defect extension `(L, W)/(K, V)` of prime degree has independent defect, for a
nontrivial automorphism `σ`, when the set `Σ_σ` of the values `v((σg − g)/g)`, `g ∈ Lˣ`,
`σg ≠ g`, is the set of elements of `Γ_K` above a proper convex subgroup `H` of `Γ_K` such that
`Γ_K/H` has no least positive element; multiplicatively, `Σ_σ` lies below `H`, and every
`α < H` has some `β < H` with `α < β·h` for all `h ∈ H` (Kuhlmann–Rzepka 2023, §1, (3)). -/
def HasIndependentDefect (K : Type*) {L : Type*} [Field K] [Field L] [Algebra K L]
    (W : ValuationSubring L) (σ : L ≃ₐ[K] L) : Prop :=
  ∃ H : TauCeti.ConvexSubgroup (baseValueGroup K W), (∃ γ, γ ∉ H) ∧
    (∀ α : baseValueGroup K W, (∀ h ∈ H, α < h) →
      ∃ β : baseValueGroup K W, (∀ h ∈ H, β < h) ∧ ∀ h ∈ H, α < β * h) ∧
    {x | ∃ g : L, g ≠ 0 ∧ σ g ≠ g ∧ W.valuation ((σ g - g) / g) = x} =
      {x | ∃ α : baseValueGroup K W, ((α : W.ValueGroupˣ) : W.ValueGroup) = x ∧
        ∀ h ∈ H, α < h}

/-! ## Layer 6: tame fields and the defect -/

/-- A tame valued field in the sense of the defect literature: a henselian field every finite
extension `E` of which is tame, that is, `p ∤ e`, the residue extension is separable, and
`[E : K] = e·f`, with `p` the residue characteristic exponent (Kuhlmann 2016, §1). It is
henselian by definition and agrees with `IsTameField` of LocalFieldsRamificationPartII on
henselian fields. -/
def IsTameValuedField {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  HenselianLocalRing V ∧
    ∀ E : IntermediateField K (AlgebraicClosure K), FiniteDimensional K E →
      ∀ W : ValuationSubring E, W.comap (algebraMap K E) = V →
        (ramificationIndex K W).Coprime (ringExpChar (ResidueField V)) ∧
        Algebra.IsSeparable (ResidueField (restrictValuation K W).valuationSubring)
          (ResidueField W.valuation.valuationSubring) ∧
        Module.finrank K E = ramificationIndex K W * residueDegree K W

/-- **Kuhlmann's characterization of tame fields.** A henselian field is a tame field exactly
when it is algebraically maximal, its value group is `p`-divisible and its residue field is
perfect, `p` the residue characteristic exponent (Kuhlmann 2016, Theorem 3.2). -/
theorem isTameValuedField_iff {K : Type*} [Field K] (V : ValuationSubring K)
    [HenselianLocalRing V] :
    IsTameValuedField V ↔
      IsAlgebraicallyMaximal V ∧
        (∀ γ : V.ValueGroupˣ, ∃ δ : V.ValueGroupˣ, δ ^ ringExpChar (ResidueField V) = γ) ∧
        PerfectField (ResidueField V) := by
  sorry

/-! ## Layer 7: independent defect fields and deeply ramified fields -/

/-- `(K, V)` is deeply ramified when the module of Kähler differentials of the valuation ring of
the separable closure `Kˢ`, at a prolongation of `V`, over `V` vanishes (Gabber–Ramero,
*Almost ring theory*, Definition 6.6.1). -/
def IsDeeplyRamified {K : Type*} [Field K] (V : ValuationSubring K) : Prop :=
  ∃ U : ValuationSubring (separableClosure K (AlgebraicClosure K)),
    U.comap (algebraMap K _) = V ∧
      Subsingleton (Ω[U.valuation.valuationSubring⁄(restrictValuation K U).valuationSubring])

/-- **Deeply ramified fields have only independent defect.** Over a deeply ramified field, a
Galois defect extension of prime degree always has independent defect: if `L/K` is Galois of prime
degree, unibranched and immediate for `V`, and `σ` is a nontrivial automorphism, then `Σ_σ` is
as in `HasIndependentDefect` (Cutkosky–Kuhlmann–Rzepka, Theorem 1.3; Kuhlmann–Rzepka 2023,
Theorem 1.10). -/
theorem hasIndependentDefect_of_isDeeplyRamified {K : Type*} [Field K]
    {V : ValuationSubring K} (hV : IsDeeplyRamified V)
    (L : IntermediateField K (AlgebraicClosure K)) [IsGalois K L]
    (hL : (Module.finrank K L).Prime) (huni : IsUnibranched V L) (W : ValuationSubring L)
    (hW : W.comap (algebraMap K L) = V) (himm : IsImmediate K W) (σ : L ≃ₐ[K] L)
    (hσ : σ ≠ 1) :
    HasIndependentDefect K W σ := by
  sorry

/-! ## Layer 8: valued function fields without transcendence defect -/

/-- An extension `(F, W)/(K, V)` is without transcendence defect when
`trdeg(F/K) = rr(Γ_F/Γ_K) + trdeg(κ_F/κ_K)`, the rational rank being the rank over `ℤ` of the
quotient of value groups (Kuhlmann 2010, Trans. AMS, (1.2)). -/
def IsWithoutTranscendenceDefect (K : Type*) {F : Type*} [Field K] [Field F] [Algebra K F]
    (W : ValuationSubring F) : Prop :=
  Algebra.trdeg K F =
    Module.rank ℤ (Additive (W.ValueGroupˣ ⧸ baseValueGroup K W)) +
      Algebra.trdeg (ResidueField (restrictValuation K W).valuationSubring)
        (ResidueField W.valuation.valuationSubring)

/-- **The generalized stability theorem.** If `(F, W)/(K, V)` is a valued function field (a
finitely generated field extension) without transcendence defect and `(K, V)` is a defectless
field, then `(F, W)` is a defectless field (Kuhlmann 2010, Trans. AMS, Theorem 1.1;
Knaf–Kuhlmann 2005, Theorem 3.1). -/
theorem isDefectlessField_of_isWithoutTranscendenceDefect {K F : Type*} [Field K] [Field F]
    [Algebra K F] (W : ValuationSubring F) (hfg : (⊤ : IntermediateField K F).FG)
    (htd : IsWithoutTranscendenceDefect K W)
    (hK : IsDefectlessField (W.comap (algebraMap K F))) :
    IsDefectlessField W := by
  sorry

/-- **The generalized stability theorem, inseparable form** (Kuhlmann 2010, Trans. AMS,
Theorem 1.1). -/
theorem isInseparablyDefectlessField_of_isWithoutTranscendenceDefect {K F : Type*} [Field K]
    [Field F] [Algebra K F] (W : ValuationSubring F) (hfg : (⊤ : IntermediateField K F).FG)
    (htd : IsWithoutTranscendenceDefect K W)
    (hK : IsInseparablyDefectlessField (W.comap (algebraMap K F))) :
    IsInseparablyDefectlessField W := by
  sorry

/-- **The generalized stability theorem, separable form.** If moreover `Γ_K` is cofinal in
`Γ_F`, separable defectlessness passes from `K` to `F` (Kuhlmann 2010, Trans. AMS,
Theorem 1.1). -/
theorem isSeparablyDefectlessField_of_isWithoutTranscendenceDefect {K F : Type*} [Field K]
    [Field F] [Algebra K F] (W : ValuationSubring F) (hfg : (⊤ : IntermediateField K F).FG)
    (htd : IsWithoutTranscendenceDefect K W)
    (hcof : ∀ γ : W.ValueGroupˣ, ∃ α ∈ baseValueGroup K W, α ≤ γ)
    (hK : IsSeparablyDefectlessField (W.comap (algebraMap K F))) :
    IsSeparablyDefectlessField W := by
  sorry

/-- A transcendence basis `T = {x₁, …, x_ρ, y₁, …, y_τ}` of `F/K`, with the `yⱼ` in the valuation
ring of `W`, such that `Γ_F = Γ_K ⊕ ℤv(x₁) ⊕ … ⊕ ℤv(x_ρ)` and the residues of the `yⱼ` form a
separating transcendence basis of `κ_F/κ_K`. Such a basis is a standard valuation transcendence
basis (Knaf–Kuhlmann 2005, Theorem 3.4 a), b)). -/
def IsEliminatingBasis (K : Type*) {F : Type*} [Field K] [Field F] [Algebra K F]
    (W : ValuationSubring F) {ρ τ : ℕ} (x : Fin ρ → F) (y : Fin τ → W.valuation.valuationSubring) :
    Prop :=
  IsTranscendenceBasis K (Sum.elim x fun j => (y j : F)) ∧
    (∀ γ : W.ValueGroupˣ, ∃! αn : baseValueGroup K W × (Fin ρ → ℤ),
      (γ : W.ValueGroup) =
        ((αn.1 : W.ValueGroupˣ) : W.ValueGroup) * ∏ i, W.valuation (x i) ^ αn.2 i) ∧
    IsTranscendenceBasis (ResidueField (restrictValuation K W).valuationSubring)
      (fun j => residue W.valuation.valuationSubring (y j)) ∧
    Algebra.IsSeparable
      (IntermediateField.adjoin (ResidueField (restrictValuation K W).valuationSubring)
        (Set.range fun j => residue W.valuation.valuationSubring (y j)))
      (ResidueField W.valuation.valuationSubring)

/-- **Inertial generation.** Let `(F, W)/(K, V)` be a valued function field without
transcendence defect over a defectless field, with `κ_F/κ_K` separable and `Γ_F/Γ_K`
torsion-free. Then `F` has a transcendence basis `T` as in `IsEliminatingBasis`, and for every
such `T` and every prolongation `U` of `W` to `Fᵃ`, `F` lies in the absolute inertia field of
`K(T)` at `U`, so that `Fʰ/K(T)ʰ` is unramified (Knaf–Kuhlmann 2005, Theorem 3.4; Kuhlmann
2010, Trans. AMS, Theorem 1.3). -/
theorem exists_isEliminatingBasis_and_forall_mem_inertiaField {K F : Type*} [Field K]
    [Field F] [Algebra K F] (W : ValuationSubring F) (hfg : (⊤ : IntermediateField K F).FG)
    (htd : IsWithoutTranscendenceDefect K W)
    (hK : IsDefectlessField (W.comap (algebraMap K F)))
    (hsep : Algebra.IsTranscendentalSeparable
      (ResidueField (restrictValuation K W).valuationSubring)
      (ResidueField W.valuation.valuationSubring))
    (htf : ∀ γ : W.ValueGroupˣ, ∀ n : ℕ, 0 < n → γ ^ n ∈ baseValueGroup K W →
      γ ∈ baseValueGroup K W) :
    (∃ (ρ τ : ℕ) (x : Fin ρ → F) (y : Fin τ → W.valuation.valuationSubring),
        IsEliminatingBasis K W x y) ∧
      ∀ (ρ τ : ℕ) (x : Fin ρ → F) (y : Fin τ → W.valuation.valuationSubring),
        IsEliminatingBasis K W x y →
        ∀ U : ValuationSubring (AlgebraicClosure F),
          U.comap (algebraMap F (AlgebraicClosure F)) = W → ∀ z : F,
            algebraMap F (AlgebraicClosure F) z ∈
              inertiaField (IntermediateField.adjoin K (Set.range (Sum.elim x fun j => (y j : F))))
                U := by
  sorry

/-! ## Layer 9: henselian rationality of immediate function fields -/

/-- **Henselian rationality over tame fields.** Let `(K, V)` be a tame field and `(F, W)/(K, V)`
an immediate valued function field of transcendence degree one. Then there is `x ∈ F` such that
`F` lies in the henselization of `K(x)` at every prolongation `U` of `W` to `Fᵃ`: `Fʰ = K(x)ʰ`
(Kuhlmann 2019, *Elimination of ramification II*, Theorem 1.2). -/
theorem exists_forall_mem_henselization_of_isTameValuedField {K F : Type*} [Field K] [Field F]
    [Algebra K F] (W : ValuationSubring F) (hK : IsTameValuedField (W.comap (algebraMap K F)))
    (hfg : (⊤ : IntermediateField K F).FG) (htr : Algebra.trdeg K F = 1)
    (himm : IsImmediate K W) :
    ∃ x : F, ∀ U : ValuationSubring (AlgebraicClosure F),
      U.comap (algebraMap F (AlgebraicClosure F)) = W →
        ∀ z : F, algebraMap F (AlgebraicClosure F) z ∈ henselization K⟮x⟯ U := by
  sorry

/-! ## Layer 10: the defect and integral closures of valuation rings -/

/-- **Finiteness of the integral closure.** For a finite extension `L/K` and a valuation ring
`V` of `K`, the integral closure of `V` in `L` is a finite `V`-module exactly when `K` is
defectless in `L` and the initial index of every prolongation equals its ramification index
(Endler, *Valuation theory*, Theorem 18.6; Cutkosky–Novacoski, Theorem 2.1). -/
theorem module_finite_integralClosure_iff {K L : Type*} [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] (V : ValuationSubring K) :
    Module.Finite V (integralClosure V L) ↔
      IsDefectlessIn V L ∧ ∀ W : ValuationSubring L, W.comap (algebraMap K L) = V →
        initialIndex K W = ramificationIndex K W := by
  sorry

/-- **Essential finite generation.** Let `U` be a valuation subring of `Kᵃ`, `L ⊆ Kᵃ` finite
over `K`, `W = U ∩ L` and `V = U ∩ K`. Then `W` is a localization of a finitely generated
`V`-algebra exactly when `[L·Kʰ : Kʰ] = e(W/V)·f(W/V)` (the defect is `1`) and
`ε(W/V) = e(W/V)` (Datta 2023, Theorem 1.2; Cutkosky–Novacoski, Theorem 4.1). -/
theorem essFiniteType_iff {K : Type*} [Field K] (U : ValuationSubring (AlgebraicClosure K))
    (L : IntermediateField K (AlgebraicClosure K)) [FiniteDimensional K L] :
    Algebra.EssFiniteType
        (restrictValuation K (U.comap (algebraMap L (AlgebraicClosure K)))).valuationSubring
        (U.comap (algebraMap L (AlgebraicClosure K))).valuation.valuationSubring ↔
      (henselization K U).relfinrank (henselization K U ⊔ L) =
          ramificationIndex K (U.comap (algebraMap L (AlgebraicClosure K))) *
            residueDegree K (U.comap (algebraMap L (AlgebraicClosure K))) ∧
        initialIndex K (U.comap (algebraMap L (AlgebraicClosure K))) =
          ramificationIndex K (U.comap (algebraMap L (AlgebraicClosure K))) := by
  sorry

end TauCetiRoadmap.DefectOfValuedFields

/-- A finite family `x` of a field `K` of characteristic `p` is a *valuation p-basis* for a valuation
subring `V` (README 8.5): its p-monomials `∏ i, x i ^ e i`, `0 ≤ e i < p`, form a basis of `K` over the
subfield `K^p` of `p`-th powers, and a valuation basis: the valuation of every term `c_e^p · x^e` is at
most that of the sum `Σ_e c_e^p · x^e`. -/
def TauCetiRoadmap.DefectOfValuedFields.IsValuationPBasis (p : ℕ) [Fact p.Prime] {K : Type*}
    [Field K] [CharP K p] (V : ValuationSubring K) {N : ℕ} (x : Fin N → K) : Prop :=
  LinearIndependent (frobenius K p).fieldRange (fun e : Fin N → Fin p ↦ ∏ i, x i ^ (e i : ℕ)) ∧
    Submodule.span (frobenius K p).fieldRange
        (Set.range fun e : Fin N → Fin p ↦ ∏ i, x i ^ (e i : ℕ)) = ⊤ ∧
    ∀ (c : (Fin N → Fin p) → K) (e : Fin N → Fin p),
      V.valuation (c e ^ p * ∏ i, x i ^ (e i : ℕ)) ≤
        V.valuation (∑ e', c e' ^ p * ∏ i, x i ^ (e' i : ℕ))

/-- **Valuation p-bases and transcendence defect** (README 8.5(b)). Let `k` be a perfect field of
characteristic `p`, `K/k` finitely generated and `V ⊇ k` a valuation subring of `K`. Then `K` has a
valuation p-basis for `V` exactly when `(K, V)/(k, trivial)` is without transcendence defect, and every
valuation p-basis has `trdeg(K/k)` members. -/
theorem TauCetiRoadmap.DefectOfValuedFields.exists_isValuationPBasis_iff (p : ℕ) [Fact p.Prime]
    (k : Type*) {K : Type*} [Field k] [PerfectField k] [Field K] [CharP K p] [Algebra k K]
    [Algebra.EssFiniteType k K] (V : ValuationSubring K) (hV : ∀ a : k, algebraMap k K a ∈ V) :
    ((∃ (N : ℕ) (x : Fin N → K), TauCetiRoadmap.DefectOfValuedFields.IsValuationPBasis p V x) ↔
        TauCetiRoadmap.DefectOfValuedFields.IsWithoutTranscendenceDefect k V) ∧
      ∀ (N : ℕ) (x : Fin N → K), TauCetiRoadmap.DefectOfValuedFields.IsValuationPBasis p V x →
        (N : Cardinal) = Algebra.trdeg k K := by
  sorry
