<!--tauceti-status:v1 {"roadmap":"FactorizationOfPolynomials","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the squarefree part over a perfect field, gcds with a squarefree polynomial, distinct-degree factorization","state":"untouched"},{"id":"Layer 2","remaining":"Berlekamp subalgebra membership and dimension, the gcd product, the Petr-Berlekamp rank formula, separation of factors","state":"untouched"},{"id":"Layer 3","remaining":"equidistribution of sign patterns and the proportion of proper splittings, odd q and characteristic 2","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"size reduction, the exchange step and LLL potential, existence of LLL-reduced bases","state":"untouched"},{"id":"Layer 7","remaining":"resultant bound, the factor lattice, and the first vector of a reduced basis being divisible by g","state":"untouched"},{"id":"Layer 8","remaining":"the norm over AdjoinRoot as a resultant, norms of irreducibles, squarefree norm after a shift, Trager factorization","state":"untouched"}],"readme_sha":"de607cd5bcc18019c16efbdc0a361bb5dd76adf42961f632b0305ccd8a0340fc","roadmap":"FactorizationOfPolynomials","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: FactorizationOfPolynomials

This file documents the status of the FactorizationOfPolynomials roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The factorization of integer polynomials up to recombination is done. Layer 4 (Hensel lifting) and Layer 5 (Zassenhaus recombination and the Swinnerton-Dyer polynomials) are complete. The other six layers have not begun: the finite-field layers 1–3, lattice reduction and factoring by short vectors (Layers 6–7), and the norm method (Layer 8).

### Named results

- **Zassenhaus recombination**: let `f` be primitive, let `p` be a prime not dividing `lc(f) disc(f)`, and let `p^l` exceed twice the Landau–Mignotte bound. Then every divisor of `f` is associated to the primitive part of the balanced residue modulo `p^l` of `lc(f)` times a subproduct of the lifted factors ([`Polynomial.exists_finset_associated_primPart_balancedMod`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Zassenhaus.html#Polynomial.exists_finset_associated_primPart_balancedMod)).
- **The Swinnerton-Dyer polynomials**: the `k`-th is irreducible over `ℚ` of degree `2^k`, yet modulo every prime all its irreducible factors have degree at most `2`. So the subsets that recombination tries cannot be bounded polynomially in the degree ([`Polynomial.irreducible_map_swinnertonDyer_rat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/SwinnertonDyer.html#Polynomial.irreducible_map_swinnertonDyer_rat), [`Polynomial.natDegree_le_two_of_mem_normalizedFactors_swinnertonDyer`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/SwinnertonDyer.html#Polynomial.natDegree_le_two_of_mem_normalizedFactors_swinnertonDyer)).
- **Hensel's lemma over the integers**: a factorization modulo a natural number `p`, prime or not, with `h` monic and `g`, `h` coprime modulo `p`, lifts to every power of `p`. The lift is unique modulo that power, and there is a form for several monic factors ([`Polynomial.exists_hensel_lift_int`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_lift_int), [`Polynomial.exists_hensel_lift_int_prod`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_lift_int_prod)).
- **The quadratic Hensel step**: over any commutative ring, a factorization `f ≡ g h` with `h` monic and a Bézout relation modulo `m` lift to modulo `m²`. No condition is placed on `lc(f)`, and there are no degree bounds on the Bézout coefficients ([`Polynomial.exists_hensel_step`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_step)).
- **The Landau–Mignotte bound**: every coefficient of a divisor of a nonzero integer polynomial `f` is at most `2^(deg f) ‖f‖₂` in absolute value. This is the bound that fixes the precision `p^l` of recombination ([`Polynomial.abs_coeff_le_two_pow_mul_sqrt_sum_sq_of_dvd`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/SupNorm/Factor.html#Polynomial.abs_coeff_le_two_pow_mul_sqrt_sum_sq_of_dvd)).

### Notable definitions and infrastructure

- **The balanced residue** replaces each coefficient by its representative in `[−M/2, M/2)`. It recovers any polynomial with coefficients below `M/2` from its class modulo `M`, which turns a congruence into an equality in recombination ([`Polynomial.balancedMod`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Zassenhaus.html#Polynomial.balancedMod)).
- **The Frobenius-fixed subalgebra** is in Tau Ceti, ready to carry Berlekamp's theorem in Layer 2 ([`TauCeti.FiniteField.frobeniusFixedSubalgebra`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Frobenius.html#TauCeti.FiniteField.frobeniusFixedSubalgebra)).
- **LLL-reduced families** are in Tau Ceti, with the Lovász condition at `3/4`, as Layers 6–7 require ([`InnerProductSpace.IsLLLReduced`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.html#InnerProductSpace.IsLLLReduced)).

### Roadmap coverage

Layers 4 and 5 are done. Every milestone of Layer 4 (4.1–4.4) is proved, and so is every milestone of Layer 5: balanced residues and the divisor bound (5.1), recombination (5.2), and the Swinnerton-Dyer polynomials with their product form, degree, irreducibility, factor degrees modulo `p` and factor count (5.3). Layers 1, 2, 3, 6, 7 and 8 are untouched. A search of the tree index finds none of their milestones: no squarefree part over a perfect field, no distinct-degree factorization, no Berlekamp matrix or dimension count, no equal-degree splitting counts, no LLL potential, size reduction or existence of reduced bases, no factor lattice, and no norm over `AdjoinRoot P`.

## The frontier

- **Squarefree part and distinct-degree factorization (Layer 1)**: all of it remains, from `f / gcd(f, f′)` over a perfect field to the product formulas for `gcd(f, X^(q^i) − X)`. Layer 3 uses its gcd lemma 1.1.
- **Berlekamp's theorem (Layer 2)**: the dimension of the Frobenius-fixed subalgebra of `K[X]/(f)`, the identity `f = ∏_c gcd(f, h − c)`, the rank formula for `Q − I` and separation of the factors all remain. The layer does not need Layer 1, and its carrier subalgebra already exists.
- **Existence of LLL-reduced bases (Layer 6)**: size reduction, the decrease of the potential under an exchange step, its lower bound `D ≥ 1`, and existence all remain.
- **Factoring by short vectors (Layer 7)**: the resultant bound, the factor lattice, and the statement that the first vector of a reduced basis is divisible by `g` remain. Layer 7 assumes the reduced bases of Layer 6. With Layer 4 done, it needs nothing else from this roadmap.
- **The norm method (Layer 8)**: the norm as a resultant, norms of irreducible polynomials, squarefreeness after a shift `x ↦ x − sα`, and Trager's gcd factorization all remain. The layer is independent of Layers 1–7.
