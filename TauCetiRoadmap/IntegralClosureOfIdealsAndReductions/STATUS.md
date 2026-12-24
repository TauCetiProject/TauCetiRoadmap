<!--tauceti-status:v1 {"roadmap":"IntegralClosureOfIdealsAndReductions","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reductions and their characterization by closure (1.3), reduction to minimal primes (1.5), faithfully flat contraction (1.6)","state":"partial"},{"id":"Layer 2","remaining":"fibre cone, analytic spread, the fibre-cone reduction criterion, the generator bound and the Northcott–Rees count","state":"untouched"},{"id":"Layer 3","remaining":"complete local domains, Rees's characterization, finiteness of the closure of the Rees algebra","state":"untouched"},{"id":"Layer 4","remaining":"invariance of multiplicity under integral closure","state":"untouched"}],"readme_sha":"11f9bdc09ff83ccc5e097b145ef232ef3207ea1f6403e8da4ca62abe6d67f879","roadmap":"IntegralClosureOfIdealsAndReductions","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: IntegralClosureOfIdealsAndReductions

This file documents the status of the IntegralClosureOfIdealsAndReductions roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partly done. Three of its six milestones are proved: the integral closure is an ideal (1.1), the closure laws (1.2) and the integral closure of the Rees algebra (1.4). Reductions, the reduction to minimal primes and faithfully flat contraction are still to come. Layers 2, 3 and 4 (the fibre cone and Northcott–Rees, Rees's characterization, and multiplicity) have not begun.

### Named results

- **Integral elements form an ideal** — an element lies in the integral closure of `I` exactly when it satisfies an equation of integral dependence over `I`, so the span in the definition adds nothing (Huneke–Swanson, Corollary 1.3.1): [`Ideal.mem_integralClosure_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_iff).
- **Idempotence of integral closure** — the integral closure of an ideal is integrally closed: [`Ideal.integralClosure_idem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure_idem).
- **Closure of products** — the product of the closures of `I` and `J` lies in the closure of `IJ`. In particular, the closures of `Iᵐ` and `Iⁿ` multiply into the closure of `Iᵐ⁺ⁿ`: [`Ideal.integralClosure_mul_integralClosure_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure_mul_integralClosure_le).
- **Integral closure of the Rees algebra** — a polynomial in `R[t]` is integral over `R[It]` exactly when its coefficient of `tⁿ` lies in the closure of `Iⁿ` for every `n` (Huneke–Swanson, Proposition 5.2.1): [`Ideal.mem_integralClosure_reesAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_reesAlgebra_iff).

### Notable definitions and infrastructure

- **Integrality over an ideal and the integral closure of an ideal.** These are the roadmap's basic definitions, [`Ideal.IsIntegralElem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.IsIntegralElem) and [`Ideal.integralClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure). They work over any commutative ring, the zero ring included, where every element is integral.
- **The Rees-algebra criterion for single elements.** An element `x` lies in the closure of `Iⁿ` exactly when `x tⁿ` is integral over `R[It]`: [`Ideal.mem_integralClosure_pow_iff_isIntegral_monomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_pow_iff_isIntegral_monomial). This is the bridge that the finiteness arguments of Layer 3 (3.1 and 3.3) run through.

### Roadmap coverage

Layer 1 is partial. Milestones 1.1, 1.2 and 1.4 are proved. The tree index has no notion of a reduction of an ideal, so 1.3 is open. Also open are 1.5, which detects closure membership modulo minimal primes, and 1.6, which contracts the closure along a faithfully flat extension. The minimal-primes criterion that does exist, `TauCeti.isIntegral_of_forall_isMinimalPrime`, concerns integrality over a subring, not over an ideal. Layers 2, 3 and 4 are untouched: the index has no fibre cone, analytic spread, minimal reductions, analytically unramified criterion or multiplicity-invariance statement.

## The frontier

- **Reductions and integral closure (1.3).** Define reductions, prove that they compose (the determinantal trick, Huneke–Swanson Proposition 1.2.4), and prove that for finitely generated `I`, `J` is a reduction of `I` exactly when `J ⊆ I ⊆ J̄`. Layer 4 and the fibre-cone criterion of Layer 2 both need this.
- **Reduction to minimal primes (1.5).** Show that closure membership can be checked modulo each minimal prime, using the multiplicative set of integral-equation values. This needs nothing beyond 1.1.
- **Faithfully flat contraction (1.6).** Show that `(IS)‾ ∩ R = Ī` for faithfully flat `S`. The completion supplier `AdicCompletion.faithfullyFlat_of_isLocalRing` is in the tree. Layer 3's Rees characterization needs this.
- **Fibre cone and Northcott–Rees (Layer 2).** Define the fibre cone and analytic spread, then prove the finite-over-`B_J` criterion (2.1), the generator lower bound (2.3) and the count (2.2). Linear Noether normalization ([`TauCeti.exists_linear_normalization`](https://taucetiproject.org/docs/TauCeti/RingTheory/NoetherNormalization.html#TauCeti.exists_linear_normalization)) and dimension invariance under integral extensions are both in the tree.
- **Complete local domains (3.1).** This needs the theorem that complete Noetherian local domains are Japanese (SchemeAndStackFoundations §0.20). I found no declaration of that statement in the tree index, so it may be the real blocker for Layer 3.
