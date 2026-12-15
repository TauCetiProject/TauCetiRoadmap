<!--tauceti-status:v1 {"roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Zink ring and D_R, PD log coordinates and relative frame, the comparison j, Cartier-dual and base-changed displays, and the anti-equivalence with p-divisible groups","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"b90a3ffc5edcb066cabbf7be44411fc9759395b459e12cf20be45a62e060113b","roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII

This file documents the status of the FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. Over an arbitrary frame, the module algebra now runs as far as displays: normal pairs, the invariant tilde module, strict base change, and displays with their Frobenius description. The Zink ring and the Dieudonné frame D_R, the comparison map j, base change of displays, everything involving p-divisible groups, and all of Layers 1–6 have not started.

### Named results

- **Strict base change of tilde modules** — along a strict frame homomorphism, the comparison maps S′ ⊗ τ(P) → τ(S′ ⊗ P) form a natural isomorphism of functors on normal pairs, where the base-changed pair uses the extended filtration. These maps are compatible with composites and trivial for the identity ([`TauCeti.DisplayFrame.Hom.tildeBaseChangeIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/BaseChange.html#TauCeti.DisplayFrame.Hom.tildeBaseChangeIso), [`TauCeti.DisplayFrame.Hom.tildeBaseChange_comp`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/BaseChange.html#TauCeti.DisplayFrame.Hom.tildeBaseChange_comp)).
- **Displays as Frobenius data** — a display is the same as φ-semilinear maps Φ: M → M and Φ₁: M₁ → M with Φ₁(a·y) = φ₁(a)Φ(y), provided the image of Φ₁ generates M ([`TauCeti.DisplayFrame.Display.ofDivFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.Display.ofDivFrobenius), [`TauCeti.DisplayFrame.Display.ofDivFrobenius_divFrobenius_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.Display.ofDivFrobenius_divFrobenius_frobenius)).
- **The display-morphism criterion** — a map of normal pairs commutes with Ψ exactly when it commutes with the divided Frobenius, and an invertible such map is a display isomorphism ([`TauCeti.DisplayFrame.Display.comp_tildeEquiv_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.Display.comp_tildeEquiv_eq_iff), [`TauCeti.DisplayFrame.Display.instReflectsIsomorphismsNormalPairForget`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.Display.instReflectsIsomorphismsNormalPairForget)).
- **The four-block formula** — in normal coordinates, a map of normal pairs with blocks [[A, B], [C, D]] induces [[φ(A), θφ(B)], [φ₁(C), φ(D)]] on tilde modules, for an arbitrary frame constant θ ([`TauCeti.DisplayFrame.Tilde.toMatrix_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde.toMatrix_map)).
- **Existence of normal decompositions** — if the frame ideal lies in the Jacobson radical and M is finite free, the preimage of a summand of M/IM splits as L ⊕ IT inside M = L ⊕ T ([`Submodule.exists_normalDecomposition_comap_mkQ`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.exists_normalDecomposition_comap_mkQ)).

### Notable definitions and infrastructure

- **Display frames.** [`TauCeti.DisplayFrame`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame) allows any frame constant, as the p = 2 Dieudonné frame will need. Its examples so far, the Witt frame of a perfect ring and the Breuil–Kisin frame W(R)⟦u⟧, all have θ = p.
- **The tilde module.** [`TauCeti.DisplayFrame.Tilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde) is defined by generators and relations, so it needs no chosen splitting. This is why the coordinate-change coherences of §§0.8–0.9 carry no data and the base-change maps are easy to write down.
- **Displays.** [`TauCeti.DisplayFrame.Display`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.Display) is a normal pair with an isomorphism Ψ from its tilde module. Displays form a category that is equivalent on morphisms to windows. Every frame carries an [étale display](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.etaleDisplay) and a [multiplicative display](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display.html#TauCeti.DisplayFrame.multiplicativeDisplay), which have the shapes §0.13 assigns to ℚ_p/ℤ_p and μ_{p^∞}.

### Roadmap coverage

Layer 0 is partial. §§0.6, 0.8 and 0.9 are done. §0.3 is done except for the Dieudonné frame D_R, which needs the Zink ring of §0.1. §0.11 is done over an arbitrary frame except for the Cartier-dual display, and it has no instance over D_R yet. §§0.10 and 0.12 are open. §§0.1, 0.2, 0.4, 0.5, 0.7 and 0.13 are untouched. Layers 1–6 are untouched.

## The frontier

- **Base change of displays (§0.12).** Both of its inputs, strict base change of tilde modules and displays, are now in place. It remains to transport Ψ along the inverse comparison isomorphism and to derive functoriality and the cocycle from the existing composite and identity compatibilities.
- **Comparison with Frobenius pullback (§0.10).** The natural map j from the tilde module to φ*M, with normal matrix diag(1, θ), is still missing, together with its isomorphism after inverting θ and its injectivity when θ is a non-zero-divisor. Displays were built without it.
- **The Cartier-dual display (§0.11).** This is the remaining §0.11 item. It requires the contravariant normalization and the Tate pairing.
- **The Zink ring Ŵ(R) and the frame D_R (§§0.1, 0.3).** Nothing has started on the ring. It blocks D_R with its p = 2 constant 2 − [4], Dieudonné displays proper, and the relative PD frame of §§0.4 and 0.7.
- **Displays and p-divisible groups (§0.13, with §§0.2 and 0.5).** These cannot be stated yet. The README notes that Mathlib and Tau Ceti have no p-divisible groups, so this work waits on the first part of this roadmap.
