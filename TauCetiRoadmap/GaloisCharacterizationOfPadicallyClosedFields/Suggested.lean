module

public import Mathlib
public import TauCeti.Topology.Algebra.Group.Profinite.Sylow.Basic
public import TauCeti.Topology.Algebra.Group.OpenSubgroup.TopologicallyFinitelyGenerated
public import TauCeti.NumberTheory.LocalField.Generation.AbsoluteGaloisGroup

/-!
# The Galois characterization of p-adically closed fields: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification.

The file pins small profinite groups, `p`-henselian valuations, rigid, `p`-rigid and strongly
`p`-rigid elements, tamely branching valuations, and the headline theorems of Layers 0–6:
Koenigsmann's theorem, the creation of valuations from `p`-rigid elements, the Galois
characterization of henselianity, Pop's lemma, the Transfer Lemma and the Main Theorem.

`valLang`, `valStructure`, `valueGroup` and `padicValuationSubring` are copies of AxKochenErshov
0.1–0.2 and 6.1, which own them. `TauCeti.IsProPSylow` is Tau Ceti's.

The valued-field structure is passed explicitly, so each statement shows which valuation it is
about. The theorems take `K : Type`; the README puts no universe restriction on them.

Some statements are in `README.md` only, for want of a carrier at the pins:
- 1.2, the `p`-topology and V-topologies, needs topologies defined by a base of definable sets;
- 1.3, the canonical `p`-henselian valuation, and 3.2, the canonical henselian valuation, are
  used only through the properties the README lists in the route of 6.2, not as headlines;
  F. K. Schmidt's theorem of 3.2 is stated below;
- 3.5 names the profinite groups `ℤ_p` and `ℤ₂ ⋊ C₂` up to isomorphism; the statement below
  phrases the exclusions through its Sylow subgroup directly.

Suggested homes: `TauCeti/RingTheory/Valuation/PHenselian.lean`,
`TauCeti/FieldTheory/Galois/RigidElements.lean`,
`TauCeti/ModelTheory/Algebra/ValuedField/GaloisCharacterization.lean`.
-/

@[expose] public section

namespace TauCetiRoadmap.GaloisCharacterizationOfPadicallyClosedFields

open FirstOrder FirstOrder.Language

attribute [local instance] FirstOrder.Ring.compatibleRingOfRing

/-! ## Copies of the suppliers' carriers -/

section Copies

/-- The divisibility relation symbol of `valLang` (AxKochenErshov 0.1). -/
inductive DvdRel : ℕ → Type
  | dvd : DvdRel 2

/-- AxKochenErshov's `valLang`: rings with a binary divisibility relation. -/
abbrev valLang : Language := Language.ring.sum ⟨fun _ => Empty, DvdRel⟩

/-- AxKochenErshov's divisibility of a valuation subring. -/
def ValuationSubring.Dvd {K : Type*} [Field K] (V : ValuationSubring K) (x y : K) : Prop :=
  ∃ a ∈ V, a * x = y

/-- AxKochenErshov's `valLang`-structure of a field with a valuation subring. -/
@[instance_reducible] noncomputable def valStructure (K : Type*) [Field K]
    (V : ValuationSubring K) : valLang.Structure K :=
  @Language.sumStructure _ _ K (FirstOrder.Ring.compatibleRingOfRing K).toStructure
    { funMap := fun {_} f => Empty.elim f
      RelMap := fun {n} r x => match n, r with | _, .dvd => ValuationSubring.Dvd V (x 0) (x 1) }

/-- AxKochenErshov's value group. -/
abbrev valueGroup {K : Type*} [Field K] (V : ValuationSubring K) : Type _ := V.ValueGroupˣ

/-- AxKochenErshov's `p`-adic valuation subring of `ℚ_[p]`. -/
noncomputable abbrev padicValuationSubring (p : ℕ) [Fact p.Prime] : ValuationSubring ℚ_[p] :=
  (Padic.mulValuation (p := p)).valuationSubring

end Copies

/-! ## Layer 0: field-theoretic preliminaries -/

section Layer0

