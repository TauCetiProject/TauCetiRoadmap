<!--tauceti-status:v1 {"roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 subdivision and tree; §0.2 equivariance, subdivision, N∘N=0; Sp_J maps in J and Sp_∅; §0.4; Schneider–Stuhler for r \u003e 0","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"80fd4b4b59bfc32b8929ac5be131a0289c3052d924fb858d73dfbe55d0001d09","roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ProetaleCohomologyOfPAdicCurvesAndTowers

This file documents the status of the ProetaleCohomologyOfPAdicCurvesAndTowers roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra and combinatorics, has begun, and it is partial. On the graph side, the four cohomology groups of a graph with legs and the dual H¹_c^* are in place, functorial in the graph and linked by the five-term exact sequence. The monodromy operator is an isomorphism in the compact case. On the representation side, the generalized Steinberg representations are defined and smooth, and the Schneider–Stuhler presentation holds in degree zero. Nothing has landed for Layers 1–7. They need étale and pro-étale cohomology of adic spaces, which the README says neither Mathlib nor Tau Ceti has.

### Named results

- **The monodromy isomorphism for compact graphs** — for a compact graph with positive rational edge lengths and coefficients in a ℚ-module, the monodromy operator N_µ: H¹_c^* → H¹ is bijective ([`monodromy_bijective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Monodromy.html#TauCeti.OrientedGraphWithLegs.monodromy_bijective)). This is CDN-CURVES Remarque 1.5.
- **The five-term exact sequence of a graph with legs** — when there are finitely many vertices, the sequence 0 → H⁰_c → H⁰ → L^{legs} → H¹_c → H¹ → 0 is exact ([`exact_legsToH1c_H1cToH1`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/ExactSequence.html#TauCeti.OrientedGraphWithLegs.exact_legsToH1c_H1cToH1) and its companions). Surjectivity onto H¹ assumes finitely many compact edges, and in the compact case H¹_c and H¹ [coincide](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/ExactSequence.html#TauCeti.OrientedGraphWithLegs.H1cEquivH1).
- **H¹_c^* is a linear dual** — over a commutative ring R, the zero-divergence edge cochains with values in M are exactly the R-linear maps H¹_c(Γ, R) → M ([`H1cDualEquivLinearMap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.H1cDualEquivLinearMap)). Under this identification, pushforward along a proper morphism is the [transpose of pullback](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Functoriality.html#TauCeti.OrientedGraphWithLegs.Hom.H1cDualEquivLinearMap_H1cDualMap).
- **Generalized Steinberg representations are smooth** — when G/B is compact, every vector of Sp_J(M) is fixed by an open subgroup ([`isSmooth_generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.isSmooth_generalizedSteinberg)). Compactness of G/B is a hypothesis, and it is not established here for GL_{d+1}(K).
- **The degree-zero Schneider–Stuhler presentation** — for the standard Tits system of GL_{d+1}(K), the degree-zero hyperplane cocycles are isomorphic to Sp_J for J the set of all simple reflections, both sides being the constants ([`nonempty_equiv_hyperplaneCocycles_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.nonempty_equiv_hyperplaneCocycles_zero)).

### Notable definitions and infrastructure

- [`generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.generalizedSteinberg) is the quotient of locally constant functions on G/P_J by the pullbacks from the larger flag varieties. It works for any Tits system, and §§0.4–0.5 and later the cohomology of Ω^d are stated in terms of it.
- [Morphisms of graphs with legs](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Hom.html#TauCeti.OrientedGraphWithLegs.Hom) and [proper morphisms](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Hom.html#TauCeti.OrientedGraphWithLegs.Hom.IsProper) supply the maps in which the equivariance and subdivision statements of §0.2 are written.
- The [monodromy operator](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Monodromy.html#TauCeti.OrientedGraphWithLegs.monodromy) is defined for any graph with legs and lengths on its compact edges, not only for compact graphs. It is the graph-side input for N on the Hyodo–Kato cohomology of curves.

### Roadmap coverage

Layer 0 is partial.

- **§0.1** has H⁰, H¹, H⁰_c, H¹_c and H¹_c^*, the dual identification, functoriality in the coefficients and the graph, the five-term exact sequence and H¹_c = H¹ in the compact case. It lacks the bipartite subdivision and the Bruhat–Tits tree computation.
- **§0.2** has the operator, the compact-case isomorphism and scaling. It lacks equivariance under length-preserving isomorphisms, compatibility with subdivision and the N ∘ N = 0 criterion.
- **§0.3** has the definition, smoothness, coefficient functoriality and the case J = Δ. It lacks freeness and base change, the Steinberg case Sp_∅, the LF topology and duals, and the maps Sp_{J′} → Sp_J.
- **§0.4**, on irreducibility, lattices and completions, is untouched.
- **§0.5** has the degree-zero case, the [vanishing for r > d](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles_eq_bot), and the lemma that positive-degree cocycles are coboundaries. It lacks the general isomorphism and the measures.

Layers 1–7 are untouched.

## The frontier

- **Equivariance of the monodromy operator (§0.2)**: prove N_{µ′} ∘ f_* = (f⁻¹)^* ∘ N_µ for length-preserving isomorphisms. The N ∘ N = 0 criterion of Remarque 1.6 is also open.
- **Bipartite subdivision (§0.1)**: build Γ^{(2)} and prove that it has the same cohomology. The subdivision compatibility of N_µ in §0.2 depends on it.
- **The Bruhat–Tits tree (§0.1)**: prove H¹ = 0 and H¹_c ≅ LC(ℙ¹(K), L)/L, compatibly with PGL₂(K). Tau Ceti already shows that the [lattice classes of a plane form a tree](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/Tree.html#TauCeti.LatticeClass.graph_isTree), but no graph with legs is built from it and no cohomology is computed.
- **Schneider–Stuhler in every degree (§0.5)**: prove Sp_r(ℤ) ≅ hyperplane cocycles for 0 ≤ r ≤ d.
- **Maps between Steinberg representations in J (§0.3)**: the lemma that pullbacks from G/P_{J′} are relations for J ⊂ J′ exists, but the G-map Sp_{J′}(A) → Sp_J(A) itself does not, and neither does the identification of Sp_∅ with the Steinberg representation. Irreducibility (§0.4a) comes after these and needs SmoothRepresentationsOfLocalGroups.
