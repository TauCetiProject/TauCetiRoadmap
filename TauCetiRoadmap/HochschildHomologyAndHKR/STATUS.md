<!--tauceti-status:v1 {"roadmap":"HochschildHomologyAndHKR","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1: the normalised chain complex N_•(A,M) and its homotopy equivalence with C_•(A,M)","state":"partial"},{"id":"Layer 3","remaining":"HH₀(A,M) ≅ M/[A,M] (§3.1), twisted square-zero extensions and their classification by HH² (§§3.5–3.6)","state":"partial"},{"id":"Layer 4","remaining":"bimodules as Aᵉ-modules, the bar resolution, HH as Ext and Tor over Aᵉ","state":"untouched"},{"id":"Layer 5","remaining":"graded-algebra packaging of HH^•(A,A), normalised cochains closed under cup, Yoneda comparison (§§5.3–5.4)","state":"partial"},{"id":"Layer 6","remaining":"comparisons with DGAInfinity and derived chains, Gerstenhaber's homotopy formula, antisymmetrisation on the classical complex","state":"untouched"},{"id":"Layer 7","remaining":"§7.5 evaluation formulas of the HKR cocycles on antisymmetrised chains, which need §6.4(a)","state":"partial"},{"id":"Layer 8","remaining":"the Koszul bimodule resolution, its comparison with the bar resolution, HH of polynomial algebras (§§8.2–8.5)","state":"partial"},{"id":"Layer 9","remaining":"the homological and cohomological HKR theorems for smooth algebras","state":"untouched"}],"readme_sha":"21b1a9a7b6bb336fb40faddc17e1afc656473cc9d0d56486eb6bc17be148b009","roadmap":"HochschildHomologyAndHKR","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HochschildHomologyAndHKR

This file documents the status of the HochschildHomologyAndHKR roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, and Layer 7 is done apart from the evaluation formulas, which wait on Layer 6. The cohomological HKR map exists, together with its injectivity and the `n!` class identity. Normalisation, low degrees, the cup product and the polynomial diagonal are partial. The bar resolution, the Layer 6 comparisons and the smooth HKR theorems have not begun.

### Named results

