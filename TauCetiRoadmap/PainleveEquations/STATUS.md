<!--tauceti-status:v1 {"roadmap":"PainleveEquations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"pullback connections and curvature (0.1), maximal horizontal lifts on manifolds (0.2), and targets 0.3-0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Okamoto-Painleve pairs and the identities for delta in 5.1, then targets 5.2-5.6; only isomorphism invariance of the boundary lattices has landed","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5bd3d4f5ed1840c338ab48036b24a04525c7e02ac798f90718e07e493bf09aa3","roadmap":"PainleveEquations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PainleveEquations

This file documents the status of the PainleveEquations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only at the two ends of the foundations. Layer 0 has the coordinate ODE theory behind horizontal lifting and morphisms of Ehresmann connections. Layer 5 has isomorphism invariance of the intersection lattices of surfaces. No target is complete. The moduli of meromorphic connections, the isomonodromic connection, the Painlevé property and the classical equations (Layers 1–4, 6 and 7) have not begun.

### Named results

- **Compact containment forces extension** — a solution of a nonautonomous ODE z′ = V(t, z), with V continuous and Lipschitz in the state locally uniformly in time, extends through a finite endpoint if its graph frequently meets a compact set there ([`TauCeti.ode_exists_gt_of_frequently_mem`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Extension.html#TauCeti.ode_exists_gt_of_frequently_mem)). Left-endpoint and cluster-point versions are also proved.
- **The escape lemma** — under the same hypotheses, a solution that cannot be continued past an endpoint eventually leaves each compact set ([`TauCeti.ode_eventually_prodMk_notMem_nhdsLT`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Extension.html#TauCeti.ode_eventually_prodMk_notMem_nhdsLT)).
- **Uniform time of existence for nonautonomous ODEs** — near (t₀, x₀), solutions through all nearby initial times and states exist on a common interval and stay in a prescribed neighbourhood ([`TauCeti.exists_forall_mem_Ioo_forall_mem_closedBall_exists_eq_forall_mem_Ioo_hasDerivAt_and_mem`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/UniformTime.html#TauCeti.exists_forall_mem_Ioo_forall_mem_closedBall_exists_eq_forall_mem_Ioo_hasDerivAt_and_mem)). This is the uniform local input that the compact-extension argument needs.
- **Morphisms intertwine horizontal lifts** — a covering pair of differentiable maps preserves horizontal spaces exactly when dΦ ∘ h = k ∘ dφ, which is the arrow condition of target 0.1 ([`TauCeti.isEhresmannConnectionHom_iff_mfderiv_horizontalLift`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Hom.html#TauCeti.isEhresmannConnectionHom_iff_mfderiv_horizontalLift)).
- **Isomorphism invariance of the boundary orthogonal complement** — the isometry of intersection forms induced by a surface isomorphism carries R_∂^⊥ for a divisor onto R_∂^⊥ for its pullback ([`TauCeti.AlgebraicGeometry.Chow.map_orthogonal_boundaryLattice_pullbackIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Isomorphism.html#TauCeti.AlgebraicGeometry.Chow.map_orthogonal_boundaryLattice_pullbackIsometryEquiv)).

### Notable definitions and infrastructure

- **Morphisms of Ehresmann connections** ([`TauCeti.IsEhresmannConnectionHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Hom.html#TauCeti.IsEhresmannConnectionHom)) — these have identities, composites and inverses, the last for pairs of diffeomorphisms. That makes them a category in which naturality statements for transport and curvature can later be phrased.
- **Graph connections** ([`TauCeti.isEhresmannConnection_graphDistribution`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Graph.html#TauCeti.isEhresmannConnection_graphDistribution)) — for a C^n family A, the distribution p ↦ {(v, A(p)v)} on E × F → E is an Ehresmann connection. This is the chart form in which §0.2 turns lifting into an ODE and §0.5 states the Frobenius condition.
- **The pullback isometry on Pic** ([`TauCeti.AlgebraicGeometry.Chow.pullbackIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Isomorphism.html#TauCeti.AlgebraicGeometry.Chow.pullbackIsometryEquiv)) — an isomorphism over k of integral projective schemes of dimension at most two with factorial local rings induces it. It also sends the class of a Weil divisor to the class of its pullback, so boundary lattices transport along pair isomorphisms.

### Roadmap coverage

Layer 0 is partial. Target 0.1 has arrows, composition, identities and inverses. Its pullback connections along arbitrary base maps, vertical curvature and holomorphic branch are not established here. Target 0.2 has the compact-extension criterion for nonautonomous ODEs in coordinates, but not maximal horizontal lifts on manifolds. Targets 0.3–0.8 are untouched. Layer 5 is partial only in the sense that one clause of 5.1, invariance under isomorphisms, has landed. Okamoto–Painlevé pairs, additive and nonfibered type, the identities δ ∈ R_∂ ∩ R_∂^⊥ and δ·δ = 0, and targets 5.2–5.6 are untouched. Layers 1, 2, 3, 4, 6 and 7 are untouched.

## The frontier

- **Maximal horizontal lifts (0.2)** — turn the C¹ splitting into y′ = A(γ(t), y)γ′(t) in submersion charts. Then apply the new extension criterion and glue local solutions into the unique maximal lift, with restriction, reversal and concatenation across piecewise C¹ paths. This is the immediate consumer of the ODE results.
- **Pullback connections and curvature (0.1)** — the fiber-product connection along an arbitrary smooth base map, its functoriality on the new morphisms, and the vertical curvature K_h with flatness. Note that SmoothBundlesConnections B1.5 is expected to supply pullbacks for surjective submersions.
- **Completeness by proper semiconjugacy (0.4)** — once maximal lifts exist, this reduces to trapping partial lifts in F⁻¹(K) and applying the compact-extension lemma. This is the general theorem behind the second proof of the Painlevé property.
- **Additive Okamoto–Painlevé pairs (5.1)** — define the pairs and δ = [Y], and prove δ ∈ R_∂ ∩ R_∂^⊥ and δ·δ = 0. The relative versions need the relative Picard spaces of ComplexComparisonPartII.
- **Moduli of decorated meromorphic connections (Layer 1)** — not begun. It depends on the stacks, Quot schemes and deformation theory of SchemeAndStackFoundations. Riemann–Hilbert properness in Layer 4 further needs a relative reductive GIT quotient from AlgebraicModuliForArithmeticGeometry.
