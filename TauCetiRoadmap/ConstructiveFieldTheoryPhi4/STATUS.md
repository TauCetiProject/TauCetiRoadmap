<!--tauceti-status:v1 {"roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.3 differentiability in the couplings and 1.4 continuity in the single-site measure","state":"partial"},{"id":"Layer 2","remaining":"product formula for block Laplace transforms (2.1), Griffiths–Simon class and tail control (2.2), φ⁴ measures in the class (2.3)","state":"partial"},{"id":"Layer 3","remaining":"3.2 monotonicity, 3.3 FKG, 3.5 Lebowitz/Gaussian/Simon–Lieb, 3.6 reflection monotonicity, 3.7 uniform moment bounds","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"almost-sure linearity for bilinear covariances and the Gaussian random field (6.3); Wick's law (6.4)","state":"partial"},{"id":"Layer 7","remaining":"monotonicity of the block second moment in R (7.1, needs 3.2); the Gaussian free field as a reachable field (7.4)","state":"partial"}],"readme_sha":"44253bad1fe62d9a11c381cdc5ff1bb0c1c12d2f52c3254ff73a9baf4621a0b7","roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: ConstructiveFieldTheoryPhi4

This file documents the status of the ConstructiveFieldTheoryPhi4 roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete. Layer 7 now has reachable random fields with their existence, uniqueness and symmetry theorems, but the Gaussian free field has not yet been reached. Layers 1, 2, 3 and 6 are partial: the Lee–Yang theorem, Griffiths' inequalities and random currents are in, while the Griffiths–Simon class and the monotonicity and FKG inequalities are not. Layers 4 and 5 have not begun.

### Named results

- **The Lee–Yang theorem**: for a coupling nonnegative between distinct sites and complex fields with positive real part at every site, the Ising partition function does not vanish. Hence Ising-block Laplace transforms have no zeros off the imaginary axis ([`leeYang`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Ising/LeeYang.html#TauCeti.LatticeFieldTheory.leeYang)).
- **Griffiths' first and second inequalities**: for an even admissible single-site measure and a ferromagnetic coupling, ⟨φ_A⟩ ≥ 0 and ⟨φ_A⟩⟨φ_B⟩ ≤ ⟨φ_Aφ_B⟩ ([`integral_prod_pow_gibbsMeasure_nonneg`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Griffiths.html#TauCeti.LatticeFieldTheory.integral_prod_pow_gibbsMeasure_nonneg), [`integral_prod_pow_gibbsMeasure_mul_integral_prod_pow_gibbsMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Griffiths.html#TauCeti.LatticeFieldTheory.integral_prod_pow_gibbsMeasure_mul_integral_prod_pow_gibbsMeasure_le)).
- **The switching lemma**: for a ferromagnetic coupling, ⟨σ_A⟩⟨σ_B⟩ = ⟨σ_{A∆B}⟩ · P[𝓕_B] for pairs of random currents ([`switching_lemma`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Ising/RandomCurrent/Switching.html#TauCeti.LatticeFieldTheory.switching_lemma)).
- **The free lattice field**: with the nearest-neighbour coupling the field is the centred Gaussian with covariance (m − Δ_S)⁻¹. Its two-point function increases with the volume to the lattice Green function, for m > 0 and for m = 0 when d ≥ 3 ([`tendsto_integral_extend_mul_extend_gibbsMeasure_nearestNeighborCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/FreeField.html#TauCeti.LatticeFieldTheory.tendsto_integral_extend_mul_extend_gibbsMeasure_nearestNeighborCoupling)).
- **Existence and uniqueness of reachable fields**: every convergent reachability scheme has a limit field, a linear random field unique in law. It is invariant in law under the signed permutations of ℤ^d, and under negation when the single-site measures are even ([`Converges.exists_hasLimitField`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Reachability/Structure.html#TauCeti.LatticeFieldTheory.ReachabilityScheme.Converges.exists_hasLimitField), [`IsReachableField.identDistrib_comp_linearIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Reachability/Structure.html#TauCeti.LatticeFieldTheory.IsReachableField.identDistrib_comp_linearIsometryEquiv)).

### Notable definitions and infrastructure

- **The finite-volume Gibbs measure**: [`gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/GibbsMeasure.html#TauCeti.LatticeFieldTheory.gibbsMeasure) is the tilt of ρ^{⊗V} by minus the Hamiltonian. It is stable for every coupling when ρ is admissible, and its [extension by zero](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/FiniteVolume.html#TauCeti.LatticeFieldTheory.finiteVolumeGibbs) places it on configurations of ℤ^d.
- **Linear random fields**: [`IsLinearRandomField`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/TestFunction.html#TauCeti.IsLinearRandomField) is a family indexed by test functions that is almost surely linear. It comes with a [realisation theorem](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/TestFunction.html#TauCeti.exists_isLinearRandomField_eval) for projective linear families, which is what the existence of reachable fields uses.
- **Reachability**: [`IsReachableField`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Reachability/Basic.html#TauCeti.LatticeFieldTheory.IsReachableField) says that a field's finite-dimensional laws are double limits, volume first and scale second, of [rescaled lattice fields](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/RescaledField.html#TauCeti.LatticeFieldTheory.rescaledField). Stability is automatic for admissible and for Gaussian single-site measures, so the free field can now be fed into it.

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1**: 1.1, 1.2 and 1.5 are done. 1.3 (differentiability in the couplings) and 1.4 (continuity in ρ) are untouched.
- **Layer 2**: 2.1 is done, including the block-spin representation and the Lee–Yang property, except for the product formula E(h) = Π(1 + h²/a_j²). 2.2 and 2.3 are untouched.
- **Layer 3**: 3.1 and 3.4 are done. 3.2, 3.3, 3.5, 3.6 and 3.7 are untouched.
- **Layer 6**: 6.1 and 6.2 are done. 6.3 is partial. Gaussian field laws with any positive semidefinite kernel exist and are unique ([`exists_isGaussianProcess_coord`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Basic.html#TauCeti.exists_isGaussianProcess_coord)), but almost-sure linearity for a bilinear covariance, and so the Gaussian random field, is missing. 6.4 is untouched.
- **Layer 7**: 7.2 and 7.3 are done. 7.1 is done except for monotonicity of the block second moment in R. 7.4 is untouched.
- **Layers 4 and 5** are untouched.

## The frontier

- **The Gaussian free field as a reachable field (7.4)**: the reachability framework, automatic stability for Gaussian schemes and the free lattice field are all in place. What remains is the continuum covariance C_m, its Green-kernel form, and the convergence of the rescaled covariances. The limit must be a Gaussian random field, so 6.3's almost-sure linearity for bilinear covariances comes first. The kernel facts are assigned to RelativisticQuantumFieldTheory §7.1 and §7.3.
- **The Lebowitz, Gaussian and Simon–Lieb inequalities (3.5)**: their inputs, the switching lemma and Griffiths I, are in place, so the Ising proofs are next. The Griffiths–Simon versions wait on 2.2.
- **Differentiability in the couplings (1.3), then monotonicity (3.2)**: the formula ∂⟨F⟩/∂J_{xy} = ⟨F; φ_xφ_y⟩ gives monotonicity in the couplings and the volume. That closes 7.1 and opens Layer 4.
- **The FKG inequality (3.3)**: FKG on finite distributive lattices is in the tree ([`fkg_of_monotone`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FourFunctions.html#TauCeti.fkg_of_monotone)). What remains is log-supermodularity of e^{−H} and the passage to general admissible ρ.
- **The Griffiths–Simon class (2.2) and continuity in ρ (1.4)**: the class, its tail control and the finite-volume transfer are all missing. Tail control needs the product formula of 2.1, which the README routes through ZerosOfLFunctions §5.5.
