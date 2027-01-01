<!--tauceti-status:v1 {"roadmap":"TemperleyLiebOperatorAlgebras","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 Gram product formula; explicit R_n at 2cos(π/m); 1.4 matrix units; 1.5 Powers state; rest of 1.6; blocks and closure formulas at √2, √3","state":"partial"},{"id":"Layer 2","remaining":"2.2 Bratteli diagram, IsAF and K0 of the tower; matching the quotient sign isomorphisms with the C*-tower","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"e10c72dcf854a1bc5eae369c469c05ff4353c3d436bacc9febe1784efa803f31","roadmap":"TemperleyLiebOperatorAlgebras","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: TemperleyLiebOperatorAlgebras

This file documents the status of the TemperleyLiebOperatorAlgebras roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both finite Jones quotients are identified: the quotient at `√2` is the even Clifford algebra, and the quotient at `√3` is the inversion-fixed cubic quantum torus. Positivity at negative loop parameters (2.1) and the analytic adjoint (1.1) are done. Section 1.2 is done except for the Gram product formula. The rest of Layer 1 is partial: the matrix blocks, the Powers state, most of 1.6 and the closure formulas are missing. The Bratteli diagram (2.2), the unitary category (Layer 3) and the affine theory (Layer 4) have not begun.

### Named results

- **Positivity at negative loop parameters** — for real `δ < 0`, the signed closure forms `(−1)^n T_n(x† x)` are nonnegative on every number of strands exactly when `−δ` is an admissible Jones parameter ([`markovTrace_neg_one_pow_nonneg_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign/Positivity.html#TauCeti.TemperleyLieb.markovTrace_neg_one_pow_nonneg_iff)).
- **The cubic model at `δ = √3`** — Jones's comparison map from `TL_m(√3)` onto the inversion-fixed cubic quantum torus `C_(m−1)` is onto, and its kernel is the trace radical ([`exists_cubicFixedModel`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Quotient.html#TauCeti.TemperleyLieb.exists_cubicFixedModel)). So the Jones quotient [is isomorphic to `C_(m−1)`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Quotient.html#TauCeti.TemperleyLieb.IsMarkovTrace.quotientCubicEquiv) and has dimension `(3^(m−1) + 1)/2`.
- **The even Clifford model at `δ = √2`** — a surjective, adjoint-preserving map from `TL_m(√2)` onto the even complex Clifford algebra, with kernel the trace radical ([`exists_evenCliffordModel`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Quotient.html#TauCeti.TemperleyLieb.exists_evenCliffordModel)).
- **The trace radical is the negligible ideal** — an element of `TL_n` lies in the trace radical of a Markov trace exactly when its diagram is negligible ([`asHom_toTLAlg_mem_negligibleIdeal_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Negligible.html#TauCeti.TemperleyLieb.IsMarkovTrace.asHom_toTLAlg_mem_negligibleIdeal_iff)). Consequently [the Jones quotient is the negligible quotient](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Negligible.html#TauCeti.TemperleyLieb.IsMarkovTrace.quotientNegligibleEquiv).
- **Invariance of the Hermitian cell forms** — at a self-adjoint loop value, `⟨a·u, v⟩ = ⟨u, a†·v⟩` on every cell module of the diagram algebra ([`cellSesqForm_cellularBasis_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular/Hermitian.html#TauCeti.TLAlg.cellSesqForm_cellularBasis_smul)), and the form [is Hermitian](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular/Hermitian.html#TauCeti.TLAlg.isSymm_cellSesqForm_cellularBasis).

### Notable definitions and infrastructure

- **The sign isomorphism** ([`signEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign.html#TauCeti.TemperleyLieb.signEquiv)): the isomorphism `TL_n(δ) ≅ TL_n(−δ)` that negates the generators. It carries every positivity and quotient statement from `δ` to `−δ`.
- **The cubic quantum torus** ([`CubicTorus`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Basic.html#TauCeti.TemperleyLieb.CubicTorus)): a `3^N`-dimensional twisted group algebra with a faithful trace. It receives the `√3` Jones quotient.
- **The universal Gram polynomial** ([`gramPoly`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular/Gram.html#TauCeti.TLAlg.gramPoly)): the integral determinant of each cell at an indeterminate loop value. It evaluates to every specialised Gram determinant without division, so the product formula can be proved once, before specialisation.

### Roadmap coverage

- **Layer 1 is partial.** 1.1 is done. 1.2 is done except for the Ridout–Saint-Aubin product formula and the four- and five-strand anchors: only `det G_(2,0)` and `det G_(3,1)` are computed. In 1.3 the trace radical is identified with the negligible ideal and the Jones quotient with the negligible quotient, but the explicit structure of `R_n` at `δ = 2cos(π/m)` is missing. 1.4 has path representations and a path-algebra dimension formula, but no matrix units. 1.5 has the spin functional, but not the Powers state. 1.6 has the Potts–Fortuin–Kasteleyn identity with free and wired boundaries and nothing more. 1.7 and 1.8 have their headline models and finite braid images; both lack the matrix blocks and the closure formula, and 1.8 also lacks the explicit braid-image orders.
- **Layer 2 is partial.** 2.1 is done except for matching the quotient sign isomorphisms with the C*-tower; 2.2 is untouched.
- **Layers 3 and 4 are untouched.** No unitary wrapper category `UTL_δ` and no affine diagrams were found.

## The frontier

- **The Gram determinant formula of 1.2**: prove `det G_(n,t) = Π_j ([t+1+j]/[j])^(d_(n,p−j))` as an identity of `gramPoly`, then read off the anchors `det G_(4,2)`, `det G_(4,0)` and `det G_(5,1)`.
- **Matrix blocks at `√3` and `√2`**: realise `C_(2k) ≅ M_(d_+) ⊕ M_(d_−)` and its odd analogue with clock and shift matrices, and the Pauli blocks at `√2`. Both need 1.4's path labels for the comparison with the `A_5` and `A_3` path blocks, and the `√2` blocks also need SpinRepresentations Layers 0–1.
- **The rest of 1.6**: the deletion–contraction, loop and bridge recursions and the Edwards–Sokal coupling need nothing new. The loop expansion can use the existing `BipartiteRibbonGraph`. The ice-model comparison and the wired medial tensors need the medial spin-tensor evaluation.
- **The unitary category (3.1) and the structure of `R_n`**: with the negligible-ideal comparison in place, the next step is to build `UTL_δ` as the negligible quotient with the descended diagram adjoint, and to prove `End(n) ≅ Q_n` as *-algebras. The explicit description of `R_n` at `δ = 2cos(π/m)` as the ideal generated by `f_(m−1)` is also open.
- **The Bratteli diagram (2.2) and Layer 4**: 2.2 waits on CStarClassification CL2.
