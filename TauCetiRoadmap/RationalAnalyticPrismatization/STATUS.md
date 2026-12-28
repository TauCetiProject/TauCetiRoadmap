<!--tauceti-status:v1 {"roadmap":"RationalAnalyticPrismatization","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"everything for solid ℚ_p-algebras: boundedness, uniform completion, Gelfand rings, †-rational localizations, Fredholm and nilperfectoid rings","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"§10.4 for uniform pro-p groups, the Hopf algebra C_{r,ϖ} and G^Bin; §§10.1–10.3 and 10.5–10.12 entirely","state":"partial"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"a277462ffeea2b4fec6ab8cc4aef2ad958b5e8156173463f44778de36985f3a3","roadmap":"RationalAnalyticPrismatization","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: RationalAnalyticPrismatization

This file documents the status of the RationalAnalyticPrismatization roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two strands have started, and neither is complete. On the Banach-ring side of Layer 1, the Berkovich spectrum has rational subspaces and normalized points, but Gelfand rings are not yet defined. In Layer 10, §10.4 has Lazard's criterion and the binomial-analytic function algebras on ℤ_p^ι, though not yet for p-adic Lie groups or analytic groups. Nothing has landed for Gestalten, Gelfand stacks, de Rham stacks, δ-stacks, the prismatization or the comparison theorems, and none of the roadmap's summit theorems is stated.

### Named results

- **Lazard's criterion on ℤ_p^ι** — a continuous function into a complete ultrametric ℚ_p-module is locally analytic exactly when its multivariable Mahler coefficients satisfy ‖c_α‖ r^{|α|} → 0 for some r > 1 ([`MvLocallyAnalytic.mem_range_eval_iff_exists_tendsto`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/MvAnalyticStage/Mahler.html#TauCeti.MvLocallyAnalytic.mem_range_eval_iff_exists_tendsto)).
- **Amice's theorem in several variables** — the scaled binomial functions ∏_i ⌊α_i/p^h⌋! binom(z_i, α_i) give an isometric isomorphism from null families onto the stage of functions analytic on the polydiscs of level h ([`MvAnalyticStage.amiceEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/MvAnalyticStage/Amice.html#TauCeti.MvAnalyticStage.amiceEquiv)).
- **Mahler's theorem in several variables** — taking Mahler coefficients is an isometric isomorphism from continuous functions on ℤ_p^ι onto null families ([`PadicInt.mvMahlerEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MahlerBasis/Pi.html#TauCeti.PadicInt.mvMahlerEquiv)). This is the iterated form of Mathlib's `PadicInt.mahlerEquiv` that §10.4 asks for.
- **Rational subspaces form a basis** — at every point of the Berkovich spectrum, the [rational neighbourhoods](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.nhds_basis_isRationalSubset) form a neighbourhood basis, and every open cover has a [finite rational refinement](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.exists_finite_isRationalSubset_refinement). §1.6 uses this topology for stalks and strict closed covers.
- **Points over an ultrametric field** — the points of the spectrum are [exactly the multiplicative seminorms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Normalization.html#TauCeti.Spectrum.mem_range_toMulRingSeminorm_iff) that are continuous and normalized at one topologically nilpotent scalar. This is the §1.5 comparison of the two notions of point.

### Notable definitions and infrastructure

- **[Binomial-analytic functions](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MahlerBasis/BinomialAnalytic.html#TauCeti.PadicInt.binomialAnalyticSubalgebra)** of radius ρ on ℤ_p^ι form a subalgebra, and their [integral version](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MahlerBasis/BinomialAnalytic.html#TauCeti.PadicInt.integralBinomialAnalyticSubring) forms a subring. They cover the subalgebra half of the module C_{r,ϖ}(G, Λ°) in coordinates, with one radius per coordinate standing in for the p-valuation weights.
- **[Rational subspaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.IsRationalSubset)** of the Berkovich spectrum are closed, stable under intersection and under pullback along bounded maps, and compatible with completion. The †-rational localizations of §1.6 will be characterized against them.
- **The Berkovich spectrum of a seminormed ring** is imported from TropicalAndBerkovichArithmetic. It is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instCompactSpace), [second countable for separable rings](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instSecondCountableTopologyOfSeparableSpace) and [unchanged by completion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.completionHomeomorph), which gives the metrizable compact M(A^u) that §1.5 needs.

### Roadmap coverage

Layer 1 is partial, and only on the Banach side. The §1.5 statements about the spectrum of a seminormed algebra hold, as do several topological prerequisites of §1.6. Everything about solid ℚ_p-algebras is absent: boundedness, the norm filtration, uniform completion of solid algebras, Gelfand rings, †-rational localizations, the Fredholm property and nilperfectoid rings. Layer 10 is partial, and only in §10.4:
- Lazard's criterion and the binomial-analytic subalgebras exist on ℤ_p^ι.
- The transport to a uniform pro-p group, the Hopf structure, G^Bin_{r,ϖ} and the 0-properness of BG^la × GSpec Λ → BG^Bin are missing.
- §§10.1–10.3 and 10.5–10.12 have nothing.

Layers 0, 2–9, 11 and 12 are untouched. A search of the declaration index finds no Gestalten, Stefanich rings, analytic rings over ℚ_{p,■}, Gelfand stacks, de Rham stacks, δ-spaces, prismatization, Sen operators or Tate–Sen axioms.

## The frontier

- **Lazard's criterion for uniform pro-p groups (§10.4).** The coordinate statement is proved. What remains is to state it for G ≅ ℤ_p^d through ordered coordinates, with weights τ(α) = Σ w(g_i)α_i. The index holds no uniform pro-p groups with ordered bases, which NoncommutativeAndEquivariantIwasawa §0.6 is to supply.
- **C_{r,ϖ}(G, Λ°) as a Hopf algebra (§10.4).** The subring of integral binomial-analytic functions exists for the given norm on Λ. Still to come are the version with the spectral norm |−|_ϖ of a uniform Banach algebra and the comultiplication for |p|_ϖ ≤ 1/2 and 1 < r < 2, which needs the group law to be analytic on polydiscs. The analytic group G^Bin_{r,ϖ} = GSpec(C_{r,ϖ}(G, Λ)) is further blocked on Gelfand stacks.
- **Gelfand rings and M(A) := M(A^u) (§§1.1–1.5).** These need bounded solid ℚ_p-algebras and their uniform completion. They are blocked on light solid analytic rings over ℚ_{p,■}, which the index does not contain.
- **†-rational localizations and stalks (§1.6).** The rational subspaces and neighbourhood bases are ready. The localizations A⟨f/g⟩_{≤1} and their universal property need the solid tensor product.
- **Gestalten (Layer 0).** They build on the presentable (∞, n)-categories that EnhancedDerivedSheaves and AnalyticStacks are to supply. None exist yet.
