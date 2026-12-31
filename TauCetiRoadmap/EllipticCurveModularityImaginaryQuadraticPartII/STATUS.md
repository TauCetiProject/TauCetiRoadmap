<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadraticPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Theorem 2.1, the auxiliary curve A_t modular over K when ζ₅ ∉ K, then Theorems 2.2–2.5","state":"untouched"},{"id":"Layer 3","remaining":"§3.4(iii): equivalence of unipotent inertia at a protected place with minimal ramification (LocalGaloisDeformationRings §2.3)","state":"partial"},{"id":"Layer 4","remaining":"§4.2 vanishing of H_Q with the protected dual condition L_v^⊥; §4.3 the relative presentation","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§§7.1, 7.2, 7.4, 7.5 and the Steinberg clause of §7.3","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e721a7d9a7e081cfcdb9d8a4f40724172f3103a0dab3932ce8037a1c42a4382c","roadmap":"EllipticCurveModularityImaginaryQuadraticPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: EllipticCurveModularityImaginaryQuadraticPartII

This file documents the status of the EllipticCurveModularityImaginaryQuadraticPartII roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 3 is done except for one equivalence in §3.4, and §4.1 of Layer 4 is proved. Layer 4 is otherwise open, and §7.3 is the only part of Layer 7 found. Layers 2, 5, 6 and 8 have not begun, so neither main theorem is in sight.

### Named results

- **Exceptional classes ramify at protected places.** Let `ρ̄` have image conjugate to `SL(2, 𝔽_p)` with `p` odd. A class of `H¹` of `ad⁰` that vanishes on restriction and is unramified at a protected place is zero. This is §4.1, which the README states only for five ([`MonoidHom.IsProtectedAt.eq_zero_of_explicitRes1_eq_zero_of_explicitMap1_mem_unramifiedH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Protected/ExceptionalClass.html#MonoidHom.IsProtectedAt.eq_zero_of_explicitRes1_eq_zero_of_explicitMap1_mem_unramifiedH1)).
- **The unipotent-inertia ring at a protected place is a power series ring.** Take a protected `ρ̄` on `G_K` in odd characteristic prime to `q`. Its framed deformation ring with unipotent inertia and determinant `ψ` is `Λ⟦X₀, X₁, X₂⟧`. This is §3.4 on `G_K` itself ([`MonoidHom.IsProtectedAt.exists_unipotentInertiaHomEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/UnipotentInertia/Protected.html#MonoidHom.IsProtectedAt.exists_unipotentInertiaHomEquiv)).
- **The tangent line is its own annihilator.** At a protected place with `μ_p ⊂ K`, the unramified line `L_v` is its own orthogonal under local Tate duality, and `#H¹ = (#k)²`. This is §3.5(c). Parts (a), (b) and (d) are also proved ([`MonoidHom.IsProtectedAt.firstOrderMatrix_sub_one_sq_eq_zero_iff_forall_dualityMap1_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Protected/Duality.html#MonoidHom.IsProtectedAt.firstOrderMatrix_sub_one_sq_eq_zero_iff_forall_dualityMap1_eq_zero)).
- **A unipotent subgroup sees the exceptional class of `SL₂(𝔽₅)`.** Restriction to any subgroup of order five is a bijection on `H¹` of `ad⁰`. This is §3.2, the finite-group input to §4.1 ([`TauCeti.SLTwoZModFive.map_subtype_bijective_of_natCard_eq_five`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/SpecialLinearGroup/Five.html#TauCeti.SLTwoZModFive.map_subtype_bijective_of_natCard_eq_five)).
- **Split Tate curves give protected places.** At split multiplicative reduction, `E[n]` is protected exactly when `n` does not divide the valuation of the minimal discriminant. The same holds for its dual. This is the core of §7.3 ([`WeierstrassCurve.HasSplitMultiplicativeReduction.isProtectedAt_torsionGaloisRepresentation_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Protected/SplitMultiplicative.html#WeierstrassCurve.HasSplitMultiplicativeReduction.isProtectedAt_torsionGaloisRepresentation_iff)).

### Notable definitions and infrastructure

- **Protected representations.** Inertia acts nontrivially and by unipotent elements. The surrounding API proves what §3.3 needs:
  - residual inertia is cyclic of order `p` and acts by the standard transvection;
  - protection is stable under twists, duality and restriction of ramification index prime to `p` ([`MonoidHom.IsProtectedAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Protected.html#MonoidHom.IsProtectedAt), [`MonoidHom.IsProtectedAt.comp_absoluteGaloisGroupExtend_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Protected.html#MonoidHom.IsProtectedAt.comp_absoluteGaloisGroupExtend_iff)).
- **The projection onto the Iwasawa group.** This is the map `G_K → ⟨σ, τ | στσ⁻¹ = τ^q⟩` whose kernel is wild inertia. It carries the tame-presentation computations of §3.4 over to `G_K` ([`TauCeti.toIwasawaGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Presentation.html#TauCeti.toIwasawaGroup)).
- **Kummer self-duality of `ad⁰`.** When `μ_p ⊂ K`, the trace form identifies `ad⁰ρ̄` with `Hom(ad⁰ρ̄, μ_p)`. This is the `M(1) ≅ M` that §3.5 and §4.2 use ([`TauCeti.adZeroKummerDual_bijective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/AdZeroDual.html#TauCeti.adZeroKummerDual_bijective)).

### Roadmap coverage

- **Layer 1** is done, through [`NumberField.IsCMField.of_isCyclotomicExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#NumberField.IsCMField.of_isCyclotomicExtension) and the descent of the residual hypotheses.
- **Layer 3** is partial. §§3.1–3.3 and §3.5 are done. §3.4 is done except clause (iii): no result was found showing that unipotent inertia is equivalent to minimal ramification.
- **Layer 4** is partial. §4.1 is done. For §4.2, Taylor–Wiles data detecting a given space of classes exist, as do data for images conjugate to `SL(2, 𝔽_p)` with `p ≥ 5`. Nothing kills `H_Q` with the dual condition at protected places. Nothing was found for §4.3.
- **Layer 7** is partial. §7.3 is proved except its automorphic clause (`π_v` Steinberg). Nothing was found for §§7.1, 7.2, 7.4 or 7.5.
- **Layers 2, 5, 6 and 8** are untouched. The tree index has no Theorem 2.1, no protected patching, no lifting theorem at five and no headline.

## The frontier

- **§4.2, Taylor–Wiles primes with a protected place.** The detection theorem and §4.1 are both in place. They still have to be combined into the vanishing of `H_Q`, with the condition `L_v^⊥` at the places of `P`. The primes must have degree one over `ℚ` and split in every imaginary quadratic subfield.
- **§3.4(iii), minimal ramification.** Prove that unipotent inertia at a protected place is the minimally ramified condition of LocalGaloisDeformationRings §2.3.
- **§4.3, the relative presentation.** Bound the generators by `g = r − 3d − 1 + t`. Protected places have no local factor. This needs §4.2 and GlobalGaloisDeformations §§3.6–3.7.
- **§7.3, the Steinberg clause.** Show that `π_v` is Steinberg for a modular non-CM curve with split multiplicative reduction. This needs the parent roadmap's §0.3.
- **Theorem 2.1, the auxiliary curve made modular over `K`.** This is independent of Layers 3–4. It needs the parent roadmap's §§4.2, 5.3, 7.4 and 0.3, and PotentialAutomorphyInfrastructure §2.3.
