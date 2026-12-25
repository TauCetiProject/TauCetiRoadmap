<!--tauceti-status:v1 {"roadmap":"OptimalTransport","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"duality for costs finite almost everywhere (BLS Theorem 1.2(c)) and the Beiglboeck-Schachermayer Borel dual maximizers (2.5)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"rectifiable-null Gangbo-McCann extension (5.8) and Brenier's Sobolev polar factorization for 1 \u003c= p \u003c infinity (5.9)","state":"partial"},{"id":"Layer 6","remaining":"viscosity-to-Aleksandrov, Dirichlet existence, W2,1+eps, the higher and boundary tiers, the generated Jacobian equation, Figalli-Kim-McCann, partial regularity","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"Lagrangian-from-Eulerian superposition, CBB(kappa), p = 1 BV theory, W_infinity Orlicz theory, Riemannian Benamou-Brenier","state":"partial"},{"id":"Layer 9","remaining":"agreement of Layer 7's Riemannian map-induced curves with displacement interpolation (9.1)","state":"partial"},{"id":"Layer 10","remaining":"varying-carrier Gamma-convergence with resolvent and flow stability, and product rules for flows (10.6)","state":"partial"},{"id":"Layer 11","remaining":"tangent subdifferential and velocity-EVI equivalence, Fokker-Planck identification of the JKO limit (11.7) and the PDE flows (11.8)","state":"partial"},{"id":"Layer 12","remaining":"precompactness of barycenters for general population laws, measure-theoretic multi-marginal duality, the Agueh-Carlier L-infinity density bound","state":"partial"},{"id":"Layer 13","remaining":"general entropic duality, IPFP coupling convergence on general spaces, Sinkhorn for kernels with zero entries, Brownian Schroedinger bridges, Schilder","state":"partial"},{"id":"Layer 14","remaining":"bridge theorems among the CD conventions, infinitesimal Hilbertianity, RCD and heat flow, smooth Ricci comparison, optimal maps on RCD spaces","state":"partial"},{"id":"Layer 15","remaining":"comparisons of measured Gromov-Hausdorff convergence with GW_p, and Sturm's space of spaces with its CBB(0) theorem","state":"partial"},{"id":"Layer 16","state":"untouched"}],"readme_sha":"2328f482280b189a1cfbf324dd153bfac7e2c6ec2faaf87f8313bc80fbcd335f","roadmap":"OptimalTransport","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: OptimalTransport

This file documents the status of the OptimalTransport roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1, 3 and 4 are done, and Layers 2 and 5 each lack one or two items. Layers 6 and 8–15 are partial. Their main gaps are Dirichlet existence and higher regularity for Monge–Ampère, the Figalli–Kim–McCann theorem, Fokker–Planck identification of the JKO limit, and `RCD` theory. Layers 7 and 16 have not begun.

### Named results

- **The sharp Brenier theorem** — a source of finite second moment is regular exactly when every quadratic optimal plan from it is unique and induced by a gradient map (Ambrosio–Gigli, Theorem 1.26; [`TauCeti.isTransportRegular_iff_forall_exists_isOptimalCoupling_iff_eq_graphPlan`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Brenier/Regular.html#TauCeti.isTransportRegular_iff_forall_exists_isOptimalCoupling_iff_eq_graphPlan)).
- **The Schachermayer–Teichmann theorem** — for a finite-valued lower semicontinuous cost on Polish spaces, a coupling of finite cost is optimal exactly when it is concentrated on a measurable `c`-cyclically monotone set ([`TauCeti.IsCoupling.isOptimalCoupling_iff_exists_isCyclicallyMonotone`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Duality/SchachermayerTeichmann.html#TauCeti.IsCoupling.isOptimalCoupling_iff_exists_isCyclicallyMonotone)).
- **Caffarelli's regularity of the Brenier map** — for a bounded open source, a bounded open convex target and densities between `λ` and `λ⁻¹`, the optimal map is Hölder continuous on compact subsets of the source (De Philippis–Figalli, Theorem 3.3; [`TauCeti.exists_holderOnWith_of_isKantorovichOptimalTransportMap_of_convex`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Caffarelli.html#TauCeti.exists_holderOnWith_of_isKantorovichOptimalTransportMap_of_convex)).
- **Loeper's theorem** — for a smooth twisted, nondegenerate cost, the weak Ma–Trudinger–Wang condition, Loeper's maximum principle, preconnectedness of `c`-subdifferentials and their convexity in momentum coordinates are equivalent (De Philippis–Figalli survey, Theorem 4.6; [`TauCeti.satisfiesLoeperMaximumPrinciple_tfae`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Twist/Loeper/Subdifferential.html#TauCeti.satisfiesLoeperMaximumPrinciple_tfae)).
- **The Benamou–Brenier formula** — for `1 ≤ p < ∞` on a finite-dimensional normed space, `W_p^p` is the attained minimum of the action over solutions of the continuity equation joining the two laws ([`TauCeti.isLeast_lintegral_isContinuityEquation`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/BenamouBrenier.html#TauCeti.isLeast_lintegral_isContinuityEquation)).

### Notable definitions and infrastructure

- The `c`-exponential has a working calculus: [joint smoothness](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Twist/CExponential.html#TauCeti.contDiffAt_cExp), its derivative under nondegeneracy, and the [Ma–Trudinger–Wang tensor as a fourth directional derivative](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Twist/MaTrudingerWang.html#ContDiffAt.mtwTensor_eq_iteratedFDerivAlong). Figalli–Kim–McCann will be stated in this language.
- The convex-section package supplies the section geometry of Caffarelli's theory: volume bounds, [engulfing](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/Engulfing.html#TauCeti.exists_convexSection_subset_convexSection), a Vitali covering and deep-point estimates. Strict convexity and the `C¹,α` estimates already use it, and `W²,1+ε` will need it.
- The [Perron subsolution envelope](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/DirichletEnvelope.html#TauCeti.dirichletSubsolutionEnvelope) for the zero-boundary Monge–Ampère Dirichlet problem is convex and continuous inside the domain. It is the candidate for the missing existence theorem.

### Roadmap coverage

- **Layers 0, 1, 3 and 4** are done.
- **Layer 2** has Beiglböck–Léonard–Schachermayer relaxed duality, and non-integrable contact potentials now [certify optimality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Duality/Certificate.html#TauCeti.IsCoupling.isOptimalCoupling_of_ae_mem_dualContactSet). It lacks two items of 2.5: duality for costs finite almost everywhere, and the construction of Borel dual maximizers.
- **Layer 5** lacks 5.8's rectifiable-null extension and 5.9's Sobolev polar factorization.
- **Layer 6** has the following:
  - the Aleksandrov theory with comparison principles and Dirichlet uniqueness;
  - the transport-equation tier;
  - bridges from Aleksandrov and `C²` solutions to viscosity solutions;
  - Caffarelli's strict convexity and `C¹,α`, including Hölder continuity of the Brenier map;
  - Villani's obstruction and Loeper's theorem.

  It lacks the viscosity-to-Aleksandrov bridge, Dirichlet existence, `W²,1+ε`, the higher and boundary tiers, the generated Jacobian equation, Figalli–Kim–McCann and partial regularity.
- **Layers 8–11** lack the following:
  - Lagrangian superposition for the continuity equation;
  - `CBB(κ)`;
  - the `p = 1` and `W_∞` endpoints;
  - varying-carrier Γ-theory and product rules for flows;
  - the Fokker–Planck and PDE flows of 11.7–11.8.
- **Layer 12** lacks general precompactness, measure-theoretic multi-marginal duality and the `L∞` density bound.
- **Layers 13–15** lack the following:
  - general entropic duality and Brownian Schrödinger bridges;
  - bridges among the `CD` conventions, and `RCD` with its heat flow;
  - comparisons between [measured Gromov–Hausdorff convergence](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/SupportConvergence.html#TauCeti.TendstoMeasuredGHOnSupports) and `GW_p`. That convergence is now defined.
  - Sturm's `CBB(0)` space of spaces.
- **Layers 7 and 16** are untouched.

## The frontier

- **Caffarelli's `W²,1+ε` estimate** (Layer 6.8): strict convexity, `C¹,α` and the section covering lemma are in place; `W²,1+ε` for the Brenier potential is the last item of 6.8.
- **The Monge–Ampère Dirichlet problem** (Layer 6.4): uniqueness and the Perron envelope are in place. It remains to show that the envelope attains the boundary data and has the prescribed measure.
- **Figalli–Kim–McCann** (Layer 6.14): Loeper's theorem and the MTW calculus are done. Still needed are strong `c`-convexity of sets and the theorem that the optimal map is locally Hölder and injective under A3w. The generated Jacobian equation of 6.13 comes first.
- **Fokker–Planck identification** (Layer 11.7): show that the JKO limit for `Ent + ∫V` solves `∂ₜρ = Δρ + div(ρ∇V)` in distributions. The discrete Euler–Lagrange equation is in place; the limit `τ → 0` is not.
- **Borel duality for almost-everywhere-finite costs** (Layer 2.5): prove exact relaxation when `c` is finite `μ ⊗ ν`-almost everywhere, and construct the Borel dual maximizers. The certificate they must feed into is now proved.
