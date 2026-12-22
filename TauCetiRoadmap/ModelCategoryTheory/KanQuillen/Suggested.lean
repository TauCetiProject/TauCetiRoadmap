module

public import Mathlib
public import TauCeti.AlgebraicTopology.SimplicialObject.Bisimplicial
public import TauCeti.AlgebraicTopology.SimplicialObject.Matching
public import TauCeti.AlgebraicTopology.SimplicialSet.Fiber
public import TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.HomotopyGroup
public import TauCeti.AlgebraicTopology.SimplicialSet.Subdivision
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakEquivalence
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# The Kan–Quillen model structure: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It imports Mathlib
and, from the pinned Tau Ceti, the homotopy groups `SSet.KanComplex.π`, the weakly contractible
simplicial sets `SSet.IsWeaklyContractible`, the weak homotopy equivalences
`SSet.IsWeakHomotopyEquivalence`, the realization weak equivalences (the scoped instance
`SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences`, active here since
`SSet.modelCategoryQuillen` is open), the fibers `SSet.fiber`, the last-vertex map
`TauCeti.SSet.lastVertex`, the diagonal `CategoryTheory.SimplicialObject.diag` and the matching
maps `CategoryTheory.SimplicialObject.matchingMap`.

Cofibrations are the monomorphisms and fibrations the Kan fibrations, Mathlib's scoped classes in
`SSet.modelCategoryQuillen`. Weak equivalences are Tau Ceti's `SSet.IsWeakHomotopyEquivalence`.

The file defines the class of morphisms `weakHomotopyEquivalences`, the comparison `toEx` of
README §2.1.3, Kan's `exInfty` of §2.2.1 (with the iterates `exIter` of `SSet.ex`), and the
`n`-connective simplicial sets `IsConnective` and maps `IsConnectiveMap` of §4.1.1 and §4.1.2. It
states, each admitted with `sorry`: the existence of the model structure (README §1.2.1, §2.3.2),
the characterizations of trivial fibrations and of anodyne extensions (§2.3.2), left properness
(§1.2.2), right properness (§2.3.1), stability under filtered colimits (§3.3.2), Whitehead's
theorem for Kan complexes and through `exInfty` (§3.2.3), the simplexwise criterion (§3.4.1), the
connectivity of diagonals (§4.4.3), the hypercover statement (§4.4.4) and the comparison with the
realization weak equivalences (§6.1.1). The fibrant objects of the model structure are the Kan
complexes by Mathlib's definition of `SSet.KanComplex`, once its fibrations are Mathlib's.

Headline statement not stated here, with what is missing at the pins: combinatoriality (§1.2.2).
No class of combinatorial model categories exists at the pins (Part ModelCategories §4.1.1 defines
one); for this structure its content is that the cofibrations are `modelCategoryQuillen.I.rlp.llp`,
Tau Ceti's `SSet.modelCategoryQuillen.llp_rlp_I`, and the trivial cofibrations
`modelCategoryQuillen.J.rlp.llp`, Mathlib's `SSet.anodyneExtensions_eq_llp_rlp` with
`anodyneExtensions_eq` below.
-/

public section

open CategoryTheory Limits MorphismProperty HomotopicalAlgebra Simplicial Opposite
open SSet SSet.modelCategoryQuillen

universe u

namespace TauCetiRoadmap.ModelCategoryTheory.KanQuillen

/-- The weak homotopy equivalences `SSet.IsWeakHomotopyEquivalence`, as a class of morphisms.
(README, Conventions; Kerodon, Def. 3.1.7.12.) -/
def weakHomotopyEquivalences : MorphismProperty SSet.{u} :=
  fun _ _ f ↦ IsWeakHomotopyEquivalence f

/-- The Kan–Quillen model structure exists: cofibrations the monomorphisms, weak equivalences the
weak homotopy equivalences, fibrations the Kan fibrations. (README §1.2.1, §2.3.2; Cisinski,
Thms 3.1.8, 3.1.29.) -/
theorem exists_modelCategoryKanQuillen :
    ∃ M : ModelCategory SSet.{u},
      @weakEquivalences _ _ M.categoryWithWeakEquivalences = weakHomotopyEquivalences.{u} ∧
        @cofibrations _ _ M.categoryWithCofibrations = monomorphisms SSet.{u} ∧
        @fibrations _ _ M.categoryWithFibrations = fibrations SSet.{u} := by
  sorry

/-- The maps with the right lifting property against all monomorphisms are exactly the Kan
fibrations that are weak homotopy equivalences. (README §2.3.2; Cisinski, Thm 3.1.29.) -/
theorem rlp_monomorphisms_eq :
    (monomorphisms SSet.{u}).rlp = fibrations SSet.{u} ⊓ weakHomotopyEquivalences.{u} := by
  sorry

