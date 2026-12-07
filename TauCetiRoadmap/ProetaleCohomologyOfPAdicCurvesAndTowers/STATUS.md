<!--tauceti-status:v1 {"roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ordinary graph H⁰/H¹ and duals, the monodromy operator, Sp_J irreducibility and lattices, Schneider–Stuhler in positive degree","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b2a1189dd935b6d8417db99e8f2cf8559e7733590bf67edc06ea000e718bda7e","roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ProetaleCohomologyOfPAdicCurvesAndTowers

This file documents the status of the ProetaleCohomologyOfPAdicCurvesAndTowers roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra and combinatorics, has begun. The generalized Steinberg representations are defined and smooth, the hyperplane-cocycle side of the Schneider–Stuhler presentation is defined and matched with Sp in degree zero, and graphs with legs have compactly supported cohomology. Nothing has landed for Layers 1–7. Those layers need pro-étale and étale cohomology of adic spaces, and the README notes that neither Mathlib nor Tau Ceti has it.

### Named results

- **Generalized Steinberg representations are smooth**: when G/B is compact, every vector of Sp_J(M) is fixed by an open subgroup ([`isSmooth_generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.isSmooth_generalizedSteinberg)). Compactness of G/B is a hypothesis here and is not established for GL_{d+1}(K) in this material.
- **The top Steinberg representation is trivial**: when J is the set of all simple reflections, Sp_J(M) is M with the trivial action ([`generalizedSteinbergUnivEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.generalizedSteinbergUnivEquiv)).
- **The degree-zero Schneider–Stuhler presentation**: for the standard Tits system of GL_{d+1}(K), the degree-zero hyperplane cocycles are isomorphic to Sp_J with J the set of all simple reflections, since both are the constants ([`nonempty_equiv_hyperplaneCocycles_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.nonempty_equiv_hyperplaneCocycles_zero)).
- **Hyperplane cocycles vanish above the dimension**: in degree r > d, any r + 1 equations are dependent, so there are no nonzero cocycles ([`hyperplaneCocycles_eq_bot`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles_eq_bot)). This matches the convention Sp_r = 0.
- **Hyperplane cocycles of positive degree are coboundaries**: after fixing a hyperplane H₀, a cocycle f is the coboundary of f(H₀, –) ([`apply_eq_sum_cons_of_mem_hyperplaneCocycles`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.apply_eq_sum_cons_of_mem_hyperplaneCocycles)).

### Notable definitions and infrastructure

- [`generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.generalizedSteinberg) is the quotient of locally constant functions on G/P_J by the pullbacks from the larger flag varieties. It works for any Tits system and is functorial in the coefficients. It is the object that Layers 0.4–0.5 and, later, the cohomology of Ω^d are stated against.
- The [translation representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/LocallyConstant.html#TauCeti.locallyConstantRep) on locally constant functions, which the README calls `translation`. It comes with pullbacks along projections G/H → G/K and a [compactly supported counterpart](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompactSupport.html#TauCeti.compactlySupportedRep). Both Sp_J and the cocycles are built inside it.
- [Hyperplanes](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Hyperplane.html#TauCeti.Hyperplane) are classes of nonzero row vectors with the geometric GL-action, homeomorphic to projective space. Together with the [hyperplane cocycles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles), they make up the target side of §0.5.

### Roadmap coverage

Layer 0 is partial. In §0.1, only the compactly supported groups [H⁰_c and H¹_c](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.H1c) are in the supplied material. The ordinary H⁰ and H¹, the dual H¹_c^*, functoriality, the exact sequence, subdivision and the Bruhat–Tits tree are not. §0.2, the monodromy operator, is untouched. §0.3 has the definition, smoothness, coefficient functoriality and the case J = Δ. Still missing are freeness and base change, the Steinberg case Sp_∅, the LF topology and duals, and the maps Sp_{J′} → Sp_J; the lemma that sends relations for J′ into those for J is a step toward the last. §0.4, on irreducibility, lattices and completions, is untouched. §0.5 has the degree-zero case and the vanishing for r > d, but not the general isomorphism or the measures. Layers 1–7 are untouched.

## The frontier

- **Schneider–Stuhler in every degree**: prove `nonempty_equiv_hyperplaneCocycles`, Sp_r(ℤ) ≅ hyperplane cocycles for 0 ≤ r ≤ d. The degree-zero case, the vanishing above d and the coboundary lemma are in place.
- **Ordinary cohomology of graphs with legs**: add H⁰, H¹ and the dual H¹_c^*, then functoriality for proper morphisms and the five-term exact sequence of §0.1.
- **Maps between Steinberg representations in J**: build the G-map Sp_{J′}(A) → Sp_J(A) for J ⊂ J′ from the existing relation lemma, and identify Sp_∅ with the Steinberg representation.
- **Compactness of flag varieties for GL_{d+1}(K)**: smoothness of Sp_J needs G/B compact, and the supplied material does not show this proved for the standard Tits system.
- **Irreducibility and multiplicity one (§0.4a)**: this is the first deep theorem of the layer, and it needs the smooth-representation inputs from SmoothRepresentationsOfLocalGroups.