/-- **0.3** A profinite group is small when it has finitely many open subgroups of each index. -/
def IsSmall (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∀ n : ℕ, {H : OpenSubgroup G | (H : Subgroup G).index = n}.Finite

/-- **0.2** In characteristic `p`, every `C_p`-extension embeds in a `C_{p²}`-extension
(Gitin–Koenigsmann–Stock Lem. 3.25). -/
theorem exists_cyclic_sq_of_charP (p : ℕ) [Fact p.Prime] {K : Type} [Field K] [CharP K p]
    (L : Type) [Field L] [Algebra K L] [IsGalois K L] [IsCyclic (L ≃ₐ[K] L)]
    (hL : Module.finrank K L = p) :
    ∃ (M : Type) (_ : Field M) (_ : Algebra K M) (_ : Algebra L M) (_ : IsScalarTower K L M),
      IsGalois K M ∧ IsCyclic (M ≃ₐ[K] M) ∧ Module.finrank K M = p ^ 2 :=
  sorry

/-- **0.3** Small absolute Galois groups have finitely many power classes
(Gitin–Koenigsmann–Stock Lem. 3.19). -/
theorem finite_powClasses_of_isSmall {q : ℕ} [Fact q.Prime] {K : Type} [Field K]
    (hK : IsSmall (Field.absoluteGaloisGroup K)) (hq : (q : K) ≠ 0) :
    Finite (Kˣ ⧸ (powMonoidHom q : Kˣ →* Kˣ).range) :=
  sorry

/-- **0.3** `G_{ℚ_p}` is small. A sanity check of `IsSmall` against the library: it follows from
Tau Ceti's topological finite generation of `G_{ℚ_p}` and finiteness of open subgroups of each
index. -/
theorem isSmall_absoluteGaloisGroup_padic (p : ℕ) [Fact p.Prime] :
    IsSmall (Field.absoluteGaloisGroup ℚ_[p]) :=
  fun n => Set.finite_coe_iff.mp
    ((TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup p ℚ_[p]
      ).finite_openSubgroup_index_eq n)

end Layer0

/-! ## Layer 1: `p`-henselian valuations -/

section Layer1

variable (p : ℕ) [Fact p.Prime]

/-- **1.1** A `p`-henselian valuation (Koenigsmann 1995b; Gitin–Koenigsmann–Stock Def. 2.36):
`V` has exactly one prolongation to every finite Galois extension of `p`-power degree. -/
def IsPHenselian {K : Type} [Field K] (V : ValuationSubring K) : Prop :=
  ∀ (L : Type) [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L],
    (∃ n : ℕ, Module.finrank K L = p ^ n) →
      ∃! W : ValuationSubring L, W.comap (algebraMap K L) = V

/-- **1.1** Degree `p` suffices (Koenigsmann 1995b Prop. 1.3; Gitin–Koenigsmann–Stock
Lem. 2.37). -/
theorem isPHenselian_iff_finrank_eq {K : Type} [Field K] (V : ValuationSubring K) :
    IsPHenselian p V ↔
      ∀ (L : Type) [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L],
        Module.finrank K L = p → ∃! W : ValuationSubring L, W.comap (algebraMap K L) = V :=
  sorry

/-- **1.1** The Kummer criterion (Koenigsmann 1995b Prop. 1.4 (a); Gitin–Koenigsmann–Stock
Cor. 2.39): with residue characteristic `≠ p` and `ζ_p ∈ K`, `V` is `p`-henselian exactly when
`1 + 𝔪 ⊆ K^p`. -/
theorem isPHenselian_iff_one_add_mem_pow {K : Type} [Field K] (V : ValuationSubring K)
    (hres : (p : IsLocalRing.ResidueField V) ≠ 0) (hζ : ∃ ζ : K, IsPrimitiveRoot ζ p) :
    IsPHenselian p V ↔ ∀ x ∈ IsLocalRing.maximalIdeal V, ∃ y : K, y ^ p = 1 + (x : K) :=
  sorry

/-- **1.2** Admitting a nontrivial `p`-henselian valuation is elementary (Koenigsmann 1995b
Cor. 2.2), among fields that are not `p`-closed, contain `ζ_p` or have characteristic `p`, and are
not euclidean when `p = 2`. -/
theorem exists_sentence_iff_exists_isPHenselian :
    ∃ φ : Language.ring.Sentence, ∀ (K : Type) [Field K],
      (∃ L : Type, ∃ _ : Field L, ∃ _ : Algebra K L, IsGalois K L ∧ Module.finrank K L = p) →
      ((∃ ζ : K, IsPrimitiveRoot ζ p) ∨ CharP K p) →
      (p = 2 → ¬ (IsSemireal K ∧ ∀ x : K, IsSquare x ∨ IsSquare (-x))) →
      (K ⊨ φ ↔
        ∃ V : ValuationSubring K, V ≠ ⊤ ∧ IsPHenselian p V) :=
  sorry

end Layer1

/-! ## Layer 2: valuations from rigid elements -/

section Layer2

variable (p : ℕ) [Fact p.Prime]

/-- **2.2** `x` is `p`-rigid with respect to `S` (Gitin–Koenigsmann–Stock Def. 2.67):
`S + xS ⊆ ⋃_{i < p} xⁱS`. -/
def IsPRigid {K : Type} [Field K] (S : Subgroup Kˣ) (x : Kˣ) : Prop :=
  ∀ s ∈ S, ∀ t ∈ S, (s : K) + x * t ≠ 0 →
    ∃ i < p, ∃ u ∈ S, (s : K) + x * t = (x : K) ^ i * u

/-- **2.2** The non-`p`-rigid hull `T_S`: the subgroup generated by `S` and the elements that are
not `p`-rigid. -/
def nonRigidHull {K : Type} [Field K] (S : Subgroup Kˣ) : Subgroup Kˣ :=
  Subgroup.closure ((S : Set Kˣ) ∪ {x | ¬ IsPRigid p S x})

/-- **2.2** Creating valuations from `p`-rigid elements (Gitin–Koenigsmann–Stock Thm. 2.69): if
`−1 ∈ S`, `K^{×p} ≤ S` and `(K^× : T_S) > p`, then `K` has a valuation whose value group is not
`p`-divisible. -/
theorem exists_valuationSubring_of_index_nonRigidHull {K : Type} [Field K] (S : Subgroup Kˣ)
    (hneg : -1 ∈ S) (hpow : (powMonoidHom p : Kˣ →* Kˣ).range ≤ S)
    (hidx : p < (nonRigidHull p S).index ∨ (nonRigidHull p S).index = 0) :
    ∃ V : ValuationSubring K, ∃ x : K, x ≠ 0 ∧ ∀ y : K, V.valuation x ≠ V.valuation y ^ p :=
  sorry

/-- **2.3** A strongly `p`-rigid element (Koenigsmann 1995, Definition p. 167): `a ∉ K^p` and
`K^p + aⁱK^p ⊆ K^p ∪ aⁱK^p` for `0 < i < p`. -/
def IsStronglyPRigid {K : Type} [Field K] (a : K) : Prop :=
  (∀ y : K, y ^ p ≠ a) ∧
    ∀ i : ℕ, 0 < i → i < p → ∀ x y : K, ∃ z : K,
      x ^ p + a ^ i * y ^ p = z ^ p ∨ x ^ p + a ^ i * y ^ p = a ^ i * z ^ p

/-- **2.4** Koenigsmann's Main theorem (Koenigsmann 1995, p. 167): for odd `p`, `ζ_p ∈ K` and
`a` strongly `p`-rigid, `K` carries a `p`-henselian valuation with residue characteristic `≠ p`
for which `v(a)` is not `p`-divisible. -/
theorem exists_isPHenselian_of_isStronglyPRigid (hp : p ≠ 2) {K : Type} [Field K]
    (hζ : ∃ ζ : K, IsPrimitiveRoot ζ p) {a : K} (ha : IsStronglyPRigid p a) :
    ∃ V : ValuationSubring K, IsPHenselian p V ∧ (p : IsLocalRing.ResidueField V) ≠ 0 ∧
      ∀ y : K, V.valuation a ≠ V.valuation y ^ p :=
  sorry

/-- **2.3** The converse: for a `p`-henselian valuation with residue characteristic `≠ p` and
`ζ_p ∈ K`, an element whose value is not `p`-divisible is strongly `p`-rigid (Koenigsmann 1995,
Example 1 and the remark after the Definition). -/
theorem isStronglyPRigid_of_isPHenselian {K : Type} [Field K] (hζ : ∃ ζ : K, IsPrimitiveRoot ζ p)
    {V : ValuationSubring K} (hV : IsPHenselian p V) (hres : (p : IsLocalRing.ResidueField V) ≠ 0)
    {a : K} (ha : ∀ y : K, V.valuation a ≠ V.valuation y ^ p) : IsStronglyPRigid p a :=
  sorry

end Layer2

/-! ## Layer 3: henselian valuations from absolute Galois groups -/

section Layer3

/-- **3.2** F. K. Schmidt (Gitin–Koenigsmann–Stock Thm. 2.48): a field with two independent
nontrivial henselian valuations is separably closed. Independence: the only common coarsening is
the trivial valuation `⊤`. -/
theorem isSepClosed_of_henselian_of_independent {K : Type} [Field K] (V W : ValuationSubring K)
    [HenselianLocalRing V] [HenselianLocalRing W] (hV : V ≠ ⊤) (hW : W ≠ ⊤)
    (hind : ∀ U : ValuationSubring K, V ≤ U → W ≤ U → U = ⊤) :
    IsSepClosed K :=
  sorry

variable (p : ℕ) [Fact p.Prime]

/-- **3.4** A valuation tamely branching at `p` (Gitin–Koenigsmann–Stock Def. 3.28): residue
characteristic `≠ p`, value group not `p`-divisible, and, when `(vK : pvK) = p`, a finite Galois
extension of the residue field of degree divisible by `p²`. -/
def IsTamelyBranching {K : Type} [Field K] (V : ValuationSubring K) : Prop :=
  (p : IsLocalRing.ResidueField V) ≠ 0 ∧
    (∃ x : K, x ≠ 0 ∧ ∀ y : K, V.valuation x ≠ V.valuation y ^ p) ∧
    ((∃ x : K, x ≠ 0 ∧ ∀ y : K, y ≠ 0 → ∃ i < p, ∃ z : K,
        V.valuation y = V.valuation x ^ i * V.valuation z ^ p) →
      ∃ (E : Type) (_ : Field E) (_ : Algebra (IsLocalRing.ResidueField V) E),
        FiniteDimensional (IsLocalRing.ResidueField V) E ∧
          IsGalois (IsLocalRing.ResidueField V) E ∧
          p ^ 2 ∣ Module.finrank (IsLocalRing.ResidueField V) E)

/-- **3.5** The Galois characterization of henselianity (Gitin–Koenigsmann–Stock Thm. 3.29): `K`
carries a henselian valuation tamely branching at `p` exactly when some Sylow pro-`p` subgroup `P`
of `G_K` has a nontrivial closed normal abelian subgroup and is not `C₂`, `ℤ_p` or `ℤ₂ ⋊ C₂`. The
exclusions are phrased intrinsically: `P` is not procyclic (this covers `C₂` and `ℤ_p`), and `P`
is not topologically generated by an element `g` and an involution `s` inverting it. -/
theorem exists_henselian_isTamelyBranching_iff (K : Type) [Field K] :
    (∃ V : ValuationSubring K, HenselianLocalRing V ∧ IsTamelyBranching p V) ↔
      ∃ P : Subgroup (Field.absoluteGaloisGroup K), TauCeti.IsProPSylow p P ∧
        (∀ g : Field.absoluteGaloisGroup K, (Subgroup.zpowers g).topologicalClosure ≠ P) ∧
        (∀ g s : Field.absoluteGaloisGroup K, s ^ 2 = 1 → s * g * s⁻¹ = g⁻¹ →
          (Subgroup.closure ({g, s} : Set (Field.absoluteGaloisGroup K))).topologicalClosure ≠
            P) ∧
        ∃ N : Subgroup (Field.absoluteGaloisGroup K), N ≤ P ∧ N ≠ ⊥ ∧
          IsClosed (N : Set (Field.absoluteGaloisGroup K)) ∧
          (∀ x ∈ P, ∀ n ∈ N, x * n * x⁻¹ ∈ N) ∧ ∀ m ∈ N, ∀ n ∈ N, m * n = n * m :=
  sorry

end Layer3

/-! ## Layer 4: arithmetic of `ℚ_p` and of mixed characteristic -/

section Layer4

variable (p : ℕ) [Fact p.Prime]

/-- **4.3** Pop's lemma (Gitin–Koenigsmann–Stock Lem. 3.20 (i)): in mixed characteristic
`(0, p)` with finitely many `p`-th power classes, the residue field is perfect. -/
theorem perfectRing_residueField_of_finite_powClasses {K : Type} [Field K] [CharZero K]
    (V : ValuationSubring K) [CharP (IsLocalRing.ResidueField V) p]
    (hfin : Finite (Kˣ ⧸ (powMonoidHom p : Kˣ →* Kˣ).range)) :
    PerfectRing (IsLocalRing.ResidueField V) p :=
  sorry

/-- **4.3** Pop's lemma (iii): if moreover the value group is discrete (has a least element above
`1`), the residue field is finite. -/
theorem finite_residueField_of_finite_powClasses {K : Type} [Field K] [CharZero K]
    (V : ValuationSubring K) [CharP (IsLocalRing.ResidueField V) p]
    (hfin : Finite (Kˣ ⧸ (powMonoidHom p : Kˣ →* Kˣ).range))
    (hdisc : ∃ ϖ : valueGroup V, 1 < ϖ ∧ ∀ γ : valueGroup V, 1 < γ → ϖ ≤ γ) :
    Finite (IsLocalRing.ResidueField V) :=
  sorry

