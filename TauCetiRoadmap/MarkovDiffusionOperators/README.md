# Roadmap: Markov diffusion operators and the Bakry–Émery Γ-calculus

**Summary.** This roadmap builds the abstract theory of symmetric Markov diffusion operators of Bakry, Gentil and Ledoux [BGL, Chapter 3], together with its first consequences, the Poincaré, logarithmic Sobolev and Gaussian isoperimetric inequalities under a curvature-dimension condition [BGL, §§4.8, 4.9, 5.7, 8.5]. A *diffusion triple* `(E, μ, Γ)` is a σ-finite measure space with an algebra of test functions and a symmetric bilinear *carré du champ* `Γ` obeying the chain rule of first-order calculus. Its generator `L` is defined by integration by parts, `∫ g Lf dμ = −∫ Γ(f, g) dμ`. The Dirichlet form `ℰ(f) = ∫ Γ(f, f) dμ` closes to a self-adjoint operator and a symmetric sub-Markov semigroup `P_t = e^{tL}`. The iterated carré du champ `Γ₂(f) = ½ (L Γ(f) − 2 Γ(f, Lf))` defines the curvature-dimension condition `CD(ρ, n)`: `Γ₂(f) ≥ ρ Γ(f) + (Lf)²/n`.

The headline theorems are:
* on a full triple with `CD(ρ, ∞)`, the strong gradient bound `√Γ(P_t f) ≤ e^{−ρt} P_t √Γ(f)` for every `ρ ∈ ℝ` [BGL, Theorem 3.3.18];
* under `CD(ρ, ∞)`, mass conservation `P_t 1 = 1` on complete ESA triples with an extended algebra, and finiteness of `μ` when moreover the triple is ergodic and `ρ > 0` [BGL, Theorem 3.3.23];
* the extension of `Γ₂` and of the Hessian to the generator domain [BGL, Propositions 3.3.16–3.3.17];
* on a full triple with probability measure under `CD(ρ, n)` with `ρ > 0`, the Poincaré and logarithmic Sobolev inequalities with constant `1/ρ` when `n = ∞`, and with constant `(n−1)/(ρn)` when `1 < n < ∞` [BGL, Proposition 4.8.1, Theorem 4.8.4, Propositions 5.7.1 and 5.7.3, Theorem 5.7.4];
* the local Bobkov inequalities, equivalent to `CD(ρ, ∞)`, and for a probability measure and `ρ > 0` the Bobkov inequality `√ρ I(∫ f dμ) ≤ ∫ √(ρ I²(f) + Γ(f)) dμ`, with `I` the Gaussian isoperimetric profile; for Gibbs measures with `∇²V ≥ ρ > 0` it gives the Gaussian isoperimetric comparison `μ⁺(A) ≥ √ρ I(μ(A))` [BGL, Theorem 8.5.3, Corollaries 8.5.4–8.5.5];
* for every smooth `V` with positive-definite Hessian and `e^{−V}` integrable, the Brascamp–Lieb inequality `Var_{μ_V}(f) ≤ ∫ ⟨(∇²V)⁻¹ ∇f, ∇f⟩ dμ_V`, which improves the Bakry–Émery Poincaré inequality `P(1/ρ)`, by Hörmander's L² method and by the Helffer–Sjöstrand representation [BGL, Theorem 4.9.1].

The theory is instantiated on the circle, Brownian motion on `ℝᵈ`, the Ornstein–Uhlenbeck operator, the round spheres `S^{d−1}`, and the Gibbs probability measures `μ_V ∝ e^{−V} dx` on `ℝᵈ` for every smooth `V` with `e^{−V}` integrable. These instances carry `CD(0, 1)`, `CD(0, d)`, `CD(1, ∞)`, `CD(d−2, d−1)`, and `CD(ρ, ∞)` exactly when `∇²V ≥ ρ`, respectively. By regularization, the Poincaré and logarithmic Sobolev inequalities with constant `1/ρ` extend to every probability measure `h · N(0, ρ⁻¹ I)` with `h` log-concave, possibly vanishing or singular, such as Gaussian measures restricted to convex sets.

The roadmap consumes Tau Ceti's strongly continuous semigroups (the completed OneParameterSemigroups roadmap) and its form-generated semigroups, and closed forms and the Friedrichs extension from OperatorTheory/UnboundedOperators. Elliptic regularity comes from the PDE roadmap; it is needed for the sphere and the Gibbs instances. The roadmap recovers the Euclidean Poincaré inequality of RandomMatrices §2.2 for uniformly convex Gibbs measures, beyond the Gaussian case. Its Ornstein–Uhlenbeck case gives the Gaussian logarithmic Sobolev inequality, a target of RandomMatrices §2.2. It consumes the Gaussian isoperimetric profile of GaussianIsoperimetryAndClusters §1.1, and recovers the Gaussian isoperimetric inequality of that roadmap by the semigroup proof of Bakry and Ledoux. For Gibbs measures, the Bakry–Émery inequalities are also proved by optimal transport in LogConcaveFunctionalInequalities, and the Markov semigroup of `Δ − ∇V·∇` is also built in OptimalTransport §11.9; Scope and ownership says how the objects relate.

Layer 1 sets up diffusion triples and the Γ-calculus on test functions. Layer 2 builds the Dirichlet form, the self-adjoint generator and the Markov semigroup. Layer 3 adds ergodicity, essential self-adjointness (ESA) and conservativeness. Layer 4 introduces the extended algebra, full and compact triples, `Γ₂`, and `CD(ρ, n)`. Layer 5 extends the Γ-calculus to the generator domain. Layer 6 proves the gradient bounds and mass conservation. Layers 7 and 8 prove the Poincaré and logarithmic Sobolev inequalities. Layer 9 builds the models (§9.1) and extends the Poincaré and logarithmic Sobolev inequalities to log-concave perturbations of Gaussian measures, possibly singular (§9.2). Layer 10 proves the Bobkov and Gaussian isoperimetric inequalities under `CD(ρ, ∞)`. Layer 11 proves the Brascamp–Lieb inequality for strictly convex potentials, and from it a quantitative form of Prékopa's theorem.

## Conventions

- **Functions and measures.** `E` is a measurable space and `μ : Measure E` is σ-finite. When `μ` is finite it is a probability measure. Functions are real valued, `E → ℝ`. Equalities and inequalities between functions hold `μ`-almost everywhere (`=ᵐ[μ]`, `≤ᵐ[μ]`), except membership in an algebra, which is literal.
- **Operators on functions.** `Γ : (E → ℝ) → (E → ℝ) → (E → ℝ)` and `L : (E → ℝ) → (E → ℝ)` are total functions. Every hypothesis and conclusion about them is stated on the test algebra `A₀` or the extended algebra `A`; their values elsewhere carry no meaning and are never used. The extensions built in Layers 2 and 5 (the generator on `Lp ℝ 2 μ`, and `Γ`, `Γ₂` and the Hessian on `𝒟(ℰ)` and `𝒟(L)`) are separate objects, written with the same letters by abuse of notation; in Lean they get their own names. Write `Γ(f) = Γ(f, f)`.
- **Algebras.** The test algebra `A₀ : NonUnitalSubalgebra ℝ (E → ℝ)` consists of bounded measurable functions in every `Lᵖ(μ)`, `1 ≤ p < ∞`. It does not contain the constants when `μ` is infinite. The extended algebra `A : Subalgebra ℝ (E → ℝ)` contains `A₀` and the constants.
- **Signs.** `L` is nonpositive: `ℰ(f) = ∫ Γ(f) dμ = −∫ f Lf dμ ≥ 0`. The semigroup is `P_t = e^{tL}`, `t ≥ 0`.
- **Curvature-dimension.** `n : ℝ≥0∞` with `1 ≤ n`. The term `(Lf)²/n` is `(n⁻¹).toReal * (Lf)²`, so `n = ∞` removes it. `CD(ρ, n)` is defined on the test algebra `A₀`. [BGL, Definition 3.3.14] states it on the extended algebra `A`, and [BGL, Remark 3.3.15] explains why the inequality on `A₀` extends to `A`; prove that extension for every diffusion triple equipped with an extended algebra, since it uses only the ideal property, the chain rules and order detection (F1–F6), and not ESA, ergodicity or conservativeness. Never quantify over a separately supplied, unconstrained function class.
- **Inequalities.** The Poincaré inequality `P(C)` is `Var_μ(f) ≤ C ℰ(f)`. The logarithmic Sobolev inequality `LS(C)` is `Ent_μ(f²) ≤ 2C ℰ(f)`. These are the normalizations of Tau Ceti's `MeasureTheory.Measure.PoincareInequality` and `MeasureTheory.Measure.LogSobolevInequality`. Variance is Mathlib's `ProbabilityTheory.variance` and entropy is Tau Ceti's `MeasureTheory.Measure.entropy`.
- **Hilbert space.** The semigroup and generator act on `Lp ℝ 2 μ`. A function `f` in `A₀` and its class in `Lp ℝ 2 μ` are related by `MemLp.toLp`.

## Layer 1: diffusion triples and the Γ-calculus on test functions

### 1.1 Diffusion triples

A **diffusion triple** consists of `μ`, `A₀`, `Γ` and `L`, subject to [BGL, Definitions 3.1.1, 3.1.3, 3.1.8; properties D1–D3, D5, D6 and D8 of §3.4.1, D4 being a theorem of §1.2 and D7, D9 the constructions of Layer 2]:
* `μ` is σ-finite, and a probability measure when finite;
* the σ-algebra is countably generated up to `μ`-null sets;
* elements of `A₀` are measurable, bounded, and in every `Lᵖ(μ)` with `1 ≤ p < ∞`, and `A₀` is dense in each of these `Lᵖ(μ)`;
* `A₀` is stable under `(f₁, …, f_k) ↦ ψ(f₁, …, f_k)` for every smooth `ψ : ℝᵏ → ℝ` with `ψ(0) = 0`;
* there is an exhaustion: an a.e. increasing sequence in `A₀` converging a.e. to `1`;
* `Γ` maps `A₀ × A₀` into `A₀` and is symmetric, bilinear and nonnegative;
* `Γ` satisfies the diffusion property `Γ(ψ(f₁, …, f_k), g) = Σᵢ ∂ᵢψ(f₁, …, f_k) Γ(fᵢ, g)`;
* `L` maps `A₀` into `A₀`, with `∫ g Lf dμ = −∫ Γ(f, g) dμ` and `∫ Lf dμ = 0` for `f, g ∈ A₀`.

`Suggested.lean` gives the structure. The linearity of `L` and the chain rule for `L` are theorems, not fields.

### 1.2 The Γ-calculus on `A₀`

Prove, for `f, g, h ∈ A₀` and smooth `ψ` with `ψ(0) = 0` [BGL, (3.1.1), (3.1.6), (3.1.8)]:
* `L` is linear on `A₀`;
* the fundamental identity `L(fg) = f Lg + g Lf + 2 Γ(f, g)` (`Suggested.lean`: `DiffusionTriple.fundamentalIdentity`);
* the chain rule `L ψ(f₁, …, f_k) = Σᵢ ∂ᵢψ Lfᵢ + Σᵢⱼ ∂ᵢ∂ⱼψ Γ(fᵢ, fⱼ)`;
* the Leibniz rule `Γ(fg, h) = f Γ(g, h) + g Γ(f, h)`;
* the Cauchy–Schwarz inequality `Γ(f, g)² ≤ Γ(f) Γ(g)`;
* the `L²` continuity estimate `|∫ Γ(f, g) dμ| ≤ ‖Lf‖₂ ‖g‖₂` [BGL, D4];
* `∫ Γ(f, g) dμ = −∫ f Lg dμ`, a symmetric bilinear form on `A₀`.

The fundamental identity holds a.e. and needs the diffusion property, but not the density of `A₀`: the defect `F = L(fg) − f Lg − g Lf − 2Γ(f, g)` lies in `A₀`, integration by parts, the diffusion property for `ψ(a, b) = ab` and the symmetry of `Γ` give `∫ h F dμ = 0` for every `h ∈ A₀`, and `h = F` gives `F = 0` a.e. Integration by parts alone, without the diffusion property, does not determine `Γ` pointwise.

**Checks.**
- On the circle `ℝ/2πℤ` with `Γ(f, g) = f'g'` and `L = d²/dx²`: `L(cos²) = −2 cos 2x` and `2 cos·L cos + 2Γ(cos) = −2cos² + 2sin² = −2 cos 2x`.
- Two-point space `{0, 1}` with the Markov chain generator `Lf(x) = f(1−x) − f(x)` and uniform measure: the carré du champ defined by the fundamental identity is `Γ(f) = (f(1) − f(0))²/2`. Then `Γ(f², f) ≠ 2f Γ(f)` for `f = 1_{1}`, so this is not a diffusion triple.

