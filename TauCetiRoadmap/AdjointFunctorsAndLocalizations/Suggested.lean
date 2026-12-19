module

public import Mathlib.AlgebraicTopology.Quasicategory.StrictBicategory
public import Mathlib.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Inner.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.Finite
public import Mathlib.AlgebraicTopology.SimplicialSet.Homotopy
public import Mathlib.AlgebraicTopology.SimplicialSet.Nerve
public import Mathlib.CategoryTheory.Bicategory.Adjunction.Basic
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.HasPullback
public import Mathlib.Data.List.TFAE
public import TauCeti.AlgebraicTopology.Quasicategory.Localization
public import TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.Composition
public import TauCeti.AlgebraicTopology.Quasicategory.Postcomposition
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.Cartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.Core
public import TauCeti.AlgebraicTopology.Quasicategory.Slice
public import TauCeti.AlgebraicTopology.SimplicialSet.Comma
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible
public import TauCeti.AlgebraicTopology.SimplicialSet.Fiber
public import TauCeti.AlgebraicTopology.SimplicialSet.Join.StdSimplex

/-!
# Adjoint functors and localizations of ∞-categories: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the headline theorems of the
README against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the simple
definitions their statements need. ∞-categories are quasicategories in `SSet.{u}`, functors are
maps of simplicial sets, and a natural transformation from `F` to `G` is a `1`-simplex of the
internal hom `(ihom C).obj D` whose faces are the vertices of `F` and `G` (`SSet.ihomObj₀Equiv`).
Localization is Tau Ceti's `SSet.IsLocalization`.

The headline theorems stated here:
* §2.2.1, comparison with the homotopy 2-category:
  `compatibleUpToHomotopy_iff_exists_adjunction`, `hasRightAdjoint_iff_isLeftAdjoint`;
* §4.2.4, reflective subcategories: `hasLeftAdjoint_ι_iff_isReflective`,
  `hasRightAdjoint_ι_iff_isCoreflective`;
* §5.1.3, adjunctions as bicartesian fibrations over `Δ[1]`:
  `isLeftAdjointTo_iff_exists_bicartesianFibration`;
* §6.2.2, the space of adjoints with their units: `rightAdjointsWithUnit_contractible`,
  `leftAdjointsWithUnit_contractible`;
* §6.2.3, cores of left and right adjoints: `exists_homotopyEquiv_core_leftAdjointFunctors`;
* §7.1.5, the theorem on short morphisms: `innerAnodyneExtensions_shortSubcomplex_ι`;
* §9.1.3, reflective localizations: `exists_fullyFaithful_rightAdjoint_iff`,
  `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint`,
  `exists_fullyFaithful_leftAdjoint_iff`;
* §9.2.5, localizing collections: `isLocalizing_tfae`;
* §11.1.4, fiberwise localization: `isLocalization_of_fiberwise`;
* §13.2.4, the poset theorem: `exists_isUniversallyLocalizing_nerve`,
  `exists_isUniversallyLocalizing_nerve_of_finite`.

Parts of these sections that are not stated here, and why:
* §5.1.3: the clauses that the fibration can be taken to be the relative join `C ⋆_D D` and that
  any two such fibrations are equivalent over `Δ[1]`; the pinned libraries have no relative join
  of simplicial sets.
* §6.2.2: the counit forms (pairs `(G, ε)` and `(F, ε)` in slices) are the unit forms stated here
  for the opposite ∞-categories, and are not stated separately.
* §6.2.3: the trivial Kan fibrations from the core of the ∞-category `Adj(C, D)` of triples
  `(F, G, η)` onto the two cores, which are the route to the homotopy equivalence stated here.
-/

@[expose] public section

noncomputable section

open CategoryTheory MonoidalCategory MonoidalClosed CartesianMonoidalCategory Simplicial SSet
  Limits

namespace TauCetiRoadmap.AdjointFunctorsAndLocalizations

universe u

/-! ## Layer 2: Adjunctions of ∞-categories and the homotopy 2-category -/

