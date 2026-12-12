<!--tauceti-status:v1 {"roadmap":"CompressibleEulerEquations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"barotropic system (§1.2), Galilean invariance, constant-entropy reduction and entropy propagation","state":"partial"},{"id":"Layer 2","remaining":"Euler symmetrisers (§2.2); symmetrisation criterion and difference bound in §2.1","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"H^k_Λ as a Hilbert space, Λ = 0 comparison, localisation; embeddings, Moser estimates and mollifiers (§§4.2–4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"5a23eb5ac9b4abf6bf8b07888b8f7e1085648b69dede335713b2247cad30a586","roadmap":"CompressibleEulerEquations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: CompressibleEulerEquations

This file documents the status of the CompressibleEulerEquations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definitions that start the roadmap are in place: the full compressible Euler system with its conservative form, quasilinear symmetric hyperbolic systems with their dominating cones, and the squared norm of the periodic Sobolev space H^k_Λ. Layers 1, 2 and 4 are partial. Layers 3 and 5 to 8 have not begun, so none of the headline theorems (uniqueness, local well-posedness, developments) is in reach yet.

### Named results

- **The conservative form of compressible Euler**: a C¹ fluid field with admissible density and entropy solves the material-derivative system exactly when it conserves mass, momentum and entropy ([`EquationOfState.isSolution_iff_conservative`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Solution.html#TauCeti.CompressibleEuler.EquationOfState.isSolution_iff_conservative)).
- **The expanding flow**: for every equation of state, ρ = ρ₀(1 + t)⁻ⁿ, v = x/(1 + t) with constant entropy is an exact classical solution ([`EquationOfState.isSolution_expandingFlow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Solution.html#TauCeti.CompressibleEuler.EquationOfState.isSolution_expandingFlow)).
- **The continuous dominating cone map**: every quasilinear symmetric hyperbolic system has a round cone at each state, varying continuously, that bounds its characteristic speeds. The cone is centred at zero with speed 1 + tr(A⁰⁻¹)·Σ‖Aⁱ‖, not the largest-root speed the roadmap sketches ([`QuasilinearSystem.exists_continuousOn_dominates`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/DominatingCone.html#TauCeti.QuasilinearSystem.exists_continuousOn_dominates)).
- **Maximal speed on compact sets**: on a compact set of states, one round cone with any prescribed centre dominates the system everywhere ([`QuasilinearSystem.exists_forall_dominates_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/DominatingCone.html#TauCeti.QuasilinearSystem.exists_forall_dominates_of_isCompact)).
- **Material curves on a bounded slab**: a bounded field on a closed time slab, Lipschitz in space, has a material curve across the whole slab through any point. This is the ODE input entropy propagation needs ([`ODE.exists_eq_forall_mem_Icc_hasDerivWithinAt_of_bounded`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/BoundedSlab.html#ODE.exists_eq_forall_mem_Icc_hasDerivWithinAt_of_bounded)).

### Notable definitions and infrastructure

- **Equations of state** ([`EquationOfState`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/EquationOfState.html#TauCeti.CompressibleEuler.EquationOfState), with a barotropic version). They come with sound speed, the polytropic and ideal-gas laws, and entropy slices that recover a barotropic law at fixed entropy. Every Euler statement downstream depends on these.
- **Quasilinear symmetric hyperbolic systems** ([`QuasilinearSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Quasilinear.html#TauCeti.QuasilinearSystem)) have a principal symbol, classical solutions and [dominating cones](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Quasilinear.html#TauCeti.QuasilinearSystem.Dominates), checked against scalar transport. This is the setting where Kato's theorem and the uniqueness theorems will be stated.
- **The squared H^k_Λ norm** ([`PartiallyPeriodicSobolev.sobolevNormSq`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/PartiallyPeriodic/Basic.html#TauCeti.PartiallyPeriodicSobolev.sobolevNormSq)) is taken over a fundamental domain through multi-index weak-derivative families, and it does not depend on the family chosen. Membership in the space and continuity in time are defined on top of it, which is the language the well-posedness statements use.

### Roadmap coverage

Layer 1 is partial. Equations of state (§1.1) are done. For the full system (§1.3) there are the solution notion, the conservative form, constant states, translates, restrictions and the expanding flow. Still to come: a barotropic solution notion and its conservative form (§1.2), Galilean invariance, the constant-entropy reduction and entropy propagation. Layer 2 is partial. §2.1 has the carrier, symbol, cone monotonicity, closedness, maximal speed and a continuous cone map, but not the symmetrisation lemma or the difference bound; the Euler symmetrisers (§2.2) are untouched. Layer 4 is partial: it has only the definitions of §4.1 and independence of the derivative family. Layers 3, 5, 6, 7 and 8 are untouched.

## The frontier

- **Finishing Layer 1**: Galilean invariance, the constant-entropy reduction and entropy propagation on slabs. The bounded-slab material-curve theorem is now available for the last of these, which also needs ODE uniqueness. The barotropic system of §1.2 also needs its own solution notion.
- **The Euler symmetrisers (§2.2)**: build the barotropic and full systems as quasilinear symmetric hyperbolic systems, and show that the sound cone is the least dominating cone. Layer 3's acoustical cone map depends on this.
- **The rest of §2.1**: the symmetrisation criterion and the difference bound for two classical solutions, which Layer 6's uniqueness argument uses.
- **H^k_Λ as a space (§4.1)**: independence of the fundamental domain, the Hilbert structure, the comparison with Tau Ceti's whole-space `Wkp` when Λ = 0, and localisation. All of §§4.2–4.4 build on these.
- **Layer 3 causal geometry**: causal curves of sound-cone fields, limit curves and domains of dependence. It can proceed in parallel, but it needs LorentzianGeometry's acoustical form and §7.6 notions, and nothing of it has started here.
