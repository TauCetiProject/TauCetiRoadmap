# Roadmap: hyperbolic systems of conservation laws

**Summary.** A system of conservation laws `∂ₜu + Σⱼ ∂ⱼfⱼ(u) = 0` says that the amounts of `m`
conserved quantities change only by their fluxes through the boundary. Smooth solutions break down
in finite time, so the theory lives with weak solutions, and an entropy inequality selects the
physical ones. This roadmap builds the theory of such systems beyond the Riemann problem and the
front-tracking semigroup. A system with a strictly convex entropy is symmetric hyperbolic in the
entropy variables (Friedrichs and Lax; Godunov and Mock), and the relative entropy shows that a
`C¹` solution with bounded gradient is the only entropy solution with its data (DiPerna;
Dafermos). Systems of two
equations have Riemann invariants, which turn them into a pair of transport equations, a strictly
convex entropy near every state, Lax's family of entropies, and invariant regions for their
parabolic regularizations (Chueh, Conley and Smoller). In one space dimension, classical solutions
of genuinely nonlinear systems blow up whenever the data compress somewhere (Lax for two equations;
John and Liu for small data and `m` equations), and generalized characteristics describe the
solutions that follow. Glimm's random choice scheme produces global solutions for data of small
total variation; it converges for every equidistributed sampling sequence (Liu), its limits satisfy
every entropy inequality, and they are the trajectories of the standard Riemann semigroup, so the
scheme converges for every such sequence to one limit. Bianchini and Bressan's theorem gives uniform
bounds on the total variation of viscous approximations and their convergence to the same semigroup.
Fields that are neither genuinely nonlinear nor linearly degenerate need Liu's entropy condition and
composite waves. In several space dimensions the roadmap proves Kawashima's global existence of
small solutions of hyperbolic–parabolic systems under the Shizuta–Kawashima condition, with
Matsumura and Nishida's theorem for the compressible Navier–Stokes equations of a heat-conducting
gas as its main instance, and the analogous theorem for balance laws with relaxation (Hanouzet and
Natalini; Yong), followed by the subcharacteristic condition and the relaxation limit of the Jin–Xin
system.

It builds on
[FiniteVolumeSchemesAndHyperbolicSystems](../FiniteVolumeSchemesAndHyperbolicSystems/README.md),
whose weak solutions, Riemann problem and standard Riemann semigroup (Layers 8 and 9) are the
starting point of Layers 2 and 4–9, and on
[HamiltonJacobiAndConservationLaws](../HamiltonJacobiAndConservationLaws/README.md), whose scalar
theory (Layers 5 and 6) is the case `m = 1` throughout.
[CompressibleEulerEquations](../CompressibleEulerEquations/README.md) supplies the Euler equations,
quasilinear symmetric hyperbolic systems and their local well-posedness in `Hᵏ`, used in Layers 1,
3, 10 and 11, and the [PDE](../PDE/README.md) roadmap the heat semigroup and heat potentials used in
Layers 2 and 9.

Layer 1 treats entropies and symmetrization in any space dimension, with entropy solutions and
weak–strong uniqueness. Layer 2 treats Riemann invariants, systems of two equations and invariant
regions. Layer 3 proves the breakdown of classical solutions, and Layer 4 builds generalized
characteristics. Layers 5–7 are Glimm's scheme: the Riemann solver, the interaction estimates and
the uniform bounds; consistency, almost sure equidistribution and entropy admissibility; and the
identification of Glimm limits with the standard Riemann semigroup, with Riemann data treated by
finite speed of propagation. Layer 8 treats fields that are neither genuinely nonlinear nor linearly
degenerate, Layer 9 the vanishing viscosity limit, Layer 10 hyperbolic–parabolic systems, and Layer
11 balance laws and relaxation.

The main sources are Dafermos (2016), Bressan (2000), Smoller (1994), Serre (1999, 2000), Lax (1957,
1964, 1971), John (1974), Liu (1975, 1976, 1977, 1979), Li, Zhou and Kong (1994), Friedrichs and Lax
(1971), DiPerna (1979), Dafermos (1977, 1979), Chueh, Conley and Smoller (1977), Glimm (1965),
Bianchini and Bressan (2005), Kawashima (1983), Shizuta and Kawashima (1985), Matsumura and Nishida
(1980), Hanouzet and Natalini (2003), Yong (2004), Chen, Levermore and Liu (1994), Jin and Xin
(1995) and Natalini (1996). They are cited by chapter or article.

## Conventions

- **Space and time.** Layers 1, 10 and 11 work in `n ≥ 1` space dimensions, with `x ∈ ℝⁿ`; Layers
  2–9 work in one space dimension, `x ∈ ℝ`. Time comes first: `u : ℝ → ℝⁿ → ℝᵐ`, `u t x`. Solutions
  live on `(0, T) × ℝⁿ` or `(0, ∞) × ℝⁿ`; values at negative times are never used. `∂ⱼ = ∂/∂xⱼ`, and
  in one dimension `u_x = ∂ₓu`, `u_t = ∂ₜu`.
- **States.** States lie in an open set `U ⊆ ℝᵐ`. Prose writes `ℝᵐ` with the Euclidean inner product
  `a · b`; `Suggested.lean` uses a real normed space `E` of states in Layer 1, §2.4 and §6.3,
  `EuclideanSpace ℝ (Fin 2)` in §2.3, the Riemann invariants `w, z : ℝ → ℝ → ℝ` in §§3.1 and 3.3,
  scalar states in `ℝ` in §§4.3, 8.1–8.2, 10.5 and 11.2, `Fin m → ℝ` in §3.2, Layers 5–7 and 9,
  `Fin N → ℝ` with matrices in §10.2, and `EuclideanSpace ℝ (Fin 3)` and `EuclideanSpace ℝ (Fin 1)`
  with the Sobolev norms of CompressibleEulerEquations §4.1 in §§10.4 and 11.4.
  FiniteVolumeSchemesAndHyperbolicSystems works on `Fin m → ℝ` with the sup norm; the two norms are
  equivalent, and every statement cited from it holds in either norm, with constants multiplied by
  at most `√m`.
- **Fluxes.** A flux is a family `f = (f₁, …, fₙ)` of maps `U → ℝᵐ`, smooth (`C^∞`) unless a section
  says otherwise, with Jacobians `Dfⱼ(u)`; for `n = 1` it is one map `f` with Jacobian `Df(u)`. The
  system is `∂ₜu + Σⱼ ∂ⱼfⱼ(u) = 0`. For a direction `ω ∈ ℝⁿ`, `A(u, ω) = Σⱼ ωⱼDfⱼ(u)`.
- **Hyperbolicity and families.** In one dimension the system is *strictly hyperbolic* on `U` in the
  sense of FiniteVolumeSchemesAndHyperbolicSystems §8.2: `Df(u)` has real eigenvalues
  `λ₁(u) < ⋯ < λₘ(u)` with right eigenvectors `r_k(u)`. Prose numbers the families `1, …, m`, as the
  sources do; FiniteVolumeSchemesAndHyperbolicSystems and `Suggested.lean` index them by `Fin m`, so
  family `k` here is `k − 1` there. Left eigenvectors `l_k(u)` are normalized by `l_j · r_k = δ_jk`.
  The field `k` is *genuinely nonlinear* if `∇λ_k · r_k ≠ 0` on `U` (normalized to `> 0` by the
  choice of sign of `r_k`) and *linearly degenerate* if `∇λ_k · r_k = 0` on `U`.
- **Weak solutions.** `IsWeakConservationLaw f u₀ u` is the weak solution of
  FiniteVolumeSchemesAndHyperbolicSystems §8.1: `u` measurable and essentially bounded on
  `(0, ∞) × ℝ`, `u₀` locally integrable, and
  `∫₀^∞ ∫ (∂ₜφ u + ∂ₓφ f(u)) + ∫ φ(0, x) u₀(x) = 0` for every `C¹` test function `φ` of compact
  support; the same identity with `Σⱼ ∂ⱼφ fⱼ(u)` defines weak solutions in several dimensions.
  `riemannData a b` is the datum equal to `a` on `x < 0` and to `b` on `x ≥ 0`. `Suggested.lean`
  restates both definitions verbatim; Tau Ceti realises them in
  `TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.lean`, which is not at the pinned
  revision.
- **Variation.** For `v : ℝ → ℝᵐ`, `TV(v) = eVariationOn v univ` (Mathlib, in `ℝ≥0∞`), the
  pointwise variation; statements about solutions use the right-continuous representative of each
  `u(t)`, which exists when the variation is finite, so `TV(u(t))` is its essential variation
  (FiniteVolumeSchemesAndHyperbolicSystems, Conventions). `‖·‖₁` is the `L¹` norm in `x`.
- **The p-system.** For `p ∈ C^∞((0, ∞))` with `p′ < 0`, the p-system is `v_t − u_x = 0`,
  `u_t + p(v)_x = 0` for `(v, u) ∈ (0, ∞) × ℝ` (the isentropic gas in Lagrangian coordinates, `v`
  the specific volume). Its sound speed is `c(v) = √(−p′(v))`, its eigenvalues are `λ₁ = −c`,
  `λ₂ = c`, and `C(v) = ∫_1^v c(s) ds`. The examples use the `γ`-law `p(v) = κv^{−γ}` with `κ > 0`
  and `γ ≥ 1`, for which `p″ > 0`.
- **Sobolev spaces.** `Hᵏ(ℝⁿ)` for integer `k ≥ 0` is the space `Hᵏ_Λ` of CompressibleEulerEquations
  §4.1 with the period group `Λ = 0`; `Hˢ` at real `s` does not occur.

## Layer 1: entropies and symmetrization

Throughout this layer `n ≥ 1`, the flux `f = (f₁, …, fₙ)` is smooth on the open set `U ⊆ ℝᵐ`, and
gradients are column vectors: `∇η(u) ∈ ℝᵐ`, so that `Dfⱼ(u)ᵀ∇η(u)` is the gradient of
`v ↦ ∇η(u) · fⱼ(v)` at `u`.

### 1.1 Entropy pairs

An *entropy pair* on `U` (`IsEntropyPair`, which asks only differentiability) is a `C¹` function
`η : U → ℝ` with `C¹` functions
`q₁, …, qₙ : U → ℝ`, the *entropy fluxes*, such that `∇qⱼ(u) = Dfⱼ(u)ᵀ∇η(u)` for every `u ∈ U` and
every `j`. The entropy is *convex* (*strictly convex*) when `η ∈ C²(U)` and `D²η(u)` is positive
semidefinite (positive definite) at every `u ∈ U`.

- **Conservation along classical solutions.** If `(η, q)` is an entropy pair and `u` is a `C¹`
  solution of `∂ₜu + Σⱼ ∂ⱼfⱼ(u) = 0` with values in `U` on an open set of `ℝ × ℝⁿ`, then
  `∂ₜη(u) + Σⱼ ∂ⱼqⱼ(u) = 0` there. Route: the chain rule.
- **Compatibility.** Let `U` be star-shaped and `η ∈ C²(U)`. There are fluxes making `η` an entropy
  if and only if `D²η(u)Dfⱼ(u)` is symmetric for every `u ∈ U` and every `j`; the fluxes are then
  unique up to additive constants. Route: the `1`-form `Dfⱼ(u)ᵀ∇η(u) · du` has derivative
  `D²η Dfⱼ + Σᵢ ∂ᵢη D²fⱼ,ᵢ`, whose second term is symmetric, so the form is closed exactly under the
  stated condition; on a star-shaped set a closed `C¹` form is the derivative of its integral along
  segments from the centre.
- **Scalar equations and systems of two equations.** For `m = 1` every `η ∈ C²` is an entropy, with
  `qⱼ′ = η′fⱼ′`. For `m = 2` and `n = 1` the symmetry condition is one linear second-order equation
  for `η`, made explicit in Riemann invariants in §2.3. For `m ≥ 3` it is an overdetermined system.
- **Linear systems.** For `fⱼ(u) = Aⱼu`, the quadratic function `η(u) = ½ u · Su` with `S` symmetric
  is an entropy if and only if every `SAⱼ` is symmetric, and then `qⱼ(u) = ½ u · SAⱼu`. So a
  positive definite quadratic entropy is the same as a symmetrizer.
- **Examples.**
  - The p-system: `η = u²/2 + P(v)` with `P(v) = −∫_1^v p(s) ds`, flux `q = p(v)u`;
    `D²η = diag(−p′(v), 1)` is positive definite.
  - Shallow water, `(h, m)` with `h > 0` and flux `(m, m²/h + gh²/2)`, `g > 0`:
    `η = m²/(2h) + gh²/2`, `q = m³/(2h²) + ghm`, strictly convex on `h > 0`.
  - The barotropic Euler system of CompressibleEulerEquations §1.2 in its conservative form, in the
    variables `(ρ, m = ρv)` with `ρ` in an interval `I` where `p′(ρ) > 0`: `η = |m|²/(2ρ) + ψ(ρ)`
    with `ψ(ρ) = ρ∫_{ρ₀}^{ρ} p(r)/r² dr` for some `ρ₀ ∈ I`, so that `ψ″(ρ) = p′(ρ)/ρ` and
    `ρψ′(ρ) − ψ(ρ) = p(ρ)`, and `qⱼ = (η + p(ρ)) mⱼ/ρ = |m|²mⱼ/(2ρ²) + mⱼψ′(ρ)`; strictly convex.

**Checks.**
- p-system: along a `C¹` solution, `η_t + q_x = u u_t − p(v) v_t + p′(v)v_x u + p(v) u_x`, and with
  `v_t = u_x`, `u_t = −p′(v)v_x` this is `0`.
- Shallow water at `(h, v) = (1, 2)`, `g = 1`: `∇η = (−v²/2 + gh, v) = (−1, 2)`, and
  `Dfᵀ∇η = (v(gh − v²), gh − v²/2 + 2v²) = (−6, 7)`, which is
  `∇q = (−v³ + ghv, 3v²/2 + gh) = (−6, 7)`.
- Negative control (symmetry): `η = (u² + v²)/2` for the p-system with `p(v) = 1/v` gives
  `D²η Df = Df = [[0, −1], [−1/v², 0]]`, which is symmetric only at `v = 1`; it is not an entropy.

*Needs:* CompressibleEulerEquations §1.2; Mathlib `fderiv`, `ContDiffOn`.

### 1.2 Friedrichs–Lax and Godunov–Mock

Let `η` be a strictly convex entropy on `U` with fluxes `q`.

- **Friedrichs–Lax** (`isSymm_hessian_comp_fderiv`, whose Lean form needs no convexity):
  `D²η(u)Dfⱼ(u)` is symmetric for every `u` and every `j`, so, for smooth `η`, the quasilinear form
  `D²η(u)∂ₜu + Σⱼ D²η(u)Dfⱼ(u)∂ⱼu = 0` is a quasilinear symmetric hyperbolic system in the sense of
  CompressibleEulerEquations §2.1 (`A⁰ = D²η`, `Aʲ = D²η Dfⱼ`, `F = 0`), and its `C¹` solutions are
  those of the system (the symmetrisation bullet of §2.1). In particular every `A(u, ω)` has real
  eigenvalues and a basis of eigenvectors. Route: the second derivative of `qⱼ` is symmetric, and it
  equals `D²η(Dfⱼ ·, ·) + Σᵢ ∂ᵢη D²fⱼ,ᵢ`, whose second term is symmetric (Friedrichs and Lax 1971).
- **Entropy variables.** If `U` is convex, `w = ∇η(u)` is a `C¹` diffeomorphism of `U` onto the
  open set `W = ∇η(U)`. Route: `(∇η(a) − ∇η(b)) · (a − b) > 0` for `a ≠ b` by strict convexity along
  the segment, and the inverse function theorem.
- **Godunov's form.** With `u(w)` the inverse map, put `η*(w) = w · u(w) − η(u(w))` and
  `ψⱼ(w) = w · fⱼ(u(w)) − qⱼ(u(w))`. Then `∇η* = u`, `D²η*(w) = D²η(u(w))⁻¹` is positive definite,
  and `∇ψⱼ = fⱼ ∘ u`. So the system is `∂ₜ∇η*(w) + Σⱼ ∂ⱼ∇ψⱼ(w) = 0`, symmetric in conservation form.
  The potential `ψⱼ ∘ ∇η` is FiniteVolumeSchemesAndHyperbolicSystems Layer 7's entropy flux
  potential `entropyFluxPotential (∇η) fⱼ qⱼ`, and in the variable `u` the identity reads
  `D(ψⱼ ∘ ∇η)(u) = fⱼ(u) · D(∇η)(u)`. Route: `∇_w ψⱼ = fⱼ + Du(w)ᵀ(Dfⱼᵀw − ∇qⱼ)` and the last
  bracket vanishes by the definition of an entropy pair (Dafermos, Chapter 3).
- **Mock's converse.** Let `W` be open, `φ ∈ C²(W)` with `D²φ` positive definite, and
  `ψ₁, …, ψₙ ∈ C²(W)`, such that `∇φ` maps `W` diffeomorphically onto `U` and `fⱼ(∇φ(w)) = ∇ψⱼ(w)`.
  With `w(u)` the inverse of `∇φ`, `η(u) = u · w(u) − φ(w(u))` is a strictly convex entropy with
  fluxes `qⱼ(u) = w(u) · fⱼ(u) − ψⱼ(w(u))`. Route: `∇η = w`, `D²η = Dw = D²φ(w)⁻¹`, and
  `∇qⱼ = Dwᵀfⱼ + Dfⱼᵀw − Dwᵀ∇ψⱼ(w) = Dfⱼᵀ∇η`. So on a convex set of states a system has a strictly
  convex entropy if and only if it is symmetric in conservation form in some variables (Dafermos,
  Chapter 3; Serre, volume 1).

**Checks.**
- Burgers' equation with `η = u²/2`: `w = u`, `η* = w²/2`, `ψ(w) = w · w²/2 − w³/3 = w³/6` and
  `ψ′ = w²/2 = f(w)`.
- p-system: `∇η = (−p(v), u)`, so the entropy variables are `(−p(v), u)`; with `p(v) = 1/v` and
  `(v, u) = (2, 3)`, `D²η · Df = diag(1/4, 1) · [[0, −1], [−1/4, 0]] = [[0, −1/4], [−1/4, 0]]`,
  symmetric.
- Negative control (strict convexity): every linear function `η(u) = c · u` is an entropy of every
  system, with `qⱼ = c · fⱼ`, and `∇η` is constant, so it gives no entropy variables.

*Needs:* §1.1; CompressibleEulerEquations §2.1; FiniteVolumeSchemesAndHyperbolicSystems §7.1; Tau
Ceti `TauCeti.entropyFluxPotential`;
Mathlib `HasStrictFDerivAt.to_localInverse`, `ContDiffAt.isSymmSndFDerivAt`.

### 1.3 Entropy solutions

A bounded weak solution `u` of `∂ₜu + Σⱼ ∂ⱼfⱼ(u) = 0` with datum `u₀` (Conventions), with values
almost everywhere in a compact `K ⊆ U`, is *admissible* for an entropy pair `(η, q)` defined near
`K` (`IsEntropyAdmissible` in one space dimension) if

