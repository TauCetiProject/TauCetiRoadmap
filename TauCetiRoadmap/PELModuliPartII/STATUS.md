<!--tauceti-status:v1 {"roadmap":"PELModuliPartII","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Witt O-frame (V, I_O), O-display equivalence, polarizations and relative duals of strict modules, Lubin–Tate frames, f-O-displays; §§0.2–0.7 not begun","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"117eb606a239a461044e549500bd87cbc290f6223690598e95d249aff2fdda7b","roadmap":"PELModuliPartII","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: PELModuliPartII

This file documents the status of the PELModuliPartII roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun, and it is partial. Ahsendorf–Cheng–Zink's abstract O-frames, their windows and now dual windows with biduality are in place. No strict formal O-module, O-display equivalence, moduli functor, global datum, integral model or compactification has been built, and Layers 1–10 are untouched.

### Named results

- **Biduality of windows**: evaluation P → P^∨∨ is a [homomorphism of windows](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.toDualDual) onto the double dual, with an [inverse homomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.ofDualDual). This is the window-level form of the biduality κ_X that §0.1 asks of the relative dual.
- **Base change detected by stalk ranks**: an R-linear map from a finite flat R-module to a finite flat S-module [exhibits the target as a base change](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/Rank/BaseChange.html#IsBaseChange.iff_span_range_eq_top_and_rankAtStalk_eq) exactly when its image spans and the ranks agree at every maximal ideal. A [semilinear version](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/Rank/BaseChange.html#LinearMap.existsUnique_comp_eq_of_rankAtStalk_eq) also holds.

### Notable definitions and infrastructure

- **O-frames and windows.** An [O-frame](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame) lifts the q-power Frobenius modulo π, and its [frame constant](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame.constant) transforms correctly under the [u-homomorphisms](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame.Hom) needed to compare the Witt and Lubin–Tate frames. [Windows](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Window.html#TauCeti.RelativeDisplayFrame.Window) over them are the future O-displays. The project's p-frames are [the case π = q = p](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.DisplayFrame.equivRelativeDisplayFrame).
- **The dual window.** The [dual window](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.dual) on Hom_S(P, S), with filtration {φ : φ(Q) ⊆ I}, turns evaluation into a pairing of windows. It is built from a normal decomposition: the map Ψ that is F₁ on L and F on T has [invertible linearisation](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.existsUnique_comp_normalFrobenius). Polarizations of windows and the relative dual of strict modules will be defined from it.
- **Ramified Witt vectors and their Frobenius.** The ring [W_π(A)](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Basic.html#TauCeti.RamifiedWittVector) and its [Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Frobenius.html#TauCeti.RamifiedWittVector.frobenius), characterised by w_n(Fx) = w_{n+1}(x), exist in the tree. They supply the ring and σ of the Witt O-frame, which still needs V and I_O(R).

### Roadmap coverage

Layer 0 is partial. Within §0.1, abstract O-frames, their constants and u-homomorphisms, windows and their homomorphisms, dual windows and window biduality have landed. Still missing from §0.1 are:

- the Verschiebung, I_O(R) and the Witt O-frame;
- O-displays and their equivalence with strict formal O-modules;
- polarizations, relative duals of biformal modules and the relative crystal;
- Lubin–Tate frames and f-O-displays.

Sections §0.2–§0.7 have not started. That covers representability, principal hermitian modules, Mihatsch's comparison with its corollaries, and the signature conjugation. The tree index has no Rapoport–Zink, Krämer, exotic, RSZ or toroidal-compactification declarations. So Layers 1–5 (local families), Layer 6 (global CM data), Layers 7–8 (integral models), Layer 9 (uniformization) and Layer 10 (compactifications over an imaginary quadratic field) are untouched.

## The frontier

- **The Witt O-frame.** The ring and Frobenius exist as ramified Witt vectors. What remains is the Verschiebung through w_n(Vx) = π·w_{n−1}(x), the relations FV = π and the projection formula, I_O(R) = ker w_0, and the proof that this is an O-frame with constant π when π is nilpotent.
- **Polarizations of windows.** Dual windows and biduality are now available. Next come λ^∨ = −λ and principal polarizations at the window level, which every polarized object in Layers 0–5 needs.
- **O-displays and strict formal O-modules.** This equivalence rests on the supplier contract gap:zink-display-equivalence and on the Ahsendorf–Cheng–Zink passage from displays with strict O-action. It is the main prerequisite for the relative dual X^∨, for §0.3 and for everything after it.
- **Lubin–Tate frames and f-O-displays.** These are the totally ramified and unramified coefficient changes of §0.1, including the duality clause that needs the unit ε. Mihatsch's comparison in §0.4 is built from them.
- **Representability of framed functors (§0.2).** This means representing the RZ96 framed functors and cutting out the relative unitary conditions through the relative dual. Layers 1, 2, 3 and 5 depend on it.
