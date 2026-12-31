<!--tauceti-status:v1 {"roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"res_u at completions needs the char-zero geometric π₁ base change (IG.1.3); §§0.2–0.5 (injectivity, Selmer sections, finite descent locus, Harari–Stix) untouched","state":"partial"},{"id":"Layer 1","remaining":"Σ_A, fibres V_ψ, split decomposition into induced representations, tensor functoriality, π₀SP; all of §§1.2–1.8","state":"partial"},{"id":"Layer 2","remaining":"D_dR and c_BO, filtered restriction/induction and D_pH, Aut(D) as group scheme and Aut^GSp, the orbit criterion (§2.3), the bound d(2d+1)+1","state":"partial"},{"id":"Layer 3","remaining":"the weight identity r_v + r_v' = n (§3.2), pure characters at self-conjugate places (§3.3), average Hodge–Tate weight n/2 (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"54f6e037ba5c664784fa2715659544e17f0191d5f590396420c877db7cf719c0","roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: GaloisSectionsPadicPeriodMaps

This file documents the status of the GaloisSectionsPadicPeriodMaps roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Self-conjugacy of places (§3.1) is done. The linear algebra underneath Layers 1 and 2 is substantial: symplectic pairs with base change and Lagrangians, and (φ, N, G)-modules with tensor products, coinduction, endomorphism bounds and semilinear descent. Layer 0 has the abstract restriction of section classes, but nothing involving Selmer sections. Layers 4–9 have not begun.

### Named results

- **Infinitely many self-conjugate places**: every number field has infinitely many self-conjugate finite places (Betts–Stix, Remark 2.18). [`infinite_setOf_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.infinite_setOf_isSelfConjugate)
- **Friendly places are the unramified self-conjugate ones**, in the sense of Lawrence–Venkatesh. [`isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate)
- **The endomorphism bound for (φ, N, G)-modules**: dim_F End(D) ≤ (dim_L D)² whenever the σ-fixed scalars are exactly F (Betts–Stix, Proposition 2.16). [`finrank_endSubalgebra_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.finrank_endSubalgebra_le)
- **Frobenius reciprocity for (φ, N, G)-modules**: coinduction from a submonoid is right adjoint to restriction, for the potentially semistable component of §2.1. [`homSubmoduleRestrictEquivCoind`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.homSubmoduleRestrictEquivCoind)
- **Lagrangians are the isotropic subspaces of half the dimension**: over a field, this is the characterisation §1.1 asks for. Every isotropic submodule also lies in a Lagrangian. [`isLagrangian_iff_isIsotropic_and_two_mul_finrank_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symplectic/Lagrangian.html#TauCeti.EquivariantSymplecticModule.isLagrangian_iff_isIsotropic_and_two_mul_finrank_eq)

### Notable definitions and infrastructure

- **Symplectic pairs with extension of scalars**: a finite projective A-module with a perfect alternating pairing into a line, carrying compatible semilinear monoid actions. [Base change](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symplectic/BaseChange.html#TauCeti.EquivariantSymplecticModule.baseChange) along an equivariant algebra comes with its universal property. This is the construction that the fibres V_ψ and the decompositions of §1.1 need. [`EquivariantSymplecticModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symplectic/Basic.html#TauCeti.EquivariantSymplecticModule)
- **(φ, N, G)-modules as a tensor category with coinduction**: the tensor product has its associator, symmetry and unitors as morphisms, and coinduction is lax monoidal. The automorphism functor's points are now identified: [the units of R ⊗ End(D) are the automorphisms of R ⊗ D commuting with the operators](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule/BaseChange.html#TauCeti.PhiNGModule.autBaseChangeEquiv). This is the D_pst half of MF(φ, N, G_v). [`PhiNGModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule)
- **Restriction of section classes along a field extension**: Sect(X/k) is defined for finite étale fundamental groups. Its [restriction map](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/SectionClasses/Restrict.html#TauCeti.FiniteEtaleScheme.SectionClasses.restrict) is defined whenever the map of geometric fundamental groups is bijective. It is independent of the embedding, natural, and compatible with rational points. This is §0.1's res_u, up to that bijectivity hypothesis.

### Roadmap coverage

- **Layer 3** is partial. §3.1 is done, including the ℚ(i) and cubic-field checks. Combinatorial and reciprocity-side [half-weight lemmas](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Friendly/HalfWeight.html#TauCeti.NumberField.two_nsmul_eq_of_isSelfConjugate) exist. The weight identity r_v + r_v′ = n for de Rham Galois characters (§3.2) and §§3.3–3.4 are not proved.
- **Layer 2** is partial. The D_pst component has the following:
  - morphisms, restriction, tensor products and coinduction, with Frobenius reciprocity;
  - the endomorphism bound;
  - the R-points of Aut(D);
  - [discrete semilinear descent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GaloisDescent/OpenNormal.html#TauCeti.GaloisDescent.forall_isOpen_stabilizer_iff_exists_fixedVectorsBaseChange_bijective).

  The tree has nothing yet for D_dR, c_BO, D_pH or H_pH. It also lacks Aut(D) as a group scheme, Aut^GSp(D), M(Φ), the orbit criterion (§2.3) and the bound d(2d+1)+1.
- **Layer 1** is partial. In §1.1, the following are done:
  - the definition, morphisms and the isomorphism criterion;
  - restriction and base change;
  - isotropic and Lagrangian submodules.

  Σ_A, the fibres V_ψ, the split decomposition into induced representations, tensor-functor functoriality and π₀SP are missing. §§1.2–1.8 are untouched.
- **Layer 0** is partial. §0.1's restriction exists in general form, as above, but it is not yet specialised to completions K_u. §§0.2–0.5 are untouched: a search finds no Selmer sections, modified adelic points or finite descent locus.
- **Layers 4–9** are untouched. A search finds no D_pst transport, period maps, Lawrence–Venkatesh loci or Kodaira–Parshin families.

## The frontier

- **Fibres of symplectic pairs (§1.1)**: define Σ_A = Hom(A, ℚₚ) and V_ψ as the base change along ψ, restricted to the stabiliser. Then prove V ≅ ∏ V_ψ for split A, with its induced-representation form on orbits.
- **Automorphism group schemes (§§2.2, 2.4)**: the points of Aut(D) are identified. What remains is to represent it as the unit group scheme of End(D) (MordellLawrenceVenkatesh §0.5), to build Aut^GSp(D) with its similitude factor, and to prove d(2d+1)+1.
- **Filtered discrete modules (§2.1)**: add D_dR and c_BO to the D_pst structure. Then extend restriction, tensor and coinduction to the filtered setting. Discrete descent, which the proof sketch uses, is now available.
- **The weight identity (§3.2)**: prove r_v + r_v′ = n for a pure, de Rham ℚₚ^×-valued character at conjugate places. The half-weight lemmas cover the final step. Purity from WeightsInEtaleCohomology and the local-algebraicity translation are still needed.
- **res_u at a place (§0.1)**: discharge the bijectivity hypothesis for X_{K̄_u} → X_{K̄}. This is the characteristic-zero base change of InverseGaloisAndArithmeticFundamentalGroups §IG.1.3. After that comes injectivity over p-adic fields (§0.2).
