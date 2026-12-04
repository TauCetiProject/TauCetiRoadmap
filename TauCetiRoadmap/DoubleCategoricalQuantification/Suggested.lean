/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Quantification and modality in double categories of relations: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

The roadmap is stated for an abstract double category of relations, whose
definition belongs to other roadmaps and is not available to this file. The
prototype therefore fixes two things that do not need it.

* The values of the operators in the model of relations between types
  (README Layers 0–3 and 5, the **Checks** for `RelDbl`): restriction,
  extension and dependent product along a pair of functions, possibility,
  necessity, division and the exponential, with the adjunctions between them
  stated as Galois connections.
* The order-theoretic core of the local cartesian closure theorem (README 3.3)
  and of the modal axiom (K) (README 5.3), for abstract Galois connections.

The following are specified in README.md and not prototyped here: every
definition and theorem for a general equipment or double category of relations;
the Beck–Chevalley condition; data instances; tabulators; global and local
distributivity; the statements about fibrations; description logic.
-/

universe u

namespace TauCetiRoadmap.DoubleCategoricalQuantification

/-! ### The model of relations between types -/

section Rel

variable {A B X Y S : Type u}

/-- Restriction `(f, g)^* n` of a relation along a pair of functions. -/
def restrict (f : A → X) (g : B → Y) (n : X → Y → Prop) : A → B → Prop :=
  fun a b => n (f a) (g b)

/-- Extension `∐_{f,g} m`, the left adjoint of restriction. -/
def extend (f : A → X) (g : B → Y) (m : A → B → Prop) : X → Y → Prop :=
  fun x y => ∃ a b, f a = x ∧ g b = y ∧ m a b

/-- Dependent product `∏_{f,g} s`, the right adjoint of restriction (README 1.1). -/
def depProd (f : A → X) (g : B → Y) (s : A → B → Prop) : X → Y → Prop :=
  fun x y => ∀ a b, f a = x → g b = y → s a b

theorem extend_le_iff (f : A → X) (g : B → Y) (m : A → B → Prop) (n : X → Y → Prop) :
    extend f g m ≤ n ↔ m ≤ restrict f g n := by
  constructor
  · intro h a b hab
    exact h _ _ ⟨a, b, rfl, rfl, hab⟩
  · rintro h _ _ ⟨a, b, rfl, rfl, hab⟩
    exact h a b hab

theorem restrict_le_iff (f : A → X) (g : B → Y) (n : X → Y → Prop) (s : A → B → Prop) :
    restrict f g n ≤ s ↔ n ≤ depProd f g s := by
  constructor
  · rintro h _ _ hn a b rfl rfl
    exact h a b hn
  · intro h a b hn
    exact h _ _ hn a b rfl rfl

/-- Possibility `◇_r φ = r ⊙ φ` (README 0.2). -/
def possibility (r : X → Y → Prop) (φ : Y → Prop) : X → Prop :=
  fun x => ∃ y, r x y ∧ φ y

/-- Necessity `□_r φ` (README 2.2). -/
def necessity (r : X → Y → Prop) (φ : Y → Prop) : X → Prop :=
  fun x => ∀ y, r x y → φ y

/-- `◇_{r°} ⊣ □_r` (README 2.2). -/
theorem possibility_flip_le_iff (r : X → Y → Prop) (ψ : X → Prop) (φ : Y → Prop) :
    possibility (flip r) ψ ≤ φ ↔ ψ ≤ necessity r φ := by
  constructor
  · intro h x hx y hxy
    exact h y ⟨x, hxy, hx⟩
  · rintro h y ⟨x, hxy, hx⟩
    exact h x hx y hxy

/-- Division of `r` by `φ : S → Y`: a restriction followed by a dependent
product (README 1.3). -/
def division (r : X → Y → Prop) (φ : S → Y) : X → Prop :=
  fun x => ∀ s, r x (φ s)

theorem division_eq_depProd (r : X → Y → Prop) (φ : S → Y) (x : X) :
    division r φ x ↔
      depProd (id : X → X) (fun _ : S => PUnit.unit) (restrict id φ r) x PUnit.unit := by
  constructor
  · rintro h _ s rfl -
    exact h s
  · intro h s
    exact h x s rfl rfl

/-- The exponential in a hom-preorder of relations (README 3.1). -/
def exponential (m p : X → Y → Prop) : X → Y → Prop :=
  fun x y => m x y → p x y

/-- The tabulator of a relation, with its two legs. -/
abbrev Tab (m : X → Y → Prop) : Type u := {t : X × Y // m t.1 t.2}

/-- README 3.3 in the model: the exponential is the dependent product, along
the legs of the tabulator of `m`, of the identity exponential of the
restriction of `p`. -/
theorem exponential_iff (m p : X → Y → Prop) (x : X) (y : Y) :
    exponential m p x y ↔
      depProd (fun t : Tab m => t.1.1) (fun t : Tab m => t.1.2)
        (fun t t' => t = t' → restrict (fun t : Tab m => t.1.1) (fun t : Tab m => t.1.2) p t t')
        x y := by
  sorry

end Rel

/-! ### The order-theoretic core -/

section Order

variable {P Q : Type*} [SemilatticeInf P] [SemilatticeInf Q]

/-- README 3.3. `P` is a hom-preorder `D(x, y)` and `Q` is `D(T, T)` for the
tabulator `T` of `m = ex u`, where `u` is the loose identity of `T`; `ex`,
`re`, `pi` are extension, restriction and dependent product along the legs,
`frob` is Frobenius reciprocity and `h` is the identity exponential of
README 3.2. The hom-categories of the roadmap are preorders, and the lemma is
applied to their order quotients. -/
theorem inf_le_iff_le_pi {ex : Q → P} {re : P → Q} {h : Q → Q} {pi : Q → P} (u : Q)
    (hex : GaloisConnection ex re) (hpi : GaloisConnection re pi)
    (frob : ∀ n : P, ex (u ⊓ re n) = ex u ⊓ n)
    (hu : ∀ a b : Q, a ⊓ u ≤ b ↔ a ≤ h b) (n p : P) :
    ex u ⊓ n ≤ p ↔ n ≤ pi (h (re p)) := by
  rw [← frob, hex (u ⊓ re n) p, inf_comm, hu, hpi n]

/-- README 5.3, the axiom (K) for a right adjoint between Heyting algebras. -/
theorem box_himp_le {H K : Type*} [HeytingAlgebra H] [HeytingAlgebra K] {dia : K → H}
    {box : H → K} (gc : GaloisConnection dia box) (φ ψ : H) :
    box (φ ⇨ ψ) ≤ box φ ⇨ box ψ := by
  sorry

end Order

end TauCetiRoadmap.DoubleCategoricalQuantification
