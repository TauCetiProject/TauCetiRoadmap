<!--tauceti-status:v1 {"roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Zink ring and D_R, PD log coordinates and relative frame, Cartier-dual display, residual marking, perfect-ring Dieudonné theory, and the anti-equivalence with p-divisible groups","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4614850a531a68f699311a9ad2211618248f5db3121d17fd0b352c126831f3ab","roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII

This file documents the status of the FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has started. Over an arbitrary frame, the display algebra is now complete up to duality: normal pairs, the tilde module, strict base change, the comparison with Frobenius pullback, displays, and base change of displays. Three things have not started: the Zink ring Ŵ(R) with its Dieudonné frame D_R, the comparison with p-divisible groups, and all of Layers 1–6.

### Named results

- **Base change of displays** — a strict frame homomorphism induces [a functor on displays](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/BaseChange.html#TauCeti.DisplayFrame.Display.baseChangeFunctor) over base change of normal pairs. It is coherent: [composites](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/BaseChange.html#TauCeti.DisplayFrame.Display.baseChangeComp) and [the identity](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/BaseChange.html#TauCeti.DisplayFrame.Display.baseChangeId) behave as expected up to natural isomorphism.
- **Strict base change of tilde modules** — along a strict frame homomorphism, the comparison maps S′ ⊗ τ(P) → τ(S′ ⊗ P) form [a natural isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/BaseChange.html#TauCeti.DisplayFrame.Hom.tildeBaseChangeIso). The base-changed pair uses the extended filtration, so no flatness is assumed.
- **The comparison with Frobenius pullback** — the [natural map j: τM₁ → φ*M](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.tildeToFrobeniusPullback) has normal matrix diag(1, θ). It becomes [an isomorphism after inverting θ](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde.isLocalizedModuleMap_toFrobeniusPullback_bijective) and is [injective when θ is a non-zero-divisor](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.NormalPair.toFrobeniusPullback_injective).
- **Displays as Frobenius data** — a display is the same as φ-semilinear maps Φ and Φ₁ with Φ₁(a·y) = φ₁(a)Φ(y), provided the image of Φ₁ generates M ([`TauCeti.DisplayFrame.Display.ofDivFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/Basic.html#TauCeti.DisplayFrame.Display.ofDivFrobenius)).
- **The four-block formula** — a map of normal pairs with blocks [[A, B], [C, D]] induces [[φ(A), θφ(B)], [φ₁(C), φ(D)]] on tilde modules, for an arbitrary frame constant θ ([`TauCeti.DisplayFrame.Tilde.toMatrix_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde.toMatrix_map)).

### Notable definitions and infrastructure

- **Display frames.** [`TauCeti.DisplayFrame`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame) allows any frame constant, which the p = 2 Dieudonné frame will need. Its examples so far, the Witt frame of a perfect ring and the Breuil–Kisin frame W(R)⟦u⟧, all have θ = p.
- **The tilde module.** [`TauCeti.DisplayFrame.Tilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde) is defined by generators and relations, so it needs no chosen splitting. As a result, the coordinate-change coherences carry no data, and base-change checks reduce to generators.
- **Displays.** [`TauCeti.DisplayFrame.Display`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/Basic.html#TauCeti.DisplayFrame.Display) is a normal pair with an isomorphism Ψ from its tilde module. Displays form a category that matches windows. Every frame carries an étale display and a multiplicative display, which have the shapes §0.13 assigns to ℚ_p/ℤ_p and μ_{p^∞}.

### Roadmap coverage

Layer 0 is partial.

- **Done:** §§0.6, 0.8, 0.9 and 0.10.
- **§0.3:** done except for the Dieudonné frame D_R.
- **§0.11:** done over an arbitrary frame except for the Cartier-dual display.
- **§0.12:** done over arbitrary strict frame maps except for the marked residual display and the Zink-frame instance.
- **§0.2:** the tree has a category of [Dieudonné modules over a perfect ring](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dieudonne/Module.html#TauCeti.DieudonneModule), but not the anti-equivalence with p-divisible groups.
- **Untouched:** §§0.1, 0.4, 0.5, 0.7 and 0.13.

Layers 1–6 are untouched.

## The frontier

- **The Zink ring Ŵ(R) and the frame D_R (§§0.1, 0.3).** Nothing has started on the ring. It blocks three things: D_R with its p = 2 constant 2 − [4], the relative frame of §§0.4 and 0.7, and the D_R evaluation of every display construction above.
- **The remainder of §0.12.** Two pieces are left: the marked residual display obtained by reduction to k, and base change along the Zink-frame maps induced by R → R′. Both wait on D_R.
- **The Cartier-dual display (§0.11).** A [dual window](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.dual) with biduality already exists for windows over O-frames. It remains to transport it to displays in the contravariant normalization with the standard Tate pairing.
- **Perfect-ring Dieudonné theory (§§0.2, 0.5).** Dieudonné modules exist as objects. Still missing: the finite-projective FV = VF = p condition, the height-one shtuka comparison, and Gabber's anti-equivalence with p-divisible groups.
- **Displays and p-divisible groups (§0.13).** The README says Tau Ceti has no p-divisible groups. That is now out of date: the tree defines [Barsotti–Tate groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/BarsottiTate/Basic.html#TauCeti.AlgebraicGeometry.BarsottiTate). The Dieudonné display functor and the anti-equivalence still need §§0.1–0.3 first.
