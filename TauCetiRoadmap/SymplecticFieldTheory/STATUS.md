<!--tauceti-status:v1 {"roadmap":"SymplecticFieldTheory","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"density of nondegenerate contact forms (0.1); orientation lines, marker action and good/bad orbits (0.2); finite signed monomial expansions (0.3)","state":"partial"},{"id":"Layer 1","remaining":"only local energy densities of 1.3 exist; asymptotic operators, punctured maps, Stokes bound, convergence and compactness remain","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"q-coefficients and ℏ-adic extension of the 7.1 carrier; Poisson bracket and Weyl product (7.2) onward","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"954b9051451bd6e73322efa3ec4e072dc12c95e0d38e9d2ce9129c90cd28824c","roadmap":"SymplecticFieldTheory","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: SymplecticFieldTheory

This file documents the status of the SymplecticFieldTheory roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete. The orbit algebra and its odd-derivation theory are done, and Reeb orbits have multiplicities, markers, parities and action-bounded finiteness. Still missing are generic nondegenerate forms and the orientation lines that define good and bad orbits. Layer 7 has the p-variable half of its coefficient carrier, and Layer 1 has only local energy groundwork. Layers 2–6, 8 and 9 have not started.

### Named results

- **Finiteness below an action bound** — if every closed orbit of action at most A is nondegenerate, there are [only finitely many such orbits](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/StableHamiltonian/ClosedOrbit/Basic.html#TauCeti.SmoothForm.IsStableHamiltonian.finite_closedOrbit_period_le), multiple covers included. This is now stated for stable Hamiltonian structures on a compact manifold, with contact forms as a special case.
- **The even-cover criterion** — a nondegenerate orbit's parity, the sign of det(1 − A_γ), [differs from that of its simple orbit](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/StableHamiltonian/ClosedOrbit/Parity.html#TauCeti.SmoothForm.IsStableHamiltonian.orbitParity_ne_orbitParity_primitive_iff) exactly when the multiplicity is even and the simple orbit's return map has an odd number of eigenvalues in (−1, 0). This is the eigenvalue form of the bad-orbit criterion, but it is not yet tied to orientation lines.
- **Odd derivations are free on generators** — a Koszul-odd linear assignment V → A(V) [extends uniquely](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Derivation.html#TauCeti.SignedSym.existsUnique_odd_extension) to a map of A(V) obeying the signed Leibniz rule.
- **The square-zero criterion** — an odd signed Leibniz map [squares to zero](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Derivation.html#TauCeti.SignedSym.comp_self_eq_zero_iff) exactly when its square vanishes on generators. This is the algebraic reduction of Layer 5's d² = 0, not that identity itself.
- **The Sym ⊗ Λ decomposition** — when 2 is invertible, the orbit algebra is [canonically Sym(V_even) ⊗ Λ(V_odd)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Parity/Decomposition.html#TauCeti.SignedSym.symTensorExteriorEquiv). In particular, [odd elements square to zero](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Supercommutativity.html#TauCeti.SignedSym.sq_eq_zero).

### Notable definitions and infrastructure

- [`SignedSym`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Basic.html#TauCeti.SignedSym) is the orbit algebra A(V). It is internally ℤ-graded by input degree and graded by word length, and it comes with the disjoint-orbit tensor splitting and the parity reduction.
- **Closed orbits and their markers.** An unparametrized orbit of multiplicity κ has a cyclic [reparametrization group](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/ClosedOrbit.html#Flow.ClosedOrbit.reparamSubgroup) ℤ/κ that acts simply transitively on its [asymptotic markers](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/ClosedOrbit.html#Flow.PeriodicTrajectory.markersOver), and periods are [uniformly bounded below](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/PeriodBound.html#TauCeti.SmoothForm.IsContactForm.exists_pos_period_le).
- [`SuperMvPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/Basic.html#TauCeti.SuperMvPowerSeries) is the ring of power series in supercommuting variables. Its product coefficients are finite sums, and its partial derivatives supercommute. It now has an [internal even/odd grading](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/Parity.html#TauCeti.SuperMvPowerSeries.isInternal_parityPiece), and it is [supercommutative](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/Parity.html#TauCeti.SuperMvPowerSeries.mul_eq_uzpow_smul_mul) over supercommutative coefficients.

### Roadmap coverage

- **Layer 0 is partial.**
  - 0.1 is done except for genericity. The nondegenerate parameters in a smooth family [form a Gδ set](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/ClosedOrbit/Persistence.html#TauCeti.SmoothForm.isGδ_setOf_forall_isNondegenerateOrbit), but they are not shown to be dense.
  - 0.2 has the parity and the even-cover criterion. It has no orientation lines, no marker action on them, no good/bad definition and no module V.
  - 0.3–0.5 are done, apart from finite signed monomial expansions. Pieces are spanned by words and products reorder with the Koszul sign, but no monomial basis or expansion is evident.
- **Layer 1 is partial, barely.** For maps into a symplectization, the end energy and ω-energy of 1.3 are defined. They are nonnegative on holomorphic maps, and the [end energy of a trivial cylinder is its action](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/Symplectization/Energy.html#TauCeti.SmoothForm.endEnergy_trivialCylinder). Asymptotic operators, punctured maps, the Stokes action bound, asymptotic convergence and compactness are absent.
- **Layer 7 is partial.** 7.1's carrier exists on the p-side only, with no q-polynomial coefficients or ℏ-adic extension. Sections 7.2–7.8 are untouched.
- **Layers 2–6, 8 and 9 are untouched.**

## The frontier

- **Good and bad orbits (0.2).** Build the orientation line o_γ and its cyclic marker action, then define good and bad and match badness with the parity criterion that is already proved. This needs HeegaardFloer's determinant lines. A [Conley–Zehnder index](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SymplecticGroup/ConleyZehnder.html#TauCeti.GLSymplectic.conleyZehnderIndex) for symplectic matrices already exists in the tree.
- **Generic nondegenerate forms (0.1).** The nondegenerate parameter set is already Gδ. What remains is the perturbation argument showing that it is dense.
- **The Weyl carrier and product (7.1–7.2).** Adjoin q-polynomial coefficients and the ℏ-adic extension. Then build the Poisson bracket {p_γ, q_η} = δ κ_γ and the Weyl product with [p_γ, q_γ] = κ_γ ℏ.
- **Asymptotic operators (1.1).** This is the first analytic target of Layer 1, now that orbits and return maps exist. It needs HeegaardFloer F1.3–F1.5 for the self-adjoint carrier.
- **Energy identities (1.3).** Using the existing energy densities, prove the Stokes formula bounding energy by the actions of the ends. This requires the punctured maps of 1.2.