/-- The anodyne extensions are exactly the monomorphisms that are weak homotopy equivalences.
(README §2.3.2; Cisinski, Thm 3.1.29.) -/
theorem anodyneExtensions_eq :
    anodyneExtensions.{u} = monomorphisms SSet.{u} ⊓ weakHomotopyEquivalences.{u} := by
  sorry

/-- Left properness: a pushout of a weak homotopy equivalence along a monomorphism is a weak
homotopy equivalence. (README §1.2.2.) -/
theorem isWeakHomotopyEquivalence_of_isPushout {A B C D : SSet.{u}} {f : A ⟶ C} {i : A ⟶ B}
    {j : C ⟶ D} {g : B ⟶ D} (h : IsPushout f i j g) [Mono i] [IsWeakHomotopyEquivalence f] :
    IsWeakHomotopyEquivalence g := by
  sorry

/-- Right properness: a pullback of a weak homotopy equivalence along a Kan fibration is a weak
homotopy equivalence. (README §2.3.1; Cisinski, Cor. 3.1.28.) -/
theorem isWeakHomotopyEquivalence_of_isPullback {P T X S : SSet.{u}} {fst : P ⟶ T}
    {snd : P ⟶ X} {v : T ⟶ S} {p : X ⟶ S} (h : IsPullback fst snd v p) [Fibration p]
    [IsWeakHomotopyEquivalence v] : IsWeakHomotopyEquivalence snd := by
  sorry

/-- The comparison `ρ : 𝟭 ⟶ ex` of README §2.1.3: at `X` it is the map `X ⟶ Ex X` adjoint to the
last-vertex map `sd X ⟶ X`, Tau Ceti's `TauCeti.SSet.lastVertex`. (Cisinski, Prop. 3.1.21.) -/
noncomputable def toEx : 𝟭 SSet.{u} ⟶ ex :=
  sdExAdjunction.unit ≫ Functor.whiskerRight TauCeti.SSet.lastVertex ex

/-- The `k`-th iterate `Ex^k` of Mathlib's `SSet.ex`, the newest `ex` applied last. -/
noncomputable def exIter (k : ℕ) : SSet.{u} ⥤ SSet.{u} :=
  Nat.rec (𝟭 SSet.{u}) (fun _ F ↦ F ⋙ ex) k

/-- Kan's `Ex^∞` of README §2.2.1: the colimit of `X ⟶ Ex X ⟶ Ex² X ⟶ ⋯`, whose map
`Ex^k X ⟶ Ex^(k+1) X` is `toEx` at `Ex^k X`. (Cisinski, 3.1.22.) -/
noncomputable def exInfty : SSet.{u} ⥤ SSet.{u} :=
  colimit (Functor.ofSequence fun k ↦
    (Functor.whiskerLeft (exIter k) toEx : exIter.{u} k ⟶ exIter (k + 1)))

/-- Weak homotopy equivalences are stable under filtered colimits. (README §3.3.2; Kerodon,
Prop. 3.2.8.3.) -/
theorem isStableUnderFilteredColimits_weakHomotopyEquivalences :
    weakHomotopyEquivalences.{u}.IsStableUnderFilteredColimits.{u, u} := by
  sorry

/-- Whitehead's theorem: a map of Kan complexes is a weak homotopy equivalence exactly when it
induces a bijection on `π₀` and a bijection on `π (n + 1)` at every vertex. (README §3.2.3;
Kerodon, Thm 3.2.7.1; Cisinski, Cor. 3.8.14.) -/
theorem isWeakHomotopyEquivalence_iff_bijective_mapπ {X Y : SSet.{u}} [KanComplex X]
    [KanComplex Y] (f : X ⟶ Y) :
    IsWeakHomotopyEquivalence f ↔ Function.Bijective (mapπ₀ f) ∧
      ∀ (n : ℕ) (x : X _⦋0⦌),
        Function.Bijective (KanComplex.π.map (n := n + 1) f (rfl : f.app _ x = _)) := by
  sorry

/-- Whitehead's theorem through `Ex^∞`: a map `f` of simplicial sets is a weak homotopy equivalence
exactly when `exInfty.map f` induces a bijection on `π₀` and a bijection on `π (n + 1)` at every
vertex. (README §3.2.3; Cisinski, Cor. 3.8.14.) -/
theorem isWeakHomotopyEquivalence_iff_bijective_mapπ_exInfty {X Y : SSet.{u}} (f : X ⟶ Y) :
    IsWeakHomotopyEquivalence f ↔ Function.Bijective (mapπ₀ (exInfty.map f)) ∧
      ∀ (n : ℕ) (x : (exInfty.obj X) _⦋0⦌),
        Function.Bijective
          (KanComplex.π.map (n := n + 1) (exInfty.map f) (rfl : (exInfty.map f).app _ x = _)) := by
  sorry

