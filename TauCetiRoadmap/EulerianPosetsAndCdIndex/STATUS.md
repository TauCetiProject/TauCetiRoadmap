<!--tauceti-status:v1 {"roadmap":"EulerianPosetsAndCdIndex","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"7762ce269bc4f5d821bfa50555e7d9533fc4255d4f05580ae6978631eea3c0bd","roadmap":"EulerianPosetsAndCdIndex","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: EulerianPosetsAndCdIndex

This file documents the status of the EulerianPosetsAndCdIndex roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. Every headline theorem in the README is now in the tree: zeta polynomial reciprocity and Dehn–Sommerville, complementation of subposets, symmetry of the toric h-vector, existence and uniqueness of the cd-index, and the Bayer–Billera dimension `F_n`.

### Named results

- **The Bayer–Billera theorem** — for `n ≥ 1` the flag h-vectors of the Eulerian posets of rank `n` span a space of dimension the Fibonacci number `F_n`, and their affine span has dimension `F_n − 1` ([`TauCeti.finrank_span_eulerianFlagHVectors`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Dimension.html#TauCeti.finrank_span_eulerianFlagHVectors), [`TauCeti.finrank_direction_affineSpan_eulerianFlagHVectors`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Dimension.html#TauCeti.finrank_direction_affineSpan_eulerianFlagHVectors)).
- **Existence and uniqueness of the cd-index (Bayer–Klapper)** — the ab-index of an Eulerian poset is a polynomial in `c = a + b` and `d = ab + ba` over every commutative ring, and that polynomial is unique ([`TauCeti.IsEulerian.exists_cdSubst_eq_abIndex`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Existence.html#TauCeti.IsEulerian.exists_cdSubst_eq_abIndex), [`TauCeti.cdSubst_injective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Substitution.html#TauCeti.cdSubst_injective)). Its consequence, the complementation symmetry `β([n − 1] \ S) = β(S)` of the flag h-vector, is [`TauCeti.IsEulerian.flagH_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/FlagSymmetry.html#TauCeti.IsEulerian.flagH_compl).
- **Symmetry of the toric h-vector (Stanley)** — the toric h-polynomial of an Eulerian interval `[0̂, t]` has degree `ρ(t) − 1` and palindromic coefficients ([`TauCeti.IsEulerian.coeff_toricH_eq_coeff_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ToricH.html#TauCeti.IsEulerian.coeff_toricH_eq_coeff_sub)).
- **The Dehn–Sommerville equations** — if every proper lower interval of an Eulerian poset of rank `n` is boolean, then `∑ W_i (x − 1)^i = ∑ (−1)^(n−1−i) W_i x^i` ([`TauCeti.IsEulerian.dehn_sommerville`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/DehnSommerville.html#TauCeti.IsEulerian.dehn_sommerville)). It follows from zeta polynomial reciprocity `Z(P, −x) = (−1)^n Z(P, x)` ([`TauCeti.IsEulerian.zetaPoly_bot_top_comp_neg_X`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/EulerianPoset.html#TauCeti.IsEulerian.zetaPoly_bot_top_comp_neg_X)).
- **Complementary subposets** — in an Eulerian poset of rank `n ≥ 1`, `μ_Q(0̂, 1̂) = (−1)^(n+1) μ_{Q'}(0̂, 1̂)` for `Q' = (P \ Q) ∪ {0̂, 1̂}` ([`TauCeti.IsEulerian.mu_subposet_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/ComplementarySubposet.html#TauCeti.IsEulerian.mu_subposet_compl)). It rests on Stanley's Lemma 3.16.4 for arbitrary bounded posets.

### Notable definitions and infrastructure

- **The cd-index** [`TauCeti.cdIndex`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Basic.html#TauCeti.cdIndex). It is defined as the preimage of the ab-index under the substitution and characterised by [`TauCeti.IsEulerian.cdIndex_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Basic.html#TauCeti.IsEulerian.cdIndex_eq_iff). With it, the README's worked examples become theorems: `c² + (m − 2)d` for polygons, closed forms in ranks two to four, and integrality of coefficients.
- **Joins of posets** [`TauCeti.PosetJoin`](https://taucetiproject.org/docs/TauCeti/Order/PosetJoin/Basic.html#TauCeti.PosetJoin). A join of Eulerian posets is Eulerian, and the ab-index and cd-index are both multiplicative under joins ([`TauCeti.PosetJoin.cdIndex_eq_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Join.html#TauCeti.PosetJoin.cdIndex_eq_mul)). This is what lets joins of boolean algebras and polygons fill out every cd-word in the Bayer–Billera lower bound.
- **The toric h- and g-polynomials** [`TauCeti.toricH`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ToricH.html#TauCeti.toricH), [`TauCeti.toricG`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ToricH.html#TauCeti.toricG). They are defined by mutual recursion on lower intervals and are invariant under isomorphisms of intervals. The symmetry proof uses a weighted Möbius inversion in Eulerian posets.

### Roadmap coverage

All three layers are done. Layer 1 has the zeta polynomial with its values at `m` and `−m`, and the flag f- and h-vectors. Layer 2 has all of 2.1–2.6: reciprocity, Dehn–Sommerville, complementation of subposets, the toric h-vector, Möbius functions of subposets, and simplicial posets. Layer 3 has all of 3.1–3.5: existence and uniqueness of the cd-index, flag h-symmetry, and the linear and affine Bayer–Billera dimensions. Beyond the roadmap, the Euler relation for the rank numbers of an Eulerian poset is also present ([`TauCeti.IsEulerian.sum_range_neg_one_pow_mul_flagF_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/FlagSymmetry.html#TauCeti.IsEulerian.sum_range_neg_one_pow_mul_flagF_singleton)).

## The frontier

- **No roadmap milestones remain.** Every section of the README has a corresponding theorem in the tree.
- **Remaining README checks** — the octahedron, the 3-cube and the doubled-edge tetrahedron appear in the README as worked examples of the cd-index and the toric h-polynomial. No face-poset carrier exists for them, and the README places face lattices of polytopes out of scope.
- **Out of scope here** — the README excludes nonnegativity of the cd-index for polytopes and Gorenstein* posets (Stanley, Karu), the toric g-vector inequalities, and the quasisymmetric-function treatment of the cd-index. Those are natural successor roadmaps, not open items of this one.
