import TauCeti.Algebra.Category.GradedModuleCat.Abelian
import TauCeti.Algebra.Category.GradedModuleCat.SimpleFamily
import TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras.Suggested

/-!
# Affine highest weight categories and affine quasihereditary algebras

**This file is not the roadmap and is not exhaustive.** `README.md` is definitive.

The prototypes use the graded module category, its explicit shifts and the finite
flags of StratifiedAlgebras. The trace below is its underlying submodule. The
quotient construction still needs its induced grading and its comparison with
the Serre quotient. To state the full chain criterion one needs multiplication
on total graded endomorphisms, the right action on a stratum generator and
transport to the graded quotient algebra at each step. The left tests alone
do not express the right flatness or freeness conditions. The order uses support
in all degrees. The flag definitions separate finite standard flags from
separated, possibly infinite, proper-costandard filtrations. The reconstruction in
§§2.5–2.7 needs the right pushout action on total Ext and the relative projective
presentations. The factorization test takes the resulting projective family as input.
For §4.4 we check normalization given the shift and duality isomorphisms. The
graded coinduction and support comparison remain targets of the README.
-/

namespace TauCetiRoadmap.RepresentationTheory.AffineHighestWeightCategories

open CategoryTheory CategoryTheory.Limits
open TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras

universe u v w

variable {k H : Type u} [Field k] [Ring H] [Algebra k H]

/-- §0.1. Applied to a given grading, which may have a finite negative tail. -/
def LaurentianPieces (𝒜 : ℤ → Submodule k H) : Prop :=
  (∀ d, Module.Finite k (𝒜 d)) ∧ ∃ b : ℤ, ∀ d < b, 𝒜 d = ⊥

/-- §1.4. The extra conditions on an already graded commutative weight algebra. -/
def AffineWeightPieces {B : Type u} [CommRing B] [Nontrivial B] [Algebra k B]
    (ℬ : ℤ → Submodule k B) : Prop :=
  Algebra.FiniteType k B ∧ (∀ d < 0, ℬ d = ⊥) ∧
    ∀ x : B, x ∈ ℬ 0 ↔ ∃ c : k, algebraMap k B c = x

variable {𝒜 : ℤ → Submodule k H} {ι : Type v} {Ξ : Type w}

/-- §0.2. Fix the simple representatives and remove shift ambiguity. -/
def SimpleLabels (L : ι → (TauCeti.gradedFiniteModules 𝒜).FullSubcategory) : Prop :=
  TauCeti.IsExhaustiveGradedSimpleFamily L ∧ (∀ i, Simple (L i).obj) ∧
    ∀ i j (d : ℤ), Nonempty ((L i).obj ≅ (L j).obj.shiftObj d) → i = j ∧ d = 0

variable (P : ι → TauCeti.GradedModuleCat.{u} 𝒜)

/-- §0.3. Support detected by the chosen projective covers in all degrees. -/
def OnSupport (M : TauCeti.GradedModuleCat.{u} 𝒜) (i : ι) : Prop :=
  ∃ d : ℤ, ∃ f : (P i).shiftObj d ⟶ M, f ≠ 0

/-- §1.1. The trace from the excluded orbits, as an underlying submodule. -/
def excludedTrace (allowed : Set ι) (M : TauCeti.GradedModuleCat.{u} 𝒜) : Submodule H M :=
  ⨆ i ∉ allowed, ⨆ d : ℤ, ⨆ f : (P i).shiftObj d ⟶ M, LinearMap.range f.hom

/-- A submodule contains this trace precisely when it contains every shifted image. -/
theorem excludedTrace_le_iff (allowed : Set ι) (M : TauCeti.GradedModuleCat.{u} 𝒜)
    (N : Submodule H M) :
    excludedTrace P allowed M ≤ N ↔
      ∀ i ∉ allowed, ∀ d : ℤ, ∀ f : (P i).shiftObj d ⟶ M, LinearMap.range f.hom ≤ N := by
  simp only [excludedTrace, iSup_le_iff]

