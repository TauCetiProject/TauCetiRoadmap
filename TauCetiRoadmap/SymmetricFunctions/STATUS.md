<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.6: coefficients of K, K′ as matrix counts on ℕ × ℕ; power-sum expansions of K, K′; K and K′ as exponentials","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the dimension of σ ≀ τ (§6.2), Theorem A2.8 (§6.3), Schur positivity of plethysm (§6.4)","state":"partial"}],"readme_sha":"379aaae65444c6adf0144442629525c4ccc73f18b44479962079a1cd6858103d","roadmap":"SymmetricFunctions","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 through 5 are complete. Layer 3 closed now that the content polynomial and the exponential specialization on the completion have landed. Layer 1 is done apart from a few restatements of the Cauchy kernels in §1.6. In Layer 6, the wreath group theory, the representation σ ≀ τ and the sum over the base group are in place. Its main theorem, the plethysm of characters, and Schur positivity of plethysm are not yet proved.

### Named results

- **The Cauchy identity in two infinite alphabets**: the kernel `K = ∏_(i,j) (1 − x_i y_j)⁻¹` in `R⟦x, y⟧` equals `Σ_λ s_λ(x) s_λ(y)` ([`hasSum_stableSchur_mul_stableSchur_cauchyKernel`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy/Kernel.html#TauCeti.SymmetricFunction.hasSum_stableSchur_mul_stableSchur_cauchyKernel)). The product formula is read through finite truncations, which [determine the kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy/Kernel.html#TauCeti.SymmetricFunction.eq_cauchyKernel_iff). The dual identity has the same form.
- **The coproduct formula for Schur functions**: `Δ s_λ = Σ_(μ ≤ λ) s_μ ⊗ s_(λ/μ)` ([`comul_of_stableSchur_shapePartition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.comul_of_stableSchur_shapePartition)). It also has a Littlewood–Richardson form.
- **Gessel's expansion for skew shapes**: `ι(s_(λ/μ))` is the sum of `F_α` over the standard tableaux of shape λ/μ, with α the descent composition ([`toQuasisymmetricFunction_skewSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/SkewSchur.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_skewSchur)).
- **Λ is the free special λ-ring**: over ℤ, each element of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). It follows that plethysm is unique and associative.
- **The hook-content formula**: `s_λ(1, q, …, q^(n−1))` times the q-integers of the hook lengths is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)). At `q = 1` it becomes a statement about the [hook-content polynomial](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ContentPolynomial.html#YoungDiagram.hookContentPolynomial), whose value at each `n` is `s_λ(1ⁿ)`.

### Notable definitions and infrastructure

- **The representation σ ≀ τ** ([`wreathRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/WreathProduct.html#Representation.wreathRep)) is functorial in σ and τ, and its character is a product over the cycles of the top permutation. The [sum over the base group](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/WreathProduct/CycleProduct.html#TauCeti.WreathProduct.sum_prod_cycleProduct) then turns averages of that character into products of sums over `D`. This is the computation that Theorem A2.8 needs.
- **The plethystic exponential** ([`plethysticExp`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Plethysm.html#TauCeti.CompletedSymmetricFunction.plethysticExp)) is plethysm by Ω on the completion, and it gives Littlewood's identities their closed forms.
- **The involution ω_d** ([`finiteOmega`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/FiniteOmega.html#TauCeti.finiteOmega)) of the symmetric polynomials in `d` variables agrees with ω in degrees at most `d`, and only there. Together with the bounded `e_μ`, `h_μ` and `p_μ` bases, it lets results about Λ be transported to finitely many variables.

### Roadmap coverage

- **Layers 2, 3, 4 and 5 are done.**
- **Layer 1 is done except for part of §1.6.** The kernels `K` and `K′` are constructed, with their truncated product formulas and their Schur, `h`–`m` and `e`–`m` expansions. All of §1.7 is done.
  - Not yet stated: that the coefficients of `K` and `K′` count matrices on `ℕ × ℕ`, which is proved only in finite alphabets.
  - Also not stated: the power-sum expansions of the kernels, and `K` and `K′` as exponentials.
- **Layer 6 is partial.**
  - Done: §6.1, and in §6.2 everything except the dimension `(dim M)^|ι| · dim N` of σ ≀ τ.
  - Not proved: Theorem A2.8 (§6.3) and §6.4.

## The frontier

- **Theorem A2.8 (§6.3)**: what remains is `ch(Ind_(W_(k,m)) χ_(σ ≀ τ)) = F[G]`. The character of σ ≀ τ, the base-group sum and the [Frobenius characteristic of an induced class function](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/InductionProduct.html#TauCeti.stableFrobeniusCharacteristic_indClassFunction) are all proved. The step `pₙ[g] = ψₙ(g)` is also [proved over binomial rings](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/PowerSum.html#TauCeti.SymmetricFunction.plethysm_symmetricFunction_binomial_of_stablePsum).
- **Schur positivity of plethysm (§6.4)**: the reductions to products and to sums inside a plethysm are proved. What remains is the case `s_λ[s_μ]`, which waits on §6.3.
- **The dimension of σ ≀ τ (§6.2)**: the last item of §6.2, `(dim M)^|ι| · dim N`. The tree index has no statement of it.
- **The remaining forms of the Cauchy kernels (§1.6)**: the power-sum expansions should follow directly from the [general expansion lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy/Kernel.html#TauCeti.SymmetricFunction.hasSum_cauchyKernel_of_sum_tmul_eq) and the [power-sum form of `Cₙ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/HallInner.html#TauCeti.stableCauchy_eq_sum_smul_stablePsumPart_tmul). The matrix count needs the finite-alphabet count carried to `ℕ × ℕ`. The exponential forms `K = exp L` still need `PowerSeries.subst`.
