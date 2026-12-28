<!--tauceti-status:v1 {"roadmap":"SymplecticFieldTheory","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"density of nondegenerate contact forms (0.1); orbit orientation lines o_γ, marker action, good/bad orbits and the module V (0.2)","state":"partial"},{"id":"Layer 1","remaining":"only local energy densities of 1.3 exist; asymptotic operators, punctured maps, Stokes bound, convergence and compactness remain","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"ℏ-adic extension (7.1); Jacobi identity, Weyl product and classical limit (7.2); 7.3 onward","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"954b9051451bd6e73322efa3ec4e072dc12c95e0d38e9d2ce9129c90cd28824c","roadmap":"SymplecticFieldTheory","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SymplecticFieldTheory

This file documents the status of the SymplecticFieldTheory roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic half of Layer 0 is done, now including monomial bases. Reeb orbits have multiplicities, markers, parities and action-bounded finiteness. Still missing in Layer 0 are generic nondegenerate forms and the orientation lines of orbits that define good and bad orbits, though the linear algebra behind the latter has arrived. Layer 7 has its coefficient carrier without ℏ and the first half of a Poisson bracket. Layer 1 has only local energy groundwork, and Layers 2–6, 8 and 9 have not started.

### Named results

- **Finiteness below an action bound**: if every closed orbit of action at most A is nondegenerate, there are [only finitely many such orbits](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/StableHamiltonian/ClosedOrbit/Basic.html#TauCeti.SmoothForm.IsStableHamiltonian.finite_closedOrbit_period_le), multiple covers included. It is stated for stable Hamiltonian structures, contact forms included.
- **The even-cover criterion**: a nondegenerate orbit's parity, the sign of det(1 − A_γ), [differs from that of its simple orbit](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/StableHamiltonian/ClosedOrbit/Parity.html#TauCeti.SmoothForm.IsStableHamiltonian.orbitParity_ne_orbitParity_primitive_iff) exactly when the multiplicity is even and the simple orbit has an odd number of eigenvalues in (−1, 0).
- **The cyclic orientation criterion**: a finite cyclic symmetry acts on a determinant line by −1 raised to the difference between the full index and the fixed index, so it [acts trivially exactly when the two agree mod 2](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/Cyclic.html#LinearMap.orientationCharacter_comp_detLineAction_eq_one_iff). This is the linear-algebra form of "the marker action on o_γ is trivial".
- **Derivations are free on generators**: a degree-k assignment V → A(V) [extends uniquely](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Derivation.html#TauCeti.SignedSym.existsUnique_extension) to a Koszul-signed derivation of the orbit algebra. An odd one [squares to zero](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Derivation.html#TauCeti.SignedSym.comp_self_eq_zero_iff) exactly when its square vanishes on generators.
- **The Sym ⊗ Λ decomposition**: when 2 is invertible, the orbit algebra is [canonically Sym(V_even) ⊗ Λ(V_odd)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Parity/Decomposition.html#TauCeti.SignedSym.symTensorExteriorEquiv). Through this comparison, bases of the two parts give a [normal-ordered monomial basis](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Basis.html#TauCeti.SignedSym.monomialBasis) with a signed product rule.

### Notable definitions and infrastructure

- [`SignedSym`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Basic.html#TauCeti.SignedSym) is the orbit algebra A(V). It now carries contractions and [partial derivatives](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SignedSymmetricAlgebra/Contraction.html#TauCeti.SignedSym.pderiv) ∂/∂q_γ, which supercommute. These are the q-side derivations that the Poisson bracket and the left representation p_γ = κ_γℏ ∂/∂q_γ need.
- [`SuperMvPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/Basic.html#TauCeti.SuperMvPowerSeries) is the ring of power series in supercommuting p-variables. It is supercommutative and supports coefficientwise sums and coefficient maps. With orbit-algebra coefficients it is the p-word, q-polynomial carrier of 7.1, still without ℏ.
- [The graded Poisson bracket](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/PoissonBracket/Basic.html#TauCeti.SuperMvPowerSeries.poissonBracket) on that carrier is even, graded antisymmetric and Leibniz in each argument. It satisfies the [canonical relation](https://taucetiproject.org/docs/TauCeti/RingTheory/SuperMvPowerSeries/PoissonBracket/SignedSym.html#TauCeti.SuperMvPowerSeries.poissonBracket_X_C_generator_basis) {p_i, q_j} = δ_ij κ_i.

### Roadmap coverage

- **Layer 0 is partial.** 0.3–0.5 are done, and the monomial basis supplies the finite signed monomial expansions that were the last gap there.
  - 0.1 lacks only genericity. The nondegenerate parameters in a smooth family [form a Gδ set](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/ClosedOrbit/Persistence.html#TauCeti.SmoothForm.isGδ_setOf_forall_isNondegenerateOrbit), but they are not shown to be dense.
  - 0.2 has the parity, the even-cover criterion, the cyclic orientation criterion and the [odd-order triviality](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Orientation/Character.html#MonoidHom.orientationLineCongr_apply_of_odd) of orientation actions. It has no orientation line o_γ of an orbit, no marker action on it, no good/bad definition and no module V.
- **Layer 1 is partial, barely.** The end energy and ω-energy of 1.3 exist, and the [end energy of a trivial cylinder is its action](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/Symplectization/Energy.html#TauCeti.SmoothForm.endEnergy_trivialCylinder). Asymptotic operators of Reeb orbits, punctured maps, the Stokes bound, asymptotic convergence and compactness are absent.
- **Layer 7 is partial.** 7.1 lacks the ℏ-adic extension. 7.2 has the bracket with antisymmetry, Leibniz and the canonical relation, but no Jacobi identity, integer degree, Weyl product or classical limit. 7.3–7.8 are untouched.
- **Layers 2–6, 8 and 9 are untouched.**

## The frontier

- **Good and bad orbits (0.2).** Define o_γ as the determinant line of the asymptotic operator datum, then feed its cyclic marker action into the cyclic orientation criterion. Matching this with the even-cover criterion is the remaining theorem. This needs HeegaardFloer's determinant lines for the operator side.
- **Jacobi identity for the bracket (7.2).** The graded Jacobi identity for the Poisson bracket is not in the tree. The Hamiltonian differential of 7.3 needs it.
- **ℏ and the Weyl product (7.1–7.2).** Adjoin formal ℏ powers to the carrier, then build the associative Weyl product with [p_γ, q_γ] = κ_γℏ, its normal-order basis and its reduction to the bracket modulo ℏ.
- **Generic nondegenerate forms (0.1).** The nondegenerate parameter set is already Gδ. What remains is the perturbation argument showing that it is dense.
- **Asymptotic operators (1.1).** This is the first analytic target of Layer 1. An [asymptotic operator for the Floer equation](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/AsymptoticOperator.html#TauCeti.Floer.asymptoticOperator) along Hamiltonian orbits exists in the tree, but a Reeb-orbit version is not evident.
