<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"ω r_α = r_(αᵗ) (§2.3); the monomial expansion of s_(λ/μ) stated in Λ (§2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"plethystic exponential Ω[g] on the completion, its logarithm, and Littlewood's identities as Ω[·] (§4.5)","state":"partial"},{"id":"Layer 5","remaining":"QSym antipode formulas and κ (§5.1); skew Gessel in QSym (§5.3); ⟨ab,f⟩=⟨a⊗b,Δf⟩ and ⟨r_α,r_β⟩ (§5.4); Ψ comultiplicative and unique (§5.5)","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five main theorems are proved, but Gessel's expansion is stated in QSym only for straight shapes. For skew shapes it holds in each finite alphabet. Layers 1 and 3 are done. Layers 2, 4 and 5 are partial, each with a short list of remaining items: ω on ribbon functions, the plethystic exponential `Ω[g]`, and part of the Hopf structure of QSym.

### Named results

- **The coproduct formula for Schur functions** — `Δ s_λ = Σ_(μ ≤ λ) s_μ ⊗ s_(λ/μ)` ([`comul_of_stableSchur_shapePartition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.comul_of_stableSchur_shapePartition)), where `s_(λ/μ)` is the generating function of the semistandard skew tableaux ([`specialization_skewSchur`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.specialization_skewSchur)). With the [skew Jacobi–Trudi identity](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/JacobiTrudi.html#TauCeti.SymmetricFunction.skewSchur_eq_det_hsymmInt), this completes the second main theorem.
- **Gessel's expansion** — `ι(s_λ)` is the sum of `F_(Des T)` over the standard tableaux T of shape λ ([`toQuasisymmetricFunction_of_stableSchur_shapePartition`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Schur.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_of_stableSchur_shapePartition)).
- **Λ is the free special λ-ring** — over ℤ, each element of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). Plethysm is unique and associative.
- **The hook-content formula** — `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths, is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)). The major-index formula for standard tableaux follows from it.
- **Kronecker coefficients are multiplicities** — `g(μ, ν, ρ)` is the dimension of the space of intertwiners from `S^ρ` to `S^μ ⊗ S^ν` ([`kroneckerCoeff_eq_finrank`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Kronecker.html#Nat.Partition.kroneckerCoeff_eq_finrank)). This holds because the Frobenius characteristic carries products of class functions to the internal product.

### Notable definitions and infrastructure

- **The Hopf algebra QSym** ([`instHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/HopfAlgebra.html#TauCeti.QuasisymmetricFunction.instHopfAlgebra)). Its antipode comes from a general theorem that a [connected graded bialgebra is Hopf](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/ConnectedGraded.html#TauCeti.HopfAlgebra.ofConnectedGraded). ι is a Hopf morphism into it.
- **The NSym–QSym pairing** ([`pairing_basisRibbon_fundamentalBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/NoncommSymmetricFunction/Pairing.html#TauCeti.NoncommSymmetricFunction.pairing_basisRibbon_fundamentalBasis)) is perfect in each degree and makes the ribbon and fundamental bases dual.
- **The λ-structure on the completion** ([`completedSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion/LambdaRing.html#TauCeti.PreLambdaStructure.completedSymmetricFunction)) is local in the degree and is special exactly when the coefficients are. It is the setting the plethystic exponential needs.

### Roadmap coverage

**Layers 1 and 3 are done**, the first with the [Cauchy identity](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm).

**Layer 2 is partial.** §2.1 (now with Bernstein's operators) and §2.4 are done. §2.2 is done except for the monomial expansion of `s_(λ/μ)`. It follows from the tableau specialization and the coefficient count for skew Schur polynomials, but it is not stated in Λ. §2.3 lacks only `ω r_α = r_(αᵗ)`.

**Layer 4 is partial.** §§4.1–4.4, 4.6 and 4.7 are done. §4.5 has the λ-structure on the completion and Littlewood's identities degree by degree as `h_n[h_2]`, `h_n[e_2]` and `Σ h_(n−2k) h_k[e_2]`, assuming 1 is a line element. It lacks `Ω[g]`, the plethystic logarithm, the formulas for `Ω[tX]` and `Ω[X(1 − t)]`, and the identities in the form `Ω[·]` in the completion.

**Layer 5 is partial.** §5.2 is done. §5.1 lacks the antipode formulas for `M_α` and `F_α` and the involution κ. §5.3 lacks only Gessel's expansion for skew shapes in QSym. §5.4 has the pairing, `π(R_α) = r_α` and the adjunction with the Hall form. It lacks the identity `⟨a b, f⟩ = ⟨a ⊗ b, Δ f⟩` and the descent count for `⟨r_α, r_β⟩`. That count exists only in the form `⟨h_α, h_β⟩`. §5.5 has Ψ with `ζ_Q ∘ Ψ = ζ`, and Ψ is ι for Λ. It lacks the proofs that Ψ respects coproducts and is unique; uniqueness is known only for the finite-alphabet maps `Ψ_d`.

## The frontier

- **Gessel's expansion for skew shapes (§5.3)**: state `ι(s_(λ/μ)) = Σ_T F_(Des T)` in QSym. The finite-alphabet version, the tableau specialization of `s_(λ/μ)` and the fact that QSym is determined by its specializations are all in place.
- **ω on ribbons and the skew monomial expansion (§§2.2–2.3)**: prove `ω r_α = r_(αᵗ)`, now that conjugate compositions and `ω s_(λ/μ)` exist. Also state the `m_ν`-coefficient of `s_(λ/μ)` in Λ.
- **The antipode of QSym and κ (§5.1)**: prove `S(M_α)` and `S(F_α) = (−1)ⁿ F_(αᵗ)`, and construct κ with `κ(F_α) = F_(αᶜ)` restricting to ω.
- **Finish the duality and Ψ (§§5.4–5.5)**: prove the remaining half of the Hopf pairing and the permutation count for `⟨r_α, r_β⟩`. Then show that Ψ is a coalgebra map and unique.
- **The plethystic exponential (§4.5)**: define `Ω[g]` for g of positive degree in the completion, prove `Ω[f + g] = Ω[f] Ω[g]`, define its inverse, and restate Littlewood's identities as `Ω[h_1 + e_2]`, `Ω[h_2]` and `Ω[e_2]`.