`∫₀^∞ ∫ (η(u) ∂ₜφ + Σⱼ qⱼ(u) ∂ⱼφ) dx dt + ∫ η(u₀) φ(0, x) dx ≥ 0`

for every nonnegative `C¹` test function `φ` of compact support on `ℝ × ℝⁿ`. An *entropy solution*
is admissible for every convex entropy pair defined near `K`.

- **Scalar laws.** For `m = 1` an entropy solution is a Kružkov entropy solution in the sense of
  HamiltonJacobiAndConservationLaws §6.1, by that section's entropy-pair bullet: its convex `C¹`
  entropies `η` are limits of the convex `C²` entropies `η * ρ_δ` (mollified), whose fluxes converge
  locally uniformly, and the entropy inequality passes to the limit.
- **Classical solutions** with values in `U`, `C¹` on `[0, T) × ℝⁿ`, are admissible for every
  entropy pair, with equality.
- **Jumps** (`n = 1`). Let `u` be `C¹` on both sides of a `C¹` curve `x = s(t)` in an open set `W`,
  with limits `u_l`, `u_r` on the two sides. Then `u` is admissible for `(η, q)` in `W` if and only
  if it is a classical solution on each side, `f(u_r) − f(u_l) = ṡ(u_r − u_l)` (Rankine–Hugoniot),
  and `q(u_r) − q(u_l) − ṡ(η(u_r) − η(u_l)) ≤ 0` along the curve. Route: the divergence theorem on
  each side, as in FiniteVolumeSchemesAndHyperbolicSystems §8.1 for single jumps.
- **Vanishing viscosity limits are entropy solutions.** Let `K ⊆ U` be compact and convex. For
  `ε > 0` let `uᵉ` be bounded functions, `C¹` in `t` and `C²` in `x` on `(0, T) × ℝⁿ`, with values
  in `K`, solving `∂ₜuᵉ + Σⱼ ∂ⱼfⱼ(uᵉ) = εΔuᵉ`, with `uᵉ(t) → u₀ᵉ` in `L¹_loc` as `t → 0⁺`. If
  `u₀ᵉ → u₀` in `L¹_loc` and `uᵉ → u` almost everywhere on `(0, T) × ℝⁿ` as `ε → 0`, then `u` is a
  weak solution on `(0, T)` with datum `u₀`, admissible for every convex entropy pair defined near
  `K`. Route: multiply the viscous equation by `∇η(uᵉ)φ`; the viscous term is
  `εΔη(uᵉ) − ε D²η(uᵉ)(∇uᵉ, ∇uᵉ)`, the second part is `≤ 0`, and `ε∫∫ η(uᵉ)Δφ → 0` because `uᵉ` is
  bounded; pass to the limit by dominated convergence.

**Checks.**
- Burgers' equation, `η = u²/2`, `q = u³/3`. The jump from `1` to `0` with speed `1/2` gives
  `q(u_r) − q(u_l) − ṡ(η(u_r) − η(u_l)) = −1/3 + 1/4 = −1/12 ≤ 0`: admissible. The jump from `0` to
  `1` with speed `1/2` gives `1/3 − 1/4 = 1/12 > 0`: not admissible, although it satisfies the
  Rankine–Hugoniot condition.
- The viscous Burgers profile `½(1 − tanh((x − t/2)/(4ε)))` of HamiltonJacobiAndConservationLaws
  §6.3 has values in `[0, 1]` and converges almost everywhere to the admissible jump from `1` to
  `0`.

*Needs:* §1.1; HamiltonJacobiAndConservationLaws §§6.1, 6.3; FiniteVolumeSchemesAndHyperbolicSystems
§8.1; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

### 1.4 Relative entropy and weak–strong uniqueness

Let `K ⊆ U` be compact and convex, `(η, q)` an entropy pair defined near `K` with `D²η ≥ αI` on `K`
for some `α > 0`. The *relative entropy* and the *relative fluxes* are

`η(a | b) = η(a) − η(b) − ∇η(b) · (a − b)`, `qⱼ(a | b) = qⱼ(a) − qⱼ(b) − ∇η(b) · (fⱼ(a) − fⱼ(b))`,

and `fⱼ(a | b) = fⱼ(a) − fⱼ(b) − Dfⱼ(b)(a − b)`. Put
`s = sup {|Σⱼ νⱼ qⱼ(a | b)| / η(a | b) : a ≠ b in K, |ν| = 1}`, which is finite because both
quantities are quadratic in `a − b` near the diagonal and `η(a | b) ≥ α|a − b|²/2`.

- **The relative entropy inequality.** Let `ū` be a `C¹` solution on `[0, T) × ℝⁿ` with values in
  `K` and `|∇ū| ≤ L`, and `u` a weak solution with values almost everywhere in `K`, admissible for
  `(η, q)`, with data `u₀` and `ū₀ = ū(0)`. Then, in the sense of distributions on `[0, T) × ℝⁿ`
  with the initial term `η(u₀ | ū₀)`, `∂ₜη(u | ū) + Σⱼ ∂ⱼqⱼ(u | ū) ≤ −Σⱼ ∂ⱼū · D²η(ū) fⱼ(u | ū)`.
  Route: test the weak formulation of `u` with `∇η(ū)φ` and the equation of `ū` with
  `(u − ū) · D²η(ū)φ`, extending the weak formulation to Lipschitz test functions of compact support
  by mollification, and use `∇qⱼ = Dfⱼᵀ∇η` (Dafermos 1979; DiPerna 1979; Dafermos, Chapter 5).
- **Stability on cones.** There is a constant `C` depending only on `L`, `α`, and bounds for `η`,
  `f` and their first two derivatives on `K`, such that for every `x₀`, `R > 0` and almost every
  `t < min(T, R/s)`, `∫_{|x − x₀| < R − st} η(u | ū)(t) dx ≤ e^{Ct} ∫_{|x − x₀| < R} η(u₀ | ū₀) dx`.
  Route: integrate the inequality against cut-offs of the cone, the flux term through its lateral
  boundary being `≤ 0` by the choice of `s`; the right side is at most `C η(u | ū)` because
  `|fⱼ(u | ū)| ≤ c|u − ū|²` and `η(u | ū) ≥ α|u − ū|²/2`; then Grönwall's inequality.
- **Weak–strong uniqueness** (`ae_eq_of_isEntropyAdmissible`, whose Lean form is the case `n = 1`,
  `T = ∞`). If `u₀ = ū₀` almost everywhere, then `u = ū` almost everywhere on `(0, T) × ℝⁿ`.

**Checks.**
- Burgers' equation, `η = u²/2`, `K = [−M, M]`: `η(a | b) = (a − b)²/2` and
  `q(a | b) = (a − b)²(2a + b)/6`, so `s = sup |2a + b|/3 = M`, the largest speed on `K`.
- Negative control (admissibility): for Burgers' equation with datum `0`, the function equal to `0`
  on `x < −t/2`, `−1` on `−t/2 < x < 0`, `1` on `0 < x < t/2` and `0` on `x > t/2` is a weak
  solution (each jump satisfies the Rankine–Hugoniot condition) different from `ū = 0`; its jump
  from `−1` to `1` gives `q(u_r) − q(u_l) − 0 = 2/3 > 0`, so it is not admissible.

