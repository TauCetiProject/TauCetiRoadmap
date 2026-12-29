<!--tauceti-status:v1 {"roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Godunov potentials, Mock's converse, Euler entropy, curved shocks, viscosity limits, relative entropy inequality, weak–strong uniqueness","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"245decb14b484158c0be78d00d9d4c3dd22ae73953562d394cac384f1788c7bb","roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: HyperbolicSystemsOfConservationLaws

This file documents the status of the HyperbolicSystemsOfConservationLaws roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is well under way: entropy pairs, the compatibility criterion, entropy variables, one-dimensional entropy admissibility and the pointwise relative entropy calculus are proved. Godunov's potentials, Mock's converse, vanishing viscosity limits and weak–strong uniqueness are still missing. Nothing has landed for Layers 2–11.

### Named results

- **The compatibility criterion** — on a simply connected open set of states, with `η` and the fluxes `C²`, `η` is an entropy exactly when every `D²η Dfⱼ` is symmetric. The fluxes are then unique up to constants. This is more general than the README's star-shaped statement ([`exists_isEntropyPair_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/Compatibility.html#TauCeti.exists_isEntropyPair_iff)).
- **The Friedrichs–Lax symmetry** — for an entropy pair, `D²η(u)Dfⱼ(u)` is symmetric, with no convexity assumed ([`IsEntropyPair.isSymm_hessian_comp_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair.isSymm_hessian_comp_fderiv)).
- **Entropy variables** — on a convex open set where `D²η` is positive definite, `Dη` is an open partial homeomorphism onto `Dη(U)` with `Cⁿ` inverse ([`exists_openPartialHomeomorph_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Smooth.html#TauCeti.exists_openPartialHomeomorph_fderiv)).
- **The entropy condition at a jump** — the straight-line jump from `a` to `b` with speed `s` is admissible for `(η, q)` exactly when `q(b) − q(a) ≤ s(η(b) − η(a))` ([`isEntropyAdmissible_singleJump_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyAdmissible.html#TauCeti.isEntropyAdmissible_singleJump_iff)).
- **The relative entropy controls the relative entropy flux** — on a compact convex set where `η` is strongly convex, `|qⱼ(a | b)|` is bounded by a constant times the relative entropy `η(a | b)`. This is the estimate behind stability on cones ([`IsEntropyPair.exists_abs_relativeEntropyFlux_le_mul_bregmanDiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/RelativeEntropy.html#TauCeti.IsEntropyPair.exists_abs_relativeEntropyFlux_le_mul_bregmanDiv)).

### Notable definitions and infrastructure

- **Entropy pairs** ([`IsEntropyPair`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair)) — the common starting point of every entropy argument in the roadmap. They come with the linear, quadratic, p-system and shallow-water examples and with conservation along classical solutions.
- **Entropy admissibility** ([`IsEntropyAdmissible`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyAdmissible.html#TauCeti.IsEntropyAdmissible)) — the distributional entropy inequality with its initial term, in one space dimension. Weak–strong uniqueness, in its one-dimensional Lean form, is to be stated with it.
- **The Legendre transform of an entropy** ([`legendreTransformOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Smooth.html#TauCeti.legendreTransformOn)) — `η*` on the set of slopes, whose derivative inverts `Dη` and whose second derivative is `D²η⁻¹`. This is the half of Godunov's symmetric form that concerns `η`, and the route to Mock's converse.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except the barotropic Euler example. In §1.2 the Friedrichs–Lax symmetry, the entropy variables and the `η*` half of Godunov's form are proved. Still missing there are the reading of the system as quasilinear symmetric hyperbolic in the sense of CompressibleEulerEquations §2.1, the potentials `ψⱼ` with `∇ψⱼ = fⱼ ∘ u`, and Mock's converse. §1.3 has admissibility in one dimension, admissibility of classical solutions and the criterion for straight-line jumps. It lacks the several-dimensional definition, entropy solutions and their scalar comparison, jumps along curved shocks, and vanishing viscosity limits. §1.4 has the relative entropy flux, the pointwise relative entropy identity and the quadratic bounds. It lacks the distributional relative entropy inequality, stability on cones and weak–strong uniqueness. Layers 2–11 are untouched: searching the tree index turns up nothing for Riemann invariants, invariant regions, generalized characteristics, the Glimm scheme, Liu's entropy condition, the Bianchini–Bressan estimates, the Shizuta–Kawashima condition or relaxation.

## The frontier

- **Weak–strong uniqueness (§1.4)** — the relative entropy inequality in the sense of distributions, stability on cones by Grönwall's inequality, and `ae_eq_of_isEntropyAdmissible`. The pointwise identity, the quadratic bounds and admissibility in one dimension are in place.
- **Godunov's form and Mock's converse (§1.2)** — the potentials `ψⱼ(w) = w · fⱼ(u(w)) − qⱼ(u(w))` with `∇ψⱼ = fⱼ ∘ u`, and the converse construction of a strictly convex entropy from a symmetric conservation form. The Legendre transform and Tau Ceti's `entropyFluxPotential` supply the ingredients.
- **Vanishing viscosity limits and curved shocks (§1.3)** — a.e. limits of viscous solutions with values in a compact convex set are admissible for every convex entropy, and the jump criterion along a `C¹` curve instead of a straight line.
- **The remaining §1.1–1.2 pieces** — the barotropic Euler entropy and the symmetric hyperbolic reading via CompressibleEulerEquations §2.1, whose quasilinear system already exists in the tree.
- **Riemann invariants (§2.1)** — local existence through the flow box of `r_k`, and the diagonal form for two equations. This opens Layers 2 and 3.
