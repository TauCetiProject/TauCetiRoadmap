<!--tauceti-status:v1 {"roadmap":"HigherHidaAndColemanTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 Shimura-datum tie-in, the bundle identity and the Res¹ check; §1.2 on T^d, its GL₂ checks and the twist by an algebraic η","state":"partial"},{"id":"Layer 2","remaining":"§2.2 item (4) vector-bundle refinement; §2.1 and §§2.3–2.8","state":"partial"},{"id":"Layer 3","remaining":"all geometry of §§3.1–3.8; only the lattice facts behind the §3.2 normalization have landed","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"assembling the full §6.5(0) resolution from its proved ingredients; §6.5(1)–(3) and the rest of §§6.1–6.10","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"§9.3 amplitudes, §§9.2 and 9.4–9.8, and the cohomological conclusions of §9.9","state":"partial"}],"readme_sha":"911dc09a1aff0a433d0ff62bbff65c8207a4c153fb1415f83cb76b987880cfc4","roadmap":"HigherHidaAndColemanTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HigherHidaAndColemanTheory

This file documents the status of the HigherHidaAndColemanTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 3, 6 and 9 are partial, and Layers 4, 5, 7 and 8 have not begun. §2.2 is done except for one refinement property. The weight dictionary of §1.1 and the slope regions of §1.2 exist for abstract root data but are not tied to a Shimura datum. The algebraic BGG resolution of §6.5(0) has most of its ingredients but has not been assembled.

### Named results

- **Verma's theorem for integral weights**: if ⟨λ+ρ, α^∨⟩ is a natural number for a positive root α, the Verma module M(s_α·λ) embeds in M(λ). This holds for every positive root, not only simple ones ([`exists_injective_vermaModuleHom_dotAction_ofIdx`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/PositiveRoot.html#TauCeti.exists_injective_vermaModuleHom_dotAction_ofIdx)).
- **Cofilteredness of dynamical compactifications**: the dynamical, strict dynamical and compact dynamical compactifications of a correspondence each form a cofiltered or empty category, which is item (5) of §2.2 ([`instIsCofilteredOrEmpty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification.instIsCofilteredOrEmpty)).
- **Cartier refinement of dynamical compactifications**: over a locally noetherian base, every dynamical compactification has a strict refinement on which both boundaries and their four pullbacks are effective Cartier divisors ([`exists_cartierRefinement_of_isLocallyNoetherian`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification.exists_cartierRefinement_of_isLocallyNoetherian)).
- **The compatible stratum of a regular weight**: if κ+ρ is regular, there is exactly one compatible stratum for each kind of support ([`exists_plusCompatibleStrata_eq_singleton`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.exists_plusCompatibleStrata_eq_singleton)). The two strata have [complementary lengths](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.length_add_length_eq_ncard_unipotentRoots), so the degrees ℓ⁺ and ℓ⁻ agree.
- **The Siegel threefold slope test**: at κ=(5,3;−8), the bounds A_w take the values 3, 4, 4, 8 on t₂ ([`siegelSlope_…_five_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/SiegelThreefold/SlopeBound.html#TauCeti.SiegelThreefold.siegelSlope_inv_kostantRep_mul_shortReflection_smul_add_weylVector_five_three)) and 6, 6, 11, 11 on t₁. After the shift by three, the strict test is [s < 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/SiegelThreefold/SlopeBound.html#TauCeti.SiegelThreefold.forall_add_three_lt_siegelSlope_five_three).

### Notable definitions and infrastructure

- **Dynamical compactifications**: the [structure](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Dynamical.html#TauCeti.DynamicalCompactification) on compactified correspondences, with strict and compact dynamics, transposition, common refinements, composites and iterates. It is the object on which the finiteness, perfectness and duality theorems of §§2.4–2.8 are to be stated.
- **The weight dictionary and slope regions**: the [bundle weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.stratumBundleWeight) κ_w(ν), the [compatible strata](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Weight.html#TauCeti.plusCompatibleStrata) C_κ^± and the [small-slope regions](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherColeman/Slope.html#TauCeti.plusSmallSlopeRegion) defined by cone dominance. Later layers index their complexes by them.
- **The BGG toolkit**: the [standard complex](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/StandardComplex/Exact.html#TauCeti.LieAlgebra.standardComplex_exactAt), which is exact in positive degrees, and its relative version. With them come Verma flags on induced modules, splitting by generalized central characters, and [balanced signs](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Bruhat/Sign.html#CoxeterSystem.exists_isBalancedSign) on the Bruhat graph.

### Roadmap coverage

- **Layer 1** is partial. In §1.1, the lattice formulas, their duality properties and the GL₂, GSp₄ and split-unitary checks are done. Still missing are the abelian-type Shimura datum, the bundle identity V_κ∨ ⊗ ω_Sh = V_(−w₀,Mκ−2ρ_nc)(−D) and the Res¹ torus check. In §1.2, the regions, their inclusion and their Serre duality exist on an abstract weight lattice. They are not on the torus T^d of a Shimura datum, and the GL₂ checks and the twist by an algebraic η are missing.
- **Layer 2** is partial: §2.2 items (1)–(3) and (5) are done, but item (4) is not, and §2.1 and §§2.3–2.8 have not started.
- **Layer 3** is partial only through the lattice facts behind the §3.2 normalization.
- **Layer 6** is partial only through §6.5(0): the resolution is proved in degrees at most one and fully for a single simple root, with the ingredients above for the general case.
- **Layer 9** is partial: §9.1 is done in GSp₄ coordinates. The §9.3 slope bounds and torus-membership checks are done, but the amplitudes are not. §9.9 has weight computations only.
- **Layers 4, 5, 7 and 8** are untouched.

## The frontier

- **The full algebraic BGG resolution (§6.5(0))**: this needs a projection of the standard resolution U ⊗_U(𝔟) Λ•(𝔪/𝔟) ⊗ V_κ to the summand of κ's central character, multiplicity one for its Verma factors, and the strong form built from Verma embeddings and balanced signs. All of these ingredients now exist separately.
- **§2.2 item (4)**: the refinement to which a finite locally free sheaf extends. It needs the vector-bundle cofinality supplied by AdicCoefficientsAndComparisons (L2/vector-bundle-extension-cofinal), and the tree index has no such result yet.
- **The rest of §1.2**: the GL₂ threshold checks and the twist of λ by an algebraic η can be stated on the existing lattice API. Placing the regions on T^d needs ShimuraData and the relative slope order of LocallyAnalyticDistributions §4.17.
- **The §9.3 amplitudes**: the cuspidal [0,r] and canonical [r,3] amplitudes depend on the genus-two amplitude theorem of §4.9.
- **Everything geometric**: the geometric half of §1.1, the Artinian solid operations of §2.1 and the Siegel strata of §3.1 wait on ShimuraData, AutomorphicBundles(PartII), ShimuraCompactifications and PELModuli. No headline theorem of the roadmap can be stated before they land.
