<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Lazard lattice facts and g_R (§0.1); uniformity of G1 and (1/p)L_G1 = sl2(Z_p) (§0.3)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"the algebra map K[[G]] to End(W_k), graded pieces as W_k tensor W_k dual, self-duality, and the G1^m version of algebraic functions","state":"partial"}],"readme_sha":"1cc0b33c9ce85c81f809f04f3cff4c04f5dc9796bf1f23fc8919c0706b07a2b0","roadmap":"LocallyAnalyticDistributionsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LocallyAnalyticDistributionsPartII

This file documents the status of the LocallyAnalyticDistributionsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at both ends of the roadmap. The first congruence subgroups of Layer 0 are in place, and Layer 5 has its algebraic functions and the surjectivity half of the algebraic Peter–Weyl theorem. Nothing in the evidence behind this first report touches the distribution-algebra core in Layers 1–4: microlocalisation, the semisimplicity theorem and Fu's injectivity theorem.

### Named results

- **Surjectivity of the Iwasawa algebra onto End(W_k)**: for an open subgroup H of SL₂(ℤ_p)^ι and a characteristic-zero K, any K-algebra map from K ⊗ ℤ_p[[H]] that acts on W_k = ⨂ᵢ Sym^{k_i}(K²) through the group is surjective ([`surjective_of_apply_one_tmul_of_eq_piTensorProduct_map`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/SymmetricPower.html#TauCeti.surjective_of_apply_one_tmul_of_eq_piTensorProduct_map)). The map is a hypothesis here, not a construction.
- **Absolute irreducibility of W_k on open subgroups**: the operators by which an open subgroup of SL₂(ℤ_p)^ι acts on W_k span all of End_K(W_k) ([`span_range_piTensorProduct_map_symPowerRep_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/SymmetricPower.html#TauCeti.span_range_piTensorProduct_map_symPowerRep_eq_top)). This is the first claim of §5.2(i).
- **Burnside's density theorem**: over an algebraically closed field, the image of the group algebra of a finite-dimensional irreducible representation is the full endomorphism algebra ([`asAlgebraHom_surjective_of_isIrreducible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible.html#Representation.asAlgebraHom_surjective_of_isIrreducible)).
- **Zariski density of open subgroups of SL₂(ℤ_p)**: a polynomial in the four matrix entries vanishes on an open subgroup exactly when it lies in (xw − yz − 1) ([`ker_polynomialRestriction_fin_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.ker_polynomialRestriction_fin_two)).
- **Dimension of the graded algebraic functions**: on an open subgroup of SL₂(ℤ_p), the degree-(m + 1) graded piece of the algebraic functions has dimension (m + 2)², the dimension of W ⊗ W^* for W = Sym^{m+1}(K²) ([`finrank_algebraicFunctionsDegreeLE_quotient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.finrank_algebraicFunctionsDegreeLE_quotient)).

### Notable definitions and infrastructure

- **First congruence subgroups.** [`firstCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/FirstCongruence.html#TauCeti.firstCongruenceSubgroup) is the first congruence subgroup of SL_n(ℤ_p), and [`firstCongruenceProduct`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/FirstCongruence.html#TauCeti.firstCongruenceProduct) is the product G₁^ι. Both are open, closed and normal with the index the roadmap asks for, and the quotient is identified with SL_n(𝔽_p). SL_n over a compact ring is compact, and the product of subspace topologies agrees with the subgroup topology. That makes G₁ and G₁^m usable as compact groups for Iwasawa algebras.
- **Algebraic functions.** [`algebraicFunctions`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.algebraicFunctions) and its [degree filtration](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.algebraicFunctionsDegreeLE) are the restrictions of polynomials in the matrix entries to a subgroup of SL_n(ℤ_p). Each filtration step is stable under two-sided translation. For open subgroups of SL₂(ℤ_p), [`algebraicFunctionsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/AlgebraicFunctions.html#TauCeti.algebraicFunctionsEquiv) identifies the algebraic functions with the coordinate ring of SL₂.

### Roadmap coverage

- **Layer 0** is partial. §0.2 is done in full generality for SL_n. §0.1 is not in evidence: saturation, Lazard's lattice facts and the normalisation g_R = (1/p) R L_G. Neither is §0.3: uniformity of G₁ and (1/p) L_{G₁} = sl₂(ℤ_p).
- **Layer 5** is partial. §5.1 is done for a single factor, except the inclusion into the locally analytic functions. Its tensor-product version for G₁^m is missing. In §5.2, absolute irreducibility and the surjectivity half of (iii) are proved. Still missing from §5.2 are self-duality, the identification of W_k as a Lie module, the graded piece as W_k ⊗ W_k^* in (ii), and the algebra map K[[G]] → End_K(W_k) itself.
- **Layers 1–4** cannot be assessed from the material here. That covers the enveloping algebra in D(G, K), the completions and Frommer's theorem, microlocalisation, and Fu's theorem. No declaration for them appears in this window, and there is no earlier report.

## The frontier

- **The Peter–Weyl isomorphism K[[G]]/Ann(W_k) ≅ End_K(W_k).** Remaining: construct the K-algebra map from K ⊗ ℤ_p[[G]] to End_K(W_k), extending the continuous action on the lattice ⨂ᵢ Sym^{k_i}(ℤ_p²) as in §3.9. Combined with the landed surjectivity, that gives the headline `exists_surjective_algHom_end_symPower`.
- **Graded pieces as W_k ⊗ W_k^*.** The dimension count is in place. Remaining: show that x^k generates a copy of W_k ⊗ W_k^* in degree k, identify the isotypic algebraic vectors in C(G, K), and extend §5.1 to G₁^m.
- **The Lazard lattice of G₁.** Remaining: show that G₁ is uniform for odd p with generators exp(ph), exp(pe), exp(pf), and that (1/p) L_{G₁} = sl₂(ℤ_p). This rests on Lazard's Lie algebra from NoncommutativeAndEquivariantIwasawa §0.13a.
- **U(g) inside D(G, K).** §1.1 is the entry point to Layers 1–4: the derivative distributions x̃, the commutator relation and injectivity. It needs the distribution algebra of PadicLocalLanglandsForGL2Qp §0.1 and the lattice above.
- **Noncommutative Fréchet–Stein theory.** §1.4 is self-contained, needing only locally convex input from LocallyAnalyticDistributions. It is used again in §2.5 and Layer 4.
