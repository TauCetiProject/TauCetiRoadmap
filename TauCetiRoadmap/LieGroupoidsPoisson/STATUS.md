<!--tauceti-status:v1 {"roadmap":"LieGroupoidsPoisson","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"gauge groupoid, iterated composable triples, Lie-level source components and source-simple-connectedness, vertexGroup comparison, subbundle API","state":"partial"},{"id":"Layer 1","remaining":"morphisms over other base maps, subalgebroids, pullbacks, local frames, smooth isotropy bundles, G1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"G3.1 beyond smooth isotropy quotients; G3.2-G3.5","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"A-homotopies (G5.1), then G5.2-G5.6","state":"partial"},{"id":"Layer 6","remaining":"base Poisson structure and sigma_Omega (G6.1), Lie-Poisson base of T*G, G6.2, G6.4","state":"partial"},{"id":"Layer 7","remaining":"converse of G7.3, mu Poisson (G7.1), naturality (G7.2), induced action on mu^-1(O) (G7.4)","state":"partial"}],"readme_sha":"1c0decfa71a36836613675b1dd2b88ef919d938e3fb887256bb86db2ccf0a6a3","roadmap":"LieGroupoidsPoisson","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: LieGroupoidsPoisson

This file documents the status of the LieGroupoidsPoisson roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groupoid side of symplectic reduction is in place. Isotropy quotients are manifolds, symplectic actions give a unique reduced form, and for Hamiltonian actions this recovers Marsden–Weinstein–Meyer reduction. Layers 0, 1, 3, 5, 6 and 7 are partial. Differentiation (Layer 2) and Poisson geometry (Layer 4) have not begun.

### Named results

- **Reduction for symplectic groupoid actions**: take a regular value of the momentum map at which the isotropy group acts freely and properly. The level modulo isotropy then carries a unique symplectic form pulling back to the restricted form ([`existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/ReducedForm.html#TauCeti.SmoothTwoForm.IsMultiplicativeAction.existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback)). The key step is that [the level is the symplectic orthogonal of the orbit](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Level.html#TauCeti.SmoothTwoForm.IsMultiplicativeAction.ker_mfderiv_eq_orthogonal_range).
- **Groupoid reduction recovers Marsden–Weinstein–Meyer reduction**: a proper Hamiltonian `G`-action with an equivariant momentum map is a symplectic action of `T*G ⇉ 𝔤*` ([`isSymplecticGroupoidAction`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Hamiltonian.html#TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isSymplecticGroupoidAction)). Its groupoid reduced space and form are those of ordinary reduction ([`existsUnique_isSymplectic_mpullback_quotientMk_isotropy_eq_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Reduction.html#TauCeti.SmoothTwoForm.IsEquivariantMomentMap.existsUnique_isSymplectic_mpullback_quotientMk_isotropy_eq_mpullback)).
- **Isotropy quotients are manifolds**: for a regular value `ξ` with free proper isotropy action, `Z_ξ/Γ_ξ` is a smooth manifold of dimension `dim X − dim M − dim Γ_ξ`, with a submersive projection ([`isManifold_isotropyQuotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Isotropy/Quotient.html#TauCeti.IsLieGroupoidAction.isManifold_isotropyQuotient)).
- **The isotropy group of a Lie groupoid is a Lie group**: it is closed and embedded in its source fibre ([`lieGroup_isotropy`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Isotropy/Basic.html#TauCeti.IsLieGroupoid.lieGroup_isotropy)), and conjugation along an arrow is a Lie group isomorphism.
- **Tangent algebroid cohomology is de Rham cohomology**: the identification is canonical and holds in every degree ([`tangentCohomologyIso`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/LieAlgebroid.html#TauCeti.LieAlgebroid.tangentCohomologyIso)).

### Notable definitions and infrastructure

- **[Lie groupoids](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Basic.html#TauCeti.IsLieGroupoid)**: a smooth structure on a categorical groupoid, with a manifold of composable pairs and composition a submersion. Every result above is stated for these.
- **[Symplectic groupoids](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid.html#TauCeti.SmoothTwoForm.IsSymplecticGroupoid)**: a symplectic, multiplicative form on the arrows. Its basic geometry is proved, including that [the arrows have twice the dimension of the base](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid.html#TauCeti.SmoothTwoForm.IsMultiplicative.finrank_eq_two_mul). The pair groupoid and [`T*G ⇉ 𝔤*`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Cotangent.html#TauCeti.CotangentGroupoid.isSymplecticGroupoid_symplecticForm) are examples.
- **The [source-connected component](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/SourceConnected.html#TauCeti.sourceConnectedComponent)** of a topological groupoid: in each source fibre, take the connected component of the unit. The result is a source-connected wide subgroupoid, preserved by continuous functors. It is the first step towards the source-simply-connected integrations of Layers 5 and 6.

### Roadmap coverage

- **Layer 0 (partial).** §G0.0 now has continuous functors and subgroupoids, but not the iterated composable triples. §G0.1 lacks the full smooth-subbundle API and the embedded local image. §G0.3 lacks the gauge groupoid. §G0.4 has source components only at the topological level: openness, the smooth structure, invariance of the algebroid, source-simple-connectedness and the general `Groupoid.vertexGroup` comparison remain.
- **Layer 1 (partial).** §G1.3, §G1.4 and morphisms over the identity are done. Morphisms over other base maps, subalgebroids, pullbacks, local frames, the smooth isotropy bundle and §G1.6 are missing.
- **Layer 3 (partial).** The smooth isotropy quotients of §G3.1 are done; §G3.2–§G3.5 are untouched.
- **Layer 5 (partial).** It has `A`-paths but no `A`-homotopies.
- **Layer 6 (partial).** §G6.1 has the definition, Lagrangian units, anti-symplectic inversion, orthogonal source and target kernels and the dimension count. It lacks the Lagrangian graph of multiplication, the base Poisson structure and `σ_Ω`. §G6.3 has `T*G` as a symplectic groupoid with [isotropy the coadjoint stabiliser](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Reduction.html#TauCeti.CotangentGroupoid.range_isotropy_label_objOf), but not its Lie–Poisson base. §G6.2 and §G6.4 are untouched.
- **Layer 7 (partial).** §G7.2 is done except for naturality. §G7.3 has the forward direction and the match with ordinary reduction, but not the converse. §G7.1 lacks the statement that `μ` is Poisson. §G7.4 has the orbit functor but not the induced action on `μ⁻¹(O)`.
- **Layers 2 and 4 (untouched).** A search of the tree index found no Poisson bivectors and no algebroid of a Lie groupoid.

## The frontier

- **The converse of §G7.3**: recovering the Hamiltonian action from a symplectic `T*G`-action. This also pins `(T*G)_ξ ≅ G_ξ` as Lie groups rather than as sets of labels.
- **The Lie algebroid of a Lie groupoid (§G2.1)**: the infinitesimal action already uses `ker ds` at units pointwise. The bundle along the units and its right-invariant bracket remain. This is also what §G6.1's `σ_Ω` and the invariance clause of §G0.4 need.
- **Source components of Lie groupoids (§G0.4)**: the topological construction exists. What remains is that the component is open, that it is a Lie subgroupoid, and source-simple-connectedness.
- **Algebroid pullbacks and subalgebroids (§G1.2)**: these need morphisms over arbitrary base maps and the pullback `f^!A`. Subalgebroids also need the smooth-subbundle API of §G0.1.
- **`A`-homotopies (§G5.1)**: the transverse-component equation and its independence of the connection.
