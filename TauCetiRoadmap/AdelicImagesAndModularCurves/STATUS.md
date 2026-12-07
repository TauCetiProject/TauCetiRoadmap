<!--tauceti-status:v1 {"roadmap":"AdelicImagesAndModularCurves","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the carrier GL2(Zhat), its reductions and inverse-limit property, the product decomposition, and open subgroups with level, index and determinant","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"etale classification, Z/p^k orders, normalisers and CM Cartan in 2.1; lifting at l = 2; commutator of GL2(Zhat) and S_chi; sections 2.3, 2.5-2.8","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"GSp4(Zhat) with reductions, levels and orbit signatures in 7.1; the mod-l image of an abelian surface (7.2); Mitchell's classification (7.3)","state":"partial"}],"readme_sha":"61eb08ada79388487ff6065ecdf9bee67f1ac10388927e25f56d21de09c84d6c","roadmap":"AdelicImagesAndModularCurves","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: AdelicImagesAndModularCurves

This file documents the status of the AdelicImagesAndModularCurves roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have started. Layer 2 has Serre's lifting lemma, the ℓ-adic commutator subgroups and the Cartan subgroups of a quadratic algebra with their orders over a field. Layer 7 has the order of GSp₄(𝔽_ℓ). Everything is stated over ℤ_ℓ, a finite field or a general ring: the carrier GL₂(Ẑ) of Layer 0 does not exist yet, and Layers 0, 1 and 3–6 are untouched.

### Named results

- **Serre's lifting lemma** — for a prime ℓ ≥ 5, a closed subgroup of SL₂(ℤ_ℓ) whose reduction modulo ℓ is all of SL₂(𝔽_ℓ) is all of SL₂(ℤ_ℓ) ([`eq_top_of_isClosed_of_map_toZMod_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Lifting.html#TauCeti.eq_top_of_isClosed_of_map_toZMod_eq_top)).
- **Lifting modulo ℓ²** — for every odd ℓ, including ℓ = 3, a closed subgroup of GL₂(ℤ_ℓ) that is all of GL₂(ℤ/ℓ²) modulo ℓ² is all of GL₂(ℤ_ℓ) ([`eq_top_of_isClosed_of_map_generalLinearGroupMap_toZModPow_two_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/SpecialLinearGroup/Lifting.html#TauCeti.eq_top_of_isClosed_of_map_generalLinearGroupMap_toZModPow_two_eq_top)).
- **The commutator subgroups of GL₂(ℤ_ℓ)** — for odd ℓ it is SL₂(ℤ_ℓ), with every element a product of four commutators ([`commutator_eq_ker_det_padicInt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/Commutator.html#TauCeti.commutator_eq_ker_det_padicInt)). For ℓ = 2 it consists of the determinant-one elements whose reduction lies in A₃ ⊂ S₃ ≅ GL₂(𝔽₂) ([`mem_commutator_padicInt_two_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/Commutator.html#TauCeti.mem_commutator_padicInt_two_iff)).
- **The order of GSp₄(𝔽_ℓ)** — it is (ℓ − 1)ℓ⁴(ℓ² − 1)(ℓ⁴ − 1) for a prime ℓ ([`GSp.card_fin_two_zmod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Card.html#TauCeti.GSp.card_fin_two_zmod)). This is the rank-four case of the order of GSp₂ₙ over any finite field ([`GSp.card_field`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Card.html#TauCeti.GSp.card_field)).
- **The order of the finite symplectic group** — over a field with q elements, |Sp₂ₙ| = q^{n²} ∏_{i=1}^{n} (q^{2i} − 1), proved by counting symplectic families of a nondegenerate alternating form ([`card_symplecticGroup_field`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/Card.html#Matrix.card_symplecticGroup_field)).

### Notable definitions and infrastructure

- **Cartan and extended Cartan subgroups** of GL₂(R) for a free quadratic algebra over any commutative ring ([`QuadraticAlgebra.cartan`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Cartan.html#QuadraticAlgebra.cartan), [`QuadraticAlgebra.extendedCartan`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Cartan.html#QuadraticAlgebra.extendedCartan)). The determinant is the norm, and the index is two except in the degenerate characteristic-2 case. The orders are known in all three shapes: |Rˣ|² for a split algebra, |K|² − 1 for a quadratic field extension of K, and |Rˣ|·|R| for the dual numbers. An algebra isomorphism conjugates both subgroups, so they depend only on the algebra.
- **Irreducibility of the adjoint representation of SL₂** away from characteristic 2 ([`eq_ker_traceLinearMap_of_conj_mem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Adjoint.html#TauCeti.eq_ker_traceLinearMap_of_conj_mem)). This is the engine of the lifting lemma.
- **Closed subgroups of ℤ_pˣ** — one that surjects onto (ℤ/p^f)ˣ is everything once f ≥ 2 (f ≥ 3 at p = 2) ([`eq_top_of_isClosed_of_map_unitsToZModPow_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PrincipalUnits.html#TauCeti.eq_top_of_isClosed_of_map_unitsToZModPow_eq_top)). This gives the determinant half of the residual criteria at 9 and 8.

### Roadmap coverage

Layer 2 is partial. In 2.1, the definitions, the index, the determinant and the orders over a field are done. The étale classification, the orders over ℤ/p^k, the normaliser equality, the semisimple-element statements and the CM Cartan are open. In 2.2, the lemma for ℓ ≥ 5 and the mod-ℓ² criterion for odd ℓ are done, but the ℓ = 2 thresholds and the failure examples are open. In 2.4, the ℓ-adic commutator subgroups are done, but GL₂(Ẑ) and the subgroups S_χ are open. Sections 2.3 and 2.5–2.8 are untouched. Layer 7 is partial: only the cardinality of GSp₄(𝔽_ℓ) in 7.1 is in, and the rest of 7.1, together with 7.2 and 7.3, is untouched. Layers 0, 1, 3, 4, 5 and 6 are untouched.

## The frontier

- **The carrier GL₂(Ẑ) (Layer 0)** — the topological group over ẑ, its reductions, the inverse-limit theorem, the decomposition GL₂(Ẑ) ≃ ∏_ℓ GL₂(ℤ_ℓ), and open subgroups with level, index and determinant. Almost everything else waits on this.
- **Cartan subgroups over ℤ/p^k and ℤ_ℓ (2.1)** — the étale classification, the order of the non-split Cartan of W_k(𝔽_{p²}), and the equality of the normaliser with the extended Cartan over fields and ℤ_ℓ remain. The dual-number order is the count the CM Cartan C_𝒪, not yet defined, will need at p ∣ D.
- **The commutator subgroup of GL₂(Ẑ) (2.4)** — both ℓ-adic components are proved. They still have to be assembled across the product decomposition, with the bound on commutator width, before the subgroups S_χ can be defined. This needs Layer 0.
- **Lifting at ℓ = 2 and the failures at 2 and 3 (2.2)** — still needed are that SL₂(ℤ/4) suffices for SL₂(ℤ₂), the finite check that GL₂(ℤ/8) suffices for GL₂(ℤ₂), and the rejection examples at 9 and 8.
- **The rest of 7.1** — the decomposition GSp₄ = Sp₄ · {diag(1, 1, u, u)}, functoriality, the profinite group GSp₄(Ẑ) with levels and indices, and orbit signatures. Mitchell's classification (7.3) lies beyond these.
