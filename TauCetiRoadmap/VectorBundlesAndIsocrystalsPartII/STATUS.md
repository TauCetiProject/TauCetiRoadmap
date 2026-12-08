<!--tauceti-status:v1 {"roadmap":"VectorBundlesAndIsocrystalsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"full faithfulness, analyticity, the abelian category, finite-length periods, scalar rigidity, density, most period Hom, the fundamental theorem","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the sympathetic disc, its perfectoid cover and descent, additive lifts, and the class Ext1_TVS(V1, V1) = C","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"fabe823f6ee24ea5ed3a1afce75796151037ae7008621083b62dfd3867432dba","roadmap":"VectorBundlesAndIsocrystalsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: VectorBundlesAndIsocrystalsPartII

This file documents the status of the VectorBundlesAndIsocrystalsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at two isolated points. In Layer 0 the strict Banach Galois category (§0.1) is complete, and almost `ℂ_p`-representations (§0.4) are defined with their basic presentation calculus. In Layer 3 the bounded-denominator lemma (§3.5) is proved. None of the roadmap's main theorems has landed: not Fontaine's full faithfulness, not the fundamental theorem, not the abelian category or the duality, and not the perfectoid disc class. Layers 1, 2, 4, 5 and 6 have not begun.

### Named results

- **The strict exact structure on Banach representations** — for any topological monoid over a complete normed field, the conflations are exactly the algebraically exact sequences. By the open mapping theorem, inflations are closed embeddings and deflations are open quotient maps ([`TauCeti.BanachRep.exactStructure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BanachRep/Exact.html#TauCeti.BanachRep.exactStructure)).
- **Additivity of height for almost isomorphisms** — almost isomorphisms compose, and the height of a composite is the sum of the heights. This is the bookkeeping behind the height of an almost `ℂ_p`-representation ([`TauCeti.BanachRep.AlmostIso.height_trans`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BanachRep/AlmostIso.html#TauCeti.BanachRep.AlmostIso.height_trans)).
- **Vanishing between distinct Tate twists** — for `K` finite over `ℚ_p`, every continuous `ℚ_p`-linear `G_K`-equivariant map `ℂ_p(i) → ℂ_p(j)` with `i ≠ j` is zero ([`TauCeti.padicComplexTateTwist_hom_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/EquivariantHom.html#TauCeti.padicComplexTateTwist_hom_eq_zero)).
- **Non-splitting of the `log χ` extension** — for finite `K/ℚ_p`, the extension `0 → ℚ_p → E(log χ) → ℚ_p → 0` is a conflation with no equivariant splitting. So the exact structure is not made of split sequences only ([`TauCeti.not_nonempty_splitting_characterExtensionShortComplex_padicAlgClLogCyclotomicCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/LogCyclotomicExtension.html#TauCeti.not_nonempty_splitting_characterExtensionShortComplex_padicAlgClLogCyclotomicCharacter)).
- **Bounded denominators for additive analytic 2-cocycles** — suppose an additive 2-cocycle has coefficients in a normed `ℚ_p`-space, of norm at most `M` and tending to zero. Then it is the coboundary of a series with no linear term whose coefficients have norm at most `pM`. Over `ℂ_p`, a cocycle in `O_C{Y, Z}` has a primitive in `p⁻¹O_C{X}` ([`TauCeti.IsAddCocycleCoeff.exists_addCoboundaryCoeff_eq_of_norm_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/AddCocycle/Padic.html#TauCeti.IsAddCocycleCoeff.exists_addCoboundaryCoeff_eq_of_norm_le)).

### Notable definitions and infrastructure

- **Almost `ℂ_p`-representations** — the full subcategory of Banach `G_K`-representations almost isomorphic to some `ℂ_p^d`. It is closed under almost isomorphism and contains every finite-dimensional representation. The test presentations compute `ℚ_p` as height 1 and `ℂ_p/ℚ_p` as dimension 1 and height −1 ([`TauCeti.AlmostCRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/AlmostCRep.html#TauCeti.AlmostCRep)).
- **Continuous semilinear representations** — the roadmap's `SemilinearRep`, with Tate twists by characters, direct sums, kernels and images, and the forgetful passage to linear representations. Full faithfulness (§0.2) and the fundamental theorem (§0.10) will be stated in these terms ([`TauCeti.SemilinearRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/SemilinearRep.html#TauCeti.SemilinearRep)).
- **Finite-dimensional Banach representations** — they are equivalent to continuous finite-dimensional representations, and they are closed under extensions inside Banach representations. This is §0.1's full subcategory closed under conflations ([`TauCeti.BanachRep.isExtensionClosed_isFiniteDimensional`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BanachRep/FiniteDimensional.html#TauCeti.BanachRep.isExtensionClosed_isFiniteDimensional)).

### Roadmap coverage

**Layer 0** is partial. §0.1 is done, including its checks: the zero object, the `log χ` conflation, and the `c₀` diagonal injection that is a monomorphism but not an inflation. §0.4 has its definition and the almost-isomorphism calculus. Independence of the presentation belongs to §0.5. Of §0.9, only the vanishing between distinct twists is proved, and only for finite `K`, whereas the roadmap states §0.9 over a general base. §§0.2, 0.3, 0.5–0.8 and 0.10 are untouched. **Layer 3** is partial: §3.5 is done, in the vector-valued form that Layer 4 needs. §§3.1–3.4 and 3.6–3.8 are untouched. **Layers 1, 2, 4, 5 and 6** are untouched.

## The frontier

- **Fontaine full faithfulness (§0.2)** — prove that continuous equivariant maps between finite-dimensional semilinear `ℂ_p`-representations are `ℂ_p`-linear, and the analogue for finite-length `B_dR⁺`-representations. `SemilinearRep` is ready. The roadmap's route needs Sen theory from PadicHodgeTheory §4.4.
- **Scalar endomorphisms and the period Hom table (§§0.7–0.9)** — show that the equivariant endomorphisms of `ℂ_p` are `K` for a general base, prove the density of `K̄` in `B_dR⁺`, and compute Hom into the truncated periods. The twist-vanishing result covers only the `j ≠ 0` case of §0.9(1), and only for finite `K`.
- **The fundamental theorem for an extension of a `ℂ_p`-line (§0.10)** — the strict extensions it quantifies over now exist. It also needs §0.2, §0.3's analytic realization and the parent roadmap's Layer 5 Banach–Colmez theory.
- **The abelian category of almost `ℂ_p`-representations (§0.5)** — show that dimension and height do not depend on the presentation and are additive. The almost-isomorphism calculus is in place, but this waits on §0.3 and §0.10.
- **The perfectoid disc class (§§3.1–3.7)** — build the sympathetic disc, its perfectoid cover and normed descent. With §3.5 done, the additive lifts of §3.6 and the identification `Ext¹_TVS(V₁, V₁) ≅ C` follow. Layer 3 also depends on Layer 2's TVS category, which has not begun.
