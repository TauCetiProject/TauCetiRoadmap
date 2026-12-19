<!--tauceti-status:v1 {"roadmap":"FiniteGroupInvariants","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"F(G) ≤ R(G) in 0.8, awaiting the Fitting subgroup of IG.4.3","state":"partial"},{"id":"Layer 1","remaining":"quasisimple groups and the trivial radical of almost simple groups (1.5); 1.1 to 1.4 and 1.6 to 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the order identity in 3.1; 3.2 to 3.4; the rest of 3.5; divisions (3.6, 3.7)","state":"partial"},{"id":"Layer 4","remaining":"commutator length (4.1), isoclinism (4.3), stem groups (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"rest of 7.1; the Fano triple (7.2); 7.3; Bauer's theorem and the converse of Gassmann's theorem (7.4); 7.5, 7.6","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Jordan–Zassenhaus beyond orders in division algebras, then the group-ring case; 9.2 to 9.4","state":"partial"},{"id":"Layer 10","remaining":"Minkowski's bound (10.2), the crystal-class counts (10.3, 10.4), Jordan's theorem (10.5)","state":"partial"}],"readme_sha":"51bdc0f96c67fefe2964e3178e2043b69be5da61cbe712b0ec0ab657971133e6","roadmap":"FiniteGroupInvariants","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: FiniteGroupInvariants

This file documents the status of the FiniteGroupInvariants roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for one comparison, `F(G) ≤ R(G)`, which waits on a Fitting subgroup that this material does not contain. Layers 1, 3, 4, 7, 9 and 10 each have real first pieces: the outer automorphism group, Gassmann's theorem for zeta functions, maximal orders and Minkowski's lemma. Layers 2, 5, 6 and 8 have not begun.

### Named results

- **The Jordan–Hölder theorem** — any two chief series of a finite group have the same multiset of factors ([`chiefFactors_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/ChiefSeries.html#TauCeti.chiefFactors_eq)), and the same holds for composition series ([`jordan_holder`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/JordanHolder.html#TauCeti.GroupCompositionSeries.jordan_holder)). This makes composition factors and composition length `ℓ(G)` invariants of the group.
- **Composition length from chief factors** — every chief factor is a power `S^k` of a simple group, and `ℓ(G)` is the sum of the exponents ([`compositionLength_eq_sum`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/ChiefFactors.html#TauCeti.ChiefSeries.compositionLength_eq_sum)). For solvable `G` the factors are the `ZMod p` over the prime factorization of the order ([`compositionFactors_of_isSolvable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Composition/Factors.html#TauCeti.compositionFactors_of_isSolvable)).
- **Invariant factors of a finite abelian group** — a finite abelian group is `∏ ZMod dᵢ` for exactly one divisibility chain of integers greater than one ([`existsUnique_invariantFactors`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.existsUnique_invariantFactors)).
- **Gassmann's theorem** — almost-conjugate subgroups of the Galois group of a Galois number field have fixed fields with the same Dedekind zeta function ([`dedekindZeta_fixedField_eq_of_almostConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.html#Subgroup.dedekindZeta_fixedField_eq_of_almostConjugate)). This is one direction of Perlis' theorem (7.4).
- **Minkowski's lemma** — a finite-order element of `GL_n(ℤ)` that reduces to the identity modulo some `m ≥ 3` is the identity ([`eq_one_of_isOfFinOrder_of_map_intCast_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Kernel.html#Matrix.GeneralLinearGroup.eq_one_of_isOfFinOrder_of_map_intCast_eq_one)). This is the first half of 10.2.

### Notable definitions and infrastructure

- **The solvable radical** ([`solvableRadical`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Radical.html#Subgroup.solvableRadical)) — the largest normal solvable subgroup. It splits a finite group into a solvable part and a quotient with no abelian minimal normal subgroup, which is the first step in reductions to almost simple groups.
- **The outer automorphism group** ([`OuterAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer/Basic.html#TauCeti.OuterAut)) — `Aut(G)` modulo the inner automorphisms. These form a normal subgroup [isomorphic to `G ⧸ Z(G)`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer/Basic.html#MulAut.quotientCenterEquivRangeConj). This supplies most of 3.1 and is what autjugacy classes (3.3) are built from.
- **Maximal orders and the class index** — [every order lies in a maximal order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Maximal.html#TauCeti.IntegralOrder.IsOrder.exists_le_isMaximalOrder), and the [class index of a full order in a rational division algebra is finite](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/ClassIndex/Minkowski.html#TauCeti.IntegralOrder.IsOrder.classIndex_ne_top) by a Minkowski bound. Together these are the division-algebra case of the maximal-order step towards Jordan–Zassenhaus.

### Roadmap coverage

- **Layer 0** is partial, short only of `F(G) ≤ R(G)` in 0.8. The modular lattice of normal subgroups (0.1), both Jordan–Hölder theorems (0.2, 0.5, now including both side statements of 0.5), minimal normal subgroups, the socle, derived length and invariant factors are all in the tree.
- **Layers 1, 3, 4, 7, 9 and 10** are partial.
  - In 1.5, almost simple groups are defined and characterised. Quasisimple groups, and the trivial radical of an almost simple group, were not found.
  - In 3.1, `Out(G)`, `Inn(G) ≅ G ⧸ Z(G)`, functoriality and the abelian case are present. The general order identity `|Out(G)|·|G ⧸ Z(G)| = |Aut(G)|` was not found.
  - In 3.5, `φ(m)` divides the number of elements of order `m`, and power maps on conjugacy classes depend only on the exponent modulo `Monoid.exponent G`.
  - 4.2, the commutator map, is done.
  - In 7.1, almost-conjugate subgroups are known to have [the same index](https://taucetiproject.org/docs/TauCeti/GroupTheory/AlmostConjugate.html#Subgroup.AlmostConjugate.index_eq) and order. In 7.4, Gassmann's direction holds.
  - In 9.1, lattices split into indecomposables and the ingredients above are proved. Jordan–Zassenhaus itself is not.
  - 10.1 is done ([`exists_map_conj_le_range_of_isFractionRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/IntegralConjugacy.html#Subgroup.exists_map_conj_le_range_of_isFractionRing)), and Minkowski's lemma from 10.2 is in place.
- **Layers 2, 5, 6 and 8** are untouched. A Schur index for representations exists elsewhere in Tau Ceti, but the character-theoretic one of 6.4 was not found.

## The frontier

- **Quasisimple groups (1.5)**: define them, and show that an almost simple group has trivial solvable radical. The radical and the socle characterisation are already available.
- **Minkowski's bound (10.2)**: define `minkowskiBound n` and prove that the order of every finite subgroup of `GL_n(ℚ)` divides it. With 10.1 and the lemma, it also gives finitely many `ℤ`-classes in each dimension.
- **The converse of Gassmann's theorem and Bauer's theorem (7.4)**: show that equal zeta functions force almost-conjugacy, through Frobenius cycle types and Chebotarev. Then show that arithmetically equivalent fields share a Galois closure.
- **Jordan–Zassenhaus (9.1)**: extend the finite class index from division algebras to maximal orders in simple and semisimple algebras. Then descend to arbitrary orders and do the group-ring case.
- **The Fitting comparison (0.8)**: `F(G) ≤ R(G)` closes Layer 0, but it waits on the Fitting subgroup of InverseGaloisAndArithmeticFundamentalGroups IG.4.3.
