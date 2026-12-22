# Roadmap: potential theory of M. Riesz kernels

**Summary.** Build the potential theory of the M. Riesz kernels `|x − y|^{α−n}` on `ℝⁿ`,
`0 < α < n`, with Landkof's *Foundations of Modern Potential Theory* as its main source: the
results that CoulombAndRieszGases consumes for its Riesz and Coulomb equilibrium problems, and the
theory their proofs rest on. The Newtonian kernel is the case `α = 2`; the other orders are
non-local, and for `α < 2` the role of the Laplacian is played by the fractional Laplacian
`(−Δ)^{α/2}`. The headline theorems are: the Fourier transform of the kernel and the composition
formula `k_α ∗ k_β = k_{α+β}`; the **energy principle** (the energy of a nonzero signed measure is
positive) and **Cartan's theorem** that positive measures of finite energy form a complete metric
cone; existence and uniqueness of **equilibrium measures**, the Frostman properties, the capacity
of balls for `α < 2`, and **capacitability** of Borel sets for the Riesz capacity of every order; in
the **Robin case** `α < 2`, the first and second **maximum principles**, the principle of
domination and **α-superharmonic functions**; and the **Kelvin transform** of measures.

The roadmap is the general-order companion of CapacityAndFinePotentialTheory, which owns the
classical theory (`α = 2`) and supplies its results whenever Landkof reduces to them, and it is the
supplier of CoulombAndRieszGases for the Riesz and Coulomb macroscopic problem. It builds on Tau
Ceti's `rieszPotential`, Riesz `energy` and `capacity`, vague convergence and Choquet
capacitability, and on Mathlib's Fourier transform of Gaussians, inversion and polar coordinates.

**Layers.** Layer 1 defines kernels and potentials, proves their semicontinuity and the principle of
descent, computes the Fourier transform of the kernel, proves the composition formula and the
uniqueness theorem, and builds the Kelvin transform of measures. Layer 2 proves the energy principle
and Cartan's completeness theorem. Layer 3 constructs equilibrium measures and the capacity of
arbitrary sets, proves capacitability and computes the capacity of balls. Layer 4 defines
α-superharmonic functions and proves the maximum and domination principles of the Robin case.

## Conventions

- **Space and orders.** `E = EuclideanSpace ℝ (Fin n)` with Lebesgue measure, `n ≥ 1`, and
  `0 < α < n`; Landkof's `p` is `n`. Each section states its range: Layers 1–3 hold for all `n ≥ 1`
  and `0 < α < n`, although Landkof assumes `p ≥ 2` (no proof route below uses it); Layer 4 assumes
  `n ≥ 2`. `B(x, r)`, `B̄(x, r)` and `S(x, r)` are the open ball, closed ball and sphere;
  `σ_{n−1} = 2π^{n/2}/Γ(n/2)` is the area of the unit sphere.
- **Kernel.** The roadmap uses the **bare kernel** `|x − y|^{α−n}`, with no constant, as Tau Ceti
  does. Landkof's kernel is `k_α = A(n, α)|x|^{α−n}` with `A(n, α) = π^{α−n/2} Γ((n − α)/2)/Γ(α/2)`
  (`rieszConst n α`), chosen so that `𝓕k_α = |ξ|^{−α}`; CapacityAndFinePotentialTheory §8.2's
  `rieszKernel` is `I_α = c_{n,α}|x|^{α−n}` with `c_{n,α} = A(n, α)/(2π)^α`. Statements quoted from
  Landkof are converted: his energy, capacity and equilibrium constant `W_α` are `A(n, α)` times,
  `A(n, α)⁻¹` times and `A(n, α)` times ours. Serfaty's `g(x) = |x|^{−s}/s` is `s⁻¹` times the bare
  kernel with `s = n − α`.
- **Measures.** Measures are positive Borel measures on `E`, finite on compact sets (`Measure E`
  with `IsLocallyFiniteMeasure`). A measure `μ` is **α-tempered** (`IsTempered α μ`) when
  `∫_{|y|>1} |y|^{α−n} dμ(y) < ∞` ([L, (1.3.10)], p. 61), exactly the condition for its potential
  not to be `≡ ∞`; finite measures are α-tempered. Signed measures are written `ν = ν⁺ − ν⁻` with
  `ν±` α-tempered, and the statements are about the pair. `supp μ` is Mathlib's
  `MeasureTheory.Measure.support`. **Vague convergence** of `μᵢ` to `μ` means `∫ f dμᵢ → ∫ f dμ` for
  every continuous compactly supported `f`: convergence in Tau Ceti's type
  `TauCeti.LocallyFiniteMeasure E` with its vague topology
  (`TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/{Basic,Topology}.lean`,
  `TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`), with bounds for the masses of
  compact sets in `TauCeti/MeasureTheory/Measure/Vague.lean`.
- **Potential.** `U^μ_α(x) = ∫ |x − y|^{α−n} dμ(y) ∈ [0, ∞]` is Tau Ceti's
  `TauCeti.rieszPotential μ α 1 x` (with the constant function `1`); for signed measures
  `U^ν = U^{ν⁺} − U^{ν⁻}` where both are finite.
- **Energy.** The mutual energy is `I_α(μ, ν) = ∬ |x − y|^{α−n} dμ dν ∈ [0, ∞]`
  (`rieszMutualEnergy α μ ν`); the energy `I_α(μ) = I_α(μ, μ)` is Tau Ceti's
  `TauCeti.energy (n − α) μ` (`rieszMutualEnergy_self`). For `ν = μ₁ − μ₂` with `I_α(μᵢ) < ∞`, the
  mutual energy `I_α(μ₁, μ₂)` is finite (§2.1, `rieszMutualEnergy_ne_top`) and
  `I_α(ν) = I_α(μ₁) − 2I_α(μ₁, μ₂) + I_α(μ₂) ∈ ℝ` (`rieszEnergyDiff α μ₁ μ₂`). `ℰ⁺_α` is the cone of
  positive measures of finite energy, and `ℰ_α` the space of signed measures `μ₁ − μ₂` with
  `μᵢ ∈ ℰ⁺_α`, with the norm `‖ν‖_α = I_α(ν)^{1/2}` (§2.2).
- **Capacity.** For any `A ⊆ E`, `C_α(A)` is Tau Ceti's `TauCeti.capacity (n − α) A`, the supremum
  of `I_α(μ)⁻¹` over probability measures `μ` with `μ Aᶜ = 0`. For compact `K` it is `W_α(K)⁻¹` with
  `W_α(K) = inf I_α(μ)` over probability measures on `K`, and by Tau Ceti's
  `TauCeti.capacity_eq_iSup_isCompact` it is Landkof's **inner capacity** of `A` (bare
  normalization); these declarations are newer than the Tau Ceti pin (Exact supplier contracts). The
  **outer capacity** is `C*_α(A) = inf{C_α(U) : U ⊇ A open}` (`rieszOuterCapacity α A`). A property
  holds **quasi-everywhere** (q.e.) on `A` when it fails on a set of outer capacity zero, and
  **approximately everywhere** when it fails on a set of (inner) capacity zero ([L], pp. 135, 144);
  `rieszQE α : Filter E` is the filter of sets whose complement has outer capacity zero.
- **Equilibrium measure.** For `K` compact with `C_α(K) > 0`, `λ_K` is the unique probability
  measure on `K` with `I_α(λ_K) = W_α(K)`, and the **equilibrium measure** is `γ_K = C_α(K) λ_K`
  (`IsRieszEquilibrium α K γ`), so `γ_K(E) = I_α(γ_K) = C_α(K)`; for sets of finite capacity it is
  defined in §3.2. Statements take the equilibrium measure as an argument with its defining
  hypothesis.
- **Robin case.** `α ≤ 2`. Landkof treats `α ≤ 2` uniformly; this roadmap states the Robin-case
  theory for `0 < α < 2` and takes the case `α = 2` from CapacityAndFinePotentialTheory (Scope).
