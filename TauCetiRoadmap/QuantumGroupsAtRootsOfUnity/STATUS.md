<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"level-ℓ pairing, W_ℓ and dot action, alcove finiteness and unique orbit representatives, several simple factors, quantum Weyl dimension","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"5ea7f85974e9c706389c1a1fdf729136057fec70a4062e025ff53d2b6d3ecaaa","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the alcove combinatorics, has begun, and it is partial. The level-`ℓ` alcove and its main properties are proved for a single base. The level pairing, the affine Weyl group `W_ℓ` and the quantum Weyl dimension are still missing. Layers 1–10 are untouched: there is not yet a category of type-1 modules, a braiding, tilting modules or a semisimplification.

### Named results

- **Sawin's bound as alcove membership.** Zero lies in the level-`ℓ` alcove exactly when `ℓ ≥ m h^∨` (if the lacing number `m` divides `ℓ`) or `ℓ ≥ h` (otherwise). This is the form in which the roadmap uses Sawin's bound ([`zero_mem_levelAlcove_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.zero_mem_levelAlcove_iff)).
- **The alcove at integer level.** If `ℓ = m(k + h^∨)`, the alcove is the set of dominant integral weights with `⟨λ, θ^∨⟩ ≤ k`, the familiar level-`k` description ([`levelAlcove_eq_setOf_coroot'_highestRoot_le`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.levelAlcove_eq_setOf_coroot'_highestRoot_le)).
- **Stability under `−w₀`.** The alcove is closed under the opposition involution, which will make it closed under duals ([`neg_longestElement_smul_mem_levelAlcove`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.neg_longestElement_smul_mem_levelAlcove)).
- **The rank-one alcove.** With one simple root `α`, the alcove is the set of weights with `⟨λ, α^∨⟩` a natural number at most `ℓ − 2`. This is the `SL₂` check of 0.3 ([`levelAlcove_eq_of_support_eq_singleton`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.levelAlcove_eq_of_support_eq_singleton)).

### Notable definitions and infrastructure

- **The level-`ℓ` alcove** [`levelAlcove`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.levelAlcove) is defined through its walls, using the highest root or the highest short root according to whether the lacing number divides `ℓ`. It is the index set that Layers 8 and 9 will need.
- **The highest short root and the lacing number** ([`highestShortRoot`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/HighestRoot/Short.html#RootPairing.Base.highestShortRoot), [`lacingNumber`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/HighestRoot/Short.html#RootPairing.Base.lacingNumber)) are the data that separate the two shapes of the alcove in non-simply-laced types. Both are shown to be fixed or respected by `−w₀`.
- **Supplier input already in the tree.** The affine Weyl group acts simply transitively on alcoves ([`existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Alcove.html#RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq)), which 0.3's orbit statement needs. Lusztig's integral form `U_A` is stable under the Hopf operations ([`isStableUnderHopfOps_integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Coproduct.html#TauCeti.QuantizedEnvelopingAlgebra.isStableUnderHopfOps_integralForm)), and Layer 1 starts from that.

### Roadmap coverage

Layer 0 is partial. The explicit description of 0.3 is done, including Sawin's criterion, integer level, `−w₀`-stability and the rank-one case. The rest is missing: the level pairing (0.1), `W_ℓ` and its dot action (0.2), the finiteness of the alcove, the fact that each regular orbit meets it once, the sum over several simple factors and central directions, and the quantum Weyl dimension (0.4). Layers 1 through 10 are untouched. A search found no type-1 module category or Weyl modules for `U_k`, no quasi-R-matrix braiding, no linkage, no tilting theory for `U_q`, no negligible-morphism quotient, no Kac–Walton numbers and no Temperley–Lieb comparison for `Tilt_q(SL₂)`. Tau Ceti does have a generic-parameter theory of `U_q(sl₂)`, including the classification of its type-1 locally finite modules ([`isTypeOne_and_isLocallyFiniteModule_iff_exists_linearEquiv_dfinsupp_ladderModule`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/TypeOne.html#TauCeti.UqSl2.isTypeOne_and_isLocallyFiniteModule_iff_exists_linearEquiv_dfinsupp_ladderModule)). However, it is not this roadmap's divided-power `U_k` of a root datum, so it does not discharge Layer 3.

## The frontier

- **The level-`ℓ` pairing and `W_ℓ` (0.1–0.2).** Next is to build `P_ℓ`, its affine Weyl group acting by the dot action, and the identification of [`levelAlcove`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.levelAlcove) with `{λ : λ + ρ ∈ fundamentalAlcove P_ℓ}`. Once that holds, "every regular `W_ℓ`-dot orbit meets `C_ℓ` exactly once" should follow from the simple-transitivity theorem already in the tree.
- **Finiteness and the full datum (0.3).** Two things are needed: finiteness of the alcove for one simple factor, and its assembly over several simple factors with inert central directions `X^W`. Together they give the README's "finite exactly when `G` is semisimple".
- **The quantum Weyl dimension (0.4).** This means defining `d_λ(q)` and proving `W_ℓ`-antisymmetry and vanishing exactly on walls under Sawin's bound. It needs 0.2 and uses the Weyl character and dimension formulas already in the tree.
- **The general semisimplification theorem (9.1).** It depends only on PivotalSpherical and TemperleyLieb Layer 7, so it can proceed now, independently of the quantum group. No negligible-ideal quotient theorem was found in the tree.
- **The category `Rep_q(G)` (Layer 1).** This needs the specialization `U_k` with its type-1 weight modules from QuantumEnvelopingAlgebras. Only the integral form and its Hopf stability are visible so far.
