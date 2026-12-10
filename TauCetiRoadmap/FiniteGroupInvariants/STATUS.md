<!--tauceti-status:v1 {"roadmap":"FiniteGroupInvariants","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Jordan–Hölder for chief series (0.2) unconfirmed; 0.5's solvable-case factors and chief-exponent sum; F(G) ≤ R(G), awaiting the Fitting subgroup","state":"partial"},{"id":"Layer 1","remaining":"quasisimple groups and the radical of almost simple groups (1.5); 1.1 to 1.4 and 1.6 to 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the rest of the order statistics and power maps (3.5); 3.1 to 3.4, divisions (3.6, 3.7)","state":"partial"},{"id":"Layer 4","remaining":"commutator length (4.1), isoclinism (4.3), stem groups (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Jordan–Zassenhaus itself: the maximal-order step via Minkowski and the reduced norm, then the group-ring case; 9.2 to 9.4","state":"partial"},{"id":"Layer 10","remaining":"Minkowski's lemma and bound (10.2), the crystal-class counts (10.3, 10.4), Jordan's theorem (10.5)","state":"partial"}],"readme_sha":"ed5dda51cecd4eed35d38a9ad1f8c6bd3e3763a7e0ebace8041d846145f9834f","roadmap":"FiniteGroupInvariants","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: FiniteGroupInvariants

This file documents the status of the FiniteGroupInvariants roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete. Composition series, Jordan–Hölder for them, composition and derived length, minimal normal subgroups, the socle, the solvable radical and invariant factors are all in place. What remains there is a few side statements and an unconfirmed chief-series theorem. Layers 1, 3 and 4 each have one or two first pieces, Layers 9 and 10 have early ingredients, and Layers 2 and 5 to 8 have not begun.

### Named results

- **The Jordan–Hölder theorem for composition series** — any two composition series of a finite group have the same length and the same multiset of simple factors ([`jordan_holder`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/JordanHolder.html#TauCeti.GroupCompositionSeries.jordan_holder)). Composition length is therefore well defined, and it is additive, `ℓ(G ⧸ N) + ℓ(N) = ℓ(G)` ([`compositionLength_quotient_add`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/JordanHolder.html#TauCeti.compositionLength_quotient_add)).
- **Invariant factors of a finite abelian group** — a finite abelian group is `∏ ZMod dᵢ` for exactly one divisibility chain of integers greater than one ([`existsUnique_invariantFactors`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.existsUnique_invariantFactors)).
- **Structure of minimal normal subgroups** — a minimal normal subgroup of a finite group is a direct power of a simple group ([`exists_mulEquiv_pi`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/MinimalNormal.html#Subgroup.IsMinimalNormal.exists_mulEquiv_pi)), and the socle is a direct product of finitely many such subgroups.
- **Almost simple groups sit between a simple group and its automorphisms** — a group is almost simple exactly when it embeds in the automorphism group of a nonabelian simple group with image containing the inner automorphisms ([`isAlmostSimple_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/AlmostSimple.html#TauCeti.isAlmostSimple_iff)).
- **Finite subgroups of `GL_n(K)` are integral** — over the fraction field of a principal ideal domain `R`, every finite subgroup of `GL_n(K)` is conjugate into `GL_n(R)` ([`exists_map_conj_le_range_of_isFractionRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/IntegralConjugacy.html#Subgroup.exists_map_conj_le_range_of_isFractionRing)). For `R = ℤ` this is the main statement of 10.1.

### Notable definitions and infrastructure

- **The solvable radical** ([`solvableRadical`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Radical.html#Subgroup.solvableRadical)) — the largest normal solvable subgroup. It splits a finite group into a solvable part and a quotient with no abelian minimal normal subgroup ([`solvableRadical_quotient_eq_bot`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Radical.html#Subgroup.solvableRadical_quotient_eq_bot)). That splitting is the usual first move in reductions to almost simple groups.
- **The commutator map** ([`commutatorMap`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Commutator/Map.html#TauCeti.commutatorMap)) — the commutator as a function on the central quotient with values in the derived subgroup, natural along isomorphisms. It is the data that an isoclinism (4.3) must preserve.
- **Jordan–Zassenhaus ingredients** — a semisimple algebra has finitely many modules of each bounded dimension ([`exists_finite_module_family_of_rank_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/BoundedDimension.html#TauCeti.exists_finite_module_family_of_rank_le)), and multiplication by `|G|` maps every integral overorder of `R[G]` into `R[G]`. Together these cover the first two steps of the 9.1 route.

### Roadmap coverage

- **Layer 0** is partial, and close to done. 0.3, 0.4, 0.6, 0.7 and 0.9 are done; 0.6's last item, [`d(G) ≤ ℓ(G)`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/Composition/Length.html#TauCeti.derivedLength_le_compositionLength), now holds. 0.5 is done except two side statements: the description of a solvable group's factors, and `ℓ(G)` as a sum of chief-factor exponents. 0.8 is done except `F(G) ≤ R(G)`. This material does not confirm the modular lattice (0.1) or Jordan–Hölder for chief series (0.2).
- **Layers 1, 3 and 4** are partial. In 1.5, almost simple groups are defined and characterised, with trivial centre. In 3.5, `φ(m)` divides the number of elements of order `m`, and powers of conjugacy classes depend only on the exponent modulo `Monoid.exponent G`. 4.2, the commutator map, is done. Everything else in these layers is untouched.
- **Layers 9 and 10** are partial. In 9.1, lattices split into indecomposables and the route steps above are proved, but Jordan–Zassenhaus is not. In 10.1, the conjugation statement holds; its finiteness corollary waits on 9.1.
- **Layers 2 and 5 to 8** are untouched.

## The frontier

- **Closing Layer 0** — what remains is Jordan–Hölder for chief series (0.2, unless it is already present), the solvable-case factors and the chief-factor sum in 0.5, and `F(G) ≤ R(G)`. That last comparison waits on the Fitting subgroup from InverseGaloisAndArithmeticFundamentalGroups IG.4.3.
- **Isoclinism (4.3)** — define isoclinisms as compatible isomorphisms of central quotients and derived subgroups, and prove the equivalence-relation properties. The commutator map it rests on is in place.
- **Finishing 1.5** — define quasisimple groups, and show that an almost simple group has trivial solvable radical. Both the radical and the socle characterisation are now available.
- **Minkowski's lemma and bound (10.2)** — show that a torsion element of `GL_n(ℤ)` congruent to `1` mod `m ≥ 3` is trivial, and bound orders of finite subgroups of `GL_n(ℚ)`. The prerequisite 10.1 is in place.
- **Jordan–Zassenhaus (9.1)** — the maximal-order step through Minkowski's convex body theorem and the reduced norm, then the group-ring case. This draws on ClassicalArithmeticCompletion §7.10 and §7.56.
