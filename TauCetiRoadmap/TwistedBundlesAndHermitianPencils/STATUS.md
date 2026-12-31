<!--tauceti-status:v1 {"roadmap":"TwistedBundlesAndHermitianPencils","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the divisibility of numerically trivial line bundles up to a fixed power (0.1)","state":"untouched"},{"id":"Layer 1","remaining":"c₁(f^*L) form of 1.1(b) via Hilbert 90 naturality; the ℓ-adic objects H²(X, ℤ_ℓ(1)), κ and the naturality 1.2(d)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Tate-module injectivity at the generic point (3.1) and for modifications (3.2)","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"16903c7a44a5ff29bacaaf9f9be2390d5f892efe66e7d5e5a3ec9020fe73de35","roadmap":"TwistedBundlesAndHermitianPencils","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: TwistedBundlesAndHermitianPencils

This file documents the status of the TwistedBundlesAndHermitianPencils roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun in Layer 1 only. At finite level the Kummer sequence is now natural under pullback: the connecting maps, the first Chern class and the map to H²(−, 𝔾_m)[n] all commute with f^*. The ℓ-adic limit, and everything in Layers 0 and 2–5, is not started. That includes the divisibility statement of 0.1, the one headline result stated in the target file.

### Named results

- **Naturality of the Kummer connecting maps.** For n invertible on Y and any f : X → Y, pullback commutes in every degree with Hᵠ(−, 𝔾_m) → Hᵠ⁺¹(−, μ_n). This is the core of §1.1(b) ([`pullbackMuEtaleH_δ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Pullback.html#AlgebraicGeometry.Scheme.Hom.pullbackMuEtaleH_δ)).
- **Pullback of first Chern classes.** f^*c₁(L) ∈ H²(X, μ_n) is the Kummer boundary of the pullback to H¹(X, 𝔾_m) of the Hilbert 90 class of L ([`pullbackMuEtaleH_etaleFirstChernClass`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Pullback.html#AlgebraicGeometry.Scheme.Hom.pullbackMuEtaleH_etaleFirstChernClass)).
- **The second étale Kummer sequence.** For n invertible, 1 → Pic(X)/n → H²(X, μ_n) → H²(X, 𝔾_m)[n] → 1 is exact. This is the supplier statement that §1.1(a) cites, and it is present ([`etale_brauer_kummer_sequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Brauer.html#AlgebraicGeometry.Scheme.etale_brauer_kummer_sequence)). Its pullback compatibility is [`coe_etaleBrauerKummerProj_pullbackMuEtaleH`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Pullback.html#AlgebraicGeometry.Scheme.Hom.coe_etaleBrauerKummerProj_pullbackMuEtaleH).
- **Kummer transitions for Chern classes.** ζ ↦ ζᵐ from μ_(mn) to μ_n sends c₁(L) to c₁(L), and the inclusion μ_n ⊂ μ_(mn) sends it to m·c₁(L). This is §1.1(c), also a supplier statement ([`map_muPowEtale_etaleFirstChernClass`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Transition.html#AlgebraicGeometry.Scheme.map_muPowEtale_etaleFirstChernClass)).

### Notable definitions and infrastructure

- **The étale first Chern class** c₁ : Pic(X) → H²(X_ét, μ_n). It is the Kummer boundary applied to the Hilbert 90 class, and every statement of Layers 2 and 5 depends on it ([`etaleFirstChernClass`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Brauer.html#AlgebraicGeometry.Scheme.etaleFirstChernClass)).
- **The comparison map f⁻¹𝔾_(m,Y) → 𝔾_(m,X)**, built as the adjoint of restriction of units, together with its restriction to μ_n. These are the canonical maps of Conventions (i), and the target file had recorded them as missing ([`smallEtalePullbackToGmEtale`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/DirectImage/MultiplicativeGroup.html#AlgebraicGeometry.Scheme.Hom.smallEtalePullbackToGmEtale)).
- **Pullback on Hᵠ(−, μ_n) and Hᵠ(−, 𝔾_m).** It respects identities and composites, and is compatible with μ_n ⊂ μ_k, with ζ ↦ ζᵐ and with μ_n ⊂ 𝔾_m. This is the f^* that every later layer uses ([`pullbackMuEtaleH`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Pullback/MultiplicativeGroup.html#AlgebraicGeometry.Scheme.Hom.pullbackMuEtaleH)).

### Roadmap coverage

**Layer 1 is partial.**
- §1.1(a) and §1.1(c) are cited supplier statements, and both are in the tree.
- §1.1(b) is proved for the connecting maps and the Brauer projection. The Chern-class clause is stated for the pulled-back Hilbert 90 class, not for c₁(f^*L).
- The ℓ-adic objects of §§1.2–1.3 are not in the index: H²(X, ℤ_ℓ(1)) as a limit over μ_(ℓⁿ), the map κ to T_ℓ H²(X, 𝔾_m), and its kernel. So §1.2(d) has not been started.

**Layers 0, 2, 3, 4 and 5 are untouched.** The index holds none of the following:
- the divisibility of numerically trivial bundles, `exists_pow_eq_pow_of_numericallyTrivial` (Layer 0);
- the curve trace, curve detection, the trace pairing and the eigen-lift (Layer 2);
- the Tate-module injectivity at the generic point (Layer 3);
- Frobenius germs, the strong property, relative classes, the bound and the exclusion statement (Layer 4);
- any deduction of Layer 5.

## The frontier

- **c₁(f^*L) in §1.1(b).** What remains is to compare Hilbert 90 with pullback of line bundles, so that the [pullback of first Chern classes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Kummer/Pullback.html#AlgebraicGeometry.Scheme.Hom.pullbackMuEtaleH_etaleFirstChernClass) reads f^*c₁(L) = c₁(f^*L). The index has no naturality statement for [`hilbert90`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Etale/Cohomology.html#AlgebraicGeometry.Scheme.hilbert90).
- **ℓ-adic naturality, §1.2(d).** This needs H²(X, ℤ_ℓ(1)) and κ, which SchemeAndStackFoundations §2.26 is to supply. Once they exist, the finite-level results above should pass to the limit levelwise.
- **Injectivity at the generic point, §3.1.** The Tate-module step is already available as [`TauCeti.TateModule.map_injective_of_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/TateModule.html#TauCeti.TateModule.map_injective_of_injective). The blocker is the cited injectivity of η^* on H²(−, 𝔾_m), from PurityForFlatCohomology §7.9(b).
- **Frobenius germs, §4.1.** The absolute Frobenius and its [naturality](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Frobenius/Basic.html#AlgebraicGeometry.Scheme.frobenius_naturality) are present. Models over finite subfields (SchemeAndStackFoundations §0.9) and the germs built from them are not.
- **Divisibility of numerically trivial bundles, §0.1.** The target statement still has no proof. It needs the Picard-scheme inputs of AlgebraicModuliForArithmeticGeometryPartII §§2.1–2.5 and the divisibility of connected commutative group schemes from GroupSchemesOverABase §4.10.