/-- The simplexwise criterion: a map whose pullback along every simplex of its target is weakly
contractible is a weak homotopy equivalence. (README §3.4.1; Kerodon, Cor. 3.4.2.17.) -/
theorem isWeakHomotopyEquivalence_of_isWeaklyContractible_pullback {X S : SSet.{u}} (p : X ⟶ S)
    (h : ∀ (k : ℕ) (σ : Δ[k] ⟶ S) (P : SSet.{u}) (fst : P ⟶ Δ[k]) (snd : P ⟶ X),
      IsPullback fst snd σ p → IsWeaklyContractible P) :
    IsWeakHomotopyEquivalence p := by
  sorry

/-- The `n`-connective simplicial sets of README §4.1.1, `n : ℤ`: for `n ≥ 0`, `exInfty.obj X` is
non-empty and its homotopy groups `π m` vanish at every vertex for `m < n` (for `m = 0`, it is
connected); every simplicial set is `n`-connective for `n < 0`. (Kerodon, Def. 3.5.1.1,
Rem. 3.5.1.2, Variant 3.5.1.6.) -/
def IsConnective (n : ℤ) (X : SSet.{u}) : Prop :=
  0 ≤ n → Nonempty ((exInfty.obj X) _⦋0⦌) ∧
    ∀ (m : ℕ) (x : (exInfty.obj X) _⦋0⦌), (m : ℤ) < n →
      Subsingleton (KanComplex.π m (exInfty.obj X) x)

/-- The `n`-connective maps of README §4.1.2: for every factorization of `exInfty.map f` as an
anodyne extension followed by a Kan fibration, the fibers of the fibration over all vertices are
`n`-connective. (Kerodon, Def. 3.5.1.13, Variant 3.5.1.15; Prop. 3.5.1.22 for the fibers.) -/
def IsConnectiveMap (n : ℤ) {X Y : SSet.{u}} (f : X ⟶ Y) : Prop :=
  ∀ ⦃Z : SSet.{u}⦄ (i : exInfty.obj X ⟶ Z) (p : Z ⟶ exInfty.obj Y) [Fibration p],
    anodyneExtensions i → i ≫ p = exInfty.map f →
      ∀ y : (exInfty.obj Y) _⦋0⦌, IsConnective n (fiber p y : SSet.{u})

/-- Connectivity of diagonals: a map `f` of bisimplicial sets whose components `f_k` in outer
degree `k` are weak homotopy equivalences for `k ≤ n` has an `n`-connective diagonal. (README
§4.4.3; HTT, Lemma 6.5.3.10, in the case of spaces.) -/
theorem isConnectiveMap_diag {X Y : SimplicialObject SSet.{u}} (f : X ⟶ Y) (n : ℕ)
    (hf : ∀ k ≤ n, IsWeakHomotopyEquivalence (f.app (op ⦋k⦌))) :
    IsConnectiveMap n ((SimplicialObject.diag (Type u)).map f) := by
  sorry

/-- Hypercovers: let `U` be an augmented simplicial object in simplicial sets over `X`, that is, a
simplicial object of `Over X`. If the augmentation `U₀ ⟶ X` and the matching maps
`U_(n+1) ⟶ M_(n+1)(U)`, computed in `Over X`, are Kan fibrations surjective on `π₀`, then the map
from the diagonal of `U` to `X` is a weak homotopy equivalence. In `Over X` the matching object
in degree `1` is `U₀ ×_X U₀`. (README §4.4.4; HTT, Lemma 6.5.3.11 with Rem. 6.5.4.7, in the case
of spaces.) -/
theorem isWeakHomotopyEquivalence_diag_of_matchingMap {X : SSet.{u}}
    (U : SimplicialObject (Over X))
    (h₀ : Fibration (U _⦋0⦌).hom ∧ Function.Surjective (mapπ₀ (U _⦋0⦌).hom))
    (h : ∀ n : ℕ, Fibration (U.matchingMap n).left ∧
      Function.Surjective (mapπ₀ (U.matchingMap n).left)) :
    IsWeakHomotopyEquivalence ((SimplicialObject.diag (Type u)).map
      (Functor.whiskerLeft U (Over.forgetCocone X).ι) :
        (SimplicialObject.diag (Type u)).obj (U ⋙ Over.forget X) ⟶ X) := by
  sorry

/-- A map of simplicial sets is a weak homotopy equivalence exactly when its geometric
realization is a weak homotopy equivalence, that is, exactly when it is a weak equivalence for
Tau Ceti's scoped `SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences`. (README §6.1.1;
Kerodon, Cor. 3.6.4.3.) -/
theorem isWeakHomotopyEquivalence_iff_weakEquivalence {X Y : SSet.{u}} (f : X ⟶ Y) :
    IsWeakHomotopyEquivalence f ↔ HomotopicalAlgebra.WeakEquivalence f := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.KanQuillen
