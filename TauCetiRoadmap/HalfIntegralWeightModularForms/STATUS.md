<!--tauceti-status:v1 {"roadmap":"HalfIntegralWeightModularForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"diamond operators and nebentypus spaces, cusp forms and Petersson product, Cohen's level-4 basis, expansions at other cusps, theta-multiplier facts of 0.1","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e495555df717b6973b5cf13b309dde8cccaa0c4d4cb3f712a08f330a66c25d8e","roadmap":"HalfIntegralWeightModularForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HalfIntegralWeightModularForms

This file documents the status of the HalfIntegralWeightModularForms roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly built. The carrier, its linear and product structure, finite-dimensionality and the q-expansion at ∞ are in place. Diamond operators, nebentypus spaces, cusp forms and Cohen's level-4 basis have not started. Nothing from Layers 1–7 has landed: no Hecke operators, Shimura lift, odd-rank theta series, multiplier systems, Serre–Stark theorem, plus space or Jacobi forms.

### Named results

- **Finite-dimensionality of half-integral weight spaces** — for a finite-index subgroup Γ, the forms of weight k + 1/2 on Γ make up a finite-dimensional space, because multiplication by θ embeds them into integral-weight forms of weight k + 1 on Γ ∩ Γ₁(4) ([`HalfIntegralForm.finiteDimensional`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Product.html#TauCeti.HalfIntegralForm.finiteDimensional)).
- **The transformation law of a product** — forms of weights k + 1/2 and l + 1/2 multiply to an integral-weight form of weight k + l + 1 on Γ ∩ Γ₀(4), twisted by χ₋₄(d)^{k+l+1}, and the twist is trivial on Γ₁(4) ([`HalfIntegralForm.mul_slash_of_mem_Gamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Product.html#TauCeti.HalfIntegralForm.mul_slash_of_mem_Gamma0)).
- **θ is holomorphic at every cusp** — θ(z) = jacobiTheta(2z) satisfies the branch-free cusp bound in weight 1/2. This makes θ^{2k+1} a nonzero form in every weight, so no space is trivially empty ([`HalfIntegralForm.boundedAtCusps_jacobiTheta_two_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Basic.html#TauCeti.HalfIntegralForm.boundedAtCusps_jacobiTheta_two_mul)).
- **The q-expansion at ∞** — when T ∈ Γ, a form equals the sum over n ≥ 0 of a(n)qⁿ, where the horizontal-line coefficients a(n) are Mathlib's `qExpansion` coefficients ([`HalfIntegralForm.hasSum_coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/QExpansion.html#TauCeti.HalfIntegralForm.hasSum_coeff)).
- **Fourier coefficients determine the form** — on a group containing T, two forms with the same coefficients are equal ([`HalfIntegralForm.coeff_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/QExpansion.html#TauCeti.HalfIntegralForm.coeff_injective)).

### Notable definitions and infrastructure

- [`HalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Basic.html#TauCeti.HalfIntegralForm) is the single carrier the roadmap calls for. Its transformation law has θ^{2k+1} multiplied out, and its cusp condition is a boundedness condition with no choice of branch. Every later layer is meant to work with this type.
- [`HalfIntegralForm.mulTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Product.html#TauCeti.HalfIntegralForm.mulTheta) is the injective map f ↦ fθ into integral-weight forms. It is the bridge Cohen's dimension count in 0.6 is designed to use.
- [`HalfIntegralForm.coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/QExpansion.html#TauCeti.HalfIntegralForm.coeff) gives the Fourier coefficients as line integrals and is linear without any period hypothesis. These are the coefficients the Hecke operators and the Shimura lift of Layer 1 are written in.

### Roadmap coverage

**Layer 0 is partial.**

- **0.2 is done:** the carrier, with ext, the law in j-form, θ^{2k+1} and restriction to subgroups.
- **0.3 is mostly done:** the vector-space structure, products of two half-integral forms, the map m_θ, finite-dimensionality and the period-one Fourier expansion. Still missing are products with integral-weight forms and the expansions at the other cusps, including the equivalence of the cusp bound with Shimura's condition.
- **0.1 is not established here as standalone results.** The fact j(T, z) = 1 is used, but the cocycle law, j(−I, z) = 1 and the formula for j^{2k+1} are not.
- **0.4–0.6 are untouched.**

**Layers 1 through 7 are untouched.**

## The frontier

- **Diamond operators and nebentypus spaces (0.4).** Define ⟨d⟩ on forms on Γ₁(N) and M_{k+1/2}(N, χ) as its eigenspaces. Then prove the nebentypus law, the direct-sum decomposition, and that the space is zero for odd χ. This needs the cocycle law and j(−I, z) = 1 from 0.1, along with Tau Ceti's `diamondOpHom` and `modFormCharSpace`. Every later layer is stated on these spaces.
- **The remainder of 0.3.** Prove the expansion of f(Az)(cz + d)^{−(2k+1)/2} at each cusp, with its width and multiplier phase, and show that boundedness is equivalent to the absence of negative exponents. Also needed is the product of a half-integral form with an integral-weight form, carrying the twist χ₋₄(d)^l.
- **Cusp forms and the Petersson product (0.5).** This covers `IsCuspForm` and `cuspSpace`, Hecke's decay bound a(n) = O(n^{k/2+1/4}), the Petersson product with its positivity, and the Eisenstein complement. It also includes the identification with the cusp forms of GeometryOfNumbersAndQuadraticArithmetic §4.3.
- **Cohen's basis at level 4 (0.6).** The target is dim M_{k+1/2}(Γ₀(4)) = ⌊k/2⌋ + 1 together with the cusp-form dimensions. The map m_θ is now available. The count still needs the dimension of M_{k+1}(Γ₀(4), χ₋₄^{k+1}) from the modular-forms roadmap, or the valence formula, plus the order of θ at the cusp 1/2.
- **Hecke operators T(p²) (1.1).** This is the first step of Layer 1, and it depends on the nebentypus spaces of 0.4.
