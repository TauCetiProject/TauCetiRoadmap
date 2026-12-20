<!--tauceti-status:v1 {"roadmap":"LocalFieldsRamification","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1 the residue-field identification of Q_p with ZMod p via PadicInt.toZMod; 0.3 the dyadic square-class count in degree form 2^(N+2)","state":"partial"},{"id":"Layer 1","remaining":"the lower-break list, Sen's congruence pow_succ_dvd_lowerIndex_sub, and the Herbrand formula for upper breaks","state":"untouched"},{"id":"Layer 2","state":"done"}],"readme_sha":"d46bcfea7ebfa7f6ac32503be52613e6bc5650d926611aad3b71699f457bf9be","roadmap":"LocalFieldsRamification","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: LocalFieldsRamification

This file documents the status of the LocalFieldsRamification roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory of local fields is proved, up to and including Iwasawa's presentation of the tame quotient, Herbrand's theorem and the Hasse–Arf theorem. The README now asks only for what remains. Of its three layers, Layer 2 (Hasse–Arf) is done and Layer 0's complements are mostly done. Layer 1, the lower breaks of cyclic p-power extensions and Sen's congruence, has not begun.

### Named results

- **The Hasse–Arf theorem** — every upper ramification break of a finite abelian extension of local fields is an integer ([`hasseArf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/Abelian.html#TauCeti.LocalFieldsRamification.hasseArf)). The proof [detects each break in a cyclic subextension](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/CyclicReduction.html#TauCeti.LocalFieldsRamification.upperJump_iff_exists_isCyclic_intermediateField) and then treats [cyclic extensions of prime-power degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/CyclicPGroup.html#TauCeti.LocalFieldsRamification.UpperJump.exists_eq_intCast_of_isPGroup).
- **Iwasawa's theorem** — the tame quotient G_K/P_K is isomorphic as a topological group to the profinite group ⟨σ, τ | στσ⁻¹ = τ^q⟩, through an isomorphism fixed by an arithmetic Frobenius lift and a tame inertia generator ([`nonempty_continuousMulEquiv_iwasawaGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Presentation.html#TauCeti.nonempty_continuousMulEquiv_iwasawaGroup)).
- **Herbrand's theorem** — for a normal subgroup H, restriction carries G^v onto (G/H)^v in the upper numbering ([`map_restrictNormalHom_upperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/UpperQuotient.html#TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup)). The lower numbering does not have this property.
- **The structure of tame inertia** — the tame character gives I_K/P_K ≅ Ẑ^{(p')}(1), independently of the uniformizer and equivariantly for G_K ([`quotientWildInertiaSubgroupEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Character.html#TauCeti.quotientWildInertiaSubgroupEquiv)).
- **The Galois group of the maximal unramified extension is Ẑ** — with arithmetic Frobenius as the canonical generator ([`maximalUnramifiedGaloisGroupEquivZHat`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/ZHat.html#TauCeti.maximalUnramifiedGaloisGroupEquivZHat)).

### Notable definitions and infrastructure

- **Valuations on algebraic extensions.** The spectral norm makes any algebraic extension of K, finite or not, a [normed field](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AlgebraicExtension/Basic.html#TauCeti.algebraicExtensionNormedField) whose valuation is unique and Galois-stable. This is how K^alg, K^ur and K^t are treated directly as valued fields.
- **Graded quotients in the residue field.** The positive graded pieces G_i/G_{i+1} of the lower filtration [embed into the residue field](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.ramificationGroupGradedToResidueField_injective). This is the input Layer 1 needs to show that each drop in a cyclic p-power extension has order exactly p.
- **Worked dyadic examples.** ℚ₂(√2), ℚ₂(i) and ℚ₂(ζ₈) have their lower and upper filtrations, Herbrand functions and different exponents computed. For example, ℚ₂(ζ₈) has upper breaks [1 and 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/WorkedExamples/CyclotomicEight/Herbrand.html#TauCeti.DyadicCyclotomicEight.upperRamificationGroup_eq). These are the Checks that the README's statements are tested against.

### Roadmap coverage

**Layer 2 is done.** Its detection, reduction and Hasse–Arf steps are all theorems of the library, and the layer states no target of its own. **Layer 0 is partial.** The unshifted norm inclusion N(U(L,i)) ⊆ U(K,⌊φ(i)⌋) of 0.2 is proved ([`map_normUnits_unitFiltration_le_floor_herbrand`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Herbrand.html#TauCeti.map_normUnits_unitFiltration_le_floor_herbrand)). The congruence half of 0.1 is in the library, though earlier reports missed it. The principal units 1 + p^n ℤ_p are [exactly U(ℚ_p, n)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/UnitFiltration.html#TauCeti.map_unitsPrincipal_eq_unitFiltration), including depth zero, and membership in them is [the congruence u ≡ 1 mod p^n](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PrincipalUnits.html#TauCeti.mem_unitsPrincipal_iff). What 0.1 still lacks is the identification of the residue field of ℚ_p with ZMod p. For 0.3, the dyadic square-class count exists only as [4·q^{v_K(2)}](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/PowerSubgroup/Basic.html#TauCeti.card_squareClasses), not in the degree form 2^{N+2}. **Layer 1 is untouched.** The lower-break list, Sen's congruence and the formula for the upper breaks are all still missing, but the inputs the README names for them are in the library.

## The frontier

- **Dyadic square classes in degree form (0.3)** — rewrite 4·q^e as 2^{[K:ℚ₂]+2} using e·f = [K:ℚ₂] and q = 2^f. All the ingredients are in the library.
- **The residue field of ℚ_p (0.1)** — identify 𝓀[ℚ_p] with ZMod p so that the residue of x is `PadicInt.toZMod` of its image in ℤ_p. The congruence form of the unit filtration is already proved.
- **The lower-break list (1.1)** — for a totally ramified cyclic extension of degree pʳ, show that the breaks are the c_{p^j}, that they strictly increase, and that G_{b_j} = ⟨σ^{p^j}⟩. The [tame-order bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/UnitFiltration/RamificationGroup.html#TauCeti.card_ramificationGroupGraded_zero_dvd_card_residueField_sub_one) and the residue-field embedding are already available.
- **Sen's congruence (1.2)** — p^{j+1} ∣ b_{j+1} − b_j, the roadmap's end theorem `pow_succ_dvd_lowerIndex_sub`. It needs 1.1 and Sen's induction on elements α_k of valuation k.
- **Explicit upper breaks (1.3)** — u_j = b₀ + Σ (b_{a+1} − b_a)/p^{a+1}. This needs 1.1 for the slopes. Integrality alone already follows from the library's Hasse–Arf theorem for cyclic p-groups.
