<!--tauceti-status:v1 {"roadmap":"LocalGaloisDeformationRings","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F","remaining":"F.0; F.1.8–F.1.10; constructing R□ and R (F.2.3–F.2.5) and F.2.7–F.2.11; the predicate constructor of F.3.1; F.3.2; F.4.12","state":"partial"},{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"every target; the functor-level twisting bijection needed for 1.10 exists in Layer F","state":"untouched"},{"id":"Layer 2","remaining":"2.1, 2.2, 2.5, the minimally ramified ring 2.8, and 2.3's tame transport and generator independence; most later items","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the rings of 7.1–7.3, the doubling ideal 7.5 and the component comparison 7.6; the field-level flag theorem 7.4 is done","state":"partial"},{"id":"Layer 8","remaining":"everything beyond the completed-node algebra of 8.4, including the identification of the nodal deformation ring","state":"partial"}],"readme_sha":"a02f278106656728960fc0b61ab53ce6a3566a5d2cc58a352d15d598866ededc","roadmap":"LocalGaloisDeformationRings","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: LocalGaloisDeformationRings

This file documents the status of the LocalGaloisDeformationRings roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer F's functor-level foundations are largely in place, and both the lifting functor and the Schur deformation functor now satisfy the Rim–Schlessinger condition. No representing ring has been constructed, so the ideal correspondence for problems is still out of reach. Layer 2 has begun with minimal ramification and an explicit rank-two unipotent-inertia ring. Layers 7 and 8 each have their algebraic headline result. Layers 0, 1 and 3–6 have not begun.

### Named results

