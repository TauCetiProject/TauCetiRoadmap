module

public import Mathlib.Algebra.DirectSum.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLog
public import Mathlib.CategoryTheory.Adjunction.Basic
public import Mathlib.CategoryTheory.Linear.Basic
public import Mathlib.CategoryTheory.ObjectProperty.ColimitsOfShape
public import Mathlib.CategoryTheory.ObjectProperty.Orthogonal
public import Mathlib.CategoryTheory.Triangulated.Generators
public import Mathlib.CategoryTheory.Triangulated.TStructure.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import TauCeti.CategoryTheory.GrothendieckGroup.Triangulated.Basic

/-!
# Generation and decompositions of triangulated categories, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need. Sequences of components and of objects are indexed by `Fin n` from `0`, so `A 0` is the
README's `A₁`.

Stated here, every headline theorem of the README:

* Semiorthogonal decompositions (README §2.1(i), (v), §2.2(ii)): under semiorthogonality, towers
  exist exactly when the components generate (`iteratedExtensionProduct_eq_top_iff`); the
  inclusions induce an isomorphism `⊕ᵢ K₀(Aᵢ) ≅ K₀(T)` (`bijective_toAddMonoid_map_K0`); a
  triangulated subcategory `A` is the second component of `⟨A^⊥, A⟩` exactly when its inclusion has
  a right adjoint (`isSemiorthogonalDecomposition_rightOrthogonal_iff`).
* Exceptional collections (README §3.1(iii)–(iv), with the residual component of §3.2): in a
  Hom-finite category over a field, `T = ⟨Ku, ⟨E₁⟩, …, ⟨Eₙ⟩⟩`
  (`isSemiorthogonalDecomposition_residualComponent`), the hull of a nonempty collection is
  admissible (`isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope`), and fullness is `Ku = 0`
  (`isFull_iff_forall_isZero`); a full exceptional collection gives a basis of `K₀`
  (`exists_basis_K0_of_isFull`).
* Generated t-structures (README §7.1(iii)): a class `A` with `ΣA ⊆ A` generates a t-structure
  exactly when every object has a triangle `u → X → v → Σu` with `u ∈ Coprod(A)` and `v` right
  orthogonal to it (`exists_tStructure_le_zero_eq_iff`). This is the aisle criterion for any class
  closed under isomorphisms and `Σ`, read at `Coprod(A)`.
* Categorical entropy (README §8.1(iii)): `(1/N) log δ_t(G, Fᴺ G)` converges in `[−∞, ∞)` to a
  limit that does not depend on the split generator `G` (`exists_tendsto_log_complexity`).

No headline theorem is left out, and none needed a carrier the pins lack. The README's other
notions (levels and Rouquier dimension, decompositions along infinitely many strata, phantoms,
categorical resolutions, silting, approximability, relative homological functors, generation of DG
and `A∞` categories) are definitions with their elementary facts and Checks; they stay in the
README.
-/

@[expose] public section

open CategoryTheory Limits Pretriangulated Filter Topology
open scoped ENNReal

universe w v u

namespace TauCetiRoadmap.TriangulatedGenerationAndDecompositionsDictionary

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-! ## Layer 2: Semiorthogonal decompositions -/

/-- Semiorthogonality of a finite sequence of classes `A 0, …, A (n - 1)` (README §2.1(a)):
there is no nonzero morphism from an object of a later class to an object of an earlier one. -/
def IsSemiorthogonal {n : ℕ} (A : Fin n → ObjectProperty C) : Prop :=
  ∀ ⦃i j : Fin n⦄, i < j → ∀ ⦃X Y : C⦄, A j X → A i Y → ∀ f : X ⟶ Y, f = 0

/-- The iterated extension product `A (n - 1) ⋆ ⋯ ⋆ A 0` (README §2.1(b) and (i)): the objects `X`
with a tower `0 = Xₙ → ⋯ → X₀ = X` whose `k`-th step has its cone in `A (k - 1)`. For `n = 0` it
is the class of zero objects. -/
def iteratedExtensionProduct : {n : ℕ} → (Fin n → ObjectProperty C) → ObjectProperty C
  | 0, _ => fun X => IsZero X
  | _ + 1, A => (iteratedExtensionProduct fun i => A i.succ).extensionProduct (A 0)

/-- A **semiorthogonal decomposition** `T = ⟨A₁, …, Aₙ⟩` (README §2.1; KuznetsovLunts2015
Def 2.1): isomorphism-closed triangulated subcategories, semiorthogonal, such that every object
has a tower with successive cones in `Aₙ, …, A₁`. -/
structure IsSemiorthogonalDecomposition {n : ℕ} (A : Fin n → ObjectProperty C) : Prop where
  isTriangulated (i : Fin n) : (A i).IsTriangulated
  isClosedUnderIsomorphisms (i : Fin n) : (A i).IsClosedUnderIsomorphisms
  isSemiorthogonal : IsSemiorthogonal A
  iteratedExtensionProduct_eq_top : iteratedExtensionProduct A = ⊤

