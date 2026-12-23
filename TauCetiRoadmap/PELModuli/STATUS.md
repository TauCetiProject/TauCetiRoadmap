<!--tauceti-status:v1 {"roadmap":"PELModuli","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer M0","remaining":"multi-rank (M0.4), scalar-extension M0.15, Albert types, discriminants, PEL data, similitude group, Hodge/signatures, PEL reflex field, generalized CM types","state":"partial"},{"id":"Layer M1","state":"untouched"},{"id":"Layer M2","state":"untouched"},{"id":"Layer M3","state":"untouched"},{"id":"Layer M4","state":"untouched"},{"id":"Layer M5","state":"untouched"},{"id":"Layer M6","state":"untouched"}],"readme_sha":"bd5a883e04d56a736732fa5f73ed98e0ef5a444aa84789248b860a1ed2494ed7","roadmap":"PELModuli","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: PELModuli

This file documents the status of the PELModuli roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All work so far is in Layer M0. Positive involutions (M0.1) and the determinant polynomial (M0.14) are done. Symplectic O-lattices (M0.4) are done except for the multi-rank. The same-field module classification (M0.15) is proved, and the reflexive closure of a CM field (M0.26) is largely in place. PEL data, the similitude group, discriminants, Hodge structures and the PEL reflex field have not begun, and Layers M1–M6 are untouched.

### Named results

- **The determinant polynomial classifies representations** — over a field k, two finite-dimensional representations of a semisimple k-algebra are isomorphic exactly when their determinant polynomials agree, with no separability hypothesis on the centre. Kottwitz's determinant condition rests on this ([`AlgHom.detPoly_toLinearMap_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/DetPoly.html#AlgHom.detPoly_toLinearMap_eq_iff)).
- **The centre of a simple algebra with positive involution is totally real or CM** — the involution acts trivially on a totally real centre or as complex conjugation on a CM centre ([`PositiveInvolution.center_classification`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Center.html#TauCeti.PositiveInvolution.center_classification)).
- **The dual index is the squared product of the polarization type** — for a symplectic lattice with elementary divisors d₁ ∣ ⋯ ∣ d_g, the index of the lattice in its dual is (d₁⋯d_g)² ([`dualIndex_eq_prod_polarizationType_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/PolarizationType.html#TauCeti.SymplecticOLattice.dualIndex_eq_prod_polarizationType_sq)).
- **Self-duality fails exactly at the primes dividing the dual index** — a symplectic O-lattice and its dual have the same ℤ_p-span unless p divides the index. This identifies the lattice's contribution to the bad primes ([`isSelfDualAt_iff_not_dvd_dualIndex`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/Localization.html#TauCeti.SymplecticOLattice.isSelfDualAt_iff_not_dvd_dualIndex)).
- **Semisimplicity survives base change when the centre is separable** — L ⊗ₖ B is semisimple for every field extension L/k when B is a finite-dimensional semisimple k-algebra with separable centre ([`isSemisimpleRing_tensorProduct_of_isSeparable_center`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/BaseChange.html#TauCeti.isSemisimpleRing_tensorProduct_of_isSeparable_center)).

### Notable definitions and infrastructure

- **Positive involutions** ([`PositiveInvolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution.html#TauCeti.PositiveInvolution)): a star structure on a ℚ-algebra with Trd(x x*) > 0 for x ≠ 0. Positivity can be tested with the regular trace or after extending to ℝ.
- **Symplectic O-lattices** ([`SymplecticOLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/Basic.html#TauCeti.SymplecticOLattice)): O-stable lattices with an integral alternating form for which b and b* are adjoint. They come with an O-stable dual, the dual index, scalar extension, orthogonal sums, the [polarization type](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/PolarizationType.html#TauCeti.SymplecticOLattice.polarizationType) and [self-duality at a prime](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/Localization.html#TauCeti.SymplecticOLattice.IsSelfDualAt). Together with star-orders, they give the integral carriers that a PEL datum needs.
- **The determinant polynomial** ([`LinearMap.detPoly`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Polynomial.html#LinearMap.detPoly)): the determinant of the generic element of a linear family of endomorphisms. It does not depend on the basis, commutes with base change and is multiplicative in short exact sequences.

### Roadmap coverage

Layer M0 is partial.

- **Done:** M0.1, including star-orders, and M0.14 for finite free modules.
- **M0.4:** everything is done except the multi-rank and its quaternion check. That includes the carrier, dual, dual index, scalar extension, polarization type, self-duality at p, and the plane, zero and rank-four checks.
- **M0.15:** the same-field and characteristic-zero forms are proved, and so is the semisimplicity of the base change C ⊗ₖ K. The classification over C ⊗ₖ K is not stated as a theorem, and the 𝔽_p(t) inseparable-centre example is missing.
- **M0.2:** the real normal forms of positive involutions exist, but the Albert-type theorem and `I_bad` do not.
- **M0.26:** earlier reports listed it as empty, but the tree has the [reflexive closure](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Closure.html#TauCeti.NumberField.reflexiveClosure) of a CM field. It is [proved CM](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Closure.html#TauCeti.NumberField.isCMField_reflexiveClosure), equal to F when F is Galois or contains an imaginary quadratic field, and contained in the Galois closure. Missing are Galois-ness over F, the real subfield and the three numerical checks.
- **Not found:** searches turn up nothing for discriminants of orders (M0.3), PEL data (M0.5–M0.6), signature types or generalized CM types (M0.25). Earlier reports found nothing for the other M0 sections, and nothing in this window touches them.
- **Layers M1–M6** are untouched.

## The frontier

- **The multi-rank (finishes M0.4)**: the multiplicity of the absolutely simple module after splitting each central simple factor. The quaternion check comes with it.
- **Scalar-extension form of M0.15**: state the classification of modules over C ⊗ₖ K by determinant polynomials. Both inputs are now in the tree: the same-field theorem and the semisimplicity of the base change. The 𝔽_p(t) inseparable-centre example also remains.
- **Integral PEL data (M0.5)**: both integral carriers exist. What remains is the complex structure h with its adjointness and positivity conditions, the Siegel and zero examples, and the wrong-sign check.
- **The Albert types (M0.2)**: assemble the existing real matrix normal forms into `albertTypes`, with the type constant on each simple factor and `I_bad`.
- **Discriminants and good primes for orders (M0.3)**: `Order.disc` from the Gram determinant of the reduced trace, and maximality at primes not dividing it.
