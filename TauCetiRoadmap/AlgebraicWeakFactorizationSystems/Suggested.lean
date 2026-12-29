module

public import Mathlib

/-!
# Algebraic weak factorization systems and their cofibrant generation: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms
for algebraic weak factorization systems (README §2.1.2) and their accessibility (README §2.1.4),
and states the comparison with accessible weak factorization systems (README §7.4.1), admitted with
`sorry`. So that these can be written, it restates in its own namespace five definitions of
`ModelCategoryTheory/WeakFactorizationSystems`: the endofunctors `lFun`, `rFun` of a functorial
factorization with their copoint and point (WeakFactorizationSystems §3.1.1) and `IsAccessibleWFS`
(WeakFactorizationSystems §3.2.1).

Not statable at the pins:

* the Beck theorem (README §3.2.2) and the semantics of README §4.4.2 and §4.4.3. They need the
  double categories `R-𝔸lg` and `L-ℂoalg` (README §3.1.2), which are in neither pinned library, and
  the vertical category of a strict double category with its functor to `Arrow C` (README §3.1.1),
  which Tau Ceti does not have;
* the existence theorem for a small double category of maps (README §7.3.1) and the
  characterization of accessible algebraic weak factorization systems (README §7.3.3). They need the
  same double categories and, in addition, the double category `𝕁⧄` of maps with lifting operations
  against a double category `𝕁` over the squares (README §6.4.1);
* Garner's small object argument (README §6.2.3), the generation of every algebraic weak
  factorization system by its double category of coalgebras (README §6.5.1), the generating double
  category on `0, 1, 2, 3` (README §6.4.3) and the example showing that small categories of maps do
  not suffice (README §6.3.1). They need the same carriers: `R-𝔸lg`, `𝕁⧄` and the category `(J⧄)₁`
  of maps with lifting operations against a category `J` over the arrows (README §6.1.1);
* the liftings along adjoints (README §7.2.3), which need the pullback of `R-𝔸lg` along the double
  functor `Sq(F)` (README §3.1.1, §7.2.1).
-/

@[expose] public section

namespace TauCetiRoadmap.AlgebraicWeakFactorizationSystems

open CategoryTheory Limits MorphismProperty

universe w v u

variable {C : Type u} [Category.{v} C]

/-! ## Definitions restated from WeakFactorizationSystems -/

/-- A weak factorization system on a locally presentable category is accessible when it has a
functorial factorization whose middle-object functor is accessible. This is the definition of
WeakFactorizationSystems §3.2.1, restated here so that the comparison of README §7.4.1 can be
written. (GKR, Def. 2.4.) -/
def IsAccessibleWFS (L R : MorphismProperty C) : Prop :=
  IsLocallyPresentable.{w} C ∧ IsWeakFactorizationSystem L R ∧
    ∃ h : FunctorialFactorizationData L R, h.Z.IsAccessible.{w}

section Endofunctors

variable {L R : MorphismProperty C} (F : FunctorialFactorizationData L R)

/-- The endofunctor `Lfun` of `Arrow C` sending `f` to the first map `i_f` of its factorization.
This is the definition of WeakFactorizationSystems §3.1.1, restated here so that `AlgebraicWFS` can
be written. -/
def lFun : Arrow C ⥤ Arrow C where
  obj f := Arrow.mk (F.i.app f)
  map φ := Arrow.homMk φ.left (F.Z.map φ) (F.i.naturality φ)

/-- The endofunctor `Rfun` of `Arrow C` sending `f` to the second map `p_f` of its factorization.
This is the definition of WeakFactorizationSystems §3.1.1, restated here so that `AlgebraicWFS` can
be written. -/
def rFun : Arrow C ⥤ Arrow C where
  obj f := Arrow.mk (F.p.app f)
  map φ := Arrow.homMk (F.Z.map φ) φ.right (F.p.naturality φ)

/-- The copoint `ε : Lfun ⟶ 𝟭`, with components `(𝟙, p_f)`. This is the definition of
WeakFactorizationSystems §3.1.1, restated here so that `AlgebraicWFS` can be written. -/
def copoint : lFun F ⟶ 𝟭 (Arrow C) where
  app f := Arrow.homMk (𝟙 f.left) (F.p.app f) (by simp [lFun])
  naturality f g φ := by
    ext
    · exact (Category.comp_id _).trans (Category.id_comp _).symm
    · exact F.p.naturality φ

