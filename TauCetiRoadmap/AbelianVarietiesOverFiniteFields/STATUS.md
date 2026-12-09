<!--tauceti-status:v1 {"roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rest of 1.1 (centrality, products, duals, base change, degree q^g, Verschiebung); milestones 1.2–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1's integrality and product splitting of 𝓞_E; fractional ideals and Pic (8.2), the Frobenius order (8.3), Gorenstein/Bass, type, weak equivalence (8.4–8.7)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"fe46d14386c127dce5a136eff5044575dc88553870b5ba57916c70044555e1e4","roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: AbelianVarietiesOverFiniteFields

This file documents the status of the AbelianVarietiesOverFiniteFields roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have started. Layer 8's first milestone, orders in a finite étale `ℚ`-algebra with their maximal order, index and finitely many overorders, is largely in place. Layer 1 now has the Frobenius endomorphism of an abelian scheme over a finite field and its naturality. Nothing has landed for Layers 2–7 or 9–11, or for Layer 8 beyond 8.1.

### Named results

- **Naturality of the Frobenius** — every homomorphism of abelian schemes over a finite field commutes with the `q`-power Frobenius endomorphisms of its source and target ([`frobenius_naturality`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.frobenius_naturality)). This is the opening clause of milestone 1.1.
- **The maximal order of an étale algebra** — the integral closure of a noetherian N-1 domain in an étale algebra over its fraction field is an order ([`integralClosure_isOrder_of_etale`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.integralClosure_isOrder_of_etale)). This is more general than the `ℤ ⊆ ℚ` case the roadmap needs.
- **Uniqueness of the maximal order** — an order in such an algebra is maximal exactly when it is the integral closure ([`isMaximalOrder_iff_eq_integralClosure_of_etale`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.isMaximalOrder_iff_eq_integralClosure_of_etale)).
- **Overorders form an interval** — over a noetherian base whose integral closure is finite, the orders containing `Λ` are exactly the subalgebras between `Λ` and the integral closure ([`setOf_overorder_eq_Icc`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Overorder.html#TauCeti.IntegralOrder.IsOrder.setOf_overorder_eq_Icc)).
- **Finiteness of overorders** — a `ℤ`-order in an étale `ℚ`-algebra lies in only finitely many orders ([`finite_setOf_overorder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.finite_setOf_overorder)). The LMFDB's overorder lattice of `ℤ[π, V]` will rest on this finiteness.

### Notable definitions and infrastructure

- **The Frobenius endomorphism** ([`AbelianScheme.frobenius`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.frobenius)) is the `Nat.card k`-power Frobenius of an abelian scheme over a finite field `k`. Its underlying scheme morphism is the `q`-power Frobenius, and it matches the [group-scheme Frobenius](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.toGrpFunctor_map_frobenius). It is the object `π_A` on which every abelian-variety layer is built. Whether it agrees with the `AbelianVariety.frobenius` that the README pins is not established here.
- **The index `[𝓞_E : Λ]`** ([`Subalgebra.integralClosureIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Index.html#Subalgebra.integralClosureIndex)) is the relative index of `Λ` in the integral closure. It is [nonzero for an order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.integralClosureIndex_ne_zero), equals one exactly at the integral closure, and is the quantity behind the future `zfv_index`.
- **The number-field comparison** ([`NumberFieldOrder.equivIsOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/IntegralOrder.html#TauCeti.GlobalNumberFields.NumberFieldOrder.equivIsOrder)) identifies Tau Ceti's number-field orders with `ℤ`-orders and agrees with their existing index. Results about étale algebras can therefore be read back into the number-field orders library.

### Roadmap coverage

Layer 1 is partial. Within 1.1 the Frobenius and its naturality have landed. Still missing from 1.1 are centrality in `End⁰(A)`, compatibility with products, duals and base change, the degree `q^g`, and the Verschiebung. Milestones 1.2–1.8 are untouched: points over finite extensions, the `L`-polynomial, powers of Frobenius, Jacobians, the elliptic comparison, the isogeny relation and its first invariants. Layer 8 is partial. Milestone 8.1 has its maximal order, index, overorder finiteness and number-field comparison, but lacks integrality of an order's elements and the splitting `𝓞_E ≅ ∏ 𝓞_{F_i}`. Milestones 8.2–8.7 are untouched. Layers 2–7 and 9–11 are untouched.

## The frontier

- **Finish 1.1** — prove centrality of `π_A`, its behaviour under products, duals and base change, its degree `q^g`, and the Verschiebung with `π_A V_A = [q]`. The degree and Verschiebung read DWP.1 §1.1 and A6.21, whose status is not established here. Connecting this abelian-scheme Frobenius to the pinned `AbelianVariety.frobenius` belongs here too.
- **Points over finite extensions and the `L`-polynomial (1.2–1.4)** — these are the point-count identity `#A(𝔽_{q^r}) = P_{A,r}(1)` independent of the choice of extension, the functional equation, and powers of Frobenius. They need 1.1 together with DWP.1 §§1.5, 1.9.
- **Finish 8.1** — prove that elements of an order are integral and that the maximal order splits as `∏ 𝓞_{F_i}` over the factor fields.
- **Fractional ideals and the Picard group (8.2), and Gorenstein, Bass, type and weak equivalence (8.4–8.6)** — none of these needs Layers 1–7. Mathlib's `ClassGroup` needs a domain, so `Pic` of an étale-algebra order must be defined directly.
- **The Frobenius order `ℤ[π, V]` (8.3)** — this needs 8.1–8.2 and the endomorphism-algebra description of 3.4, so it waits on Layers 1–3.
