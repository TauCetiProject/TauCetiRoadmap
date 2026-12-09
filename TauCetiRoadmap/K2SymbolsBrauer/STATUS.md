<!--tauceti-status:v1 {"roadmap":"K2SymbolsBrauer","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the bar-calibrated kernel identification and the torus-cycle formula","state":"untouched"},{"id":"Layer 2","remaining":"the whole stable centre (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"the normalized-lift API of §3.1 and the calibration of the kernel equivalence (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"K2 as the second homotopy group of the K-theory space and the normalised plus comparison","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Steinberg's symbol generation of the monomial kernel (§6.13), the field Bruhat results (§§6.15–6.17) and semilocal generation (§6.18)","state":"partial"},{"id":"Layer 7","remaining":"the Milnor-to-classical comparison isomorphism in degree two","state":"untouched"},{"id":"Layer 8","remaining":"the sign of products of unit classes and the graded map to Quillen K-theory","state":"untouched"},{"id":"Layer 9","remaining":"classical-K2 form of the tame homomorphism (§9.5) and its characterization (§9.6)","state":"partial"},{"id":"Layer 10","remaining":"degree-one norm and projection formula, Kato's theorem, Suslin and Weil reciprocity on curves, Bass–Tate calculations","state":"partial"},{"id":"Layer 11","remaining":"the localization-boundary comparison; only the total residue of §11.4 has landed, without its Quillen comparison","state":"partial"},{"id":"Layer 12","remaining":"tame kernels, the real sign symbol on K2, K2 of the integers and the rationals","state":"untouched"},{"id":"Layer 13","remaining":"Dennis–Stein symbols as Steinberg words, relative K2 exact sequence and symbols, comparisons with K2, dual numbers","state":"partial"}],"readme_sha":"f96568d08ded29572b853569fd2b46e7f3362f4fc71121c70cb9b7f69f6ebf1f","roadmap":"K2SymbolsBrauer","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: K2SymbolsBrauer

This file documents the status of the K2SymbolsBrauer roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are complete: Layer 0's finite-word Steinberg presentation and Layer 5's Milnor K-theory. The Bass–Tate sequence and the simple Milnor transfers are now in, as is rigidity modulo `q`. Residues (Layer 9), norms and reciprocity (Layer 10), Milnor's matrix calculus (Layer 6), the finite-rank Steinberg results (Layers 2–3), the localization comparison (Layer 11) and relative `K₂` (Layer 13) are each partly done. Layers 1, 4, 7, 8 and 12 have not begun.

### Named results

