<!--tauceti-status:v1 {"roadmap":"NonabelianLevelStructures","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reduced ramification divisor and monodromy, Higman strata, branch cycles, functoriality, cofinality of level stacks","state":"untouched"},{"id":"Layer 1","remaining":"gluing data, cusp normalization, precuspidal data, cusp invariant set I(G), standard cusps and their classification","state":"untouched"},{"id":"Layer 2","remaining":"vertical-automorphism identification, marked stabilizers as point stabilizers, representability (§2.3), abelian full levels (§2.4), degree 3 in §2.5","state":"partial"},{"id":"Layer 3","remaining":"Out⁺(F₂) comparison and coarse-degree meaning of §3.1, geometric meaning of m′_c and d′_c (§3.2), the combinatorial congruence (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the simple-group congruence (§4.2), which needs §3.3 and Vdovin's bound","state":"partial"},{"id":"Layer 5","remaining":"integral character scheme, outer action in trace coordinates, field form of §5.3, trace strata, admissible traces, §§5.6–5.7","state":"partial"},{"id":"Layer 6","remaining":"epimorphic trace loci, branch cycles in trace coordinates, parabolic case of the rotation order, SL₂ centrality and representability (§6.6)","state":"partial"},{"id":"Layer 7","remaining":"Markoff components and Higman classes, branch and cusp counts, genus formula, finiteness, monodromy, noncongruence","state":"untouched"}],"readme_sha":"6c3dde7ccfde8ab95e7a0cb74da1177d338396e38a1f773476969526eeea6ed9","roadmap":"NonabelianLevelStructures","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: NonabelianLevelStructures

This file documents the status of the NonabelianLevelStructures roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the finite-group side of Chen's cusp theory is proved, from the order formula through the square-subgroup lemma (§4.1), the odd-dihedral group theory and the matrix-algebra criterion (§5.3). Nothing geometric and neither congruence has begun, and Layers 0, 1 and 7 are untouched.

### Named results

