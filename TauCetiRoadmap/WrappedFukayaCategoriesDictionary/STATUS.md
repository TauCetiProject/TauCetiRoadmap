<!--tauceti-status:v1 {"roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the ideal contact boundary (§1.2) and what rests on it in §§1.3–1.4; products of Liouville manifolds (§1.1)","state":"partial"},{"id":"Layer 2","remaining":"isotropic immersed stable sets and closedness of the subcritical part (§2.1); Weinstein handles, cores, cocores (§2.2); open books (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"sections with supports, microsupport, Sh_Λ(M) and microstalks (§§9.1–9.3, 9.5)","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"11ef3ee90625fecdbb4b88482fc0b829110f4b2f436024c71189a452c3795895","roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: WrappedFukayaCategoriesDictionary

This file documents the status of the WrappedFukayaCategoriesDictionary roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §9.4 of the sheaf strand, the inertia index of three Lagrangians, is done. Layer 1 is done apart from the ideal contact boundary and what depends on it, and Layer 2 has its definition of Weinstein manifolds and the description of their skeleton. Sectors, stops, gradings, the wrapped category itself, Lefschetz fibrations, microsupport and microsheaves (Layers 3–8, the rest of Layer 9, Layer 10) have not begun.

### Named results

- **The skeleton of a Liouville manifold**: for a completion of a Liouville domain W with Liouville flow ψ, the skeleton is ⋂_{t>0} ψ_{−t}(W). It is compact, and a point lies off it exactly when its trajectory escapes to infinity ([`liouvilleSkeleton_eq_iInter_image`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Skeleton.html#TauCeti.IsLiouvilleCompletion.liouvilleSkeleton_eq_iInter_image)).
- **The Weinstein skeleton as a union of stable sets**: on a Weinstein manifold the skeleton is the union of the stable sets of the zeros of the Liouville field, which are the critical points of the Morse function ([`liouvilleSkeleton_eq_biUnion`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Basic.html#TauCeti.IsWeinstein.liouvilleSkeleton_eq_biUnion)).
- **Isotropically stratified sets are mostly Lagrangian**: a closed set with a finite stratification by isotropic submanifolds, where the closure of each stratum meets the others only in lower dimension, is mostly Lagrangian ([`isMostlyLagrangian`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/Mostly.html#TauCeti.IsSubmanifoldStratification.isMostlyLagrangian)). The [contact version](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/Legendrian/Mostly.html#TauCeti.IsSubmanifoldStratification.isMostlyLegendrian) holds too.
- **The Leray comparison**: when the outer two Lagrangians are transverse, the inertia index τ(L₁, L₂, L₃) is the signature of the Leray form on the reduced middle subspace. The middle subspace need only be isotropic ([`inertiaIndex_eq_signature_lerayForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/Inertia/Leray.html#TauCeti.SymplecticForm.inertiaIndex_eq_signature_lerayForm)).
- **Parity of the inertia index**: in dimension 2n, τ(L₁, L₂, L₃) ≡ n + dim(L₁ ∩ L₂) + dim(L₂ ∩ L₃) + dim(L₃ ∩ L₁) mod 2 ([`inertiaIndex_modEq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/Inertia/Index.html#TauCeti.SymplecticForm.inertiaIndex_modEq)).

### Notable definitions and infrastructure

- **The skeleton of a vector field**: the points whose forward trajectory stays in a compact set ([`liouvilleSkeleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Skeleton.html#TauCeti.liouvilleSkeleton)). It needs no choice of domain, so independence from the domain is built in.
- **Weinstein manifolds**: the README's `IsWeinstein`, a Liouville completion with a proper, bounded-below Morse function with finitely many critical points, for which the Liouville field is gradient-like in HS26's sense ([`IsWeinstein`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Basic.html#TauCeti.IsWeinstein)). A symplectic vector space with ‖x‖² is the [first example](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/Linear.html#TauCeti.SymplecticForm.isWeinstein_norm_sq).
- **Sets that are mostly a submanifold**: a single notion, parametrised by a condition on tangent spaces, with its [largest decomposition](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/MostlySubmanifold/Basic.html#TauCeti.isMostlySubmanifold_iff_isLowerDimensional) through the submanifold locus. Mostly Lagrangian and mostly Legendrian subsets, the shape of stops, are instances.

### Roadmap coverage

**Layer 1** is partial. §1.5 is done, with the README's checks. §1.1 is done except for products of Liouville manifolds, with the cotangent-bundle checks. §1.3 has [functions homogeneous at infinity](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Homogeneous.html#TauCeti.IsHomogeneousAtInfinity), the bracket identity L_Z X_I = (α − 1)X_I and the scaling along the flow. §1.4 has positive, nonnegative, negative and nonpositive Legendrian isotopies, and the Reeb flow as a positive one. The ideal contact boundary (§1.2) is untouched, and with it the correspondence between linear functions and contact vector fields on ∂∞X and positivity at infinity for cylindrical Lagrangians. **Layer 2** is partial. In §2.1, zeros are critical points, the function strictly increases along trajectories, and the skeleton is a union of stable sets. The stable sets are not yet shown to be isotropic immersed discs, and the subcritical part is not yet shown to be closed. Handles (§2.2) and open books (§2.3) are untouched. **Layer 9** is partial: §9.4 is done, and §§9.1–9.3 and 9.5 are untouched. **Layers 3–8 and 10** are untouched.

## The frontier

- **Isotropic stable manifolds** (§2.1): show that for a continuous metric the stable set of each zero of index k is an injectively immersed isotropic ℝ^k, so k ≤ n. Then show that the subcritical part is closed when cocores are properly embedded, so that the skeleton is mostly Lagrangian, which §1.5 now makes statable. The README's route goes through the stable manifold theorem of HeegaardFloer §1.0a.
- **The ideal contact boundary** (§1.2): the orbit space of the Liouville flow off the skeleton, its contact structure, and X minus the skeleton as a symplectization. The remaining parts of §§1.3–1.4 wait on it.
- **Products of Liouville manifolds** (§1.1): the product is Liouville for λ_X + λ_Y, and its skeleton is the product of the skeleta.
- **Weinstein handles** (§2.2): the standard handle field Z_k is Liouville, and core and cocore meet only at the zero, transversely.
- **Sections with supports and microsupport** (§§9.1–9.3): RΓ_Z in the enhanced derived category, then microsupport. EnhancedDerivedSheaves E1.3–E1.4 are the prerequisite, and microstalks (§9.5) are blocked behind them.