/-- The point `η : 𝟭 ⟶ Rfun`, with components `(i_f, 𝟙)`. This is the definition of
WeakFactorizationSystems §3.1.1, restated here so that `AlgebraicWFS` can be written. -/
def point : 𝟭 (Arrow C) ⟶ rFun F where
  app f := Arrow.homMk (F.i.app f) (𝟙 f.right) (by simp [rFun])
  naturality f g φ := by
    ext
    · exact F.i.naturality φ
    · exact (Category.comp_id _).trans (Category.id_comp _).symm

end Endofunctors

/-! ## Layer 2: algebraic weak factorization systems -/

/-- An algebraic weak factorization system whose functorial factorization realizes `(L, R)`: a
comultiplication `δ` making `(Lfun, ε, δ)` a comonad, a multiplication `μ` making `(Rfun, η, μ)` a
monad, and the canonical transformation `Δ : Rfun ⋙ Lfun ⟶ Lfun ⋙ Rfun`, whose components are the
middle maps of `δ_f` and `μ_f`, a distributive law. When `(L, R)` is a weak factorization system it
is the underlying weak factorization system of README §2.1.3. (README §2.1.2; BG, §2.2; GKR,
Def. 3.2.) -/
structure AlgebraicWFS (L R : MorphismProperty C) where
  /-- The functorial factorization. -/
  fact : FunctorialFactorizationData L R
  /-- The comultiplication of the comonad `Lfun`. -/
  δ : lFun fact ⟶ lFun fact ⋙ lFun fact
  /-- The multiplication of the monad `Rfun`. -/
  μ : rFun fact ⋙ rFun fact ⟶ rFun fact
  left_counit (f : Arrow C) : δ.app f ≫ (copoint fact).app ((lFun fact).obj f) = 𝟙 _
  right_counit (f : Arrow C) : δ.app f ≫ (lFun fact).map ((copoint fact).app f) = 𝟙 _
  coassoc (f : Arrow C) :
    δ.app f ≫ (lFun fact).map (δ.app f) = δ.app f ≫ δ.app ((lFun fact).obj f)
  left_unit (f : Arrow C) : (point fact).app ((rFun fact).obj f) ≫ μ.app f = 𝟙 _
  right_unit (f : Arrow C) : (rFun fact).map ((point fact).app f) ≫ μ.app f = 𝟙 _
  assoc (f : Arrow C) :
    (rFun fact).map (μ.app f) ≫ μ.app f = μ.app ((rFun fact).obj f) ≫ μ.app f
  /-- The canonical transformation `Lfun (Rfun f) ⟶ Rfun (Lfun f)`, determined by `Δ_left` and
  `Δ_right`. -/
  Δ : rFun fact ⋙ lFun fact ⟶ lFun fact ⋙ rFun fact
  Δ_left (f : Arrow C) : (Δ.app f).left = (δ.app f).right
  Δ_right (f : Arrow C) : (Δ.app f).right = (μ.app f).left
  Δ_point (f : Arrow C) :
    (lFun fact).map ((point fact).app f) ≫ Δ.app f = (point fact).app ((lFun fact).obj f)
  Δ_copoint (f : Arrow C) :
    Δ.app f ≫ (rFun fact).map ((copoint fact).app f) = (copoint fact).app ((rFun fact).obj f)
  Δ_μ (f : Arrow C) :
    (lFun fact).map (μ.app f) ≫ Δ.app f =
      Δ.app ((rFun fact).obj f) ≫ (rFun fact).map (Δ.app f) ≫ μ.app ((lFun fact).obj f)
  Δ_δ (f : Arrow C) :
    Δ.app f ≫ (rFun fact).map (δ.app f) =
      δ.app ((rFun fact).obj f) ≫ (lFun fact).map (Δ.app f) ≫ Δ.app ((lFun fact).obj f)

/-- An algebraic weak factorization system is accessible when `C` is locally presentable and its
middle-object functor is accessible. (README §2.1.4; BG, §4.5.) -/
def AlgebraicWFS.IsAccessible {L R : MorphismProperty C} (A : AlgebraicWFS L R) : Prop :=
  IsLocallyPresentable.{w} C ∧ A.fact.Z.IsAccessible.{w}

/-! ## Layer 7: accessible weak factorization systems -/

/-- A weak factorization system is accessible exactly when it underlies an accessible algebraic weak
factorization system. (README §7.4.1; GKR, Prop. 3.5; Rosický, Thm 4.3.) -/
theorem isAccessibleWFS_iff_exists_algebraicWFS (L R : MorphismProperty C) :
    IsAccessibleWFS.{w} L R ↔
      IsWeakFactorizationSystem L R ∧ ∃ A : AlgebraicWFS L R, A.IsAccessible.{w} := by
  sorry

end TauCetiRoadmap.AlgebraicWeakFactorizationSystems
