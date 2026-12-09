<!--tauceti-status:v1 {"roadmap":"FiniteGroupInvariants","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Jordan–Hölder for composition series and composition length (0.5), the solvable radical (0.8); Jordan–Hölder for chief series (0.2) not confirmed","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Jordan–Zassenhaus itself: the maximal-order step via Minkowski and the reduced norm, then the group-ring case; 9.2 to 9.4","state":"partial"},{"id":"Layer 10","remaining":"Minkowski's lemma and bound (10.2), the crystal-class counts (10.3, 10.4), Jordan's theorem (10.5)","state":"partial"}],"readme_sha":"ed5dda51cecd4eed35d38a9ad1f8c6bd3e3763a7e0ebace8041d846145f9834f","roadmap":"FiniteGroupInvariants","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: FiniteGroupInvariants

This file documents the status of the FiniteGroupInvariants roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly built: minimal normal subgroups, composition series, derived length, the socle and invariant factors are in place, but Jordan–Hölder for composition series and the solvable radical are not. Layers 9 and 10 have early pieces: ingredients for Jordan–Zassenhaus, and the lattice-stabilisation step for finite subgroups of `GL_n(ℚ)`. Nothing has landed for Layers 1 to 8.

### Named results

- **Invariant factors of a finite abelian group** — a finite abelian group is `∏ ZMod dᵢ` for exactly one divisibility chain of integers greater than one ([`existsUnique_invariantFactors`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.existsUnique_invariantFactors)), so the chain is a complete isomorphism invariant ([`nonempty_addEquiv_iff_invariantFactors_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/InvariantFactors.html#TauCeti.AddCommGroup.nonempty_addEquiv_iff_invariantFactors_eq)).
- **Structure of minimal normal subgroups** — a minimal normal subgroup of a finite group is a direct power of a simple group ([`exists_mulEquiv_pi`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/MinimalNormal.html#Subgroup.IsMinimalNormal.exists_mulEquiv_pi)), and an elementary abelian `p`-group in the solvable case ([`exists_prime_mulEquiv_pi_zmod`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/MinimalNormal.html#Subgroup.IsMinimalNormal.exists_prime_mulEquiv_pi_zmod)).
- **The socle as a direct product** — the socle of a finite group is the internal direct product of finitely many minimal normal subgroups ([`exists_iSupIndep_iSup_eq_socle`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/Socle.html#Subgroup.exists_iSupIndep_iSup_eq_socle)). For a solvable group it is abelian ([`isMulCommutative_socle`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/Socle.html#Subgroup.isMulCommutative_socle)) with squarefree exponent.
- **Existence of composition series** — every group satisfying both chain conditions on subgroups has a composition series ([`nonempty_groupCompositionSeries`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/Basic.html#TauCeti.nonempty_groupCompositionSeries)). A chief series refines to one containing all its terms ([`exists_groupCompositionSeries_refinement`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/Refinement.html#TauCeti.ChiefSeries.exists_groupCompositionSeries_refinement)).
- **Finite subgroups of `GL_n(K)` are integral** — over the fraction field of a principal ideal domain `R`, every finite subgroup of `GL_n(K)` is conjugate into the image of `GL_n(R)` ([`exists_map_conj_le_range_of_isFractionRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/IntegralConjugacy.html#Subgroup.exists_map_conj_le_range_of_isFractionRing)). For `R = ℤ` this is the main statement of 10.1.

### Notable definitions and infrastructure

- **Derived length** ([`derivedLength`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/DerivedLength.html#TauCeti.derivedLength)) — this carries the roadmap's junk value `0` for non-solvable groups. It comes with the characterisations of lengths `0`, `1` and `2`, monotonicity under subgroups and quotients, and the bound `⌊log₂ c⌋ + 1` for nilpotent groups of class `c` ([`derivedLength_le_log_nilpotencyClass_add_one`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Solvable/DerivedLength.html#TauCeti.derivedLength_le_log_nilpotencyClass_add_one)).
- **Group composition series** ([`GroupCompositionSeries`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/Basic.html#TauCeti.GroupCompositionSeries)) — this is kept separate from chief series, as the conventions require. Every term is subnormal and every quotient simple, so it is the carrier that Jordan–Hölder (0.5) needs.
- **Jordan–Zassenhaus ingredients** — a semisimple algebra has finitely many modules of each bounded dimension ([`exists_finite_module_family_of_rank_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/BoundedDimension.html#TauCeti.exists_finite_module_family_of_rank_le)). Multiplication by `|G|` maps every integral overorder of `R[G]` into `R[G]` ([`card_smul_mem_groupRingSubalgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Overorder.html#TauCeti.IntegralOrder.card_smul_mem_groupRingSubalgebra)). And only finitely many lattices share a given span over an overorder ([`finite_setOf_span_eq_of_smul_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Lattice.html#Submodule.finite_setOf_span_eq_of_smul_mem)). Together these cover the first two steps of the 9.1 route.

### Roadmap coverage

**Layer 0** is partial:
- **Done:** 0.3, 0.4, 0.7 and 0.9.
- **Done except one item:** 0.6, which still lacks `d(G) ≤ ℓ(G)` because composition length does not exist yet.
- **Not done:** 0.5 (Jordan–Hölder for composition series and composition length) and 0.8 (the solvable radical).
- **Unclear:** a chief-series type exists, but this report's material does not show Jordan–Hölder for chief series (0.2).

**Layers 1 to 8** are untouched.

**Layer 9** is partial: the splitting of lattices into indecomposables and the route steps above are proved, but Jordan–Zassenhaus is not. 9.2 to 9.4 are untouched.

**Layer 10** is partial: 10.1's conjugation statement holds in PID generality. Its finiteness corollary waits on 9.1, and 10.2 to 10.5 are untouched.

## The frontier

- **Jordan–Hölder for composition series (0.5)** — prove `factors_eq` and `factors_add` and define composition length. Existence and chief refinement are in place. This also completes 0.6's `d(G) ≤ ℓ(G)`.
- **Minkowski's lemma and bound (10.2)** — show that a torsion element of `GL_n(ℤ)` congruent to `1` mod `m ≥ 3` is trivial, and that orders of finite subgroups of `GL_n(ℚ)` divide `minkowskiBound n`. The only roadmap prerequisite, 10.1, is in place.
- **Jordan–Zassenhaus (9.1)** — prove finiteness for lattices over a maximal order via Minkowski's convex body theorem and the reduced norm, then assemble `jordan_zassenhaus_order` and the group-ring case. This draws on ClassicalArithmeticCompletion §7.10 and §7.56.
- **The solvable radical (0.8)** — prove that `R(G)` is solvable and characteristic, and that `R(G ⧸ R(G)) = ⊥`. The minimal-normal results it uses are done. The comparison `F(G) ≤ R(G)` needs the Fitting subgroup from InverseGaloisAndArithmeticFundamentalGroups IG.4.3.
- **Huppert's criterion (1.1)** — prove that a finite group is supersolvable exactly when its maximal subgroups have prime index. Its prerequisites 0.3 and 0.6 are now available.