- **The Bass–Tate sequence** — leading-coefficient specialization and the residues at the monic irreducible polynomials split `K_{n+1}ᴹ(F(t))` as `K_{n+1}ᴹ(F) × ⊕_π K_nᴹ(F[t]/(π))` ([`bassTateEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/BassTate.html#TauCeti.MilnorK.bassTateEquiv)).
- **Weil's formula on the projective line** — for every `y ∈ K_{n+1}ᴹ(F(t))`, `−∂_∞(y) = Σ_π N_π(∂_π y)`, a finite sum. This is the Milnor-level form of reciprocity on `ℙ¹` ([`neg_ratFuncInftyResidue_eq_finsum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Transfer.html#TauCeti.MilnorK.neg_ratFuncInftyResidue_eq_finsum)).
- **Rigidity of Milnor K-theory** — when the valuation ring is henselian and `q` is invertible in the residue field `k`, specialization and residue give `K_{n+1}ᴹ(F)/q ≃ K_{n+1}ᴹ(k)/q × K_nᴹ(k)/q` ([`milnorSpecializationResidueModNEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Rigidity.html#Valuation.milnorSpecializationResidueModNEquiv)).
- **Homogeneity of the Steinberg ideal** — a tensor vanishes in Milnor K-theory exactly when each homogeneous component is a Steinberg relation. It underlies the finite-field, real and algebraically closed calculations ([`isHomogeneous_ker_mk`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Homogeneous.html#TauCeti.MilnorK.isHomogeneous_ker_mk)).
- **Finite-rank Steinberg groups are centrally closed** — for `n ≥ 5`, every central extension of `Stₙ(R)` splits uniquely ([`isUniversalCentralExtension_id_of_five_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteRank.html#TauCeti.Steinberg.FiniteRank.isUniversalCentralExtension_id_of_five_le)).

### Notable definitions and infrastructure

- **Serre's map** — the graded homomorphism from `K_*ᴹ(F)` into Serre's algebra over the residue field. It yields the specialization and the higher residue, and its reduction modulo `q` is the rigidity isomorphism ([`serreMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Residue.html#Valuation.serreMap)).
- **The simple Milnor transfer** — `N_{a/F} : K_nᴹ(F⟮a⟯) → K_nᴹ(F)`, defined through the residue at infinity. It is what Kato's theorem, the Milnor norm and Suslin reciprocity will be built from ([`simpleTransfer`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Transfer.html#TauCeti.MilnorK.simpleTransfer)).
- **The finite-rank Steinberg symbol** — `{u, v}_n = [h_{01}(u), h_{02}(v)]` in `Stₙ(R)`. With its index independence, bimultiplicativity and stabilization, it is the generator set for Steinberg's theorem ([`symbol`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Monomial/Symbol.html#TauCeti.IndexedSteinbergGroup.symbol)).

### Roadmap coverage

- **Done:** Layers 0 and 5.
- **Layer 2 (partial):** §2.1 and the conditional finite-rank centrality of §2.3 are in. The whole stable centre (§2.2) is missing.
- **Layer 3 (partial):** the §3.2 splitting is in. The normalized-lift API of §3.1 is not established, and the §3.3 calibration has not started.
- **Layer 6 (partial):** it has the star product, the stable symbol, the monomial subgroup and its central kernel, the finite-rank symbol (§6.12), and `T_n ≃ U_n` (§6.14). The lexicographic coordinates of §6.14 are not stated as such. Symbol generation and the field Bruhat results (§§6.13, 6.15–6.18) are missing.
- **Layer 9 (partial):** everything except three items is in, including rigidity (§9.17, under a henselian hypothesis) and the Milnor-level form of §9.5. Still missing are the classical-`K₂` form of §9.5, which waits on Layer 7, and the characterization in §9.6.
- **Layer 10 (partial):** §§10.1–10.5 are in, along with the transfer and Weil's formula of §10.6, the degree formula of §10.9, and supporting work toward §§10.11, 10.15–10.17 and 10.32. The degree-one norm, the projection formula, Kato's theorem and everything downstream are missing.
- **Layer 11 (partial):** only the total residue of §11.4 is in.
- **Layer 13 (partial):** the presentation groups, the lift-change sequence and relative `K₂` (§13.7) are in. The relative exact sequence and relative symbols are missing.
- **Untouched:** Layers 1, 4, 7, 8 and 12.

## The frontier

- **Degree-one norm and the projection formula** — show that `N_{a/F}` is the field norm on units (§10.7) and satisfies `N(res x · y) = x · N(y)` (§10.8). With these, Weil's formula becomes the degree-two tame-symbol reciprocity on `ℙ¹` (§10.10).
- **Steinberg's generation theorem** — the finite-rank symbols and `T_n ≃ U_n` are now available. What remains is the word reduction `W_n/H_n ≃ S_n` and the proof that `C_n` is generated by symbols (§6.13). The field Bruhat results (§§6.15–6.16) follow and feed Layer 7.
- **Kato's theorem** — show that the simple transfers are independent of the generator, giving the Milnor norm of a finite extension (§§10.11–10.24). This is the main prerequisite for Suslin reciprocity (§10.29).
- **The tame symbol's characterization** — characterize the normalized tame symbol (§9.6). The classical-`K₂` form of §9.5 waits on Layer 7.
- **Relative `K₂` and Dennis–Stein symbols** — prove the relative exact sequence and construct relative symbols (§13.7), then build Dennis–Stein symbols as Steinberg words (§§13.1–13.2).
