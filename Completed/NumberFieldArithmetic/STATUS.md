<!--tauceti-status:v1 {"roadmap":"NumberFieldArithmetic","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"07b55372802e2abd1007cb53a7dd16e60d01b7039e723cecfc22bc1da789c7b2","roadmap":"NumberFieldArithmetic","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: NumberFieldArithmetic

This file documents the status of the NumberFieldArithmetic roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's milestones are proved, from the splitting dictionary to the worked invariant suite. The splitting dictionary also holds over general Dedekind and integrally closed bases, and its order formulas need no separable residue extension. What remains is outside the README's scope: units above rank one, rank-one quartic fields, and anything that belongs to class field theory or Chebotarev.

### Named results

- **Dedekind's theorem** — when `minpoly ℤ θ` is squarefree modulo `p`, the degrees of its irreducible factors modulo `p` are the cycle lengths of a Frobenius above `p` acting on the roots ([`factorizationType_eq_cycleType_isArithFrobAt`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/Frobenius/CycleType.html#TauCeti.NumberField.factorizationType_eq_cycleType_isArithFrobAt)).
- **The semi-local decomposition** — `K_v ⊗[K] L` is the product of the completions `L_w` over the places above `v`, so the local degrees, each equal to `e·f`, add up to `[L : K]` ([`finrank_adicCompletion`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/RingTheory/DedekindDomain/AdicValuation/LocalDegree.html#IsDedekindDomain.HeightOneSpectrum.finrank_adicCompletion)).
- **Hilbert's different formula** — for `L/K` Galois, the exponent of `w` in the different is `Σ_{i ≥ 0} (#G_i − 1)` over the global ramification groups ([`multiplicity_differentIdeal_eq_finsum_card_ramificationGroup_sub_one`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Exponent.html#IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_eq_finsum_card_ramificationGroup_sub_one)).
- **The discriminant of a fixed field from double cosets** — the exponent of `𝔭` in the relative discriminant of `L^H` is a sum, over `H \ G / D`, of indices and ramification-group counts ([`multiplicity_relDiscr_fixedField_eq_sum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/FixedField.html#TauCeti.NumberField.multiplicity_relDiscr_fixedField_eq_sum)).
- **Soundness of unit elimination** — in rank one, a unit that expands at a real place generates the units modulo torsion once every smaller candidate has been eliminated ([`UnitCandidateEliminationCertificate.sound`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/Units/Elimination/Basic.html#TauCeti.NumberField.Units.UnitCandidateEliminationCertificate.sound)). This certifies the golden ratio as the fundamental unit of `ℚ(√5)`, and `θ² − θ` as the fundamental unit of the `−23` cubic.

### Notable definitions and infrastructure

- **The double-coset law over a general base** ([`doubleCosetQuotientEquivPrimesOverOfIsIntegralClosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/RamificationInertia/DoubleCoset/IntegralClosure.html#Ideal.doubleCosetQuotientEquivPrimesOverOfIsIntegralClosure)): this indexes the primes of a non-Galois subextension by `H \ G / D` over any integrally closed base. The compositum and Galois-closure splitting criteria rest on it.
- **The relative discriminant and its ramified support** ([`relDiscr`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/RingTheory/DedekindDomain/Discriminant/Basic.html#TauCeti.relDiscr)): the relative norm of the different. Its prime divisors are exactly the ramified primes, and they lie in the support of every admissible modulus of an abelian extension, so class field theory can use this ideal directly. For `L/K` Galois its coefficient at `v` is read off a single completion ([`multiplicity_relDiscr_eq_index_mul_discriminantExponent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalGlobal/Discriminant.html#IsDedekindDomain.HeightOneSpectrum.multiplicity_relDiscr_eq_index_mul_discriminantExponent)).
- **The ideal-theoretic Artin map** ([`artinHomAway`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/ArtinMap.html#TauCeti.NumberFieldArithmetic.artinHomAway)): for abelian `L/K`, this homomorphism on the fractional ideals away from the ramified primes sends each prime to its Frobenius, and those values determine it.

### Roadmap coverage

**Layers 1 to 8 are done.** Layer 1 also holds over Dedekind and integrally closed bases, and in its Hilbert theory the inertia group has order `e` times the inseparable residue degree, so no residue separability is needed. Layer 3 includes the polynomial-side corollary for arbitrary monic `f`. The page coverage map of 8.2 is an accounting table in the README, with no formal statement attached. The unit-rank, torsion-order and signature entries of that table come from Mathlib. Tau Ceti now adds companions to them: in a field with a real place the torsion units are `±1` ([`torsion_eq_one_or_neg_one_of_isSemireal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Basic.html#TauCeti.NumberField.Units.torsion_eq_one_or_neg_one_of_isSemireal)), and the number of complex places is even exactly when the discriminant is positive.

## The frontier

- **Rank-one quartic fields**: the polynomial certificate needs prime degree, so a field such as `ℚ(ζ₈)` is outside it. The README excludes this case, so extending the certificate would be new work, not a missing milestone.
- **The class number of Dedekind's field**: the README deliberately claims no value. The proved Minkowski thresholds give class number one only for cubic fields with `|disc| ≤ 49` ([`isPrincipalIdealRing_of_finrank_eq_three_of_natAbs_discr_le_forty_nine`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/SmallDiscriminant.html#TauCeti.NumberField.isPrincipalIdealRing_of_finrank_eq_three_of_natAbs_discr_le_forty_nine)). That is far below `503`, so a value for Dedekind's field would need a full certificate with explicit generators.
- **The converse of the common-index-divisor obstruction**: the README cites Hensel's criterion, that the common index divisors are exactly the primes whose splitting type cannot be realised modulo `p`, and puts its proof out of scope.
- **Downstream consumers**: the Artin map, the ramified support and Dedekind's theorem are stable inputs for the class field theory and Chebotarev roadmaps. The density of split primes belongs to Chebotarev, not here.
