<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: the relative Picard sheaf, Pic^0 and Hom schemes of abelian schemes; pi_*O = O beyond locally Noetherian bases","state":"partial"},{"id":"Layer A1","remaining":"the cube theorem of A1.5 (A1.5, A1.7 hold only given trivial cube class); rigidified seesaw; A1.2 over any base; A1.3, A1.6, A1.8","state":"partial"},{"id":"Layer A2","remaining":"the dual abelian scheme and Poincare bundle; A2.4 Riemann-Roch; polarizations; A2.10 Mumford map to the dual","state":"partial"},{"id":"Layer A3","remaining":"rank of [n] and torsion density (A3.2); quotients A3.3; A3.4 for p-divisibility; theta groups and base change (A3.6); A3.5, A3.7 to A3.13","state":"partial"},{"id":"Layer A4","remaining":"A4.1 rank 2g, base version and dual pairing; A4.2 onward untouched","state":"partial"},{"id":"Layer A5","remaining":"the Siegel family and its levels (A5.8), AbelianLattice (A5.1), the Appell-Humbert classification (A5.3), A5.4 to A5.7","state":"partial"},{"id":"Layer A6","remaining":"deg [n] and degRat (A6.1); A6.2; Hom0 between simples (A6.4); A6.5 to A6.8; the real Rosati decomposition (A6.15); LocalizedHom (A6.26)","state":"partial"}],"readme_sha":"a076fe06af578667a186b40fd4a27eac8e6d9565fdbee3d49936ddeae006daa5","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Isogenies over a base (A3.1), images of homomorphisms (A6.3) and the two polynomial lemmas (A6.9) are complete, and torsion detects divisibility over a base wherever `[n]` is flat and surjective. Every layer is partial; the cube theorem, the dual abelian scheme and the rank `|n|^{2g}` are the main gaps.

### Named results

- **Torsion detects divisibility**: a homomorphism is `n` times a unique homomorphism exactly when it kills `A[n]`. Over a field this holds for `n` nonzero in `K` ([`existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Divisibility.html#TauCeti.AlgebraicGeometry.AbelianVariety.existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one_of_ne_zero)). Over a base it holds, for a commutative group law, whenever `[n]` is flat and surjective, as when `n` is invertible on `S` ([`existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Divisibility.html#TauCeti.AlgebraicGeometry.AbelianScheme.existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one)).
- **The étale locus of multiplication by `n`**: `[n]` is étale exactly when, at each point of the base, `n` is nonzero in the residue field or the fibre has dimension zero, and then `A[n]` is finite étale ([`etale_mulBy_left_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Etale.html#TauCeti.AlgebraicGeometry.AbelianScheme.etale_mulBy_left_iff)).
- **The degree of an isogeny over a base**: it is locally constant, multiplicative, computed on fibres, and equal to the rank ([`IsIsogeny.isLocallyConstant_degree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny/Degree.html#TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny.isLocallyConstant_degree)).
- **Images of homomorphisms**: over a field, the image is the smallest abelian subvariety the map factors through, compatibly with field extension ([`AbelianVariety.existsUnique_image_factor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Image.html#TauCeti.AlgebraicGeometry.AbelianVariety.existsUnique_image_factor)).
- **The principal polarization of the Siegel fibres**: for each `Ω` in the Siegel space, the standard alternating form is a Riemann form on `ℂ^g/(ℤ^g + Ωℤ^g)` ([`SiegelUpperHalfSpace.isRiemannForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Polarization.html#TauCeti.SiegelUpperHalfSpace.isRiemannForm)).

### Notable definitions and infrastructure

- The [integral Tate module](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/TateModule/Basic.html#TauCeti.AlgebraicGeometry.AbelianVariety.tateModule) over a field carries a [continuous Galois representation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/TateModule/Galois.html#TauCeti.AlgebraicGeometry.AbelianVariety.tateModuleGaloisRepresentation), and Tate maps detect divisibility.
- [Strongly alternating pairings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Cartesian/StronglyAlternating.html#TauCeti.CategoryTheory.IsStronglyAlternating) are now stable under [restriction along homomorphisms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Cartesian/StronglyAlternating.html#TauCeti.CategoryTheory.IsStronglyAlternating.tensorHom_comp) and under inversion. With the kernel `K(L)`, they are the language for the theta groups of A3.6.
- The [localized Yoneda presheaf](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Cartesian/LocalizedYoneda.html#CategoryTheory.CommGrp.localizedYoneda) of a commutative group object identifies `D ⊗ Hom(G, H)` with `D`-linear natural transformations for `D` flat over `ℤ` ([comparison](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Cartesian/LocalizedYoneda.html#CategoryTheory.CommGrp.yonedaComparisonEquiv)). This is the full-faithfulness input for A6.26.

### Roadmap coverage

**A0** is done except for A0.3: the relative Picard sheaf, `Pic⁰` and Hom schemes of abelian schemes are missing.

**A1** has A1.1; the seesaw (A1.4) holds over reduced locally Noetherian bases, unrigidified; A1.5 and A1.7 hold only given a trivial cube class; A1.2 and A1.9 are partial; A1.3, A1.6 and A1.8 are open.

**A2** has no complete milestone: the Néron–Severi group and its ample cone exist, but no dual abelian scheme or Poincaré bundle.

**A3**: A3.1 is done. A3.2 has the étale locus of `[n]`, but not the rank, flatness at bad characteristics, or torsion density. A3.4 holds over a field for `n` prime to the characteristic and over a base where `[n]` is flat and surjective. A3.6 has strongly alternating pairings and their restriction, but no base change and no theta group. A3.3, A3.5 and A3.7–A3.13 are open.

**A4** has A4.1 over a field, without the rank, the base version or the dual pairing; the rest is untouched.

**A5**: A5.8 has fibrewise polarizations, the `Sp_{2g}(ℤ)` action and free `Γ_g(N)` actions for `N ≥ 3`, but no family. A5.3 has Appell–Humbert data, factors of automorphy and theta functions, but not the classification; `AbelianLattice` (A5.1) is not defined.

**A6** has A6.3 and A6.9. A6.4 has `End⁰` of a simple variety a division ring when nontrivial (proved in characteristic zero), and rational homomorphisms between simples invertible only when the target's dimension is at least the source's. A6.15 has Frobenius' theorem, Rosati-positive square roots, and positive involutions normalized on a single real, complex or quaternionic matrix factor. A6.26 has the localized Yoneda comparison but no `LocalizedHom` category. A6.1, A6.2 and A6.5–A6.8 remain open.

## The frontier

- **The theorem of the cube (A1.5)**: its consequences are proved given a trivial cube class. What remains is to show that the class vanishes for rigidified bundles, which needs the rigidified Picard sheaf of A0.3.
- **Ranks: `deg [n] = |n|^{2g}` and `T_ℓ A ≅ ℤ_ℓ^{2g}` (A3.2, A4.1, A6.1)**: `[n]` is finite, flat and étale where expected, but its rank is not computed. This needs Riemann–Roch for `φ_L` (A2.4), and unblocks torsion density and Tate faithfulness (A6.2).
- **The real Rosati normal form (A6.15)**: each matrix factor is normalized; what remains is splitting into simple factors and assembling the product isomorphism.
- **Theta groups (A3.6)**: what remains is base change of strongly alternating pairings and the central extension `G(L)` of `K(L)` by `𝔾_m`, which needs the universal functions of A0.3(1).
- **The dual abelian scheme (A2.1–A2.2)**: nothing yet. It blocks `φ_L : A → A^∨`, Weil pairings (A3.5), and the dimension bound needed for `Hom⁰` between simples (A6.4).
