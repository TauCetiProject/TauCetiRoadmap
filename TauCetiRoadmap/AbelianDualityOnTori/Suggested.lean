module

public import Mathlib.GroupTheory.Finiteness
public import Mathlib.Topology.Instances.AddCircle.Defs

/-!
# Abelian duality on tori, part I: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

The headline theorems of the roadmap, over the torus `U_p = Spec 𝔽_p[T, T⁻¹]` with the two Laurent
ends `𝔽_p((T))`, grouped as in the README's summary, are:

* the duality statement (README 3.9 (e)): the duality class, a statement this roadmap defines and
  AbelianDualityOnToriPartII proves, asserting for every prime `p` and every proof that the compact
  frame of `𝔾_m` is good a calibrated trace satisfying duality;
* the calibrated trace (README 3.11 (d), (e)): for every prime `p` and every proof that the compact
  frame of `𝔾_m` is good, there is a trace `HC³(𝔾_m) → ℚ/ℤ` with
  `tr(cup_n(endPair(u))) = (ord_0(u_0) + ord_∞(u_∞))/n`, and every such trace takes the value `1/n`
  on a class killed by `n`;
* the step away from the characteristic (README 3.12 (d)): for a rich trace, commutative groups `A`,
  `D` over `U_p` made a dual pair by a biextension `B` with `D(U_p)` finitely generated, and a prime
  `ℓ ≠ p`, the pairing `cap(tr, B)` satisfies the lock at `ℓ`, and if it is onto, no nonzero element
  of `HC^i(A)`, `i ≥ 3`, is killed by `ℓ`; with it go the tame class it uses (README 1.3 (d), (e):
  every abelian scheme over `U_p`, and `𝔾_m`, is tame for every `n` prime to `p`) and the assembly
  lemma (README 2.6 (d): a pairing into the characters of a finitely generated abelian group with the
  lock at every prime splits);
* compact supports (README 1.13, 2.14): for a coefficient pocket that pulls with a torsion global
  term `F_U`, `H^i(C(F)) ≅ H^i_c(U_p, F_U)`, and for lisse `F_U` killed by a prime `ℓ ≠ p` the five fields
  of Top(p, ℓ) hold.

None of the four headline statements is statable at the pins. Of the statements that go with them,
the assembly lemma, the one algebraic step of the third, is statable: it is a statement about abelian
groups and a pairing into characters, with the definitions `Splits` and `Lock` of README 2.6 (b), (c),
and mentions none of the roadmap's geometric objects; it is the one theorem stated below. What the
others lack:

* the duality statement, the calibrated trace and the step away from the characteristic need the
  compact complex `C(F)` of a pocket, the compact frame of a commutative group with its cup product
  `cup_n` and its end classes `endPair` (CrystalsAndSyntomicWindowsPartVI §1.1), none of which the pins
  have; the duality statement and the step also need biextensions by `𝔾_m` with their row extensions
  (AbelianDualityAndLifting §3.6) and the abelian étale sheaf of points of a commutative group scheme
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2), which the pins have as a sheaf of abelian
  groups on the small étale site only for `𝔾_m` and `μ_n` (Tau Ceti
  `AlgebraicGeometry.Scheme.GmEtale`, `AlgebraicGeometry.Scheme.muEtale`);
* the tame class needs the abelian étale sheaf of points `A_s` of an abelian scheme over every
  `s : X → U_p`, with its stalks at geometric points and its pull-back maps
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2), which the pins lack;
* the comparison and the top class need `C(F)` and compact-support étale cohomology `RΓ_c`
  (EtaleCohomologyFoundations §F.2.5), which the pins lack.
-/

@[expose] public section

namespace TauCetiRoadmap.AbelianDualityOnTori

/-! ## Layer 2: Characters, splittings, torsion and extensions -/

/-- **Splits** (README 2.6 (b)). An additive map `d : X → Y` splits if it is onto and, for every
`n ≥ 1`, every element of its kernel is `n·z` for some `z` in its kernel: `d` is onto with a kernel
divisible within itself. -/
def Splits {X Y : Type*} [AddCommGroup X] [AddCommGroup Y] (d : X →+ Y) : Prop :=
  Function.Surjective d ∧ ∀ n : ℕ, 0 < n → ∀ x : X, d x = 0 → ∃ z : X, d z = 0 ∧ n • z = x

/-- **Lock** (README 2.6 (c)). For pairings `d : X → Hom(Y, ℚ/ℤ)` and `d' : X' → Hom(Y', ℚ/ℤ)` and
additive maps `f : X → X'`, `g : Y' → Y`, the lock holds if for every `x' ∈ X'` and every character
`χ` of `Y` with `d' x' = χ ∘ g` there is `x ∈ X` with `f x = x'` and `d x = χ`. Here `ℚ/ℤ` is Mathlib's
`AddCircle (1 : ℚ)`. -/
def Lock {X Y X' Y' : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup X'] [AddCommGroup Y']
    (d : X →+ (Y →+ AddCircle (1 : ℚ))) (d' : X' →+ (Y' →+ AddCircle (1 : ℚ)))
    (f : X →+ X') (g : Y' →+ Y) : Prop :=
  ∀ x' : X', ∀ χ : Y →+ AddCircle (1 : ℚ), d' x' = χ.comp g → ∃ x : X, f x = x' ∧ d x = χ

/-- **Assembly** (README 2.6 (d)). If `Y` is a finitely generated abelian group and the pairing
`d : X → Hom(Y, ℚ/ℤ)` satisfies `Lock(d, d, ℓ·id_X, ℓ·id_Y)` for every prime `ℓ`, then `d` splits: it is
onto the characters of `Y`, and its kernel is divisible within itself. -/
theorem splits_of_forall_prime_lock {X Y : Type*} [AddCommGroup X] [AddCommGroup Y] [AddGroup.FG Y]
    (d : X →+ (Y →+ AddCircle (1 : ℚ)))
    (h : ∀ ℓ : ℕ, ℓ.Prime → Lock d d (ℓ • AddMonoidHom.id X) (ℓ • AddMonoidHom.id Y)) :
    Splits d := by
  sorry

end TauCetiRoadmap.AbelianDualityOnTori

