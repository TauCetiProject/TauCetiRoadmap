<!--tauceti-status:v1 {"roadmap":"PolynomialGaloisGroupsPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 the bad-transitive set with its membership, conjugation and relabelling API","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"586fec26103893142667cfd9595c7da5586bf780d91c941a125d649aeddc2812","roadmap":"PolynomialGaloisGroupsPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: PolynomialGaloisGroupsPartII

This file documents the status of the PolynomialGaloisGroupsPartII roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main theorem, ramified Frobenius merging, is proved, which completes Layer 1. Layer 0 lacks only the bad-transitive set. Higher irreducibility, the partition law, minimum support, the group exclusions and the Łuczak–Pyber criterion (Layers 2–6) have not begun.

### Named results

- **Ramified Frobenius merging.** Take a monic integer polynomial that is separable over ℚ, and any prime p. Some Galois element acts on its roots with full cycle type a y-merging of the factor degrees modulo p, with y the largest multiplicity of an irreducible factor modulo p. No discriminant condition is needed ([`TauCeti.NumberField.exists_gal_equalPartMerging_factorDegrees_fullCycleType`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Frobenius/CycleType.html#TauCeti.NumberField.exists_gal_equalPartMerging_factorDegrees_fullCycleType)).
- **Frobenius at an arbitrary prime.** Any arithmetic Frobenius above p permutes the roots so that, over a factor of degree d and multiplicity m, the cycles have lengths d·mᵢ with the mᵢ summing to m ([`TauCeti.NumberField.equalPartMerging_factorDegrees_fullCycleType`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Frobenius/CycleType.html#TauCeti.NumberField.equalPartMerging_factorDegrees_fullCycleType)). Its squarefree case is [Dedekind's theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Frobenius/CycleType.html#TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees).
- **Cycles above a single cycle merge equal parts.** Suppose a map whose fibres all have m points intertwines σ with a single d-cycle. Then each cycle of σ has length d·mᵢ, and the full cycle type of σ is an m-merging of m copies of d ([`Function.Semiconj.equalPartMerging_replicate_fullCycleType`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/EqualPartMerging.html#Function.Semiconj.equalPartMerging_replicate_fullCycleType)).
- **Fibre size is root multiplicity.** In a product of linear factors X − r(x), the multiplicity of z as a root is the number of x with r(x) = z, and r need not be injective ([`Polynomial.rootMultiplicity_prod_X_sub_C_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Roots.html#Polynomial.rootMultiplicity_prod_X_sub_C_map)).
- **Selecting occurrence blocks.** If b is a y-merging of a and v ≤ b, the blocks that produce v flatten to some u ≤ a that merges into v ([`TauCeti.EqualPartMerging.exists_le_of_le`](https://taucetiproject.org/docs/TauCeti/Data/Multiset/EqualPartMerging.html#TauCeti.EqualPartMerging.exists_le_of_le)). Layer 5's block arithmetic will need this.

### Notable definitions and infrastructure

- **Bounded equal-part merging** ([`TauCeti.EqualPartMerging`](https://taucetiproject.org/docs/TauCeti/Data/Multiset/EqualPartMerging.html#TauCeti.EqualPartMerging)): b lists the sums of blocks of equal entries of a, with at most y entries in each block. Because mergings add, the ramified theorem could be assembled one factor at a time, and later layers can build witnesses the same way.
- **Merged permutations** ([`TauCeti.mergePerms`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/EqualPartMerging.html#TauCeti.mergePerms)): the permutations whose full cycle type is a y-merging of a partition. Membership is invariant under conjugation and relabelling, so a Galois image can be moved to `Fin n` for the criterion.
- **Maximum factor multiplicity** ([`UniqueFactorizationMonoid.maxFactorMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/UniqueFactorizationDomain/MaxFactorMultiplicity.html#UniqueFactorizationMonoid.maxFactorMultiplicity)): the merging bound in the ramified theorem. It is defined for any unique factorization monoid, and equals one exactly on squarefree nonunits.

### Roadmap coverage

Layer 1 is done: maximum factor multiplicity (§1.1), the fibre-size identity (§1.2) and the specialization theorem (§1.3) are all in place, together with a finite-field form of the merging over the q-th power map. Layer 0 is partial. Occurrence blocks (§0.1), merged full cycle types (§0.2) and cycles above a cyclic quotient (§0.4) are done, but no declaration for the bad-transitive set of §0.3 appears in the tree. Layers 2, 3, 4, 5 and 6 are untouched: searches for tuple root fields, k-fold irreducibility, partition laws, good events, minimum support and orbital distinguishers find nothing.

## The frontier

- **The bad-transitive set (§0.3).** Define the union of transitive subgroups other than A_Ω and S_Ω, and prove its membership characterisation, conjugation invariance and relabelling invariance. It needs only finite permutation groups, and both 6.1 and 6.2 use it.
- **Higher irreducibility (Layer 2).** This needs tuple-generated fields, the remaining-root quotient, the adapter from k-fold irreducibility to k-transitivity, and the (n−2)-fold recognition of A_n. The layer is independent of everything else and can start now.
- **Primitive minimum support (Layer 4).** This needs minimum support valued in `Option ℕ`, orbital distinguishers, and the Babai and Bochert obstructions. It uses only finite permutation-group theory, with no arithmetic or analytic input.
- **The partition law and its anatomy (Layer 3).** This needs the three-premise law and the five failure estimates. Both analytic suppliers now appear in the tree: [Mertens's third theorem with bounded error](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/Basic.html#TauCeti.exists_abs_prod_primesLE_one_sub_inv_inv_sub_exp_mul_log_le) and the [divisor bound τ(n) ≤ n^δ for large n](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.html#TauCeti.eventually_card_divisors_le_rpow). Whether their exact forms match the README's contracts is not established here.
- **The criterion and certificate (Layers 5–6).** These wait on Layers 3 and 4 and on §0.3. The ramified merging input to the certificate is now available.
