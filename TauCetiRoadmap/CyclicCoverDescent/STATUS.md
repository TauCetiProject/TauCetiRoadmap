<!--tauceti-status:v1 {"roadmap":"CyclicCoverDescent","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"R as coordinates of C minus ∞, ∞ a single rational point, the genus (p−1)(d−1)/2, and J(K) ≅ Cl(R) (0.2)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"e9b783b6b0066310374479d9b9ff281bb87561ee6e38bbac6d224675fd1ce1c1","roadmap":"CyclicCoverDescent","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: CyclicCoverDescent

This file documents the status of the CyclicCoverDescent roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebraic foundation has landed: the affine ring of `yⁿ = f(x)` is defined and proved to be a Dedekind domain, free of rank n over K[x]. The geometry of Layer 0 (the point at infinity, the genus, J(K) ≅ Cl(R)) and everything in Layers 1–3, including the descent theorem itself, have not begun.

### Named results

- **The affine ring of a cyclic cover is Dedekind** — if n is invertible in K, f is separable and n is coprime to deg f, then `K[x][y]/(yⁿ − f(x))` is a Dedekind domain ([`isDedekindDomain_coordinateRing_of_coprime`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.isDedekindDomain_coordinateRing_of_coprime)); a [version](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.isDedekindDomain_coordinateRing) assuming irreducibility of yⁿ − f(x) directly also holds. This is the roadmap's `isDedekindDomain_coordRing` target, in more generality than the odd-prime, characteristic-zero setting needs.
- **The rank over K[x]** — the affine ring is free of rank n over K[x] with basis 1, y, …, yⁿ⁻¹ ([`finrank_coordinateRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.finrank_coordinateRing)).
- **Irreducibility of Yⁿ − f** — over k[t], Yⁿ − f is irreducible when n is nonzero and coprime to deg f ([`irreducible_X_pow_sub_C_of_coprime_natDegree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/RatFunc/XPowSubCX.html#TauCeti.irreducible_X_pow_sub_C_of_coprime_natDegree)); this is what turns the hypothesis p ∤ d into the input of the Dedekind theorem.

### Notable definitions and infrastructure

- **The coordinate ring R** ([`CoordinateRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.CoordinateRing)), the ring `K[x][y]/(yⁿ − f(x))`, whose ideal class group is where every later layer computes: the action of ζ, the kernel of 1 − ζ and the (x − T) map are all to be stated on Cl(R).

### Roadmap coverage

Layer 0 is partial. Of 0.1, R is defined and shown to be a Dedekind domain, free of rank p over K[x]; still missing are its identification with the coordinate ring of C∖{∞}, the statement that ∞ is a single K-rational point totally ramified over x = ∞, and the genus `(p−1)(d−1)/2`. Section 0.2, `J(K) ≅ Cl(R)` compatible with ζ and base change, is untouched. Layers 1 (the isogeny φ = 1 − ζ, its kernel, the Weil-pairing embedding), 2 (the (x − T) map and the descent theorem) and 3 (local quotients, the φ-Selmer group and the rank formula) are untouched.

## The frontier

- **Genus and the point at infinity (0.1)** — prove ∞ is one K-rational point, totally ramified, and C has genus `(p−1)(d−1)/2`; this needs the Kummer genus data and Hurwitz formula from AlgebraicCurves §§7.4, 10.6, and the link between R and the function field of C.
- **The (x − T) map on ideals (2.1)** — define `(x−T)[𝔞] = g(T)` from the monic norm generator of 𝔞 and show principal ideals go to p-th powers; this is purely ring-theoretic and can start now from R and Mathlib's `Ideal.relNorm` and `ClassGroup`, ahead of the geometry.
- **J(K) ≅ Cl(R) (0.2)** — needs 0.1 and JacobianChallenge D.5, D.8 for the Jacobian and `J(K) = Pic⁰(C)`.
- **The isogeny φ and its kernel (1.1, 1.2)** — wait on 0.2 and the canonical principal polarization from AbelianSchemesAndArithmeticModuli A2.
- **The descent theorem (2.2)** — needs the Weil-pairing embedding of 1.3 (AbelianSchemesAndArithmeticModuli §A3.5) and the Kummer maps of HeightsRationalPointsAndObstructions §1.1.
