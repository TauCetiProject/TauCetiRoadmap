<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the dimension (dim M)^|ι| · dim N of σ ≀ τ (§6.2)","state":"partial"}],"readme_sha":"379aaae65444c6adf0144442629525c4ccc73f18b44479962079a1cd6858103d","roadmap":"SymmetricFunctions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 through 5 are complete. Layer 6 now has its two main theorems, Theorem A2.8 and Schur positivity of plethysm. Only one statement of the roadmap is still missing: the dimension of the representation σ ≀ τ in §6.2.

### Named results

- **Theorem A2.8, the characteristic of a wreath-induced character** — for k ≥ 1 and complex representations σ of `Sₖ` and τ of `Sₘ`, inducing the character of σ ≀ τ from the image of `Sₖ ≀ Sₘ` in `S_(mk)` gives a class function with Frobenius characteristic `(ch χ_τ)[ch χ_σ]` ([`of_stableFrobeniusCharacteristic_indClassFunction_wreathClassFunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Plethysm.html#Representation.of_stableFrobeniusCharacteristic_indClassFunction_wreathClassFunction)). A [version over ℤ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Plethysm.html#TauCeti.SymmetricFunction.map_plethysm_eq_indClassFunction_wreathClassFunction) also exists.
- **Schur positivity of plethysm** — if f and g in Λ over ℤ have nonnegative Schur coordinates, then so has `f[g]`, and in particular every `s_λ[s_μ]` is a nonnegative combination of Schur functions ([`schurBasis_repr_plethysm_nonneg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Plethysm.html#TauCeti.SymmetricFunction.schurBasis_repr_plethysm_nonneg)).
- **The Cauchy identity in two infinite alphabets** — the kernel `K = ∏ (1 − xᵢ yⱼ)⁻¹` in `R⟦x, y⟧`, made precise through its finite truncations, equals `Σ_λ s_λ(x) s_λ(y)` ([`hasSum_stableSchur_mul_stableSchur_cauchyKernel`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy/Kernel.html#TauCeti.SymmetricFunction.hasSum_stableSchur_mul_stableSchur_cauchyKernel)). Over a ℚ-algebra it is also [`exp(Σ_k p_k(x) p_k(y)/k)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/CauchyKernel.html#TauCeti.SymmetricFunction.cauchyKernel_eq_subst_exp), and the dual kernel has the same theory.
- **Λ is the free special λ-ring** — over ℤ, each element of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). So plethysm is unique and associative.
- **Gessel's expansion for skew shapes** — in QSym, `s_(λ/μ)` is the sum of `F_α` over the standard tableaux of shape λ/μ, with α the descent composition ([`toQuasisymmetricFunction_skewSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/SkewSchur.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_skewSchur)).

### Notable definitions and infrastructure

- **The representation σ ≀ τ** ([`wreathRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/WreathProduct.html#Representation.wreathRep)) of `D ≀ Sym(ι)` is functorial in both arguments, and its character is a product over the cycles of the top permutation. Together with the [block embedding](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/WreathProduct/Embedding.html#TauCeti.wreathEmbedding) into `S_(mk)`, this is what Theorem A2.8 is stated with.
- **The plethystic exponential** ([`plethysticExp`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Plethysm.html#TauCeti.CompletedSymmetricFunction.plethysticExp)) is plethysm by Ω on the completion, and it gives Littlewood's identities their closed forms.
- **The involution ω_d** ([`finiteOmega`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/FiniteOmega.html#TauCeti.finiteOmega)) of the symmetric polynomials in `d` variables agrees with ω in degrees at most `d`, and only there. With the bounded `e_μ`, `h_μ` and `p_μ` bases, it lets results about Λ be transported to finitely many variables.

### Roadmap coverage

- **Layers 1, 2, 3, 4 and 5 are done.** The last pieces of §1.6 are now proved: the power-sum and exponential forms of K and K′, and the [matrix count](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy/Kernel.html#TauCeti.SymmetricFunction.coeff_cauchyKernel) for their coefficients on ℕ × ℕ.
- **Layer 6 is partial, with one item left.** §6.1, §6.3 and §6.4 are done. §6.2 is done except for the dimension formula `(dim M)^|ι| · dim N` for σ ≀ τ, which the tree index does not state.

## The frontier

- **The dimension of σ ≀ τ (§6.2)**: the remaining step is to prove that for finite-dimensional M and N the representation σ ≀ τ on `(⨂_(i ∈ ι) M) ⊗ N` has dimension `(dim M)^|ι| · dim N`. It is the only gap this report finds against the README. No prerequisite is missing: the underlying space is a tensor power tensored with N.
