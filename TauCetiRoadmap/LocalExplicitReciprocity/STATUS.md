<!--tauceti-status:v1 {"roadmap":"LocalExplicitReciprocity","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LER.1","remaining":"relative de Rham period rings with connection, horizontal resolution, filtered period cohomology, dual exponential, D_dR of p-divisible groups","state":"untouched"},{"id":"Layer LER.2","remaining":"symbol transfer/corestriction compatibility, finite étale algebras, torsion-frame regulator, Kato's explicit reciprocity law","state":"partial"}],"readme_sha":"f4bd0ac88d5e42797a034cd0b0162734246b8bdb2f91c640f1a5cc989bca9847","roadmap":"LocalExplicitReciprocity","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LocalExplicitReciprocity

This file documents the status of the LocalExplicitReciprocity roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first step of the symbol side has landed: the Galois symbol from Milnor K-theory to Galois cohomology, with the Steinberg relation. The rest of Layer LER.2 has not started: transfer compatibility, the regulator on the torsion-frame tower and Kato's explicit reciprocity law. Layer LER.1, the relative de Rham period rings with connection, is untouched.

### Named results

- **The Steinberg relation for Kummer classes (Tate)**: for units `a`, `b` of `K` with `a + b = 1` and `n` invertible in `K`, the cup product of their Kummer classes vanishes in `H²(G_K, P)`, for any equivariant pairing `μₙ × μₙ → P` ([`TauCeti.cup_kummerMapCanonical_eq_zero_of_add_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Steinberg.html#TauCeti.cup_kummerMapCanonical_eq_zero_of_add_eq_one)).
- **The Galois symbol on symbols**: the Galois symbol sends `{a₀, …, a_{h-1}}` to the left-parenthesised cup product `(a₀) ⌣ ⋯ ⌣ (a_{h-1})` in `Hʰ(G_K, μₙ^{⊗h})`, matching the roadmap's "cup in the written order" convention ([`TauCeti.galoisSymbol_symbol`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/GaloisSymbol.html#TauCeti.galoisSymbol_symbol)).

### Notable definitions and infrastructure

- **The Galois symbol mod `n`**: the norm-residue map `K_hᴹ(K)/n → Hʰ(G_K, μₙ^{⊗h})` in positive degree. It is the symbol map that §LER.2.1 cups with the frame monomial and determinant ([`TauCeti.galoisSymbolMod`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/GaloisSymbol.html#TauCeti.galoisSymbolMod)).
- **Diagonal tensor powers as discrete coefficients**: `M^{⊗h}` with the diagonal action, together with the concatenation pairings `M^{⊗i} × M^{⊗j} → M^{⊗(i+j)}` as coefficient pairings for continuous cohomology. These carry the Tate-twisted coefficients the regulator needs ([`TauCeti.DiagonalTensorPower`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Power.html#TauCeti.DiagonalTensorPower)).
- **Supporting results from elsewhere in the tree**: the Bass–Tate [simple transfer](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Transfer.html#TauCeti.MilnorK.simpleTransfer) on Milnor K-theory, defined by the rational-function residue construction the roadmap asks for. Also the [degree-(1,1) projection formula](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Corestriction/Cup.html#TauCeti.galoisCor_cup) for Galois corestriction and the fact that corestriction of a Kummer class is the Kummer class of the norm. These are the ingredients for the missing transfer compatibility.

### Roadmap coverage

**Layer LER.1 is untouched.** The tree index has no relative de Rham period ring `B_(dR,K̄/K)`, no connection or horizontal resolution, no filtered period cohomology, no dual exponential and no `D_dR` of a `p`-divisible group. The perfect-residue-field `B_dR` in the tree belongs to PadicPeriodRings. The `p`-basis theory of Kähler differentials over characteristic-`p` fields exists elsewhere in the tree as background. **Layer LER.2 is partial.** In §LER.2.1 the field-level Kummer cup-product symbol and its Steinberg relation are proved. Its compatibility with the Milnor transfer and Galois corestriction is not proved, and neither is the extension to finite étale algebras. The torsion-frame schemes, the comparison isomorphism and the regulator `λ_m^s` are absent. §LER.2.2, Kato's explicit reciprocity law, has not begun.

## The frontier

- **Transfer compatibility of the Galois symbol**: prove that corestriction of the Galois symbol along a finite extension agrees with the Galois symbol of the Milnor transfer. The Bass–Tate simple transfer, the projection formula and corestriction of Kummer classes are already in the tree. What remains is the residue comparison of Gille–Szamuely 7.5.4–7.5.5 in all degrees, and passage from simple extensions to arbitrary finite ones.
- **Finite étale algebras**: extend the symbol and transfer componentwise to `K_hᴹ(Y_n) = ∏_L K_hᴹ(L)`, summing transfers into each target factor.
- **Relative period rings (§LER.1.1)**: construct `B_0 → B_K` from crystalline period algebras over `ℤ_p` and `O_K`, together with the connection and the horizontal resolution in `p`-basis coordinates. This needs CrystallineCohomology and DerivedDeRhamCohomology §0.23. It is the main blocker for everything after §LER.1.
- **Filtered period cohomology and the dual exponential (§LER.1.2)**: begin with the trivial-coefficient computation of `H⁰` and `H¹` of the filtration quotients of `B_K`. This depends on §LER.1.1.
- **The regulator and Kato's law (§§LER.2.1–2.2)**: these need both layers below and are not yet reachable.
