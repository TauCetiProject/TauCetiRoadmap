<!--tauceti-status:v1 {"roadmap":"MarkovDiffusionOperators","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.2 self-adjoint generator and form semigroup P_t; §2.3 Beurling–Deny, positivity, sub-Markov property and Lᵖ extension","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 extended algebra and full/compact triples; extending Γ₂ and CD to A; chain rule for Γ₂(ψ(f)); reinforced curvature","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"edd38808ef5778de05648391670050b3b406f3c1494c75941bea24262b4c740c","roadmap":"MarkovDiffusionOperators","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: MarkovDiffusionOperators

This file documents the status of the MarkovDiffusionOperators roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Γ-calculus on test functions, is done. The closed Dirichlet form of §2.1 is built, but the self-adjoint generator and the Markov semigroup are not, so Layer 2 is partial. `Γ₂` and `CD(ρ, n)` exist on the test algebra `A₀` with their integrated identity, while the extended algebra and full triples have not started. Ergodicity and ESA, the generator-domain calculus, the gradient bounds, every functional inequality and every model are untouched.

### Named results

- **The fundamental identity** — `L(fg) = f Lg + g Lf + 2Γ(f, g)` almost everywhere on `A₀`, derived from integration by parts and the diffusion property; [`DiffusionTriple.L_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple.L_mul).
- **Closability of the Dirichlet form** — the closure of `ℰ(f, g) = ∫ Γ(f, g) dμ` from test functions is a closed form on `L²(μ)`, so `𝒟(ℰ)` with the norm `(ℰ(u, u) + α‖u‖₂²)^{1/2}` is a Hilbert space; [`isClosed_closedDirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DirichletForm.html#TauCeti.DiffusionTriple.isClosed_closedDirichletForm).
- **`A₀` is a form core** — the classes of test functions are dense in `𝒟(ℰ)` for the form norm; [`denseRange_toFormSpace_toL2`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DirichletForm.html#TauCeti.DiffusionTriple.denseRange_toFormSpace_toL2).
- **The integrated `Γ₂` identity** — `∫ Γ₂(f, g) dμ = ∫ Lf Lg dμ` for test functions [BGL, (3.3.8)], which turns `CD(ρ, n)` into `ρ ℰ(f) + ‖Lf‖₂²/n ≤ ‖Lf‖₂²` ([`CD.integral_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/CurvatureDimension.html#TauCeti.DiffusionTriple.CD.integral_le)); [`integral_Γ₂`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/CurvatureDimension.html#TauCeti.DiffusionTriple.integral_Γ₂).
- **The product rule for `Γ₂`** — `Γ₂(fg, h) = f Γ₂(g, h) + g Γ₂(f, h) + 2H(h)(f, g)`, with the Hessian `H` a first-order operator in each argument; [`Γ₂_mul_left`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/CurvatureDimension.html#TauCeti.DiffusionTriple.Γ₂_mul_left).

### Notable definitions and infrastructure

- **Diffusion triples** — [`TauCeti.DiffusionTriple`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DiffusionTriple.html#TauCeti.DiffusionTriple) packages the measure, the test algebra, `Γ` and `L` with properties D1–D3, D5, D6 and D8 as fields. Everything else in the roadmap is stated over it.
- **The closed Dirichlet form** — [`closedDirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/DirichletForm.html#TauCeti.DiffusionTriple.closedDirichletForm) is a special case of a general [closure of the form of a semibounded symmetric operator](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Friedrichs/SemiboundedForm.html#LinearPMap.friedrichsClosedForm) (Kato, Theorem VI.1.17), applied to `-L` on test functions. Its domain is characterized as the `L²` limits of `ℰ`-Cauchy sequences of test functions. This is the input for the self-adjoint generator of §2.2.
- **The curvature-dimension condition** — [`DiffusionTriple.CD`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovDiffusion/CurvatureDimension.html#TauCeti.DiffusionTriple.CD) states `Γ₂(f) ≥ ρ Γ(f) + (Lf)²/n` a.e. for `f ∈ A₀`, following the roadmap's convention, and is proved monotone in `ρ` and `n`.

### Roadmap coverage

Layer 1 is done. The roadmap's sanity checks for it, the circle and the two-point chain, do not appear in the evidence. Layer 2 is partial: §2.1 is complete (closure, form core, Hilbert domain, nonnegativity), while §2.2 (the generator as a self-adjoint operator and the semigroup `P_t`) and §2.3 (Beurling–Deny, positivity, sub-Markov, `Lᵖ` extension) have not started. Layer 4 is partial: §4.2's items on `A₀` are proved, namely symmetry and bilinearity of `Γ₂`, the Hessian and product rule, monotonicity of `CD` and the integrated identity with its bound. Still missing there are all of §4.1 (the extended algebra, full, compact and complete triples), the extension of `Γ₂` and `CD` to the extended algebra, the chain rule for `Γ₂(ψ(f))` and the reinforced curvature bound. Layer 3 and Layers 5–11 are untouched.

## The frontier

- **Generator and semigroup (§2.2)** — the closed form now exists. What remains is to take `L` as the nonpositive self-adjoint operator of `ℰ` (UnboundedOperators UO-D06) and `P_t` as the form semigroup shifted by `expShift`, then prove that `P_t` is a symmetric contraction semigroup, the smoothing bound `‖L P_t u‖₂ ≤ ‖u‖₂ / t`, and that `ℰ(P_t u)` is nonincreasing.
- **Beurling–Deny and the sub-Markov property (§2.3)** — normal contractions acting on `𝒟(ℰ)`, positivity and `0 ≤ P_t u ≤ 1`, and the extension of `P_t` to every `Lᵖ`. This needs the semigroup above.
- **The rest of `Γ₂` (§4.2)** — the chain rule for `Γ₂(ψ(f))` can be stated on `A₀` now. The reinforced curvature bound `Γ(Γ(f)) ≤ 4(Γ₂(f) − ρΓ(f))Γ(f)` and the extension of `CD` from `A₀` to `A` wait on the extended algebra of §4.1.
- **Extended algebras and full triples (§4.1)** — hypotheses F1–F9, full, compact and complete triples, and a.e.-invariance and chain rules on `A`. Full triples also need ESA and conservativeness from Layer 3, and through it the generator of §2.2.
- **Checks for Layers 1 and 4** — the circle, the two-point chain, and the `Γ₂` computations on `ℝᵈ`, Ornstein–Uhlenbeck and the circle. These are cheap and exercise the new definitions.
