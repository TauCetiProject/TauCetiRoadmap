<!--tauceti-status:v1 {"roadmap":"NonabelianLevelStructures","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"vertical-automorphism identification, marked stabilizers and representability (§2.3), abelian full levels (§2.4), the odd-dihedral example (§2.5)","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"6c3dde7ccfde8ab95e7a0cb74da1177d338396e38a1f773476969526eeea6ed9","roadmap":"NonabelianLevelStructures","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: NonabelianLevelStructures

This file documents the status of the NonabelianLevelStructures roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-group core of Layer 2 is proved: the cusp automorphism group, its twist period, Chen's order formula, and the group-theoretic form of the representability criterion. The geometric half of Layer 2 is open. This is the first report on the roadmap, and no other layer has evidence of progress here. None of the four main theorems has been proved.

### Named results

- **Chen's order formula** — for a generating pair (u, h) with u of finite order, the cusp automorphism group has order |Z(G)|·|u|/k, where k is the twist period ([`card_cuspAutomorphismGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.card_cuspAutomorphismGroup)).
- **The cusp automorphism exact sequence** — the commutator map a ↦ [a, h] on A(G, u, h) has the centre as its kernel ([`ker_cuspCommutatorHom`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.ker_cuspCommutatorHom)) and the powers of u^k as its image ([`range_cuspCommutatorHom`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.range_cuspCommutatorHom)).
- **The centrality criterion** — A(G, u, h) is the centre of G exactly when the twist period equals the order of u ([`cuspAutomorphismGroup_eq_center_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.cuspAutomorphismGroup_eq_center_iff)). It is the finite-group half of Chen's criterion for the rigidified compactification to be representable over the elliptic stack.
- **Irreducible cusps have central automorphisms** — if u and h⁻¹u⁻¹h generate G, then A(G, u, h) is the centre ([`cuspAutomorphismGroup_eq_center_of_closure_eq_top`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.cuspAutomorphismGroup_eq_center_of_closure_eq_top)).

### Notable definitions and infrastructure

- **The cusp automorphism group** A(G, u, h) ([`cuspAutomorphismGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.cuspAutomorphismGroup)) is shown to agree with Chen's description by centralizers. It is invariant under conjugation and isomorphism, and it is the input to the obstruction m′_c of Layer 3 and to the bounds of Layer 4.
- **The twist period** ([`cuspTwistPeriod`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CuspAutomorphismGroup.html#TauCeti.cuspTwistPeriod)) is positive, divides |u|, and its multiples are exactly the twist exponents. This turns representability questions into the arithmetic of a single integer, which is how the SL₂ case in Layer 6 is meant to go.

### Roadmap coverage

Layer 2 is partial. The finite-group content of §2.1 and §2.2 is done. So is the group-theoretic criterion in §2.3, that A(G, u, h) is the centre exactly when the twist period equals the order of u. The rest is open: the identification of A(G, u, h) with vertical automorphisms of the glued cover, the full and marked stabilizers, representability itself, the comparison with abelian full levels (§2.4) and the odd-dihedral example (§2.5). For Layers 0, 1 and 3 to 7, the supplied material does not establish any progress. In particular, the combinatorial congruence, the simple-group congruence, integral trace coordinates and the SL₂ centrality theorem are not established.

## The frontier

- **The odd-dihedral example (§2.5)** — its group-theoretic part (A = ⟨u⟩, trivial centre, twist period one) now follows from the order formula and a computation in dihedral groups. The count of φ(k)/2 components of degree 3 also needs the branch cycles of §0.3.
- **The obstruction pair m′_c and d′_c (§3.2)** — both are finite-group definitions over A(G, u, h) ∩ ⟨[u⁻¹, h⁻¹]⟩ and centralizers, and can be stated now. Their reading as stabilizers waits on §2.3.
- **Square subgroups (§4.1)** — the proof needs |A(G, u, h)| to divide |u|·|Z(G)|, which the order formula now supplies. It still needs the definition of m′_c from §3.2.
- **SL₂ cusp automorphisms are central (§6.6)** — the step from "twist period = |u|" to "A = centre" is now proved. What remains is to show that the twist period equals |u| from the rotation order of §6.4 and the matrix-algebra criterion of §5.3.
- **The geometric half of Layer 2 (§§2.2–2.3)** — identifying A(G, u, h) with vertical automorphisms and deducing representability of the compactified level stack. This needs the cusp normalization and standard cusps of Layer 1 (§§1.2, 1.7) and the rigidification kernel criterion from AlgebraicModuliForArithmeticGeometry §5.1.
