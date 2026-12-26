<!--tauceti-status:v1 {"roadmap":"RationalAnalyticPrismatization","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"everything for solid ℚ_p-algebras: boundedness, uniform completion, Gelfand rings, †-rational localizations, Fredholm and nilperfectoid rings","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"a277462ffeea2b4fec6ab8cc4aef2ad958b5e8156173463f44778de36985f3a3","roadmap":"RationalAnalyticPrismatization","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RationalAnalyticPrismatization

This file documents the status of the RationalAnalyticPrismatization roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work so far is the Banach-ring side of the Berkovich spectrum used in Layer 1. On that side, rational subspaces, their basic topology and the normalization of points over a nonarchimedean field are now in place. Gelfand rings have not been defined, and nothing has landed for Gestalten (Layer 0), Gelfand stacks, de Rham stacks, Fargues–Fontaine curves as Gelfand stacks, the prismatization, decompletion or the comparison theorems (Layers 2–12). None of the roadmap's headline theorems is yet stated.

### Named results

None of the roadmap's named theorems has been reached. The closest results are the topological facts about rational subspaces that §1.5–1.6 rely on:

- **Rational subspaces form a basis** — at every point of the Berkovich spectrum, the [rational neighbourhoods](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.nhds_basis_isRationalSubset) form a neighbourhood basis, and the rational subspaces containing a point [cut out exactly that point](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.sInter_isRationalSubset_eq_singleton). This is the topology behind the stalks A_x with M(A_x) = {x} in §1.6.
- **Finite rational refinements** — every open cover of the spectrum has a [finite refinement by rational subspaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.exists_finite_isRationalSubset_refinement) whose interiors still cover.
- **Points over an ultrametric field** — the points of the spectrum are [exactly the multiplicative seminorms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Normalization.html#TauCeti.Spectrum.mem_range_toMulRingSeminorm_iff) that are continuous and normalized at one topologically nilpotent scalar. This is the §1.5 statement that bounded points automatically satisfy |p| = p^{-1}.

### Notable definitions and infrastructure

- **[Rational subspaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Rational.html#TauCeti.Spectrum.IsRationalSubset)** of the Berkovich spectrum, the loci {|f_i| ≤ |g| ≠ 0} with unit-ideal data. They are closed and stable under intersection and pullback along bounded maps, and they match up along maps with dense range and across completion. Once Gelfand rings and their uniform completions exist, the †-rational localizations of §1.6 will be characterized against these subsets.
- **The Berkovich spectrum of a seminormed ring**, which this roadmap imports from TropicalAndBerkovichArithmetic. It is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instCompactSpace), [nonempty for nontrivial rings](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.instNonempty) and [second countable for separable rings](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instSecondCountableTopologyOfSeparableSpace), and it is [unchanged by completion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.completionHomeomorph). These cover the compactness and metrizability that §1.5 requires of M(A^u).
- Light solid modules exist in the library (the supplier side of §1.1), but there are still no analytic rings over ℚ_{p,■} and no bounded solid ℚ_p-algebras.

### Roadmap coverage

Layer 1 is partial, and only in a weak sense. The Banach-ring statements of §1.5 hold for the spectrum of a seminormed algebra: compactness, metrizability under separability, closedness of rational subspaces and the normalization of points. Several topological prerequisites of §1.6 also hold. Everything about solid ℚ_p-algebras is absent: boundedness (1.1), the norm filtration and †-nilradical (1.2), uniform completion (1.3), Gelfand rings (1.4), M(A) for a Gelfand ring, †-rational localizations and Berkovich-étale maps (1.6), the Fredholm property (1.7) and nilperfectoid rings (1.8). Layers 0 and 2–12 are untouched. A search of the declaration index finds no Stefanich rings, Gestalten, Gelfand stacks, de Rham stacks, δ-spaces, prismatization, Sen operators or decompletion. The existing Fargues–Fontaine declarations are topological spaces of valuations, which the README itself says are not Gelfand stacks.

## The frontier

- **Gelfand rings and M(A) := M(A^u) (§§1.1–1.5).** The next step is to define bounded solid ℚ_p-algebras and the uniform completion, then define M(A) for a Gelfand ring through the existing spectrum. This is blocked on light solid analytic rings over ℚ_{p,■} and their derived module categories from AnalyticStacks, which the declaration index does not yet contain.
- **Berkovich residue fields and the comparison with Huber's Gel'fand spectrum (§1.5).** Completed residue fields already exist on the Banach side. What remains is the identification with AdicSpacesPartIII's `Huber.GelfandSpectrum` and the colimit formula M(colim A_i) = lim M(A_i).
- **†-rational localizations and stalks (§1.6).** The rational subspaces and neighbourhood bases are ready. The localizations A⟨f/g⟩_{≤1}, their idempotency and the universal property against these subsets all need the solid tensor product.
- **Gestalten (Layer 0).** These are independent of Layer 1 and build on the presentable (∞, n)-categories that EnhancedDerivedSheaves and AnalyticStacks are to supply. No Stefanich rings, Gestalten or n-affine maps exist yet.
- **Semilinear solid representations (Layer 10).** The README says this layer depends only on Layers 0–7. Its group-theoretic parts (G_r, Lazard's criterion, binomial expansions via Mahler) could be prepared ahead of the geometry, but nothing for them has landed.
