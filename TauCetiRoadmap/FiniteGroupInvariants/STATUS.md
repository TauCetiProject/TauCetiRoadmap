<!--tauceti-status:v1 {"roadmap":"FiniteGroupInvariants","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"F(G) ≤ R(G) in 0.8, awaiting the Fitting subgroup of IG.4.3","state":"partial"},{"id":"Layer 1","remaining":"quasisimple groups and the trivial radical of almost simple groups (1.5); 1.1 to 1.4 and 1.6 to 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the order identity in 3.1; 3.2 to 3.4; the rest of 3.5; divisions (3.6, 3.7)","state":"partial"},{"id":"Layer 4","remaining":"commutator length and Guralnick's theorem (4.1); stem groups (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"rest of 7.1; Gassmann triples (7.2); 7.3; Bauer's theorem and the converse of Gassmann's theorem (7.4); 7.5, 7.6","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Jordan–Zassenhaus beyond orders in division algebras, then the group-ring case; 9.2 to 9.4","state":"partial"},{"id":"Layer 10","remaining":"Minkowski's bound (10.2), 10.2a, the crystal-class counts (10.3, 10.4), Jordan's theorem (10.5)","state":"partial"}],"readme_sha":"e06cb9d2e9c85be141d91b07ce159611d7a932478bee82d984829f71b6a334b6","roadmap":"FiniteGroupInvariants","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: FiniteGroupInvariants

This file documents the status of the FiniteGroupInvariants roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for one comparison, `F(G) ≤ R(G)`, which waits on a Fitting subgroup that is not in the tree. Layers 1, 3, 4, 7, 9 and 10 each have real pieces: isoclinism, the outer automorphism group, Gassmann's theorem for zeta functions, maximal orders and Minkowski's lemma. Layers 2, 5, 6 and 8 have not begun.

### Named results

- **The Jordan–Hölder theorem** — any two chief series of a finite group have the same multiset of factors ([`chiefFactors_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/ChiefSeries.html#TauCeti.chiefFactors_eq)), and the same holds for composition series ([`jordan_holder`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/JordanHolder.html#TauCeti.GroupCompositionSeries.jordan_holder)). Composition length is then [the sum of the chief-factor exponents](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/ChiefFactors.html#TauCeti.ChiefSeries.compositionLength_eq_sum), and is `Ω(|G|)` for solvable `G`.
- **Invariant factors of a finite abelian group** — a finite abelian group is `∏ ZMod dᵢ` for exactly one divisibility chain of integers greater than one ([`existsUnique_invariantFactors`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.existsUnique_invariantFactors)).
- **Invariants of an isoclinism class** — isoclinic groups have isomorphic central quotients and commutator subgroups. For nontrivial groups they also have the same nilpotency class ([`nilpotencyClass_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinic.nilpotencyClass_eq)) and the same derived length ([`derivedLength_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinic.derivedLength_eq)). The order is not: `G` is isoclinic to `G × A` for abelian `A`.
- **Gassmann's theorem** — almost-conjugate subgroups of the Galois group of a Galois number field have fixed fields with the same Dedekind zeta function ([`dedekindZeta_fixedField_eq_of_almostConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.html#Subgroup.dedekindZeta_fixedField_eq_of_almostConjugate)). This is one direction of Perlis' theorem (7.4).
- **Minkowski's lemma** — a finite-order element of `GL_n(ℤ)` that reduces to the identity modulo some `m ≥ 3` is the identity ([`eq_one_of_isOfFinOrder_of_map_intCast_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Kernel.html#Matrix.GeneralLinearGroup.eq_one_of_isOfFinOrder_of_map_intCast_eq_one)). This is the first half of 10.2.

### Notable definitions and infrastructure

- **The solvable radical** ([`solvableRadical`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Radical.html#Subgroup.solvableRadical)) — the largest normal solvable subgroup. Its quotient has no abelian minimal normal subgroup, the first step in reductions to almost simple groups.
- **The outer automorphism group** ([`OuterAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer/Basic.html#TauCeti.OuterAut)) — `Aut(G)` modulo the inner automorphisms, which form a normal subgroup [isomorphic to `G ⧸ Z(G)`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer/Basic.html#MulAut.quotientCenterEquivRangeConj). This supplies most of 3.1, and autjugacy classes (3.3) are built from it.
- **Isoclinisms** ([`Isoclinism`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinism)) — compatible isomorphisms of central quotients and commutator subgroups. They compose and invert, and are determined by their central-quotient part; stem groups (4.4) are built on them.

### Roadmap coverage

- **Layer 0** is partial, short only of `F(G) ≤ R(G)` in 0.8. Everything else is in the tree: the normal-subgroup lattice, both Jordan–Hölder theorems with the side statements of 0.5, minimal normal subgroups, the socle, derived length and invariant factors.
- **Layers 1, 3, 4, 7, 9 and 10** are partial.
  - In 1.5, almost simple groups are defined and characterised. Quasisimple groups were not found, and neither was the triviality of the radical of an almost simple group. Of 1.7, only the elementary and hyperelementary predicates it consumes exist.
  - In 3.1, `Out(G)` and `Inn(G) ≅ G ⧸ Z(G)` are present, but the general order identity was not found. 3.5 has the `φ(m)` divisibility and the power-map periodicity.
  - Layer 4 has 4.2 (the commutator map) and 4.3 (isoclinism) done. Commutator length (4.1) and stem groups (4.4) were not found.
  - Layer 7 has 7.1's index and order equalities and Gassmann's direction of 7.4.
  - In 9.1, lattices split into indecomposables, every order lies in a maximal order, and full orders in rational division algebras have finite class index. Jordan–Zassenhaus itself is not proved.
  - 10.1 is done ([`exists_map_conj_le_range_of_isFractionRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/IntegralConjugacy.html#Subgroup.exists_map_conj_le_range_of_isFractionRing)), and so is Minkowski's lemma.
- **Layers 2, 5, 6 and 8** are untouched. A representation-theoretic Schur index exists elsewhere in Tau Ceti; the character-theoretic one of 6.4 was not found.

## The frontier

- **Stem groups (4.4)**: define `IsStemGroup` and prove that every finite group is isoclinic to a finite stem group, the stem groups of a class being its groups of least order. Only the multiplier statements need other roadmaps.
- **Quasisimple groups (1.5)**: define them, and show that an almost simple group has trivial solvable radical. The radical and the socle characterisation are available.
- **Minkowski's bound (10.2)**: prove that the order of every finite subgroup of `GL_n(ℚ)` divides `minkowskiBound n`; with 10.1 this gives finitely many `ℤ`-classes in each dimension.
- **The converse of Gassmann's theorem and Bauer's theorem (7.4)**: show that equal zeta functions force almost-conjugacy, through Frobenius cycle types and Chebotarev, and that arithmetically equivalent fields share a Galois closure.
- **Jordan–Zassenhaus (9.1)**: extend finite class index from division algebras to maximal orders in semisimple algebras, then to arbitrary orders and the group-ring case. Separately, the Fitting comparison (0.8) that would close Layer 0 waits on the Fitting subgroup of InverseGaloisAndArithmeticFundamentalGroups IG.4.3.