- **Injectivity of the Hochschild–Kostant–Rosenberg map**: when `Ω¹_{R/k}` is finite projective, the map from polyvector fields to normalised Hochschild cocycles, `ξ ↦ ((a₁, …, aₙ) ↦ ξ(da₁ ∧ ⋯ ∧ daₙ))`, is injective ([`hkrMap_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/HKR.html#TauCeti.hkrMap_injective)).
- **The determinant class is `n!` times the cup product**: for derivations of any commutative algebra, `⟨D₁, …, Dₙ⟩ − n! · (D₁ ∪ ⋯ ∪ Dₙ)` is a coboundary. This is proved without Gerstenhaber's formula ([`detCochain_sub_factorial_smul_cupDerivations_mem_coboundaries`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/CupProduct/Derivations.html#TauCeti.detCochain_sub_factorial_smul_cupDerivations_mem_coboundaries)).
- **The evaluation pairing below the first non-projective homology**: if the chains are `R`-projective and `HHⱼ(R, R)` is projective for `j < n`, then `HHⁱ(R, M) → Hom_R(HHᵢ(R, R), M)` is bijective for `i ≤ n` ([`hochschildEvaluationPairing_bijective_of_projective_homology_lt`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/EvaluationPairing.html#TauCeti.hochschildEvaluationPairing_bijective_of_projective_homology_lt)).
- **The normalisation theorem for cochains**: over every commutative ring, the inclusion of normalised cochains is a homotopy equivalence ([`homotopyEquivHochschildBimoduleNormalizedCochainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Normalized/Basic.html#TauCeti.homotopyEquivHochschildBimoduleNormalizedCochainComplex)). The same holds for the pinned complex underlying cyclic cohomology.
- **The HKR isomorphism in degree one**: `HH₁(R, R) ≅ Ω¹_{R/k}` for every commutative `R`, stated on normalised chains ([`hkrOneEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/One.html#TauCeti.normalizedHochschildChains.hkrOneEquiv)).

### Notable definitions and infrastructure

- **The Hochschild complexes, with functoriality and long exact sequences.** The [chain complex](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Basic.html#TauCeti.hochschildChainComplex) and the [cochain complex](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Bimodule.html#TauCeti.hochschildBimoduleCochainComplex) come from a simplicial and a cosimplicial module. Both are functorial, and the cochain side accepts nonunital algebra homomorphisms. Both have long exact sequences in the coefficients, such as [`hochschildHomologyδ`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/LongExactSequence.html#TauCeti.hochschildHomologyδ).
- **The `R`-linear complexes of a commutative algebra** ([`hochschildCommBimoduleCochainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Commutative.html#TauCeti.hochschildCommBimoduleCochainComplex)). Through the identification of cochains with the `R`-dual of the chains, these make the evaluation pairing and the `R`-linear HKR map possible.
- **Polyvector fields and the regular diagonal.** [Polyvector fields](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/Polyvector.html#KaehlerDifferential.Polyvector) are dual to forms and can be transported along isomorphisms. On the polynomial side, the elements `Xᵢ ⊗ 1 − 1 ⊗ Xᵢ` are [weakly regular](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Diagonal.html#MvPolynomial.isWeaklyRegular_ofFn_X_tmul_one_sub_one_tmul_op_X) and generate the diagonal ideal, which is the input to the Koszul resolution.

### Roadmap coverage

- **Layer 1** is done, now including §1.5, the `R`-module structure for commutative algebras.
- **Layer 7** is done except one item in §7.5: the evaluation formulas of the HKR cocycles on antisymmetrised chains, which need §6.4(a).
- **Layer 2** is partial. §2.2 is done, including the comparison with the pinned dual-bimodule complex. The normalised chain complex `N_•(A, M)` and its homotopy equivalence (§2.1) are not found.
- **Layer 3** is partial. §3.2, §3.3 and §3.4 hold, but `HH₀(A, M) ≅ M/[A, M]` (§3.1) and twisted square-zero extensions with their `HH²` classification (§§3.5–3.6) are not found.
- **Layer 5** is partial. The cup product is associative and unital on classes, but the graded-algebra packaging, closure of normalised cochains under cup, and the Yoneda comparison (§§5.3–5.4) are not found.
- **Layer 8** is partial. §8.1 is done, but there is no Koszul bimodule resolution and no computation of HH of polynomial algebras.
- **Layers 4, 6 and 9** are untouched. A search finds no bimodule–`Aᵉ`-module equivalence, bar resolution or `Ext`/`Tor` comparison, no Gerstenhaber formula or antisymmetrisation on the classical complex, and no smooth HKR theorem. Only the multiplication map of the enveloping algebra exists, built for §8.1.

## The frontier

- **Normalised chains (§2.1)**: the quotient by degenerate chains, `N_n ≅ M ⊗ Ā^{⊗n}`, and its homotopy equivalence with `C_•(A, M)`, by the planned Dold–Kan route. This would complete Layer 2.
- **The rest of the low degrees (§§3.1, 3.5–3.6)**: `HH₀(A, M) ≅ M/[A, M]`, then twisted square-zero extensions and the classification of `k`-split extensions by `HH²(A, M)`.
- **The Koszul bimodule resolution (§§8.2–8.5)**: build it from the regular diagonal sequence that now exists, and compute HH of polynomial algebras. The comparison with the bar resolution (§8.3) needs Layer 4.
- **The bar resolution (Layer 4)**: the equivalence of bimodules with `Aᵉ`-modules, the bar resolution, and `HH` as `Ext` and `Tor`. The Yoneda comparison of §5.4 also waits on it.
- **Antisymmetrisation on the classical complex (§6.4)**: the remaining evaluation formulas of §7.5 need it, and the homological HKR theorem needs it as well. Together with Layers 4 and 8 it leads to the smooth HKR theorems of Layer 9.
