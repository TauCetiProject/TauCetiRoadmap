<!--tauceti-status:v1 {"roadmap":"ModularSymbolsPadicLFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Hecke commutation and equivariance of delta, the involution and signs, Manin presentation, level Gamma1(N), period symbol, Eichler-Shimura, Drinfeld-Manin","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a93be394de215e5eb1e10b013ad6f31aebd0bca5b5b47dde2f60edc0d39b2839","roadmap":"ModularSymbolsPadicLFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ModularSymbolsPadicLFunctions

This file documents the status of the ModularSymbolsPadicLFunctions roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. Most of the algebra through §0.4 is done: Hom-side modular symbols, boundary and Eisenstein symbols, the boundary exact sequence, parabolic cohomology as the quotient by Eisenstein symbols, and the Γ₀(N) Hecke operators. The Hecke compatibilities, the involution at infinity, level Γ₁(N), and the period symbol leading to Eichler–Shimura have not begun, and neither have Layers 1–4.

### Named results

- **Modular symbols modulo Eisenstein symbols are parabolic cohomology** — for every subgroup Γ ≤ SL₂(ℤ) and every coefficient module V, the connecting map δ induces Symb_Γ(V)/Eis_Γ(V) ≅ H¹_par(Γ, V), integrally and with no invertibility hypothesis ([`symbQuotEisEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Parabolic.html#TauCeti.ModularSymbol.symbQuotEisEquiv)). It is not yet shown to respect the Hecke operators.
- **The boundary exact sequence** — 0 → V^Γ → BSymb_Γ(V) → Symb_Γ(V) → H¹(Γ, V) → ⊕ H¹(Γ_c, V) is exact. At the symbols, the kernel of δ is the Eisenstein symbols ([`ker_toH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Cohomology.html#TauCeti.ModularSymbol.ker_toH1)). At H¹, a class comes from a symbol exactly when it dies on every cusp stabiliser ([`mem_range_toH1_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Cohomology.html#TauCeti.ModularSymbol.mem_range_toH1_iff)).
- **Double-coset Hecke operators preserve modular symbols** — if a finite family in Σ₀(N) has right cosets that partition ΓgΓ, then φ ↦ Σᵢ φ|δᵢ maps Symb_Γ(V) to itself, independently of the representatives ([`slashSum_mem_symb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Hecke.html#TauCeti.ModularSymbol.slashSum_mem_symb)). As a result, T_p and U_q preserve the Γ₀(N)-symbols ([`heckeT_mem_symb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Hecke.html#TauCeti.ModularSymbol.heckeT_mem_symb)).
- **Symbols are determined on unimodular divisors** — a modular symbol is fixed by its values on {t0} − {t∞} for t running over a set that meets every right coset of Γ, a consequence of Manin's spanning lemma ([`eq_of_forall_unimodularDivisor_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Basic.html#TauCeti.ModularSymbol.eq_of_forall_unimodularDivisor_eq)).

### Notable definitions and infrastructure

- **Hom-side modular symbols** Symb_Γ(V) = Hom_{ℤ[Γ]}(Δ₀, V) ([`symb`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Basic.html#TauCeti.ModularSymbol.symb)). This is the object every later layer works with: eigensymbols, period lines and, after a change of coefficients, overconvergent symbols.
- **Parabolic cohomology** ([`parabolicH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularSymbols/Hom/Parabolic.html#TauCeti.ModularSymbol.parabolicH1)) as a submodule of H¹ cut out by the cusp stabilisers. It is the target of Eichler–Shimura, and enough orbit and conjugation API is in place to check the defining condition at one cusp per orbit.
- **The Hecke monoid Σ₀(N)** ([`Sigma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GL2/Sigma0.html#HeckeRing.GL2.Sigma0)) with its injective map to GL₂(ℚ), and the slash action it carries on symbols. These make Hecke operators available for any coefficient action of Σ₀(N) that extends the Γ-action. Pollack–Stevens' distribution coefficients in Layer 2 need exactly this.

### Roadmap coverage

Layer 0 is partial. In §0.1, the Hecke monoid and its map to GL₂(ℚ) are done. Neither the free-group-algebra lemma nor the V_k coefficient interface is established here. In §0.2, oriented divisors and Symb_Γ(V), with membership, unimodular extensionality and monotonicity in Γ, are done. Manin's presentation of Δ₀ (the kernel), the coset description and the fundamental-domain criterion are not. In §0.3, the slash, the action predicate and T_p and U_q with preservation are done. Commutation, the involution ι and the plus/minus decomposition are not. In §0.4, boundary symbols, δ, the exact sequence, H¹_par and the quotient isomorphism are done. The cohomological Hecke adapter, Hecke stability of Eis and H¹_par, the orbit decomposition of BSymb, flat base change and descent are not. Nothing has landed for §§0.5–0.8 (level Γ₁(N), duality, the period symbol and Eichler–Shimura, Drinfeld–Manin). Layers 1–4 are untouched.

## The frontier

- **Hecke commutation on Γ₀(N)-symbols** — prove T_ℓT_m = T_mT_ℓ and that U_q commutes with T_ℓ on symbols. The README routes this through the commutative Γ₀(N) Hecke ring that Tau Ceti already pins.
- **Hecke-equivariant parabolic comparison** — show that Eis_Γ(V) is Hecke-stable and that δ(φ|T) = δ(φ)|T, which upgrades the quotient isomorphism to a Hecke isomorphism. This needs the cohomological Hecke adapter, which rests on ArithmeticLocallySymmetricSpaces §ALS.3.1.
- **The involution at infinity and signs** — define ι = diag(−1, 1) on symbols and prove the plus/minus splitting once 2 is invertible. Signed eigenlines in Layer 1 depend on it.
- **Manin's presentation and the coset criterion** — identify the kernel of g ↦ {g0} − {g∞}. This is what makes the README's Γ₀(11) checks (rank 3, the T₂ characteristic polynomial) provable.
- **Level Γ₁(N) and the period symbol** — diamond operators, character decomposition and the period symbol ψ_f, leading to the Eichler–Shimura isomorphism, which is the layer's summit.
