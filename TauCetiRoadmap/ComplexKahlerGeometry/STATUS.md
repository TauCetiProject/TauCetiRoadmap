<!--tauceti-status:v1 {"roadmap":"ComplexKahlerGeometry","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"holomorphic submanifolds with normal sequences in arbitrary codimension, parametrizations versus zero sets, and the Newlander-Nirenberg theorem","state":"partial"},{"id":"Layer 2","remaining":"general parameter solver, punctured product-domain approximation, holomorphic-form sheaves and the Dolbeault theorem","state":"partial"},{"id":"Layer 3","remaining":"local parametrization, Rueckert for general ideals, Oka and Cartan coherence, singular loci, Hartogs across codimension-two sets","state":"partial"},{"id":"Layer 4","remaining":"holomorphic bundles and section sheaves, Chern connections, Koszul-Malgrange, holomorphic connections and the Picard group","state":"partial"},{"id":"Layer 5","remaining":"Sobolev scale, elliptic estimates, existence in the real Hodge theorem in middle degrees, and all of K5b including Serre duality","state":"partial"},{"id":"Layer 6","remaining":"Hermitian Kahler predicate comparison, normal coordinates, local Kahler identities, the ddbar lemma, Hodge decomposition, Hard Lefschetz","state":"partial"},{"id":"Layer 7","remaining":"closed Fubini-Study form on the projective carrier, tensor laws, cup ring, tori, Riemann surface genus, Hopf surface cohomology","state":"partial"},{"id":"Layer 8","remaining":"the Frolicher spectral sequence and the cohomology of the Iwasawa manifold","state":"partial"}],"readme_sha":"fd0fef45bbcad6614f2688c85fb257a79feb2d5acd6026e1747327c6617ae5cd","roadmap":"ComplexKahlerGeometry","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: ComplexKahlerGeometry

This file documents the status of the ComplexKahlerGeometry roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local summits of Layers 2 and 3 are largely in. The Dolbeault–Grothendieck lemma holds for `(p,q)`-forms on whole polydiscs, and holomorphic stalks are regular, factorial local rings of dimension n. Every layer is still partial. None of the compact theory is done: Serre duality, the Kähler Hodge theorems and the Frölicher spectral sequence have not been started, and the real Hodge theorem exists only in L² form and in degrees zero and top.

### Named results

- **The Dolbeault–Grothendieck lemma on polydiscs** — a smooth ∂̄-closed form of type `(p,q+1)` on a whole open polydisc in ℂⁿ is ∂̄ of a smooth `(p,q)`-form on the same polydisc ([`exists_delBar_eq_of_polydisc`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/LocalExactness.html#TauCeti.SmoothForm.IsOfType.exists_delBar_eq_of_polydisc)).
- **Holomorphic stalks are regular and factorial** — the ring of holomorphic germs at a point of an n-dimensional complex manifold is a [regular local ring of Krull dimension n](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Regular.html#TauCeti.holomorphicStructureSheaf.stalkIsRegularLocalRing) and a [unique factorization domain](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/UniqueFactorization.html#TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid), which yields the hypersurface Nullstellensatz.
- **The Riemann and Hartogs extension theorems, in their first cases** — on open subsets of ℂⁿ, locally bounded holomorphic functions [extend across a common zero set](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannExtension.html#TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero). In dimension at least two, holomorphic functions [extend across a closed discrete set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Hartogs.html#TauCeti.exists_mdifferentiableOn_eqOn_sdiff_of_isDiscrete) with no boundedness hypothesis.
- **Sections of 𝒪(d) on projective space** — every holomorphic section comes from a homogeneous polynomial, so `H⁰(ℂPⁿ, 𝒪(d))` has dimension `binomial(n+d, n)` and vanishes for d below zero ([`finrank_holomorphicTwistSections`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Projectivization/LineBundle/Sections.html#Projectivization.finrank_holomorphicTwistSections)).
- **The L² Hodge–Kodaira decomposition** — on an oriented boundaryless Riemannian manifold, every square-integrable form is a limit of exact forms, plus a limit of coexact forms, plus a weakly harmonic form ([`topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/HodgeDecomposition.html#TauCeti.L2Form.topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range)).

### Notable definitions and infrastructure

- **Dolbeault cohomology** ([`dolbeaultCohomology`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/Complex.html#TauCeti.dolbeaultCohomology)) has holomorphic pullback, a wedge product, and `H^(p,0)` identified with holomorphic p-forms. The Dolbeault theorem, Serre duality and Hodge decomposition will all be stated in it.
- **Square-integrable forms** ([`L2Form`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Basic.html#TauCeti.L2Form)) carry the weak exterior derivative and codifferential as closed operators. This is the Hilbert-space setting for existence in the Hodge theorem.
- **Bundle tests and bundle distributions** ([`BundleTest`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/Distribution.html#TauCeti.BundleTest)) come with their test topology, restriction to open sets and point masses. Smooth sections form [Montel spaces](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/Montel.html#ContMDiffSection.montelSpace_frameTopology). This is the start of K5a's distribution layer.

### Roadmap coverage

All eight layers are partial.

- **Layer 1** has the type calculus, the Nijenhuis tensor, eigenbundles and the holomorphic inverse function theorem on manifolds. It lacks normal sequences in arbitrary codimension and Newlander–Nirenberg.
- **Layer 2** has the ∂̄ calculus, Dolbeault cohomology, the finite-rank Runge operator with parameters, the whole-polydisc lemma and the ℂP¹ check. It lacks the general parameter solver, punctured product-domain approximation and the Dolbeault theorem.
- **Layer 3** has K3.0, Weierstrass theory and the meromorphic germ field. From 3.4 it has regularity, factoriality and the hypersurface Nullstellensatz, and from 3.5 Riemann extension in ℂⁿ and Hartogs across discrete sets. Local parametrization, general Rückert, coherence, singular loci and codimension-two Hartogs are missing.
- **Layer 4** has only the ring-sheaf restriction and smooth complexification of bundles.
- **Layer 5** has the Hodge star, Laplacian, harmonic uniqueness, the Hodge theorem in degrees zero and top, the L² decomposition, and the first K5a carriers: bundle tests, distributions and Montel sections. It has no elliptic estimates and no K5b.
- **Layer 6** has the Kähler condition, its Levi-Civita characterization and pointwise `[Λ, L]`.
- **Layer 7** has projective charts, 𝒪(k) with `H⁰`, the Fubini–Study Hermitian form with projective unitary symmetry, the additive cohomology of ℂPⁿ, and the Hopf surface as a compact manifold.
- **Layer 8** has only the Iwasawa manifold.

## The frontier

- **Existence in the real Hodge theorem**: the L² decomposition is in. Middle degrees need the Sobolev scale and elliptic regularity to make the weakly harmonic part smooth.
- **The Dolbeault theorem**: the local lemma is done. What remains is the holomorphic-form sheaves Ωᵖ and the Čech-colimit comparison with sheaf cohomology.
- **Local parametrization of analytic germs**: this is the single input still missing for Rückert's Nullstellensatz for general ideals, coherence, singular loci and codimension-two Hartogs.
- **The Fubini–Study form on the roadmap's carrier**: the Hermitian form and its chart formula are in. Its descent to a closed form on `Projectivization`, `∫ω_FS^n = 1` and the curvature of 𝒪(1) remain.
- **The Hodge numbers of the Hopf surface**: the surface exists. Its de Rham groups and `h^(0,1) = 1` need the Dolbeault theorem's Leray-cover comparison.
