<!--tauceti-status:v1 {"roadmap":"UniformQuantifierEliminationForRealClosedFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"integer models of coefficients (5.1), the projection theorem and HasSemialgebraicProjections instance over every real closed field (5.2), closure (5.3)","state":"untouched"},{"id":"Layer 6","remaining":"transfer and ULift lemmas (6.1), solvability of integer systems (6.2), semialgebraicExtension and its properties (6.3, 6.4)","state":"untouched"}],"readme_sha":"d111361f817841b50e562f53090c8f2cb7230c97e9aaffa4d73fae5c00023bc0","roadmap":"UniformQuantifierEliminationForRealClosedFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: UniformQuantifierEliminationForRealClosedFields

This file documents the status of the UniformQuantifierEliminationForRealClosedFields roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core is done. Layers 1–4 are in the tree index, up to uniform elimination of existential quantifiers over integer-polynomial sign conditions, with one description valid in every ordered real closed field of a fixed universe. Nothing from Layers 5 and 6 has landed: there are no integer models of coefficients, no projection theorem or `HasSemialgebraicProjections` instance beyond `ℝ`, no closure theorem, no transfer and no extension of semialgebraic sets.

### Named results

- **Uniform quantifier elimination (polynomial form)**: existential quantification over a finite block of coordinates preserves uniform semialgebraicity, by [`TauCeti.IsUniformlySemialgebraic.exists_sumElim`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/Projection.html#TauCeti.IsUniformlySemialgebraic.exists_sumElim), which is built from the one-coordinate case [`exists_optionElim`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/Projection.html#TauCeti.IsUniformlySemialgebraic.exists_optionElim).
- **The uniform Tarski–Seidenberg principle**: the parameters at which a fixed sign vector is realized on a specialized parametric family form a uniformly semialgebraic family ([`isUniformlySemialgebraic_exists_sign_eval_map_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/Projection.html#TauCeti.isUniformlySemialgebraic_exists_sign_eval_map_eq)).
- **Uniform Tarski queries**: a prescribed value of the Tarski query of two specialized integer-coefficient families is a uniform semialgebraic condition on the parameters ([`Polynomial.isUniformlySemialgebraic_tarskiQuery_map_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/TarskiQuery.html#Polynomial.isUniformlySemialgebraic_tarskiQuery_map_eq)). Its proof reduces to the monic case ([`Polynomial.tarskiQuery_map_eq_of_monic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Subresultant/TarskiQuery.html#Polynomial.tarskiQuery_map_eq_of_monic)).
- **Realizability on the line by Tarski queries**: a sign condition on a finite family is realized somewhere exactly when the Ben-Or–Kozen–Reif count over the roots of `C C′` is positive, or it is the sign condition at `±∞` ([`exists_sign_eval_eq_iff_tarskiQuery`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/SignDetermination/WholeLine.html#TauCeti.SignDetermination.exists_sign_eval_eq_iff_tarskiQuery)).

### Notable definitions and infrastructure

- **Uniformly semialgebraic properties** ([`TauCeti.IsUniformlySemialgebraic`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/Basic.html#TauCeti.IsUniformlySemialgebraic) on [`TauCeti.RealClosedPred`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/Basic.html#TauCeti.RealClosedPred)) carry one finite list of integer polynomials and one sign condition for every ordered real closed field at once. They are closed under Boolean combinations, substitution and specialization to a semialgebraic set.
- **Invariance under homomorphisms** ([`apply_comp_ringHom_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Uniform/Basic.html#TauCeti.IsUniformlySemialgebraic.apply_comp_ringHom_iff)): a ring homomorphism of ordered real closed fields in one universe preserves and reflects every uniform property. With elimination, this is the engine the transfer statements of Layer 6 are meant to run on.
- **A root bound over ordered rings** ([`Polynomial.abs_lt_sum_abs_roots_add_one`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Roots.html#Polynomial.abs_lt_sum_abs_roots_add_one)) gives an explicit point beyond every root for the outer samples of Layer 1.

### Roadmap coverage

Layers 1–4 are done: every named target of 1.1–1.2, 2.1–2.3, 3.1–3.2 and 4.1–4.2 is in the tree index. Layers 5 and 6 are untouched. A search for the integer-model lemmas of 5.1, the projection theorem and instance of 5.2, the order-topology closure of 5.3, the transfer and `ULift` lemmas of 6.1, the integer-system statement of 6.2 and `semialgebraicExtension` of 6.3–6.4 found nothing. The only instance of [`TauCeti.HasSemialgebraicProjections`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/Basic.html#TauCeti.HasSemialgebraicProjections) in the index is the one for `ℝ` ([`instHasSemialgebraicProjectionsReal`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Existence.html#TauCeti.instHasSemialgebraicProjectionsReal)).

## The frontier

- **The projection theorem and the instance (5.2)**: prove `isSemialgebraic_image_tail_of_isRealClosed` and `hasSemialgebraicProjections_of_isRealClosed`. The README's fixed-field route needs only Layer 1 and the existing fixed-field Tarski-query theorem, and both are in place. This is the step that discharges Tau Ceti's conditional theorems on definable sets over every ordered real closed field.
- **Integer models of coefficients (5.1)**: the API lemmas `MvPolynomial.exists_aeval_X_C_eq` and `MvPolynomial.eval_map_aeval_X_C`, which turn polynomials over `R` into integer polynomials in coefficient variables. They are prerequisites for 6.1 and 6.4, and for comparing 5.2 with the uniform statement.
- **Transfer of polynomial systems (6.1)**, with the `ULift` lemmas `isStrictOrderedRing_ulift` and `isRealClosed_ulift`. Elimination and homomorphism invariance are in place; it waits on 5.1. Solvability of integer systems in any two real closed fields (6.2) then follows from 4.2 and the same `ULift` lemmas.
- **Closure over the order topology (5.3)**: `IsSemialgebraic.closure_of_isRealClosed`, which waits on 5.2.
- **Extension of semialgebraic sets (6.3, 6.4)**: define `semialgebraicExtension` and prove independence of the description, then commutation with projections. Both wait on 6.1.
