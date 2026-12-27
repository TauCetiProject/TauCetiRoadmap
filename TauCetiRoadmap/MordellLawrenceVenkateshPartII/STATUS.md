<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkateshPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"§2.5 restriction to G°, graded and splitting; §§2.1–2.4 and 2.6–2.11, including the adjoint Hodge profile and top-weight sum of §2.7","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","remaining":"coefficient inequalities (§8.5), hypersurface Hodge numbers and asymptotics (§§8.6–8.7), normal limits (§8.8), §8.9; tie §8.1 to §2.7 profiles","state":"partial"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"69915ec7c8a071b99ca5cd576938ed6fe067a798e60ca092a73e638a34b738d8","roadmap":"MordellLawrenceVenkateshPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: MordellLawrenceVenkateshPartII

This file documents the status of the MordellLawrenceVenkateshPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has begun. Layer 8 has §§8.1–8.4 done. That covers the Eulerian difference law, its moments, log-concavity and central-mass bound, and now the `GL`, `GSp` and `GO` adjoint inequalities stated as weight counts. Layer 2 has started: the comparison criterion for cocharacter filtrations of §2.5 is in place. The rest of Layer 2 and the other layers remain unestablished.

### Named results

- **The classical adjoint inequalities for Eulerian weights**: when `V` has weight `q` with multiplicity `d·A(n, q)`, the weight-zero multiplicity satisfies `2h⁰ < dim H + rank H`. This holds for `GL_N` and `GSp_N` when `n ≥ 2`, and for `GO_N` when `n ≥ 3` is odd ([`two_mul_count_zero_endWeights_eulerianWeights_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/AdjointProfile.html#TauCeti.two_mul_count_zero_endWeights_eulerianWeights_lt), [`two_mul_count_zero_gspAdjointWeights_eulerianWeights_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/AdjointProfile.html#TauCeti.two_mul_count_zero_gspAdjointWeights_eulerianWeights_lt), [`two_mul_count_zero_goAdjointWeights_eulerianWeights_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/AdjointProfile.html#TauCeti.two_mul_count_zero_goAdjointWeights_eulerianWeights_lt)). Equality for `GO₂` shows that the parity restriction is needed ([`two_mul_count_zero_goAdjointWeights_eulerianWeights_two_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/AdjointProfile.html#TauCeti.two_mul_count_zero_goAdjointWeights_eulerianWeights_two_one)).
- **Cocharacters with the same filtrations**: suppose the coordinate ring is projective. Then two cocharacters induce the same weight filtration on every representation exactly when a rational point of the dynamic parabolic of one conjugates it to the other ([`forall_weightFiltration_eq_iff_exists_mem_parabolic_conjCocharacter_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/WeightFiltration/Comparison.html#BialgHom.forall_weightFiltration_eq_iff_exists_mem_parabolic_conjCocharacter_eq)). One faithful representation suffices to test this ([`IsFaithful.weightFiltration_eq_of_forall_weightFiltration_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/WeightFiltration/Comparison.html#TauCeti.Comodule.IsFaithful.weightFiltration_eq_of_forall_weightFiltration_eq)).
- **The dynamic parabolic stabilizes the weight filtration**: a point lies in `P_μ` exactly when it preserves the filtration of `μ` on a representation whose matrix coefficients and their antipode images generate ([`mem_parabolic_iff_map_baseChange_weightFiltration_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/WeightFiltration/Faithful.html#BialgHom.mem_parabolic_iff_map_baseChange_weightFiltration_eq)).
- **The central Eulerian convolution mass is at most one half**: for `n ≥ 2`, `2·Σ_(q<n) A(n, q)² ≤ (n!)²`. This is the inequality to which the adjoint bounds reduce ([`eulerianDifferenceLaw_zero_le_one_div_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/CentralMass.html#TauCeti.eulerianDifferenceLaw_zero_le_one_div_two)).
- **Log-concavity of the difference law**: `β_j β_(j+2) ≤ β_(j+1)²` for every integer `j` ([`eulerianDifferenceLaw_mul_eulerianDifferenceLaw_add_two_le_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.eulerianDifferenceLaw_mul_eulerianDifferenceLaw_add_two_le_sq)).

### Notable definitions and infrastructure

- **Tensor filtrations** ([`TensorFiltration`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/TensorFiltration/Basic.html#TauCeti.TensorFiltration)): a decreasing, exhaustive, separated filtration of every finite comodule. It is strictly compatible with morphisms and multiplicative on tensor products. The filtration defined by a cocharacter is an example ([`TensorFiltration.ofCocharacter`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Cocharacter/TensorFiltration.html#TauCeti.TensorFiltration.ofCocharacter)). This is the carrier for the G-filtrations of §2.5 and for the adjoint profiles of §2.7.
- **Adjoint weight multisets**: the weights of `End(V)`, `Sym²(V)`, `Λ²(V)` and the Lie algebras of `GSp(V)` and `GO(V)` are computed from the weights of `V`, together with their multiplicity formulas ([`gspAdjointWeights`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/AdjointWeights.html#Multiset.gspAdjointWeights)). They let the §8.1 bounds be stated without the groups themselves.
- **The Eulerian difference law** `β_j = Σ_q α_q·α_(q−j)` with `α_q = A(n, q)/n!` ([`eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.eulerianDifferenceLaw)), with its support, symmetry, moments and the `End(V)` identification.

### Roadmap coverage

**Layer 8 is partial.** §§8.2–8.4 are done. §8.1 is done as a statement about weight multisets, but it is not yet attached to the adjoint Hodge profile of a G-filtration. Index searches found nothing for the other sections:

- the coefficient inequalities of §8.5
- the primitive Hodge numbers of projective hypersurfaces (§8.6)
- their Eulerian asymptotics (§8.7)
- the normal-limit estimates (§8.8)
- the large-`n`, large-`d` inequalities (§8.9)

**Layer 2 is partial.** In §2.5 the conjugacy criterion and the parabolic-as-stabilizer statement are done. Three parts of §2.5 are missing:

- restriction to `G°`
- the associated graded as a tensor functor
- splitting of every G-filtration

Searches found nothing realising the rest of the layer, including the semilinear coefficient normalizer (§2.1), G-objects (§2.4) and the adjoint Hodge profile with its top-weight sum (§2.7). The tree has supplier work on G-complete reducibility, but the rational semisimplification of §2.3 was not found.

**Layers 0, 1, 3–7, 9 and 10 stay unassessed.** These cover Hodge–Deligne systems, coefficient systems, period transfer, balanced monodromy and gradeds, the two non-density theorems and the hypersurface applications. Searches for their central objects, such as strong balance, semibalanced filtrations and hypersurface Hodge numbers, found nothing.

## The frontier

- **Adjoint Hodge profiles and top-weight sums (§2.7)**: define `h^a = dim gr^a Lie(G)` for a G-filtration and the piecewise-linear `T`, then identify the profiles of §8.1 with the weight multisets now in place. This is the nearest step, and it unblocks §8.5.
- **Enough independent factors (§8.5)**: the strict §8.1 inequality is proved. What remains is the limiting argument in `c`, which needs `T` and its monotonicity from §2.7.
- **Finishing §2.5**: restriction of G-filtrations to `G°`, the associated graded as a tensor functor, and splitting by a cocharacter in characteristic zero with reductive identity component.
- **Normal-limit estimates (§8.8)**: the second moment and log-concavity are available. The central limit theorem for descents is still missing, and the index holds nothing for it.
- **Primitive Hodge numbers of projective hypersurfaces (§8.6)**: blocked on the Griffiths residue description of ComplexComparisonPartII §C5.8. Worpitzky's identity, used on the way to §8.7, is already in the tree.
