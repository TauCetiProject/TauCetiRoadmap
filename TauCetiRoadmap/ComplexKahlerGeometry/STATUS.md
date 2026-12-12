<!--tauceti-status:v1 {"roadmap":"ComplexKahlerGeometry","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"holomorphic submanifolds with normal sequences in arbitrary codimension, parametrizations versus zero sets, and the Newlander-Nirenberg theorem","state":"partial"},{"id":"Layer 2","remaining":"general parameter solver, punctured product-domain approximation, holomorphic-form sheaves and the Dolbeault theorem","state":"partial"},{"id":"Layer 3","remaining":"local parametrization, Rueckert for general ideals, Oka and Cartan coherence beyond submanifolds, singular loci, Hartogs across codimension-two sets","state":"partial"},{"id":"Layer 4","remaining":"holomorphic bundles and section sheaves, Chern connections, Koszul-Malgrange, holomorphic connections and the Picard group","state":"partial"},{"id":"Layer 5","remaining":"global Sobolev estimates, Green operator and closed range, the de Rham Hodge theorem, and all of K5b including Serre duality","state":"partial"},{"id":"Layer 6","remaining":"Hermitian Kahler comparison, normal coordinates, Lefschetz algebra on forms, Kahler identities, the ddbar lemma, Hodge decomposition, Hard Lefschetz in cohomology","state":"partial"},{"id":"Layer 7","remaining":"closed Fubini-Study form on the projective carrier, cup ring, tori, Riemann surface genus and the cup pairing's symplectic basis, Hopf surface cohomology","state":"partial"},{"id":"Layer 8","remaining":"the Frolicher spectral sequence and the cohomology of the Iwasawa manifold","state":"partial"}],"readme_sha":"faea8ae2f35b697c06aafdbc86a0cbba662b383206ea6501bde4cbacd53ab96f","roadmap":"ComplexKahlerGeometry","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: ComplexKahlerGeometry

This file documents the status of the ComplexKahlerGeometry roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local summits of Layers 2 and 3 are largely in, real Hodge theory reaches a harmonic projection on compact manifolds, and pointwise Lefschetz linear algebra is done. Every layer is still partial. No compact summit has landed: the de Rham Hodge theorem lacks its closed-range step, and Serre duality, the Kähler Hodge decomposition, Hard Lefschetz in cohomology and the Frölicher spectral sequence have not been started.

### Named results

- **The Dolbeault–Grothendieck lemma on polydiscs** — a smooth ∂̄-closed form of type `(p,q+1)` on a whole open polydisc in ℂⁿ is ∂̄ of a smooth `(p,q)`-form on the same polydisc ([`exists_delBar_eq_of_polydisc`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/LocalExactness.html#TauCeti.SmoothForm.IsOfType.exists_delBar_eq_of_polydisc)).
- **Holomorphic stalks are regular and factorial** — the ring of holomorphic germs at a point of an n-dimensional complex manifold is a [regular local ring of Krull dimension n](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Regular.html#TauCeti.holomorphicStructureSheaf.stalkIsRegularLocalRing) and a [unique factorization domain](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/UniqueFactorization.html#TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid).
- **Weyl's lemma for harmonic forms** — on an oriented boundaryless Riemannian manifold, an L² form that is weakly closed and weakly coclosed is smooth ([`exists_smoothForm_ae_eq_of_mem_harmonicSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/Regularity.html#TauCeti.L2Form.exists_smoothForm_ae_eq_of_mem_harmonicSpace)).
- **Pointwise hard Lefschetz** — on the exterior algebra of a 2n-dimensional real inner product space with a complex structure, `L^(n−k) = ω^(n−k) ∧ ·` maps k-vectors isomorphically onto (2n−k)-vectors ([`lefschetzPow_bijective`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Kahler/Primitive.html#TauCeti.AlmostComplexStructure.lefschetzPow_bijective)).
- **The symplectic basis theorem for unimodular forms** — over a principal ideal domain, an alternating perfect pairing on a finitely generated module has a basis in which its matrix is the standard `J` ([`exists_basis_toMatrix_eq_J_of_isPerfPair`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/SymplecticBasis/Unimodular.html#LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J_of_isPerfPair)).

### Notable definitions and infrastructure

- **Dolbeault cohomology** ([`dolbeaultCohomology`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/Complex.html#TauCeti.dolbeaultCohomology)) has holomorphic pullback, a wedge product, and `H^(p,0)` identified with holomorphic p-forms.
- **The harmonic projection** ([`harmonicProjection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Harmonic/Projection.html#TauCeti.harmonicProjection)) sends smooth forms on a compact oriented boundaryless manifold to harmonic forms and kills exact and coexact forms.
- **Primitive k-vectors** ([`primitive`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Kahler/Primitive.html#TauCeti.AlmostComplexStructure.primitive)) are defined as the kernel of `L^(n+1−k)` and identified with the kernel of Λ in degrees at least two. They are the pointwise input for the Hodge–Riemann relations.

### Roadmap coverage

All eight layers are partial.

- **Layer 1** has the type calculus, the Nijenhuis tensor, eigenbundles and the holomorphic inverse function theorem. Normal sequences in arbitrary codimension and Newlander–Nirenberg are missing.
- **Layer 2** has the ∂̄ calculus, Dolbeault cohomology and the whole-polydisc lemma. The general parameter solver and the Dolbeault theorem are missing.
- **Layer 3** has Osgood's lemma, Weierstrass theory, regular and factorial stalks, Riemann extension in ℂⁿ, Hartogs across discrete sets, and local generators for the ideal of a closed submanifold. Local parametrization, general Rückert, Oka and Cartan coherence, singular loci and codimension-two Hartogs are missing.
- **Layer 4** has only the ring-sheaf restriction, smooth complexification of bundles and local frames for constant-rank bundle maps.
- **Layer 5** has the Hodge star, the L² decomposition, the L² Hodge Laplacian with Weyl's lemma, and the harmonic projection. Global Sobolev-scale estimates, the Green operator, the de Rham Hodge theorem and all of K5b are missing.
- **Layer 6** has the Kähler condition and its Levi-Civita characterization. On a single vector space it has `[Λ, L] = (n − k)` in every degree, primitive vectors, pointwise hard Lefschetz and one Lefschetz-decomposition step. The Lefschetz algebra on forms, and everything from the Kähler identities onward, is missing.
- **Layer 7** has projective charts, 𝒪(k) with [`H⁰` of dimension `binomial(n+d, n)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Projectivization/LineBundle/Sections.html#Projectivization.finrank_holomorphicTwistSections) and its tensor and dual laws, the Fubini–Study Hermitian form, the additive cohomology of ℂPⁿ, and the Hopf surface as a compact manifold. For 7.7 it has the unimodular symplectic basis theorem with the `[[0,2],[−2,0]]` negative control.
- **Layer 8** has only the Iwasawa manifold.

## The frontier

- **The de Rham Hodge theorem**: for a closed form, the remainder after harmonic projection is known only to lie in the L² closure of the exact forms. Closed range of `d`, or a Green operator, would make it exact.
- **The Dolbeault theorem**: the local lemma is done. The holomorphic-form sheaves Ωᵖ and the Čech comparison with sheaf cohomology remain.
- **Local parametrization of analytic germs**: this is the missing input for general Rückert, Cartan coherence beyond submanifolds, singular loci and codimension-two Hartogs.
- **The integral dictionary on Riemann surfaces**: the algebraic normal form is in. Applying it needs the cup pairing on `H¹(Σ;ℤ)` shown to be alternating and unimodular, through AlgebraicTopology's Poincaré duality.
- **The Fubini–Study form on the roadmap's carrier**: its descent to a closed form on `Projectivization`, `∫ω_FS^n = 1` and the curvature of 𝒪(1) remain.
