import Mathlib

/-!
# Boolean algebras and Stone duality: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the few
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here.

The Stone space of a Boolean algebra `B` is Mathlib's prime spectrum `PrimeSpectrum (AsBoolRing B)`
of the Boolean ring of `B` (symmetric difference as addition, meet as multiplication), with its
Zariski topology; its points are the prime ideals of `B`. A Boolean ring is Mathlib's
`BooleanRing`. Completeness of a Boolean algebra is the order-theoretic predicate that every
subset has a least upper bound; an atomless algebra is one with no atom (`∀ a, ¬ IsAtom a`).
Stone spaces in the categorical statement are Mathlib's `Profinite` (compact, Hausdorff, totally
disconnected) and Boolean algebras are Mathlib's `BoolAlg`.
-/

universe u v

open CategoryTheory TopologicalSpace

namespace TauCetiRoadmap.BooleanAlgebrasAndStoneDuality

/-! ## Definitions -/

/-- 2.3. Preimage along a continuous map, as a bounded lattice homomorphism of clopen
algebras `Clopens Y → Clopens X`. -/
def clopensComap {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) :
    BoundedLatticeHom (Clopens Y) (Clopens X) where
  toFun U := ⟨f ⁻¹' U, U.isClopen.preimage f.continuous⟩
  map_sup' _ _ := rfl
  map_inf' _ _ := rfl
  map_top' := rfl
  map_bot' := rfl

/-- 2.3. The clopen-algebra functor from profinite spaces to the opposite of the category of
Boolean algebras: a space goes to its Boolean algebra of clopen subsets, a continuous map to
preimage. -/
def clopensFunctor : Profinite.{u} ⥤ BoolAlg.{u}ᵒᵖ where
  obj X := Opposite.op (BoolAlg.of (Clopens X))
  map f := Quiver.Hom.op (BoolAlg.ofHom (clopensComap f.hom.hom))
  map_id _ := rfl
  map_comp _ _ := rfl

/-- 4.1. The coordinate clopen set `{x | x s = true}` of the generalized Cantor space
`S → Bool`. -/
def coordClopen {S : Type u} (s : S) : Clopens (S → Bool) :=
  ⟨{x | x s = true}, (isClopen_discrete {true}).preimage (continuous_apply s)⟩

/-! ## Layer 1: Stone spaces -/

/-- 1.1. The prime spectrum of a Boolean ring is Hausdorff. With Mathlib's compactness of prime
spectra, and Mathlib's instance making a Hausdorff prespectral space totally separated, it is a
Stone space. -/
theorem t2Space_primeSpectrum (R : Type u) [BooleanRing R] : T2Space (PrimeSpectrum R) := by
  sorry

