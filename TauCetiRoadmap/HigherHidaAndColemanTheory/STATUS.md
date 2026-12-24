<!--tauceti-status:v1 {"roadmap":"HigherHidaAndColemanTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 Shimura-datum tie-in, the bundle identity and the Res¹ check; §1.2 on T^d and the twist by an algebraic η","state":"partial"},{"id":"Layer 2","remaining":"§2.1 and §§2.3–2.8; §2.2 is done","state":"partial"},{"id":"Layer 3","remaining":"all geometry of §§3.1–3.8; only the lattice facts behind the §3.2 normalization have landed","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"exactness of the §6.5(0) BGG complex above degree zero; §6.5(1)–(3); cohomological content of §§6.6b–6.7; §§6.1–6.6a, 6.8–6.10","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"§9.3 amplitudes; §9.5 U_Kli,1 eigenvalues and isolated projection; §§9.2, 9.4, 9.6–9.8; cohomology in §9.9","state":"partial"}],"readme_sha":"911dc09a1aff0a433d0ff62bbff65c8207a4c153fb1415f83cb76b987880cfc4","roadmap":"HigherHidaAndColemanTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HigherHidaAndColemanTheory

This file documents the status of the HigherHidaAndColemanTheory roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §2.2 on dynamical compactifications is complete. Layers 1, 2, 3, 6 and 9 are partial, and Layers 4, 5, 7 and 8 have not begun. The algebraic BGG complex of §6.5(0) is built in its strong form and is exact in degree zero, but exactness in higher degrees is still open. All the weight and slope work is on abstract root data. Nothing is tied to a Shimura datum yet.

### Named results

- **The BGG complex of a dominant integral weight** — the Verma modules M(w·λ), with w of length i, form a complex in degree i. It is augmented onto L(λ) and is [exact in degree zero](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/BGG.html#TauCeti.IsDominantIntegral.exact_bggComplex_d_bggAugmentation). Its components are [nonzero exactly along the edges w = s_β u](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/BGG.html#TauCeti.IsDominantIntegral.component_comp_bggDifferential_comp_lof_ne_zero_iff) of the Bruhat graph (TauCeti#62819).
- **Verma's theorem for integral weights** — if ⟨λ+ρ, α^∨⟩ is a natural number for a positive root α, then M(s_α·λ) embeds in M(λ). For dominant integral λ this gives [embeddings along the whole Bruhat order](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/Bruhat.html#TauCeti.IsDominantIntegral.exists_injective_vermaModuleHom_of_bruhatLE) ([`exists_injective_vermaModuleHom_dotAction_ofIdx`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/PositiveRoot.html#TauCeti.exists_injective_vermaModuleHom_dotAction_ofIdx)).
- **Vector bundles extend to Cartier refinements** — every strict dynamical compactification has a strict refinement with Cartier boundary to which a given finite locally free sheaf extends. This is item (4) of §2.2 ([`exists_cartierRefinement_vectorBundleExtension`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification.exists_cartierRefinement_vectorBundleExtension)). Together with [cofilteredness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification.instIsCofilteredOrEmpty) it completes §2.2.
- **The compatible stratum of a regular weight** — if κ+ρ is regular, there is [exactly one compatible stratum](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.exists_plusCompatibleStrata_eq_singleton) for each kind of support. The two strata have complementary lengths.
- **The GL₂ small-slope threshold** — for κ = (0, k) with k ≥ 2, the slope k [is excluded](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/SplitUnitary/SlopeBound.html#TauCeti.SplitUnitary.integralWeight_notMem_plusSmallSlopeRegion_one) and k − 1 is admitted. After renormalizing by p⁻¹ the endpoint is k − 1, as the README's checks of §1.2 require.

### Notable definitions and infrastructure

- **Dynamical compactifications**: the [structure](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification) with strict and compact dynamics, transposition, refinements, composites and iterates. The finiteness, perfectness and duality theorems of §§2.4–2.8 are to be stated on it.
- **Weights, slope regions and BGG exclusion**: the [bundle weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.stratumBundleWeight) κ_w(ν), the [small-slope regions](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Slope.html#TauCeti.plusSmallSlopeRegion) and the [BGG exclusion region](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/BGGExclusion.html#TauCeti.plusBGGSafeRegion), all built on the analytic bounds a_an(w) and b_an(w).

### Roadmap coverage

- **Layer 1** is partial. All of the lattice formulas of §1.1 and their GL₂, GSp₄ and split-unitary checks are done. Still missing are the abelian-type Shimura datum, the bundle identity V_κ∨ ⊗ ω_Sh = V_(−w₀,Mκ−2ρ_nc)(−D) and the Res¹ torus check. In §1.2, the regions, their Serre duality and all three Checks are done on an abstract lattice. The regions are not on T^d, and the twist by an algebraic η is missing.
- **Layer 2** is partial: §2.2 is done, but §2.1 and §§2.3–2.8 have not started.
- **Layer 3** is partial only through the lattice facts behind the §3.2 normalization.
- **Layer 6** is partial. In §6.5(0), the strong-form complex, its augmentation and exactness in degree zero are done, and full exactness is proved only in rank one. §§6.6b–6.7 have their lattice definitions and identities, the − region being the negative of the + region, but not the bounds on cohomology. The rest of §§6.1–6.10 has not started.
- **Layer 9** is partial. §9.1 and the §9.3 slope bounds are done, but the §9.3 amplitudes are not. In §9.5, the [Klingen invariants of an unramified principal series](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Induction/KlingenLevel.html#TauCeti.GSp.finrank_invariants_smoothVectors_coind_borelDiag_klingenLevel_toZMod) are counted by Borel–Klingen double cosets. The U_Kli,1 eigenvalues and the isolated projection are not done. §9.9 has weight computations only.
- **Layers 4, 5, 7 and 8** are untouched.

## The frontier

- **Exactness of the BGG complex (§6.5(0))**: what remains is exactness in degrees above zero, beyond rank one. The route projects the [exact standard complex](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/StandardComplex/Exact.html#TauCeti.LieAlgebra.standardComplex.exact_d) onto κ's central character, whose Verma flags are [now available](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/Flag.html#TauCeti.HasVermaFlag.hasFiltrationFactors_generalizedCharacter).
- **§9.5 Klingen eigenvalues**: the invariant count exists. Next comes the action of U_Kli,1 through the Jacquet module, which needs the geometric lemma and Jacquet's lemma from SmoothRepresentationsOfLocalGroups.
- **The bounds on cohomology behind §§6.6b–6.7**: the regions exist, but the theorem that eigencharacters satisfy a_an(w) and its transpose needs the analytic coefficients of §§6.1–6.6a.
- **The rest of §1.2**: the twist of λ by an algebraic η can be stated on the existing lattice API. Placing the regions on T^d needs ShimuraData and LocallyAnalyticDistributions §4.17.
- **Everything geometric**: the geometric half of §1.1, the Artinian solid operations of §2.1, the Siegel strata of §3.1 and the §9.3 amplitudes wait on ShimuraData, AutomorphicBundles(PartII), ShimuraCompactifications and PELModuli. None of the roadmap's headline theorems can be stated before they land.
