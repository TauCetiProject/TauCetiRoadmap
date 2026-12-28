<!--tauceti-status:v1 {"roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"all of §§0.1–0.5; only abstract pullback, splitting restriction and section-class restriction for group extensions exist","state":"untouched"},{"id":"Layer 1","remaining":"rest of §1.1 (Σ_A, fibres V_ψ, induced decomposition, Lagrangians, tensor functoriality) and all of §§1.2–1.8","state":"partial"},{"id":"Layer 2","remaining":"D_dR and c_BO, filtered restriction/induction and D_pH, Aut and Aut^GSp group schemes, the orbit criterion (§2.3), the bound d(2d+1)+1","state":"partial"},{"id":"Layer 3","remaining":"the weight identity r_v + r_v' = n (§3.2), pure characters at self-conjugate places (§3.3), average Hodge–Tate weight n/2 (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"54f6e037ba5c664784fa2715659544e17f0191d5f590396420c877db7cf719c0","roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GaloisSectionsPadicPeriodMaps

This file documents the status of the GaloisSectionsPadicPeriodMaps roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Self-conjugacy of places (§3.1) is done in full. The linear-algebra core of the local theory is in place: (φ, N, G)-modules with morphisms, tensor products, restriction, and lax monoidal coinduction. Layer 1 has its first definitions, symplectic pairs and their morphisms. Layer 0 has only abstract group-extension groundwork. A search of the tree finds nothing for Layers 4–9.

### Named results

- **Infinitely many self-conjugate places**: every number field has infinitely many self-conjugate finite places (Betts–Stix, Remark 2.18). [`infinite_setOf_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.infinite_setOf_isSelfConjugate)
- **Friendly places are the unramified self-conjugate ones**: a place is friendly in the sense of Lawrence–Venkatesh exactly when it is self-conjugate and unramified over ℚ. [`isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate)
- **The endomorphism bound for (φ, N, G)-modules**: dim_F End(D) ≤ (dim_L D)² whenever the σ-fixed scalars are exactly F (Betts–Stix, Proposition 2.16). [`finrank_endSubalgebra_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.finrank_endSubalgebra_le)
- **Frobenius reciprocity for (φ, N, G)-modules**: coinduction from a submonoid H to G is right adjoint to restriction, for the potentially semistable component of §2.1. [`homSubmoduleRestrictEquivCoind`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.homSubmoduleRestrictEquivCoind)
- **Isomorphisms of symplectic pairs**: a morphism of symplectic pairs is an isomorphism exactly when its algebra, module and line components are bijective, as §1.1's API asks. [`Hom.exists_comp_eq_id_and_comp_eq_id_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symplectic/Basic.html#TauCeti.EquivariantSymplecticModule.Hom.exists_comp_eq_id_and_comp_eq_id_iff)

### Notable definitions and infrastructure

- **(φ, N, G)-modules as a tensor category with coinduction**: the Frobenius is semilinear and satisfies Nφ = cφN, and G acts as a monoid. The [tensor product](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule/Tensor.html#TauCeti.PhiNGModule.tensor) has its associator, symmetry and unitors as morphisms. Coinduction uses the README's twisted scalar action and is lax monoidal. This is the D_pst half of MF(φ, N, G_v). [`PhiNGModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule)
- **Symplectic pairs**: a finite projective A-module with a perfect alternating pairing into a line L. A monoid acts on A by ring endomorphisms and semilinearly and equivariantly on V and L. Layers 1, 5 and 6 classify these objects. [`EquivariantSymplecticModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symplectic/Basic.html#TauCeti.EquivariantSymplecticModule)
- **Restriction of section classes along pullbacks**: suppose a morphism of extensions is an isomorphism on kernels. It then identifies the source with a pullback, and continuous splittings restrict along it. The restriction descends to kernel-conjugacy classes independently of conjugating the comparison map. This is the abstract form of §0.1's res_u. [`ContinuousConjClasses.restrictOfPullback`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupExtension/SectionClasses.html#GroupExtension.ContinuousConjClasses.restrictOfPullback)

### Roadmap coverage

- **Layer 3** is partial. §3.1 is done, including the ℚ(i) and cubic-field checks. The weight identity r_v + r_v′ = n (§3.2) and its consequences (§§3.3–3.4) are not proved. Only the combinatorial [half-weight lemma](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/HalfWeight.html#TauCeti.NumberField.two_nsmul_eq_of_apply_comp_eq) exists.
- **Layer 2** is partial. The following have landed for the D_pst component:
  - morphisms, restriction and the unit;
  - tensor products;
  - coinduction, with Frobenius reciprocity and its lax monoidal structure;
  - the endomorphism bound.

  The tree has nothing yet for D_dR, c_BO, D_pH or H_pH, for Aut(D) and Aut^GSp(D), for the orbit criterion (§2.3) or for the bound d(2d+1)+1.
- **Layer 1** is partial. In §1.1, the definition, morphisms, the isomorphism criterion and restriction are done. Σ_A, the fibres V_ψ, the split decomposition into induced representations, isotropic and Lagrangian submodules, and functoriality under tensor functors are not. §§1.2–1.8 are untouched.
- **Layer 0** is untouched at the level of its milestones. The restriction of continuous section classes exists abstractly, but nothing yet involves étale fundamental groups, Selmer sections or the finite descent locus.
- **Layers 4–9** are untouched. A search of the tree finds no transport of D_pst, no period maps of abelian-by-finite families, no Lawrence–Venkatesh loci or trichotomy, and no Kodaira–Parshin families.

## The frontier

- **The rest of §1.1**: define Σ_A = Hom(A, ℚₚ) and the fibres V_ψ. Prove the decomposition V ≅ ∏ V_ψ for split A, with its induced-representation form on orbits. Add isotropic and Lagrangian submodules.
- **The weight identity (§3.2)**: prove r_v + r_v′ = n for a pure, de Rham character at conjugate places above p. The half-weight lemma covers the last step, and the average Hodge–Tate weight n/2 (§§3.3–3.4) follows from it. The remaining translation needs purity from WeightsInEtaleCohomology and class field theory input.
- **Filtered discrete modules (§2.1)**: add D_dR, c_BO and discreteness to the existing D_pst structure. Extend restriction, tensor and coinduction to the filtered setting, using the trace-form idempotent of L_w ⊗ L_w for the induced comparison.
- **Automorphism group schemes (§§2.2, 2.4)**: represent Aut(D) as the unit group of the finite-dimensional End(D). Build Aut^GSp(D) with its similitude factor and prove the bound d(2d+1)+1.
- **Restriction of sections (§0.1)**: apply the abstract restriction of section classes to étale fundamental groups. This needs the characteristic-zero base change of InverseGaloisAndArithmeticFundamentalGroups §IG.1.3 and the section classes of AnabelianGeometryAndNonabelianChabauty §7.1.
