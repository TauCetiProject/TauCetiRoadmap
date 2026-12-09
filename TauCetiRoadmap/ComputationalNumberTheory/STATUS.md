<!--tauceti-status:v1 {"roadmap":"ComputationalNumberTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"isolated algebraic numbers and their arithmetic (0.8-0.13); presented finite fields and change of presentation (0.16-0.17)","state":"partial"},{"id":"Layer 1","remaining":"AKS correctness (1.13a-1.14); Pratt trees and size bound; Pocklington presentations; factorization presentations and Hensel lifting","state":"partial"},{"id":"Layer 2","remaining":"orders, p-maximality and integral bases; phi-Newton sides, residual polynomials and Ore's criterion; local squares and roots","state":"partial"},{"id":"Layer 3","remaining":"integral modular lattices, Hecke matrices, nonordinary pairs, companion eigensystems; local descent images; elliptic p-saturation (3.24-3.26)","state":"partial"},{"id":"Layer 4","remaining":"interval and p-adic arithmetic; alternating Odlyzko tails and CT scalars; root isolation; L-value enclosures; Gram witnesses","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"5df9e452c521ba83d9d5b441ee35a0c573fdb010a94ee59ed82e839681a2874a","roadmap":"ComputationalNumberTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ComputationalNumberTheory

This file documents the status of the ComputationalNumberTheory roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report, so the evidence is limited to what it records. On that evidence, the primality criteria of Layer 1 are the most advanced part: Miller–Rabin and Pocklington are complete, and AKS is proved in one direction. Layers 0, 2, 3 and 4 each have one or two early milestones, and nothing of Layer 5 has begun.

### Named results

- **The Miller–Rabin bound**: a number n that is not prime has at most (n − 1)/4 strong liars among the bases 0 < a < n ([`strongLiar_card_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/MillerRabin.html#TauCeti.Computational.strongLiar_card_le)). For k independent rounds, at most a 4^(−k) fraction of base tuples fool every test ([`strongLiar_pi_card_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/MillerRabin.html#TauCeti.Computational.strongLiar_pi_card_le)). Every base passes for an odd prime ([`strongLiar_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/MillerRabin.html#TauCeti.Computational.strongLiar_of_prime)).
- **Pocklington's criterion**: n is prime if a factored part F of n − 1 satisfies F² > n and each prime q ∣ F has a witness a with a^(n−1) ≡ 1 and a^((n−1)/q) − 1 coprime to n ([`pocklington_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Pocklington.html#TauCeti.Computational.pocklington_prime)). It rests on [the prime-divisor congruence](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Pocklington.html#TauCeti.Computational.dvd_sub_one_of_pocklington).
- **Rabin's irreducibility criterion**: a monic polynomial of degree n over a finite field of size q is irreducible exactly when it divides X^(q^n) − X and is coprime to X^(q^(n/s)) − X for every prime s ∣ n ([`rabin_iff_irreducible`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Rabin.html#Polynomial.rabin_iff_irreducible)).
- **AKS accepts every prime**: Shoup's arithmetic AKS test holds for every prime ([`aksAccepts_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/AKS/Accepts.html#TauCeti.Computational.aksAccepts_of_prime)). The converse, which would complete the AKS characterization of primes, is not proved.
- **The finite test for p-saturation**: if points g_i of a subgroup G generate G/pG, then G is p-saturated with the g_i independent modulo pG exactly when G contains the ambient p-torsion and no nontrivial combination of the g_i with coefficients in 0, …, p − 1 is divisible by p ([`pSaturated_and_independent_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Subgroup/PSaturation.html#AddSubgroup.pSaturated_and_independent_iff)). This is stated for an abstract abelian group.

### Notable definitions and infrastructure

- **The φ-adic expansion** of a polynomial in base a monic φ ([`phiExpansion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/PhiExpansion.html#TauCeti.Computational.phiExpansion)) comes with reconstruction and uniqueness. Together with the [coefficient valuation](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/PhiExpansion.html#TauCeti.Computational.coefficientValuation), it gives the points from which φ-Newton polygons, and eventually Ore's criterion, are built.
- **The Odlyzko tail kernel** ([`odlyzkoTailKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/ValidatedNumerics/OdlyzkoKernel.html#TauCeti.Computational.odlyzkoTailKernel)) is shown positive and decreasing. Its sampled tails are bounded by a geometric series ([`tsum_odlyzkoTailKernel_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/ValidatedNumerics/OdlyzkoKernel.html#TauCeti.Computational.tsum_odlyzkoTailKernel_mem_Icc)), which is the first rigorous remainder bound for the Chenevier–Taïbi evaluations.
- **Unique integer extraction** ([`uniqueInteger`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Interval/Floor.html#NonemptyInterval.uniqueInteger)) returns the single integer in a rational interval, when there is exactly one. With [the recovery theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/UniqueInteger.html#TauCeti.RealEnclosure.eq_of_uniqueInteger_eq_some), a known integer can be read off from an enclosure.

### Roadmap coverage

Every layer from 0 to 4 is partial.

- **Layer 0** has Rabin's criterion (0.15), but not isolated algebraic numbers and their arithmetic, or presented finite fields.
- **Layer 1** has the strong-liar milestones (1.7–1.10), the Pocklington criterion (1.15–1.16), and the AKS definitions with the prime direction (1.11–1.13). Missing are AKS correctness (1.13a–1.14), Pratt trees and their size bound, Pocklington presentations, factorization presentations and Hensel lifting.
- **Layer 2** has only the φ-adic expansion and coefficient valuation (2.16–2.17).
- **Layer 3** has only the abstract p-saturation reduction (3.23). None of its modular-form data, descent images or elliptic divisibility tests has landed.
- **Layer 4** has unique-integer recovery (4.8–4.9) and the Odlyzko kernel with its geometric tail (4.14–4.15). Interval and p-adic arithmetic, root isolation, L-value enclosures and the Gram tests have not landed.
- **Layer 5** is untouched.

## The frontier

- **AKS correctness (1.13a–1.14).** What remains is the direction showing that the test rejects composites. It needs Shoup's substitution automorphisms on 𝔽_p[X]/(X^r − 1) and the upper and lower bounds on the evaluation image (Lemmas 21.6–21.11), which together contradict the order bound. The parameter and congruence API needed for this is in place.
- **Alternating and weighted Odlyzko tails (4.16).** This is the next step on top of the kernel's monotonicity and its explicit value at zero. The weighted variant needs its own monotonicity threshold.
- **φ-Newton sides and residual polynomials (2.18–2.20).** These build on the expansion and valuation, and they lead to Ore's residual irreducibility criterion over ℚ_p.
- **Pratt trees (1.1–1.6) and Pocklington presentations (1.17–1.18).** These certificates are untouched. The Pocklington presentation needs Pratt soundness, but its arithmetic core is already proved.
- **The elliptic p-saturation criterion (3.24–3.26).** This specialises the abstract test to rational points. It needs the division-polynomial divisibility test, which in turn needs rational factor presentations (1.28), and the reduction sieve from EllipticCurves.