/-- **Towers exist exactly when the components generate** (README §2.1(i); for the notions:
KuznetsovLunts2015 Def 2.1 for the tower form, Kuznetsov2014 Section 1.1 and BondalOrlov1995
Def 2.4 for the generation form). In a triangulated category, let `A 0, …, A (n - 1)` be
semiorthogonal triangulated subcategories. Every object lies in the iterated extension product
exactly when every isomorphism-closed triangulated subcategory containing all `A i` is
everything. -/
theorem iteratedExtensionProduct_eq_top_iff [IsTriangulated C] {n : ℕ}
    (A : Fin n → ObjectProperty C) [∀ i, (A i).IsTriangulated] (hA : IsSemiorthogonal A) :
    iteratedExtensionProduct A = ⊤ ↔
      ∀ P : ObjectProperty C, P.IsTriangulated → P.IsClosedUnderIsomorphisms →
        (∀ i, A i ≤ P) → P = ⊤ := by
  sorry

/-- **Additivity of `K₀`** (README §2.1(v); GorchinskiyOrlov2013 after Def 1.5). For a
semiorthogonal decomposition of an essentially small triangulated category, the inclusions of the
components induce an isomorphism `⊕ᵢ K₀(Aᵢ) ≅ K₀(T)`. The instance binders on the components put
the triangulated structure and the essential smallness on them, so that their `K₀` is defined. -/
theorem bijective_toAddMonoid_map_K0 [IsTriangulated C] [EssentiallySmall.{w} C] {n : ℕ}
    {A : Fin n → ObjectProperty C} [∀ i, (A i).IsTriangulated]
    [∀ i, EssentiallySmall.{w} (A i).FullSubcategory] (hA : IsSemiorthogonalDecomposition A) :
    Function.Bijective (DirectSum.toAddMonoid fun i ↦ TauCeti.TriangulatedK0.map (A i).ι :
      (DirectSum (Fin n) fun i ↦ TauCeti.TriangulatedK0.{w} (A i).FullSubcategory) →+
        TauCeti.TriangulatedK0.{w} C) := by
  sorry

/-- **Right admissibility as a decomposition** (README §2.2(ii); GorchinskiyOrlov2013 Remark 1.2
for the triangle form of right admissibility; Kuznetsov2014 Section 1.1, eq. (1), for admissible
`A`). An isomorphism-closed triangulated subcategory `A` is the second component of a
semiorthogonal decomposition `⟨A^⊥, A⟩` exactly when its inclusion has a right adjoint. -/
theorem isSemiorthogonalDecomposition_rightOrthogonal_iff (A : ObjectProperty C)
    [A.IsTriangulated] [A.IsClosedUnderIsomorphisms] :
    IsSemiorthogonalDecomposition ![A.rightOrthogonal, A] ↔ A.ι.IsLeftAdjoint := by
  sorry

/-! ## Layer 3: Exceptional collections -/

/-- Hom-finiteness over a field `k` (README, Conventions): every `Hom(X, Y⟦m⟧)` is
finite-dimensional, and only finitely many of them are nonzero. -/
def IsHomFinite (k : Type*) [Field k] [Linear k C] : Prop :=
  ∀ X Y : C, (∀ m : ℤ, FiniteDimensional k (X ⟶ Y⟦m⟧)) ∧
    {m : ℤ | Nontrivial (X ⟶ Y⟦m⟧)}.Finite

/-- An **exceptional object** (README §3.1; BondalOrlov1995 Def 2.2): its endomorphism ring is a
division ring (the object is nonzero and every nonzero endomorphism is invertible), and it has no
nonzero morphism to a nonzero shift of itself. -/
structure IsExceptional (E : C) : Prop where
  not_isZero : ¬ IsZero E
  isIso_of_ne_zero (f : E ⟶ E) : f ≠ 0 → IsIso f
  eq_zero_of_ne_zero (m : ℤ) : m ≠ 0 → ∀ f : E ⟶ E⟦m⟧, f = 0

/-- An **exceptional collection** `(E₁, …, Eₙ)` (README §3.1; BondalOrlov1995 Def 2.3): exceptional
objects with no nonzero morphism from `Eᵢ` to any shift of `Eⱼ` when `i > j`. -/
structure IsExceptionalCollection {n : ℕ} (E : Fin n → C) : Prop where
  isExceptional (i : Fin n) : IsExceptional (E i)
  eq_zero ⦃i j : Fin n⦄ : j < i → ∀ (m : ℤ) (f : E i ⟶ (E j)⟦m⟧), f = 0

