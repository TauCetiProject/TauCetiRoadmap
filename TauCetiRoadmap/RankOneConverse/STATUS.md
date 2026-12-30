<!--tauceti-status:v1 {"roadmap":"RankOneConverse","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"apply the Galois restriction theorem to the residual representation of f over G_K (needs its nontrivial unipotent inertia at q); the Heegner normalization","state":"partial"},{"id":"Layer 1","remaining":"arithmetic rank one (§1.2), the semilocal image (§1.3), and the §1.4 kernel comparison on actual Galois cohomology","state":"partial"},{"id":"Layer 2","remaining":"the anticyclotomic Selmer module (§2.1), reverse divisibility (§2.2), finite-error control (§2.3); only the commutative algebra of §2.4 exists","state":"partial"},{"id":"Layer 3","remaining":"Theorem B","state":"untouched"},{"id":"Layer 4","remaining":"the Bump–Friedberg–Hoffstein nonvanishing theorem of §4.1 (D₀ selection is done), the auxiliary Heegner field (§4.2), and Theorems A and A′","state":"partial"},{"id":"Layer 5","remaining":"the Selmer-line criterion of §5.1 beyond its local torsion step, the residually ramified prime (§5.2), and Theorem C","state":"partial"},{"id":"Layer 6","remaining":"Theorem E","state":"untouched"}],"readme_sha":"4b4ad78c33f62474cb44eb5b3d8349ef31e08fcb33833aae988437460511f33f","roadmap":"RankOneConverse","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: RankOneConverse

This file documents the status of the RankOneConverse roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only foundations exist, in Layers 0, 1, 2, 4 and 5. Nothing arithmetic attached to f is in place: no Galois representation of f, no Bloch–Kato Selmer group, no Heegner point. Layers 3 and 6 are untouched, and none of Theorems A, A′, B, C or E exists.

### Named results

- **Absolute irreducibility after restriction, Galois form (Skinner's Lemma 2.8.1)** — take a continuous irreducible plane representation that is ramified at a place where inertia acts unipotently. Then [it stays absolutely irreducible on the absolute Galois group of any finite normal extension](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Irreducibility/Unipotent.html#TauCeti.ContinuousRep.isAbsolutelyIrreducible_comp_absoluteGaloisGroupExtend_of_ramified) whose degree is invertible in the coefficients. It rests on the [abstract group-theoretic version](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Absolute/Unipotent.html#Representation.IsIrreducible.isAbsolutelyIrreducible_comp_of_isNilpotent_sub_one).
- **Skinner's Lemma 2.3.2, abstract form** — take two localization maps exchanged by a conjugation that swaps their finite subspaces. If the finite image is a line, [the two one-sided kernels coincide](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one). If the finite Selmer subspace is also a line, [both maps are injective](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.injective_and_injective_of_finrank_comap_prod_eq_one).
- **Positive-rank coinvariants from an augmentation divisor** — over O⟦X⟧ with O a noetherian domain, a finitely generated module has [coinvariants of positive O-rank](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Coinvariants.html#TauCeti.Iwasawa.rank_quotSMulTop_X_pos_iff) exactly when it has positive rank or its characteristic ideal lies in (X).
- **p-primary torsion at good reduction** — for an elliptic curve over ℚ_p with good reduction and p odd, [every point of p-power order is killed by p](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/HasseTorsion.html#WeierstrassCurve.Affine.Point.primaryComponent_eq_torsionBy_padic). This is the local step of §5.1.
- **Uniqueness of the primitive quadratic twist** — by strong multiplicity one across levels, [a newform has at most one primitive quadratic twist by a given discriminant](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.IsPrimitiveQuadraticTwist.exists_level_eq_and_χ_eq_and_coe_eq).

### Notable definitions and infrastructure

- **The rank-one localization condition**: [`IsRankOneLocalization`](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.IsRankOneLocalization) abstracts hypothesis B(e) of Theorem B: a one-dimensional source with an injective map.
- **The primitive quadratic twist**: [`IsPrimitiveQuadraticTwist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.IsPrimitiveQuadraticTwist) names the twist of a newform by χ_D through its coefficients at good primes, and such a twist [always exists](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.exists_isPrimitiveQuadraticTwist). This makes §4.1 statable for actual newforms.
- **Discriminants with prescribed local square classes**: there are [infinitely many negative fundamental discriminants](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/LocalSquareClass.html#TauCeti.Multiquadratic.infinite_isFundamentalDiscr_neg_mod_eight_eq_one_isSquare_div) in which 2 and a given finite set of primes split, with prescribed square classes on another finite set. This supplies the first discriminant D₀ of §4.1.

### Roadmap coverage

Layers 0, 1, 2, 4 and 5 are partial. Layers 3 and 6 are untouched.

- **Layer 0** has §0.1 as a theorem about continuous Galois representations, with ramification and unipotent inertia as hypotheses. The instance for the residual representation of f over G_K and the Heegner normalization are missing.
- **Layer 1** has §1.1 and the abstract kernel comparison of §1.4. Arithmetic rank one (§1.2), the semilocal image (§1.3) and the kernels on actual cohomology are missing.
- **Layer 2** has only the commutative algebra of §2.4, together with [flat base change of the characteristic ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/BaseChange.html#TauCeti.Iwasawa.charIdeal_baseChange). The Selmer module X_∞ (§2.1), reverse divisibility (§2.2) and control (§2.3) are missing.
- **Layer 4** has the twist predicate and the choice of D₀ for §4.1. The nonvanishing theorem and §§4.2–4.4 are missing.
- **Layer 5** has the local torsion step of §5.1. The Selmer-line criterion, the residually ramified prime (§5.2) and Theorem C are missing.
- **Layers 3 and 6**: a search of the tree finds no Bloch–Kato Selmer group, no Heegner point of a newform and no Cassels–Tate pairing. Neither Theorem B nor Theorem E is there.

## The frontier

- **Irreducibility over G_K for f (§0.1)**: the Galois theorem is ready. Apply it with K quadratic, using an inertia element at the odd nonsplit prime q. This needs the residual representation of f with nontrivial unipotent inertia at q, from AutomorphicGaloisRepresentations §§4.1 and 6.2–6.4.
- **The Bump–Friedberg–Hoffstein twist theorem (§4.1)**: the twist predicate and D₀ exist. What remains is to show that infinitely many admissible δ give twists of analytic rank 0, and infinitely many others give rank 1. This needs the metaplectic double-series inputs of MetaplecticAutomorphicForms §§8.85–8.87.
- **The Selmer-line criterion (§5.1)**: the local bound E(ℚ_p)[p^∞] = E(ℚ_p)[p] is proved. A perfect alternating Cassels–Tate pairing is still needed to exclude a finite cyclic p^∞-Selmer group, and the tree has none. The rational Kummer comparison is also needed.
- **The residually ramified prime (§5.2)**: the endpoint [dim S₂(Γ₀(2)) = 0](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Complex/ModularForms/CongruenceSubgroups/Dimension.html#TauCeti.Examples.Dimension.finrank_cuspForm_Gamma0_two_two) is in the tree. Reaching it needs weight-two level lowering from SerreWeightAndLevelOptimisation.
- **The augmentation obstruction (§2.4)**: the algebra is ready. It still needs the anticyclotomic dual Selmer module X_∞ (§2.1), finite-error control (§2.3) and reverse divisibility (§2.2), which waits on Wan's divisibility from AutomorphicCongruences.
