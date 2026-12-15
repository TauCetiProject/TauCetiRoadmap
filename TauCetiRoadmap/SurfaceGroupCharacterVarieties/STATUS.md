<!--tauceti-status:v1 {"roadmap":"SurfaceGroupCharacterVarieties","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Vieta invariance of κ; Fricke–Klein invariants of triples; §§0.5–0.8: word trace polynomials, adjoint trace, double twists, centralizers","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the standard model of Σ_g (2.4), the closed-surface bullets of 2.1, and existence of a change of model between any two pairs (2.5)","state":"partial"},{"id":"Layer 3","remaining":"Dehn-Nielsen-Baer and the H2 action (3.4); non-descent for Mod(S*) and MCG-finiteness for GL_r(C) (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the representation scheme and conjugation coaction (4.1); point/classical topologies and real points (4.2); scheme-level and π₁-loop form of 4.3","state":"partial"},{"id":"Layer 5","remaining":"real reductive data and real forms (5.1-5.3); Kempf-Ness clauses (ii)-(v) on closed orbits","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4be85ba6a9c5b1b2a75ce9b7311f093017caf0df970d88275fc7d8d813a9e7a0","roadmap":"SurfaceGroupCharacterVarieties","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: SurfaceGroupCharacterVarieties

This file documents the status of the SurfaceGroupCharacterVarieties roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layers 2 and 3 are done for punctured surfaces but not for closed ones, which still lack the standard model, Dehn–Nielsen–Baer and the action on H₂. Layer 0 has its basic SL₂ trace identities, the three-generator Fricke relation and Chebyshev powers, but not its invariant theory or word polynomials. Layers 4 and 5 have their first results. Layers 6 and 7, reductive representations and the character variety, are untouched.

### Named results

- **The outer action of the mapping class group of a punctured surface** — For a basepoint x, Ψ_x sends Mod_{g,n} to Out(π₁(Σ_{g,n}, x)), compatibly with change of basepoint. Through monodromy it matches the action on finite connected covers ([`PuncturedSurface.outerAction`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Puncture/OuterAction.html#TauCeti.PuncturedSurface.outerAction), [`monodromyClass_smul`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Puncture/OuterAction.html#TauCeti.PuncturedSurface.monodromyClass_smul)).
- **The non-descent theorem** — The action ρ ↦ ρ ∘ φ⁻¹ of Aut(Γ) on Hom(Γ, H) factors through Out(Γ) exactly when every homomorphism Γ → H has commutative image ([`exists_outerAut_hom_perm_iff_commute`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/NonDescent.html#TauCeti.exists_outerAut_hom_perm_iff_commute)).
- **The three-generator Fricke relation** — For A, B, C ∈ SL₂(R) over any commutative ring, tr ABC and tr ACB are the two roots of a monic quadratic whose coefficients are polynomials in the traces of A, B, C, AB, BC and AC ([`trace_mul_mul_add_trace_mul_mul_fin_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Trace/FinTwo.html#Matrix.SpecialLinearGroup.trace_mul_mul_add_trace_mul_mul_fin_two), [`trace_mul_mul_mul_trace_mul_mul_fin_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Trace/FinTwo.html#Matrix.SpecialLinearGroup.trace_mul_mul_mul_trace_mul_mul_fin_two)).
- **Minimal vectors minimize the norm** — For a subgroup of GL(V) with a polar decomposition K exp 𝔭, the vectors with ⟨Av, v⟩ = 0 for all A ∈ 𝔭 are exactly those of least norm in their orbits: clause (i) of the real Kempf–Ness theorem ([`minimalVectors_eq_normMinimizers`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/KempfNess/Basic.html#Subgroup.minimalVectors_eq_normMinimizers)).
- **The representation space of a surface group** — With the pointwise topology, Hom(S⁺(g, m), H) is homeomorphic, by evaluation at the generators, to the closed set of solutions of the surface relation when H is Hausdorff ([`homHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointwiseTopology/SurfaceGroup.html#TauCeti.SurfaceGroup.Orientable.homHomeomorph)).

### Notable definitions and infrastructure

- **Mod^±(X) for any space** — Self-homeomorphisms modulo ambient isotopy ([`AmbientMappingClassGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup/Ambient.html#TauCeti.AmbientMappingClassGroup)).
- **The topology of pointwise convergence on Γ →* H** — The coarsest topology in which every evaluation is continuous ([`PointwiseTopology.topology`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointwiseTopology/Basic.html#TauCeti.PointwiseTopology.topology)). The character variety will be its quotient.
- **Powers of SL₂ through Chebyshev polynomials** — Every integer power is a combination of A and 1, with coefficients S_{n−1}(tr A) and S_{n−2}(tr A) ([`coe_zpow_eq_chebyshevS_fin_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Chebyshev.html#Matrix.SpecialLinearGroup.coe_zpow_eq_chebyshevS_fin_two)). §§0.5 and 0.7 run on this.

### Roadmap coverage

- **Layer 0, partial.** §0.1 is done, with its GL₂ form. §0.2 lacks only the Vieta invariance of κ, §0.3 only the Fricke–Klein presentation of the invariants of triples, and §0.4 only the rescaling S_n(tr A) = U_n(tr A / 2). §§0.5–0.8 (word polynomials, adjoint trace, double twists, centralizers) have not begun.
- **Layer 1, done.**
- **Layers 2 and 3, partial.** The punctured theory and the change-of-model isomorphism are in place. Missing: the standard model of Σ_g (§2.4) and closed surfaces in §2.1; existence of a change of model between any two pairs; Dehn–Nielsen–Baer and H₂ (§3.4); non-descent for Mod(S*) and MCG-finiteness for GL_r(ℂ).
- **Layers 4 and 5, partial.** The pointwise topology and the topological §4.3 for the abstract S⁺(g, m) are in place, as are the §5.4 definitions and clause (i). Missing: the representation scheme, §§5.1–5.3 and the closed-orbit clauses.
- **Layers 6 and 7, untouched.**

## The frontier

- **The remaining rank-two identities** (§§0.7, 0.8, 0.5) — The double-twist identities behind Riley's polynomial and commutator traces in centralizers need only §§0.1, 0.2 and 0.4, now in place; the Fricke–Vogt and Horowitz word polynomials also use §0.3.
- **The Fricke–Klein presentation** (§0.3) — The seven traces generate the invariants of triples, with the quadratic as sole relation. Needs SchurWeyl §§10.8 and 10.10.
- **Kempf–Ness, closed orbits** (§5.4 (ii)–(v)) — Closed orbits are those meeting the minimal vectors, and each orbit closure holds a unique one. Needs G = KTK from LieGroups Layer 9.
- **The representation scheme** (§4.1) — Hom(Γ, G) with its conjugation coaction; the scheme-level §4.3 and §4.2's comparison of topologies follow from it.
- **The standard model of Σ_g, then Dehn–Nielsen–Baer** (§§2.4, 3.4) — Needs TeichmullerGeometry's classification of surfaces; it would also identify S⁺(g, n) with π₁.