- **Chen's order formula**: for a generating pair (u, h) with u of finite order, the cusp automorphism group A(G, u, h) has order |Z(G)|·|u|/k, where k is the twist period ([`card_cuspAutomorphismGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Cusp/AutomorphismGroup.html#TauCeti.card_cuspAutomorphismGroup)).
- **The square-subgroup lemma**: if ℓ^k divides m′_c and no proper normal subgroup of G has order divisible by ℓ, then G contains C_(ℓ^k) × C_(ℓ^k) ([`exists_mulEquiv_zmod_prod_of_pow_dvd_cuspVerticalExponent`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Cusp/ExponentBound.html#TauCeti.exists_mulEquiv_zmod_prod_of_pow_dvd_cuspVerticalExponent)). This is Chen's Lemma 4.12.2 with j = 0.
- **The matrix-algebra criterion**: over any commutative ring R, two matrices in SL₂(R) generate M₂(R) as an R-algebra exactly when tr[A, B] − 2 is a unit ([`adjoin_pair_eq_top_iff_isUnit_trace_commutatorElement_sub_two_fin_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Trace/FinTwo/Adjoin.html#Matrix.SpecialLinearGroup.adjoin_pair_eq_top_iff_isUnit_trace_commutatorElement_sub_two_fin_two)).
- **The odd-dihedral orbit count**: for odd n ≠ 1, the generating pairs of the dihedral group of order 2n fall into φ(n)/2 coarse Nielsen orbits, each of three classes. Here m′ = n and d′ = 1 ([`ncard_setOf_coarseNielsenOrbit_of_closure_eq_top_dihedralGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Dihedral/NielsenOrbit.html#TauCeti.ncard_setOf_coarseNielsenOrbit_of_closure_eq_top_dihedralGroup)).
- **The exact rotation order**: under the rotation about a coordinate with value a, where a² ≠ 4, a triple whose other two coordinates are not both zero has period exactly the trace order of a ([`minimalPeriod_markoffHurwitzRotation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.minimalPeriod_markoffHurwitzRotation)).

### Notable definitions and infrastructure

- **The twist period** ([`cuspTwistPeriod`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Cusp/AutomorphismGroup.html#TauCeti.cuspTwistPeriod)) reduces representability to the arithmetic of one integer. A(G, u, h) is the centre exactly when the twist period equals |u| ([`cuspAutomorphismGroup_eq_center_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Cusp/AutomorphismGroup.html#TauCeti.cuspAutomorphismGroup_eq_center_iff)).
- **The obstruction pair**: the cusp vertical exponent [m′_c](https://taucetiproject.org/docs/TauCeti/GroupTheory/Cusp/ObstructionPair.html#TauCeti.cuspVerticalExponent) and the centralizer quotient order [d′_c](https://taucetiproject.org/docs/TauCeti/GroupTheory/Cusp/ObstructionPair.html#TauCeti.centralizerQuotientOrder). These class invariants are what §3.3 and Layer 4 consume.
- **The coarse Nielsen orbit** ([`coarseNielsenOrbit`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/Nielsen/PositiveOrbit.html#TauCeti.coarseNielsenOrbit)) is the image of the orbit under the two positive transvections in the quotient by simultaneous conjugation and γ₋ᵢ. Its cardinality is what the combinatorial congruence bounds.

### Roadmap coverage

Layers 0, 1 and 7 are untouched. Searches of the tree found no reduced ramification divisor or branch cycles of level covers, no cusp gluing data or cusp invariant set, and no Markoff components or genus formula.

Layer 2 is partial. Done: the finite-group content of §§2.1–2.2, the group-theoretic criterion of §2.3, the abelian case A = G, and the group theory of §2.5. Open: the identification with vertical automorphisms, marked stabilizers as point stabilizers, representability, the Deligne–Rapoport comparison of §2.4, and the degree-3 statement of §2.5.

Layer 3 is partial. §3.1's orbits and their invariants are done, but not their comparison with Out⁺(F₂)-orbits or with coarse degrees. §3.2 is done without its geometric meaning, and §3.3 has not begun.

Layer 4 is partial: §4.1 is done in the case j = 0, the only case the roadmap states, and §4.2 is open.

Layer 5 is partial. §5.3 is done over rings, but its field form as absolute irreducibility is not stated. Nothing was found for the integral character scheme (§5.1), the outer action (§5.2), trace strata, admissible traces, the diagonal outer group or normalizers of SL_n(𝔽_q) (§§5.4–5.7).

Layer 6 is partial. The exact rotation order (§6.4) holds for a² ≠ 4, and the trace orders at ±2 are computed. Conic point counts exist, but it is unclear whether they cover every level t ≠ 2 (§6.5). §§6.1, 6.2 and 6.6 are absent.

## The frontier

- **SL₂ cusp automorphisms are central (§6.6)**: the matrix-algebra criterion and the twist-period criterion are both in. What remains is the Dickson-classification argument that −I lies in G, and the parabolic case of §6.4, since the argument needs the orbit length n_q(tr u) for every noncentral u.
- **The parabolic rotation order (§6.4 at a = ±2)**: the trace orders [`traceOrder_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.traceOrder_two) and [`traceOrder_neg_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.traceOrder_neg_two) are known. The period on the slice still has to be read off the Jordan block, using t ≠ 2 to exclude the fixed eigenline.
- **Positive Nielsen orbits as Out⁺(F₂)-orbits (§3.1)**: this needs the fact that Aut⁺(F₂) is generated by the two transvections and inner automorphisms. Nielsen's theorem for free groups is in the tree, but that rank-two orientation-preserving refinement was not found.
- **The combinatorial congruence (§3.3)**: its combinatorial inputs, §3.1, §3.2 and the dihedral sanity check, are now present. It still needs the geometric half of §2.3, the reduced ramification divisor of §0.1, and the coarse degree congruence of ArithmeticDynamicsPartII §6.0.
- **The simple-group congruence (§4.2)**: the square-subgroup input is done; it needs §3.3 and Vdovin's bound on abelian subgroups (CFSGBasicProperties).
