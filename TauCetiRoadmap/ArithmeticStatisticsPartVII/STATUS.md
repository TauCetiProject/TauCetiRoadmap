<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"intersection-dimension law and its limit, general fibres, finite and parity-conditioned moments, Delaunay law, alternating and p-adic models, all conjectures and twist theorems","state":"partial"}],"readme_sha":"af782c3cb441ceea2f227235e6bfc3d3b44c61a604926bf918c96a8bd935463a","roadmap":"ArithmeticStatisticsPartVII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ArithmeticStatisticsPartVII

This file documents the status of the ArithmeticStatisticsPartVII roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, Layer 5, and it is partial. Its two foundations are in place: the finite geometry of maximal isotropic subspaces, with their total count, and the Poonen–Rains distribution, with its generating function, moments and parity. The bridge between them, the intersection-dimension law and its convergence to Poonen–Rains, has not begun. Nor has anything in the alternating-matrix and p-adic models, the Cohen–Lenstra and Cohen–Martinet statements, the Selmer conjectures or Kane's twist theorem.

### Named results

- **The number of maximal isotropic subspaces** — a weakly metabolic quadratic space of dimension 2n over a field with q elements has exactly ∏_{j<n}(q^j + 1) maximal isotropic subspaces, in every characteristic ([`QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces)).
- **The Poonen–Rains generating function** — for p > 1 and every real or complex z, Σ a_d z^d = ∏_{i≥0}(1 + z p^{−i})/(1 + p^{−i}) ([`TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow)). The moment and parity statements are its specialisations.
- **The Poonen–Rains moments** — E[p^{mX}] = ∏_{i=1}^{m}(p^i + 1) for every m, so 3 at p = 2 and m = 1, matching Bhargava and Shankar's average size of 2-Selmer groups ([`TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow_mul)).
- **Poonen–Rains parity** — even and odd dimensions each have mass one half ([`TauCeti.Probability.hasSum_poonenRainsWeight_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.hasSum_poonenRainsWeight_two_mul)).
- **Fibres of isotropic reduction by a line** — reduction by an isotropic line sends exactly q^{n−1} + 1 maximal isotropics onto each maximal isotropic of X^⊥/X ([`QuadraticMap.IsWeaklyMetabolic.natCard_isotropicReduction_fiber_of_finrank_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.natCard_isotropicReduction_fiber_of_finrank_eq_one)). Equal fibres make the reduced subspace uniform, which is the inductive step of the intersection law.

### Notable definitions and infrastructure

- **Maximal isotropic and weakly metabolic** ([`QuadraticMap.IsMaxIsotropic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Basic.html#QuadraticMap.IsMaxIsotropic), [`QuadraticMap.IsWeaklyMetabolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Basic.html#QuadraticMap.IsWeaklyMetabolic)). These form the parameter space of the finite model. The form itself is required to vanish, so the README's characteristic-two counterexamples behave correctly.
- **Isotropic reduction** ([`QuadraticMap.isotropicReduction`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.isotropicReduction)). It maps the maximal isotropics of V onto those of X^⊥/X and keeps the quotient weakly metabolic, so induction on dimension runs through it.
- **The Poonen–Rains distribution** ([`TauCeti.Probability.poonenRainsPMF`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.poonenRainsPMF)). This is the weights a_d = c_p ∏_{j≤d} p/(p^j − 1) as a probability mass function on ℕ for p > 1, with normalisation proved directly rather than as a limit of finite laws. It is the target law for §§5.5–5.9.

### Roadmap coverage

Layer 5 is partial. In §5.4, maximal isotropic subspaces, their number and the isotropic reduction map are done. The reduction map lacks the compatibility of successive reductions. The fibre count is done only when X is a line, and the intersection-dimension generating function and its closed form are untouched. In §5.5, the Poonen–Rains distribution is done, including the alternate product for c_p, the recurrence and positivity. Its limiting moments and limiting parity are done too. Not done in §5.5: convergence of the finite intersection laws, the finite moments, parity-conditioned moments, and Delaunay's Sha law and its compatibility. Searches of the current tree find nothing for §§5.1–5.3 or §§5.6 onward, including alternating matrices, the BKLPR model, every Selmer conjecture, Kane's theorem and the three-isogeny applications.

## The frontier

- **Intersection-dimension generating function.** Prove that the sum of z^dim(Z∩W) over maximal isotropics Z is ∏_{i<n}(z + q^i). The README's induction reduces by a line in W, and it needs only the line fibre count and the total count, which are both in place.
- **Closed form and convergence to Poonen–Rains.** Extract the coefficients with the Cauchy q-binomial theorem, then pass to the limit. The limiting law and its convergent products now exist, so only the finite side is missing.
- **Parity-conditioned moments.** Show that conditioning on either parity leaves E[p^{mX}] unchanged. In the limit this is the existing generating function evaluated at z = −p^m, so it needs no finite geometry. The finite version waits on the generating function above.
- **Delaunay's Sha p-rank law and its compatibility (§5.5).** Mixing Delaunay's laws over a rank prior gives the Poonen–Rains distribution exactly when ranks zero and one each have probability one half. The target distribution is now available. The README schedules this after the alternating laws of §5.6.
- **Fibres over higher-dimensional X.** Extend the line case to ∏_{i=1}^{dim X}(q^{n−i} + 1) along a flag. This needs the still-missing compatibility of successive reductions. Neither the total count nor the intersection law depends on it.
