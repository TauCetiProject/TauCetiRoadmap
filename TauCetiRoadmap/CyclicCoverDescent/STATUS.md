<!--tauceti-status:v1 {"roadmap":"CyclicCoverDescent","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"R as the coordinate ring of C minus ∞, ∞ a single K-rational point, the genus stated for C, and J(K) ≅ Cl(R) (0.2)","state":"partial"},{"id":"Layer 1","remaining":"1+ζ+⋯+ζ^(p−1)=0 holds on Cl(R) only; φ in End(J), its degree, φ^(p−1)=up, the kernel basis and the Weil-pairing embedding","state":"partial"},{"id":"Layer 2","remaining":"the (x − T) map on classes, its norm condition, Schaefer's formula at y = 0, and the descent theorem 2.2","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"e9b783b6b0066310374479d9b9ff281bb87561ee6e38bbac6d224675fd1ce1c1","roadmap":"CyclicCoverDescent","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: CyclicCoverDescent

This file documents the status of the CyclicCoverDescent roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ring-theoretic groundwork is in place and growing. The affine ring R is a Dedekind domain, 1 + ζ + ⋯ + ζⁿ⁻¹ kills its class group, and principal ideals have n-th-power norm values at the roots of f. Nothing yet connects R to the projective curve or its Jacobian. The isogeny 1 − ζ as an endomorphism of J, the descent theorem and all of Layer 3 have not begun.

### Named results

- **The affine ring of a cyclic cover is Dedekind**: if n is invertible in K, f is separable and n is coprime to deg f, then `K[x][y]/(yⁿ − f(x))` is a Dedekind domain ([`isDedekindDomain_coordinateRing_of_coprime`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.isDedekindDomain_coordinateRing_of_coprime)). It is [free of rank n over K[x]](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.finrank_coordinateRing).
- **The norm relation on the class group**: for σ the automorphism y ↦ ζy, the endomorphism 1 + σ + ⋯ + σⁿ⁻¹ of Cl(R) is zero ([`sum_pow_classGroupMulEquiv_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/ClassGroup.html#TauCeti.CyclicCover.sum_pow_classGroupMulEquiv_eq_zero)). This is the class-group form of the cyclotomic relation that 1.1 asks for in End(J).
- **Conjugates and norms of ideals**: on a Kummer cover `A[y]/(yᵉ − f)` of Dedekind domains, I · σI ⋯ σᵉ⁻¹I is the extension of the relative norm of I ([`prod_map_standardTameCover_eq_map_relNorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/StandardTameCover/Norm.html#TauCeti.prod_map_standardTameCover_eq_map_relNorm)).
- **Principal ideals go to n-th powers**: for f monic and n odd and prime to deg f, the monic generator g of the norm of a principal ideal (r) satisfies g(T) = (c·r(T, 0))ⁿ in K[T]/(f(T)) for some c in K ([`exists_mk_eq_smul_reduceModY_pow`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/Norm.html#TauCeti.CyclicCover.exists_mk_eq_smul_reduceModY_pow)). This is the key step of 2.1.
- **The genus of a superelliptic function field**: for f squarefree of degree m and n invertible in k, the field of `yⁿ = f(x)` has 2g = (n − 1)(m − 2) + n − gcd(n, m) ([`two_mul_genus_eq_of_pow_eq_of_squarefree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Radical/Genus.html#TauCeti.two_mul_genus_eq_of_pow_eq_of_squarefree)). When p ∤ d this is the genus (p − 1)(d − 1)/2 of 0.1. It is proved on the function-field side and is not yet stated for C.

### Notable definitions and infrastructure

- **The coordinate ring R** ([`CoordinateRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.CoordinateRing)), `K[x][y]/(yⁿ − f(x))`. Every later layer computes on its class group.
- **Reduction modulo y** ([`reduceModY`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.reduceModY)), the surjection R → L = K[T]/(f(T)) with kernel (y). It is how values of the (x − T) map are computed from functions on the curve.

### Roadmap coverage

**Layer 0 is partial.** From 0.1 we have that R is Dedekind and free of rank p over K[x]. The genus formula is available through the superelliptic genus theorem above. Three things are still missing: an identification of R with the coordinate ring of C∖{∞}, a proof that ∞ is a single K-rational point, and all of 0.2 (J(K) ≅ Cl(R)).

**Layers 1 and 2 are partial, but only on the ring side.** Layer 1 has its cyclotomic relation on Cl(R), and nothing on J. Layer 2.1 has the fact that principal ideals go to p-th powers. Neither the map on classes nor the descent theorem 2.2 exists yet.

**Layer 3 is untouched.**

## The frontier

- **The (x − T) map on classes (2.1)**: define it from the monic norm generator. Then show three things: every class has a representative coprime to y, the norm of the image is a p-th power, and Schaefer's formula holds for the ideals (f₁(x), y). This is purely ring-theoretic and builds directly on reduction modulo y and the norm results.
- **The point at infinity and the affine chart (0.1)**: prove that ∞ is a single K-rational point and that R is the coordinate ring of C∖{∞}, then state the genus of C from the superelliptic genus theorem.
- **J(K) ≅ Cl(R) (0.2)**: this needs 0.1 and JacobianChallenge D.5 and D.8. With it, the relation on Cl(R) becomes the identity ζ satisfies in End(J).
- **The isogeny φ and its kernel (1.1, 1.2)**: show that φ has degree p^(d−1), that φ^(p−1) is p times a unit, and that the points (αᵢ, 0) give a basis of J[φ]. This waits on 0.2 and the principal polarization from AbelianSchemesAndArithmeticModuli A2.
- **The descent theorem (2.2)**: this needs the Weil-pairing embedding of 1.3 (AbelianSchemesAndArithmeticModuli §A3.5) and the Kummer maps of HeightsRationalPointsAndObstructions §1.1.
