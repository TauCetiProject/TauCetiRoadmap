<!--tauceti-status:v1 {"roadmap":"LocallyNilpotentDerivationsAndExponentialMaps","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4 constructions (transport, restriction, quotient, MvPolynomial extension, base change, localisation, rescaling); shift and triangular maps; a few checks","state":"partial"},{"id":"Layer 2","remaining":"§2.2 minimal degree, local slices and the slice theorem; §2.3 the plinth ideal","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"73a2767ded7ab571856caea80a0f265fb033140041537ee35399ccbd400c2da5","roadmap":"LocallyNilpotentDerivationsAndExponentialMaps","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: LocallyNilpotentDerivationsAndExponentialMaps

This file documents the status of the LocallyNilpotentDerivationsAndExponentialMaps roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is done: the component calculus, invariants and evaluation automorphisms, the characteristic-zero dictionary with locally nilpotent derivations, and the classification of exponential maps on `R[x]`. The constructions of §1.4 are the main gap there. In Layer 2 the degree function and factorial closedness (§2.1) are in place, but local slices and the plinth ideal have not started. Layers 3 to 5, from transcendence degree one through the Makar-Limanov invariant to cancellation, have not begun.

### Named results

- **Exponential maps are locally finite iterative higher derivations** — in every characteristic, taking components is a bijection onto Hasse–Schmidt derivations whose components form a locally finite divided-power family ([`equivHasseSchmidtDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.equivHasseSchmidtDerivation)).
- **Exponential maps and locally nilpotent derivations** — over a `ℚ`-algebra, `φ ↦ D₁` and `D ↦ exp(tD)` are inverse bijections, the invariants are the kernel of `D`, and the degree of `a` is the least `n` with `Dⁿ⁺¹ a = 0` ([`equivLocallyNilpotentDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Derivation.html#TauCeti.ExponentialMap.equivLocallyNilpotentDerivation)).
- **Exponential maps on `R[x]` are additive polynomials** — over a reduced ring `R`, every exponential map on `R[x]` over `R` is `x ↦ x + f(t)` for a unique additive `f`. That means `c t` without additive torsion and `∑ cⱼ t^(pʲ)` in characteristic `p` ([`equivAdditivePolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Polynomial.html#TauCeti.ExponentialMap.equivAdditivePolynomial)).
- **The invariants are factorially closed** — on a ring without zero divisors, every factor of a nonzero invariant is invariant. So the invariants contain every unit, are algebraically closed in the ring, and a field has no nontrivial exponential map ([`isFactoriallyClosed_invariants`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Degree.html#TauCeti.ExponentialMap.isFactoriallyClosed_invariants)).
- **Invariants as common fixed points** — over a domain in which `R` has infinite image, the invariants are exactly the elements fixed by every automorphism `φ.evalAt r` ([`mem_invariants_iff_evalAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Evaluation.html#TauCeti.ExponentialMap.mem_invariants_iff_evalAt)).

### Notable definitions and infrastructure

- The [ring of invariants](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Invariants.html#TauCeti.ExponentialMap.invariants) and the [action of the scalars by automorphisms](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Evaluation.html#TauCeti.ExponentialMap.evalAtHom). Every later layer is phrased in terms of these.
- The [degree function](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Degree.html#TauCeti.ExponentialMap.degree): it is additive on products, the invariants are its elements of degree zero, `Dₙ` lowers degree by `n`, and [leading coefficients are invariant](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Degree.html#TauCeti.ExponentialMap.leadingCoeff_mem_invariants). This is what minimal degree and local slices (§2.2) will be built on.
- [`Subring.IsFactoriallyClosed`](https://taucetiproject.org/docs/TauCeti/RingTheory/Subring/FactoriallyClosed.html#Subring.IsFactoriallyClosed), with its general theory: irreducibility and primality transfer, unique factorisation and integral closedness pass to the subring, and intersections stay factorially closed. This is the input the Makar-Limanov invariant's properties in §4.1 will need.

### Roadmap coverage

Layer 1 is partial.
- **Done:** §1.1, with its three checks. §1.5's classification and its `ℤ/4` and slice-less examples, proved over reduced rings rather than domains.
- **Nearly done:** §1.2 lacks only its `𝔽_p[x]` check. §1.3 lacks the identification of `φ.evalAt r` with Tau Ceti's [`taylorExpAtEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/Flow.html#Derivation.taylorExpAtEquiv) and its two checks.
- **Untouched:** §1.4, apart from extending the scalars to the invariants, and §1.5's triangular maps and shifts. A search of the tree finds no transport, restriction, quotient, polynomial extension, tensor base change, localisation, rescaling or sum.

Layer 2 is partial. §2.1 is done, including the `k[x²]` and `k[xy]` checks. §§2.2–2.3 are untouched: there is no minimal degree, local slice, slice theorem or plinth ideal.

Layers 3, 4 and 5 are untouched. Nothing for transcendence degree one, the Makar-Limanov or Derksen invariants, homogenisation, Danielewski surfaces, the Koras–Russell cubic or cancellation is in the tree.

## The frontier

- **Local slices and the slice theorem (§2.2)** — define the minimal degree and local slices. Prove that `A[1/c]` is a polynomial ring in a local slice over the localised invariants, and the slice theorem when `c` is a unit. The degree calculus of §2.1 and [`exists_natDegree_eq_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Derivation.html#TauCeti.ExponentialMap.exists_natDegree_eq_one) for torsion-free rings are ready. The localisation step needs §1.4.
- **Constructions (§1.4)** — transport, restriction and quotient, extension to `A[x₁, …, xₙ]`, base change, localisation at invariants, and rescaling. These are prerequisites for §2.2, and for `ML(A[x]) ⊆ ML(A)` in Layer 4.
- **Triangular maps and shifts (§1.5)** — `ExponentialMap.shift j` on `R[x₁, …, xₙ]` with invariants `R[xᵢ : i ≠ j]`, and local nilpotence of triangular derivations.
- **Remaining checks of §§1.2–1.3** — the `𝔽_p[x]` example showing that the infinitude hypothesis is needed, `evalAt` as `taylorExpAtEquiv`, and the two derivation examples on `ℚ[x]` and `ℚ[x, y, z]`.
- **The plinth ideal (§2.3)** — waits on §2.2.
