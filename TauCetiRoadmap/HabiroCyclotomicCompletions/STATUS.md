<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4: the cofinal presentation of the full ring by the ideals ((q^m-1)^k)","state":"partial"},{"id":"Layer 2","remaining":"digit multiplication with finite normalization (§2.2), the inverse of q and the Laurent presentation (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the exponential Taylor coordinate (§3.1), convergent re-expansion and the close-root Taylor identity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"§§4.4–4.8: evaluation uniqueness, non-surjectivity, universal Taylor collections and the integral image; §4.1's resultant formula","state":"partial"},{"id":"Layer 5","remaining":"§5.1 module completion, the unit-order and rational case of §5.2, and localization in §§5.3–5.5","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3a34643b4472678ed6dc1bc956200038cb8e607246482ef8e3b09ae91d93968a","roadmap":"HabiroCyclotomicCompletions","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The completions `R[q]^S` are built with their topology, universal property, factorial digits and q-series toolkit. Habiro's restriction and Taylor rigidity theorems, the summit of Layer 4's first half (§§4.1–4.3), are now proved. Layers 1–5 are all partial. The biggest gaps are close-root re-expansion, evaluation uniqueness, the integral Taylor image (§§4.4–4.8) and most of Layer 5. The reference calculations of Layer 6 have not begun.

### Named results

- **Habiro's rigidity theorem**: for a domain `R` and a set of orders `S` connected over `R`, the Taylor expansion of `R[q]^S` at a root of `Φ_n`, `n ∈ S`, is injective. As a consequence a connected completion with a positive order is a domain ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective), [isDomain_of_isCycloAdjConnected](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.isDomain_of_isCycloAdjConnected)).
- **Habiro's restriction theorem**: if every order of `S` is joined inside `S` by a chain of adjacent orders to an order of `T ⊆ S`, then restriction `R[q]^S → R[q]^T` is injective. Over `ℤ` the full ring embeds in every nonempty restriction ([restrict_injective_of_chain](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/RestrictInjective.html#TauCeti.CycloCompletion.restrict_injective_of_chain)).
- **The comaximal decomposition**: when the parts of a cover of `S` have pairwise coprime cyclotomic polynomials, `R[q]^S` is the product of the part completions as topological algebras, with restrictions as components ([comaximalEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Comaximal.html#TauCeti.CycloCompletion.comaximalEquiv)).
- **Habiro's Proposition 6.1**: if infinitely many orders of `S` are nonzero in a domain over `R`, the topology of `R[q]^S` is adic for no ideal. This covers the full Habiro ring over any nonzero ring ([not_isAdic](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/NotAdic.html#TauCeti.CycloCompletion.not_isAdic)).
- **The normalized factorial expansion**: every element of the full Habiro ring is uniquely `Σ a_n(q) P_n(q)` with `deg a_n ≤ n`, and Kontsevich's `F` has every digit equal to one ([existsUnique_factorialExpansion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/FactorialExpansion.html#TauCeti.CycloCompletion.existsUnique_factorialExpansion), [factorialDigit_kontsevich](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Series.html#TauCeti.CycloCompletion.factorialDigit_kontsevich)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) is indexed by actual cyclotomic products. Its [universal property](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Topology.html#TauCeti.CycloCompletion.existsUnique_continuous_comp_fromPoly_eq) extends suitable polynomial maps uniquely and continuously, and it carries every later construction.
- **Order adjacency and monic separation** ([CycloAdjacent](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Adjacency.html#TauCeti.CycloAdjacent), [MonicSeparates](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Monic/Separation.html#TauCeti.MonicSeparates)) turn p-adic separation into chains along which restriction stays injective. The same machinery serves roots of unity, whose primitive roots are [connected](https://taucetiproject.org/docs/TauCeti/RingTheory/RootsOfUnity/Adjacency.html#TauCeti.isChainConnectedOn_setOf_isPrimitiveRoot) under Habiro's separation hypotheses.
- **Taylor maps and power maps**: the [Taylor expansion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor.html#TauCeti.CycloCompletion.taylorAt) at a root is natural in coefficients, root algebras and restriction. The [power maps](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Expand.html#TauCeti.CycloCompletion.expand) `q ↦ q^a` come with their evaluation and Taylor equations.

### Roadmap coverage

- **Layer 1** is done except for one item in §1.4, the cofinal presentation by the ideals `((q^m-1)^k)`. The non-adic theorem that closes §1.4 is in.
- **Layer 2** is unchanged: §2.1 is done, but digit multiplication (§2.2) and the inverse of `q` (§2.3) are untouched.
- **Layer 3** is partial. §3.1 lacks only the exponential coordinate, and §3.2 (naturality and power maps) is done. In §3.3 only the closeness of adjacent roots is in; convergent re-expansion and the close-root Taylor identity are not.
- **Layer 4** is partial. §§4.1–4.3 are essentially done; the resultant formula, and the isomorphism case of the one-step theorem, do not appear. §§4.4–4.8 are untouched.
- **Layer 5** is partial. Only the decomposition part of §5.2 is in: the two-part and many-part comaximal decompositions and the exact coprimality criterion.
- **Layer 6** is untouched.

## The frontier

- **Close-root re-expansion**: build the convergent shift `τ_c` on p-adically complete power series and prove `σ_{ζ'} = τ_{ζ'-ζ} ∘ σ_ζ` for close roots (§3.3). The closeness lemma for adjacent roots is already available.
- **Evaluation uniqueness and proper images**: injectivity of residues at infinitely many orders adjacent to one order, and non-surjectivity of restrictions and Taylor maps over `ℤ` (§4.4). Restriction injectivity and rigidity, its main inputs, are now in place.
- **The rest of §5.2 and module completion**: the unit-order and rational case of the component decomposition, and exact completion of polynomial modules `M[q]^S` (§5.1). These come before localization in §§5.3–5.5.
- **The unit `q` and digit arithmetic**: `q⁻¹ = Σ qⁿ P_n` with its Laurent presentation, and multiplication with finite normalization (§§2.2–2.3). Factorial series are ready for both.
- **The `(q^m-1)^k` presentation**: the last piece of §1.4.
