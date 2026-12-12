<!--tauceti-status:v1 {"roadmap":"SmoothBundlesConnections","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"assembling the tube theorem, Haar averaging, homogeneous spaces G/H (B1.4); path lifting and Ehresmann's fibration theorem (B1.5)","state":"partial"},{"id":"Layer 2","remaining":"frame-bundle groupoid equivalence and reductions; C-linear Hom bundle; L2 density and separability; B2.3 and B2.4","state":"partial"},{"id":"Layer 3","remaining":"affine space of connections, existence, local potentials and pullback (B3.1); the Atiyah sequence (B3.2); induced connections (B3.3)","state":"partial"},{"id":"Layer 4","remaining":"descent of curvature to ad(P), exterior covariant derivative and Bianchi (B4.1); the gauge group (B4.2)","state":"partial"},{"id":"Layer 5","remaining":"horizontal lifts of paths and transport identities (B5.0); reconstruction from transport (B5.1); holonomy and flat connections (B5.2)","state":"partial"},{"id":"Layer 6","remaining":"soft sheaves, integer sheaf and Cech comparisons (B6.1); first Chern class, Chern-Weil, flat circle bundles and torus bundles (B6.2-B6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"db894fe210ce22f0c54b46fa47b603839be2d326720b012b6e7279d485756e5e","roadmap":"SmoothBundlesConnections","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: SmoothBundlesConnections

This file documents the status of the SmoothBundlesConnections roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its main theorems: the quotient manifold theorem, the classification of principal bundles by Čech H¹, and principal bundles presented by their total space. The general slice theorem and Ehresmann's fibration theorem are still open. Connections, curvature and transport (Layers 3–5) have their first results, Layers 2 and 6 are partial, and the acceptance examples of Layer 7 have not begun.

### Named results

- **The quotient manifold theorem** — when a finite-dimensional Lie group acts smoothly, freely and properly, the orbit space is a manifold of dimension dim M − dim G, the projection is a submersion, and the orbits form a smooth principal bundle ([`exists_orbitRelQuotient_isSubmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Quotient.html#ProperSMul.exists_orbitRelQuotient_isSubmersion), [`exists_principalBundle_orbitRelFiber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Quotient.html#ProperSMul.exists_principalBundle_orbitRelFiber)).
- **The classification of principal bundles by nonabelian Čech H¹** — two bundles trivialized over one cover are equivariantly isomorphic exactly when their transition cocycles have the same class ([`mk_coordChange_eq_mk_coordChange_iff_exists_equivariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Classification.html#TauCeti.NonabelianCechH1.mk_coordChange_eq_mk_coordChange_iff_exists_equivariant)).
- **Connection forms as invariant Ehresmann connections** — a distribution on a principal bundle comes from a connection form exactly when it is an Ehresmann connection that the right action preserves, and the form is then unique ([`existsUnique_isConnectionForm_horizontalDistribution_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Horizontal/Basic.html#TauCeti.PrincipalBundle.existsUnique_isConnectionForm_horizontalDistribution_eq)).
- **Chern's computation of the curvature integral of a Hermitian line** — over a closed oriented surface, the curvature integrates to −2π times the sum of the local degrees at the zeros of a section that vanishes at finitely many points ([`integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/HermitianLine/Degree.html#CovariantDerivative.IsHermitianLine.integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree)).
- **Acyclicity of smooth functions** — on a Hausdorff second-countable manifold, the sheaf of smooth functions has no sheaf cohomology in positive degrees ([`subsingleton_H_smoothSheafAddCommGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sheaf/Smooth/Cohomology.html#TauCeti.subsingleton_H_smoothSheafAddCommGroup)).

### Notable definitions and infrastructure

- **The adjoint bundle.** [`AdjointBundle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/Adjoint.html#TauCeti.AdjointBundle) is ad(P) with its bracket and invariant pairing, where differences of connections and descended curvature will live.
- **The connection form of an Ehresmann connection.** [`connectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Horizontal/Basic.html#TauCeti.IsEhresmannConnection.connectionForm) lets B1.5's Ehresmann connections and B3.1's connection forms be used interchangeably.
- **The right evolution.** [`rightEvolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Evolution.html#TauCeti.rightEvolution) solves g′ = dR_g a(t) for all times, smoothly in the times, with the cocycle law: the complete evolution B5.0 asks for.

### Roadmap coverage

**Layer 1 is partial.** B1.0–B1.3 are done. In B1.4 the following have landed:

- the free proper quotient theorem, smooth descent of maps to orbit spaces, and the Hopf comparison;
- slices with finite isotropy at locally free points;
- Kolář–Michor–Slovák's Lemma 10.3 ([`principalBundleOfSubmersionLieGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Submersion/LieGroup.html#TauCeti.PrincipalBundle.principalBundleOfSubmersionLieGroup)), with the orbit space diffeomorphic to the base of any orbit submersion: most of the total-space characterization.

The tube theorem has its two halves, local diffeomorphism and injectivity after shrinking, but they have not been assembled into one theorem. Haar averaging and G/H are missing. B1.5 has Ehresmann connections but not path lifting or the fibration theorem.

**Layer 2 is partial.** It has complexification with Hermitian metrics, tensor products, Lᵖ section spaces, the frame bundle, extension of structure group and ad(P). Still missing are the reductions, the ℂ-linear Hom bundle, L² density, and B2.3–B2.4.

**Layers 3, 4 and 5 are partial**, each with its first milestone only:

- B3.1 identifies connection forms with invariant horizontal complements.
- B4.1 shows curvature is horizontal and equivariant.
- B5.0 has the group equation and uniqueness of horizontal maps, but no lifts of paths.

**Layer 6 is partial.** It has good covers, acyclicity of smooth functions, and exactness of the exponential sequence on stalks. B6.2–B6.6 are untouched.

**Layer 7 is untouched.**

## The frontier

- **The slice theorem (B1.4).** Combining the two proved halves should give the diffeomorphism G ×_K B onto an invariant neighbourhood. Haar averaging is still needed for actions that do not already preserve a metric, and G/H still has to be built.
- **Horizontal lifts of paths (B5.0).** The complete evolution and the group equation for maps of the form s·g are in place. Lifts must be solved in local trivializations and patched across compact intervals, with the transport laws.
- **The rest of principal connections (B3.1).** What remains is the affine action of ad(P)-valued one-forms, existence from partitions of unity, the local-potential law A′ = Ad(g⁻¹)A + g⁻¹dg, and pullback and restriction. Curvature's descent to Ω²(M; ad(P)) and the Bianchi identity in B4.1 rely on these.
- **Ehresmann's fibration theorem (B1.5).** It needs horizontal lifts on maximal intervals, transport over coordinate balls, and bundle charts for a proper surjective submersion over a connected base.
- **The rest of B6.1.** What remains is the soft-sheaf theorem, identifying the integer sheaf as the kernel of the exponential sequence, and the Čech comparisons on good covers. These lead to the first Chern class of B6.2.