/-- 1.2. A compact Hausdorff totally disconnected space `X` is homeomorphic to the Stone space of
its clopen algebra, a point `x` going to the prime ideal of the clopen sets not containing `x`. -/
theorem exists_homeomorph_primeSpectrum_clopens (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    ∃ e : X ≃ₜ PrimeSpectrum (AsBoolRing (Clopens X)),
      ∀ (x : X) (U : Clopens X), toBoolRing U ∈ (e x).asIdeal ↔ x ∉ U := by
  sorry

/-! ## Layer 2: Duality -/

/-- 2.1. Every continuous map `PrimeSpectrum S → PrimeSpectrum R` between the spectra of Boolean
rings is `PrimeSpectrum.comap h` for exactly one ring homomorphism `h : R →+* S`. -/
theorem existsUnique_comap_eq {R : Type u} {S : Type v} [BooleanRing R] [BooleanRing S]
    (f : PrimeSpectrum S → PrimeSpectrum R) (hf : Continuous f) :
    ∃! h : R →+* S, PrimeSpectrum.comap h = f := by
  sorry

/-- 2.2. A ring homomorphism `h : R →+* S` of Boolean rings is injective if and only if its dual
map `PrimeSpectrum.comap h` is surjective, and surjective if and only if its dual map is
injective. -/
theorem injective_iff_surjective_comap {R : Type u} {S : Type v} [BooleanRing R]
    [BooleanRing S] (h : R →+* S) :
    (Function.Injective h ↔ Function.Surjective (PrimeSpectrum.comap h)) ∧
      (Function.Surjective h ↔ Function.Injective (PrimeSpectrum.comap h)) := by
  sorry

/-- 2.3. Stone duality: the clopen-algebra functor is an equivalence between the category of
profinite spaces and the opposite of the category of Boolean algebras. -/
theorem clopensFunctor_isEquivalence : clopensFunctor.{u}.IsEquivalence := by
  sorry

/-! ## Layer 3: Complete Boolean algebras -/

/-- 3.1. A Boolean algebra is complete (every subset has a least upper bound) if and only if its
Stone space is extremally disconnected. -/
theorem complete_iff_extremallyDisconnected (B : Type u) [BooleanAlgebra B] :
    (∀ s : Set B, ∃ a, IsLUB s a) ↔ ExtremallyDisconnected (PrimeSpectrum (AsBoolRing B)) := by
  sorry

/-- 3.2. Sikorski's extension theorem and its converse: a Boolean algebra `B` is complete if and
only if every homomorphism from a Boolean subalgebra `A` of a Boolean algebra `C` into `B`
extends to a homomorphism `C → B`. -/
theorem complete_iff_forall_extension (B : Type u) [BooleanAlgebra B] :
    (∀ s : Set B, ∃ a, IsLUB s a) ↔
      ∀ (C : Type u) [BooleanAlgebra C] (A : BooleanSubalgebra C) (f : BoundedLatticeHom A B),
        ∃ g : BoundedLatticeHom C B, ∀ a : A, g a = f a := by
  sorry

/-- 3.2. Sikorski's extension theorem for a test algebra in any universe: a homomorphism from a
Boolean subalgebra `A` of a Boolean algebra `C` into a complete Boolean algebra `B` extends to a
homomorphism `C → B`. -/
theorem exists_extension_of_complete {B : Type u} [BooleanAlgebra B]
    (hB : ∀ s : Set B, ∃ a, IsLUB s a) {C : Type v} [BooleanAlgebra C] (A : BooleanSubalgebra C)
    (f : BoundedLatticeHom A B) :
    ∃ g : BoundedLatticeHom C B, ∀ a : A, g a = f a := by
  sorry

/-! ## Layer 4: Free algebras and the countable atomless algebra -/

/-- 4.1. The clopen algebra of the generalized Cantor space `S → Bool` is free on the coordinate
clopen sets: every map `S → B` into a Boolean algebra extends uniquely to a Boolean
homomorphism. -/
theorem existsUnique_hom_coordClopen (S : Type u) (B : Type v) [BooleanAlgebra B] (f : S → B) :
    ∃! g : BoundedLatticeHom (Clopens (S → Bool)) B, ∀ s : S, g (coordClopen s) = f s := by
  sorry

/-- 4.2. The Stone space of a Boolean algebra is homeomorphic to Cantor space if and only if the
algebra is countable, nontrivial and atomless. -/
theorem nonempty_homeomorph_primeSpectrum_cantor_iff (B : Type u) [BooleanAlgebra B] :
    Nonempty (PrimeSpectrum (AsBoolRing B) ≃ₜ (ℕ → Bool)) ↔
      Countable B ∧ Nontrivial B ∧ ∀ a : B, ¬ IsAtom a := by
  sorry

/-- 4.3. Any two countable, nontrivial, atomless Boolean algebras are
isomorphic. -/
theorem nonempty_orderIso_of_atomless {A : Type u} {B : Type v} [BooleanAlgebra A]
    [BooleanAlgebra B] [Countable A] [Countable B] [Nontrivial A] [Nontrivial B]
    (hA : ∀ a : A, ¬ IsAtom a) (hB : ∀ b : B, ¬ IsAtom b) :
    Nonempty (A ≃o B) := by
  sorry

end TauCetiRoadmap.BooleanAlgebrasAndStoneDuality