*Needs:* §§1.1, 1.3; Mathlib `StrongConvexOn`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`,
`norm_le_gronwallBound_of_norm_deriv_right_le` (Grönwall's inequality).

### Dependencies

CompressibleEulerEquations §§1.2, 2.1; FiniteVolumeSchemesAndHyperbolicSystems §§7.1, 8.1;
HamiltonJacobiAndConservationLaws §§6.1, 6.3; Tau Ceti's entropy flux potential; Mathlib's calculus,
inverse function theorem, dominated convergence and Grönwall's inequality.

## Layer 2: Riemann invariants, systems of two equations and invariant regions

In §§2.1–2.3 the space dimension is `n = 1` and the system is strictly hyperbolic on `U`.

### 2.1 Riemann invariants

A *`k`-Riemann invariant* on an open set `V ⊆ U` is a `C¹` function `ζ` with `∇ζ · r_k = 0` on `V`.

- **Existence.** For every `k` and `u* ∈ U` there are a neighbourhood `V` of `u*` and `m − 1`
  `k`-Riemann invariants on `V` with linearly independent gradients. Route: the local flow of `r_k`
  (Tau Ceti `ODE.exists_contDiffOn_localFlow`) rectifies `r_k` near `u*` (flow box), and the
  remaining coordinates of the box are the invariants.
- **Coordinates for two equations.** For `m = 2` every `u* ∈ U` has a neighbourhood `V` with smooth
  functions `w, z` on `V` such that `(w, z)` is a diffeomorphism of `V` onto an open set, `w` is a
  `2`-Riemann invariant and `z` a `1`-Riemann invariant. Then `∇w` is parallel to `l₁` and `∇z` to
  `l₂`.
- **Diagonal form.** For `m = 2`, a `C¹` function `u` with values in `V` solves the system if and
  only if `w = w(u)` and `z = z(u)` solve `w_t + λ₁ w_x = 0` and `z_t + λ₂ z_x = 0`, with `λ_k`
  regarded as functions of `(w, z)`. The field `1` is genuinely nonlinear on `V` if and only if
  `∂λ₁/∂w ≠ 0`, and the field `2` if and only if `∂λ₂/∂z ≠ 0`; linearly degenerate if and only if
  these vanish. Route: `∇w · (u_t + Df(u)u_x) = w_t + λ₁w_x` because `∇w` is a left eigenvector for
  `λ₁`, and along `r₁` only `w` varies.
- **Simple waves.** A `C¹` solution whose values lie on a level set of `z` (an integral curve of
  `r₁`) is a *`1`-simple wave*; then `w` solves the scalar equation `w_t + λ₁(w, z̄)w_x = 0`. The
  same holds for `2`-simple waves with the roles of `w` and `z` exchanged.

**Checks.**
- p-system: `l₁ ∥ (c, 1)` and `l₂ ∥ (−c, 1)`, so `w = u + C(v)` and `z = u − C(v)`. Along a `C¹`
  solution `w_t − c w_x = −p′(v)v_x + c u_x − c u_x − c²v_x = 0`, since `c² = −p′`. In these
  coordinates `λ₁ = −c(v)` with `∂λ₁/∂w = −c′(v)/(2c(v)) = p″(v)/(4c(v)²)`, positive for the
  `γ`-law.
- Shallow water with `g = 1` and velocity `v = m/h`: `v − 2√h` is transported with speed `v − √h`
  and `v + 2√h` with speed `v + √h`.
- Linear systems `f(u) = Au`: the Riemann invariants are the linear functions `l_j · u`, and the
  diagonal form is the decoupling into characteristic components.

*Needs:* Tau Ceti `ODE.exists_contDiffOn_localFlow`; Mathlib `HasStrictFDerivAt.to_localInverse`.

### 2.2 Riemann invariants across shocks, and the Riemann problem for the p-system

- **The Hugoniot locus near a state.** There are `δ > 0` and maps `H_k(ε; a)`, `s_k(ε; a)` on
  `(−δ, δ) × B_δ(ū)`, `k = 1, …, m`, smooth jointly in `(ε, a)`, with `H_k(0; a) = a`,
  `∂_εH_k(0; a) = r_k(a)`, `s_k(0; a) = λ_k(a)` and `l_k(a) · (H_k(ε; a) − a) = ε` (with
  `l_k · r_k = 1`), such that for `a, b ∈ B_{δ′}(ū)` with `b ≠ a`, where `δ′ > 0` is so small that
  `2δ′|l_k| < δ` on `B_δ(ū)`, the relation `f(b) − f(a) = s(b − a)` holds exactly when
  `b = H_k(ε; a)` and `s = s_k(ε; a)` for some `k` and some `ε ≠ 0`. In a genuinely nonlinear field
  `H_k(·; a)` is, up to parametrization, the curve of FiniteVolumeSchemesAndHyperbolicSystems §8.3.
  Route: `f(b) − f(a) = A(a, b)(b − a)` with `A(a, b) = ∫₀¹ Df(a + θ(b − a)) dθ`, which is strictly
  hyperbolic near the diagonal with smooth eigenpairs `(λ_k(a, b), r_k(a, b))`; the relation says
  that `b − a` is an eigenvector of `A(a, b)` with eigenvalue `s`, that is
  `b = a + ε r_k(a, b)/(l_k(a) · r_k(a, b))`, which the implicit function theorem solves for `b`
  near `(ε, a) = (0, ū)` (Lax 1957; Smoller, Chapter 17).
- **Weak shocks.** Let the field `k` be genuinely nonlinear, and `H_k` as in the previous bullet.
  For every `k`-Riemann invariant `ζ` and every compact set of base points `a`,
  `ζ(H_k(ε; a)) − ζ(a) = O(|ε|³)` uniformly. Route: the Hugoniot curve and the integral curve of
  `r_k` through `a`, parametrized alike, agree to second order at `ε = 0`; differentiate
  `f(H) − f(a) = s(H − a)` twice at `ε = 0` (Lax 1957; Smoller, Chapter 17).
- **The p-system in the large.** Let `p′ < 0`, `p″ > 0` on `(0, ∞)`, `p(v) → ∞` as `v → 0⁺`, and
  `C(∞) = lim_{v→∞} C(v) ∈ (0, ∞]`. For states `(v_L, u_L)` and `(v_R, u_R)` in `(0, ∞) × ℝ`:
  - if `C(∞) = ∞`, or `u_R − u_L < 2C(∞) − C(v_L) − C(v_R)`, there is exactly one Riemann fan in the
    sense of FiniteVolumeSchemesAndHyperbolicSystems §8.2 from `(v_L, u_L)` to `(v_R, u_R)`: a
    `1`-wave, a constant state `(v_M, u_M)` with `v_M ∈ (0, ∞)` and a `2`-wave, each a Lax shock or
    a rarefaction fan, and `W(x/t)` is a weak solution with the Riemann datum;
  - otherwise there is none: the two rarefactions would need `v_M = ∞` (vacuum).

  Route: the `1`-wave curve through `(v_L, u_L)` is `u = u_L + C(v) − C(v_L)` for `v ≥ v_L`
  (rarefaction, `z` constant) and `u = u_L − ((p(v) − p(v_L))(v_L − v))^{1/2}` for `v < v_L` (Lax
  shock); it is continuous and increasing in `v`, tends to `−∞` as `v → 0⁺` and to
  `u_L + C(∞) − C(v_L)` as `v → ∞`. The backward `2`-wave curve through `(v_R, u_R)` is continuous
  and decreasing, with limits `+∞` and `u_R + C(v_R) − C(∞)`. They meet once exactly under the
  stated condition. The fan is a weak solution by FiniteVolumeSchemesAndHyperbolicSystems §8.2
  (Smoller, Chapter 17).

**Checks.**
- The isothermal gas `p = κ/v`: `C(v) = √κ log v`, `C(∞) = ∞`, and every Riemann problem is
  solvable.
- `γ = 3`, `κ = 1/3`: `c(v) = v^{−2}`, `C(v) = 1 − 1/v`, `C(∞) = 1`, and the condition is
  `u_R − u_L < 1/v_L + 1/v_R`. For `v_L = v_R = 1`, `u_L = −a`, `u_R = a` with `0 < a < 1` the
  solution is two rarefactions with `u_M = 0` and `C(v_M) = a`, so `v_M = 1/(1 − a)`; `a = 1/2`
  gives `v_M = 2`. At `a = 1` there is no fan.
- Weak shocks: for the p-system with `p = 1/v` and `a = (1, 0)`, the `1`-shock states are
  `(v, −(1 − v)/√v)` for `v < 1`, and the `1`-Riemann invariant `z = u − log v` changes across them
  by `−(1 − v)/√v − log v = −σ³/24 + O(σ⁴)` with `σ = 1 − v`, from the series of `σ(1 − σ)^{−1/2}`
  and `−log(1 − σ)`. At `v = 0.9` the change is `−4.87 · 10⁻⁵`, against `−σ³/24 = −4.17 · 10⁻⁵`.

*Needs:* §2.1; FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.3; Mathlib
`HasStrictFDerivAt.implicitFunction`.

### 2.3 Entropies of systems of two equations

Let `m = 2` and `(w, z)` be Riemann coordinates (§2.1) on `V`, mapping it onto an open set
containing the rectangle `R = [w₀, w₁] × [z₀, z₁]`, and let `(w*, z*)` be a point of `R`. Write
`λ₁, λ₂` as functions of `(w, z)`.

- **The entropy equation.** A `C²` function `η` of `(w, z)` is an entropy with flux `q` if and only
  if `q_w = λ₁η_w` and `q_z = λ₂η_z`, and on `R` such a `q` exists if and only if
  `η_wz + a η_w + b η_z = 0` with `a = ∂_zλ₁/(λ₁ − λ₂)` and `b = −∂_wλ₂/(λ₁ − λ₂)`. Route: in
  Riemann coordinates `Dfᵀ∇η = λ₁η_w∇w + λ₂η_z∇z`, and cross-differentiation.
- **The Goursat problem.** For smooth `a, b` on `R` and smooth data `α` on `[w₀, w₁]`, `β` on
  `[z₀, z₁]` with `α(w*) = β(z*)`, there is exactly one `C²` solution on `R` of
  `η_wz + aη_w + bη_z = 0` with `η(w, z*) = α(w)` and `η(w*, z) = β(z)`, and it is smooth. Route:
  the integral equation `η(w, z) = α(w) + β(z) − α(w*) − ∫_{w*}^{w}∫_{z*}^{z} (aη_w + bη_z)`, a
  contraction in `C¹(R)` with the norm weighted by `e^{−Λ(|w − w*| + |z − z*|)}` for large `Λ`.
- **A strictly convex entropy near every state.** Every strictly hyperbolic system of two equations
  (`IsStrictlyHyperbolicTwo`: the Jacobian has two distinct real eigenvalues) has, near every
  `u* ∈ U`, a smooth entropy `η` with `D²η(u*)` positive definite, hence positive definite near `u*`
  (`exists_strictConvex_entropy`). Route: solve the Goursat problem with data `α(w) = (w − w*)²`,
  `β(z) = (z − z*)²`; at `(w*, z*)` the gradient of `η` vanishes, `η_ww = η_zz = 2`, and `η_wz = 0`
  by the equation, so `D²_uη(u*) = 2(∇w∇wᵀ + ∇z∇zᵀ)` is positive definite (Lax 1971).
- **Lax's entropies.** Put `a₀(w, z) = exp(−∫_{z*}^{z} a(w, ζ) dζ)`. For `k ≥ 1` let `η_k` be the
  solution of the Goursat problem with data `η_k(w, z*) = e^{kw}` and
  `η_k(w*, z) = e^{kw*}a₀(w*, z)`, and `q_k` its flux with `q_k(w*, z*) = λ₁(w*, z*)e^{kw*}`. On
  `R₊ = R ∩ {w ≥ w*}`, uniformly as `k → ∞`: `e^{−kw}η_k = a₀ + O(1/k)`,
  `e^{−kw}∂_wη_k = k(a₀ + O(1/k))`, `e^{−kw}∂_zη_k = ∂_za₀ + O(1/k)` and
  `e^{−kw}q_k = λ₁a₀ + O(1/k)`. The same holds as `k → −∞` on `R ∩ {w ≤ w*}`, and with `w` and `z`
  exchanged. Route: with `η_k = e^{kw}φ`, the function `ψ = ∂_zφ + aφ` solves
  `∂_wψ + kψ = (∂_wa)φ − b∂_zφ` with `ψ = 0` on `w = w*`, because `a₀` solves `∂_za₀ + aa₀ = 0`. So
  on `w ≥ w*`, where the kernel `e^{−k(w − s)}` of this equation integrates to at most `1/k`, `ψ` is
  `O(1/k)` times a bound for `φ` and `∂_zφ`; then `φ − a₀` solves `∂_z(φ − a₀) + a(φ − a₀) = ψ` with
  zero data on `z = z*`, and the bounds close for large `k`; one more `w`-derivative is estimated
  the same way (Lax 1971; Dafermos, Chapter 12).

**Checks.**
- p-system with `γ = 3`, `κ = 1/3`: `C(v) = (w − z)/2` gives `1/v = θ` with `θ = 1 − (w − z)/2`, and
  `λ₂ = −λ₁ = θ²`. So `a = ∂_zλ₁/(λ₁ − λ₂) = (−θ)/(−2θ²) = 1/(2θ)` and `b = −1/(2θ)`. The mechanical
  energy is `η = (w + z)²/8 + (θ² − 1)/6`, with `η_w = (w + z)/4 − θ/6`, `η_z = (w + z)/4 + θ/6` and
  `η_wz = 1/4 − 1/12 = 1/6`, while `aη_w + bη_z = (η_w − η_z)/(2θ) = −1/6`: the entropy equation
  holds.
- Constant coefficients `a = 1`, `b = 0`, `w* = z* = 0`: `a₀ = e^{−z}`, and `η_k = e^{kw − z}`
  solves the Goursat problem of Lax's entropies exactly, so the corrections vanish.
- Negative control (the side `w ≥ w*`): the model equation `∂_wψ + kψ = 1` with `ψ(w*) = 0` has
  `ψ = (1 − e^{−k(w − w*)})/k`, at most `1/k` for `w ≥ w*`, but `(1 − e^{k})/k` at `w = w* − 1`,
  which grows exponentially in `k`.
- Negative control (data): the Goursat data `α(w) = (w − w*)²`, `β(z) = −(z − z*)²` give
  `D²_uη(u*) = 2(∇w∇wᵀ − ∇z∇zᵀ)`, which is indefinite.

*Needs:* §§1.1, 2.1; Mathlib `ContractingWith.fixedPoint`,
`intervalIntegral.integral_hasDerivAt_right`.

### 2.4 Invariant regions

This section is in `n ≥ 1` space dimensions, on `Ω = ℝⁿ` or on the torus `𝕋ⁿ = ℝⁿ/ℤⁿ`. Consider

`∂ₜv = DΔv + Σⱼ Mⱼ(v, t, x) ∂ⱼv + F(v, t, x)` on `(0, T) × Ω`,

with `D` a constant real `m × m` matrix and `Mⱼ`, `F` continuous. A *classical solution* is bounded,
continuous on `[0, T) × Ω`, `C¹` in `t` and `C²` in `x` on `(0, T) × Ω`, with bounded first
derivatives in `x` on `(0, T′] × Ω` for every `T′ < T`. On `Ω = ℝⁿ` it is moreover asked that
`v(t, x) → v̄` as `|x| → ∞`, uniformly for `t` in compact subsets of `[0, T)`, for a constant `v̄`.
Let `Σ = ∩_{i=1}^{N} {G_i ≤ 0}`, with `G_i` continuous on all states and `C²` on an open set
`O ⊇ Σ`, `∇G_i ≠ 0` on `O`, and in
the case `Ω = ℝⁿ` with `G_i(v̄) < 0` for every `i`. Say that the *structure conditions hold for
`G_i` at `v`* if, for all `(t, x)`:
- (a) `∇G_i(v)` is a left eigenvector of `D` and of every `Mⱼ(v, t, x)`, with eigenvalue `μ_i ≥ 0`
  for `D`;
- (b) if `μ_i > 0`, `G_i` is quasi-convex at `v`: `D²G_i(v)(η, η) ≥ 0` for every `η` with
  `∇G_i(v) · η = 0`.

- **Strict invariance** (`mem_of_strict_invariantRegion`). If the structure conditions hold for
  `G_i` at every `v ∈ Σ` with `G_i(v) = 0`, and `∇G_i(v) · F(v, t, x) < 0` there, then every
  classical solution with `G_i(v(0, x)) < 0` for all `i` and `x` keeps `G_i(v(t, x)) < 0` for all
  `i`, `t` and `x` (Chueh, Conley and Smoller 1977). The Lean form is the case `n = 1`, `Ω = ℝ`,
  with eigenvalues `μ_i` independent of `v`.
- **Weak invariance outside.** If the structure conditions hold for `G_i` at every `v ∈ O` with
  `G_i(v) ≥ 0`, and `∇G_i(v) · F(v, t, x) ≤ 0` at those `v`, then every classical solution with
  values in `O` and `v(0, ·) ∈ Σ` takes values in `Σ`.
- **Semilinear systems.** Let `M = 0`, `F = F(v)` globally Lipschitz, `D` diagonalizable over `ℝ`
  with positive eigenvalues, `Σ` convex with nonempty interior, the structure conditions at every
  `v ∈ ∂Σ` with `G_i(v) = 0`, and `∇G_i(v) · F(v) ≤ 0` there. On `Ω = 𝕋ⁿ`, and on `Ω = ℝⁿ` when
  `F(v̄) = 0`, every classical solution with `v(0, ·) ∈ Σ` takes values in `Σ`.

Route: for `g = G_i(v)`, `∂ₜg = μ_iΔg − μ_i D²G_i(v)(∂v, ∂v) + Σⱼ νⱼ ∂ⱼg + ∇G_i(v) · F` by (a), with
`νⱼ` the eigenvalues of `Mⱼ`. Let `m_i(t) = max_x g(t, x)`, attained because `Ω` is compact or
`g → G_i(v̄) < 0` at infinity. At a maximum point `∇g = 0`, so `∂ⱼv` is tangent to the level set and
(b) gives `D²G_i(∂v, ∂v) ≥ 0`, `Δg ≤ 0`; hence the upper right Dini derivative of `m_i` is at most
`max ∇G_i · F` over the maximum points. Under the first hypothesis, `max_i m_i` is negative at
`t = 0` and continuous, because `v` is continuous on `[0, T) × Ω` and tends to `v̄` at infinity; at
the first time `τ > 0` where it reaches `0`, the maximum points of the `g` with `m_i(τ) = 0` lie in
`Σ` with `G_i = 0`, so `D⁺m_i(τ) < 0`, which contradicts `m_i < 0` before `τ`. Under the second,
`D⁺m_i ≤ 0` wherever `m_i > 0`, so `m_i` cannot become positive. For the third, pick `v*` in the
interior of `Σ` (`v* = v̄` on `ℝⁿ`) and solve with `F(v) + δ(v* − v)` and the datum
`(1 − δ)v(0, ·) + δv*`, which by convexity has `G_i < 0` everywhere, so that the first hypothesis
applies: at `v ∈ Σ` with `G_i(v) = 0`, the tangent cone of `Σ` at `v` lies in `{∇G_i(v) · d ≤ 0}`
and contains `v* − v` in its interior, so `∇G_i(v) · (v* − v) < 0`. The perturbed solutions exist,
are classical and converge to `v` as `δ → 0`, by the mild formulation with the heat semigroup of PDE
§6.3 applied to each eigencomponent of `D`, Grönwall's inequality, and the heat potentials of PDE
§6.5.

- **Systems of two conservation laws.** For `m = 2`, `n = 1`, `D = εI` and `M₁ = −Df(v)`, with
  Riemann coordinates `(w, z)` on `O`: the region `Σ = {w ≥ W} ∩ {z ≤ Z}` is invariant for classical
  solutions of `v_t + f(v)_x = εv_xx` with values in `O` if `D²w(r₂, r₂) ≤ 0` at the points of `O`
  with `w ≤ W` and `D²z(r₁, r₁) ≥ 0` at the points of `O` with `z ≥ Z`. Route: the weak invariance
  with `G₁ = W − w`, `G₂ = z − Z`; `∇w` and `∇z` are left eigenvectors of `Df` (§2.1), `r₂` spans
  the tangent line of the level sets of `w` and `r₁` that of `z`.
- **The p-system.** For `p″ > 0` on `(0, ∞)` the regions `{u + C(v) ≥ W} ∩ {u − C(v) ≤ Z}` are
  invariant for `v_t − u_x = εv_xx`, `u_t + p(v)_x = εu_xx`. Route: `D²w(r₂, r₂) = c′(v) < 0` with
  `r₂ = (1, −c)`, and `D²z(r₁, r₁) = −c′(v) > 0` with `r₁ = (1, c)`.

**Checks.**
- The heat equation, `m = 1`, `D = 1`, `M = 0`, `F = 0`, `Σ = [a, b]` with `G₁ = v − b`,
  `G₂ = a − v`: the weak invariance is the maximum principle.
- p-system, `γ = 3`, `κ = 1/3`: `C(v) = 1 − 1/v`, and `{u + C(v) ≥ 0} ∩ {u − C(v) ≤ 0}` is
  `{|u| ≤ 1 − 1/v, v ≥ 1}`.
- Negative control (left eigenvectors): for the viscous p-system on the torus, `{u ≤ 0}` is not
  invariant. With `u(0) = 0` and `v(0)` increasing near `x₀`, `u_t(0, x₀) = −p′(v)v_x > 0`. Here
  `∇G = (0, 1)` is not a left eigenvector of `Df = [[0, −1], [p′, 0]]`.
- Negative control (quasi-convexity): for `n = 1` on the torus, `m = 2`, `D = I`, `M = 0`, `F = 0`,
  the complement of the open unit disc, `G(v) = 1 − |v|²`, has `∇G` a left eigenvector of `D` but
  fails (b). The datum `(cos 2πx, sin 2πx)` lies on the unit circle, and the solution
  `e^{−4π²t}(cos 2πx, sin 2πx)` enters the disc at once.

*Needs:* §2.1; PDE §§6.3, 6.5; Mathlib `Matrix.IsDiag`,
`norm_le_gronwallBound_of_norm_deriv_right_le` (Grönwall's inequality).

### Dependencies

Layer 1; FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.3; PDE §§6.3, 6.5; Tau Ceti's local flows;
Mathlib's contraction mapping and implicit function theorems.

## Layer 3: breakdown of classical solutions

In this layer `n = 1`. A *classical solution* on `[0, T) × ℝ` is a `C¹` function with values in `U`
whose first derivatives are bounded on `[0, T′] × ℝ` for every `T′ < T`. A strictly hyperbolic
system is symmetrized by `S(u) = Σ_k l_k(u)ᵀ l_k(u)` (§1.2 gives another symmetrizer when there is a
convex entropy), so for data in `ū + H²` with values in a compact subset of `U` the solution of
CompressibleEulerEquations §7.1 (with `n = 1`, `Λ = 0`, `k = 2`) is a classical solution, and that
section's continuation criterion applies to it.

### 3.1 Lax's theorem for systems of two equations

Consider the system in Riemann coordinates (§2.1)

`w_t + λ(w, z) w_x = 0`, `z_t + μ(w, z) z_x = 0`,

with `λ, μ ∈ C²` on an open set `O` containing the rectangle `R = [w₋, w₊] × [z₋, z₊]`, `λ < μ` on
`O`, and the fields genuinely nonlinear with the normalization `∂_wλ > 0` and `∂_zμ > 0` on `R` (the
blow-up bound for `w` uses only the first, the one for `z` only the second). Let `h, k ∈ C¹(O)`
satisfy `∂_zh = ∂_zλ/(λ − μ)` and `∂_wk = ∂_wμ/(μ − λ)`, and put `β = min_R e^{−h}∂_wλ` and
`β′ = min_R e^{−k}∂_zμ`. Let `(w, z)` be a classical solution (`IsDiagonalClassicalSolution`) on
`[0, T) × ℝ` with data `(w₀, z₀)` taking values in `R`.

- **Invariance.** `(w, z)` takes values in `R`: `w` is constant along the curves `ẋ = λ` and `z`
  along `ẋ = μ`.
- **Blow-up** (`lifespan_le_of_deriv_neg`). If `w₀′(x₀) < 0`, then
  `T ≤ e^{−h(w₀(x₀), z₀(x₀))}/(β |w₀′(x₀)|)`; if `z₀′(x₀) < 0`, then
  `T ≤ e^{−k(w₀(x₀), z₀(x₀))}/(β′ |z₀′(x₀)|)`. Route: along the characteristic `ẋ = λ` from `x₀`,
  write `′` for `∂ₜ + λ∂ₓ`; then `z′ = (λ − μ)z_x`, so `∂_zλ z_x = h′` because `w′ = 0`, and
  `ρ = e^{h}w_x` satisfies `ρ′ = −e^{−h}∂_wλ ρ²`. Hence `(1/ρ)′ ≥ β`, and `1/ρ`, negative at
  `t = 0`, would reach `0` by the stated time (Lax 1964).
- **Local theory.** For `C¹` data with values in `R` and bounded, uniformly continuous derivatives,
  there is a unique classical solution on `[0, T) × ℝ` for some `T > 0`, and the maximal one is
  global unless `‖w_x(t)‖_∞ + ‖z_x(t)‖_∞` is unbounded on `[0, T)`. Route: a contraction for small
  `T` on the pairs of characteristic families `ẋ = λ`, `ẋ = μ`, along which `w` and `z` are
  constant; `w_x` and `z_x` obey the Riccati equations of the blow-up bullet.
- **Global existence.** If moreover `w₀′ ≥ 0` and `z₀′ ≥ 0`, the solution of the local theory is
  global, with `‖w_x(t)‖_∞ ≤ e^{max_R h − min_R h}‖w₀′‖_∞` and
  the same for `z_x` with `k`. Route: `ρ ≥ 0` is nonincreasing along characteristics, so the
  gradient bound holds (`deriv_le_of_monotone`), and the continuation clause of the local theory
  extends the solution to every time.
- So classical solutions with data as in the local theory exist for all time exactly when `w₀` and
  `z₀` are nondecreasing.

**Checks.**
- Decoupled fields `λ = w`, `μ = z + 10` on a rectangle where `w < z + 10`: `h = k = 0`, `β = 1`,
  and the blow-up bound is Burgers' time `1/|w₀′(x₀)|`, attained at the most negative slope. For
  `w₀ = −e^{−x²}` it is `e^{1/2}/√2 ≈ 1.1658`, the time in the Checks of CompressibleEulerEquations
  §7.1.
- p-system with `γ = 3`, `κ = 1/3` (§2.3): `λ = −θ²`, `μ = θ²`, `θ = 1 − (w − z)/2`, so
  `∂_zh = (−θ)/(−2θ²) = 1/(2θ)` and `h = log θ` is admissible; then `e^{−h}∂_wλ = θ/θ = 1`, `β = 1`,
  and along each `1`-characteristic `ρ = θw_x` solves `ρ′ = −ρ²` exactly, so the bound
  `1/(θ(x₀)|w₀′(x₀)|)` is the time at which `ρ` becomes infinite.
- Negative control (genuine nonlinearity): for a linear system with constant speeds, `λ = −1`,
  `μ = 1`, every `C¹` datum gives a global classical solution, whatever the sign of `w₀′`.

*Needs:* §2.1; CompressibleEulerEquations §7.1; Mathlib `ContractingWith.fixedPoint`.

### 3.2 John's theorem

Let the system be strictly hyperbolic near `ū ∈ U`, `φ ∈ C²_c(ℝ; ℝᵐ)` not identically `0`, and for
small `ε > 0` let `T_ε` be the maximal time of the classical solution with datum `ū + εφ`.

- **Lower bound.** There are `c > 0` and `ε₀ > 0`, depending on `f`, `ū` and `φ`, with `T_ε ≥ c/ε`
  for `ε ≤ ε₀`.
- **Upper bound, all fields genuinely nonlinear** (John 1974; `lifespan_le_of_genuinelyNonlinear`,
  whose Lean form bounds every classical solution (`IsClassicalSolution`) with that datum). If every
  field is genuinely nonlinear near `ū`, there is `C` with `T_ε ≤ C/ε` for `ε ≤ ε₀`.
- **Upper bound, one field** (Liu 1979). If every field is genuinely nonlinear or linearly
  degenerate near `ū`, the field `k` is genuinely nonlinear and
  `l_k(ū) · φ` is not identically `0`, then `T_ε ≤ C/ε` for `ε ≤ ε₀`.

Route: decompose `u_x = Σ_k α_k r_k(u)`; each `α_k` satisfies, along `k`-characteristics, a Riccati
equation `α_k′ = −(∇λ_k · r_k)α_k² + Σ_{(i,j) ≠ (k,k)} γ_{kij}α_iα_j`. Because the speeds near `ū`
are separated and `φ` has compact support, after a time `O(1)` the families occupy disjoint regions
and the cross terms are integrable along characteristics; the lower bound follows from estimates of
size `ε` up to time `c/ε`, and in a genuinely nonlinear family with a nonzero component the Riccati
term makes `α_k` infinite by time `C/ε`.

**Checks.**
- Burgers' equation (`m = 1`) with datum `εφ`: `T_ε = 1/(ε max(−φ′))` exactly, so `c = C`.
- The decoupled pair `w_t + w w_x = 0`, `z_t + z_x = 0` near `0`: `l₁ = (1, 0)`. The datum `ε(0, ψ)`
  gives a global solution, and `ε(ψ, 0)` with `ψ ∈ C²_c` nonzero blows up at `1/(ε max(−ψ′))`, where
  `max(−ψ′) > 0` because a nonzero `ψ` of compact support decreases somewhere.
- Negative control (genuine nonlinearity): for a linear system, `T_ε = ∞` for every `φ`.

*Needs:* §3.1; CompressibleEulerEquations §7.1; FiniteVolumeSchemesAndHyperbolicSystems §8.2.

### 3.3 Linear degeneracy

- **Systems of two equations with two linearly degenerate fields.** In
  the setting of §3.1 with `λ` and `μ` smooth and `∂_wλ = 0` and `∂_zμ = 0` on `O` instead of
  genuine nonlinearity, every
  datum in `(w̄, z̄) + H²` with values in `R` has a global classical solution, with
  `‖w_x(t)‖_∞ ≤ e^{max_R h − min_R h}‖w₀′‖_∞` and the same for `z_x`. Route: `e^{h}w_x` is constant
  along `1`-characteristics, which gives the gradient bound (`abs_deriv_le_of_linDeg`), and
  CompressibleEulerEquations §7.1.
- **Several equations.** For `m ≥ 3`, small data with compact support have global classical
  solutions when every field is weakly linearly degenerate (`λ_k` is constant along the integral
  curve of `r_k` through `ū`), which linear degeneracy of every field implies (Li, Zhou and Kong
  1994); this and the null conditions are left to the roadmap that treats them (see Scope and
  ownership), and are not targets here.

**Checks.**
- `w_t + z w_x = 0`, `z_t + w z_x = 0` on a rectangle in `{z < w}`: `λ = z` does not depend on `w`
  and `μ = w` does not depend on `z`, so both fields are linearly degenerate, and the datum
  `w₀ = 2 + ½e^{−x²}`, `z₀ = 0`, in `(2, 0) + H²`, has a global solution although `w₀′ < 0` for
  `x > 0`. Here `∂_zh = 1/(z − w)`.
- Negative control: `w_t + w w_x = 0`, `z_t + (w + 3) z_x = 0` with the same datum `w₀`: the field
  `1` is genuinely nonlinear, and the blow-up bound of §3.1 for `w` (with `h = 0`, `β = 1`) gives
  blow-up by time `1/max(−w₀′) = √2 e^{1/2}`, the maximum of `xe^{−x²}` being taken at
  `x = 1/√2`.

*Needs:* §3.1; CompressibleEulerEquations §7.1.

### Dependencies

Layer 2; CompressibleEulerEquations §7.1; FiniteVolumeSchemesAndHyperbolicSystems §8.2; Mathlib's
contraction mapping theorem.

## Layer 4: generalized characteristics

In this layer `n = 1`, and time runs in `[0, T]`.

### 4.1 Differential inclusions on the line

Let `a, b : [0, T] × ℝ → ℝ` with `a` lower semicontinuous, `b` upper semicontinuous, `a ≤ b` and
`|a|, |b| ≤ M`. A *Filippov solution* of `ẋ ∈ [a(t, x), b(t, x)]` on an interval `J ⊆ [0, T]` is a
Lipschitz function `ξ` on `J` with `a(t, ξ(t)) ≤ ξ̇(t) ≤ b(t, ξ(t))` for almost every `t ∈ J`.

- **Existence** (`exists_filippov_solution`). Through every `(t₀, x₀)` there is a Filippov solution
  on `[0, T]`, with Lipschitz constant `M`. Route: Euler polygons with values chosen in the
  intervals, the Arzelà–Ascoli theorem, and the semicontinuity of `a` and `b` to pass to the limit
  of difference quotients (Filippov 1988; Dafermos, Chapter 10).
- **Compactness.** The Filippov solutions through `(t₀, x₀)` form a compact subset of `C([0, T])`.
- **Extremal solutions.** The pointwise maximum and minimum of two Filippov solutions are Filippov
  solutions. So among the solutions through `(t₀, x₀)` there is a largest and a smallest on
  `[t₀, T]` and on `[0, t₀]`, and every point between their graphs at a time `t` lies on some
  solution through `(t₀, x₀)`.

**Checks.**
- `a = b = c(t)` continuous: the solutions are exactly `ξ(t) = x₀ + ∫_{t₀}^t c`.
- `a(t, x) = −1` and `b(t, x) = 1` at `x = 0`, and `a = b = sign x` elsewhere: from `(0, 0)` every
  `ξ(t) = max(0, t − τ)` and every `ξ(t) = min(0, τ − t)`, `τ ≥ 0`, is a solution; the largest is
  `t` and the smallest `−t`.
- Negative control (semicontinuity): with `a = b = 1` for `x < 0` and `−1` for `x ≥ 0` (no interval
  at `0`), no Lipschitz `ξ` with `ξ(0) = 0` satisfies the inclusion almost everywhere on `[0, T]`:
  it could neither stay at `0` nor leave it.

*Needs:* Mathlib `LipschitzWith`, `BoundedContinuousFunction.arzela_ascoli`, `LowerSemicontinuous`,
`UpperSemicontinuous`.

### 4.2 Generalized characteristics of systems

Let `u` be a bounded measurable function on `(0, T) × ℝ` with values in a compact subset of `U`. For
a bounded measurable `g`, write `g^♯(t, x) = lim_{r → 0} ess sup_{B_r(t, x)} g` and
`g_♭(t, x) = lim_{r → 0} ess inf_{B_r(t, x)} g`, upper and lower semicontinuous. A *`k`-generalized
characteristic* of `u` is a Filippov solution of `ẋ ∈ [(λ_k ∘ u)_♭, (λ_k ∘ u)^♯]`.

- **Existence.** Through every point there are forward and backward `k`-generalized characteristics,
  and there are a minimal and a maximal backward one (§4.1).
- **Piecewise smooth solutions.** Let `u` be a weak solution that is `C¹` outside finitely many
  disjoint `C¹` curves `x = s_i(t)`, with one-sided limits along them, each curve a Lax shock of
  some family in the sense of FiniteVolumeSchemesAndHyperbolicSystems §8.2 at each of its points.
  Then, for almost every `t`, a `k`-generalized characteristic `ξ` satisfies `ξ̇ = λ_k(u(t, ξ(t)))`
  where `u` is continuous at `(t, ξ(t))`, and `ξ̇ = ṡ_i` where `ξ(t) = s_i(t)`. A `k`-characteristic
  that meets a `k`-shock stays on it afterwards, and the minimal and maximal backward
  `k`-characteristics from a point of a `k`-shock are classical characteristics, of the states
  `u(t, x−)` and `u(t, x+)`.

Route: on the smooth part the hull is the single value `λ_k(u)`; on a curve where the speed is `ṡ_i`
for a positive length of time, a Lipschitz `ξ` with `ξ = s_i` on a set of positive measure has
`ξ̇ = ṡ_i` almost everywhere there; the Lax inequalities `λ_k(u_r) < ṡ_i < λ_k(u_l)` make the shock
attract forward and repel backward `k`-characteristics (Dafermos 1977; Dafermos, Chapter 10).

**Checks.**
- A single `k`-Lax shock `W(x/t)` of FiniteVolumeSchemesAndHyperbolicSystems §8.2: the maximal
  backward `k`-characteristic from `(1, ṡ)` is `x = ṡ + λ_k(u_r)(t − 1)` and the minimal one
  `x = ṡ + λ_k(u_l)(t − 1)`; every forward `k`-characteristic from a point of the shock is the
  shock.
- A rarefaction fan of family `k`: the `k`-characteristics from the origin fill the fan, one through
  each `x/t = ν` with `λ_k(u_l) ≤ ν ≤ λ_k(u_r)`.
- Negative control (Lax condition): for the non-admissible Burgers jump from `0` to `1` with speed
  `1/2`, characteristics leave the jump on both sides, and the forward characteristics from `(0, 0)`
  fill the sector `0 ≤ x ≤ t`.

*Needs:* §4.1; FiniteVolumeSchemesAndHyperbolicSystems §8.2.

### 4.3 Scalar convex laws

Let `m = 1`, `f ∈ C²` uniformly convex with constant `θ`, `u₀ ∈ L^∞`, and `u` the entropy solution
(HamiltonJacobiAndConservationLaws §§5.2–5.3), with its one-sided limits `u(t, x±)` for `t > 0`.

- **Backward characteristics.** For `t > 0` and every `x`, the minimal and the maximal backward
  generalized characteristics from `(t, x)` are the straight lines through `(t, x)` with slopes
  `f′(u(t, x−))` and `f′(u(t, x+))`, which meet `t = 0` at `y(t, x−)` and `y(t, x+)`, the one-sided
  limits of the nondecreasing minimizer `y(t, ·)` of HamiltonJacobiAndConservationLaws §5.2; they
  are the smallest and the largest minimizers at `(t, x)`, a step proved here. Two backward
  characteristics from different points do not cross in `(0, t)`.
- **Forward characteristics.** For `t₀ > 0`, the forward generalized characteristic from `(t₀, x₀)`
  is unique.
- **Decay of periodic solutions** (`oscillation_le_of_periodic`). If `u₀` is periodic with period
  `P` and mean `ū`, then `u(t, ·)` is periodic with mean `ū`, and its essential oscillation is at
  most `P/(θt)`; so `‖u(t) − ū‖_∞ ≤ P/(θt)`. Route: the one-sided inequality of
  HamiltonJacobiAndConservationLaws §5.2 between a point of minimum and the next point of maximum,
  which lie at distance at most `P`.

**Checks.**
- Burgers' sawtooth: `u₀(x) = x − j` on `(j − ½, j + ½)`, `j ∈ ℤ`. The solution is
  `u(t, x) = (x − j)/(1 + t)` there, a classical solution between stationary admissible jumps at
  `j + ½` from `1/(2(1 + t))` to `−1/(2(1 + t))`; its oscillation `1/(1 + t)` is below
  `P/(θt) = 1/t`.
- The rarefaction of HamiltonJacobiAndConservationLaws §5.4 from `0` to `1` for Burgers' equation:
  the backward characteristic from `(t, x)` with `0 < x < t` is the line through the origin, the
  minimizer being `0`.
- Negative control (convexity): for the linear flux `f(u) = u`, a periodic datum is translated
  without decay, `θ = 0`.

*Needs:* §§4.1, 4.2; HamiltonJacobiAndConservationLaws §§5.2–5.4, 6.1, 6.4.

### Dependencies

FiniteVolumeSchemesAndHyperbolicSystems §8.2; HamiltonJacobiAndConservationLaws §§5.2–5.4, 6.1, 6.4;
Mathlib's
Arzelà–Ascoli theorem and semicontinuous functions.

## Layer 5: the Glimm scheme, interaction estimates and uniform bounds

In Layers 5–7 the space dimension is `n = 1`, the system is strictly hyperbolic on `U` in the sense
of FiniteVolumeSchemesAndHyperbolicSystems §8.2 with a smooth flux, every field is genuinely
nonlinear or linearly degenerate, and `ū ∈ U` is fixed. `Λ` bounds `|λ_k|` on a closed ball around
`ū` in `U`.

### 5.1 Wave strengths

- **Twice differentiable wave curves** (`contDiff_two_waveCurve`). The wave curves of
  FiniteVolumeSchemesAndHyperbolicSystems §8.4 have parametrizations `Ψ_k(ε, a)`, `C²` jointly in
  `(ε, a)` near `(0, ū)`, with `Ψ_k(0, a) = a` and `∂_εΨ_k(0, a) = r_k(a)`, such that
  `ε ↦ Ψ_k(ε, a)` is the flow of `r_k` for `ε ≥ 0` when the field `k` is genuinely nonlinear and for
  every `ε` when it is linearly degenerate. Route: the rarefaction branch is a smooth flow, and the
  Hugoniot branch `H_k` of §2.2, smooth jointly in `(ε, a)`, has second-order contact with it at
  `ε = 0` (the computation behind the Weak shocks bullet of §2.2), so the two branches glue to a
  `C²` curve (Lax 1957; Smoller, Chapter 17).
- **Strengths.** There are `δ₁, δ > 0` such that for all `a, b` in the ball `B_{δ₁}(ū)` there is
  exactly one `ε(a, b) = (ε₁, …, ε_m) ∈ (−δ, δ)ᵐ`, the *strengths*, with
  `b = Ψ_m(ε_m, Ψ_{m−1}(…, Ψ₁(ε₁, a)))`; the intermediate states, joined by the elementary waves of
  FiniteVolumeSchemesAndHyperbolicSystems §8.4, form a Riemann fan from `a` to `b` (its speeds are
  ordered as in FiniteVolumeSchemesAndHyperbolicSystems §8.5). The map `(a, b) ↦ ε(a, b)` is `C²`,
  and `|b − a|/C ≤ Σ_k |ε_k(a, b)| ≤ C|b − a|`. Route: the inverse function theorem for
  `(a, ε) ↦ (a, Ψ_m(ε_m, …, Ψ₁(ε₁, a)))` at `(ū, 0)`, whose derivative in `ε` has the columns
  `r_k(ū)`. A `k`-wave of strength `ε_k` is a *shock* if `ε_k < 0` and the field is genuinely
  nonlinear, a rarefaction if `ε_k > 0` and the field is genuinely nonlinear, and a contact if the
  field is linearly degenerate.

**Checks.**
- Linear systems `f(u) = Au`: `Ψ_k(ε, a) = a + εr_k`, and `ε(a, b)` is the coordinate vector of
  `b − a` in the eigenbasis.
- Burgers' equation with `r = 1`: `Ψ(ε, a) = a + ε` on both branches, and `ε(a, b) = b − a`.
- Negative control (no third derivative): for the p-system with `p = 1/v` and `a = (1, 0)`, the
  `1`-wave curve is the graph of `u = log v` for `v ≥ 1` (rarefactions) and of `u = −(1 − v)/√v` for
  `v < 1` (shocks). By the weak-shock Check of §2.2 the two branches differ by `−σ³/24 + O(σ⁴)`,
  `σ = 1 − v`, so the curve is `C²` at `a` while its third derivatives in `v` from the two sides
  differ by `1/4`.

*Needs:* §2.2; FiniteVolumeSchemesAndHyperbolicSystems §§8.4–8.5; Mathlib
`HasStrictFDerivAt.to_localInverse`; Tau Ceti
`ODE.exists_contDiffOn_localFlow`.

### 5.2 Glimm's interaction estimate

For strength vectors `α, β ∈ ℝᵐ`, a pair `(i, j)` of families is *approaching* if `i > j`, or
`i = j`, the field `i` is genuinely nonlinear and `min(α_i, β_i) < 0`. Put `𝒟(α, β) = Σ |α_i||β_j|`
over the approaching pairs.

- **Interaction estimate.** There are `δ₂ ≤ δ₁` and `C` such that for
  `a, b, c ∈ B_{δ₂}(ū)`, with `α = ε(a, b)`, `β = ε(b, c)` and `γ = ε(a, c)`,
  `Σ_k |γ_k − α_k − β_k| ≤ C 𝒟(α, β)`.

Route: `γ − α − β` is a `C²` function of `(a, α, β)` that vanishes when `α = 0` or `β = 0`, so it is
bounded by `C Σ_{i,j} |α_i||β_j|`; it vanishes as well when every `α_i β_j` with `(i, j)`
approaching is `0`, because then the waves of `α` followed by those of `β` already form a Riemann
fan, two rarefactions of one family adding along the flow of `r_i`; a second-order Taylor expansion
around these configurations gives the stated bound (Glimm 1965; Smoller, Chapter 19; Bressan, the
chapter on Glimm's scheme).

**Checks.**
- Linear systems and scalar laws (`ε(a, b) = b − a` for Burgers' equation): `γ = α + β` exactly, and
  the estimate holds with `C = 0`.
- Non-approaching configurations: for a `1`-wave `α = (α₁, 0)` followed by a `2`-wave `β = (0, β₂)`
  of a system of two equations, the states `a`, `b`, `c` already form the Riemann fan from `a` to
  `c`, so `γ = (α₁, β₂)`, and `𝒟(α, β) = 0`.
- Negative control (the products that are left out): an estimate by `𝒟` cannot hold if a
  non-approaching pair were allowed to change strengths at first order; for two rarefactions
  `α₁, β₁ > 0` of a genuinely nonlinear family, `c = Ψ₁(α₁ + β₁, a)` by the flow property, and the
  parametrization by flow time is what makes `γ₁ = α₁ + β₁` exact.

*Needs:* §5.1.

### 5.3 The scheme

Fix the mesh ratio `τ/h` with `Λτ ≤ h`, where `h > 0` is the space step and `τ > 0` the time step;
put `x_j = jh`, `t_n = nτ`. A *sampling sequence* is `θ = (θ_n)_{n ≥ 1}` with `θ_n ∈ (−1, 1)`. Let
`u₀` be a datum with bounded variation and values in a compact subset of `B_{δ₂}(ū)`, taken right
continuous. A *Riemann solver* (`IsRiemannSolver`) chooses, for all states `a, b ∈ B_{δ₂}(ū)`, a
Riemann fan from `a` to `b` with states in `B_{δ₁}(ū)`, for instance the fan of §5.1, taken right
continuous in the speed, so that its value at the speed of a shock or contact is the state on its
right. In `Suggested.lean` the two balls are a neighbourhood `V` of `ū` and a set `V' ⊇ V` with
compact closure in `U` (`IsGlimmNeighbourhood`).

