<!--tauceti-status:v1 {"roadmap":"NoncommutativeGeometry","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
# Status: NoncommutativeGeometry

This file documents the status of the NoncommutativeGeometry roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** N1's algebraic cyclic theory is largely done, and N4's Dixmier traces lack only the weak-Schatten comparisons. N2, N3, N5 and N6 are partial, with no Fredholm character, index theorem or torus computation yet. N7 has not begun.

### Named results

- **Matrix Morita invariance** — extending cochains by the matrix trace is a bijection on cyclic cohomology over a ℚ-algebra ([`cyclicCohomology.bijective_matrixExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Morita.html#TauCeti.cyclicCohomology.bijective_matrixExtension)), and on periodic cyclic cohomology over any commutative ring.
- **The SBI exact sequence** — for a unital algebra, HH → H(Tot) → H(Tot) → HH is exact at every term, e.g. at [S](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/ExactSequence.html#TauCeti.exact_cyclicTotalHomologyConnesB_cyclicTotalHomologyPeriodicity).
- **Connes' pairings on algebraic K-theory** — the odd pairing factors through [K₁ = GL∞/E∞](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/OddPairing/AlgebraicK1.html#TauCeti.AlgebraicK1.oddPairing), and the even pairing through [K₀ of finitely generated projective modules](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/EvenPairing/AlgebraicK0.html#TauCeti.cyclicCohomology.evenPairingK0).
- **Dixmier traces as zeta residues** — if T ∈ L^(1,∞) and (s−1)Σaⱼ(T)ˢ → L as s ↓ 1, then Tr_ω(T) = L for every generalized limit ω ([`dixmierTrace_eq_of_tendsto_sub_one_mul_tsum_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/DixmierTrace/Basic.html#TauCeti.dixmierTrace_eq_of_tendsto_sub_one_mul_tsum_rpow)).
- **The Baaj–Julg theorem** — for a spectral triple, the bounded transform F_D = D(1+D²)^(−1/2) has compact commutators with π(a), so every spectral triple [yields a Fredholm module](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/BoundedTransform.html#TauCeti.SpectralTriple.toFredholmModule).

### Notable definitions and infrastructure

- **Index pairings, normalization and summability.** The [even](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/IndexPairing.html#TauCeti.EvenFredholmModule.indexPairing) and odd pairings are Fredholm indices of compressions, invariant under unitary equivalence and compact perturbation. Normalizing to F² = 1 by sine replacement and doubling [preserves the even pairing](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/Normalization.html#TauCeti.EvenFredholmModule.indexPairing_normalize). [p-summability](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/Summable.html#TauCeti.FredholmModule.IsSummable), [F, π(a)] ∈ S_p for 1 ≤ p ≤ ∞, passes through the doubling. It is exact when √(1−F²)π(a) ∈ S_p; with only the defects (F²−1)π(a) in S_p it holds [at every exponent q ≥ 2p](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/Summable.html#TauCeti.FredholmModule.IsSummable.double_of_mul_self_sub_one_mul).
- **The commutator derivation of an unbounded operator.** For closed, densely defined A, the [closed derivation](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/LinearPMap/CommutatorDomain.html#LinearPMap.commutator) δ_A = [A, ·] has the Leibniz and adjoint rules, iterated domains and a [smooth domain](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/LinearPMap/CommutatorDomain.html#LinearPMap.smoothCommutatorDomain) that is inverse-closed for self-adjoint A. It supplies the commutators [D, π(a)] of spectral triples.
- **The smooth torus and its cocycles.** The [smooth torus](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SmoothTorus/Basic.html#TauCeti.SmoothNoncommutativeTorus) has its Fréchet topology, faithful trace, derivations and gauge action. It has the [curvature-trace formula](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SmoothTorus/Connection.html#TauCeti.SmoothNoncommutativeTorus.matrixCochainExtension_fundamentalCocycle_eq_rangeEndTrace) (φ#Tr)(e,e,e) = (2πi)⁻¹τ(Tr[∇₁,∇₂]), and its fundamental cocycle is a [continuous cyclic cocycle](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SmoothTorus/ContinuousCocycle.html#TauCeti.SmoothNoncommutativeTorus.continuousFundamentalCocycle).

### Roadmap coverage

- **N1 is partial.** Done: the bicomplex comparison, SBI exactness, periodic cohomology, Morita invariance, the normalizations of S, universal forms and cycles, the (b, B) complex and continuous cyclic cohomology. Missing: the comparison of HP with the (b, B) totalization, homotopy invariance, the shuffle comparison, completed bar resolutions and the smooth-circle tensor identity.
- **N2 is partial.** The pairings descend to algebraic K-theory and are invariant under polynomial homotopy. Missing: the relative K₀ pairing, topological homotopy invariance, the Fréchet-to-C* transport and the calibrations.
- **N3 is partial.** It has modules, perturbation, direct sums, degenerate modules, index pairings, normalization with preservation of the even pairing, Tr′, and p-summability for 1 ≤ p ≤ ∞ with the doubling and square-root estimates. Missing: cycle homotopy, the sine-replacement summability bounds, exponents p < 1, continuity into the Schatten norm, the characters τₙ and the index theorem.
- **N4 is done except** for the weak-Schatten ideals L^(p,∞), p > 1, and their comparison with the logarithmic ideal. Only the Lorentz ideals L^(p,1) exist.
- **N5 is partial.** It has the eigenbasis calculus, even and odd spectral triples, the bounded transform, the commutator derivation and a [dimension condition](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Dimension.html#TauCeti.SpectralTriple.DimensionCondition) putting the resolvent in Schatten ideals. Missing: Schatten bounds for [F_D, π(a)], regularity with respect to [|D|, ·] and the Hochschild-class theorem.
- **N6 is partial.** Missing: the trace on the C*-algebra A_θ, the smooth-vector identification, spectral invariance of M_n(𝒜_θ) and the computation of HP.
- **N7 is untouched.**

## The frontier

- **Summable normalization of a general module** — prove the power-series commutator bounds for the sine replacement, so that S_p bounds on [F, π(a)] and (F²−1)π(a) give a summable module with F² = 1.
- **Fredholm-module characters and the index theorem** — build τₙ from Tr′ on a normalized p-summable module, prove that it is a cyclic cocycle, and show that its pairing is the index pairing.
- **The HP comparison** — prove that the rescaled stage maps identify the direct-limit HP with (b, B) periodic cohomology. Both sides are defined.
- **Regular spectral triples and the Hochschild-class theorem** — prove Schatten bounds for [F_D, π(a)], instantiate the commutator derivation at |D| and define regularity, then construct the Dixmier cocycle φ_ω.
- **The torus computations** — the faithful trace on A_θ and spectral invariance of M_n(𝒜_θ), then HP of 𝒜_θ. HP waits on N1's completed bar resolutions.
