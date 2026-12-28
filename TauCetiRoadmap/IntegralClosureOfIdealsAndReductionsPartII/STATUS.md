<!--tauceti-status:v1 {"roadmap":"IntegralClosureOfIdealsAndReductionsPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"localization and the reduced ring, the module criteria, principal and invertible ideals, and the radical/colon/contraction laws of §5.1","state":"partial"},{"id":"Layer 6","remaining":"general graded closure, closure of submodules, extended and multi-Rees algebras, Newton polyhedra and Reid–Roberts–Vitulli, §§6.5–6.7","state":"partial"},{"id":"Layer 7","remaining":"DVR existence (§7.1 c), the Noetherian criterion (§7.3 c–d), v(Iⁿ) = n·v(I), the rest of §7.5, the asymptotic Samuel function","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"§9.1 (b), (d)–(h), reduction numbers, superficial elements, minimal reductions, generic residue extension and analytic spread bounds","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"9300b2dda16f41c07402122dfb495ff33577c7e8dfd054868baacb0e7d9ff132","roadmap":"IntegralClosureOfIdealsAndReductionsPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: IntegralClosureOfIdealsAndReductionsPartII

This file documents the status of the IntegralClosureOfIdealsAndReductionsPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The central theorem of Layer 7, the valuative criterion for integral closure of ideals, is proved over arbitrary commutative rings. Layers 5, 6, 7 and 9 are partial, with scattered laws of closure and reduction in place. Nothing has been found for Layers 8 or 10–13: dimension theory, Krull domains, analytically unramified rings, Rees valuations and the multiplicity theorems.

### Named results

- **The valuative criterion.** An element `x` lies in the integral closure of `I` exactly when `φ(x) ∈ IV` for every ring map `φ` to a valuation domain `V`. This is §7.3 (b), proved with all ring maps ([`Ideal.mem_integralClosure_iff_forall_valuationRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.mem_integralClosure_iff_forall_valuationRing)).
- **The valuative criterion through minimal primes.** It is enough to test the valuation rings of `κ(P)` containing `R/P`, for `P` running over the minimal primes (Huneke–Swanson 6.8.3; [`Ideal.mem_integralClosure_iff_forall_minimalPrimes_valuationSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.mem_integralClosure_iff_forall_minimalPrimes_valuationSubring)).
- **Integral closure as an intersection over valuation rings.** For a subring `R` of a field, `Ī` is the intersection of the `IV ∩ R` (HS 6.8.2; [`Ideal.integralClosure_eq_iInf_valuationSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.integralClosure_eq_iInf_valuationSubring)). Separately, every ideal of a valuation domain is integrally closed ([`Ideal.integralClosure_eq_self_of_valuationRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.integralClosure_eq_self_of_valuationRing)).
- **Cancellation.** `(JI)‾ : I = J̄` holds for every finitely generated `I` that lies in no minimal prime. This covers §7.5 (b) and goes beyond the domain case in HS 6.8.7 ([`Ideal.integralClosure_mul_colon`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/Valuation.html#Ideal.integralClosure_mul_colon)).
- **Contraction from integral extensions.** For an injective integral map `R → S`, `(IS)‾ ∩ R = Ī` (HS 1.6.1, §5.5; [`Ideal.comap_integralClosure_map_of_isIntegral`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure/IntegralExtension.html#Ideal.comap_integralClosure_map_of_isIntegral)).

### Notable definitions and infrastructure

- **Integral closure of the Rees algebra of a monomial ideal.** The result is stated for a monoid algebra over a submonoid of a torsion-free abelian group ([`AddMonoidAlgebra.isIntegral_reesAlgebra_ideal_span_of'_image_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/ReesAlgebra.html#AddMonoidAlgebra.isIntegral_reesAlgebra_ideal_span_of'_image_iff)). A companion result shows that integral closure in a group algebra is graded ([`AddMonoidHom.isIntegralElem_mapDomainRingHom_single_coeff`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/IsIntegral.html#AddMonoidHom.isIntegralElem_mapDomainRingHom_single_coeff)). Together they give the combinatorial content of §6.4 in monoid language.
- **Reductions through the fibre cone.** A subideal of a finitely generated ideal is a reduction exactly when the fibre cone is finite over the subalgebra the subideal generates ([`Ideal.isReductionOf_iff_finite_fiberCone`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/FiberCone.html#Ideal.isReductionOf_iff_finite_fiberCone)). This is the fibre-cone side of Layer 9's finiteness criteria.

### Roadmap coverage

**Layer 5** is partial. §5.5 is done, and monotonicity and persistence are present. Not found: localization and the reduced ring (§5.2), the module criteria (§5.3), principal and invertible ideals (§5.4), and the radical, colon and general contraction laws of §5.1.

**Layer 6** is partial, but only through the monoid-algebra results above. Not found: graded closure for general `ℕ^d × ℤ^e` gradings, the closure of submodules, the extended and multi-Rees algebras, Newton polyhedra and Reid–Roberts–Vitulli, and §§6.5–6.7.

**Layer 7** is partial. Done: §7.2, §7.3 (a)–(b), the bound `v(Ī) = v(I)` of §7.4 and §7.5 (b). Missing: the discrete-valuation-ring existence of §7.1 (c), §7.3 (c)–(d), the power law `v(Iⁿ) = n·v(I)`, the rest of §7.5, and §7.6.

**Layer 9** is partial. §9.1 (a) and (c) are done ([`Ideal.isReductionOf_map_iff_of_faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Reduction.html#Ideal.isReductionOf_map_iff_of_faithfullyFlat)). Not found: reduction numbers, superficial elements, minimal reductions and the bounds on the analytic spread.

**Layers 8, 10, 11, 12 and 13** are untouched. Searches for Rees valuations, the analytic spread, Krull domains, formal equidimensionality, analytic unramifiedness, Ratliff's theorems and Böger's theorem found nothing.

## The frontier

- **Noetherian valuative criterion (§7.3 (c)–(d)).** This version tests only fields and discrete valuation rings. It needs §7.1 (c), the existence of a discrete valuation ring dominating a Noetherian local domain. Krull–Akizuki, its main input, is available as [`TauCeti.IsIntegralClosure.isNoetherianRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/NormalizationFinite.html#TauCeti.IsIntegralClosure.isNoetherianRing).
- **The asymptotic Samuel function (§7.6).** No `idealOrder` or `asymptoticSamuelFunction` is in the tree yet. The criterion `r ∈ (I^c)‾ ⇔ v̄_I(r) ≥ c` depends on the Noetherian criterion above.
- **The rest of §7.5.** Still to prove: `Ī = ⋂ₙ (I + mⁿ)‾`, the growth of `Ass(R/(Iⁿ)‾)`, and the integral closure of a Noetherian domain as the intersection of its Noetherian valuation overrings. The last of these feeds the Mori–Nagata theorem of Layer 10.
- **Localization and module criteria (§§5.2–5.4).** Still to prove: `W⁻¹(Ī) = (W⁻¹I)‾`, the local test for being integrally closed, the module criterion, and `(fI)‾ = f·Ī` in normal rings.
- **Graded and relative closure (§§6.1–6.3).** The general graded theorem, the closure of a submodule of an algebra, and the extended and multi-Rees algebras are still to prove. Layer 8's dimension theory of Rees algebras builds on them.
