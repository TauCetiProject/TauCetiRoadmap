<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkateshPartII","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","remaining":"classical adjoint profiles (§8.1), coefficient inequalities (§8.5), hypersurface Hodge numbers and asymptotics (§§8.6–8.7), normal limits (§8.8), §8.9","state":"partial"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"69915ec7c8a071b99ca5cd576938ed6fe067a798e60ca092a73e638a34b738d8","roadmap":"MordellLawrenceVenkateshPartII","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: MordellLawrenceVenkateshPartII

This file documents the status of the MordellLawrenceVenkateshPartII roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has begun in the evidence available. Layer 8, the combinatorial lane, has its first three sections done. The Eulerian difference law is defined, its second moment is known, it is log-concave, and its central mass is at most one half. That finishes the purely Eulerian inputs to the classical adjoint profiles. The profiles themselves, the hypersurface Hodge numbers and the asymptotic estimates have not begun.

### Named results

- **The central Eulerian convolution mass is at most one half**: for `n ≥ 2`, two independent descent counts of uniformly random permutations of `Fin n` coincide with probability `β₀ ≤ 1/2`. Equivalently, `2·Σ_(q<n) A(n, q)² ≤ (n!)²`, the inequality to which the `GL`, `GSp` and `GO` adjoint-profile bounds of §8.1 reduce ([`eulerianDifferenceLaw_zero_le_one_div_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/CentralMass.html#TauCeti.eulerianDifferenceLaw_zero_le_one_div_two), [`two_mul_sum_range_eulerianNumber_sq_le_factorial_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/CentralMass.html#TauCeti.two_mul_sum_range_eulerianNumber_sq_le_factorial_sq)).
- **Log-concavity of the difference law**: `β_j β_(j+2) ≤ β_(j+1)²` for every integer `j`, so the ratios `β_(j+1)/β_j` decrease along the support ([`eulerianDifferenceLaw_mul_eulerianDifferenceLaw_add_two_le_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.eulerianDifferenceLaw_mul_eulerianDifferenceLaw_add_two_le_sq)).
- **The second moment of the difference law**: for `n ≥ 2`, `Σ_j j²·β_j = (n + 1)/6` ([`sum_Ioo_sq_mul_eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.sum_Ioo_sq_mul_eulerianDifferenceLaw)). It is twice the variance `(n + 1)/12` of the descent number ([`three_mul_sum_range_two_mul_sub_sub_one_sq_mul_eulerianNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/Moments.html#TauCeti.three_mul_sum_range_two_mul_sub_sub_one_sq_mul_eulerianNumber)).
- **The difference law as an adjoint weight profile**: if `V` carries weight `q` with multiplicity `d·A(n, q)`, then `N²·β_j` counts the weight-`j` pairs in `End(V)`. This is how the `GL` adjoint profile of §8.1 is read off from `β` ([`factorial_mul_sq_mul_eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.factorial_mul_sq_mul_eulerianDifferenceLaw)).

### Notable definitions and infrastructure

- **The Eulerian descent and difference laws**: `α_q = A(n, q)/n!`, extended by zero over `ℤ`, and `β_j = Σ_q α_q·α_(q−j)` ([`eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.eulerianDifferenceLaw)). They come with exact support, symmetry and the self-convolution form `β_j = (α ∗ α)_(n−1+j)`. Extending by zero means shifted indices need no case splits.
- **The squared Eulerian polynomial**: the coefficients of `Gₙ²` are `(n!)²·β`, shifted by `n − 1` ([`coeff_eulerianPolynomial_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.coeff_eulerianPolynomial_sq)). This connects `β` to the real-rootedness of `Gₙ` ([`splits_map_eulerianPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/RealRooted.html#TauCeti.splits_map_eulerianPolynomial)), which is available in the tree.

### Roadmap coverage

Layer 8 is partial. §§8.2–8.4 are done: the difference law with its API, its mean, second moment and log-concavity, and the central-mass bound. Searches of the index for the rest of Layer 8 found nothing:

- the classical adjoint profiles of §8.1 (the `h⁰` counts for `GL`, `GSp` and `GO` and the inequality `2h⁰ < dim H + rank H`)
- the coefficient inequalities of §8.5
- the primitive Hodge numbers of projective hypersurfaces in §8.6 and their Eulerian asymptotics in §8.7
- the normal-limit estimates of §8.8
- the large-`n`, large-`d` inequalities of §8.9.

Layers 0–7, 9 and 10 cover the Hodge–Deligne realizations, coefficient systems, semilinear groups, period transfer, balanced monodromy and gradeds, the coefficient and Lawrence–Venkatesh theorems, and both applications. Searches for their central objects found no declarations that realise them. These include Hodge–Deligne systems, strong balance, adjoint Hodge profiles and hypersurface parameter spaces. The tree does hold related supplier work, such as the Lawrence–Venkatesh semilinear-centralizer dimension bound, but it is not the group-scheme statement of §2.2. The evidence does not settle these layers, so they stay unassessed.

## The frontier

- **Classical adjoint profiles (§8.1)**: prove `2h⁰ < dim H + rank H` for the geometric `GL`, `GSp` and `GO` choices. The Eulerian input (§8.4 and the `End(V)` identity) is in place. What remains is the `Sym²` and `Λ²` multiplicity counts, the parity restriction for `GO`, and the profile definitions of §2.7 together with the multiplicities of SheafConvolutionOnAbelianVarieties §3.3.
- **Enough independent factors (§8.5)**: the limiting argument in `c` follows once §8.1 and the top-weight function of §2.7 exist.
- **Normal-limit estimates (§8.8)**: the second-moment bound and log-concavity are both available now. The blocker is the central limit theorem for descents (gap:eulerian-central-limit), and the index holds nothing for it.
- **Primitive Hodge numbers of projective hypersurfaces (§8.6)**: the coefficient formula in `(1 + t + … + t^(d−2))^(n+1)`. It is blocked on the Griffiths residue description of ComplexComparisonPartII §C5.8. The README's route from there to §8.7 uses Worpitzky's identity, which the tree already has.
- **Layers 0–2 foundations**: Hodge–Deligne systems and the semilinear coefficient normalizer are the entry points for every main theorem. Nothing realising them was found.
