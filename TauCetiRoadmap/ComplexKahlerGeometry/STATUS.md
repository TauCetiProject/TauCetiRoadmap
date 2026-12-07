<!--tauceti-status:v1 {"roadmap":"ComplexKahlerGeometry","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"holomorphic submanifolds with normal sequences in arbitrary codimension, parametrizations versus zero sets, and the Newlander-Nirenberg theorem","state":"partial"},{"id":"Layer 2","remaining":"general parameter solver, punctured product-domain approximation, holomorphic-form sheaves and the Dolbeault theorem","state":"partial"},{"id":"Layer 3","remaining":"local parametrization, Rueckert for general ideals, Oka and Cartan coherence beyond submanifolds, singular loci, Hartogs across codimension-two sets","state":"partial"},{"id":"Layer 4","remaining":"holomorphic bundles and section sheaves, Chern connections, Koszul-Malgrange, holomorphic connections and the Picard group","state":"partial"},{"id":"Layer 5","remaining":"global Sobolev estimates, Green operator and closed range, the de Rham Hodge theorem, and all of K5b including Serre duality","state":"partial"},{"id":"Layer 6","remaining":"Hermitian Kahler predicate comparison, normal coordinates, local Kahler identities, the ddbar lemma, Hodge decomposition, Hard Lefschetz","state":"partial"},{"id":"Layer 7","remaining":"closed Fubini-Study form on the projective carrier, cup ring, tori, Riemann surface genus, Hopf surface cohomology","state":"partial"},{"id":"Layer 8","remaining":"the Frolicher spectral sequence and the cohomology of the Iwasawa manifold","state":"partial"}],"readme_sha":"fd0fef45bbcad6614f2688c85fb257a79feb2d5acd6026e1747327c6617ae5cd","roadmap":"ComplexKahlerGeometry","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: ComplexKahlerGeometry

This file documents the status of the ComplexKahlerGeometry roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local summits of Layers 2 and 3 are largely in, and the real Hodge theory now reaches smooth harmonic forms and a harmonic projection on compact manifolds. Every layer is still partial. The compact summits have not landed: the de Rham Hodge theorem still lacks its closed-range step, and Serre duality, the Kähler Hodge decomposition and the Frölicher spectral sequence have not been started.

### Named results

- **The Dolbeault–Grothendieck lemma on polydiscs** — a smooth ∂̄-closed form of type `(p,q+1)` on a whole open polydisc in ℂⁿ is ∂̄ of a smooth `(p,q)`-form on the same polydisc ([`exists_delBar_eq_of_polydisc`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/LocalExactness.html#TauCeti.SmoothForm.IsOfType.exists_delBar_eq_of_polydisc)).
- **Holomorphic stalks are regular and factorial** — the ring of holomorphic germs at a point of an n-dimensional complex manifold is a [regular local ring of Krull dimension n](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Regular.html#TauCeti.holomorphicStructureSheaf.stalkIsRegularLocalRing) and a [unique factorization domain](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/UniqueFactorization.html#TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid), which yields the hypersurface Nullstellensatz.
- **Weyl's lemma for harmonic forms** — on an oriented boundaryless Riemannian manifold, an L² form that is weakly closed and weakly coclosed is smooth ([`exists_smoothForm_ae_eq_of_mem_harmonicSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/Regularity.html#TauCeti.L2Form.exists_smoothForm_ae_eq_of_mem_harmonicSpace)). This follows from interior regularity of the Hodge Laplacian, which [gains two Sobolev orders](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/Regularity.html#TauCeti.L2Form.sobolevSingularSupport_testPairing_hodgeLaplacian).
- **The Riemann and Hartogs extension theorems, in their first cases** — on open subsets of ℂⁿ, locally bounded holomorphic functions [extend across a common zero set](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannExtension.html#TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero). In dimension at least two, holomorphic functions [extend across a closed discrete set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Hartogs.html#TauCeti.exists_mdifferentiableOn_eqOn_sdiff_of_isDiscrete).
- **Sections of 𝒪(d) on projective space** — every holomorphic section comes from a homogeneous polynomial, so `H⁰(ℂPⁿ, 𝒪(d))` has dimension `binomial(n+d, n)` ([`finrank_holomorphicTwistSections`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Projectivization/LineBundle/Sections.html#Projectivization.finrank_holomorphicTwistSections)). The tensor law [𝒪(a) ⊗ 𝒪(b) ≃ 𝒪(a+b)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Projectivization/LineBundle/Tensor.html#Projectivization.twistTensorDiffeomorph) matches these sections' products with polynomial multiplication.

### Notable definitions and infrastructure

- **Dolbeault cohomology** ([`dolbeaultCohomology`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/Complex.html#TauCeti.dolbeaultCohomology)) has holomorphic pullback, a wedge product, and `H^(p,0)` identified with holomorphic p-forms.
- **The Hodge Laplacian on L² forms** ([`hodgeLaplacian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/Basic.html#TauCeti.L2Form.hodgeLaplacian)) is self-adjoint and nonnegative, and its kernel is the space of weakly harmonic forms.
- **The harmonic projection** ([`harmonicProjection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Harmonic/Projection.html#TauCeti.harmonicProjection)) sends smooth forms on a compact oriented boundaryless manifold to harmonic forms. It comes from the [L² Hodge–Kodaira decomposition](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/HodgeDecomposition.html#TauCeti.L2Form.topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range) and kills exact and coexact forms.

### Roadmap coverage

All eight layers are partial.

- **Layer 1** has the type calculus, the Nijenhuis tensor, eigenbundles and the holomorphic inverse function theorem. It lacks normal sequences in arbitrary codimension and Newlander–Nirenberg.
- **Layer 2** has the ∂̄ calculus, Dolbeault cohomology and the whole-polydisc lemma. It lacks the general parameter solver and the Dolbeault theorem.
- **Layer 3** has K3.0, Weierstrass theory, regular and factorial stalks, Riemann extension in ℂⁿ and Hartogs across discrete sets. It also has local generators for the ideal of a closed analytic submanifold. Local parametrization, general Rückert, Oka and Cartan coherence, singular loci and codimension-two Hartogs are missing.
- **Layer 4** has only the ring-sheaf restriction, smooth complexification of bundles and local frames for constant-rank bundle maps.
- **Layer 5** has the Hodge star, the L² decomposition, the self-adjoint L² Hodge Laplacian with interior regularity and Weyl's lemma, and the harmonic projection. It has no global Sobolev-scale estimates, no Green operator, no de Rham Hodge theorem and no K5b.
- **Layer 6** has the Kähler condition, its Levi-Civita characterization and pointwise `[Λ, L]`.
- **Layer 7** has projective charts, 𝒪(k) with `H⁰` and its tensor and dual laws, the Fubini–Study Hermitian form, the additive cohomology of ℂPⁿ, and the Hopf surface as a compact manifold.
- **Layer 8** has only the Iwasawa manifold.

## The frontier

- **The de Rham Hodge theorem**: the harmonic projection is in, but for a closed form the remainder is known only to lie in the L² closure of the exact forms. Closed range of `d`, or the Green operator through Gårding and Rellich on the 5.4 Sobolev scale, would make it exact.
- **The Dolbeault theorem**: the local lemma is done. What remains is the holomorphic-form sheaves Ωᵖ and the Čech-colimit comparison with sheaf cohomology.
- **Local parametrization of analytic germs**: this is the input still missing for Rückert's Nullstellensatz for general ideals, Cartan coherence beyond submanifolds, singular loci and codimension-two Hartogs.
- **The Fubini–Study form on the roadmap's carrier**: the Hermitian form and the tensor and dual laws are in. Its descent to a closed form on `Projectivization`, `∫ω_FS^n = 1` and the curvature of 𝒪(1) remain.
- **The Hodge numbers of the Hopf surface**: the surface exists. Its de Rham groups and `h^(0,1) = 1` need the Dolbeault theorem's Leray-cover comparison.
