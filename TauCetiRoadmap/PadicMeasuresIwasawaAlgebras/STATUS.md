<!--tauceti-status:v1 {"roadmap":"PadicMeasuresIwasawaAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 3a","remaining":"the universal character and generic fibre, supplied by PadicFunctionalAnalysis","state":"partial"},{"id":"Layer 4","remaining":"minimal resolution counts d₀, d₁, d₂ (4.2); norm formula under restriction of scalars (4.6, 4.8); isotypic and Galois-orbit components (4.6)","state":"partial"},{"id":"Layer 5","remaining":"determinants of perfect complexes, cone presentations, rational trivialization and specialization (5.1); the directed-set form of 5.3","state":"partial"},{"id":"Layer 6","remaining":"character compatibility of # and R_Ψ ≅ R_Ψ^# (6.1); DVR classification by Fitting ideals and lengths at points (6.5a)","state":"partial"}],"readme_sha":"a94207a9a41efe0044e20bcc32b369a23e928d96823c8b825b5c279cb5516b1a","roadmap":"PadicMeasuresIwasawaAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PadicMeasuresIwasawaAlgebras

This file documents the status of the PadicMeasuresIwasawaAlgebras roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 3 are done. Layer 4 has its summit, Iwasawa's growth formula, and now the freeness criterion for Iwasawa modules. It still lacks the minimal resolution, the norm formula for restriction of scalars, and the isotypic components of characteristic ideals. Layers 3a, 5 and 6 each have named pieces left. The largest is the determinant of a perfect complex in §5.1, where only the module-level foundation exists.

### Named results

- **Iwasawa's growth formula.** Let O be a complete discrete valuation ring with residue field of order q and (p) = 𝔪^e. For a finitely generated torsion O⟦T⟧-module M, [#(M/(ω_k/ω_{n₀−1})M) = q^{μp^k + eλk + ν}](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Cutoff.html#TauCeti.Iwasawa.exists_eventually_natCard_quotSMulTop_growthTransition_eq_of_isTorsion) for all large k, past a cyclotomic cutoff n₀. Over ℤ_p this reads [p^{μp^k + λk + ν}](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Cutoff.html#TauCeti.Iwasawa.exists_eventually_natCard_quotSMulTop_growthTransition_eq_padicInt_of_isTorsion).
- **The structure theorem for Iwasawa modules.** Every finitely generated O⟦T⟧-module is [pseudo-isomorphic to an elementary module](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Elementary.html#TauCeti.Iwasawa.exists_isPseudoIsomorphism_elementary) Λʳ ⊕ ⨁ Λ/(ϖ^{m_i}) ⊕ ⨁ Λ/(F_j^{n_j}), with each F_j irreducible and distinguished.
- **The characteristic ideal from μ and F_M.** For a torsion module, the [characteristic ideal is (ϖ^μ F_M)](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly). It [commutes with flat base change](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/BaseChange.html#TauCeti.Iwasawa.charIdeal_baseChange) between noetherian factorial domains.
- **Measures are the completed group algebra.** For a profinite group Γ and O finite free over ℤ_p, [D(Γ, O) ≅ O[[Γ]]](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/BaseChange/CompletedGroupAlgebra.html#AbstractMeasure.completedGroupAlgebraEquivOfFreeOfFinite) as O-algebras, and the isomorphism is a homeomorphism from the weak topology.
- **Unit measures are the kernel of ψ.** Through the Amice transform, integral measures on ℤ_pˣ are [exactly the integral power series killed by ψ](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Units/Basic.html#AbstractMeasure.unitsMeasureAmiceEquiv).

### Notable definitions and infrastructure

- **[The λ-invariant](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.lambdaInvariant) and [characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.charPoly).** Together with the μ-invariant, they are read off the generic fibre, so they do not depend on the choice of generator.
- **[Determinant lines of finite projective modules](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ProjectiveDeterminant.html#TauCeti.projectiveDeterminant), of possibly varying rank.** They are [invertible](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ProjectiveDeterminant.html#TauCeti.instInvertibleProjectiveDeterminant), multiplicative on direct sums, and [commute with any extension of scalars](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/ExteriorPower/BaseChange.html#TauCeti.extendScalarsProjectiveDeterminantIso). This is the ring-level footing for §5.1.
- **The Fitting-ideal toolkit.** It includes [transposed presentations](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Presentation/Transpose.html#TauCeti.PresentationTranspose) and quotients by an ideal, [Fitt_k(M/IM) = Σ_j I^j·Fitt_{j+k}(M)](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/QuotientSMulTop.html#TauCeti.fittingIdeal_quotient_smul_top). It also gives [Fitt⁰ = 𝔪ⁿ](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Length.html#TauCeti.fittingIdeal_zero_eq_maximalIdeal_pow_of_length_eq) for a module of length n over a discrete valuation ring.

### Roadmap coverage

Layers 0, 1, 2 and 3 are done. Layer 3a has bounded and pseudo-measure functions on weight space with O-coefficients. It lacks the universal character and the generic fibre, which PadicFunctionalAnalysis is to supply.

Layer 4 has §4.1, §4.3, §4.4, §4.5 and §4.7 done, and §4.8 has not started. §4.2 has the structure theorem and the projective-dimension criterion. It now also has the [freeness criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coinvariants.html#PowerSeries.free_iff_torsionBy_X_eq_bot_and_free_quotSMulTop): M is free iff M[T] = 0 and M/TM is free. The minimal resolution is still missing. §4.6 has the characteristic ideal with its multiplicativity, its transport along automorphisms and flat base change. It lacks the norm formula for restriction of scalars and the isotypic and Galois-orbit components.

Layer 5 has §5.2, topological Nakayama. §5.3 holds for towers indexed by ℕ, but its directed-set form is not established. §5.1 has only its first statement, determinant lines of finite projective modules.

Layer 6 has §6.2–§6.7 done except §6.5a, where only the quotient formula and the finite-length case of length = v(Fitt⁰) are in. §6.1 has the components R_χ and the group-algebra antipode, but not how the antipode interacts with characters.

## The frontier

- **Minimal resolution (§4.2).** With the freeness criterion now in, what remains is d₀ = dim_k(H₀/ϖ), d₁ = dim_k(H₀[ϖ]) + dim_k(H₁/ϖ) and d₂ = dim_k(H₁[ϖ]), where H₀ = M/TM and H₁ = M[T], together with the rank identity.
- **Fitting ideals over a discrete valuation ring (§6.5a).** Three things remain. The first is to classify modules by their higher Fitting ideals. The second is the non-torsion case of length = v(Fitt⁰). The third is the statements at points: lengths at x : P → O′, homomorphisms into O′/a, and one element that bounds every point.
- **Restriction of scalars and the norm (§4.6, §4.8).** The target is char_{Λ_O}(M) = (N(f)) for a Λ_{O′}-module M with char(M) = (f). After that come the idempotents e_ω, the isotypic decomposition and the Galois-orbit components.
- **The involution # on character group rings (§6.1).** What remains is ψ(x^#) = ψ⁻¹(x) and the isomorphisms R_Ψ ≅ R_{Ψ^#}.
- **Determinants of perfect complexes (§5.1).** The module-level determinant lines exist. Still to come are the alternating determinant of a bounded complex with its parity, cone presentations, the rational trivialization over Λ and specialization with its Tor correction.
