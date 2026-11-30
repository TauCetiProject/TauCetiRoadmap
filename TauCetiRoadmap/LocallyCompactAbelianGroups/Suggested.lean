module

public import Mathlib

/-!
# Structure and duality of locally compact abelian groups: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the definitions they need. The
README's other targets (equivalent forms, permanence properties, corollaries and Checks) are stated
there in prose.

Names are the README's, without the namespace prefixes (`PontryaginDual.`, `Subgroup.`,
`MeasureTheory.Measure.`) that the README suggests for Tau Ceti.

Conventions (README, Conventions). Groups are multiplicative and commutative; an LCA group is
`[CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]`.
The dual is Mathlib's `PontryaginDual G`. `ℝ^n` is `Multiplicative (Fin n → ℝ)`, `ℤ^n` is
`Multiplicative (Fin n → ℤ)`, `𝕋^n` is `Fin n → Circle`. Strictness is `Topology.IsStrictMap`, a
strict short exact sequence is `TopologicalGroup.IsSES`. Structure theorems are existence
statements `Nonempty (G ≃ₜ* …)` whose compact or discrete factor is a subgroup of `G`.

Points where this file differs in form from the README, with the same meaning:

* The evaluation isomorphism `PontryaginDual.evalEquiv` of README §1.1 packages a theorem of
  VonNeumannAlgebras Layer 11 and is not declared here. Statements that the README phrases with
  it are phrased with `coannihilator`.
* The isomorphisms `quotientEquivAnnihilator` and `quotientAnnihilatorEquiv` of README §§1.3 and
  1.4 are stated as the properties of `PontryaginDual.map` that produce them.
* A free abelian group with the discrete topology (README §2.3) is a discrete group `F` with
  `Module.Free ℤ (Additive F)`.
* In Layer 4 the measure on the annihilator `H^⊥` is replaced by the corresponding measure on
  `PontryaginDual (G ⧸ H)` (README §1.3), and `G ⧸ H` carries `borel (G ⧸ H)` explicitly. In
  `IsWeilCompatible.dual` the measure on `H^⊥` is fixed by its image in the dual of `G`, which is
  the image of the dual measure on `PontryaginDual (G ⧸ H)`, and the measure on the quotient of
  the dual of `G` by `H^⊥` is fixed by its image in `PontryaginDual H` (README §1.4), which is the
  dual measure there.

No headline theorem of the README is left out for want of a carrier at the pins. Left to the
README, as targets that are not headline theorems: the duals of infinite products and direct sums
in §1.7 (the cases of AnalyticNumberTheoryPartII §5.3h's duality of restricted products that the
summary names), §3.3 (compact monothetic groups), the Lie group clause of §2.5, and the extended
Weil formula of §4.1.
-/

@[expose] public noncomputable section

namespace TauCetiRoadmap.LocallyCompactAbelianGroups

open Topology Filter Set MeasureTheory
open scoped Pointwise ComplexConjugate

universe u

/-! ## Layer 0: topological groups without characters -/

