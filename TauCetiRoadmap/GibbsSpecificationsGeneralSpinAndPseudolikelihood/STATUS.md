<!--tauceti-status:v1 {"roadmap":"GibbsSpecificationsGeneralSpinAndPseudolikelihood","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"quasilocal Hamiltonians and quasilocality (1.2); single-site laws and nearest-neighbour locality (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"3a03c75034be19949c6f22186225a975d47dba502bf9b1f0b5269adcba145fd1","roadmap":"GibbsSpecificationsGeneralSpinAndPseudolikelihood","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: GibbsSpecificationsGeneralSpinAndPseudolikelihood

This file documents the status of the GibbsSpecificationsGeneralSpinAndPseudolikelihood roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of Layer 1 is in place: the Gibbsian specification of an admissible potential with a general a priori measure, its DLR characterisation, and agreement with the finite-spin theory. Quasilocality and single-site laws, the rest of Layer 1, are open, and Layers 2–5 have not begun.

### Named results

- **The DLR equations for a general a priori measure** — a measure on the full shift is Gibbs for the specification of an admissible potential exactly when ∫ γ_Λ(A | ω) dμ(ω) = μ(A) for every finite Λ and measurable A ([`isGibbs_gibbsSpecificationWith_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.isGibbs_gibbsSpecificationWith_iff)).
- **Consistency of the Gibbs kernels** — for Λ ⊆ Δ, resampling Λ inside a draw from γ_Δ returns γ_Δ, which is what makes the kernels a specification ([`gibbsKernelWith_comp_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsKernelWith_comp_eq)).
- **Absolutely summable potentials are admissible** — for a finite a priori measure, an absolutely summable potential with bounded measurable energies is admissible (Georgii (2.11)–(2.13)); the companion statement that its Hamiltonians are quasilocal has not landed ([`IsAbsSummable.isAdmissible`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.IsAbsSummable.isAdmissible)).
- **Agreement with finite spins** — for a finite nonempty spin space with counting measure, the Gibbsian specification of an absolutely summable potential is the finite-spin specification of GibbsMeasuresAndTheIsingModel, so that roadmap's theorems apply to it ([`gibbsSpecificationWith_count`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsSpecificationWith_count)).
- **The Gibbs distribution is an exponential tilt** — on countably many sites, γ_Λ(· | ω) is the image of Mathlib's exponential tilt of ρ^Λ by −H_Λ under gluing to the boundary condition ([`gibbsDistributionWith_eq_map_tilted`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsDistributionWith_eq_map_tilted)).

### Notable definitions and infrastructure

- **Admissible potentials** ([`IsAdmissible`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.IsAdmissible)) — measurable energies, convergent Hamiltonians, finite partition functions; this is the hypothesis under which every later layer works, and it already yields measurable Hamiltonians, measurable Boltzmann weights and nonzero partition functions.
- **The Gibbs distribution with an a priori measure** ([`gibbsDistributionWith`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsDistributionWith)), with its partition function in ℝ≥0∞, shown to be a probability measure, measurable in the boundary condition for the exterior σ-algebra, and proper.
- **The Gibbsian specification** ([`gibbsSpecificationWith`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsSpecificationWith)) — constructed directly on the full shift from the Gibbs kernels, the object that the existence, uniqueness and coding layers will all take as input.

### Roadmap coverage

Layer 1 is partial: 1.1 is done except for the quasilocal-Hamiltonian clause of the absolute-summability headline and the prose target that admissibility forces a finite a priori measure; 1.2 (quasilocal functions and uniformly quasilocal specifications) and 1.3 (single-site laws and nearest-neighbour locality) are untouched. Layers 2 (local convergence, existence and compactness), 3 (Dobrushin's theorem for general spins), 4 (one-dimensional Markov specifications) and 5 (coding and pseudolikelihood) are untouched.

## The frontier

- **Quasilocality (1.2)** — quasilocal functions, uniformly quasilocal specifications, their agreement with continuity for finite spins, and the quasilocal-Hamiltonian tail estimate for absolutely summable potentials. This is the prerequisite for both Layer 2's "local limits are Gibbs" and Layer 3's Dobrushin theorem.
- **Single-site laws (1.3)** — the single-site density and law, the marginal of γ_{i}, and the locality of the single-site density for nearest-neighbour potentials. Layer 3's oscillation bound and Layer 5's coding lemma both rest on it.
- **The stationary chain and Markov specifications (Layer 4)** — needs only the finite-spin case, which the agreement theorems now supply, plus the one-dimensional uniqueness theorem of GibbsMeasuresAndTheIsingModel and the two-sided Markov shift of ClassicalErgodicTheory; whether those external pieces are available is not established here.
- **The topology of local convergence (2.1)** — independent of the rest of Layer 1, and could be started now; its agreement with the weak topology for countable discrete spins is the first headline.
- **Dobrushin's theorem for general spins (Layer 3)** — at most one Gibbs measure under Dobrushin's condition, existence on standard Borel spaces, and Georgii's oscillation criterion; waits on 1.2 and 1.3.
