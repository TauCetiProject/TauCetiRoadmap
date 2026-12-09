<!--tauceti-status:v1 {"roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Zink ring and frame D_R, PD log coordinates, comparison j and strict base change of tilde modules, displays, and the anti-equivalence with p-divisible groups","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2c3968ff40e9554eb347bc12c7907beb44ebdcc7f2dfde1287941c063ce96549","roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII

This file documents the status of the FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. Its frame-and-module algebra stands: display frames apart from the Dieudonné frame over the Zink ring (§0.3), normal pairs (§0.6) and the invariant tilde module (§0.8). The Zink ring, the comparison and base-change maps for tilde modules, displays, their relation to p-divisible groups, and all of Layers 1–6 have not started.

### Named results

- **The four-block formula** — in normal coordinates, a map of normal pairs with blocks [[A, B], [C, D]] induces [[φ(A), θφ(B)], [φ₁(C), φ(D)]] on tilde modules, at an arbitrary frame constant θ ([`TauCeti.DisplayFrame.Tilde.toMatrix_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde.toMatrix_map)).
- **Normal coordinates for the tilde module** — for M = L ⊕ T with M₁ = L ⊕ IT, the tilde module is φ*L × φ*T, so it is free of the rank of M ([`TauCeti.DisplayFrame.tildeEquivProd`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.tildeEquivProd), [`TauCeti.DisplayFrame.finrank_tilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.finrank_tilde)).
- **Existence of normal decompositions** — if the frame ideal lies in the Jacobson radical and M is finite free, the preimage of a summand of M/IM splits as L ⊕ IT inside M = L ⊕ T ([`Submodule.exists_normalDecomposition_comap_mkQ`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.exists_normalDecomposition_comap_mkQ)).
- **The block criterion** — a linear map preserves the distinguished submodules exactly when its L → T′ block has entries in I ([`Submodule.NormalDecomposition.le_comap_iff_toMatrix_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.NormalDecomposition.le_comap_iff_toMatrix_mem)).
- **Uniqueness of the frame constant** — every frame has exactly one θ with φ = θφ₁ on its ideal, and strict homomorphisms preserve it ([`TauCeti.DisplayFrame.exists_unique_constant`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame.exists_unique_constant)).

### Notable definitions and infrastructure

- **Display frames and their standard examples.** [`TauCeti.DisplayFrame`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame) allows any frame constant, as the roadmap needs for p = 2. A Frobenius lift yields the Witt frame of a perfect ring and the Breuil–Kisin frame [`TauCeti.DisplayFrame.wittVectorPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/FrobeniusLift.html#TauCeti.DisplayFrame.wittVectorPowerSeries) W(R)⟦u⟧. Every example built so far has θ = p.
- **Normal pairs.** [`TauCeti.NormalPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#TauCeti.NormalPair) is a module with a submodule that admits a normal decomposition. Its morphisms are the linear maps that preserve the submodule, so no splitting is part of the data.
- **The tilde module.** [`TauCeti.DisplayFrame.Tilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.Tilde) is defined by generators [x]₁ and [y] subject to [a·y]₁ = φ₁(a)[y], so it is invariant by construction. It forms a [functor on normal pairs](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Tilde.html#TauCeti.DisplayFrame.tildeFunctor). A display will be a normal pair together with an isomorphism from this module.

### Roadmap coverage

Layer 0 is partial. In §0.3, the frame axioms, the frame constant, strict maps, the residue functor and the power-series frame are done. The Dieudonné frame D_R is missing because it needs the Zink ring of §0.1. §0.6 appears complete as far as the declarations show. §0.8 is done in substance: the invariant functor, normal coordinates, the four-block formula, and freeness of the right rank. It has no separate coordinate-change isomorphisms, but the invariant definition makes them carry no data. §§0.1, 0.2, 0.4, 0.5, 0.7 and 0.9–0.13 are untouched. Layers 1–6 are untouched.

## The frontier

- **Comparison with Frobenius pullback (§0.10).** All the inputs are now in place. What remains is the natural map j from the tilde module to φ*M with normal matrix diag(1, θ), which becomes an isomorphism after inverting θ and is injective when θ is a non-zero-divisor.
- **Strict base change of tilde modules (§0.9).** The canonical map τ_F(P) ⊗ S′ → τ_{F′}(P ⊗ S′) should be shown to be an isomorphism along strict frame maps, using the extended filtration. The generators-and-relations definition should make the map easy to write down.
- **Contravariant Dieudonné displays (§§0.11–0.12).** These need §0.10 and then §0.9. Base change of displays transports Ψ along the §0.9 isomorphism.
- **The Zink ring Ŵ(R) and the frame D_R (§§0.1, 0.3).** Nothing has started on the ring. It blocks D_R, whose constant at p = 2 is 2 − [4] rather than p and therefore falls outside the Frobenius-lift construction. It also blocks the relative PD frame of §§0.4 and 0.7.
- **Displays and p-divisible groups (§0.13, with §§0.2 and 0.5).** These cannot be stated yet: the README notes that Mathlib and Tau Ceti have no p-divisible groups, so they wait on the first part of this roadmap.
