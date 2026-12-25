<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.6 the kernels K, K′ with their product, matrix-count and basis forms; §1.7 ω_d and the e/h/p bases of Λ_d","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.6: the content polynomial for s_λ(1ⁿ), and the exponential specialization on the completion with ex(Ω) = exp t","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"dimension of σ ≀ τ and the base-group sum (§6.2), Theorem A2.8 (§6.3), Schur positivity of plethysm (§6.4)","state":"partial"}],"readme_sha":"379aaae65444c6adf0144442629525c4ccc73f18b44479962079a1cd6858103d","roadmap":"SymmetricFunctions","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five original main theorems are proved. Layers 2, 4 and 5 are complete now that the cycle index of an action and the ribbon coordinates in QSym have landed. Layers 1 and 3 each lack a few items. The wreath-product Layer 6 has begun: its group theory and the representation σ ≀ τ are in place, but the sixth main theorem, the plethysm of characters with Schur positivity of plethysm, is not yet proved.

### Named results

- **The coproduct formula for Schur functions**: the identity `Δ s_λ = Σ_(μ ≤ λ) s_μ ⊗ s_(λ/μ)`, in which `s_(λ/μ)` is the generating function of semistandard skew tableaux ([`comul_of_stableSchur_shapePartition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.comul_of_stableSchur_shapePartition)). It now also has a [Littlewood–Richardson form](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.comul_of_stableSchur), `Δ s_λ = Σ c^λ_(μν) s_μ ⊗ s_ν`.
- **Gessel's expansion for skew shapes**: `ι(s_(λ/μ))` is the sum of `F_α` over the standard tableaux of shape λ/μ, with α the descent composition ([`toQuasisymmetricFunction_skewSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/SkewSchur.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_skewSchur)).
- **Λ is the free special λ-ring**: over ℤ, each element of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). It follows that plethysm is unique and associative.
- **The hook-content formula**: `s_λ(1, q, …, q^(n−1))` times the q-integers of the hook lengths equals `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)).
- **The wreath product as a normalizer**: the image of `Sym(κ) ≀ Sym(ι)` in the permutations of ι × κ is the normalizer of the Young subgroup that preserves the blocks ([`range_imprimitiveToPerm_eq_normalizer`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/WreathProduct/Normalizer.html#TauCeti.WreathProduct.range_imprimitiveToPerm_eq_normalizer)). The [cycle type of a block permutation](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/WreathProduct/CycleProduct.html#TauCeti.WreathProduct.parts_partition_imprimitiveToPerm) is given by its cycle products.

### Notable definitions and infrastructure

- **The representation σ ≀ τ** ([`wreathRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/WreathProduct.html#Representation.wreathRep)) of `D ≀ Sym(ι)` acts on `(⨂ M) ⊗ N`. It is functorial in σ and τ. [Its character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/WreathProduct.html#Representation.character_wreathRep_eq_mul) is `χ_τ` at the top permutation times the trace of the wreath tensor power, which is a product over cycles.
- **The plethystic exponential** ([`plethysticExp`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Plethysm.html#TauCeti.CompletedSymmetricFunction.plethysticExp)) is plethysm by Ω on the completion. It gives Littlewood's identities their closed forms.
- **QSym with its universal property**: for a connected graded bialgebra with a character ζ, the map into QSym is the [unique graded bialgebra morphism](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/GradedBialgebra.html#AlgHom.eq_toQuasisymmetricFunctionBialgHom) compatible with ζ.

### Roadmap coverage

- **Layers 2, 4 and 5 are done.**
  - Layer 4 closed with §4.8, the [cycle index of an action](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/CycleIndex.html#TauCeti.mulActionCycleIndex), which comes with Burnside's formula, Pólya's theorem and the orbit count.
  - Layer 5 closed with §5.6, the [ribbon coordinates `ι(f) = Σ ⟨f, r_α⟩ F_α`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Ribbon.html#TauCeti.stableSymmetricToQuasisymmetric_eq_sum_hallInner_smul_stableFundamentalQuasisymmetric) and the criterion for lying in ι(Λ).
- **Layer 1 is partial.**
  - Done: §1.6 has the injective, bigraded two-alphabet map κ.
  - Missing: the kernels K and K′ in §1.6, and all of §1.7.
- **Layer 3 is partial.**
  - Done: of §3.6, `m_μ(1ⁿ)`, Aitken's formula and the q-exponential specialization.
  - Missing: the content polynomial, and the exponential specialization on the completion.
- **Layer 6 is partial.**
  - Done: §6.1, and in §6.2 σ ≀ τ with its functoriality and character. In §6.3, the stable formula for an induced characteristic.
  - Missing: the dimension of σ ≀ τ, the base-group sum, Theorem A2.8 and §6.4.

## The frontier

- **The sum over the base group (§6.2)**: needed are the identity `Σ_f ∏_c F_c(g_c) = |D|^(|ι| − #cycles) ∏_c Σ_g F_c(g)` and the dimension `(dim M)^|ι| · dim N` of σ ≀ τ. The cycle products and their conjugacy along a cycle are already available.
- **The Frobenius characteristic of wreath induction (§6.3)**: needed is the identity `ch(Ind_(W_(k,m)) χ_(σ ≀ τ)) = F[G]`. The character of σ ≀ τ, the induced-characteristic formula and the [integrality criterion for virtual characters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/FrobeniusCharacteristic.html#TauCeti.mem_virtualCharacters_iff_stableFrobeniusCharacteristic_mem_range) are in place.
- **Schur positivity of plethysm (§6.4)**: the reductions are proved. Positivity passes to products and to sums inside a plethysm, and `s_λ[l]` is known for line elements l. What remains is the case `s_λ[s_μ]`, which depends on §6.3.
- **Cauchy kernels in two infinite alphabets (§1.6)**: needed are `K` and `K′` as power series built on κ. They should be shown to equal `∏(1 − x_i y_j)⁻¹` and `∏(1 + x_i y_j)` after truncation, with coefficients that count matrices, and with the Schur, `h ⊗ m` and power-sum forms.
- **ω_d and the bases of Λ_d (§1.7)**, and **the last of §3.6**: §1.7 needs the `e_μ`, `h_μ` and, over ℚ, `p_μ` bases with parts at most d, and the involution `ω_d`. §3.6 needs the content-polynomial identity `s_λ(1ⁿ) ∏ h(u) = c_λ(n)`, and `ex` on the completion with `ex(Ω) = exp t`.
