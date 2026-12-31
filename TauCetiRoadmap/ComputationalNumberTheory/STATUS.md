<!--tauceti-status:v1 {"roadmap":"ComputationalNumberTheory","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"isolated algebraic numbers and their arithmetic (0.8-0.13); change of finite-field presentation (0.17)","state":"partial"},{"id":"Layer 1","remaining":"transport of finite-field factors (1.25); Hensel lifting (1.26-1.26a); rational factor presentations (1.27-1.28)","state":"partial"},{"id":"Layer 2","remaining":"orders, p-maximality, integral bases (2.1-2.9); phi-polygon products and Ore's criterion (2.19a-2.20); local results (2.21-2.23)","state":"partial"},{"id":"Layer 3","remaining":"integral modular lattices, Hecke matrices, nonordinary pairs, companion eigensystems; local descent images; elliptic p-saturation (3.24-3.26)","state":"partial"},{"id":"Layer 4","remaining":"partial reciprocal, dyadic rounding, p-adic arithmetic; alternating Odlyzko tails and CT scalars; root presentations; L-value enclosures; Gram witnesses","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c4e92871aa275dc0d15a29138f844ea90bad0eedfafb71a6f7d955402472b6a3","roadmap":"ComputationalNumberTheory","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: ComputationalNumberTheory

This file documents the status of the ComputationalNumberTheory roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The primality part of Layer 1 is done: Pratt, Miller–Rabin, AKS in both directions, Pocklington and integer factor certificates. Factor presentations over finite fields are done too, and so are presented finite fields in Layer 0. Hensel lifting, rational factor presentations and isolated algebraic numbers have not begun. Layers 2–4 have a few early milestones each, and Layer 5 is untouched.

### Named results

- **Correctness of the AKS test** — in Shoup's form, the test accepts n exactly when n is prime ([`aksAccepts_iff_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/AKS/Correctness.html#TauCeti.Computational.aksAccepts_iff_prime)). The composite direction compares an upper and a lower bound on the image of the power-compatible elements of 𝔽_p[X]/(X^r − 1).
- **Soundness and completeness of Pratt certificates** — a natural number is prime exactly when it is the value of a valid Pratt tree ([`prime_iff_exists_valid`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/PrattTree.html#TauCeti.Computational.PrattTree.prime_iff_exists_valid)), and every prime n has such a tree of bit size at most 10(log₂ n)² ([`exists_valid_value_eq_bitSize_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/PrattTree.html#TauCeti.Computational.PrattTree.exists_valid_value_eq_bitSize_le)).
- **The Miller–Rabin bound** — a number n that is not prime has at most (n − 1)/4 strong liars among the bases 0 < a < n ([`strongLiar_card_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/MillerRabin.html#TauCeti.Computational.strongLiar_card_le)).
- **Rabin's irreducibility criterion** — a monic polynomial of degree n over 𝔽_q is irreducible exactly when it divides X^(q^n) − X and is coprime to X^(q^(n/s)) − X for every prime s dividing n ([`rabin_iff_irreducible`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Rabin.html#Polynomial.rabin_iff_irreducible)).
- **Factorization over finite fields, certified** — the listed factors of a factor presentation, repeated with their exponents, are the normalized irreducible factors of the polynomial ([`normalizedFactors_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/FiniteField/FactorPresentation.html#Polynomial.FiniteFieldFactorPresentation.normalizedFactors_eq)), and every nonzero polynomial has a factor presentation ([`nonempty_finiteFieldFactorPresentation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/FiniteField/FactorPresentation.html#Polynomial.nonempty_finiteFieldFactorPresentation)).

### Notable definitions and infrastructure

- **Presented finite fields.** A [finite-field presentation](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/FiniteField/Presentation.html#TauCeti.Computational.FiniteFieldPresentation) is a Rabin-certified polynomial with a root of full degree. It identifies K with F[X]/(f), with an explicit coordinate inverse ([`equiv_symm_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/FiniteField/Presentation.html#TauCeti.Computational.FiniteFieldPresentation.equiv_symm_apply)). This is what change of presentation and the transport of factorizations will be built on.
- **φ-Newton sides and their residual polynomials.** Each [side](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Phi/NewtonSide.html#TauCeti.Computational.IsPhiNewtonSide) of the φ-Newton polygon carries a [residual polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/Computational/Phi/NewtonSide.html#TauCeti.Computational.phiResidualPolynomial) of exact degree d that is not divisible by Y. These are the raw material for Ore's criterion.
- **The Odlyzko tail kernel** ([`odlyzkoTailKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/ValidatedNumerics/OdlyzkoKernel.html#TauCeti.Computational.odlyzkoTailKernel)) is positive and strictly decreasing, and its sampled tails are bounded by a geometric series. This is the base for the alternating and weighted tail bounds.

### Roadmap coverage

- **Layer 0** has Rabin's criterion (0.15) and presented finite fields (0.16). Change of presentation (0.17) and isolated algebraic numbers with their arithmetic (0.8–0.13) are missing.
- **Layer 1** is done from 1.1 to 1.24, which covers Pratt, Miller–Rabin, AKS including the finite-algebra inputs (1.13a–1.14), Pocklington, integer factor certificates and finite-field factor presentations. Still missing are transport of finite-field factors (1.25), Hensel lifting (1.26–1.26a) and rational factor presentations (1.27–1.28).
- **Layer 2** has the φ-adic expansion, its valuation, φ-Newton sides and residual polynomials (2.16–2.19). Orders, p-maximality and integral bases (2.1–2.9), φ-polygon products (2.19a), Ore's criterion (2.20) and the local results (2.21–2.23) are missing.
- **Layer 3** has only the p-saturation reduction for an abstract abelian group (3.23).
- **Layer 4** has unique-integer recovery (4.8–4.9) and the Odlyzko kernel with its geometric tail (4.14–4.15). The signed interval product exists in a general form as the [corner hull](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Interval/CornerHull.html#NonemptyInterval.coe_cornerHull_mul), but not in the roadmap's rational-to-real form. Partial reciprocals, dyadic rounding, p-adic arithmetic, root presentations, L-value enclosures and the Gram tests are missing.
- **Layer 5** is untouched.

## The frontier

- **Change of presentation (0.17), then transport of factors (1.25).** Presented finite fields are now in place. What remains is the pair (b, c) of polynomials with its three divisibilities, the isomorphism it induces, and then transport of a factor presentation along it.
- **Hensel lifting (1.26–1.26a).** Coprime factor lifting modulo prime powers and over complete DVRs. Nothing is in the tree yet, and Ore's factorization theorems for φ-polygons also wait on it.
- **Rational factor presentations (1.27–1.28).** The README lists only Mathlib prerequisites for these.
- **Isolated algebraic roots and disjoint root presentations (0.8–0.13, 4.19).** Root-isolation results such as [`RealRootIsolation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RealRootIsolation.html#TauCeti.RealRootIsolation) are in the tree. What remains is the `IsolatedAlgebraicRoot` carrier, its conversions, and arithmetic on the decoded values.
- **Alternating and weighted Odlyzko tails (4.16, 4.17a).** These rest directly on the kernel's monotonicity.
