<!--tauceti-status:v1 {"roadmap":"OptimalTransport","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"duality for costs finite almost everywhere (BLS Theorem 1.2(c)) and the Beiglboeck-Schachermayer Borel dual maximizers (2.5)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"rectifiable-null Gangbo-McCann extension (5.8) and Brenier's Sobolev polar factorization for 1 \u003c= p \u003c infinity (5.9)","state":"partial"},{"id":"Layer 6","remaining":"viscosity-to-Aleksandrov, Dirichlet existence, C1,alpha of the Brenier map and W2,1+eps, the W2,p and C2,alpha tiers, boundary, Loeper, FKM and partial regularity","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"Lagrangian-from-Eulerian superposition, CBB(kappa), p = 1 BV theory, W_infinity Orlicz theory, Riemannian Benamou-Brenier","state":"partial"},{"id":"Layer 9","remaining":"agreement of Layer 7's Riemannian map-induced curves with displacement interpolation (9.1)","state":"partial"},{"id":"Layer 10","remaining":"varying-carrier Gamma-convergence with resolvent and flow stability, and product rules for flows (10.6)","state":"partial"},{"id":"Layer 11","remaining":"tangent subdifferential and velocity-EVI equivalence, Fokker-Planck identification of the JKO limit (11.7) and the PDE flows (11.8)","state":"partial"},{"id":"Layer 12","remaining":"precompactness of barycenters for general population laws, measure-theoretic multi-marginal duality, the Agueh-Carlier L-infinity density bound","state":"partial"},{"id":"Layer 13","remaining":"general entropic duality, IPFP coupling convergence on general spaces, Sinkhorn for kernels with zero entries, Brownian Schroedinger bridges, Schilder","state":"partial"},{"id":"Layer 14","remaining":"bridge theorems among the CD conventions, infinitesimal Hilbertianity, RCD and heat flow, smooth Ricci comparison, optimal maps on RCD spaces","state":"partial"},{"id":"Layer 15","remaining":"measured Gromov-Hausdorff convergence and its comparisons with GW_p, and Sturm's space of spaces with its CBB(0) theorem","state":"partial"},{"id":"Layer 16","state":"untouched"}],"readme_sha":"2328f482280b189a1cfbf324dd153bfac7e2c6ec2faaf87f8313bc80fbcd335f","roadmap":"OptimalTransport","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: OptimalTransport

This file documents the status of the OptimalTransport roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1, 3 and 4 are done. Layers 2 and 5 lack one or two items each. Layers 6 and 8–15 are partial. Their main gaps are Dirichlet existence and higher regularity for Monge–Ampère, Fokker–Planck identification of the JKO limit, `RCD` theory and measured Gromov–Hausdorff convergence. Layers 7 and 16 have not begun.

### Named results

- **The sharp Brenier theorem** — a source of finite second moment is regular exactly when every quadratic optimal plan from it is unique and induced by a gradient map (Ambrosio–Gigli, Theorem 1.26; [`TauCeti.isTransportRegular_iff_forall_exists_isOptimalCoupling_iff_eq_graphPlan`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Brenier/Regular.html#TauCeti.isTransportRegular_iff_forall_exists_isOptimalCoupling_iff_eq_graphPlan)).
- **The Schachermayer–Teichmann theorem** — for a finite-valued lower semicontinuous cost on Polish spaces, a coupling of finite cost is optimal exactly when it is concentrated on a measurable `c`-cyclically monotone set ([`TauCeti.IsCoupling.isOptimalCoupling_iff_exists_isCyclicallyMonotone`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Duality/SchachermayerTeichmann.html#TauCeti.IsCoupling.isOptimalCoupling_iff_exists_isCyclicallyMonotone)).
- **Alexandrov's theorem** — a convex function on a finite-dimensional inner product space has a second-order expansion almost everywhere, so the Brenier potential [solves the Monge–Ampère equation almost everywhere](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Brenier.html#TauCeti.exists_isKantorovichOptimalTransportMap_gradient_and_rnDeriv_ae_eq) ([`TauCeti.ae_existsUnique_isPositive_isLittleO`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Alexandrov.html#TauCeti.ae_existsUnique_isPositive_isLittleO)).
- **Caffarelli's strict convexity theorem** — if `λ dx ≤ MA_u ≤ Λ dx` on an open set with `λ > 0`, a supporting affine function that touches `u` on a bounded set touches it at one point. As a result, the [Brenier potential is strictly convex](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Caffarelli.html#TauCeti.exists_ae_eq_gradient_and_subsingleton_of_isKantorovichOptimalTransportMap) for pinched densities and a bounded convex target ([`TauCeti.subsingleton_of_isBounded_of_smul_le_mongeAmpereMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/StrictConvexity.html#TauCeti.subsingleton_of_isBounded_of_smul_le_mongeAmpereMeasure)).
- **The Benamou–Brenier formula** — for `1 ≤ p < ∞` on a finite-dimensional normed space, `W_p^p` is the attained minimum of the action over solutions of the continuity equation joining the two laws ([`TauCeti.isLeast_lintegral_isContinuityEquation`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/BenamouBrenier.html#TauCeti.isLeast_lintegral_isContinuityEquation)).

### Notable definitions and infrastructure

- [Rüschendorf's chain potential](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/CTransform/CyclicalMonotonicity.html#TauCeti.rockafellarPotential) is `c`-concave and has a given `c`-cyclically monotone set in its `c`-superdifferential. For Borel costs it is [universally measurable](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/CTransform/Analytic.html#TauCeti.nullMeasurable_rockafellarPotential), which is the form Layer 2.5's Borel dual maximizers must take.
- The convex-section package supplies the section geometry of Caffarelli's theory: volume bounds, [engulfing](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/Engulfing.html#TauCeti.exists_convexSection_subset_convexSection), a Vitali covering and deep-point estimates. Strict convexity already uses it, and so does the [section-based Hölder gradient estimate](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/GradientHolder.html#MeasureTheory.Measure.exists_differentiableAt_and_holderOnWith_gradient_of_mongeAmpereMeasure_bounds).
- The [Perron subsolution envelope](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/DirichletEnvelope.html#TauCeti.dirichletSubsolutionEnvelope) for the zero-boundary Monge–Ampère Dirichlet problem is convex and continuous inside the domain, and is the candidate for the missing existence theorem.

### Roadmap coverage

- **Layers 0, 1, 3 and 4** are done.
- **Layer 2** has [Beiglböck–Léonard–Schachermayer relaxed duality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Duality/Relaxed.html#TauCeti.isLUB_ofReal_kantorovichDualValue_integrable_relaxedTransportCost) and lacks the almost-everywhere-finite case of 2.5 and Borel dual maximizers.
- **Layer 5** lacks 5.8's rectifiable-null extension and 5.9's Sobolev polar factorization.
- **Layer 6** has the following:
  - the Aleksandrov theory with comparison and maximum principles;
  - the transport-equation tier;
  - Dirichlet uniqueness;
  - the bridges from Aleksandrov and from `C²` solutions to viscosity solutions;
  - Caffarelli strict convexity and Hölder gradients from contained sections;
  - Villani's disconnected-superdifferential obstruction from 6.14.

  It lacks the following:
  - the viscosity-to-Aleksandrov bridge;
  - Dirichlet existence;
  - `C¹,α` of the Brenier map and `W²,1+ε`;
  - the higher and boundary tiers;
  - Loeper's theorem and Figalli–Kim–McCann;
  - partial regularity.
- **Layers 8–11** lack the following:
  - Lagrangian superposition for the continuity equation;
  - `CBB(κ)`;
  - the `p = 1` and `W_∞` endpoints;
  - varying-carrier Γ-theory and product rules for flows;
  - the Fokker–Planck and PDE flows of 11.7–11.8.
- **Layer 12** lacks general precompactness, measure-theoretic multi-marginal duality and the `L∞` density bound.
- **Layers 13–15** lack the following:
  - general entropic duality;
  - Brownian Schrödinger bridges;
  - bridges among the `CD` conventions;
  - `RCD` and heat flow;
  - measured Gromov–Hausdorff convergence;
  - Sturm's `CBB(0)` space.
- **Layers 7 and 16** are untouched.

## The frontier

- **Caffarelli's `C¹,α` estimate for the Brenier map** (Layer 6.8): both ingredients are proved, strict convexity of the potential and Hölder gradients from contained sections. They remain to be combined into Hölder continuity of the optimal map on compact subsets of the source. `W²,1+ε` comes after.
- **The Monge–Ampère Dirichlet problem** (Layer 6.4): uniqueness and the Perron envelope are in place. It remains to show that the envelope attains the boundary data and has the prescribed measure on strictly convex domains.
- **Fokker–Planck identification** (Layer 11.7): show that the JKO limit for `Ent + ∫V` solves `∂ₜρ = Δρ + div(ρ∇V)` in distributions. The discrete Euler–Lagrange equation is in place; the limit `τ → 0` is not.
- **Borel duality for almost-everywhere-finite costs** (Layer 2.5): prove exact relaxation when `c` is finite `μ ⊗ ν`-almost everywhere, and construct Borel dual maximizers.
- **Loeper's theorem** (Layer 6.14): the step from a disconnected `c`-superdifferential to discontinuous optimal maps is proved. Still needed are the equivalence of connectedness with the weak MTW condition and the Figalli–Kim–McCann Hölder theorem.
