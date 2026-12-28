<!--tauceti-status:v1 {"roadmap":"EulerianPosetsAndCdIndex","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Dehn–Sommerville equations (2.2), complementation of subposets (2.3), and the toric h-vector symmetry (2.4)","state":"partial"},{"id":"Layer 3","remaining":"3.4: span of Eulerian flag h-vectors has dimension F_n (needs ab-index of joins, polygon cd-index, Vandermonde); 3.5 then follows","state":"partial"}],"readme_sha":"7762ce269bc4f5d821bfa50555e7d9533fc4255d4f05580ae6978631eea3c0bd","roadmap":"EulerianPosetsAndCdIndex","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: EulerianPosetsAndCdIndex

This file documents the status of the EulerianPosetsAndCdIndex roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The cd-index summit of Layer 3 is reached: existence, uniqueness and the complementation symmetry of the flag h-vector are proved. Layer 2 has Eulerian posets, zeta polynomial reciprocity, subposet Möbius functions and simplicial posets, but not yet Dehn–Sommerville, complementation of subposets or the toric h-vector. The Bayer–Billera dimension count is partly built.

### Named results

- **Existence of the cd-index (Bayer–Klapper)** — for a finite bounded graded Eulerian poset, the ab-index `Ψ_P = ∑ β(S) u_S` is a polynomial in `c = a + b` and `d = ab + ba`. The proof follows Stanley's chain-sum and Möbius-inversion route ([`TauCeti.exists_lift_eq_abIndex`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Existence.html#TauCeti.exists_lift_eq_abIndex); a subalgebra form over any commutative ring in which `2` is a unit is [`TauCeti.abIndex_mem_adjoin`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Existence.html#TauCeti.abIndex_mem_adjoin)).
- **Uniqueness of the cd-index** — the substitution `c ↦ a + b`, `d ↦ ab + ba` is injective, so the cd-polynomial is determined by `P` ([`TauCeti.cdSubst_injective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Substitution.html#TauCeti.cdSubst_injective)).
- **Symmetry of the flag h-vector** — for an Eulerian poset of rank `n`, `β([n − 1] \ S) = β(S)`, together with the linear relations it implies among flag f-vector entries ([`TauCeti.IsEulerian.flagH_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/FlagSymmetry.html#TauCeti.IsEulerian.flagH_compl), [`TauCeti.IsEulerian.sum_Icc_neg_one_pow_mul_flagF`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/FlagSymmetry.html#TauCeti.IsEulerian.sum_Icc_neg_one_pow_mul_flagF)).
- **Zeta polynomial reciprocity** — a bounded Eulerian poset of rank `n` has `Z(P, −x) = (−1)^n Z(P, x)`. Reciprocity on every interval characterises Eulerian posets ([`TauCeti.IsEulerian.zetaPoly_bot_top_comp_neg_X`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/EulerianPoset.html#TauCeti.IsEulerian.zetaPoly_bot_top_comp_neg_X), [`TauCeti.isEulerian_iff_forall_zetaPoly_comp_neg_X`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/EulerianPoset.html#TauCeti.isEulerian_iff_forall_zetaPoly_comp_neg_X)).
- **Möbius functions of induced subposets** — Stanley's Lemma 3.16.4 as a sum over chains outside the subposet, and its one-element case, Lemma 3.16.3 ([`TauCeti.mu_subtype_eq_sum_strictChains`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Subposet.html#TauCeti.mu_subtype_eq_sum_strictChains), [`TauCeti.mu_subtype_ne`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Subposet.html#TauCeti.mu_subtype_ne)).

### Notable definitions and infrastructure

- **Eulerian posets** [`TauCeti.IsEulerian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/EulerianPoset.html#TauCeti.IsEulerian). This is the hypothesis of every theorem in Layers 2 and 3. Its sign-twist reformulation, `μ` as the twist of `ζ`, is what makes the multichain products in reciprocity collapse to a single sign.
- **The ab-index and its chain expansion** [`TauCeti.abIndex`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/AbIndex.html#TauCeti.abIndex). It is written as a sum over chains of products of powers of `a − b` and `b`, and the existence proof inducts over that expansion.
- **Joins of posets** [`TauCeti.PosetJoin`](https://taucetiproject.org/docs/TauCeti/Order/PosetJoin/Basic.html#TauCeti.PosetJoin). Flag f- and h-vectors are multiplicative under joins, and a join of Eulerian posets is Eulerian. These are the building blocks for the lower bound in the Bayer–Billera dimension count. The polygon face posets, proved Eulerian with their flag vectors computed, are the other building block.

### Roadmap coverage

Layer 1 is done, including the vanishing of `α(S)` above the rank ([`TauCeti.flagF_eq_zero_of_grade_top_lt`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagF_eq_zero_of_grade_top_lt)). Layer 2 is partial. 2.1, 2.5 and 2.6 are done. Searching the tree found no Dehn–Sommerville identity (2.2), no complementation theorem `μ_Q(0̂, 1̂) = (−1)^(n−1) μ_(Q')(0̂, 1̂)` (2.3), and no toric h-polynomial (2.4). Layer 3 is partial. 3.1–3.3 are done. In 3.4, the upper-bound side is in place: the cd-words of weight `w` number `F_(w+1)`, and the homogeneous image of the substitution has that rank. The joins and polygons for the lower bound are also present. The statement that the span has dimension `F_n` is not. For 3.5, only the reduction is proved: the linear span has one more dimension than the affine span ([`TauCeti.finrank_span_eulerianFlagHVectors_eq_finrank_direction_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/FlagHSpan.html#TauCeti.finrank_span_eulerianFlagHVectors_eq_finrank_direction_add_one)). The value `F_n − 1` waits on 3.4.

## The frontier

- **Dehn–Sommerville equations (2.2)** — prove `∑ W_i (x − 1)^i = ∑ (−1)^(n−1−i) W_i x^i` when every proper lower interval is boolean. Reciprocity and the multichain count `m^d` on intervals isomorphic to a boolean algebra ([`OrderIso.numMultichains_eq_pow_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Finset.html#OrderIso.numMultichains_eq_pow_card)) are both in the tree. What remains is the difference formula `Z(P, m + 1) − Z(P, m) = ∑ W_i m^i` and the substitution `x ↦ −x`.
- **Complementation of subposets (2.3)** — specialise Lemma 3.16.4 to Eulerian `P` and apply Hall's theorem in `Q' = (P \ Q) ∪ {0̂, 1̂}`. Both ingredients are present.
- **The Bayer–Billera dimension (3.4)** — still needed: the ab-index of a join is the product of the ab-indices, the cd-index of the polygon is `c² + (m − 2)d`, and the Vandermonde argument that the joins span every cd-word. Then combine these with the rank `F_n` already proved for the image of the substitution.
- **The affine span (3.5)** — immediate from 3.4 and the reduction lemma already in the tree.
- **Symmetry of the toric h-vector (2.4)** — not begun. The toric `f` and `g` polynomials need defining by recursion on lower intervals, and Möbius inversion over `ℚ(x)` then gives the symmetry.
