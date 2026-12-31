module

import Mathlib
import TauCeti.GroupTheory.TitsSystem.Parabolic.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.TitsSystem
import TauCeti.RepresentationTheory.Smooth.GeneralizedSteinberg
import TauCeti.RepresentationTheory.Smooth.HyperplaneCocycles
import TauCeti.RingTheory.CompositionSeries.Multiplicity

/-!
# Pro-étale cohomology of p-adic curves, Drinfeld half-spaces and the rank-two Drinfeld tower: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, on Tau Ceti's carriers.

Stated here, for `K/ℚ_p` finite:

* the generalized Steinberg representations `Sp_J(A)` of `GL_{d+1}(K)` over a coefficient field
  `A` of characteristic `0` or `p` are irreducible, pairwise non-isomorphic, and occur each once
  in a composition series of the locally constant functions on `G/B` (README §0.4(a)). The
  representations are Tau Ceti's `TauCeti.TitsSystem.generalizedSteinberg`, the quotients of the
  locally constant functions on `GL_{d+1}(K)/P_J` by the functions pulled back from the larger
  flag varieties (README §0.3), for the standard parabolic subgroups `P_J = B W_J B`
  (`TauCeti.TitsSystem.standardParabolic`) of the standard Tits system `TauCeti.glTitsSystem` of
  `GL_{d+1}(K)` (upper triangular `B`, simple reflections the adjacent transpositions), indexed by
  sets `J` of its simple reflections;
* the Schneider–Stuhler and Iovita–Spiess presentation of `Sp_r(ℤ)`, `0 ≤ r ≤ d`, as the
  locally constant `ℤ`-valued cocycles on `(r+1)`-tuples of `K`-rational hyperplanes that vanish
  on dependent tuples (README §0.5), Tau Ceti's `TauCeti.hyperplaneCocycles`.

These are the coefficients of every cohomology computation of the Drinfeld half-spaces in
Layer 6.

Not statable at the pins, by headline theorem and missing carrier:

* the fundamental diagrams of affinoid, proper, overconvergent and Stein curves (README §§3.5,
  4.1, 4.2, 4.7), the Kummer regulator `Symb_ℓ(Y) ≅ H¹_ét(Y, ℤ_ℓ(1))` (§2.4), the ℓ-adic,
  de Rham and Hyodo–Kato filtrations and the Weil–Deligne similarity (§§2.5, 3.2, 4.3, 4.6):
  Tau Ceti has the category `TauCeti.AdicSpace` of adic spaces, but neither library has the
  étale or pro-étale site or cohomology of an adic space, the de Rham cohomology of a rigid
  curve, Hyodo–Kato cohomology, or `B_cris^+` and `B_st^+` (Mathlib has `BDeRhamPlus` only);
* the period isomorphism `Ĵ ≅ X^1_st(H¹_HK(X))` and its integration form (§§4.8–4.9): Jacobians
  of curves and universal vector extensions are missing;
* the `G_K`-equivariant fundamental diagram of a semistable Stein weak formal scheme (§5.5):
  weak formal schemes, dagger spaces and syntomic cohomology are missing (Tau Ceti has dagger
  algebras only);
* the cohomology of the Drinfeld half-space `Ω^d` as duals of generalized Steinberg
  representations in every coefficient theory, integral `p`-adic étale cohomology and Dat's
  compactly supported ℓ-adic complex (§§6.2, 6.4, 6.5, 6.9, 6.10): the rigid space `Ω^d` and its
  cohomology are missing;
* the connected components of the Lubin–Tate and Drinfeld towers, the equivariant semistable
  models of the rank-two Drinfeld levels, the Hyodo–Kato and de Rham multiplicities, the
  multiplicity diagram, the finite copresentation of mod `p^k` cohomology and the
  non-admissibility for `F ≠ ℚ_p` (§§7.1, 7.2, 7.4, 7.5, 7.7, 7.8): Lubin–Tate and Drinfeld
  spaces, their cohomology and the Jacquet–Langlands and Langlands correspondences are missing.
-/

namespace TauCetiRoadmap.ProetaleCohomologyOfPAdicCurvesAndTowers

open TauCeti

/-! ## Layer 0: Graphs with legs and generalized Steinberg representations -/

/-- **Irreducibility of the generalized Steinberg representations** (README §0.4(a);
CDN-STEIN Proposition 5.1, after Casselman in characteristic `0`, Borel–Wallach, Chapter X,
Theorem 4.11, extended from `ℂ` to every field of characteristic `0` by base change of the
Hecke modules of invariants, and Grosse-Klönne, GK14 Corollaries 4.3–4.4, in characteristic `p`).
Let `K` be a finite extension of `ℚ_p` with its absolute value and `A` a field of characteristic
`0` or `p`. Then for every `d` and every set `J` of simple reflections of the standard Tits
system of `GL_{d+1}(K)`, `Sp_J(A)` is an irreducible representation of `GL_{d+1}(K)`. The
instance `Nontrivial Kˣ`, which the Tits system requires, holds for every such `K`: it has
characteristic `0`, so `-1 ≠ 1`. -/
theorem generalizedSteinberg_isIrreducible (p : ℕ) [Fact p.Prime] (K : Type*)
    [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K] [FiniteDimensional ℚ_[p] K]
    [Nontrivial Kˣ] (A : Type*) [Field A] (hA : CharZero A ∨ CharP A p) (d : ℕ)
    (J : Set (glTitsSystem K d).simple) :
    ((glTitsSystem K d).generalizedSteinberg A A J).IsIrreducible := by
  sorry