/-- 2.1.1 (Kerodon, Def. 6.2.1.1). For maps `F : C ⟶ D` and `G : D ⟶ C`, the `1`-simplices `η`
of `Fun(C, C)` and `ε` of `Fun(D, D)` are natural transformations `η : id_C → G ∘ F` and
`ε : F ∘ G → id_D` that are compatible up to homotopy: (Z1) a `2`-simplex of `Fun(C, D)` has
first edge the whiskering `F η` (postcomposition with `F`), second edge `ε F` (precomposition with
`F`) and long edge the identity of `F`; (Z2) a `2`-simplex of `Fun(D, C)` has edges `η G`, `G ε`
and the identity of `G`. -/
def CompatibleUpToHomotopy {C D : SSet.{u}} (F : C ⟶ D) (G : D ⟶ C)
    (η : ((ihom C).obj C) _⦋1⦌) (ε : ((ihom D).obj D) _⦋1⦌) : Prop :=
  ((ihom C).obj C).δ 1 η = (ihomObj₀Equiv C C).symm (𝟙 C) ∧
  ((ihom C).obj C).δ 0 η = (ihomObj₀Equiv C C).symm (F ≫ G) ∧
  ((ihom D).obj D).δ 1 ε = (ihomObj₀Equiv D D).symm (G ≫ F) ∧
  ((ihom D).obj D).δ 0 ε = (ihomObj₀Equiv D D).symm (𝟙 D) ∧
  (∃ σ : ((ihom C).obj D) _⦋2⦌,
    ((ihom C).obj D).δ 2 σ = ((ihom C).map F).app _ η ∧
    ((ihom C).obj D).δ 0 σ = ((pre F).app D).app _ ε ∧
    ((ihom C).obj D).δ 1 σ = ((ihom C).obj D).σ 0 ((ihomObj₀Equiv C D).symm F)) ∧
  (∃ τ : ((ihom D).obj C) _⦋2⦌,
    ((ihom D).obj C).δ 2 τ = ((pre G).app C).app _ η ∧
    ((ihom D).obj C).δ 0 τ = ((ihom D).map G).app _ ε ∧
    ((ihom D).obj C).δ 1 τ = ((ihom D).obj C).σ 0 ((ihomObj₀Equiv D C).symm G))

/-- 2.1.2 (Kerodon, Def. 6.2.1.2). `η : id_C → G ∘ F` is the unit of an adjunction between `F`
and `G`: some counit is compatible with it up to homotopy. -/
def IsAdjunctionUnit {C D : SSet.{u}} (F : C ⟶ D) (G : D ⟶ C) (η : ((ihom C).obj C) _⦋1⦌) :
    Prop :=
  ∃ ε, CompatibleUpToHomotopy F G η ε

/-- 2.1.2. `F` is left adjoint to `G`: there is a unit `η : id_C → G ∘ F` of an adjunction. -/
def IsLeftAdjointTo {C D : SSet.{u}} (F : C ⟶ D) (G : D ⟶ C) : Prop :=
  ∃ η, IsAdjunctionUnit F G η

