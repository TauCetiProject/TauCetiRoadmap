<!--tauceti-status:v1 {"roadmap":"HochschildHomologyAndHKR","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the equivalence of A-bimodules with ModuleCat Aᵉ (§4.1)","state":"partial"},{"id":"Layer 5","remaining":"graded-algebra packaging of HH^•(A,A), normalised cochains closed under cup, Yoneda comparison (§§5.3–5.4)","state":"partial"},{"id":"Layer 6","remaining":"the A∞ dictionary (§6.1), comparison with derived chains (§6.3) and the flat clauses of §6.4","state":"partial"},{"id":"Layer 7","remaining":"§7.5 evaluation formulas of the HKR cocycles on antisymmetrised chains","state":"partial"},{"id":"Layer 8","remaining":"HH of polynomial algebras in several variables (§8.4; only k[X] homology is done) and the top degree and Jacobian (§8.5)","state":"partial"},{"id":"Layer 9","remaining":"the homological and cohomological HKR theorems for smooth algebras","state":"untouched"}],"readme_sha":"21b1a9a7b6bb336fb40faddc17e1afc656473cc9d0d56486eb6bc17be148b009","roadmap":"HochschildHomologyAndHKR","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: HochschildHomologyAndHKR

This file documents the status of the HochschildHomologyAndHKR roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done. Layer 4 is done except one categorical packaging step, and Layer 7 is done except one family of evaluation formulas. Hochschild (co)homology is now `Ext` and `Tor` over `Aᵉ`. Layers 5, 6 and 8 are partial. The main gap is the Hochschild (co)homology of polynomial algebras in several variables. The smooth HKR theorems of Layer 9 have not begun.

### Named results

