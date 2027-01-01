<!--tauceti-status:v1 {"roadmap":"QuantumTypeAWebs","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"agreement of WebExpr zero-label erasure with LabeledClosedWeb.eraseZero on closures Cl(S, T)","state":"partial"},{"id":"Layer 1","remaining":"§1.1 lemmas (presentation on rank-N words, pivotal structure, circles, determinant movement, padding); §1.2 functors and base change; §1.3 ladders","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1's gradings, normally ordered basis, block restriction, bar involution and transposition; §§3.2–3.9","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"47c19aff2cbd291ac908aaa98a911465107552d43c108616aba68df78a965b48","roadmap":"QuantumTypeAWebs","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: QuantumTypeAWebs

This file documents the status of the QuantumTypeAWebs roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is almost done: rank-N raw webs and zero-label erasure exist, but their agreement with the closed-web erasure on closures is still to be proved. The oriented web category OWeb_N is defined with its relations (Layer 1), but its structural lemmas, symmetries and ladders are not yet proved. Layer 3 still stops at the quantized coordinate algebra as a bialgebra. Nothing has begun on the representation functor, the sl(N) comparison, skew Howe duality or crossings.

### Named results

- **Manin's theorem**: if every entry of one quantum matrix commutes with every entry of another, their product is again a quantum matrix. This is what makes the matrix coproduct on O_q(n) well defined. ([`Matrix.IsQuantum.mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/QuantumMatrix.html#Matrix.IsQuantum.mul))
- **The FRT form of Brundan's relations**: a matrix satisfies Brundan's relations (3-5) exactly when it satisfies RT₁T₂ = T₂T₁R for the R-matrix of the vector representation of quantum GL. ([`Matrix.isQuantum_iff_quantumRMatrix_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/QuantumMatrix.html#Matrix.isQuantum_iff_quantumRMatrix_mul))
- **The digon relation in OWeb_N**: splitting a (k+l)-strand and merging it back is [k+l choose l] times the identity. ([`TauCeti.OWeb.web_split_merge`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Webs/Oriented/Category.html#TauCeti.OWeb.web_split_merge))
- **Vanishing in OWeb_N**: a combination of raw webs is zero exactly when its erased diagrams lie in the tensor ideal of relations, and any web with an edge labelled above N is zero. ([`TauCeti.OWeb.comb_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Webs/Oriented/Category.html#TauCeti.OWeb.comb_eq_zero_iff), [`web_eq_zero_of_not_isRank`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Webs/Oriented/Category.html#TauCeti.OWeb.web_eq_zero_of_not_isRank))

### Notable definitions and infrastructure

- **The oriented gl(N) web category OWeb_N(𝕜)**: the full subcategory on rank-N words of the quotient of the linearized positive-label web syntax by the relations of §1.1. The relations include rungs, oriented digons, mixed squares and dual exchange. Every later web layer is built on it. ([`TauCeti.OWeb`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Webs/Oriented/Category.html#TauCeti.OWeb), [`OWeb.IsRelation`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Webs/Oriented/Relations.html#TauCeti.OWeb.IsRelation))
- **Zero-label erasure on web expressions**: it deletes 0-labelled cups and caps and straightens vertices with a 0-labelled leg. It is idempotent and compatible with composition, tensor product, reflection and mirror image, and its output lifts to positive labels. This lets relations with 0-labelled edges be stated for OWeb_N. ([`TauCeti.WebExpr.eraseZero`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/WebExpr/EraseZero.html#TauCeti.WebExpr.eraseZero))
- **The quantized coordinate algebra O_q(ι) and its bialgebra structure**: its universal property identifies algebra maps out of it with quantum matrices, so later constructions on O_q(n) can be given by naming a quantum matrix. ([`TauCeti.QuantizedCoordinateAlgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/CoordinateAlgebra/Basic.html#TauCeti.QuantizedCoordinateAlgebra), [`instBialgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/CoordinateAlgebra/Bialgebra.html#TauCeti.QuantizedCoordinateAlgebra.instBialgebra))

### Roadmap coverage

**Layer 0 is partial.** Rank-N words and webs, erasure with its compatibilities, and the positive-label lift with injectivity are all in place. Foams already supplies weight conservation, as [`TauCeti.WebExpr.weight_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/WebExpr/Basic.html#TauCeti.WebExpr.weight_eq). A search of the tree index finds nothing that compares this erasure with `TauCeti.LabeledClosedWeb.eraseZero` on closures.

**Layer 1 is partial.** In §1.1 the definition, the relation list and the vanishing criteria are in place. None of the lemmas listed after the definition are in the index:
- the presentation on rank-N words and the pivotal structure
- the orientation-reversed relations and the circle values
- the Serre relation, determinant movement, padding and reduction to upward words
- weight vanishing and surjectivity

Of §1.2, only the mirror image and the rotations exist, at the level of syntax. No functors on OWeb_N exist and there is no base change. There are no ladders (§1.3).

**Layer 3 is partial.** It is unchanged: §3.1 has the algebra, its universal property and the bialgebra structure. It lacks the gradings, the normally ordered basis, block restriction, the bar involution and transposition, and §§3.2–3.9 are untouched.

**Layers 2, 4, 5 and 6 are untouched.**

## The frontier

- **The structure of OWeb_N (§1.1)**: the presentation on rank-N words, then the pivotal structure from the full-turn relation. Then the circle values [N choose k], determinant movement, padding and reduction to upward words. The README routes the presentation through SpidersAndWebs §0.3 and TemperleyLieb §8.1. Every functor out of OWeb_N is defined through it.
- **Erasure on closures (§0.1)**: prove that erasure of the closure Cl(S, T) agrees with Foams' `TauCeti.LabeledClosedWeb.eraseZero`. This is the last Layer 0 milestone.
- **Symmetries, base change and ladders (§§1.2–1.3)**: lift the syntactic mirror to a functor on OWeb_N, and add orientation reversal, the bar involution and base change. Then come the divided-power ladder relations, for which the rung webs already exist.
- **Normally ordered basis of O_q(n, r) (§3.1)**: the degree and bidegree gradings, and freeness on normally ordered monomials. This is the gate to the q-Schur algebra S_q(n, r) of §3.3 and to the bar involution on x_A.
- **The representation functor Γ_N (§2.1)**: this waits on the presentation lemma above and on SpidersAndWebs' FundRep_𝕜(GL_N).
