<!--tauceti-status:v1 {"roadmap":"ModularSymbolsPadicLFunctions","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Manin presentation, Hecke equivariance of delta, diamond-Hecke commutation, Gamma1(N) Hecke ops and characters, duality, period symbol, Eichler-Shimura, Drinfeld-Manin","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b495db0239ece8bb4ef1efaa7c2cb08dc3025ce35236adcfca886fc16644331d","roadmap":"ModularSymbolsPadicLFunctions","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: ModularSymbolsPadicLFunctions

This file documents the status of the ModularSymbolsPadicLFunctions roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. Symbols, the Γ₀(N) Hecke operators with their commutation, the involution at infinity and signs, and the integral parabolic comparison are done, and level Γ₁(N) has begun with diamond operators. Manin's presentation, Hecke equivariance of δ, the Γ₁(N) Hecke and character theory, and the road to Eichler–Shimura are still open. Layers 1–4 have not begun.

### Named results

- **Modular symbols modulo Eisenstein symbols are parabolic cohomology** — for every Γ ≤ SL₂(ℤ) and every coefficient module V, the connecting map δ induces Symb_Γ(V)/Eis_Γ(V) ≅ H¹_par(Γ, V), integrally ([`symbQuotEisEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Parabolic.html#TauCeti.ModularSymbol.symbQuotEisEquiv)). It is not yet shown to respect the Hecke operators.
- **The boundary exact sequence** — 0 → V^Γ → BSymb_Γ(V) → Symb_Γ(V) → H¹(Γ, V) → ⊕ H¹(Γ_c, V) is exact. In particular, the kernel of δ is the Eisenstein symbols ([`ker_toH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Cohomology.html#TauCeti.ModularSymbol.ker_toH1)).
- **The Γ₀(N) Hecke operators commute** — T_p and T_q commute on Symb_{Γ₀(N)}(V) for all primes p and q ([`commute_heckeTSymb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Hecke.html#TauCeti.ModularSymbol.commute_heckeTSymb)). U_q commutes with both kinds of operator, and the U-operators are multiplicative in the level.
- **The plus/minus decomposition** — when 2 is a unit, the symbols of a subgroup of Γ₀(N) that is stable under ι split as the direct sum of the ±1-eigenspaces of the involution at infinity ([`isCompl_eigenspace_iotaSymb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Involution.html#TauCeti.ModularSymbol.isCompl_eigenspace_iotaSymb)). The involution commutes with T_p and U_q, so the splitting is Hecke-stable.
- **Descent of modular symbols** — if Γ normalises Γ′, a Γ′-symbol is a Γ-symbol exactly when Γ fixes it, with no index inverted ([`coe_mem_symb_iff_forall_symbNormalizerRep_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Diamond.html#TauCeti.ModularSymbol.coe_mem_symb_iff_forall_symbNormalizerRep_eq)). At level N this says that the diamond-fixed Γ₁(N)-symbols are the Γ₀(N)-symbols.

### Notable definitions and infrastructure

- **Hom-side modular symbols** Symb_Γ(V) = Hom_{ℤ[Γ]}(Δ₀, V) ([`symb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Basic.html#TauCeti.ModularSymbol.symb)). Every later layer works with this object, together with the Hecke monoid Σ₀(N) and its slash action, which now contains ι.
- **The coefficient modules V_k(R)** with the right action (P|γ)(X, Y) = P(dX − cY, −bX + aY) of integral matrices ([`vkSlashRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Coefficients.html#TauCeti.ModularSymbol.vkSlashRep)). This action is matched with Tau Ceti's binary-form action. It is the coefficient module that the period symbol ψ_f and Eichler–Shimura take values in.
- **Diamond operators** on Γ₁(N)-symbols and on boundary symbols ([`diamondSymb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Diamond.html#TauCeti.ModularSymbol.diamondSymb)). They preserve Eisenstein symbols and are compatible with restriction, and they are the starting point for character spaces.

### Roadmap coverage

Layer 0 is partial. §0.1 is done except the free-group-algebra lemma: the Hecke monoid and the V_k interface are in place. In §0.2, symbols and unimodular extensionality are done, but Manin's presentation, the coset description and the fundamental-domain criterion are not. §0.3 is done: the Hecke operators with their commutation, ι, and the Hecke-stable plus/minus splitting. Its Γ₀(11) characteristic-polynomial checks wait on Manin's presentation. In §0.4, the boundary sequence, H¹_par, the quotient isomorphism and integral symbol descent are done. Still missing there are the cohomological Hecke adapter, Hecke and ι stability of Eis and H¹_par, the orbit decomposition of BSymb, flat base change and cohomological descent. In §0.5, diamond operators exist, with diamond stability of Eis and the identification of their fixed symbols. Their commutation with T_ℓ, U_q and ι, the Γ₁(N) Hecke operators, character spaces, the character decomposition and flat base change are not done. Nothing has landed for §§0.6–0.8. Layers 1–4 are untouched.

## The frontier

- **Hecke-equivariant parabolic comparison** — prove that Eis_Γ(V) is stable under T_ℓ, U_q and ι and that δ(φ|T) = δ(φ)|T, which makes the quotient isomorphism a Hecke isomorphism. This needs the cohomological Hecke adapter, which rests on ArithmeticLocallySymmetricSpaces §ALS.3.1.
- **Finish the diamond theory at Γ₁(N)** — show that ⟨d⟩ commutes with T_ℓ, U_q and ι. After that come the Γ₁(N) Hecke operators with the σ_ℓ·diag(ℓ, 1) term, and the character spaces Symb_{Γ₁(N)}(V)[ε].
- **Manin's presentation and the coset criterion** — identify the kernel of g ↦ {g0} − {g∞}. This unlocks the README's Γ₀(11) checks (rank 3, the T₂ characteristic polynomial) and flat base change.
- **The V_k–Sym^k pairing and the period symbol** — §0.6's invariant pairing and the period symbol ψ_f can now be stated on the V_k coefficients. They lead to the Eichler–Shimura isomorphism, which is the layer's summit.
