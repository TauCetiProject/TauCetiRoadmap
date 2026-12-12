<!--tauceti-status:v1 {"roadmap":"PELModuliPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Witt O-frame, O-displays and the strict-module equivalence, dual windows, Lubin–Tate frames; §§0.2–0.7 not begun","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"29fd524163c2b4a5dff4be4ad6cbef00f4dbe0a68daaf8531ae8fb574a5c0099","roadmap":"PELModuliPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: PELModuliPartII

This file documents the status of the PELModuliPartII roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just started. Ahsendorf–Cheng–Zink's abstract O-frames and windows from §0.1 are in place, so Layer 0 is partial. No strict formal module, display equivalence, moduli functor, global datum or integral model has been built, and Layers 1–9 are untouched.

### Notable definitions and infrastructure

- **O-frames and their frame constant.** An [O-frame](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame) lifts the q-power Frobenius modulo π, not the p-power one, as §0.1's checks require. The unique [frame constant](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame.constant) θ with σ = θ·σ₁ on the ideal transforms correctly under [u-homomorphisms](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame.Hom). These are the unit-twisted morphisms needed to compare the Witt and Lubin–Tate frames. The existing p-frames are [identified with the case π = q = p](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.DisplayFrame.equivRelativeDisplayFrame), so the two notions do not drift apart.
- **Windows.** A [window](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Window.html#TauCeti.RelativeDisplayFrame.Window) is a finitely generated projective module with a normal decomposition, a Frobenius and a divided Frobenius, and windows come with their homomorphisms. O-displays will be windows over the Witt O-frame.
- **Frames from Frobenius lifts.** The [frame (S, πS, σ, σ₁)](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Relative/Basic.html#TauCeti.RelativeDisplayFrame.ofFrobeniusLift) is built from a Frobenius lift for which π is a non-zero-divisor in the Jacobson radical, and its frame constant is π. It supplies the simplest examples, such as the Witt O-frame over 𝔽_q that §0.1 describes.

### Roadmap coverage

Layer 0 is partial. Of §0.1, only the abstract O-frame, its constant, u-morphisms, windows and window homomorphisms have landed. Still missing from §0.1 are the Witt O-frame, O-displays and their equivalence with strict formal O-modules, dual windows and polarizations, relative crystals, Lubin–Tate frames, and f-O-displays. Sections §0.2–§0.7 (representability, principal hermitian modules, Mihatsch's comparison and its deformation and Grassmannian corollaries, and the signature conjugation) have not started. Layers 1–5 (the local families), Layer 6 (the global CM data), Layers 7–8 (the integral models) and Layer 9 (uniformization) are untouched.

## The frontier

- **The Witt O-frame.** This means defining F, V and I_O(R) on relative O-Witt vectors through the ghost identities, and proving that they form an O-frame with constant π when π is nilpotent. The README takes the ring W_O(R) from VectorBundlesAndIsocrystals Layer 0.
- **Dual windows and polarizations.** This means defining P^∨ and Q^∨ through a normal decomposition, then biduality, and then λ^∨ = −λ. Every polarized object in Layers 0–5 needs these.
- **O-displays and strict formal O-modules.** The equivalence of nilpotent O-displays with strict formal O-modules rests on the supplier contract gap:zink-display-equivalence and on the Ahsendorf–Cheng–Zink passage from displays with strict O-action. It is the main prerequisite for §0.3 and for everything after it.
- **Lubin–Tate frames and f-O-displays.** These are the totally ramified and unramified coefficient changes of §0.1, including the duality clause that needs the unit ε. Mihatsch's comparison in §0.4 is built from them.
- **Representability of framed functors (§0.2).** This means representing the RZ96 framed functors and cutting out the relative unitary conditions. It needs the relative dual above, and Layers 1, 2, 3 and 5 depend on it.
