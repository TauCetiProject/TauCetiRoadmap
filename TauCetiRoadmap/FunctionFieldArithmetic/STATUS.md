<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmetic","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"degree conventions, exists_divisor_degree_eq_one and the divisor-class/Picard-point comparison","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"middle exactness of Witt-vector Hilbert 90, artinSchreierWitt_galois with its character duality, and sections 3.2-3.3","state":"partial"},{"id":"Layer 4","remaining":"lubinTate_torsion itself and all of sections 4.2-4.10; only polynomial groundwork for the binomial Lubin-Tate series has landed","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"6488a78b915f3fa74a5bf5b43c9abc46f14c444e2d0fc2fd486370055cbf25e9","roadmap":"FunctionFieldArithmetic","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FunctionFieldArithmetic

This file documents the status of the FunctionFieldArithmetic roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's four main theorems has been reached: rationality of the zeta function, local class field theory in characteristic `p`, Harder's finiteness theorem and the Feng–Yun–Zhang coefficient formula. Two early pieces have landed. One is the Witt-vector trace for Artin–Schreier–Witt theory (Layer 3). The other is polynomial groundwork for Lubin–Tate torsion in equal characteristic (Layer 4). Layers 0, 1, 2, 5, 6 and 7 have not begun.

### Named results

- **Surjectivity of the Witt trace** — for a finite Galois extension in characteristic `p`, the trace on Witt vectors is onto, both on the full Witt ring ([`WittVector.galoisTrace_surjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Trace.html#WittVector.galoisTrace_surjective)) and at every finite length ([`TruncatedWittVector.galoisTrace_surjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Trace.html#TruncatedWittVector.galoisTrace_surjective)). This is the right-hand end of the Witt-vector additive Hilbert 90 sequence.
- **Galois descent for Witt vectors** — a Witt vector over a Galois extension comes from the base field exactly when every Galois automorphism fixes it ([`WittVector.mem_range_map_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Trace.html#WittVector.mem_range_map_algebraMap_iff)). This identifies the values of the trace with invariant vectors.
- **The primitive Lubin–Tate factor is Eisenstein** — for the binomial `X^q + πX`, the factor `X^(q−1) + π` composed with the level-`n` iterate is monic of degree `(q − 1)q^n` and Eisenstein at any ideal containing `π` but not `π²` ([`primitiveDivisionPolynomial_isEisensteinAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/PrimitiveDivisionPolynomial.html#TauCeti.LubinTate.primitiveDivisionPolynomial_isEisensteinAt)).
- **Roots of the primitive factor are the new torsion** — its roots are exactly the roots of the level-`(n + 1)` iterate that are not roots at level `n` ([`eval₂_primitiveDivisionPolynomial_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/PrimitiveDivisionPolynomial.html#TauCeti.LubinTate.eval₂_primitiveDivisionPolynomial_eq_zero_iff)). When `q` vanishes and `π` is a unit, the iterates are separable.

### Notable definitions and infrastructure

- **The Witt trace** ([`WittVector.galoisTrace`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Trace.html#WittVector.galoisTrace), with its [truncated version](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Trace.html#TruncatedWittVector.galoisTrace)) — the sum of all Galois conjugates under the Witt group law, descended to the base. It commutes with truncation, satisfies the projection formula and recovers the field trace in coordinate zero. Witt-vector Hilbert 90 needs exactly this map.
- **The Lubin–Tate binomial and its primitive division polynomial** ([`uniformizerPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/PrimitiveDivisionPolynomial.html#TauCeti.LubinTate.uniformizerPolynomial), [`primitiveDivisionPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/PrimitiveDivisionPolynomial.html#TauCeti.LubinTate.primitiveDivisionPolynomial)) — polynomial versions of `πX + X^q` and of its level-by-level factorisation. Both are compatible with coefficient maps and with reduction modulo `π`. They give the degree and total-ramification input for the torsion fields `K_{π,m}`.

### Roadmap coverage

Layer 3 is partial. Section 3.1 asks for the trace to be constructed, for its values to be identified with invariant vectors, and for it to commute with truncation and be onto, and all of that is done. Three pieces remain: the rest of Witt-vector Hilbert 90, `artinSchreierWitt_galois` with its character duality, and §§3.2–3.3. Layer 4 is partial only in a weak sense. Supporting polynomial facts for §4.1 have landed, but no named theorem of §§4.1–4.10 is proved, including `lubinTate_torsion`. Layers 0, 1, 2, 5, 6 and 7 are untouched: none of `exists_divisor_degree_eq_one`, the reduced-basis description of `L(D)`, divisor-lattice volumes, zeta rationality, cusp-form finiteness or the Eisenstein coefficient formula has landed.

## The frontier

- **Witt-vector additive Hilbert 90** — the trace side is in place. What remains is middle exactness for a cyclic extension with generator `σ`: the trace kernel equals the image of `a ↦ a − σa`. The roadmap suggests induction on Witt length from the length-one case.
- **Lubin–Tate torsion in equal characteristic** — the Eisenstein and degree computations for `πX + X^q` are done. What remains is the `O`-module structure `μ_{f,m} ≅ O/𝔭^m`, the Galois group `(O/𝔭^m)ˣ`, independence of `f`, and the ramification filtration. The general-series case relies on the formal-module supplier LubinTateFormalModulesAndQuasiCanonicalLifts §§0.1–1.4.
- **Artin–Schreier–Witt classification** — the operator `℘ = Frob − id`, the quotients `Q_n(F)`, and the description of cyclic `p^n`-extensions and continuous `ℤ/p^n` and `ℤ_p` characters. This waits on Hilbert 90, and the Schmid–Witt symbol of §4.3 waits on it in turn.
- **Divisors of degree one (Layer 0)** — the divisor form of F. K. Schmidt's theorem and the degree conventions. Layers 4.5, 5, 6 and 7 all depend on it. It transports results from ArithmeticGaloisDuality §R02.3.2 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1.
- **Rationality of the zeta function (Layer 5)** — not started. It needs Layer 0 and AlgebraicCurves Layers 3–5.
