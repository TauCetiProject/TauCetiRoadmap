<!--tauceti-status:v1 {"roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"all of §§0.1–0.5; only the abstract group-extension pullback and splitting-lift lemma behind §0.1 exists","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"D_dR and c_BO, filtered induction and D_pH, Aut and Aut^GSp group schemes, the orbit criterion (§2.3), the symplectic bound d(2d+1)+1","state":"partial"},{"id":"Layer 3","remaining":"the weight identity r_v + r_v' = n (§3.2), pure characters at self-conjugate places (§3.3), average Hodge–Tate weight n/2 (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"54f6e037ba5c664784fa2715659544e17f0191d5f590396420c877db7cf719c0","roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: GaloisSectionsPadicPeriodMaps

This file documents the status of the GaloisSectionsPadicPeriodMaps roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Self-conjugacy of places (§3.1) is done in full. The linear-algebra core of the local theory is in place: (φ, N, G)-modules, their morphisms, the endomorphism dimension bound, and now restriction and coinduction with Frobenius reciprocity. Layer 0 has only abstract group-extension groundwork. Searching the tree finds nothing yet for Layers 1 and 4–9.

### Named results

- **Infinitely many self-conjugate places**: every number field has infinitely many self-conjugate finite places (Betts–Stix, Remark 2.18). [`infinite_setOf_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.infinite_setOf_isSelfConjugate)
- **Friendly places are the unramified self-conjugate ones**: a place is friendly in the sense of Lawrence–Venkatesh exactly when it is self-conjugate and unramified over ℚ. [`isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate)
- **Self-conjugacy is tested on the largest CM subfield**: a place is self-conjugate exactly when that subfield's complex conjugation fixes the place below it. Every place is self-conjugate when there is no CM subfield. [`isSelfConjugate_iff_complexConj_smul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.isSelfConjugate_iff_complexConj_smul_eq)
- **The endomorphism bound for (φ, N, G)-modules**: dim_F End(D) ≤ (dim_L D)² whenever the σ-fixed scalars are exactly F (Betts–Stix, Proposition 2.16, with the Frobenius step the roadmap adds). The proof goes through the [semilinear centralizer bound](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.rank_semilinearCentralizer_le) of Lawrence–Venkatesh, Lemma 2.1. [`finrank_endSubalgebra_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.finrank_endSubalgebra_le)
- **Frobenius reciprocity for (φ, N, G)-modules**: coinduction from a submonoid H to G is right adjoint to restriction. So far this covers only the potentially semistable component of §2.1. [`homSubmoduleRestrictEquivCoind`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.homSubmoduleRestrictEquivCoind)

### Notable definitions and infrastructure

- **Conjugate and self-conjugate places**: places are tested on every CM subfield, as in Betts–Stix, Definition 2.17. [`IsSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.IsSelfConjugate)
- **(φ, N, G)-modules and their coinduction**: the Frobenius is semilinear and satisfies Nφ = cφN, and G acts as a monoid. There are restriction, a unit object and an [endomorphism algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.endSubalgebra), on which §2.2's Aut(D) will be built. The [coinduced semilinear module](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Coinduced/Semilinear.html#TauCeti.SemilinearCoind) uses the README's twisted scalar action (aψ)(g) = (g·a)ψ(g). [`PhiNGModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule)
- **Extensions as pullbacks**: a morphism of extensions that is an isomorphism on kernels identifies the source with a pullback, homeomorphically in the compact case. Continuous lifts then correspond to unique continuous splittings. This is the abstract step behind §0.1's restriction of sections. [`existsUnique_continuous_splitting_of_lift`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupExtension/Pullback.html#GroupExtension.existsUnique_continuous_splitting_of_lift)

### Roadmap coverage

- **Layer 3** is partial. §3.1 is done, including the ℚ(i) and cubic-field checks. The weight identity r_v + r_v′ = n (§3.2) and its consequences (§§3.3–3.4) are not proved. Only a combinatorial ingredient exists: [an infinity type with m(cτ) + m(τ) = w satisfies 2m = w where conjugation acts](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/HalfWeight.html#TauCeti.NumberField.two_nsmul_eq_of_apply_comp_eq).
- **Layer 2** is partial. The (φ, N, G)-module, morphisms, restriction, coinduction with Frobenius reciprocity, the unit and the endomorphism bound have landed. Still missing:
  - D_dR and c_BO, and with them filtered discrete modules, D_pH and H_pH;
  - tensor products, and the lax monoidal structure on induction;
  - the group schemes Aut(D) and Aut^GSp(D), and the flag action;
  - the orbit criterion (§2.3);
  - the bound d(2d+1)+1.
- **Layer 0** is untouched at the level of its milestones: no section classes, restriction map, Selmer sections or finite descent locus exist. Only the pullback groundwork above is in place.
- **Layers 1 and 4–9** are untouched. A search of the tree finds nothing for any of the following:
  - symplectic pairs;
  - transport of D_pst;
  - period maps of abelian-by-finite families;
  - the Lawrence–Venkatesh loci or the trichotomy;
  - Kodaira–Parshin families.

## The frontier

- **The weight identity (§3.2)**: prove r_v + r_v′ = n for a pure, de Rham ℚₚ^×-valued character at conjugate places above p. The half-weight lemma above covers the final combinatorial step. What remains is the translation to idele class characters and local algebraicity, which needs purity from WeightsInEtaleCohomology and class field theory input.
- **Filtered discrete modules (§2.1)**: add D_dR, the comparison c_BO and discreteness to the existing structure. Then extend coinduction to the filtered setting, using the trace-form idempotent of L_w ⊗ L_w for the induced comparison, and prove finite-dimensionality for subgroups of finite index.
- **Automorphism group schemes (§§2.2, 2.4)**: represent Aut(D) as the unit group of the finite-dimensional End(D) via MordellLawrenceVenkatesh §0.5. Build Aut^GSp(D) with its similitude factor, so that D = 0 gives G_m, and prove its bound d(2d+1)+1.
- **Restriction of sections (§0.1)**: apply the pullback lemma to étale fundamental groups. This needs the characteristic-zero base change of InverseGaloisAndArithmeticFundamentalGroups §IG.1.3 and the section classes of AnabelianGeometryAndNonabelianChabauty §7.1.
- **Average Hodge–Tate weight n/2 (§§3.3–3.4)**: this follows from §3.2 via the determinant of an induced representation. The principal trichotomy (§6.8) needs it.