*Needs:* Mathlib `NonUnitalSubalgebra`, `MemLp`, `Lp`, `ContDiff`, `fderiv`.

## Layer 2: the Dirichlet form, the generator and the Markov semigroup

### 2.1 The closed form

The form `ℰ(f, g) = ∫ Γ(f, g) dμ` on the image of `A₀` in `Lp ℝ 2 μ` is nonnegative, symmetric and closable, because `−L` is a nonnegative symmetric operator on that image. Construct its closure, the **Dirichlet form** `ℰ` with domain `𝒟(ℰ)`, as a closed form in the sense of UnboundedOperators UO-D06. Prove that `A₀` is a form core, and that `𝒟(ℰ)` with the norm `(‖f‖₂² + ℰ(f))^{1/2}` is a Hilbert space [BGL, Definition 3.1.8, §3.1.4].

### 2.2 The generator and the semigroup

The **generator** is the nonpositive self-adjoint operator `L = −𝐄 : Lp ℝ 2 μ →ₗ.[ℝ] Lp ℝ 2 μ`, where `𝐄` is the nonnegative self-adjoint operator that UO-D06 associates with `ℰ` (`ℰ(u, v) = ⟪𝐄u, v⟫`; the Friedrichs extension of `−L` on `A₀`). It extends `L` on `A₀`. Its domain is characterized by `u ∈ 𝒟(L)` with `Lu = w` if and only if `u ∈ 𝒟(ℰ)` and `ℰ(u, v) = −⟪w, v⟫` for every `v ∈ A₀` [BGL, §3.1.4].

