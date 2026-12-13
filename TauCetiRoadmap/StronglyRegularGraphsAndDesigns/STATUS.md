<!--tauceti-status:v1 {"roadmap":"StronglyRegularGraphsAndDesigns","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: the two-restricted-eigenvalue characterization and the three-eigenvalue criterion","state":"partial"},{"id":"Layer 2","remaining":"2.1 the roots of the complement, 2.3 the primitive idempotents and eigenmatrix, 2.4 the Krein conditions","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.3: the Bruck-Ryser theorem for projective planes and no projective plane of order six","state":"partial"}],"readme_sha":"1cb1aa08fabbf6102eccbcac3faeab79413be1bcb8292686868dc697a8ee429c","roadmap":"StronglyRegularGraphsAndDesigns","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: StronglyRegularGraphsAndDesigns

This file documents the status of the StronglyRegularGraphsAndDesigns roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The design strand is finished except for 6.3, the Bruck–Ryser specialization to projective planes. On the graph strand, Layers 3 and 4 are done: the standard families, and the uniqueness of the pentagon and the Petersen graph. Layer 1 lacks the restricted-eigenvalue characterizations. Layer 2 has only the identification of strongly regular graphs with two-class schemes, not the idempotents, eigenmatrix or Krein conditions.

### Named results

- **The Bruck–Ryser–Chowla theorem** — if a symmetric `2`-`(v, k, λ)` design exists, then `k − λ` is a square when `v` is even. When `v` is odd, `x² = (k − λ) y² + (−1)^((v−1)/2) λ z²` has a nonzero integer solution. ([`IsSymmetricDesign.isSquare_of_even`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Design/Determinant.html#TauCeti.Design.IsSymmetricDesign.isSquare_of_even), [`IsSymmetricDesign.exists_brc_solution`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Design/BruckRyserChowla.html#TauCeti.Design.IsSymmetricDesign.exists_brc_solution)).
- **Uniqueness of the pentagon and the Petersen graph** — every strongly regular graph with parameters `(5, 2, 0, 1)` is `C₅`, and every one with `(10, 3, 0, 1)` is the Petersen graph ([`IsSRGWith.nonempty_iso_cycleGraph_five`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Uniqueness.html#SimpleGraph.IsSRGWith.nonempty_iso_cycleGraph_five), [`IsSRGWith.nonempty_iso_petersenGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Uniqueness.html#SimpleGraph.IsSRGWith.nonempty_iso_petersenGraph)).
- **Strongly regular graphs are the schemes with two classes** — for a graph that is neither complete nor edgeless, the diagonal, the edges and the nonedges form a symmetric association scheme exactly when the graph is strongly regular ([`isAssocScheme_srgClass_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/AssociationScheme.html#SimpleGraph.isAssocScheme_srgClass_iff)).
- **The strongly regular equation** — over any ring of characteristic zero, a graph is strongly regular with parameters `(n, k, λ, μ)` exactly when `A² = (λ − μ) A + (k − μ) I + μ J` ([`isSRGWith_iff_adjMatrix_sq_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Basic.html#SimpleGraph.isSRGWith_iff_adjMatrix_sq_eq)).
- **The spectrum of the incidence graph** — the incidence graph of a symmetric `2`-`(v, k, λ)` design has eigenvalues `±k` once each and `±√(k − λ)` each `v − 1` times ([`IsSymmetricDesign.adjSpectrum_incidenceGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Design/IncidenceGraph.html#TauCeti.Design.IsSymmetricDesign.adjSpectrum_incidenceGraph)).

### Notable definitions and infrastructure

- **`2`-designs as incidence relations** ([`Design.IsTwoDesign`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Design/Basic.html#TauCeti.Design.IsTwoDesign), [`Design.incMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Design/Basic.html#TauCeti.Design.incMatrix)) — a design is a relation between points and blocks with a `0`–`1` incidence matrix over any ring. Counting arguments become the Gram identity `N Nᵀ = (r − λ) I + λ J`, which drives Fisher equality, the determinant and the rational congruence.
- **A rational congruence from a Gram identity** ([`equivalent_weightedSumSquares_of_mul_transpose_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Diagonal/GramIdentity.html#TauCeti.equivalent_weightedSumSquares_of_mul_transpose_eq)) — the congruence `⟨1, …, 1, m v⟩ ≅ ⟨m, …, m, v⟩` over `ℚ`, stated for any square matrix with `N Nᵀ = m I + λ J`. With the four-square roundness of `⟨1, 1, 1, 1⟩` ([`sumFourSquares_smul_equivalent_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Round.html#TauCeti.sumFourSquares_smul_equivalent_iff)), it supplies the quadratic-form input to the odd case of Bruck–Ryser–Chowla.
- **A triangle-free isomorphism criterion** ([`Hom.nonempty_iso_of_cliqueFree_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Clique/TriangleFree.html#SimpleGraph.Hom.nonempty_iso_of_cliqueFree_three)) — a homomorphism into a triangle-free graph with as many vertices is an isomorphism when its source has walks of length three between distinct vertices and common neighbours for nonadjacent pairs. The uniqueness theorems rest on it.

### Roadmap coverage

Layers 3, 4 and 5 are done. Layer 3 includes the Hoffman–Singleton graph, and Layer 5 now includes 5.3, the spectrum of the incidence graph. Layer 6 has 6.1 and 6.2, both cases of Bruck–Ryser–Chowla, and lacks 6.3: the Bruck–Ryser theorem and no projective plane of order six. Layer 1 has 1.1 and 1.2 and lacks 1.3, the characterizations by two restricted eigenvalues and by three eigenvalues. Layer 2 has 2.2, the scheme with two classes, and lacks 2.1 (the roots of the complement), 2.3 (the primitive idempotents and the eigenmatrix) and 2.4 (the Krein conditions).

## The frontier

- **The Bruck–Ryser theorem (6.3)** — specialize the odd case to `λ = 1`, `v = q² + q + 1` to show a projective plane of order `q ≡ 1, 2 (mod 4)` has `q` a sum of two squares, then rule out order six. Projective planes are already symmetric designs (5.4); this is the last step of the design strand.
- **The roots of the complement (2.1)** — show the parameters of the complement give roots `−1 − s` and `−1 − r`., using neighbourhood-union counts rather than the parameter relation alone.
- **Primitive idempotents and the eigenmatrix (2.3)** — exhibit `J/n` and the two spectral idempotents as a primitive family for the two-class scheme, and compute the first eigenmatrix.
- **The Krein conditions (2.4)** — these follow from 2.3 and the nonnegativity of Krein parameters, AssociationSchemes 3.1, plus direct treatment of the cases `μ = 0` and `μ = k`.
- **Restricted eigenvalues (1.3)** — prove that a regular graph that is neither complete nor edgeless is strongly regular exactly when it has two restricted eigenvalues, and that a connected regular graph with three eigenvalues is strongly regular. This relies on GraphSpectra 1.2 and 3.2.
