<!--tauceti-status:v1 {"roadmap":"FiniteGroupInvariants","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"F(G) ≤ R(G) in 0.8, awaiting the Fitting subgroup of IG.4.3","state":"partial"},{"id":"Layer 1","remaining":"1.1 to 1.4, 1.6, the products e(G) and h(G) of 1.7, and the implication diagram 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the order identity in 3.1; 3.2 to 3.4; the rest of 3.5; divisions (3.6, 3.7)","state":"partial"},{"id":"Layer 4","remaining":"Guralnick's theorem (4.1); stem groups (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"rest of 7.1; Gassmann triples (7.2); 7.3; Bauer's theorem and the converse of Gassmann's theorem (7.4); 7.5, 7.6","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Jordan–Zassenhaus beyond orders in division algebras, then the group-ring case; 9.2 to 9.4","state":"partial"},{"id":"Layer 10","remaining":"Minkowski's bound (10.2), 10.2a, the crystal-class counts (10.3, 10.4), Jordan's theorem (10.5)","state":"partial"}],"readme_sha":"26136aa12b12db77bdb31a109574018514775dc2aad6790d3b9e2796d50a5eef","roadmap":"FiniteGroupInvariants","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: FiniteGroupInvariants

This file documents the status of the FiniteGroupInvariants roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for one comparison, `F(G) ≤ R(G)`, which waits on a Fitting subgroup that is not in the tree. Layers 1, 3, 4, 7, 9 and 10 each have real pieces, among them almost simple and quasisimple groups, commutator length, isoclinism, Gassmann's theorem for zeta functions, maximal orders and Minkowski's lemma. Layers 2, 5, 6 and 8 have not begun.

### Named results

- **The Jordan–Hölder theorem** — any two chief series of a finite group have the same multiset of factors ([`chiefFactors_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/ChiefSeries.html#TauCeti.chiefFactors_eq)), and the same holds for composition series ([`jordan_holder`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/JordanHolder.html#TauCeti.GroupCompositionSeries.jordan_holder)).
- **Invariant factors of a finite abelian group** — a finite abelian group is `∏ ZMod dᵢ` for exactly one divisibility chain of integers greater than one ([`existsUnique_invariantFactors`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.existsUnique_invariantFactors)).
- **Invariants of an isoclinism class** — isoclinic groups have isomorphic central quotients and commutator subgroups, and for nontrivial groups the same nilpotency class ([`nilpotencyClass_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinic.nilpotencyClass_eq)) and derived length ([`derivedLength_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinic.derivedLength_eq)).
- **Quasisimple groups are the perfect central extensions of simple groups** — a group is quasisimple exactly when it is perfect and its quotient by some central subgroup is simple ([`isQuasisimple_iff_exists_le_center`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Quasisimple.html#TauCeti.isQuasisimple_iff_exists_le_center)); `Aₙ` for `n ≥ 5` is an example ([`alternatingGroup.isQuasisimple`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Alternating/Quasisimple.html#alternatingGroup.isQuasisimple)).
- **Gassmann's theorem** — almost-conjugate subgroups of the Galois group of a Galois number field have fixed fields with the same Dedekind zeta function ([`dedekindZeta_fixedField_eq_of_almostConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.html#Subgroup.dedekindZeta_fixedField_eq_of_almostConjugate)). This is one direction of Perlis' theorem (7.4).

### Notable definitions and infrastructure

- **The solvable radical** ([`solvableRadical`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Radical.html#Subgroup.solvableRadical)) — the largest normal solvable subgroup. Its quotient has no abelian minimal normal subgroup, and it is [trivial for almost simple groups](https://taucetiproject.org/docs/TauCeti/GroupTheory/AlmostSimple.html#TauCeti.IsAlmostSimple.solvableRadical_eq_bot).
- **Isoclinisms** ([`Isoclinism`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinism)) — compatible isomorphisms of central quotients and commutator subgroups. Stem groups (4.4) are to be built on them.
- **Commutator length** ([`commutatorLength`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Length.html#TauCeti.commutatorLength)) — the least `k` such that every element of the commutator subgroup is a product of `k` commutators, attained for finite groups, zero exactly for abelian groups and maximal over products. It is the invariant Guralnick's theorem bounds.

### Roadmap coverage

- **Layer 0** is partial, short only of `F(G) ≤ R(G)` in 0.8. Everything else is in the tree: the normal-subgroup lattice, both Jordan–Hölder theorems with the side statements of 0.5, minimal normal subgroups, the socle, derived length and invariant factors.
- **Layers 1, 3, 4, 7, 9 and 10** are partial.
  - In Layer 1, item 1.5 is done: almost simple groups are characterised and have trivial centre and solvable radical, and quasisimple groups have the closure properties asked for. Of 1.7 only the elementary and hyperelementary predicates exist; supersolvable, metacyclic, A-, rational and complete groups (1.1 to 1.4, 1.6) and the implication diagram (1.8) were not found.
  - In 3.1, [`OuterAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer/Basic.html#TauCeti.OuterAut) and `Inn(G) ≅ G ⧸ Z(G)` are present, but the general order identity was not found. 3.5 has the `φ(m)` divisibility and the power-map periodicity.
  - Layer 4 has 4.2 and 4.3 done, and 4.1 except Guralnick's theorem. Stem groups (4.4) were not found.
  - Layer 7 has 7.1's index and order equalities and Gassmann's direction of 7.4.
  - In 9.1, lattices split into indecomposables, every order lies in a maximal order, and full orders in rational division algebras have finite class index. Jordan–Zassenhaus itself is not proved.
  - 10.1 is done ([`exists_map_conj_le_range_of_isFractionRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/IntegralConjugacy.html#Subgroup.exists_map_conj_le_range_of_isFractionRing)), and so is [Minkowski's lemma](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Kernel.html#Matrix.GeneralLinearGroup.eq_one_of_isOfFinOrder_of_map_intCast_eq_one), the first half of 10.2.
- **Layers 2, 5, 6 and 8** are untouched. A representation-theoretic Schur index exists elsewhere in Tau Ceti, but not the character-theoretic one of 6.4.

## The frontier

- **Stem groups (4.4)**: define `IsStemGroup` and prove that every finite group is isoclinic to a finite stem group, the stem groups of a class being its groups of least order. Only the multiplier statements need other roadmaps.
- **Guralnick's theorem (4.1)**: show that a group of order less than `96` has commutator length at most one, by Guralnick's argument; the definition and its basic theory are in place.
- **Minkowski's bound (10.2)**: prove that the order of every finite subgroup of `GL_n(ℚ)` divides `minkowskiBound n`; with 10.1 this gives finitely many `ℤ`-classes in each dimension.
- **The converse of Gassmann's theorem and Bauer's theorem (7.4)**: show that equal zeta functions force almost-conjugacy, and that arithmetically equivalent fields share a Galois closure.
- **Jordan–Zassenhaus (9.1)**: extend finite class index from division algebras to maximal orders in semisimple algebras, then to arbitrary orders and the group-ring case. Separately, the Fitting comparison (0.8) that would close Layer 0 waits on the Fitting subgroup of InverseGaloisAndArithmeticFundamentalGroups IG.4.3.
