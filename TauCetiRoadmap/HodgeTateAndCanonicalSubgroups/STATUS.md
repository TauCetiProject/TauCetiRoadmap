<!--tauceti-status:v1 {"roadmap":"HodgeTateAndCanonicalSubgroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"group-scheme degree (0.6), lattice index in 0.24, conormal over general bases, the Hodge-Tate map (0.2) and Fargues's bound (0.5)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"136da4af70c1d58e2f9ceabe2f466bbc91e491dd1ea3d9b86cc62323a9c9a6d1","roadmap":"HodgeTateAndCanonicalSubgroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HodgeTateAndCanonicalSubgroups

This file documents the status of the HodgeTateAndCanonicalSubgroups roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two foundations that Layer 0 builds first are largely in place, in affine and module form: the conormal module of a finite locally free group scheme (§0.1) and Fargues's degree of a finitely presented module over a valuation ring (§0.24). The Hodge–Tate map, Fargues's cokernel bound and the degree of a group scheme are not established in the evidence. The supplied evidence records nothing for Layers 1–8.

### Named results

- **Warfield's structure theorem** — every finitely presented module over a valuation ring is a finite product of cyclic modules `V/(x_i)`. In the torsion case every `x_i` is nonzero. ([`exists_linearEquiv_pi_quotient_span_singleton`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ValuationRing.html#TauCeti.exists_linearEquiv_pi_quotient_span_singleton))
- **Stacked bases over a valuation ring** — an automorphism of `V^n` carries any finitely generated submodule onto a diagonal submodule `∏ (x_i)`. This is the diagonalisation step behind Warfield's theorem. ([`Submodule.exists_linearEquiv_map_eq_pi_span_singleton`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ValuationRing.html#Submodule.exists_linearEquiv_map_eq_pi_span_singleton))
- **Multiplicativity of the zeroth Fitting ideal** — over a valuation ring, `Fitt₀(B) = Fitt₀(A)·Fitt₀(C)` for a short exact sequence `0 → A → B → C → 0` with `C` finitely presented. ([`fittingIdeal_eq_mul_of_exact_of_finitePresentation`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/ValuationRing.html#TauCeti.fittingIdeal_eq_mul_of_exact_of_finitePresentation))
- **Additivity of Fargues's degree** — `deg B = deg A + deg C` for a short exact sequence of finitely presented modules over a valuation ring. ([`fittingDegree_eq_add_of_exact`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Degree.html#AddValuation.fittingDegree_eq_add_of_exact))
- **Invariance of the degree under extension of scalars** — the degree does not change along an extension of valued rings. This is the base-change clause of §0.24 and, later, of §0.7. ([`fittingDegree_baseChange`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Degree.html#AddValuation.fittingDegree_baseChange))

### Notable definitions and infrastructure

- **Fargues's degree of a module** ([`AddValuation.fittingDegree`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Degree.html#AddValuation.fittingDegree)) is the valuation of a generator of `Fitt₀ M`, and `⊤` when that ideal is not principal. Over a Bézout domain it is finite exactly on torsion modules and zero only on the zero module. It is the invariant that the degree of a finite flat group (§0.6), the Harder–Narasimhan filtration and the canonical subgroup bounds are all phrased in.
- **The conormal functor** ([`cotangentSpaceFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/Cotangent.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cotangentSpaceFunctor)) sends a finite locally free commutative affine group scheme over `Spec R` to the augmentation cotangent space `I/I²` of its Hopf algebra, contravariantly. It supplies the functoriality clause of §0.1.
- **Base change of the cotangent space** ([`cotangentSpaceBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/BaseChange.html#TauCeti.Bialgebra.cotangentSpaceBaseChangeEquiv)) identifies `S ⊗ (I/I²)` with the cotangent space of `S ⊗ A`, naturally in the bialgebra. This is the affine case of §0.21.

### Roadmap coverage

Layer 0 is partial. §0.24 is done except for the lattice index `χ(Λ₁, Λ₂)`. §0.1 and §0.21 are done for affine group schemes over `Spec R`, as far as the evidence shows; the general base, right exactness (§0.22), étaleness detection and the torsion bound on `ω_H` are not established. No other part of Layer 0 appears in the evidence: no character differential or Hodge–Tate map (§0.2), no Fargues bound (§0.5, still stated without proof in `Suggested.lean`), no group-scheme degree (§0.6–0.8), no Hasse invariant or Harder–Narasimhan filtration. Layers 1–8 are unassessed: no work on them appears in the supplied evidence, and no earlier report records their state.

## The frontier

- **The degree of a finite flat group scheme (§0.6)** — apply `fittingDegree` to the conormal module from `cotangentSpaceFunctor` over a valuation ring, and verify the checks `deg (ℤ/p^n) = 0` and `deg μ_{p^n} = n`. Both ingredients are now in place.
- **The lattice index (§0.24)** — define `χ(Λ₁, Λ₂)` for spanning lattices, prove `χ(Λ₁, p^kΛ₁) = kr` and additivity along chains. This is the one remaining item of §0.24.
- **The conormal module over a general base (§0.1, §0.21, §0.22)** — globalise `ω_H` to `e*Ω¹` over an arbitrary `S`, with base change, right exactness for fppf exact sequences, and the facts that `ω_H = 0` exactly for étale `H` and that `|H|` kills `ω_H`.
- **The finite-level Hodge–Tate map (§0.2)** — the character differential from Cartier duality, needed to state anything about the Hodge–Tate cokernel.
- **Fargues's cokernel bound (§0.5)** — `farguesHodgeTateCokernel_finite` for odd `p`, which needs §0.2 and the p-divisible machinery of §0.4.
