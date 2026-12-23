<!--tauceti-status:v1 {"roadmap":"K2SymbolsBrauerPartII","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Kummer-cup dictionary with the imported Galois symbol h, all-weight primitive-root bases, and residues at discrete valuations","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the real Hilbert comparison with the conic sign, and the Q7 cubic witness H3(3,7)=ζ^-1 for the signed invariant formula","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"2a771ff39da0218af58c2c631a0cc01814899fdf0c105555934cf19e067fc9df","roadmap":"K2SymbolsBrauerPartII","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: K2SymbolsBrauerPartII

This file documents the status of the K2SymbolsBrauerPartII roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's cyclic symbol algebra is done, and Layer 3 now has its signed invariant formula on K₂, which ties the local norm-residue map to the Brauer symbol β_ζ. Layer 1 lacks the comparison of β_ζ with the imported Galois symbol h, the all-weight bases and the residues. Layer 3 lacks the real Hilbert comparison and the Q₇ cubic witness. Layers 4 and 5 have not begun.

### Named results

- **The signed invariant formula** — over a nonarchimedean local field containing a primitive n-th root of unity ζ, the norm-residue map on K₂ sends x to ζ^{-k}, where k/n is the local invariant of β_ζ(x) ([`normResidueHom_eq_zpow_neg_of_invMap_brauerSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Invariant.html#TauCeti.SymbolGroup.normResidueHom_eq_zpow_neg_of_invMap_brauerSymbol)). The [transposed symbol](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Invariant.html#TauCeti.normResidueSymbol_swap_eq_zpow_of_invMap_kummerBrauerClass) gets the positive exponent instead.
- **The algebra class is the Brauer symbol** — for a primitive n-th root of unity ζ and units a, b, the Brauer class of the cyclic algebra (a,b)_ζ is the contracted ordered Kummer cup β_ζ(a,b) ([`brauerGroupEquivBr_brauerClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/SymbolAlgebra.html#TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass)). Nothing is assumed about whether the radical polynomial is irreducible.
- **The matrix-corner theorem** — if an m-th root of a has degree d and s=m/d, then A_ζ(a,b) is the s×s matrix algebra over the smaller symbol algebra A_{ζ^s}(α^d,b) ([`symbolAlgebra_matrix_corner`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Radical.html#TauCeti.symbolAlgebra_matrix_corner)).
- **The splitting representation** — over any extension containing an m-th root of a, diagonal-and-shift operators identify L⊗A_ζ(a,b) with m×m matrices, and no root of b is needed ([`baseChangeAlgEquivMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Split.html#TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix)).
- **The conic formula for the Hilbert homomorphism** — over a nonarchimedean local field with 2≠0, the Hilbert homomorphism on K₂ sends {a,b} to 1 exactly when ax²+by²=1 is solvable ([`hilbertHom_symbol_eq_conicSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Quadratic.html#TauCeti.SymbolGroup.hilbertHom_symbol_eq_conicSymbol)).

### Notable definitions and infrastructure

- **The Brauer symbol β_ζ** ([`brauerSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.html#TauCeti.ClassFieldTheory.brauerSymbol)) descends the Kummer-cup class along the Matsumoto presentation of K₂. It is unique given its values on symbols, so later layers can identify maps with it by checking symbols alone. It satisfies the [root-change rule](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.html#TauCeti.ClassFieldTheory.brauerSymbolMod_pow_eq_nsmul) β_{ζ^k}=k⁻¹β_ζ and is natural under field extension.
- **The norm-residue map on K₂** ([`normResidueHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.normResidueHom)) sends {a,b} to the symbol by which [Art(a) moves the n-th roots of b](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Basic.html#TauCeti.normResidueSymbol_spec), which is the Artin-first convention. Lowering the degree [composes it with the power map](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.rootsOfUnityPowOfDvd_normResidueHom) η↦η^{m/n}, and the full map [has a section](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exists_normResidueHom_comp_eq_id) η↦{η,x}.
- **The cyclic algebra as a crossed product** ([`algEquivCrossedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/CrossedProduct.html#TauCeti.SymbolAlgebra.algEquivCrossedProduct)) makes the Brauer class of a symbol algebra computable by cohomology.

### Roadmap coverage

- **Layer 2 is done**: presentation, splitting, simplicity, centrality, the matrix corner, and the comparison of the algebra's class with the cup.
- **Layer 1 is partial.** The contraction (§1.3), β_ζ with its API (§1.4), and root change with field naturality (§1.5) are done. The Kummer-cup dictionary with h (§1.1), the all-weight bases τ_{ζ,j} (§1.2) and residues (§1.6) are not found in the library.
- **Layer 3 is partial.** The conic sign (§3.3), the nonarchimedean half of §3.4, and the signed invariant formula with its transposed form (§3.5) are done. The norm-residue map above, with its Artin-first values, power-map exponent change and full-root section, realises §§3.1–3.2 on the Matsumoto presentation of K₂, although the previous snapshot listed them as open. Two pieces remain: the real Hilbert comparison, and the Q₇ cubic witness of §3.5.
- **Layers 4 and 5 are untouched.**

## The frontier

- **The Q₇ cubic witness (§3.5)**: take ζ≡2 mod 7 and compute that β_ζ{3,7} has invariant 1/3, which gives H₃(3,7)=ζ⁻¹ and H₃(7,3)=ζ. Now that the formula exists, this needs only the unramified cyclic invariant of A_ζ(3,7).
- **The real Hilbert homomorphism (§3.4)**: identify K2SymbolsBrauer's real sign homomorphism with the conic sign on unit symbols.
- **Local factors and reciprocity on K₂ (Layer 4)**: at finite places the local ingredients (§§3.1 and 3.5) are now in place. What remains is the completion transport, finite support, and the transported product formula. The real place at m=2 waits on the item above.
- **The Kummer-cup dictionary (§1.1)**: show that the imported Galois symbol h is the explicit Kummer cup, which would identify β_ζ with the README's composite through h. The Tate and Chern comparisons of Layer 5 also need it. The §1.2 bases are a smaller gap.
- **Residues (§1.6) and Layer 5**: the residue formula ∂h=−κ_m∂ᴹ at arbitrary DVRs, and the adic Tate symbol, have not begun.
