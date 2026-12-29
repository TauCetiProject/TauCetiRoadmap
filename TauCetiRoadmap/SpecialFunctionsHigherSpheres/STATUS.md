<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHigherSpheres","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"double-coset statement, Haar-to-sphere, normalized polar density with c_n, and the Gel'fand pair (SO(n), K_η)","state":"partial"},{"id":"Layer 2","remaining":"irreducible subrepresentations of L²(S^{n-1}) (2.2) and the H_l as exactly the class-one representations (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Gegenbauer generating function on the disc |z| \u003c 1 for general λ (3.2)","state":"partial"},{"id":"Layer 4","remaining":"addition theorem and reproducing property, Funk–Hecke, zonal spherical functions, Gegenbauer addition theorem, plane waves and Bochner","state":"partial"},{"id":"Layer 5","remaining":"branching norm constant (5.1); Gel'fand–Tsetlin basis and associated spherical functions (5.2)","state":"partial"},{"id":"Layer 6","remaining":"disc density and Gel'fand pair (6.1); H^{p,q} decomposition; disk bound and completeness; class one (6.4); 6.5–6.6","state":"partial"}],"readme_sha":"a7b4fde89dc4f545a5f2b2fb85e116bd6f5d90eff1252a2217f7124307e275d6","roadmap":"SpecialFunctionsHigherSpheres","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SpecialFunctionsHigherSpheres

This file documents the status of the SpecialFunctionsHigherSpheres roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The polynomial theory of both spheres is largely in place, along with the class-one uniqueness for `SO(n)`. That covers the dimension, branching and zonal harmonics on `ℝⁿ`, and the bidegree harmonics, disk polynomials and `U(n)`-zonal harmonic on `ℂⁿ`. The zonal polynomial is done except for the Gegenbauer generating function. The integral layer has begun with the Laplace integral, the bound and the orthogonality of the zonal polynomials. The addition theorem, Funk–Hecke, the spherical functions and everything in §§6.5–6.6 have not begun.

### Named results

