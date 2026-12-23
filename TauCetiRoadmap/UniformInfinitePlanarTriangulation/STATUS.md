<!--tauceti-status:v1 {"roadmap":"UniformInfinitePlanarTriangulation","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"LocallyFiniteMap, rooted maps and balls, the Polish local space with its convergence criteria, realization and one-endedness","state":"untouched"},{"id":"Layer 2","remaining":"triangulationCount/diskSet tied to Krikun's number; the partition function Z(p) and Boltzmann disk (2.2); the root surgery (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the step law ν, the harmonic function h and markovConstant_eq, the perimeter kernel and its chain","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"af2f2e5917284174aca2122bca59f62b75b64046d8a2112b2d94f5d46f4a9532","roadmap":"UniformInfinitePlanarTriangulation","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: UniformInfinitePlanarTriangulation

This file documents the status of the UniformInfinitePlanarTriangulation roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the analytic half of Layer 2's counting section (2.1) exists: Krikun's closed-form number, its asymptotics and the count-ratio limit. Nothing ties that number to maps yet. The local topology (Layer 1), gluing and peeling (Layer 3), the perimeter kernel (Layer 4) and the infinite triangulations and the UIPT (Layer 5) have not begun.

### Named results

- **The asymptotic count of triangulations of a polygon**: the right-hand side of Krikun's formula satisfies `a(n, p) ∼ C(p) (12√3)ⁿ n^(-5/2)` as `n → ∞` ([`TauCeti.isEquivalent_krikunNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.isEquivalent_krikunNumber)). This is stated for the formula, not for a count of maps.
- **The count-ratio limit**: `(n − k) a(n − k, p) / (n a(n, p₀)) → (C_p/C_{p₀}) (12√3)^(-k)`. This limit drives the Markov property of Layer 5 ([`TauCeti.tendsto_krikunNumber_ratio`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.tendsto_krikunNumber_ratio)).
- **Stirling's formula with a real shift**: `Γ(x + a) ∼ √(2π) x^(x + a − 1/2) e^(−x)` as `x → ∞`, for any fixed real `a` ([`Real.isEquivalent_Gamma_add_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Remainder.html#Real.isEquivalent_Gamma_add_atTop)).

### Notable definitions and infrastructure

- **Krikun's and Budzinski's constants**: [Krikun's constant](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.krikunConstant) `C(p)` and [Budzinski's constants](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.markovConstant) `C_p = 2√3 · 3^p · p · C(2p, p)`. They are positive for `p ≥ 1` and differ by the factor `72√(6π)`. `C_p` is the weight in the Markov property of Layer 5 and enters the harmonic function of Layer 4.
- **Double factorials as Gamma quotients**: [`Real.doubleFactorial_add_two_mul_mul_Gamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Basic.html#Real.doubleFactorial_add_two_mul_mul_Gamma). It turns Krikun's number into Gamma form ([`TauCeti.krikunNumber_eq_Gamma`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.krikunNumber_eq_Gamma)). The same device should serve the partition function `Z(p)` of 2.2.

### Roadmap coverage

Layer 2 is partial. Of 2.1, the constants, the asymptotics and the count-ratio limit are proved for Krikun's closed form. Still to come are `triangulationCount`, `diskSet` with `ncard_diskSet`, and Krikun's formula in these variables, which is what would make those limits statements about triangulations. None of 2.2 (the critical partition function and the Boltzmann disk) or 2.3 (sphere triangulations and the root surgery) is in the tree. Layers 1, 3, 4 and 5 are untouched. A search of the tree index finds no locally finite maps, rooted maps or local space, no gluing or peeling, and no perimeter step law, harmonic function or kernel. The existing `TauCeti.CombinatorialMap` modules supply finite maps, planarity and Euler's formula, and `TauCeti.LocallyFiniteTree` supplies the Polish local topology for trees that the roadmap uses as its pattern. The tree index contains none of PlanarMaps' rooted classes, simple-boundary triangulations or combinatorial Krikun count.

## The frontier

- **Connecting Krikun's number to triangulations**: define `triangulationCount` and `diskSet` and prove `triangulationCount_eq`. Then the proved asymptotics and ratio limit become `isEquivalent_triangulationCount` and `tendsto_countRatio` almost verbatim. This is blocked on PlanarMaps' rooted classes, `IsSimpleBoundaryTriangulation` and its `krikun` (3.4), none of which the tree index holds.
- **The critical partition function (2.2)**: `Z(1) = (2 − √3)/4` and `Z(p) = 6^p (2p − 5)!!/(8√3 p!)`, its generating function, and the Boltzmann disk as a probability measure. The closed forms and sums need only analysis. The identification of `Z` as a sum over maps needs the count above.
- **The perimeter step law and harmonic function (4.1–4.2)**: `ν`, `h(p) = 2p · 4^(−p) · C(2p, p)`, `markovConstant_eq` and harmonicity. These are purely analytic given 2.2's sums, and Budzinski's constants are already in place.
- **The local space (Layer 1)**: `LocallyFiniteMap`, finite rooted maps with their balls, `LocalMap` with Polishness and the convergence criteria, and realization. The locally finite tree development is a template, but the rooted-class rigidity of PlanarMaps is a prerequisite for balls and realization.
- **Peeling and the UIPT (Layers 3 and 5)**: everything remains, and this work waits on Layers 1, 2 and 4.
