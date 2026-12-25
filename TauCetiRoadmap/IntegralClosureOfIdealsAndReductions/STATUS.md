<!--tauceti-status:v1 {"roadmap":"IntegralClosureOfIdealsAndReductions","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"fibre cone, analytic spread, the fibre-cone reduction criterion, the generator bound and the Northcott–Rees count","state":"untouched"},{"id":"Layer 3","remaining":"complete local domains (blocked on complete local domains being Japanese), Rees's characterization, finiteness of the closure of the Rees algebra","state":"untouched"},{"id":"Layer 4","remaining":"invariance of multiplicity under integral closure; Hilbert–Samuel polynomial and multiplicity already exist in the tree","state":"untouched"}],"readme_sha":"11f9bdc09ff83ccc5e097b145ef232ef3207ea1f6403e8da4ca62abe6d67f879","roadmap":"IntegralClosureOfIdealsAndReductions","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: IntegralClosureOfIdealsAndReductions

This file documents the status of the IntegralClosureOfIdealsAndReductions roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. All six of its milestones are proved: the integral closure of an ideal, its laws, reductions and their characterization by closure, the closure of the Rees algebra, the minimal-primes test and faithfully flat contraction. Layers 2, 3 and 4 have not begun. These are the fibre cone and the Northcott–Rees count, Rees's characterization of analytically unramified rings, and the invariance of multiplicity.

### Named results

- **Integral elements form an ideal** — an element lies in the integral closure of `I` exactly when it satisfies an equation of integral dependence over `I` (Huneke–Swanson, Corollary 1.3.1): [`Ideal.mem_integralClosure_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_iff).
- **The reduction criterion** — for finitely generated `I`, `J` is a reduction of `I` exactly when `J ⊆ I ⊆ J̄` (Huneke–Swanson, Corollary 1.2.5): [`Ideal.isReductionOf_iff_le_integralClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Reduction.html#Ideal.isReductionOf_iff_le_integralClosure).
- **Integral closure of the Rees algebra** — a polynomial in `R[t]` is integral over `R[It]` exactly when its coefficient of `tⁿ` lies in the closure of `Iⁿ` for every `n` (Huneke–Swanson, Proposition 5.2.1): [`Ideal.mem_integralClosure_reesAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_reesAlgebra_iff).
- **Faithfully flat contraction** — for a faithfully flat `R`-algebra `S`, the closure of `IS` contracts to `Ī` (Huneke–Swanson, Proposition 1.6.2). This covers the completion of a Noetherian local ring: [`Ideal.comap_integralClosure_map_of_faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Reduction.html#Ideal.comap_integralClosure_map_of_faithfullyFlat).
- **Closure modulo minimal primes** — `x ∈ Ī` exactly when, for every minimal prime `P`, the class of `x` is in the closure of the image of `I` in `R/P` (Huneke–Swanson, Proposition 1.1.5): [`Ideal.mem_integralClosure_iff_forall_minimalPrimes`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/MinimalPrimes.html#Ideal.mem_integralClosure_iff_forall_minimalPrimes).

### Notable definitions and infrastructure

- **Integrality over an ideal and the integral closure of an ideal.** [`Ideal.IsIntegralElem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.IsIntegralElem) and [`Ideal.integralClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure) work over any commutative ring, the zero ring included. The closure laws, idempotence and the product law ([`Ideal.integralClosure_mul_integralClosure_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure_mul_integralClosure_le)) are what Layer 3's power comparisons rest on.
- **Reductions.** [`Ideal.IsReductionOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Reduction.html#Ideal.IsReductionOf) comes with composition, passage to intermediate ideals and descent along faithfully flat maps. A reduction of a finitely generated ideal [has the same closure](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Reduction.html#Ideal.IsReductionOf.integralClosure_eq), and [some power relation](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Reduction.html#Ideal.IsReductionOf.exists_pow_add_eq) `I^(n+k) = J^k I^n` holds for every `k`. These are the inputs to the fibre-cone criterion of 2.1 and the multiplicity comparison of 4.1.
- **The Rees-algebra criterion for single elements.** An element lies in the closure of `Iⁿ` exactly when `x tⁿ` is integral over `R[It]`: [`Ideal.mem_integralClosure_pow_iff_isIntegral_monomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_pow_iff_isIntegral_monomial). The finiteness arguments of 3.1 and 3.3 run through it.

### Roadmap coverage

Layer 1 is done: milestones 1.1 to 1.6 are all in the tree. Layers 2, 3 and 4 are untouched. The tree index has no fibre cone, no analytic spread and no minimal reductions. It has no statement about integral closures over complete local domains, no Rees characterization of analytically unramified rings and no multiplicity-invariance theorem.

## The frontier

- **Fibre-cone reduction criterion (2.1).** Define the fibre cone `R[It]/mR[It]` and analytic spread, then prove that `J` is a reduction exactly when the fibre cone is finite over the subalgebra `B_J`. The reduction API this needs is now in place.
- **Generator bound and Northcott–Rees (2.3, 2.2).** Both follow 2.1. Linear Noether normalization ([`TauCeti.exists_linear_normalization`](https://taucetiproject.org/docs/TauCeti/RingTheory/NoetherNormalization.html#TauCeti.exists_linear_normalization)) is in the tree, as is dimension invariance under integral extensions.
- **Invariance of multiplicity (4.1).** The Hilbert–Samuel polynomial ([`Ideal.hilbertSamuelPoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/HilbertSamuel.html#Ideal.hilbertSamuelPoly)) and multiplicity are in the tree, and so is the fact that a reduction has the same closure. Still missing is the comparison `H_K(n) ≤ H_I(n) ≤ H_K(n+c)` and the conclusion from it. I found a degree bound by the number of generators, but not the bound by `dim Supp M` that the route uses.
- **Complete local domains (3.1).** This needs the theorem that complete Noetherian local domains are Japanese (SchemeAndStackFoundations §0.20). The tree has Japanese instances for complete DVRs and Tate algebras, but I found no general statement for complete local domains. That remains the blocker for Layer 3.
- **Rees's characterization and finiteness (3.2, 3.3).** Faithfully flat contraction (1.6), which 3.2 needs, is now proved. Everything else waits on 3.1.
