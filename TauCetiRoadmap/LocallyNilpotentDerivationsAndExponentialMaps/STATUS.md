<!--tauceti-status:v1 {"roadmap":"LocallyNilpotentDerivationsAndExponentialMaps","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 checks in char p; invariants and evalAt (§1.2); ofDerivation dictionary (§1.3); constructions (§1.4); maps on B[x] (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"878e148639031117b219b96f1356c0101b3a910469b0b675781d4eb7e0275bef","roadmap":"LocallyNilpotentDerivationsAndExponentialMaps","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: LocallyNilpotentDerivationsAndExponentialMaps

This file documents the status of the LocallyNilpotentDerivationsAndExponentialMaps roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definition of an exponential map and its component calculus (§1.1) are done, in every characteristic. The rest of Layer 1 has not started: invariants, the evaluation automorphisms, the characteristic-zero dictionary with locally nilpotent derivations, the constructions, and maps on `B[x]`. Nothing from Layers 2 to 5 is in the tree. That includes the degree function, factorial closedness, the Makar-Limanov invariant, and the theorems about the plane.

### Named results

- **Exponential maps are locally finite iterative higher derivations** — taking components gives a bijection between exponential maps on `A` and Hasse–Schmidt derivations whose components form a locally finite divided-power family; this is the roadmap's `ofCoeff` milestone ([`equivHasseSchmidtDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.equivHasseSchmidtDerivation)).
- **The second axiom is the iterative rule** — an algebra map `A → A[t]` satisfies `φ_s ∘ φ_t = φ_{s+t}` exactly when its components satisfy `Dᵢ Dⱼ = (i+j choose i) D_{i+j}` ([`map_eq_aeval_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.map_eq_aeval_iff)).
- **Rigidity in characteristic `p`** — if a prime `p` is zero in `A`, an exponential map is determined by its components `D_{pʲ}` ([`ext_coeff_prime_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.ext_coeff_prime_pow)); its positive components are also `p`-nilpotent ([`coeff_pow_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.coeff_pow_eq_zero)).
- **The first component determines the rest up to factorials** — `D₁ⁿ = n! Dₙ`, so over a `ℚ`-algebra `Dₙ = D₁ⁿ/n!` ([`coeff_one_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.coeff_one_pow)).

### Notable definitions and infrastructure

- [`ExponentialMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap), with its components `Dₙ` and `D₁` as a [derivation](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.derivation). Every later layer is stated in terms of this structure.
- [Divided-power families of operators](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/AdditiveGroup/DividedPower.html#TauCeti.AdditiveGroup.IsDividedPowerFamily), with the base-`p` recursion and the Frobenius family from Lucas's theorem. These carry the characteristic-`p` arguments, and they are the natural tool for the roadmap's later claim that a minimal degree is a power of `p`.
- [Translation on `R[x]`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Examples/Polynomial.html#TauCeti.ExponentialMap.translate), the first check of §1.1, whose components are the Hasse derivatives.

### Roadmap coverage

Layer 1 is partial. §1.1 is done: the components, the Leibniz rule, iterativity and commutation, injectivity, the criterion for `φ a = C a`, `D₁ⁿ = n! Dₙ`, `p`-nilpotence, and determination by the `D_{pʲ}`. The roadmap's explicit product formula over base-`p` digits appears only in recursive form, for divided-power families. Of the §1.1 checks, only translation landed; the `𝔽_p[x, y]` example and the `x ↦ x + t + t²` non-example are absent. §§1.2–1.5 are untouched: a search of the tree finds no invariants, no `evalAt`, no `ofDerivation`, no transport, restriction, base change or localisation, and no `shift` or additive-polynomial maps. Layers 2, 3, 4 and 5 are untouched. Nothing named for factorial closedness, local slices, the plinth ideal, the Makar-Limanov or Derksen invariants, Danielewski surfaces, the Koras–Russell cubic or cancellation is in the tree.

## The frontier

- **Invariants and evaluation automorphisms (§1.2)** — define `φ.invariants` and `φ.evalAt r`, and prove the homomorphism `Multiplicative R →* (A ≃ₐ[R] A)` and the fixed-point description over an infinite image of `R`. These need only §1.1, and every later layer uses invariants.
- **Characteristic-zero dictionary (§1.3)** — build `ExponentialMap.ofDerivation` from Tau Ceti's [`taylorExpPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TaylorExp.html#Derivation.taylorExpPolynomial) and prove it is inverse to `φ.derivation` on locally nilpotent derivations. [`coeff_one_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/ExponentialMap/Basic.html#TauCeti.ExponentialMap.coeff_one_pow) already gives one direction of the component formula.
- **Remaining §1.1 checks** — the `𝔽_p[x, y]` map `y ↦ y + t + x t^p`, which is not determined by `D₁`, and the non-example `x ↦ x + t + t²` on `ℚ[x]`.
- **Constructions and maps on `B[x]` (§§1.4–1.5)** — transport, restriction, quotients, polynomial extension, base change, localisation and rescaling. Then the classification of exponential maps on `B[x]` over a domain `B` as `x ↦ x + f(t)` with `f` additive.
- **Degree and factorial closedness (§2.1)** — the degree function, and the predicate `Subring.IsFactoriallyClosed` with its general properties. This opens Layer 2 and needs `φ.invariants` from §1.2.
