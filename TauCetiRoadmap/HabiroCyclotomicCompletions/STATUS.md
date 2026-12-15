<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"a standalone convergent shift τ_c with its zero-shift, composition and inverse laws (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"rational Taylor isomorphism (§4.6), integral matrices and image criterion (§4.7), Taylor-image local detection (§4.8), selected-root uniqueness","state":"partial"},{"id":"Layer 5","remaining":"module exactness and tensor comparison (§5.1), ℚ(ζ_n)[[q-ζ_n]] (§5.2), domain components and all-values injectivity (§5.3), §5.5","state":"partial"},{"id":"Layer 6","remaining":"values of F at orders 3–6, matrix recovery and projector digits (§6.2), explicit localization and mod-two calculations (§6.3)","state":"partial"}],"readme_sha":"80d8a03b7c2b5a77d409256278112e7d9afb090f72f9732c5cc701fbcb684e48","roadmap":"HabiroCyclotomicCompletions","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. Layer 3 lacks only a standalone shift map. Rigidity and evaluation uniqueness are in Layer 4, along with injectivity of the joint Taylor map, but the rational Taylor isomorphism and the integral matrix theory are missing. Layer 5 has its component decompositions and both localization theorems, but neither module exactness nor domain components. Layer 6 has only its first unit and value checks.

### Named results

- **Habiro's rigidity theorem**: for a domain `R` and a set of orders `S` connected over `R`, the Taylor expansion of `R[q]^S` at a root of `Φ_n`, `n ∈ S`, is injective. Connected completions with a positive order are therefore domains, and so is the Habiro ring over ℤ ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective)).
- **Habiro's evaluation uniqueness theorem**: over a domain algebraic over ℤ, with `S` connected, the residues of an element at infinitely many orders adjacent to one order determine it. Finitely many orders never do ([universalValues_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/Injective.html#TauCeti.CycloCompletion.universalValues_injective)).
- **Joint Taylor injectivity**: over a ℤ-torsion-free ring, the joint Taylor map `ι : H_R → ∏ A_m(R)[[u]]` is injective ([iota_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Graded.html#TauCeti.CycloCompletion.iota_injective)).
- **Habiro's Propositions 7.2 and 7.3**: in a total ring of fractions, inverting the cyclotomic polynomials adds only Laurent fractions to `R[q]^S`, and the completed elements that are localized Laurent fractions are exactly the Laurent polynomials ([range_mapToFractionRing](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Fraction.html#TauCeti.CycloCompletion.range_mapToFractionRing), [range_algebraMap_inter_range_laurentLocalizationToFractionRing](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Fraction.html#TauCeti.CycloCompletion.range_algebraMap_inter_range_laurentLocalizationToFractionRing)).
- **The component decomposition**: `R[q]^S` is the product of its completions at the non-comaximality classes. When `Δ` is a unit, the full ring splits over the valuation classes at the primes of `Δ` and is not a domain ([valuationOrdersEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.valuationOrdersEquiv)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) has three presentations: factorial, order-adic and Laurent. Coefficient change is injective or surjective along with `φ`, as in Habiro's Lemma 3.1, and it now [commutes with the order-adic presentation](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/OrderAdic.html#TauCeti.CycloCompletion.orderAdicEquiv_map). A surjection with finitely generated kernel [reduces coefficients exactly](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Map.html#TauCeti.CycloCompletion.quotientEquivOfSurjective).
- **The finite Taylor maps** ([finiteIota](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Finite.html#TauCeti.CycloCompletion.finiteIota)) go from `R[q]/(P_{N-1})` to the Taylor product modulo its weighted filtration, with transition and base-change squares. Paired with the [factorial graded equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Graded.html#TauCeti.CycloCompletion.factorialGradedEquiv), they are the carriers on which the integral matrices `M_N` of §4.7 will be defined.
- **Module completion** `M[q]^S` ([CycloCompletionModule](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module.html#TauCeti.CycloCompletionModule)) has its completed kernel theorem `ker π_f = f M[q]^S` as the starting point for exactness in §5.1.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has everything except a standalone shift `τ_c` with its zero-shift, composition and inverse laws.
- **Layer 4** is partial:
  - §§4.1–4.3 are in, now including the cyclotomic resultant formula, apart from the isomorphism case of the one-step theorem.
  - In §4.4, evaluation uniqueness and the non-surjectivity results are in. The selected-root form (Habiro's Theorem 6.2) was not found.
  - §4.5 is in.
  - §4.6 has injectivity of `ι` but not the rational Taylor isomorphism.
  - §4.7 has only the resultant determinant of the remainder map.
  - §4.8 has only scalar local divisibility over `ℤ[1/Δ]`.
- **Layer 5** is partial:
  - §5.4 is done.
  - §5.2 is in, apart from the rational identification `ℚ(ζ_n)[[q-ζ_n]]`.
  - §5.3 has the decomposition and idempotents, but not domain components or all-values injectivity.
  - §5.1 has module completion and its kernel theorem, without exactness, block decomposition or the tensor comparison.
  - §5.5 has not begun.
- **Layer 6** is partial. The unit criteria, `F(1)` and `F(-1)` are in, and a general criterion shows that ideals such as `2H_ℤ` are not prime. The values of `F` at orders 3–6, matrix recovery, projector digits and the explicit §6.3 calculations are missing.

## The frontier

- **Rational Taylor isomorphism** (§4.6): over a ℚ-algebra, prove bijectivity on graded pieces and finite quotients, then reconstruct the full preimage. `E_N` is already bijective there. This unlocks the rational identification in §5.2 and the projectors in §6.2.
- **All-values injectivity and domain components over `ℤ[1/Δ]`** (§5.3): `allValues_injective` should now follow class by class from evaluation uniqueness. `componentTaylor_injective` and `component_isDomain` still need the Galois-descent argument.
- **Integral Taylor matrices** (§4.7, then §4.8): `M_N` with block triangularity, the determinant `δ_N`, the signed adjugate and the image criterion are still missing. The cyclotomic resultants and the resultant determinant are available. Local detection of Taylor images then applies the scalar p-adic theorem coordinatewise.
- **Exact module completion** (§5.1, then §5.5): this needs the block decomposition `M[q]^S ≃ ∏ M^{deg g_{j+1} - deg g_j}`, exactness, and the finitely presented tensor comparison.
- **Smaller gaps**: the shift `τ_c` (§3.3), the isomorphism case of the one-step theorem, selected-root uniqueness, and the Layer 6 reference values.
