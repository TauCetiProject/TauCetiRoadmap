<!--tauceti-status:v1 {"roadmap":"CyclicCoverDescent","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2: J(K) ≅ Cl(R) via Pic⁰(C) ≅ Pic(C∖{∞}), compatible with ζ and with extension of K","state":"partial"},{"id":"Layer 1","remaining":"1 + ζ + ⋯ + ζ^(p−1) = 0 holds on Cl(R) only; φ in End(J), its degree, φ^(p−1) = up, the kernel basis and the Weil-pairing embedding","state":"partial"},{"id":"Layer 2","remaining":"the descent theorem 2.2: the kernel of x − T on Cl(R) is (1 − ζ)Cl(R)","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"e9b783b6b0066310374479d9b9ff281bb87561ee6e38bbac6d224675fd1ce1c1","roadmap":"CyclicCoverDescent","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CyclicCoverDescent

This file documents the status of the CyclicCoverDescent roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The model of the curve (0.1) is done on the function-field side, and the (x − T) map of 2.1 is defined on Cl(R) with every property the README asks of it. Nothing yet connects Cl(R) to the Jacobian. As a result, J(K) ≅ Cl(R), the isogeny 1 − ζ on J, the descent theorem and all of Layer 3 are still open.

### Named results

- **Schaefer's formula on the branch locus**: if f = gh with coprime monic factors, x − T sends the class of (g(x), y) to the unit that is h⁻¹ modulo g and g modulo h ([`exists_xSubT_mk0_eq_powerClassHom_of_eq_span_pair`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/XSubT.html#TauCeti.CyclicCover.exists_xSubT_mk0_eq_powerClassHom_of_eq_span_pair)).
- **The (x − T) map on rational divisors**: for rational points (aᵢ, bᵢ) with bᵢ ≠ 0, the class of Σ mᵢ(aᵢ, bᵢ) goes to ∏(aᵢ − T)^mᵢ modulo n-th powers ([`exists_xSubT_prod_mk0_pointIdeal_zpow_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/XSubT.html#TauCeti.CyclicCover.exists_xSubT_prod_mk0_pointIdeal_zpow_eq)). Its image always lies [in the kernel of the norm](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/XSubT.html#TauCeti.CyclicCover.powerClassMap_normUnits_xSubT_eq_one).
- **The genus of the cyclic cover**: for f squarefree and n invertible in K and prime to deg f, the curve yⁿ = f(x) has genus (n − 1)(deg f − 1)/2 ([`genus_fractionRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/FunctionField.html#TauCeti.CyclicCover.genus_fractionRing)). It also has [a single point at infinity, which is rational](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/FunctionField.html#TauCeti.CyclicCover.existsUnique_restrict_eq_infty).
- **The affine chart**: when n is prime to deg f and R is integrally closed, R is the ring of functions regular at every place except ∞, i.e. the coordinate ring of C∖{∞} ([`range_toAlgHom_eq_holomorphyRing_compl`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/AffineChart.html#TauCeti.CyclicCover.range_toAlgHom_eq_holomorphyRing_compl)).
- **The norm relation on the class group**: for σ the automorphism y ↦ ζy, 1 + σ + ⋯ + σⁿ⁻¹ vanishes on Cl(R) ([`sum_pow_classGroupMulEquiv_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/ClassGroup.html#TauCeti.CyclicCover.sum_pow_classGroupMulEquiv_eq_zero)). This is the class-group form of the identity that 1.1 wants in End(J).

### Notable definitions and infrastructure

- **The affine ring R** ([`CoordinateRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.CoordinateRing)) is [a Dedekind domain](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.isDedekindDomain_coordinateRing_of_coprime) when n is invertible, f is separable and n is prime to deg f. It is [free of rank n over K[x]](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.finrank_coordinateRing).
- **The (x − T) homomorphism** ([`xSubT`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/XSubT.html#TauCeti.CyclicCover.xSubT)) maps Cl(R) to L^×/L^×ⁿ, taking a class to g(T), where g is the monic norm generator of an ideal in the class. Its target is where the descent theorem will be stated.
- **Closed points as primes** ([`heightOneSpectrumEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/AffineChart.html#TauCeti.CyclicCover.heightOneSpectrumEquiv)) matches the places of the function field away from ∞ with the height-one primes of R. This is the dictionary that 0.2 needs.

### Roadmap coverage

**Layer 0 is partial.** All of 0.1 is in place: R is Dedekind and free of rank n, it is the coordinate ring of C∖{∞}, ∞ is a single rational point totally ramified over x = ∞, and the genus formula holds. The curve C appears here through its function field and places, not as a scheme. Section 0.2, J(K) ≅ Cl(R), is missing. **Layer 1 is partial**: the cyclotomic relation holds on Cl(R), but there is nothing on J. **Layer 2 is partial.** Section 2.1 is done for f monic and n odd and prime to deg f, with R Dedekind as a hypothesis; the descent theorem 2.2 is not begun. **Layer 3 is untouched.**

## The frontier

- **J(K) ≅ Cl(R) (0.2)**: what remains is Pic⁰(C) ≅ Cl(R) via the rational point ∞, its compatibility with ζ and with extension of K, and the link to J. The library has a [Jacobian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Jacobian.html#TauCeti.AlgebraicGeometry.jacobian) representing Pic⁰. For two-chart models it also identifies [Pic⁰ with degree-zero divisor classes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/TwoChartModel/Divisor.html#TauCeti.AlgebraicGeometry.twoChartModel.picZeroEquivDegreeZeroClassGroup). Whether these apply to C directly is not established here.
- **The descent theorem (2.2)**: the kernel of x − T on Cl(R) is (1 − ζ)Cl(R). The README's proof goes through the Weil-pairing embedding of 1.3 and the Kummer maps of HeightsRationalPointsAndObstructions §1.1.
- **The isogeny φ and its kernel (1.1, 1.2)**: φ has degree p^(d−1), φ^(p−1) is p times a unit, and the classes (αᵢ, 0) − ∞ form a basis of J[φ]. This waits on 0.2 and the principal polarization of AbelianSchemesAndArithmeticModuli A2.
- **The Weil-pairing embedding (1.3)**: J[φ] → μ_p(L′), with image the kernel of the norm. This needs AbelianSchemesAndArithmeticModuli §A3.5.
- **Local quotients and Selmer ranks (Layer 3)**: nothing has started. Section 3.1 needs the formal-group charts of HeightsRationalPointsAndObstructions §§1.15b–1.17.
