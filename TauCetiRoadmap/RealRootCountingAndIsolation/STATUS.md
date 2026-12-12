<!--tauceti-status:v1 {"roadmap":"RealRootCountingAndIsolation","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 Artin–Schreier: real closed iff −1 is not a sum of squares and there is no proper real algebraic extension","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"c373c0359dd4b01c329685deb442de37766bd9eacf8a27c21a70ad94f5f52391","roadmap":"RealRootCountingAndIsolation","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: RealRootCountingAndIsolation

This file documents the status of the RealRootCountingAndIsolation roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has just begun. The first half of Layer 1 is proved: real closed fields are characterized by the intermediate value property for polynomials. The Artin–Schreier half of Layer 1 is open, and nothing has landed yet for Descartes' rule, Budan–Fourier, Hermite's form, Bernstein coefficients, the three circles or Vincent's theorem.

### Named results

- **Real closed fields via the intermediate value property** — an ordered field is real closed if and only if every polynomial with `f(a) f(b) < 0` for some `a < b` has a root in `(a, b)` (Basu–Pollack–Roy, Theorem 2.11, a ⇔ c); [`isRealClosed_iff_forall_exists_isRoot_Ioo`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/IVT.html#TauCeti.RealClosure.isRealClosed_iff_forall_exists_isRoot_Ioo).

### Notable definitions and infrastructure

- **Odd-degree polynomials change sign** — over an ordered field, a polynomial of odd degree takes opposite signs at two points `a < b`: the sign of minus its leading coefficient far to the left and of its leading coefficient far to the right. This is the step that gives odd-degree polynomials a root in the converse of the characterization above; [`exists_lt_and_eval_mul_eval_neg_of_odd_natDegree`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Eval/Infinity.html#Polynomial.exists_lt_and_eval_mul_eval_neg_of_odd_natDegree).

### Roadmap coverage

Layer 1 (real closed fields) is partial: §1.1 is done, and §1.2, the Artin–Schreier theorem that real closed means maximal real, has not been started. Layers 2–7 (Descartes' rule of signs, the Budan–Fourier theorem, Hermite's quadratic form, Möbius transforms and Bernstein coefficients, the theorem of three circles, and Vincent's theorem) are untouched. The statements that the README marks as proved in `Suggested.lean` (for example `fourierSequence_eq_cons` and `eval_homographicTransform`) are sketches there and have not landed in the library.

## The frontier

- **Artin–Schreier (§1.2)** — prove that a field is real closed exactly when `−1` is not a sum of squares in it and it has no proper real algebraic extension. The README's route uses Tau Ceti's orders on semireal fields and on odd-degree extensions, so the needed ingredients are already in place.
- **Parity of sign variations (§2.1)** — `Var(l)` is even exactly when the first and last nonzero entries of `l` have the same sign. This is a self-contained list lemma, and Descartes' rule over a real closed field (§2.3) and the parity statements later in the roadmap depend on it.
- **Reflection bound and the split case (§2.2)** — prove `Var(f(x)) + Var(f(−x)) + ord₀ f ≤ deg f` over an ordered domain, and deduce that `Var(f)` counts the positive roots when `f` splits. It needs only Mathlib's Descartes inequality.
- **The Fourier sequence (§3.1–3.2)** — define `Der(f)` and compute its sign variations at `0`, at `±∞` and on either side of a point. These feed Budan–Fourier (§3.3), which also needs the intermediate value theorem over real closed fields that Tau Ceti already provides.
- **Möbius transforms and the Bernstein basis (§5.1)** — define the homographic transform, `V_{a,b}` and the Bernstein basis on `[a, b]`, and prove that every polynomial has unique Bernstein coefficients. Layers 6 and 7 build on this.