end Layer4

/-! ## Layer 5: the Transfer Lemma -/

section Layer5

variable (p : ℕ) [Fact p.Prime]

/-- **5** The Transfer Lemma (Gitin–Koenigsmann–Stock Cor. 4.10): a henselian field of mixed
characteristic `(0, p)` with small absolute Galois group, whose value group is `p`-divisible and
the convex hull of `v(p)`, has the absolute Galois group of a field of characteristic `p`. -/
theorem exists_charP_absoluteGaloisGroup_equiv {K : Type} [Field K] [CharZero K]
    (V : ValuationSubring K) [HenselianLocalRing V] [CharP (IsLocalRing.ResidueField V) p]
    (hsmall : IsSmall (Field.absoluteGaloisGroup K))
    (hdiv : ∀ x : K, ∃ y : K, V.valuation x = V.valuation y ^ p)
    (hconv : ∀ x : K, x ≠ 0 → ∃ n : ℕ,
      V.valuation (p : K) ^ n ≤ V.valuation x ∧ V.valuation x ≤ (V.valuation (p : K))⁻¹ ^ n) :
    ∃ (F : Type) (_ : Field F), CharP F p ∧
      Nonempty (Field.absoluteGaloisGroup K ≃ₜ* Field.absoluteGaloisGroup F) :=
  sorry