/-- A collection is **full** (README §3.1) when the category is its triangulated hull: every
isomorphism-closed triangulated subcategory containing `E₁, …, Eₙ` is everything. -/
def IsFull {n : ℕ} (E : Fin n → C) : Prop :=
  ∀ P : ObjectProperty C, P.IsTriangulated → P.IsClosedUnderIsomorphisms → (∀ i, P (E i)) → P = ⊤

/-- The **residual component** `{E₁, …, Eₙ}^⊥` (README §3.2; KuznetsovShinder2025 eq. (1)): the
objects with no nonzero morphism from any shift of any `Eᵢ`. -/
def residualComponent {n : ℕ} (E : Fin n → C) : ObjectProperty C :=
  fun X ↦ ∀ (i : Fin n) (m : ℤ) (f : (E i)⟦m⟧ ⟶ X), f = 0

/-- **The residual decomposition** (README §3.1(iii), §3.2(i); Kuznetsov2014 eq. (5)). In a
triangulated category, Hom-finite over a field `k`, an exceptional collection `(E₁, …, Eₙ)` gives
the semiorthogonal decomposition `T = ⟨Ku, ⟨E₁⟩, …, ⟨Eₙ⟩⟩`, with `Ku` the residual component and
`⟨Eᵢ⟩` the thick closure of `Eᵢ`. -/
theorem isSemiorthogonalDecomposition_residualComponent [IsTriangulated C] (k : Type*) [Field k]
    [Linear k C] (hT : IsHomFinite (C := C) k) {n : ℕ} {E : Fin n → C}
    (hE : IsExceptionalCollection E) :
    IsSemiorthogonalDecomposition
      (Matrix.vecCons (residualComponent E)
        fun i ↦ (ObjectProperty.singleton (E i)).triangEnvelope) := by
  sorry

/-- **The hull of an exceptional collection is admissible** (README §3.1(iii); Kuznetsov2014
Section 1.1 for one exceptional object). In a triangulated category, Hom-finite over a field `k`,
the thick closure of a nonempty exceptional collection has an inclusion with both adjoints. -/
theorem isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope [IsTriangulated C] (k : Type*) [Field k]
    [Linear k C] (hT : IsHomFinite (C := C) k) {n : ℕ} [NeZero n] {E : Fin n → C}
    (hE : IsExceptionalCollection E) :
    (ObjectProperty.ofObj E).triangEnvelope.ι.IsLeftAdjoint ∧
      (ObjectProperty.ofObj E).triangEnvelope.ι.IsRightAdjoint := by
  sorry

/-- **Fullness is the vanishing of the residual component** (README §3.1(iii), §3.2(iii)). In a
triangulated category, Hom-finite over a field `k`, an exceptional collection is full exactly
when its residual component consists of zero objects. -/
theorem isFull_iff_forall_isZero [IsTriangulated C] (k : Type*) [Field k] [Linear k C]
    (hT : IsHomFinite (C := C) k) {n : ℕ} {E : Fin n → C} (hE : IsExceptionalCollection E) :
    IsFull E ↔ ∀ X, residualComponent E X → IsZero X := by
  sorry

/-- **A full exceptional collection is a basis of `K₀`** (README §3.1(iv); GorchinskiyOrlov2013
after Def 1.5). In an essentially small triangulated category with a full exceptional
collection `(E₁, …, Eₙ)`, the classes `[E₁], …, [Eₙ]` form a basis of `K₀(T)`. -/
theorem exists_basis_K0_of_isFull [IsTriangulated C] [EssentiallySmall.{w} C] {n : ℕ}
    {E : Fin n → C} (hE : IsExceptionalCollection E) (hfull : IsFull E) :
    ∃ b : Module.Basis (Fin n) ℤ (TauCeti.TriangulatedK0.{w} C),
      ∀ i, b i = TauCeti.TriangulatedK0.of (E i) := by
  sorry

/-! ## Layer 7: Generated t-structures, approximability and relative homological functors -/

/-- The class `Coprod(A)` (README §7.1; Neeman2024Acta Reminder 2.1): the smallest class containing
`A` and closed under extensions and under coproducts indexed by types in the morphism universe. -/
def coprodClosure (A : ObjectProperty C) : ObjectProperty C :=
  ⨅ (Q : ObjectProperty C) (_ : A ≤ Q) (_ : Q.extensionProduct Q ≤ Q)
    (_ : ∀ J : Type v, Q.IsClosedUnderColimitsOfShape (Discrete J)), Q

