<!--tauceti-status:v1 {"roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rest of 1.1 (centrality, products, duals, base change, degree q^g, Verschiebung); milestones 1.2–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"fractional ideals, conductor and finite Pic (8.2); the Frobenius order (8.3); Gorenstein/Bass, type, weak equivalence, conductor sums (8.4–8.7)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"92cf9df049b748d2df14c00b14d9392a7cff55cdc23e41b90afd0640cc6f6a19","roadmap":"AbelianVarietiesOverFiniteFields","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: AbelianVarietiesOverFiniteFields

This file documents the status of the AbelianVarietiesOverFiniteFields roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two milestones of Layer 8 are complete. Milestone 8.1 covers orders in a finite étale `ℚ`-algebra and their maximal order, and 8.8 covers discriminants of those orders. Layer 1 has only the Frobenius endomorphism of an abelian scheme over a finite field and its naturality. Nothing has landed for Layers 2–7 or 9–11, or for milestones 8.2–8.7.

### Named results

- **The discriminant of an order in a product of number fields.** Under `E ≅ ∏ F_i`, every order `Λ` has discriminant `[𝓞_E : Λ]² · ∏ disc F_i`, whether or not it is a product of orders of the factors ([`discr_eq_integralClosureIndex_sq_mul_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Etale.html#TauCeti.IntegralOrder.IsOrder.discr_eq_integralClosureIndex_sq_mul_prod)). For the maximal order this reads `disc 𝓞_E = ∏ disc F_i` ([`discr_integralClosure_eq_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Etale.html#AlgEquiv.discr_integralClosure_eq_prod)). This completes 8.8.
- **Naturality of the Frobenius.** Every homomorphism of abelian schemes over a finite field commutes with the `q`-power Frobenius endomorphisms of its source and target ([`frobenius_naturality`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.frobenius_naturality)). This is the opening clause of 1.1.
- **The maximal order of an étale algebra.** Elements of an order are integral, so [every order lies in the integral closure](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Basic.html#TauCeti.IntegralOrder.IsOrder.le_integralClosure). Over a noetherian N-1 domain, that integral closure [is an order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.integralClosure_isOrder_of_etale), and it is [the only maximal one](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.isMaximalOrder_iff_eq_integralClosure_of_etale).
- **The maximal order splits.** For a finite reduced `ℚ`-algebra `E`, reduction modulo the maximal ideals identifies `𝓞_E` with `∏ 𝓞_{E/𝔪}` ([`integralClosureEquivPiRingOfIntegers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RingOfIntegers/Pi.html#NumberField.integralClosureEquivPiRingOfIntegers)).
- **Finiteness of overorders.** A `ℤ`-order in an étale `ℚ`-algebra lies in only finitely many orders, all of them between it and `𝓞_E` ([`finite_setOf_overorder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Etale.html#TauCeti.IntegralOrder.IsOrder.finite_setOf_overorder)). The LMFDB's overorder lattice of `ℤ[π, V]` will rest on this.

### Notable definitions and infrastructure

- **The Frobenius endomorphism** ([`AbelianScheme.frobenius`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Frobenius.html#TauCeti.AlgebraicGeometry.AbelianScheme.frobenius)) is the `π_A` on which every abelian-variety layer is built. It is stated for abelian schemes. Whether it agrees with the `AbelianVariety.frobenius` that the README pins is not established here.
- **The index `[𝓞_E : Λ]`** ([`Subalgebra.integralClosureIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Index.html#Subalgebra.integralClosureIndex)) is nonzero for an order and equals one exactly at `𝓞_E`. It traps overorders between `n𝓞_E` and `𝓞_E`, and it is the square factor in the discriminant formula. It is the future `zfv_index`.
- **Passing to the factors.** A product of subalgebras [is an order exactly when each factor is](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Basic.html#TauCeti.IntegralOrder.isOrder_pi_iff), and [the discriminant of a product is the product of the discriminants](https://taucetiproject.org/docs/TauCeti/RingTheory/Discriminant/Pi.html#Algebra.discr_pi). Together with the splitting of `𝓞_E`, these reduce questions about `E` to its factor fields. That reduction is also how Pic of `𝓞_E` is meant to reduce to the factor fields in 8.2.

### Roadmap coverage

**Layer 1 is partial.** Of 1.1, only the Frobenius and its naturality have landed. Milestones 1.2–1.8 are untouched.

**Layer 8 is partial.** Milestone 8.1 is done. The integrality of an order's elements, which earlier reports listed as open, is in the tree ([`IsOrder.isIntegral`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Basic.html#TauCeti.IntegralOrder.IsOrder.isIntegral)). Milestone 8.8 is done: its comparison clause is supplied by the existing number-field discriminant library. Milestones 8.2–8.7 have not landed.

**Layers 2–7 and 9–11 are untouched.** The polynomial-level supplier material is present: [Weil polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial) and [the angle rank of a polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/FrobeniusAngle.html#TauCeti.angleRank). Nothing yet ties these to the characteristic polynomial of `π_A`.

## The frontier

- **Finish 1.1.** Still to prove:
  - the centrality of `π_A` in `End⁰(A)`;
  - its compatibility with products, duals and base change;
  - its degree `q^g`;
  - the Verschiebung, with `π_A V_A = [q]`.

  The link between the abelian-scheme Frobenius and the pinned `AbelianVariety.frobenius` belongs here too.
- **Fractional ideals, conductors and the Picard group (8.2).** None of this needs Layers 1–7. Mathlib's `ClassGroup` needs a domain, so `Pic` of an étale-algebra order must be handled directly.
  - The tree has an idelic description of [the Picard group of a commutative order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/PicardGroup.html#TauCeti.OrderIdeles.quotientEquivPic). Whether it matches 8.2's `Pic` is not established.
  - No finiteness of `Pic`, conductor exact sequence or index formula for these orders was found.
- **Gorenstein, Bass, Cohen–Macaulay type and weak equivalence (8.4–8.6).** These are pure order theory and wait only on 8.2.
- **Points over finite extensions and the `L`-polynomial (1.2–1.4).** These are the point count `#A(𝔽_{q^r}) = P_{A,r}(1)`, independent of the choice of extension, the functional equation, and powers of Frobenius. They need 1.1 together with DWP.1 §§1.5 and 1.9.
- **The Frobenius order `ℤ[π, V]` (8.3).** This needs the Verschiebung from 1.1, the endomorphism-algebra description of 3.4, and 8.2. Once it is defined, its discriminant identity `disc ℤ[π, V] = zfv_index² · disc 𝓞_{E_A}` follows from 8.8.