The semigroup `P_t` is `IsCoercive.formSemigroup` of the coercive form `ℰ + ⟪·,·⟫` on `𝒟(ℰ)`, shifted by `TauCeti.Semigroups.StronglyContinuousSemigroup.expShift` with parameter `−1` (Tau Ceti's convention is `expShift λ = e^{−λt} S(t)`, and the form semigroup is `e^{−t} P_t`). Prove that:
* its generator is `L`;
* it is a symmetric contraction semigroup on `Lp ℝ 2 μ`;
* `P_t u ∈ 𝒟(L)` for `t > 0`, with `‖L P_t u‖₂ ≤ ‖u‖₂ / t`;
* `ℰ(P_t u)` is nonincreasing in `t`.

### 2.3 Positivity and the sub-Markov property

Prove the Beurling–Deny criteria for `ℰ`: normal contractions operate on `𝒟(ℰ)` and do not increase `ℰ`. Deduce that `P_t` is positivity preserving and sub-Markov: `0 ≤ u ≤ 1` implies `0 ≤ P_t u ≤ 1` [BGL, §§1.7, 3.1; FOT, Theorem 1.4.1; Davies, §1.3, Theorems 1.3.2–1.3.3]. Deduce that `P_t` extends to a contraction of every `Lᵖ(μ)`, `1 ≤ p ≤ ∞`. For `1 ≤ p < ∞` this is by density of `L² ∩ Lᵖ`, from Jensen's inequality `|P_t f|ᵖ ≤ P_t(|f|ᵖ)` (positivity and `P_t 1 ≤ 1`) together with `∫ P_t g dμ ≤ ∫ g dμ` for `g ≥ 0` (symmetry against indicators of sets of finite measure, and `P_t 1_B ≤ 1`). On `L^∞`, where `L² ∩ L^∞` is not dense when `μ` is infinite, define `P_t` as the adjoint of its `L¹` contraction: by symmetry it agrees with `P_t` on `L² ∩ L^∞`, it is positive and sub-Markov, and `P_t f_k ↑ P_t f` a.e. when `0 ≤ f_k ↑ f` (monotone convergence). No interpolation theorem is needed.

**Checks.**
- Circle, normalized Haar measure: `P_t cos(kx) = e^{−k²t} cos(kx)` and `ℰ(cos(kx)) = k²/2`.
- On `ℝ` with Lebesgue measure and `A₀ = C_c^∞(ℝ)`, `P_t` is convolution with the heat kernel `(4πt)^{−1/2} e^{−x²/4t}`.

*Needs:* §1.2; UnboundedOperators UO-D06; Tau Ceti `IsCoercive.formSemigroup`, `TauCeti.Semigroups.StronglyContinuousSemigroup.expShift`, `TauCeti.Semigroups.ContractionSemigroup`.

## Layer 3: ergodicity, essential self-adjointness and conservativeness

- **Adjoint.** `u ∈ L²(μ)` is in `𝒟(L*)` if `g ↦ ∫ u Lg dμ` is `L²`-bounded on `A₀`, and then `L*u` is the element of `L²(μ)` with `∫ g L*u dμ = ∫ u Lg dμ` for `g ∈ A₀` [BGL, Definition 3.1.9]: `L*` is the Hilbert adjoint of `L` restricted to `A₀`. The generator satisfies `L ⊆ L*`.
- **Essential self-adjointness (ESA).** `L` restricted to `A₀` is essentially self-adjoint, i.e. `A₀` is a core for the generator [BGL, Definition 3.1.10].
- **Ergodicity.** `Lu = 0` implies that `u` is constant, and zero when `μ` is infinite [BGL, Definition 3.1.11]. Prove that ergodicity is equivalent to: `ℰ(u) = 0` implies `u` constant.
- **Conservativeness.** For some, equivalently every, exhaustion `(u_k)`, `P_t u_k → 1` a.e. for every `t` [BGL, Definition 3.1.12]. When `μ` is finite this says `P_t 1 = 1`. Prove the independence of the exhaustion, and that conservativeness gives `∫ P_t f dμ = ∫ f dμ` for `f ∈ L¹(μ)`.
- **Long-time behaviour** [BGL, Proposition 3.1.13]. Under ergodicity, `P_t f → 0` in `L²(μ)` for every `f ∈ L²(μ)` when `μ` is infinite, and `P_t f → ∫ f dμ` when `μ` is finite and the triple is conservative. Route, without the spectral theorem: `‖P_t f‖₂` is nonincreasing, and symmetry gives `‖P_t f − P_s f‖₂² = ‖P_t f‖₂² + ‖P_s f‖₂² − 2‖P_{(t+s)/2} f‖₂²`, so `P_t f` is Cauchy; its limit `g` is invariant, so `Lg = 0` and `g` is constant by ergodicity, zero when `μ` is infinite, and `∫ g dμ = ∫ f dμ` by conservativeness.
- **Finite measure.** If `μ` is finite and ESA holds, then `1 ∈ 𝒟(L)`, `L1 = 0`, `P_t 1 = 1`, and the triple is conservative.
- **Standard triples.** A standard triple is a diffusion triple that is ergodic and conservative [BGL, Definition 3.1.15]. Conservativeness is nonetheless proved, not assumed, in the models: for a finite measure it follows from ESA (previous item), and Theorem 3.3.23 (Layer 6) proves it for complete ESA diffusion triples with an extended algebra under `CD(ρ, ∞)`, which are not assumed standard.

**Checks.**
- The open interval `(0, 1)` with Lebesgue measure, `A₀ = C_c^∞((0, 1))`, `Γ(f) = f'²`, is a diffusion triple that is not ESA: the Dirichlet and Neumann realizations of `d²/dx²` are two distinct self-adjoint extensions.
- The circle is ESA, ergodic and conservative.

*Needs:* Layer 2.

## Layer 4: extended algebras, full and compact triples, `Γ₂` and `CD(ρ, n)`

### 4.1 Extended algebra, full and compact triples

The **extended algebra** `A` [BGL, Definition 3.3.1; hypotheses F1–F9] is an algebra of measurable functions containing `A₀` and the constants. Require all of the following:
* **Ideal property (F1):** `f h ∈ A₀` whenever `f ∈ A` and `h ∈ A₀`.
* **Order detection (F2):** if `f ∈ A` and `∫ h f dμ ≥ 0` for every nonnegative `h ∈ A₀`, then `f ≥ 0` a.e.
* **Smooth composition (F3):** `A` is stable under smooth functions of several variables.
* **Extended operators (F4–F6):** `L` maps `A` to `A`; `Γ` maps `A × A` to `A` and is given there by `Γ(f, g) = ½(L(fg) − f Lg − g Lf)`; `Γ(f, f) ≥ 0`; and the diffusion and generator chain rules hold on `A`.
* **Integration by parts (F7):** for `f ∈ A` and `g ∈ A₀`, `∫ Γ(f, g) dμ = −∫ g Lf dμ = −∫ f Lg dμ`.
* **Semigroup stability (F8):** for `f ∈ A₀` and `t ≥ 0`, `P_t f` has a representative in `A`.
* **Connexity (F9):** `f ∈ A` and `Γ(f) = 0` imply that `f` is constant [BGL, Definition 3.3.7].

A **full triple** is a standard triple equipped with such an extended algebra and satisfying essential self-adjointness (ESA) for `L` on `A₀` [BGL, Definition 3.3.25]. A **compact triple** is a full triple with `μ` a probability measure, `1 ∈ A₀` and `A = A₀` [BGL, Definition 3.3.26]; ESA is already part of the full-triple hypothesis. A diffusion triple is **complete** if there is a nonnegative exhaustion `(u_k)` in `A₀` with `Γ(u_k) ≤ 1/k` [BGL, Definition 3.3.9]. A diffusion triple is **weakly hypo-elliptic** if every `u ∈ 𝒟(L*)` with `L*u = λu` for some `λ ∈ ℝ` has a representative in `A` [BGL, Definition 3.3.8]. Connexity (F9) and weak hypo-ellipticity refer only to `A`, `Γ`, `L` and the semigroup, so they make sense for a diffusion triple equipped with an extended algebra satisfying F1–F9 that is not yet known to be ESA or ergodic; Layer 5 uses them in that setting.

Prove that `L` and `Γ(u, u)` on `A` depend only on a.e. classes, and the chain rules `Γ(ψ∘g, h) = ψ'(g) Γ(g, h)` and `Γ(f²) = 4f² Γ(f)` on `A`.

### 4.2 `Γ₂` and the curvature-dimension condition

Define `Γ₂(f, g) = ½ (L Γ(f, g) − Γ(f, Lg) − Γ(Lf, g))` on `A` [BGL, Definition 3.3.12]. Define `CD(ρ, n)` on `A₀` as in the Conventions and prove its extension to `A` for every diffusion triple with an extended algebra [BGL, Definition 3.3.14 and Remark 3.3.15]. The results of this subsection assume neither ESA nor ergodicity nor conservativeness, except where stated; Layer 6 uses them on triples not yet known to be full. Prove the following.
* `Γ₂` is symmetric and bilinear.
* The Hessian `H(f)(g, h) = ½ (Γ(g, Γ(f, h)) + Γ(h, Γ(f, g)) − Γ(f, Γ(g, h)))` is a first-order operator in `g` and `h`, and enters the product rule `Γ₂(hf, g) = h Γ₂(f, g) + f Γ₂(h, g) + 2 H(g)(h, f)` [BGL, (3.3.3)–(3.3.4)].
* The chain rule for `Γ₂(ψ(f))`.
* `CD(ρ, n)` is monotone: it implies `CD(ρ', n')` for `ρ' ≤ ρ` and `n' ≥ n`.
* Reinforced curvature: on a diffusion triple with an extended algebra under `CD(ρ, n)`, `Γ(Γ(f)) ≤ 4 (Γ₂(f) − ρ Γ(f)) Γ(f)` on `A` [BGL, (3.3.6)].
* The integrated identity `∫ Γ₂(f) dμ = ∫ (Lf)² dμ` for `f ∈ A₀` [BGL, (3.3.8)] (`Suggested.lean`: `integral_gammaTwo`). Hence `CD(ρ, n)` gives `ρ ℰ(f) + (1/n) ‖Lf‖₂² ≤ ‖Lf‖₂²` on `A₀` (`CD.integral_le`), and by ESA on `𝒟(L)`.

**Checks.**
- On `ℝᵈ` with Lebesgue measure: `Γ₂(f) = ‖∇²f‖²_HS ≥ (Δf)²/d`. So `CD(ρ, n)` holds if and only if `ρ ≤ 0` and `n ≥ d`.
- Ornstein–Uhlenbeck on `ℝ`, `Lf = f'' − x f'`: `Γ₂(f) = f''² + f'²`. This gives `CD(1, ∞)`. For `n < ∞`, `CD(ρ, n)` holds for no `ρ`: at `f ∈ A₀` equal to `x` on `[−R, R]`, it would need `1 ≥ ρ + x²/n` for `|x| < R`, and `R` is arbitrary.
- Circle: `Γ₂(f) = f''² = (Lf)²`, so `CD(0, 1)` holds.

*Needs:* Layer 3.

## Layer 5: the Γ-calculus on the generator domain

- **Weak hypo-ellipticity.** Here the triple is a diffusion triple equipped with an extended algebra `A` satisfying F1–F9 of Layer 4, complete and weakly hypo-elliptic. It is not assumed ESA or ergodic: these are the conclusions. Prove that if `u ∈ 𝒟(ℰ)` and `ℰ(u) = 0`, then `Lu = 0`, so `u ∈ A` by weak hypo-ellipticity, `Γ(u) = 0` by the agreement of `Γ` on `A ∩ 𝒟(ℰ)` (next item, proved independently of this one), and `u` is constant by connexity (F9), hence zero when `μ` is infinite. Deduce that the triple is ergodic [BGL, Proposition 3.3.10]. ESA [BGL, Proposition 3.3.11] needs a separate argument, the cutoff argument of [BGL, Proposition 3.2.1], and is where completeness is used. Since `L` is nonpositive and symmetric on `A₀`, it suffices that `L*u = λu` with `u ∈ L²(μ)` and `λ > 0` forces `u = 0`. Such `u` is in `A` by weak hypo-ellipticity, and `Lu = L*u = λu` by F7 [BGL, Proposition 3.3.5(i)]. Let `(ζ_k)` be the exhaustion of completeness. F7 with `ζ_k² u ∈ A₀` (F1), the Leibniz rule and `2|ζ_k u Γ(u, ζ_k)| ≤ ζ_k² Γ(u) + u² Γ(ζ_k)` give `λ ∫ ζ_k² u² dμ ≤ ∫ u² Γ(ζ_k) dμ ≤ ‖u‖₂²/k`, and monotone convergence gives `u = 0`.
- **`Γ` on the form domain.** Extend `Γ` to `𝒟(ℰ)` as an `L¹(μ)`-valued symmetric bilinear map, with Cauchy–Schwarz, the Leibniz rule on `𝒟(ℰ) ∩ L^∞(μ)` (an algebra, unlike `𝒟(ℰ)`), and agreement with `Γ` on `A ∩ 𝒟(ℰ)` [BGL, §3.1.4, Proposition 3.1.5, Proposition 3.3.5(ii)]; none of this uses ESA. Prove also: if `f ∈ A ∩ 𝒟(ℰ)` and `Lf ∈ L²(μ)`, then `f ∈ 𝒟(L)` [BGL, Proposition 3.3.5(iii)]; and under ESA, `f ∈ A ∩ L²(μ)` with `Lf ∈ L²(μ)` is in `𝒟(L)`, and `f ∈ A ∩ L²(μ)` with `Γ(f) ∈ L¹(μ)` is in `𝒟(ℰ)` [BGL, Proposition 3.3.6], as used in Layer 6.
- **`Γ₂` and the Hessian on the generator domain** [BGL, Proposition 3.3.16]. On a diffusion triple with an extended algebra, satisfying ESA and `CD(ρ, ∞)` for some `ρ ∈ ℝ` (the hypotheses of [BGL]; in particular on a full triple with `CD(ρ, n)`, which implies `CD(ρ, ∞)`):
  * `Γ`, `Γ₂` and the Hessian `H` extend from `A₀` to `𝒟(L)`, as `L¹(μ)` limits along every graph-norm convergent sequence, independently of the sequence;
  * `∫ Γ₂(u) dμ = ‖Lu‖₂²` and `∫ Γ(u) dμ = −⟪Lu, u⟫`;
  * the product rules hold;
  * under `CD(ρ, n)`, `CD(ρ, n)` and the Hessian inequality (3.3.7) extend to `𝒟(L)`.
- **Identification** [BGL, Proposition 3.3.17]. Under the same hypotheses:
  * For `f ∈ A ∩ 𝒟(L)`, the extensions agree with the algebraic `Γ₂` and `H`, and `∫ Γ₂(f) dμ = ∫ (Lf)² dμ`.
  * Symmetric integration by parts `∫ Lk·g dμ = ∫ k·Lg dμ` holds for `k ∈ A ∩ 𝒟(L)` and `g ∈ A ∩ 𝒟(ℰ)` with `Lg ∈ L²`; this item needs neither ESA nor CD, only Proposition 3.3.5(i), (iii) and self-adjointness.
  * Converse: for `f ∈ A ∩ L²(μ)` with `Γ(f), Γ₂(f) ∈ L¹(μ)`, `f ∈ 𝒟(L)`. Prove this for complete full triples with `CD(ρ, n)`, `n ∈ [1, ∞]`. For `n < ∞` completeness is not needed and the proof is short: `(Lf)² ≤ n (Γ₂(f) − ρ Γ(f))` puts `Lf` in `L²(μ)`, so `f ∈ 𝒟(L*)` by F7, and `f ∈ 𝒟(L)` by ESA; the case `n = ∞` is the one with content.

**Checks.**
- Ornstein–Uhlenbeck: `f(x) = x` is in `A ∩ 𝒟(L)` with `Γ₂(f) = 1` and `∫ (Lf)² dγ = ∫ x² dγ = 1`.

*Needs:* Layer 4.

## Layer 6: gradient bounds and mass conservation

On a diffusion triple with an extended algebra `A`, satisfying ESA and `CD(ρ, ∞)` (in particular on a full triple), for every `ρ ∈ ℝ`, `f ∈ A₀` and `t ≥ 0`, prove [BGL, Theorem 3.3.18 and its hypotheses]:
* the strong gradient bound `√Γ(P_t f) ≤ e^{−ρt} P_t(√Γ(f))` [BGL, Theorem 3.3.18], through the interpolation `s ↦ ∫ P_s h · Φ_ε(Γ(P_{t−s} f)) dμ` of [BGL, Lemmas 3.3.20–3.3.21], with `Φ_ε(r) = √(r + ε²) − ε`;
* the weak gradient bound `Γ(P_t f) ≤ e^{−2ρt} P_t(Γ(f))` [BGL, Corollary 3.3.19].

If moreover the triple is complete, it is conservative [BGL, Theorem 3.3.23]. If in addition the triple is ergodic and `ρ > 0`, then `μ` is finite. [BGL, Theorem 3.3.23] states the finiteness without ergodicity, and the authors' errata [BGL-Errata] does not correct it; the Checks give a counterexample. Run the route with test functions `ξ = η²`, `η ∈ A₀`, so that `√Γ(ξ) = 2|η|√Γ(η) ∈ L¹(μ)` also when `μ` is infinite. The triple is not assumed standard here, so conservativeness is a genuine conclusion; it is how the Brownian model of Layer 9 becomes a full triple.

**Checks.**
- On `ℝ`, with `f` smooth and compactly supported, `|∂ₓ P_t f| = |P_t f'| ≤ P_t |f'|`. Equality in the strong bound with `ρ = 0` needs `f'` of constant sign, which no nonzero `f ∈ A₀` has; it holds for bounded nondecreasing `f ∈ A`, for example `f = arctan`.
- Ornstein–Uhlenbeck: `∂ₓ P_t f = e^{−t} P_t f'`, so the strong bound holds with equality at `ρ = 1` for bounded nondecreasing `f ∈ A`, for example `f = arctan`.
- Finiteness needs ergodicity: on `ℝ × ℕ` with `γ ⊗` counting measure and the Ornstein–Uhlenbeck operator on each copy (`A₀` the functions that are `C_c^∞` on finitely many copies and `0` elsewhere, `A` the functions equal to a constant `c` on all but finitely many copies with `F − c` Schwartz on each), the triple is complete, ESA, conservative and `CD(1, ∞)`, F9 holds, but `μ` is infinite; the indicator of one copy is a nonconstant `u ∈ 𝒟(L)` with `Lu = 0`; it is not in `A`, whose elements have the same limit `c` at infinity on every copy, so the triple is connected (F9) but not weakly hypo-elliptic.
- These equality cases are computed from the explicit semigroups, outside the class `A₀` of the theorem; they show that the factor `e^{−ρt}` cannot be improved.

*Needs:* Layer 5.

## Layer 7: Poincaré inequalities and spectral gap under curvature

The **Poincaré inequality** `P(C)` of a diffusion triple with probability measure is `Var_μ(f) ≤ C ℰ(f)` for `f ∈ A₀` [BGL, Definition 4.2.1]. Prove the following.
* `P(C)` on `A₀` is equivalent to `P(C)` on `𝒟(ℰ)`.
* For `C > 0`, `P(C)` is equivalent to the spectral gap `ℰ(u) ≥ C⁻¹ ‖u − ∫u‖₂²` on `𝒟(ℰ)`. If moreover the triple is conservative, for example a full triple (Layer 4), `P(C)` is equivalent to the exponential decay `‖P_t u − ∫ u‖₂ ≤ e^{−t/C} ‖u − ∫ u‖₂` [BGL, Theorem 4.2.5(i)–(ii)]. Prove also that the decay with an `f`-dependent constant, `Var_μ(P_t f) ≤ c(f) e^{−2t/C}`, already implies `P(C)`, through the log-convexity of `t ↦ ‖P_t f‖₂²` [BGL, Theorem 4.2.5(iii), Lemma 4.2.6]. Without conservativeness this fails: on the interval `(0, 1)` of Layer 3, `P(1/π²)` holds but `P_t 1 ≠ 1`.
* For `C > 0`, a full triple with probability measure satisfies `P(C)` if and only if `ℰ(f) ≤ C ‖Lf‖₂²` on `𝒟(L)` [BGL, Proposition 4.8.3]; the direction from `ℰ(f) ≤ C ‖Lf‖₂²` to `P(C)` uses the long-time behaviour of Layer 3.
* Under `CD(ρ, ∞)` with `ρ > 0`, a full triple with probability measure satisfies `P(1/ρ)` [BGL, Proposition 4.8.1].
* Under `CD(ρ, n)` with `ρ > 0` and finite `n > 1`, it satisfies `P((n−1)/(ρn))` [BGL, Theorem 4.8.4]. The case `n = ∞` is Proposition 4.8.1 above.

**Checks.**
- The circle is `CD(0, 1)` and has spectral gap `1`, attained by `cos x`. Curvature `0` gives no bound, and the inequality `P(1)` holds by Fourier series.
- Ornstein–Uhlenbeck with `ρ = 1`: `P(1)` holds with equality for `f(x) = x`, an equality on `𝒟(ℰ)` through the first item (no nonzero `f ∈ A₀` attains it), agreeing with Tau Ceti's `TauCeti.Probability.poincareInequality_stdGaussian`.

*Needs:* Layers 3–5; Mathlib `ProbabilityTheory.variance`.

## Layer 8: entropy and logarithmic Sobolev inequalities under curvature

The **logarithmic Sobolev inequality** `LS(C)` of a diffusion triple with probability measure is `Ent_μ(f²) ≤ 2C ℰ(f)` for `f ∈ A₀` [BGL, Definition 5.1.1], with `Ent_μ` Tau Ceti's `MeasureTheory.Measure.entropy`. Define the Fisher information `I_μ(f) = ∫ Γ(f)/f dμ` for positive `f`. Prove the following.
* `LS(C)` extends from `A₀` to `𝒟(ℰ)`.
* On a conservative triple, `LS(C)` implies `P(C)` [BGL, Proposition 5.1.3, first assertion]: apply `LS(C)`, extended to `𝒟(ℰ)`, to `1 + εg` with `g ∈ A₀`, bounded, so that `Ent_μ((1 + εg)²) = 2ε² Var_μ(g) + O(ε³)` uniformly, and let `ε → 0`; this gives `P(C)` on `A₀`, with no centering of `g` needed. Conservativeness and the finiteness of `μ` give `1 ∈ 𝒟(L)` with `L1 = 0`, hence `1 + εg ∈ 𝒟(ℰ)` and `ℰ(1 + εg) = ε² ℰ(g)`; on the interval `(0, 1)` of Layer 3, `1 ∉ 𝒟(ℰ)`.
* Under `CD(ρ, ∞)` with `ρ > 0`, a full triple with probability measure satisfies `LS(1/ρ)` [BGL, Proposition 5.7.1]. The route is the de Bruijn identity `d/dt Ent_μ(P_t f) = −I_μ(P_t f)` [BGL, Proposition 5.2.2], the Fisher-information decay `I_μ(P_t f) ≤ e^{−2ρt} I_μ(f)`, and convergence `Ent_μ(P_t f) → 0`.
* **A criterion for `LS(C)`** [BGL, Proposition 5.7.3]. Let a full triple with probability measure satisfy `CD(ρ', ∞)` for some `ρ' ∈ ℝ`, and let `C > 0`. If `∫ Γ(f, log f) dμ ≤ C ∫ f Γ₂(log f) dμ` for every `f ∈ A` with `f ≥ c` a.e. for some `c > 0` and `f`, `Γ(f)`, `Lf` essentially bounded, then `LS(C)` holds. Here `log f` means `ψ(f)` with `ψ` smooth and equal to `log` on `[c, ∞)`, and `Γ₂(log f) ∈ L¹(μ)` for such `f` (Propositions 3.3.6(i) and 3.3.17, and the reinforced curvature (3.3.6)), so both integrals are genuine. Route: for `f = c + g` with `c > 0`, `g ∈ A₀` and `f ≥ c`, the functions `P_t f = c + P_t g`, `t ≥ 0`, are in `A` (F8 and conservativeness), with `P_t f ≥ c`, `L P_t f = P_t Lg` bounded and `Γ(P_t f)` bounded by the gradient bounds of Layer 6. Set `Λ(t) = Ent_μ(P_t f)`. Then `Λ' = −I_μ(P_t f)` by de Bruijn's identity, `Λ''(t) = 2 ∫ P_t f Γ₂(log P_t f) dμ`. This identity uses the integration by parts `∫ k Lw dμ = −∫ Γ(k, w) dμ` for bounded `k ∈ A ∩ 𝒟(L)` and `w ∈ A ∩ 𝒟(ℰ)` with `Lw ∈ L¹(μ)` only (here `k = P_t f`, `v = log P_t f` and `w = Γ(v)`: `w ∈ 𝒟(ℰ)` by Proposition 3.3.6(ii), since `Γ₂(v) ∈ L¹` and the reinforced curvature gives `Γ(w) ≤ 4(Γ₂(v) − ρ'Γ(v))Γ(v)`; and `Lw = 2Γ₂(v) + 2Γ(v, Lv) ∈ L¹`, using `Γ(L P_t f) = Γ(P_t Lg) ≤ e^{−2ρ't} ‖Γ(Lg)‖_∞` from Layer 6; only `k ∈ A ∩ 𝒟(ℰ)` bounded is used); prove it by applying F7 to `ζ_j k ∈ A₀`, with `ζ_j ∈ A₀`, `0 ≤ ζ_j ≤ 1`, `ζ_j → 1` a.e. and `ℰ(ζ_j) → 0` (they exist: since `1 ∈ 𝒟(ℰ)`, `ℰ(1) = 0` and `A₀` is a form core, there are `φ_j ∈ A₀` with `φ_j → 1` in `L²(μ)` and `ℰ(φ_j) → 0`; take `ζ_j = ψ(φ_j)` with `ψ` smooth, `ψ(0) = 0`, `ψ(1) = 1`, `0 ≤ ψ ≤ 1` and `|ψ'| ≤ 2`, along a subsequence; a normal contraction such as `0 ∨ φ ∧ 1` would leave `A₀`), and dominated convergence. For the differentiation in `t`, write `Λ'(t) = ∫ log P_t f · P_t Lg dμ`; since `g, Lg, L²g ∈ A₀`, `t ↦ P_t g` and `t ↦ P_t Lg` are `C¹` in `L²(μ)` and `L⁴(μ)`, so `Λ''(t) = ∫ ((P_t Lg)²/P_t f + log P_t f · P_t L²g) dμ`, and two integrations by parts in `𝒟(ℰ)` turn it into the formula above; `I_μ(P_t f) = −Λ'(t)` is continuous on `[0, ∞)`. The hypothesis at `P_t f` gives `Λ'' ≥ −(2/C) Λ'`. Hence `I_μ(P_t f) ≤ e^{−2t/C} I_μ(f)`, and integrating in `t`, with `Ent_μ(P_t f) → 0`, gives `Ent_μ(f) ≤ (C/2) I_μ(f)`. For `h ∈ A₀`, apply this to `f = c + h²`, for which `I_μ(f) ≤ 4 ℰ(h)`, and let `c ↓ 0`.
* Under `CD(ρ, n)` with `ρ > 0` and `1 < n < ∞`, it satisfies `LS((n−1)/(ρn))` [BGL, Theorem 5.7.4], by the criterion above. The integrated inequalities (5.7.7)–(5.7.12) give `∫ e^g Γ₂(g) dμ ≥ (ρn/(n−1)) ∫ e^g Γ(g) dμ`, which is the criterion's inequality for `f = e^g`. [BGL] prove them for `g ∈ A₀` and extend by density; graph-norm convergence does not control `e^{g_k}`, so run (5.7.6)–(5.7.12) directly for `g = log f`, with `f` as in the criterion. Then `g ∈ A` is bounded with `Γ(g) = Γ(f)/f²` and `Lg = Lf/f − Γ(f)/f²` bounded; `e^{ag} ∈ A ∩ 𝒟(L)` (Proposition 3.3.6(i)), so `∫ Γ₂(e^{ag}) dμ = ∫ (L e^{ag})² dμ` (Proposition 3.3.17); `e^{2ag} Γ(g) ∈ 𝒟(ℰ)` by Proposition 3.3.6(ii) and the reinforced curvature (3.3.6), which gives `Γ(Γ(g)) ∈ L¹`; and `CD(ρ, n)` is used pointwise on `A`.

**Checks.**
- Ornstein–Uhlenbeck, `ρ = 1`: `LS(1)` holds with equality for `f = e^{ax/2}`, an equality on `𝒟(ℰ)` through the first item, agreeing with Tau Ceti's sharpness computation `TauCeti.Probability.entropy_exp_half_sq_eq_two_energy_gaussianReal`.
- The round sphere `S²` (`d = 3`, `CD(1, 2)`) gets `LS(1/2)`.

*Needs:* Layers 5–7; Tau Ceti `MeasureTheory.Measure.entropy`.

## Layer 9: models

For each model, specify a concrete extended algebra `A`, prove the extended-algebra properties and ESA required in Layer 4, and compute its curvature-dimension bound. Merely asserting that a model is a full triple is not a target. Then instantiate Layer 6 on it, and Layers 7–8 on the models with a probability measure.

### 9.1 The five models

- **Circle.** `AddCircle (2π)` with normalized Haar measure, `A₀ = A = C^∞(AddCircle (2π))`, `Γ(f) = f'²`, `L = d²/dx²`. A compact triple with `CD(0, 1)`, and `P_t` diagonal on the Fourier basis.
- **Brownian motion on `ℝᵈ`, `d ≥ 1`.** Lebesgue measure, `A₀ = C_c^∞(ℝᵈ)` and `A = C^∞(ℝᵈ)`, `Γ(f) = ‖∇f‖²`, `L = Δ`. It is complete, connected and weakly hypo-elliptic, hence ESA and ergodic by Layer 5, and conservative by Layer 6 (with `CD(0, ∞)`): a full triple with infinite measure, with `CD(ρ, n) ⇔ ρ ≤ 0 ∧ n ≥ d`. `P_t` is convolution with the Gaussian kernel.
- **Ornstein–Uhlenbeck on `ℝᵈ`.** Standard Gaussian measure, `A₀ = C_c^∞(ℝᵈ)` and `A = C^∞(ℝᵈ)`, `L = Δ − x·∇`, `CD(1, ∞)`. The kernel semigroup `Q_t f(x) = ∫ f(e^{−t}x + √(1 − e^{−2t}) y) dγ(y)`, Mehler's formula and the Hermite eigenfunctions are owned by the OrnsteinUhlenbeckSemigroup roadmap (§§1.1, 1.2 and 2.4). The target here is the identification `P_t = Q_t` on `L²(γ)`. Consumed from that roadmap: the semigroup law, the integral formula above (its Mehler form) and the contraction of `L²(γ)` (§1.1), reversibility for `γ` (§1.3) and the backward equation `∂_t Q_t f = Q_t Lf` for `f ∈ C_c^∞(ℝᵈ)` (§2.1). Proved here: `Q_t` is a strongly continuous symmetric semigroup of `L²(γ)` (symmetry by reversibility, strong continuity on `C_c^∞(ℝᵈ)` by dominated convergence, then by density), whose generator extends `L` on `C_c^∞(ℝᵈ)` by the backward equation; and the generator of `P_t` is the closure of `L` on `A₀`, which is self-adjoint by ESA, so the two self-adjoint generators coincide.
- **Round spheres `S^{d−1} ⊂ ℝᵈ`, `d ≥ 2`.** The normalized surface measure (Mathlib `Measure.toSphere` of Lebesgue measure, normalized), `A₀ = A = C^∞(S^{d−1})` (equivalently, restrictions of smooth functions on `ℝᵈ`), and the Laplace–Beltrami operator, defined extrinsically by `Lf = Δ(f ∘ (x ↦ x/‖x‖))` on the sphere, with `f ∘ (x ↦ x/‖x‖)` the 0-homogeneous extension of `f`, so that this layer needs no Riemannian geometry; `Γ` and `Γ₂` are computed directly from this formula. `Γ(f) = ‖∇f‖² − (x·∇f)²` on the sphere, for any smooth extension `f` to `ℝᵈ`. A compact triple with `CD(d − 2, d − 1)`. The spherical harmonics of degree `k` are eigenfunctions with eigenvalue `−k(k + d − 2)`. For `d ≥ 3` this gives the Lichnerowicz gap `d − 1` and `LS(1/(d − 1))`. ESA: restrictions of polynomials of degree at most `m` form finite-dimensional `L`-invariant subspaces whose union is dense in `L²(μ)`, so `A₀` contains eigenvectors of `L` whose linear span is dense, and a symmetric operator whose domain contains such eigenvectors is essentially self-adjoint. Ergodicity: the kernel of the closure is spanned by the constants, since `k(k + d − 2) > 0` for `k ≥ 1`. F8: for `u ∈ 𝒟(L)` with `Lu = w`, the 0-homogeneous extension `ũ` is in `H¹` of the annulus, since `C^∞(S^{d−1})` is a form core and `‖∇ũ‖² = ‖x‖⁻² Γ(u)(x/‖x‖)`, and it satisfies `Δũ = ‖x‖⁻² w̃` weakly on the annulus `{1/2 < ‖x‖ < 2}`, so interior regularity (PDE §5.1) and the `𝒟(Lᵏ)` iteration of the Gibbs item give `P_t f ∈ C^∞(S^{d−1})`.
- **Gibbs measures on `ℝᵈ`.** For `V : ℝᵈ → ℝ` smooth with `∫ e^{−V} dx < ∞`, the probability measure `μ_V = e^{−V} dx / Z`, `A₀ = C_c^∞(ℝᵈ)`, the extended algebra `A = C^∞(ℝᵈ)`, and `L = Δ − ∇V·∇`.
  * `A = C^∞(ℝᵈ)` satisfies F1–F9, and the triple is complete, connected and weakly hypo-elliptic; by Layer 5 it is therefore ESA and ergodic, it is conservative because `μ_V` is finite (Layer 3), hence it is a full triple. Weak hypo-ellipticity: `u ∈ L²(μ_V)` with `L*u = λu` solves `Δu − ∇V·∇u = λu` in the sense of distributions; prove that such `u` is in `H¹_loc`, then interior regularity (PDE §5.1) with the right side `λu`, bootstrapped, makes `u` smooth. F8: for `f ∈ A₀` and `t > 0`, `P_t f ∈ 𝒟(Lᵏ)` for every `k`, since `P_t = (P_{t/k})ᵏ`, `P_s` maps `L²(μ)` into `𝒟(L)` (Layer 2) and commutes with `L` on `𝒟(L)`, and interior regularity applied to `L(L^{k−1} P_t f) = Lᵏ P_t f`, iterated in `k`, gives `P_t f ∈ C^∞(ℝᵈ)`.
  * `Γ₂(f) = ‖∇²f‖²_HS + ⟪∇²V ∇f, ∇f⟫`, so `CD(ρ, ∞)` holds if and only if `∇²V ≥ ρ`.
  * `𝒟(ℰ) ⊆ H¹_loc(ℝᵈ)`, with `Γ(f) = ‖∇f‖²` for the weak gradient: `C_c^∞(ℝᵈ)` is a form core, and on each ball the density of `μ_V` is bounded below, so a sequence of `C_c^∞(ℝᵈ)` converging in `𝒟(ℰ)` converges in `H¹` of the ball. This is the input `h ∈ 𝒟(ℰ) ⊆ H¹_loc` of PDE §5.1 in Layer 11.
  * Bounded Lipschitz functions are in `𝒟(ℰ)` with `Γ(f) = ‖∇f‖²` a.e., with `∇f` given a.e. by Rademacher's theorem: approximate `f` by mollified cutoffs `(χ_R f) * η_δ ∈ C_c^∞(ℝᵈ)`, which converge in `𝒟(ℰ)` because `f` is bounded, `‖∇χ_R‖ ≤ 1/R`, and `μ_V` has a locally bounded density. This is the standing assumption of [BGL, §8.5] in the metric setting, proved here for Gibbs measures.
  * Smooth `f` with `f, ‖∇f‖ ∈ L²(μ_V)`, bounded or not, are in `𝒟(ℰ)` with `Γ(f) = ‖∇f‖²`: the cutoffs `χ_R f ∈ C_c^∞(ℝᵈ)` converge to `f` in `𝒟(ℰ)`, since `‖f ∇χ_R‖₂ ≤ ‖f‖₂/R`. Tau Ceti's `PoincareInequality` quantifies over such `f`, and `LogSobolevInequality` over smooth `f` with `‖∇f‖ ∈ L²(μ_V)` and `f², f² log f²` integrable, a class that the same cutoffs and the lower semicontinuity of `Ent_μ` handle; `A₀ = C_c^∞(ℝᵈ)` is in both classes (Tau Ceti's `MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport` is the Poincaré case), so the triple's `P(C)` and `LS(C)` (Layers 7–8, extended to `𝒟(ℰ)`) are equivalent to Tau Ceti's `μ_V.PoincareInequality C` and `μ_V.LogSobolevInequality C`, Ornstein–Uhlenbeck included.
  * For `ρ > 0`, `μ_V` satisfies `P(1/ρ)` and `LS(1/ρ)` (`Suggested.lean`: `gibbs_poincare` and `gibbs_logSobolev`, on `C_c^∞(ℝᵈ)`), and hence Tau Ceti's `PoincareInequality (1/ρ)` and `LogSobolevInequality (1/ρ)`. LogConcaveFunctionalInequalities (§§2.3–2.4) owns these inequalities and proves them by optimal transport, for bounded `C¹` functions with bounded gradient. Here they are a second proof, by `Γ₂`, as instances of Layers 7–8; the two classes of test functions give equivalent statements through the cutoffs of the previous item.
  * OptimalTransport §11.9 constructs, for `V ∈ C²` with `∇²V ≥ λI`, the Markov semigroup generated by `L` as the dual of the Fokker–Planck flow. The semigroup here is a different construction: the symmetric realization on `L²(μ_V)`, which needs `e^{−V}` integrable and no Hessian bound. The identification of the two, for smooth `V` with `∇²V ≥ λI` and `∫ e^{−V} dx < ∞`, is not a target of this roadmap. By the ESA of the Gibbs triple it reduces to showing that the semigroup of §11.9 acts on `L²(μ_V)` as a strongly continuous symmetric semigroup whose generator extends `L` on `C_c^∞(ℝᵈ)`.

