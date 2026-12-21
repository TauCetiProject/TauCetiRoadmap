<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Lazard's lattice (§0.1); generators exp(ph), exp(pe), exp(pf); (1/p)L_G1 = sl2(Z_p); g ≅ sl_n(Q_p) (§0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Û(h)_K as a Banach algebra with sup norm, density, noetherianity, base change (§2.1); all of §§2.2–2.5","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"self-duality and Lie-module identification of W_k; isotypic vectors in C(G, K); G1^m versions of §5.1 and §5.2(ii)","state":"partial"}],"readme_sha":"ed1b7fa9b23dd66f0b8fe27f711875c3d92050561ca4d74378600273f3d9def9","roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: LocallyAnalyticDistributionsPartII

This file documents the status of the LocallyAnalyticDistributionsPartII roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's headline, the algebraic Peter–Weyl theorem, is proved. Layer 0 has the congruence subgroups, their graded Lie algebra and the uniformity of G₁, but not Lazard's lattice. Layer 2 has the integral completed enveloping algebra, with its universal property and its description by convergent PBW series, but not yet the Banach algebra Û(h)_K. The tree index holds nothing for the distribution-algebra core of Layers 1, 3 and 4: U(g) inside D(G, K), Fréchet–Stein theory, microlocalisation and Fu's injectivity theorem.

### Named results

- **The algebraic Peter–Weyl theorem** — for an open subgroup H of SL₂(ℤ_p)^ι and K of characteristic zero, some K-algebra map from K ⊗ ℤ_p[[H]] to End_K(W_k), acting factor by factor on W_k = ⨂ᵢ Sym^{k_i}(K²), is surjective, so K[[H]]/Ann(W_k) ≅ End_K(W_k) ([`exists_surjective_algHom_end_symPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/PeterWeyl.html#TauCeti.exists_surjective_algHom_end_symPower)).
- **Uniformity of the first congruence subgroup** — for odd p, the first congruence subgroup of SL_n(ℤ_p) is a uniform pro-p group ([`isUniform_firstCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.isUniform_firstCongruenceSubgroup)) of dimension n² − 1 ([`topologicalGeneratorRankNat_firstCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.topologicalGeneratorRankNat_firstCongruenceSubgroup)). [At p = 2 it is not uniform](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.not_isUniform_firstCongruenceSubgroup_fin_two_two).
- **Û(L) as convergent PBW series** — over a finitely generated ideal I, for L free over R, the PBW coefficients identify the completed enveloping algebra with the families tending to zero I-adically, and they detect its I-adic filtration ([`envelopingAdicCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Adic/Coefficients.html#Module.Basis.envelopingAdicCoeffEquiv)).
- **Universal property of the integral completed enveloping algebra** — a Lie algebra map into an I-adically complete algebra extends uniquely to Û(L), functorially in L ([`envelopingAdicLift_unique`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Adic/Lift.html#Ideal.envelopingAdicLift_unique)).
- **Graded algebraic functions as W ⊗ W^*** — on an open subgroup of SL₂(ℤ_p), matrix coefficients identify End_K(Sym^{m+1}(K²)) with the degree-(m + 1) graded piece of the algebraic functions, matching two-sided multiplication with two-sided translation ([`symPowerMatrixCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/MatrixCoefficient.html#TauCeti.symPowerMatrixCoeffEquiv)).

### Notable definitions and infrastructure

- **Congruence subgroups and the congruence symbol.** The [subgroups of level p^k](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/FirstCongruence.html#TauCeti.congruenceSubgroup) of SL_n(ℤ_p) are open, closed and normal, a neighbourhood basis of the identity. The [congruence symbol](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Graded.html#TauCeti.congruenceSymbol) identifies each successive quotient with the trace-zero matrices over 𝔽_p, turning commutators into brackets.
- **Algebraic functions.** [`algebraicFunctions`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.algebraicFunctions) are the restrictions of polynomials in the matrix entries, filtered by degree. On an open subgroup of SL₂(ℤ_p), Zariski density makes [their kernel exactly (xw − yz − 1)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.ker_polynomialRestriction_fin_two).
- **Completions of free modules.** [`adicCompletionCoordEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Basis.html#Module.Basis.adicCompletionCoordEquiv) identifies the I-adic completion of a free module with the null families of coordinates. This is the tool for passing from the integral Û(h) to the Banach algebra Û(h)_K.

### Roadmap coverage

- **Layer 0** is partial. §0.2 is done for SL_n. In §0.3, G₁ is uniform of dimension n² − 1 for odd p, and its graded pieces are sl_n(𝔽_p) with the matrix bracket. Still missing are Lazard's Lie lattice (all of §0.1), the generators exp(ph), exp(pe), exp(pf), the identity (1/p)L_{G₁} = sl₂(ℤ_p) and the isomorphism g ≅ sl_n(ℚ_p).
- **Layer 2** is partial. Within §2.1, the universal property and the integral PBW-series description are proved. Not yet proved are the K-Banach algebra with the sup norm, density, noetherianity of the deformations, base change, and all of §§2.2–2.5.
- **Layer 5** is partial. §5.2(iii) is proved in its headline form, together with absolute irreducibility. §5.1 and §5.2(ii) are done for one factor. Self-duality, the Lie-module identification of W_k, the isotypic vectors in C(G, K) and the G₁^m versions remain.
- **Layers 1, 3 and 4** are untouched. Searching the tree index finds no distribution algebra of a noncommutative G, no Fréchet–Stein or coadmissible theory, and no microlocalisation of Iwasawa algebras.

## The frontier

- **The Lazard lattice of G₁.** The graded Lie algebra of the congruence filtration is in place. What remains is Lazard's Log G with the lattice facts of §0.1, the minimal generators exp(ph), exp(pe), exp(pf) and (1/p)L_{G₁} = sl₂(ℤ_p). They need NoncommutativeAndEquivariantIwasawa §0.13a.
- **Û(h)_K as a Banach algebra.** The integral series description is proved. What remains is to invert π and get the sup norm ‖Σ c_α u^α‖ = sup |c_α|, density of U(h_K), noetherianity of Û(πⁿh)_K and base change along finite extensions.
- **Isotypic vectors and products in §5.2(ii).** What remains is to identify the W_k-isotypic algebraic vectors in C(G, K) with W_k ⊗ W_k^*, to extend §5.1 and (ii) to G₁^m, and to prove self-duality W_k^* ≅ W_k.
- **U(g) inside D(G, K).** §1.1 is the entry point to Layers 1, 3 and 4: the derivative distributions, the commutator relation and injectivity. It needs the distribution algebra of PadicLocalLanglandsForGL2Qp §0.1 and the lattice above.
- **Noncommutative Fréchet–Stein theory.** §1.4 needs only locally convex input. Section 2.5 and Layer 4 use it again.
