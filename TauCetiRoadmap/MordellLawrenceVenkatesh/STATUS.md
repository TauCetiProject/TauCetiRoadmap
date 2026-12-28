<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkatesh","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LV.0","remaining":"the N-factor statement 0.26; Zariski-closure forms of 0.20-0.21; adjoint identification in 0.16(iii)","state":"partial"},{"id":"Layer LV.1","remaining":"global purity 1.10 for de Rham characters and 1.11 unconditionally; Hodge weights 1.12-1.16","state":"partial"},{"id":"Layer LV.2","state":"untouched"},{"id":"Layer LV.3","remaining":"3.7 smoothness, irreducibility, dimension; 3.9-3.14 and 3.20; Plücker and Sp-action in 3.6; applying 3.15, 3.18-3.19 to period maps","state":"partial"},{"id":"Layer LV.4","remaining":"4.1-4.3 and 4.5; applying the abstract residue-disc criterion to period maps in 4.4","state":"partial"},{"id":"Layer LV.5","remaining":"Radó 5.3 itself, 5.4-5.8, symplectic representation in 5.9, 5.10-5.21 and 5.22-5.26; two-curve form of 5.2","state":"partial"},{"id":"Layer LV.7","remaining":"7.1-7.9; only 7.10 is done","state":"partial"},{"id":"Layer LV.8","remaining":"8.1, 8.4-8.7 and 8.9-8.15; only the group part of 8.2, 8.3 and the idempotents of 8.8 are done","state":"partial"},{"id":"Layer LV.9","remaining":"topology of 9.1-9.8, 9.11-9.12 and the mapping-class side of 9.9; algebra of 9.3, 9.5, 9.8, 9.9 and 9.10 is done","state":"partial"},{"id":"Layer LV.10","remaining":"10.1, 10.5-10.7, 10.9-10.10 and the topology of 10.2; 10.3, 10.4 and 10.8 are done","state":"partial"}],"readme_sha":"d79583b7d3397b45bfb247692d09b5be2ab7ee1b9f0305a0b2e03fd6964f75f3","roadmap":"MordellLawrenceVenkatesh","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: MordellLawrenceVenkatesh

This file documents the status of the MordellLawrenceVenkatesh roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer LV.1 is done through 1.9, including Faltings's finiteness lemma, but purity (1.10–1.11) is not assembled. Layer LV.0 is nearly done: it now has the two-factor case of Lemma 2.12, and lacks the `N`-factor statement, the Zariski-closure forms of Lemmas 2.13–2.14 and one part of 0.16. LV.3 has the Lagrangian Grassmannian, the period variety and the descent lemma for Zariski closures of power-series images, but no period map. LV.4, LV.5 and LV.7–LV.10 have only algebraic or group-theoretic pieces, and LV.2 has not started.

### Named results

