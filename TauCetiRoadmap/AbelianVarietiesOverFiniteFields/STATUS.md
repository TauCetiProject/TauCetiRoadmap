<!--tauceti-status:v1 {"roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1's integrality and product splitting of 𝓞_E; fractional ideals and Pic (8.2), the Frobenius order (8.3), Gorenstein/Bass, type, weak equivalence (8.4–8.7)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"75119a6533e0f0865ed12ae9de27d44a6789a53fb42eb49eebe4794f94ab659c","roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: AbelianVarietiesOverFiniteFields

This file documents the status of the AbelianVarietiesOverFiniteFields roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 8 has started. Its first milestone, orders in a finite étale `ℚ`-algebra with their maximal order, index and finitely many overorders, is largely in place. No work on the abelian-variety layers (1–7, 9–11) or on the later order-theoretic milestones has landed.

### Named results

- **The maximal order of an étale algebra** — the integral closure of a noetherian N-1 domain in an étale algebra over its fraction field is an order ([`integralClosure_isOrder_of_etale`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.integralClosure_isOrder_of_etale)). This is more general than the `ℤ ⊆ ℚ` case the roadmap needs.
- **Uniqueness of the maximal order** — an order in such an algebra is maximal exactly when it is the integral closure ([`isMaximalOrder_iff_eq_integralClosure_of_etale`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.isMaximalOrder_iff_eq_integralClosure_of_etale)).
- **Overorders form an interval** — over a noetherian base whose integral closure is finite, the orders containing `Λ` are exactly the subalgebras between `Λ` and the integral closure ([`setOf_overorder_eq_Icc`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Overorder.html#TauCeti.IntegralOrder.IsOrder.setOf_overorder_eq_Icc)).
- **Finiteness of overorders** — a `ℤ`-order in an étale `ℚ`-algebra lies in only finitely many orders ([`finite_setOf_overorder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.finite_setOf_overorder)). This is the finiteness the LMFDB's overorder lattice of `ℤ[π, V]` will rest on.

### Notable definitions and infrastructure

- **The index `[𝓞_E : Λ]`** ([`Subalgebra.integralClosureIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Index.html#Subalgebra.integralClosureIndex)) is the relative index of `Λ` in the integral closure. It is [nonzero for an order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.integralClosureIndex_ne_zero), equals one exactly at the integral closure, and multiplies `𝓞_E` into `Λ`. It is the quantity behind the future `zfv_index`.
- **The number-field comparison** ([`NumberFieldOrder.equivIsOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/IntegralOrder.html#TauCeti.GlobalNumberFields.NumberFieldOrder.equivIsOrder)) identifies Tau Ceti's number-field orders with `ℤ`-orders and agrees with their existing index. Results proved for étale algebras can therefore be read back into the number-field orders library.

### Roadmap coverage

Layer 8 is partial. Milestone 8.1 has its maximal order, index, overorder finiteness and number-field comparison. The integrality of an order's elements and the splitting `𝓞_E ≅ ∏ 𝓞_{F_i}` along `E ≅ ∏ F_i` are not among the landed declarations. Milestones 8.2–8.7 are untouched: fractional and colon ideals, conductors, Picard groups, the Frobenius order, Gorenstein and Bass orders, Cohen–Macaulay type, weak equivalence and the conductor-sum predicates. Layers 1–7 and 9–11 are untouched. These cover the Frobenius and the isogeny relation, Tate modules, endomorphism algebras, Waterhouse's list, decomposition and twists, Newton polygons, groups of points, Deligne modules, polarizations and the label map.

## The frontier

- **Finish 8.1** — prove that elements of an order are integral and that the maximal order splits as `∏ 𝓞_{F_i}` over the factor fields. Supplying the README's checks (`ℤ[2i] ⊂ ℤ[i]`, the zero algebra) would confirm the API behaves as specified.
- **Fractional ideals and the Picard group (8.2)** — build colon ideals, multiplier rings, the conductor, invertibility and `Pic Λ` for étale `E`. Mathlib's `ClassGroup` needs a domain, so `Pic` must be defined directly. Finiteness then comes from the conductor exact sequence. This needs only 8.1.
- **Gorenstein, Bass, Cohen–Macaulay type and weak equivalence (8.4–8.6)** — per the README's ordering, these depend on nothing from Layers 1–7 and can proceed in parallel with 8.2.
- **The Frobenius and the isogeny relation (Layer 1)** — this is the entry point for every abelian-variety layer and can start now. It reads the long-lead supplier inputs DWP.1 and A6, whose status is not established here.
- **The Frobenius order `ℤ[π, V]` (8.3)** — this ties Layer 8 to abelian varieties and needs 8.1–8.2 plus the endomorphism-algebra description of Layer 3 (3.4), so it waits on Layers 1–3.
