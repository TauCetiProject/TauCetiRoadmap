<!--tauceti-status:v1 {"roadmap":"HochschildHomologyAndHKR","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"HH₀(A,M) ≅ M/[A,M] (§3.1), twisted square-zero extensions and their classification by HH² (§§3.5–3.6)","state":"partial"},{"id":"Layer 4","remaining":"the bimodule–ModuleCat Aᵉ equivalence (§4.1), HH as Ext (§4.4) and as Tor (§4.5)","state":"partial"},{"id":"Layer 5","remaining":"graded-algebra packaging of HH^•(A,A), normalised cochains closed under cup, Yoneda comparison (§§5.3–5.4)","state":"partial"},{"id":"Layer 6","remaining":"the A∞ dictionary (§6.1), comparison with derived chains (§6.3) and the flat clauses of §6.4","state":"partial"},{"id":"Layer 7","remaining":"§7.5 evaluation formulas of the HKR cocycles on antisymmetrised chains","state":"partial"},{"id":"Layer 8","remaining":"Koszul–bar comparison, HH of polynomial algebras, top degree and Jacobian (§§8.3–8.5)","state":"partial"},{"id":"Layer 9","remaining":"the homological and cohomological HKR theorems for smooth algebras","state":"untouched"}],"readme_sha":"21b1a9a7b6bb336fb40faddc17e1afc656473cc9d0d56486eb6bc17be148b009","roadmap":"HochschildHomologyAndHKR","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: HochschildHomologyAndHKR

This file documents the status of the HochschildHomologyAndHKR roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. Layer 7 is done apart from one family of evaluation formulas. Layers 3, 4, 5, 6 and 8 are partial: the main gap is the identification of Hochschild (co)homology with `Ext` and `Tor` over `Aᵉ`. The smooth HKR theorems of Layer 9 have not begun.

### Named results

- **The normalisation theorem for Hochschild chains** — over every commutative ring, the quotient of `C_•(A, M)` by the degenerate chains, whose terms are `M ⊗ Ā^{⊗n}`, is a homotopy equivalence ([`homotopyEquivNormalizedBimoduleHochschildChainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Normalized.html#TauCeti.homotopyEquivNormalizedBimoduleHochschildChainComplex)).
- **The bar resolution** — for `A` projective over `k`, the two-sided bar complex is a projective resolution of `A` over its enveloping algebra. ([`hochschildBarResolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Bar/Resolution.html#TauCeti.hochschildBarResolution)).
- **Graded commutativity of the cup product** — Gerstenhaber's homotopy formula, `g ∪ f − (−1)^{pq} f ∪ g = δf ∘ g + (−1)^q (δ(f ∘ g) − f ∘ δg)`, makes `HH^•(A, A)` graded commutative ([`cup_gradedComm`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/CupProduct/GradedCommutative.html#TauCeti.hochschildBimoduleCohomology.cup_gradedComm)).
- **`Ext` and `Tor` of the polynomial diagonal** — for `P` polynomial in `m` variables over any commutative ring, the Koszul resolution gives `Extʲ_{Pᵉ}(P, P) ≅ ⋀ʲ (Pᵐ)*` ([`diagonalExtLinearEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/Diagonal.html#MvPolynomial.diagonalExtLinearEquiv)) and `Torⱼ(P, P) ≅ ⋀ʲ Pᵐ`.
- **Injectivity of the Hochschild–Kostant–Rosenberg map** — when `Ω¹_{R/k}` is finite projective, `ξ ↦ ((a₁, …, aₙ) ↦ ξ(da₁ ∧ ⋯ ∧ daₙ))` from polyvector fields to normalised cocycles is injective ([`hkrMap_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/HKR.html#TauCeti.hkrMap_injective)).

### Notable definitions and infrastructure

- **The Hochschild complexes.** The [chain complex](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Basic.html#TauCeti.hochschildChainComplex) and [cochain complex](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Bimodule.html#TauCeti.hochschildBimoduleCochainComplex) are functorial and have long exact sequences in the coefficients. Cochains are also [bimodule maps out of the bar complex](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Bar.html#TauCeti.hochschildBarCochainIso).
- **Antisymmetrisation and projection on the classical complex.** For every commutative `R` there is the [antisymmetrisation map](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/HKR.html#TauCeti.formsToHochschildCommHomology) `εₙ : Ωⁿ → HHₙ(R, R)`, and the projection `πₙ` back to forms satisfies `πₙ ∘ εₙ = n!`. Both are natural, and in degree one they give `HH₁(R, R) ≅ Ω¹`.
- **The Koszul bimodule resolution** ([`diagonalKoszulResolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/Diagonal.html#MvPolynomial.diagonalKoszulResolution)). It is the small resolution that §8.3 compares with the bar resolution.

### Roadmap coverage

- **Layers 1 and 2** are done. §2.1 now holds.
- **Layer 7** is done except the §7.5 evaluation formulas of the HKR cocycles on antisymmetrised chains.
- **Layer 3** is partial. §§3.2–3.4 hold. The submodule `[A, M]` and `M ⊗_{Aᵉ} A ≅ M/[A, M]` exist, but no statement `HH₀(A, M) ≅ M/[A, M]` (§3.1) was found. Twisted square-zero extensions and their `HH²` classification (§§3.5–3.6) were not found.
- **Layer 4** is partial. §§4.2–4.3 are done. §4.1 has the right `Aᵉ`-structure, the swap of `(Aᵉ)ᵐᵒᵖ` and the balanced tensor identity, but no equivalence of bimodules with `ModuleCat Aᵉ` was found. `HH ≅ Ext` (§4.4) and `HH ≅ Tor` (§4.5) were not found.
- **Layer 5** is partial. The cup product is associative and unital on classes. The graded-algebra packaging, closure of normalised cochains under cup and the Yoneda comparison (§§5.3–5.4) were not found.
- **Layer 6** is partial. §6.2 is done, and §6.4(a)–(c) hold on the classical complex for every commutative `R`. The `A∞` dictionary (§6.1), the comparison with derived chains (§6.3) and the flat comparisons of §6.4 were not found.
- **Layer 8** is partial. §§8.1–8.2 are done. The comparison with the bar resolution, HH of polynomial algebras and the top degree (§§8.3–8.5) were not found.
- **Layer 9** is untouched.

## The frontier

- **Hochschild cohomology as `Ext` (§4.4)**: send a cocycle to `extMk` of its bimodule map out of the bar resolution, for `A` projective over `k`. With the diagonal `Ext` computation this would give `HH^•` of polynomial algebras through the Koszul resolution.
- **Hochschild homology as `Tor` (§4.5)**: build `M ⊗_{Aᵉ} −`, its left derived functors and the flat-resolution argument, for `A` flat over `k`.
- **The evaluation formulas of §7.5**: evaluate the determinant cocycle and the cup product of derivations on `εₙ(r₀ dr₁ ∧ ⋯ ∧ drₙ)`. This would finish Layer 7.
- **Koszul versus bar (§8.3) and HH of polynomial algebras (§8.4)**: the alternation chain map `K(R) → B_•(R)` and its homotopy inverse. Then comes the bijectivity of `εₙ` for polynomial algebras, the step towards the smooth HKR theorems of Layer 9.
- **The rest of the low degrees (§§3.1, 3.5–3.6)**: state `HH₀(A, M) ≅ M/[A, M]` from the existing quotient, then build twisted square-zero extensions and their `HH²` classification.
