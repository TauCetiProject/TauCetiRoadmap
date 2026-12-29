<!--tauceti-status:v1 {"roadmap":"TropicalAndBerkovichArithmetic","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.12, pushouts, §0.17 affinoids, §§0.20–0.21 sheaves/atlases, §0.23, clopen→idempotent in §0.25, uniform units and §§0.28–0.31, finite étale part of §0.32","state":"partial"},{"id":"Layer 1","remaining":"only Gauss points centred at 0; off-centre Gauss points, discs, P¹ compactness, point types, paths and annuli remain","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1613718e569b03bc215954385f9c18d4994ca79746b600a80625897bfb711d90","roadmap":"TropicalAndBerkovichArithmetic","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: TropicalAndBerkovichArithmetic

This file documents the status of the TropicalAndBerkovichArithmetic roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's spectral theory is broadly in place: compactness, nonemptiness, the spectral formula, the unit criterion, residue fields, the Gelfand transform, archimedean fields, filtered colimits and residue-field detection of surjectivity. The idempotent correspondence and the adic comparisons are only partly there, and the Banach-ring category, pushouts, affinoid algebras and analytic structure sheaves have not been started. Layer 1 has only Gauss points centred at 0. Layers 2–7 are untouched.

### Named results

- **Berkovich's spectral formula.** The spectral seminorm lim‖aⁿ‖^(1/n) is the maximum of x(a) over M(A), and the maximum is attained ([`TauCeti.Spectrum.smoothingFun_eq_sSup`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.smoothingFun_eq_sSup)).
- **The unit criterion.** An element is a unit exactly when every point of the spectrum is positive on it ([`TauCeti.Spectrum.isUnit_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Units.html#TauCeti.Spectrum.isUnit_iff)).
- **Ostrowski's theorem for complete archimedean fields.** A complete normed field with ‖2‖ > 1 is ℝ or ℂ with the usual absolute value raised to a unique power 0 < α ≤ 1 ([`NormedField.existsUnique_rpow_ringEquiv_real_or_complex`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Archimedean.html#NormedField.existsUnique_rpow_ringEquiv_real_or_complex)).
- **Surjectivity is detected on residue fields.** Over a commutative Banach ring, a linear map onto a finitely generated module is surjective exactly when it is surjective after base change to every H(x) ([`LinearMap.surjective_iff_forall_surjective_baseChange_berkovichResidueField`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Surjectivity.html#LinearMap.surjective_iff_forall_surjective_baseChange_berkovichResidueField)).
- **The spectrum of a filtered colimit.** For a directed system along norm-decreasing maps, the spectrum of the completed direct limit is the inverse limit of the spectra ([`TauCeti.Spectrum.completionDirectLimitHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/DirectLimit.html#TauCeti.Spectrum.completionDirectLimitHomeomorph)).

### Notable definitions and infrastructure

- **The Berkovich spectrum** ([`TauCeti.Spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum)) is the compact Hausdorff space of norm-dominated multiplicative seminorms. It comes with pullback along bounded maps and is invariant under completion and under [uniform completion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralCompletion.html#TauCeti.SpectralCompletion.spectrumHomeomorph).
- **Analytification of schemes** ([`TauCeti.SchemeAnalytification`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SchemeAnalytification.html#TauCeti.SchemeAnalytification)) is (X/k)^an for a scheme X over a seminormed base k, as a topological space. Its points are pairs of a scheme point and a seminorm. It is functorial and [Hausdorff for separated X](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SchemeAnalytification.html#TauCeti.SchemeAnalytification.instT2Space), locally compact for X locally of finite type, and its fibres over M(k) are identified with base changes. It goes beyond the affine case.
- **The map to the adic spectrum** M(A) → Spa(A, A⁺) is [injective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Berkovich.html#TauCeti.Spectrum.toSpa_injective) when some unit has a constant value c < 1 on M(A). It is the start of the Berkovich–adic comparisons.

### Roadmap coverage

**Layer 0 is partial.** The following are done:
- §§0.1–0.11, 0.13, 0.14, 0.24 and 0.26;
- §0.15, residue fields;
- the filtered-colimit half of §0.16;
- the module half of §0.32;
- the rational-trace and encircling part of §0.29.

The following are partial:
- §0.15a: only the nonarchimedean amalgamation over a nontrivially normed base exists ([`TauCeti.exists_isometry_isAlgClosed`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Amalgamation.html#TauCeti.exists_isometry_isAlgClosed)), with no trivial or archimedean case.
- §0.19: rational subsets exist, but their representing algebras do not.
- §0.22: the topological analytification exists, but compactness for proper X, scalar extension and GAGA do not.
- §0.25: only injectivity of idempotents into clopen subsets.
- §0.27: only the value identity x(z) = c and the analytic-field case.
- §0.28: only the injective map to Spa.

No declarations were found for the following:
- §0.12, the normalized Banach-ring category;
- pushouts and general colimits;
- §0.17, weighted affinoids;
- §§0.20–0.21, structure sheaf and atlases;
- §0.23, hybrid spaces;
- §§0.30–0.31.

**Layer 1 is partial.** Only the Gauss points of radius r centred at 0 exist ([`TauCeti.AffineAnalytification.gaussPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.gaussPoint)).

**Layers 2–7 are untouched.** The searches found no skeleta, metric graphs, tropicalization, model measures or Schottky uniformization.

## The frontier

- **Idempotents and clopen subsets (§0.25).** What remains is that every clopen subset of M(A) is cut out by an idempotent. That is the Newton-lifting and Laurent-gluing argument, and the uniform completion it starts from now exists.
- **Uniform units and the rank-one adic quotient (§§0.27–0.28).** The value identity for uniform units and the injective map to Spa are in place. What remains:
  - defining the uniform-unit hierarchy and characterizing trivial spectrum;
  - the homeomorphism with the normalized spectrum;
  - the maximal Hausdorff quotient Spa → M(A), which needs DiamondsAndVStacks §D5.13.
- **Pushouts and the Banach-ring category (§§0.12, 0.16).** Filtered colimits are done. What remains is the completed ℓ¹ tensor product as pushout, with spectrum surjecting onto the fibre product. That needs §0.15a in the trivial and archimedean cases.
- **The analytic line (§1.1).** Scheme analytification now provides a carrier for P¹ᵃⁿ. Still missing are Gauss points ζ(a,r) with the criterion ζ(a,r) = ζ(b,s) ⇔ r = s and |a−b| ≤ r, discs as affinoid domains (blocked on §0.17), and compactness of P¹ᵃⁿ.
- **Finite étale surjectivity (§0.32).** What remains is that M(B) → M(A) is surjective for faithfully finite étale B, and open under uniform-unit hypotheses. Openness needs the Hausdorff localizations of §0.29.
