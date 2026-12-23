<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.6 Cauchy kernels in two infinite alphabets; §1.7 the involution ω_d and the e/h/p bases of Λ_d","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.6: m_μ(1ⁿ), the content polynomial for s_λ(1ⁿ), Aitken's formula, ex on the completion, the q-exponential specialization","state":"partial"},{"id":"Layer 4","remaining":"§4.8: the cycle index Z_(G,S) of an action on a finite set, its independence of labelling, and the orbit-count corollary","state":"partial"},{"id":"Layer 5","remaining":"§5.6: the criterion for membership in ι(Λ) and the ribbon coordinates ι(f) = Σ ⟨f, r_α⟩ F_α","state":"partial"},{"id":"Layer 6","remaining":"all of §6.1–§6.4: wreath normalizer and cycle types, σ ≀ τ and its character, Frobenius characteristic of induction, Schur positivity of plethysm","state":"untouched"}],"readme_sha":"379aaae65444c6adf0144442629525c4ccc73f18b44479962079a1cd6858103d","roadmap":"SymmetricFunctions","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five original main theorems are proved, and Layer 2 is complete now that the descents of standard skew tableaux have landed. The revised README asks for more than earlier snapshots assessed. The tree index has nothing yet for its new items in Layers 1, 3, 4 and 5, and nothing at all for the new Layer 6 on wreath products, so the sixth main theorem, the plethysm of characters, has not begun.

### Named results

- **The coproduct formula for Schur functions**: the identity `Δ s_λ = Σ_(μ ≤ λ) s_μ ⊗ s_(λ/μ)`, in which `s_(λ/μ)` is the generating function of semistandard skew tableaux ([`comul_of_stableSchur_shapePartition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.comul_of_stableSchur_shapePartition)). The [skew Jacobi–Trudi identity](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/JacobiTrudi.html#TauCeti.SymmetricFunction.skewSchur_eq_det_hsymmInt) is proved too.
- **Gessel's expansion for skew shapes**: `ι(s_(λ/μ))` is the sum of `F_α` over the standard tableaux of shape λ/μ, with α the descent composition ([`toQuasisymmetricFunction_skewSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/SkewSchur.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_skewSchur)).
- **Λ is the free special λ-ring**: over ℤ, each element of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). It follows that plethysm is unique and associative.
- **The hook-content formula**: `s_λ(1, q, …, q^(n−1))` times the q-integers of the hook lengths equals `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)). The major-index formula for standard tableaux and [MacMahon's box formula](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/PlanePartition.html#TauCeti.sum_planePartition_mul_prod) come with it.
- **Littlewood's identities as plethystic exponentials**: in the completion, `Σ_λ s_λ = Ω[h_1 + e_2]` ([`plethysticExp_stableHsymm_one_add_stableEsymm_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Littlewood.html#TauCeti.CompletedSymmetricFunction.plethysticExp_stableHsymm_one_add_stableEsymm_two)), and `Ω[h_2]` and `Ω[e_2]` are proved as well. These assume that 1 is a line element of the coefficients, which holds for ℤ.

### Notable definitions and infrastructure

- **The plethystic exponential** ([`plethysticExp`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Plethysm.html#TauCeti.CompletedSymmetricFunction.plethysticExp)) is plethysm by Ω on the completion. It is a bijection onto the series with constant term 1, and its inverse is the plethystic logarithm.
- **QSym as a Hopf algebra with its universal property**: for a connected graded bialgebra with a character ζ, the map Ψ into QSym is the [unique graded bialgebra morphism](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/GradedBialgebra.html#AlgHom.eq_toQuasisymmetricFunctionBialgHom) compatible with ζ. The NSym–QSym pairing makes the ribbon and fundamental bases dual.
- **Descents of standard skew tableaux** ([`descents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/StandardTableau/Skew/Descent.html#TauCeti.SkewStandardYoungTableau.descents)) are now a notion of their own. Transposition complements them, and for straight shapes they agree with the descents of the standard Young tableau.

### Roadmap coverage

- **Layer 2 is done.** §2.6 closed this window with the dichotomy for consecutive labels and the transposition rule.
- **Layer 1 is partial.**
  - Done: the monomial, multiplicative and [forgotten](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MultiplicativeBasis.html#TauCeti.SymmetricFunction.forgottenBasis) bases, Gale–Ryser, the Cauchy identity and the dual-basis criterion.
  - Missing: the kernels in two infinite alphabets (§1.6) and the involution ω_d on symmetric polynomials in d variables (§1.7).
- **Layer 3 is partial.** It is done through plane partitions in a box. The further values of §3.6 are missing.
- **Layer 4 is partial.**
  - Done: plethysm, the plethystic exponential, the internal product and Kronecker coefficients. So is the cycle index of a permutation group, with [Burnside's formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/CycleIndex.html#TauCeti.natCard_smul_cycleIndex), Pólya's theorem and [`h_n[h_m]` as a permutation character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/SetPartition.html#TauCeti.of_stableFrobeniusCharacteristic_partCardSubMulAction).
  - Missing: §4.8, the cycle index of an abstract action on a finite set.
- **Layer 5 is partial.**
  - Done: everything through the universal property, including the [rank `2^(n−1)` of `QSymⁿ`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Basis.html#TauCeti.finrank_stableQuasisymmetricSubmodule).
  - Missing: the rest of §5.6.
- **Layer 6 is untouched.**

## The frontier

- **Ribbon coordinates and the image of ι (§5.6)**: two results remain. One is `ι(f) = Σ_α ⟨f, r_α⟩ F_α`. The other is the criterion that an element lies in `ι(Λ)` exactly when its `M_α` coordinates depend only on the multiset of parts.
- **ω_d and the bases of Λ_d (§1.7)**: needed are the `e_μ`, `h_μ` and, over ℚ, the `p_μ` with parts at most d as bases, and `ω_d` with its values and its compatibility with specialization in degrees at most d.
- **Cauchy kernels in two infinite alphabets (§1.6)**: needed are the injective map `Λ ⊗ Λ → R⟦x, y⟧`, the kernels `K` and `K′`, and the matrix count for the coefficients of `K`. The finite-alphabet identities they reduce to are already proved.
- **Further specializations (§3.6)**: needed are `m_μ(1ⁿ)`, the content polynomial for `s_λ(1ⁿ)`, Aitken's determinant for skew tableau counts, the exponential specialization on the completion, and the q-exponential specialization.
- **The plethysm of characters (Layer 6)**: nothing is found yet for the normalizer description of `Sₖ ≀ Sₘ`, the representation `σ ≀ τ` and its character, the Frobenius characteristic `(ch χ_τ)[ch χ_σ]`, or Schur positivity of plethysm. Tau Ceti's imprimitive wreath action and its injectivity are available to build on.
