<!--tauceti-status:v1 {"roadmap":"TemperleyLiebOperatorAlgebras","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 Hermitian cell forms; 1.3 negligible-ideal comparison; 1.4 matrix units; 1.5 Powers state; rest of 1.6; blocks and closures at √2, √3; cubic surjectivity","state":"partial"},{"id":"Layer 2","remaining":"2.2 Bratteli diagram, IsAF and K0 of the tower; matching the quotient sign isomorphisms with the C*-tower","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"e10c72dcf854a1bc5eae369c469c05ff4353c3d436bacc9febe1784efa803f31","roadmap":"TemperleyLiebOperatorAlgebras","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: TemperleyLiebOperatorAlgebras

This file documents the status of the TemperleyLiebOperatorAlgebras roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Positivity at negative loop parameters is proved, so section 2.1 is done. Section 1.1 is now also done: the diagram adjoint is identified with the analytic one, and the Hermitian trace form with the conjugated diagram pairing. Layer 1 has two well-advanced finite models. At `√2` only the matrix blocks and the closure formula are missing; at `√3` the model is not yet shown to be onto. The rest of Layer 1 is thin. The Bratteli diagram (2.2), the unitary category (Layer 3) and the affine theory (Layer 4) have not begun.

### Named results

- **Positivity at negative loop parameters**: for real `δ < 0`, the signed closure forms `(−1)^n T_n(x† x)` are nonnegative on every number of strands exactly when `−δ` is an admissible Jones parameter ([`markovTrace_neg_one_pow_nonneg_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign/Positivity.html#TauCeti.TemperleyLieb.markovTrace_neg_one_pow_nonneg_iff)). This is the roadmap's first main theorem.
- **The even Clifford model at `δ = √2`**: a surjective, adjoint-preserving map from `TL_m(√2)` onto the even complex Clifford algebra, with kernel the trace radical ([`exists_evenCliffordModel`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Quotient.html#TauCeti.TemperleyLieb.exists_evenCliffordModel)). So the Jones quotient at `√2` is the even Clifford algebra.
- **The diagram adjoint is the analytic adjoint**: reflection composed with coefficient conjugation on the diagram algebra equals `†` carried across `presentedTLEquiv` ([`adjoint_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Adjoint.html#TauCeti.TLAlg.adjoint_eq)). With it, `H_n(x, y) = tr̂(star(κ x) · y)` holds for every Markov trace ([`traceSesqForm_eq_trace_adjoint_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Adjoint.html#TauCeti.TemperleyLieb.IsMarkovTrace.traceSesqForm_eq_trace_adjoint_mul)).
- **Finite braid images at `√2` and `√3`**: in the Clifford model the braid image on `m ≥ 2` strands [has order `2^m m!`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Braid/Image.html#TauCeti.TemperleyLieb.natCard_range_cliffordBraidRep). In the cubic torus the Gaussian braid image [is finite](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Braid.html#TauCeti.TemperleyLieb.finite_gaussianBraid_closure), but its order is not computed.
- **The Potts–Fortuin–Kasteleyn identity**: the `q`-colour Potts partition function of a finite graph [equals the Fortuin–Kasteleyn sum](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Potts.html#Graph.pottsPartition_eq_fkPartition), including at `q = 0`.

### Notable definitions and infrastructure

- **The sign isomorphism** ([`signEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign.html#TauCeti.TemperleyLieb.signEquiv)): the isomorphism `TL_n(δ) ≅ TL_n(−δ)` that negates the generators. It moves every positivity or quotient statement from `δ` to `−δ`.
- **Coefficient conjugation on both sides** ([`conjEquivOfStarEq`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Conj.html#TauCeti.TemperleyLieb.conjEquivOfStarEq) on the presented algebra, [`TLAlg.conjEquivOfStarEq`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Adjoint.html#TauCeti.TLAlg.conjEquivOfStarEq) on diagrams): the map `κ`, which conjugates traces and descends to the Jones quotients. Its diagram form is what 1.2's Hermitian cell form will use.
- **The cubic quantum torus** ([`CubicTorus`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Basic.html#TauCeti.TemperleyLieb.CubicTorus)): a `3^N`-dimensional twisted group algebra with a faithful trace. Its inversion-fixed part [has dimension `(3^N + 1)/2`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Basic.html#TauCeti.TemperleyLieb.finrank_cubicFixed) and receives the `√3` Jones quotient.

### Roadmap coverage

- **Layer 1 is partial.** 1.1 is done, including the naturality of `H_n` under adding a strand. 1.7 lacks the Pauli blocks and the closure formula; 1.8 lacks surjectivity, the clock-and-shift blocks and the braid-image order. 1.3 has only the supplier-level facts: the trace radical is star-stable, compatible with `κ` and the strand maps, and vanishes while the quantum integers are positive. 1.4 has path representations and a [path-algebra dimension formula](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Quotient/PathAlgebra.html#TauCeti.TemperleyLieb.IsMarkovTrace.finrank_quotient_eq_sum_card_sq), but no matrix-unit comparison. 1.5 has the spin functional, but not the Powers state. 1.6 has only the Potts–Fortuin–Kasteleyn identity. 1.2 is untouched.
- **Layer 2 is partial.** 2.1 is done except for matching the quotient sign isomorphisms with the C*-tower; 2.2 is untouched.
- **Layers 3 and 4 are untouched.**

## The frontier

- **Surjectivity of the cubic model (`exists_cubicFixedModel`)**: `dim C_(m−1)` is now known. What remains is the walk count `D_m = (3^(m−1) + 1)/2` on `A_5`, read off from the path-algebra dimension formula, and then a dimension comparison.
- **The Hermitian cell forms of 1.2**: the diagram algebra now has a [cellular basis](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular.html#TauCeti.TLAlg.cellularBasis) with cell modules and the half-diagram Gram matrix, and 1.1 supplies `κ` and the adjoint. Still missing are the Hermitian form, its invariance and the Gram determinant formula. No `gramPoly` was found in the tree.
- **The rest of 1.6**: the recursions, invariance and the Edwards–Sokal coupling need nothing new. The loop expansion needs `BipartiteRibbonGraph`, which now exists. The ice-model comparison needs the medial spin-tensor evaluation.
- **Closure formulas and matrix blocks at `√2` and `√3`**: the closure formulas wait on GeometricTopology Layer 4's normalisation. The blocks need 1.4's path labels, and at `√2` also SpinRepresentations Layers 0–1.
- **1.3, the Bratteli diagram and Layers 3–4**: a general negligible ideal of pivotal categories and the monoidal quotient exist, and `TLCat` is pivotal. No Temperley–Lieb instance of the negligible ideal, and no comparison with the trace radical, was found. 2.2 also waits on CStarClassification CL2, and Layer 3 on CategoricalOperatorAlgebras' dagger tensor interfaces.
