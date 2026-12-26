<!--tauceti-status:v1 {"roadmap":"NoncommutativeRationalAndAlgebraicSeries","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Schützenberger's theorem and rational supports (§1.7), rational solutions of linear systems (§1.6), abelianize_inverse/ofFreeAlgebra, §1.4 commutative images","state":"partial"},{"id":"Layer 2","remaining":"rational ⇒ algebraic, algebraic supports, unambiguous languages, free-group identity language, §2.6 abelianization, §2.7 rational ⊙ algebraic","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"9704384cbb55be984bba6d0ddb9a696fac5e2eacfae518f00f40de32d38db4d7","roadmap":"NoncommutativeRationalAndAlgebraicSeries","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: NoncommutativeRationalAndAlgebraicSeries

This file documents the status of the NoncommutativeRationalAndAlgebraicSeries roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly built. Units, polynomials, supports, Hadamard products and recognizable series are complete, and rational series are defined, but Schützenberger's theorem and the rational half of linear systems are still missing. Layer 2 has begun: proper systems, algebraic series with their closure properties, grammars of systems and the Jacobian criterion are in place. Its applications (unambiguous languages, the free-group identity language, abelianizations, rational ⊙ algebraic) are not. Layer 3 has not begun.

### Named results

- **The unit criterion for word series**: a word series is invertible exactly when its constant coefficient is a unit, over every ring, and the inverse is given by a noncommutative geometric series ([`isUnit_iff_isUnit_constantCoeff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Inverse.html#TauCeti.WordSeries.isUnit_iff_isUnit_constantCoeff), [`inverse_one_sub`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Inverse.html#TauCeti.WordSeries.inverse_one_sub)). The same criterion holds for square matrices of word series ([`isUnit_iff_isUnit_map_constantCoeff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Matrix.html#TauCeti.WordSeries.isUnit_iff_isUnit_map_constantCoeff)).
- **The Hankel criterion**: over a left Noetherian ring, a series is recognizable exactly when its left quotients span a finitely generated module. Over a division ring, the dimension of that span is a number of states that suffices ([`isRecognizable_iff_finite_span_range_leftQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Hankel.html#TauCeti.WordSeries.isRecognizable_iff_finite_span_range_leftQuotient)). This is more general than the roadmap's field case.
- **Regular languages as supports**: over a finite semiring with `1 ≠ 0`, the regular languages are exactly the supports of recognizable series ([`isRegular_iff_exists_isRecognizable`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Automaton.html#Language.isRegular_iff_exists_isRecognizable)). The roadmap's rational form awaits Schützenberger's theorem.
- **Existence and uniqueness for proper algebraic systems**: every proper system `zᵢ = pᵢ(x, z)` has exactly one solution without constant terms, over every commutative semiring ([`existsUnique_isSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/ProperSystem.html#TauCeti.WordSeries.existsUnique_isSolution)). When coefficients cannot cancel, the support of each component is the language of the system's grammar ([`support_eq_language_systemGrammar`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Grammar.html#TauCeti.WordSeries.support_eq_language_systemGrammar)).
- **The Jacobian criterion**: a common zero of `n` polynomials in `n` variables over a field, with nonzero Jacobian determinant, has separable coordinates ([`isSeparable_of_aeval_eq_zero_of_det_ne_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.isSeparable_of_aeval_eq_zero_of_det_ne_zero)).

### Notable definitions and infrastructure

- **Rational and recognizable series** ([`rationalSubalgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Rational.html#TauCeti.WordSeries.rationalSubalgebra), [`IsRecognizable`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Recognizable.html#TauCeti.WordSeries.IsRecognizable)). The rational series have an induction principle over constants, letters, sums, products and inverses of units. The recognizable series are closed under all of these, and under Hadamard products as well.
- **Algebraic series** ([`IsAlgebraicSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Algebraic.html#TauCeti.WordSeries.IsAlgebraicSeries)). A series is algebraic when it is a constant plus a component of the solution of a finite proper system. These series form a subalgebra closed under inverses, and polynomials can be evaluated at algebraic series. Each system also carries its grammar ([`systemGrammar`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Grammar.html#TauCeti.WordSeries.systemGrammar)).
- **The abelianization** ([`abelianize`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Abelianization.html#TauCeti.WordSeries.abelianize)). This is an algebra map to multivariate power series that sums coefficients over the words of each content.

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1, §1.2 and §1.5 are done. §1.5 now includes closure under inverses and Hadamard products, the deterministic-automaton representation ([`Language.IsRegular.isRecognizable_ofLanguage`](https://taucetiproject.org/docs/TauCeti/RingTheory/WordSeries/Automaton.html#Language.IsRegular.isRecognizable_ofLanguage)) and the Hankel criterion.
  - §1.3 is done except for compatibility with `Ring.inverse` and with the polynomial map.
  - §1.4 has the subalgebra, generation by the letters and the finitely-many-letters lemma. It lacks the two commutative comparisons.
  - §1.6 has the unit criterion for matrices and unique solvability. It lacks the rationality of solutions.
  - §1.7 has nothing beyond the recognizable form of the regular-support theorem.
- **Layer 2 is partial.**
  - §2.1 and §2.5 are done.
  - §2.2 has the definition and closure properties. It lacks rational ⇒ algebraic and algebraic supports.
  - §2.3 has the grammar and the theorem that supports are languages. It lacks the change of coefficients and unambiguous languages.
  - The tree index shows nothing for §§2.4, 2.6 and 2.7.
- **Layer 3 is untouched.** The tree index has no specialization at one, Laurent coefficients or noncommutative diagonals.

## The frontier

- **Rational implies recognizable (§1.7)**: the closure properties are all in place, so induction on rational series should give it.
- **Rational linear systems and Schützenberger's theorem (§§1.6, 1.7)**: the next step is to show that `M⁻¹` has rational entries when `M` has rational entries and a unit constant matrix. Recognizable ⇒ rational over a finite alphabet, and the rational-support theorems, then follow.
- **Algebraic supports and unambiguous languages (§§2.2, 2.3)**: rational ⇒ algebraic needs only the closure properties already proved. The unambiguous-language theorem still needs the change of coefficients from `ℕ`.
- **Finishing the abelianization and §2.6**: §2.6, the algebraicity of the abelianization of an algebraic series, can use the Jacobian criterion that is now proved. It first needs the abelianization to commute with inverses. The commutative comparisons of §1.4 need a rational predicate for multivariate power series (`MvPowerSeries.IsRational`), which the tree index does not contain.
- **The free-group identity language (§2.4)**: no part of it exists yet. Layer 3 depends on it.
