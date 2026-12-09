<!--tauceti-status:v1 {"roadmap":"SymplecticFieldTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"density of nondegenerate contact forms (0.1); orientation lines, marker action and good/bad orbits (0.2); finite signed monomial expansions (0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"q-coefficients and ℏ-adic extension of the 7.1 carrier; Poisson bracket and Weyl product (7.2) onward","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"0d768f00d7f518c58294b7f1f0e418b5170eca58a44d72e7d71d3f153906796b","roadmap":"SymplecticFieldTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: SymplecticFieldTheory

This file documents the status of the SymplecticFieldTheory roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete. The orbit algebra and its odd-derivation theory are done, and Reeb orbits now have multiplicities, markers and action-bounded finiteness. Still missing are generic nondegenerate forms and the orientation lines that define good and bad orbits. Layer 7 has begun with the p-variable part of its coefficient carrier. Layers 1–6, 8 and 9 have not started.

### Named results

- **Finiteness below an action bound** — on a compact contact manifold whose closed Reeb orbits of action at most A are all nondegenerate, there are [only finitely many such orbits](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/ClosedOrbit/Basic.html#TauCeti.SmoothForm.IsContactForm.finite_closedOrbit_period_le), multiple covers included.
- **The even-cover criterion** — a nondegenerate orbit's parity, the sign of det(1 − A_γ), [differs from that of its simple orbit](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/ClosedOrbit/Parity.html#TauCeti.SmoothForm.IsContactForm.orbitParity_ne_orbitParity_primitive_iff) exactly when the multiplicity is even and the simple orbit's return map has an odd number of eigenvalues in (−1, 0). This is the eigenvalue form of the bad-orbit criterion; it is not yet tied to orientation lines.
- **Odd derivations are free on generators** — a Koszul-odd linear assignment V → A(V) [extends uniquely](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Derivation.html#TauCeti.SignedSym.existsUnique_odd_extension) to a map of A(V) obeying the signed Leibniz rule.
- **The square-zero criterion** — an odd signed Leibniz map [squares to zero](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Derivation.html#TauCeti.SignedSym.comp_self_eq_zero_iff) exactly when its square vanishes on generators. This is the algebraic reduction of Layer 5's d² = 0, not that identity itself.
- **The Sym ⊗ Λ decomposition** — when 2 is invertible, the orbit algebra is [canonically Sym(V_even) ⊗ Λ(V_odd)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Parity/Decomposition.html#TauCeti.SignedSym.symTensorExteriorEquiv).

### Notable definitions and infrastructure

- [`SignedSym`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Basic.html#TauCeti.SignedSym) is the orbit algebra A(V), internally ℤ-graded by input degree. It comes with the disjoint-orbit tensor splitting and the parity reduction, and it will be the source and target of the contact differential.
- **Closed orbits and their markers.** An unparametrized orbit of multiplicity κ has a cyclic [reparametrization group](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/ClosedOrbit.html#Flow.ClosedOrbit.reparamSubgroup) ℤ/κ that acts simply transitively on its [asymptotic markers](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/ClosedOrbit.html#Flow.PeriodicTrajectory.markersOver) over each point. Its [linearized return map](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/Flow.html#TauCeti.SmoothForm.IsContactForm.linearizedReebReturn) is a symplectomorphism of ξ. This is the data that the orientation lines of 0.2 and the asymptotic operators of 1.1 are built on.
- [`SuperMvPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/Basic.html#TauCeti.SuperMvPowerSeries) is the ring of power series in supercommuting variables over a twisted coefficient ring. Its [product coefficients are finite sums](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/Basic.html#TauCeti.SuperMvPowerSeries.coeff_mul) and its right partial derivatives supercommute. It is the p-word-completed half of the Weyl carrier.

### Roadmap coverage

**Layer 0 is partial.**
- 0.1 is done except for genericity: the nondegenerate parameters in a smooth family [form a Gδ set](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/ClosedOrbit/Persistence.html#TauCeti.SmoothForm.isGδ_setOf_forall_isNondegenerateOrbit), but they are not shown to be dense.
- 0.2 has the parity and the even-cover eigenvalue criterion. It has no orientation lines, no marker action on them, no good/bad definition and no module V.
- 0.3–0.5 are done. The Koszul permutation sign is now in, but finite signed monomial expansions are not evident.

**Layer 7 is partial.** 7.1's carrier exists on the p-side only, with no ℏ-adic extension and no q-polynomial instantiation in evidence. Sections 7.2–7.8 are untouched.

**Layers 1–6, 8 and 9 are untouched.**

## The frontier

- **Good and bad orbits (0.2).** Build the orientation line o_γ and its cyclic marker action, define good and bad, and match badness with the parity criterion that is already proved. This needs HeegaardFloer's determinant lines and Conley–Zehnder normalization.
- **Generic nondegenerate forms (0.1).** The nondegenerate parameter set is already Gδ. What remains is the perturbation argument showing it is dense, which produces nondegenerate contact forms.
- **Asymptotic operators (1.1).** The first Layer 1 target, now that orbits and return maps exist. It needs HeegaardFloer F1.3–F1.5 for the self-adjoint carrier and the Conley–Zehnder convention.
- **The Weyl carrier and product (7.1–7.2).** Instantiate the coefficients as q-polynomials and add the ℏ-adic extension. Then build the Poisson bracket and the Weyl product with [p_γ, q_γ] = κ_γ ℏ.
- **Monomial adapters (0.3).** Finite signed monomial expansions, and any braid identities beyond the [Koszul reordering rule](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Supercommutativity/Permutation.html#TauCeti.list_prod_ofFn_comp_perm_of_mul_eq_uzpow_smul_mul).