/-- 2.1.2. `F` admits a right adjoint. -/
def HasRightAdjoint {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∃ G, IsLeftAdjointTo F G

/-- 2.1.2. `G` admits a left adjoint. -/
def HasLeftAdjoint {C D : SSet.{u}} (G : D ⟶ C) : Prop :=
  ∃ F, IsLeftAdjointTo F G

/-- 2.1.2. `LFun(C, D)`: the full subcategory of `Fun(C, D)` on the functors with a right
adjoint. -/
abbrev leftAdjointFunctors (C D : SSet.{u}) : ((ihom C).obj D).Subcomplex :=
  ((ihom C).obj D).fullEnhancedSubcategory fun v ↦ HasRightAdjoint (ihomObj₀Equiv C D v)

/-- 2.1.2. `RFun(D, C)`: the full subcategory of `Fun(D, C)` on the functors with a left
adjoint. -/
abbrev rightAdjointFunctors (D C : SSet.{u}) : ((ihom D).obj C).Subcomplex :=
  ((ihom D).obj C).fullEnhancedSubcategory fun v ↦ HasLeftAdjoint (ihomObj₀Equiv D C v)

/-- 2.2.1. The `2`-morphism `[α] : f ⟶ g` of the strict bicategory `SSet.QCat.bicategory` given by
the homotopy class of an edge `α` of `Fun(X, Y)` from the vertex of `f` to the vertex of `g`. -/
def twoMorphismOfEdge {X Y : QCat.{u}} {f g : X ⟶ Y}
    (α : Edge ((ihomObj₀Equiv X.obj Y.obj).symm f.hom) ((ihomObj₀Equiv X.obj Y.obj).symm g.hom)) :
    f ⟶ g :=
  ⟨eqToHom (QCat.homEquiv_eq_mk f) ≫ HomotopyCategory.homMk α ≫
    eqToHom (QCat.homEquiv_eq_mk g).symm⟩

/-- 2.2.1 (Kerodon, Rem. 6.2.1.4). For functors `F : C → D`, `G : D → C` of ∞-categories and
natural transformations `η : id_C → G ∘ F`, `ε : F ∘ G → id_D`, the pair `(η, ε)` is compatible up
to homotopy exactly when `([η], [ε])` is an adjunction `F ⊣ G` in the homotopy 2-category
`SSet.QCat.bicategory`. -/
theorem compatibleUpToHomotopy_iff_exists_adjunction {C D : QCat.{u}} (F : C ⟶ D) (G : D ⟶ C)
    (η : Edge ((ihomObj₀Equiv C.obj C.obj).symm (𝟙 C.obj))
      ((ihomObj₀Equiv C.obj C.obj).symm (F.hom ≫ G.hom)))
    (ε : Edge ((ihomObj₀Equiv D.obj D.obj).symm (G.hom ≫ F.hom))
      ((ihomObj₀Equiv D.obj D.obj).symm (𝟙 D.obj))) :
    CompatibleUpToHomotopy F.hom G.hom η.edge ε.edge ↔
      ∃ adj : Bicategory.Adjunction F G,
        adj.unit = twoMorphismOfEdge η ∧ adj.counit = twoMorphismOfEdge ε := by
  sorry

/-- 2.2.1. A functor of ∞-categories admits a right adjoint exactly when it is a left adjoint
`1`-morphism of the homotopy 2-category `SSet.QCat.bicategory`. -/
theorem hasRightAdjoint_iff_isLeftAdjoint {C D : QCat.{u}} (F : C ⟶ D) :
    HasRightAdjoint F.hom ↔ Bicategory.IsLeftAdjoint F := by
  sorry

/-! ## Layer 4: Reflective subcategories -/

/-- 4.1.1. Precomposition with an edge `u : x ⟶ y` on morphism spaces into `z`,
`Hom(y, z) ⟶ Hom(x, z)`, through Tau Ceti's composition of mapping spaces. -/
def precompMappingSpace {X : SSet.{u}} [X.Quasicategory] {x y : X _⦋0⦌} (u : Edge x y)
    (z : X _⦋0⦌) : (X.mappingSpace y z : SSet.{u}) ⟶ (X.mappingSpace x z : SSet.{u}) :=
  lift (const (mappingSpace.obj₀Equiv.symm u)) (𝟙 _) ≫ mappingSpace.comp x y z

/-- 4.1.1 (Kerodon, Def. 6.2.2.1). For the full subcategory on a predicate `P` of vertices, `u` is
a local equivalence: precomposition with `u` is a homotopy equivalence of morphism spaces into
every object satisfying `P`. -/
def IsLocalEquivalence {X : SSet.{u}} [X.Quasicategory] (P : X _⦋0⦌ → Prop) {x y : X _⦋0⦌}
    (u : Edge x y) : Prop :=
  ∀ z, P z → IsWeakHomotopyEquivalence (precompMappingSpace u z)

/-- 4.1.1 (Kerodon, Def. 6.2.2.1). `u` is a colocal equivalence for the full subcategory on `P`:
postcomposition with `u` is a homotopy equivalence of (right) morphism spaces out of every object
satisfying `P`. -/
def IsColocalEquivalence {X : SSet.{u}} [X.Quasicategory] (P : X _⦋0⦌ → Prop) {x y : X _⦋0⦌}
    (u : Edge x y) : Prop :=
  ∀ w, P w → IsWeakHomotopyEquivalence (rightMappingSpace.postcomp w u)

/-- 4.1.2 (Kerodon, Def. 6.2.2.6). The full subcategory on `P` is reflective: every object `x` has
a reflection, a local equivalence `x ⟶ y` with `P y`. -/
def IsReflective {X : SSet.{u}} [X.Quasicategory] (P : X _⦋0⦌ → Prop) : Prop :=
  ∀ x, ∃ y, P y ∧ ∃ u : Edge x y, IsLocalEquivalence P u

/-- 4.1.2 (Kerodon, Def. 6.2.2.6). The full subcategory on `P` is coreflective: every object `y`
has a coreflection, a colocal equivalence `x ⟶ y` with `P x`. -/
def IsCoreflective {X : SSet.{u}} [X.Quasicategory] (P : X _⦋0⦌ → Prop) : Prop :=
  ∀ y, ∃ x, P x ∧ ∃ u : Edge x y, IsColocalEquivalence P u

/-- 4.2.4 (Kerodon, Prop. 6.2.2.18; HTT, Prop. 5.2.7.8). The inclusion of a full subcategory of an
∞-category admits a left adjoint exactly when the subcategory is reflective. -/
theorem hasLeftAdjoint_ι_iff_isReflective {C : SSet.{u}} [C.Quasicategory] (P : C _⦋0⦌ → Prop) :
    HasLeftAdjoint (C.fullEnhancedSubcategory P).ι ↔ IsReflective P := by
  sorry

/-- 4.2.4 (Kerodon, Prop. 6.2.2.18). The inclusion of a full subcategory of an ∞-category admits a
right adjoint exactly when the subcategory is coreflective. -/
theorem hasRightAdjoint_ι_iff_isCoreflective {C : SSet.{u}} [C.Quasicategory]
    (P : C _⦋0⦌ → Prop) :
    HasRightAdjoint (C.fullEnhancedSubcategory P).ι ↔ IsCoreflective P := by
  sorry

/-! ## Layer 5: Correspondences -/

/-- 5.1.3 (HTT, Def. 5.2.2.1 and Prop. 5.2.2.8; Kerodon, Prop. 6.2.5.4). Functors `F : C → D` and
`G : D → C` of ∞-categories are adjoint exactly when there are a cartesian and cocartesian
fibration `U : M → Δ[1]`, categorical equivalences `i₀`, `i₁` onto its fibers, and maps
`h : C × Δ[1] → M`, `h' : D × Δ[1] → M` over `Δ[1]` from `i₀` to `i₁ ∘ F` with cocartesian edges
`{c} × Δ[1]`, respectively from `i₀ ∘ G` to `i₁` with cartesian edges `{d} × Δ[1]`. -/
theorem isLeftAdjointTo_iff_exists_bicartesianFibration {C D : SSet.{u}} [C.Quasicategory]
    [D.Quasicategory] (F : C ⟶ D) (G : D ⟶ C) :
    IsLeftAdjointTo F G ↔
      ∃ (M : SSet.{u}) (U : M ⟶ Δ[1]) (_ : CartesianFibration U) (_ : CoCartesianFibration U)
        (i₀ : C ⟶ fiber U (stdSimplex.obj₀Equiv.symm 0))
        (i₁ : D ⟶ fiber U (stdSimplex.obj₀Equiv.symm 1)) (h : C ⊗ Δ[1] ⟶ M)
        (h' : D ⊗ Δ[1] ⟶ M),
        QCat.IsCategoricalEquivalence (X := ⟨C, inferInstance⟩)
          (Y := ⟨fiber U (stdSimplex.obj₀Equiv.symm 0), inferInstance⟩) (ObjectProperty.homMk i₀) ∧
        QCat.IsCategoricalEquivalence (X := ⟨D, inferInstance⟩)
          (Y := ⟨fiber U (stdSimplex.obj₀Equiv.symm 1), inferInstance⟩) (ObjectProperty.homMk i₁) ∧
        h ≫ U = snd _ _ ∧ ι₀ ≫ h = i₀ ≫ (fiber U _).ι ∧ ι₁ ≫ h = F ≫ i₁ ≫ (fiber U _).ι ∧
        (∀ c : C _⦋0⦌, (Edge.mk' (yonedaEquiv (lift (const c) (𝟙 Δ[1]) ≫ h))).IsCoCartesian U) ∧
        h' ≫ U = snd _ _ ∧ ι₁ ≫ h' = i₁ ≫ (fiber U _).ι ∧ ι₀ ≫ h' = G ≫ i₀ ≫ (fiber U _).ι ∧
        ∀ d : D _⦋0⦌, (Edge.mk' (yonedaEquiv (lift (const d) (𝟙 Δ[1]) ≫ h'))).IsCartesian U := by
  sorry

/-! ## Layer 6: Local existence and the space of adjoints -/

/-- 6.2. For a vertex `p` of the comma simplicial set `A ×_B B_{b/}` of `i : A ⟶ B` under `b`, the
edge of `B` from `b` that `p` carries. -/
def commaEdge {A B : SSet.{u}} (i : A ⟶ B) (b : B _⦋0⦌) (p : (comma i b) _⦋0⦌) : B _⦋1⦌ :=
  yonedaEquiv ((join.stdSimplexIso 0 0).inv ≫
    (coslice.homEquiv (yonedaEquiv.symm ((comma.toCoslice i b).app _ p))).val)

/-- 6.2.2. `A_F^{unit}`: the full simplicial subset of the comma `A_F` of precomposition with
`F : C ⟶ D` under `id_C`, whose vertices are the pairs `(G, η : id_C → G ∘ F)`, on the pairs with
`η` the unit of an adjunction. -/
def rightAdjointsWithUnit {C D : SSet.{u}} (F : C ⟶ D) :
    (comma ((pre F).app C) ((ihomObj₀Equiv C C).symm (𝟙 C))).Subcomplex :=
  (comma ((pre F).app C) ((ihomObj₀Equiv C C).symm (𝟙 C))).fullEnhancedSubcategory fun p ↦
    IsAdjunctionUnit F (ihomObj₀Equiv D C ((comma.π _ _).app _ p)) (commaEdge _ _ p)

/-- 6.2.2. The full simplicial subset of the comma `B_G` of postcomposition with `G : D ⟶ C` under
`id_C`, whose vertices are the pairs `(F, η : id_C → G ∘ F)`, on the pairs with `η` the unit of an
adjunction. -/
def leftAdjointsWithUnit {C D : SSet.{u}} (G : D ⟶ C) :
    (comma ((ihom C).map G) ((ihomObj₀Equiv C C).symm (𝟙 C))).Subcomplex :=
  (comma ((ihom C).map G) ((ihomObj₀Equiv C C).symm (𝟙 C))).fullEnhancedSubcategory fun p ↦
    IsAdjunctionUnit (ihomObj₀Equiv C D ((comma.π _ _).app _ p)) G (commaEdge _ _ p)

/-- 6.2.2. For a functor `F` of ∞-categories, the right adjoints of `F` with their units form a Kan
complex which is empty or contractible, and nonempty exactly when `F` admits a right adjoint. The
sources have no numbered statement of it (Kerodon, Warning 6.2.1.20, and HTT, Rem. 5.2.2.2, assert
it informally); the proof is the route of §6.2.1, units being initial objects of the comma. -/
theorem rightAdjointsWithUnit_contractible {C D : SSet.{u}} [C.Quasicategory] [D.Quasicategory]
    (F : C ⟶ D) :
    KanComplex (rightAdjointsWithUnit F : SSet.{u}) ∧
      (IsEmpty ((rightAdjointsWithUnit F : SSet.{u}) _⦋0⦌) ∨
        IsWeaklyContractible (rightAdjointsWithUnit F : SSet.{u})) ∧
      (Nonempty ((rightAdjointsWithUnit F : SSet.{u}) _⦋0⦌) ↔ HasRightAdjoint F) := by
  sorry

/-- 6.2.2. For a functor `G` of ∞-categories, the left adjoints of `G` with their units form a Kan
complex which is empty or contractible, and nonempty exactly when `G` admits a left adjoint. -/
theorem leftAdjointsWithUnit_contractible {C D : SSet.{u}} [C.Quasicategory] [D.Quasicategory]
    (G : D ⟶ C) :
    KanComplex (leftAdjointsWithUnit G : SSet.{u}) ∧
      (IsEmpty ((leftAdjointsWithUnit G : SSet.{u}) _⦋0⦌) ∨
        IsWeaklyContractible (leftAdjointsWithUnit G : SSet.{u})) ∧
      (Nonempty ((leftAdjointsWithUnit G : SSet.{u}) _⦋0⦌) ↔ HasLeftAdjoint G) := by
  sorry

/-- 6.2.3 (a consequence on cores of the equivalence `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` of HTT,
Prop. 5.2.6.2). The cores of `LFun(C, D)` and `RFun(D, C)` are homotopy equivalent, by a map
sending each functor to a right adjoint of it. -/
theorem exists_homotopyEquiv_core_leftAdjointFunctors {C D : SSet.{u}} [C.Quasicategory]
    [D.Quasicategory] :
    ∃ (φ : ((leftAdjointFunctors C D : SSet.{u}).core : SSet.{u}) ⟶
        ((rightAdjointFunctors D C : SSet.{u}).core : SSet.{u}))
      (ψ : ((rightAdjointFunctors D C : SSet.{u}).core : SSet.{u}) ⟶
        ((leftAdjointFunctors C D : SSet.{u}).core : SSet.{u})),
      Nonempty (Homotopy (φ ≫ ψ) (𝟙 _)) ∧ Nonempty (Homotopy (ψ ≫ φ) (𝟙 _)) ∧
      ∀ v : ((leftAdjointFunctors C D : SSet.{u}).core : SSet.{u}) _⦋0⦌,
        IsLeftAdjointTo (ihomObj₀Equiv C D v.1.1) (ihomObj₀Equiv D C (φ.app _ v).1.1) := by
  sorry

/-! ## Layer 7: ∞-categories with short morphisms -/

/-- 7.1.1. For a vertex `p` of the slice `C_{/z}` over a vertex `z` of `C`, the edge `x ⟶ z` of `C`
that `p` carries; through it the objects of `C_{/z}` are the morphisms of `C` with target `z`. -/
def sliceEdge {C : SSet.{u}} (z : C _⦋0⦌) (p : (slice (yonedaEquiv.symm z)) _⦋0⦌) : C _⦋1⦌ :=
  yonedaEquiv ((join.stdSimplexIso 0 0).inv ≫ (slice.homEquiv (yonedaEquiv.symm p)).val)

/-- 7.1.2 (Kerodon, Def. 6.2.7.4, with Def. 6.2.7.1 and Rem. 6.2.7.9). `S` is a class of short
morphisms for the ∞-category `C`: (1) it contains every identity; (2) in a `2`-simplex whose long
edge and second edge lie in `S`, the first edge lies in `S`; (3) every morphism `f : x ⟶ z` has an
`S`-optimal factorization, that is, for every object `z` the full subcategory of the slice `C_{/z}`
on the morphisms of `S` is reflective; (4) every morphism is a composite of morphisms of `S`: the
long edge of an `n`-simplex whose spine lies in `S`. -/
def IsShortMorphismClass {C : SSet.{u}} [C.Quasicategory] (S : Set (C _⦋1⦌)) : Prop :=
  (∀ x : C _⦋0⦌, C.σ 0 x ∈ S) ∧
  (∀ σ : C _⦋2⦌, C.δ 1 σ ∈ S → C.δ 0 σ ∈ S → C.δ 2 σ ∈ S) ∧
  (∀ z : C _⦋0⦌, IsReflective fun p : (slice (yonedaEquiv.symm z)) _⦋0⦌ ↦ sliceEdge z p ∈ S) ∧
  ∀ f : C _⦋1⦌, ∃ (n : ℕ) (σ : C _⦋n⦌),
    C.map (SimplexCategory.mkOfLe 0 (Fin.last n) (Fin.zero_le _)).op σ = f ∧
    ∀ i : Fin n, C.map (SimplexCategory.mkOfSucc i).op σ ∈ S

/-- 7.1.2 (Kerodon, Notation 6.2.7.6). `C^short`: the largest simplicial subset of `C` all of whose
edges lie in `S`. Its simplices are the `σ` with `σ(i) ⟶ σ(j)` in `S` for all `i ≤ j`. -/
def shortSubcomplex {C : SSet.{u}} (S : Set (C _⦋1⦌)) : C.Subcomplex :=
  ⨆ (A : C.Subcomplex) (_ : A.obj (Opposite.op ⦋1⦌) ⊆ S), A

/-- 7.1.5 (Kerodon, Thm 6.2.7.10). For a class `S` of short morphisms of an ∞-category `C`, the
inclusion `C^short ⊆ C` is inner anodyne. -/
theorem innerAnodyneExtensions_shortSubcomplex_ι {C : SSet.{u}} [C.Quasicategory]
    (S : Set (C _⦋1⦌)) (hS : IsShortMorphismClass S) :
    innerAnodyneExtensions (shortSubcomplex S).ι := by
  sorry

/-! ## Layer 9: Reflective localizations and local objects -/

/-- 9.1.1. The edges `w` of `C` that `F` carries to isomorphisms, the collection `W_F`. -/
def invertedEdges {C D : SSet.{u}} (F : C ⟶ D) : Set (C _⦋1⦌) :=
  {w | ((Edge.mk' w).map F).IsEquivalence}

/-- 9.1.3 (Kerodon, Prop. 6.3.3.7; HTT, Prop. 5.2.7.12). A functor of ∞-categories admits a fully
faithful right adjoint exactly when it admits a right adjoint and is a localization at some
collection of morphisms. -/
theorem exists_fullyFaithful_rightAdjoint_iff {C D : SSet.{u}} [C.Quasicategory]
    [D.Quasicategory] (F : C ⟶ D) :
    (∃ G, IsLeftAdjointTo F G ∧ IsFullyFaithful G) ↔
      (∃ W, IsLocalization F W) ∧ HasRightAdjoint F := by
  sorry

/-- 9.1.3 (Kerodon, Prop. 6.3.3.7, (1) ⇒ (2), with Prop. 6.3.3.3; HTT, Prop. 5.2.7.12). A functor
of ∞-categories with a fully faithful right adjoint is a localization at the morphisms it carries
to isomorphisms. -/
theorem isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint {C D : SSet.{u}}
    [C.Quasicategory] [D.Quasicategory] {F : C ⟶ D} {G : D ⟶ C} (hFG : IsLeftAdjointTo F G)
    (hG : IsFullyFaithful G) : IsLocalization F (invertedEdges F) := by
  sorry

/-- 9.1.3 (Kerodon, Variant 6.3.3.9). A functor of ∞-categories admits a fully faithful left
adjoint exactly when it admits a left adjoint and is a localization at some collection of
morphisms. -/
theorem exists_fullyFaithful_leftAdjoint_iff {C D : SSet.{u}} [C.Quasicategory]
    [D.Quasicategory] (F : C ⟶ D) :
    (∃ G, IsLeftAdjointTo G F ∧ IsFullyFaithful G) ↔
      (∃ W, IsLocalization F W) ∧ HasLeftAdjoint F := by
  sorry

/-- 9.2.1 (Kerodon, Def. 6.2.3.1). An object `z` is local for a collection `W` of morphisms:
precomposition with each `w ∈ W` is a homotopy equivalence of morphism spaces into `z`. -/
def IsLocalObject {X : SSet.{u}} [X.Quasicategory] (W : Set (X _⦋1⦌)) (z : X _⦋0⦌) : Prop :=
  ∀ w ∈ W, IsWeakHomotopyEquivalence (precompMappingSpace (Edge.mk' w) z)

/-- 9.2.3 (Kerodon, Def. 6.2.3.11). A collection `W` of morphisms is localizing: it contains the
isomorphisms, it has the two-out-of-three property for the edges `δ₂ σ`, `δ₀ σ`, `δ₁ σ` of every
`2`-simplex `σ`, and every object maps by a morphism of `W` to a `W`-local object. -/
def IsLocalizing {X : SSet.{u}} [X.Quasicategory] (W : Set (X _⦋1⦌)) : Prop :=
  (∀ ⦃x y : X _⦋0⦌⦄ (e : Edge x y), e.IsEquivalence → e.edge ∈ W) ∧
  (∀ σ : X _⦋2⦌, (X.δ 2 σ ∈ W → X.δ 0 σ ∈ W → X.δ 1 σ ∈ W) ∧
    (X.δ 2 σ ∈ W → X.δ 1 σ ∈ W → X.δ 0 σ ∈ W) ∧ (X.δ 0 σ ∈ W → X.δ 1 σ ∈ W → X.δ 2 σ ∈ W)) ∧
  ∀ x, ∃ y, IsLocalObject W y ∧ ∃ u : Edge x y, u.edge ∈ W

/-- 9.2.5 (Kerodon, Prop. 6.2.3.14). For a collection `W` of morphisms of an ∞-category the
following are equivalent: (a) the full subcategory of `W`-local objects is reflective and `W` is
its class of local equivalences; (b) `W` is the class of local equivalences of some reflective
subcategory; (c) `W` is localizing; (d) `W` contains the isomorphisms, satisfies (2⁻) (in a
`2`-simplex whose second edge lies in `W`, the first lies in `W` exactly when the long edge does)
and every object maps by a morphism of `W` to a `W`-local object. -/
theorem isLocalizing_tfae {X : SSet.{u}} [X.Quasicategory] (W : Set (X _⦋1⦌)) :
    List.TFAE
      [IsReflective (IsLocalObject W) ∧
          W = {w | IsLocalEquivalence (IsLocalObject W) (Edge.mk' w)},
        ∃ P : X _⦋0⦌ → Prop, IsReflective P ∧ W = {w | IsLocalEquivalence P (Edge.mk' w)},
        IsLocalizing W,
        (∀ ⦃x y : X _⦋0⦌⦄ (e : Edge x y), e.IsEquivalence → e.edge ∈ W) ∧
          (∀ σ : X _⦋2⦌, X.δ 0 σ ∈ W → (X.δ 2 σ ∈ W ↔ X.δ 1 σ ∈ W)) ∧
          ∀ x, ∃ y, IsLocalObject W y ∧ ∃ u : Edge x y, u.edge ∈ W] := by
  sorry

/-! ## Layer 11: Fiberwise localization -/

/-- 11.1.4. The map of fibers `E_c ⟶ E'_{F' c}` induced by a commutative square
`F ≫ U' = U ≫ F'`. -/
def fiberMap {E E' C C' : SSet.{u}} (U : E ⟶ C) (U' : E' ⟶ C') (F : E ⟶ E') (F' : C ⟶ C')
    (sq : F ≫ U' = U ≫ F') (c : C _⦋0⦌) :
    (fiber U c : SSet.{u}) ⟶ (fiber U' (F'.app _ c) : SSet.{u}) :=
  fiber.lift ((fiber U c).ι ≫ F) U' (F'.app _ c) (by
    rw [Category.assoc, sq, ← Category.assoc, fiber.ι_comp, const_comp])

/-- 11.1.4 (Kerodon, Thm 6.3.4.1). Let `U` and `U'` be cocartesian fibrations and `F`, `F'` a
commutative square from `U` to `U'` with `F` preserving cocartesian edges. If each map of fibers
`F_c` is a localization at `W' c` and `F'` is a localization at `W`, then `F` is a localization at
the union of the images of the `W' c` and of the `U`-cocartesian edges lying over `W`. -/
theorem isLocalization_of_fiberwise {E E' C C' : SSet.{u}} (U : E ⟶ C) (U' : E' ⟶ C')
    [CoCartesianFibration U] [CoCartesianFibration U'] (F : E ⟶ E') (F' : C ⟶ C')
    (sq : F ≫ U' = U ≫ F')
    (hF : ∀ ⦃x y : E _⦋0⦌⦄ (e : Edge x y), e.IsCoCartesian U → (e.map F).IsCoCartesian U')
    (W' : ∀ c : C _⦋0⦌, Set ((fiber U c : SSet.{u}) _⦋1⦌))
    (hfib : ∀ c, IsLocalization (fiberMap U U' F F' sq c) (W' c))
    (W : Set (C _⦋1⦌)) (hbase : IsLocalization F' W) :
    IsLocalization F
      ({e | ∃ c, ∃ w ∈ W' c, (fiber U c).ι.app _ w = e} ∪
        {e | (Edge.mk' e).IsCoCartesian U ∧ U.app _ e ∈ W}) := by
  sorry

/-! ## Layer 12: Universally localizing morphisms -/

/-- 12.1.1 (Kerodon, Def. 6.3.5.1). `f : X ⟶ S` is universally localizing: for every
`g : S' ⟶ S`, the projection `S' ×_S X ⟶ S'` is a localization at some set of edges. -/
def IsUniversallyLocalizing {X S : SSet.{u}} (f : X ⟶ S) : Prop :=
  ∀ ⦃S' : SSet.{u}⦄ (g : S' ⟶ S), ∃ W, IsLocalization (pullback.snd f g) W

/-! ## Layer 13: Subdivision, nonsingular simplicial sets and posets -/

/-- 13.2.4 (Kerodon, Thm 6.3.6.1). Every simplicial set receives a universally localizing map from
the nerve of a partially ordered set. -/
theorem exists_isUniversallyLocalizing_nerve (S : SSet.{u}) :
    ∃ (A : Type u) (_ : PartialOrder A) (f : nerve A ⟶ S), IsUniversallyLocalizing f := by
  sorry

/-- 13.2.4 (Kerodon, Variant 6.3.6.17). Every finite simplicial set receives a universally
localizing map from the nerve of a finite partially ordered set. -/
theorem exists_isUniversallyLocalizing_nerve_of_finite (S : SSet.{u}) [S.Finite] :
    ∃ (A : Type u) (_ : PartialOrder A) (_ : Finite A) (f : nerve A ⟶ S),
      IsUniversallyLocalizing f := by
  sorry

end TauCetiRoadmap.AdjointFunctorsAndLocalizations
