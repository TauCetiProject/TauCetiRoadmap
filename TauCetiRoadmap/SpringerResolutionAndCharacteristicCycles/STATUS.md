<!--tauceti-status:v1 {"roadmap":"SpringerResolutionAndCharacteristicCycles","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"flag scheme as B-torsor quotient with descended left action (1.1); dimension and integrality of F (1.2); Bruhat orbits and closures (1.3-1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"bar involution, KL basis and polynomials, de Rham and stalk comparisons, the multiplicity theorem, and sections 11.1, 11.2, 11.4","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"},{"id":"Layer 14","state":"untouched"}],"readme_sha":"cf95f9a9d4278ec5c5a8d7d47667024d88fbe304447de1a813766bba4568aaf5","roadmap":"SpringerResolutionAndCharacteristicCycles","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SpringerResolutionAndCharacteristicCycles

This file documents the status of the SpringerResolutionAndCharacteristicCycles roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No headline theorem of the roadmap is proved yet. Two parts have their first pieces. In Layer 1, the subbundle-intersection lemma of §1.5 is done and the point description of §1.1 is in place. In Layer 11, the Hecke algebra of a Coxeter system with its T_w basis exists, though the Kazhdan–Lusztig theory built on it does not. Nothing has landed yet for the flag scheme as a scheme, the Grothendieck resolution, the double incidence scheme, D-modules or localisation.

### Named results

- **Intersection of subbundles (Breuil–Hellmann–Schraen, Lemma 2.2.2)** — on a reduced Jacobson scheme, two subbundles of a finite locally free sheaf whose fibres meet at closed points in locally constant dimension a intersect in a subbundle of rank a, and forming it commutes with base change. See [`isLocallySplit_inf_of_finrank_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Subbundle.html#AlgebraicGeometry.Scheme.Modules.AffineSubmoduleData.isLocallySplit_inf_of_finrank_eq) and [`rank_sheaf_inf_apply`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Subbundle.html#AlgebraicGeometry.Scheme.Modules.AffineSubmoduleData.rank_sheaf_inf_apply).
- **The basis theorem for Iwahori–Hecke algebras** — for any Coxeter matrix, over every commutative semiring and for every quadratic parameter, the elements T_w, one for each w in W, form a basis ([`basisTw`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Basis.html#CoxeterMatrix.HeckeAlgebra.basisTw)). For finite W the algebra therefore has rank |W| ([`finrank_eq_natCard`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Basis.html#CoxeterMatrix.HeckeAlgebra.finrank_eq_natCard)).
- **Type-A Hecke comparison** — the type-A Hecke algebra on n strands is isomorphic to the Hecke algebra of the Coxeter matrix A_(n−1) at parameter q − q⁻¹, generator to generator. This is the comparison §11.3 requires so that no second type-A carrier is needed ([`algEquivHeckeAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Coxeter.html#TauCeti.TypeAHeckeAlgebra.algEquivHeckeAlgebra)).
- **Points of a homogeneous quotient as torsor reductions** — maps from a test scheme S into the fppf quotient G/N correspond to reductions of the trivial G-torsor over S to N ([`fppfHomogeneousQuotientReductionEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Reduction.html#CommHopfAlgCat.fppfHomogeneousQuotientReductionEquiv)). With N = B, this is the point description that §1.1 asks for.

### Notable definitions and infrastructure

- The [Hecke algebra of a Coxeter matrix](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Basic.html#CoxeterMatrix.HeckeAlgebra) is presented by generators and relations, with a [universal property](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Basic.html#CoxeterMatrix.HeckeAlgebra.lift). A bar involution can be defined through this universal property, and it is the next step towards the Kazhdan–Lusztig basis.
- The [regular representation](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Basis.html#CoxeterMatrix.HeckeAlgebra.regularRep) on the free module on W is proved faithful. It is how coefficients in the T_w basis are computed.
- [Locally split families of submodules](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Subbundle.html#AlgebraicGeometry.Scheme.Modules.AffineSubmoduleData.IsLocallySplit) describe subbundles through their sections over affine opens. They are characterised as those with finite locally free quotient, and they are the form in which §1.5 feeds the incidence constructions of §§2.1 and 3.5.

### Roadmap coverage

Layer 1 is partial. §1.5 is done, in a reduced Jacobson form that covers the roadmap's reduced finite-type setting. Of §1.1, only the description of points as B-reductions has landed. The torsor property of G → F, descent of the left action, and §§1.2–1.4 are open, since there is no flag scheme as a scheme yet. Layer 11 is partial in the narrowest sense: of §11.3, only the Hecke algebra, its T_w basis and the type-A comparison exist. The bar involution, the Kazhdan–Lusztig basis and polynomials, the de Rham comparison, the stalk theorem and the multiplicity theorem are all open, as are §§11.1, 11.2 and 11.4. Layers 2–10 and 12–14 are untouched.

## The frontier

- **Kazhdan–Lusztig basis and polynomials (§11.3)** — the bar involution over Z[v,v⁻¹] with normalised generators, the unique self-dual basis with its degree bounds, and P_(x,y) with P_(x,x) = 1 and support on the Bruhat order. This is pure algebra on top of what has landed, and the Bruhat order is already available.
- **The flag scheme as a B-torsor quotient (§1.1)** — show that G → F is a B-torsor and that the left G-action descends. This needs the representing scheme from ShimuraData §3.8.
- **Relative-position orbits and their closures (§§1.3–1.4)** — these wait on the flag scheme. The closure order comes from SchubertGeometry S1 and S2.3.
- **Grothendieck simultaneous resolution (§2.1)** — the subbundle input from §1.5 is ready. The flag scheme and associated-bundle descent from AlgebraicVectorBundles are still missing.
- **Coherent D-modules (§8.1)** — this does not depend on Layers 2–5, but it is blocked on the sheaf of differential operators that ComplexComparisonPartII C5.1 is to supply.
