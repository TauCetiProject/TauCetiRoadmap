<!--tauceti-status:v1 {"roadmap":"NoncommutativeGeometry","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
# Status: NoncommutativeGeometry

This file documents the status of the NoncommutativeGeometry roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** N1's algebraic cyclic theory is largely done, now including Morita invariance. N4's Dixmier traces are complete apart from the weak-Schatten comparisons. N2, N3, N5 and N6 are partial: the pairings, index pairings, spectral triples and torus calculus exist, but no character, index theorem or torus computation does. N7 has not begun.

### Named results

- **Matrix Morita invariance** — extending cochains by the matrix trace is a bijection on cyclic cohomology over a ℚ-algebra ([`cyclicCohomology.bijective_matrixExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Morita.html#TauCeti.cyclicCohomology.bijective_matrixExtension)). It is also a bijection on periodic cyclic cohomology over any commutative ring ([`periodicCyclicCohomology.bijective_matrixExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Morita.html#TauCeti.periodicCyclicCohomology.bijective_matrixExtension)).
- **The SBI exact sequence** — for a unital algebra, HH → H(Tot) → H(Tot) → HH is exact at every term, at [S](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/ExactSequence.html#TauCeti.exact_cyclicTotalHomologyConnesB_cyclicTotalHomologyPeriodicity), [B](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/ExactSequence.html#TauCeti.exact_homologyMap_cyclicTotalComplexToHochschild_cyclicTotalHomologyConnesB) and [I](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Periodicity.html#TauCeti.exact_cyclicTotalHomologyPeriodicity_homologyMap_cyclicTotalComplexToHochschild). Over ℚ the total complex computes cyclic cohomology.
- **Connes' pairings on algebraic K-theory** — the odd pairing factors through [K₁ = GL∞/E∞](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/OddPairing/AlgebraicK1.html#TauCeti.AlgebraicK1.oddPairing) and through relative K₁. The even pairing factors through [K₀ of finitely generated projective modules](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/EvenPairing/AlgebraicK0.html#TauCeti.cyclicCohomology.evenPairingK0).
- **Dixmier traces as zeta residues** — if T ∈ L^(1,∞) and (s−1)Σaⱼ(T)ˢ → L as s ↓ 1, then Tr_ω(T) = L for every generalized limit ω ([`dixmierTrace_eq_of_tendsto_sub_one_mul_tsum_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/DixmierTrace/Basic.html#TauCeti.dixmierTrace_eq_of_tendsto_sub_one_mul_tsum_rpow)). This rests on the [logarithmic Tauberian theorem](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/LogarithmicTauberian.html#TauCeti.tendsto_sub_one_mul_tsum_rpow_iff_tendsto_sum_div_log).
- **The Baaj–Julg theorem** — for a spectral triple, the bounded transform F_D = D(1+D²)^(−1/2) has compact commutators [F_D, π(a)] ([`isCompactOperator_commutator_boundedTransform`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/BoundedTransform.html#TauCeti.SpectralTriple.isCompactOperator_commutator_boundedTransform)). So every spectral triple [yields a Fredholm module](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/BoundedTransform.html#TauCeti.SpectralTriple.toFredholmModule).

### Notable definitions and infrastructure

- **Index pairings of Fredholm modules.** The [even](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/IndexPairing.html#TauCeti.EvenFredholmModule.indexPairing) and [odd](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/IndexPairing.html#TauCeti.FredholmModule.oddIndexPairing) pairings are Fredholm indices of compressions. They are invariant under unitary equivalence and compact perturbation, and additive on direct sums. With the [normalization](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/FredholmModule/Normalization.html#TauCeti.FredholmModule.normalize) to F² = 1 and the [conditional trace](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/TraceClass/ConditionalTrace.html#ContinuousLinearMap.conditionalTrace), these are the index side of N3's character index theorem.
- **Two descriptions of periodic cyclic cohomology.** [HP](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/PeriodicCohomology.html#TauCeti.periodicCyclicCohomology) is the direct limit under S, with [rescaled stage maps](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/PeriodicCohomology.html#TauCeti.periodicCyclicCohomology.fromCyclicCohomology) from HC that carry the README's constants. Separately, [(b, B) periodic cohomology](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/Periodic.html#TauCeti.normalizedPeriodicCohomology) is defined. What remains is to compare them.
- **The rotation algebra and the smooth torus.** The [rotation C*-algebra](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/RotationAlgebra/Basic.html#TauCeti.RotationAlgebra) is [universal](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/RotationAlgebra/Basic.html#TauCeti.RotationAlgebra.lift) for unitary pairs with UV = e^(2πiθ)VU. The [smooth torus](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SmoothTorus/Basic.html#TauCeti.SmoothNoncommutativeTorus) has its Fréchet topology, its derivations and gauge action, and the [curvature-trace formula](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SmoothTorus/Connection.html#TauCeti.SmoothNoncommutativeTorus.matrixCochainExtension_fundamentalCocycle_eq_rangeEndTrace) (φ#Tr)(e,e,e) = (2πi)⁻¹τ(Tr[∇₁,∇₂]).

### Roadmap coverage

- **N1 is partial.** Done:
  - the bicomplex comparison, SBI exactness and periodic cohomology;
  - Morita invariance;
  - S normalized as (n+3)⁻¹NS₀ and as the exterior product with σ₁;
  - universal forms and cycles;
  - normalized cochains and the (b, B) complex;
  - continuous cyclic cohomology.

  Missing: the HP comparison with the (b, B) totalization, homotopy invariance, the shuffle comparison, completed bar resolutions and the smooth-circle tensor identity.
- **N2 is partial.** It is unchanged: the relative K₀ pairing, topological homotopy, the Fréchet/C* transport and the calibrations are missing.
- **N3 is partial.** It has modules, perturbation, direct sums, degenerate modules, index pairings, normalization and Tr′. Missing are cycle homotopy, the agreement of the index before and after normalization, the characters τₙ and the index theorem.
- **N4 is partial.** It is done except for the weak-Schatten comparisons.
- **N5 is partial.** It has the eigenbasis calculus f(D), [even](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Basic.html#TauCeti.EvenSpectralTriple) and odd spectral triples, and the bounded transform. Missing are the Schatten bounds, δ-regularity and the Hochschild-class theorem.
- **N6 is partial.** Missing are the trace on A_θ, smooth-vector identification, spectral invariance and the HP computation.
- **N7 is untouched.**

## The frontier

- **The HP comparison** — prove that the rescaled stage maps identify the direct-limit HP with (b, B) periodic cohomology. Both sides and the constants c₂ₘ = (−1)ᵐ/(2m)! are already in place.
- **Fredholm-module characters and the index theorem** — build τₙ from Tr′ on a normalized p-summable module and show that it is cyclic. Then prove that its pairing equals the index pairing. That the index survives normalization also remains open.
- **The Hochschild-class theorem** — the δ-domains and regularity, Schatten bounds for [F_D, π(a)], then the Dixmier cocycle φ_ω. The residue formula it needs is now available.
- **Topological invariance of the pairings** — prove smooth homotopy invariance, then transport through K3 to C*-K-theory for inverse-closed Fréchet subalgebras.
- **The torus computations** — the faithful trace on A_θ and spectral invariance of M_n(𝒜_θ), then HP of 𝒜_θ. That last step needs N1's completed bar resolutions.
