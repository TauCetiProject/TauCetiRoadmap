/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Quantification and modality in double categories of relations: proved sanity lemmas

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

Every declaration below is proved: the file has no `sorry` and leaves no
statement open. Its lemmas are sanity lemmas, the order-theoretic cores of
README 0.4, 3.3, 3.4 and 5.3 and the dependent product of the model. The
targets of the roadmap are in the README.

## What is stated here

* README 1.1: `depProd`, the dependent product of a relation along a pair of
  functions, with `gc_bicompl_depProd`. On subsets of the product Mathlib has
  it as `Set.kernImage (Prod.map f g)`, with `Set.preimage_kernImage`;
  `depProd` is the curried form (`depProd_iff_mem_kernImage`), beside the
  curried restriction `Function.bicompl` and extension `Relation.Map` with
  `Relation.map_le_iff_le_bicompl`. Possibility and necessity are
  `SetRel.preimage`, `SetRel.image` and `SetRel.core` with
  `SetRel.image_core_gc`; none of these is restated.
* The order-theoretic forms of four results, for Galois connections between
  lattices, to which the proofs for a flat equipment reduce after passing to
  the order quotients of the hom-categories: adjoint modalities of a preorder
  (README 0.4, `u_le_of_le_l`, `u_le_u_u_of_l_l_le`), local cartesian closure
  (README 3.3, `inf_le_iff_le_pi`), stability of exponentials under
  restriction (README 3.4, `map_himp_of_frobenius`), and the modal axiom (K)
  with its companion inequality (README 5.3, `u_himp_le`, `l_inf_u_le`).

## Headline theorems not stated here

Neither Mathlib nor Tau Ceti at the pins has pseudo double categories. Each of
the following needs the carrier named, which a supplier roadmap owns.

* `∐_{𝟙,!} ((𝟙, φ)^* r) ≅ ◇_r φ̂` (README 0.2) and the Beck–Chevalley theorem
  for dependent products (README 1.2): an equipment (Equipments) with a
  terminal object, and for 1.2 strong tabulators and unit-purity
  (CartesianDoubleCategories).
* `◇_{r°} ⊣ □_r` from the tabulator (README 2.2) and local cartesian closure
  (README 3.3): a double category of relations (DoubleCategoriesOfRelations)
  with strong tabulators (CartesianDoubleCategories).
* Local distributivity (README 4.3): a cartesian and cocartesian double
  category (CartesianDoubleCategories).
* The source–target fibration is regular, coherent or first-order (README 5.1,
  5.2): the above together with the classes of fibrations of LogicFibrations.
* Soundness of the interpretation of attributive concept languages (README
  5.4): an FOML double category of relations, which needs all of the above.
-/

namespace TauCetiRoadmap.DoubleCategoricalQuantification

/-! ### Layer 0: adjoint modalities of a preorder (README 0.4) -/

section Closure

variable {P : Type*} [Preorder P] {l u : P → P}

/-- README 0.4 (2), first half: the right adjoint of an inflationary map is
deflationary. -/
theorem u_le_of_le_l (gc : GaloisConnection l u) (hl : ∀ a, a ≤ l a) (b : P) : u b ≤ b :=
  (hl (u b)).trans (gc.l_u_le b)

/-- README 0.4 (2), second half: the right adjoint `u` of a map `l` with
`l (l a) ≤ l a` satisfies `u b ≤ u (u b)`. -/
theorem u_le_u_u_of_l_l_le (gc : GaloisConnection l u) (hl : ∀ a, l (l a) ≤ l a) (b : P) :
    u b ≤ u (u b) :=
  gc.le_u (gc.le_u ((hl (u b)).trans (gc.l_u_le b)))

end Closure

/-! ### Layer 1: dependent products in the model -/

section DepProd

variable {A B X Y : Type*}

/-- The dependent product `∏_{f,g} s` of a relation `s` along a pair of
functions (README 1.1, first Check): the right adjoint of restriction
`n ↦ Function.bicompl n f g`. -/
def depProd (f : A → X) (g : B → Y) (s : A → B → Prop) : X → Y → Prop :=
  fun x y => ∀ a b, f a = x → g b = y → s a b