**Checks.**
- `V(x) = ‖x‖²/2` recovers Ornstein–Uhlenbeck.
- `V(x) = x⁴/4 + x²/2` on `ℝ`: `V'' = 3x² + 1 ≥ 1` gives `CD(1, ∞)`, and `P(1)` holds although `μ_V` is not Gaussian.
- `V(x) = (x² − 1)²` on `ℝ`: `V'' ≥ −4`, so `CD(−4, ∞)`. The gradient bound holds with growth `e^{4t}`, and the triple is still full.
- The two-point chain of §1.2 and the interval of Layer 3 are the non-examples.

*Needs:* Layers 5–8; OrnsteinUhlenbeckSemigroup §§1.1, 1.3 and 2.1 (the kernel semigroup); Mathlib `AddCircle.haarAddCircle`, `ProbabilityTheory.stdGaussian`, `Polynomial.hermite`, `MeasureTheory.Measure.toSphere`, `LipschitzWith.ae_differentiableAt`; Tau Ceti `MeasureTheory.Measure.PoincareInequality`, `MeasureTheory.Measure.LogSobolevInequality`; PDE §5.1 (E20).

### 9.2 Log-concave perturbations of Gaussian measures

On `E = EuclideanSpace ℝ (Fin d)`, let `γ_ρ = N(0, ρ⁻¹ I)` with `ρ > 0`, and let `μ = h · γ_ρ` be a probability measure with `h : E → ℝ≥0∞` measurable and `TauCeti.LogConcave h`. Equivalently `μ` has Lebesgue density `e^{−U}` with `U : E → (−∞, +∞]` such that `U − ρ|x|²/2` is convex; the singular case is the point, for instance `μ ∝ 1_D e^{−U}` on a convex set `D` with `U` finite and `ρ`-convex on `D`, and no smoothness and no finiteness outside `D` is assumed. Prove that `μ` satisfies Tau Ceti's `PoincareInequality (1/ρ)` and `LogSobolevInequality (1/ρ)` (`logConcave_mul_gaussian_poincare`, `logConcave_mul_gaussian_logSobolev`). No triple is attached to `μ`: the route reduces to the Gibbs item of §9.1. For finite `U` this is the Bakry–Émery theorem of LogConcaveFunctionalInequalities §§2.3–2.4; the point here is the singular case. Caffarelli's contraction theorem [Caffarelli2000, Theorem 11], which makes the Brenier map from `γ_ρ` to `μ` 1-Lipschitz, gives another proof; it is not the route below.
- Regularize by the Ornstein–Uhlenbeck semigroup of `γ_ρ`, `Q_t h(x) = ∫ h(e^{−t}x + √(1 − e^{−2t}) y) dγ_ρ(y)` (OrnsteinUhlenbeckSemigroup §1.1, rescaled). For `t > 0`, `Q_t h` is log-concave by Prékopa's theorem (`TauCeti.LogConcave.lintegral_prod_right` with `TauCeti.hasPrekopaLeindler_volume E`, after writing `dγ_ρ(y)` with its log-concave density, or directly with `TauCeti.Probability.hasPrekopaLeindler_stdGaussian E` after rescaling), smooth and positive, so `(Q_t h / ∫ Q_t h dγ_ρ) · γ_ρ` is a Gibbs measure `μ_{V_t}` with `V_t` smooth and `∇²V_t ≥ ρ`, and `gibbs_poincare` and `gibbs_logSobolev` apply with constant `1/ρ`.
- `μ_{V_t} → μ` weakly as `t → 0`: by reversibility (OrnsteinUhlenbeckSemigroup §1.3), `∫ g Q_t h dγ_ρ = ∫ (Q_t g) h dγ_ρ → ∫ g h dγ_ρ` for bounded continuous `g`.
- Both inequalities for `f ∈ C_c^∞(E)` pass to the weak limit, since `f²`, `f² log f²` and `‖∇f‖²` are bounded and continuous and `Ent` and the variance are continuous along weakly convergent probability measures for such `f`.
- The class of test functions: prove, for every probability measure `μ` on `E`, that `LogSobolevInequality C` follows from its restriction to `C_c^∞(E)` (`logSobolevInequality_iff_forall_hasCompactSupport`), the log-Sobolev analogue of Tau Ceti's `MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport`, by cutoffs, truncations and the lower semicontinuity of `Ent_μ`. This is measure-agnostic, unlike the Gibbs item, which uses the locally bounded density of `μ_V`.

