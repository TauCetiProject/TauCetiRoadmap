<!--tauceti-status:v1 {"roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1-linear functions vs contact vector fields on ∂∞X (§1.3); positivity at infinity for cylindrical Lagrangians (§1.4); the ∂∞T*Q = S*Q check","state":"partial"},{"id":"Layer 2","remaining":"Liouville hypersurfaces, sutured domains and open books (§2.3); coupled handles (§2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"stopped sectors and inclusions (§4.1); product stops beyond the radial model of vector spaces (§4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"sections with supports, microsupport, Sh_Λ(M) (§§9.1–9.3) and the microstalk itself (§9.5)","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"978aa86d482ff9e64dfcd249914e1329ceb3460b05a2f2a1c0a43e587b6f87dc","roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: WrappedFukayaCategoriesDictionary

This file documents the status of the WrappedFukayaCategoriesDictionary roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Weinstein manifolds (§2.1) and Weinstein handles (§2.2) are done, the skeleton and the ideal contact boundary of Layer 1 are in place, and §9.4 of the sheaf strand is complete. Partial: the rest of Layer 1 at infinity, stops (Layer 4), and microstalks (§9.5, whose shift is ready). Sectors, gradings, the wrapped category and everything downstream of it have not begun, and neither has microsupport.

### Named results

- **The Weinstein skeleton is mostly Lagrangian.** For a continuous metric, with the cocores of the index-n zeros closed, the skeleton is a Lagrangian submanifold off a closed lower-dimensional part ([`isMostlyLagrangian_liouvilleSkeleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/MostlyLagrangian.html#TauCeti.IsWeinstein.isMostlyLagrangian_liouvilleSkeleton)). The skeleton is [the union of the stable sets of the zeros](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Basic.html#TauCeti.IsWeinstein.liouvilleSkeleton_eq_biUnion), and these are [embedded and isotropic](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/StableManifold.html#TauCeti.IsWeinstein.exists_isIsotropicEmbedding).
- **The global stable manifold theorem.** At a zero of a complete Cⁿ field whose linearization has no purely imaginary eigenvalue, the stable set is the image of an injective immersion of a Euclidean space ([`exists_isImmersion_range_eq_setOf_tendsto_flowOf`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/HyperbolicZero/Immersion.html#TauCeti.exists_isImmersion_range_eq_setOf_tendsto_flowOf)). This is the dynamical input to §2.1.
- **Zeros of a Weinstein manifold are Weinstein handles.** Each zero is a handle whose index is the Morse index ([`isWeinsteinHandleAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Handle/Basic.html#TauCeti.IsWeinstein.isWeinsteinHandleAt)), and that index is [at most half the dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Handle/Basic.html#TauCeti.IsWeinsteinHandleAt.two_mul_le_finrank).
- **The ideal contact boundary is a contact manifold.** Restricting the Liouville form to any section of the flow gives a contact form on ∂∞X, and neither the smooth structure nor the cooriented contact structure depends on the section ([`isContactForm_idealContactForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Contact.html#TauCeti.IsLiouvilleSection.isContactForm_idealContactForm)). Off the skeleton, X is [the symplectization of a section](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Flow/Section.html#TauCeti.IsLiouvilleSection.symplectizationPartialDiffeomorph).
- **Parity of the inertia index.** In dimension 2n, τ(L₁, L₂, L₃) ≡ n + dim(L₁ ∩ L₂) + dim(L₂ ∩ L₃) + dim(L₃ ∩ L₁) mod 2 ([`inertiaIndex_modEq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/Inertia/Index.html#TauCeti.SymplecticForm.inertiaIndex_modEq)). It gives [integrality of the microstalk shift](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/Inertia/Microstalk.html#TauCeti.SymplecticForm.two_mul_microstalkShift_of_disjoint).

### Notable definitions and infrastructure

- **The ideal contact boundary** ([`IdealContactBoundary`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Basic.html#TauCeti.IdealContactBoundary)) is the orbit space of the flow off the skeleton, and it is compact and Hausdorff. With the [boundary at infinity](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Cylindrical.html#TauCeti.liouvilleBoundaryAtInfinity) of a subset, it is where stops and positivity at infinity can now be stated.
- **The standard Weinstein handle** ([`weinsteinHandleField`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Handle/Standard.html#TauCeti.weinsteinHandleField)) has an isotropic core and a coisotropic cocore, transverse to each other and Lagrangian in the critical case. These are the local models §6.6's cocores and linking disks will need.
- **The relative skeleton** of a stop ([`relativeLiouvilleSkeleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/RelativeSkeleton.html#TauCeti.relativeLiouvilleSkeleton)) adds to the skeleton the trajectories that meet the stop. Here stops are taken on the boundary of a chosen domain.

### Roadmap coverage

- **Layer 1** is partial. §§1.1 and 1.5 are done. §1.2 is done, now with ∂∞A for cylindrical subsets and the unit sphere as a section of the dilation flow, but the ∂∞T\*Q = S\*Q check is not in the tree index. §1.3 has the bracket identity but not the correspondence with contact vector fields on ∂∞X. §1.4 has positive Legendrian isotopies but not positivity at infinity for cylindrical Lagrangians.
- **Layer 2** is partial. §§2.1 and 2.2 are done, except that coupled handles are not defined. Liouville hypersurfaces, sutured domains and open books (§2.3) are untouched.
- **Layer 4** is partial. §4.2 is done, and §4.3 is done in the radial model of vector spaces, including the stabilizing stop. Stopped sectors and their inclusions (§4.1) and product stops for general Liouville manifolds are untouched.
- **Layer 9** is partial. §9.4 is done. §9.5 has the shift's integrality, its change between test graphs, and its zero-section and conormal checks. Sections with supports, microsupport, Sh_Λ(M) (§§9.1–9.3) and the microstalk itself are untouched.
- **Layers 3, 5–8 and 10** are untouched.

## The frontier

- **Linear functions and contact vector fields** (§1.3): 1-linear functions on the end should correspond bijectively to contact vector fields on ∂∞X. Tau Ceti's [contact vector fields of sections of the contact line](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/Jacobi/ContactLine.html#TauCeti.IsContactDistribution.contactVectorFieldLieEquiv) are a likely input.
- **Positivity at infinity** (§1.4): state positivity and stop avoidance for cylindrical Lagrangian isotopies through ∂∞L, which now exists. Then compute ∂∞T\*Q.
- **Stopped sectors and general product stops** (§§4.1, 4.3): stop removal and composition of inclusions, and the product stop formula beyond the radial model. The sector version of §4.1 needs §3.1.
- **Liouville hypersurfaces and open books** (§2.3), the remaining piece of Layer 2.
- **Sections with supports and microsupport** (§§9.1–9.3), which are blocked on EnhancedDerivedSheaves E1.3–E1.4. The microstalk of §9.5 waits behind them.
