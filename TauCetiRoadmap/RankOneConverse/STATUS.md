<!--tauceti-status:v1 {"roadmap":"RankOneConverse","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"apply the abstract restriction theorem to the residual representation over G_K (needs nontrivial residual unipotent inertia); the Heegner normalization","state":"partial"},{"id":"Layer 1","remaining":"arithmetic rank one (§1.2), the semilocal image (§1.3), and the §1.4 kernel comparison on actual Galois cohomology","state":"partial"},{"id":"Layer 2","remaining":"the anticyclotomic Selmer module (§2.1), reverse divisibility (§2.2), finite-error control (§2.3); only the commutative algebra of §2.4 exists","state":"partial"},{"id":"Layer 3","remaining":"Theorem B","state":"untouched"},{"id":"Layer 4","remaining":"the Bump–Friedberg–Hoffstein nonvanishing theorem of §4.1 (D₀ selection is done), the auxiliary Heegner field (§4.2), and Theorems A and A′","state":"partial"},{"id":"Layer 5","remaining":"the Selmer-line criterion of §5.1 beyond its local torsion step, the residually ramified prime (§5.2), and Theorem C","state":"partial"},{"id":"Layer 6","remaining":"Theorem E","state":"untouched"}],"readme_sha":"84a0bcc16afe2425b579e2308d718c199952f340a8e3e25e73c7235b7f48e02a","roadmap":"RankOneConverse","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: RankOneConverse

This file documents the status of the RankOneConverse roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only foundations exist. Layers 0, 1, 2, 4 and 5 each have some supporting results. Nothing arithmetic is in place yet: no Galois representation of f, no Bloch–Kato Selmer group and no Heegner input. Layers 3 and 6 are untouched, and none of Theorems A, A′, B, C or E exists.

### Named results

- **Skinner's Lemma 2.3.2, abstract form**: take two localization maps exchanged by a conjugation that swaps their finite subspaces. If the finite image is one-dimensional, [the two one-sided kernels coincide](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one). If the finite Selmer subspace is also a line, [both maps are injective](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.injective_and_injective_of_finrank_comap_prod_eq_one).
- **Irreducibility on a normal subgroup through a unipotent element**: [a two-dimensional irreducible representation stays irreducible on a normal subgroup](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/UnipotentRestriction.html#Representation.IsIrreducible.comp_subtype_of_isNilpotent_sub_one) when the subgroup contains an invertible power of an element acting by a nontrivial unipotent. This is the group theory of Skinner's Lemma 2.8.1.
- **Positive-rank coinvariants from an augmentation divisor**: over O⟦X⟧ with O a noetherian domain, a finitely generated module has [coinvariants of positive O-rank](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Coinvariants.html#TauCeti.Iwasawa.rank_quotSMulTop_X_pos_iff) exactly when it has positive rank or its characteristic ideal lies in (X). This is the algebraic step of §2.4.
- **p-primary torsion at good reduction**: for an elliptic curve over ℚ_p with good reduction and p odd, [every point of p-power order is killed by p](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/HasseTorsion.html#WeierstrassCurve.Affine.Point.primaryComponent_eq_torsionBy_padic). It combines injective reduction with the Hasse bound, and is the local step of §5.1.
- **Uniqueness of the primitive quadratic twist**: by strong multiplicity one across levels, [a newform has at most one primitive quadratic twist by a given discriminant](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.IsPrimitiveQuadraticTwist.exists_level_eq_and_χ_eq_and_coe_eq).

### Notable definitions and infrastructure

- **The rank-one localization condition**: [`IsRankOneLocalization`](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.IsRankOneLocalization) abstracts hypothesis B(e) of Theorem B as a one-dimensional source with an injective map.
- **The primitive quadratic twist**: [`IsPrimitiveQuadraticTwist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.IsPrimitiveQuadraticTwist) names the twist of a newform by χ_D through its coefficients at good primes, and it [is always realized](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.exists_isPrimitiveQuadraticTwist). This makes the Bump–Friedberg–Hoffstein theorem of §4.1 statable on actual newforms.
- **Discriminants with prescribed local square classes**: [infinitely many negative fundamental discriminants](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/LocalSquareClass.html#TauCeti.Multiquadratic.infinite_isFundamentalDiscr_neg_mod_eight_eq_one_isSquare_div) have 2 and a given finite set of primes split, with prescribed square classes at another finite set. This supplies the first discriminant D₀ of §4.1.

### Roadmap coverage

Layers 0, 1, 2, 4 and 5 are partial, each with only abstract or local input. Layers 3 and 6 are untouched.

- **Layer 0** has the group theory of §0.1. Its application over G_K and the Heegner normalization are missing.
- **Layer 1** has §1.1 and the abstract kernel comparison of §1.4. It lacks arithmetic rank one (§1.2), the semilocal image (§1.3) and the kernels on actual cohomology.
- **Layer 2** has only the commutative algebra of §2.4, together with [flat base change of the characteristic ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/BaseChange.html#TauCeti.Iwasawa.charIdeal_baseChange). The Selmer module X_∞ of §2.1, the reverse divisibility of §2.2 and the control theorem of §2.3 are missing.
- **Layer 4** has the twist predicate of §4.1 and the selection of D₀. The nonvanishing theorem itself is missing, and so are §§4.2–4.4.
- **Layer 5** has the local torsion step of §5.1. The Selmer-line criterion, the residually ramified prime of §5.2 and Theorem C are missing.
- **Layers 3 and 6**: a search of the tree finds no Bloch–Kato Selmer group, no Heegner point of a newform, no Cassels–Tate pairing, and neither Theorem B nor Theorem E.

## The frontier

- **The Bump–Friedberg–Hoffstein twist theorem (§4.1)**: the twist predicate and D₀ exist. What remains is to show that infinitely many admissible δ give twists of analytic rank 0, and infinitely many others give rank 1. It needs the metaplectic double-series inputs of MetaplecticAutomorphicForms §§8.85–8.87.
- **The Selmer-line criterion (§5.1)**: the local bound E(ℚ_p)[p^∞] = E(ℚ_p)[p] is proved, and the tree has the m-descent sequence and the Shafarevich–Tate group. What remains is to exclude a finite cyclic p^∞-Selmer group by a perfect alternating Cassels–Tate pairing, which the tree does not have, and then to apply the rational Kummer comparison.
- **The residually ramified prime (§5.2)**: the endpoint [dim S₂(Γ₀(2)) = 0](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Complex/ModularForms/CongruenceSubgroups/Dimension.html#TauCeti.Examples.Dimension.finrank_cuspForm_Gamma0_two_two) is in the tree. Weight-two level lowering from SerreWeightAndLevelOptimisation is still needed to reach it.
- **The augmentation obstruction (§2.4)**: the algebra is ready. What remains is the anticyclotomic dual Selmer module X_∞ (§2.1), finite-error control (§2.3) and the reverse divisibility (§2.2). The divisibility waits on Wan's divisibility from AutomorphicCongruences.
- **Irreducibility after restriction (§0.1)**: apply the abstract restriction theorem with n = 2 and an inertia element at the nonsplit prime q. It needs the residual carrier with nontrivial unipotent inertia from AutomorphicGaloisRepresentations.
