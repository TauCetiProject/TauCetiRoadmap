<!--tauceti-status:v1 {"roadmap":"K2SymbolsBrauerPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Kummer-cup dictionary with the imported Galois symbol h, all-weight primitive-root bases, and residues at discrete valuations","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"norm-residue map on K2 in the Artin-first convention with its section, the real Hilbert comparison, and the signed invariant formula with its Q7 cubic witness","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"14c1cca825424140db3f2160ee5c6b0fbdb887ae5caafed4a9fcd8fe90d7a0cc","roadmap":"K2SymbolsBrauerPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: K2SymbolsBrauerPartII

This file documents the status of the K2SymbolsBrauerPartII roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's cyclic symbol algebra is done: it is presented, split, reduced to its matrix corner, and its Brauer class has been identified with the Brauer symbol β_ζ. Layer 1 has β_ζ on K₂ with root change and field naturality, but not its comparison with the imported Galois symbol h or the residues. Layer 3 has the conic sign and the nonarchimedean Hilbert homomorphism, but not the norm-residue map in the Artin-first convention or the signed invariant formula. Layers 4 and 5 have not begun.

### Named results

- **The algebra class is the Brauer symbol** — for a primitive n-th root of unity ζ and units a, b, the Brauer class of the cyclic algebra (a,b)_ζ is the contracted ordered Kummer cup β_ζ(a,b) ([`brauerGroupEquivBr_brauerClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/SymbolAlgebra.html#TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass)). The proof goes through a crossed-product presentation and a carry cocycle, with no restriction on whether the radical polynomial is irreducible (TauCeti#53537).
- **Root change and naturality of β_ζ** — replacing ζ by ζ^k multiplies the Brauer symbol on K₂/n by k⁻¹ ([`brauerSymbolMod_pow_eq_nsmul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.html#TauCeti.ClassFieldTheory.brauerSymbolMod_pow_eq_nsmul)), and base change of Brauer groups along L/K commutes with β ([`brBaseChange_brauerSymbolMod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.html#TauCeti.ClassFieldTheory.brBaseChange_brauerSymbolMod)).
- **The matrix-corner theorem** — if an m-th root of a has degree d and s=m/d, then A_ζ(a,b) is the s×s matrix algebra over the smaller symbol algebra A_{ζ^s}(α^d,b), and the two have the same Brauer class ([`symbolAlgebra_matrix_corner`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Radical.html#TauCeti.symbolAlgebra_matrix_corner)).
- **The splitting representation** — over any extension containing an m-th root of a, diagonal-and-shift operators identify L⊗A_ζ(a,b) with m×m matrices, with no root of b needed ([`baseChangeAlgEquivMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Split.html#TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix)).
- **The conic formula for the Hilbert homomorphism** — over a nonarchimedean local field with 2≠0, the Hilbert homomorphism on K₂ sends {a,b} to 1 exactly when ax²+by²=1 is solvable ([`hilbertHom_symbol_eq_conicSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Quadratic.html#TauCeti.SymbolGroup.hilbertHom_symbol_eq_conicSymbol)). This rests on the field-generic equality of the [conic sign with the Hilbert symbol](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Conic.html#TauCeti.conicSymbol_eq_hilbertSymbol).

### Notable definitions and infrastructure

- **The Brauer symbol β_ζ** ([`brauerSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.html#TauCeti.ClassFieldTheory.brauerSymbol)) is the additive map K₂(K)→Br K obtained by descending the Kummer-cup class along the Matsumoto presentation, together with its [factorisation through K₂/n](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.html#TauCeti.ClassFieldTheory.brauerSymbolMod). Because it is unique given its values on symbols, the later layers can identify local and algebraic maps with it by checking symbols alone.
- **The cyclic algebra as a crossed product** ([`algEquivCrossedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/CrossedProduct.html#TauCeti.SymbolAlgebra.algEquivCrossedProduct)) is built from the [cyclic carry cocycle](https://taucetiproject.org/docs/TauCeti/Algebra/CrossedProduct/Cyclic.html#TauCeti.TwoCocycle.cyclic). It is what makes the Brauer class of a symbol algebra computable by cohomology.
- **The root contraction** μ_m⊗μ_m→μ_m, ζ^i⊗ζ^j↦ζ^{ij} ([`kummerContraction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Contraction.html#TauCeti.ClassFieldTheory.kummerContraction)) is the coefficient map behind β_ζ's root-change rule.

### Roadmap coverage

- **Layer 2 is done.** §2.1 is done: the monomial basis, the [universal property](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Basic.html#TauCeti.SymbolAlgebra.lift) and scalar extension with its identity and tower laws. So is §2.2, the splitting representation with [simplicity](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/CentralSimple.html#TauCeti.SymbolAlgebra.isSimpleRing) and [centrality](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/CentralSimple.html#TauCeti.SymbolAlgebra.isCentral), already in the library though the previous snapshot missed them. §2.3, the matrix corner, and §2.4, the class-equals-cup comparison, are also proved.
- **Layer 1 is partial.** The contraction (§1.3) is done. β_ζ and its API (§1.4) are done, along with root change and field naturality (§1.5). Three pieces are not established here: the Kummer-cup dictionary with h (§1.1), so β_ζ is not yet shown to be the roadmap's composite through h; the all-weight bases τ_{ζ,j} (§1.2); and residues (§1.6).
- **Layer 3 is partial.** §3.3 is done. The nonarchimedean half of §3.4 is done: the Hilbert homomorphism, its conic and Hilbert-symbol values, uniqueness, and its equality with the degree-two norm-residue symbol. The real Hilbert comparison, §§3.1–3.2 as specified and §3.5 are not established here.
- **Layers 4 and 5 are untouched.**

## The frontier

- **The Kummer-cup dictionary (§1.1)** — prove that the imported Galois symbol h equals the explicit Kummer cup after the field étale/Galois comparison. This would identify the existing β_ζ with the README's composite through h. The §1.2 bases are a smaller gap.
- **The arithmetic norm-residue map on K₂ (§§3.1–3.2)** — the library already has a [norm-residue map on K₂](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.normResidueHom) with a section onto the roots of unity. What remains is pinning it to H_m(a,b) in the Artin-first convention, with the coefficient power map for m dividing w.
- **The signed invariant formula and Q₇ witness (§3.5)** — Layer 2's algebra interpretation is now available. This needs §3.1 and ClassicalArithmeticCompletion §1.44's scalar comparison, routed through β_ζ.
- **The real Hilbert homomorphism (§3.4)** — identify K2SymbolsBrauer's real sign homomorphism with the conic sign on unit symbols.
- **Residues and Layers 4–5** — the residue formula ∂h=−κ_m∂ᴹ (§1.6) and all-place reciprocity are blocked on the local factors of §§3.1 and 3.5. The Tate and Chern comparisons also need §1.1.
