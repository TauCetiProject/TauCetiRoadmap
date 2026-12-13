import TauCeti.Algebra.Coalgebra.Comodule.Basic
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian
import TauCeti.Algebra.Coalgebra.Comodule.Convolution.Basic
import TauCeti.Algebra.Coalgebra.Subcoalgebra.Basic
import TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras.Suggested

/-!
# Semi-infinite highest weight categories: selected foundation interfaces

**This file is not the roadmap and is not exhaustive.** `README.md` is definitive.
These prototypes fix lower-finite saturation and the native right-comodule convention.
The signed projective axiom and the three distinct infinite flag interfaces below
use the finite-flag definition and native filtrations. Realizations, Serre truncations,
and coends require the equivalences in Layers 0–4. The stratum composites below
take a landing proof for each restriction to flags. To prove the equivalences one
needs the signed tilting generators and the finite-support or coend action. The
three-factor bases use those common generators and their stratum maps. For §6.6
the quotient must first be supplied with its inherited highest weight structure.
The native coalgebra and comodule carriers are used directly.
-/

namespace TauCetiRoadmap.RepresentationTheory.SemiInfiniteHighestWeightCategories

universe u v w

/-- §2.3 uses the native finite-saturation theorem rather than a new order structure. -/
example {I : Type u} [Preorder I] [LocallyFiniteOrderBot I]
    {s : Set I} (hs : s.Finite) : (lowerClosure s : Set I).Finite :=
  hs.lowerClosure

section Support

open scoped TensorProduct

variable {k : Type u} [Field k]
variable {C : Type v} [AddCommGroup C] [Module k C] [Coalgebra k C]
variable {M : Type w} [AddCommGroup M] [Module k M] [TauCeti.Comodule k C M]

/-- The linear factorization condition underlying corestriction to a subcoalgebra.
Layer 0 uses the native corestriction/comodule APIs to equip the factorization with its axioms. -/
def CoactionFactorsThrough (D : TauCeti.Subcoalgebra k C) : Prop :=
  LinearMap.range (TauCeti.Comodule.coact (R := k) (C := C) (M := M)) ≤
    LinearMap.range (D.carrier.subtype.lTensor M)

/-- §0.1 uses the existing finite-dimensional comodule carrier. -/
example [Module.Finite k M] : TauCeti.FGComoduleCat k C :=
  TauCeti.FGComoduleCat.of (R := k) (C := C) M

/-- The native convolution algebra action used by §0.1, including its action laws. -/
noncomputable def dualAction (f : C →ₗ[k] k) (m : M) : M :=
  TauCeti.Comodule.convolutionAction (R := k) (C := C) (M := M) (WithConv.toConv f) m

end Support

section SignedFlags

open CategoryTheory CategoryTheory.Limits
open TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras

variable {B Λ : Type u} [PartialOrder Λ]
variable {D : Type v} [Category.{w} D] [Abelian D]

/-- The two local choices for a signed stratification in §1.2. -/
inductive Sign where
  | positive
  | negative

/-- Use the full standard at a positive stratum. -/
def signedStandard (ε : Λ → Sign) (ρ : B → Λ) (Δ properΔ : B → D) (b : B) : D :=
  match ε (ρ b) with
  | .positive => Δ b
  | .negative => properΔ b

/-- Use the proper costandard at a positive stratum. -/
def signedCostandard (ε : Λ → Sign) (ρ : B → Λ) (nabla properNabla : B → D) (b : B) : D :=
  match ε (ρ b) with
  | .positive => properNabla b
  | .negative => nabla b

/-- §1.2's projective axiom, on the distinguished objects already constructed in §1.1.
Equal strata are allowed and the projective need not be the simple's cover. -/
def SignedProjectiveAxiom (ρ : B → Λ) (Δε : B → D) : Prop :=
  ∀ b, ∃ S : ShortComplex D, S.ShortExact ∧ Projective S.X₂ ∧
    Nonempty (S.X₃ ≅ Δε b) ∧
    hasFiniteFlag (fun X => ∃ c, ρ b ≤ ρ c ∧ Nonempty (X ≅ Δε c)) S.X₁

variable (Ω : Type u) [PartialOrder Ω] [OrderBot Ω]

/-- §2.2(1), the upper finite ascending standard flag. -/
structure UpperAscendingFlag [IsDirected Ω (· ≤ ·)] (Δε : B → D) (M : D) where
  filtration : Filtration M Ω
  bottom : IsZero (filtration.obj ⊥)
  exhaustive : IsColimit (Cocone.mk M filtration.ι)
  increments (a b : Ω) (h : a < b) :
    hasFiniteFlag (fun X => ∃ c, Nonempty (X ≅ Δε c))
      (cokernel (filtration.diagram.map (homOfLE h.le)))

