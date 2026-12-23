<!--tauceti-status:v1 {"roadmap":"QuantumTypeAWebs","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rank-N words, zero-label erasure on WebExpr and its compatibilities, and the lift to WebExpr ℕ+","state":"untouched"},{"id":"Layer 1","remaining":"OWeb_N itself; needs SpidersAndWebs §0.1's monoidal structure on the linearized web category","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1's basis, gradings, block restriction, bar involution and transposition; §§3.2–3.9","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"47c19aff2cbd291ac908aaa98a911465107552d43c108616aba68df78a965b48","roadmap":"QuantumTypeAWebs","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: QuantumTypeAWebs

This file documents the status of the QuantumTypeAWebs roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work so far is at the base of Layer 3. Manin's quantized coordinate algebra O_q(n) exists as a bialgebra, built on a theory of quantum matrices. The rest of §3.1 is still open: the basis, the grading and the bar involution. Nothing has begun on the oriented web category OWeb_N, its representation functor, the sl(N) comparison, skew Howe duality or crossings. A search of the tree index finds no rank-N web syntax and no OWeb_N, q-Schur algebra, q-Schur category or codeterminant declarations.

### Named results

- **Manin's theorem** — if every entry of one quantum matrix commutes with every entry of another, their product is again a quantum matrix. This is what makes the matrix coproduct on O_q(n) well defined. ([`Matrix.IsQuantum.mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/QuantumMatrix.html#Matrix.IsQuantum.mul))
- **The FRT form of Brundan's relations** — a matrix satisfies Brundan's relations (3-5) exactly when it satisfies RT₁T₂ = T₂T₁R for the R-matrix of the vector representation of quantum GL. ([`Matrix.isQuantum_iff_quantumRMatrix_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/QuantumMatrix.html#Matrix.isQuantum_iff_quantumRMatrix_mul))

### Notable definitions and infrastructure

- **The quantized coordinate algebra O_q(ι)** — the free algebra on the x_(i,j) modulo (3-5), indexed by any linearly ordered type. Its universal property says that algebra maps out of it are the same as quantum matrices in the target. Later constructions on O_q(n) can be defined by naming a quantum matrix. ([`TauCeti.QuantizedCoordinateAlgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/CoordinateAlgebra/Basic.html#TauCeti.QuantizedCoordinateAlgebra), [`liftEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/CoordinateAlgebra/Basic.html#TauCeti.QuantizedCoordinateAlgebra.liftEquiv))
- **Its bialgebra structure** — the coproduct Δ(x_(i,k)) = Σ_j x_(i,j) ⊗ x_(j,k) and the counit ε(x_(i,j)) = δ_(i,j). These are the structure that polynomial comodules (§3.2) and the q-Schur algebra as a convolution dual (§3.3) will need. ([`instBialgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QSchur/CoordinateAlgebra/Bialgebra.html#TauCeti.QuantizedCoordinateAlgebra.instBialgebra))

### Roadmap coverage

Layer 3 is partial. In §3.1, the algebra, its universal property, the coproduct and the counit are in place. Coassociativity comes with them as part of the bialgebra instance. Still missing from §3.1 are the degree and bidegree gradings, the basis of normally ordered monomials (3-10), block restriction (Lemma 3.9), the bar involution and transposition. §§3.2–3.9 are untouched. Those sections cover polynomial representations and Λ(V) as a comodule algebra, the q-Schur algebras and the standard category, the Hecke action on tensor space, the presentation by merges and splits, Jimbo's comparison, the realization functor, codeterminants and the integral truncation. Layers 0, 1, 2, 4, 5 and 6 are untouched. Layer 0's rank-N words and the zero-label erasure on `TauCeti.WebExpr` do not yet exist. Foams supplies erasure only for closed webs. Every later web layer waits on OWeb_N.

## The frontier

- **Normally ordered basis of O_q(n, r)** — the grading by degree and bidegree, and freeness on the normally ordered monomials. The README's route goes through Brundan's braided tensor product of quantum symmetric algebras. This is the gate to the q-Schur algebra, since its dual basis is the standard basis.
- **Rank-N raw webs (§0.1)** — the subtype of rank-N words, zero-label erasure on web expressions with its compatibility with composition, tensor product and reversal, and the lift to `TauCeti.WebExpr ℕ+`. It needs only Foams' syntax, which is already present, and it unblocks Layer 1.
- **Bar involution and transposition on O_q(n)** — the twisted antilinear involution and the coalgebra antiautomorphism T*. Both can be defined through the universal property that is now in place. Their behaviour on x_A needs the basis.
- **The q-Schur algebra and the standard q-Schur category (§3.3)** — S_q(n, r) as the convolution dual of O_q(n, r). This waits on the basis, and on the subcoalgebra structure of the degree-r part.
- **OWeb_N (§1.1)** — the companion `Suggested.lean` notes that the monoidal structure on the linearization `CategoryTheory.Free 𝕜 C` had no Lean carrier when it was written. The tree index still shows none, although `TauCeti.MonoidalQuotient` is present. Layers 1, 2 and 4–6 are blocked until SpidersAndWebs §0.1 provides that structure.
