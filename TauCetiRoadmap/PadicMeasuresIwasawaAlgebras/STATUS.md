<!--tauceti-status:v1 {"roadmap":"PadicMeasuresIwasawaAlgebras","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 3a","remaining":"the universal character and generic fibre, supplied by PadicFunctionalAnalysis","state":"partial"},{"id":"Layer 4","remaining":"Galois-orbit components for nonsplit coefficients (4.6); the rank identity rank_Λ(M) + rank M[T] = rank M/TM (4.2)","state":"partial"},{"id":"Layer 5","remaining":"determinants of perfect complexes, cone presentations, rational trivialization and specialization (5.1); the directed-set form of 5.3","state":"partial"},{"id":"Layer 6","remaining":"character compatibility of # and R_Ψ ≅ R_Ψ^# (6.1); DVR classification by Fitting ideals and lengths at points (6.5a)","state":"partial"}],"readme_sha":"a94207a9a41efe0044e20bcc32b369a23e928d96823c8b825b5c279cb5516b1a","roadmap":"PadicMeasuresIwasawaAlgebras","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: PadicMeasuresIwasawaAlgebras

This file documents the status of the PadicMeasuresIwasawaAlgebras roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 3 are done. Layer 4 has its summit, Iwasawa's growth formula, and now also the minimal resolution and the norm formula for restriction of scalars. What it still lacks is the Galois-orbit components for nonsplit coefficients and the rank identity of §4.2. Layers 3a, 5 and 6 each have named pieces left. The largest is the determinant of a perfect complex in §5.1, where only the module-level foundation exists.

### Named results

- **Iwasawa's growth formula** — for a finitely generated torsion O⟦T⟧-module M, [#(M/(ω_k/ω_{n₀−1})M) = q^{μp^k + eλk + ν}](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Cutoff.html#TauCeti.Iwasawa.exists_eventually_natCard_quotSMulTop_growthTransition_eq_of_isTorsion) for all large k, past a cyclotomic cutoff n₀. Over ℤ_p this reads [p^{μp^k + λk + ν}](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Cutoff.html#TauCeti.Iwasawa.exists_eventually_natCard_quotSMulTop_growthTransition_eq_padicInt_of_isTorsion).
- **The structure theorem for Iwasawa modules** — every finitely generated O⟦T⟧-module is [pseudo-isomorphic to an elementary module](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Elementary.html#TauCeti.Iwasawa.exists_isPseudoIsomorphism_elementary) Λʳ ⊕ ⨁ Λ/(ϖ^{m_i}) ⊕ ⨁ Λ/(F_j^{n_j}).
- **The minimal resolution of an Iwasawa module** — every finitely generated O⟦T⟧-module has a [resolution 0 → Λ^{a₂} → Λ^{a₁} → Λ^{a₀} → M → 0 with differentials in the maximal ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/MinimalResolution.html#TauCeti.Iwasawa.exists_minimal_resolution), whose [ranks are given by lengths](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/MinimalResolution.html#TauCeti.Iwasawa.rank_eq_length_of_minimal_resolution) as in NSW (5.3.19)–(5.3.20).
- **The norm formula for restriction of scalars** — along a finite free map A → B of noetherian factorial domains, a torsion B-module with char_B(M) = (f) has [characteristic ideal (N(f)) over A](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/RestrictScalars.html#TauCeti.Iwasawa.charIdeal_restrictScalars). This covers O⟦T⟧ → O′⟦T⟧ for any finite free O → O′.
- **Measures are the completed group algebra** — for a profinite group Γ and O finite free over ℤ_p, [D(Γ, O) ≅ O[[Γ]]](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/BaseChange/CompletedGroupAlgebra.html#AbstractMeasure.completedGroupAlgebraEquivOfFreeOfFinite) as O-algebras, and the isomorphism is a homeomorphism from the weak topology.

### Notable definitions and infrastructure

- **[The λ-invariant](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.lambdaInvariant) and [characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.charPoly).** With μ, they give the [characteristic ideal (ϖ^μ F_M)](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly) of a torsion module. Both μ and F_M can now be read off the characteristic divisor.
- **[The isotypic decomposition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GroupAlgebra/Isotypic.html#TauCeti.MonoidAlgebra.isotypicDecomposition) over a split group algebra.** It splits a module into its character components, and together with the [product characteristic ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Product.html#TauCeti.Iwasawa.charIdealProduct) it describes characteristic ideals over Λ(Γ × H) when #H is prime to p.
- **[Determinant lines of finite projective modules](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ProjectiveDeterminant.html#TauCeti.projectiveDeterminant), of possibly varying rank.** They are invertible, multiplicative on direct sums, and commute with extension of scalars. This is the ring-level footing for §5.1.

### Roadmap coverage

Layers 0, 1, 2 and 3 are done. Layer 3a has bounded and pseudo-measure functions on weight space with O-coefficients. It lacks the universal character and the generic fibre, which PadicFunctionalAnalysis is to supply.

Layer 4 has §4.1, §4.3, §4.4, §4.5, §4.7 and §4.8 done, with §4.8 obtained from the general norm formula rather than stated over Λ. §4.2 has the structure theorem, the projective-dimension and freeness criteria, and the minimal resolution with its rank count. The identity rank_Λ(M) + rank M[T] = rank M/TM does not appear among the documented declarations. §4.6 has the characteristic ideal, its base change and restriction of scalars, and the split isotypic decomposition with the product characteristic ideal. It lacks the Galois-orbit components for nonsplit coefficients.

Layer 5 has §5.2, topological Nakayama. §5.3 holds for towers indexed by ℕ, but its directed-set form is not established. §5.1 has only determinant lines of finite projective modules.

Layer 6 has §6.2–§6.7 done except §6.5a, where only the quotient formula and the finite-length case of length = v(Fitt⁰) are in. §6.1 has the components R_χ and the group-algebra antipode, but not how the antipode interacts with characters.

## The frontier

- **Galois-orbit components (§4.6).** For nonsplit unramified coefficients, the target is O[H] ≅ ∏_[χ] O[χ] over Galois orbits of characters, with each O[χ] a finite free unramified discrete valuation ring over O. The split case now exists to build on.
- **The rank identity (§4.2).** The minimal resolution is in, but rank_Λ(M) + rank_O(M[T]) = rank_O(M/TM) is not among the documented declarations.
- **Fitting ideals over a discrete valuation ring (§6.5a).** Three things remain. The first is to classify modules by their higher Fitting ideals. The second is the non-torsion case of length = v(Fitt⁰). The third is the statements at points: lengths at x : P → O′, homomorphisms into O′/a, and one element that bounds every point.
- **The involution # on character group rings (§6.1).** What remains is ψ(x^#) = ψ⁻¹(x) and the isomorphisms R_Ψ ≅ R_{Ψ^#}.
- **Determinants of perfect complexes (§5.1).** Still to come are the alternating determinant of a bounded complex with its parity, cone presentations, the rational trivialization over Λ and specialization with its Tor correction.
