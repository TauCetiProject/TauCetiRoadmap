<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"assembly over several simple factors (C_ℓ/X^W finite, finite iff semisimple) and the quantum Weyl dimension d_λ(q) of 0.4","state":"partial"},{"id":"Layer 1","remaining":"the category Rep_q(G) itself, characters, Weyl modules, simples, highest-weight structure and the sign comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the semisimplification quotient as an abelian finite semisimple category (9.1), then C(G,q,s) and the alcove description, which need Layers 1–8","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For one simple factor, Layer 0's alcove geometry is in place: the level pairing, `W_ℓ` and the orbit theorem are proved. Two pieces of Layer 0 are still missing, the assembly over several simple factors and the quantum Weyl dimension. Layers 1 and 9 have started at the level of definitions. Layers 2–8 and 10 are untouched.

### Named results

- **Unique alcove representatives** — every regular integral dot orbit of the level-`ℓ` affine Weyl group meets the alcove `C_ℓ` in exactly one weight. This is the statement that will index the simple objects of the fusion category ([`existsUnique_dotAction_mem_levelAlcove_of_dvd`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_mem_levelAlcove_of_dvd), with a companion when the lacing number does not divide `ℓ`, [`existsUnique_dotAction_mem_levelAlcove_of_coprime`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_mem_levelAlcove_of_coprime)).
- **The alcove as a shifted fundamental alcove** — the explicitly defined `C_ℓ` is `{λ ∈ X⁺ : λ + ρ ∈ fundamentalAlcove P_ℓ}`. This connects the wall inequalities to the affine Weyl group ([`mem_levelAlcove_iff_add_weylVector_mem_fundamentalAlcove_of_dvd`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelAlcove.html#RootPairing.Base.mem_levelAlcove_iff_add_weylVector_mem_fundamentalAlcove_of_dvd)).
- **`W_ℓ = W ⋉ M_ℓ`** — the level-`ℓ` affine Weyl group consists of the Weyl group extended by translations in the lattice spanned by the `ℓ_β β`. That lattice is `ℓℤΦ` or `ℓℤΦ^∨`, according to the lacing number, which is Sawin's Lemma 1 ([`mem_affineWeylGroup_levelPairing_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/AffineWeyl.html#RootPairing.mem_affineWeylGroup_levelPairing_iff)).
- **Sawin's bound as alcove membership** — `0 ∈ C_ℓ` exactly when `ℓ ≥ m h^∨` (if the lacing number `m` divides `ℓ`) or `ℓ ≥ h` (otherwise) ([`zero_mem_levelAlcove_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/Alcove.html#RootPairing.Base.zero_mem_levelAlcove_iff)).
- **Left and right negligibility agree** — this holds in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, under the trace hypotheses of 9.1 (Etingof–Ostrik §2.2) ([`leftNegligibleIdeal_eq_rightNegligibleIdeal_of_isKrullSchmidt`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Negligible.html#TauCeti.leftNegligibleIdeal_eq_rightNegligibleIdeal_of_isKrullSchmidt)).

### Notable definitions and infrastructure

- **The level-`ℓ` pairing** [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing) has roots `β^∨/ℓ_β` and coroots `ℓ_β β`, built from a symmetrizer. It is reduced, crystallographic and irreducible, and it has a base. Every later statement about `W_ℓ` and its walls goes through it.
- **The type-1 weight laws** [`SatisfiesWeightLaws`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws) describe how weight spaces behave over the specialized integral form [`U_R = R ⊗_A U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Specialization.html#TauCeti.QuantizedEnvelopingAlgebra.IntegralFormBaseChange). They pass to submodules, quotients and products, and they are the object condition of `Rep_q(G)`.
- **The negligible tensor ideal** [`negligibleIdeal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Negligible.html#TauCeti.negligibleIdeal) is the ideal that the semisimplification will divide out.

### Roadmap coverage

**Layer 0** is partial. The following are done for a single base:
- the level pairing (0.1), apart from its decomposition over simple factors;
- `W_ℓ` with its generators and dot action, `W ⋉ M_ℓ`, and commutation with translations by `X^W` (0.2);
- for the alcove (0.3): its identification with the shifted fundamental alcove, Sawin's bound, integer level, `−w₀`-stability, `C_ℓ + X^W = C_ℓ`, finiteness for an irreducible pairing, and unique orbit representatives.

Two pieces remain: the assembly over several simple factors, including "a nonempty `C_ℓ` is finite iff `G` is semisimple", and the quantum Weyl dimension of 0.4. A search found no `d_λ(q)`.

**Layer 1** is partial. The specialization `U_R` and the weight laws have landed. There is no category `Rep_q(G)` yet, and none of the characters, Weyl modules, simples or highest-weight structure.

**Layer 9** is partial. Negligible ideals and the left/right comparison of 9.1 have landed. The semisimplification quotient and its semisimplicity have not.

**Layers 2–8 and 10** are untouched. Searches found nothing for them: no quasi-R-matrix, no linkage, no quantum tilting theory and no Kac–Walton numbers.

## The frontier

- **Several simple factors (0.1–0.3).** Remaining are the decomposition of `P_ℓ` and `W_ℓ` over the simple factors, the finiteness of `C_ℓ/X^W`, and "nonempty `C_ℓ` is finite iff `G` is semisimple". At present `levelAlcove` uses a single highest root and lacing number.
- **The quantum Weyl dimension (0.4).** This needs `d_λ(q)` with `W_ℓ`-antisymmetry and vanishing exactly on walls under Sawin's bound. All its Layer 0 prerequisites are now in place.
- **The semisimplification theorem (9.1).** What remains is to quotient by [`negligibleIdeal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Negligible.html#TauCeti.negligibleIdeal) through [`MonoidalQuotient`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Quotient/Basic.html#TauCeti.MonoidalQuotient), and to prove the result abelian and finite semisimple, with simples the indecomposables of nonzero dimension.
- **The category `Rep_q(G)` (1.1).** The next step is to package modules satisfying the weight laws as a rigid, pivotal, `k`-linear monoidal category over `U_k`, with its forgetful functor to `FiniteHopfModuleCat`.
- **Characters and Weyl modules (1.2–1.3).** These need 1.1. Lusztig's braid operators on integrable modules are the README's route to `W`-invariance.
