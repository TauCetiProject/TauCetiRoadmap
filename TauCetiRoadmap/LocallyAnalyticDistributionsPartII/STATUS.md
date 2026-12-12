<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Lazard lattice facts (§0.1); minimal generators exp(ph), exp(pe), exp(pf), (1/p)L_G1 = sl2(Z_p) and g ≅ sl_n(Q_p) (§0.3)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"Û(h)_K as a Banach algebra in §2.1 (PBW series, density, noetherianity, base change) and all of §§2.2–2.5","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"self-duality and Lie-module identification of W_k; isotypic vectors in C(G, K); G1^m versions of §5.1 and §5.2(ii)","state":"partial"}],"readme_sha":"ed1b7fa9b23dd66f0b8fe27f711875c3d92050561ca4d74378600273f3d9def9","roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: LocallyAnalyticDistributionsPartII

This file documents the status of the LocallyAnalyticDistributionsPartII roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5 has its headline: the algebraic Peter–Weyl theorem in the roadmap's named form, with the Iwasawa-algebra action constructed. Layer 0 has the congruence subgroups and the uniformity of G₁, but not Lazard's lattice. Layer 2 has only the universal property of the completed enveloping algebra. Nothing in the evidence touches the distribution-algebra core: microlocalisation, the semisimplicity theorem and Fu's injectivity theorem.

### Named results

- **The algebraic Peter–Weyl theorem** — for an open subgroup H of SL₂(ℤ_p)^ι and K of characteristic zero, some K-algebra map from K ⊗ ℤ_p[[H]] to End_K(W_k), acting factor by factor on W_k = ⨂ᵢ Sym^{k_i}(K²), is surjective, so K[[H]]/Ann(W_k) ≅ End_K(W_k) ([`exists_surjective_algHom_end_symPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/PeterWeyl.html#TauCeti.exists_surjective_algHom_end_symPower); TauCeti#54364).
- **Uniformity of the first congruence subgroup** — for odd p, the first congruence subgroup of SL_n(ℤ_p) is a uniform pro-p group ([`isUniform_firstCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.isUniform_firstCongruenceSubgroup)). [At p = 2 it fails](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Uniform.html#TauCeti.not_isUniform_firstCongruenceSubgroup_fin_two_two).
- **Graded algebraic functions as W ⊗ W^*** — on an open subgroup of SL₂(ℤ_p), matrix coefficients identify End_K(Sym^{m+1}(K²)) with the degree-(m + 1) graded piece of the algebraic functions, so that two-sided multiplication matches two-sided translation ([`symPowerMatrixCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/MatrixCoefficient.html#TauCeti.symPowerMatrixCoeffEquiv)).
- **Universal property of the integral completed enveloping algebra** — over a finitely generated ideal I, a Lie algebra map into an I-adically complete algebra extends uniquely to the completion Û(L) ([`envelopingAdicLift_unique`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Adic/Lift.html#Ideal.envelopingAdicLift_unique)).
- **Zariski density of open subgroups of SL₂(ℤ_p)** — on an open subgroup, a polynomial in the four matrix entries vanishes exactly when it lies in (xw − yz − 1) ([`ker_polynomialRestriction_fin_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.ker_polynomialRestriction_fin_two)).

### Notable definitions and infrastructure

- **Congruence subgroups.** The [first congruence subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/FirstCongruence.html#TauCeti.firstCongruenceSubgroup) of SL_n(ℤ_p), its finite products G₁^ι, and the [subgroups of level p^k](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/FirstCongruence.html#TauCeti.congruenceSubgroup) are open, closed and normal, and the level-p^k subgroups form a neighbourhood basis of the identity. They make G₁ and G₁^m usable as compact groups for Iwasawa algebras.
- **Algebraic functions.** [`algebraicFunctions`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.algebraicFunctions) are the restrictions of polynomials in the matrix entries, filtered by degree.
- **The Iwasawa algebra acting on W_k.** [`symPowerIwasawaAlgHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/PeterWeyl.html#TauCeti.symPowerIwasawaAlgHom) extends the continuous action of a compact subgroup of SL_n(ℤ_p)^ι on the integral lattice of W_k to K ⊗ ℤ_p[[H]]. This is the map whose existence §5.2(iii) asks for.

### Roadmap coverage

- **Layer 0** is partial. §0.2 is done for SL_n. In §0.3, uniformity of G₁ for odd p is proved, together with the fact that its closed power subgroup is G₂. Still missing from §0.3 are the generators exp(ph), exp(pe), exp(pf), the identity (1/p)L_{G₁} = sl₂(ℤ_p) and the isomorphism g ≅ sl_n(ℚ_p). No part of §0.1 is in evidence.
- **Layer 2** is partial. Only the universal property and functoriality of the completed enveloping algebra from §2.1 have landed. The series description, noetherianity and base change in §2.1, and all of §§2.2–2.5, are not in evidence.
- **Layer 5** is partial. The headline form of §5.2(iii) is proved, and so is absolute irreducibility from §5.2(i). §5.1 and §5.2(ii) are done for a single factor, except for the inclusion into the locally analytic functions and the isotypic vectors in C(G, K). Missing are self-duality, the identification of W_k as a Lie module, and the G₁^m versions.
- **Layers 1, 3 and 4** cannot be assessed: nothing for them appears in the evidence.

## The frontier

- **The Lazard lattice of G₁.** Uniformity is now proved. What remains is to show that exp(ph), exp(pe), exp(pf) form a minimal generating set and that (1/p)L_{G₁} = sl₂(ℤ_p). Both rest on Lazard's Lie algebra from NoncommutativeAndEquivariantIwasawa §0.13a, as do the lattice facts of §0.1.
- **Isotypic vectors and products in §5.2(ii).** The single-factor graded piece is identified. What remains is to identify the W_k-isotypic algebraic vectors in C(G, K) with W_k ⊗ W_k^*, to extend §5.1 and (ii) to G₁^m, and to prove self-duality W_k^* ≅ W_k.
- **Û(h)_K as a Banach algebra.** The universal property is in place. What remains of §2.1 is the description by convergent PBW series with the sup norm, density of U(h_K), noetherianity of the deformations Û(πⁿh)_K, and base change along finite extensions.
- **U(g) inside D(G, K).** §1.1 is the entry point to Layers 1–4: the derivative distributions x̃, the commutator relation and injectivity. It needs the distribution algebra of PadicLocalLanglandsForGL2Qp §0.1 and the lattice above.
- **Noncommutative Fréchet–Stein theory.** §1.4 is self-contained and needs only locally convex input. Section 2.5 and Layer 4 use it again.