/-- **The t-structure generated by a class** (README §7.1(iii); for the notions: Neeman2024Acta
Reminders 2.1 and 2.4, AlonsoJeremiasSouto2003 Section 1, conditions (t1)–(t3)). In a
pretriangulated category with small coproducts, let `A` be a class with `ΣA ⊆ A`. There is a
t-structure whose aisle `le 0` is `Coprod(A)` exactly when every object `X` lies in a
distinguished triangle `u → X → v → Σu` with `u ∈ Coprod(A)` and `v` right orthogonal to
`Coprod(A)`. The statement uses of `Coprod(A)` only that it is closed under isomorphisms and under
`Σ` (README §7.1 and §7.1(i)): it is the aisle criterion for any such class, read at
`Coprod(A)`. The facts that depend on the closure itself are README §7.1(i)–(ii). Small
coproducts are the standing assumption of the sources; `Coprod(A)` is closed under the coproducts
that exist, and the equivalence itself does not use their existence. -/
theorem exists_tStructure_le_zero_eq_iff [HasCoproducts.{v} C] (A : ObjectProperty C)
    (hA : ∀ X, A X → A (X⟦(1 : ℤ)⟧)) :
    (∃ t : Triangulated.TStructure C, t.le 0 = coprodClosure A) ↔
      ∀ X : C, ∃ (u v : C) (f : u ⟶ X) (g : X ⟶ v) (h : v ⟶ u⟦(1 : ℤ)⟧),
        Triangle.mk f g h ∈ distTriang C ∧ coprodClosure A u ∧
          (coprodClosure A).rightOrthogonal v := by
  sorry

/-! ## Layer 8: Complexity and categorical entropy -/

/-- A tower building `E₂ ⊕ E₂′` from shifts of `E₁` (README §8.1;
DimitrovHaidenKatzarkovKontsevich2014 Def 2.1): objects `0 = A₀ → A₁ → ⋯ → A_k ≅ E₂ ⊕ E₂′`
whose `i`-th step has cone `Σ^(nᵢ) E₁`. -/
structure ComplexityTower (E₁ E₂ : C) where
  /-- The number of steps `k`. -/
  length : ℕ
  /-- The objects `A₀, …, A_k`. -/
  obj : Fin (length + 1) → C
  isZero_obj_zero : IsZero (obj 0)
  /-- The steps `A_(i-1) → A_i`. -/
  mor : ∀ i : Fin length, obj i.castSucc ⟶ obj i.succ
  /-- The shifts `nᵢ` of the cones. -/
  shift : Fin length → ℤ
  exists_distTriang : ∀ i : Fin length, ∃ (g : obj i.succ ⟶ E₁⟦shift i⟧)
    (h : E₁⟦shift i⟧ ⟶ (obj i.castSucc)⟦(1 : ℤ)⟧), Triangle.mk (mor i) g h ∈ distTriang C
  /-- The complementary summand `E₂′`. -/
  complement : C
  /-- The identification `A_k ≅ E₂ ⊕ E₂′`. -/
  iso : obj (Fin.last length) ≅ E₂ ⊞ complement

/-- The **complexity** `δ_t(E₁, E₂) ∈ [0, ∞]` (README §8.1;
DimitrovHaidenKatzarkovKontsevich2014 Def 2.1): the infimum of `Σᵢ e^(nᵢ t)` over all towers
building `E₂ ⊕ E₂′` from shifts `Σ^(nᵢ) E₁`; it is `∞` when there is none. -/
noncomputable def complexity (t : ℝ) (E₁ E₂ : C) : ℝ≥0∞ :=
  ⨅ τ : ComplexityTower E₁ E₂, ∑ i, ENNReal.ofReal (Real.exp (τ.shift i * t))

/-- **Categorical entropy exists** (README §8.1(iii); DimitrovHaidenKatzarkovKontsevich2014
Lemma 2.5). In a triangulated category, let `F` be a triangulated endofunctor and `t` real. There
is `h_t(F) ∈ [−∞, ∞)` such that `(1/N) log δ_t(G, F^N G)` tends to `h_t(F)` for every split
generator `G`, that is every `G` whose thick closure is everything. -/
theorem exists_tendsto_log_complexity [IsTriangulated C] (F : C ⥤ C) [F.CommShift ℤ]
    [F.IsTriangulated] (t : ℝ) :
    ∃ h : EReal, h ≠ ⊤ ∧ ∀ G : C, (ObjectProperty.singleton G).IsClassicalTriangulatedGenerator →
      Tendsto (fun N : ℕ ↦ (((N : ℝ)⁻¹ : ℝ) : EReal) * ENNReal.log (complexity t G (F.obj^[N] G)))
        atTop (𝓝 h) := by
  sorry

end TauCetiRoadmap.TriangulatedGenerationAndDecompositionsDictionary
