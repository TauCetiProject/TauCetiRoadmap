<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"a standalone convergent shift τ_c with its zero-shift, composition and inverse laws (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"rational Taylor isomorphism (§4.6), Taylor matrices M_N, δ_N, adjugate and image criterion (§4.7), local detection (§4.8), one-step isomorphism case","state":"partial"},{"id":"Layer 5","remaining":"module exactness, block, product and tensor comparisons (§5.1); Galois-descent domain components (§5.3); §5.5","state":"partial"},{"id":"Layer 6","remaining":"Kontsevich coefficients at −1 and ω, matrix recovery and projector digits (§6.2), ℤ[1/2] and ℚ projector representatives (§6.3)","state":"partial"}],"readme_sha":"80d8a03b7c2b5a77d409256278112e7d9afb090f72f9732c5cc701fbcb684e48","roadmap":"HabiroCyclotomicCompletions","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done, and Layer 3 lacks only a shift map. Layer 4 has all of Habiro's rigidity and uniqueness theorems, but no rational Taylor isomorphism or Taylor matrix. Layer 5 has its component and rational theory but not module exactness. Layer 6 has its value checks but not its matrix and projector calculations.

### Named results

- **Habiro's rigidity theorem**: for a domain `R` and a set of orders `S` connected over `R`, the Taylor expansion of `R[q]^S` at a root of `Φ_n`, `n ∈ S`, is injective. Connected completions, including the Habiro ring over ℤ, are therefore domains ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective)). A variant asks instead that `Φ_n` be irreducible over a field containing `R` ([taylorAt_injective_of_irreducible](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective_of_irreducible)).
- **Habiro's evaluation uniqueness theorems (6.1 and 6.2)**: over a ring algebraic over ℤ, with `S` connected, an element is determined by its residues at infinitely many orders adjacent to one order. Its values at selected individual roots of such orders also determine it. Finitely many orders never do ([universalValues_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/Injective.html#TauCeti.CycloCompletion.universalValues_injective), [pi_evalRoot_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/SelectedRoots.html#TauCeti.CycloCompletion.pi_evalRoot_injective)).
- **Joint Taylor injectivity**: over a ℤ-torsion-free ring, the joint Taylor map `ι : H_R → ∏ A_m(R)[[u]]` is injective ([iota_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Graded.html#TauCeti.CycloCompletion.iota_injective)).
- **The Habiro ring over `ℤ[1/Δ]`**: it is the product of its completions at the valuation classes, so it has infinitely many idempotents. Restriction is injective exactly when it meets every class, and all values still determine an element ([valuationOrdersEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.valuationOrdersEquiv), [universalValues_pos_injective_of_isLocalizationAway](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/Injective.html#TauCeti.CycloCompletion.universalValues_pos_injective_of_isLocalizationAway)).
- **The rational single-order completion**: Taylor expansion identifies the completion of `ℚ[q]` at one order with `ℚ(ζ_n)[[q-ζ_n]]` ([taylorAt_singleton_bijective_rat](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Singleton.html#TauCeti.CycloCompletion.taylorAt_singleton_bijective_rat)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) has factorial, order-adic and Laurent presentations, with the topology and universal property every later layer uses.
- **The finite Taylor maps** ([finiteIota](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Finite.html#TauCeti.CycloCompletion.finiteIota)) and the explicit [remainder matrix of `E_N`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Remainder.html#TauCeti.simultaneousRemainderMatrix), whose determinant is `D_2(N)`, are where the integral matrices `M_N` of §4.7 will be built.
- **Module completion** `M[q]^S` ([CycloCompletionModule](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module.html#TauCeti.CycloCompletionModule)) has its kernel theorem, a complete linear topology, functoriality, the identification with the ring completion for `M = R`, and [finite-quotient coordinates](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Module/DegreeLT.html#PolynomialModule.quotientSMulTopEquivPi) `M[q]/fM[q] ≃ M^d`, the building block for exactness.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has everything except a standalone shift `τ_c` with its laws; close-root re-expansion is in.
- **Layer 4** is partial:
  - §§4.1–4.5 are in, now including selected-root uniqueness, apart from the isomorphism case of the one-step theorem.
  - §4.6 has injectivity of `ι` but not the rational Taylor isomorphism.
  - §4.7 has the cyclotomic resultants and the remainder matrix with determinant `D_2(N)`, but not `M_N`, `δ_N`, the adjugate or the image criterion.
  - §4.8 has only scalar local divisibility over `ℤ[1/Δ]`.
- **Layer 5** is partial:
  - §§5.2 and 5.4 are done.
  - §5.3 has the decomposition, the restriction criterion and all-values injectivity, but not the Galois-descent statements `componentTaylor_injective` and `component_isDomain`.
  - §5.1 has the module completion structure above, without exactness, the block, product or tensor comparisons, or module adjacency.
  - §5.5 has not begun.
- **Layer 6** is partial:
  - §6.1 has the unit criteria, the values of `F` at orders one to six and its Taylor coefficients at one through degree four, but not its coefficients at `-1` and `ω`.
  - §6.2 has nothing.
  - §6.3 has the `𝔽_2` idempotent and the non-primality of `2H_ℤ`, but not the `ℤ[1/2]` and `ℚ` projector representatives.

## The frontier

- **Rational Taylor isomorphism** (§4.6): over a ℚ-algebra, prove bijectivity on graded pieces and finite quotients, then reconstruct the full preimage. The single-order case is done. The projectors of §6.2 need it.
- **Integral Taylor matrices** (§4.7, then §4.8): `M_N` is missing, with its block triangularity, `δ_N`, the signed adjugate and the image criterion. `D_2(N)` is available. Local detection then applies the scalar p-adic theorem coordinatewise.
- **Exact module completion** (§5.1, then §5.5): this needs the cofinal-chain block decomposition `M[q]^S ≃ ∏ M^{deg g_{j+1} - deg g_j}`, then exactness and the finitely presented tensor comparison.
- **Domain components over `ℤ[1/Δ]`** (§5.3): neither statement is in the tree. The valuation classes are known to be connected, so rigidity at an irreducible `Φ_n` may give them without Galois descent; this route is unchecked.
- **Smaller gaps**: the shift `τ_c` (§3.3), the isomorphism case of the one-step theorem, the remaining Kontsevich Taylor coefficients, and the §6.3 projector representatives.
