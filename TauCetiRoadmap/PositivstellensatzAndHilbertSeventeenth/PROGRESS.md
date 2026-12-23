# Progress log: PositivstellensatzAndHilbertSeventeenth

An append-only record of what landed on the PositivstellensatzAndHilbertSeventeenth roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5fafd4b384f373760e7efd1118e61a762bcf745d","prs":[61460],"roadmap":"PositivstellensatzAndHilbertSeventeenth","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
## PositivstellensatzAndHilbertSeventeenth: 2026-12-17 to 2026-12-17 (`5fafd4b` to `56ba3b7`)

The roadmap's first milestone is in: the description of nonnegative polynomials in one variable over every ordered real closed field, §7.1 (TauCeti#61460). The [two-squares theorem](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/SumTwoSquares.html#Polynomial.forall_nonneg_iff_exists_eq_sq_add_sq) says that such a polynomial is nonnegative exactly when it is a sum of two squares of polynomials. Its companion, the [root criterion](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/SumTwoSquares.html#Polynomial.forall_nonneg_iff_even_rootMultiplicity), says it is nonnegative exactly when it is zero, or its leading coefficient is positive and every root has even multiplicity. A [degree-bounded form](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/SumTwoSquares.html#Polynomial.exists_eq_sq_add_sq_of_nonneg) takes both squares of at most half the degree; the roadmap had recorded this direction in Tau Ceti only over `ℝ`. The proof runs through a factorization lemma: over a real closed field, a polynomial of positive degree with no roots is divisible by a quadratic `(X − u)² + v²` with `v ≠ 0`. It also uses the fact that a polynomial nonnegative on an ordered field has a nonnegative leading coefficient.

Nothing else in the roadmap has started. Layer 7 still lacks the quartic decomposition, the zero case, the linear step and Hilbert's theorem on ternary quartics. The cones, the Positivstellensatz, real ideals, Artin's theorem, Pfister's bound, Schmüdgen's theorem and Hilbert's classification over a real closed field have no declarations in the tree.
