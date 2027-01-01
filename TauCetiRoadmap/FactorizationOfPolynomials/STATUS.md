<!--tauceti-status:v1 {"roadmap":"FactorizationOfPolynomials","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: the gcd formula, gcd(X^(q^i) − X, f) and the root count; 1.2: distinct-degree factorization. 1.0 is proved","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"de607cd5bcc18019c16efbdc0a361bb5dd76adf42961f632b0305ccd8a0340fc","roadmap":"FactorizationOfPolynomials","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: FactorizationOfPolynomials

This file documents the status of the FactorizationOfPolynomials roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Seven of the eight layers are done: Berlekamp's algorithm, equal-degree splitting, Hensel lifting, Zassenhaus recombination, lattice reduction, factoring by short vectors and the norm method. Layer 1 is partial. Its squarefree part over a perfect field is proved, but the gcd formula for a squarefree polynomial and distinct-degree factorization are not in the tree.

### Named results

- **Berlekamp's theorem** — for `f ≠ 0` over `𝔽_q`, the subalgebra of `𝔽_q[X]/(f)` fixed by the Frobenius has dimension equal to the number of distinct monic irreducible factors of `f`. Equivalently, the rank of `Q − I` plus that number is `deg f`, where `Q` is the Petr–Berlekamp matrix ([`Polynomial.finrank_frobeniusFixedSubalgebra_adjoinRoot`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Berlekamp.html#Polynomial.finrank_frobeniusFixedSubalgebra_adjoinRoot), [`Polynomial.rank_berlekampMatrix_sub_one_add_card`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Berlekamp.html#Polynomial.rank_berlekampMatrix_sub_one_add_card)).
- **Existence of LLL-reduced bases** — the integer span of any linearly independent family in a real inner product space is the integer span of an LLL-reduced family. No integrality of the Gram matrix is assumed ([`LinearIndependent.exists_isLLLReduced`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL/Existence.html#LinearIndependent.exists_isLLLReduced)).
- **Recovery of a factor by a short vector** — suppose `g ∈ ℤ[X]` is irreducible and a monic `u` divides `g` modulo `m`. Once `m` is large compared with `‖g‖`, the first vector of any LLL-reduced basis of the factor lattice of `(u, m, deg g + 1)` is `±g` ([`Polynomial.associated_of_isLLLReduced_factorLattice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/LLL.html#Polynomial.associated_of_isLLLReduced_factorLattice)).
- **Trager's norm factorization** — for `P` irreducible and `N(f)` squarefree, `f` over `K[y]/(P)` is associated to the product of the gcds `gcd(f, G)` over the monic irreducible factors `G` of `N(f)`, and each of these gcds is irreducible ([`Polynomial.associated_prod_gcd_of_squarefree_adjoinRootNorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/NormMethod.html#Polynomial.associated_prod_gcd_of_squarefree_adjoinRootNorm)).
- **Zassenhaus recombination** — take `f` primitive, `p` not dividing `lc(f) disc(f)`, and `p^l` above twice the Landau–Mignotte bound. Then every divisor of `f` is the primitive part of a balanced residue of `lc(f)` times a subproduct of the Hensel-lifted factors ([`Polynomial.exists_finset_associated_primPart_balancedMod`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Zassenhaus.html#Polynomial.exists_finset_associated_primPart_balancedMod)).

### Notable definitions and infrastructure

- **The Petr–Berlekamp matrix** is the matrix of the Frobenius in the basis `1, x, …, x^(n−1)`. It turns counting factors into a rank computation ([`Polynomial.berlekampMatrix`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Berlekamp.html#Polynomial.berlekampMatrix)).
- **The factor lattice** of `(u, m, j)` consists of the integer polynomials of degree `< j` that `u` divides modulo `m`. Its explicit spanning set lets lattice reduction act on it ([`Polynomial.factorLattice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/LLL.html#Polynomial.factorLattice)).
- **The norm over a simple extension** is `N(f) = Res_y(P, F)`. It is multiplicative and squarefree after all but finitely many shifts `x ↦ x − sα`, which supplies the hypothesis of Trager's method ([`Polynomial.adjoinRootNorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/NormMethod.html#Polynomial.adjoinRootNorm)).

### Roadmap coverage

Layers 2 through 8 are done, and the tree holds every named milestone in them:

- **Layer 2:** the identity, nontrivial splitting, the structure and dimension of the subalgebra, the rank and irreducibility criteria, and separation of the factors. Separation is proved for any spanning family, not only a basis.
- **Layer 3:** the sign dichotomy, coprime-residue and pattern counts, proper splittings, and the trace version in characteristic two.
- **Layers 4 and 5:** Hensel lifting, the Landau–Mignotte bound, recombination and the Swinnerton-Dyer polynomials.
- **Layer 6:** size reduction, the exchange lemmas, the bounds on the potential, and existence.
- **Layer 7:** Hadamard's bound for the resultant, common factors and short multiples, the factor lattice, divisibility, and recovery of the factor.
- **Layer 8:** lift, conjugates, multiplicativity, norms of irreducibles, shifts, and factorization by gcds.

The steps the README calls prose were not formalised. These are the exchange count `log_{4/3} D₀` and the bounds of 7.3 in terms of `f`.

Layer 1 is partial. Section 1.0 is proved: the [squarefree part over a perfect field](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Squarefree/PerfectField.html#Polynomial.div_gcd_derivative_eq_C_mul_prod) and the `p`-th power part. A search of the tree finds neither 1.1 nor 1.2. For 1.1, only the extreme cases of the gcd formula are present, namely when the gcd is `1` or `f`.

## The frontier

- **The gcd formula (Layer 1.1)**: for `f` squarefree, `gcd(P, f)` is the product of the monic irreducible factors of `f` that divide `P`. This remains open, along with its two consequences: `gcd(X^(q^i) − X, f)` collects the factors of degree dividing `i`, and the number of roots in `𝔽_q` is `deg gcd(X^q − X, f)`. The tree has the special cases [`Polynomial.Factors.gcd_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Factors.html#Polynomial.Factors.gcd_eq_self_iff) and [`Polynomial.Factors.gcd_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Factors.html#Polynomial.Factors.gcd_eq_one_iff).
- **Distinct-degree factorization (Layer 1.2)**: the definitions of the remainders `fᵢ` and factors `gᵢ` and all four statements remain: remainders, factors, termination and completeness. It needs 1.1.
- **The prose links between layers**: the exchange count of Layer 6 and the bounds of 7.3 in terms of `‖f‖` have no Lean statement. The README treats them as prose steps from results that are now proved. It lists the complete Lenstra–Lenstra–Lovász factorization procedure as beyond this roadmap.
