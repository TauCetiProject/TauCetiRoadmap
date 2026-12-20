<!--tauceti-status:v1 {"roadmap":"ComputationalNumberTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"isolated algebraic numbers and their arithmetic (0.8-0.13); presented finite fields and change of presentation (0.16-0.17)","state":"partial"},{"id":"Layer 1","remaining":"AKS finite-algebra inputs and correctness (1.13a-1.14); integer, finite-field and rational factor presentations and Hensel lifting (1.19-1.28)","state":"partial"},{"id":"Layer 2","remaining":"orders, p-maximality, integral bases (2.1-2.9); phi-polygon products and factorization, Ore's criterion (2.19a-2.20); local results (2.21-2.23)","state":"partial"},{"id":"Layer 3","remaining":"integral modular lattices, Hecke matrices, nonordinary pairs, companion eigensystems; local descent images; elliptic p-saturation (3.24-3.26)","state":"partial"},{"id":"Layer 4","remaining":"interval and p-adic arithmetic; alternating Odlyzko tails and CT scalars; root isolation; L-value enclosures; Gram witnesses","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"bf771f4d3da8cdfd4738221093b379f5a1db839c725c8572818581b30a5bf98a","roadmap":"ComputationalNumberTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: ComputationalNumberTheory

This file documents the status of the ComputationalNumberTheory roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Primality is the most advanced part of the roadmap. Pratt and Pocklington certificates, Miller–Rabin and Pocklington's criterion are done, but AKS is proved only for primes. The other layers each have a few early milestones, with the φ-Newton polygon now reaching residual polynomials. Factorization presentations, the modular-form data and Layer 5 have not begun.

### Named results

- **Soundness and completeness of Pratt certificates** — a natural number is prime exactly when it is the value of a valid Pratt tree ([`prime_iff_exists_valid`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/PrattTree.html#TauCeti.Computational.PrattTree.prime_iff_exists_valid)), and every prime n has such a tree of bit size at most 10(log₂ n)² ([`exists_valid_value_eq_bitSize_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/PrattTree.html#TauCeti.Computational.PrattTree.exists_valid_value_eq_bitSize_le)).
- **Pocklington's criterion** — n is prime when a factored part F of n − 1 with F² > n has, for each prime q dividing F, a witness a with a^(n−1) ≡ 1 and a^((n−1)/q) − 1 coprime to n ([`pocklington_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Pocklington.html#TauCeti.Computational.pocklington_prime)). Certificates that carry Pratt trees for F are sound as well ([`PocklingtonCertificate.Valid.prime_value`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Pocklington.html#TauCeti.Computational.PocklingtonCertificate.Valid.prime_value)).
- **The Miller–Rabin bound** — a number n that is not prime has at most (n − 1)/4 strong liars among the bases 0 < a < n ([`strongLiar_card_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/MillerRabin.html#TauCeti.Computational.strongLiar_card_le)), so k independent rounds are all fooled with probability at most 4^(−k) ([`strongLiar_pi_card_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/MillerRabin.html#TauCeti.Computational.strongLiar_pi_card_le)).
- **Rabin's irreducibility criterion** — a monic polynomial of degree n over a field with q elements is irreducible exactly when it divides X^(q^n) − X and is coprime to X^(q^(n/s)) − X for every prime s dividing n ([`rabin_iff_irreducible`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Rabin.html#Polynomial.rabin_iff_irreducible)).
- **AKS accepts every prime** — Shoup's arithmetic form of the AKS test holds for every prime ([`aksAccepts_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/AKS/Accepts.html#TauCeti.Computational.aksAccepts_of_prime)). The converse is not proved.

### Notable definitions and infrastructure

- **φ-Newton sides and their residual polynomials.** These are built on the [φ-adic expansion](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Phi/Expansion.html#TauCeti.Computational.phiExpansion) and its [coefficient valuation](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Phi/Expansion.html#TauCeti.Computational.coefficientValuation). A [side](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Phi/NewtonSide.html#TauCeti.Computational.IsPhiNewtonSide) carries a [residual polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Phi/NewtonSide.html#TauCeti.Computational.phiResidualPolynomial) of exact degree d, not divisible by Y. These are the inputs to Ore's criterion.
- **The Odlyzko tail kernel** ([`odlyzkoTailKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/ValidatedNumerics/OdlyzkoKernel.html#TauCeti.Computational.odlyzkoTailKernel)) is positive and strictly decreasing. Its sampled tails are bounded by a geometric series ([`tsum_odlyzkoTailKernel_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/ValidatedNumerics/OdlyzkoKernel.html#TauCeti.Computational.tsum_odlyzkoTailKernel_mem_Icc)), the first rigorous remainder bound for the Chenevier–Taïbi evaluations.
- **Unique integer extraction** ([`uniqueInteger`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Interval/Floor.html#NonemptyInterval.uniqueInteger)) returns the single integer in a rational interval when there is exactly one. With [the recovery theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/UniqueInteger.html#TauCeti.RealEnclosure.eq_of_uniqueInteger_eq_some), a known integer can be read off from an enclosure.

### Roadmap coverage

Layers 0 to 4 are partial, and Layer 5 is untouched.

- **Layer 0** has Rabin's criterion (0.15). Isolated algebraic numbers and their arithmetic (0.8–0.13) are missing, and so are presented finite fields (0.16–0.17).
- **Layer 1** has the Pratt milestones (1.1–1.6), Miller–Rabin (1.7–1.10), the AKS definitions with the prime direction (1.11–1.13), and Pocklington's criterion with its presentations (1.15–1.18). The finite-algebra inputs and AKS correctness (1.13a–1.14) are missing. So are all factorization presentations and Hensel lifting (1.19–1.28).
- **Layer 2** has the φ-adic expansion, its valuation, φ-Newton sides and residual polynomials (2.16–2.19). Orders, p-maximality, integral bases and prime decomposition (2.1–2.9) are missing, as are φ-polygon products and factorization (2.19a), Ore's criterion (2.20) and the local results (2.21–2.23).
- **Layer 3** has only the abstract p-saturation reduction (3.23), stated for any abelian group.
- **Layer 4** has unique-integer recovery (4.8–4.9) and the Odlyzko kernel with its geometric tail (4.14–4.15). Missing are interval and p-adic arithmetic, root isolation, the L-value and cusp-form enclosures, and the Gram tests.

## The frontier

- **Integer factor presentations (1.19–1.21).** These are signed lists of Pratt trees, so Pratt soundness and completeness now make them directly reachable. Finite-field factor presentations (1.22–1.25) and Hensel lifting (1.26) come next.
- **AKS correctness (1.13a–1.14).** What remains is the direction showing that composites are rejected. It needs Shoup's substitution automorphisms of 𝔽_p[X]/(X^r − 1) and the upper and lower bounds on the evaluation image (Lemmas 21.6–21.11). No part of this is in the tree yet.
- **Ore's residual criterion (2.19a–2.20).** Sides and residual polynomials are in place over ℤ. What remains is extending them to the valuation ring of a finite extension of ℚ_p, then proving the product identities and the two factorization theorems for φ-polygons. The factorization step needs Hensel factors over complete DVRs (1.26a).
- **Alternating and weighted Odlyzko tails (4.16, 4.17a).** These sit directly on the kernel's monotonicity. The weighted variant needs its own monotonicity threshold.
- **The elliptic p-saturation criterion (3.24–3.26).** This specialises the abstract test to rational points. It needs the division-polynomial divisibility test, which rests on rational factor presentations (1.28).
