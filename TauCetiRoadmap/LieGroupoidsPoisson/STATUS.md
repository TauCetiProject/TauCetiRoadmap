<!--tauceti-status:v1 {"roadmap":"LieGroupoidsPoisson","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"gauge groupoid, iterated composable arrows, vertexGroup comparison, source components, subbundle API, embedded local image","state":"partial"},{"id":"Layer 1","remaining":"morphisms over other base maps, subalgebroids, pullbacks, local frames, smooth isotropy bundles, G1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"G3.1 beyond smooth isotropy quotients; G3.2-G3.5","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"A-homotopies (G5.1), then G5.2-G5.6","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"converse of G7.3, mu Poisson (G7.1), naturality (G7.2), action on mu^-1(O) (G7.4)","state":"partial"}],"readme_sha":"f1bd17769c92cb6b9b10697f2aa4c81681ed796e02253503337aa3260534880e","roadmap":"LieGroupoidsPoisson","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: LieGroupoidsPoisson

This file documents the status of the LieGroupoidsPoisson roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groupoid side of symplectic reduction is in place: isotropy quotients of actions are manifolds, and for symplectic actions they carry a unique reduced form. Layers 0 and 1 are well advanced but unfinished, Layers 3 and 7 are partial, and differentiation, Poisson geometry and integration have barely begun.

### Named results

- **Reduction for symplectic groupoid actions** — at a regular value of the momentum map where the isotropy group acts freely and properly, the level modulo isotropy carries a unique symplectic form pulling back to the restricted form ([`existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/ReducedForm.html#TauCeti.SmoothTwoForm.IsMultiplicativeAction.existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback)). The key input is that [the level is the symplectic orthogonal of the orbit](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Level.html#TauCeti.SmoothTwoForm.IsMultiplicativeAction.ker_mfderiv_eq_orthogonal_range).
- **Isotropy quotients are manifolds** — for a regular value `ξ` with free proper isotropy action, `Z_ξ/Γ_ξ` is a smooth manifold of dimension `dim X − dim M − dim Γ_ξ`, with a submersive projection whose vertical directions are the orbit directions ([`isManifold_isotropyQuotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Isotropy/Quotient.html#TauCeti.IsLieGroupoidAction.isManifold_isotropyQuotient)).
- **Hamiltonian `G`-spaces are symplectic `T*G`-spaces** — an equivariant momentum map turns a Hamiltonian action into a symplectic action of the cotangent groupoid `T*G ⇉ 𝔤*` ([`isSymplecticGroupoidAction`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Hamiltonian.html#TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isSymplecticGroupoidAction)).
- **The isotropy group of a Lie groupoid is a Lie group** — closed and embedded in its source fibre ([`lieGroup_isotropy`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Isotropy.html#TauCeti.IsLieGroupoid.lieGroup_isotropy)), and [conjugation along an arrow is a Lie group isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Isotropy/Basic.html#TauCeti.IsLieGroupoid.isotropyConjDiffeomorph) between isotropy groups.
- **Tangent algebroid cohomology is de Rham cohomology** — canonically, in every degree ([`tangentCohomologyIso`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/LieAlgebroid.html#TauCeti.LieAlgebroid.tangentCohomologyIso)).

### Notable definitions and infrastructure

- **[Lie groupoids](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Basic.html#TauCeti.IsLieGroupoid)** — a smooth structure on a categorical groupoid, with composable pairs a manifold and composition a submersion; everything above is stated for these.
- **[Lie algebroid morphisms](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Hom.html#TauCeti.LieAlgebroid.Hom)** over the identity — anchor- and bracket-preserving bundle maps, [exactly those whose pullback commutes with the Chevalley–Eilenberg differentials](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Hom.html#TauCeti.LieAlgebroid.exists_toBundleMap_eq_iff_forall_extDeriv), so they induce [maps on algebroid cohomology](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Hom.html#TauCeti.LieAlgebroid.Hom.cohomologyMap).
- **The [infinitesimal action](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Action.html#TauCeti.IsLieGroupoidAction.infinitesimalAction)** of a Lie groupoid action — the differential of the orbit map at a unit; [the infinitesimal momentum identity](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Level.html#TauCeti.SmoothTwoForm.IsMultiplicativeAction.eval₂_infinitesimalAction) ties `σ` on orbit directions to `Ω` at units.

### Roadmap coverage

Layer 0 is partial: §G0.0–§G0.2 are done apart from iterated composable-arrow manifolds, a full smooth-subbundle API and the embedded local image; §G0.3 lacks the gauge groupoid; §G0.4 now has conjugation between isotropy groups but not the `Groupoid.vertexGroup` comparison or source-connected components. Layer 1 is partial: §G1.3a, the Lie-algebra complex and §G1.4 are done, and §G1.2 has morphisms over the identity, but not morphisms over other base maps, subalgebroids or pullbacks; local frames, the smooth isotropy bundle and §G1.6 are missing. Layer 3 is partial: the smooth isotropy quotients of §G3.1 are done, the rest of §G3.1 is not established here, and §G3.2–§G3.5 are untouched. Layer 7 is partial: §G7.2 is done except naturality, §G7.1 has the infinitesimal action but not that `μ` is Poisson, §G7.3 has only the forward direction, and §G7.4 identifies `G ⋉ O` with the arrows of `T*G` over the orbit but not the induced action on `μ⁻¹(O)`. Layer 5 is partial, with `A`-paths but no `A`-homotopies. Layers 2 and 4 are untouched. Layer 6 is unassessed: `T*G ⇉ 𝔤*` is present as the coadjoint action groupoid with its canonical form, but which §G6 milestones are proved is not established here.

## The frontier

- **Completing §G7.3** — the converse, that a symplectic `T*G`-action comes from a Hamiltonian action, and `(T*G)_ξ ≅ G_ξ` as Lie groups; then the induced action on `μ⁻¹(O)` for §G7.4.
- **Algebroid pullbacks and subalgebroids (§G1.2)** — morphisms over arbitrary base maps and the pullback `f^!A`; subalgebroids also need the full smooth-subbundle API of §G0.1.
- **The Lie algebroid of a Lie groupoid (§G2.1)** — the infinitesimal action already uses the fibres `ker ds` at units pointwise; the bundle along the units and its right-invariant bracket remain.
- **Finishing §G0.3 and §G0.4** — the gauge groupoid, which needs SmoothBundlesConnections' division map and free proper quotient, and source-connected components.
- **`A`-homotopies (§G5.1)** — the transverse-component equation and its independence of the connection.