/-- `depProd` is the curried form of Mathlib's `Set.kernImage (Prod.map f g)`
(README 1.1, first Check). -/
theorem depProd_iff_mem_kernImage (f : A → X) (g : B → Y) (s : A → B → Prop) (x : X) (y : Y) :
    depProd f g s x y ↔ (x, y) ∈ Set.kernImage (Prod.map f g) {p | s p.1 p.2} := by
  simp [depProd, Set.kernImage]

/-- Restriction is left adjoint to the dependent product (README 1.1). With
`Relation.map_le_iff_le_bicompl` this is the chain `∐ ⊣ (f, g)^* ⊣ ∏` in the
model. -/
theorem gc_bicompl_depProd (f : A → X) (g : B → Y) :
    GaloisConnection (fun n : X → Y → Prop => Function.bicompl n f g) (depProd f g) := by
  intro n s
  constructor
  · rintro h _ _ hn a b rfl rfl
    exact h a b hn
  · intro h a b hn
    exact h _ _ hn a b rfl rfl

end DepProd

/-! ### Layer 3: local cartesian closure -/

section Closed

variable {P Q : Type*}

/-- README 3.3. `P` is the order quotient of `D(x, y)` and `Q` that of
`D(T, T)` for the tabulator `T` of `m = ex u`, where `u` is the loose identity
of `T`; `ex`, `re`, `pi` are extension, restriction and dependent product along
the legs, `frob` is Frobenius reciprocity and `h` is the identity exponential
of README 3.2. -/
theorem inf_le_iff_le_pi [SemilatticeInf P] [SemilatticeInf Q]
    {ex : Q → P} {re : P → Q} {h : Q → Q} {pi : Q → P} (u : Q)
    (hex : GaloisConnection ex re) (hpi : GaloisConnection re pi)
    (frob : ∀ n : P, ex (u ⊓ re n) = ex u ⊓ n)
    (hu : ∀ a b : Q, a ⊓ u ≤ b ↔ a ≤ h b) (n p : P) :
    ex u ⊓ n ≤ p ↔ n ≤ pi (h (re p)) := by
  rw [← frob, hex (u ⊓ re n) p, inf_comm, hu, hpi n]

/-- README 3.4: a right adjoint `re` whose left adjoint `ex` satisfies
Frobenius reciprocity preserves Heyting implication. -/
theorem map_himp_of_frobenius [GeneralizedHeytingAlgebra P] [GeneralizedHeytingAlgebra Q]
    {ex : Q → P} {re : P → Q} (gc : GaloisConnection ex re)
    (frob : ∀ (n : Q) (m : P), ex (n ⊓ re m) = ex n ⊓ m) (m p : P) :
    re (m ⇨ p) = re m ⇨ re p :=
  eq_of_forall_le_iff fun n => by
    rw [← gc n (m ⇨ p), le_himp_iff, le_himp_iff, ← frob, gc (n ⊓ re m) p]

end Closed

/-! ### Layer 5: modal axioms (README 5.3) -/

section Modal

variable {H K : Type*} [GeneralizedHeytingAlgebra H] [GeneralizedHeytingAlgebra K]
  {l : K → H} {u : H → K}

/-- README 5.3 (2), the axiom (K): `□ (φ ⊃ ψ) ≤ □ φ ⊃ □ ψ` for a right
adjoint `□`. -/
theorem u_himp_le (gc : GaloisConnection l u) (φ ψ : H) : u (φ ⇨ ψ) ≤ u φ ⇨ u ψ := by
  rw [le_himp_iff, ← gc.u_inf]
  exact gc.monotone_u himp_inf_le

/-- README 5.3: `◇ (φ ∧ □ ψ) ≤ ◇ φ ∧ ψ` for an adjoint pair `◇ ⊣ □`. -/
theorem l_inf_u_le (gc : GaloisConnection l u) (φ : K) (ψ : H) : l (φ ⊓ u ψ) ≤ l φ ⊓ ψ :=
  le_inf (gc.monotone_l inf_le_left) ((gc.monotone_l inf_le_right).trans (gc.l_u_le ψ))

end Modal

end TauCetiRoadmap.DoubleCategoricalQuantification