- **α-superharmonic functions** (`0 < α < 2`) are defined in §4.2 through M. Riesz's exterior
  sweeping measures `ε^{(r)}_α` of balls; they are non-local, and the classical superharmonic
  functions (`α = 2`) are CapacityAndFinePotentialTheory's `IsSuperharmonicOn`.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, as in Landkof and in
  CapacityAndFinePotentialTheory; for a finite signed measure `ν̂(ξ) = ∫ e^{−2πi⟨x, ξ⟩} dν(x)`.
- **Locators.** `[L]` is Landkof, English translation (1972), with its theorem numbers and printed
  pages; formulas are cited by their numbers, e.g. (1.3.10). `[S]` is Serfaty's *Lectures on Coulomb
  and Riesz gases* (2024).
- **Namespace.** Implementations live in the `TauCeti` namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.RieszPotentialTheory`.

## Layer 1: kernels and potentials

### 1.1 Potentials and their semicontinuity

Prove, for `n ≥ 1`, `0 < α < n` and positive measures:

- **Lower semicontinuity** (`lowerSemicontinuous_rieszPotential`): `U^μ_α` is lower semicontinuous
  and `U^μ_α(x) = liminf_{y→x, y≠x} U^μ_α(y)` ([L, (1.3.7)], p. 59), as the increasing limit of the
  potentials of the truncated kernels `min(|x|^{α−n}, η^{α−n})`, which are continuous.
- **Tail condition** (`rieszPotential_ne_top_ae_iff`): `U^μ_α < ∞` Lebesgue-a.e. iff `U^μ_α ≢ ∞` iff
  `U^μ_α ∈ L¹_loc` iff `μ` is α-tempered ([L, (1.3.10)], p. 61).
- **Principle of descent** (`rieszPotential_le_liminf`): if `μᵢ → μ` vaguely and `xᵢ → x`, then
  `U^μ_α(x) ≤ liminf U^{μᵢ}_α(xᵢ)` ([L, Theorem 1.3], p. 62); the same for mutual energies,
  `I_α(μ, ν) ≤ liminf I_α(μᵢ, νᵢ)` ([L, (1.4.4)–(1.4.5)], p. 78).
- **Bound off the support** (`rieszPotential_le_two_pow_mul`): if `U^μ_α ≤ M` on `supp μ` then
  `U^μ_α ≤ 2^{n−α} M` everywhere ([L, Theorem 1.5], p. 66).
- **Continuity principle** (Vasilesco; `continuousAt_rieszPotential_of_restrict`): if `μ` has
  compact support and `U^μ_α` restricted to `supp μ` is continuous at `x₀ ∈ supp μ`, then `U^μ_α` is
  continuous at `x₀` ([L, Theorem 1.7], p. 69).
- **Approximation from below** (`exists_monotone_tendsto_rieszPotential`): if `U^μ_α < ∞` `μ`-a.e.,
  there are compactly supported `μ_k ≤ μ`, increasing to `μ`, with `U^{μ_k}_α` continuous ([L,
  Theorems 1.8 and 1.9], p. 70).
- **Spatial means** (Frostman; `tendsto_rieszPotential_ballAverage`): for a signed measure `ν` with
  `ν±` α-tempered, the averages `⨍_{B(x,r)} U^ν_α` are continuous in `x` and tend to `U^ν_α(x)` as
  `r → 0` wherever `U^ν_α(x)` is defined; for positive `μ`, `⨍_{B(x,r)} U^μ_α ≤ M_{n,α} U^μ_α(x)`
  with a constant `M_{n,α}` depending only on `n` and `α` ([L, Theorem 1.11 and (1.3.13)], pp.
  72–73).
- **Monotone limits** (`rieszPotential_iSup`): an increasing sequence of potentials `U^{μ_k}_α`
  either tends to `∞` everywhere or to `U^μ_α + c` a.e. for some α-tempered `μ` and `c ≥ 0` ([L,
  Lemma 1.0], p. 63).

*Proof route.* Semicontinuity and descent are Fatou's lemma for vague convergence with lower
semicontinuous kernels bounded below ([L, Lemma 0.1], p. 8), applied to the truncated kernels; the
punctured `liminf` in the first item follows from the spatial means. Theorem 1.11: the ratio
`⨍_{B(x,1)} |z − y|^{α−n} dz / |x − y|^{α−n}` is invariant under similarities, a continuous function
of `|x − y|`, `0` at `0` and tending to `1` at infinity, hence bounded by some `M_{n,α}`; the
continuity of the averages is the local integrability of the tail condition. The factor `2^{n−α}`:
for `x ∉ supp μ` and `y₀ ∈ supp μ` nearest to `x`, `|y − y₀| ≤ 2|y − x|` for all `y ∈ supp μ`, so
`U^μ(x) ≤ 2^{n−α}U^μ(y₀)`. Vasilesco's theorem splits `μ` into the part near `x₀`, whose potential
is small near `x₀` by the same comparison, and the rest. Theorems 1.8–1.9 use Lusin's theorem (Tau
Ceti `Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`) and the continuity principle.

*Needs:* Tau Ceti `TauCeti.rieszPotential`,
`Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`, `TauCeti.LocallyFiniteMeasure` and
`TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`; Mathlib
`MeasureTheory.lintegral_liminf_le`.

**Checks.**

- `δ₀`: `U^{δ₀}_α(x) = |x|^{α−n}`, continuous off `0`, `∞` at `0`, lower semicontinuous.
- `μ = ∑_k 2^{−k}δ_{x_k}` with `|x_k| = 2^{−k/(2(n−α))}`: `U^μ_α(0) = ∑ 2^{−k/2} < ∞`, while
  `U^μ_α(x_k) = ∞` for every `k`, so `limsup_{x→0} U^μ_α(x) = ∞ > U^μ_α(0)`: the potential is not
  continuous at `0` ([L, Example 1], p. 60).
- `n = 3`, `α = 3/2`, `μ` the uniform probability measure on `S(0, 1)`: `U^μ_α = √2` on the sphere
  (the potential of the uniform measure on a sphere is
  `2^{α−2}Γ(n/2)Γ((α − 1)/2)/(√π Γ((n + α)/2 − 1))` on the sphere for `α > 1`: [L, (1.6.22)], p.
  130, which is `w(n, α)`, [L, footnote 14], p. 163, divided by `A(n, α)`) and
  `U^μ_α(0) = 1 ≤ 2^{3/2}√2`.

### 1.2 Fourier transform and composition

Prove, for `n ≥ 1`:

- **Fourier transform of the kernel** (`integral_rpow_mul_eq_integral_fourier`): for `0 < α < n` and
  every Schwartz function `φ`, `∫ |x|^{α−n} φ(x) dx = A(n, α)⁻¹ ∫ |ξ|^{−α} 𝓕φ(ξ) dξ` ([L,
  (1.1.1)–(1.1.2)], p. 44), both integrals being absolutely convergent.
- **Composition** (`integral_rpow_mul_rpow`): for `α, β > 0` with `α + β < n` and `x ≠ 0`,
  `∫ |x − y|^{α−n} |y|^{β−n} dy = (A(n, α + β)/(A(n, α)A(n, β))) |x|^{α+β−n}` ([L, (1.1.3)], p. 45),
  so `U^{μ}_{α+β} = (A(n, α)A(n, β)/A(n, α + β)) · ∫ U^μ_β(y) |x − y|^{α−n} dy` for positive `μ`.
- **Potentials of smooth functions** (`exists_rieszPotential_eq`): for `f ∈ C_c^∞(E)` there is an
  absolutely continuous signed measure `ψ = A(n, α) k_{−α} ∗ f`, with density
  `𝓕⁻¹(A(n, α)|ξ|^{α} 𝓕f)` bounded by `C(1 + |x|)^{−n−α}`, such that `f = U^ψ_α` ([L, Lemma 1.1], p.
  74). For `α = 2` the density is `−Δf/((n − 2)σ_{n−1})`.

*Proof route.* Landkof computes the Fourier transform with Bessel functions and extends the
composition formula by analytic continuation in `α`. Use instead the **Gaussian subordination**
`|x|^{−s} = (π^{s/2}/Γ(s/2)) ∫₀^∞ t^{s/2−1} e^{−πt|x|²} dt` for `s > 0` (the Gamma integral) with
Mathlib's Fourier transform of Gaussians, `𝓕(e^{−πt|x|²}) = t^{−n/2} e^{−π|ξ|²/t}`. For `s = n − α`,
Fubini against `φ` and the substitution `t ↦ 1/t` give the first item. The composition is the
Gaussian convolution identity `e^{−πt|·|²} ∗ e^{−πu|·|²} = (t + u)^{−n/2} e^{−π(tu/(t+u))|·|²}`
integrated against `t^{(n−α)/2−1}u^{(n−β)/2−1}`, which reduces to a Beta integral. For the third
item, `U^ψ_α = f` follows from the first item applied to translates of `f`, and the decay is
Landkof's (1.3.16), from the singular-integral form (1.1.10) of `k_{−α} ∗ f`, which for `x` outside
`supp f` reduces to a constant times `∫ f(y)|x − y|^{−n−α} dy` when `α < 2`, and to iterated
Laplacians of such integrals in general.

*Needs:* Mathlib `fourier_gaussian_innerProductSpace`, `integral_rpow_mul_exp_neg_mul_rpow`,
`Real.Gamma`, `Real.Gamma_mul_Gamma_one_sub`, `SchwartzMap`, `MeasureTheory.integral_prod`.

**Checks.**

- `n = 3`, `α = β = 1`: `A(3, 1) = π^{−1}`, `A(3, 2) = π`, and
  `∫_{ℝ³} |x − y|^{−2}|y|^{−2} dy = π³/|x|`.
- `α = 2`, `n ≥ 3`: `A(n, 2) = π^{2−n/2}Γ(n/2 − 1) = 4π²/((n − 2)σ_{n−1})`, so `k₂` is `4π²` times
  CapacityAndFinePotentialTheory's fundamental solution `Φ`, and `𝓕Φ = (4π²|ξ|²)⁻¹`.
- `A(n, α)/(2π)^α = c_{n,α}`, the constant of CapacityAndFinePotentialTheory §8.2's `rieszKernel`.

### 1.3 Uniqueness

- **Uniqueness theorem** (`eq_of_rieszPotential_ae_eq`): if `ν` is a signed measure (`ν±`
  α-tempered) with `U^{ν⁺}_α = U^{ν⁻}_α` Lebesgue-a.e., then `ν⁺ = ν⁻` ([L, Theorem 1.12], p. 74).
  For positive `μ₁, μ₂`, equal potentials a.e. give `μ₁ = μ₂`.

*Proof route.* For `f ∈ C_c^∞`, `∫ f dν = ∫ U^{ν}_α dψ` with `ψ` from §1.2 (Fubini, justified by the
decay of `ψ` and the tail condition), and the right side vanishes.

*Needs:* §§1.1, 1.2.

**Checks.**

- For `α = 2`, `n ≥ 3`, the uniform probability measure on `S(0, r)` and `δ₀` have equal potentials
  on `{|x| > r}` (Newton's shell theorem) and different potentials inside the ball: equality on a
  set of positive measure is not enough.

### 1.4 The Kelvin transform of measures

For `x₀ ∈ E`, the inversion `x* = x₀ + (x − x₀)/|x − x₀|²` (Mathlib's
`EuclideanGeometry.inversion x₀ 1`) satisfies `|x* − y*| = |x − y|/(|x − x₀||y − x₀|)` ([L,
(4.5.1)], p. 260). The **Kelvin transform** of an α-tempered positive measure `ν` with `ν({x₀}) = 0`
is `ν*(dx*) = |x − x₀|^{α−n} ν(dx)` pushed forward by the inversion (`rieszKelvin α x₀ ν`). Prove,
for `n ≥ 1` and `0 < α < n`:

- **Potentials** (`rieszPotential_rieszKelvin`): `U^{ν*}_α(x*) = |x − x₀|^{n−α} U^ν_α(x)` for
  `x ≠ x₀`, `ν*(E) = U^ν_α(x₀)`; `ν*` is locally finite because `ν` is α-tempered, `ν*` is again
  α-tempered with `ν*({x₀}) = 0`, and `(ν*)* = ν`: the transform is an involution ([L,
  (4.5.2)–(4.5.4)], p. 261).
- **Energy** (`rieszEnergy_rieszKelvin`): `I_α(ν*) = I_α(ν)`.
- **Continuity** (`tendsto_rieszKelvin`): vague convergence with uniformly small tails is preserved
  ([L, Lemma 4.3], p. 262).

*Proof route.* The change of variables under the inversion and the distance identity; the energy
identity is the potential identity integrated against `ν*`.

*Needs:* §1.1; Mathlib `EuclideanGeometry.inversion`, `EuclideanGeometry.dist_inversion_inversion`.

**Checks.**

- `ν = δ_y`, `y ≠ x₀`: `ν* = |y − x₀|^{α−n} δ_{y*}`, and the first item is the distance identity.
- `α = 2`: the first item is Tau Ceti's `kelvinTransform` identity for Newtonian potentials
  (`TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.lean`, NewtonianPotentialAndKelvinTransform
  Layer 1).

### Dependencies

§1.1 uses Tau Ceti's Riesz potentials, Lusin's theorem and vague convergence. §1.2 uses Mathlib's
Fourier analysis. §1.3 uses §§1.1, 1.2. §1.4 uses §1.1.

## Layer 2: energy

### 2.1 The energy principle

Prove, for `n ≥ 1` and `0 < α < n`:

- **Fourier form of the energy** (`rieszEnergyDiff_eq_integral_fourier`): for finite positive
  measures `μ₁, μ₂` with finite energies, `I_α(μ₁, μ₂) < ∞` and, with `ν = μ₁ − μ₂`,
  `I_α(ν) = A(n, α)⁻¹ ∫ |ν̂(ξ)|² |ξ|^{−α} dξ` ([L, Lemma 6.2], p. 353).
- **Square of a potential** (`rieszEnergyDiff_eq_integral_sq`): for the same `ν`,
  `I_α(ν) = (A(n, α/2)²/A(n, α)) ∫ (U^ν_{α/2}(z))² dz` ([L, Theorem 1.15], p. 79).
- **Energy principle** (`rieszEnergyDiff_nonneg`, `rieszEnergyDiff_eq_zero_iff`): `I_α(ν) ≥ 0`, with
  equality only if `μ₁ = μ₂` ([L, Theorem 1.15]); hence `I_α(μ₁, μ₂) ≤ I_α(μ₁)^{1/2}I_α(μ₂)^{1/2}`
  and `ν ↦ I_α(ν)^{1/2}` is a norm on `ℰ_α`.
- **Vanishing potential** (`eq_of_rieszPotential_eq_on_support`): if `U^{μ₁}_α = U^{μ₂}_α`
  `(μ₁ + μ₂)`-a.e. then `μ₁ = μ₂` ([L, Corollary to Theorem 1.15], p. 80).

The Fourier form is stated for finite `μᵢ`, for which `ν̂` is defined. The other three items are
stated for locally finite `μᵢ` of finite energy, which are α-tempered (Landkof's (1.4.2)
convention).

*Proof route.* Fourier form: by the subordination of §1.2,
`I_α(μ, μ') = (π^{s/2}/Γ(s/2)) ∫₀^∞ t^{s/2−1} ∬ e^{−πt|x−y|²} dμ dμ' dt` with `s = n − α` (Tonelli);
the Gaussian inner integral is `t^{−n/2} ∫ e^{−π|ξ|²/t} μ̂(ξ) conj μ̂'(ξ) dξ` for finite measures,
and the `t`-integral of the Gaussian weights is `A(n, α)⁻¹|ξ|^{−α}`. Square form, Landkof's route
for locally finite measures: the composition formula of §1.2 with `α/2 + α/2 = α` and Tonelli give
`I_α(μ, μ') = (A(n, α/2)²/A(n, α)) ∫ U^μ_{α/2} U^{μ'}_{α/2} dz` for positive `μ, μ'`; so
`U^{μᵢ}_{α/2} ∈ L²` when `I_α(μᵢ) < ∞`, the Cauchy–Schwarz inequality in `L²` gives the finiteness
of `I_α(μ₁, μ₂)`, and subtracting gives the square form. Hence `I_α(ν) ≥ 0`; if `I_α(ν) = 0` then
`U^{μ₁}_{α/2} = U^{μ₂}_{α/2}` Lebesgue-a.e., and the uniqueness theorem of §1.3 with `α/2` gives
`μ₁ = μ₂` ([L], pp. 79–80). The vanishing-potential item follows: `I_α(ν) = ∫ U^ν_α dν = 0`. Serfaty
proves the same positivity for `α ≤ 2` by Gaussian mollification ([S, Lemma 2.1]).

*Needs:* §§1.2, 1.3; Mathlib `fourier_gaussian_innerProductSpace`, `MeasureTheory.lintegral_prod`.

**Checks.**

- `ν = δ_a − δ_b`, `a ≠ b`: `I_α(δ_a) = ∞`, so the hypotheses fail; as defined (`toReal ∞ = 0`),
  `rieszEnergyDiff α δ_a δ_b = −2|a − b|^{α−n} < 0`, so the finite-energy hypotheses of
  `rieszEnergyDiff_nonneg` cannot be dropped.
- `n = 1`, `0 < α < 1`, `μ` uniform on `[0, 1]`: `I_α(μ) = 2/(α(1 + α))`; with `s = 1 − α` this is
  ProjectionsSlicesAndKakeya §1.1's `2/((1 − s)(2 − s))`.
- `α = 2`, `n ≥ 3`: `I₂(ν) = (n − 2)σ_{n−1} · I_Φ(ν)`, where `I_Φ` is CapacityAndFinePotentialTheory
  §3.1's `greenEnergy` on `Ω = ℝⁿ`.

### 2.2 Cartan's completeness theorem

`ℰ_α` is a pre-Hilbert space for `⟨ν, ν'⟩ = I_α(ν, ν')`. Prove:

- **Approximation** (`tendsto_rieszEnergy_mollify`): for `μ ∈ ℰ⁺_α`, the mollifications
  `μ ∗ m^{(1/k)}` (uniform probability on `B(0, 1/k)`) and the restrictions `μ|_{B(0,k)}` converge
  to `μ` in `‖·‖_α` ([L, Lemma 1.2], p. 82); measures with `C_c^∞` densities are dense in `ℰ⁺_α`.
- **Density of nice potentials** (`dense_rieszPotential_compactSupport`): signed measures with
  compactly supported `C^∞` potentials are dense in `ℰ_α` ([L, Theorem 1.17], p. 84).
- **Weak implies vague** (`tendsto_vague_of_tendsto_rieszEnergy`): on `ℰ⁺_α`, weak convergence
  (`⟨μᵢ, ν⟩ → ⟨μ, ν⟩` for every `ν ∈ ℰ_α`), hence strong convergence, implies vague convergence ([L,
  Lemma 1.3], p. 88).
- **Vague and bounded implies weak** (`tendsto_weak_of_vague_of_bounded`): if `μᵢ ∈ ℰ⁺_α` converge
  vaguely to `μ` and `‖μᵢ‖_α` is bounded, then `μ ∈ ℰ⁺_α`, `‖μ‖_α ≤ liminf ‖μᵢ‖_α`, and
  `⟨μᵢ, ν⟩ → ⟨μ, ν⟩` for every `ν ∈ ℰ_α` ([L, Lemma 1.4], p. 89).
- **Vague and strongly Cauchy implies strong** (`tendsto_rieszEnergy_of_vague_of_cauchy`): a
  strongly Cauchy sequence in `ℰ⁺_α` converging vaguely to `μ` converges strongly to `μ` ([L, Lemma
  1.5], p. 89).
- **Cartan's theorem** (`exists_tendsto_rieszEnergyDiff`): `ℰ⁺_α` is complete: a strong Cauchy
  sequence in `ℰ⁺_α` converges strongly and vaguely to a measure of `ℰ⁺_α` ([L, Theorem 1.18], p.
  90).

- **Incompleteness** (`not_complete_rieszEnergy`): for `1 < α < n`, `ℰ_α` is not complete ([L,
  Theorem 1.19], p. 90).

*Proof route.* Landkof's. Lemma 1.2 is dominated convergence in the Fourier form of §2.1
(`m̂^{(1/k)}` is bounded by `1` and tends to `1`). Theorem 1.17 is Landkof's construction, pp.
84–88. Theorem 1.18: a Cauchy sequence is bounded in norm, and its masses on a compact `K` are
bounded: for the uniform probability measure `ν` on a ball containing `K`, `U^ν_α ≥ c > 0` on `K`,
so `μ(K) ≤ c⁻¹⟨μ, ν⟩ ≤ c⁻¹‖μ‖_α‖ν‖_α`. A subsequence converges vaguely to a locally finite measure
(Tau Ceti's vague compactness `TauCeti.exists_subseq_tendsto_integral_of_iSup_measure_ne_top`), and
Lemma 1.5 identifies the strong limit. Lemma 1.3 and Theorem 1.17 use the potentials of smooth
functions of §1.2 ([L, Lemma 1.1]). Theorem 1.19: Cartan's spherical shells `ν_k` of alternating
sign have `‖ν_k − ν_l‖_α → 0` but no limit measure.

*Needs:* §§1.1, 1.2, 2.1; Tau Ceti `TauCeti.LocallyFiniteMeasure` and its vague topology,
`TauCeti.exists_subseq_tendsto_integral_of_iSup_measure_ne_top`.

**Checks.**

- `α = 2`, `n ≥ 3`: §2.2 agrees with CapacityAndFinePotentialTheory §3.1's pre-Hilbert space of
  Green energies with `Ω = ℝⁿ`, up to the factor of §2.1's Check.
- The uniform probability measures `μ_k` on `B(k e₁, 1)` tend vaguely to `0` with constant energy,
  and `⟨μ_k, ν⟩ → 0` for each `ν ∈ ℰ_α`, as Lemma 1.4 predicts; they are not strongly Cauchy.

### Dependencies

§2.1 uses §§1.2, 1.3. §2.2 uses §§1.1, 1.2, 2.1 and Tau Ceti's vague compactness.

## Layer 3: capacity and equilibrium

### 3.1 Equilibrium measures of compact sets

Prove, for `n ≥ 1`, `0 < α < n` and compact `K`:

- **Minimizer** (`existsUnique_isRieszEquilibrium`): if `C_α(K) > 0` there is a unique probability
  measure `λ_K` on `K` with `I_α(λ_K) = W_α(K)`; minimizing sequences converge strongly and vaguely
  to it ([L], pp. 131–133).
- **Capacity zero** (`capacity_eq_zero_iff_forall`): `C_α(K) = 0` iff `μ(K) = 0` for every
  `μ ∈ ℰ⁺_α` ([L, Theorem 2.1], p. 133); sets of capacity zero are Lebesgue-null.
- **Frostman properties** (`IsRieszEquilibrium.one_le_rieszPotential`, `.rieszPotential_le_one`):
  `U^{γ_K}_α ≥ 1` approximately everywhere on `K`, `U^{γ_K}_α ≤ 1` on `supp γ_K`, so `U^{γ_K}_α = 1`
  approximately everywhere on `supp γ_K`, and `γ_K(E) = I_α(γ_K) = C_α(K)` ([L], pp. 136–138). (The
  bound `≤ 1` everywhere is §4.1, for `α < 2`.)
- **Variational characterizations** (`capacity_eq_iSup_mass`): `C_α(K)` is the supremum of `μ(K)`
  over positive `μ` on `K` with `U^μ_α ≤ 1` on `supp μ`, `γ_K` being the unique extremal measure
  ([L, Theorem 2.3 and Remark], pp. 138–139, which also characterizes `γ_K` by minimizing
  `sup_{supp μ} U^μ_α` and `‖μ‖² − 2μ(E)`); and the infimum of `I_α(μ)` over positive `μ` with
  `U^μ_α ≥ 1` approximately everywhere on `K` ([L, Lemma 2.2 and Corollary], p. 146).
- **Frostman's theorem on concentrated measures** (`exists_rieszPotential_eq_top`): a nonzero
  positive measure concentrated on a set of inner capacity zero has a potential equal to `∞`
  somewhere on that set ([L, Theorem 2.4], p. 140); a measure with bounded potential charges no set
  of capacity zero.
- **Balls, `α < 2`** (`capacity_closedBall_of_lt_two`): for `n ≥ 1` and `0 < α < min(2, n)`,
  `∫_{|x|<r} (r² − |x|²)^{−α/2}|x − y|^{α−n} dx = π^{n/2+1}/(Γ(n/2) sin(πα/2))` for `|y| ≤ r` ([L,
  Appendix (A.1)], derived pp. 399–400, stated p. 401); hence `λ_{B̄(0,R)}` has density proportional
  to `(R² − |x|²)^{−α/2}` on `B(0, R)` and
  `C_α(B̄(0, R)) = Γ(n/2) R^{n−α}/(Γ(α/2) Γ(1 + (n − α)/2))` ([L, No. 13], p. 163).
- **Properties of capacity** (`capacity_iUnion_le`, `capacity_continuousWithinAt`): on compact sets
  `C_α` is countably subadditive and continuous from the right: for every `ε > 0` there is an open
  `G ⊇ K` with `C_α(K') < C_α(K) + ε` for compact `K ⊆ K' ⊆ G` ([L, No. 5 (1)–(2)], pp. 140–141).

*Proof route.* Landkof's. Existence: vague compactness of probability measures on `K` and lower
semicontinuity of the energy (§1.1). Uniqueness and strong convergence: the parallelogram law in
`ℰ_α` with the energy principle (§2.1) — `‖(μ − μ')/2‖² = ½‖μ‖² + ½‖μ'‖² − ‖(μ + μ')/2‖²`. Frostman
properties: if `U^{λ} < W` on a compact `F ⊆ K` with `C_α(F) > 0`, moving mass to `F` lowers the
energy; this is a first variation in the convex set of probability measures on `K`. Balls: (A.1) is
Landkof's computation by the inversion `|x − y||x* − y| = r² − |y|²`, which maps the ball onto its
exterior, followed by polar coordinates and a Beta integral; for `n = 1` the angular integral is the
sum over the two directions. A probability measure `λ` on `K` of finite energy whose potential is a
constant `W` on `K` is `λ_K`: for `ν` on `K` of finite energy,
`I_α(ν) = I_α(ν − λ) + 2I_α(ν, λ) − I_α(λ) ≥ 2W − W` (§2.1).

*Needs:* §§1.1, 2.1–2.2; Tau Ceti `TauCeti.capacity`, `TauCeti.energy` and their API
(`TauCeti.capacity_ne_zero_iff`, `TauCeti.capacity_eq_zero_iff`, `TauCeti.capacity_mono`,
`TauCeti.energy_cond_le`, `TauCeti.capacity_eq_iSup_isCompact`; newer than the pin, Exact supplier
contracts); Mathlib `EuclideanGeometry.inversion`,
`MeasureTheory.integral_fun_norm_addHaar`, `Real.Gamma_mul_Gamma_one_sub` (balls).

**Checks.**

- `n = 1`, `α = 1/2`, `r = 1`: the integral of the balls item is `π/sin(π/4) = 4.442882…` at
  `y = 0`, `0.3`, `0.9`.
- **Balls, `α ≥ 2`.** For `2 ≤ α < n`, `λ_{B̄(0,R)}` is the uniform measure on `S(0, R)` ([L, No.
  13], p. 163, with the sphere potential of §1.1's Check), and
  `C_α(B̄(0, R)) = √π Γ((n + α)/2 − 1) R^{n−α}/(2^{α−2} Γ(n/2) Γ((α − 1)/2))` ([L, No. 13 and
  footnote 14], p. 163). At `α = 2` this formula and the balls item's both give `R^{n−2}`,
  CapacityAndFinePotentialTheory §3.2's Check
  `cap(B̄(0, r)) = (n − 2)σ_{n−1} · capacity (n − 2) (B̄(0, r))`.
- `n = 3`, `α = 1`: `C₁(B̄(0, R)) = R²/2`.

### 3.2 Capacity of arbitrary sets and capacitability

Prove, for `n ≥ 1` and `0 < α < n`:

- **Null sets of finite-energy measures** (`capacity_eq_zero_iff_forall_measure`,
  `capacity_iUnion_eq_zero`): a set `A` has inner capacity zero (`C_α(K) = 0` for every compact
  `K ⊆ A`) iff `μ_*(A) = 0` for every `μ ∈ ℰ⁺_α`, where `μ_*` is the inner measure; for Borel `A`
  this reads `C_α(A) = 0` iff `μ(A) = 0` for every `μ ∈ ℰ⁺_α`, and a countable union of Borel sets
  of capacity zero has capacity zero ([L, Theorem 2.2 and Corollary], pp. 135–136). Sets of inner
  capacity zero have inner Lebesgue measure zero; Lebesgue-measurable ones are null.
- **Compact and open sets** (`rieszOuterCapacity_eq_capacity`): compact sets and open sets are
  capacitable, `C*_α = C_α` on them; `C*_α` is countably subadditive on arbitrary sets and `C_α` on
  Borel sets ([L, Theorem 2.5 and (2.2.3)], pp. 144–145).
- **Inner equilibrium measure** (Vallée-Poussin; `exists_innerEquilibrium`): if `C_α(A) < ∞` there
  is a unique `γ_A ∈ ℰ⁺_α` with `‖γ_A‖² = γ_A(E) = C_α(A)`, `U^{γ_A}_α ≥ 1` approximately everywhere
  on `A`, `U^{γ_A}_α ≤ 1` on `supp γ_A`, carried by `Ā` ([L, Theorem 2.6], p. 145); moreover
  `U^{γ_A}_α ≥ 1` at every interior point of `A` ([L, Corollary to Theorem 2.6], p. 148, by the
  spatial means of §1.1).
- **Outer equilibrium measure** (Fuglede; `exists_outerEquilibrium`): if `C*_α(A) < ∞` there is a
  unique `γ*_A` with `‖γ*_A‖² = C*_α(A)` and `U^{γ*_A}_α ≥ 1` q.e. on `A` ([L, Theorem 2.7], p.
  149); `A` is capacitable iff `γ_A = γ*_A`.
- **Capacitary inequalities** (`rieszOuterCapacity_setOf_le`): for `ν ∈ ℰ_α` and `m > 0`,
  `C*_α({U^ν ≥ m}) ≤ ‖ν‖²_α/m²`; strong convergence `νᵢ → ν` implies `liminf U^{νᵢ} ≤ U^ν` q.e.;
  `U^ν` is finite q.e. for `ν ∈ ℰ_α` (`rieszPotential_lt_top_rieszQE`) ([L, Lemmas 2.7–2.8 and
  Corollary to Lemma 2.5], pp. 150–152).
- **Increasing sequences** (`rieszOuterCapacity_iUnion_of_monotone`): `C*_α(⋃ Aᵢ) = sup C*_α(Aᵢ)`
  for increasing sequences of arbitrary sets ([L, Lemma 2.10], p. 154).
- **Capacitability** (Choquet; `rieszOuterCapacity_eq_capacity_of_measurableSet`): every analytic
  set, in particular every Borel set, `A` has `C*_α(A) = C_α(A)` ([L, Theorem 2.8], p. 156); a set
  of positive capacity contains a compact set of positive capacity.

*Proof route.* Theorem 2.2 is §3.1's capacity-zero item on each compact `K ⊆ A`, with the inner
regularity of locally finite measures on `E` (Mathlib `MeasurableSet.measure_eq_iSup_isCompact`) and
Tau Ceti's `TauCeti.capacity_eq_iSup_isCompact`; its Corollary is `μ(⋃ Aᵢ) ≤ ∑ μ(Aᵢ) = 0`.
Theorem 2.6 is Mathlib's projection onto the closed convex set of `ℰ⁺_α` of measures with
`U^μ ≥ 1` approximately everywhere on `A` — closed because `ℰ⁺_α` is complete (§2.2), so
`exists_norm_eq_iInf_of_complete_convex` applies inside the incomplete `ℰ_α`. Capacitability: `C*_α`
restricted to the compact space `K₀ = B̄(0, R)` is a Choquet capacity (monotone, continuous along
increasing sequences by Lemma 2.10, continuous along decreasing sequences of compact sets by §3.1's
right continuity), so Tau Ceti's `IsChoquetCapacity.analyticSet_eq_biSup_isCompact` applies; exhaust
`E` by the balls `B̄(0, R)` and use the increasing-sequences item ([L, Lemma 2.10]):
`C*_α(A) = sup_R C*_α(A ∩ B̄(0, R)) = sup_R C_α(A ∩ B̄(0, R)) ≤ C_α(A)`. This is the route of
CapacityAndFinePotentialTheory §3.3 for `α = 2`.

*Needs:* §§1.1, 2.2, 3.1; Tau Ceti `TauCeti.IsChoquetCapacity`, `IsChoquetCapacity.of_compactSpace`,
`IsChoquetCapacity.analyticSet_eq_biSup_isCompact`, `TauCeti.capacity_eq_iSup_isCompact`; Mathlib
`exists_norm_eq_iInf_of_complete_convex`, `MeasureTheory.AnalyticSet`,
`MeasurableSet.measure_eq_iSup_isCompact`.

**Checks.**

- `C*_α(ℚⁿ) = 0`, `C*_α(ℚⁿ ∩ B̄(0, 1))` is `0` although its closure has positive capacity.
- `α = 2`, `n ≥ 3`: `C*₂ = ((n − 2)σ_{n−1})⁻¹ · cap*`, CapacityAndFinePotentialTheory §3.3's
  `outerGreenCapacity` on `Ω = ℝⁿ`.
- CapacityAndFinePotentialTheory §8.2: for compact `K` and `0 < α < n`,
  `Ṙ_{α/2,2}(K) = c_{n,α}⁻¹ C_α(K)` (its own Check); for `n = 3`, `α = 2`, `K = B̄(0, r)`, both
  sides are `4πr`.

### Dependencies

§3.1 uses §§1.1, 2.1–2.2 and Tau Ceti's capacity. §3.2 uses §§1.1, 2.2, 3.1 and Tau Ceti's Choquet
capacitability.

## Layer 4: the Robin case

Throughout, `n ≥ 2` and `0 < α < 2` (Conventions: `α = 2` is CapacityAndFinePotentialTheory's),
except the first item of §4.1, which states its own range for `α ≥ 2`.

### 4.1 Subharmonicity of potentials and the first maximum principle

Prove:

- **Harmonicity type** (`rieszPotential_isSubharmonicOn_compl_support`): for `0 < α < n` and
  α-tempered `μ ≠ 0`, `U^μ_α` is superharmonic on `E` if `2 ≤ α`, and subharmonic on `E ∖ supp μ` if
  `α ≤ 2` (harmonic there if `α = 2`) ([L, Theorem 1.4], p. 66), in the sense of
  CapacityAndFinePotentialTheory's `IsSuperharmonicOn`/`IsSubharmonicOn`.
- **First maximum principle** (Frostman; `rieszPotential_le_of_ae_le`): if `U^μ_α ≤ M` `μ`-a.e.,
  then `U^μ_α ≤ M` everywhere ([L, Theorem 1.10], p. 71).
- **Equilibrium potential** (`IsRieszEquilibrium.rieszPotential_le_one_of_le_two`): `U^{γ_K}_α ≤ 1`
  everywhere and `= 1` approximately everywhere on `K` ([L], pp. 136–137, property (c')).

*Proof route.* Theorem 1.4: `Δ|x|^{α−n} = (α − n)(α − 2)|x|^{α−n−2}` off `0`, and integrate. Theorem
1.10: by §1.1's approximation, reduce to compactly supported `μ` with continuous potential; then
`U^μ_α − M` is subharmonic off `supp μ`, `≤ 0` on `supp μ` and tends to `−M` at infinity, so the
classical minimum principle for the superharmonic function `M − U^μ_α`
(CapacityAndFinePotentialTheory §1.1) gives `≤ 0`.

*Needs:* §§1.1, 3.1; CapacityAndFinePotentialTheory §1.1 (`IsSuperharmonicOn`, `IsSubharmonicOn`,
the minimum principle).

**Checks.**

- For `α > 2` the first maximum principle fails: `n = 5`, `α = 3`, `μ` uniform on `S(0, 1)` has
  `U^μ_α = 3/4` on `supp μ` (the sphere potential of §1.1's Check) and `U^μ_α(0) = 1`.
- For `α < 2` it holds on the same example: `n = 3`, `α = 3/2`, `U^μ_α = √2` on the sphere and
  `U^μ_α(0) = 1 ≤ √2`.
- For `α < 2`, the equilibrium measure `γ` of `B̄(0, 1)` (§3.1) has potential `1` on the ball and
  `< 1` outside, and `λ = γ/C_α(B̄(0, 1))` has potential `W_α(B̄(0, 1))` on the ball.

### 4.2 α-superharmonic functions

For `0 < α < 2`, `α < n`, and `r > 0`, M. Riesz's **exterior sweeping measure** of `B(0, r)` is the
probability measure
`ε^{(r)}_α(dx) = Γ(n/2) π^{−n/2−1} sin(πα/2) r^α (|x|² − r²)^{−α/2} |x|^{−n} 1_{|x|>r} dx`
(`rieszSweep n α r`, [L, (1.6.2)], p. 112). Prove:

- **Sweeping identity** (`rieszPotential_rieszSweep`): `U^{ε^{(r)}_α}_α(x) = |x|^{α−n}` for
  `|x| ≥ r` and `≤ |x|^{α−n}` for `|x| < r` ([L, (1.6.1)], p. 112; Appendix (A.3)–(A.4), p. 401).
- **Riesz integrals** (`integral_ball_riesz`): with `κ = π^{n/2+1}/(Γ(n/2) sin(πα/2))`, §3.1's ball
  integral (A.1), and ([L, Appendix], pp. 401–402):
  - (A.2): `∫_{|x|<r} (r² − |x|²)^{−α/2}|x − y|^{α−n} dx < κ` for `|y| > r`;
  - (A.3)–(A.4): `∫_{|y|>r} r^α(|y|² − r²)^{−α/2}|y|^{−n}|x − y|^{α−n} dy` equals `κ|x|^{α−n}` for
    `|x| ≥ r` and is `< κ|x|^{α−n}` for `|x| < r`;
  - (A.5): for `|x₀| < r ≤ |x|`,
    `∫_{|y|>r} (r² − |x₀|²)^{α/2}(|y|² − r²)^{−α/2}|y − x₀|^{−n}|x − y|^{α−n} dy = κ|x − x₀|^{α−n}`;
  - (A.6): for `|x| ≤ r < |x₀|`,
    `∫_{|y|<r} (|x₀|² − r²)^{α/2}(r² − |y|²)^{−α/2}|y − x₀|^{−n}|x − y|^{α−n} dy = κ|x − x₀|^{α−n}`;
  - the exterior Poisson kernel `P_r(y, x) = κ⁻¹(|x|² − r²)^{α/2}(r² − |y|²)^{−α/2}|x − y|^{−n}`
    (`|y| < r < |x|`, [L, (1.6.11)], p. 121) satisfies
    `∫_{|y|<r} P_r(y, x)|y₀ − y|^{α−n} dy = |y₀ − x|^{α−n}` for `|y₀| < r` ([L, (1.6.12)], p. 121):
    (A.6) divided by `κ`.
- **Definition** (`IsAlphaSuperharmonic α f`): `f : E → ℝ≥0∞` is α-superharmonic when it is lower
  semicontinuous, `≢ ∞`, `∫_{|x|>1} f(x)|x|^{−n−α} dx < ∞`, and `(ε^{(r)}_α ∗ f)(x) ≤ f(x)` for all
  `x` and `r > 0`; `f` satisfying `∫_{|x|>1} |f(x)||x|^{−n−α} dx < ∞` ([L, (1.6.4)]) is **α-harmonic
  at `x₀`** when it is continuous in a neighbourhood of `x₀` and `(ε^{(r)}_α ∗ f)(x₀) = f(x₀)` for
  all sufficiently small `r > 0`, and α-harmonic in `G` when it is so at every point of `G` ([L, No.
  20, (1.6.6)], p. 113).
- **Potentials** (`isAlphaSuperharmonic_rieszPotential`): for α-tempered `μ ≠ 0`, `U^μ_α` is
  α-superharmonic, and α-harmonic off `supp μ` ([L, (1.6.5)], p. 113).
- **Closure properties** (`IsAlphaSuperharmonic.add`, `.add_const`, `.const_mul`, `.iSup_monotone`,
  `.integral`, `.min`): sums, addition of a constant `c ≥ 0` and multiplication by `c ≥ 0`
  (immediate from the definition, `ε^{(r)}_α` being a probability measure), increasing limits and
  `f ∗ μ` for positive `μ`, provided the limit (respectively `f ∗ μ`) is not `≡ ∞` ([L,
  properties (iii)–(iv)], p. 114), and the minimum of two ([L, No. 25], p. 129);
  `r ↦ ε^{(r)}_α ∗ f` is nonincreasing ([L, Corollary to Lemma 1.14], p. 126). In particular
  `U^ν_α + c` is α-superharmonic for α-tempered `ν` and `c ≥ 0`, so the domination principle below
  applies to it.
- **Minorant principle** (`IsAlphaSuperharmonic.le_of_le_on`): if `f` is α-superharmonic, `h` is
  α-harmonic in an open `G` and continuous on `Ḡ`, `f ≥ h` on `Gᶜ`, and, when `G` is unbounded,
  `liminf (f − h) ≥ 0` as `|x| → ∞` in `G`, then `f ≥ h` in `G`; if moreover `f(x₀) = h(x₀)` at some
  `x₀ ∈ G`, then `f = h` Lebesgue-a.e. on `E` ([L, Theorem 1.28], pp. 114–115; Landkof's `Ω` may
  have `∞` on its boundary, and Theorem 1.29 applies it to the complement of a compact set).
- **Domination principle for `α < 2`** (`IsAlphaSuperharmonic.rieszPotential_le`): if `μ` has
  `U^μ_α < ∞` `μ`-a.e. and `U^μ_α ≤ f` `μ`-a.e. for an α-superharmonic `f`, then `U^μ_α ≤ f`
  everywhere ([L, Theorem 1.29], pp. 115–116).
- **Second maximum principle** (`rieszPotential_le_of_ae_le_rieszPotential`): if `μ ∈ ℰ⁺_α`, `ν` is
  positive and `U^μ_α ≤ U^ν_α` `μ`-a.e., then `U^μ_α ≤ U^ν_α` everywhere: the previous item with
  `f = U^ν_α` ([L], p. 129; (1.5.12), p. 111, for `α = 2`).

*Proof route.* Landkof's, with the explicit integrals of the Appendix computed by polar coordinates
and Beta integrals (`Real.Gamma_mul_Gamma_one_sub`); the Kelvin transform of §1.4 gives (A.3)–(A.6)
from (A.1)–(A.2). (A.2) is the argument of Theorem 1.10: the integral `h(y)` of (A.2) is the
potential of a positive measure carried by `B̄(0, r)`, so for `α < 2` it is subharmonic on the
connected open set `{|y| > r}` (§4.1's first item), continuous up to `|y| = r`, equal to `κ` there
by (A.1), and tends to `0` at infinity; the minimum principle (CapacityAndFinePotentialTheory §1.1)
for `κ − h` gives `h ≤ κ`. The inequality is strict: the set where `h = κ` is open in `{|y| > r}` by
the sub-mean-value property and closed by continuity, so it is empty, since `h → 0`. Landkof, p.
401, writes "superharmonic" at this step; the function is subharmonic. For `α = 2` the domination
principle is CapacityAndFinePotentialTheory §5.1's on `ℝⁿ`, `n ≥ 3`, after the kernel conversion of
§2.1's Check.

*Needs:* §§1.1, 1.4, 3.1, 4.1; CapacityAndFinePotentialTheory §1.1 (subharmonic functions, the
minimum principle); Mathlib `MeasureTheory.Measure.toSphere`,
`MeasureTheory.integral_fun_norm_addHaar`, `Real.Gamma_mul_Gamma_one_sub`.

**Checks.**

- `ε^{(r)}_α(E) = 1`: `σ_{n−1} r^α ∫_r^∞ (ρ² − r²)^{−α/2}ρ^{−1} dρ = σ_{n−1} π/(2 sin(πα/2))`.
- `n = 3`, `α = 1`, `r = 1`: `U^{ε^{(1)}_1}_1(0) = 1/2` and `U^{ε^{(1)}_1}_1(x) = 1/|x|²` for
  `|x| ≥ 1`.
- `ε^{(r)}_α → δ₀` vaguely as `r → 0`, and tends to the uniform measure on `S(0, r)` as `α → 2`.
- `μ = λ_{B̄(0,1)}` and `ν = W δ₀` with `W = W_α(B̄(0, 1))` satisfy `U^μ_α = W ≤ U^ν_α` on `supp μ`,
  so `U^μ_α(x) ≤ W|x|^{α−n}` everywhere; letting `|x| → ∞` gives `W ≥ 1`, e.g.
  `W = Γ(α/2)Γ(1 + (n − α)/2)/Γ(n/2) = 2` for `n = 3`, `α = 1`.
- With §1.3: `ε^{(r)}_α`, not the uniform measure on the sphere, is the measure whose potential
  agrees with that of `δ₀` on `{|x| ≥ r}` (sweeping identity); it differs from `δ₀` inside, so for
  `α < 2` too, equal potentials outside a ball do not force equal measures.

### Dependencies

§4.1 uses §§1.1, 3.1 and CapacityAndFinePotentialTheory §1.1. §4.2 uses §§1.1, 1.4, 3.1, 4.1 and
CapacityAndFinePotentialTheory §1.1.

## Downstream consumers

- **CoulombAndRieszGases** consumes §1.1 (spatial means), §1.2 (the Fourier transform of the
  kernel), §2.1 (positive definiteness of the energy), §3.1 (the equilibrium measure and capacity of
  the ball for `α < 2`, i.e. `d − 2 < s < d`), §3.2 (capacitability and the null sets of
  finite-energy measures, to pass between inner and outer exceptional sets), §4.1 (subharmonicity of
  potentials and the first maximum principle) and §4.2 (the domination principle). It owns the
  energy problem with an external field, in Serfaty's normalization `g = |x|^{−s}/s` (`α = d − s`).

## Scope and ownership

This roadmap owns: the potential theory of the bare Riesz kernel `|x − y|^{α−n}` on `ℝⁿ` for `n ≥ 1`
and `0 < α < n`, except where `α = 2` (below): lower semicontinuity, descent, Vasilesco's continuity
principle; the Fourier transform of the kernel and the composition formula; the uniqueness theorem;
the Kelvin transform of measures; the energy principle and Cartan's completeness theorem;
equilibrium measures, Frostman properties, inner and outer capacity, capacitability and the capacity
of balls for `α < 2`; for `0 < α < 2`, the maximum and domination principles, α-superharmonic
functions and the explicit Riesz integrals of the ball.

- **CapacityAndFinePotentialTheory** owns the classical case `α = 2` (`n ≥ 3`) and the plane:
  superharmonic functions, the Riesz decomposition, Green functions, Green energy and capacity,
  polar sets, balayage, the Dirichlet problem, thinness, Wiener's criterion, and §8.2's Bessel and
  Riesz `L²`-capacities. This roadmap states its general-order results for every `α`, so that the
  case `α = 2` of Layers 1–3 is proved here a second time only as a specialization; the Robin-case
  statements of Layer 4 are restricted to `α < 2` and consume CapacityAndFinePotentialTheory for
  `α = 2` (for instance its §5.1 domination principle, the case `α = 2` of §4.2's). The agreements
  are Checks (§§1.2, 2.1, 2.2, 3.1, 3.2). §8.2's `rieszKernel` and `rieszCapacity` are a different
  normalization (Conventions); this roadmap defines neither and uses them only in Checks.
- **NewtonianPotentialAndKelvinTransform** owns the Kelvin transform of functions and Newton's shell
  theorem (`α = 2`); §1.4 is the measure version for every order.
- **ProjectionsSlicesAndKakeya** §1.1 owns the definition of `capacity s` on metric spaces, which is
  Tau Ceti's `TauCeti.capacity`; this roadmap uses it with `s = n − α`.

- **CoulombAndRieszGases** owns the macroscopic equilibrium problem with external field for every
  `−2 < s < d` in its normalization, including the logarithmic kernel `s = 0` in every dimension
  (existence, uniqueness, compact support, the Frostman characterization, necessary and sufficient),
  and radial-field tools (potentials and energies of uniform measures on spheres).
- Outside this roadmap: Landkof's classical chapters, owned by CapacityAndFinePotentialTheory (Ch. I
  §§2, 5; Ch. III §1 Theorems 3.2–3.5; Ch. IV §§1–4, including Keldysh's operator approach); the
  line `n = 1` for Layer 4; the Riesz measure `(−Δ)^{α/2}f` of an α-superharmonic function ([L,
  Lemmas 1.9–1.10], pp. 116–117), M. Riesz's representation theorem, minima of potentials and
  Theorem 1.32 ([L, Theorems 1.30–1.32], pp. 117–129); the energy problem with an external field
  ([S, Theorem 2.1], after Saff–Totik), owned by CoulombAndRieszGases; strong subadditivity and the
  alternating property ([L, No. 5 (3)], pp. 141–142); the supports of equilibrium measures and the
  reduced kernel ([L], p. 164); capacity under contractions and inversions and discrete energies
  ([L, Theorem 2.9, (2.3.2)–(2.3.4)], pp. 158–162); α-polar sets and the Evans–Deny theorem,
  strengthened uniqueness, quasi-continuity and approximation by continuous potentials ([L, Theorems
  3.1, 3.6–3.7 and Lemma 3.1], pp. 178–189); sequences of potentials ([L, Theorems 3.8–3.12], pp.
  190–196); the Hausdorff-measure criteria and Cartan's covering estimate ([L, Theorems 3.13–3.15],
  pp. 196–203), energy versus Hausdorff measure being FractalGeometry §3.3's; balayage, the α-Green
  function, the α-harmonic measure, the Dirichlet problem for α-harmonic functions and balayage onto
  Borel sets ([L, Ch. IV §§5–6]); equilibrium measures of unbounded sets, Wiener's criterion,
  irregular points, thinness and the fine topology ([L, Ch. V]); the negative and complex orders of
  Ch. I §1 beyond Lemma 1.1; distributions of finite energy, the non-Robin equilibrium distributions
  for `α > 2`, general kernels and Dirichlet spaces (Ch. VI); the capacity tables of Ch. II No. 14
  and No. 17.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure`, `IsLocallyFiniteMeasure`, `MeasureTheory.Measure.support`,
  `MeasureTheory.ProbabilityMeasure` and its topology, `MeasureTheory.lintegral_liminf_le`,
  `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_prod`, `MeasureTheory.AnalyticSet`,
  `MeasurableSet.measure_eq_iSup_isCompact`.
- `fourier_gaussian_innerProductSpace`, the Fourier transform `𝓕` (`VectorFourier.fourierIntegral`),
  `SchwartzMap`.
- `Real.Gamma`, `Real.Gamma_mul_Gamma_one_sub`, `integral_rpow_mul_exp_neg_mul_rpow`.
- `MeasureTheory.Measure.toSphere`, `MeasureTheory.integral_fun_norm_addHaar`.
- `exists_norm_eq_iInf_of_complete_convex`.
- `EuclideanGeometry.inversion`, `EuclideanGeometry.dist_inversion_inversion`.

### From Tau Ceti

- `TauCeti.rieszPotential` (`TauCeti/MeasureTheory/Integral/RieszPotential/Basic.lean`).
- `TauCeti.exists_subseq_tendsto_integral_of_iSup_measure_ne_top`
  (`TauCeti/MeasureTheory/Measure/Prokhorov.lean`).
- `TauCeti.LocallyFiniteMeasure`, its vague topology and
  `TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`
  (`TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/{Basic,Topology}.lean`); bounds for the
  masses of compact sets under vague convergence (`TauCeti/MeasureTheory/Measure/Vague.lean`);
  Lusin's theorem `Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`.
- `TauCeti.IsChoquetCapacity`, `IsChoquetCapacity.of_compactSpace`,
  `IsChoquetCapacity.analyticSet_eq_biSup_isCompact`
  (`TauCeti/MeasureTheory/Constructions/Polish/Capacitability.lean`).
- `TauCeti.energy`, `TauCeti.capacity` and their API `TauCeti.capacity_ne_zero_iff`,
  `TauCeti.capacity_eq_zero_iff`, `TauCeti.capacity_mono`, `TauCeti.energy_cond_le`,
  `TauCeti.capacity_eq_iSup_isCompact` (`TauCeti/MeasureTheory/Measure/RieszCapacity.lean`). This
  file is on Tau Ceti's main branch and newer than this repository's Tau Ceti pin, so
  `Suggested.lean` copies the definitions `energy` and `capacity` verbatim; the facts are those that
  ProjectionsSlicesAndKakeya §1.1 states.
- `kelvinTransform` (`TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.lean`), for Checks.

### From TauCetiRoadmap.CapacityAndFinePotentialTheory

- §1.1: `IsSuperharmonicOn`, `IsSubharmonicOn`, and the minimum principle (§§4.1–4.2).
- For comparison (Scope and §4.2's route): §5.1's domination principle, the case `α = 2`.
- For Checks: §3.1's `greenEnergy`, §3.2's capacity of balls, §3.3's `outerGreenCapacity`, §8.2's
  `rieszKernel` and `rieszCapacity`.

### From TauCetiRoadmap.ProjectionsSlicesAndKakeya

- §1.1: the definition of `capacity s` on metric spaces (Tau Ceti's `TauCeti.capacity`), and the
  energy of the uniform measure on `[0, 1]` (Check of §2.1).

### From TauCetiRoadmap.NewtonianPotentialAndKelvinTransform

- Layer 1: the Kelvin transform of functions (Checks of §1.4); §4.1: Newton's shell theorem (Check
  of §1.3).

## References

- [L] N. S. Landkof, *Foundations of Modern Potential Theory*, Grundlehren der mathematischen
  Wissenschaften 180, Springer, 1972, [zbMATH 0253.31001](https://zbmath.org/?q=an:0253.31001).
- [S] S. Serfaty, *Lectures on Coulomb and Riesz gases*, 2024, arXiv:2407.21194.
