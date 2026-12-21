<!--tauceti-status:v1 {"roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rest of 1.1 (centrality, products, duals, base change, degree q^g, Verschiebung); milestones 1.2–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"integrality of an order's elements (8.1); fractional ideals and Pic (8.2), the Frobenius order (8.3), Gorenstein/Bass, type, weak equivalence (8.4–8.7)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"8b33a32a9b9c3136b08c0c235a5eb18833d982a34bc78c1eff43a4421e421efb","roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: AbelianVarietiesOverFiniteFields

This file documents the status of the AbelianVarietiesOverFiniteFields roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have started. Layer 8's first milestone, orders in a finite étale `ℚ`-algebra, is nearly complete: the maximal order, its splitting over the factor fields, the index and the finiteness of overorders are all in place. Layer 1 has the Frobenius endomorphism of an abelian scheme over a finite field and its naturality. Nothing has landed for Layers 2–7 or 9–11, or for Layer 8 beyond 8.1.

### Named results

- **Naturality of the Frobenius** — every homomorphism of abelian schemes over a finite field commutes with the `q`-power Frobenius endomorphisms of its source and target ([`frobenius_naturality`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.frobenius_naturality)). This is the opening clause of milestone 1.1.
- **The maximal order of an étale algebra** — over a noetherian N-1 domain, the integral closure in an étale algebra over the fraction field is an order ([`integralClosure_isOrder_of_etale`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.integralClosure_isOrder_of_etale)), and it is the only maximal one ([`isMaximalOrder_iff_eq_integralClosure_of_etale`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.isMaximalOrder_iff_eq_integralClosure_of_etale)). This is more general than the `ℤ ⊆ ℚ` case the roadmap needs.
- **The maximal order splits** — for a finite reduced `ℚ`-algebra `E`, reduction modulo each maximal ideal identifies the integral closure of `ℤ` in `E` with the product of the rings of integers of the number fields `E ⧸ 𝔪` ([`integralClosureEquivPiRingOfIntegers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RingOfIntegers/Pi.html#NumberField.integralClosureEquivPiRingOfIntegers)). This is the `𝓞_E ≅ ∏ 𝓞_{F_i}` of milestone 8.1.
- **Overorders form an interval** — over a noetherian base whose integral closure is finite, the orders containing `Λ` are exactly the subalgebras between `Λ` and the integral closure ([`setOf_overorder_eq_Icc`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Overorder.html#TauCeti.IntegralOrder.IsOrder.setOf_overorder_eq_Icc)).
- **Finiteness of overorders** — a `ℤ`-order in an étale `ℚ`-algebra lies in only finitely many orders ([`finite_setOf_overorder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.finite_setOf_overorder)). The LMFDB's overorder lattice of `ℤ[π, V]` will rest on this.

### Notable definitions and infrastructure

- **The Frobenius endomorphism** ([`AbelianScheme.frobenius`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.frobenius)) is the `Nat.card k`-power Frobenius of an abelian scheme over a finite field `k`, and it matches the [group-scheme Frobenius](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.toGrpFunctor_map_frobenius). It is the `π_A` on which every abelian-variety layer is built. Whether it agrees with the `AbelianVariety.frobenius` that the README pins is not established here.
- **The index `[𝓞_E : Λ]`** ([`Subalgebra.integralClosureIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Index.html#Subalgebra.integralClosureIndex)) is [nonzero for an order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.integralClosureIndex_ne_zero) and equals one exactly at the integral closure. It is the quantity behind the future `zfv_index`, and it bounds every overorder between `n𝓞_E` and `𝓞_E`.
- **Product orders** — a product of subalgebras [is an order exactly when each factor is](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Basic.html#TauCeti.IntegralOrder.isOrder_pi_iff), and a subalgebra of a finite product [is a product exactly when it contains the coordinate idempotents](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/Subalgebra/Pi.html#Subalgebra.eq_pi_map_evalAlgHom_iff). Together they let one pass between an étale algebra and its factor fields, and detect when an order such as `ℤ[π, V]` is not a product.

### Roadmap coverage

Layer 1 is partial. Within 1.1 the Frobenius and its naturality have landed. Still missing from 1.1 are centrality in `End⁰(A)`, compatibility with products, duals and base change, the degree `q^g`, and the Verschiebung. Milestones 1.2–1.8 are untouched. Layer 8 is partial. Milestone 8.1 has its maximal order, the product splitting, the index, overorder finiteness and the number-field comparison. The integrality of an order's elements is not established in the reported work. Milestones 8.2–8.7 are untouched. Layers 2–7 and 9–11 are untouched.

## The frontier

- **Finish 8.1** — prove that every element of an order is integral over `ℤ`, so that every order lies in `𝓞_E`, and check the README's small examples (`ℤ[2i]`, pairs congruent mod 2 in `ℤ²`).
- **Finish 1.1** — prove centrality of `π_A`, its behaviour under products, duals and base change, its degree `q^g`, and the Verschiebung with `π_A V_A = [q]`. The degree and Verschiebung read DWP.1 §1.1 and A6.21, whose status is not established here. Connecting this abelian-scheme Frobenius to the pinned `AbelianVariety.frobenius` belongs here too.
- **Fractional ideals and the Picard group (8.2), and Gorenstein, Bass, type and weak equivalence (8.4–8.6)** — none of these needs Layers 1–7. Mathlib's `ClassGroup` needs a domain, so `Pic` of an étale-algebra order must be defined directly. The product splitting of 8.1 is what reduces `Pic 𝓞_E` to the factor fields.
- **Points over finite extensions and the `L`-polynomial (1.2–1.4)** — the point count `#A(𝔽_{q^r}) = P_{A,r}(1)`, independent of the choice of extension, the functional equation, and powers of Frobenius. These need 1.1 together with DWP.1 §§1.5, 1.9.
- **The Frobenius order `ℤ[π, V]` (8.3)** — this needs 8.2 and the endomorphism-algebra description of 3.4, so it waits on Layers 1–3.
