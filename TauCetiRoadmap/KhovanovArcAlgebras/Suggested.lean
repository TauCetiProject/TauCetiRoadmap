import Mathlib
import TauCeti.Combinatorics.PlanarMatching.Basic
import TauCeti.RingTheory.CyclicCohomology.Normalized.Chains
import TauCeti.RingTheory.GlobalDimension

/-!
# Khovanov's arc algebras: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states, against the pinned Mathlib and Tau Ceti, the headline theorems of the roadmap that are
statable there, each with `sorry`, with the definitions they need:

* the circle-count calculus of crossingless matchings (README §§1.1–1.2): symmetry, `c(a,a) = n`,
  the bound `c(a,b) ≤ n` with equality exactly for `a = b`, the triangle inequality, the parity
  rule and a parity function, for the circle graph and circle count defined here;
* the ungraded Hochschild homology of the dual numbers (README §6.3): over every commutative ring,
  `R ⊕ R/2R` in odd degrees and `R[2] ⊕ R` in positive even degrees, on Tau Ceti's normalized
  Hochschild complex, and the ranks over a field in characteristic other than `2` and in
  characteristic `2`;
* the ungraded form of the weight-vanishing theorem (README §6.5): a finite-dimensional algebra of
  finite global dimension over an algebraically closed field has no Hochschild homology in positive
  degrees.

The other headlines need carriers that the roadmap constructs:

* the theorems on Khovanov's arc algebra `Hⁿ(A)` (README Layer 2: grading, symmetric form, graded
  projectives, infinite global dimension, the presentation of the centre) need the algebra
  structure on `⨁_{a,b} 1_b Hⁿ 1_a`, whose multiplication is constructed in Layer 2;
* the theorems on the Brundan–Stroppel algebras `K_Λ` and `H_Λ` (Layers 3–4: cellular bases,
  quasi-heredity, `C = D Dᵀ`, the double centralizer property, Koszulity) need the carrier of
  `K_Λ` (Layer 3) and the StratifiedAlgebras roadmap's notion of quasi-hereditary algebra;
* Khovanov's tangle bimodules and tangle invariant (Layer 5) are bimodules over the arc algebras;
* the bigraded groups `HH_{n,q}` (Layer 6), and with them the bigraded computations for
  `k[X]/(X²)`, the arc-algebra computations in low internal degree, the bigraded form of the
  weight-vanishing theorem and the diagonal vanishing for corners (README §§6.3–6.5), need the
  internal grading on Hochschild chains constructed in §6.1, and the arc algebras as above;
* the gl(N) web algebras and the comparisons with foams (Layer 7) need the Bar-Natan and gl(N)
  foam disk categories of the Foams roadmap and the arc algebra, and the representable functor of
  §7.5 also needs the gl(2) tangle complexes of the EquivariantGlNLinkHomology roadmap.
-/
namespace TauCetiRoadmap.KhovanovArcAlgebras

universe u

open TauCeti

/-- The **circle graph** of two crossingless matchings `a b` of `2n` points: a point is adjacent
to its partner in `a` and to its partner in `b`. Its connected components are the circles of the
closed diagram `W(b)a` obtained by gluing the reflection of `b` on top of `a` (README §1.1). -/
def circleGraph {n : ℕ} (a b : PlanarMatching (2 * n)) : SimpleGraph (Fin (2 * n)) :=
  SimpleGraph.fromRel fun i j ↦ a.1.val i = j ∨ b.1.val i = j

/-- The **circle count** `c(a,b)`: the number of circles of `W(b)a` (README §1.1). -/
noncomputable def circleCount {n : ℕ} (a b : PlanarMatching (2 * n)) : ℕ :=
  Nat.card (circleGraph a b).ConnectedComponent

/-- The circle count is symmetric: `W(b)a` and `W(a)b` are reflections of each other
(README §1.1). -/
theorem circleCount_comm {n : ℕ} (a b : PlanarMatching (2 * n)) :
    circleCount a b = circleCount b a := by
  sorry

/-- `W(a)a` has `n` circles, one for each arc of `a` (README §1.1). -/
theorem circleCount_self {n : ℕ} (a : PlanarMatching (2 * n)) : circleCount a a = n := by
  sorry

/-- `c(a,b) ≤ n`: every circle passes through at least two of the `2n` points (README §1.1). -/
theorem circleCount_le {n : ℕ} (a b : PlanarMatching (2 * n)) : circleCount a b ≤ n := by
  sorry

/-- `c(a,b) = n` exactly when `a = b` (README §1.1). -/
theorem circleCount_eq_iff {n : ℕ} (a b : PlanarMatching (2 * n)) :
    circleCount a b = n ↔ a = b := by
  sorry

/-- The triangle inequality of the circle count (README §1.2). -/
theorem circleCount_add_circleCount_le {n : ℕ} (a b c : PlanarMatching (2 * n)) :
    circleCount a b + circleCount b c ≤ n + circleCount a c := by
  sorry

/-- The parity rule of the circle count (README §1.2): the number of splits
`(n + c(a,c) − c(a,b) − c(b,c)) / 2` in the multiplication cobordism is an integer. -/
theorem circleCount_add_circleCount_modEq {n : ℕ} (a b c : PlanarMatching (2 * n)) :
    circleCount a b + circleCount b c ≡ n + circleCount a c [MOD 2] := by
  sorry