/-- §1.2. A higher section must have strictly larger stratum. -/
def HigherShiftedStandard [PartialOrder Ξ] (ρ : ι → Ξ)
    (Δ : ι → TauCeti.GradedModuleCat.{u} 𝒜) (i : ι) :
    ObjectProperty (TauCeti.GradedModuleCat.{u} 𝒜) :=
  fun X => ∃ j, ρ i < ρ j ∧ ∃ d : ℤ, Nonempty (X ≅ (Δ j).shiftObj d)

/-- The trace presentations and the finite flag axiom in §§1.1–1.3, for given covers. -/
def StandardPresentations [PartialOrder Ξ] (ρ : ι → Ξ)
    (Δ : ι → TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  ∀ i, ∃ f : P i ⟶ Δ i, Epi f ∧
    LinearMap.ker f.hom = excludedTrace P {j | ρ j ≤ ρ i} (P i) ∧
    hasFiniteFlag (HigherShiftedStandard ρ Δ i) (kernel f)

/-- §2.1. The support and left decomposition tests for an actual ideal J in
a step algebra with quotient Y. Each orbit of the removed stratum occurs. -/
def StratifyingLeftTests (s : Set ι) (J Y : TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  (∀ d : ℤ, ∀ f : J.shiftObj d ⟶ Y, f = 0) ∧
    ∃ n : ℕ, 0 < n ∧ ∃ lab : Fin n → ι, Set.range lab = s ∧ ∃ a : Fin n → ℤ,
      Nonempty (J ≅ TauCeti.GradedModuleCat.directSumObj
        (fun j => (P (lab j)).shiftObj (a j)))

/-- §2.2. The singleton version uses one projective cover Q up to shifts. -/
def HeredityLeftTests (J Y Q : TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  (∀ d : ℤ, ∀ f : J.shiftObj d ⟶ Y, f = 0) ∧
    ∃ n : ℕ, 0 < n ∧ ∃ a : Fin n → ℤ,
      Nonempty (J ≅ TauCeti.GradedModuleCat.directSumObj (fun j => Q.shiftObj (a j)))

/-- §4.2. The degree convention used in graded reciprocity. -/
example (M : TauCeti.GradedModuleCat.{u} 𝒜) (d p : ℤ) (x : M) :
    x ∈ (M.shiftObj d).grading.piece p ↔ x ∈ M.grading.piece (p - d) :=
  M.mem_shiftObj_piece_iff d p x

variable (Δ properNabla : ι → TauCeti.GradedModuleCat.{u} 𝒜)

/-- §5.1. Instantiate the finite theory's closure with total graded supports. -/
def affineEssentialLE : ι → ι → Prop :=
  essentialLE (fun i j => OnSupport P (Δ j) i) (fun i j => OnSupport P (properNabla j) i)

/-- The support bounds proved for the labelled objects control their entire closure. -/
theorem affineEssentialLE_le [PartialOrder ι]
    (hΔ : ∀ i j, OnSupport P (Δ j) i → i ≤ j)
    (hN : ∀ i j, OnSupport P (properNabla j) i → i ≤ j)
    {i j : ι} (h : affineEssentialLE P Δ properNabla i j) : i ≤ j :=
  essentialLE_le _ _ hΔ hN h

/-- §6.1. Permit a stationary tail, so a finite filtration is included. -/
structure SeparatedFlag (F : ι → TauCeti.GradedModuleCat.{u} 𝒜)
    (M : TauCeti.GradedModuleCat.{u} 𝒜) where
  stages : Filtration M ℕᵒᵈ
  initial : IsIso (stages.ι.app (OrderDual.toDual 0))
  separated (X : TauCeti.GradedModuleCat.{u} 𝒜) (f : X ⟶ M)
    (h : ∀ n : ℕ, ∃ g : X ⟶ stages.obj (OrderDual.toDual n),
      g ≫ stages.ι.app (OrderDual.toDual n) = f) : f = 0
  factor (n : ℕ) :
    let X := cokernel (stages.diagram.map
      (homOfLE (show OrderDual.toDual (n + 1) ≤ OrderDual.toDual n from Nat.le_succ n)))
    IsZero X ∨ ∃ i, ∃ d : ℤ, Nonempty (X ≅ (F i).shiftObj d)

/-- §6.2. Apply to the actual standard and proper-costandard families in H-gmod. -/
def AffineTilting (M : TauCeti.GradedModuleCat.{u} 𝒜) : Prop :=
  Module.Finite H M ∧
    hasFiniteFlag (fun X => ∃ i, ∃ d : ℤ, Nonempty (X ≅ (Δ i).shiftObj d)) M ∧
    Nonempty (SeparatedFlag properNabla M)

section Standardization

variable {D : Type u} [Category.{v} D]

/-- §2.5. The two directedness conditions test every internal shift. -/
def DirectedFamily [Abelian D] [HasExt.{v} D] [PartialOrder ι]
    (q : ℤ → D ⥤ D) (Θ : ι → D) : Prop :=
  ∀ (i j : ι) (a : ℤ),
    ((∃ f : (q a).obj (Θ i) ⟶ Θ j, f ≠ 0) → i ≤ j) ∧
    (¬ Subsingleton (Abelian.Ext ((q a).obj (Θ i)) (Θ j) 1) → i < j)

variable [HasZeroMorphisms D] [HasFiniteBiproducts D]

/-- §2.5. The family P contains the relative projectives before taking shifts. -/
def IsShiftedProjectiveSum (q : ℤ → D ⥤ D) (P : ι → D) (Q : D) : Prop :=
  ∃ (n : ℕ) (a : Fin n → ι) (d : Fin n → ℤ),
    Nonempty (Q ≅ ⨁ fun t => (q (d t)).obj (P (a t)))

/-- §2.6. Chains of maps to a single factor, ordered by factorization.
The arrows need not be monomorphisms. Stabilization is mutual factorization. -/
def FactorizationACC (q : ℤ → D ⥤ D) (P : ι → D) (X : D) : Prop :=
  ∀ (Q : ℕ → D), (∀ n, IsShiftedProjectiveSum q P (Q n)) →
    ∀ (u : ∀ n, Q n ⟶ X),
      (∀ n, ∃ f : Q n ⟶ Q (n + 1), f ≫ u (n + 1) = u n) →
        ∃ N, ∀ n ≥ N, ∃ f : Q n ⟶ Q N, f ≫ u N = u n

end Standardization

section BalancedDuality

variable {D : Type u} [Category.{v} D] (q : ℤ → D ⥤ D) (dual : Dᵒᵖ ⥤ D)

/-- §4.4. Require the dual of each representative to be an even shift of itself. -/
def BalancedOn (L : ι → D) : Prop :=
  ∀ i, ∃ r : ℤ, Nonempty (dual.obj (Opposite.op (L i)) ≅ (q (2 * r)).obj (L i))

/-- The sign of the normalizing shift follows from shift reversal and composition. -/
def normalizeDual (rev : ∀ (a : ℤ) (X : D),
      dual.obj (Opposite.op ((q a).obj X)) ≅ (q (-a)).obj (dual.obj (Opposite.op X)))
    (mul : ∀ (a b : ℤ) (X : D), (q a).obj ((q b).obj X) ≅ (q (a + b)).obj X)
    (L : D) (r : ℤ) (h : dual.obj (Opposite.op L) ≅ (q (2 * r)).obj L) :
    dual.obj (Opposite.op ((q r).obj L)) ≅ (q r).obj L :=
  rev r L ≪≫ (q (-r)).mapIso h ≪≫ mul (-r) (2 * r) L ≪≫
    eqToIso (by rw [show -r + 2 * r = r by omega])

end BalancedDuality

end TauCetiRoadmap.RepresentationTheory.AffineHighestWeightCategories
