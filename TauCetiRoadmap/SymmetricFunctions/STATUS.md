<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. All five main theorems are proved, and Gessel's expansion is now stated in QSym for skew shapes. The last gaps have closed: the plethystic exponential, the remaining Hopf structure of QSym, and ω on ribbon functions. The tree index shows no README milestone still open.

### Named results

- **The coproduct formula for Schur functions**: `Δ s_λ = Σ_(μ ≤ λ) s_μ ⊗ s_(λ/μ)` ([`comul_of_stableSchur_shapePartition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.comul_of_stableSchur_shapePartition)). Here `s_(λ/μ)` is the generating function of the semistandard skew tableaux, and the [skew Jacobi–Trudi identity](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/JacobiTrudi.html#TauCeti.SymmetricFunction.skewSchur_eq_det_hsymmInt) also holds.
- **Gessel's expansion for skew shapes**: `ι(s_(λ/μ))` is the sum of `F_(Des T)` over the standard tableaux T of shape λ/μ ([`toQuasisymmetricFunction_skewSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/SkewSchur.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_skewSchur)).
- **Λ is the free special λ-ring**: over ℤ, each element of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). As a consequence, plethysm is unique and associative.
- **The hook-content formula**: `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths, is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)). The major-index formula for standard tableaux follows from it.
- **Littlewood's identities as plethystic exponentials**: `Σ_λ s_λ = Ω[h_1 + e_2]` in the completion ([`plethysticExp_stableHsymm_one_add_stableEsymm_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Littlewood.html#TauCeti.CompletedSymmetricFunction.plethysticExp_stableHsymm_one_add_stableEsymm_two)). The companion identities `Ω[h_2]` and `Ω[e_2]` sum over the diagrams with even rows and even columns. In d variables each becomes the classical inverse product. All of these assume that 1 is a line element of the coefficients, as it is for the [binomial structure](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Binomial.html#TauCeti.PreLambdaStructure.isLine_binomial_one) on ℤ.

### Notable definitions and infrastructure

- **The plethystic exponential** ([`plethysticExp`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/Plethysm.html#TauCeti.CompletedSymmetricFunction.plethysticExp)): plethysm by Ω on the degree-local λ-structure of the completion. It is a bijection from the series without constant term onto those with constant term 1, with the [plethystic logarithm](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/PlethysticLog.html#TauCeti.CompletedSymmetricFunction.plethysticLog) as its inverse. Over ℚ it equals `exp(Σ p_k[g]/k)`.
- **The Hopf algebra QSym and its universal property**: for a connected graded bialgebra with a character ζ, the map Ψ into QSym is the [unique graded bialgebra morphism](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/GradedBialgebra.html#AlgHom.eq_toQuasisymmetricFunctionBialgHom) compatible with ζ. For Λ it recovers ι.
- **The NSym–QSym Hopf pairing** ([`pairing_basisRibbon_fundamentalBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/NoncommSymmetricFunction/Pairing.html#TauCeti.NoncommSymmetricFunction.pairing_basisRibbon_fundamentalBasis)) is perfect in each degree and dualizes both products. This yields the descent count for [`⟨r_α, r_β⟩`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/InverseDescent.html#TauCeti.SymmetricFunction.hallInner_ribbonSchur_eq_natCard_perm_descentSet_eq_and_inv_eq).

### Roadmap coverage

**All five layers are done.**

- **Layer 1** has the [Cauchy identity](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm) and the dual-basis criterion.
- **Layer 2** finished with [`ω r_α = r_(αᵗ)`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Ribbon.html#TauCeti.SymmetricFunction.omega_ribbonSchur) and the [monomial expansion of `s_(λ/μ)`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Monomial.html#TauCeti.SymmetricFunction.skewSchur_eq_sum_skewKostkaNumber_smul_stableMsymm) in skew Kostka numbers.
- **Layer 3** was already done.
- **Layer 4** finished §4.5: `Ω[g]`, its logarithm, the formulas for `Ω[tX]`, `(ωΩ)[tX]` and `Ω[X(1 − t)]`, the exponential formula, and Littlewood's identities in the form `Ω[·]`. The [uniqueness of the λ-structure on the completion](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Graded/Completion.html#TauCeti.PreLambdaStructure.IsDegreeLocal.eq_gradedCompletion) is also proved.
- **Layer 5** finished with:
  - the antipode formulas for `M_α` and `F_α`;
  - the involutions [κ](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Complement.html#TauCeti.QuasisymmetricFunction.complement) and [ρ](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Reverse.html#TauCeti.QuasisymmetricFunction.reverse);
  - Gessel's expansion for skew shapes;
  - both halves of the Hopf pairing;
  - the comultiplicativity and uniqueness of Ψ.

## The frontier

- **No README milestone remains open.** Each item named as missing in the previous snapshot is now in the tree index.
- **Littlewood's identities over ℤ as literally stated**: they are proved for coefficients in which 1 is a line element. The README's ℤ version follows by specializing to the binomial structure. A separate ℤ statement was not looked for here.