The *Glimm approximation* `u_h = u_{h,θ}` (`glimmApprox`, with values `glimmCells` at the times
`t_n`) is defined step by step:
- `u_h(0, x) = u₀(x_j)` for `x ∈ [x_{j−1}, x_{j+1})`, `j` odd;
- on `[t_n, t_{n+1}) × ℝ`, `u_h(t_n, ·)` is constant on the intervals `[x_{j−1}, x_{j+1})` with
  `j + n` odd, and `u_h` is the solution made of the Riemann fans chosen by the Riemann solver,
  centred at the points `(t_n, x_j)` with `j + n` even;
- `u_h(t_{n+1}, x) = u_h(t_{n+1}−, x_j + θ_{n+1}h)` for `x ∈ [x_{j−1}, x_{j+1})`, `j + n` even.

- **Well-definedness.** If `u_h(t_n, ·)` takes values in `B_{δ₂}(ū)`, the step from `t_n` to
  `t_{n+1}` is defined, and on `(t_n, t_{n+1}) × ℝ` the function `u_h` is a weak solution: the fans
  do not meet, because their speeds are at most `Λ` and `Λτ ≤ h`, and each is a weak solution by
  FiniteVolumeSchemesAndHyperbolicSystems §8.2.

**Checks.**
- Linear advection `u_t + u_x = 0` with `τ = h`: each fan is a jump moving by `h` in one step, and
  `u_h(t_n, x)` is `u₀` sampled at a point within `2h` of `x − t_n`.
- Constant data `u₀ ≡ ū` give `u_h ≡ ū` for every `θ`.
- Negative control (CFL condition): with `Λτ > h`, the fans from `x_j` and `x_{j+2}` overlap before
  `t_{n+1}`, and the piecewise definition is no longer a solution between the steps.

*Needs:* §§5.1, 5.2; FiniteVolumeSchemesAndHyperbolicSystems §8.2.

### 5.4 Glimm's functional

For a function `v` that is piecewise constant with jumps at points `y₁ < y₂ < …` and values in
`B_{δ₂}(ū)`, let `εⁱ = ε(v(yᵢ−), v(yᵢ+))`, and regard `ε^i_k` as a `k`-wave located at `yᵢ`. Put
`V(v) = Σᵢ Σ_k |ε^i_k|` and `Q(v) = Σ |ε^i_k||ε^{i′}_{k′}|` over the pairs of waves with
`yᵢ < y_{i′}` that are approaching, that is `k > k′`, or `k = k′`, the field genuinely nonlinear,
and at least one of the two waves a shock. Glimm's functional is `G_K(v) = V(v) + K Q(v)`.

- **Uniform bounds.** There are `δ₀ > 0`, `K` and `C` such that for data
  with `TV(u₀) ≤ δ₀` and `|u₀(x) − ū| ≤ δ₀` for every `x`, and for every `h` and every sampling
  sequence `θ`:
  - `u_h` is defined for all times, `u_h(t_n, ·)` takes values in `B_{δ₂}(ū)` and `u_h` in
    `B_{δ₁}(ū)`;
  - `G_K(u_h(t_{n+1}, ·)) ≤ G_K(u_h(t_n, ·))` for every `n`;
  - `TV(u_h(t, ·)) ≤ C TV(u₀)` (`eVariationOn_glimmApprox_le`) and `|u_h(t, x) − ū| ≤ δ₀ + C TV(u₀)`
    for all `t, x`.