end Layer5

/-! ## Layer 6: the Main Theorem -/

section Layer6

variable (p : ℕ) [Fact p.Prime]

/-- **6.2** The hard direction in valued form: if `G_K ≅ G_{ℚ_p}`, then `K` carries a valuation
with `(K, O) ≡ (ℚ_p, ℤ_p)` in `valLang`. -/
theorem exists_valuationSubring_of_absoluteGaloisGroup_equiv {K : Type} [Field K]
    (e : Field.absoluteGaloisGroup K ≃ₜ* Field.absoluteGaloisGroup ℚ_[p]) :
    ∃ V : ValuationSubring K, @ElementarilyEquivalent valLang K ℚ_[p] (valStructure K V)
      (valStructure ℚ_[p] (padicValuationSubring p)) :=
  sorry

/-- **6.2** The Main Theorem (Efrat 1995 for `p ≠ 2`, Koenigsmann 1995 Cor. 4.2;
Gitin–Koenigsmann–Stock Main Theorem): `G_K ≅ G_{ℚ_p}` exactly when `K ≡ ℚ_p` in the language of
rings. -/
theorem nonempty_absoluteGaloisGroup_equiv_padic_iff (K : Type) [Field K] :
    Nonempty (Field.absoluteGaloisGroup K ≃ₜ* Field.absoluteGaloisGroup ℚ_[p]) ↔
      K ≅[Language.ring] ℚ_[p] :=
  sorry

end Layer6

end TauCetiRoadmap.GaloisCharacterizationOfPadicallyClosedFields
