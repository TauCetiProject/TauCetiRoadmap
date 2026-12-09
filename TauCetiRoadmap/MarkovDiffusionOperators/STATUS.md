<!--tauceti-status:v1 {"roadmap":"MarkovDiffusionOperators","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"close the Dirichlet form, build the self-adjoint generator and the sub-Markov semigroup P_t","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"8b56ded6ac73ee8183ddfa87ed0654fe153a2544227bc9d8ba66084770f18a0c","roadmap":"MarkovDiffusionOperators","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: MarkovDiffusionOperators

This file documents the status of the MarkovDiffusionOperators roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is in place: diffusion triples are defined, and the Γ-calculus on the test algebra `A₀` is proved. Nothing beyond it has started. That includes the closed Dirichlet form, the self-adjoint generator, the Markov semigroup, `Γ₂`, curvature-dimension conditions and every functional inequality.

### Named results

- **The fundamental identity** — `L(fg) = f Lg + g Lf + 2Γ(f, g)` almost everywhere on `A₀`, derived from integration by parts and the diffusion property; [`DiffusionTriple.L_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.L_mul).
- **The chain rule for the generator** — `L ψ(f₁, …, f_k) = Σᵢ ∂ᵢψ(f) Lfᵢ + Σᵢⱼ ∂ᵢ∂ⱼψ(f) Γ(fᵢ, fⱼ)` for smooth `ψ` with `ψ(0) = 0`; [`DiffusionTriple.L_comp`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.L_comp).
- **The Cauchy–Schwarz inequality for the carré du champ** — `Γ(f, g)² ≤ Γ(f) Γ(g)` pointwise; [`DiffusionTriple.Γ_sq_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.Γ_sq_le).
- **The `L²` continuity estimate** — `|∫ Γ(f, g) dμ| ≤ ‖Lf‖₂ ‖g‖₂`, Bakry–Gentil–Ledoux's property D4, proved from the other axioms; [`DiffusionTriple.abs_integral_Γ_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.abs_integral_Γ_le).

### Notable definitions and infrastructure

- **Diffusion triples** — [`TauCeti.DiffusionTriple`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple) packages the measure, the test algebra, `Γ` and `L`, with properties D1–D3, D5, D6 and D8 as fields. Linearity of `L` and its chain rule are theorems, as the roadmap asks. A diffusion property for `φ(f) h` with `φ` not vanishing at the origin ([`Γ_comp_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.Γ_comp_mul)) extends the calculus past the `ψ(0) = 0` restriction.
- **The pre-closure Dirichlet form** — [`DiffusionTriple.dirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.dirichletForm) is the form `∫ Γ(f, g) dμ` on `A₀`, proved symmetric, nonnegative and equal to `-∫ f Lg dμ`. Its closure, the first step of Layer 2, has not been built.

### Roadmap coverage

Layer 1 is done: every item of §1.1 and §1.2 has a matching declaration. The roadmap's worked checks for it (the circle, and the two-point Markov chain that fails to be a diffusion) are not visible in the evidence. Layers 2 through 11 are untouched: the Dirichlet form and semigroup, ergodicity and ESA, extended algebras and `CD(ρ, n)`, the generator-domain calculus, gradient bounds, the Poincaré, log-Sobolev, Bobkov and Brascamp–Lieb inequalities, and all the models.

## The frontier

- **The closed Dirichlet form (§2.1)** — close the form on the image of `A₀` in `Lp ℝ 2 μ`, show `A₀` is a form core and that `𝒟(ℰ)` is a Hilbert space. This needs the closed forms of UnboundedOperators UO-D06.
- **Generator and semigroup (§2.2)** — obtain `L` as the self-adjoint operator of `ℰ` and `P_t` from Tau Ceti's form semigroup, shifted by `expShift`. Then prove that `P_t` is a symmetric contraction semigroup with the `‖L P_t u‖₂ ≤ ‖u‖₂ / t` smoothing bound.
- **Beurling–Deny and the sub-Markov property (§2.3)** — show that normal contractions act on `𝒟(ℰ)`, deduce positivity and `0 ≤ P_t u ≤ 1`, and extend `P_t` to every `Lᵖ`.
- **Layer 1 checks** — the circle computation `L(cos²) = −2 cos 2x`, and the two-point space showing that integration by parts alone does not give a diffusion. Both are cheap and test the axioms.
- **`Γ₂` and `CD(ρ, n)` (§4.2)** — several of the algebraic items here, such as the symmetry of `Γ₂` and monotonicity of `CD`, are statements on test functions. Formally the roadmap orders them after Layer 3.
