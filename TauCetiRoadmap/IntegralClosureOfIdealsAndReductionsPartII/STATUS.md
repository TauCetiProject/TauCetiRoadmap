<!--tauceti-status:v1 {"roadmap":"IntegralClosureOfIdealsAndReductionsPartII","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"localization and the reduced ring, module criteria, principal and invertible ideals, and the radical/colon/contraction laws of §5.1","state":"partial"},{"id":"Layer 6","remaining":"general graded closure, closure of submodules, closure of extended and multi-Rees algebras, Newton polyhedra, §§6.5–6.9","state":"partial"},{"id":"Layer 7","remaining":"DVR existence (§7.1 c), the Noetherian criterion (§7.3 c–d), v(Iⁿ) = n·v(I), the rest of §7.5, the Noetherian equivalence of §7.6","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"§9.1 (b), (d)–(f), (h), reduction numbers, superficial elements, §9.5, the bounds ht I ≤ ℓ(I) ≤ dim R, §9.7","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"0ed70f45374bb9cf3753aa6dc03e95e7bcea11fdf90a9d491bfcd7cb171f5cdf","roadmap":"IntegralClosureOfIdealsAndReductionsPartII","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: IntegralClosureOfIdealsAndReductionsPartII

This file documents the status of the IntegralClosureOfIdealsAndReductionsPartII roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 7 holds the valuative criterion over arbitrary rings and the asymptotic Samuel function; its Noetherian refinement is missing. Layers 5, 6, 7 and 9 are partial. Nothing has been found for Layers 8 or 10–13.

### Named results

- **The valuative criterion.** An element `x` lies in the integral closure of `I` exactly when `φ(x) ∈ IV` for every ring map `φ` to a valuation domain `V` (§7.3 (b); [`Ideal.mem_integralClosure_iff_forall_valuationRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.mem_integralClosure_iff_forall_valuationRing)). A sharper form only tests the valuation rings of `κ(P)` for the minimal primes `P` (HS 6.8.3; [`Ideal.mem_integralClosure_iff_forall_minimalPrimes_valuationSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.mem_integralClosure_iff_forall_minimalPrimes_valuationSubring)).
- **Convergence of the asymptotic Samuel function.** The ratios `ord_I(xⁿ)/n` converge in `[0, ∞]` to their supremum `v̄_I(x)`, over every commutative ring (Lejeune-Jalabert–Teissier 0.2.1; [`Ideal.tendsto_adicOrder_pow_div_asymptoticSamuelFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Order/AsymptoticSamuel.html#Ideal.tendsto_adicOrder_pow_div_asymptoticSamuelFunction)). The power law `v̄_I(xᵏ) = k·v̄_I(x)` comes with it ([`Ideal.asymptoticSamuelFunction_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Order/AsymptoticSamuel.html#Ideal.asymptoticSamuelFunction_pow)).
- **Cancellation.** `(JI)‾ : I = J̄` holds for every finitely generated `I` that lies in no minimal prime. This is §7.5 (b), and it goes beyond the domain case of HS 6.8.7 ([`Ideal.integralClosure_mul_colon`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.integralClosure_mul_colon)).
- **Contraction from integral extensions.** For an injective integral map `R → S`, `(IS)‾ ∩ R = Ī` (HS 1.6.1, §5.5; [`Ideal.comap_integralClosure_map_of_isIntegral`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/IntegralExtension.html#Ideal.comap_integralClosure_map_of_isIntegral)).
- **Existence of minimal reductions.** Every reduction of a finitely generated ideal of a local ring contains a minimal one (§9.4 (a); [`Ideal.IsReductionOf.exists_le_minimal`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AnalyticSpread.html#Ideal.IsReductionOf.exists_le_minimal)). A reduction with at most `ℓ(I)` generators is already minimal ([`Ideal.IsReductionOf.minimal_of_spanFinrank_le_analyticSpread`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AnalyticSpread.html#Ideal.IsReductionOf.minimal_of_spanFinrank_le_analyticSpread)).

### Notable definitions and infrastructure

- **The asymptotic Samuel function** ([`Ideal.asymptoticSamuelFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Order/AsymptoticSamuel.html#Ideal.asymptoticSamuelFunction)), built on the `I`-adic order ([`Ideal.adicOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Order/Adic.html#Ideal.adicOrder)). It is linked to integral closure in both directions short of the boundary: `x ∈ (I^c)‾` gives `v̄_I(x) ≥ c`, and `c < v̄_I(x)` gives `x ∈ (I^c)‾`.
- **Reductions through Rees algebras.** A subideal of a finitely generated ideal is a reduction exactly when the Rees algebra inclusion is finite ([`Ideal.isReductionOf_iff_finite_reesAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/Reduction.html#Ideal.isReductionOf_iff_finite_reesAlgebra)), which is the criterion of §9.2.
- **Integral closure of the Rees algebra of a monomial ideal**, in monoid-algebra language ([`AddMonoidAlgebra.isIntegral_reesAlgebra_ideal_span_of'_image_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/ReesAlgebra.html#AddMonoidAlgebra.isIntegral_reesAlgebra_ideal_span_of'_image_iff)). This gives the combinatorial content of §6.4.

### Roadmap coverage

**Layer 5** is partial. §5.5 and the monotonicity and persistence laws are done. Not found: localization and the reduced ring (§5.2), the module criteria (§5.3), principal and invertible ideals (§5.4), and the radical, colon and general contraction laws of §5.1.

**Layer 6** is partial, and only through the monoid-algebra results. The extended Rees algebra `R[It, t⁻¹]` exists, together with the [identification of its special fibre with `gr_I R`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/Extended.html#Ideal.extendedReesAlgebra.quotientEquivAssociatedGraded). Its integral closure (§6.3) was not found. Also not found: general graded closure, the closure of submodules, multi-Rees algebras, Newton polyhedra and §§6.5–6.9.

**Layer 7** is partial. Done: §7.2, §7.3 (a)–(b), `v(Ī) = v(I)` from §7.4, §7.5 (b), and §7.6 apart from its Noetherian criterion. Missing: §7.1 (c), §7.3 (c)–(d), the power law `v(Iⁿ) = n·v(I)`, the rest of §7.5, and the equivalence `x ∈ (I^c)‾ ⇔ v̄_I(x) ≥ c`.

**Layer 9** is partial. Done: §9.1 (a) and (c), plus a Jacobson-radical form of (g) for finitely generated ideals. Also done: the Rees-algebra finiteness criterion of §9.2, §9.4 (a), and the minimality clause of §9.4 (c). Not found: reduction numbers, superficial elements, §9.1 (b), (d)–(f) and (h), §9.5, the bounds `ht I ≤ ℓ(I) ≤ dim R` of §9.6, and §9.7.

**Layers 8 and 10–13** are untouched. Searches for the dimension formula, Krull domains, formal equidimensionality, analytic unramifiedness, Rees valuations, Ratliff's theorems and Böger's theorem found nothing.

## The frontier

- **Noetherian valuative criterion (§7.3 (c)–(d)).** In this version only fields and discrete valuation rings are tested. It needs §7.1 (c), a discrete valuation ring dominating a Noetherian local domain. Krull–Akizuki, the main input, is available as [`TauCeti.IsIntegralClosure.isNoetherianRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/NormalizationFinite.html#TauCeti.IsIntegralClosure.isNoetherianRing).
- **The boundary case of §7.6.** Both strict directions are proved. Still needed is `v̄_I(x) = c ⇒ x ∈ (I^c)‾` for Noetherian `R`, which is the remaining half of the headline equivalence. It waits on the Noetherian criterion above.
- **The rest of §7.5.** Still to prove: `Ī = ⋂ₙ (I + mⁿ)‾`, the growth of `Ass(R/(Iⁿ)‾)`, and the integral closure of a Noetherian domain as the intersection of its Noetherian valuation overrings. The last of these feeds Mori–Nagata in Layer 10.
- **Localization and module criteria (§§5.2–5.4).** Still to prove: `W⁻¹(Ī) = (W⁻¹I)‾`, the module criterion, and `(fI)‾ = f·Ī` in normal rings. §9.1 (b) reuses the localization step.
- **Analytic spread bounds (§9.6).** The analytic spread and minimal reductions are in place. What remains is `ht I ≤ ℓ(I) ≤ dim R`. It needs §8.2 and the generic residue extension of §9.5.