Route: the waves of `u_h(t_{n+1}, ·)` at `x_{j±1}` arise from the waves of the two half fans that
meet at the sampling interval; by §5.2, `V` increases at most by `C𝒟` over each such interaction,
and `Q` decreases by `𝒟` minus `C𝒟V`; for `K` large and `V` small the functional decreases, and by
induction the values stay in the ball (Glimm 1965; Smoller, Chapter 19; Bressan, the chapter on
Glimm's scheme; Dafermos, Chapter 13).

**Checks.**
- Scalar laws (`m = 1`): `Q` counts pairs of a shock with any wave to its right or left, `V = TV`,
  and the Glimm scheme does not increase `TV`.
- Linear systems: `V` is the sum of the variations of the characteristic components, which sampling
  does not increase, and `Q` sums the products of a `k`-wave lying left of a `k′`-wave with
  `k > k′`; such pairs cross and stop counting, so `Q` decreases.
- Negative control (smallness): for the p-system with `γ = 3`, `κ = 1/3`, the Riemann problem from
  `(v, u) = (1, −1)` to `(1, 1)` has no Riemann fan (§2.2), so the scheme cannot be started from a
  datum with this jump.

*Needs:* §§5.2, 5.3.

### 5.5 Compactness

- **Time continuity.** Under the hypotheses of §5.4,
  `∫ |u_h(t, x) − u_h(s, x)| dx ≤ C TV(u₀) (|t − s| + τ)` for `s, t ≥ 0`. Route: within a step the
  fans move at speed at most `Λ`, and the sampling changes `u_h` only inside intervals of length
  `2h` across which its variation is bounded.
- **Compactness** (`exists_tendsto_glimmApprox`). For every sequence `h_ν → 0` and every sequence of
  sampling sequences there are a subsequence and a function `u` with `u_{h_ν}(t) → u(t)` in `L¹_loc`
  for every `t ≥ 0`, `TV(u(t)) ≤ C TV(u₀)`, and `∫ |u(t) − u(s)| ≤ C TV(u₀)|t − s|`. Route: Tau Ceti
  `TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le` at rational times, a
  diagonal argument, and the time continuity.

**Checks.**
- Linear advection with `τ = h`: `u_h(t) → u₀(· − t)` in `L¹_loc` for every `θ`, at rate
  `O(h) TV(u₀)`.
- Constant data: the limit is the constant.
- Negative control (variation bound): without a bound on `TV(u_h(t))`, sequences such as `sin(x/h)`
  are bounded in `L^∞` and have no `L¹_loc` convergent subsequence; §5.4 supplies the bound.

*Needs:* §5.4; Tau Ceti
`TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le`,
`TauCeti.lintegral_enorm_comp_add_sub_le_mul_totalVariationOn`.

### Dependencies

Layer 2; FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.5; Tau Ceti's local flows and `BV`
compactness; Mathlib's inverse function theorem.

## Layer 6: consistency of the Glimm scheme and entropy admissibility

### 6.1 Equidistributed sampling

A sampling sequence `θ` is *equidistributed* (`IsEquidistributed`) if for every `−1 ≤ a < b ≤ 1`,
`#{n ≤ N : θ_n ∈ [a, b)}/N → (b − a)/2` as `N → ∞`.

- **The residual.** For a test function `φ`, the weak residual of `u_h`,
  `R_h(φ) = ∫₀^∞ ∫ (∂ₜφ u_h + ∂ₓφ f(u_h)) dx dt + ∫ φ(0, x) u₀(x) dx`, is the sum over `n ≥ 1` of
  the sampling errors `∫ φ(t_n, x)(u_h(t_n−, x) − u_h(t_n, x)) dx`, plus the error
  `∫ φ(0, x)(u₀ − u_h(0, x)) dx` of the initial sampling. Route: §5.3 and the weak formulation on
  each strip.
- **Consistency** (`isWeakConservationLaw_of_isEquidistributed`). Under the hypotheses of §5.4, if
  `θ` is equidistributed, every limit `u` of §5.5 along a sequence `h_ν → 0` with this fixed `θ`
  (`IsGlimmLimit`, which also asks `u` measurable on `(0, ∞) × ℝ`) is a weak solution,
  `IsWeakConservationLaw f u₀ u`. Route: on a block of time length `r`, about `r/τ` steps, the
  sampled values at one mesh cell run over the fan with frequencies close to the lengths of its
  parts, by equidistribution (the start and the length of the block, in steps, grow together as
  `h → 0`); the change of `u_h` over the block is controlled by §5.5; letting `h → 0` and then
  `r → 0` sends the residual to `0` (Liu 1977; Dafermos, Chapter 13).

**Checks.**
- The sequence `θ_n = 2{nα} − 1`, with `{·}` the fractional part and `α` irrational, is
  equidistributed (Weyl); the constant sequence `θ_n = 0` is not.
- Burgers' equation with the Riemann datum `1, 0` and `τ = h/2`: in each step the shock moves from a
  mesh point `x_j` to `x_j + h/4`, and the sampling puts the jump at `x_{j+1}` if `θ_{n+1} < 1/4`
  and at `x_{j−1}` otherwise. For equidistributed `θ` these happen with frequencies `5/8` and `3/8`,
  so the mean displacement is `h/4` per step of length `h/2`, and the limit is the shock with speed
  `1/2`.
- Negative control (sampling): with `θ_n = 0.9` for all `n` and the same datum, the jump moves to
  `x_{j−1}` at every step, with speed `−2`; the limit is the jump from `1` to `0` along `x = −2t`,
  which violates the Rankine–Hugoniot condition and is not a weak solution.

*Needs:* §§5.3–5.5; FiniteVolumeSchemesAndHyperbolicSystems §8.1.

### 6.2 Random sampling

Equip `(−1, 1)^ℕ` with the product of the normalized Lebesgue measures.

- **Almost every sequence is equidistributed** (`ae_isEquidistributed`). Route: the strong law of
  large numbers (Mathlib `ProbabilityTheory.strong_law_ae`) for the indicators of `[a, b)` with
  rational endpoints, and monotone approximation of other intervals.
- So, for almost every `θ`, every limit of §5.5 with this `θ` is a weak solution (Glimm 1965).

**Checks.**
- The fraction of `n ≤ N` with `θ_n ∈ [0, 1)` has mean `1/2` and variance `1/(4N)`.
- Negative control: the set of constant sequences is a null set, so §6.1's negative control does not
  contradict the theorem.

*Needs:* §§5.5, 6.1; Mathlib `ProbabilityTheory.strong_law_ae`, `MeasureTheory.Measure.infinitePi`.

### 6.3 Entropy admissibility

Let `(η, q)` be an entropy pair (§1.1) on a neighbourhood of the closed ball where the solutions
take values, with `η` convex.

- **Dissipation along Hugoniot curves.** For the Hugoniot curve `H(ε) = H_k(ε; a)` through `a` with
  speed `s(ε) = s_k(ε; a)` (§2.2), the function `E(ε) = q(H(ε)) − q(a) − s(ε)(η(H(ε)) − η(a))`
  satisfies `E(0) = 0` and `E′(ε) = s′(ε) η(a | H(ε))`, with the relative entropy of §1.4. Route:
  differentiate the Rankine–Hugoniot relation and use `∇q = Dfᵀ∇η`. Since `η(a | H(ε)) ≥ 0`,
  `E(ε_b) ≤ 0` whenever `ε_b ≤ 0` and `s` is nondecreasing on `[ε_b, 0]`
  (`entropyDissipation_nonpos_of_monotone_speed`).
- **Small Lax shocks dissipate** (`entropyDissipation_nonpos_of_isLaxShock`). In a genuinely
  nonlinear field, for small `ε < 0` (the Lax shocks), `E(ε) ≤ 0`, and
  `E(ε) = (s′(0)/6) D²η(a)(r_k, r_k) ε³ + O(ε⁴)`; contacts of linearly degenerate fields have
  `E = 0`. So the Riemann fans of FiniteVolumeSchemesAndHyperbolicSystems §8.5 with states near `ū`
  are admissible for `(η, q)`.
- **Glimm limits are entropy solutions.** Under the hypotheses of §6.1, every limit `u` along an
  equidistributed `θ` is admissible for `(η, q)` (§1.3). Route: the entropy residual of `u_h` is the
  sum of the entropy sampling errors, which vanish in the limit as in §6.1, and of the dissipation
  of the fans, which is `≤ 0` by the previous bullet (Glimm 1965; Dafermos, Chapter 13).

**Checks.**
- Burgers' equation, `η = u²/2`, `a = 1`, `H(ε) = 1 + ε`, `s(ε) = 1 + ε/2`: `E′(ε) = ε²/4`, so
  `E(ε) = ε³/12`; at `ε = −1` this is `−1/12`, the value in §1.3.
- Linear systems: `s(ε) = λ_k` is constant, so `E ≡ 0`.
- Negative control: the rarefaction shock of Burgers' equation from `0` to `1`, `ε = 1`, has
  `E = 1/12 > 0`.

*Needs:* §§1.1, 1.3, 1.4, 2.2, 6.1; FiniteVolumeSchemesAndHyperbolicSystems §§8.3, 8.5.

### Dependencies

Layers 1, 2 and 5; FiniteVolumeSchemesAndHyperbolicSystems §§8.1, 8.3, 8.5; Mathlib's strong law of
large numbers and infinite product measures.

## Layer 7: Glimm limits and the standard Riemann semigroup

### 7.1 Lax's condition at jumps

- **Lax's condition** (`satisfiesLaxAtJumps_of_glimm`). Under the hypotheses of §6.1, every limit
  `u` along an equidistributed `θ` satisfies `SatisfiesLaxAtJumps` of
  FiniteVolumeSchemesAndHyperbolicSystems Layer 9. Route: at an approximate jump the blow-ups of `u`
  converge to the single jump, which is a weak solution; its states are close to `ū`, so by §2.2 the
  jump lies on one of the curves `H_k`; by the Glimm functional, the approximating waves near the
  point are, up to a small total strength, shocks or contacts of that family, whose Lax inequalities
  pass to the limit (Glimm 1965; Dafermos, Chapter 13). When there is a strictly convex entropy near
  `ū`, §6.3 gives the same conclusion directly for a genuinely nonlinear family, since `E′ > 0` for
  small `ε ≠ 0`; in a linearly degenerate family the jump is a contact, for which Lax's condition
  holds with equalities.

**Checks.**
- Burgers' equation with the Riemann datum `1, 0`: the limit is the shock, and
  `λ(0) = 0 ≤ 1/2 ≤ 1 = λ(1)`.
- Negative control: the Burgers jump from `0` to `1` violates the condition
  (FiniteVolumeSchemesAndHyperbolicSystems §9.4, negative control) and is not a Glimm limit, by
  §6.3.

*Needs:* §§2.2, 5.4, 6.1, 6.3; FiniteVolumeSchemesAndHyperbolicSystems Layer 9.

### 7.2 Variation along space-like curves

- **Bounded variation along curves** (`hasBVAlongCurves_of_glimm`). For every `β < τ/h` (so
  `βΛ < 1`), every limit `u` of §6.1 has a representative with `HasBVAlongCurves u β` of
  FiniteVolumeSchemesAndHyperbolicSystems Layer 9, the variation along each such curve over an
  interval being at most `C TV(u₀)`. Route: Glimm's functional is nonincreasing along *mesh curves*,
  polygonal curves through the sampling points with slopes `±τ/h`, as a curve is moved forward by
  one diamond; every `β`-Lipschitz curve `t = γ(x)` lies between mesh curves converging to it (Glimm
  1965; Bressan, the chapter on Glimm's scheme).

**Checks.**
- Linear advection `u_t + u_x = 0` (`Λ = 1`): along `t = γ(x)` the limit is `u₀(x − γ(x))`, and for
  `β < 1` the map `x ↦ x − γ(x)` is increasing, so the variation along the curve is that of `u₀` on
  the image interval.
- Negative control (slope): along the characteristic `t = x`, of slope `1/Λ`, the trace is the
  constant `u₀(0)`, which says nothing about `u₀`; the curves of the statement have `|γ′| ≤ β < 1/Λ`
  and cross every characteristic once.

*Needs:* §§5.4, 6.1; FiniteVolumeSchemesAndHyperbolicSystems Layer 9.

### 7.3 Convergence to the semigroup

Let `S` and `D` be the semigroup and the domain of FiniteVolumeSchemesAndHyperbolicSystems §9.4.

- **Uniqueness for every `β`.** For every `β > 0`, a weak solution with values in `U`, and in `D` at
  positive times, Lax's condition at jumps and bounded variation along `β`-Lipschitz curves is the
  trajectory of `S`: the uniqueness clause of FiniteVolumeSchemesAndHyperbolicSystems §9.4, which
  that section states for one `β > 0`. Route: the proof of that clause run with the given `β`;
  bounded variation along `β`-Lipschitz curves enters it only through the one-sided limits along
  such curves and the smallness of the oscillation near each point, for which any `β > 0` suffices
  (Bressan, Chapter 9).
- **Glimm limits are trajectories** (`tendsto_glimmApprox_semigroup`, whose Lean form states the
  convergence to one limit independent of `θ`, without naming `S`). There is `δ ≤ δ₀` such that
  for data `u₀` with `u₀ − ū` integrable, `TV(u₀) ≤ δ` and `|u₀ − ū| ≤ δ`, and for every
  equidistributed `θ`, `u_{h,θ}(t) → S_t u₀` in `L¹_loc` for every `t ≥ 0` as `h → 0`, along the
  whole family; in particular the limit does not depend on `θ`. Route: for `δ` small, `u(t)` is a
  datum of FiniteVolumeSchemesAndHyperbolicSystems §9.3, hence in `D`, since `TV(u(t)) ≤ CTV(u₀)`
  and `∫ |u(t) − u₀| ≤ CTV(u₀)t` (§5.5); by §§6.1, 7.1 and 7.2 every limit is a weak solution with
  Lax's condition at jumps and bounded variation along curves, with any `β < τ/h` (§7.2),
  so it is the trajectory of `S` by the first bullet; compactness (§5.5)
  gives convergence of the whole family.
- So for almost every `θ` (§6.2) the Glimm scheme converges to the semigroup.

**Checks.**
- `m = 1`: the limit is the entropy solution of HamiltonJacobiAndConservationLaws §6.4, as the
  `m = 1` Check of FiniteVolumeSchemesAndHyperbolicSystems §9.4 states for `S`.
- Linear systems: the limit translates the characteristic components, as `S` does.
- Negative control (equidistribution): for Burgers' equation with `θ_n = 0.9`, the negative control
  of §6.1 gives a limit that is not a weak solution, so not a trajectory of `S`.

*Needs:* §§5.5, 6.1, 6.2, 7.1, 7.2; FiniteVolumeSchemesAndHyperbolicSystems §§9.3–9.4;
HamiltonJacobiAndConservationLaws §6.4.

### 7.4 Riemann data and finite speed

- **Finite speed.** The value of `u_{h,θ}` at `(t, x)` depends only on `u₀` on
  `[x − (h/τ)t − 2h, x + (h/τ)t + 2h]`. So two Glimm approximations with data equal on `[a, b]`
  agree on `{(t, x) : a + (h/τ)t + 2h ≤ x ≤ b − (h/τ)t − 2h}`.
- **Riemann data** (`tendsto_glimmApprox_riemann`). There is a neighbourhood `V` of `ū` such that
  for `u_L, u_R ∈ V` and every equidistributed `θ`, the Glimm approximations with datum
  `riemannData u_L u_R` converge in `L¹_loc` to `W(x/t)`, the Riemann fan of
  FiniteVolumeSchemesAndHyperbolicSystems §8.5. Route: `riemannData u_L u_R` agrees on `[−L, L]`
  with the datum `R_L` equal to `ū` outside `[−L, L]`, which has small variation and `R_L − ū`
  integrable. For `t < L/(2Λ)`, `S_t R_L` is the function made of `W(x/t)` and the two Riemann fans
  at `±L`, by the first bullet of §7.3 (with any `β < 1/Λ`), and by §7.3 the
  approximations of `R_L` converge to it. By finite speed the approximations of
  `riemannData u_L u_R` and of `R_L` agree on `|x| ≤ L − (h/τ)t − 2h`; letting `L → ∞` gives the
  limit on every compact set.

**Checks.**
- Burgers' equation with `u_L = 1/10`, `u_R = 0`: the limit is the shock with speed `1/20`.
- `u_L = u_R`: the limit is the constant.
- Negative control (size): the theorem needs `u_L, u_R` near `ū`; for the p-system with `γ = 3`,
  `κ = 1/3`, `v_L = v_R = 1` and `u_R − u_L ≥ 2`, there is no Riemann fan at all (§2.2).

*Needs:* §§2.2, 5.3, 7.3; FiniteVolumeSchemesAndHyperbolicSystems §§8.1, 8.5, 9.4.

### Dependencies

Layers 2, 5 and 6; FiniteVolumeSchemesAndHyperbolicSystems §§8.1, 8.5, 9.3–9.4 and the definitions
of its Layer 9; HamiltonJacobiAndConservationLaws §6.4.

## Layer 8: fields that are not genuinely nonlinear

In this layer `n = 1` and the system is strictly hyperbolic on `U` with a smooth flux; genuine
nonlinearity or linear degeneracy is not assumed.

### 8.1 Liu's entropy condition

Let `ε ↦ H(ε)`, `ε ∈ [ε₋, ε₊] ∋ 0`, be a `C¹` curve of states with `H(0) = a` and speeds `s(ε)` such
that `f(H(ε)) − f(a) = s(ε)(H(ε) − a)` (a branch of the Hugoniot locus of `a`; for `m = 1` it is
`H(ε) = a + ε` with `s` the chord slope, `chordSlope`). The jump from `a` to `b = H(ε_b)` satisfies
*Liu's condition E* (`SatisfiesLiuE`) if `s(ε) ≥ s(ε_b)` for every `ε` between `0` and `ε_b`.

- **Scalar laws.** For `m = 1` Liu's condition E is Oleinik's condition E of
  HamiltonJacobiAndConservationLaws §6.1, so a piecewise `C¹` weak solution is an entropy solution
  exactly when its jumps satisfy Liu's condition E.
- **Genuinely nonlinear fields.** On a Hugoniot curve of a genuinely nonlinear field
  (FiniteVolumeSchemesAndHyperbolicSystems §8.3), a small jump satisfies Liu's condition E exactly
  when it is a Lax shock (`ε_b < 0`).
- **Entropy inequality** (`entropyDissipation_nonpos_of_liuE`, whose Lean form is the case `m = 1`).
  With `E(ε)` as in §6.3 for a convex
  entropy pair, `E(ε_b) = −∫_0^{ε_b} (s(ε) − s(ε_b)) D²η(H(ε))(H′(ε), H(ε) − a) dε`. So a jump
  satisfying Liu's condition E is admissible for every convex entropy pair when `m = 1`, and for
  every strictly convex one when `|ε_b|` is small, because then `D²η(H)(H′, H − a)` has the sign of
  `ε`. Route: §6.3's formula `E′ = s′ η(a | H)`, integration by parts, and
  `∂_ε η(a | H(ε)) = D²η(H)(H′, H − a)` (Liu 1976; Dafermos, Chapter 8).

**Checks.**
- `f(u) = u³`, `a = 1`: `s(ε) = (f(1 + ε) − 1)/ε = 3 + 3ε + ε²`, decreasing for `ε < −3/2` and
  increasing for `ε > −3/2`. The jump to `b = −1/2` (`ε_b = −3/2`) has `s(ε_b) = 3/4 = min s`, so it
  satisfies Liu's condition E; the jump to `b = −2` (`ε_b = −3`) has `s(ε_b) = 3`, while
  `s(−3/2) = 3/4 < 3`, so it does not.
- Burgers' equation: `s(ε) = a + ε/2`, so condition E holds exactly for `ε_b ≤ 0`, the Lax shocks.
- Negative control (the whole interval): for `f(u) = (u² − 1)(u² − 4)` and the jump from `2` to
  `−2`, the speed is `0`, and Lax's inequalities hold strictly, `f′(2) = 12 > 0 > −12 = f′(−2)`. The
  chord slopes from `2` are `(f(k) − f(2))/(k − 2) = (k² − 1)(k + 2)`, positive for `1 < |k| < 2`,
  so the condition holds near both end states, yet the slope is `−2 < 0` at `k = 0`, so condition E
  fails; a test at the end states alone would miss it.

*Needs:* §6.3; HamiltonJacobiAndConservationLaws §6.1; FiniteVolumeSchemesAndHyperbolicSystems §8.3.

### 8.2 The scalar Riemann problem with a nonconvex flux

Let `m = 1`, `f ∈ C²` and `u_L, u_R ∈ ℝ`. For `u_L < u_R` let `f_∪` be the lower convex envelope of
`f` on `[u_L, u_R]`, and for `u_L > u_R` let `f^∩` be the upper concave envelope of `f` on
`[u_R, u_L]`.

- **Solution by envelopes** (`riemann_nonconvex`). Let `g = f_∪` (or `f^∩`). The function `W` that
  equals `u_L` for `ξ` below the one-sided slope of `g` at `u_L`, `u_R` above the one-sided slope at
  `u_R`, and in between inverts `ξ = g′(u)`, with a jump across each interval where `g` is affine,
  defines the entropy solution `W(x/t)` of the Riemann problem (HamiltonJacobiAndConservationLaws
  §6.1). Its jumps satisfy Liu's condition E, and a jump whose end state touches `f` at an endpoint
  of an affine piece inside the interval moves at the characteristic speed of that state. Route:
  `W(x/t)` is a classical solution where `g′` is strictly increasing (strictly decreasing for
  `f^∩`), the jumps satisfy Rankine–Hugoniot and condition E because `f` lies above the chord of
  `f_∪` (below that of `f^∩`), the piecewise `C¹` bullet of HamiltonJacobiAndConservationLaws §6.1
  glues the pieces, and §6.2 there gives uniqueness (Dafermos, Chapter 9). This covers fluxes whose
  second derivative has finitely many zeros, so that `W` is `C¹` off finitely many points; a general
  `f ∈ C²` is the limit, in `C¹` on every compact interval, of such fluxes (non-affine polynomials),
  their envelopes and slopes converge, and the stability bullet of HamiltonJacobiAndConservationLaws
  §6.4 passes the solutions to the limit.

**Checks.**
- `f(u) = u³`, `u_L = 1`, `u_R = −2`: the tangent from `(1, 1)` to the graph touches it where
  `2c³ − 3c² + 1 = 0`, `c ≠ 1`, that is `c = −1/2`, with slope `3/4 = f′(−1/2)`. So `W = 1` for
  `ξ < 3/4`, a shock from `1` to `−1/2` at speed `3/4`, then the rarefaction `W(ξ) = −√(ξ/3)` for
  `3/4 < ξ < 12`, and `W = −2` for `ξ > 12`.
- A convex flux: `f_∪ = f` and `f^∩` is the chord, which gives the rarefaction and the shock of
  HamiltonJacobiAndConservationLaws §5.4.
- Negative control: the single jump from `1` to `−2` for `f = u³`, with speed `3`, fails condition E
  (§8.1), so it is not the entropy solution.

*Needs:* §8.1; HamiltonJacobiAndConservationLaws §§5.4, 6.1–6.2, 6.4; Mathlib `ConvexOn`,
`ConcaveOn`.

### 8.3 Wave curves and the Riemann problem for fields with a simple inflection

Assume that each field `k` is genuinely nonlinear, linearly degenerate, or has a simple inflection:
the function `g_k = ∇λ_k · r_k` vanishes on a smooth hypersurface `M_k` near `ū` with
`∇g_k · r_k ≠ 0` on `M_k`. A *composite `k`-wave* from `a` to `b` is a function `W` of `ξ` on an
interval, made of finitely many `k`-rarefaction fans and jumps between states of one `k`-Hugoniot
branch, with nondecreasing speeds, each jump satisfying Liu's condition E, and a jump adjacent to a
fan moving at the characteristic speed of the common state.

- **Wave curves.** Each `a` near `ū` has, for each `k`, a curve
  `ε ↦ T_k(ε, a)`, `C¹` in `(ε, a)` with `T_k(0, a) = a` and derivative `r_k(a)` at `ε = 0`, such
  that `a` and `T_k(ε, a)` are joined by a composite `k`-wave. Route: along the integral curve of
  `r_k` through `a` the problem reduces approximately to the scalar construction of §8.2 for the
  reduced flux, and Liu's construction carries it out on the Hugoniot branches; the jumps are
  located by Liu's condition E, and near `M_k` a composite wave has at most two pieces (Liu 1975;
  Dafermos, Chapter 9).
- **The Riemann problem.** For `u_L, u_R` near `ū` there is a Riemann solution made of composite
  waves of the families `1, …, m`, separated by constant states, and it is unique among such
  solutions with small strengths. Route: as in FiniteVolumeSchemesAndHyperbolicSystems §8.5, by the
  inverse function theorem for the composite of the wave curves (Liu 1975).

**Checks.**
- Genuinely nonlinear fields: the composite waves are single shocks or fans, and `T_k` is the wave
  curve of FiniteVolumeSchemesAndHyperbolicSystems §8.4.
- `m = 1`, `f = u³`, `ū = 0`: `M = {0}`, and the composite waves are those of §8.2; the Check there
  is a composite wave with two pieces.
- Negative control (condition E): for `f = u³` and small `ε > 0`, the single jump from `ε` to `−2ε`
  with speed `3ε²` satisfies Rankine–Hugoniot and fails Liu's condition E (the Check of §8.1 scaled
  by `ε`); the composite wave is the shock from `ε` to `−ε/2` with speed `3ε²/4` followed by a fan.

