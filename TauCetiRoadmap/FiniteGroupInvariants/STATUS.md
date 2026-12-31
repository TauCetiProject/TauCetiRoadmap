<!--tauceti-status:v1 {"roadmap":"FiniteGroupInvariants","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"F(G) ≤ R(G) in 0.8, awaiting the Fitting subgroup of IG.4.3","state":"partial"},{"id":"Layer 1","remaining":"1.1 to 1.3, 1.6, the products e(G) and h(G) of 1.7, and the implication diagram 1.8","state":"partial"},{"id":"Layer 2","remaining":"Hall's converse: a finite group with a p-complement for every prime is solvable","state":"partial"},{"id":"Layer 3","remaining":"the order identity in 3.1; 3.2 to 3.4; the rest of 3.5; divisions (3.6, 3.7)","state":"partial"},{"id":"Layer 4","remaining":"Guralnick's theorem (4.1); stem groups (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"degrees and conductors in 6.1; 6.2 to 6.5; the converse direction of 6.6; 6.7, 6.8","state":"partial"},{"id":"Layer 7","remaining":"rest of 7.1; Gassmann triples (7.2); 7.3; Bauer's theorem and the converse of Gassmann's theorem (7.4); 7.5, 7.6","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Jordan–Zassenhaus beyond orders in division algebras, then the group-ring case; 9.2 to 9.4","state":"partial"},{"id":"Layer 10","remaining":"10.2a, the crystal-class counts (10.3, 10.4), Jordan's theorem (10.5)","state":"partial"}],"readme_sha":"26136aa12b12db77bdb31a109574018514775dc2aad6790d3b9e2796d50a5eef","roadmap":"FiniteGroupInvariants","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: FiniteGroupInvariants

This file documents the status of the FiniteGroupInvariants roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for the comparison `F(G) ≤ R(G)`, which waits on a Fitting subgroup that is not in the tree. Hall's theorem and Minkowski's theorem are now proved. Layers 1, 2, 3, 4, 6, 7, 9 and 10 are partial, and Layers 5 and 8 have not begun.

### Named results

- **Hall's theorem**: every finite solvable group has a Hall `π`-subgroup for every set of primes `π` ([`exists_isHallFor_of_isSolvable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Hall.html#TauCeti.exists_isHallFor_of_isSolvable)).
- **Minkowski's theorem**: the order of a finite subgroup of `GL_n(ℚ)` divides Minkowski's bound `M(n)` ([`card_dvd_minkowskiBound`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/MinkowskiBound.html#Subgroup.card_dvd_minkowskiBound)). It is proved by characters, through Schur's bound `p^m · m!` for rational `p`-groups ([`card_dvd_prime_pow_mul_factorial`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MinkowskiBound.html#Representation.card_dvd_prime_pow_mul_factorial)).
- **The Jordan–Hölder theorem**: any two chief series of a finite group have the same multiset of factors ([`chiefFactors_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/ChiefSeries.html#TauCeti.chiefFactors_eq)), and so do any two composition series ([`jordan_holder`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/JordanHolder.html#TauCeti.GroupCompositionSeries.jordan_holder)).
- **Invariant factors of a finite abelian group**: a finite abelian group is `∏ ZMod dᵢ` for exactly one divisibility chain of integers greater than one ([`existsUnique_invariantFactors`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.existsUnique_invariantFactors)).
- **Gassmann's theorem**: almost-conjugate subgroups of the Galois group of a Galois number field have fixed fields with the same Dedekind zeta function ([`dedekindZeta_fixedField_eq_of_almostConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.html#Subgroup.dedekindZeta_fixedField_eq_of_almostConjugate)). This is one direction of Perlis' theorem (7.4).

### Notable definitions and infrastructure

- **Isoclinisms** ([`Isoclinism`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Isoclinism.html#TauCeti.Isoclinism)) are compatible isomorphisms of central quotients and commutator subgroups. Nilpotency class and derived length are shown invariant under them, and stem groups (4.4) are to be built on them.
- **Commutator length** ([`commutatorLength`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Length.html#TauCeti.commutatorLength)) is attained for finite groups, is zero exactly for abelian groups, and is maximal over products. It is the invariant that Guralnick's theorem bounds.
- **Rational groups** ([`IsRationalGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/RationalGroup.html#TauCeti.IsRationalGroup)) are groups in which each element is conjugate to its coprime powers. The tree already has [integer-valued characters for them](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Cyclotomic/FieldOfValues.html#TauCeti.IsRationalGroup.character_mem_range_intCast), which is one half of the character criterion 6.6.

### Roadmap coverage

- **Layer 0** is partial. Everything is in place except `F(G) ≤ R(G)` in 0.8, including the [solvable radical](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Radical.html#Subgroup.solvableRadical).
- **Layer 1** is partial.
  - Done: 1.4 (rational groups, with closure under quotients and products, the symmetric groups, and `C₃` as the non-closure witness) and 1.5 (almost simple and quasisimple groups).
  - Partial: 1.7, which has only the elementary and hyperelementary predicates.
  - Not found: supersolvable, metacyclic, A- and complete groups (1.1 to 1.3, 1.6) and the implication diagram (1.8).
- **Layer 2** is partial: it has Hall's theorem and the basic API of Hall subgroups, but not Hall's converse.
- **Layers 3, 4, 7 and 9** are as before.
  - Layer 3 has `Out(G)` and `Inn(G) ≅ G ⧸ Z(G)`, but not the order identity.
  - Layer 4 has 4.2 and 4.3, and 4.1 except Guralnick's theorem.
  - Layer 7 has 7.1's index and order equalities and Gassmann's direction of 7.4.
  - Layer 9 has the pieces of Jordan–Zassenhaus up to finite class index for orders in division algebras.
- **Layer 6** is partial. Character fields exist, described as fixed fields of stabilizers ([`characterField`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/FieldOfValues.html#Representation.characterField)), and one direction of 6.6 holds. Their degrees and conductors, and 6.2 to 6.5, 6.7 and 6.8, were not found.
- **Layer 10** is partial: 10.1 and 10.2 are done, while 10.2a, the crystal-class counts (10.3, 10.4) and Jordan's theorem (10.5) were not found.
- **Layers 5 and 8** are untouched.

## The frontier

- **Hall's converse (2.1)**: prove that a finite group with a `p`-complement for every prime is solvable, by Wielandt's argument. This closes Layer 2 and gives the solvability criterion. It needs Burnside's `pᵃqᵇ` theorem, which the README takes from Tau Ceti.
- **Stem groups (4.4)**: define stem groups and prove that every finite group is isoclinic to a finite stem group, and that the stem groups of a class are its groups of least order.
- **Guralnick's theorem (4.1)**: prove that a group of order less than `96` has commutator length at most one. The definition and its basic theory are in place.
- **The character criterion for rational groups (6.6)**: prove the converse, that a group whose irreducible characters are all `ℚ`-valued is rational. The README routes it through divisions (3.7) and Galois orbits of characters (6.2), and neither is in the tree yet.
- **The crystal-class counts (10.3)**: with 10.1 and 10.2 done, the counts in dimensions two and three (`13`/`10` and `73`/`32`) are next. They also need 6.5 and the Jordan–Zassenhaus theorem for orders (9.1).
