<!--tauceti-status:v1 {"roadmap":"NoncommutativeRationalAndAlgebraicSeries","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 polynomials/supports/Hadamard, rest of §1.5, rational series §1.4, linear systems §1.6, Schützenberger §1.7, abelianize_inverse","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"9704384cbb55be984bba6d0ddb9a696fac5e2eacfae518f00f40de32d38db4d7","roadmap":"NoncommutativeRationalAndAlgebraicSeries","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: NoncommutativeRationalAndAlgebraicSeries

This file documents the status of the NoncommutativeRationalAndAlgebraicSeries roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has begun. Units and the geometric series (§1.1) are complete, and so is most of the abelianization (§1.3). Recognizable series (§1.5) have their definition and part of their closure properties. Polynomials, supports and Hadamard products, rational series, linear systems and Schützenberger's theorem have not been started, and nothing has landed for algebraic series (Layer 2) or for specialization and noncommutative diagonals (Layer 3).

### Named results

- **The unit criterion for word series**: a word series is invertible exactly when its constant coefficient is a unit, over every ring, commutative or not; over a division ring this means the constant coefficient is nonzero ([`isUnit_iff_isUnit_constantCoeff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Inverse.html#TauCeti.WordSeries.isUnit_iff_isUnit_constantCoeff), [`isUnit_iff_constantCoeff_ne_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Inverse.html#TauCeti.WordSeries.isUnit_iff_constantCoeff_ne_zero)).
- **The noncommutative geometric series**: for `f` with no constant term, `(1 − f)⁻¹ = ∑ fⁿ`, and at a word `w` only the powers `n ≤ |w|` contribute ([`inverse_one_sub`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Inverse.html#TauCeti.WordSeries.inverse_one_sub)). The general inverse is reduced to it ([`inverse_eq_inverse_one_sub_mul_C`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Inverse.html#TauCeti.WordSeries.inverse_eq_inverse_one_sub_mul_C)).
- **Closure of recognizable series under products**: the product of two series recognized by finite linear representations is again recognized by one ([`IsRecognizable.mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Recognizable.html#TauCeti.WordSeries.IsRecognizable.mul)). Closure under sums, scalar multiples and powers comes with it.
- **Counting words by content**: over any alphabet, finite or infinite, the words with a prescribed number of occurrences of each letter form a finite set, and its size is the multinomial coefficient ([`ncard_setOfPred_content_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/FreeMonoid/Content.html#FreeMonoid.ncard_setOfPred_content_eq)).

### Notable definitions and infrastructure

- **Linear representations and recognizable series** ([`LinearRepresentation`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Recognizable.html#TauCeti.WordSeries.LinearRepresentation), [`IsRecognizable`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Recognizable.html#TauCeti.WordSeries.IsRecognizable)). These are the weighted automata `⟨f, w⟩ = λ μ(w) γ`. Each state has its own series, characterized by a left-quotient recurrence ([`stateSeries_unique`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Recognizable.html#TauCeti.WordSeries.LinearRepresentation.stateSeries_unique)). There is also a criterion: a finite family of series closed under deleting a first letter is recognizable. That criterion is the tool for the remaining closure properties and for the recognizable-implies-rational direction.
- **The abelianization** ([`abelianize`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Abelianization.html#TauCeti.WordSeries.abelianize)). This is an `R`-algebra map from word series to multivariate power series that sends each letter to its variable. Its coefficient at `xⁿ` is the sum over the words of content `n`. It keeps constant coefficients, and it carries length `≥ m` to total degree `≥ m`. It is what Layers 2 and 3 will use to pass to commutative series.

### Roadmap coverage

Layer 1 is partial:

- **§1.1 (units and the geometric series):** done.
- **§1.3 (the abelianization):** done except two items. It is not yet shown to agree with the map of free algebras on polynomials, and it is not yet shown to commute with inverses.
- **§1.5 (recognizable series):** has the definitions, the reduction to nonempty words, and closure under constants, letters, sums, scalars and products. It lacks closure under inverses and Hadamard products, the deterministic-automaton representation, and the Hankel criterion.
- **§1.2, §1.4, §1.6 and §1.7:** no declarations in the tree. That covers polynomials, supports and Hadamard products; rational series; linear systems with a unit constant matrix; and Schützenberger's theorem.

Layers 2 and 3 are untouched. A search of the tree found no proper algebraic systems, algebraic series, grammars, free-group identity language, elementwise Jacobian criterion, specialization at one, or Laurent coefficients of word series.

## The frontier

- **Polynomials, supports and the Hadamard product (§1.2)**: none of these exists yet: the embedding of the free algebra, supports, characteristic series of languages, or the Hadamard product. They are needed for the rest of §1.5 and for §1.7.
- **The rest of recognizable series (§1.5)**: closure under inverses and Hadamard products, the deterministic-automaton representation of a regular language, and the Hankel criterion over a field. The Hadamard and automaton items need §1.2.
- **Rational series and Schützenberger's theorem (§§1.4, 1.6, 1.7)**: the rational subalgebra, linear systems whose constant matrix is a unit, and the equivalence of rational and recognizable over a finite alphabet. The units and geometric series that these need are now in place.
- **Finishing the abelianization (§1.3)**: show that it commutes with `Ring.inverse` and that it agrees with the polynomial map on the free algebra; the second needs §1.2's embedding.
- **Entry points to Layer 2**: two parts depend on almost nothing. Existence and uniqueness of solutions of proper algebraic systems (§2.1) needs only the carrier and its filtration, and the elementwise Jacobian criterion (§2.5) is pure field theory.