/-- §2.2(2), the upper finite descending costandard flag.
The universal condition says that the intersection of all levels is zero. -/
structure UpperDescendingFlag [IsDirected Ω (· ≤ ·)] (nablaε : B → D) (M : D) where
  filtration : Filtration M Ωᵒᵈ
  initial : IsIso (filtration.ι.app (⊥ : Ω))
  separated (X : D) (f : X ⟶ M)
    (h : ∀ a : Ω, ∃ g : X ⟶ filtration.obj a, g ≫ filtration.ι.app a = f) : f = 0
  increments (a b : Ω) (h : a < b) :
    hasFiniteFlag (fun X => ∃ c, Nonempty (X ≅ nablaε c))
      (cokernel (filtration.diagram.map
        (homOfLE (show OrderDual.toDual b ≤ OrderDual.toDual a from h.le))))

variable {k : Type u} [Field k] [Linear k D]

/-- §2.2(3), in the lower finite ind-category. Finite Hom dimensions encode the
finite-flag multiplicities, with a bound separately for every simple label. -/
structure LowerAscendingCostandardFlag [IsDirected Ω (· ≤ ·)]
    (Δε nablaε : B → D) (M : D) where
  filtration : Filtration M Ω
  bottom : IsZero (filtration.obj ⊥)
  exhaustive : IsColimit (Cocone.mk M filtration.ι)
  finite_flags (a : Ω) : hasFiniteFlag (fun X => ∃ c, Nonempty (X ≅ nablaε c))
    (filtration.obj a)
  finite_hom (b : B) (a : Ω) : Module.Finite k (Δε b ⟶ filtration.obj a)
  multiplicity_bound (b : B) : ∃ n : ℕ, ∀ a : Ω,
    Module.finrank k (Δε b ⟶ filtration.obj a) ≤ n

/-- §4.1: finite support of every row and every column, not just finite Hom spaces. -/
def IsTiltingBounded (T : B → D) : Prop := ∀ b,
  {a | ∃ f : T a ⟶ T b, f ≠ 0}.Finite ∧
  {a | ∃ f : T b ⟶ T a, f ≠ 0}.Finite

/-- The positive sign pairs standards with proper costandards. -/
example (ρ : B → Λ) (nabla properNabla : B → D) (b : B) :
    signedCostandard (fun _ => .positive) ρ nabla properNabla b = properNabla b := rfl

end SignedFlags

section StratumComparisons

open CategoryTheory

variable {B Λ : Type u} [PartialOrder Λ]

/-- §2.7. The second comparison is only used inside a common stratum. -/
def refinedLE (ρ : B → Λ) (inside : B → B → Prop) (b c : B) : Prop :=
  ρ b < ρ c ∨ (ρ b = ρ c ∧ inside b c)

variable {S U C C' W T : Type v} [Category.{w} S] [Category.{w} U] [Category.{w} C]
    [Category.{w} C'] [Category.{w} W] [Category.{w} T]

/-- §4.4. Factor costandardization through costandard flags before applying Hom.
Use right adjoints to the source quotient and target inclusion. -/
def positiveStratum {j : U ⥤ S} {jStar : S ⥤ U} (_hj : j ⊣ jStar)
    (i : U ⥤ C) (flags : ObjectProperty C) (h : ∀ X, flags ((jStar ⋙ i).obj X))
    (F : flags.FullSubcategory ⥤ C') {i' : W ⥤ C'} {rightTrunc : C' ⥤ W}
    (_hi : i' ⊣ rightTrunc) (j' : W ⥤ T) : S ⥤ T :=
  flags.lift (jStar ⋙ i) h ⋙ F ⋙ rightTrunc ⋙ j'

/-- §4.4. Factor standardization through standard flags before applying cohom.
Use left adjoints to the source quotient and target inclusion. -/
def negativeStratum {j : U ⥤ S} {jShriek : S ⥤ U} (_hj : jShriek ⊣ j)
    (i : U ⥤ C) (flags : ObjectProperty C) (h : ∀ X, flags ((jShriek ⋙ i).obj X))
    (G : flags.FullSubcategory ⥤ C') {i' : W ⥤ C'} {leftTrunc : C' ⥤ W}
    (_hi : leftTrunc ⊣ i') (j' : W ⥤ T) : S ⥤ T :=
  flags.lift (jShriek ⋙ i) h ⋙ G ⋙ leftTrunc ⋙ j'

/-- §4.5. Compare replete tilting classes, allowing a permutation of labels. -/
def IsTiltingRigid {D : Type v} [Category.{w} D] (plus minus : ObjectProperty D) : Prop :=
  ∀ X, plus X ↔ minus X

/-- §6.6. Instantiate D anew in each successive quotient and L with its surviving simples. -/
def vanishingSelfExtTwo {D : Type v} [Category.{w} D] [Abelian D] [HasExt.{w} D]
    (L : B → D) (b : B) : Prop :=
  Subsingleton (Abelian.Ext (L b) (L b) 2)

end StratumComparisons

end TauCetiRoadmap.RepresentationTheory.SemiInfiniteHighestWeightCategories