- **The dimension of the spherical harmonics**: `dim H_l(ℝⁿ) = (2l + n - 2)(l + n - 3)!/((n - 2)! l!)`, with denominators cleared. This is proved for `n ≥ 3` ([`finrank_harmonicSubmodule_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Harmonic.html#MvPolynomial.finrank_harmonicSubmodule_mul)), and for `n = 2` when `l ≠ 0`.
- **Uniqueness of the zonal harmonic**: for `n ≥ 3` and a unit vector `η`, every harmonic of degree `l` invariant under the rotations fixing `η` is `p(η) Z_{l,η}` ([`eq_smul_zonalHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Uniqueness.html#TauCeti.eq_smul_zonalHarmonic)).
- **The Laplace integral**: for `n ≥ 3`, `ω_{n,l}(cos φ) = c'ₙ ∫₀^π (cos φ + i sin φ cos θ)^l sin^{n-3} θ dθ` ([`zonalPolynomial_eval_cos_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Laplace.html#TauCeti.zonalPolynomial_eval_cos_eq_integral)).
- **The branching decomposition**: for `m ≥ 1`, `H_l(ℝ^{m+1})` is the independent sum over `k ≤ l` of the images of `H_k(ℝᵐ)` under multiplication by `|x|^{l-k} ω_{m+1+2k,l-k}(x_{m+1}/|x|)` ([`harmonicSubmodule_eq_iSup_map_branchHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Branching.html#TauCeti.harmonicSubmodule_eq_iSup_map_branchHarmonic)).
- **Orthogonality of the disk polynomials**: for `α > -1`, the `R^α_{p,q}` are orthogonal on the unit disc with weight `(1 - |w|²)^α` and an explicit norm ([`integral_diskPolynomial_mul_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Disk/Orthogonality.html#TauCeti.integral_diskPolynomial_mul_conj)).

### Notable definitions and infrastructure

- **The zonal polynomial** [`zonalPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Polynomial.html#TauCeti.zonalPolynomial) `ω_{n,l}`, a terminating Gauss series. It now has its [Gegenbauer form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Gegenbauer.html#TauCeti.gegenbauer_eq_zonalPolynomial), a Jacobi form, its differential equation together with uniqueness of its polynomial solutions, and the bound `|ω_{n,l}| ≤ 1`.
- **The zonal harmonic** [`zonalHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Harmonic.html#TauCeti.zonalHarmonic) `Z_{l,η}`, which is harmonic, equals `ω_{n,l}(⟪η, x⟫)` on the sphere and is invariant under the stabilizer of `η`.
- **The `U(n)`-zonal harmonic** [`diskHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Disk/Harmonic.html#TauCeti.diskHarmonic), which lies in `H^{p,q}` and equals `R^{n-2}_{p,q}(⟪η, ξ⟫)` on the unit sphere.

### Roadmap coverage

All six layers are partial.

- **Layer 1.** The special orthogonal group [acts transitively on spheres](https://taucetiproject.org/docs/TauCeti/Geometry/Sphere/Unitary.html#TauCeti.isPretransitive_specialOrthogonalGroup_sphere), and the stabilizer of `η` is transitive on the parallel spheres for `n ≥ 3`. Invariance and the polar density exist only for the general uniform sphere law. Still missing: the double-coset statement, the Haar-to-sphere theorem and the Gel'fand pair.
- **Layer 2.** §2.1, the inequivalence of §2.2 and the uniqueness bullet of §2.3 are done. Still missing: the classification of irreducible subrepresentations and the characterization of the `H_l` as the class-one representations.
- **Layer 3.** Done except for the Gegenbauer generating function on the disc in §3.2. The value at one and the derivative of `C_l^{(λ)}` are in the tree.
- **Layer 4.** The bound and the orthogonality of the zonal polynomials are done. Not begun: the addition theorem, the reproducing property, Funk–Hecke, the spherical functions, the Gegenbauer addition theorem, and plane waves with Bochner's theorem.
- **Layer 5.** The harmonicity, decomposition and dimension of §5.1 are done. Still missing: the branching norm and §5.2.
- **Layer 6.** On the unit sphere of `ℂⁿ` the unitary group is [transitive](https://taucetiproject.org/docs/TauCeti/Geometry/Sphere/Unitary.html#Unitary.isPretransitive_unitSphere), but there is no disc density and no Gel'fand pair. The dimension counts of §6.2 are done; its decomposition and irreducibility are not. In §6.3, the bound and completeness of the disk polynomials are missing. In §6.4, everything except class-one uniqueness is done. §§6.5–6.6 have not begun.

## The frontier

- **Class one for `U(n)` (§6.4)**: show that a stabilizer-invariant element of `H^{p,q}` is `f(η) · diskHarmonic`. Like the real case, it needs the transitivity of the unitary stabilizer on the sets `{⟪η, ξ⟫ = w, |ξ| = r}`, and a uniqueness statement for the disk-polynomial coefficient recurrence.
- **The addition theorem (§4.1)**: the Riemannian eigenmap work proves that the reproducing kernel of `H_l` is isometry-invariant, with [diagonal `N / Vol(Sᵐ)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Eigenmap/Basic.html#TauCeti.Manifold.Eigenmap.sum_toContinuousMap_sq_eq_card_div_volume). With uniqueness of the zonal harmonic now proved, what remains is to identify this kernel with `dim H_l · ω_{n,l}(⟪x, y⟫)` and to state it against the normalized sphere measure.
- **Funk–Hecke (§4.3)**: uniqueness of the zonal harmonic is in place. This still needs the polar-angle density of §1.2 in the roadmap's form, with the constant `c_n`.
- **Gegenbauer generating function (§3.2)**: only the [Legendre case](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/GeneratingFunction.html#Real.hasSum_legP_mul_pow_of_abs_le_one) `λ = 1/2` was found. General `λ` is still to do.
- **Branching norm and Gel'fand–Tsetlin basis (§5.1–5.2)**: zonal orthogonality is now available. The polar-angle density in the roadmap's form is still needed.
