<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's character formula χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩ (§1.7)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.7 sufficiency at the factor values, the Q = 1 cases of §§3.6/3.14/3.15, the §3.12 trace-GNS carrier, §3.13 beyond atomic traces, §3.9 C*-algebras","state":"partial"},{"id":"Layer 4","remaining":"factors, index and relative commutants of §4.2 onward; only the tail algebras, Wenzl dimensions and the inversion gauge exist","state":"partial"}],"readme_sha":"2974580f86b2eef4a9f2c28f67808d2b06b8fe739a27d24ee23fe31ded041223","roadmap":"TypeAHeckeAlgebras","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete. Layer 1 lacks only Ram's character formula. Layer 3 has Wenzl's real-parameter classification, the exhaustion by atomic models at `Q ≠ 1`, and the necessity half of the unit-circle classification. It lacks unit-circle sufficiency, the `Q = 1` cases and the operator-algebraic carriers. Layer 4 has its tail von Neumann algebras but nothing on index or entropy.

### Named results

- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Basic.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).
- **Wenzl's classification at real parameters** — for real nonzero q, including `q = ±1`, the Ocneanu trace is positive exactly when its projection parameter lies in [Wenzl's set](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/WenzlParam/Basic.html#TauCeti.positiveMarkovSet). That set is the closed interval between `1/(1+Q)` and `Q/(1+Q)` together with the discrete values `a_d(Q)` ([`TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint)).
- **Exhaustion by atomic models** — for real q with `Q ≠ 1`, every positive Markov trace on braids is a weighted sum of diagonal matrix coefficients of the signed checked representation, over a countable ordered alphabet of positive and negative letters ([`TauCeti.InfiniteTypeAHeckeAlgebra.exists_signedCheckedRep_trace_eq_ocneanuTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Exhaustion.html#TauCeti.InfiniteTypeAHeckeAlgebra.exists_signedCheckedRep_trace_eq_ocneanuTrace)).
- **The positive-real parabolic Pieri rule** — for real `q > 0`, the shuffle module `Sh_k(S^ν)` modelling `Ind(triv_k ⊠ S^ν)` is the product of the seminormal blocks `S^Λ` over the horizontal strips Λ/ν, each occurring once ([`TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_pi_seminormalBlockRep_shuffleRep`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Pieri.html#TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_pi_seminormalBlockRep_shuffleRep)). It also comes as an [orthogonal decomposition](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/HilbertPieri.html#TauCeti.TypeAHeckeAlgebra.exists_linearIsometryEquiv_piLp_range_shuffleHilbertRep_seminormalCentralIdempotent).

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) makes the Specht modules cell modules over every commutative ring. This carries the module theory to roots of unity.
- **The atomic trace on ℓ².** The [atomic trace](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/L2/Trace.html#TauCeti.TypeAHeckeAlgebra.l2AtomicTrace) is `x ↦ Tr(ρ(x) D^(⊗n))` for a [trace-class product density](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/TraceClass/ProductDensity.html#TauCeti.l2ProductDensity_mem_traceClass) on countable alphabets. It is positive, and it [equals the Ocneanu trace](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/L2/Trace.html#TauCeti.TypeAHeckeAlgebra.l2AtomicTrace_eq_ocneanuTrace) whenever the weights satisfy the slice identity. Countable models, and hence exhaustion, rest on it.
- **Tail von Neumann algebras** ([`AlgHom.tailVonNeumannAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/GNS/Tail.html#AlgHom.tailVonNeumannAlgebra)). These are the weak closures of the shifted tails in a Hilbert space representation, generated equally by the generators, the native projections or Wenzl's projections. With [bounded GNS actions](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/GNS/Basic.html#TauCeti.InfiniteTypeAHeckeAlgebra.continuous_leftMul_realParameter), they are where Layer 4's index computations start.

### Roadmap coverage

- **Layer 1 is partial.** Only §1.7 remains: Ram's deformed power sums exist, but the formula `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` does not. §1.10 is complete.
- **Layer 2 is done.**
- **Layer 3 is partial.** The following are done:
  - the involutions and the Jones quotient, Wenzl's projection and the `a_d` values, and the hyperbolic identities;
  - the ℓ² R-matrix of §3.10 and the generator-level Jimbo comparison of §3.11;
  - §3.6 apart from its `Q = 1` generating identity;
  - the `Q ≠ 1` half of §3.15, with the interval models of §3.14.

  The following are only partly there:
  - §3.7 has necessity, and the equivalence away from the roots `exp(±2πi/l)`, l ≥ 4;
  - §3.9 has the Bernoulli trace at τ = 0, but not the universal C⋆-algebras;
  - §3.12 has bounded GNS actions and the product density, but not the incomplete tensor product carrier or the trace-GNS comparison;
  - §3.13 is proved for atomic traces only.

  No regular trace of `S_∞` was found for the `Q = 1` parts of §§3.14–3.15.
- **Layer 4 is partial.** §4.1's tail algebras exist. §4.2 has Wenzl's dimensions `d_λ`, but not the factors, the index or the relative commutant. §4.15 has the inversion gauge on the word space, but not on the phase fixed algebra. §§4.3–4.14 and 4.16–4.18 are untouched.

## The frontier

- **Unit-circle sufficiency (§3.7).** Positivity of the traces `a_k(Q)` at `Q = exp(±2πi/l)`, 2 ≤ k ≤ l − 2, remains, through the alcove path algebra. [Wenzl's dimension](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/WenzlDimension.html#YoungDiagram.wenzlDimension) already detects the alcove. The subfactors of §4.2 wait on this.
- **The `Q = 1` cases (§§3.6, 3.14–3.15).** These need the generating identity at `Q = 1`, the regular trace of `S_∞`, and exhaustion by it and the finite models.
- **The trace-GNS carrier (§3.12).** The trace-GNS weak closure is still to be identified with the cyclic part of the product-state representation, which consumes the VonNeumannAlgebras incomplete tensor product.
- **Ram's formula (§1.7).** This needs a Hall inner product on symmetric functions. None was found in the tree; SchurWeyl §§7.5–7.6 is to supply it.
- **Universal C⋆-algebras (§3.9).** These are still to be identified with `C({0,1}^ℕ)` at τ = 0 and with ℂ² in the collapsing regimes.