- **Rim–Schlessinger for lifts and Schur deformations** — the framed lifting functor [is a deformation functor](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/RimSchlessinger.html#TauCeti.Deformation.isDeformationFunctor_liftPredeformationFunctor) with no hypothesis beyond local constancy, and so is the deformation functor [of a Schur residual representation](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/RimSchlessinger.html#TauCeti.Deformation.isDeformationFunctor_strictClassPredeformationFunctor_of_isSchur).
- **Minimal ramification as a kernel condition** — a lift is minimally ramified at `g` in the sense of Clozel–Harris–Taylor exactly when every kernel of `(ρ(g) − 1)^j` is a direct summand of the residual rank ([`mem_minimallyRamifiedAt_obj_iff_isComplemented_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Problem/MinimallyRamified.html#TauCeti.Deformation.DeformationProblem.mem_minimallyRamifiedAt_obj_iff_isComplemented_ker)). For regular nilpotent `ρ̄(g) − 1` the condition is [plain unipotence](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Problem/MinimallyRamified.html#TauCeti.Deformation.DeformationProblem.minimallyRamifiedAt_eq_unipotentAt).
- **The rank-two unipotent-inertia ring is `Λ⟦X₀, X₁, X₂⟧`** — for a protected rank-two representation away from the residue characteristic, the continuous fixed-determinant lifts with unipotent inertia are corepresented by a power-series ring in three variables ([`exists_unipotentInertiaHomEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/UnipotentInertia/Protected.html#MonoidHom.IsProtectedAt.exists_unipotentInertiaHomEquiv)). This problem is [the minimally ramified one with fixed determinant](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/UnipotentInertia/Protected.html#MonoidHom.IsProtectedAt.unipotentInertiaProblem_eq_minimallyRamifiedAt_inf_fixedDet).
- **The ordered-flag theorem** — over a field, and for pairwise distinct characters, the determinant-ordinary equations hold exactly when one change of basis makes `ρ` upper triangular with the prescribed diagonal ([`isDetOrdinary_iff_hasOrderedTriangularization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/DeterminantOrdinary.html#TauCeti.Deformation.isDetOrdinary_iff_hasOrderedTriangularization)).
- **Mazur's condition `Φ_p` and its Galois examples** — `Φ_p` is [characterised by maximal pro-`p` quotients of open subgroups](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/MazurFiniteness.html#TauCeti.mazurFiniteness_iff_forall_isTopologicallyFinitelyGenerated_maximalProPQuotient). It holds for Galois groups with restricted ramification and for [absolute Galois groups of nonarchimedean local fields](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/MazurFiniteness.html#TauCeti.mazurFiniteness_absoluteGaloisGroup).

### Notable definitions and infrastructure

- **Local deformation problems** ([`DeformationProblem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Problem/Basic.html#TauCeti.Deformation.DeformationProblem)) are Clozel–Harris–Taylor subfunctors of the framed lifting functor. They form a complete lattice and pull back along group maps. They extend to continuous lifts, where a lift satisfies a problem exactly when its truncations do. Fixed determinant, characteristic-polynomial conditions, unipotence and minimal ramification are all instances.
- **The determinant splitting by twisting** ([`fixedDetLiftTwistEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/FixedDeterminant/Splitting.html#TauCeti.Deformation.fixedDetLiftTwistEquiv)) gives every lift naturally as a fixed-determinant lift twisted by a principal-unit character, on strict classes too. This is the functor-level half of F.2.9's product decomposition.
- **Framed over unframed** ([`continuousFramedStrictClassCorepresentableBy`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Complete/Framed/Representability.html#TauCeti.Deformation.DeformationProblem.continuousFramedStrictClassCorepresentableBy)): given an unframed universal ring, a relative power-series ring in `n²|T| − 1` variables corepresents the framed deformations. This is F.2.6, conditional on the ring that F.2.5 will supply.

### Roadmap coverage

**Layer F** is partial.
- Done: `Φ_p` and its examples (F.2.1–F.2.2); module deformations, Schur comparison, restriction and fixed determinants (F.1.2, F.1.4–F.1.7); and F.3.1, apart from its predicate constructor.
- Also in place: Schlessinger's framework with (RS) verified for the lifting functor and the Schur deformation functor, F.2.6 conditionally, and F.2.9's twisting at the functor level.
- Not started: F.0, F.1.8–F.1.10, the construction of every representing ring (F.2.3–F.2.5 and F.2.7–F.2.11), F.3.2 and F.4.12.

**Layer 2** is partial.
- Done: the minimal-ramification problem at a single element with its kernel criterion (the core of 2.3), the regular unipotent case of 2.21, and the rank-two unipotent-inertia ring.
- Not started: the tame quotient (2.1), the unramified problem (2.2), Steinberg lifts (2.5) and the minimally ramified ring (2.8).

**Layer 7** is partial: only 7.4 is done.

**Layer 8** is partial: only the [completed-node algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/Completed.html#TauCeti.CompletedNodeAlgebra.isDomain) of 8.4 is done.

**Layers 0, 1 and 3–6** are untouched.

## The frontier

- **The universal lifting and deformation rings (F.2.3–F.2.5).** (RS) is proved for both functors. What remains is finiteness of the tangent space from `Φ_p`, and Schlessinger's existence theorem producing `R□`, and `R` under Schur. I found no such theorem in the tree.
- **Deformation problems as invariant ideals (F.3.2).** This is the roadmap's first main theorem. The problem side is ready, but the theorem needs `R□`.
- **Finishing minimal ramification (2.1, 2.3).** The condition still has to be transported through the tame splitting, shown independent of the tame generator, and checked against the roadmap's `ℤ/25` and `p = 5` examples. The unramified problem (2.2) needs F.3.1's missing predicate constructor.
- **Fixed-determinant rings by twisting (F.2.9, 1.10).** The functor bijection exists. The ring isomorphism `R□ ≅ R□_χ ⊗̂ 𝒪⟦G^{ab,(p)}⟧` needs the representing rings.
- **The determinant-ordinary and nodal rings (7.1–7.3, 8.4).** The algebra for both exists. The rings themselves need the local framed ring (1.1), the character coefficient rings (1.3) and Savitt's rings (4.2).
