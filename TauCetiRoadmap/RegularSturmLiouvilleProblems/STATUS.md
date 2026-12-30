<!--tauceti-status:v1 {"roadmap":"RegularSturmLiouvilleProblems","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 comparison of Prüfer angles and 1.4 Sturm's comparison theorem with two leading coefficients and Wronskian end conditions","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"bd1ae266c5430c858ed82a92ad71e68bf22e5a80c3211b484de18b94e0409856","roadmap":"RegularSturmLiouvilleProblems","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: RegularSturmLiouvilleProblems

This file documents the status of the RegularSturmLiouvilleProblems roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is half done. Prüfer variables and the zero count for the quasi-derivative system (1.1 and 1.2) are proved. The comparison of Prüfer angles and the two-coefficient Sturm comparison theorem (1.3 and 1.4) are not. Oscillation theory (Layer 2) and the Green operator with the expansion theorem (Layer 3) have not begun.

### Named results

- **The Prüfer equation** — every Prüfer angle of a nontrivial solution satisfies `θ′ = cos² θ / p + (λ r − q) sin² θ` on `[a, b]`, with derivatives taken within the interval and `p` only continuous ([`hasDerivWithinAt_pruferAngle`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.SLCoeffs.IsSolution.hasDerivWithinAt_pruferAngle)).
- **The crossing property** — once a Prüfer angle of a nontrivial solution reaches `k π`, it stays above `k π` for the rest of the interval ([`int_mul_pi_lt_pruferAngle`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.SLCoeffs.IsSolution.int_mul_pi_lt_pruferAngle)).
- **The zero count** — a nontrivial solution with Prüfer angle `θ` has exactly `⌈θ(b)/π⌉ − ⌊θ(a)/π⌋ − 1` zeros in `(a, b)` ([`ncard_setOf_eq_zero_eq_ceil_sub_floor`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.SLCoeffs.IsSolution.ncard_setOf_eq_zero_eq_ceil_sub_floor)). A companion result [puts the zeros in bijection with the multiples of π](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.SLCoeffs.IsSolution.bijOn_floor_pruferAngle) strictly between `θ(a)` and `θ(b)`.
- **Existence and uniqueness of Prüfer angles** — any continuous pair without a common zero on `[a, b]` has a continuous polar angle with any admissible value at a chosen point ([`exists_isPruferAngle_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.exists_isPruferAngle_eq)), and fixing that value determines it. This is more general than target 1.1, which asks only for solutions.

### Notable definitions and infrastructure

- [`SLCoeffs`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/Regular.html#TauCeti.SLCoeffs) and [`SLCoeffs.IsSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/Regular.html#TauCeti.SLCoeffs.IsSolution) fix the setting of the whole roadmap. The equation is read as the first-order system `u′ = w/p`, `w′ = (q − λ r) u − r g`, with an inhomogeneous term ready for the Green function of Layer 3. Uniqueness for the homogeneous system ([`eq_zero_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/Regular.html#TauCeti.SLCoeffs.IsSolution.eq_zero_of_eq_zero)) is already there.
- [`IsPruferAngle`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.IsPruferAngle) is identified with a [continuous argument of the plane curve `w + i u`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm/PruferAngle.html#TauCeti.isPruferAngle_iff_eq_norm_mul_exp). Its derivative comes from a general lemma on [the derivative of a continuous argument](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Argument/Deriv.html#HasDerivAt.of_eq_norm_mul_exp), and the modified Prüfer variables of Weyl's asymptotics (2.4) can reuse the same route.

### Roadmap coverage

Layer 1 is partial. 1.1 and 1.2 are done. 1.3 (comparison of Prüfer angles for two equations) has nothing in the tree. For 1.4, the tree holds only the classical comparison theorem for one leading coefficient, [`exists_mem_Ioo_eq_zero_or_eq_mul_of_sturmLiouville`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm.html#TauCeti.exists_mem_Ioo_eq_zero_or_eq_mul_of_sturmLiouville) for `p y″ + p′ y′ + q y = 0` with `p` differentiable. The README sets that form aside as not a target. The two-coefficient, weighted version with Wronskian end conditions on `SLCoeffs` is still open. Layers 2 and 3 are untouched. The tree has no regular boundary problem with separated conditions, no eigenvalue counting and no Sturm–Liouville Green function.

## The frontier

- **Comparison of Prüfer angles (1.3)** — for `p₁ ≤ p₀` and `λ₀ r₀ − q₀ ≤ λ₁ r₁ − q₁`, an inequality of angles at one point propagates to the right, becomes strict once it is strict, and in the equality case forces both coefficient differences to vanish. It needs only the Prüfer equation now in place and a Gronwall-type monotonicity argument.
- **Sturm's comparison theorem with Wronskian end conditions (1.4)** — needs 1.3. Its proof also uses the crossing property and the intermediate value theorem, both available.
- **Regular problems and the counting formula (2.1)** — needs `RegularSLProblem`, the boundary conditions, the eigenvalue count and the solution with prescribed data at `a`, none of which exist yet. Existence would come from Tau Ceti's linear ODE solver, and monotonicity in `λ` needs 1.3.
- **Sturm's oscillation theorem (2.2)** — needs 2.1 and 1.3. Interlacing (2.3) and Weyl's asymptotics (2.4) come after it.
- **The Green function and the expansion theorem (3.1–3.3)** — not begun. The Green function needs the inhomogeneous solution theory, and the expansion theorem needs the ordering of eigenvalues from 2.2.
