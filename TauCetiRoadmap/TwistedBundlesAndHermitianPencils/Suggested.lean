module

public import Mathlib.AlgebraicGeometry.Morphisms.Proper
public import TauCeti.AlgebraicGeometry.IntersectionNumber.NumericallyTrivial

/-!
# Twisted bundles and hermitian pencils: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, so that the
finished roadmap is tested against them. It needs no definition of its own: Picard groups are Tau
Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`, and numerical triviality is Tau Ceti's
`TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial`.

Stated below: the divisibility of numerically trivial line bundles on a proper scheme over an
algebraically closed field up to a power depending only on the scheme (README 0.1), the integral
statement from which the vanishing of their `ℓ`-adic Chern classes follows.

Headline theorems that are not statable at the pins, and the carrier each lacks:

* Curve detection of divisor classes and the eigen-lift on surfaces (README 2.2 and 2.4). They need
  the Kummer Chern class `c₁ : Pic(X) → H²(X_ét, μ_n)`. Tau Ceti has the sheaves
  `AlgebraicGeometry.Scheme.GmEtale` and `AlgebraicGeometry.Scheme.muEtale` on the small étale site,
  and the Kummer sequence only on the big étale site (`AlgebraicGeometry.Scheme.kummerSequence`); it
  identifies `LineBundleClass X` with the torsor classes of `𝔾_m` on a big site
  (`TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClassEquiv`), a nonabelian `H¹`, but lacks
  its comparison with the abelian group `H¹(X_ét, 𝔾_m)` of `CategoryTheory.Sheaf.H` on which a
  Kummer boundary map is defined, and the short exactness of the Kummer sequence on the small étale
  site. Besides `c₁`, they need the
  pullback of `H²(−, μ_n)` along a morphism of schemes `h : C ⟶ X`. Tau Ceti's
  `CategoryTheory.Sheaf.H.pullback`, with the inverse image
  `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`, gives `H²(X, μ_n) → H²(C, h⁻¹μ_n)`,
  but the pins lack the comparison `h⁻¹μ_{n,X} ⟶ μ_{n,C}`, and the trace of a curve.
* The bound gives the strong property (README 5.1). The strong property and the bound need the
  pullback of `H²(−, 𝔾_m)` along a morphism of schemes, for which the pins lack the comparison
  `f⁻¹𝔾_{m,X} ⟶ 𝔾_{m,Y}`, and the pullback of the relative groups `H²(X, j_!j^*A)` along maps of
  pairs.
* The strong property gives the Tate conjecture for divisors over a finite field, and the exclusion
  statement gives it in dimension at most two (README 5.2 and 5.3). Besides the strong property,
  they need the cycle class `CH¹(X₀) → H²(X, ℚ_ℓ(1))`, that is `c₁`, and the Galois action on
  `H²(X, μ_{ℓⁿ})` of the base change `X` of `X₀` to an algebraic closure: Tau Ceti's
  `TauCeti.smallEtaleGaloisAction` acts on the cohomology of `pr⁻¹F` for a sheaf `F` on `X₀`, and
  the pins lack the comparison of `pr⁻¹μ_{ℓⁿ}` with `μ_{ℓⁿ}` on `X`.
-/

@[expose] public section

universe u

open CategoryTheory AlgebraicGeometry

namespace TauCetiRoadmap.TwistedBundlesAndHermitianPencils

/-! ## Layer 0: numerically trivial line bundles -/

/-- **README 0.1.** Let `k` be an algebraically closed field and `X` a proper `k`-scheme, with
its structure morphism `x`. There is an integer `m ≥ 1`, depending only on `X`, such that for every
numerically trivial line-bundle class `a` on `X` (degree zero on every integral closed curve) and
every integer `n ≥ 1` invertible in `k`, the class `a ^ m` is an `n`-th power in `Pic(X)`. One may
take `m` the order of the component group of the torsion component `Pic^τ_{X/k}` of the Picard
scheme; the identity component has `n`-divisible group of `k`-points (GroupSchemesOverABase
§4.10, a connected commutative group scheme of finite type over `k`). For `X` normal,
integral and projective see Kleiman, *The Picard scheme*, Remark 5.25; for the finite type of
`Pic^τ_{X/k}`, Proposition 6.12 there. -/
theorem exists_pow_eq_pow_of_numericallyTrivial (k : Type u) [Field k] [IsAlgClosed k]
    {X : Scheme.{u}} (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
    ∃ m : ℕ, 0 < m ∧ ∀ a : TauCeti.AlgebraicGeometry.LineBundleClass X,
      TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial k x a →
        ∀ n : ℕ, (n : k) ≠ 0 →
          ∃ b : TauCeti.AlgebraicGeometry.LineBundleClass X, a ^ m = b ^ n := by
  sorry

end TauCetiRoadmap.TwistedBundlesAndHermitianPencils