- **Faltings's finiteness lemma (LV20 Lemma 2.3)**: semisimple `p`-adic Galois representations of bounded dimension, unramified outside `T`, pure of fixed weight and with integral Frobenius polynomials, form finitely many isomorphism classes ([`exists_finite_equiv_of_isPureOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Faltings.html#TauCeti.ContinuousRep.exists_finite_equiv_of_isPureOutside)).
- **The unbalanced unipotent pair lemma (0.25, two factors of LV20 Lemma 2.12)**: in characteristic zero, a closed subgroup of `Sp(V) × Sp(V)` that projects onto both factors and contains a pair of unipotents with fixed spaces of different dimensions is everything ([`lieSubalgebra_eq_top_and_hopfIdeal_eq_bot_of_unbalanced_unipotent_pair`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/UnipotentPair.html#TauCeti.Symplectic.lieSubalgebra_eq_top_and_hopfIdeal_eq_bot_of_unbalanced_unipotent_pair)).
- **Lawrence–Venkatesh Lemma 3.2 (3.17)**: the Zariski closure of an absolutely convergent family of projective points is cut out by its formal homogeneous relations over the ground field. The closure is integral and has the ground-field dimension ([`closure_range_projectivePoint_weightedEval`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveSpectrum/PowerSeries.html#TauCeti.Huber.closure_range_projectivePoint_weightedEval)).
- **Automorphisms of the symplectic Lie algebra are inner**: every automorphism of `𝔰𝔭(V, ω)` is conjugation by an isometry, unique up to sign. This holds in characteristic other than two when every element is a square ([`exists_isometryEquiv_lieConj_unique_up_to_sign`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Symplectic/Automorphism/Classification.html#LinearMap.BilinForm.exists_isometryEquiv_lieConj_unique_up_to_sign)).

### Notable definitions and infrastructure

- **Charts on the Lagrangian Grassmannian.** In a symplectic basis, [each chart is affine space with one coordinate per unordered pair of indices](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Isotropic/Chart.html#Module.Grassmannian.lagrangianChartIso), and the charts cover it over any commutative ring. Together with [the stable isotropic locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/StableIsotropic.html#Module.Grassmannian.schemeStableIsotropicLocusHomEquiv) (the period variety of 3.8), they are the inputs for 3.7 and 3.9.
- **The half-dimension locus.** [Tuples of Lagrangians admitting a nonzero isotropic subspace that meets each in half its dimension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Isotropic/Lagrangian.html#Module.Grassmannian.lagrangianHalfDimensionLocus) form a closed subset, which is proper for four or more Lagrangians (7.10).
- **Regular cell decompositions.** [A finite regular cell decomposition is triangulated by the order complex of its cells](https://taucetiproject.org/docs/TauCeti/Topology/Triangulable/RegularCell.html#TauCeti.RegularCellDecomposition.realizationHomeomorph). This is a step towards Radó's theorem 5.3.

### Roadmap coverage

- **LV.0 is partial.** Items 0.1–0.15, 0.17–0.19 and 0.22–0.25 are done. In 0.16 only the adjoint identification (iii) is missing. 0.20 and 0.21 hold only for abstract groups. For 0.26 the step from pairs to `N` factors is in, but the statement is not assembled.
- **LV.1 is partial.** Items 1.1–1.9 are done. 1.10 has its unit-theorem step and local inputs, 1.11 holds only with the conjugation relation assumed, and nothing was found for 1.12–1.16.
- **LV.3 is partial.** 3.5, 3.6 (without the Plücker embedding and the `Sp`-action), the core of 3.8, 3.16 and 3.17 are done, along with the abstract finiteness lemma behind 3.19. Nothing was found for 3.7, 3.9–3.14 or 3.20, so no period map feeds 3.15, 3.18 or 3.19.
- **LV.4 is partial**, with only the abstract criterion of 4.4.
- **LV.5 is partial.** It has 5.1 with the disk, annulus, sphere and torus as examples, integral generation 5.21a, planar Schoenflies, triangulations of regular cell decompositions and multitwist linear algebra. A mapping class group exists, without its symplectic representation.
- **LV.7 is partial.** Only 7.10 is done.
- **LV.8 is partial.** It has the group part of 8.2, the unique extension to an overgroup in 8.3 and the idempotents of 8.8.
- **LV.9 and LV.10 are partial.** LV.9 has 9.10 and the algebra behind 9.3, 9.5, 9.8 and 9.9, but none of the topology. LV.10 has 10.3, 10.4, 10.8 and the `Aff(q)` separation lemmas of 10.2.
- **LV.2 is untouched.**

## The frontier

- **Lemma 2.12 for `N` factors (0.26).** Both the pairwise case and the step from pairwise to joint surjectivity are in. They still have to be combined for a closed subgroup of `Sp(V)^N`.
- **Geometry of the Lagrangian Grassmannian and period variety (3.7, 3.9).** Smoothness, geometric irreducibility and the dimension `d(d+1)/2` remain, then the splitting of `LGr_E` after extending scalars.
- **General position for Lagrangians (7.4, 7.5).** The isotropic version 7.10 is in. The characteristic-zero version for arbitrary subspaces and five Lagrangians remains, then its descent to the bad locus, which needs 3.9.
- **Purity (1.10–1.11).** The global argument remains, and it needs de Rham characters from PadicHodgeTheory.
- **Lemmas 2.13 and 2.14 as Zariski closures (0.20–0.21).** Abstract generation on planes and graphs is in; the passage to Zariski closures is not.
