<!--tauceti-status:v1 {"roadmap":"ComplexKahlerGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"holomorphic submanifolds with normal sequences in higher codimension, parametrizations versus zero sets, and the Newlander-Nirenberg theorem","state":"partial"},{"id":"Layer 2","remaining":"the general parameter solver, holomorphic-form sheaves and the Dolbeault theorem","state":"partial"},{"id":"Layer 3","remaining":"local parametrization, Rueckert for general ideals, Oka and Cartan coherence beyond submanifolds, singular loci, Hartogs across codimension-two sets","state":"partial"},{"id":"Layer 4","remaining":"Chern connections, Koszul-Malgrange, holomorphic connections and the holomorphic Picard group","state":"partial"},{"id":"Layer 5","remaining":"all of K5b: compact Dolbeault Hodge theory and Serre duality","state":"partial"},{"id":"Layer 6","remaining":"Lefschetz operators on smooth forms, Kahler identities, the ddbar lemma, Hodge decomposition and symmetry, Hard Lefschetz in cohomology","state":"partial"},{"id":"Layer 7","remaining":"integral of omega_FS^n, Chern curvature of O(1), complex torus Hodge numbers, the cup pairing on H^1 of a Riemann surface, Hopf surface cohomology","state":"partial"},{"id":"Layer 8","remaining":"the Frolicher spectral sequence and the cohomology of the Iwasawa manifold","state":"partial"}],"readme_sha":"4803f1c4786e751ebf7408e07bfff35627ede80793b8111327880f26f3064195","roadmap":"ComplexKahlerGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ComplexKahlerGeometry

This file documents the status of the ComplexKahlerGeometry roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The real de Rham Hodge theorem is proved, with its Green operator and Laplacian eigenbasis. Most local summits of Layers 2 and 3 are in. The pointwise Lefschetz algebra is complete on alternating forms. ℂPⁿ and every complex torus carry proved Kähler forms. Every layer is still partial. Serre duality, the Kähler identities, the ∂∂̄-lemma, the Kähler Hodge decomposition, Hard Lefschetz in cohomology and the Frölicher spectral sequence have not begun.

### Named results

- **The Hodge theorem for de Rham cohomology** — on a compact oriented boundaryless Riemannian manifold, de Rham cohomology is finite-dimensional and every class has exactly one harmonic representative ([`hodge_theorem_deRham`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Harmonic/HodgeTheorem.html#TauCeti.hodge_theorem_deRham)).
- **The Dolbeault–Grothendieck lemma on polydiscs** — a smooth ∂̄-closed `(p,q+1)`-form on a whole open polydisc in ℂⁿ is ∂̄ of a smooth `(p,q)`-form on the same polydisc ([`exists_delBar_eq_of_polydisc`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/LocalExactness.html#TauCeti.SmoothForm.IsOfType.exists_delBar_eq_of_polydisc)).
- **Holomorphic stalks are regular and factorial** — the ring of holomorphic germs at a point of an n-dimensional complex manifold is a [regular local ring of Krull dimension n](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Regular.html#TauCeti.holomorphicStructureSheaf.stalkIsRegularLocalRing) and a [unique factorization domain](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/UniqueFactorization.html#TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid).
- **The Lefschetz decomposition and pointwise hard Lefschetz on forms** — for a Hermitian vector space of complex dimension n, every k-form is uniquely an orthogonal sum `∑ pᵢ ∧ ωⁱ` of primitive pieces ([`isInternal_formLefschetzSummand`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Kahler/AlternatingForm.html#TauCeti.AlmostComplexStructure.isInternal_formLefschetzSummand)), and `L^(n−k)` maps k-forms isomorphically onto (2n−k)-forms ([`formLefschetzPow_bijective`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Kahler/AlternatingForm.html#TauCeti.AlmostComplexStructure.formLefschetzPow_bijective)).
- **The model compact Kähler manifolds** — the Fubini–Study form on ℂPⁿ is Kähler ([`isKahler_projectivizationFubiniStudyForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Kahler.html#TauCeti.ComplexProjectiveSpace.isKahler_projectivizationFubiniStudyForm)), and every complex torus carries a flat Kähler form induced by a constant positive Hermitian form ([`exists_isKahler_orbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/ComplexTorus/Kahler.html#Submodule.exists_isKahler_orbitRelQuotient)).

### Notable definitions and infrastructure

- **The Green operator** ([`greenOperator`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Harmonic/Green.html#TauCeti.greenOperator)) inverts the Hodge Laplacian away from the harmonic forms in every degree. With it comes [a Hilbert basis of smooth eigenforms](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/Eigenbasis.html#TauCeti.L2Form.exists_hilbertBasis_hodgeLaplacian_eq_smul) with discrete nonnegative spectrum.
- **Dolbeault cohomology** ([`dolbeaultCohomology`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/Complex.html#TauCeti.dolbeaultCohomology)) has holomorphic pullback and a wedge product, identifies `H^(p,0)` with holomorphic p-forms, and vanishes in type `(0,1)` on ℂP¹.

### Roadmap coverage

All eight layers are partial.

- **Layer 1** has the type calculus, the Nijenhuis tensor, the eigenbundles and the holomorphic inverse function theorem. Normal sequences in higher codimension and Newlander–Nirenberg are missing.
- **Layer 2** has the ∂̄ calculus, Dolbeault cohomology, the polydisc lemma and `H¹(U, 𝒪) = 0` for plane open sets. The general parameter solver, the sheaves Ωᵖ and the Dolbeault theorem are missing.
- **Layer 3** has Weierstrass theory, regular and factorial stalks, Riemann extension, Laurent expansions and generators for submanifold ideals. Local parametrization, general Rückert, Oka and Cartan coherence, singular loci and codimension-two Hartogs are missing.
- **Layer 4** has complexified bundles, local frames and changes of fibre metric. Chern connections, Koszul–Malgrange, holomorphic connections and the Picard group are missing.
- **Layer 5** has all of K5a's real Hodge theory, now including the Laplacian eigenbasis. All of K5b, including Serre duality, is missing.
- **Layer 6** has the Kähler condition, its Levi-Civita characterization, the full Lefschetz algebra on the forms of one vector space, and evenness of b₁ for compact Kähler surfaces. Lefschetz operators on smooth forms, and everything from the Kähler identities onward, are missing.
- **Layer 7** has projective charts, 𝒪(k) with its tensor and dual laws, the Kähler Fubini–Study form, and [the cohomology ring of ℂPⁿ as a truncated polynomial ring](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/ComplexProjective/Cohomology/Ring.html#TauCeti.ComplexProjectiveSpace.evenSingularCohomologyAlgEquiv). It also has flat Kähler forms on complex tori, the flat torus's [harmonic forms and Betti numbers](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Harmonic/FlatTorus.html#TauCeti.FlatTorus.finrank_deRhamCohomology) and the unimodular symplectic basis theorem. Missing are the Fubini–Study volume normalization, the curvature of 𝒪(1), the torus Hodge numbers, the Riemann-surface cup pairing and Hopf cohomology.
- **Layer 8** has only the Iwasawa manifold.

## The frontier

- **The Kähler identities**: L and Λ now exist on the alternating forms of one Hermitian vector space. They must become operators on smooth forms of a Hermitian manifold before `[Λ, ∂̄] = −i∂*` can be proved. The ∂∂̄-lemma, Hodge decomposition and Hard Lefschetz wait on this.
- **Compact Dolbeault Hodge theory and Serre duality**: the de Rham case, now with its eigenbasis, is the model. What remains is the ∂̄-Laplacian on `(p,q)`-forms, its harmonic theory and the duality pairing. This is also the missing input for the complex torus Hodge numbers `h^(p,q) = C(n,p)C(n,q)`.
- **The Dolbeault theorem**: the sheaves Ωᵖ and the comparison with sheaf cohomology remain.
- **Local parametrization of analytic germs**: the missing input for general Rückert, Cartan coherence, singular loci and codimension-two Hartogs.
- **Fubini–Study normalization**: `∫ ω_FS^n = 1` beyond the Riemann sphere, the Chern curvature of 𝒪(1), and identifying the generator of the cohomology ring with `[ω_FS]` all remain.
