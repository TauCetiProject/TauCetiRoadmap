<!--tauceti-status:v1 {"roadmap":"LocalGaloisDeformationRings","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F","remaining":"coefficient products F.0, restriction and coefficient change, determinant laws, representing rings F.2.3-F.2.11, deformation problems F.3, F.4.12","state":"partial"},{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"every target; tame cocycle lemmas for wild inertia and Frobenius/tame-generator detection are available","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the rings of 7.1-7.3, the doubling ideal 7.5 and the component comparison 7.6; the field-level flag theorem 7.4 is done","state":"partial"},{"id":"Layer 8","remaining":"everything beyond the completed-node algebra of 8.4, including the identification of the nodal deformation ring","state":"partial"}],"readme_sha":"996109d30907ecbd787cd703dc65f4cca706851ce0b63dc7553af3d0d83e3922","roadmap":"LocalGaloisDeformationRings","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LocalGaloisDeformationRings

This file documents the status of the LocalGaloisDeformationRings roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer F's functor-level foundations are largely in place: Mazur's condition `Φ_p`, module deformations and their comparison with lifts, the Schur criterion and fixed determinants. Its representing rings and local deformation problems are not. Layers 7 and 8 each have their algebraic headline: the ordered-flag theorem over a field, and the completed node as a flat domain. Layers 0 to 6 have not begun.

### Named results

- **The ordered-flag theorem** — over a field, and for pairwise distinct characters, a representation satisfies the determinant-ordinary equations (characteristic polynomials `∏(X − χᵢ(g))` and vanishing ordered products) exactly when one change of basis makes every `ρ(g)` upper triangular with diagonal `χ₀(g), …, χ_{n−1}(g)` ([`isDetOrdinary_iff_hasOrderedTriangularization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/DeterminantOrdinary.html#TauCeti.Deformation.isDetOrdinary_iff_hasOrderedTriangularization)).
- **The completed node is a flat domain** — over a discrete valuation ring, `R⟦X, Y⟧/(XY − a)` is a domain for a nonzero nonunit `a` ([`CompletedNodeAlgebra.isDomain`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/Completed.html#TauCeti.CompletedNodeAlgebra.isDomain)) and torsion-free, hence flat, for every `a` ([`CompletedNodeAlgebra.isTorsionFree`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/Completed.html#TauCeti.CompletedNodeAlgebra.isTorsionFree)). It is regular local when `a` is a regular parameter of a regular local base ([`CompletedNodeAlgebra.isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/Completed.html#TauCeti.CompletedNodeAlgebra.isRegularLocalRing)).
- **The characterisation of Mazur's condition** — a profinite group satisfies `Φ_p` exactly when the maximal pro-`p` quotient of every open subgroup is topologically finitely generated ([`mazurFiniteness_iff_forall_isTopologicallyFinitelyGenerated_maximalProPQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/MazurFiniteness.html#TauCeti.mazurFiniteness_iff_forall_isTopologicallyFinitelyGenerated_maximalProPQuotient)). The semidirect product of `∏_ℕ ℤ/p` by inversion shows that the condition cannot be tested on `G` alone ([`not_mazurFiniteness_semidirectProduct_pi_zmod`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/MazurFiniteness.html#TauCeti.not_mazurFiniteness_semidirectProduct_pi_zmod)).
- **Galois groups satisfy `Φ_p`** — both the Galois group of a number field with ramification restricted to a finite set of places ([`mazurFiniteness_galoisGroupS`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/MazurFiniteness.html#TauCeti.RestrictedRamification.mazurFiniteness_galoisGroupS)) and the absolute Galois group of a nonarchimedean local field ([`mazurFiniteness_absoluteGaloisGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/MazurFiniteness.html#TauCeti.mazurFiniteness_absoluteGaloisGroup)).
- **Module deformations are lifts up to strict conjugation** — natural isomorphisms identify strict classes of lifts with isomorphism classes of module deformations ([`strictClassFunctorIsoModuleDeformationFunctor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/MatrixModule.html#TauCeti.Deformation.strictClassFunctorIsoModuleDeformationFunctor)), and framed lifts with framed module deformations ([`liftFunctorIsoFramedModuleDeformationFunctor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/MatrixModule.html#TauCeti.Deformation.liftFunctorIsoFramedModuleDeformationFunctor)), compatibly with base change.

### Notable definitions and infrastructure

- **Schur residual representations** ([`MonoidHom.IsSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Schur.html#MonoidHom.IsSchur)): for these, lifts that are conjugate by any invertible matrix are already strictly conjugate. This is the hypothesis under which the unframed deformation ring is meant to exist.
- **Fixed-determinant functors** ([`fixedDetStrictClassFunctor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/FixedDeterminant.html#TauCeti.Deformation.fixedDetStrictClassFunctor)): lifts and strict classes with determinant `χ` form subfunctors. They are empty when `χ` does not reduce to `det ρ̄`, and in rank one they have a single point.
- **Tame cocycle lemmas** ([`apply_prod_injective_of_isArithFrobeniusLift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Cohomology.html#TauCeti.TameCohomology.apply_prod_injective_of_isArithFrobeniusLift)): continuous 1-cocycles whose coefficients have no torsion of the residue characteristic vanish on wild inertia and are determined by their values at a Frobenius lift and a tame generator. When inertia acts trivially they also satisfy the Iwasawa relation `σ·c(τ) = q·c(τ)`. This prepares the tame layer but proves none of its targets.

### Roadmap coverage

Layer F is partial. Mazur's condition and its arithmetic examples (F.2.1–F.2.2), module deformations and the matrix comparison (F.1.2, F.1.4), the Schur criterion (F.1.5) and fixed determinants (F.1.7) are done. Not yet started are:

- the completed coefficient products and presentations (F.0);
- restriction (F.1.6) and change of coefficients (F.1.8);
- determinant laws (F.1.9–F.1.10);
- every representing ring (F.2.3–F.2.11);
- the correspondence between local deformation problems and ideals (F.3);
- inertia-rigid rings (F.4.12).

Layer 7 is partial: 7.4 is done, and the predicate side of 7.1 exists, but none of its rings do. Layer 8 is partial: only the coefficient-ring theorem of 8.4 is in. Layers 0 through 6 are untouched. Layer 2 has supporting cocycle lemmas but no target.

## The frontier

- **The universal lifting and deformation rings (F.2.3–F.2.5).** With `Φ_p` proved for local and S-ramified Galois groups, the next step is to specialise the representing rings of PadicLocalLanglandsForGL2Qp §0.4, including the Schur-hypothesis unframed ring.
- **Local deformation problems as invariant ideals (F.3.1–F.3.2).** This is the roadmap's first main theorem. It needs the framed ring `R□` from the previous item.
- **The determinant-ordinary rings (7.1–7.3).** The equations and the field-level flag theorem exist; the quotient `R̃^{det,ord}` and its image in `R□` remain, and they need the universal character coefficient rings of 1.3 and the local framed ring of 1.1.
- **The nodal weight-two ring (8.4).** The algebra is done. Identifying the unframed ring of the weight-two principal-series type with `𝒪⟦T₁, T₂⟧/(T₁T₂ − p)` still needs Savitt's rings (4.2) and forgetting the framing (1.5).
- **The odd archimedean quadric at `p = 2` (1.14).** This is a self-contained headline about a completed quadric: it is a flat domain of dimension three with a regular generic fibre. The new regularity of power series rings over regular local rings ([`MvPowerSeries.isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/MvPowerSeries.html#TauCeti.MvPowerSeries.isRegularLocalRing)) is the natural starting point.
