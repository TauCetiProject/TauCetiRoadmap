import Mathlib
import TauCeti.Algebra.AlgebraicGroup.Reductive.Basic
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.InnerConjugation
import TauCeti.Algebra.AlgebraicGroup.CartanInvolution

/-!
# Arithmetic locally symmetric spaces: headline target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones; discharging all of them
finishes neither a layer nor the roadmap.

The ALS.0.1 existence and conjugacy theorems for Cartan involutions are stated below for every
connected reductive real algebraic group, using Tau Ceti's finite-type coordinate Hopf algebras,
its Cartan-involution predicate `TauCeti.IsCartanInvolution`, its reductivity predicate and its
algebraic inner conjugation. That predicate uses actual complex algebra-valued points. Their
evaluation maps into the product of copies of `ℂ` give the usual topology on complex points of an
affine algebraic group of finite type. The pinned Tau Ceti also proves the `GL_n`,
transpose-stable-subgroup and product items of ALS.0.1, so they are not restated.
The comparison `IsCartanInvolution.iff_inverseAdjoint` requires the rational inverse-adjoint
Cartan datum of AdelicAlgebraicGroups, which is absent at the pin, so it is not stated.

The other geometric headlines (ALS.F.1 and ALS.0–ALS.2) require the real-points Lie-group adapter,
the split-centre symmetric space, adelic level quotients and neat levels, arithmetic local
systems and Betti complexes, and the Borel–Serre bordification and its strata. These objects are
not provided by the pinned libraries and cannot be supplied by a few elementary definitions.
In particular, the `cellular-freeness` and `neat-component-group-cohomology` supplier contracts
specify comparisons with cellular chains and group cohomology, rather than the arithmetic
complexes themselves.

The Hecke comparison and strict-complex theorems (ALS.3), Eisenstein boundary vanishing for
`GL_n` and Siegel-stratum localization for `U(n,n)` (ALS.4), Poincaré–Verdier duality with
orientation coefficients and Hecke adjoints (ALS.5a), and finite-cover descent and its
Hochschild–Serre sequence (ALS.6) all require those missing arithmetic objects. The last-layer
cuspidality, degree-range and semisimplicity theorems (ALS.5b) additionally require automorphic
forms, compatible `(𝔤,K)`-modules and relative Lie algebra cohomology. None of these results is
stated here. Kostant's theorem (ALS.4.5) is derived from the finite-type case of the
Garland–Lepowsky theorem of CohomologyOfGroupSchemesAndCurrentAlgebras 4.4, which that roadmap
does not state at the pins (the Levi subalgebras and nilradicals of a Kac–Moody parabolic are
absent), so it is not stated here either.
-/

namespace TauCetiRoadmap.ArithmeticLocallySymmetricSpaces

open CategoryTheory

/-- ALS.0.1 (Satake): every connected reductive real algebraic group has a Cartan involution.
Tau Ceti's reductivity predicate includes smoothness and geometric connectedness. -/
theorem IsCartanInvolution.exists (H : TauCeti.FiniteTypeCommHopfAlgCat ℝ)
    (hH : TauCeti.reductiveCommHopfAlgProperty ℝ H) :
    ∃ θ : H.obj ≅ H.obj, TauCeti.IsCartanInvolution θ := by
  sorry

/-- ALS.0.1: any two Cartan involutions are conjugate by a real point.
Coordinate pullback reverses composition: this is `θ' = ad(g) ∘ θ ∘ ad(g)⁻¹` on points. -/
theorem IsCartanInvolution.conj (H : TauCeti.FiniteTypeCommHopfAlgCat ℝ)
    (hH : TauCeti.reductiveCommHopfAlgProperty ℝ H) (θ θ' : H.obj ≅ H.obj)
    (hθ : TauCeti.IsCartanInvolution θ) (hθ' : TauCeti.IsCartanInvolution θ') :
    ∃ g : TauCeti.HopfAlgebra.points (R := ℝ) (H := H) (CommAlgCat.of ℝ ℝ),
      θ' = ((CommHopfAlgCat.innerConjugationIso H.obj g).trans θ).trans
        (CommHopfAlgCat.innerConjugationIso H.obj g).symm := by
  sorry

end TauCetiRoadmap.ArithmeticLocallySymmetricSpaces
