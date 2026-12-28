<!--tauceti-status:v1 {"roadmap":"TropicalAndBerkovichArithmetic","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.12 Banach-ring category, §§0.15a–0.17 amalgamation/colimits/weighted affinoids, §§0.19–0.23 beyond affine, §0.25 idempotents, §0.27 onward","state":"partial"},{"id":"Layer 1","remaining":"only Gauss points centred at 0 exist; off-centre Gauss points, discs, P¹, point types, paths and annuli remain","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1613718e569b03bc215954385f9c18d4994ca79746b600a80625897bfb711d90","roadmap":"TropicalAndBerkovichArithmetic","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: TropicalAndBerkovichArithmetic

This file documents the status of the TropicalAndBerkovichArithmetic roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's spectral theory is substantially in place: compactness, nonemptiness, Berkovich's spectral formula, the unit criterion, completed residue fields, the Gelfand transform and the archimedean field classification. Rational domains and analytification exist only in their affine, presentation-free form, and the Banach-ring category, colimits, hybrid spaces and adic comparisons are not begun. Of the geometric layers, only Layer 1 has a foothold, the Gauss points of the affine line. Layers 2–7 are untouched.

### Named results

- **Ostrowski's theorem for complete archimedean fields.** A complete normed field with ‖2‖ > 1 is ℝ or ℂ with the usual absolute value raised to a unique power 0 < α ≤ 1 ([`NormedField.existsUnique_rpow_ringEquiv_real_or_complex`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Archimedean.html#NormedField.existsUnique_rpow_ringEquiv_real_or_complex)).
- **Nonemptiness of the Berkovich spectrum.** Every nontrivial normed commutative ring has a point in M(A) ([`TauCeti.Spectrum.instNonempty`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.instNonempty)). For seminormed rings, M(A) is nonempty exactly when ‖1‖ ≠ 0 ([`TauCeti.Spectrum.nonempty_iff_norm_one_ne_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.nonempty_iff_norm_one_ne_zero)).
- **Berkovich's spectral formula.** The spectral seminorm lim‖aⁿ‖^(1/n) is the supremum of x(a) over M(A), and the supremum is attained ([`TauCeti.Spectrum.smoothingFun_eq_sSup`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.smoothingFun_eq_sSup)).
- **The unit criterion.** An element is a unit exactly when every point of the spectrum is positive on it ([`TauCeti.Spectrum.isUnit_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Units.html#TauCeti.Spectrum.isUnit_iff)).
- **Berkovich's picture of M(ℤ).** Every point of the spectrum of ℤ lies on the archimedean branch |·|^t or on one of the p-adic branches ([`TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic)). As a consequence, M(ℤ) is [path-connected](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.instPathConnectedSpace).

### Notable definitions and infrastructure

- **The Berkovich spectrum** ([`TauCeti.Spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum)). It is a compact Hausdorff space of norm-dominated multiplicative seminorms, with a completion homeomorphism and pullback along bounded maps.
- **Completed residue fields** ([`MulRingSeminorm.ResidueField`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.ResidueField)). They come with their [universal property](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.residueFieldLift) and [isometric functoriality](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.residueFieldMap).
- **Affine analytification** ([`TauCeti.AffineAnalytification`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification)). This is (Spec A/k)^an over a seminormed base. It is Hausdorff and locally compact for finitely generated A. Principal opens are open embeddings, and the [fibre over a base point](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.fiberHomeomorph) is identified with a base change to the residue field.

### Roadmap coverage

**Layer 0 is partial.** The following are done:
- §§0.1–0.11, the basic topology of M(A);
- §0.13, nonemptiness;
- §0.14, the unit criterion and spectral maximum;
- §0.15, residue fields, in the general normed form; the affinoid comparison was not found;
- §0.24, the uniform Gelfand representation: the transform is [an isometry exactly for power-multiplicative norms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/GelfandTransform.html#TauCeti.Spectrum.isometry_gelfandTransform_iff);
- §0.26, archimedean fields.

Two sections are partial. For §0.19, rational subsets of M(A) are in place: they are closed, they form a neighbourhood basis, and every open cover has a finite rational refinement ([`TauCeti.Spectrum.nhds_basis_isRationalSubset`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.nhds_basis_isRationalSubset)). Their representing algebras A{r⁻¹T}/(gTᵢ−fᵢ) are not. §0.22 covers affine schemes only, with no gluing.

No declarations realising the following were found:
- the seminormed Banach-ring category (§0.12);
- field amalgamation (§0.15a) and contractive colimits (§0.16);
- weighted-radius affinoid algebras (§0.17); the tree's affinoid algebras are quotients of unit-radius Tate algebras;
- the affinoid structure sheaf and analytic atlases (§§0.20–0.21);
- hybrid spaces (§0.23);
- idempotents and clopen subsets (§0.25);
- uniform units (§0.27);
- the adic comparisons (§§0.28–0.32).

**Layer 1 is partial only in the barest sense.** The Gauss points of radius r centred at 0 exist ([`TauCeti.AffineAnalytification.gaussPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.gaussPoint)). Off-centre Gauss points, discs, P¹, point types, paths and annuli do not.

**Layers 2–7 are untouched:** skeleta, metric-graph Riemann–Roch and specialization, tropicalization, faithful tropicalization, local heights and uniformization. The tree has weight-initial forms of multivariate polynomials, but nothing yet tropicalizes a subscheme of a torus.

## The frontier

- **Idempotents and clopen subsets (§0.25).** Its prerequisites, the unit criterion (§0.14) and the uniform Gelfand representation (§0.24), have both landed. What remains is the bijection between idempotents and clopen subsets of M(A).
- **Seminormed Banach rings (§0.12).** What remains is separated completion with its universal property for contractive maps, and the comparison with the native normed carrier when ‖1‖ ≤ 1. It gates contractive colimits (§0.16) and uniform units (§0.27).
- **Weighted affinoid algebras and rational representing algebras (§§0.17, 0.19).** Rational subsets of M(A) exist. What is missing is K{r⁻¹T} at arbitrary radii as Banach quotients, and the identification of rational domains with A{r⁻¹T}/(gTᵢ−fᵢ). They depend on RestrictedPowerSeries and AlgebraicModuliForArithmeticGeometry §7.10.2.
- **The analytic line (§1.1 with §0.22).** The remaining pieces are Gauss points ζ(a,r) with the criterion ζ(a,r) = ζ(b,s) ⇔ r = s and |a−b| ≤ r, closed discs as affinoid domains, and gluing two charts into P¹.
- **Isometric field amalgamation (§0.15a).** Its archimedean route was meant to use §0.26, which is now proved. The nonarchimedean route still needs the real-valued refinement of the valuation amalgamation from AdicSpacesPartII §R0.7.