section NoCharacters

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A topological group is compactly generated when a compact subset generates it as a group
(README §0.2). This is neither Mathlib's `IsCompactlyGenerated` (complete lattices) nor
`CompactlyGeneratedSpace`. -/
def IsCompactlyGeneratedGroup (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ K : Set G, IsCompact K ∧ Subgroup.closure K = ⊤

/-- Some neighbourhood of `1` contains no nontrivial subgroup (README §0.4). -/
def HasNoSmallSubgroups (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ U ∈ 𝓝 (1 : G), ∀ H : Subgroup G, (H : Set G) ⊆ U → H = ⊥

/-- A strict homomorphism from a locally compact group to a Hausdorff group has closed range
(README §0.1). -/
theorem isClosed_range_of_isStrictMap [IsTopologicalGroup G] [LocallyCompactSpace G]
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    (f : G →ₜ* H) (hf : IsStrictMap f) : IsClosed (Set.range f) := by
  sorry

/-- The open mapping theorem with closed range (README §0.1). -/
theorem isStrictMap_of_sigmaCompact_of_isClosed_range [IsTopologicalGroup G]
    [LocallyCompactSpace G] [SigmaCompactSpace G]
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    [LocallyCompactSpace H] (f : G →ₜ* H) (hf : IsClosed (Set.range f)) : IsStrictMap f := by
  sorry

/-- A continuous homomorphism of Hausdorff locally compact groups is proper if and only if it is
strict with compact kernel (README §0.1). -/
theorem isProperMap_iff_isStrictMap_and_isCompact_ker [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G]
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    [LocallyCompactSpace H] (f : G →ₜ* H) :
    IsProperMap f ↔ IsStrictMap f ∧ IsCompact ((f : G →* H).ker : Set G) := by
  sorry

/-- Compact subsets of a quotient of a locally compact group lift (README §0.1). -/
theorem exists_isCompact_subset_image_mk [IsTopologicalGroup G] [LocallyCompactSpace G]
    (H : Subgroup G) {C : Set (G ⧸ H)} (hC : IsCompact C) :
    ∃ K : Set G, IsCompact K ∧ C ⊆ (QuotientGroup.mk : G → G ⧸ H) '' K := by
  sorry

/-- In a locally compact group every compact set lies in an open compactly generated subgroup
(README §0.2). -/
theorem exists_openSubgroup_isCompactlyGeneratedGroup [IsTopologicalGroup G]
    [LocallyCompactSpace G] {C : Set G} (hC : IsCompact C) :
    ∃ U : OpenSubgroup G, C ⊆ (U : Set G) ∧ IsCompactlyGeneratedGroup (U : Subgroup G) := by
  sorry

/-- **Weil's lemma** (README §0.3): the powers of an element of a locally compact Hausdorff group
have compact closure, or form a closed discrete copy of `ℤ`. -/
theorem isCompact_closure_zpowers_or_isClosedEmbedding_zpow [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G] (a : G) :
    IsCompact (closure (Subgroup.zpowers a : Set G)) ∨
      IsClosedEmbedding (fun n : ℤ => a ^ n) := by
  sorry

/-- A discrete normal subgroup does not change the absence of small subgroups (README §0.4). -/
theorem hasNoSmallSubgroups_quotient_iff_of_discrete [IsTopologicalGroup G] [T2Space G]
    (D : Subgroup G) [D.Normal] [DiscreteTopology D] :
    HasNoSmallSubgroups (G ⧸ D) ↔ HasNoSmallSubgroups G := by
  sorry

end NoCharacters

section RealVectorSpace

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- A closed subgroup of a finite-dimensional real vector space is, in a suitable basis, the set
of vectors with arbitrary coordinates on `s`, integer coordinates on `t` and zero coordinates
elsewhere (README §0.5). -/
theorem exists_basis_of_isClosed (H : AddSubgroup E) (hH : IsClosed (H : Set E)) :
    ∃ (ι : Type) (_ : Fintype ι) (v : Module.Basis ι ℝ E) (s t : Set ι), Disjoint s t ∧
      (H : Set E) = {x | (∀ i ∈ t, ∃ n : ℤ, v.repr x i = n) ∧ ∀ i ∉ s ∪ t, v.repr x i = 0} := by
  sorry

/-- The quotient of `ℝⁿ` by a closed subgroup is a vector group times a torus (README §0.5). -/
theorem exists_continuousAddEquiv_quotient_of_isClosed (H : AddSubgroup E)
    (hH : IsClosed (H : Set E)) :
    ∃ a b c : ℕ, a + b + c = Module.finrank ℝ E ∧
      Nonempty (H ≃ₜ+ (Fin a → ℝ) × (Fin b → ℤ)) ∧
      Nonempty (E ⧸ H ≃ₜ+ (Fin c → ℝ) × (Fin b → UnitAddCircle)) := by
  sorry

end RealVectorSpace

section Commutative

variable {G : Type u} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The subgroup of compact elements of a commutative Hausdorff group: the elements that lie in a
compact subgroup (README §0.3). The product of two compact subgroups is a compact subgroup. -/
def compactElements (G : Type*) [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] : Subgroup G where
  carrier := {x | ∃ K : Subgroup G, IsCompact (K : Set G) ∧ x ∈ K}
  one_mem' := ⟨⊥, by simp, Subgroup.mem_bot.2 rfl⟩
  mul_mem' := fun ⟨K₁, h₁, hx⟩ ⟨K₂, h₂, hy⟩ => ⟨K₁ ⊔ K₂,
    by rw [Subgroup.normal_mul]; exact h₁.mul h₂,
    Subgroup.mul_mem _ (Subgroup.mem_sup_left hx) (Subgroup.mem_sup_right hy)⟩
  inv_mem' := fun ⟨K, hK, hx⟩ => ⟨K, hK, K.inv_mem hx⟩

/-- An open divisible subgroup is a direct factor (README §0.6). -/
theorem exists_continuousMulEquiv_prod_of_isOpen_of_divisible (D : Subgroup G)
    (hD : IsOpen (D : Set G)) (hdiv : ∀ (x : D) (n : ℕ), n ≠ 0 → ∃ y : D, y ^ n = x) :
    ∃ e : G ≃ₜ* D × (G ⧸ D), ∀ d : D, e d = (d, 1) := by
  sorry

/-- A Hausdorff commutative group that is, modulo a discrete subgroup, a vector group times a
torus is itself a vector group times a torus times a discrete group (README §0.6). -/
theorem exists_continuousMulEquiv_of_discrete_of_quotient [T2Space G] (D : Subgroup G)
    [DiscreteTopology D] (p q : ℕ)
    (e : G ⧸ D ≃ₜ* Multiplicative (Fin p → ℝ) × (Fin q → Circle)) :
    ∃ (a b : ℕ) (Δ : Subgroup G), a + b = p + q ∧ DiscreteTopology Δ ∧
      Nonempty (G ≃ₜ* Multiplicative (Fin a → ℝ) × (Fin b → Circle) × Δ) := by
  sorry

/-- A compactly generated LCA group has a discrete free subgroup of finite rank with compact
quotient (README §0.7). -/
theorem exists_discrete_free_subgroup_compactSpace_quotient [LocallyCompactSpace G] [T2Space G]
    (hG : IsCompactlyGeneratedGroup G) :
    ∃ (N : Subgroup G) (n : ℕ), DiscreteTopology N ∧
      Nonempty (N ≃* Multiplicative (Fin n → ℤ)) ∧ CompactSpace (G ⧸ N) := by
  sorry

/-! ## Layer 1: annihilators and exactness of duality -/

/-- The annihilator `S^⊥` of a subset of `G` in the dual group (README §1.2). -/
def annihilator (S : Set G) : Subgroup (PontryaginDual G) where
  carrier := {χ | ∀ x ∈ S, χ x = 1}
  one_mem' := fun _ _ => rfl
  mul_mem' := fun {a b} ha hb x hx => by
    rw [show (a * b) x = a x * b x from rfl, ha x hx, hb x hx, one_mul]
  inv_mem' := fun {a} ha x hx => by
    rw [show a⁻¹ x = (a x)⁻¹ from rfl, ha x hx, inv_one]

/-- The annihilator `T_⊥` in `G` of a set of characters (README §1.2). -/
def coannihilator (T : Set (PontryaginDual G)) : Subgroup G where
  carrier := {x | ∀ χ ∈ T, χ x = 1}
  one_mem' := fun χ _ => map_one χ
  mul_mem' := fun ha hb χ hχ => by rw [map_mul, ha χ hχ, hb χ hχ, one_mul]
  inv_mem' := fun ha χ hχ => by rw [map_inv, ha χ hχ, inv_one]

/-- **The bi-annihilator theorem**, first half (README §1.2). -/
theorem coannihilator_annihilator [LocallyCompactSpace G] [T2Space G] (H : Subgroup G) :
    coannihilator (annihilator (H : Set G) : Set (PontryaginDual G)) = H.topologicalClosure := by
  sorry

/-- **The bi-annihilator theorem**, second half (README §1.2). -/
theorem annihilator_coannihilator [LocallyCompactSpace G] [T2Space G]
    (Λ : Subgroup (PontryaginDual G)) :
    annihilator (coannihilator (Λ : Set (PontryaginDual G)) : Set G) = Λ.topologicalClosure := by
  sorry

/-- The quotient homomorphism as a continuous homomorphism. -/
def quotientMap (H : Subgroup G) : G →ₜ* G ⧸ H :=
  ⟨QuotientGroup.mk' H, QuotientGroup.continuous_mk⟩

/-- The inclusion of a subgroup as a continuous homomorphism. -/
def inclusion (H : Subgroup G) : H →ₜ* G :=
  ⟨H.subtype, continuous_subtype_val⟩

/-- The dual of a quotient is the annihilator: the dual of the quotient map is a closed embedding
(README §1.3). -/
theorem isClosedEmbedding_map_mk [LocallyCompactSpace G] (H : Subgroup G) :
    IsClosedEmbedding (PontryaginDual.map (quotientMap H)) := by
  sorry

/-- The range of the dual of the quotient map is the annihilator (README §1.3). -/
theorem range_map_mk (H : Subgroup G) :
    Set.range (PontryaginDual.map (quotientMap H)) = annihilator (H : Set G) := by
  sorry

/-- **Extension of characters** (README §1.4): restriction to a closed subgroup of an LCA group is
a surjective open map. -/
theorem isOpenQuotientMap_map_subtype [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) : IsOpenQuotientMap (PontryaginDual.map (inclusion H)) := by
  sorry

/-- A closed subgroup is compact exactly when its annihilator is open (README §1.5). -/
theorem isCompact_iff_isOpen_annihilator [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) :
    IsCompact (H : Set G) ↔ IsOpen (annihilator (H : Set G) : Set (PontryaginDual G)) := by
  sorry

/-- A closed subgroup is open exactly when its annihilator is compact (README §1.5). -/
theorem isOpen_iff_isCompact_annihilator [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) :
    IsOpen (H : Set G) ↔ IsCompact (annihilator (H : Set G) : Set (PontryaginDual G)) := by
  sorry

/-- An LCA group with discrete dual is compact (README §1.5); the converse is a Mathlib
instance. -/
theorem compactSpace_of_discreteTopology_dual [LocallyCompactSpace G] [T2Space G]
    [DiscreteTopology (PontryaginDual G)] : CompactSpace G := by
  sorry

/-- An LCA group with compact dual is discrete (README §1.5). -/
theorem discreteTopology_of_compactSpace_dual [LocallyCompactSpace G] [T2Space G]
    [CompactSpace (PontryaginDual G)] : DiscreteTopology G := by
  sorry

section Homomorphisms

variable {A B C : Type*} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [LocallyCompactSpace A] [T2Space A] [CommGroup B] [TopologicalSpace B] [IsTopologicalGroup B]
  [LocallyCompactSpace B] [T2Space B] [CommGroup C] [TopologicalSpace C] [IsTopologicalGroup C]
  [LocallyCompactSpace C] [T2Space C]

/-- Duality preserves strictness (README §1.6). -/
theorem isStrictMap_map_iff (f : A →ₜ* B) :
    IsStrictMap (PontryaginDual.map f) ↔ IsStrictMap f := by
  sorry

/-- For a strict homomorphism the range of the dual is the annihilator of the kernel
(README §1.6). -/
theorem range_map_eq_annihilator_ker (f : A →ₜ* B) (hf : IsStrictMap f) :
    Set.range (PontryaginDual.map f) = annihilator ((f : A →* B).ker : Set A) := by
  sorry

/-- Duality carries strict short exact sequences to strict short exact sequences
(README §1.6). -/
theorem isSES_map (f : A →ₜ* B) (g : B →ₜ* C)
    (h : TopologicalGroup.IsSES (f : A →* B) (g : B →* C)) :
    TopologicalGroup.IsSES
      (PontryaginDual.map g : PontryaginDual C →* PontryaginDual B)
      (PontryaginDual.map f : PontryaginDual B →* PontryaginDual A) := by
  sorry

end Homomorphisms

/-- The dual of a product is the product of the duals (README §1.1). -/
theorem exists_prodEquiv (G H : Type*) [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H] :
    ∃ e : PontryaginDual (G × H) ≃ₜ* PontryaginDual G × PontryaginDual H,
      ∀ (χ : PontryaginDual (G × H)) (x : G) (y : H),
        (e χ).1 x = χ (x, 1) ∧ (e χ).2 y = χ (1, y) := by
  sorry

/-- A directed union of open subgroups has as dual the projective limit of the duals: the
restriction map is a closed embedding whose range is the set of families compatible under
restriction (README §1.7). -/
theorem isClosedEmbedding_restrict_of_directed {ι : Type*} (H : ι → Subgroup G)
    (hopen : ∀ i, IsOpen (H i : Set G)) (hdir : Directed (· ≤ ·) H) (hsup : ⨆ i, H i = ⊤) :
    IsClosedEmbedding
        (fun (χ : PontryaginDual G) (i : ι) => PontryaginDual.map (inclusion (H i)) χ) ∧
      Set.range
          (fun (χ : PontryaginDual G) (i : ι) => PontryaginDual.map (inclusion (H i)) χ) =
        {ψ | ∀ i j (hij : H i ≤ H j) (x : H i), ψ j ⟨(x : G), hij x.2⟩ = ψ i x} := by
  sorry

/-- A Hausdorff topological group, not necessarily commutative or locally compact, is the
projective limit of its quotients by a directed family of compact normal subgroups with trivial
intersection: the canonical map into the product is a closed embedding whose range is the set of
compatible families (README §1.7). -/
theorem isClosedEmbedding_pi_mk_of_directed {Γ : Type*} [Group Γ] [TopologicalSpace Γ]
    [IsTopologicalGroup Γ] [T2Space Γ] {ι : Type*} (K : ι → Subgroup Γ) [∀ i, (K i).Normal]
    (hK : ∀ i, IsCompact (K i : Set Γ)) (hdir : Directed (· ≥ ·) K) (hinf : ⨅ i, K i = ⊥) :
    IsClosedEmbedding (fun (x : Γ) (i : ι) => (x : Γ ⧸ K i)) ∧
      Set.range (fun (x : Γ) (i : ι) => (x : Γ ⧸ K i)) =
        {y | ∀ i j (hji : K j ≤ K i),
          QuotientGroup.map (K j) (K i) (MonoidHom.id Γ) hji (y j) = y i} := by
  sorry

/-- An LCA group is metrizable exactly when its dual is σ-compact (README §1.8). -/
theorem metrizableSpace_iff_sigmaCompactSpace_dual [LocallyCompactSpace G] [T2Space G] :
    TopologicalSpace.MetrizableSpace G ↔ SigmaCompactSpace (PontryaginDual G) := by
  sorry

/-- An LCA group is σ-compact exactly when its dual is metrizable (README §1.8). -/
theorem sigmaCompactSpace_iff_metrizableSpace_dual [LocallyCompactSpace G] [T2Space G] :
    SigmaCompactSpace G ↔ TopologicalSpace.MetrizableSpace (PontryaginDual G) := by
  sorry

/-! ## Layer 2: structure theory -/

/-- A compact abelian group has no small subgroups exactly when its dual is finitely generated,
and exactly when it is a torus times a finite group (README §2.1). -/
theorem hasNoSmallSubgroups_iff_fg_dual [CompactSpace G] [T2Space G] :
    HasNoSmallSubgroups G ↔ Group.FG (PontryaginDual G) := by
  sorry

/-- README §2.1, the equivalence of (1) and (4). -/
theorem hasNoSmallSubgroups_iff_torus_prod_finite [CompactSpace G] [T2Space G] :
    HasNoSmallSubgroups G ↔
      ∃ (n : ℕ) (F : Subgroup G), (F : Set G).Finite ∧
        Nonempty (G ≃ₜ* (Fin n → Circle) × F) := by
  sorry

/-- **The principal structure theorem** (README §2.2): a compactly generated LCA group is
`ℝ^a × ℤ^b × K` with `K` compact. -/
theorem exists_continuousMulEquiv_real_int_compact [LocallyCompactSpace G] [T2Space G]
    (hG : IsCompactlyGeneratedGroup G) :
    ∃ (a b : ℕ) (K : Subgroup G), IsCompact (K : Set G) ∧
      Nonempty (G ≃ₜ* Multiplicative (Fin a → ℝ) × Multiplicative (Fin b → ℤ) × K) := by
  sorry

/-- Uniqueness in the principal structure theorem (README §2.2). -/
theorem eq_of_continuousMulEquiv_real_int_compact {a b a' b' : ℕ}
    {K K' : Type*} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    [T2Space K] [CommGroup K'] [TopologicalSpace K'] [IsTopologicalGroup K'] [CompactSpace K']
    [T2Space K']
    (e : Multiplicative (Fin a → ℝ) × Multiplicative (Fin b → ℤ) × K ≃ₜ*
      Multiplicative (Fin a' → ℝ) × Multiplicative (Fin b' → ℤ) × K') :
    a = a' ∧ b = b' := by
  sorry

/-- In a compactly generated LCA group the compact elements form a compact subgroup
(README §2.2). -/
theorem isCompact_compactElements [LocallyCompactSpace G] [T2Space G]
    (hG : IsCompactlyGeneratedGroup G) : IsCompact (compactElements G : Set G) := by
  sorry

/-- **Injectivity of vector groups and tori** (README §2.3). -/
theorem exists_extension_real_torus [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) (n : ℕ) (I : Type*)
    (f : H →ₜ* Multiplicative (Fin n → ℝ) × (I → Circle)) :
    ∃ F : G →ₜ* Multiplicative (Fin n → ℝ) × (I → Circle), ∀ h : H, F h = f h := by
  sorry

/-- **Projectivity** (README §2.3): `ℝⁿ × F`, with `F` free abelian and discrete, lifts along
open surjective homomorphisms of LCA groups. -/
theorem exists_lift_real_free {A B F : Type*} [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [LocallyCompactSpace A] [T2Space A] [CommGroup B] [TopologicalSpace B]
    [IsTopologicalGroup B] [LocallyCompactSpace B] [T2Space B] [CommGroup F] [TopologicalSpace F]
    [DiscreteTopology F] [Module.Free ℤ (Additive F)] (p : A →ₜ* B) (hp : IsOpenQuotientMap p)
    (n : ℕ) (φ : Multiplicative (Fin n → ℝ) × F →ₜ* B) :
    ∃ ψ : Multiplicative (Fin n → ℝ) × F →ₜ* A, ∀ t, p (ψ t) = φ t := by
  sorry

/-- A closed subgroup isomorphic to `ℝⁿ × 𝕋^I` is a direct factor (README §2.3). -/
theorem exists_complement_of_real_torus [LocallyCompactSpace G] [T2Space G] (V : Subgroup G)
    (hV : IsClosed (V : Set G)) (n : ℕ) (I : Type*)
    (e : V ≃ₜ* Multiplicative (Fin n → ℝ) × (I → Circle)) :
    ∃ G' : Subgroup G, IsClosed (G' : Set G) ∧
      ∃ m : V × G' ≃ₜ* G, ∀ (v : V) (g : G'), m (v, g) = v * g := by
  sorry

/-- An open surjection onto `ℝⁿ × F`, with `F` free abelian and discrete, has a continuous
homomorphic section (README §2.3). -/
theorem exists_section_real_free [LocallyCompactSpace G] [T2Space G] {F : Type*} [CommGroup F]
    [TopologicalSpace F] [DiscreteTopology F] [Module.Free ℤ (Additive F)] (n : ℕ)
    (q : G →ₜ* Multiplicative (Fin n → ℝ) × F) (hq : IsOpenQuotientMap q) :
    ∃ s : Multiplicative (Fin n → ℝ) × F →ₜ* G, ∀ t, q (s t) = t := by
  sorry

/-- The kernel of a proper homomorphism to `ℝ` is the group of compact elements
(README §2.3). -/
theorem ker_eq_compactElements_of_isProperMap [LocallyCompactSpace G] [T2Space G]
    (ν : G →ₜ* Multiplicative ℝ) (hν : IsProperMap ν) :
    (ν : G →* Multiplicative ℝ).ker = compactElements G := by
  sorry

/-- **The decomposition `ℝ^a × G₁`** (README §2.4). -/
theorem exists_continuousMulEquiv_real_prod [LocallyCompactSpace G] [T2Space G] :
    ∃ (a : ℕ) (G₁ K : Subgroup G), IsClosed (G₁ : Set G) ∧ K ≤ G₁ ∧ IsCompact (K : Set G) ∧
      IsOpen ((K.subgroupOf G₁ : Subgroup G₁) : Set G₁) ∧
      Nonempty (G ≃ₜ* Multiplicative (Fin a → ℝ) × G₁) := by
  sorry

/-- The number `a` of the decomposition is determined by the group (README §2.4). -/
theorem eq_of_continuousMulEquiv_real_prod {a a' : ℕ}
    {G₁ G₁' : Type*} [CommGroup G₁] [TopologicalSpace G₁] [IsTopologicalGroup G₁] [T2Space G₁]
    [CommGroup G₁'] [TopologicalSpace G₁'] [IsTopologicalGroup G₁'] [T2Space G₁']
    (K : Subgroup G₁) (hK : IsCompact (K : Set G₁)) (hKo : IsOpen (K : Set G₁))
    (K' : Subgroup G₁') (hK' : IsCompact (K' : Set G₁')) (hKo' : IsOpen (K' : Set G₁'))
    (e : Multiplicative (Fin a → ℝ) × G₁ ≃ₜ* Multiplicative (Fin a' → ℝ) × G₁') : a = a' := by
  sorry

/-- **LCA groups with no small subgroups** (README §2.5). -/
theorem hasNoSmallSubgroups_iff_real_torus_discrete [LocallyCompactSpace G] [T2Space G] :
    HasNoSmallSubgroups G ↔
      ∃ (m n : ℕ) (D : Subgroup G), DiscreteTopology D ∧
        Nonempty (G ≃ₜ* Multiplicative (Fin m → ℝ) × (Fin n → Circle) × D) := by
  sorry

/-- An LCA group has no small subgroups exactly when its dual is compactly generated
(README §2.5). -/
theorem hasNoSmallSubgroups_iff_isCompactlyGeneratedGroup_dual [LocallyCompactSpace G]
    [T2Space G] : HasNoSmallSubgroups G ↔ IsCompactlyGeneratedGroup (PontryaginDual G) := by
  sorry

/-- An LCA group is compactly generated exactly when its dual has no small subgroups
(README §2.5). -/
theorem isCompactlyGeneratedGroup_iff_hasNoSmallSubgroups_dual [LocallyCompactSpace G]
    [T2Space G] : IsCompactlyGeneratedGroup G ↔ HasNoSmallSubgroups (PontryaginDual G) := by
  sorry

/-- A Hausdorff quotient of an LCA group with no small subgroups has none (README §2.5). -/
theorem hasNoSmallSubgroups_quotient [LocallyCompactSpace G] [T2Space G]
    (hG : HasNoSmallSubgroups G) (C : Subgroup G) (hC : IsClosed (C : Set G)) :
    HasNoSmallSubgroups (G ⧸ C) := by
  sorry

/-- An LCA group is elementary when it is compactly generated and has no small subgroups
(README §2.6). -/
def IsElementary (G : Type*) [CommGroup G] [TopologicalSpace G] : Prop :=
  IsCompactlyGeneratedGroup G ∧ HasNoSmallSubgroups G

/-- The elementary groups are the groups `ℝ^m × 𝕋^n × ℤ^k × F` with `F` finite (README §2.6). -/
theorem isElementary_iff [LocallyCompactSpace G] [T2Space G] :
    IsElementary G ↔
      ∃ (m n k : ℕ) (F : Subgroup G), (F : Set G).Finite ∧
        Nonempty (G ≃ₜ* Multiplicative (Fin m → ℝ) × (Fin n → Circle) ×
          Multiplicative (Fin k → ℤ) × F) := by
  sorry

/-- Classification of elementary groups (README §2.6). -/
theorem eq_of_continuousMulEquiv_elementary {m n k m' n' k' : ℕ}
    {F F' : Type*} [CommGroup F] [TopologicalSpace F] [DiscreteTopology F] [Finite F]
    [CommGroup F'] [TopologicalSpace F'] [DiscreteTopology F'] [Finite F']
    (e : Multiplicative (Fin m → ℝ) × (Fin n → Circle) × Multiplicative (Fin k → ℤ) × F ≃ₜ*
      Multiplicative (Fin m' → ℝ) × (Fin n' → Circle) × Multiplicative (Fin k' → ℤ) × F') :
    m = m' ∧ n = n' ∧ k = k' ∧ Nonempty (F ≃* F') := by
  sorry

/-- A closed subgroup of a compactly generated LCA group is compactly generated
(README §2.6). -/
theorem isCompactlyGeneratedGroup_subgroup [LocallyCompactSpace G] [T2Space G]
    (hG : IsCompactlyGeneratedGroup G) (H : Subgroup G) (hH : IsClosed (H : Set G)) :
    IsCompactlyGeneratedGroup H := by
  sorry

/-- A closed subgroup of an elementary group is elementary, and so is the quotient
(README §2.6). -/
theorem isElementary_subgroup_and_quotient [LocallyCompactSpace G] [T2Space G]
    (hG : IsElementary G) (H : Subgroup G) (hH : IsClosed (H : Set G)) :
    IsElementary H ∧ IsElementary (G ⧸ H) := by
  sorry

/-- **Approximation by elementary groups** (README §2.7): every neighbourhood of `1` in a
compactly generated LCA group contains a compact subgroup with elementary quotient. -/
theorem exists_isElementary_quotient [LocallyCompactSpace G] [T2Space G]
    (hG : IsCompactlyGeneratedGroup G) {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ N : Subgroup G, IsCompact (N : Set G) ∧ (N : Set G) ⊆ U ∧ IsElementary (G ⧸ N) := by
  sorry

/-! ## Layer 3: connectedness, torsion and divisibility -/

/-- The compact elements of an LCA group form a closed subgroup (README §3.1). -/
theorem isClosed_compactElements [LocallyCompactSpace G] [T2Space G] :
    IsClosed (compactElements G : Set G) := by
  sorry

/-- The annihilator of the identity component is the group of compact elements of the dual
(README §3.1). -/
theorem annihilator_connectedComponentOfOne [LocallyCompactSpace G] [T2Space G] :
    annihilator (Subgroup.connectedComponentOfOne G : Set G) =
      compactElements (PontryaginDual G) := by
  sorry

/-- The annihilator of the group of compact elements is the identity component of the dual
(README §3.1). -/
theorem annihilator_compactElements [LocallyCompactSpace G] [T2Space G] :
    annihilator (compactElements G : Set G) =
      Subgroup.connectedComponentOfOne (PontryaginDual G) := by
  sorry

/-- A compact abelian group is connected exactly when its dual is torsion-free (README §3.1). -/
theorem connectedSpace_iff_isMulTorsionFree_dual [CompactSpace G] [T2Space G] :
    ConnectedSpace G ↔ IsMulTorsionFree (PontryaginDual G) := by
  sorry

/-- A compact abelian group is totally disconnected exactly when its dual is a torsion group
(README §3.1). -/
theorem totallyDisconnectedSpace_iff_torsion_dual [CompactSpace G] [T2Space G] :
    TotallyDisconnectedSpace G ↔ CommGroup.torsion (PontryaginDual G) = ⊤ := by
  sorry

/-- The annihilator of the `n`-torsion is the closure of the `n`-th powers of the dual
(README §3.2). -/
theorem annihilator_torsion_pow [LocallyCompactSpace G] [T2Space G] (n : ℕ) :
    (annihilator {x : G | x ^ n = 1} : Set (PontryaginDual G)) =
      closure (Set.range fun χ : PontryaginDual G => χ ^ n) := by
  sorry

/-! ## Layer 4: Fourier analysis relative to a closed subgroup -/

section Fourier

/-- The Fourier transform `f̂(χ) = ∫ f(x) χ(x) dμ(x)`, without conjugation (README,
Conventions). -/
def fourierTransform {mG : MeasurableSpace G} (μ : Measure G) (f : G → ℂ)
    (χ : PontryaginDual G) : ℂ :=
  ∫ x, f x * (χ x : ℂ) ∂μ

/-- `ν` is the dual of the Haar measure `μ`: the Plancherel identity holds on continuous
compactly supported functions (README §4.2). The σ-algebras are read off the measures. -/
def IsDualHaar {mG : MeasurableSpace G} {mD : MeasurableSpace (PontryaginDual G)}
    (μ : Measure G) (ν : Measure (PontryaginDual G)) : Prop :=
  ν.IsHaarMeasure ∧ ν.Regular ∧
    ∀ f : G → ℂ, Continuous f → HasCompactSupport f →
      ∫ χ, ‖fourierTransform μ f χ‖ ^ 2 ∂ν = ∫ x, ‖f x‖ ^ 2 ∂μ

/-- Every Haar measure has exactly one dual measure (README §4.2). -/
theorem existsUnique_isDualHaar [LocallyCompactSpace G] [T2Space G]
    [MeasurableSpace G] [BorelSpace G] [MeasurableSpace (PontryaginDual G)]
    [BorelSpace (PontryaginDual G)]
    (μ : Measure G) [μ.IsHaarMeasure] [μ.Regular] :
    ∃! ν : Measure (PontryaginDual G), IsDualHaar μ ν := by
  sorry

variable [MeasurableSpace G] [BorelSpace G]

/-- The fibre integral `f^H (xH) = ∫ f(xh) dμ_H(h)` (README §4.1). -/
def fibreIntegral (H : Subgroup G) (μH : Measure H) (f : G → ℂ) (q : G ⧸ H) : ℂ :=
  ∫ h : H, f (q.out * h) ∂μH

/-- Haar measures on `G`, `H` and `G ⧸ H` are compatible when Weil's formula holds for
continuous compactly supported functions (README §4.1). -/
def IsWeilCompatible (H : Subgroup G) (μG : Measure G) (μH : Measure H)
    (μQ : @Measure (G ⧸ H) (borel (G ⧸ H))) : Prop :=
  ∀ f : G → ℂ, Continuous f → HasCompactSupport f →
    ∫ x, f x ∂μG = ∫ q, fibreIntegral H μH f q ∂μQ

/-- **Weil's formula** (README §4.1): the compatible Haar measure on the quotient exists and is
unique, with no countability hypothesis. -/
theorem exists_unique_quotientHaar [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) (μG : Measure G) [μG.IsHaarMeasure] [μG.Regular]
    (μH : Measure H) [μH.IsHaarMeasure] [μH.Regular] :
    ∃! μQ : @Measure (G ⧸ H) (borel (G ⧸ H)),
      @Measure.IsHaarMeasure (G ⧸ H) _ _ (borel (G ⧸ H)) μQ ∧
      @Measure.Regular (G ⧸ H) (borel (G ⧸ H)) _ μQ ∧ IsWeilCompatible H μG μH μQ := by
  sorry

/-- The Fourier transform of the fibre integral is the restriction of the Fourier transform to
the annihilator (README §4.3). -/
theorem fourierTransform_fibreIntegral [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) (μG : Measure G) [μG.IsHaarMeasure] [μG.Regular]
    (μH : Measure H) [μH.IsHaarMeasure] [μH.Regular]
    (μQ : @Measure (G ⧸ H) (borel (G ⧸ H))) (hμ : IsWeilCompatible H μG μH μQ)
    (hμQ : @Measure.IsHaarMeasure (G ⧸ H) _ _ (borel (G ⧸ H)) μQ)
    (hμQ' : @Measure.Regular (G ⧸ H) (borel (G ⧸ H)) _ μQ)
    (f : G → ℂ) (hf : Integrable f μG) (η : PontryaginDual (G ⧸ H)) :
    ∫ q, fibreIntegral H μH f q * (η q : ℂ) ∂μQ =
      fourierTransform μG f (PontryaginDual.map (quotientMap H) η) := by
  sorry

/-- **Poisson summation for a closed subgroup, almost everywhere** (README §4.3). The measure
`νQ` on the dual of `G ⧸ H` is the dual of `μQ`; under README §1.3 it is the measure on `H^⊥`. -/
theorem poisson_summation_ae [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) (μG : Measure G) [μG.IsHaarMeasure] [μG.Regular]
    (μH : Measure H) [μH.IsHaarMeasure] [μH.Regular]
    (μQ : @Measure (G ⧸ H) (borel (G ⧸ H))) (hμ : IsWeilCompatible H μG μH μQ)
    (hμQ : @Measure.IsHaarMeasure (G ⧸ H) _ _ (borel (G ⧸ H)) μQ)
    (hμQ' : @Measure.Regular (G ⧸ H) (borel (G ⧸ H)) _ μQ)
    (νQ : @Measure (PontryaginDual (G ⧸ H)) (borel _))
    (hν : IsDualHaar μQ νQ)
    (f : G → ℂ) (hf : Integrable f μG)
    (hf' : Integrable
      (fun η : PontryaginDual (G ⧸ H) =>
        fourierTransform μG f (PontryaginDual.map (quotientMap H) η)) νQ) :
    ∀ᵐ q ∂μQ, fibreIntegral H μH f q =
      ∫ η : PontryaginDual (G ⧸ H),
        fourierTransform μG f (PontryaginDual.map (quotientMap H) η) * conj (η q : ℂ) ∂νQ := by
  sorry

/-- **Poisson summation for a closed subgroup, pointwise** (README §4.3): when every fibre
integral exists and the fibre integral is continuous on `G`, the formula holds at every point. -/
theorem poisson_summation [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    (hH : IsClosed (H : Set G)) (μG : Measure G) [μG.IsHaarMeasure] [μG.Regular]
    (μH : Measure H) [μH.IsHaarMeasure] [μH.Regular]
    (μQ : @Measure (G ⧸ H) (borel (G ⧸ H))) (hμ : IsWeilCompatible H μG μH μQ)
    (hμQ : @Measure.IsHaarMeasure (G ⧸ H) _ _ (borel (G ⧸ H)) μQ)
    (hμQ' : @Measure.Regular (G ⧸ H) (borel (G ⧸ H)) _ μQ)
    (νQ : @Measure (PontryaginDual (G ⧸ H)) (borel _))
    (hν : IsDualHaar μQ νQ)
    (f : G → ℂ) (hf : Integrable f μG)
    (hf' : Integrable
      (fun η : PontryaginDual (G ⧸ H) =>
        fourierTransform μG f (PontryaginDual.map (quotientMap H) η)) νQ)
    (hfib : ∀ x : G, Integrable (fun h : H => f (x * h)) μH)
    (hcont : Continuous fun x : G => ∫ h : H, f (x * h) ∂μH) (x : G) :
    ∫ h : H, f (x * h) ∂μH =
      ∫ η : PontryaginDual (G ⧸ H),
        fourierTransform μG f (PontryaginDual.map (quotientMap H) η) *
          conj (η (x : G ⧸ H) : ℂ) ∂νQ := by
  sorry

/-- **Compatibility of the dual measures** (README §4.4): if `(μG, μH, μQ)` is compatible for
`H ≤ G`, then the dual measure `νG` on `Ĝ`, the measure on `H^⊥` corresponding to the dual `νQ` of
`μQ`, and the measure on `Ĝ ⧸ H^⊥` corresponding to the dual `νH` of `μH` are compatible for
`H^⊥ ≤ Ĝ`. -/
theorem IsWeilCompatible.dual [LocallyCompactSpace G] [T2Space G] {H : Subgroup G}
    (hH : IsClosed (H : Set G)) {μG : Measure G} [μG.IsHaarMeasure] [μG.Regular]
    {μH : Measure H} [μH.IsHaarMeasure] [μH.Regular]
    {μQ : @Measure (G ⧸ H) (borel (G ⧸ H))} (hμ : IsWeilCompatible H μG μH μQ)
    (hμQ : @Measure.IsHaarMeasure (G ⧸ H) _ _ (borel (G ⧸ H)) μQ)
    (hμQ' : @Measure.Regular (G ⧸ H) (borel (G ⧸ H)) _ μQ)
    [MeasurableSpace (PontryaginDual G)] [BorelSpace (PontryaginDual G)]
    [MeasurableSpace (PontryaginDual H)] [BorelSpace (PontryaginDual H)]
    (νG : Measure (PontryaginDual G)) (hνG : IsDualHaar μG νG)
    (νH : Measure (PontryaginDual H)) (hνH : IsDualHaar μH νH)
    (νQ : @Measure (PontryaginDual (G ⧸ H)) (borel _)) (hνQ : IsDualHaar μQ νQ)
    (ν : Measure (annihilator (H : Set G)))
    (hν : ν.map Subtype.val =
      @Measure.map _ _ (borel _) _ (PontryaginDual.map (quotientMap H)) νQ)
    (ρ : @Measure (PontryaginDual G ⧸ annihilator (H : Set G)) (borel _))
    (hρ : @Measure.map _ _ (borel _) _
      (QuotientGroup.lift (annihilator (H : Set G))
        (PontryaginDual.map (inclusion H) : PontryaginDual G →* PontryaginDual H)
        (fun χ hχ => PontryaginDual.ext fun y => hχ y y.2)) ρ = νH) :
    IsWeilCompatible (annihilator (H : Set G)) νG ν ρ := by
  sorry

/-- **Poisson summation for a uniform lattice** (README §4.5): for a discrete subgroup `H` with
compact quotient, counting measure on `H` and `c` the total mass of the compatible measure on
`G ⧸ H`, `∑ h, f (x * h) = c⁻¹ * ∑ χ ∈ H^⊥, f̂ χ * conj (χ x)`. -/
theorem poisson_summation_lattice [LocallyCompactSpace G] [T2Space G] (H : Subgroup G)
    [DiscreteTopology H] [CompactSpace (G ⧸ H)] (μG : Measure G) [μG.IsHaarMeasure] [μG.Regular]
    (μQ : @Measure (G ⧸ H) (borel (G ⧸ H))) (hμ : IsWeilCompatible H μG Measure.count μQ)
    (hμQ : @Measure.IsHaarMeasure (G ⧸ H) _ _ (borel (G ⧸ H)) μQ)
    (hμQ' : @Measure.Regular (G ⧸ H) (borel (G ⧸ H)) _ μQ)
    (f : G → ℂ) (hf : Integrable f μG)
    (hsum : Summable fun η : PontryaginDual (G ⧸ H) =>
      ‖fourierTransform μG f (PontryaginDual.map (quotientMap H) η)‖)
    (habs : ∀ x : G, Summable fun h : H => ‖f (x * h)‖)
    (hcont : Continuous fun x : G => ∑' h : H, f (x * h)) (x : G) :
    ∑' h : H, f (x * h) = ((μQ Set.univ).toReal : ℂ)⁻¹ *
      ∑' η : PontryaginDual (G ⧸ H),
        fourierTransform μG f (PontryaginDual.map (quotientMap H) η) *
          conj (η (x : G ⧸ H) : ℂ) := by
  sorry

end Fourier

end Commutative

end TauCetiRoadmap.LocallyCompactAbelianGroups