*Needs:* §§8.1, 8.2; FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.5.

### Dependencies

Layer 6; HamiltonJacobiAndConservationLaws §§5.4, 6.1–6.2, 6.4;
FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.5.

## Layer 9: vanishing viscosity

In this layer `n = 1`, `A` is smooth on `U` with `A(u)` having real distinct eigenvalues for every
`u` (strictly hyperbolic), `ū ∈ U`, and for `ε > 0` the viscous system is

`u_t + A(u)u_x = εu_xx`.

When `A = Df`, it is `u_t + f(u)_x = εu_xx`. A *viscous solution* (`IsViscousSolution`) on `[0, ∞)`
is a function smooth for `t > 0`, with values in a compact subset of `U` there, solving the system
there, with `u(t) → u₀` in `L¹_loc` as `t → 0⁺`.

### 9.1 The viscous Cauchy problem

- **Local theory and scaling.** `u` is a viscous solution for `ε` exactly when `u(εt, εx)` is one
  for `ε = 1`, with the same total variation of each time slice. For `ε = 1` and bounded data with
  bounded variation and values in a closed ball in `U`, there is a unique viscous solution on
  `[0, T)` for some `T > 0`, smooth for `t > 0`, with `TV(u(t)) ≤ 2TV(u₀)` on `[0, T)`. Route: the
  Duhamel formulation with the heat kernel (PDE §6.3; Tau Ceti `TauCeti.heatKernel`,
  `TauCeti.norm_heatKernel_convolution_le`) and the bound `∫ |∂ₓΓ_t| ≤ C t^{−1/2}` (PDE §6.5) for
  the term `A(u)u_x`, a contraction in a space with the weight `t^{1/2}` on `u_x`, and parabolic
  smoothing.

**Checks.**
- The heat equation (`A = 0`): `u = Γ_{εt} * u₀`, and `TV(u(t)) ≤ TV(u₀)`.
- Viscous Burgers: the profile `½(1 − tanh((x − t/2)/(4ε)))` of HamiltonJacobiAndConservationLaws
  §6.3 is a viscous solution with datum `½(1 − tanh(x/(4ε)))`, which differs from
  `riemannData 1 0` by `4ε∫₀^∞ (1 − tanh y) dy = 4ε log 2` in `L¹`.
- Scaling of distances: the variation is invariant, but
  `∫ |u(εt, εx) − v(εt, εx)| dx = ε⁻¹ ∫ |u(εt, y) − v(εt, y)| dy`.
- Negative control (smoothness of the data): a datum with a jump gives `u_x(t) ≈ t^{−1/2}` near the
  jump for small `t`, so `u_x` is not bounded up to `t = 0`, which is why the contraction uses the
  weight `t^{1/2}`.

*Needs:* PDE §§6.3, 6.5; HamiltonJacobiAndConservationLaws §6.3; Tau Ceti `TauCeti.heatKernel`,
`TauCeti.norm_heatKernel_convolution_le`.

### 9.2 Uniform bounds and stability

- **Bianchini–Bressan estimates** (`viscous_uniform_BV`, whose Lean form omits the time-continuity
  estimate). There are `δ > 0`, `C`, `L` and `L′` such that
  for every `ε > 0` and all data with `TV(u₀) ≤ δ` and values in `B_δ(ū)`, the viscous solution `uᵉ`
  exists for all times, with `TV(uᵉ(t)) ≤ C TV(u₀)`, and for two such data
  `∫ |uᵉ(t) − vᵉ(t)| ≤ L ∫ |u₀ − v₀|` and `∫ |uᵉ(t) − uᵉ(s)| ≤ L′(|t − s| + √ε |√t − √s|)`. Route:
  decompose `u_x` along the travelling-wave profiles of the viscous system, bound the interaction of
  viscous waves of different families and of one family by functionals of Glimm type, and estimate
  the first variation of the solution operator in `L¹` along the same decomposition (Bianchini and
  Bressan 2005, Theorem 1).

**Checks.**
- Scalar laws (`m = 1`, `A = f′`): `TV(uᵉ(t)) ≤ TV(u₀)` and the `L¹` contraction hold with
  `C = L = 1`, by the comparison principle for viscous scalar laws
  (HamiltonJacobiAndConservationLaws §6.3).
- Linear diagonal systems `A = diag(λ₁, …, λ_m)`: the components are
  `(Γ_{εt} * u_{0,k})(x − λ_k t)`, and `∫ |uᵉ_k(t) − u_{0,k}(· − λ_k t)| ≤ 2√(εt/π) TV(u_{0,k})`.
- Negative control (strict hyperbolicity): for `A = [[0, 1], [0, 0]]` and `u₀ = (0, H)` with `H` the
  Heaviside function, `u₂ = Γ_{εt} * H` and `u₁ = −t ∂ₓ(Γ_{εt} * H) = −tΓ_{εt}`, so
  `TV(u₁(t)) = 2tΓ_{εt}(0) = √(t/(πε))`, unbounded as `ε → 0`.

*Needs:* §9.1; FiniteVolumeSchemesAndHyperbolicSystems §8.2; HamiltonJacobiAndConservationLaws §6.3.

### 9.3 The vanishing viscosity limit

- **Convergence** (`tendsto_viscous_semigroup`, whose Lean form gives, for `A = Df`, convergence for
  `t > 0` to a weak solution, without naming `S^v`). With `δ` as in §9.2 there are a closed set
  `D_v` of data containing those of §9.2 and a semigroup `S^v` on `D_v`, Lipschitz in `L¹`, such
  that `uᵉ(t) → S^v_t u₀` in `L¹_loc` as `ε → 0` for every datum of §9.2 and every `t ≥ 0`.
- **Conservation form.** If `A = Df`, the trajectories of `S^v` are weak solutions, admissible for
  every convex entropy pair defined near `ū` (§1.3). If moreover every field is genuinely nonlinear
  or linearly degenerate and `u₀ − ū` is integrable, `S^v_t u₀ = S_t u₀` with `S` the semigroup of
  FiniteVolumeSchemesAndHyperbolicSystems §9.4.

Route: §9.2 and Tau Ceti's `BV` compactness, as in §5.5, give limits along subsequences; the
Lipschitz estimates pass to the limit and identify the limit semigroup by its action on Riemann
data, which is self-similar and determined by the viscous travelling waves; in conservation form the
weak formulation passes to the limit, §1.3 gives admissibility, and the identification with `S`
follows from the first bullet of §7.3 once the limits take values in `D` (as in the route of §7.3)
and satisfy Lax's condition at jumps and have bounded variation along space-like curves
(Bianchini and Bressan 2005).

**Checks.**
- Scalar laws: `S^v` is the entropy semigroup of HamiltonJacobiAndConservationLaws §6.4, as the
  viscous approximation of §6.3 there converges to it.
- Linear systems: `S^v_t` translates the characteristic components.
- Negative control (smallness of the variation): §9.2 is stated for small `TV(u₀)`; for the p-system
  with `γ = 3`, `κ = 1/3` and the Riemann datum `(1, −1)`, `(1, 1)` there is no Riemann fan (§2.2),
  so no self-similar limit with states in `U`.

*Needs:* §§1.3, 5.5, 7.3, 9.2; FiniteVolumeSchemesAndHyperbolicSystems §9.4 and Layer 9; Tau Ceti
`TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le`;
HamiltonJacobiAndConservationLaws §§6.3–6.4.

### Dependencies

Layers 1, 5 and 7; PDE §§6.3, 6.5; FiniteVolumeSchemesAndHyperbolicSystems §§8.2, 9.4 and
Layer 9; HamiltonJacobiAndConservationLaws §§6.3–6.4; Tau Ceti's heat kernel and `BV` compactness.

## Layer 10: hyperbolic–parabolic systems

In this layer `n ≥ 1` and the systems are

`∂ₜU + Σⱼ ∂ⱼFⱼ(U) = Σ_{j,l} ∂ⱼ(B_{jl}(U)∂_lU)`

on `ℝⁿ`, with `Fⱼ`, `B_{jl}` smooth on an open set of states.

### 10.1 Symmetric hyperbolic–parabolic systems

A system in the variables `w`, `A⁰(w)∂ₜw + Σⱼ Aʲ(w)∂ⱼw = Σ_{j,l} ∂ⱼ(B̃_{jl}(w)∂_lw) + g(w, ∂w)`, is
*symmetric hyperbolic–parabolic* if `A⁰` is symmetric positive
definite, every `Aʲ` is symmetric, `B̃_{jl}ᵀ = B̃_{lj}`, `B̃(w, ω) = Σ B̃_{jl}(w)ω_jω_l` is positive
semidefinite for `ω ∈ ℝⁿ`, with a kernel independent of `w` and of `ω ≠ 0`, and `g` is quadratic in
`∂w`.

- **Symmetrization by an entropy.** Let `η` be a
  strictly convex entropy of the hyperbolic part (§1.1) on a convex set, with entropy variables
  `w = ∇η(U)` (§1.2), such that `B̃_{jl}(w) = B_{jl}(U(w)) DU(w)` satisfies `B̃_{jl}ᵀ = B̃_{lj}`,
  with `B̃(w, ω)` positive semidefinite and of constant kernel, and
  `Σ_{j,l} X_j · B̃_{jl}(w)X_l ≥ 0` for all `X₁, …, X_n ∈ ℝᵐ`. Then the system in `w` is symmetric
  hyperbolic–parabolic with `A⁰ = DU(w) = D²η*(w)` and `Aʲ = DFⱼ(U(w))DU(w)`, `g = 0`, and smooth
  solutions satisfy `∂ₜη(U) + Σⱼ ∂ⱼqⱼ(U) = Σ_{j,l} ∂ⱼ(w · B̃_{jl}∂_lw) − Σ_{j,l} ∂ⱼw · B̃_{jl}∂_lw`,
  the last sum being nonnegative pointwise. Route: §1.2 and the chain rule (Shizuta and Kawashima
  1985; Serre, volume 2).

**Checks.**
- The p-system with viscosity in the momentum, `v_t − u_x = 0`, `u_t + p(v)_x = μu_xx`:
  `B = diag(0, μ)`, `w = (−p(v), u)`, `DU(w) = diag(−1/p′(v), 1)`, so `B̃ = diag(0, μ)`, symmetric
  with constant kernel `span (1, 0)`.
- The barotropic Navier–Stokes equations, CompressibleEulerEquations §1.2 with `μΔv + (μ + λ)∇div v`
  added to the momentum equation, `μ > 0`, `2μ + nλ ≥ 0` and, when `n = 1`, `2μ + λ > 0`: in the
  entropy variables `w = (ψ′(ρ) − |v|²/2, v)` of §1.2 the viscous term acts on `w₂ = v`, so
  `B̃(w, ω) = diag(0, μ|ω|²I + (μ + λ)ωωᵀ)`, with eigenvalues `0`, `μ|ω|²` (for `n ≥ 2`) and
  `(2μ + λ)|ω|²` and kernel the first component.
- Negative control (symmetry of `B̃`): `B = [[0, 1], [0, 1]]` for the p-system gives
  `B̃ = [[0, 1], [0, 1]] diag(−1/p′, 1)`, which is not symmetric.

*Needs:* §§1.1, 1.2; CompressibleEulerEquations §1.2.

### 10.2 The Shizuta–Kawashima condition

Consider the constant-coefficient system `A⁰∂ₜw + Σⱼ Aʲ∂ⱼw = Σ_{j,l} B_{jl}∂ⱼ∂_lw` with `A⁰`
symmetric positive definite, `Aʲ` symmetric, `B(ω) = Σ B_{jl}ω_jω_l` symmetric positive
semidefinite, and `A(ω) = Σⱼ Aʲω_j`.

- **Equivalences** (`shizutaKawashima_iff`). The following are equivalent:
  - (SK) for every `ω` in the unit sphere, no eigenvector of `(A⁰)⁻¹A(ω)` lies in the kernel of
    `B(ω)`;
  - there is a smooth map `K` on the unit sphere with `K(−ω) = −K(ω)`, `KA⁰` skew-symmetric, and
    `½(K(ω)A(ω) + (K(ω)A(ω))ᵀ) + B(ω)` positive definite for every `ω`;
  - there is `c > 0` such that every eigenvalue `ν` of `−(A⁰)⁻¹(iA(ξ) + B(ξ))` satisfies
    `Re ν ≤ −c|ξ|²/(1 + |ξ|²)` for `ξ ∈ ℝⁿ`.
