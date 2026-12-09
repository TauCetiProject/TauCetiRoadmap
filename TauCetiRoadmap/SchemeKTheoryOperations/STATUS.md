<!--tauceti-status:v1 {"roadmap":"SchemeKTheoryOperations","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"special lambda-rings and Adams operations (6.2.2), exterior K0 operations, frame acyclicity and van der Kallen stability (6.7), scheme operations","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"0f95aac391209454369d7c511c32ba7a90c0e100fe014598653a1dce501e95ad","roadmap":"SchemeKTheoryOperations","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SchemeKTheoryOperations

This file documents the status of the SchemeKTheoryOperations roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only evidence so far comes from Layer 6. There the pre-λ ring foundations of §6.2.1 look complete, and the unimodular-frame input to van der Kallen's homology stability (§6.7) has its basic objects but not its acyclicity theorem. This is the first report on the roadmap. The supplied material says nothing about Layers 1–5 or Layer 7, so their state is not established here.

### Named results

- **The total-operation equivalence** — [equivTotalHom](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Basic.html#TauCeti.PreLambdaStructure.equivTotalHom): pre-λ structures on R correspond exactly to homomorphisms x ↦ λ_t(x) from the additive group of R to the multiplicative monoid of R⟦t⟧ whose values have constant coefficient 1 and linear coefficient x.
- **Uniqueness of the line-monomial structure** — [eq_lineMonomial](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/MonoidAlgebra.html#TauCeti.PreLambdaStructure.eq_lineMonomial): on the monoid algebra ℤ[M], the only pre-λ structure in which every basis monomial is a line element is the line-monomial structure. In that structure λⁿ(c[m]) = (c choose n)[mⁿ].
- **λ-ideals are the ideals with compatible quotients** — [isLambdaIdeal_iff_exists](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Basic.html#TauCeti.PreLambdaStructure.isLambdaIdeal_iff_exists): an ideal is stable under the positive λ-operations exactly when the quotient ring carries a pre-λ structure making the quotient map a morphism. That structure is unique and has the expected universal property.
- **Transitivity on frames over semilocal rings** — [orbit_eq_unimodularFrames](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/Semilocal.html#TauCeti.orbit_eq_unimodularFrames): over a commutative semilocal ring, GL n R acts transitively on the unimodular k-frames of Rⁿ. This is the transitivity input to van der Kallen's argument in the stable-range-one case.
- **Bottom exactness of the frame complex** — [frameComplex_exactAt_zero_iff](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/FrameComplex.html#TauCeti.frameComplex_exactAt_zero_iff): the augmentation of the frame complex is onto exactly when Rⁿ has a unimodular vector.

### Notable definitions and infrastructure

- [PreLambdaStructure](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Basic.html#TauCeti.PreLambdaStructure), with its morphisms, λ-ideals, λ-subrings, quotients and restrictions. The rest of §6.2 depends on it: the special identities, Adams operations, exterior operations on K₀ and the γ-filtration.
- The [binomial](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Binomial.html#TauCeti.PreLambdaStructure.binomial) and [line-monomial](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/MonoidAlgebra.html#TauCeti.PreLambdaStructure.lineMonomial) structures. They supply the rank target and the line-element models that the later augmentation and splitting arguments use.
- The [augmented frame complex](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/FrameComplex.html#TauCeti.frameComplex), a chain complex of permutation representations of GL n R whose differential is the alternating sum of the face maps. It is the complex whose acyclicity drives the stability spectral sequence.

### Roadmap coverage

Layer 6 is partial. §6.2.1 is done as the README specifies it. That includes morphisms and their extensionality, the total-operation form, the zero and virtual-negative formulas, kernels, quotients, λ-subrings and the uniqueness of quotient and restricted structures. It also includes the binomial, locally constant and line-monomial structures, and the README's sum-law counterexample. For §6.7, unimodular frames, the GL-action, the semi-simplicial faces, the augmented frame complex, its exactness in the bottom degree, connectedness of the affine frame complex in at least two variables, and semilocal transitivity are in place. Specialness and Adams operations (§6.2.2), exterior operations on K₀ (§6.2.3), the γ-filtration and nonunital algebras (§§6.2.4–6.2.5), products (§6.1), representation rings (§6.3) and every scheme-level operation show no evidence here. Neither do group hyperhomology, frame acyclicity in the full range, or the stability theorem. Layers 1–5 and 7 are unassessed.

## The frontier

- **Special λ-rings and Adams operations (§6.2.2)**: this needs the universal product and iteration polynomials, the specialness axioms and the Newton operations ψⁿ. All of it builds directly on the total series of §6.2.1, with no other prerequisite in this roadmap.
- **Frame acyclicity (§6.7)**: exactness of the augmented complexes of F_n^δ and F_n^δ(u) in degrees up to n − 2 − s under Bass's condition SR_(s+2). So far only the bottom degree and affine connectedness are proved. It needs stable range and elementary row reduction from AlgebraicKTheory §4.1.
- **Group hyperhomology (§6.7)**: the bicomplex definition of H_n(G; C), its two spectral sequences and the Shapiro identification for permutation modules. These turn frame acyclicity into the stability argument.
- **Van der Kallen's homology stability (§6.7)**: the one-step and stable surjectivity and bijectivity ranges, stated in `Suggested.lean` in their Noetherian and semisimple-quotient forms. It waits on the two items above.
- **Exterior operations on projective K₀ (§6.2.3)**: the total operation λ_t[P] = Σ[ΛʲP]tʲ, which the pre-λ API is now ready to receive. It depends on the exterior-sum decomposition from AlgebraicVectorBundles L0C.
