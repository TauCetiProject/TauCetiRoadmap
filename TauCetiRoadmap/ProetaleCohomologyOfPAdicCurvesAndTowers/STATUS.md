<!--tauceti-status:v1 {"roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ordinary graph H⁰/H¹, functoriality and exact sequence, the monodromy operator, Sp_J irreducibility and lattices, Schneider–Stuhler in positive degree","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b38ba3423926fad8c91e7ee5d7f4fc29b47cd2499d7e7eebea28ae6753225142","roadmap":"ProetaleCohomologyOfPAdicCurvesAndTowers","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: ProetaleCohomologyOfPAdicCurvesAndTowers

This file documents the status of the ProetaleCohomologyOfPAdicCurvesAndTowers roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra and combinatorics, has begun. The generalized Steinberg representations are defined and smooth, and the hyperplane-cocycle side of the Schneider–Stuhler presentation is defined and matched with Sp in degree zero. Graphs with legs have compactly supported cohomology and its dual. Nothing has landed for Layers 1–7. Those layers need pro-étale and étale cohomology of adic spaces, and the README notes that neither Mathlib nor Tau Ceti has it.

### Named results

- **Generalized Steinberg representations are smooth**: when G/B is compact, every vector of Sp_J(M) is fixed by an open subgroup ([`isSmooth_generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.isSmooth_generalizedSteinberg)). Compactness of G/B is a hypothesis here and is not established for GL_{d+1}(K) in this material.
- **The degree-zero Schneider–Stuhler presentation**: for the standard Tits system of GL_{d+1}(K), the degree-zero hyperplane cocycles are isomorphic to Sp_J with J the set of all simple reflections, since both are the constants ([`nonempty_equiv_hyperplaneCocycles_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.nonempty_equiv_hyperplaneCocycles_zero)).
- **Hyperplane cocycles vanish above the dimension**: in degree r > d, any r + 1 equations are dependent, so there are no nonzero cocycles ([`hyperplaneCocycles_eq_bot`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles_eq_bot)). This matches the convention Sp_r = 0.
- **Hyperplane cocycles of positive degree are coboundaries**: after fixing a hyperplane H₀, a cocycle f is the coboundary of f(H₀, –) ([`apply_eq_sum_cons_of_mem_hyperplaneCocycles`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.apply_eq_sum_cons_of_mem_hyperplaneCocycles)).
- **H¹_c^* is a linear dual**: over a commutative ring R, the zero-divergence edge cochains with values in M are exactly the R-linear maps H¹_c(Γ, R) → M, acting by pairing with representatives ([`H1cDualEquivLinearMap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.H1cDualEquivLinearMap)).

### Notable definitions and infrastructure

- [`generalizedSteinberg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.html#TauCeti.TitsSystem.generalizedSteinberg) is the quotient of locally constant functions on G/P_J by the pullbacks from the larger flag varieties. It works for any Tits system, is functorial in the coefficients, and is the object against which §§0.4–0.5 and, later, the cohomology of Ω^d are stated. It sits inside the [translation representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/LocallyConstant.html#TauCeti.locallyConstantRep) on locally constant functions.
- [Hyperplanes](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Hyperplane.html#TauCeti.Hyperplane), classes of nonzero row vectors with the geometric GL-action, and the [hyperplane cocycles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/HyperplaneCocycles.html#TauCeti.hyperplaneCocycles) on them make up the target side of §0.5.
- The [dual H¹_c^*](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.H1cDual) of a graph with legs, the kernel of the [dual coboundary](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.dualCoboundary), proved to be minus the transpose of the compactly supported coboundary. It is the source of the monodromy operator N_µ of §0.2.

### Roadmap coverage

Layer 0 is partial. §0.1 has [H⁰_c and H¹_c](https://taucetiproject.org/docs/TauCeti/Combinatorics/OrientedGraphWithLegs/CompactlySupportedCohomology.html#TauCeti.OrientedGraphWithLegs.H1c) and the dual H¹_c^* with its identification as a linear dual. The ordinary H⁰ and H¹, functoriality for (proper) morphisms, the five-term exact sequence, subdivision and the Bruhat–Tits tree are missing. §0.2, the monodromy operator, is untouched, although its source now exists. §0.3 has the definition, smoothness, coefficient functoriality and the case J = Δ. Still missing are freeness and base change, the Steinberg case Sp_∅, the LF topology and duals, and the maps Sp_{J′} → Sp_J. §0.4, on irreducibility, lattices and completions, is untouched. §0.5 has the degree-zero case and the vanishing for r > d, but not the general isomorphism or the measures. Layers 1–7 are untouched.

## The frontier

- **Ordinary cohomology of graphs with legs**: add H⁰ and H¹ with coefficients in all functions, then functoriality (proper morphisms for the compactly supported groups, pushforward for H¹_c^*) and the five-term exact sequence of §0.1.
- **The monodromy operator (§0.2)**: define N_µ: H¹_c^* → H¹ by weighting with the edge lengths and prove it an isomorphism for compact graphs. This needs the ordinary H¹ from the previous item.
- **Schneider–Stuhler in every degree**: prove Sp_r(ℤ) ≅ hyperplane cocycles for 0 ≤ r ≤ d. The degree-zero case, the vanishing above d and the coboundary lemma are in place.
- **Maps between Steinberg representations in J**: build the G-map Sp_{J′}(A) → Sp_J(A) for J ⊂ J′, and identify Sp_∅ with the Steinberg representation. Smoothness for GL_{d+1}(K) also still needs compactness of G/B for the standard Tits system.
- **Irreducibility and multiplicity one (§0.4a)**: this is the first deep theorem of the layer, and it needs the smooth-representation inputs from SmoothRepresentationsOfLocalGroups.