/-- **The generalized Steinberg representations are pairwise non-isomorphic** (README §0.4(a);
GK14 Corollary 4.4(a); CDN-STEIN Proposition 5.1, where it is part of the multiplicity-one
statement). Let `K` be a finite extension of `ℚ_p` and `A` a field of characteristic `0` or `p`.
Two generalized Steinberg representations `Sp_J(A)` and `Sp_{J′}(A)` of `GL_{d+1}(K)` are
isomorphic exactly when `J = J′`. For `d = 1` it separates the trivial representation `Sp_{{s}}(A)`
from the Steinberg representation `Sp_∅(A)`, which a construction assigning the trivial
representation to every `J` would not. -/
theorem nonempty_equiv_generalizedSteinberg_iff (p : ℕ) [Fact p.Prime] (K : Type*)
    [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K] [FiniteDimensional ℚ_[p] K]
    [Nontrivial Kˣ] (A : Type*) [Field A] (hA : CharZero A ∨ CharP A p) (d : ℕ)
    (J J' : Set (glTitsSystem K d).simple) :
    Nonempty (((glTitsSystem K d).generalizedSteinberg A A J).Equiv
      ((glTitsSystem K d).generalizedSteinberg A A J')) ↔ J = J' := by
  sorry

/-- **Multiplicity one** (README §0.4(a); CDN-STEIN Proposition 5.1; GK14 Corollary 4.4(b) in
characteristic `p`). Let `K` be a finite extension of `ℚ_p`, `A` a field of characteristic `0` or
`p` and `G = GL_{d+1}(K)`. The module `LC(G/B, A)` over the group algebra `A[G]`, `B` the upper
triangular group, has a composition series of length `2^d` in which every `Sp_J(A)` occurs as a
factor exactly once. With `nonempty_equiv_generalizedSteinberg_iff`, the `2^d` labels `J` occupy
`2^d` distinct places of the series, so the `Sp_J(A)` are all the constituents of `LC(G/B, A)`.
For `d = 1` the series is `0 ⊂ A ⊂ LC(ℙ¹(K), A)`. -/
theorem exists_compositionSeries_generalizedSteinberg_multiplicity_eq_one (p : ℕ) [Fact p.Prime]
    (K : Type*) [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K] [FiniteDimensional ℚ_[p] K]
    [Nontrivial Kˣ] (A : Type*) [Field A] (hA : CharZero A ∨ CharP A p) (d : ℕ) :
    ∃ s : CompositionSeries (Submodule (MonoidAlgebra A (GL (Fin (d + 1)) K))
        (locallyConstantRep A (GL (Fin (d + 1)) K)
          (GL (Fin (d + 1)) K ⧸ (glTitsSystem K d).standardParabolic ∅) A).asModule),
      s.head = ⊥ ∧ s.last = ⊤ ∧ s.length = 2 ^ d ∧
        ∀ J : Set (glTitsSystem K d).simple,
          compositionMultiplicity s
            ((glTitsSystem K d).generalizedSteinberg A A J).asModule = 1 := by
  sorry

/-- **The Schneider–Stuhler and Iovita–Spiess presentation of `Sp_r(ℤ)`** (README §0.5;
CDN-STEIN Proposition 5.6 and §5.4.1, after Schneider–Stuhler, SS91, and Iovita–Spiess,
IS01). Let `K` be a finite extension of `ℚ_p` and `0 ≤ r ≤ d`. Then
`Sp_r(ℤ) = Sp_{{1,…,d−r}}(ℤ)`, the generalized Steinberg representation of `GL_{d+1}(K)` whose
set `J` consists of the simple reflections of index `i` with `i + r < d` (the reflections
`s_1, …, s_{d−r}` of README §0.3, indexed from `0`), is isomorphic as a representation of
`GL_{d+1}(K)` to the hyperplane cocycles of degree `r`. For `r = 0` both sides are `ℤ` with the
trivial action (Tau Ceti's `TauCeti.nonempty_equiv_hyperplaneCocycles_zero`); for `d = r = 1`
both are `LC(ℙ¹(K), ℤ)/ℤ`, a cocycle being `φ(H₁) − φ(H₀)`. The bound `r ≤ d` is needed: for
`r > d` the set `J` is empty and the left side is the Steinberg representation, while every
`r + 1 > d + 1` equations are dependent and the right side is `0`. -/
theorem nonempty_equiv_hyperplaneCocycles (p : ℕ) [Fact p.Prime] (K : Type*)
    [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K] [FiniteDimensional ℚ_[p] K]
    [Nontrivial Kˣ] (d r : ℕ) (hr : r ≤ d) :
    Nonempty (((glTitsSystem K d).generalizedSteinberg ℤ ℤ
      {s | ∃ i : Fin d, (i : ℕ) + r < d ∧ (s : (glTitsSystem K d).WeylGroup) =
        (QuotientGroup.mk (glTitsSystemSimpleRep K d i) : (glTitsSystem K d).WeylGroup)}).Equiv
      (hyperplaneCocycles ℤ ℤ K (Fin (d + 1)) r).toRepresentation) := by
  sorry

end TauCetiRoadmap.ProetaleCohomologyOfPAdicCurvesAndTowers
