<!--tauceti-status:v1 {"roadmap":"TensorProductCombinatorics","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fourier–Motzkin, exact projected cones and faces (1.3); largest lifts (1.4); chamber polynomials and cone series (1.5); Fourier boundary values (1.6)","state":"partial"},{"id":"Layer 2","remaining":"Steinberg adapter and quasi-GT limit (2.3), hive ring (2.5), type-A chamber polynomials (2.6), overgroup restrictions (2.7)","state":"partial"},{"id":"Layer 3","remaining":"transverse hive condition and the associativity bijection card_leftPair_eq_card_rightPair (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"32f6cf0666b73485f683a9239a6b713f023b3da7dba428c60248372e1ed41f01","roadmap":"TensorProductCombinatorics","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: TensorProductCombinatorics

This file documents the status of the TensorProductCombinatorics roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's headline is proved: hive counts are the tensor-product multiplicities of GLₙ(ℂ) and the Littlewood–Richardson coefficients, through object-level bijections with Gelfand–Tsetlin patterns and Littlewood–Richardson tableaux. The hive layer of Layer 1 is complete, but its polyhedral and counting lanes are only partly built, with no chamber polynomials yet. Layer 3 has the octahedron recurrence but not the associativity bijection, and Layers 4–9 have not begun.

### Named results

- **The hive model of tensor-product multiplicities** — for all dominant weights λ, μ, γ of GLₙ(ℂ), the dimension of the space of intertwiners from V_γ to V_λ ⊗ V_μ is the number of integer hives with boundary (λ, μ, γ*) ([`finrank_hom_eq_hiveCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Multiplicity.html#TauCeti.Hive.finrank_hom_eq_hiveCount)). The Schur-polynomial form ([`schur_mul_eq_finsum_hiveCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Multiplicity.html#TauCeti.Hive.schur_mul_eq_finsum_hiveCount)), the invariant form ([`finrank_invariants_eq_hiveCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Multiplicity.html#TauCeti.Hive.finrank_invariants_eq_hiveCount)) and the input symmetry ([`hiveCount_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Multiplicity.html#TauCeti.Hive.hiveCount_comm)) are proved as well.
- **The hive–Littlewood–Richardson bijection** — integer hives with boundary (λ, μ, γ*) correspond to Littlewood–Richardson tableaux of shape γ/λ and content μ, with the ballot condition matching the third rhombus family ([`fixedIntegerHiveEquivLRTableau`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/LittlewoodRichardson.html#TauCeti.Hive.fixedIntegerHiveEquivLRTableau)). It follows that hive counts are [Littlewood–Richardson coefficients](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/LittlewoodRichardson.html#TauCeti.Hive.hiveCount_productBoundary_eq_natCard_lrTableau), and determinant shifts extend this to signed weights.
- **The hive–Gelfand–Tsetlin equivalence** — hives with boundary (λ, μ, γ*) correspond to Gelfand–Tsetlin patterns with top row μ and weight γ − λ that satisfy one remaining rhombus family ([`fixedIntegerHiveEquivGTPattern`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/GelfandTsetlin.html#TauCeti.Hive.fixedIntegerHiveEquivGTPattern)). The Henriques–Kamnitzer cyclic form and the stable range are included.
- **The concavity criterion** — the piecewise-affine interpolation of a lattice function is concave exactly when every unit-rhombus inequality holds ([`concaveOn_interpolation_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Interpolation.html#TauCeti.Hive.concaveOn_interpolation_iff)).
- **The hive Pieri rules** — for a 0/1 weight μ, the hive count of (λ, μ, γ*) is 1 exactly when γ − λ is a 0/1 vector of the right size ([`hiveCount_productBoundary_of_zero_le_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Pieri.html#TauCeti.Hive.hiveCount_productBoundary_of_zero_le_le_one)). For μ = (k, 0, …, 0) it is 1 exactly when γ/λ is a [horizontal strip](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Pieri.html#TauCeti.Hive.hiveCount_productBoundary_of_forall_ne_zero_eq_zero), and the top hive at γ = λ + μ is [unique](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/TopHive.html#TauCeti.Hive.eq_topHive_of_productBoundary).

### Notable definitions and infrastructure

- **Hives and the hive count** — [`Hive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Basic.html#TauCeti.Hive) is a normalized rhombus-concave function on the triangular lattice, with finite integer fibres counted by [`hiveCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Fibre.html#TauCeti.Hive.hiveCount) and compact real fibres. Its boundaries are cut out by [rhombus-slack certificates](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Certificate.html#TauCeti.Hive.forall_map_boundary_nonneg_iff_exists_sum_mul_rhombusSlack), which is the starting point for saturation and the facets of Layer 5.
- **The bounded octahedron recurrence** — the [section-to-section transition](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Octahedron/Recurrence.html#TauCeti.Hive.Octahedron.sectionTransition) of Henriques–Kamnitzer's recurrence is a continuous piecewise-affine bijection. [Every legal excavation schedule computes it](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Octahedron/Excavation.html#TauCeti.Hive.Octahedron.ExcavationSchedule.eval_eq_sectionTransition), and on the associator region it [leaves the exterior boundaries unchanged](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hive/Octahedron/Gluing.html#TauCeti.Hive.Octahedron.boundary_associatorTransition). This is the machine the associativity bijection will run on.
- **Vector partition functions** — [`vectorPartitionCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VectorPartition/Basic.html#Matrix.vectorPartitionCount) is defined, is positive on the column cone under unimodularity, and has [chambers](https://taucetiproject.org/docs/TauCeti/Combinatorics/VectorPartition/Chamber.html#Matrix.Chamber) covering that cone. In type A the Kostant partition function [is this count for the interval matrix](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/KostantPartition/TypeA.html#TauCeti.kostantPartition_eq_vectorPartitionCount_intervalMatrix), and that matrix is [totally unimodular](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/KostantPartition/IntervalMatrix.html#TauCeti.intervalMatrix_isTotallyUnimodular).

### Roadmap coverage

**Layer 1 is partial.**
- §§1.1–1.2 are done.
- §1.3 has the Farkas certificate with unrestricted equality multipliers, clearing denominators and the rhombus-slack description of valid boundary functionals. Fourier–Motzkin projection, exact projected cones and the face and facet API have not appeared.
- §1.4 and §1.6 are untouched.
- §1.5 has finiteness, positivity, column bases and chambers, but no chamber polynomials and no cone generating functions.

**Layer 2 is partial.**
- §§2.1, 2.2 and 2.4 are done.
- §2.3 has its four headline formulas and determinant-shift covariance. The Steinberg adapter and the quasi-Gelfand–Tsetlin partition limit are missing.
- §2.6 has total unimodularity and the identification with the native Kostant count, but no type-A chamber polynomials.
- §§2.5 and 2.7 are untouched.

**Layer 3 is partial.** §3.1 is essentially done, and §3.2 (the transverse hive condition and the associativity bijection) is untouched.

**Layers 4–9 are untouched.**

## The frontier

- **The associativity bijection** — prove that the octahedron recurrence carries pairs of hives to pairs of hives through the transverse hive condition, giving `card_leftPair_eq_card_rightPair`. The recurrence itself is in place.
- **Chamber polynomials** — `exists_chamberPolynomial` and `chamberPolynomial_wall` need the cone generating functions, tangent-cone valuations and Todd-factor degree bounds of §1.5. The type-A specialization `typeA_exists_chamberPolynomial` then follows from the Kostant identification already proved.
- **The Steinberg adapter** — the alternating formula of §2.3 and the quasi-Gelfand–Tsetlin limit, which need ClassicalGroups' Weyl character formula for GLₙ.
- **The remaining polyhedral adapters and largest lifts** — Fourier–Motzkin elimination, exact projected cones, relative faces and the largest-lift selection of §1.4, which saturation in Layer 4 requires.
- **The hive ring and overgroup restrictions** — §2.5 needs §3.2 and the rational representation ring. §2.7 waits on ClassicalGroups' two diagonal-overgroup gaps.
