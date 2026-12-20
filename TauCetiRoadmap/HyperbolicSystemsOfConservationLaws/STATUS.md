<!--tauceti-status:v1 {"roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"compatibility criterion, entropy variables and Godunov–Mock, entropy solutions (§1.3), relative entropy and weak–strong uniqueness (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"245decb14b484158c0be78d00d9d4c3dd22ae73953562d394cac384f1788c7bb","roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: HyperbolicSystemsOfConservationLaws

This file documents the status of the HyperbolicSystemsOfConservationLaws roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. Layer 1 has its basic definition, entropy pairs, and its first theorem, the Friedrichs–Lax symmetry. Everything else in Layer 1 is still open. Nothing has landed for Layers 2–11: Riemann invariants, blow-up, generalized characteristics, Glimm's scheme, nonconvex fields, vanishing viscosity, hyperbolic–parabolic systems and relaxation.

### Named results

- **The Friedrichs–Lax symmetry** — for an entropy pair on a neighbourhood of a state `u`, with each flux Jacobian `Df_j` continuous at `u`, the matrix `D²η(u)Df_j(u)` is symmetric. Convexity is not assumed; it is needed only to read the system as symmetric hyperbolic ([`IsEntropyPair.isSymm_hessian_comp_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair.isSymm_hessian_comp_fderiv)).

### Notable definitions and infrastructure

- **Entropy pairs** — `(η, q)` such that `η` and the fluxes are differentiable on `U` and each entropy flux has derivative `Dη ∘ Df_j` ([`IsEntropyPair`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair)). Every later entropy argument in the roadmap starts from this definition: compatibility, entropy variables, admissibility and relative entropy.
- **Supplier definitions now in the tree** — the weak solution [`IsWeakConservationLaw`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.IsWeakConservationLaw) and the [`riemannData`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.riemannData) are realised in Tau Ceti, with the Rankine–Hugoniot condition for a single jump. The README describes these as not yet at its pinned revision. The entropy flux potential [`entropyFluxPotential`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyFluxPotential), which Godunov's form in §1.2 needs, also exists.

### Roadmap coverage

Layer 1 is partial. It has entropy pairs (§1.1) and the Friedrichs–Lax symmetry (§1.2). Still missing from §1.1 are conservation along classical solutions, the compatibility criterion, the linear-system and p-system/shallow-water/Euler examples. Still missing from §1.2 are the symmetric hyperbolic form, entropy variables, Godunov's form and Mock's converse. All of §1.3 (entropy solutions) and §1.4 (relative entropy, weak–strong uniqueness) is missing. Layers 2–11 are untouched. The tree index has no declarations for:

- Riemann invariants or invariant regions;
- lifespan bounds;
- Filippov solutions;
- wave strengths, the Glimm scheme or equidistributed sampling;
- Liu's entropy condition;
- the Bianchini–Bressan estimates;
- the Shizuta–Kawashima condition or Kawashima's theorem;
- the compressible Navier–Stokes–Fourier system;
- relaxation systems.

## The frontier

- **Compatibility and conservation along classical solutions (§1.1)** — the chain-rule identity `∂ₜη(u) + Σⱼ ∂ⱼqⱼ(u) = 0`, and the criterion on star-shaped sets: `η` is an entropy exactly when every `D²η Df_j` is symmetric. Only the forward direction exists, as the Friedrichs–Lax symmetry; the converse construction of the fluxes is missing.
- **Entropy variables and Godunov–Mock (§1.2)** — `∇η` as a diffeomorphism onto its image for strictly convex `η`, Godunov's symmetric conservation form, and Mock's converse. The entropy flux potential and Mathlib's inverse function theorem are the named ingredients.
- **Entropy admissibility (§1.3)** — the definition `IsEntropyAdmissible`, the jump criterion and the statement that vanishing-viscosity limits are entropy solutions. The weak-solution definition this needs now exists in Tau Ceti.
- **Weak–strong uniqueness (§1.4)** — the relative entropy inequality, stability on cones and `ae_eq_of_isEntropyAdmissible`. These depend on §1.3.
- **Riemann invariants (§2.1)** — local existence through the flow box of `r_k`, and the diagonal form for two equations. This opens Layers 2 and 3.