- **Linear decay.** Under (SK), for `k ≥ 0` the solution satisfies
  `‖∂ˣᵏw(t)‖_{L²} ≤ C(1 + t)^{−n/4 − k/2}‖w₀‖_{L¹} + Ce^{−ct}‖∂ˣᵏw₀‖_{L²}`.

Route: in Fourier variables the energy `ŵ* A⁰ ŵ` decreases by `ŵ* B(ξ) ŵ`, and the compensating term
`Im(ŵ* K(ξ/|ξ|) A⁰ ŵ)` controls the components in the kernel of `B` (Shizuta and Kawashima 1985).

**Checks.**
- The linearized viscous p-system at `v̄`, `c² = −p′(v̄)`: with `A⁰ = diag(c², 1)`,
  `A¹ = [[0, −c²], [−c², 0]]`, `B = diag(0, μ)`, the kernel `span (1, 0)` contains no eigenvector of
  `[[0, −1], [−c², 0]]`. The eigenvalues solve `ν² + μξ²ν + c²ξ² = 0`: `ν = ±icξ − μξ²/2 + O(|ξ|³)`
  for small `ξ`, and `ν → −c²/μ` and `ν ≈ −μξ²` for large `|ξ|`.
- Negative control: adding a decoupled transport equation `z_t + z_x = 0` puts the eigenvector
  `(0, 0, 1)` in the kernel of `B`, and the eigenvalue `−iξ` has real part `0`.

*Needs:* §10.1; Mathlib `Matrix.PosDef`, `Matrix.IsHermitian`.

### 10.3 Local and global solutions

Let the system be symmetric hyperbolic–parabolic in the variables `w` near a constant state `w̄`,
with the splitting `w = (w₁, w₂)` along the kernel of `B̃` and its complement, such that the
`w₁`-equations are hyperbolic and the `w₂`-equations parabolic: `A⁰` is block diagonal and
`B̃(w, ω)` is positive definite on the second block for `ω ≠ 0`. Let the linearization at `w̄`
satisfy (SK), and let `s ≥ ⌊n/2⌋ + 2`.

- **Local existence.** For data in `w̄ + Hˢ` with values in a
  compact set, there is a unique local solution with `w − w̄ ∈ C([0, T]; Hˢ)` and
  `∂ₓw₂ ∈ L²(0, T; Hˢ)`. Route: the iteration of CompressibleEulerEquations §7.1 for the hyperbolic
  part, coupled to the parabolic estimates for `w₂`, with the Moser estimates of
  CompressibleEulerEquations §4.3.
- **Global small solutions.** There is `δ > 0` such that for
  `‖w₀ − w̄‖_{Hˢ} ≤ δ` the solution is global, with
  `‖w(t) − w̄‖²_{Hˢ} + ∫₀^t (‖∂ₓw₁(τ)‖²_{H^{s−1}} + ‖∂ₓw₂(τ)‖²_{Hˢ}) dτ ≤ C‖w₀ − w̄‖²_{Hˢ}`. If
  moreover `n ≥ 3` and `‖w₀ − w̄‖_{H^{s+1}} + ‖w₀ − w̄‖_{L¹} ≤ δ`, then
  `‖w(t) − w̄‖_{L²} ≤ C(1 + t)^{−n/4}(‖w₀ − w̄‖_{H^{s+1}} + ‖w₀ − w̄‖_{L¹})`.

Route: energy estimates in `Hˢ` with the entropy dissipation of §10.1, the compensating matrix of
§10.2 for the dissipation of `∂ₓw₁`, and a continuation argument; the rate by Duhamel's formula with
§10.2's linear decay (Kawashima 1983; Shizuta and Kawashima 1985).

**Checks.**
- The heat equation (`A = 0`, `B = I`): every solution is global, and
  `‖w(t)‖_{L²} ≤ C t^{−n/4}‖w₀‖_{L¹}`.
- The viscous p-system near `(v̄, 0)`: (SK) holds by the Check of §10.2, so small data in
  `(v̄, 0) + H²` (`n = 1`, `s = 2`) give global solutions.
- Negative control (SK): for the inviscid Burgers equation coupled to the heat equation,
  `u_t + uu_x = 0`, `z_t = z_xx`, (SK) fails, and the datum `u₀ = −δe^{−x²}` blows up at
  `e^{1/2}/(√2δ)` however small `δ` is.

*Needs:* §§10.1, 10.2; CompressibleEulerEquations §§4.1, 4.3, 7.1.

### 10.4 The compressible Navier–Stokes–Fourier system

On `ℝ³`, for density `ρ > 0`, velocity `v` and temperature `θ > 0`:

- `ρ_t + div(ρv) = 0`,
- `(ρv)_t + div(ρv ⊗ v) + ∇p = μΔv + (μ + λ)∇div v`,
- `(ρ(e + |v|²/2))_t + div(ρv(e + |v|²/2) + pv) = κΔθ + div(μ(∇v + ∇vᵀ)v + λ(div v)v)`,

with `p = Rρθ`, `e = c_vθ`, constants `R, c_v > 0`, viscosities `μ > 0`, `2μ + 3λ ≥ 0`, and heat
conductivity `κ > 0`.

- **Matsumura–Nishida** (`exists_global_navierStokesFourier` for existence, with classical
  solutions `IsNSFSolution` and smooth data in every `Hᵏ`). For constants `ρ̄, θ̄ > 0` there is
  `δ > 0` such that data with `‖(ρ₀ − ρ̄, v₀, θ₀ − θ̄)‖_{H³} ≤ δ` have a unique global solution with
  `(ρ − ρ̄, v, θ − θ̄) ∈ C([0, ∞); H³)`; if moreover they are small in `H⁴ ∩ L¹`, the `L²` norm of
  `(ρ − ρ̄, v, θ − θ̄)(t)` is at most `C(1 + t)^{−3/4}`. Route: for classical solutions with
  `ρ, θ > 0` the system is equivalent to `ρ_t + v · ∇ρ + ρ div v = 0`,
  `ρ(v_t + v · ∇v) + ∇p = μΔv + (μ + λ)∇div v`, `ρc_v(θ_t + v · ∇θ) + p div v = κΔθ + Φ(∇v)` with
  `Φ = (μ/2)Σᵢⱼ(∂ᵢvⱼ + ∂ⱼvᵢ)² + λ(div v)²` the viscous dissipation; multiplying the three equations
  by `Rθ/ρ`, `1` and `1/θ` gives, in `w = (ρ, v, θ)`, a symmetric hyperbolic–parabolic system with
  `A⁰ = diag(Rθ/ρ, ρI₃, ρc_v/θ)`, block diagonal along `w₁ = ρ`, `w₂ = (v, θ)`, with `B̃(w, ω)`
  positive definite on the second block for `ω ≠ 0` and `g` quadratic in `∂w`; it satisfies (SK) at
  the constant state, and §10.3 applies with `n = 3`, `s = 3`; its global bullet gives the rate for
  data small in `H⁴ ∩ L¹` (global existence: Matsumura and Nishida 1980).

**Checks.**
- The linearization at `(ρ̄, 0, θ̄)` splits into a vorticity part, `ω_t = (μ/ρ̄)Δω`, and an
  acoustic–thermal part; for the vorticity part `‖ω(t)‖_{L²} ≤ C t^{−3/4}‖ω₀‖_{L¹}`.
- Negative control (heat conduction): with `κ = 0` and `μ = λ = 0` the system is the full Euler
  system of CompressibleEulerEquations §1.3, (SK) fails, and small smooth plane waves, which depend
  on `x₁` only and so are not in `H³(ℝ³)`, blow up (§3.2, Liu's form, for the genuinely nonlinear
  acoustic fields): a control on the mechanism, not a counterexample to the statement.

*Needs:* §10.3; CompressibleEulerEquations §§1.3, 4.1; Tau Ceti `TauCeti.HasWeakLineDerivOn`.

### 10.5 Viscous profiles

A *viscous profile* for a jump from `u_L` to `u_R` with speed `s` is a `C²` function `Φ` with
`Φ(−∞) = u_L`, `Φ(+∞) = u_R` such that `u(t, x) = Φ(x − st)` solves the viscous system.

- **Scalar laws** (`exists_viscousProfile_iff`). For `u_t + f(u)_x = εu_xx` with `f ∈ C¹` and
  `u_L ≠ u_R`, a viscous profile exists exactly when `s` is the Rankine–Hugoniot speed and
  `(f(k) − f(u_L))/(k − u_L) > s` for every `k` strictly between `u_L` and `u_R` (Oleinik's
  condition E, strict); it is unique up to translation. Route: the profile solves
  `εΦ′ = f(Φ) − f(u_L) − s(Φ − u_L)`, which must not vanish between the end states and must have the
  sign of `u_R − u_L` there.
- **The p-system with viscosity in the momentum.** For `v_t − u_x = 0`, `u_t + p(v)_x = μu_xx` with
  `p′ < 0 < p″`, a viscous profile from `(v_L, u_L)` to `(v_R, u_R)` exists exactly when the jump is
  a Lax shock (FiniteVolumeSchemesAndHyperbolicSystems §8.2). Route: integrating once,
  `U = u_L − s(V − v_L)` and `μsV′ = −(p(V) − p(v_L) + s²(V − v_L))`; the right side vanishes at
  `v_L` and `v_R` by Rankine–Hugoniot, the bracket is convex in `V` and so negative between them,
  and `V` moves from `v_L` to `v_R` exactly when `v_R < v_L` for `s < 0` and `v_R > v_L` for
  `s > 0`, the Lax conditions of the two families (§2.2).

**Checks.**
- Burgers' equation, `u_L = 1`, `u_R = 0`, `s = 1/2`: `εΦ′ = (Φ² − Φ)/2`, solved by
  `Φ(y) = ½(1 − tanh(y/(4ε)))`, the profile of HamiltonJacobiAndConservationLaws §6.3.
- `f(u) = u³`, `u_L = 1`, `u_R = −1/2`, `s = 3/4`: condition E holds with equality at `k = −1/2`
  only as `k → u_R`, so the strict condition holds on the open interval and a profile exists; it
  approaches `−1/2` algebraically, since `f(k) − 1 − (3/4)(k − 1)` has a double zero there.
- Negative control: for Burgers' equation, `u_L = 0`, `u_R = 1`:
  `f(Φ) − f(u_L) − s(Φ − u_L) = (Φ² − Φ)/2 < 0` on `(0, 1)`, while `Φ` must increase; there is no
  profile.

*Needs:* §§2.2, 8.1; FiniteVolumeSchemesAndHyperbolicSystems §8.2; HamiltonJacobiAndConservationLaws
§6.3.

### Dependencies

Layers 1, 2 and 8; CompressibleEulerEquations §§1.2, 1.3, 4.1, 4.3, 7.1;
FiniteVolumeSchemesAndHyperbolicSystems §8.2; HamiltonJacobiAndConservationLaws §6.3; Tau Ceti's
weak line derivatives.

## Layer 11: balance laws and relaxation

### 11.1 Global smooth solutions near equilibrium

Consider `∂ₜU + Σⱼ ∂ⱼFⱼ(U) = Q(U)` on `ℝⁿ` with smooth `Fⱼ`, `Q`, a constant state `Ū` with
`Q(Ū) = 0`, and `s ≥ ⌊n/2⌋ + 2`. Assume:

- (Q) in a fixed splitting `U = (u, v) ∈ ℝ^{m−r} × ℝ^r`, `Q(U) = (0, q(U))` with `∂_vq(Ū)`
  invertible;
- (E) a smooth strictly convex entropy `η` of the homogeneous system near `Ū` (§1.1) with
  `(∇η(U) − ∇η(Ū)) · Q(U) ≤ −c|Q(U)|²` for some `c > 0`;
- (SK) no eigenvector of `A(ω) = Σⱼ ω_j DFⱼ(Ū)`, `|ω| = 1`, lies in the kernel of `DQ(Ū)`.

- **Global existence.** There is `δ > 0` such that data with
  `‖U₀ − Ū‖_{Hˢ} ≤ δ` have a unique global solution with `U − Ū ∈ C([0, ∞); Hˢ)` and
  `‖U(t) − Ū‖²_{Hˢ} + ∫₀^∞ (‖Q(U(τ))‖²_{Hˢ} + ‖∂ₓU(τ)‖²_{H^{s−1}}) dτ ≤ C‖U₀ − Ū‖²_{Hˢ}`. Route: the
  system is symmetrized by `D²η` (§1.2), with source `D²η(U)Q(U)` and `F(Ū) = 0`,
  so CompressibleEulerEquations §7.1 gives local solutions and the continuation criterion; (E) gives
  the dissipation of `Q(U)`, the compensating matrix of §10.2 built from (SK) the dissipation of
  `∂ₓU`, and a continuation argument closes the bound (Hanouzet and Natalini 2003 for `n = 1`; Yong
  2004).

**Checks.**
- The Jin–Xin system of §11.2 at an equilibrium `(ū, f(ū))`: `DQ = −ε⁻¹[[0, 0], [−f′(ū), 1]]` has
  kernel `span (1, f′(ū))`, and `[[0, 1], [a, 0]](1, f′(ū)) = (f′(ū), a)` is parallel to
  `(1, f′(ū))` only if `a = f′(ū)²`; so (SK) holds exactly when `a ≠ f′(ū)²`, and together with (E),
  which forces `f′(ū)² ≤ a` (the interlacing of §11.2), it is the strict subcharacteristic condition
  `f′(ū)² < a`.
- The damped p-system of §11.4 satisfies (Q), (E) and (SK).
- Negative control (SK): `u_t + uu_x = 0`, `v_t = −v` satisfies (Q) and (E) with `η = (u² + v²)/2`,
  but the eigenvector `(1, 0)` of `A` lies in the kernel of `DQ = diag(0, −1)`, and Burgers data
  blow up (§3.1).

*Needs:* §§1.1, 1.2, 10.2; CompressibleEulerEquations §7.1.

### 11.2 Relaxation and the subcharacteristic condition

Let `n = 1`. The Jin–Xin relaxation of `u_t + f(u)_x = 0` is

`u_t + v_x = 0`, `v_t + a u_x = (f(u) − v)/ε`,

with `a > 0` and `ε > 0`; its frozen speeds are `±√a` and its equilibrium manifold is `v = f(u)`.

- **Chapman–Enskog.** The expansion `v = f(u) + εv₁ + O(ε²)` gives `v₁ = −(a − f′(u)²)u_x`, and the
  first-order equilibrium equation `u_t + f(u)_x = ε((a − f′(u)²)u_x)_x`, which is parabolic exactly
  under the strict subcharacteristic condition `f′(u)² < a`.
- **Linear stability.** For `f(u) = bu`, the plane waves `e^{iξx + νt}` have
  `εν² + ν + εaξ² + ibξ = 0`, and the root near `0` is `ν = −ibξ − ε(a − b²)ξ² + O(ε²)`; all roots
  have `Re ν ≤ 0` for every `ξ` exactly when `b² ≤ a` (`jinXin_dispersion_re_nonpos_iff`).
- **Entropy and subcharacteristic speeds.** For a relaxation system
  `U_t + F(U)_x = Q(U)/ε` with `U = (u, v) ∈ ℝ^{m−1} × ℝ`, `Q = (0, q)`, `∂_vq < 0`, equilibrium
  manifold `v = h(u)` and a strictly convex entropy `η` with `∇η · Q ≤ 0`, equal to `0` exactly at
  equilibrium, the speeds `μ₁ ≤ … ≤ μ_{m−1}` of the equilibrium system `u_t + G(u)_x = 0`, `G(u)`
  the first `m − 1` components of `F(u, h(u))`, interlace the frozen speeds: `λ_k ≤ μ_k ≤ λ_{k+1}`
  at equilibrium states (Chen, Levermore and Liu 1994).

**Checks.**
- The root of the linear stability bullet: substituting `ν = ν₀ + εν₁`, the order `1` gives
  `ν₀ = −ibξ`, and the order `ε` gives `ν₀² + ν₁ + aξ² = 0`, so `ν₁ = −(a − b²)ξ²`, matching
  Chapman–Enskog.
- Jin–Xin and interlacing: `m = 2`, the frozen speeds `−√a < √a` and the equilibrium speed `f′(u)`,
  and `−√a ≤ f′(u) ≤ √a` is the subcharacteristic condition.
- Negative control: for `b² > a`, the Chapman–Enskog equation `u_t + bu_x = ε(a − b²)u_xx` is a
  backward heat equation, and the plane wave `e^{iξx}` grows like `e^{ε(b² − a)ξ²t}`.

*Needs:* §§1.1, 11.1.

### 11.3 Convergence of the Jin–Xin relaxation

- **Natalini's theorem.** Let `M > 0`, `f` Lipschitz on `[−M, M]` with constant
  `L`, `a > L²`, and data `(u₀, v₀)` with bounded variation whose Riemann invariants
  `z± = v₀ ± √a u₀` take values in `[f(−M) − √aM, f(M) + √aM]` and `[f(M) − √aM, f(−M) + √aM]`
  respectively, a region on which `|u| ≤ M`. Then the solutions `(uᵉ, vᵉ)` exist globally, are
  bounded and of bounded variation uniformly in `ε`, and `uᵉ → u` in `L¹_loc` as `ε → 0`, where `u`
  is the entropy solution of `u_t + f(u)_x = 0` with datum `u₀` (HamiltonJacobiAndConservationLaws
  §6.1). Route: in the Riemann invariants `z± = v ± √a u` the system is
  `z±_t ± √a z±_x = (f(u) − v)/ε`; in the unknowns `z⁺` and `−z⁻` the source of each is
  nondecreasing in the other under the subcharacteristic condition, so the system has a comparison
  principle, an invariant region, the `L¹` contraction and the variation bound, uniformly in `ε`;
  compactness and the Kružkov inequalities in the limit identify `u` (Natalini 1996; Jin and Xin
  1995).

**Checks.**
- Linear `f(u) = bu` with `b² < a`: the limit is `u₀(x − bt)`, and the Chapman–Enskog correction of
  §11.2 gives the `O(√(εt))` smoothing.
- Negative control (subcharacteristic condition): for `f(u) = bu` with `b² > a`, the linear
  stability bullet of §11.2 has a root with positive real part, for small `ξ`
  `ν = −ibξ + ε(b² − a)ξ² + O(ε²)`. In the scaling `ν = ν̃/ε`, `ξ = ξ̃/ε` the equation
  `ν̃² + ν̃ + aξ̃² + ibξ̃ = 0` does not depend on `ε`, so at frequencies `ξ ∼ 1/ε` the growth rate
  `Re ν̃/ε` is unbounded as `ε → 0`, and the solutions for data whose Fourier transform does not
  decay exponentially are not bounded in `ε`.

*Needs:* §11.2; HamiltonJacobiAndConservationLaws §§6.1–6.2; Tau Ceti
`TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le`.

### 11.4 The damped p-system

