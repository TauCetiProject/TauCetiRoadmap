<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkateshPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","remaining":"log-concavity of the difference law (§8.3), the central-mass bound β₀ ≤ 1/2 (§8.4), adjoint profiles (§8.1), and §§8.5–8.9","state":"partial"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"221d2ff0b70c212366a302fa8603fd575e64fe9d3ecb07ac8a52f2cc089a5e6c","roadmap":"MordellLawrenceVenkateshPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: MordellLawrenceVenkateshPartII

This file documents the status of the MordellLawrenceVenkateshPartII roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has begun in the evidence available. The only work on record is in Layer 8, the combinatorial lane: the Eulerian difference law is defined with its full §8.2 API and its first two moments, while log-concavity, the central-mass bound and everything downstream of them are still open.

### Named results

- **The second moment of the Eulerian difference law**: for `n ≥ 2`, the difference of two independent descent counts satisfies `Σ_j j²·β_j = (n + 1)/6`, the input to the tail arguments of §§8.4 and 8.8 ([`sum_Ioo_sq_mul_eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.sum_Ioo_sq_mul_eulerianDifferenceLaw)).
- **The variance of the descent number**: a uniformly random permutation of `Fin n`, `n ≥ 2`, has descent number of variance `(n + 1)/12`, proved here in the integer form `3·Σ_q (2q − (n − 1))²·A(n, q) = n!·(n + 1)` ([`three_mul_sum_range_two_mul_sub_sub_one_sq_mul_eulerianNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/Moments.html#TauCeti.three_mul_sum_range_two_mul_sub_sub_one_sq_mul_eulerianNumber)); the companion mean `(n − 1)/2` is [`two_mul_sum_range_mul_eulerianNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/Moments.html#TauCeti.two_mul_sum_range_mul_eulerianNumber).
- **The difference law as an adjoint weight profile**: if `V` carries weight `q` with multiplicity `d·A(n, q)`, so that `dim V = N = n!·d`, then `N²·β_j` counts the weight-`j` pairs in `End(V)`, which is what lets the `GL` adjoint profile of §8.1 be read off from `β` ([`factorial_mul_sq_mul_eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.factorial_mul_sq_mul_eulerianDifferenceLaw)).

### Notable definitions and infrastructure

- **The Eulerian descent law** `α_q = A(n, q)/n!`, extended by zero to all integers, with row symmetry `α_(n−1−k) = α_k` and total mass one ([`eulerianDescentLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.eulerianDescentLaw)). Extending by zero over `ℤ` lets the shifted indices of the convolution be written without case splits.
- **The Eulerian difference law** `β_j = Σ_q α_q·α_(q−j)` ([`eulerianDifferenceLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/DifferenceLaw.html#TauCeti.eulerianDifferenceLaw)), with exact support `|j| < n`, symmetry, mean zero, and both the pair-sum and the self-convolution description `β_j = (α ∗ α)_(n−1+j)`. The second form is the one a log-concavity argument would use.

### Roadmap coverage

Layer 8 is partial. §8.2 is done. §8.3 has its mean and second moment but not the log-concavity of `β`. §8.1 and §§8.4–8.9 have nothing on record: the classical adjoint profiles, the central-mass bound, the coefficient inequalities, the primitive Hodge numbers of projective hypersurfaces, their Eulerian asymptotics, the normal-limit estimates and the large-`n`, large-`d` inequalities. For Layers 0–7, 9 and 10 (the Hodge–Deligne realizations, coefficients, semilinear groups, period transfer, balance, the coefficient and Lawrence–Venkatesh theorems, and both applications), the supplied evidence shows no landed work and gives no earlier assessment, so their state is not established here.

## The frontier

- **Log-concavity of the difference law (§8.3)**: show that `β` is log-concave on `−(n − 1) ≤ j ≤ n − 1`. This needs log-concavity of each Eulerian row and its preservation under reflection and convolution, both recorded as gaps in ClassicalArithmeticCompletion §2.56.
- **Central mass at most one half (§8.4)**: prove `2·Σ_(q<n) A(n, q)² ≤ (n!)²` for `n ≥ 2`. The tail comparison for `n ≥ 8` needs log-concavity together with the second moment that has already landed. The cases `2 ≤ n ≤ 7` are finite integer computations and could be done now.
- **Classical adjoint profiles (§8.1)**: prove `2h⁰ < dim H + rank H` for the geometric `GL`, `GSp` and `GO` choices. With the `End(V)` multiplicity identity in hand, this reduces to §8.4 plus the `Sym²` and `Λ²` counts, and it also needs §2.7 and SheafConvolutionOnAbelianVarieties §3.3.
- **Primitive Hodge numbers of projective hypersurfaces (§8.6)**: the coefficient formula in `(1 + t + … + t^(d−2))^(n+1)`. It is blocked on gap:griffiths-residue-hodge-filtration in ComplexComparisonPartII.
- **Normal-limit estimates (§8.8)**: the uniform second-moment bound this requires is now available. The central limit theorem for descents (gap:eulerian-central-limit) is still the blocker.
