<!--tauceti-status:v1 {"roadmap":"HigherHidaAndColemanTheory","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 Shimura-datum tie-in, the bundle identity and the Res¹ check; §1.2 on T^d and the twist by an algebraic η","state":"partial"},{"id":"Layer 2","remaining":"§2.1 and §§2.3–2.8; §2.2 is done","state":"partial"},{"id":"Layer 3","remaining":"all geometry of §§3.1–3.8; only the lattice facts behind the §3.2 normalization have landed","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"exactness of the §6.5(0) BGG complex above degree zero; §6.5(1)–(3); cohomological content of §§6.6b–6.7; §§6.1–6.6a, 6.8–6.10","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"§9.5 genericity criterion; §9.3 amplitudes; §§9.2, 9.4, 9.6–9.8; cohomology in §9.9","state":"partial"}],"readme_sha":"36699aae420ed582b35150ca73fb3a1565bc393e6a605f321216715597996b33","roadmap":"HigherHidaAndColemanTheory","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: HigherHidaAndColemanTheory

This file documents the status of the HigherHidaAndColemanTheory roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §2.2 on dynamical compactifications is complete. The local Klingen computation of §9.5 is proved for unramified principal series, but its genericity criterion is not. The algebraic BGG complex of §6.5(0) is built in its strong form and is exact in degree zero. Layers 1, 2, 3, 6 and 9 are partial, and Layers 4, 5, 7 and 8 have not begun. Nothing is tied to a Shimura datum yet.

### Named results

- **The isolated spherical Klingen refinement** — on the Klingen invariants of the unramified principal series of GSp₄(ℚ_p) with Hecke parameters α, β, γ, δ, U_Kli,1 has [characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeOperator/KlingenLevel/GSp4.html#TauCeti.GSp.charpoly_doubleCosetOperator_klingenLevel_heckeParameterCharacter) ∏(X − p⁻¹z) over z = αβ, αγ, βδ, γδ. If αβ is isolated, projecting to its eigenspace [maps the spherical line isomorphically onto it](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeOperator/KlingenLevel/GSp4.html#TauCeti.GSp.bijOn_isolatedRootProjection_klingenLevel_heckeParameterCharacter), and the other products may coincide.
- **The BGG complex of a dominant integral weight** — the Verma modules M(w·λ), with w of length i, form a complex in degree i. Augmented onto L(λ), it is [exact in degree zero](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/BGG.html#TauCeti.IsDominantIntegral.exact_bggComplex_d_bggAugmentation). Its components are [nonzero exactly along the edges w = s_β u](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/BGG.html#TauCeti.IsDominantIntegral.component_comp_bggDifferential_comp_lof_ne_zero_iff) of the Bruhat graph.
- **Verma's theorem for integral weights** — if ⟨λ+ρ, α^∨⟩ is a natural number for a positive root α, then [M(s_α·λ) embeds in M(λ)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/PositiveRoot.html#TauCeti.exists_injective_vermaModuleHom_dotAction_ofIdx).
- **Vector bundles extend to Cartier refinements** — every strict dynamical compactification has a strict Cartier-boundary refinement to which a given vector bundle extends ([`exists_cartierRefinement_vectorBundleExtension`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification.exists_cartierRefinement_vectorBundleExtension)). Together with [cofilteredness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification.instIsCofilteredOrEmpty), this completes §2.2.
- **The compatible stratum of a regular weight** — if κ+ρ is regular, there is [exactly one compatible stratum](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.exists_plusCompatibleStrata_eq_singleton) for each kind of support.

### Notable definitions and infrastructure

- **Dynamical compactifications**: the [structure](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification), with strict and compact dynamics and refinements: the setting for the finiteness and duality theorems of §§2.4–2.8.
- **Weights, slope regions and BGG exclusion**: the [bundle weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.stratumBundleWeight) κ_w(ν), the [small-slope regions](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Slope.html#TauCeti.plusSmallSlopeRegion) and the [BGG exclusion region](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/BGGExclusion.html#TauCeti.plusBGGSafeRegion), all built on the analytic bounds a_an(w) and b_an(w).
- **Double coset operators on induced representations**: a [general characteristic polynomial formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeOperator/Charpoly.html#Representation.IntertwiningMap.charpoly_doubleCosetOperator) and the [isolated-root projector](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/RootProjection.html#Module.End.isolatedRootProjection) q(a)⁻¹q(f). They made §9.5 a computation on double cosets, without Jacquet modules.

### Roadmap coverage

- **Layer 1** is partial. The lattice formulas of §1.1 and their GL₂, GSp₄ and split-unitary checks are done. Still missing are the abelian-type Shimura datum, the bundle identity V_κ∨ ⊗ ω_Sh = V_(−w₀,Mκ−2ρ_nc)(−D) and the Res¹ torus check. The §1.2 regions and their Checks are done on an abstract lattice, not on T^d, and the twist by an algebraic η is missing.
- **Layer 2** is partial: §2.2 is done, and §2.1 and §§2.3–2.8 have not started.
- **Layer 3** is partial only through the lattice facts behind the §3.2 normalization.
- **Layer 6** is partial. In §6.5(0), the strong-form complex, its augmentation and exactness in degree zero are done, and full exactness is proved only in rank one. The standard and [relative standard complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/StandardComplex/Exact.html#TauCeti.LieAlgebra.relativeStandardComplex_exactAt) are exact in positive degrees. §§6.6b–6.7 have lattice definitions only. The rest of Layer 6 has not started.
- **Layer 9** is partial. §9.1 and the §9.3 slope bounds are done, but the §9.3 amplitudes are not. In §9.5, the four-dimensional Klingen invariants, the U_Kli,1 characteristic polynomial and the isolated projection are done, and the genericity criterion is not. §9.9 has weight computations only. §§9.2, 9.4 and 9.6–9.8 have not started.
- **Layers 4, 5, 7, 8** are untouched.

## The frontier

- **Exactness of the BGG complex (§6.5(0))**: what remains is exactness above degree zero, beyond rank one. The exact relative standard complex is now available. Project it onto κ's central character and use the [Verma flags of the generalized eigenspaces](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/Flag.html#TauCeti.HasVermaFlag.hasFiltrationFactors_generalizedCharacter) to identify its terms.
- **The §9.5 genericity criterion**: an irreducible smooth representation with Klingen invariants and no ratio of Hecke parameters equal to p is an irreducible unramified principal series. This needs the irreducibility criterion for unramified principal series of GSp₄, which does not exist yet. It relies on SmoothRepresentationsOfLocalGroups §§SR.3.1, SR.3.4 and SR.4.5.
- **The bounds on cohomology behind §§6.6b–6.7**: the regions exist. The theorem that eigencharacters satisfy a_an(w) and its transpose needs the analytic coefficients of §§6.1–6.6a.
- **The rest of §1.2**: the twist of λ by an algebraic η can be stated on the existing lattice API. Placing the regions on T^d needs ShimuraData and LocallyAnalyticDistributions §4.17.
- **Everything geometric**: §1.1's geometric half, §2.1, the Siegel strata of §3.1 and the §9.3 amplitudes wait on ShimuraData, AutomorphicBundles(PartII), ShimuraCompactifications and PELModuli. No headline theorem can be stated before these land.
