<!--tauceti-status:v1 {"roadmap":"LieGroupoidsPoisson","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"gauge groupoid, Lie structure of the source-connected component, source-simple-connectedness, vertexGroup comparison","state":"partial"},{"id":"Layer 1","remaining":"morphisms over other base maps and pullback algebroids (G1.2), isotropy on embedded submanifolds (G1.5), G1.6, G1.7 beyond the identity","state":"partial"},{"id":"Layer 2","remaining":"smooth immersed structure and second countability of orbits (G2.4), G2.1, G2.2, G2.3, algebroid representations (G2.5), G2.6","state":"partial"},{"id":"Layer 3","remaining":"G3.3, G3.4; balanced product, composition and Morita equivalence in G3.5","state":"partial"},{"id":"Layer 4","remaining":"graded Schouten bracket and Lambda^k TM = Alt^k(T*M) (G4.1), symplectic case and Poisson products (G4.2), G4.3 symplectic half, G4.4-G4.7","state":"partial"},{"id":"Layer 5","remaining":"A-homotopies (G5.1), then G5.2-G5.6","state":"partial"},{"id":"Layer 6","remaining":"base Poisson structure and sigma_Omega (G6.1), Lie-Poisson base of T*G, G6.2, G6.4","state":"partial"},{"id":"Layer 7","remaining":"converse of G7.3, mu Poisson (G7.1), induced action on mu^-1(O) (G7.4)","state":"partial"}],"readme_sha":"1c0decfa71a36836613675b1dd2b88ef919d938e3fb887256bb86db2ccf0a6a3","roadmap":"LieGroupoidsPoisson","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: LieGroupoidsPoisson

This file documents the status of the LieGroupoidsPoisson roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Groupoid symplectic reduction is in place and recovers Marsden–Weinstein–Meyer reduction. Poisson geometry has the Poisson condition, Poisson maps and the Hamiltonian homomorphism, and the orbit theorem has its local charts. Every layer has begun and none is finished. The largest gaps are the Lie algebroid of a Lie groupoid, smooth orbits, the symplectic case and integration.

### Named results

- **Groupoid reduction recovers Marsden–Weinstein–Meyer reduction.** At a regular value where the isotropy acts freely and properly, the level modulo isotropy has a unique reduced symplectic form; for a proper Hamiltonian `G`-action, seen as a `T*G ⇉ 𝔤*`-action, this is ordinary reduction ([`existsUnique_isSymplectic_mpullback_quotientMk_isotropy_eq_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Reduction.html#TauCeti.SmoothTwoForm.IsEquivariantMomentMap.existsUnique_isSymplectic_mpullback_quotientMk_isotropy_eq_mpullback)).
- **Poisson bivectors are those satisfying Jacobi.** On a Hausdorff manifold, `[π, π] = 0` holds exactly when `{f, g} = π(df, dg)` satisfies the Jacobi identity ([`isPoisson_iff_jacobi`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Multivector/Schouten.html#TauCeti.MultivectorField.isPoisson_iff_jacobi)).
- **The bracket criterion for Poisson maps.** A smooth map satisfies `φ_* π_x = π'_{φ(x)}` everywhere exactly when `{f ∘ φ, g ∘ φ} = {f, g} ∘ φ` for all smooth `f`, `g` ([`isPoissonMap_iff_poissonBracket_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Multivector/Poisson/Map.html#TauCeti.MultivectorField.isPoissonMap_iff_poissonBracket_comp)).
- **Pair-groupoid actions are trivialisations, as categories.** For a basepoint `m₀`, taking the fibre over `m₀` is an equivalence from smooth actions of the pair groupoid of `M` to manifolds, inverse to `F ↦ M × F` ([`PairGroupoid.equivalence`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/PairAction/Equivalence.html#TauCeti.PairGroupoid.equivalence)).
- **Orbit charts.** At every point, composite flows of anchors of sections give a chart into the orbit. The [orbit topology](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Orbit/Topology.html#TauCeti.LieAlgebroid.orbitTopology) is Hausdorff, and these charts are open embeddings into it ([`exists_isOpenEmbedding_orbitChart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Orbit/Topology.html#TauCeti.LieAlgebroid.exists_isOpenEmbedding_orbitChart)).

### Notable definitions and infrastructure

- **[Symplectic groupoids](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid.html#TauCeti.SmoothTwoForm.IsSymplecticGroupoid).** These are Lie groupoids carrying a symplectic, multiplicative form on the arrows. Their pointwise geometry is done, and they carry the reduction results of Layer 7.
- **[Multivector fields as multiderivations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Multivector/Multiderivation.html#TauCeti.MultivectorField.multiderivationEquiv).** `k`-vector fields are `C^∞(M)`-linearly the alternating multiderivations of smooth functions, so [Poisson bivectors are exactly Poisson brackets](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Multivector/Poisson/Basic.html#TauCeti.MultivectorField.poissonBracketEquiv).
- **[The smooth nerve of a Lie groupoid](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Nerve.html#TauCeti.IsLieGroupoid.isManifold_nerve).** Composable strings of every length form manifolds, with smooth faces and degeneracies and a submersive first face.

### Roadmap coverage

- **Layer 0 (partial).** The smooth nerve and the open source-connected component are in. Missing: its Lie groupoid structure, source-simple-connectedness, the `Groupoid.vertexGroup` comparison (§G0.4) and the gauge groupoid (§G0.3).
- **Layer 1 (partial).** §G1.3 and §G1.4 are done, and so is §G1.5 except the pullback to embedded submanifolds. Subalgebroids from §G1.2 have landed, with their inherited structure and inclusion. Still missing from §G1.2: morphisms over other base maps and the pullback algebroid `f^!A`. §G1.6 is missing, and §G1.7 is done only over the identity.
- **Layer 2 (partial).** §G2.4 has orbits, orbit charts, constant rank along orbits, a Hausdorff orbit topology and the transformation-algebroid case. It lacks the immersed smooth structure and the comparison with groupoid orbits. §G2.5 has groupoid representations only. §G2.1–§G2.3 and §G2.6 are untouched.
- **Layer 3 (partial).** §G3.1 and §G3.2 are done. §G3.5 has principal actions and biprincipal bibundles, but no balanced products, composition or Morita equivalence. §G3.3 and §G3.4 are untouched.
- **Layer 4 (partial).** §G4.1 lacks the graded Schouten bracket and `Λ^k TM ≃ Alt^k(T*M)`. §G4.2 has Poisson maps with both criteria, the opposite structure, products of multivector fields and restriction. It lacks the proof that a product of Poisson structures is Poisson, Poisson diffeomorphisms, coisotropic submanifolds, the symplectic case and the legacy adapter. §G4.3 has its Poisson half only. §G4.4–§G4.7 are untouched.
- **Layers 5–7 (partial).** Layer 5 has `A`-paths but no `A`-homotopies. Layer 6 lacks the base Poisson structure, `σ_Ω`, §G6.2 and §G6.4. Layer 7 lacks the proof that `μ` is Poisson, the converse of §G7.3, and §G7.4.

## The frontier

- **Smooth structure on orbits (§G2.4).** What remains is a smooth atlas on each orbit with `T_xL = ρ(A_x)`, the universal immersion property, and second countability.
- **The symplectic case of Poisson geometry (§G4.2).** The correspondence `π♯ = −(ω♭)⁻¹` with closed nondegenerate forms, plus Poisson products, Poisson diffeomorphisms and coisotropic submanifolds. The symplectic half of §G4.3 waits on it.
- **The base Poisson structure of a symplectic groupoid (§G6.1).** The bivector `t_*Ω⁻¹` can now be stated with Poisson maps, with `t` Poisson and `s` anti-Poisson. The proof that `μ` is Poisson (§G7.1) waits on it.
- **The Lie algebroid of a Lie groupoid (§G2.1).** `ker ds` along the units with its right-invariant bracket; `σ_Ω` in §G6.1 and the groupoid-orbit comparison in §G2.4 need it.
- **Morphisms over base maps and pullback algebroids (§G1.2).** Algebroid morphisms over an arbitrary `f : N → M` and `f^!A` for `f` transverse to the anchor remain.
