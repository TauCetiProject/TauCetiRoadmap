<!--tauceti-status:v1 {"roadmap":"LocalExplicitReciprocity","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LER.1","remaining":"relative de Rham period rings with connection, horizontal resolution, filtered period cohomology, dual exponential, D_dR of p-divisible groups","state":"untouched"},{"id":"Layer LER.2","remaining":"transfer compatibility for all symbols, finite étale algebras, torsion-frame regulator, Kato's explicit reciprocity law","state":"partial"}],"readme_sha":"f4bd0ac88d5e42797a034cd0b0162734246b8bdb2f91c640f1a5cc989bca9847","roadmap":"LocalExplicitReciprocity","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: LocalExplicitReciprocity

This file documents the status of the LocalExplicitReciprocity roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The symbol side of §LER.2.1 is under way. The Galois symbol, the Steinberg relation and corestriction compatibility for symbols with one entry outside the base field are all proved. The torsion-frame regulator and Kato's explicit reciprocity law have not begun. Layer LER.1 has no period ring with connection yet, only groundwork on continuous differentials.

### Named results

- **Corestriction of the Galois symbol**: for a finite extension `L/K`, units `a₁, …, a_h ∈ Kˣ` and `b ∈ Lˣ`, `cor_{L/K} h_L{a₁, …, a_h, b} = h_K{a₁, …, a_h, N_{L/K} b}`. This is the case of Gille–Szamuely 7.5.5 for symbols with one entry outside the base ([`TauCeti.kummerTensorCor_galoisSymbol_symbol_snoc`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Corestriction/GaloisSymbol.html#TauCeti.kummerTensorCor_galoisSymbol_symbol_snoc)). It is also stated against the Bass–Tate simple transfer ([`TauCeti.galoisSymbol_simpleTransfer_symbol_snoc`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Corestriction/GaloisSymbol.html#TauCeti.galoisSymbol_simpleTransfer_symbol_snoc)).
- **The projection formula in all degrees**: for an equivariant pairing of discrete modules and an open subgroup `U`, `cor(res a ⌣ b) = a ⌣ cor b` in every bidegree ([`TauCeti.ContinuousCohomology.corestriction_cup_res`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Cup/ProjectionFormula.html#TauCeti.ContinuousCohomology.corestriction_cup_res)).
- **The Steinberg relation for Kummer classes (Tate)**: `(a) ⌣ (b) = 0` in `H²(G_K, P)` whenever `a + b = 1`, for any equivariant pairing out of `μₙ × μₙ` ([`TauCeti.cup_kummerMapCanonical_eq_zero_of_add_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Steinberg.html#TauCeti.cup_kummerMapCanonical_eq_zero_of_add_eq_one)).
- **The Galois symbol on symbols**: `h_K{a₀, …, a_{h-1}}` is the cup product of the Kummer classes in the written order, parenthesised from the left. This is the roadmap's convention for the Chern symbol ([`TauCeti.galoisSymbol_symbol`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/GaloisSymbol/Basic.html#TauCeti.galoisSymbol_symbol)).

### Notable definitions and infrastructure

- **The Galois symbol mod `n`**: the norm-residue map `K_hᴹ(K)/n → Hʰ(G_K, μₙ^{⊗h})`. It is the map §LER.2.1 cups with the frame monomial and the determinant ([`TauCeti.galoisSymbolMod`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/GaloisSymbol/Basic.html#TauCeti.galoisSymbolMod)).
- **Corestriction with Tate-twisted coefficients**: corestriction `Hʰ(G_L, μₙ^{⊗h}) → Hʰ(G_K, μₙ^{⊗h})` along a `K`-embedding of `L`. It is built on the [diagonal tensor powers](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Power.html#TauCeti.DiagonalTensorPower) of discrete modules, and it is the map a transfer-compatible symbol on finite étale algebras will sum over ([`TauCeti.kummerTensorCor`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Corestriction/GaloisSymbol.html#TauCeti.kummerTensorCor)).
- **Continuous differentials of completions**: taking Kähler differentials commutes with adic completion. In a formally étale chart with a finite differential basis, the continuous one-forms are free on the coordinate differentials. This is the first piece of the `Ω̂¹_K` the period connection takes values in ([`KaehlerDifferential.adicCompletionEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/AdicCompletion.html#KaehlerDifferential.adicCompletionEquiv), [`KaehlerDifferential.adicCompletionChartEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/AdicCompletion.html#KaehlerDifferential.adicCompletionChartEquiv)).

### Roadmap coverage

**Layer LER.1 is untouched in its milestones.** The tree index has no relative de Rham period ring `B_(dR,K̄/K)` and no horizontal map `B_0 → B_K`. It also lacks the horizontal resolution, the filtered period cohomology, the dual exponential and `D_dR` of a `p`-divisible group. What exists is background: continuous differentials of adic completions in étale charts, and the `p`-basis theory of Kähler differentials over characteristic-`p` fields. **Layer LER.2 is partial.** In §LER.2.1 the field-level ordered Kummer symbol is proved, together with its Steinberg relation and its compatibility with the norm on symbols `{a₁, …, a_h, b}` with only `b` outside the base. Three things in §LER.2.1 remain open: compatibility with the Milnor transfer for arbitrary symbols and arbitrary finite extensions, the extension to finite étale algebras, and everything from the torsion-frame schemes onward. §LER.2.2 has not begun.

## The frontier

- **Transfer compatibility for all symbols**: extend the corestriction identity from symbols with one entry outside the base to all of `K_hᴹ(L)`, and from simple extensions to arbitrary finite ones. The tree already proves that symbols with one entry outside the base generate `K_{h+1}ᴹ` for suitable prime-degree extensions, possibly after an extension of degree prime to `p` ([`TauCeti.MilnorK.degree_succ_eq_span_symbol_cons_of_finrank_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/SymbolGenerators.html#TauCeti.MilnorK.degree_succ_eq_span_symbol_cons_of_finrank_eq)). What remains is the reduction of the general case to these generators.
- **Finite étale algebras**: define the symbol componentwise on `K_hᴹ(Y_n) = ∏_L K_hᴹ(L)` and sum the transfers into each target factor.
- **Relative period rings (§LER.1.1)**: construct `B_0 → B_K` from crystalline period algebras over `ℤ_p` and `O_K`, with the connection and the horizontal resolution in `p`-basis coordinates. This needs CrystallineCohomology and DerivedDeRhamCohomology §0.23, and it blocks everything after it in both layers.
- **Filtered period cohomology and the dual exponential (§LER.1.2)**: start with the trivial-coefficient computation of `H⁰` and `H¹` of the filtration quotients of `B_K`. This depends on §LER.1.1.
- **The regulator and Kato's law (§§LER.2.1–2.2)**: these need both layers below them and are not yet reachable.