**Checks.**
- `γ_ρ` restricted to a half-space `{⟨x, u⟩ ≥ 0}`, `|u| = 1`, and normalized: `h = 2·1_{⟨x, u⟩ ≥ 0}` is log-concave, so `PoincareInequality (1/ρ)` holds; for `d = 1` and `f(x) = x`, indeed `Var(x) = (1 − 2/π)/ρ < 1/ρ`.
- `γ_ρ` restricted to a closed ball, or to any convex body `K` of positive volume: `h = γ_ρ(K)⁻¹ 1_K` is log-concave, and both inequalities hold with constant `1/ρ`, uniformly in `K`.
- Convexity of the support is needed: `γ_1` restricted to `[−2, −1] ∪ [1, 2]` and normalized satisfies no Poincaré inequality, since a smooth `f` equal to `−1` on `[−2, −1]` and to `1` on `[1, 2]` has `∫ ‖∇f‖² dμ = 0` and variance `1`.
- For `h = e^{−W}` with `W` convex and smooth, the constant `1/ρ` is the one of the Gibbs item of §9.1 for `V = W + ρ|x|²/2`.

*Needs:* §9.1 (the Gibbs item); OrnsteinUhlenbeckSemigroup §§1.1–1.3 (§1.2 for the smoothness of `Q_t h`); Tau Ceti `TauCeti.LogConcave`, `TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.hasPrekopaLeindler_volume`, `TauCeti.Probability.hasPrekopaLeindler_stdGaussian`, `MeasureTheory.Measure.PoincareInequality`, `MeasureTheory.Measure.LogSobolevInequality`, `MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport`.

## Layer 10: Bobkov and Gaussian isoperimetric inequalities under curvature

