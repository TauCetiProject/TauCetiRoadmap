<!--tauceti-status:v1 {"roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Zink ring Ŵ(R) beyond its decaying ideal, D_R, PD log coordinates and relative frame, Cartier-dual display, residual marking, and the anti-equivalences","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4614850a531a68f699311a9ad2211618248f5db3121d17fd0b352c126831f3ab","roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII

This file documents the status of the FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has started. Over an arbitrary frame, the display algebra is complete up to duality: normal pairs, the tilde module, strict base change, the comparison with Frobenius pullback, displays, and base change of displays. The Zink ring Ŵ(R) has begun with its decaying-coordinate ideal, but the ring, its Dieudonné frame D_R and the comparison with p-divisible groups have not landed. Layers 1–6 have not begun.

### Named results

- **Base change of displays.** A strict frame homomorphism induces [a functor on displays](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/BaseChange.html#TauCeti.DisplayFrame.Display.baseChangeFunctor) over base change of normal pairs. It is coherent: [composites](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/BaseChange.html#TauCeti.DisplayFrame.Display.baseChangeComp) and [the identity](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/BaseChange.html#TauCeti.DisplayFrame.Display.baseChangeId) behave as expected up to natural isomorphism.
- **Strict base change of tilde modules.** Along a strict frame homomorphism, the comparison maps S′ ⊗ τ(P) → τ(S′ ⊗ P) form [a natural isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/BaseChange.html#TauCeti.DisplayFrame.Hom.tildeBaseChangeIso). The base-changed pair uses the extended filtration, so no flatness is assumed.
- **The comparison with Frobenius pullback.** The [natural map j: τM₁ → φ*M](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.tildeToFrobeniusPullback) has normal matrix diag(1, θ). It becomes [an isomorphism after inverting θ](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde.isLocalizedModuleMap_toFrobeniusPullback_bijective) and is [injective when θ is a non-zero-divisor](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.NormalPair.toFrobeniusPullback_injective).
- **The four-block formula.** A map of normal pairs with blocks [[A, B], [C, D]] induces [[φ(A), θφ(B)], [φ₁(C), φ(D)]] on [tilde modules](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde), for an arbitrary frame constant θ ([`TauCeti.DisplayFrame.Tilde.toMatrix_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde.toMatrix_map)). The tilde module is defined by generators and relations, so no decomposition is chosen.
- **Isobaricity of the Witt structure polynomials.** Give the j-th coordinate weight p^j. Then the n-th Witt structure polynomial of a weighted-homogeneous Φ of weight d is weighted homogeneous of weight d·pⁿ ([`WittVector.isWeightedHomogeneous_wittStructureInt`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Isobaric.html#WittVector.isWeightedHomogeneous_wittStructureInt)). This is the input that lets coordinate decay survive Witt arithmetic.

### Notable definitions and infrastructure

- **Display frames.** [`TauCeti.DisplayFrame`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame) allows any frame constant, which the p = 2 Dieudonné frame will need. Its examples so far, the perfect Witt frame and the Breuil–Kisin frame, have θ = p.
- **Displays.** [`TauCeti.DisplayFrame.Display`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Display/Basic.html#TauCeti.DisplayFrame.Display) is a normal pair with an isomorphism Ψ from its tilde module. Equivalently, it is Frobenius data Φ, Φ₁ whose image generates. Displays form a category that matches windows. Every frame carries an étale display and a multiplicative display, which have the shapes §0.13 assigns to ℚ_p/ℤ_p and μ_{p^∞}.
- **Zink's ideal.** [`WittVector.decayingIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ideal/Decaying.html#WittVector.decayingIdeal) is the ideal W^(𝔞) of Witt vectors with coordinates in 𝔞 tending to zero 𝔞-adically. It is stable under Frobenius and Verschiebung, and membership can be tested on the nilpotent quotients R/𝔞^m. Taking 𝔞 = m_R gives the kernel of Ŵ(R) → W(k).

### Roadmap coverage

Layer 0 is partial.

- **Done:** §§0.6, 0.8, 0.9 and 0.10.
- **§0.1:** only the decaying-coordinate ideal exists. The subring Ŵ(R), its splitting W(k) ⊕ Ŵ(m_R), Î_R, the modified Verschiebung ṽ and the inverse-limit description are missing.
- **§0.3:** done except for the Dieudonné frame D_R.
- **§0.11:** done over an arbitrary frame except for the Cartier-dual display.
- **§0.12:** done over arbitrary strict frame maps except for the marked residual display and the Zink-frame instance.
- **§0.2:** the tree has a category of [Dieudonné modules over a perfect ring](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dieudonne/Module.html#TauCeti.DieudonneModule), but not the anti-equivalence with p-divisible groups.
- **Untouched:** §§0.4, 0.5, 0.7 and 0.13.

Layers 1–6 are untouched.

## The frontier

- **The Zink ring Ŵ(R) (§0.1).** With Zink's ideal in place, the subring itself remains: the W(k)-lift together with the decaying kernel, the reduction to W(k), Î_R = ker w₀, the bijection ṽ: Ŵ(R) → Î_R (with Lau's modification at p = 2), and the identification with the limit of Ŵ(R/m_Rⁿ).
- **The Dieudonné frame D_R (§0.3).** This is (Ŵ(R), Î_R, φ, ṽ⁻¹), with constant 2 − [4] at p = 2. It waits on §0.1 and blocks the relative frame of §§0.4 and 0.7 and the D_R evaluation of every display construction above.
- **The remainder of §0.12.** Two pieces are left: the marked residual display obtained by reduction to k, and base change along the Zink-frame maps induced by R → R′. Both wait on D_R.
- **The Cartier-dual display (§0.11).** A [dual window](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.dual) with biduality already exists for windows over O-frames. It remains to transport it to displays in the contravariant normalization with the standard Tate pairing.
- **Perfect-ring Dieudonné theory and p-divisible groups (§§0.2, 0.5, 0.13).** Dieudonné modules exist as objects, and the tree defines [Barsotti–Tate groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/BarsottiTate/Basic.html#TauCeti.AlgebraicGeometry.BarsottiTate), so the README's remark that Tau Ceti has no p-divisible groups is out of date. Still missing are the finite-projective FV = VF = p condition, the height-one shtuka comparison, Gabber's anti-equivalence, and the Dieudonné display functor.
