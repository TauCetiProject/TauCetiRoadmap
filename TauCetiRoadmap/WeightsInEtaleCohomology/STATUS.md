<!--tauceti-status:v1 {"roadmap":"WeightsInEtaleCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"determinant and Tate-twist weights; the §1.4 induction formula; §1.5 characters; the §1.6 equivalence; the §§1.7–1.8 sheaf and complex comparisons","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Ramanujan bound for the newform Hecke polynomial, which now exists; compatible families; the Hilbert local theorem","state":"untouched"}],"readme_sha":"3b0bf0b4412a4629d387203019ec1234dbb9a0b72c1b5b28840bc53de1645dd5","roadmap":"WeightsInEtaleCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: WeightsInEtaleCohomology

This file documents the status of the WeightsInEtaleCohomology roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. Its numerical core is in place: the purity, ι-purity and integral-polynomial predicates of §1.2, and most of the §1.3 operations, now including tensor products and rational subquotients. Layers 2–6 have not begun, apart from the Hecke polynomial in which the Ramanujan bound is stated. None of the three main theorems has been reached: purity at good reduction, the Ramanujan bound, or the local theorem for Hilbert modular forms.

### Named results

- **Tensor products add weights**: if σ and τ are pure of weights w and w′ outside T, then σ ⊗ τ is pure of weight w + w′ ([`IsPureOutside.tprod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Operations.html#Representation.IsPureOutside.tprod)). The same holds for ι-purity and for integral Frobenius polynomials.
- **Purity along a short exact sequence**: given an exact sequence 0 → σ → ρ → τ → 0, ρ is pure of weight w outside T exactly when it is unramified there and σ and τ are both pure of weight w ([`isPureOutside_iff_of_exact`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Operations.html#Representation.isPureOutside_iff_of_exact)).
- **Weight of the dual**: a representation's dual is pure of weight w exactly when the representation is pure of weight −w ([`isPureOutside_dual_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Operations.html#Representation.isPureOutside_dual_iff)).
- **Integral polynomials of a subrepresentation**: an invariant submodule of a representation with integer Frobenius polynomials has integer polynomials too, as long as its own polynomials are rational ([`HasIntegralCharpolyOutside.subrepresentation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Integral.html#Representation.HasIntegralCharpolyOutside.subrepresentation)).
- **The cyclic-block determinant**: a map cycling through f summands of equal rank has the characteristic polynomial of its f-th power on one summand, with X^f substituted for X. It is the linear algebra behind §1.4 ([`charpoly_eq_expand_charpoly_restrict_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/CyclicBlock.html#LinearMap.charpoly_eq_expand_charpoly_restrict_pow)).

### Notable definitions and infrastructure

- **Purity outside a set of places** ([`IsPureOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity.html#Representation.IsPureOutside)): the representation is unramified away from T, and every Frobenius eigenvalue there is a Weil number of weight w. Its companion [`IsIotaPureOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity.html#Representation.IsIotaPureOutside) reads a real weight through one chosen complex embedding and makes no claim of algebraicity.
- **Characteristic polynomials of tensor products** ([`charpoly_tensorProduct_of_splits`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/TensorProduct.html#LinearMap.charpoly_tensorProduct_of_splits)): when both factors' polynomials split, the roots of f ⊗ g are the products of their roots, with multiplicity. Over an arbitrary commutative ring the polynomial is [determined by the factors' polynomials](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Kronecker/Charpoly.html#Matrix.charpoly_kronecker_eq_companion).
- **The Hecke polynomial of a newform** ([`newformHeckePolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/HeckePolynomial.html#TauCeti.newformHeckePolynomial)): the GL₂ Hecke polynomial over the newform's coefficient field, whose complex roots are [the Satake parameters](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/HeckePolynomial.html#TauCeti.roots_map_newformHeckePolynomial). The Ramanujan bound is a statement about these roots.

### Roadmap coverage

Layer 1 is partial. §1.2 is done in its numerical form, including uniqueness of the weight in positive rank; the adapter to actual number-field places is not established here. §1.3 has subquotients (along any injective or surjective intertwining map), extensions, direct sums, duals and tensor products for both purity predicates. For integral polynomials it has direct sums, tensor products and rational subquotients. Determinants, Tate twists, exterior and symmetric powers, and the integral-polynomial versions of determinants and nonpositive twists are missing. §1.4 has the cyclic-block determinant, but neither the restriction statement nor the induction formula. §1.6 has the Weil-number embedding criteria and the quartic X⁴ − X³ − X² − X + 1, but not the equivalence for representations. §1.1 has only the trivial-representation check, and §§1.5, 1.7 and 1.8 are untouched. Layers 2–5 are untouched. Layer 6 is untouched too: no theorem in it is proved, and only the Hecke polynomial that its statement uses has landed.

## The frontier

- **Determinants and Tate twists (§1.3)**: the determinant of a rank-d representation of weight w should have weight dw, and a twist by ℚ_ℓ(n) should shift the weight by −2n. The integral-polynomial family also needs determinants and nonpositive twists.
- **Restriction and induction (§1.4)**: prove that P_v of an induced representation is the product of P_u(τ; X^f) over the places u above v. The determinant identity is ready. Continuous induction and decomposition groups, from ArithmeticGaloisRepresentations Layer 1 and §§2.1–2.2, are still missing.
- **Every embedding versus a chosen embedding (§1.6)**: prove that all-embeddings purity is equivalent to ι-purity for every ι. The reverse direction has to obtain algebraicity from DeligneWeightsAndPurity §0.6, and the quartic still has to be realised as a character.
- **Good reduction (Layer 2)**: show that H¹ of an abelian variety with good reduction is pure of weight 1 with integral polynomials. The README says this needs rational adic cohomology with Frobenius and specialization maps.
- **The Ramanujan bound (§6.1)**: the Hecke polynomial now exists, but bounding its roots needs a rank-two realization of the newform from AlgebraicModularFormsAndSerreWeights, whose Frobenius polynomial matches the Hecke polynomial, and the Layer 5 purity of parabolic cohomology.
