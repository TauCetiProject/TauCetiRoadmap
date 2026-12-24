<!--tauceti-status:v1 {"roadmap":"FactorizationOfPolynomials","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the squarefree part over a perfect field, gcds with a squarefree polynomial, distinct-degree factorization","state":"untouched"},{"id":"Layer 2","remaining":"Berlekamp subalgebra membership and dimension, the gcd product, the Petr-Berlekamp rank formula, separation of factors","state":"untouched"},{"id":"Layer 3","remaining":"equidistribution of sign patterns and the proportion of proper splittings, odd q and characteristic 2","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"balanced residues, Zassenhaus recombination, Swinnerton-Dyer irreducibility and factorization modulo primes","state":"untouched"},{"id":"Layer 6","remaining":"size reduction, the exchange step and LLL potential, existence of LLL-reduced bases","state":"untouched"},{"id":"Layer 7","remaining":"resultant bound, the factor lattice, and the first vector of a reduced basis being divisible by g","state":"untouched"},{"id":"Layer 8","remaining":"the norm over AdjoinRoot as a resultant, norms of irreducibles, squarefree norm after a shift, Trager factorization","state":"untouched"}],"readme_sha":"de607cd5bcc18019c16efbdc0a361bb5dd76adf42961f632b0305ccd8a0340fc","roadmap":"FactorizationOfPolynomials","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: FactorizationOfPolynomials

This file documents the status of the FactorizationOfPolynomials roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, Hensel lifting over `ℤ` and over any commutative ring, is done, in the general form the README asks for. Nothing has landed for the other seven layers: factorization over finite fields (Layers 1–3), recombination (Layer 5), lattice reduction and its use for factoring (Layers 6–7) and the norm method (Layer 8).

### Named results

- **The quadratic Hensel step**: over any commutative ring, a factorization `f ≡ g h` with `h` monic and a Bézout relation `s g + t h ≡ 1` modulo `m` lift to modulo `m²`, keeping the degrees of `g` and `h`. It needs no condition on `lc(f)` and no degree bounds on `s` and `t` ([`Polynomial.exists_hensel_step`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_step)).
- **Hensel's lemma over the integers**: a factorization modulo a natural number `p`, prime or not, with `h` monic and `g`, `h` coprime modulo `p`, lifts to every power of `p`, and the lift is unique modulo that power ([`Polynomial.exists_hensel_lift_int`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_lift_int), [`Polynomial.hensel_lift_int_unique`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.hensel_lift_int_unique)).
- **Multifactor Hensel lifting**: for a prime `p` not dividing `lc(f)`, a factorization `f ≡ lc(f) ∏ uᵢ` into monic factors that are pairwise coprime modulo `p` lifts to every power of `p` with monic factors of the same degrees ([`Polynomial.exists_hensel_lift_int_prod`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_lift_int_prod)).
- **Transfer of divisibility from `p` to `p^l`**: let `f` be squarefree modulo `p` and let `g` divide `f`. Then any `u` that divides `f` modulo `p^l` and `g` modulo `p` divides `g` modulo `p^l`, with no monicity assumed on `u`. This is the step Zassenhaus recombination rests on ([`Polynomial.exists_C_pow_dvd_sub_mul_of_dvd`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_C_pow_dvd_sub_mul_of_dvd)).
- **Hensel lifting over a commutative ring**: existence, uniqueness and the several-factor form, with Bézout relations modulo `m` in place of coprimality. These go beyond the roadmap's integer statements ([`Polynomial.exists_hensel_lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.exists_hensel_lift), [`Polynomial.hensel_lift_unique`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/HenselLift.html#Polynomial.hensel_lift_unique)).

### Notable definitions and infrastructure

- **Coprimality modulo `n` as a Bézout relation**: the reductions of two integer polynomials modulo `n` are coprime exactly when the polynomials satisfy a Bézout relation modulo `n`. This connects the hypotheses stated over `ZMod p` to the congruences used throughout Layers 4–5 ([`Polynomial.isCoprime_map_intCastRingHom_zmod_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Map/ZMod.html#Polynomial.isCoprime_map_intCastRingHom_zmod_iff)).
- **The Frobenius-fixed subalgebra** is already in Tau Ceti as the carrier for Berlekamp's theorem in Layer 2 ([`TauCeti.FiniteField.frobeniusFixedSubalgebra`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Frobenius.html#TauCeti.FiniteField.frobeniusFixedSubalgebra)).
- **LLL-reduced families** are also already in Tau Ceti, with the Lovász condition at `3/4`, as Layers 6–7 require ([`InnerProductSpace.IsLLLReduced`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.html#InnerProductSpace.IsLLLReduced)).

### Roadmap coverage

Layer 4 is done: the Hensel step (4.1), existence and uniqueness over `ℤ` (4.2), several factors (4.3) and the transfer of divisibility (4.4) are all proved. Layers 1, 2, 3, 5, 6, 7 and 8 are untouched. A search of the tree index finds none of their milestones:

- the squarefree part and distinct-degree factorization;
- the dimension of the Berlekamp subalgebra and the rank of the Petr–Berlekamp matrix;
- the counts of equal-degree splittings;
- balanced residues, Zassenhaus recombination and the Swinnerton-Dyer polynomials;
- size reduction, the LLL potential and the existence of reduced bases;
- the factor lattice;
- the norm over `AdjoinRoot P`.

## The frontier

- **Zassenhaus recombination (5.1–5.2)**: define the balanced residue, then prove that every divisor of a primitive `f` is the primitive part of a recombined product of lifted factors. Layer 4, which supplies the lifting, is done. So are the suppliers the README names: the discriminant criterion [`Polynomial.separable_map_zmod_iff_not_dvd_discr`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Discriminant.html#Polynomial.separable_map_zmod_iff_not_dvd_discr) and the uniqueness of small representatives [`Polynomial.eq_of_map_zmod_eq_of_abs_coeff_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Map/ZMod.html#Polynomial.eq_of_map_zmod_eq_of_abs_coeff_le).
- **Squarefree part and distinct-degree factorization (Layer 1)**: everything remains. The finite-field layers 2 and 3 assume squarefree inputs, and Layer 3 uses the gcd of 1.1.
- **Berlekamp's theorem (Layer 2)**: the dimension of the Frobenius-fixed subalgebra of `K[X]/(f)` is the number of distinct irreducible factors, `f = ∏_c gcd(f, h − c)`, and there is a rank formula for `Q − I`. Layer 2 does not need Layer 1, and its carrier subalgebra already exists.
- **Existence of LLL-reduced bases (Layer 6)**: size reduction, the exchange step's decrease of the potential and its lower bound remain. Layer 7's factoring by short vectors assumes a reduced basis and waits on this.
- **The norm method (Layer 8)**: the norm as a resultant, norms of irreducible polynomials, squarefreeness after a shift, and Trager's gcd factorization all remain. This layer is independent of Layers 1–7.
