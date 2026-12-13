<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"compatibility of the order-adic presentation with coefficient change","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"a standalone convergent shift τ_c with its zero-shift, composition and inverse laws (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"evaluation uniqueness (§4.4), injectivity of ι and the rational Taylor isomorphism (§4.6), integral matrices (§§4.7–4.8)","state":"partial"},{"id":"Layer 5","remaining":"exact module completion (§5.1), domain components over ℤ[1/Δ] (§5.3), Propositions 7.2–7.3 (§5.4), §5.5","state":"partial"},{"id":"Layer 6","remaining":"values of F at orders 3–6, matrix recovery and projector digits (§6.2), localization and mod-two calculations (§6.3)","state":"partial"}],"readme_sha":"80d8a03b7c2b5a77d409256278112e7d9afb090f72f9732c5cc701fbcb684e48","roadmap":"HabiroCyclotomicCompletions","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done. Layers 1 and 3 each lack one piece of supporting API. The rigidity half of Layer 4 is in, including Habiro's proper-image results, but the joint Taylor comparison has only its framework. Layer 5 has its component decompositions but neither module exactness nor localization theorems. Layer 6 has only its first unit and value checks.

### Named results

- **Habiro's rigidity theorem**: for a domain `R` and a set of orders `S` connected over `R`, the Taylor expansion of `R[q]^S` at a root of `Φ_n`, `n ∈ S`, is injective, so connected completions with a positive order are domains ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective)).
- **Habiro's restriction theorem**: if every order of `S` is chained inside `S` to an order of `T ⊆ S` by adjacent orders, then restriction `R[q]^S → R[q]^T` is injective ([restrict_injective_of_chain](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Restrict/Injective.html#TauCeti.CycloCompletion.restrict_injective_of_chain)).
- **Habiro's Proposition 7.4 and proper Taylor images**: restrictions from two adjacent orders to one, from the divisors of `n` to those of `m`, and from all orders to a finite set are injective but not surjective. The Taylor maps of the full ring are not surjective either ([restrict_pair_not_surjective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Restrict/Image.html#TauCeti.CycloCompletion.restrict_pair_not_surjective), [taylorAt_pos_not_surjective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Image.html#TauCeti.CycloCompletion.taylorAt_pos_not_surjective)).
- **The component decomposition**: `R[q]^S` is the product of its completions at the non-comaximality classes, as topological algebras with restrictions as components. When `Δ` is a unit, the full ring splits over the valuation classes at the primes of `Δ` ([comaximalComponentEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Comaximal.html#TauCeti.CycloCompletion.comaximalComponentEquiv), [valuationOrdersEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.valuationOrdersEquiv)).
- **Close-root re-expansion**: for close roots in a common p-adically complete algebra, the Taylor expansion at `ζ'` is the convergent translate by `ζ'-ζ` of the one at `ζ` ([taylorAt_reexpansion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Reexpansion.html#TauCeti.CycloCompletion.taylorAt_reexpansion)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) has a [universal property](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Topology.html#TauCeti.CycloCompletion.existsUnique_continuous_comp_fromPoly_eq) and three presentations: factorial, [order-adic](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/OrderAdic.html#TauCeti.CycloCompletion.orderAdicEquiv), and [Laurent](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Laurent.html#TauCeti.CycloCompletion.fromLaurent), with `q⁻¹ = Σ qⁿP_n`.
- **Normalized digits with arithmetic**: the unique expansion `Σ a_n P_n`, `deg a_n ≤ n` ([existsUnique_factorialExpansion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Expansion.html#TauCeti.CycloCompletion.existsUnique_factorialExpansion)), now multiplies by [finite normalization](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Expansion.html#TauCeti.CycloCompletion.factorialDigit_mul). The [digit basis](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Factorial/DigitBasis.html#TauCeti.factorialDigitBasis) supplies the finite coordinates that the matrix theory of §4.7 needs.
- **The universal Taylor product and the joint Taylor map**: [TaylorProduct](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/TaylorProduct.html#TauCeti.TaylorProduct) carries the weighted filtration with rank-`N` [graded pieces](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/TaylorProduct/Graded.html#TauCeti.TaylorProduct.gradedEquiv), and [ι](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Joint.html#TauCeti.CycloCompletion.iota) maps the full ring into it. Together they set up the filtered comparison of §4.6.

### Roadmap coverage

- **Layer 2** is done: factorial series, digits, digit multiplication, `q⁻¹` and the Laurent map.
- **Layer 1** is done except that coefficient change has not been shown to commute with the order-adic presentation.
- **Layer 3** has the exponential coordinate and the close-root identities. It lacks a standalone shift map `τ_c` with its zero-shift, composition and inverse laws.
- **Layer 4** is partial. §§4.1–4.3 are in, apart from the resultant formula and the isomorphism case of the one-step theorem. In §4.4 the non-surjectivity results are in, but evaluation uniqueness is not. §4.5 is in, apart from the factorial graded equivalence. §4.6 has `ι` and the simultaneous remainder map. §§4.7–4.8 have not begun.
- **Layer 5** is partial. §5.2 is in, apart from the rational identification `ℚ(ζ_n)[[q-ζ_n]]`. In §5.3 the decomposition and idempotents over `ℤ[1/Δ]` are in. §5.4 has localization at an idempotent but not Propositions 7.2–7.3. §5.1 has only generic module limits and regularity of `P_N`, and §5.5 has not begun.
- **Layer 6** is partial. The unit criterion for `1-q`, the alternating-sum units, `F(1)` and `F(-1)` are in. The matrix, projector and mod-two calculations are not.

## The frontier

- **Joint Taylor injectivity and the rational isomorphism** (§4.6): prove `u^{⌊n/m⌋} ∣ P_n(z_m(1-u))` and the leading coefficient `D_{m,l}`. Add the factorial graded equivalence `R[q]/(1-q^N) ≃ H_{R,N}/H_{R,N+1}`. Then deduce injectivity of `ι` and `H_R ≃ TaylorProduct R` over `ℚ`.
- **Evaluation uniqueness** (§4.4): universal values at infinitely many orders adjacent to one order determine an element. The universal-values map exists, but its injectivity does not.
- **Exact module completion** (§5.1): define the cyclotomic completion of `M[q]`, prove the block decomposition and exactness, and give the finitely presented tensor comparison. §5.5 follows.
- **Domain components and all-values injectivity over `ℤ[1/Δ]`** (§5.3): these need Galois descent. Propositions 7.2–7.3 in §5.4 need the integral domain `H_ℤ` and the Laurent map, which are both available.
- **Integral matrices and congruences** (§§4.7–4.8, §6.2): these need the finite comparison maps from the first bullet.
