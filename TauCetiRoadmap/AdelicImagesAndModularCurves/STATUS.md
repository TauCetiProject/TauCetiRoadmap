<!--tauceti-status:v1 {"roadmap":"AdelicImagesAndModularCurves","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the carrier GL2(Zhat), its reductions and inverse-limit property, the product decomposition, and open subgroups with level, index and determinant","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"commutator subgroup of GL2(Zhat) and S_chi, lifting at l = 2, Cartan classification and normalisers, CM Cartan, sections 2.3 and 2.5-2.8","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2e008d9f585fad403ef37942ec59779f9a58eb99e8097a227828c557aaeaf70a","roadmap":"AdelicImagesAndModularCurves","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AdelicImagesAndModularCurves

This file documents the status of the AdelicImagesAndModularCurves roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 2 has started. Serre's lifting lemma for ℓ ≥ 5 is in, with its mod-ℓ² form for every odd ℓ, along with the commutator subgroups of GL₂(ℤ_ℓ) for every prime and the basic theory of Cartan subgroups of a quadratic algebra. Everything is stated over ℤ_ℓ or a general ring: the carrier GL₂(Ẑ) of Layer 0 does not exist yet, and Layers 0, 1 and 3–7 are untouched.

### Named results

- **Serre's lifting lemma** — for a prime ℓ ≥ 5, a closed subgroup of SL₂(ℤ_ℓ) whose reduction modulo ℓ is all of SL₂(𝔽_ℓ) is all of SL₂(ℤ_ℓ) ([`eq_top_of_isClosed_of_map_toZMod_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Lifting.html#TauCeti.eq_top_of_isClosed_of_map_toZMod_eq_top)).
- **The GL₂ form of the lifting lemma** — for ℓ ≥ 5, a closed subgroup of GL₂(ℤ_ℓ) whose reduction contains SL₂(𝔽_ℓ) contains SL₂(ℤ_ℓ), so it is the full preimage of its determinant ([`eq_comap_map_det_of_isClosed`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Lifting.html#TauCeti.eq_comap_map_det_of_isClosed)).
- **Lifting modulo ℓ²** — for every odd ℓ, including ℓ = 3, a closed subgroup of GL₂(ℤ_ℓ) that is all of GL₂(ℤ/ℓ²) modulo ℓ² is all of GL₂(ℤ_ℓ) ([`eq_top_of_isClosed_of_map_generalLinearGroupMap_toZModPow_two_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Lifting.html#TauCeti.eq_top_of_isClosed_of_map_generalLinearGroupMap_toZModPow_two_eq_top)). The SL₂ version is [`eq_top_of_isClosed_of_map_toZModPow_two_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Lifting.html#TauCeti.eq_top_of_isClosed_of_map_toZModPow_two_eq_top).
- **The commutator subgroup of GL₂(ℤ_ℓ), ℓ odd** — it is SL₂(ℤ_ℓ), and every element of SL₂(ℤ_ℓ) is a product of four commutators ([`commutator_eq_ker_det_padicInt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/Commutator.html#TauCeti.commutator_eq_ker_det_padicInt)).
- **The commutator subgroup of GL₂(ℤ₂)** — it consists of the elements of determinant one whose reduction modulo 2 lies in A₃ ⊂ S₃ ≅ GL₂(𝔽₂). In particular [[1, 1], [0, 1]] is not a product of commutators ([`mem_commutator_padicInt_two_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/Commutator.html#TauCeti.mem_commutator_padicInt_two_iff)).

### Notable definitions and infrastructure

- **Cartan and extended Cartan subgroups** of GL₂(R) for a free quadratic algebra R[ω] over any commutative ring ([`QuadraticAlgebra.cartan`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Cartan.html#QuadraticAlgebra.cartan), [`QuadraticAlgebra.extendedCartan`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Cartan.html#QuadraticAlgebra.extendedCartan)). They come with the facts that the image of the determinant is the group of norms of units, that the Cartan subgroup has index two in the extended one unless 2 = 0 and ω has trace zero, and that the split Cartan subgroup has |Rˣ|² elements. They also do not depend on the choice of generator, up to conjugacy. This is the common source for the split, non-split and CM Cartans the later layers name.
- **Irreducibility of the adjoint representation of SL₂** away from characteristic 2 ([`eq_ker_traceLinearMap_of_conj_mem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Adjoint.html#TauCeti.eq_ker_traceLinearMap_of_conj_mem)). This is the engine of the lifting lemma.
- **Closed subgroups of ℤ_pˣ** — one that surjects onto (ℤ/p^f)ˣ is everything once f ≥ 2 (f ≥ 3 at p = 2) ([`eq_top_of_isClosed_of_map_unitsToZModPow_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PrincipalUnits.html#TauCeti.eq_top_of_isClosed_of_map_unitsToZModPow_eq_top)). This is the determinant half of the residual criteria at 9 and 8.

### Roadmap coverage

Layer 2 is partial. In 2.1, the Cartan subgroups of a general quadratic algebra, their index-two extension and the split-Cartan order are done. The étale classification over ℤ/p^k, the non-split and ramified orders, equality with the normaliser (only the inclusion of the extended Cartan in the normaliser is proved) and the CM Cartan are open. In 2.2, the lemma for ℓ ≥ 5 and the mod-ℓ² criterion for odd ℓ are done. The ℓ = 2 thresholds and the failure examples at ℓ = 2, 3 are open. In 2.4, the ℓ-adic commutator subgroups are done, but the theorem for GL₂(Ẑ) and the index-two subgroups S_χ are open. Sections 2.3 and 2.5–2.8 are untouched. Layers 0, 1, 3, 4, 5, 6 and 7 are untouched.

## The frontier

- **The carrier GL₂(Ẑ) (Layer 0)** — the topological group over ẑ, its reductions, the inverse-limit theorem, the decomposition GL₂(Ẑ) ≃ ∏_ℓ GL₂(ℤ_ℓ), and open subgroups with level, index and determinant. Almost everything else waits on this.
- **The commutator subgroup of GL₂(Ẑ) (2.4)** — both ℓ-adic components are proved. What remains is to assemble them across the product decomposition, together with the bound on commutator width, and then define the subgroups S_χ. This needs Layer 0's product decomposition.
- **Lifting at ℓ = 2 and the failures at 2 and 3 (2.2)** — still needed are that SL₂(ℤ/4) suffices for SL₂(ℤ₂), the finite check that GL₂(ℤ/8) suffices for GL₂(ℤ₂), and the rejection examples: the section of SL₂(ℤ/9) → SL₂(𝔽₃) and the index-two subgroups of GL₂(ℤ/8).
- **Cartan subgroups over ℤ/N, ℤ_ℓ and ẑ (2.1)** — remaining are the étale classification, the order of the non-split Cartan, equality of the normaliser with the extended Cartan over fields and ℤ_ℓ, and the CM Cartan C_𝒪.
- **Commutators of Γ(ℓ^k) (4.1)** — the roadmap's [Γ(ℓ^k), Γ(ℓ^k)] ⊇ SL₂(ℤ_ℓ) ∩ Γ(ℓ^{4k}) is not yet stated. The elementary-commutator identities from 2.4 are the natural starting point.
