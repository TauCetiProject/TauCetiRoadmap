<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Lazard's lattice (§0.1); generators exp(ph), exp(pe), exp(pf); (1/p)L_G1 = sl2(Z_p); g ≅ sl_n(Q_p) (§0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Banach-algebra structure on Û(h)_K, density, noetherianity of deformations, finite base change (§2.1); all of §§2.2–2.5","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"self-duality and Lie-module identification of W_k; isotypic vectors in C(G, K); G1^m versions of §5.1 and §5.2(ii)","state":"partial"}],"readme_sha":"ed1b7fa9b23dd66f0b8fe27f711875c3d92050561ca4d74378600273f3d9def9","roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: LocallyAnalyticDistributionsPartII

This file documents the status of the LocallyAnalyticDistributionsPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's headline, the algebraic Peter–Weyl theorem, is proved. Layer 0 has the congruence subgroups, their graded Lie algebra and the uniformity of G₁, but not Lazard's lattice. Layer 2 has Û(h)_K as convergent PBW series with the sup norm, and its universal property, but not density, noetherianity, base change or §§2.2–2.5. The tree index holds nothing for the distribution-algebra core of Layers 1, 3 and 4: U(g) inside D(G, K), Fréchet–Stein theory, microlocalisation and Fu's injectivity theorem.

### Named results

- **The algebraic Peter–Weyl theorem** — let H be an open subgroup of SL₂(ℤ_p)^ι and K a field of characteristic zero. Some K-algebra map from K ⊗ ℤ_p[[H]] to End_K(W_k) is surjective, where H acts on W_k = ⨂ᵢ Sym^{k_i}(K²) factor by factor, so K[[H]]/Ann(W_k) ≅ End_K(W_k) ([`exists_surjective_algHom_end_symPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/PeterWeyl.html#TauCeti.exists_surjective_algHom_end_symPower)).
- **Uniformity of the first congruence subgroup** — for odd p, the first congruence subgroup of SL_n(ℤ_p) is a uniform pro-p group ([`isUniform_firstCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.isUniform_firstCongruenceSubgroup)) of dimension n² − 1. [At p = 2 it is not uniform](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.not_isUniform_firstCongruenceSubgroup_fin_two_two).
- **Û(h)_K as convergent PBW series** — take h free over the integers of a nonarchimedean field, and give K ⊗ Û(h) the norm whose unit ball is Û(h). Then every element is uniquely a convergent sum Σ c_α u^α with c_α → 0 ([`tendsto_latticeGauge_sub_sum_envelopingAdicBaseChangeCoeff_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Adic/BaseChange.html#Module.Basis.tendsto_latticeGauge_sub_sum_envelopingAdicBaseChangeCoeff_smul)), and its norm is sup_α ‖c_α‖ ([`latticeGauge_envelopingAdicBaseChange`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Adic/BaseChange.html#Module.Basis.latticeGauge_envelopingAdicBaseChange)).
- **Universal property of the integral completed enveloping algebra** — a Lie algebra map into an I-adically complete algebra extends uniquely to Û(L), functorially in L ([`envelopingAdicLift_unique`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Adic/Lift.html#Ideal.envelopingAdicLift_unique)).
- **Graded algebraic functions as W ⊗ W^*** — on an open subgroup of SL₂(ℤ_p), matrix coefficients identify End_K(Sym^{m+1}(K²)) with the degree-(m + 1) graded piece of the algebraic functions. Two-sided multiplication matches two-sided translation ([`symPowerMatrixCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/MatrixCoefficient.html#TauCeti.symPowerMatrixCoeffEquiv)).

### Notable definitions and infrastructure

- **Congruence subgroups and the congruence symbol.** The [subgroups of level p^k](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/FirstCongruence.html#TauCeti.congruenceSubgroup) of SL_n(ℤ_p) form a neighbourhood basis of the identity. The [congruence symbol](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Graded.html#TauCeti.congruenceSymbol) identifies each successive quotient with the trace-zero matrices over 𝔽_p and turns commutators into brackets.
- **Algebraic functions.** [`algebraicFunctions`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.algebraicFunctions) are restrictions of polynomials in the matrix entries, filtered by degree. On an open subgroup of SL₂(ℤ_p), Zariski density makes [their kernel exactly (xw − yz − 1)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.ker_polynomialRestriction_fin_two).
- **Coordinates on completions of free modules.** [`adicCompletionCoordEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Basis.html#Module.Basis.adicCompletionCoordEquiv) describes the I-adic completion of a free module by null families of coordinates. Its localised form [`baseChangeAdicCompletionCoordEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/BaseChangeCoord.html#Module.Basis.baseChangeAdicCompletionCoordEquiv) does the same after inverting non-zero-divisors.

### Roadmap coverage

- **Layer 0** is partial. §0.2 is done for SL_n. In §0.3, G₁ is uniform of dimension n² − 1 for odd p, and its graded pieces are sl_n(𝔽_p) with the matrix bracket. Still missing are Lazard's Lie lattice (all of §0.1), the generators exp(ph), exp(pe), exp(pf), the identity (1/p)L_{G₁} = sl₂(ℤ_p) and the isomorphism g ≅ sl_n(ℚ_p).
- **Layer 2** is partial. Within §2.1, the universal property, the series description and the sup-norm formula are proved. Still missing are a K-Banach-algebra structure on Û(h)_K, density of U(h_K), noetherianity of Û(πⁿh)_K and base change along finite extensions, and all of §§2.2–2.5.
- **Layer 5** is partial. §5.2(iii) is proved, with absolute irreducibility, and §5.1 and §5.2(ii) are done for one factor. Self-duality, the Lie-module identification of W_k, the isotypic vectors in C(G, K) and the G₁^m versions remain.
- **Layers 1, 3 and 4** are untouched. The tree index holds no distribution algebra of a noncommutative G, no Fréchet–Stein or coadmissible theory and no microlocalisation of Iwasawa algebras. The infinitesimal characters it holds are for U(g), not for D(G, K).

## The frontier

- **Finishing §2.1.** What remains is to make Û(h)_K a K-Banach algebra, to prove density of U(h_K) and noetherianity of Û(πⁿh)_K, and to prove base change along finite K′/K. Noetherianity needs NoncommutativeAndEquivariantIwasawa §0.5.
- **The Lazard lattice of G₁.** The graded Lie algebra of the congruence filtration is in place. What remains is Lazard's Log G with the lattice facts of §0.1, the generators exp(ph), exp(pe), exp(pf) and (1/p)L_{G₁} = sl₂(ℤ_p). They need NoncommutativeAndEquivariantIwasawa §0.13a.
- **Isotypic vectors and products in §5.2(ii).** What remains is to identify the W_k-isotypic algebraic vectors in C(G, K) with W_k ⊗ W_k^*, to extend §5.1 and §5.2(ii) to G₁^m, and to prove self-duality W_k^* ≅ W_k.
- **U(g) inside D(G, K).** §1.1 is the entry point to Layers 1, 3 and 4: the derivative distributions, the commutator relation and injectivity. It needs the distribution algebra of PadicLocalLanglandsForGL2Qp §0.1 and the lattice above.
- **Noncommutative Fréchet–Stein theory.** §1.4 needs only locally convex input; §2.5 and Layer 4 reuse it.
