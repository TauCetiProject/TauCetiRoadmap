<!--tauceti-status:v1 {"roadmap":"LocalFieldsRamification","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1 the residue field of Q_p identified with ZMod p via PadicInt.toZMod; 0.3 the dyadic square-class count stated as 2^(N+2)","state":"partial"},{"id":"Layer 1","remaining":"the lower-break list, Sen's congruence pow_succ_dvd_lowerIndex_sub, and the Herbrand formula for upper breaks","state":"untouched"},{"id":"Layer 2","state":"done"}],"readme_sha":"d46bcfea7ebfa7f6ac32503be52613e6bc5650d926611aad3b71699f457bf9be","roadmap":"LocalFieldsRamification","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: LocalFieldsRamification

This file documents the status of the LocalFieldsRamification roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory of local fields is proved, up through Iwasawa's presentation of the tame quotient, Herbrand's theorem and the Hasse–Arf theorem. The README now asks only for what remains. Layer 2 (Hasse–Arf) is done. In Layer 0, two of the three complements are each one short step from done. Layer 1, which covers the lower breaks of cyclic p-power extensions and Sen's congruence, has not begun.

### Named results

- **The Hasse–Arf theorem**: every upper ramification break of a finite abelian extension of local fields is an integer ([`hasseArf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/Abelian.html#TauCeti.LocalFieldsRamification.hasseArf)). The proof [detects each break in a cyclic subextension](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/CyclicReduction.html#TauCeti.LocalFieldsRamification.upperJump_iff_exists_isCyclic_intermediateField) and then handles [cyclic extensions of prime-power degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/CyclicPGroup.html#TauCeti.LocalFieldsRamification.UpperJump.exists_eq_intCast_of_isPGroup).
- **Iwasawa's theorem**: the tame quotient G_K/P_K is isomorphic as a topological group to the profinite group ⟨σ, τ | στσ⁻¹ = τ^q⟩. The isomorphism is fixed by an arithmetic Frobenius lift and a tame inertia generator ([`nonempty_continuousMulEquiv_iwasawaGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Presentation.html#TauCeti.nonempty_continuousMulEquiv_iwasawaGroup)).
- **Herbrand's theorem**: for a normal subgroup H, restriction carries G^v onto (G/H)^v in the upper numbering ([`map_restrictNormalHom_upperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/UpperQuotient.html#TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup)). The lower numbering does not have this property.
- **The structure of tame inertia**: the tame character gives I_K/P_K ≅ Ẑ^{(p')}(1). This isomorphism does not depend on the uniformizer, and it is equivariant for G_K ([`quotientWildInertiaSubgroupEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Character.html#TauCeti.quotientWildInertiaSubgroupEquiv)).
- **The Galois group of the maximal unramified extension is Ẑ**, with arithmetic Frobenius as its canonical generator ([`maximalUnramifiedGaloisGroupEquivZHat`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/ZHat.html#TauCeti.maximalUnramifiedGaloisGroupEquivZHat)).

### Notable definitions and infrastructure

- **Valuations on algebraic extensions.** The spectral norm makes any algebraic extension of K, finite or not, a [normed field](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AlgebraicExtension/Basic.html#TauCeti.algebraicExtensionNormedField) whose valuation is unique and Galois-stable. This lets K^alg, K^ur and K^t be treated directly as valued fields.
- **Graded quotients in the residue field.** The positive graded pieces G_i/G_{i+1} of the lower filtration [embed into the residue field](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.ramificationGroupGradedToResidueField_injective) and are [p-groups](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.isPGroup_ramificationGroupGraded). Layer 1 needs these facts to show that each drop in a cyclic p-power extension has order exactly p.
- **Worked dyadic examples.** The lower and upper filtrations, Herbrand functions and different exponents of ℚ₂(√2), ℚ₂(i) and ℚ₂(ζ₈) are computed. For example, ℚ₂(ζ₈) has upper breaks [1 and 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/WorkedExamples/CyclotomicEight/Herbrand.html#TauCeti.DyadicCyclotomicEight.upperRamificationGroup_eq). The README's statements are checked against these examples.

### Roadmap coverage

**Layer 2 is done.** Its detection, reduction and Hasse–Arf steps are all theorems of the library, and the layer states no target of its own.

**Layer 0 is partial.**
- *0.2 is done:* the unshifted norm inclusion N(U(L,i)) ⊆ U(K,⌊φ(i)⌋) is proved ([`map_normUnits_unitFiltration_le_floor_herbrand`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Herbrand.html#TauCeti.map_normUnits_unitFiltration_le_floor_herbrand)).
- *0.1 is half done:* the congruence half is proved, since the principal units 1 + p^n ℤ_p are [exactly U(ℚ_p, n)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/UnitFiltration.html#TauCeti.map_unitsPrincipal_eq_unitFiltration), depth zero included. The residue field of ℚ_p is still not identified with ZMod p. The tree index records its cardinality and characteristic, and gives such identifications for other fields, but not for 𝓀[ℚ_p].
- *0.3 is one step short:* for a finite K/ℚ₂ the library counts [4·#𝓀[K]^{e(K/ℚ₂)} square classes](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/SquareClass.html#TauCeti.card_squareClasses_dyadic). It also has a degree form relative to any base. What is missing is the README's form 2^{N+2}.

**Layer 1 is untouched.** The tree index contains no lower-break list, no Sen's congruence and no formula for the upper breaks. It has only general lower-break API and the inputs the README names.

## The frontier

- **Dyadic square classes over ℚ₂ (0.3).** Rewrite #𝓀[K]^{e} as 2^{ef} = 2^N in the dyadic count and state #(Kˣ/(Kˣ)²) = 2^{N+2}. Everything this needs is already in the library.
- **The residue field of ℚ_p (0.1).** Identify 𝓀[ℚ_p] with ZMod p, so that the residue of x is `PadicInt.toZMod` applied to its image in ℤ_p.
- **The lower-break list (1.1).** For a totally ramified cyclic extension of degree pʳ, show that the breaks are the c_{p^j}, that they strictly increase, and that G_{b_j} = ⟨σ^{p^j}⟩. The [tame-order bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/UnitFiltration/RamificationGroup.html#TauCeti.card_ramificationGroupGraded_zero_dvd_card_residueField_sub_one) and the residue-field embedding of the graded pieces are already available.
- **Sen's congruence (1.2).** Prove p^{j+1} ∣ b_{j+1} − b_j, the roadmap's end theorem `pow_succ_dvd_lowerIndex_sub`. It needs 1.1 and Sen's induction on elements α_k of valuation k.
- **Explicit upper breaks (1.3).** Prove u_j = b₀ + Σ (b_{a+1} − b_a)/p^{a+1}. The slopes come from 1.1. Integrality alone already follows from the library's Hasse–Arf theorem for cyclic p-groups.
