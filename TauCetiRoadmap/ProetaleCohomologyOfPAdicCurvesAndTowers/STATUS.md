<!--tauceti-status:v1 {"roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 functoriality, exact sequence, subdivision, tree; §0.2 equivariance, subdivision, N∘N=0; Sp_J maps in J and Sp_∅; §0.4; Schneider–Stuhler for r \u003e 0","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3a2525c4d72afef8c52ecef6304035d2fe36c067415109309fe30f2412f0b4bd","roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: ProetaleCohomologyOfPAdicCurvesAndTowers

This file documents the status of the ProetaleCohomologyOfPAdicCurvesAndTowers roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra and combinatorics, has begun, and it is partial. On the graph side, the cohomology of graphs with legs and the monodromy operator are in place, including its isomorphism in the compact case. On the representation side, the generalized Steinberg representations are defined and smooth, and the Schneider–Stuhler presentation holds in degree zero. Nothing has landed for Layers 1–7. Those layers need pro-étale and étale cohomology of adic spaces, and the README notes that neither Mathlib nor Tau Ceti has it.

### Named results

- **The monodromy isomorphism for compact graphs**: for a compact graph with positive rational edge lengths and coefficients in a ℚ-module, the monodromy operator N_µ: H¹_c^* → H¹ is bijective ([`monodromy_bijective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Monodromy.html#TauCeti.OrientedGraphWithLegs.monodromy_bijective), packaged as [`monodromyEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Monodromy.html#TauCeti.OrientedGraphWithLegs.monodromyEquiv)). This is the statement of CDN-CURVES Remarque 1.5.
- **H¹_c^* is a linear dual**: over a commutative ring R, the zero-divergence edge cochains with values in M are exactly the R-linear maps H¹_c(Γ, R) → M, acting by pairing with representatives ([`H1cDualEquivLinearMap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.H1cDualEquivLinearMap)).
- **Generalized Steinberg representations are smooth**: when G/B is compact, every vector of Sp_J(M) is fixed by an open subgroup ([`isSmooth_generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.isSmooth_generalizedSteinberg)). Compactness of G/B is a hypothesis here, and this material does not establish it for GL_{d+1}(K).
- **The degree-zero Schneider–Stuhler presentation**: for the standard Tits system of GL_{d+1}(K), the degree-zero hyperplane cocycles are isomorphic to Sp_J, where J is the set of all simple reflections, because both sides are the constants ([`nonempty_equiv_hyperplaneCocycles_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.nonempty_equiv_hyperplaneCocycles_zero)).
- **Hyperplane cocycles vanish above the dimension**: in degree r > d, any r + 1 equations are dependent, so there are no nonzero cocycles, which matches the convention Sp_r = 0 ([`hyperplaneCocycles_eq_bot`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles_eq_bot)).

### Notable definitions and infrastructure

- [`generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.generalizedSteinberg) is the quotient of locally constant functions on G/P_J by the pullbacks from the larger flag varieties. It works for any Tits system and is functorial in the coefficients. It is the object against which §§0.4–0.5, and later the cohomology of Ω^d, are stated.
- The [hyperplane cocycles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles) on the space of [rational hyperplanes](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Hyperplane.html#TauCeti.Hyperplane) form the target side of the Schneider–Stuhler presentation of §0.5.
- The [monodromy operator](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/Monodromy.html#TauCeti.OrientedGraphWithLegs.monodromy) is defined for any graph with legs and lengths on its compact edges, not only compact ones. It scales linearly with the lengths and commutes with coefficient changes. This is the graph-side input for the monodromy N on Hyodo–Kato cohomology of curves.

### Roadmap coverage

Layer 0 is partial.

- **§0.1** has H⁰_c, H¹_c and the dual H¹_c^*, with H¹_c^* identified as a linear dual. Ordinary H¹ is in place as the target of N_µ, and the coboundaries are functorial in the coefficients. Whether ordinary H⁰ is defined is not established here. Functoriality for morphisms of graphs, the five-term exact sequence, subdivision and the Bruhat–Tits tree are missing.
- **§0.2** has the operator, the compact-case isomorphism and scaling. It lacks equivariance under length-preserving isomorphisms, compatibility with subdivision and the N ∘ N = 0 criterion.
- **§0.3** has the definition, smoothness, coefficient functoriality and the case J = Δ. It lacks freeness and base change, the Steinberg case Sp_∅, the LF topology and duals, and the maps Sp_{J′} → Sp_J.
- **§0.4**, on irreducibility, lattices and completions, is untouched.
- **§0.5** has the degree-zero case and the vanishing for r > d. It lacks the general isomorphism and the measures.

Layers 1–7 are untouched.

## The frontier

- **Functoriality and the exact sequence for graphs (§0.1)**: define morphisms of graphs with legs and proper morphisms, the pullbacks on H⁰, H¹, H⁰_c and H¹_c, and the pushforward on H¹_c^*. Then prove the five-term exact sequence for finitely many vertices and the invariance under the bipartite subdivision.
- **The rest of §0.2**: prove that N_µ is equivariant for length-preserving isomorphisms, compatible with subdividing an edge into pieces whose lengths add up, and satisfies the N ∘ N = 0 criterion of Remarque 1.6. These need the pushforward, pullback and subdivision maps from the previous item.
- **Schneider–Stuhler in every degree**: prove Sp_r(ℤ) ≅ hyperplane cocycles for 0 ≤ r ≤ d. The degree-zero case, the vanishing above d and the coboundary lemma are already in place.
- **Maps between Steinberg representations in J**: build the G-map Sp_{J′}(A) → Sp_J(A) for J ⊂ J′, and identify Sp_∅ with the Steinberg representation. Smoothness for GL_{d+1}(K) also still needs compactness of G/B for the standard Tits system.
- **Irreducibility and multiplicity one (§0.4a)**: this is the first deep theorem of the layer. It needs the smooth-representation inputs from SmoothRepresentationsOfLocalGroups.
