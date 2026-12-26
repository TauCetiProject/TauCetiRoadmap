<!--tauceti-status:v1 {"roadmap":"DrinfeldModulesAndTModulesPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.0 beyond Carlitz products; Init, k-admissibility, arrays (§0.1); degree descent, multi-depth sums (§0.2); d, s, t (§0.11); §§0.3–0.10, 0.12–0.14","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c8c42298fb37abcb0f8891145394d0bcf2309e6c9f1ab62f2159432c8fb47c83","roadmap":"DrinfeldModulesAndTModulesPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: DrinfeldModulesAndTModulesPartII

This file documents the status of the DrinfeldModulesAndTModulesPartII roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. The finite Carlitz products, the depth-one power sums with Carlitz's identity, prefix dominance with the collapse operators, and one of the four counting sequences are in place. Thakur's multiple zeta values, the polylogarithm values and the whole analytic side are not. Nothing has begun in Layers 1–5, and the summit, Thakur's basis theorem with Todd's dimension formula, is far off.

### Named results

- **Carlitz's identity in depth one**: the sum of the inverse n-th powers of the monic polynomials of degree d is ℓ_d^(−n) for 1 ≤ n ≤ q. This is the small-exponent identity of §0.2, and [`powerSum_eq_inv_carlitzDenominator_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/PowerSum.html#TauCeti.DrinfeldModules.powerSum_eq_inv_carlitzDenominator_pow) is its Lean form.
- **Nonvanishing of depth-one power sums**: S_d(k) ≠ 0 for every k ≥ 1, with no bound by q. This is half of the input that Thakur's nonvanishing theorem in §0.5 needs ([`powerSum_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/PowerSum.html#TauCeti.DrinfeldModules.powerSum_ne_zero)).
- **The composition law for collapses**: T_j ∘ T_i = T_(i+j−1). The collapses are monotone for prefix dominance, and a comparison after T_i persists after every T_j with j ≥ i, as in Ngo Dac §2.1 ([`collapse_collapse`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/Index.html#Composition.collapse_collapse), [`prefixLE_collapse_of_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/Index.html#Composition.prefixLE_collapse_of_le)).

### Notable definitions and infrastructure

- **The Carlitz products ℓ_d and D_d**: [`carlitzDenominator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/CarlitzProduct.html#TauCeti.carlitzDenominator) and [`carlitzExpDenominator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/CarlitzProduct.html#TauCeti.carlitzExpDenominator) are polynomials in F[θ] for an arbitrary finite F. They come with their recursions, their nonvanishing and their [absolute values at infinity](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/CarlitzProduct.html#TauCeti.inftyValuation_carlitzDenominator). They are the denominators in which the power sums and the polylogarithm values are measured.
- **The depth-one power sum S_d(k)**: [`powerSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/PowerSum.html#TauCeti.DrinfeldModules.powerSum) is defined in F(θ). It has the bound [|S_d(k)|∞ ≤ q^(−kd)](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/PowerSum.html#TauCeti.DrinfeldModules.inftyValuation_powerSum_le) at infinity, a pole of order k at each irreducible of degree d, and its exact degree when k ≤ q. These are the terms from which ζ_A is to be summed.
- **Prefix dominance on `Composition w`**: it is a [partial order](https://taucetiproject.org/docs/TauCeti/NumberTheory/DrinfeldModules/Index.html#Composition.instIsPartialOrderPrefixLE), and an index that dominates another has at least its depth. Together with the collapses, this order controls the product expansions of Layer 1 and the reductions of Layer 2.

### Roadmap coverage

Layer 0 is partial. In §0.0 only the finite Carlitz products are done. The analytic field with its embeddings, the Carlitz exponential and logarithm, Ω and π̃, dual t-motives, Anderson t-modules and the Frobenius comparisons have not landed. In §0.1 prefix dominance and the collapses are done, including the monotonicity of T_k. Init, k-admissibility, the identification of w-admissible indices with Thakur's family, arrays with characters and the support bounds have not landed. In §0.2 the depth-one sums are done up to Carlitz's identity and nonvanishing. Strict degree descent for general k and the multi-depth sums S_d(ε; s) and Si_d are missing. In §0.11, c(w) is defined with its recursion ([`restrictedCompositionCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RestrictedComposition.html#TauCeti.restrictedCompositionCount)), but d(w), s(w) and t(w) are not. Searches of the tree found nothing for the rest of Layer 0: §§0.3–0.10 and §§0.12–0.14. Layers 1–5 are untouched. Searches for Thakur's index families, Chen's coefficients, the q-shuffle product, Todd's operators, Anderson–Thakur polynomials and the basis theorems all come back empty.

## The frontier

- **Strict degree descent of S_d(k) (§0.2)**: what remains is degθ S_(d+1)(k) < degθ S_d(k) for all k ≥ 1, via the Sheats–Thakur minimum over admissible tuples. Nonvanishing is already done, and descent is the other half of what §0.5 needs.
- **The rest of §0.1**: Init, k-admissibility, the identification of w-admissible indices with Thakur's family, arrays with their characters, and the support bounds. Only Mathlib's `Composition` and the order already in place are needed.
- **Multi-depth power sums (§0.2)**: S_d(ε; s), S_(<d), Si_d and Si_(<d), with their first-variable factorisations and the character factor in depth one. These need the arrays of §0.1.
- **The counting sequences d(w), s(w), t(w) (§0.11)**: these are recursive definitions with no prerequisite, and they come next to the c(w) that is already there. The index-set counts of §0.12 then need §0.10.
- **The analytic field and the Carlitz exponential (rest of §0.0)**: the tree now holds a [completed algebraic closure](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Basic.html#TauCeti.CompletedAlgClosure) of a complete non-archimedean field. Its algebraic closedness, which the supplier contract asks for, did not turn up in the index. Entire series from RestrictedPowerSeries are also needed. After the analytic field come Thakur's zeta values (§0.3) and their nonvanishing (§0.5).
