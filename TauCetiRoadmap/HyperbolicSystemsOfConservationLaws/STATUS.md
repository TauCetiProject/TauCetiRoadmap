<!--tauceti-status:v1 {"roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Godunov potentials, Mock's converse, Euler entropy, curved shocks, viscosity limits, relative entropy inequality, weak–strong uniqueness","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"§10.2 linear decay, §10.1 entropy symmetrization, §§10.3–10.5 local/global solutions, Matsumura–Nishida, viscous profiles","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"f1facfacecee76a78b06ab5eba9e9169885e06c4a8be507d480f9508976d1861","roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: HyperbolicSystemsOfConservationLaws

This file documents the status of the HyperbolicSystemsOfConservationLaws roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is well under way. Entropy pairs, the compatibility criterion, entropy variables, one-dimensional entropy admissibility and the pointwise relative entropy calculus are proved. Layer 10 now has its spectral core, the Shizuta–Kawashima equivalences. Godunov's potentials, Mock's converse, vanishing viscosity limits and weak–strong uniqueness are still missing, and Layers 2–9 and 11 have not begun.

### Named results

- **The Shizuta–Kawashima theorem**: for a constant-coefficient symmetric hyperbolic–parabolic system, three conditions are equivalent. No eigenvector of `A₀⁻¹A(σ)` lies in the kernel of `B(σ)`; a smooth odd compensating symbol `K` exists; every eigenvalue of the Fourier symbol satisfies `Re ν ≤ −c|ξ|²/(1 + |ξ|²)` ([`shizutaKawashimaCondition_tfae`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HyperbolicParabolic/ShizutaKawashima.html#TauCeti.shizutaKawashimaCondition_tfae)).
- **The compatibility criterion**: on a simply connected open set of states, with `η` and the fluxes `C²`, `η` is an entropy exactly when every `D²η Dfⱼ` is symmetric, and the fluxes are then unique up to constants. This is more general than the README's star-shaped statement ([`exists_isEntropyPair_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/Compatibility.html#TauCeti.exists_isEntropyPair_iff)).
- **The Friedrichs–Lax symmetry**: for an entropy pair, `D²η(u)Dfⱼ(u)` is symmetric, with no convexity assumed ([`IsEntropyPair.isSymm_hessian_comp_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair.isSymm_hessian_comp_fderiv)).
- **Entropy variables**: on a convex open set where `D²η` is positive definite, `Dη` is an open partial homeomorphism onto `Dη(U)` with `Cⁿ` inverse ([`exists_openPartialHomeomorph_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Smooth.html#TauCeti.exists_openPartialHomeomorph_fderiv)).
- **The relative entropy controls the relative entropy flux**: on a compact convex set where `η` is strongly convex, `|qⱼ(a | b)|` is at most a constant times `η(a | b)`. This is the estimate behind stability on cones ([`IsEntropyPair.exists_abs_relativeEntropyFlux_le_mul_bregmanDiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/RelativeEntropy.html#TauCeti.IsEntropyPair.exists_abs_relativeEntropyFlux_le_mul_bregmanDiv)).

### Notable definitions and infrastructure

- **Entropy pairs** ([`IsEntropyPair`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair)) are the common starting point of every entropy argument in the roadmap. They come with the linear, quadratic, p-system and shallow-water examples and with conservation along classical solutions.
- **Entropy admissibility** ([`IsEntropyAdmissible`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyAdmissible.html#TauCeti.IsEntropyAdmissible)) is the distributional entropy inequality with its initial term, in one space dimension. A jump along a straight line is admissible [exactly when](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyAdmissible.html#TauCeti.isEntropyAdmissible_singleJump_iff) `q(b) − q(a) ≤ s(η(b) − η(a))`. Weak–strong uniqueness is to be stated with it.
- **Compensating symbols** ([`IsCompensatingSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HyperbolicParabolic/ShizutaKawashima.html#TauCeti.IsCompensatingSymbol)) are the Kawashima matrices `K(σ)` whose skew correction supplies dissipation in the kernel of `B`. They are the tool §10.3's energy estimates need for the dissipation of `∂ₓw₁`.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except the barotropic Euler example. §1.2 has the Friedrichs–Lax symmetry, the entropy variables and the `η*` half of Godunov's form. It lacks the symmetric hyperbolic reading, the potentials `ψⱼ` and Mock's converse. §1.3 has one-dimensional admissibility and the straight-line jump criterion. It lacks the several-dimensional definition, curved shocks and vanishing viscosity limits. §1.4 has the pointwise relative entropy identity and the quadratic bounds. It lacks the distributional inequality, stability on cones and weak–strong uniqueness. Layer 10 is partial: the §10.2 equivalences are proved, while §10.2's linear decay estimate, the entropy symmetrization of §10.1, and §§10.3–10.5 (local and global solutions, Matsumura–Nishida, viscous profiles) are not. Layers 2–9 and 11 are untouched. Searching the tree index turns up nothing in this roadmap's sense for Riemann invariants, invariant regions, generalized characteristics, the Glimm scheme, Liu's entropy condition, vanishing viscosity or relaxation.

## The frontier

- **Linear decay under (SK) (§10.2)**: `‖∂ˣᵏw(t)‖_{L²} ≤ C(1 + t)^{−n/4 − k/2}‖w₀‖_{L¹} + Ce^{−ct}‖∂ˣᵏw₀‖_{L²}`. The compensating symbol and the uniform spectral bound are in place. What remains is the Fourier-side energy argument and the low/high frequency splitting.
- **Weak–strong uniqueness (§1.4)**: the relative entropy inequality in the sense of distributions, then stability on cones by Grönwall's inequality and `ae_eq_of_isEntropyAdmissible`. The pointwise identity, the quadratic bounds and one-dimensional admissibility are proved.
- **Godunov's form and Mock's converse (§1.2)**: the potentials `ψⱼ(w) = w · fⱼ(u(w)) − qⱼ(u(w))` with `∇ψⱼ = fⱼ ∘ u`, and the converse construction of a strictly convex entropy. The Legendre transform and Tau Ceti's [`entropyFluxPotential`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyFluxPotential) supply the ingredients.
- **Symmetrization by an entropy (§10.1)**: rewriting a viscous system in entropy variables as symmetric hyperbolic–parabolic, with the entropy dissipation identity. It needs only §§1.1–1.2, which are largely in place, and it is the entry point to §10.3.
- **Riemann invariants (§2.1)**: local existence through the flow box of `r_k`, and the diagonal form for two equations. This opens Layers 2 and 3.