The system `v_t − u_x = 0`, `u_t + p(v)_x = −αu` with `α > 0` and `p′ < 0` on `(0, ∞)`.

- **Global smooth solutions near rest** (`exists_global_dampedPSystem`, for classical solutions
  `IsDampedPSolution`). For `v̄ > 0` there is
  `δ > 0` such that data with `‖(v₀ − v̄, u₀)‖_{H²} ≤ δ` have a unique global solution with
  `(v − v̄, u) ∈ C([0, ∞); H²)` and `∫₀^∞ (‖u(τ)‖²_{H²} + ‖v_x(τ)‖²_{H¹}) dτ < ∞`. Route: §11.1 with
  `n = 1`, `s = 2`: (Q) with `q = −αu`; (E) with `η = u²/2 + P(v)`, since
  `(∇η(U) − ∇η(Ū)) · Q(U) = −αu² = −|Q(U)|²/α`; (SK) because `(1, 0)`, spanning the kernel of `DQ`,
  is not an eigenvector of `[[0, −1], [p′(v̄), 0]]`.

**Checks.**
- The linearization `v_t − u_x = 0`, `u_t − c²v_x = −αu` gives `ν² + αν + c²ξ² = 0`, with roots
  `ν ≈ −c²ξ²/α` and `ν ≈ −α` for small `ξ`: diffusive behaviour of `v`, the mechanism behind the
  porous-medium asymptotics excluded in Scope and ownership.
- Negative control (damping): with `α = 0` the system is the p-system, and §3.1 gives blow-up from
  compressive small data.

*Needs:* §§2.1, 3.1, 11.1; CompressibleEulerEquations §4.1; Tau Ceti `TauCeti.HasWeakLineDerivOn`.

### Dependencies

Layers 1, 2, 3 and 10; CompressibleEulerEquations §§4.1, 7.1; HamiltonJacobiAndConservationLaws
§§6.1–6.2; Tau Ceti's `BV` compactness and weak line derivatives.

## Downstream consumers

- A roadmap on shock formation in several space dimensions consumes the one-dimensional blow-up
  mechanism of Layer 3 (the Riccati equation along characteristics, Lax's and John's theorems) as
  its plane-symmetric model; CompressibleEulerEquations and CompressibleEulerEquationsPartII leave
  shock formation to such a roadmap.
- A roadmap on reaction–diffusion systems consumes the invariant regions of §2.4, whose Semilinear
  systems bullet is stated for a constant diffusion matrix and a globally Lipschitz reaction term on
  `ℝⁿ` and on the torus.
- A roadmap on compensated compactness and kinetic formulations consumes the entropies of Layer 1,
  the Riemann invariants of §2.1 and Lax's entropies of §2.3, the input of DiPerna's compactness
  argument for systems of two equations.
- Roadmaps on multidimensional shock waves and on the compressible Navier–Stokes equations consume
  the entropy theory of Layer 1, the relative entropy of §1.4, the viscous profiles of §10.5 and the
  hyperbolic–parabolic theory of Layer 10.
- Numerical analysis of systems (relaxation schemes, random choice methods) consumes Layers 5–7 and
  §§11.2–11.3, after FiniteVolumeSchemesAndHyperbolicSystems.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above. It owns: entropy pairs of systems and their compatibility conditions,
the Friedrichs–Lax symmetrization, entropy variables and the Godunov–Mock theorem, entropy solutions
of systems and the admissibility of vanishing viscosity limits, the relative entropy and weak–strong
uniqueness; Riemann invariants, the p-system Riemann problem in the large, entropies of systems of
two equations (the Goursat problem, local strictly convex entropies, Lax's entropies), and the
invariant regions of Chueh, Conley and Smoller; the breakdown theorems of Lax, John and Liu and
global existence for two linearly degenerate fields; Filippov solutions on the line and generalized
characteristics of piecewise smooth solutions and of scalar convex laws, with the decay of periodic
scalar solutions; `C²` wave curves, Glimm's interaction estimate, scheme and functional, the
consistency of the scheme for equidistributed and for almost every sampling sequence, entropy
admissibility of Glimm limits, Lax's condition and bounded variation along space-like curves for
them, uniqueness in the class of the standard Riemann semigroup for every `β > 0`, their
identification with the semigroup, and the scheme for Riemann data;
Liu's condition E, the scalar Riemann problem with a nonconvex flux, and wave curves and the Riemann
problem for fields with a simple inflection; the Bianchini–Bressan theorem with the viscous Cauchy
problem; symmetric hyperbolic–parabolic systems, the Shizuta–Kawashima equivalences and linear
decay, Kawashima's local and global existence, the Matsumura–Nishida theorem and viscous profiles of
scalar laws and of the p-system with viscosity in the momentum; global smooth solutions of balance
laws near equilibrium, the Chapman–Enskog expansion and the subcharacteristic condition of the
Jin–Xin system, the Chen–Levermore–Liu interlacing, Natalini's convergence theorem, and the damped
p-system.

Inputs, not restated:
- FiniteVolumeSchemesAndHyperbolicSystems: weak solutions and Riemann data (§8.1), strict
  hyperbolicity, elementary waves and Riemann fans (§8.2), Hugoniot curves (§8.3), wave curves
  (§8.4), Lax's theorem (§8.5), the entropy flux potential (§7.1), the definitions of Layer 9, the
  existence theorem (§9.3) and the standard Riemann semigroup with its uniqueness clause (§9.4).
- HamiltonJacobiAndConservationLaws: the Lax–Oleinik solution and its one-sided inequality (§5.2),
  Oleinik's entropy solutions (§5.3), the convex Riemann problem (§5.4), Kružkov entropy solutions
  with Oleinik's condition E (§6.1), uniqueness and the `L¹` contraction (§6.2), the viscous
  approximation (§6.3), and the entropy semigroup and its stability in the flux (§6.4).
- CompressibleEulerEquations: the barotropic and full Euler systems (§§1.2–1.3), quasilinear
  symmetric hyperbolic systems (§2.1), the spaces `Hᵏ_Λ` and Moser estimates (§§4.1, 4.3), and local
  well-posedness with the continuation criterion (§7.1).
- PDE: the heat semigroup and Duhamel's formula (§6.3), and heat potentials with kernel estimates
  (§6.5).
- Mathlib and Tau Ceti: the names listed under Exact supplier contracts.

For comparison only: LinearHyperbolicCauchyProblems §§5.3–5.4 (Brenner's theorem and Rauch's `BV`
counterexample) explain why the `BV` theory of Layers 4–9 is one-dimensional; no target here uses
them.

Left to other roadmaps or outside the family:
- the scalar theory of HamiltonJacobiAndConservationLaws, and the Riemann problem near a state,
  front tracking and the standard Riemann semigroup of FiniteVolumeSchemesAndHyperbolicSystems;
- the kinetic formulation of scalar laws, compensated compactness and the large-data theory of
  systems of two equations (a roadmap on compensated compactness and kinetic formulations);
- multidimensional shock waves and their stability, and shock formation in several space dimensions
  (roadmaps on multidimensional shocks and on shock formation);
- Dafermos' theorem on the speeds of generalized characteristics of arbitrary `BV` solutions, which
  needs the fine structure of `BV` functions of two variables (approximate jump points up to an
  `H¹`-null set): GeometricMeasureTheory owns distributional `BV` on open sets (Layers 3–4) and the
  structure theorems for sets of finite perimeter (Layer 5), but not the jump set of a `BV`
  function, and no roadmap on main states it (a roadmap on functions of bounded variation of several
  variables would carry it);
- invariant regions on bounded domains with boundary conditions (the roadmap treating the boundary
  problem);
- decay of solutions of systems (Glimm and Lax's decay of periodic solutions of systems, Dafermos'
  decay of rarefactions for systems of two equations, large-time asymptotics of the semigroup for
  data that are not `ū + L¹`), Oleinik-type uniqueness conditions for systems, and rates of
  convergence of the Glimm scheme and of vanishing viscosity;
- viscous profiles for general viscosity matrices and for the Navier–Stokes equations, their
  stability, diffusion waves and the asymptotics of the damped p-system, and decay rates for balance
  laws and for hyperbolic–parabolic systems in one and two space dimensions;
- global smooth solutions for small data when `m ≥ 3` fields are linearly degenerate (weak linear
  degeneracy, null conditions and reducibility);
- numerical relaxation schemes and random choice methods as numerical methods.

## Exact supplier contracts

### From TauCetiRoadmap.FiniteVolumeSchemesAndHyperbolicSystems

`Suggested.lean` does not import it; it restates verbatim the definitions of §8.1, §8.2 and Layer 9
named below.

- §8.1: `riemannData`, `IsWeakConservationLaw`, consumed in the Conventions and §§1.3, 1.4, 6.1,
  7.4, 8.2, 9.3.
- §8.2: `IsStrictlyHyperbolicOn`, `IsGenuinelyNonlinearOn`, `IsLinearlyDegenerateOn`, `IsLaxShock`,
  `IsContact`, `IsRarefactionFan`, `IsElementaryWave`, `IsRiemannFan`, and fans are weak solutions;
  consumed in the Conventions and §§2.2, 3.2, 4.2, 5.1, 5.3–5.5, 6.1, 6.3, 7.1–7.4, 8.3, 9.2, 9.3,
  10.5.
- §8.3: Hugoniot curves with `H′(0) = r_k(a)` and the Lax condition for `ε < 0`, consumed in §§2.2,
  6.3, 8.1.
- §8.4: wave curves, `C¹` in `(ε, a)`, consumed in §§5.1, 8.3.
- §8.5: Lax's theorem near a state and its ordering of speeds, consumed in §§5.1, 6.3, 7.4, 8.3.
- §7.1, with the opening of its Layer 7: the entropy flux potential `entropyFluxPotential`, consumed
  in §1.2.
- Layer 9: `IsApproxJumpPoint`, `SatisfiesLaxAtJumps`, `HasBVAlongCurves`, consumed in §§7.1, 7.2,
  9.3.
- §9.3: the data of the existence theorem, consumed in §7.3.
- §9.4: the semigroup `S`, its domain `D`, the `L¹` Lipschitz bound and the uniqueness of weak
  solutions with Lax's condition at jumps and bounded variation along `β`-Lipschitz curves, consumed
  in §§7.3, 7.4, 9.3.
- Conventions: the essential variation and its right-continuous representative, consumed in the
  Conventions.

### From TauCetiRoadmap.HamiltonJacobiAndConservationLaws

`Suggested.lean` does not import it; it restates `IsEntropySolution` (§6.1) verbatim.

- §5.2: the minimizers `y(t, x)`, the one-sided inequality, and the one-sided limits of the
  Lax–Oleinik solution, consumed in §4.3.
- §5.3: entropy solutions in the sense of Oleinik and their uniqueness, consumed in §4.3.
- §5.4: the Riemann problem for a uniformly convex flux, consumed in §§4.3, 8.2.
- §6.1: Kružkov entropy solutions `IsEntropySolution`, the entropy-pair bullet and the piecewise
  `C¹` bullet with Oleinik's condition E, consumed in §§1.3, 4.3, 8.1, 8.2, 11.3.
- §6.2: uniqueness and the `L¹` contraction, consumed in §§8.2, 11.3.
- §6.3: the viscous approximation and the viscous Burgers profile, consumed in §§1.3, 9.1–9.3, 10.5.
- §6.4: the entropy semigroup, its one-dimensional bullet and its stability bullet, consumed in
  §§4.3, 7.3, 8.2, 9.3.

### From TauCetiRoadmap.CompressibleEulerEquations

`Suggested.lean` does not import it; it restates verbatim the Sobolev definitions of §4.1 named
below.

- §1.2: the barotropic Euler system in conservative form, consumed in §§1.1, 10.1.
- §1.3: the full Euler system, consumed in §10.4.
- §2.1: `QuasilinearSystem` and the symmetrisation bullet, consumed in §1.2.
- §4.1: the spaces `Hᵏ_Λ`, with `Λ = 0` for `Hᵏ(ℝⁿ)`, and `IsWeakDerivFamily`, `sobolevNormSq`,
  `sobolevNormSqVec`, `IsContinuousIn`, consumed in the Conventions and §§10.3, 10.4, 11.4.
- §4.3: Moser estimates, consumed in §10.3.
- §7.1: `QuasilinearSystem.localWellPosedness` and the continuation criterion
  `QuasilinearSystem.exists_extension_of_lintegral_lt_top`, consumed in §§3.1–3.3, 10.3, 11.1.

### From TauCetiRoadmap.PDE

`Suggested.lean` does not import it.

- §6.3: the heat semigroup and Duhamel's formula, consumed in §§2.4, 9.1.
- §6.5: classical comparison, heat potentials and the kernel estimates, consumed in §§2.4, 9.1.

### From Tau Ceti

At the pinned revision `f98bd9c`; `Suggested.lean` imports the modules named below.

- `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`): the local flow of a
  `C^{n+1}` field, consumed in §§2.1, 5.1.
- `TauCeti.entropyFluxPotential`
  (`TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.lean`), consumed in §1.2.
- `TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le` and
  `TauCeti.lintegral_enorm_comp_add_sub_le_mul_totalVariationOn`
  (`TauCeti/Analysis/BoundedVariation/`): the first consumed in §§5.5, 9.3, 11.3, the second in
  §5.5.
- `TauCeti.HasWeakLineDerivOn` (`TauCeti/Analysis/Sobolev/WeakDeriv/Basic.lean`), consumed in
  §§10.4, 11.4.
- `TauCeti.heatKernel` and `TauCeti.norm_heatKernel_convolution_le`
  (`TauCeti/Analysis/PDE/HeatKernel/`), consumed in §9.1.

### From Mathlib

At the pinned revision `9a422c5`.

- `fderiv`, `ContDiffOn`, `ContDiffAt.isSymmSndFDerivAt`, `HasStrictFDerivAt.to_localInverse`,
  consumed in §§1.1, 1.2, 2.1, 5.1.
- `HasStrictFDerivAt.implicitFunction`, consumed in §2.2.
- `MeasureTheory.tendsto_integral_of_dominated_convergence`,
  `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`,
  `norm_le_gronwallBound_of_norm_deriv_right_le`, consumed in §§1.3, 1.4, 2.4.
- `StrongConvexOn`, consumed in §1.4.
- `ContractingWith.fixedPoint`, `intervalIntegral.integral_hasDerivAt_right`, consumed in §§2.3,
  3.1.
- `Matrix.IsDiag`, `Matrix.PosDef`, `Matrix.IsHermitian`, consumed in §§2.4, 10.2.
- `LipschitzWith`, `BoundedContinuousFunction.arzela_ascoli`, `LowerSemicontinuous`,
  `UpperSemicontinuous`, consumed in §4.1.
- `eVariationOn`, consumed in the Conventions.
- `ProbabilityTheory.strong_law_ae`, `MeasureTheory.Measure.infinitePi`, consumed in §6.2.
- `ConvexOn`, `ConcaveOn`, consumed in §8.2.

## References

Books:
- A. Bressan, *Hyperbolic Systems of Conservation Laws: The One-Dimensional Cauchy Problem*, Oxford
  University Press, 2000.
- C. M. Dafermos, *Hyperbolic Conservation Laws in Continuum Physics*, 4th ed., Springer, 2016.
- A. F. Filippov, *Differential Equations with Discontinuous Righthand Sides*, Kluwer, 1988.
- D. Serre, *Systems of Conservation Laws*, volumes 1 and 2, Cambridge University Press, 1999 and
  2000.
- J. Smoller, *Shock Waves and Reaction–Diffusion Equations*, 2nd ed., Springer, 1994.

Articles:
- S. Bianchini, A. Bressan, *Vanishing viscosity solutions of nonlinear hyperbolic systems*, Ann. of
  Math. 161 (2005).
- G.-Q. Chen, C. D. Levermore, T.-P. Liu, *Hyperbolic conservation laws with stiff relaxation terms
  and entropy*, Comm. Pure Appl. Math. 47 (1994).
- K. N. Chueh, C. C. Conley, J. A. Smoller, *Positively invariant regions for systems of nonlinear
  diffusion equations*, Indiana Univ. Math. J. 26 (1977).
- C. M. Dafermos, *Generalized characteristics and the structure of solutions of hyperbolic
  conservation laws*, Indiana Univ. Math. J. 26 (1977).
- C. M. Dafermos, *The second law of thermodynamics and stability*, Arch. Rational Mech. Anal. 70
  (1979).
- R. J. DiPerna, *Uniqueness of solutions to hyperbolic conservation laws*, Indiana Univ. Math. J.
  28 (1979).
- K. O. Friedrichs, P. D. Lax, *Systems of conservation equations with a convex extension*, Proc.
  Nat. Acad. Sci. U.S.A. 68 (1971).
- J. Glimm, *Solutions in the large for nonlinear hyperbolic systems of equations*, Comm. Pure Appl.
  Math. 18 (1965).
- B. Hanouzet, R. Natalini, *Global existence of smooth solutions for partially dissipative
  hyperbolic systems with a convex entropy*, Arch. Ration. Mech. Anal. 169 (2003).
- S. Jin, Z. Xin, *The relaxation schemes for systems of conservation laws in arbitrary space
  dimensions*, Comm. Pure Appl. Math. 48 (1995).
- F. John, *Formation of singularities in one-dimensional nonlinear wave propagation*, Comm. Pure
  Appl. Math. 27 (1974).
- S. Kawashima, doctoral thesis, Kyoto University, 1983.
- P. D. Lax, *Hyperbolic systems of conservation laws II*, Comm. Pure Appl. Math. 10 (1957).
- P. D. Lax, *Development of singularities of solutions of nonlinear hyperbolic partial differential
  equations*, J. Math. Phys. 5 (1964).
- P. D. Lax, *Shock waves and entropy*, in *Contributions to Nonlinear Functional Analysis*,
  Academic Press, 1971.
- T. Li, Y. Zhou, D. Kong, *Weak linear degeneracy and global classical solutions for general
  quasilinear hyperbolic systems*, Comm. Partial Differential Equations 19 (1994).
- T.-P. Liu, *The Riemann problem for general systems of conservation laws*, J. Differential
  Equations 18 (1975).
- T.-P. Liu, *The entropy condition and the admissibility of shocks*, J. Math. Anal. Appl. 53
  (1976).
- T.-P. Liu, *The deterministic version of the Glimm scheme*, Comm. Math. Phys. 57 (1977).
- T.-P. Liu, *Development of singularities in the nonlinear waves for quasi-linear hyperbolic
  partial differential equations*, J. Differential Equations 33 (1979).
- A. Matsumura, T. Nishida, *The initial value problem for the equations of motion of viscous and
  heat-conductive gases*, J. Math. Kyoto Univ. 20 (1980).
- R. Natalini, *Convergence to equilibrium for the relaxation approximations of conservation laws*,
  Comm. Pure Appl. Math. 49 (1996).
- Y. Shizuta, S. Kawashima, *Systems of equations of hyperbolic–parabolic type with applications to
  the discrete Boltzmann equation*, Hokkaido Math. J. 14 (1985).
- W.-A. Yong, *Entropy and global existence for hyperbolic balance laws*, Arch. Ration. Mech. Anal.
  172 (2004).