- **Hochschild cohomology as `Ext`**: for `A` projective over `k`, `HHⁿ(A, M) ≅ Extⁿ_{Aᵉ}(A, M)` naturally in `M`. The class of a cocycle goes to the class of its bimodule map out of the bar resolution ([`hochschildBimoduleCohomologyExtEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Ext.html#TauCeti.hochschildBimoduleCohomologyExtEquiv)).
- **Hochschild homology as `Tor`**: for `A` flat over `k`, `HHₙ(A, M) ≅ Torₙ^{Aᵉ}(M, A)`, proved by showing that flat resolutions compute balanced `Tor` ([`hochschildHomologyIsoBalancedTor`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Tor.html#TauCeti.hochschildHomologyIsoBalancedTor)).
- **`HH²` classifies split square-zero extensions**: isomorphism classes of `k`-split square-zero extensions of `A` by `M` correspond bijectively to `HH²(A, M)`, with class zero for the split ones ([`equivHochschildBimoduleCohomology`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/SquareZeroExtension/Classification.html#TauCeti.LinearlySplitSqZeroExt.equivHochschildBimoduleCohomology)).
- **Graded commutativity of the cup product**: by Gerstenhaber's homotopy formula, `HH^•(A, A)` is graded commutative ([`cup_gradedComm`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/CupProduct/GradedCommutative.html#TauCeti.hochschildBimoduleCohomology.cup_gradedComm)).
- **Injectivity of the Hochschild–Kostant–Rosenberg map**: when `Ω¹_{R/k}` is finite projective, the map `ξ ↦ ((a₁, …, aₙ) ↦ ξ(da₁ ∧ ⋯ ∧ daₙ))` from polyvector fields to normalised cocycles is injective ([`hkrMap_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/HKR.html#TauCeti.hkrMap_injective)).

### Notable definitions and infrastructure

- **The bar resolution** ([`hochschildBarResolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Bar/Resolution.html#TauCeti.hochschildBarResolution)). Cochains are the bimodule maps out of it, and chains are [its tensor product with `M` over `Aᵉ`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Bar/Tensor.html#TauCeti.hochschildBarTensorIso). These two identifications are what carry the `Ext` and `Tor` comparisons.
- **The Koszul resolution of the polynomial diagonal and its comparison with the bar resolution** ([`diagonalKoszulBarHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Bar/Koszul.html#MvPolynomial.diagonalKoszulBarHomotopyEquiv)). Antisymmetrisation is a homotopy equivalence between the two resolutions. This is the small complex from which §8.4 is meant to read off `HH` of polynomial algebras.
- **Antisymmetrisation on the classical complex** ([`formsToHochschildCommHomology`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/HKR.html#TauCeti.formsToHochschildCommHomology)). The map `εₙ : Ωⁿ → HHₙ(R, R)` exists for every commutative `R`, and the projection back to forms gives `πₙ ∘ εₙ = n!`.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is done. §3.1 is [`M/[A, M] ≃ HH₀(A, M)`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Basic.html#TauCeti.quotientBimoduleCommutatorEquivHochschildHomologyZero). §3.5 gives twisted extensions, which are associative exactly for cocycles. §3.6 gives the `HH²` classification, together with the comparison with Tau Ceti's commutative extensions and the roadmap's counterexamples.
- **Layer 4** is done except §4.1. The `Aᵉ`-structures, bimodule maps as `Aᵉ`-linear maps and `M ⊗_{Aᵉ} A ≅ M/[A, M]` exist, but no equivalence between bimodules and `ModuleCat Aᵉ` was found.
- **Layer 7** is done except the §7.5 evaluation formulas of the HKR cocycles on antisymmetrised chains.
- **Layer 5** is partial. The cup product is associative and unital on classes. The graded-algebra packaging of `HH^•(A, A)`, closure of normalised cochains under cup and the Yoneda comparison (§§5.3–5.4) were not found.
- **Layer 6** is partial. §6.2 is done, and §6.4(a)–(c) hold on the classical complex. A [Gerstenhaber bracket on `HH^•(A, A)`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/GerstenhaberBracket.html#TauCeti.hochschildBimoduleCohomology.bracket) is now defined directly, with the Leibniz rule and graded antisymmetry. The `A∞` dictionary of §6.1, the comparison with derived chains (§6.3) and the flat clauses of §6.4 were not found.
- **Layer 8** is partial. §§8.1–8.3 are done. §8.4 holds only for one variable: `εₙ` is [bijective for `k[X]`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Polynomial.html#TauCeti.formsToHochschildCommHomology_polynomial_bijective) over every `k`. The several-variable statements, the cohomology basis `[∂_I ∪]` and §8.5 were not found.
- **Layer 9** is untouched.

## The frontier

- **Hochschild (co)homology of polynomial algebras (§8.4)**: all the inputs now exist, namely `HH ≅ Ext`, `HH ≅ Tor`, the diagonal `Ext` and `Tor` of the Koszul resolution, and the Koszul–bar equivalence. What remains is to compose them and identify the bases `εₙ(dX_I)` and `[∂_{i₁} ∪ ⋯ ∪ ∂_{iₙ}]`, their duality and the vanishing above degree `m`. The Jacobian statement of §8.5 and Layer 9 come after this.
- **The evaluation formulas of §7.5**: evaluate the determinant cocycle and the cup product of derivations on `εₙ(r₀ dr₁ ∧ ⋯ ∧ drₙ)`. This would finish Layer 7.
- **The cup product as the Yoneda product (§§5.3–5.4)**: with the `Ext` isomorphism in place, compute `Ext.comp` of `extMk` classes on projective resolutions and compare it with `∪`. The graded-algebra packaging of `HH^•(A, A)` also remains.
- **Bimodules as `ModuleCat Aᵉ` (§4.1)**: the equivalence of categories itself. It is the last missing piece of Layer 4.
- **The comparisons of Layer 6**: the `A∞` dictionary of §6.1, which should match the new bracket with the one DGAInfinity provides, and the identification with derived Hochschild chains for flat `A` (§6.3).
