<!--tauceti-status:v1 {"roadmap":"PELModuliPartII","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Witt O-frame (I_O(R), frame axioms), O-display equivalence, polarizations, relative duals of strict modules, Lubin–Tate frames, f-O-displays; §§0.2–0.7 not begun","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"117eb606a239a461044e549500bd87cbc290f6223690598e95d249aff2fdda7b","roadmap":"PELModuliPartII","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: PELModuliPartII

This file documents the status of the PELModuliPartII roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun, and it is partial. Within §0.1 the abstract theory of O-frames and windows is in place: duals, transposition, biduality with its triangle identity, and base change along strict morphisms. The Witt O-frame, O-displays, strict formal O-modules and polarizations are not built yet. Layers 1–10 are untouched.

### Named results

- **Biduality of windows**: evaluation P → P^∨∨ is a [homomorphism of windows](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.toDualDual) with an [inverse](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.ofDualDual). It is natural in the window and satisfies the [triangle identity](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Transposition.html#TauCeti.RelativeDisplayFrame.Window.Hom.dual_toDualDual_comp_toDualDual), so at the window level it is the duality κ_X that §0.1 asks of the relative dual.
- **Uniqueness of base change**: along a strict frame morphism S → S′, [the base change of a window](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/BaseChange.html#TauCeti.RelativeDisplayFrame.Window.eq_baseChange) is the only window on S′ ⊗ P whose filtration is the extended one and whose divided Frobenius sends 1 ⊗ y to 1 ⊗ F₁y.
- **Uniqueness of the dual window**: the dual is [the only window on P^∨ with filtration Q^∨](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.eq_dual) whose divided Frobenius pairs with F₁ through σ₁.
- **Base change detected by stalk ranks**: an R-linear map from a finite flat R-module to a finite flat S-module [exhibits the target as a base change](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/Rank/BaseChange.html#IsBaseChange.iff_span_range_eq_top_and_rankAtStalk_eq) exactly when its image spans and the ranks agree at every maximal ideal.
- **FV = π and the projection formula**: for the ramified Witt vectors, the [Verschiebung](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Verschiebung.html#TauCeti.RamifiedWittVector.verschiebung) satisfies [F ∘ V = π](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Verschiebung.html#TauCeti.RamifiedWittVector.frobenius_verschiebung) and [V(u · Fy) = Vu · y](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Verschiebung.html#TauCeti.RamifiedWittVector.verschiebung_mul_frobenius). These are the identities the Witt O-frame needs.

### Notable definitions and infrastructure

- **O-frames and windows.** An [O-frame](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame) lifts the q-power Frobenius modulo π, and its [frame constant](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame.constant) transforms correctly under u-homomorphisms. [Windows](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Window.html#TauCeti.RelativeDisplayFrame.Window) over a frame are the future O-displays. Their homomorphisms form [an O-module](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Window.html#TauCeti.RelativeDisplayFrame.Window.Hom.instModule), and windows [base change](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/BaseChange.html#TauCeti.RelativeDisplayFrame.Window.baseChange) along strict morphisms, functorially in homomorphisms. This is the operation the comparisons of Witt, Lubin–Tate and f-O-display frames are built from.
- **The dual window and transposition.** The [dual window](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Dual.html#TauCeti.RelativeDisplayFrame.Window.dual) lives on Hom_S(P, S) with filtration {φ : φ(Q) ⊆ I}. [Transposition](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Transposition.html#TauCeti.RelativeDisplayFrame.Window.Hom.dual) is an [O-linear equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Transposition.html#TauCeti.RelativeDisplayFrame.Window.Hom.dualEquiv) on Hom groups that reverses composition. Duality is therefore a contravariant, O-linear functor on windows, which is exactly the data needed to state λ^∨ = −λ.
- **Ramified Witt vectors with F and V.** The ring [W_π(A)](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Basic.html#TauCeti.RamifiedWittVector), its [Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Frobenius.html#TauCeti.RamifiedWittVector.frobenius) and its Verschiebung, which is natural in the coefficients, together supply the ring, σ and V of the Witt O-frame.

### Roadmap coverage

Layer 0 is partial. In §0.1 the following have landed: abstract O-frames and windows, window homomorphisms as O-modules, dual windows with transposition and biduality (including the triangle identity), base change of windows along strict morphisms, and the Frobenius and Verschiebung of ramified Witt vectors with FV = π and the projection formula. The tree index has no declaration that assembles the Witt O-frame itself. The following are also still missing from §0.1:

- O-displays and their equivalence with strict formal O-modules;
- polarizations, and the relative dual and relative crystal of biformal modules;
- Lubin–Tate frames and f-O-displays;
- compatibility of base change with duals.

Sections §0.2–§0.7 (representability, principal hermitian modules, Mihatsch's comparison, signature conjugation) have not started. The tree index holds no Rapoport–Zink, Krämer, exotic, RSZ or toroidal-compactification declarations for this roadmap, so Layers 1–10 are untouched.

## The frontier

- **The Witt O-frame.** W_O(R), F and V exist, along with FV = π and the projection formula. What remains is to take I_O(R) = V W_O(R) = ker w₀ as the frame ideal with σ̇ = V⁻¹, and to prove that this is an O-frame with constant π when π is nilpotent in R. That proof needs the Jacobson radical condition.
- **Polarizations of windows.** Transposition and the triangle identity are in place, so λ^∨ = −λ and principal polarizations can now be stated at the window level. Every polarized object in Layers 0–5 needs them.
- **Base change commutes with duals.** An isomorphism S′ ⊗ P^∨ ≅ (S′ ⊗ P)^∨ along strict frame morphisms is Mih19 (11.2). The duality compatibilities of the δ and Lubin–Tate equivalences in §0.1 rest on it.
- **O-displays and strict formal O-modules.** This equivalence rests on the supplier contract gap:zink-display-equivalence and on the Ahsendorf–Cheng–Zink passage from displays with strict O-action. It is the main prerequisite for the relative dual X^∨ and for §0.2 onwards.
- **Lubin–Tate frames and f-O-displays.** These are the totally ramified and unramified coefficient changes of §0.1, now expressible as base changes of windows. Mihatsch's comparison in §0.4 is built from them.
