<!--tauceti-status:v1 {"roadmap":"LieGroupoidsPoisson","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"gauge groupoid, iterated composable triples, Lie structure of the source-connected component, source-simple-connectedness, vertexGroup comparison, subbundle API","state":"partial"},{"id":"Layer 1","remaining":"morphisms over other base maps, subalgebroids, pullbacks, isotropy bundles on embedded submanifolds (G1.5), G1.6, G1.7 beyond the identity","state":"partial"},{"id":"Layer 2","remaining":"orbit charts and immersed orbits (G2.4), algebroid of a Lie groupoid (G2.1), G2.2, G2.3, algebroid representations (G2.5), G2.6","state":"partial"},{"id":"Layer 3","remaining":"categorical form of G3.2; G3.3, G3.4; balanced product, composition and Morita equivalence in G3.5","state":"partial"},{"id":"Layer 4","remaining":"graded Schouten bracket and Lambda^k TM = Alt^k(T*M) (G4.1), Poisson vector fields and symplectic case (G4.3), G4.2, G4.4-G4.7","state":"partial"},{"id":"Layer 5","remaining":"A-homotopies (G5.1), then G5.2-G5.6","state":"partial"},{"id":"Layer 6","remaining":"base Poisson structure and sigma_Omega (G6.1), Lie-Poisson base of T*G, G6.2, G6.4","state":"partial"},{"id":"Layer 7","remaining":"converse of G7.3, mu Poisson (G7.1), induced action on mu^-1(O) (G7.4)","state":"partial"}],"readme_sha":"1c0decfa71a36836613675b1dd2b88ef919d938e3fb887256bb86db2ccf0a6a3","roadmap":"LieGroupoidsPoisson","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: LieGroupoidsPoisson

This file documents the status of the LieGroupoidsPoisson roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groupoid side of symplectic reduction is in place and is now natural; it recovers Marsden–Weinstein–Meyer reduction. Poisson geometry now has its core: the Poisson condition and the Hamiltonian homomorphism. Every layer has begun and none is finished. The largest gaps are the Lie algebroid of a Lie groupoid, orbit charts and integration.

### Named results

- **Groupoid reduction recovers Marsden–Weinstein–Meyer reduction.** Take a regular value of the moment map at which the isotropy group acts freely and properly. The level modulo isotropy is a manifold and carries a unique symplectic reduced form. For a proper Hamiltonian `G`-action, seen as an action of `T*G ⇉ 𝔤*`, this is ordinary reduction ([`existsUnique_isSymplectic_mpullback_quotientMk_isotropy_eq_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/Reduction.html#TauCeti.SmoothTwoForm.IsEquivariantMomentMap.existsUnique_isSymplectic_mpullback_quotientMk_isotropy_eq_mpullback)).
- **Poisson bivectors are those satisfying Jacobi.** On a Hausdorff manifold, `[π, π] = 0` holds exactly when `{f, g} = π(df, dg)` satisfies the Jacobi identity ([`isPoisson_iff_jacobi`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Multivector/Schouten.html#TauCeti.MultivectorField.isPoisson_iff_jacobi)).
- **The Hamiltonian homomorphism.** On a Poisson manifold, `f ↦ π♯df` is a Lie algebra map from functions to vector fields, and its kernel is the Casimir functions ([`ker_hamiltonianLieHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Multivector/Hamiltonian.html#TauCeti.MultivectorField.IsPoisson.ker_hamiltonianLieHom)).
- **Pair-groupoid actions are trivialisations.** A smooth action of the pair groupoid of `M` on `X → M` gives a diffeomorphism `x ↦ (p x, (m₀, p x)·x)` onto `M × p⁻¹(m₀)` ([`diffeomorphProdFiber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/PairAction.html#TauCeti.PairGroupoid.diffeomorphProdFiber)).
- **Tangent algebroid cohomology is de Rham cohomology.** The identification is canonical and holds in every degree ([`tangentCohomologyIso`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/LieAlgebroid.html#TauCeti.LieAlgebroid.tangentCohomologyIso)).

### Notable definitions and infrastructure

- **[Symplectic groupoids](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid.html#TauCeti.SmoothTwoForm.IsSymplecticGroupoid).** These are Lie groupoids with a symplectic, multiplicative form on the arrows. Their pointwise geometry is done: the units are Lagrangian, inversion is anti-symplectic, the source and target fibres are orthogonal, the dimension doubles, and [the multiplication graph is Lagrangian](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Groupoid/MultiplicationGraph.html#TauCeti.SmoothTwoForm.IsSymplecticGroupoid.isLagrangianEmbedding_graph_comp).
- **[Orbits of a Lie algebroid](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Orbit.html#TauCeti.LieAlgebroid.orbit).** These are the classes of the relation generated by flows of anchors. They partition the base into connected sets, on which the orbit theorem will put manifold structures.
- **[The smooth isotropy Lie algebra bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LieAlgebroid/Isotropy/Bundle.html#TauCeti.LieAlgebroid.isotropyLieAlgebroid).** Where the anchor has constant rank, the kernels of the anchor form a zero-anchor Lie algebroid that maps into the original one.

### Roadmap coverage

- **Layer 0 (partial).** The Lie-level source-connected component is now open. Still missing:
  - its Lie groupoid structure, source-simple-connectedness and the `Groupoid.vertexGroup` comparison (§G0.4);
  - the gauge groupoid (§G0.3);
  - iterated composable triples;
  - the full subbundle API.
- **Layer 1 (partial).** §G1.3 and §G1.4 are done, and so is §G1.5 except the pullback to embedded submanifolds. Still missing: morphisms over other base maps, subalgebroids, pullbacks, §G1.6, and §G1.7 beyond the identity.
- **Layer 2 (partial).** §G2.4 has orbits as a partition into connected sets, with the tangent and zero-anchor checks, but no orbit charts or immersed structure. §G2.5 has groupoid representations only. §G2.1–§G2.3 and §G2.6 are untouched.
- **Layer 3 (partial).** §G3.1 is done, and so is §G3.2 except its statement as an equivalence of categories. §G3.5 has principal actions and biprincipal bibundles, but not balanced products, composition or Morita equivalence. §G3.3 and §G3.4 are untouched.
- **Layer 4 (partial).** §G4.1 has the Poisson condition, its equivalence with Jacobi and the Lie algebra of functions. It lacks the graded Schouten bracket and `Λ^k TM ≃ Alt^k(T*M)`. §G4.3 has its Poisson half; Poisson vector fields and the symplectic case are missing. §G4.2 and §G4.4–§G4.7 are untouched.
- **Layers 5–7 (partial).**
  - Layer 5 has `A`-paths but no `A`-homotopies.
  - Layer 6 lacks the base Poisson structure, `σ_Ω`, §G6.2 and §G6.4.
  - Layer 7 now has the naturality of §G7.2. It lacks that `μ` is Poisson, the converse of §G7.3, and §G7.4.

## The frontier

- **The base Poisson structure of a symplectic groupoid (§G6.1).** The bivector `t_*Ω⁻¹` can now be stated through Poisson bivectors, with `t` Poisson and `s` anti-Poisson. That `μ` is Poisson (§G7.1) waits on it.
- **Poisson maps and the symplectic case (§G4.2).** This needs Poisson maps, products, `−π`, and the correspondence `π♯ = −(ω♭)⁻¹` with closed nondegenerate forms. The symplectic half of §G4.3 waits on it.
- **Orbit charts (§G2.4).** An immersed manifold structure on each orbit with `T_xL = ρ(A_x)`, through the local splitting theorem.
- **The Lie algebroid of a Lie groupoid (§G2.1).** This is `ker ds` along the units with its right-invariant bracket. `σ_Ω` in §G6.1 and the algebroid statement of §G0.4 need it.
- **The graded Schouten bracket (§G4.1).** The bracket on multivector fields of all degrees and `Λ^k TM ≃ Alt^k(T*M)` are prerequisites for the Lichnerowicz complex of §G4.4.
