<!--tauceti-status:v1 {"roadmap":"MotivicStructuresInModuliOfCurves","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"tautological rings, kappa classes, boundary exact sequences, cusp realizations and the Chow comparison (§§0.1–0.2, 0.4–0.6)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","remaining":"stack presentation of H_g and passage from forms to curves (§8.1), marked counts (§8.3), the quadric sieve (§§8.4–8.14)","state":"partial"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"},{"id":"Layer 12","state":"unassessed"}],"readme_sha":"634957d5e386dc8cd5858b3a0f1580cbbafbad1592dc5e6cfe72e39993a76008","roadmap":"MotivicStructuresInModuliOfCurves","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: MotivicStructuresInModuliOfCurves

This file documents the status of the MotivicStructuresInModuliOfCurves roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two pieces are in place. The first is the stable-pair order of Layer 0 (§0.3), which is complete. The second is the binary-form half of the first hyperelliptic Frobenius moments in Layer 8 (§8.2, with the form count from §8.1). The rest of Layer 0 has not begun, nor has anything that passes from forms to hyperelliptic curves. This is the first report for the roadmap, and it can only see the work in its own window. The README notes that Mathlib and Tau Ceti have no stack of stable curves, so most later statements cannot yet be stated in Lean.

### Named results

- **Vanishing of the odd hyperelliptic moments**: over a finite field of odd characteristic, every odd power of the Frobenius trace sums to zero over the squarefree binary forms of degree `2g + 2` ([`sum_hyperellipticTrace_pow_of_odd`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.sum_hyperellipticTrace_pow_of_odd)).
- **The second hyperelliptic moment**: over the same forms, the squared traces sum to `(q² − 1)(q² − q)(q^{2g} − 1)`. This is `#G(𝔽_q)` times the roadmap's curve-weighted value `q^{2g} − 1` ([`sum_hyperellipticTrace_sq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.sum_hyperellipticTrace_sq)).
- **The count of hyperelliptic forms**: for `g ≥ 1` there are `(q − 1)(q^{2g+2} − q^{2g})` squarefree polynomials of degree `2g + 2` or `2g + 1`. This is the numerator of `#H_g(𝔽_q) = q^{2g−1}` in §8.1 ([`card_hyperellipticPolynomials`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.card_hyperellipticPolynomials)).
- **Vertices of a stable graph precede the whole**: in a stable graph with at least one edge, each vertex's pair `(g_v, n_v)` lies strictly below the total pair in the stable-pair order ([`DualGraph.IsStable.stablePairPrecedes`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.DualGraph.IsStable.stablePairPrecedes)).

### Notable definitions and infrastructure

- **The stable-pair order** ([`StablePairPrecedes`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.StablePairPrecedes)) is [well founded](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.wellFounded_stablePairPrecedes), so the boundary inductions of Layers 2, 4 and 9 have an order to run along.
- **The hyperelliptic Frobenius trace** ([`hyperellipticTrace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.hyperellipticTrace)) is minus the quadratic-character sum over the points of `ℙ¹`, including the point at infinity. Rescaling the equation multiplies it by `χ(c)`, which is the quadratic twist that kills the odd moments.
- **Equidistribution of monic polynomial values** at one or two points ([`sum_comp_eval_eval_monic_natDegree_eq_smul_sum`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Monic/Count.html#TauCeti.Polynomial.sum_comp_eval_eval_monic_natDegree_eq_smul_sum)). Together with the weighted square-times-squarefree decomposition, it reduces character sums over squarefree forms to sums over all monic polynomials.

### Roadmap coverage

Layer 0 is partial: §0.3 is done, with every item of its API, while the tautological rings, kappa classes, boundary exact sequences, cusp realizations and Chow comparison (§§0.1–0.2, 0.4–0.6) have not landed. Layer 8 is partial. §8.2 is proved at the level of binary forms only, and of §8.1 only the form count exists, without the stack presentation or the count of `H_g`. §§8.3–8.14, including the whole genus-four quadric sieve, are not established. Layers 1–7 and 9–12 are unassessed: nothing for them is in this window, and this first report has no earlier record to draw on.

## The frontier

- **Hyperelliptic curves from binary forms (§8.1)**: present `H_g` over `ℤ[1/2]` as the quotient of nonsingular binary forms by `GL₂/μ_{g+1}`, and prove this group connected with `(q² − 1)(q² − q)` points. Lang's theorem then divides the form-level count and moments by `#G(𝔽_q)` to give `#H_g = q^{2g−1}` and the curve-weighted moments of §8.2. This needs EquivariantIntersectionTheory §3.3 and WeilConjectures WC.1.
- **Hyperelliptic counts with up to three markings (§8.3)**: for odd `q` this is an expansion of falling factorials of `q + 1 − a_C` in the moments now available. It waits on the passage to curves above. Characteristic two needs Bergström's separate computation.
- **Quadric surfaces over finite fields (§8.4)**: classify geometrically irreducible quadrics in `ℙ³` into three orbits and compute their stabilizer orders. This needs only quadratic forms over finite fields, and it is the entry point of the genus-four sieve.
- **The rest of Layer 0 (§§0.1–0.2, 0.4–0.6)**: tautological rings, kappa classes and boundary sequences all live on `M̄_{g,n}`, which the README says neither Mathlib nor Tau Ceti has. They are blocked on the moduli stacks themselves.
- **The genus-four point counts**: these are the one summit statable in Lean today. They need the sieve of Layer 8 and the boundary counts of Layer 9, which have not begun.