/-- The parity function of README §1.2: `n − c(a,b) ≡ p(a) + p(b) (mod 2)`. It makes every
arc algebra summand `1_b Hⁿ 1_a` homogeneous of a single parity (README §2.4), which is the
vanishing of odd internal degrees in README §6.4. -/
theorem exists_parity (n : ℕ) :
    ∃ p : PlanarMatching (2 * n) → ZMod 2, ∀ a b,
      ((n : ZMod 2) - (circleCount a b : ZMod 2)) = p a + p b := by
  sorry

/-- At the pinned Mathlib, the `R`-module structure of `DualNumber R` found by instance search is
`TrivSqZeroExt`'s componentwise one, which is not reducibly equal to `Algebra.toModule`, so the
scalar-tower instances needed by `TauCeti.normalizedHochschildChains.chainComplex` are not found
automatically. They are supplied here from the algebra structure. -/
instance (R : Type*) [CommRing R] : IsScalarTower R (DualNumber R) (DualNumber R) :=
  @IsScalarTower.right R (DualNumber R) _ _ _

/-- The commuting-scalars instance of `DualNumber R` over `R`, from its algebra structure, for the
same reason as the scalar-tower instance above. -/
instance (R : Type*) [CommRing R] : SMulCommClass R (DualNumber R) (DualNumber R) :=
  @Algebra.to_smulCommClass R (DualNumber R) _ _ _

/-- **Hochschild homology of the dual numbers** in odd degrees, over every commutative ring
(README §6.3): `HH_n(R[ε]) ≅ R ⊕ R/2R`, the free summand spanned by the class of `1 ⊗ ε^{⊗n}` and
the torsion summand by the class of `ε ⊗ ε^{⊗n}`, twice which is the boundary of
`1 ⊗ ε^{⊗(n+1)}`. -/
theorem nonempty_homology_normalizedHochschildChains_dualNumber_of_odd
    (R : Type*) [CommRing R] (n : ℕ) (hn : Odd n) :
    Nonempty (((normalizedHochschildChains.chainComplex R (DualNumber R)).homology n) ≃ₗ[R]
      R × (R ⧸ Ideal.span {(2 : R)})) := by
  sorry

/-- **Hochschild homology of the dual numbers** in positive even degrees, over every commutative
ring (README §6.3): `HH_n(R[ε]) ≅ R[2] ⊕ R`, where `R[2] = {c | 2c = 0}` multiplies the class of
`1 ⊗ ε^{⊗n}` and the free summand is spanned by the class of `ε ⊗ ε^{⊗n}`. -/
theorem nonempty_homology_normalizedHochschildChains_dualNumber_of_even
    (R : Type*) [CommRing R] (n : ℕ) (hn : Even n) (hn₀ : n ≠ 0) :
    Nonempty (((normalizedHochschildChains.chainComplex R (DualNumber R)).homology n) ≃ₗ[R]
      LinearMap.ker ((2 : R) • LinearMap.id : R →ₗ[R] R) × R) := by
  sorry

/-- **Hochschild homology of the dual numbers**, characteristic other than `2` (README §6.3):
the normalized Hochschild complex of `K[ε]` has homology of rank `2` in degree `0` (classes of
`1` and `ε`) and of rank `1` in every positive degree (the class of `1 ⊗ ε^{⊗n}` for odd `n`, of
`ε ⊗ ε^{⊗n}` for even `n`). -/
theorem finrank_homology_normalizedHochschildChains_dualNumber
    (K : Type*) [Field K] (hK : ringChar K ≠ 2) (n : ℕ) :
    Module.finrank K
        ((normalizedHochschildChains.chainComplex K (DualNumber K)).homology n) =
      if n = 0 then 2 else 1 := by
  sorry

/-- **Hochschild homology of the dual numbers**, characteristic `2` (README §6.3): every
Hochschild boundary of the normalized complex vanishes, and each homology group has rank `2`. -/
theorem finrank_homology_normalizedHochschildChains_dualNumber_of_ringChar_eq_two
    (K : Type*) [Field K] (hK : ringChar K = 2) (n : ℕ) :
    Module.finrank K
        ((normalizedHochschildChains.chainComplex K (DualNumber K)).homology n) = 2 := by
  sorry

/-- **Weight vanishing**, ungraded form (README §6.5; Keller, *Invariance and localization for
cyclic homology of DG algebras*, §2.5): over an algebraically closed field, a finite-dimensional
algebra of finite global dimension has normalized Hochschild homology `0` in every positive
degree, since the inclusion of a complement of the radical induces an isomorphism on Hochschild
homology. -/
theorem subsingleton_homology_normalizedHochschildChains_of_globalDimension_lt_top
    (K : Type*) [Field K] [IsAlgClosed K] {A : Type u} [Ring A] [Algebra K A]
    [FiniteDimensional K A] (hA : globalDimension.{u} A < ⊤) (n : ℕ) (hn : 0 < n) :
    Subsingleton ((normalizedHochschildChains.chainComplex K A).homology n) := by
  sorry

end TauCetiRoadmap.KhovanovArcAlgebras