Let `I = φ ∘ Φ⁻¹` be the Gaussian isoperimetric profile, where `Φ` and `φ` are the standard normal distribution function and density. It is owned by GaussianIsoperimetryAndClusters §1.1 and implemented in Tau Ceti as `TauCeti.Probability.gaussianIsoperimetricProfile` (zero outside `(0, 1)`), which `Suggested.lean` here uses. It satisfies `I(Φ(x)) = φ(x)`, `I(0) = I(1) = 0`, continuity, strict concavity, symmetry about `1/2` and `I I'' = −1` on `(0, 1)` [BGL, (8.5.7)]. This layer consumes it. For `ρ ∈ ℝ`, `α ≥ 0` and `t ≥ 0`, set `c_α(t) = (1 − e^{−2ρt})/ρ + α e^{−2ρt}` when `ρ ≠ 0` and `c_α(t) = 2t + α` when `ρ = 0`. Prove the following.
* **Local Bobkov inequalities** [BGL, Theorem 8.5.3]. On a full triple, the following are equivalent: `CD(ρ, ∞)`; for some `α ≥ 0`, for every `f = c + g` with `c ∈ ℝ`, `g ∈ A₀` and values in `[0, 1]`, and every `t ≥ 0`, `√(I²(P_t f) + α Γ(P_t f)) ≤ P_t(√(I²(f) + c_α(t) Γ(f)))`; the same for every `α ≥ 0`. These `f` are in `A`, with `P_t f = c + P_t g` by conservativeness. [BGL] state the inequalities for `f ∈ A₀`, but their converse uses `f = ½ + εg`, which is not in `A₀` unless `A₀` contains the constants, and it does not for Brownian motion, Ornstein–Uhlenbeck and the Gibbs triples; the errata [BGL-Errata] does not address this. The direct implication goes through the interpolation of [BGL, Lemma 8.5.6], as in Layer 6, and the converse through a Taylor expansion at `t = 0`, at `f = ½ + εg`, then at order `ε²`: to first order in `t` when `α > 0`, and to second order when `α = 0`, where `c₀(0) = 0` makes the first-order terms cancel identically. Since `(I²)'' = 2(Φ⁻¹)² − 2` is unbounded at `0` and `1` and `√(I² + c v)` is not smooth at `v = 0`, run the interpolation on `f_δ = δ + (1 − 2δ) f ∈ A`, using `P_t f_δ = δ + (1 − 2δ) P_t f` (conservativeness, one of the places where the full-triple hypothesis enters), with `√(I² + c_α Γ)` replaced by `√(I² + c_α Γ + ε)`, and let `δ, ε → 0`. When `μ` is infinite, the regularized integrand tends to a nonzero constant `κ` away from the supports and is not in `L²(μ)`; run the interpolation on its difference with `κ`, which is in `𝒟(ℰ)`, and recover `κ` through `∫ P_s h dμ = ∫ h dμ` (conservativeness again). (Replacing `Γ` by `Γ + ε` instead breaks the monotonicity when `ρα > 1`, since `c_α` then decreases.)
* **Bobkov inequality** [BGL, Corollary 8.5.4]. A full triple with probability measure and `CD(ρ, ∞)`, `ρ > 0`, satisfies `√ρ I(∫ f dμ) ≤ ∫ √(ρ I²(f) + Γ(f)) dμ` for every `f ∈ 𝒟(ℰ)` with values in `[0, 1]`, with `Γ` on `𝒟(ℰ)` from Layer 5. For `f ∈ A₀` it follows from the local inequality with `α = 1/ρ`, for which `c_α(t) = 1/ρ`, and `P_t f → ∫ f dμ` by ergodicity. Prove the extension to `𝒟(ℰ)`: approximate `f` in `𝒟(ℰ)` by `f_k ∈ A₀`, and let `ψ_j` be smooth with `ψ_j(0) = 0`, values in `[0, 1]`, `|ψ_j'| ≤ 1`, converging pointwise to the clamp `v ↦ min(max(v, 0), 1)`. Then `ψ_j ∘ f_k ∈ A₀` has values in `[0, 1]` and `Γ(ψ_j ∘ f_k) ≤ Γ(f_k)`, so the inequality for `ψ_j ∘ f_k` gives `√ρ I(∫ ψ_j ∘ f_k dμ) ≤ ∫ √(ρ I²(ψ_j ∘ f_k) + Γ(f_k)) dμ`. Let `j → ∞`, then `k → ∞`, using `√Γ(f_k) → √Γ(f)` in `L²(μ)` and the continuity of `I`; only an upper bound of the right side is needed.
* **Bobkov implies log-Sobolev** [BGL, §8.5.2]. For `g ∈ A₀` with `∫ g² dμ = 1`, apply the Bobkov inequality to `ε g²`, which has values in `[0, 1]` for `0 < ε ≤ 1/‖g‖∞²`, and let `ε → 0`. The terms of order `ε √(2 log(1/ε))` cancel between the two sides, so the leading asymptotic `I(v) ∼ v √(2 log(1/v))` does not suffice. The argument uses the next-order asymptotic `I(v) + v Φ⁻¹(v) ∼ v / √(2 log(1/v))` as `v → 0`, which follows from the Mills-ratio expansion `1 − Φ(x) = φ(x) x⁻¹ (1 − x⁻² + O(x⁻⁴))`, uniformly over `v = ε g²(x)` with `g` bounded. With `√(a² + b²) ≤ a + b²/(2a)` and `Γ(g²) = 4 g² Γ(g)`, the terms of order `ε / √(2 log(1/ε))` give `ρ Ent_μ(g²) ≤ 2 ℰ(g)`, that is `LS(1/ρ)`. This recovers Proposition 5.7.1 of Layer 8. The argument uses only `A₀`, so it holds on every diffusion triple with probability measure (`Suggested.lean`: `Bobkov.logSobolevInequality`).
* **Gaussian isoperimetry for Gibbs measures** [BGL, (8.5.10)–(8.5.11), Corollary 8.5.5]. Let `V` be smooth on `ℝᵈ` with `∇²V ≥ ρ > 0`, and `μ_V` the Gibbs measure of Layer 9. Bounded Lipschitz functions are in `𝒟(ℰ)` with `Γ(f) = ‖∇f‖²` a.e. (Layer 9), so the Bobkov inequality holds for them with `‖∇f‖²` in place of `Γ(f)`, as in [BGL, §8.5] (`Suggested.lean`: `gibbs_bobkov`). For `V = ‖x‖²/2` the statements below are corollaries of the general ones; GaussianIsoperimetryAndClusters §§8.1–8.3 owns the Gaussian case for arbitrary sets, the enlargement form being its Borell–Sudakov–Tsirelson inequality (§8.1). For every `A ⊆ ℝᵈ` (`Suggested.lean`: `gibbs_isoperimetric` and `gibbs_enlargement`), with `μ_V(A)` the outer measure when `A` is not measurable, as Mathlib's `Measure.real` gives, with `A_r = Metric.thickening r A` and the Minkowski content `μ_V⁺(A) = liminf_{r ↓ 0} (μ_V(A_r) − μ_V(A))/r` (`Suggested.lean` encodes the first item as "for every `c < √ρ I(μ_V(A))`, eventually `c r ≤ μ_V(A_r) − μ_V(A)`"; prove its equivalence with the `ℝ≥0∞`-valued `liminf` encoding of GaussianIsoperimetryAndClusters `gaussian_minkowskiContent_ge`):
  * `√ρ I(μ_V(A)) ≤ μ_V⁺(A)`, from the Bobkov inequality applied to `(1 − d(·, A)/r)₊`, `r ↓ 0`, for nonempty closed `A` (Mathlib's `Metric.infDist x ∅ = 0` makes this function `1` when `A = ∅`; that case is trivial, since `I(0) = 0`);
  * For every `a ∈ ℝ` with `Φ(a) ≤ μ_V(A)` and every `r > 0`, `Φ(a + √ρ r) ≤ μ_V(A_r)`. If `0 < μ_V(A) < 1` and `μ_V(A_r) < 1`, this is equivalent to `Φ⁻¹(μ_V(A_r)) ≥ Φ⁻¹(μ_V(A)) + √ρ r`. The CDF formulation avoids assigning real values to `Φ⁻¹` at 0 and 1; handle the null and full-measure endpoint cases explicitly when deriving the inverse-CDF form. Route: apply the previous item to the closed sets `Ā_s`, the closures of `A_s` for `s > 0` (note `A_0 = Metric.thickening 0 A = ∅`, so the argument starts at `s ↓ 0`, where `Ā_s` decreases to `A` because `A` is closed, hence `μ_V(Ā_s) → μ_V(A)`); since `(Ā_s)_h ⊆ A_{s+h} ⊆ Ā_{s+h}`, the lower right Dini derivative of `s ↦ μ_V(Ā_s)` is at least `√ρ I(μ_V(Ā_s))`, so that of `s ↦ Φ⁻¹(μ_V(Ā_s))` is at least `√ρ` while `0 < μ_V(Ā_s) < 1`. For `s > 0`, `Ā_s = Metric.cthickening s A`, so `s ↦ μ_V(Ā_s)` is positive and right-continuous, and `{s > 0 : μ_V(Ā_s) < 1}` is an interval `(0, s₁)`, on which the argument runs; beyond `s₁` the conclusion is trivial. A nondecreasing function whose lower right Dini derivative is at least `√ρ` everywhere grows at least like `√ρ s`. Conclude with `Ā_{r'} ⊆ A_r` for `r' < r`, `r' ↑ r`, and the continuity of `Φ`.
  * Both items for an arbitrary `A` follow from the closed case applied to the closure `Ā`: `Metric.thickening r A = Metric.thickening r Ā` and `μ_V(A) ≤ μ_V(Ā)`. If `μ_V(A) = μ_V(Ā)`, the statements for `A` are those for `Ā`. If `μ_V(A) < μ_V(Ā)`, then `μ_V(A_r) − μ_V(A) ≥ μ_V(Ā) − μ_V(A) > 0` for every `r > 0`, which gives the first item, and the second follows from `Φ(a) ≤ μ_V(Ā)`.

**Checks.**
- `I(v) = φ(Φ⁻¹(v))` gives `I' = −Φ⁻¹` and `I'' = −1/I` on `(0, 1)`, as in Tau Ceti's `hasDerivAt_deriv_gaussianIsoperimetricProfile`.
- For `α = 1/ρ`, `c_α(t) = (1 − e^{−2ρt})/ρ + e^{−2ρt}/ρ = 1/ρ` for every `t`.
- Standard Gaussian, `V(x) = ‖x‖²/2`, `ρ = 1`: for a unit vector `u`, the half-space `H = {x · u ≤ r}` has `μ(H) = Φ(r)` and `μ⁺(H) = φ(r) = I(Φ(r))`, so the isoperimetric inequality is an equality. The two isoperimetric statements agree with the Minkowski-content and enlargement forms of GaussianIsoperimetryAndClusters, Layer 8.
- `V(x) = x⁴/4 + x²/2` on `ℝ`, `ρ = 1`: for `A = (−∞, a]`, `μ_V⁺(A)` is the density `e^{−V(a)}/Z`, and the inequality says `Φ⁻¹(μ_V((−∞, a]))` grows at least as fast as `a`.

*Needs:* Layers 3, 5, 6, 8, 9; GaussianIsoperimetryAndClusters §1.1 (the profile); Mathlib `Metric.thickening`.

## Layer 11: improved Poincaré inequalities: Brascamp–Lieb, Helffer–Sjöstrand and Hörmander's L² method

Throughout, `V : ℝᵈ → ℝ` is smooth and has positive-definite Hessian at every point, hence is strictly convex; assume `e^{−V}` is integrable. Let `μ_V` be the Gibbs probability measure of Layer 9, with generator `L = Δ − ∇V·∇`. No uniform lower bound `∇²V ≥ ρ > 0` is assumed, except where stated.
* **Brascamp–Lieb inequality** [BGL, Theorem 4.9.1; BrascampLieb, Theorem 4.1] (`Suggested.lean`: `gibbs_brascampLieb`, with the right side a lower integral). For every smooth `f` with `f, ‖∇f‖ ∈ L²(μ_V)`, in particular every `f ∈ C_c^∞(ℝᵈ)`, `Var_{μ_V}(f) ≤ ∫ ⟨(∇²V)⁻¹ ∇f, ∇f⟩ dμ_V`. Consequently `Var_{μ_V}(f) ≤ ∫ ‖∇f‖²/λ_min(x) dμ_V`, with `λ_min(x)` the least eigenvalue of `∇²V(x)` [BGL, (4.9.4)]. Both right sides may be infinite for such `f`, so state them with the lower Lebesgue integral `∫⁻` in `ℝ≥0∞`, not the Bochner integral, whose value would then be `0`. When `∇²V ≥ ρ > 0` this recovers, and improves pointwise, the Bakry–Émery inequality `P(1/ρ)` of Layer 7.
* **Hörmander's L² method.** This is the proof of the Brascamp–Lieb inequality, by the duality method of [Hörmander, Theorem 2.2.1], which is stated there for the `∂̄` operator and is cited for the method; its real case is the Brascamp–Lieb inequality [CorderoErausquin2005, p. 402]. First assume `∇²V ≥ ε > 0`. By Layer 7, `μ_V` satisfies `P(1/ε)`, so for `f ∈ C_c^∞(ℝᵈ)` there is `h ∈ 𝒟(L)` with `−Lh = f − ∫ f dμ_V`. By interior regularity (PDE §5.1), `h` is smooth, and the integrated Bochner identity of Layers 5 and 9, `‖Lh‖₂² = ∫ (‖∇²h‖²_HS + ⟨∇²V ∇h, ∇h⟩) dμ_V`, gives `∫ ⟨∇²V ∇h, ∇h⟩ dμ_V ≤ Var_{μ_V}(f)`. Then `Var_{μ_V}(f) = ∫ ⟨∇f, ∇h⟩ dμ_V`, and the Cauchy–Schwarz inequality for the form `⟨(∇²V)⁻¹·, ·⟩` concludes. For any potential satisfying the standing assumptions but without a uniform positive lower bound, apply this to `V_ε = V + ε‖x‖²/2` and let `ε ↓ 0`, using `(∇²V + ε)⁻¹ ≤ (∇²V)⁻¹` and `μ_{V_ε} → μ_V`. For smooth `f` with `f, ‖∇f‖ ∈ L²(μ_V)`: such `f` is in `𝒟(ℰ)` by the cutoffs `χ_R f`, the same argument applies with `Var_{μ_V}(f) = ℰ(f, h)`, and the limit `ε ↓ 0` uses `μ_{V_ε} ≤ (Z_V / Z_{V_ε}) μ_V` with `Z_W = ∫ e^{−W} dx` and `Z_{V_ε} ↑ Z_V`: dominated convergence for `Var_{μ_{V_ε}}(f) → Var_{μ_V}(f)`, and on the right side only the bound by `(Z_V / Z_{V_ε}) ∫ ⟨(∇²V)⁻¹ ∇f, ∇f⟩ dμ_V`, since that integrand need not be integrable.
* **Helffer–Sjöstrand representation** [Helffer2002, §2.6, (2.6.14); BGL, Lemma 4.9.2, (4.9.2)]. The role of the Witten Laplacian `𝐀` below is already implicit in [HelfferSjostrand], as [Helffer2002, §2.7] notes. On `H = L²(μ_V; ℝᵈ)`, let `L⃗` act componentwise by `L`, and let `M` be multiplication by `∇²V`.
  * Prove the commutation `∇Lf = (L⃗ − M) ∇f` for smooth `f`.
  * The operator `M − L⃗` on `C_c^∞(ℝᵈ; ℝᵈ)` is symmetric and nonnegative. Let `𝐀` be its Friedrichs extension (UO-D06). It is the Witten Laplacian on 1-forms in the ground-state representation, the operator `A_Φ^{(1)} = A_Φ^{(0)} ⊗ Id + Hess Φ` of [Helffer2002, §2.6].
  * Prove the operator monotonicity of Lemma 4.9.2: if `A₁, A₂` are symmetric on a common dense domain with `ε ≤ A₁ ≤ A₂` there, `ε > 0`, then their Friedrichs extensions satisfy `⟨A₂⁻¹u, u⟩ ≤ ⟨A₁⁻¹u, u⟩`. Prove it through the closed forms: `D(q₂) ⊆ D(q₁)`, and `⟨A⁻¹u, u⟩ = sup_{v ∈ D(q)} (2⟨u, v⟩ − q(v))`. The proof in [BGL] uses `D(A₂) ⊆ D(A₁)` for the operator domains, which fails in general: on `L²(0, 1)` with `A₁ = −d²/dx²` (Dirichlet) and `A₂ = A₁ + x^{−3/2}`, the solution `u = x + (4/3)x^{3/2} + ⋯` of `−u'' + x^{−3/2}u = 0`, cut off near `1`, is in `D(A₂)`, but `u'' ∼ x^{−1/2} ∉ L²`.
  * When `∇²V ≥ ρ > 0`, `𝐀 ≥ ρ`. For smooth `f` with `f, ‖∇f‖ ∈ L²(μ_V)`, let `h` solve `−Lh = f − ∫ f dμ_V` as in the Hörmander route. Prove that `∇h ∈ 𝒟(𝐀)` with `𝐀 ∇h = ∇f`. First, `∇h` is in the form domain of `𝐀`: its form energy `∫ (‖∇²h‖²_HS + ⟨∇²V ∇h, ∇h⟩) dμ_V` is finite by the integrated Bochner identity, and the cutoffs `χ_R ∇h` approximate it in the form norm. Second, for every `v ∈ C_c^∞(ℝᵈ; ℝᵈ)` the form of `𝐀` evaluated at `(∇h, v)` equals `⟨∇f, v⟩_H`, by integration by parts and the commutation `∇Lh = (L⃗ − M) ∇h`; since `C_c^∞(ℝᵈ; ℝᵈ)` is a form core, this characterizes `𝐀 ∇h`. Deduce the Helffer–Sjöstrand representation `Cov_{μ_V}(f, g) = ⟨𝐀⁻¹ ∇f, ∇g⟩_H` for smooth `f, g` with `f, g, ‖∇f‖, ‖∇g‖ ∈ L²(μ_V)`.
  * With Lemma 4.9.2 applied to `A₁ = M ≥ ρ` and `A₂ = 𝐀`, this gives a second proof of the Brascamp–Lieb inequality when `∇²V ≥ ρ > 0`. Without a uniform positive lower bound, conclude by the approximation `V + ε‖x‖²/2` of the Hörmander route.
* **A quantitative Prékopa inequality from the Brascamp–Lieb inequality** [BrascampLieb, Theorem 4.2] (`Suggested.lean`: `prekopa_secondOrder`). Prékopa's theorem itself is in Tau Ceti: `TauCeti.LogConcave.lintegral_prod_right`, with `TauCeti.hasPrekopaLeindler_volume`, gives the log-concavity of `t ↦ ∫ e^{−W(t, x)} dx` for every measurable convex `W`, with no smoothness. The target here is the second-order bound that the Brascamp–Lieb inequality adds. Let `W : ℝᵐ × ℝᵈ → ℝ` be smooth and jointly convex, with `∇²_x W(t, x)` positive definite for every `(t, x)`, and assume that for each compact `K ⊆ ℝᵐ` the function `x ↦ sup_{t ∈ K} e^{−W(t,x)}(1 + Σᵢ |∂_{tᵢ}W(t,x)|² + Σᵢ ‖∇_x ∂_{tᵢ}W(t,x)‖² + Σᵢⱼ |∂²_{tᵢtⱼ}W(t,x)|)` is integrable; this hypothesis is part of the target statement and justifies differentiation under the integral to second order. Then `Λ(t) = −log ∫ e^{−W(t, x)} dx` is `C²` and, for every direction `s ∈ ℝᵐ`, `∂²_s Λ(t) ≥ E[∂²_s W − ⟨(∇²_x W)⁻¹ ∇_x ∂_s W, ∇_x ∂_s W⟩] ≥ 0`, with `E` the expectation under the probability measure proportional to `e^{−W(t, ·)}`. The convexity of `Λ` is a corollary, which agrees with Tau Ceti's theorem. Route: `∂²_s Λ = E[∂²_s W] − Var(∂_s W)`. The function `∂_s W(t, ·)` is smooth but not compactly supported; by the integrability hypothesis it and its gradient are in `L²`, so the Brascamp–Lieb inequality, in the form above for smooth `f` with `f, ‖∇f‖ ∈ L²`, bounds `Var(∂_s W)` by `E[⟨(∇²_x W)⁻¹ ∇_x ∂_s W, ∇_x ∂_s W⟩]`. The joint convexity of `W`, through the Schur complement of `∇²_{(t,x)} W`, makes the integrand of the right side nonnegative.

**Checks.**
- Gaussian `N(0, Σ)` with `Σ` positive definite, `V(x) = ⟨Σ⁻¹x, x⟩/2`, `∇²V = Σ⁻¹`: the Brascamp–Lieb inequality reads `Var(f) ≤ ∫ ⟨Σ ∇f, ∇f⟩ dμ`, with equality for every linear `f = ⟨a, x⟩`. The Bakry–Émery bound gives only `Var(f) ≤ λ_max(Σ) ∫ ‖∇f‖² dμ`, with equality only when `a` is a top eigenvector of `Σ`.
- Ornstein–Uhlenbeck, `Σ = I`: the constant vector field `u = e₁` satisfies `M u = u` and `L⃗ u = 0`, so `𝐀⁻¹ ∇x₁ = e₁` and `Cov(x₁, x₁) = 1`.
- `V(x) = x⁴/4 + x²/2` on `ℝ`: `Var(f) ≤ ∫ f'²/(3x² + 1) dμ_V`, strictly below the bound of `P(1)` when `f'` does not vanish a.e. on `ℝ ∖ {0}`.
- `V(x) = √(1 + x²)` on `ℝ`: `V'' = (1 + x²)^{−3/2} > 0` has infimum `0`, so `CD(ρ, ∞)` fails for every `ρ > 0`. The Brascamp–Lieb inequality still gives `Var(f) ≤ ∫ (1 + x²)^{3/2} f'² dμ_V`.
- Prékopa, `m = d = 1`, `W(t, x) = x²/2 + b t x + a t²/2` with `a ≥ b²`, so that `W` is jointly convex: `−log ∫ e^{−W(t, x)} dx = (a − b²) t²/2 − log √(2π)`, convex, and affine exactly in the Schur-complement equality case `a = b²`.

*Needs:* Layers 5, 7, 9; UnboundedOperators UO-D06; PDE §5.1 (E20), for the smoothness of `h`; Tau Ceti `TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.hasPrekopaLeindler_volume`.

## Downstream consumers

CoulombAndRieszGases consumes §9.2, the log-concave perturbations of Gaussian measures, for one-dimensional gases with convex confinement. The future roadmaps of the list below build on its full triples, `Γ₂` and `CD(ρ, n)`. RandomMatrices §2.2, GaussianIsoperimetryAndClusters Layer 8 and the Bakry–Émery inequalities of LogConcaveFunctionalInequalities (§§2.3–2.4) are recovered, not consumed (see the Summary and Layer 9). The Gaussian logarithmic Sobolev inequality, a target of RandomMatrices §2.2, follows from the Ornstein–Uhlenbeck case of Layer 9 (`LS(1)`) and its equivalence with `LogSobolevInequality`; RandomMatrices keeps the ownership of that target.

## Scope and ownership

This roadmap owns:
- the diffusion, standard, full and compact triple structures and their Γ-calculus (Layers 1, 3, 4);
- the Dirichlet form, generator and Markov semigroup of a diffusion triple, and its positivity and sub-Markov property (Layer 2);
- ergodicity, essential self-adjointness, conservativeness and their criteria (Layers 3, 5);
- the extension of the Γ-calculus to the form and generator domains (Layer 5);
- gradient bounds and mass conservation under curvature (Layer 6);
- the Poincaré and logarithmic Sobolev inequalities of triples under curvature, and their equivalence with Tau Ceti's Euclidean inequalities (Layers 7–9);
- the five models of Layer 9, and the Poincaré and logarithmic Sobolev inequalities of log-concave perturbations of Gaussian measures, possibly singular, by regularization (§9.2);
- the local and integrated Bobkov inequalities of triples under `CD(ρ, ∞)`, and the Gaussian isoperimetric comparison for Gibbs measures (Layer 10);
- the Brascamp–Lieb inequality for strictly convex Gibbs measures, the Helffer–Sjöstrand representation for uniformly convex ones (`∇²V ≥ ρ > 0`), and the quantitative form of Prékopa's theorem (Layer 11).

It leaves to named owners:
- strongly continuous semigroups, generators and Hille–Yosida to OneParameterSemigroups, and form-generated semigroups to Tau Ceti's library (`IsCoercive.formSemigroup`);
- closed forms and the Friedrichs extension to OperatorTheory/UnboundedOperators (UO-D06);
- Euclidean Poincaré and logarithmic Sobolev inequalities, tensorization and Herbst's argument to RandomMatrices §2.2;
- Wasserstein distances, curvature-dimension conditions on metric measure spaces and Fokker–Planck flows to OptimalTransport, and to its §11.9 the Markov semigroup of `Δ − ∇V·∇` built from the Fokker–Planck flow, for `V ∈ C²` with `∇²V ≥ λI`; the symmetric realization on `L²(μ_V)` of Layer 9 is a different construction, and their identification is not claimed (Layer 9);
- the Ornstein–Uhlenbeck kernel semigroup, Mehler's formula and the Hermite eigenfunctions to OrnsteinUhlenbeckSemigroup; Layer 9 identifies the Ornstein–Uhlenbeck triple's semigroup with it;
- the Poincaré and logarithmic Sobolev inequalities of strongly log-concave Gibbs measures, proved by optimal transport, to LogConcaveFunctionalInequalities; Layer 9 recovers them by `Γ₂`;
- semigroups of stochastic differential equations to StochasticCalculus;
- Markov processes, transition kernels and the Chapman–Kolmogorov equation, Feller semigroups and Feller processes, the martingale problem, and the convergence of Markov processes to MarkovProcesses;
- elliptic regularity to PDE;
- Prékopa's theorem to Tau Ceti (`TauCeti.LogConcave.lintegral_prod_right`);
- the co-area formula to GeometricMeasureTheory, and Euclidean perimeter and isoperimetry to Isoperimetry;
- the Gaussian isoperimetric profile (§1.1), Gaussian perimeter, Gaussian isoperimetry for arbitrary sets with its Minkowski-content and functional forms (Layer 8), the uniqueness of Gaussian isoperimetric sets and Gaussian clusters to GaussianIsoperimetryAndClusters;
- Riemannian metrics, curvature, the Laplace–Beltrami operator and the Bochner formula to RiemannianGeometry.

It does not contain:
- the topics of the future roadmaps listed below;
- the converse of Proposition 3.3.17 for `n = ∞` on triples that are not complete.

### Roadmap for a roadmap: further Markov diffusion theory

*This subsection describes future roadmaps. Contributors should not work from it.* Each builds on the full triples, `Γ₂` and `CD(ρ, n)` of this roadmap. Their contents:
* **Diffusion operators on manifolds:** second-order operators on a manifold and their `Γ` and `Γ₂`; the Bochner–Lichnerowicz formula `Γ₂(f) = ‖∇²f‖² + (Ric + ∇²V)(∇f, ∇f)` for `L = Δ − ∇V·∇`, with `Δ` the Laplace–Beltrami operator; curvature-dimension conditions on weighted Riemannian manifolds. Riemannian metrics, curvature and the Laplace–Beltrami operator belong to RiemannianGeometry.
* **Spectral and logarithmic Sobolev inequalities:** Poincaré inequalities on the real line and through Lyapunov functions; local Poincaré and logarithmic Sobolev inequalities; the exponential measure; bounded perturbations; defective logarithmic Sobolev inequalities and Rothaus' lemma; hypercontractivity and its equivalence with the logarithmic Sobolev inequality; integrability of eigenfunctions and exponential integrability; Harnack inequalities in infinite dimension; the logarithmic Sobolev inequality on the circle; Sturm–Liouville examples; the Brascamp–Lieb inequality on weighted manifolds. Tensorization and Herbst's argument belong to RandomMatrices §2.2.
* **Sobolev inequalities and heat kernels:** Sobolev inequalities on the model spaces and under `CD(ρ, n)`; ultracontractivity, heat-kernel bounds and compact embeddings; Nash and entropy–energy inequalities; Gagliardo–Nirenberg inequalities, conformal invariance and fast diffusion equations. Interpolation belongs to PDE.
* **Generalized functional and isoperimetric inequalities:** the intermediate value theorem and slicing for ergodic triples; the intrinsic distance, Lipschitz functions and the diameter of a triple; weak Poincaré inequalities and other families of functional inequalities; capacities and capacity criteria for Sobolev, Poincaré and logarithmic Sobolev inequalities; the co-area formula for triples; the stability of the Bobkov inequality under products; the Lévy–Gromov comparison for triples; from concentration to isoperimetry. The Euclidean co-area formula belongs to GeometricMeasureTheory, Euclidean isoperimetry to Isoperimetry, and Gaussian perimeter and the uniqueness of half-spaces to GaussianIsoperimetryAndClusters.
* **Transportation inequalities:** transportation cost inequalities and their proofs by the semigroup; Hamilton–Jacobi equations and hypercontractivity; the passage from logarithmic Sobolev to transportation cost inequalities. Couplings and duality, the Wasserstein contraction of the heat flow and the curvature of metric measure spaces belong to OptimalTransport; Talagrand's inequality and the Otto–Villani theorem for strongly log-concave laws to LogConcaveFunctionalInequalities.
* **Model semigroups:** the Fokker–Planck equation of a triple; hypo-ellipticity; the stereographic projection and the heat kernel of the sphere; the hyperbolic, half-line, Bessel, interval, Sturm–Liouville, Laguerre and Jacobi semigroups. Markov processes, kernels, the Chapman–Kolmogorov equation and the martingale problem belong to MarkovProcesses, Markov chains to ContinuousTimeMarkovChains and MarkovChainsAndRenewal, stochastic differential equations to StochasticCalculus, and the Ornstein–Uhlenbeck kernel semigroup to OrnsteinUhlenbeckSemigroup.

The operator theory used throughout belongs to OneParameterSemigroups, OperatorTheory/UnboundedOperators, OperatorTheory/SelfAdjointSpectralTheory (SA-E01, the spectral theorem) and OperatorTheory/OperatorIdeals (Hilbert–Schmidt operators).

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure`, `SigmaFinite`, `IsProbabilityMeasure`, `MeasureTheory.MemLp`, `MeasureTheory.Lp`, `MemLp.toLp`, `Filter.EventuallyEq` (`=ᵐ[μ]`), `Filter.EventuallyLE` (`≤ᵐ[μ]`), `MeasurableSpace.generateFrom`, `ENNReal.toReal`.
- `NonUnitalSubalgebra`, `Subalgebra`.
- `ContDiff`, `fderiv`, `gradient`, `HasCompactSupport`, `ContinuousLinearMap.inverse`, `Real.log`, `MeasureTheory.lintegral` (`∫⁻`), `LipschitzWith.ae_differentiableAt` (`Analysis/Calculus/Rademacher.lean`), `Metric.thickening`, `Metric.infDist`, `EuclideanSpace`.
- `Measure.withDensity`, `Measure.tilted` (`MeasureTheory/Measure/Tilted.lean`), `Measure.real`; `ProbabilityTheory.cdf` (`Probability/CDF.lean`), `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.gaussianPDFReal`.
- `LinearPMap` (`→ₗ.[ℝ]`), `IsCoercive` (`Analysis/Normed/Operator/NormedSpace.lean`).
- `ProbabilityTheory.variance` (`Probability/Moments/Variance.lean`).
- `AddCircle.haarAddCircle` (`Analysis/Fourier/AddCircle.lean`); `ProbabilityTheory.stdGaussian` (`Probability/Distributions/Gaussian/Multivariate.lean`); `Polynomial.hermite` (`RingTheory/Polynomial/Hermite/Basic.lean`); `MeasureTheory.Measure.toSphere` (`MeasureTheory/Constructions/HaarToSphere.lean`).

### From Tau Ceti

File paths under `TauCeti/`. `Suggested.lean` uses `TauCeti.Probability.gaussianIsoperimetricProfile`.

- `TauCeti.Semigroups.StronglyContinuousSemigroup`, `TauCeti.Semigroups.ContractionSemigroup` (`Analysis/Semigroups/Basic.lean`); `StronglyContinuousSemigroup.generator` and `isClosed_generator` (`Analysis/Semigroups/Generator/`); `StronglyContinuousSemigroup.expShift` (`Analysis/Semigroups/ExponentialShift.lean`), all in the namespace `TauCeti.Semigroups`.
- `TauCeti.hessianOperator`, `TauCeti.fderiv_gradient` (`Analysis/Calculus/Morse/Linearization.lean`, at the pinned commit).
- `TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.hasPrekopaLeindler_volume` (`MeasureTheory/Integral/PrekopaLeindler/Basic.lean`); `TauCeti.Probability.hasPrekopaLeindler_stdGaussian` (`Probability/Distributions/Gaussian/PrekopaLeindler.lean`); `TauCeti.LogConcave` (`Analysis/Convex/LogConcave.lean`).
- `IsCoercive.formSemigroup`, `IsCoercive.formGenerator`, `IsCoercive.formSemigroup_generator` (`Analysis/Semigroups/Generation/Form.lean`).
- `MeasureTheory.Measure.entropy` (`MeasureTheory/Integral/Entropy/Basic.lean`).
- `TauCeti.Probability.gaussianIsoperimetricProfile`, `TauCeti.Probability.gaussianIsoperimetricProfile_cdf`, `TauCeti.Probability.gaussianIsoperimetricProfile_zero`, `TauCeti.Probability.gaussianIsoperimetricProfile_one`, `TauCeti.Probability.gaussianIsoperimetricProfile_one_sub`, `TauCeti.Probability.continuous_gaussianIsoperimetricProfile`, `TauCeti.Probability.strictConcaveOn_gaussianIsoperimetricProfile`, `TauCeti.Probability.hasDerivAt_deriv_gaussianIsoperimetricProfile` (`Probability/Distributions/Gaussian/IsoperimetricProfile.lean`), built on `MeasureTheory.Measure.quantile` (`Probability/Quantile.lean`).
- `MeasureTheory.Measure.PoincareInequality`, `MeasureTheory.Measure.LogSobolevInequality` (`Probability/Concentration/Poincare/LogSobolev.lean`); `MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport` (`Probability/Concentration/Poincare/CompactSupport.lean`); `TauCeti.Probability.poincareInequality_stdGaussian` (`Probability/Concentration/Poincare/Gaussian/Basic.lean`); `TauCeti.Probability.entropy_exp_half_sq_eq_two_energy_gaussianReal` (`Probability/Concentration/Poincare/Gaussian/LogSobolevSharpness.lean`).

### From TauCetiRoadmap.OperatorTheory

UnboundedOperators UO-D06: closed, densely defined forms bounded below, their form-domain Hilbert space, the unique self-adjoint operator they represent (`existsUnique_selfAdjoint_of_closed_form`), and the Friedrichs extension.

### From TauCetiRoadmap.GaussianIsoperimetryAndClusters

§1.1: the Gaussian isoperimetric function `gaussianIsoperimetricProfile`, `I(v) = φ(Φ⁻¹(v))` on `(0, 1)` and `0` elsewhere, with the API listed under Tau Ceti above. `Suggested.lean` uses its Tau Ceti implementation and imports no file of that roadmap.

### From TauCetiRoadmap.OrnsteinUhlenbeckSemigroup

The kernel semigroup `Q_t` with its semigroup law, its integral (Mehler) form and its contraction of `L²(γ)` (§1.1), reversibility for the standard Gaussian measure (§1.3) and the backward equation (§2.1), used in Layer 9 to identify the Ornstein–Uhlenbeck triple's semigroup.

### From TauCetiRoadmap.PDE

§5.1 (E20): interior regularity for elliptic equations with smooth coefficients, applied on balls, since the drift `∇V` is smooth but unbounded: a weak solution `u ∈ H¹_loc` of `(Δ − ∇V·∇) u = g` with `g ∈ Hᵐ_loc` is in `H^{m+2}_loc`, hence smooth when `g` is. It is used for weak hypo-ellipticity (with `g = λu`, bootstrapped), for F8 of the Gibbs triple (with `g = Lᵏ P_t f`), for F8 of the sphere (with `V = 0` on an annulus and `g` the 0-homogeneous extension of `Lᵏ P_t f` times `‖x‖⁻²`), and for the Poisson equation `−Lh = f − ∫ f dμ_V` of Layer 11, where `h ∈ 𝒟(ℰ) ⊆ H¹_loc`. The preliminary step from a distributional solution `u ∈ L²_loc` to `u ∈ H¹_loc`, needed for weak hypo-ellipticity, is a target of Layer 9.

## Provenance

The `MarkovDiffusionOperators` repository ([github.com/djalilchafai/MarkovDiffusionOperators](https://github.com/djalilchafai/MarkovDiffusionOperators), Apache-2.0, by the author of this roadmap) is a cited source, not the specification. Its file `CORRESPONDENCE.md` maps [BGL] to its Lean declarations, and `ERRATA.md` lists the divergences from [BGL].

## References

- [BGL] D. Bakry, I. Gentil, M. Ledoux, *Analysis and Geometry of Markov Diffusion Operators*, Grundlehren der mathematischen Wissenschaften 348, Springer, 2014, [Zbl 1376.60002](https://zbmath.org/?q=an%3A1376.60002). The standard reference on the subject.
- [BGL-Errata] D. Bakry, I. Gentil, M. Ledoux, *Errata of the book Analysis and Geometry of Markov Diffusion Operators*, version of February 13, 2024, [math.univ-lyon1.fr/~gentil/errata-BGL.pdf](https://math.univ-lyon1.fr/~gentil/errata-BGL.pdf).
- [BrascampLieb] H. J. Brascamp, E. H. Lieb, *On extensions of the Brunn–Minkowski and Prékopa–Leindler theorems, including inequalities for log concave functions, and with an application to the diffusion equation*, Journal of Functional Analysis 22 (1976), 366–389, [Zbl 0334.26009](https://zbmath.org/?q=an%3A0334.26009).
- [Caffarelli2000] L. A. Caffarelli, *Monotonicity properties of optimal transportation and the FKG and related inequalities*, Communications in Mathematical Physics 214 (2000), 547–563, [Zbl 0978.60107](https://zbmath.org/?q=an%3A0978.60107).
- [CorderoErausquin2005] D. Cordero-Erausquin, *On Berndtsson's generalization of Prékopa's theorem*, Mathematische Zeitschrift 249 (2005), 401–410, [Zbl 1079.32020](https://zbmath.org/?q=an%3A1079.32020).
- [Davies] E. B. Davies, *Heat Kernels and Spectral Theory*, Cambridge Tracts in Mathematics 92, Cambridge University Press, 1989, [Zbl 0699.35006](https://zbmath.org/?q=an%3A0699.35006).
- [FOT] M. Fukushima, Y. Oshima, M. Takeda, *Dirichlet Forms and Symmetric Markov Processes*, 2nd ed., de Gruyter Studies in Mathematics 19, de Gruyter, 2011, [Zbl 1227.31001](https://zbmath.org/?q=an%3A1227.31001).
- [Helffer2002] B. Helffer, *Semiclassical Analysis, Witten Laplacians, and Statistical Mechanics*, Series on Partial Differential Equations and Applications 1, World Scientific, 2002, [Zbl 1046.82001](https://zbmath.org/?q=an%3A1046.82001).
- [HelfferSjostrand] B. Helffer, J. Sjöstrand, *On the correlation for Kac-like models in the convex case*, Journal of Statistical Physics 74 (1994), 349–409, [Zbl 0946.35508](https://zbmath.org/?q=an%3A0946.35508).
- [Hörmander] L. Hörmander, *L² estimates and existence theorems for the ∂̄ operator*, Acta Mathematica 113 (1965), 89–152, [Zbl 0158.11002](https://zbmath.org/?q=an%3A0158.11002).
