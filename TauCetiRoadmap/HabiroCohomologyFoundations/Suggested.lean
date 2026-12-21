module

public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import TauCeti.Algebra.Category.EquivariantModuleCat.Basic
public import TauCeti.Algebra.MvPolynomial.Laurent.Scale

/-!
# HabiroCohomologyFoundations: target signatures

The definitive specification is README.md. These examples use integer coordinate
scaling and equivariant modules (§§1.23–1.24) and state the integral prime
cyclotomic decomposition (§8.2).
-/

@[expose] public section

noncomputable section

open Polynomial
open scoped BigOperators

namespace TauCetiRoadmap.HabiroCohomologyFoundations

universe u

/-! ## Layer 1: global q-de Rham and framed connections -/

section Torus

variable {B : Type u} [CommRing B] {d : ℕ}

open TauCeti

/-- §1.23. The lattice acts through the coordinate scalings, including when
distinct lattice elements give the same ring automorphism. -/
@[instance_reducible] def torusAction (d : ℕ) (q : Bˣ) :
    MulSemiringAction (Multiplicative (Fin d → ℤ)) (LaurentRing B (Fin d)) where
  smul a f := LaurentRing.torusScale q a.toAdd f
  one_smul f := by
    change LaurentRing.torusScale q (0 : Fin d → ℤ) f = f
    rw [LaurentRing.torusScale_zero]
    rfl
  mul_smul a b f := (LaurentRing.torusScale_torusScale q a.toAdd b.toAdd f).symm
  smul_zero a := map_zero (LaurentRing.torusScale q a.toAdd)
  smul_add a := map_add (LaurentRing.torusScale q a.toAdd)
  smul_one a := map_one (LaurentRing.torusScale q a.toAdd)
  smul_mul a := map_mul (LaurentRing.torusScale q a.toAdd)

/-- §1.24. Objects and morphisms are those of the equivariant module category. -/
abbrev ModifiedQConnection (d : ℕ) (q : Bˣ) :=
  letI := torusAction d q
  EquivariantModuleCat.{u} (LaurentRing B (Fin d)) (Multiplicative (Fin d → ℤ))

end Torus

/-! ## Layer 8: comparison squares and specialization compatibility -/

/-- The integral decomposition `[p]_q = p·u + (q - 1)^(p-1)` with `u ≡ 1` modulo `q - 1`
(README §8.2). It makes `(q - 1)^(p-1)` and `p` differ by a unit modulo `[p]_q` after
completion, and it is the identity behind the denominators of QH Lemma A.6 (pp.71–72)
and the corrections of QH Example 4.24 (p.64). -/
theorem cyclotomic_prime_decomposition (p : ℕ) [Fact p.Prime] :
    ∃ u : ℤ[X], cyclotomic p ℤ = C (p : ℤ) * u + (X - 1) ^ (p - 1) ∧ u.eval 1 = 1 := by
  sorry

end TauCetiRoadmap.HabiroCohomologyFoundations
