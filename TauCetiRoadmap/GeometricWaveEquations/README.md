# Roadmap: geometric wave equations

**Summary.** Build the Cauchy theory of the wave equations of geometry and gauge theory: wave maps
from Minkowski space `ℝ^{1+d}` into a compact Riemannian manifold, the Yang–Mills–Higgs,
Yang–Mills and Maxwell–Klein–Gordon equations on `ℝ^{1+3}`, and the Zakharov system. The quadratic
terms of the first four are **null forms**, such as `Q₀(φ, ψ) = ∂_tφ∂_tψ − ∇φ·∇ψ`, which vanish on
pairs of parallel plane waves; the Zakharov system, whose coupling `nu`, `Δ|u|²` is not a null
form, is solved in the restriction spaces of the paraboloid and the cone (Layer 12). The roadmap
proves the bilinear estimates that null forms satisfy for free waves and in
the wave Sobolev spaces `H^{s,θ}`, and uses them, together with gauges adapted to each equation, to
solve the equations at or near the regularity that scaling leaves invariant.

The headline theorems are these.

- **Null-form estimates.** For free waves `φ, ψ` on `ℝ × E`, `‖Q₀(φ, ψ)‖_{L²}` is bounded by the
  product of the `Ḣ^{(d+1)/2} × Ḣ^{(d−1)/2}` norm of the data of `φ` and the `Ḣ¹ × L²` norm of
  those of `ψ` (Klainerman and Machedon in `d = 3`, Foschi and Klainerman in every dimension), while
  `∂_t(φψ)` admits no such bound.
- **Wave Sobolev spaces.** For `d ≥ 2`, `s > d/2` and `1/2 < θ ≤ s − (d − 1)/2`, the space `H^{s,θ}`
  with weight `⟨ξ⟩^s⟨|τ| − |ξ|⟩^θ` is an algebra, and `Q₀` maps `𝓗^{s,θ} × 𝓗^{s,θ}`, the functions
  with `u, ∂_tu` in `H^{s,θ} × H^{s−1,θ}`, into `H^{s−1,θ−1}` (Klainerman and Selberg).
- **Local theory of wave maps.** For `d ≥ 2` and `s > d/2`, data in `H^s × H^{s−1}` have unique
  local wave maps that depend Lipschitz continuously on the data, and for maps into `S³` in `d = 3`
  the problem is ill posed below `d/2`.
- **Global wave maps.** Small smooth data in `d = 3` (Christodoulou, Sideris) and all smooth data in
  `d = 1` have global smooth wave maps. Data small in the critical space `Ḣ^{d/2} × Ḣ^{d/2−1}` have
  global wave maps: in `d ≥ 4` through the Coulomb gauge of a frame (Shatah and Struwe; Nahmod,
  Stefanov and Uhlenbeck), into spheres in `d ≥ 5` and then in every `d ≥ 2` through a microlocal
  gauge (Tao), and into compact targets through Tataru's function spaces, with scattering for small
  data in the Besov space `Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}` when `d = 2, 3`.
- **Gauge theories.** Smooth Yang–Mills–Higgs fields on `ℝ^{1+3}` with compactly supported data are
  global (Eardley and Moncrief). The Maxwell–Klein–Gordon equation is globally well posed in the
  energy space in the Coulomb gauge (Klainerman and Machedon) and, with a mass, has unique global
  finite-energy solutions in the Lorenz gauge (Selberg and Tesfahun). Yang–Mills fields of finite
  energy that are locally `H¹` have unique global developments in the temporal gauge (Klainerman and
  Machedon).
- **The Zakharov system.** The system `i∂_tu + Δu = nu`, `Pn = Δ|u|²` is locally well posed in
  Sobolev spaces (Ginibre, Tsutsumi and Velo), and has global solutions in the energy space in
  `d = 2` when `‖u₀‖₂ < ‖Q‖₂` for the ground state `Q`, and in `d = 3` for small data
  (Bourgain and Colliander).

The roadmap rests on **SemilinearWaveEquations** for the wave operator, its propagators,
classical solutions, finite speed of propagation and the null condition; on **PDE** for the
Sobolev embeddings, Littlewood–Paley theory, Besov spaces and the Strichartz estimates; and on
**FourierRestrictionSpacesAndKdV** for the restriction spaces `X^{w,b}_h` and their linear theory.
**YangMillsConnectionsAndCaloricGauge** supplies structure groups, gauge transformations and
Uhlenbeck's Coulomb gauge on balls, and **SobolevMapsBetweenManifolds** the smooth retraction
onto a compact submanifold of `ℝ^m`.

Layers 1 and 2 are the linear and bilinear estimates: null forms for free waves, and the spaces
`H^{s,θ}`. Layers 3 to 8 are wave maps: the equation and its local theory (Layer 3), small smooth
data in `d = 3` and all smooth data in one dimension (Layer 4), small critical data in `d ≥ 4` by
Coulomb frames (Layer 5), the frequency envelopes and microlocal gauge of Tao in `d ≥ 5` (Layer 6),
the null-frame spaces of Tao and Tataru (Layer 7), and small critical data in every dimension (Layer
8). Layers 9 to 11 are gauge theories on `ℝ^{1+3}`: smooth Yang–Mills–Higgs fields, the
Maxwell–Klein–Gordon equation at finite energy, and the Yang–Mills equation at finite energy. Layer
12 is the Zakharov system.

## Conventions

- **Space and functions.** As in SemilinearWaveEquations, `E` is a finite-dimensional real inner
  product space of dimension `d ≥ 1` with Mathlib's Lebesgue measure; points of space-time
  `ℝ × E` are `(t, x)`, with `x⁰ = t` and `x¹, …, x^d` the coordinates of an orthonormal basis.
  Space-time `ℝ × E` carries the Euclidean structure of `WithLp 2 (ℝ × E)` when it is Fourier
  transformed. Indices `α, β` run from `0` to `d` and `i, j, k` from `1` to `d`, raised and lowered
  with the Minkowski metric `diag(−1, 1, …, 1)`, so `∂^αφ∂_αψ = −∂_tφ∂_tψ + ∇φ·∇ψ`.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx` in space, and the same
  transform on `ℝ × E` in the variables `(τ, ξ)`; `D = (−Δ)^{1/2}` is the multiplier `2π|ξ|`.
- **Sobolev spaces.** `H^s` carries `∫ (1 + |ξ|²)^s |f̂(ξ)|² dξ`, as Mathlib's
  `TemperedDistribution.MemSobolev s 2` and `BesselPotentialSpace`; for `s = 1` it is equivalent to
  `‖f‖₂² + ‖∇f‖₂²`. `Ḣ^s` carries `∫ (2π|ξ|)^{2s}|f̂(ξ)|² dξ`, so `‖f‖_{Ḣ¹} = ‖∇f‖₂`. The data of a
  solution `φ` of a second-order equation are `φ[0] = (φ(0), ∂_tφ(0))`.
- **The operator.** `P = ∂_t² − Δ`, as in SemilinearWaveEquations. Klainerman and Machedon, Foschi
  and Klainerman, Klainerman and Selberg, Tao, Tataru's articles of 2001 and 2005, Christodoulou,
  and Shatah and Struwe's book write `□ = −P`; Tataru's survey of 2004, Sideris, Shatah and Struwe's
  article of 2002, Selberg and Tesfahun, Ginibre, Tsutsumi and Velo, and Bourgain and Colliander
  write `□ = P`. Each section restates its sources in the present sign.
- **Null forms.** `Q₀(φ, ψ) = ∂_tφ∂_tψ − ∇φ·∇ψ` and `Q_{αβ}(φ, ψ) = ∂_αφ∂_βψ − ∂_βφ∂_αψ`, so that
  `2Q₀(φ, ψ) = P(φψ) − φPψ − ψPφ` (§1.1). The sources write `Q₀ = ∂^αφ∂_αψ`, which is `−Q₀` here.
- **Wave maps.** In Layers 3–8, `N ⊆ ℝ^m` is a compact smooth submanifold without boundary with
  second fundamental form `II`, and a wave map `u : I × E → N` satisfies
  `Pu = II(u)(∂_tu, ∂_tu) − Σ_j II(u)(∂_ju, ∂_ju)` (§3.1); into the unit sphere this is
  `Pu = (|∇u|² − |∂_tu|²)u`. Tataru (2005) writes the equation with `S = −II`, and Shatah and
  Struwe's article with `B = −II`.
- **Gauge theory.** In Layers 9–11 the structure group is `(r, G, ⟨·,·⟩)` with `G ⊆ U(r)` (Layer 9),
  potentials are `𝔤`-valued `1`-forms `A = A_α dx^α`, `D_α = ∂_α + [A_α, ·]` on `𝔤`-valued functions
  and `F_{αβ} = ∂_αA_β − ∂_βA_α + [A_α, A_β]`. The temporal gauge is `A₀ = 0`, the Coulomb gauge
  `Σ_j ∂_jA_j = 0` and the Lorenz gauge `∂^αA_α = 0`. The Maxwell–Klein–Gordon equation is the case
  `G = U(1)`, with `A_α = ia_α`, `D_α = ∂_α + ia_α` and the equations
  `∂^αF_{αβ} = Im(φ̄D_βφ)`, `D^αD_αφ = m²φ` (Layer 10).
- **The Zakharov system.** `i∂_tu + Δu = nu` and `Pn = Δ|u|²` for complex `u` and real `n`, with
  the Schrödinger sign of NonlinearSchrodingerEquations (Layer 12).
- **Sources.** Sources with other normalizations are restated in these conventions, and their slips
  are named in the sections that use them. Klainerman and Selberg (2002), Tao's two articles on wave
  maps, Selberg and Tesfahun, Oh, and Bejenaru, Herr, Holmer and Tataru are cited by the pages of
  their arXiv versions, and Tataru (2001) by the pages of Tataru's preprint; the other articles
  and the books are cited by their printed pages.
- **Constants.** `A ≲ B` means `A ≤ CB` with `C` depending only on `d`, the target `N` or the
  structure group, and the exponents named.
- **In `Suggested.lean`.** `timeDeriv` is `∂_t` and `waveOp` is `P`, acting on functions of
  `(t, x)`. `homSobolevSq` and `sobolevSq` give the squares of the `Ḣ^s` and `H^s` norms of a
  complex function, and `homSobolevSqVec` and `sobolevSqVec` sum them over the components of an
  `ℝ^m`-valued function. `nullFormQ₀` is `Q₀` of real functions, and `IsFreeWave` says that a smooth
  function solves `Pu = 0` with Schwartz data. `waveSobolevSq s θ` is the square of the `H^{s,θ}`
  norm of a function on `WithLp 2 (ℝ × E)`, through its space-time Fourier transform, `stTimeDeriv`
  is `∂_t` there and `nullFormST` is `Q₀` on space-time. For a set `N ⊆ ℝ^m`, `IsSmoothRetract N`
  says that `N` is compact and is the image of a smooth retraction of an open neighbourhood,
  `IsWaveMapOn N I u` says that `u` is smooth on `I × E` with values in `N` and that `Pu` is
  orthogonal to the tangent cone of `N` at `u`, and `IsWaveMapData N p f g` says that `f` and `g`
  are smooth, `f − p` and `g` are compactly supported, `f` takes values in `N` and `g(x)` is tangent
  to `N` at `f(x)`. `E3` is `EuclideanSpace ℝ (Fin 3)`, on which `partialDeriv` is `∂_j`,
  `ymCurvature` is `F_{jk}` and `covDeriv` is `D_j` for matrix-valued potentials; there
  `IsTemporalYangMills` (as `IsTemporalYangMills r I A`) is a smooth solution of the Yang–Mills
  equation in the temporal gauge with values in the skew-Hermitian matrices, including the
  constraint. `mkgCov` and `mkgCov₀` are `D_j` and `D₀` of the Maxwell–Klein–Gordon equation, and
  `IsMKGSolution` (as `IsMKGSolution I a₀ a φ`) is a smooth solution of its massless form with
  potential `(a₀, a)`; `IsSmoothCoulombMKG` adds the Coulomb gauge, decay of the potentials and
  square-integrable derivatives of the fields (§10.2). `mkgNormSq` is the sum of the squares of the
  four norms in `𝓘` of §10.2, and `MemHInfty` says that every derivative of a function is square
  integrable. `IsZakharovSolution I u n V` is a smooth solution of the Zakharov system in the
  Hamiltonian form of Layer 12, `zakharovEnergySq` is the square of its energy norm,
  `zakharovHamiltonian` is the Hamiltonian `H` of §12.1 on Schwartz data, and `zakharovGN` is the
  best constant `C_GN` of §12.3.

## Layer 1: null forms and bilinear estimates for free waves

### 1.1 Null forms

For `C¹` functions `φ, ψ` on `ℝ × E` define

    Q₀(φ, ψ) = ∂_tφ∂_tψ − ∇φ·∇ψ,    Q_{αβ}(φ, ψ) = ∂_αφ∂_βψ − ∂_βφ∂_αψ  (0 ≤ α < β ≤ d),

with `x⁰ = t` and `x¹, …, x^d` the coordinates of an orthonormal basis of `E` (`nullFormQ₀`). Their
symbols are the null forms of SemilinearWaveEquations §6.4. Prove:

- **The identity.** For `C²` functions, `2Q₀(φ, ψ) = P(φψ) − φPψ − ψPφ` (`two_mul_nullFormQ₀`). So
  for free waves `Q₀(φ, ψ) = ½P(φψ)`.
- **Symbols on the cone.** For `η, ζ ∈ E`,

      2(|η||ζ| − η·ζ) = (|η| + |ζ| + |η + ζ|)(|η| + |ζ| − |η + ζ|),
      2(|η||ζ| + η·ζ) = (|η + ζ| + |η| − |ζ|)(|η + ζ| − |η| + |ζ|),
      ||η|ζ − |ζ|η|² = |η||ζ|(|η| + |ζ| + |η + ζ|)(|η| + |ζ| − |η + ζ|),

  and, with an absolute constant, `|η ∧ ζ|² ≲ |η||ζ||η + ζ|(|η| + |ζ| − |η + ζ|)` and
  `|η ∧ ζ|² ≲ |η||ζ||η + ζ|(|η + ζ| − ||η| − |ζ||)`. Since
  `|η| + |ζ| − |η + ζ| ≈ min(|η|, |ζ|)∠(η, ζ)²`, `Q₀` of two waves travelling in the directions `η`
  and `ζ` carries the factor `∠(η, ζ)²`, and `Q_{ij}`, `Q_{0j}` carry the factor `∠(η, ζ)`.
- **Invariance.** `Q₀` is invariant under the Lorentz group, and the span of the `Q_{αβ}` is
  invariant under it.

See Foschi and Klainerman, *Ann. Sci. École Norm. Sup.* (4) 33 (2000) 211–274 (FK), Definition 13.1
and Lemma 13.2, (70)–(75), p. 250, with the identities on p. 251, and the proof of Corollary 13.3,
p. 251, for the identity; Klainerman and Machedon, *Comm. Pure Appl. Math.* 46 (1993) 1221–1268
(KM93), (1.4a)–(1.4b), p. 1222; and Tao, *Nonlinear Dispersive Equations: Local and Global
Analysis*, CBMS 106, (6.28), p. 293, for the angle heuristic. These sources write `□ = −P` and
`Q₀ = ∂^αφ∂_αψ = −∂_tφ∂_tψ + ∇φ·∇ψ`, which is minus ours, so the identity has the same form in both
conventions. KM93, p. 1233, writes `Q₀(φ₊, ψ₊) = □(φ₊ψ₊)` for free waves, missing the factor `½`.
Klainerman and Selberg, *Commun. Contemp. Math.* 4 (2002) 223–295, arXiv:math/0101118v1 (KS02),
p. 2, print `Q_{ij}(φ, ψ) = ∂_iφ∂_jψ − ∂_iφ∂_jψ`, which is `0`; the definition above is meant.

Route: Leibniz's rule for the identity; the symbol identities by squaring, and the bounds for
`|η ∧ ζ|² = (|η||ζ| − η·ζ)(|η||ζ| + η·ζ)` from them. `Q₀` is the Minkowski product of the space-time
gradients and the `Q_{αβ}` are the components of `dφ ∧ dψ`, which gives the invariance.

**Checks.**

- Plane waves: for `φ = cos a` and `ψ = cos b` with `a = 2π(t|η| + x·η)` and `b = 2π(t|ζ| + x·ζ)`,
  `Q₀(φ, ψ) = 2π²(|η||ζ| − η·ζ)(cos(a − b) − cos(a + b))`, which vanishes when `η` and `ζ` point in
  the same direction and is largest when they are opposite.
- `Q₀(φ, φ) = (∂_tφ)² − |∇φ|²`, and Nirenberg's transformation of SemilinearWaveEquations §6.4:
  `Pu = Q₀(u, u)` exactly when `P(e^{−u}) = 0`.
- `(∂_tφ)²` is not a null form: its symbol `τ²` is `1` at `(1, ω)`.

*Needs:* SemilinearWaveEquations Conventions and §6.4; Mathlib's `gradient` and `deriv`.

### 1.2 The bilinear estimates of Foschi and Klainerman

Let `d ≥ 2`. For free waves `φ, ψ` (solutions of `Pφ = Pψ = 0`) with data `(φ₀, φ₁)` and `(ψ₀, ψ₁)`,
and with the space-time multipliers `D₀ = |ξ|`, `D₊ = |τ| + |ξ|` and `D₋ = ||τ| − |ξ||` (FK's
multipliers, without the `2π` of the Conventions; the difference changes only constants), prove that

    ‖D₀^{β₀}D₊^{β₊}D₋^{β₋}(φψ)‖_{L²(ℝ × E)}
        ≲ (‖D₀^{α₁}φ₀‖₂ + ‖D₀^{α₁−1}φ₁‖₂)(‖D₀^{α₂}ψ₀‖₂ + ‖D₀^{α₂−1}ψ₁‖₂)

holds **if and only if**

- `β₀ + β₊ + β₋ = α₁ + α₂ − (d − 1)/2`;
- `β₋ ≥ −(d − 3)/4`, `β₀ > −(d − 1)/2`, and `α_i ≤ β₋ + (d − 1)/2` for `i = 1, 2`;
- `α₁ + α₂ ≥ 1/2`;
- `(α_i, β₋) ≠ ((d + 1)/4, −(d − 3)/4)` and `(α₁ + α₂, β₋) ≠ (1/2, −(d − 3)/4)`.

See FK, Theorem 1.1, pp. 212–213, with the estimate (3), p. 212; the sufficiency is proved in
§§7–12, pp. 231–249, and the necessity by the examples of §§5–6, pp. 221–231 (Examples 5.1, 5.2,
5.4, 5.5, 6.1, 6.2 and 6.4). KS02, Theorem C, p. 18, restates it for data with zero velocity. FK's
Fourier transform has `e^{+ix·ξ}`; the theorem involves only `|ξ|` and `|τ|`, so the sign and the
factor `2π` change only the constant.

Route (FK): write each free wave as a sum of two half-waves `e^{±itD}f`. The product of two
half-waves has space-time Fourier transform `∫ f̂(η)ĝ(ξ − η)δ(τ ∓ |η| ∓ |ξ − η|) dη`, and its `L²`
norm is computed by the Cauchy–Schwarz inequality against the measure of the intersection of a cone
with a shifted cone: for `(+, +)` an ellipsoid and for `(+, −)` a hyperboloid (FK §7,
Propositions 7.1 and 7.3, pp. 231–232, and §8). Dyadic decomposition (FK Theorem 12.1) assembles the
weights.

**Checks.**

- Scaling: replacing `φ, ψ` by `φ(λ·), ψ(λ·)` multiplies the left side by
  `λ^{β₀ + β₊ + β₋ − (d + 1)/2}` and the right side by `λ^{α₁ + α₂ − d}`, which forces the first
  condition.
- The estimates of Klainerman and Selberg, *Comm. Partial Differential Equations* 22 (1997) 901–918,
  Theorem 4, (8) and (9), p. 905: `α₁ = 0`, `α₂ = d/2`, `β₋ = 1/2`, and `α₂ = 1`, `β₊ = 1 − d/2`,
  `β₋ = 1/2`, both satisfy the conditions.
- KM93, Theorem 3, p. 1224, is a case of failure: for data `(0, φ₁)` and `(0, ψ₁)` in `d = 3`,
  `‖D₊(φψ)‖_{L²}` is not bounded by `‖φ₁‖₂‖ψ₁‖₂`. Here `α₁ = α₂ = 1`, `β₊ = 1` and `β₀ = β₋ = 0`,
  which is the excluded point `(α_i, β₋) = ((d + 1)/4, −(d − 3)/4) = (1, 0)`.

*Needs:* §1.1; Mathlib's Fourier transform on `ℝ × E` and Plancherel's theorem;
DispersiveHarmonicAnalysis §1.2 (Littlewood–Paley pieces).

### 1.3 Null-form estimates for free waves

Prove, for free waves `φ, ψ`:

- **The Klainerman–Machedon estimate.** For `d ≥ 1`,

      ∫∫ |Q₀(φ, ψ)|² dx dt ≤ C ‖φ[0]‖²_{Ḣ^{(d+1)/2} × Ḣ^{(d−1)/2}} ‖ψ[0]‖²_{Ḣ¹ × L²}

  (`exists_lintegral_nullFormQ₀_sq_le`), and the same bound for the `Q_{αβ}`.
- **Three dimensions.** For `d = 3` and data `(0, f)` and `(0, g)`,
  `‖Q(φ, ψ)‖_{L²(ℝ⁴)} ≤ C‖f‖₂‖∇g‖₂` for every null form `Q`, and for general data
  `‖∇_{t,x}Q(φ, ψ)‖_{L²(ℝ⁴)} ≤ C(‖∇²φ(0)‖₂ + ‖∇∂_tφ(0)‖₂)(‖∇²ψ(0)‖₂ + ‖∇∂_tψ(0)‖₂)`.
- **Failure without null structure.** For `d = 3` there are `f, g ∈ L²` such that the free waves
  with data `(0, f)` and `(0, g)` have `∂_t(φψ) ∉ L²(ℝ⁴)`; so no bound
  `‖∂_t(φψ)‖_{L²(ℝ⁴)} ≤ C‖f‖₂‖g‖₂` holds for Schwartz `f` and `g`
  (`not_exists_lintegral_timeDeriv_mul_sq_le`).

See KM93, Theorem 2.3, p. 1228 (printed with `|Q²(φ, ψ)|` for `|Q(φ, ψ)|²`), Lemmas 2.6–2.7,
pp. 1233–1234 (Lemma 2.6 prints the range `0 ≤ α, β ≤ 4` for `0 ≤ α < β ≤ 3`), Corollary 2.8 and
Theorem 2.9, pp. 1236–1237, and for the failure Theorem 3, p. 1224, and Proposition 5.3, p. 1249.
For every `d ≥ 2` the first item is FK, Corollaries 13.3–13.5, pp. 251–252, at `β = 0`,
`α₁ = (d + 1)/2`, `α₂ = 1` (for data with zero velocity; general data follow from §1.2 applied to
the half-waves); FK, Remark 13.6, p. 253, shows that their conditions are also necessary. For
`d = 1` see Tao, Exercise 6.23, p. 298, after Glimm. Tao, (6.29), p. 293, states the first item with
forcing terms (§1.4) and with the right side not squared; both sides must be quadratic in each wave.

Route: for `d ≥ 2`, the identity of §1.1 gives `Q₀(φ, ψ) = ½P(φψ)`, and the symbol of `P` is
`−4π²(τ² − |ξ|²)`, of modulus `4π²D₊D₋`; §1.2 with `β₀ = 0`, `β₊ = β₋ = 1`, `α₁ = (d + 1)/2` and
`α₂ = 1` gives the bound for `Q₀`; for `Q_{ij}` and `Q_{0j}` use the symbol bounds of §1.1 in the
proof of §1.2 (FK, proofs of Corollaries 13.4–13.5). For `d = 1` use the null coordinates `t ± x`:
free waves are `F(t + x) + G(t − x)`, `Q₀` pairs only the derivatives `F′G′`, and
`∫∫|F′(t + x)G′(t − x)|² dx dt = ½‖F′‖₂²‖G′‖₂²`.

**Checks.**

- Scaling: `φ(λt, λx)` and `ψ(λt, λx)` multiply both sides of the first item by `λ^{3−d}`.
- For `d = 1` and `φ = ψ = F(t + x)`, `Q₀(φ, φ) = F′² − F′² = 0`: waves travelling in the same
  direction do not interact.

*Needs:* §1.1–§1.2; SemilinearWaveEquations §6.4 (`IsNullForm`).

### 1.4 Forcing terms

Let `Pφ = F` and `Pψ = G` on `I × E` for an interval `I ∋ 0`. Prove:

- **The `Q`-level estimate.** For `d ≥ 1`,

      ‖Q₀(φ, ψ)‖_{L²(I × E)} ≤ C(‖φ[0]‖_{Ḣ^{(d+1)/2} × Ḣ^{(d−1)/2}} + ‖F‖_{L¹(I; Ḣ^{(d−1)/2})})
                                 × (‖ψ[0]‖_{Ḣ¹ × L²} + ‖G‖_{L¹(I; L²)}),

  and the same for every `Q_{αβ}`.
- **The derivative estimate in three dimensions, with the correction.** For `d = 3`,
  `‖∇_{t,x}Q(φ, ψ)‖_{L²([0, T] × ℝ³)}` is bounded by the product of
  `‖φ(0)‖_{H²} + ‖∂_tφ(0)‖_{H¹} + ∫_0^T ‖∇F‖₂ dt + ‖F‖_{L²([0, T]; L³)}` and the same expression for
  `ψ` and `G`. For the forms `Q_{ij}` with `1 ≤ i < j ≤ 3` the terms `‖F‖_{L²L³}` and `‖G‖_{L²L³}`
  can be dropped; for `Q₀` and `Q_{0j}` they cannot.

See Tao, (6.29), p. 293, with the right side squared. KM93, Theorem 2, pp. 1223–1224, and
Theorem 2.2, p. 1228, state the derivative estimate without the `L²L³` terms. Klainerman and
Machedon's erratum to KM93 (two unnumbered pages; the gap was found by Lili He) shows that those
theorems fail for `Q₀` and `Q_{0i}`, hold for `Q_{ij}`, and gives the corrected bound above together
with the corrected formula for `∂_tQ₀(φ, ψ)`; it leaves KM93, Theorem 1, standing. The erratum's
corrected display uses `∫‖∇F‖₂`, while KM93, Theorem 2, uses `∫‖F‖_{H¹}`.

Route: the `Q`-level estimate follows from §1.3 and Duhamel's formula
`φ(t) = φ_free(t) + ∫_0^t D⁻¹sin((t − s)D)F(s) ds` of the SemilinearWaveEquations Conventions.
Since `D⁻¹sin(0) = 0`, the time derivative of the Duhamel integral is
`∫_0^t cos((t − s)D)F(s) ds`, so `Q₀(φ, ψ)(t)` is a double integral over `s, σ < t` of `Q₀` of free
waves with data at times `s` and `σ`; apply §1.3 to each pair and Minkowski's inequality. The
derivative estimate fails without the `L²L³` term because `∂_t` hitting the cut-off `1_{s<t}`
produces the boundary terms `F(t)∂_tψ(t) + G(t)∂_tφ(t)`, which the erratum bounds by
`‖F‖_{L²L³}‖∇∂_tψ‖_{L^∞L²}` and Sobolev's embedding `H¹(ℝ³) ⊆ L⁶`.

**Checks.**

- The boundary term: with zero data and `ψ` free, `∂_tQ₀(φ, ψ)` contains `F(t)∂_tψ(t)`, whose
  `L²([0, T] × ℝ³)` norm is not bounded by `‖F‖_{L¹([0, T]; H¹)}` times the norm of `ψ`'s data (take
  `F` concentrated near one time).
- For `F = G = 0` both items reduce to §1.3.

*Needs:* §1.3; SemilinearWaveEquations Conventions (Duhamel's formula); PDE §1.4 (Sobolev
embeddings).

### Examples

The acceptance examples of this layer are plane waves in two directions, Nirenberg's
transformation, the one-dimensional waves `F(t + x)`, and the failure of `∂_t(φψ) ∈ L²`.

### Dependencies

SemilinearWaveEquations Conventions and §6.4; PDE §1.4; DispersiveHarmonicAnalysis §1.2.

## Layer 2: wave Sobolev spaces `H^{s,θ}`

Throughout this layer `ũ` is Mathlib's Fourier transform of `u` on `ℝ × E`, in the variables
`(τ, ξ)`, `⟨r⟩ = (1 + r²)^{1/2}`, and `D = (−Δ)^{1/2}` is the multiplier `2π|ξ|` of the
SemilinearWaveEquations Conventions.

### 2.1 The spaces

For real `s` and `θ`, `H^{s,θ}` is the space of tempered distributions `u` on `ℝ × E` whose
transform is a function with

    ‖u‖²_{s,θ} = ∫∫ ⟨ξ⟩^{2s}⟨|τ| − |ξ|⟩^{2θ}|ũ(τ, ξ)|² dτ dξ < ∞

(`waveSobolevSq`), and `𝓗^{s,θ}` is the space of `u ∈ H^{s,θ}` with `∂_tu ∈ H^{s−1,θ}`, normed by
`|u|_{s,θ} = ‖u‖_{s,θ} + ‖∂_tu‖_{s−1,θ}`. Prove:

- **Half-waves.** Write `u = u₊ + u₋` with `ũ₊ = 1_{τ ≥ 0}ũ`. Then
  `‖u‖²_{s,θ} = ‖u₊‖²_{s,θ} + ‖u₋‖²_{s,θ}`, and on the functions with `ũ` supported in `±τ ≥ 0` the
  norm of `H^{s,θ}` is that of `X^{w,θ}_{h_±}` of FourierRestrictionSpacesAndKdV §1.2, for `Ξ = E`
  with Lebesgue measure, `w = ⟨ξ⟩^s` and `h_±(ξ) = ±|ξ|`; so `u ↦ (u₊, u₋)` is an isometry of
  `H^{s,θ}` onto the orthogonal sum of these two subspaces. Hence `H^{s,θ}` is a Hilbert space with
  the duality, interpolation and translation properties of that section, and Schwartz functions are
  dense.
- **The time derivative.** `|u|_{s,θ}` is comparable to the norm with weight
  `⟨ξ⟩^{s−1}⟨(τ, ξ)⟩⟨|τ| − |ξ|⟩^θ`.
- **Embeddings.** For `θ > 1/2`, `H^{s,θ} ⊆ C_b(ℝ; H^s)` and
  `𝓗^{s,θ} ⊆ C_b(ℝ; H^s) ∩ C_b¹(ℝ; H^{s−1})`, continuously; for `s > d/2` and `θ > 1/2`,
  `H^{s,θ} ⊆ L^∞(ℝ × E)`.
- **Time intervals.** For `0 < T`, the restriction space `𝓗^{s,θ}_T` of restrictions to
  `[0, T] × E`, with the quotient norm, has the properties of FourierRestrictionSpacesAndKdV §1.7.

See KS02, Definition 3.1, p. 18, (3.1), p. 19, (3.2), p. 21, Proposition 3.9, Definition 3.10,
Remark 3.11 and Proposition 3.12, p. 24, the embeddings (6.1)–(6.2), p. 38, and for the restriction
spaces Theorem 5.3, p. 32, and footnote 8, p. 29; arXiv pages. KS02 use the smooth weight `Λ₋^θ`,
comparable to `⟨|τ| − |ξ|⟩^θ` (p. 20), and the frequency `e^{−ix·ξ}` without `2π`; Tao, *Nonlinear
Dispersive Equations*, Exercise 2.73, p. 106, uses `⟨ξ⟩^s⟨|τ| − |ξ|⟩^b` as here and calls `𝓗^{s,b}`
the space `𝒳^{s,b}`. Klainerman and Machedon, *Duke Math. J.* 81 (1995) 99–133 (KM95D), (1.9),
p. 104, and Klainerman and Selberg, *Comm. Partial Differential Equations* 22 (1997) 901–918 (KS97),
§2, pp. 903–904, add the weight `w₊ = 1 + ||τ| + |ξ||` (KS97: `2 + ||τ| ± |ξ||`) and logarithmic or
more general factors at `θ = 1/2`; this roadmap does not use them.

Route: on `±τ ≥ 0`, `|τ| − |ξ| = ±(τ − h_±(ξ))`, so the weight is that of
FourierRestrictionSpacesAndKdV §1.2. The embeddings come from the comparison with `H^θ(ℝ; H^s)`
there and Mathlib's `MemSobolev.fourier_memL1`, by which elements of `H^θ(ℝ)` with `θ > 1/2` have
integrable Fourier transforms and so are bounded and continuous, applied to `e^{∓itD}u_±(t)`; the
`L^∞` bound from `∫⟨ξ⟩^{−2s}dξ < ∞` and the Cauchy–Schwarz inequality.

**Checks.**

- A free wave cut off in time: for `η ∈ 𝓢(ℝ)` and `u(t) = η(t)e^{itD}f`,
  `‖u‖_{s,θ} ≤ ‖η‖_{H^θ}‖f‖_{H^s}` for `θ ≥ 0`, with equality for the norm of `X^{w,θ}_{h₊}` (the
  Check of FourierRestrictionSpacesAndKdV §1.2), since `⟨|τ| − |ξ|⟩ ≤ ⟨τ − |ξ|⟩`.
- `|τ|` in the weight: the backward half-wave `e^{−itD}f`, transformed, lives on `τ = −|ξ|`, where
  the weight is `⟨ξ⟩^s`, as for the forward one.
- The time derivative is needed: for `ũ` supported where `|ξ| ≤ 1` and `|τ| ≈ M`,
  `‖u‖_{s,θ} ≈ M^θ‖ũ‖₂` and `‖∂_tu‖_{s−1,θ} ≈ M^{1+θ}‖ũ‖₂`.

*Needs:* FourierRestrictionSpacesAndKdV §1.2 and §1.7; Mathlib's `BesselPotentialSpace`,
`MemSobolev.fourier_memL1` and the Fourier transform on `ℝ × E`.

### 2.2 Transference

Prove: let `θ > 1/2`, `1 ≤ q, r ≤ ∞`, and let `T` be a `k`-linear operator from
`H^{s₁} × ⋯ × H^{s_k}` on `E` to functions on `E`, such that for every choice of signs
`ε ∈ {±1}^k`

    ‖T(e^{ε₁itD}f₁, …, e^{ε_kitD}f_k)‖_{L^q_tL^r_x} ≤ A ∏_j ‖f_j‖_{H^{s_j}}.

Then `‖T(u₁, …, u_k)‖_{L^q_tL^r_x} ≤ C_θA∏_j‖u_j‖_{s_j,θ}`, where `T` acts at each time; and for a
fixed `ε` the bound holds for `u_j` with `ũ_j` supported in `ε_jτ ≥ 0`. In particular:

- **Strichartz estimates.** For `d ≥ 2` and `(q, r)` wave admissible with `r < ∞` as in PDE §8.3,
  `H^{d/2 − d/r − 1/q, θ} ⊆ L^q_tL^r_x`.
- **Bilinear estimates.** The estimates of §1.2 with `β₊ = β₋ = 0` hold with
  `‖D₀^{α₁}u‖_{0,θ}‖D₀^{α₂}v‖_{0,θ}` on the right, for all `u, v` with these norms finite. For
  `β₋ ≠ 0` they hold with `D₋^{β₋}(uv)` replaced by the bilinear operator `R^{β₋}(u, v)` with symbol
  `r^{β₋}`, where `r` is the quantity of §2.4, for `ũ, ṽ ≥ 0` (KS02, Lemma 3.3 and Theorem F,
  p. 20).

See KS02, Proposition 3.5, pp. 21–22, with its proof, Theorems D, E and F, pp. 19–20, proved on
pp. 23–24 by Lemma 3.8, p. 23; Principle 3.2, p. 19. KS02, Proposition 3.4, p. 21, writes
`‖u_±‖_{s,θ} = ‖f_±‖_{L²(ℝ; H^s)}`, which is a comparison, not an equality, for their smooth weight;
and Theorem E, p. 19, refers to the hypotheses of Theorem D where Theorem B is meant.
FourierRestrictionSpacesAndKdV §1.3 proves the same principle on `𝕋_λ`; this section owns it on `E`.

Route (KS02): for `ũ` supported in `τ ≥ 0`, put `f_λ = (e^{−itD}u)^∧(λ)`, the time transform at
frequency `λ`, so that `u(t) = ∫ e^{2πitλ}e^{itD}f_λ dλ` and
`‖u‖²_{s,θ} = ∫ ⟨λ⟩^{2θ}‖f_λ‖²_{H^s} dλ`. Multilinearity and Minkowski's inequality bound the left
side by `A∫⋯∫∏_j‖f_{j,λ_j}‖_{H^{s_j}} dλ`, since `|e^{2πitλ}| = 1`, and the Cauchy–Schwarz
inequality with `∫⟨λ⟩^{−2θ}dλ < ∞` gives the claim.

**Checks.**

- For `k = 1` and `T = id`, `q = ∞`, `r = 2`, the hypothesis is `‖e^{itD}f‖_{L^∞L²} = ‖f‖₂` and the
  conclusion is the embedding of §2.1 into `L^∞(ℝ; L²)`.
- The condition `θ > 1/2` is needed: at `θ = 1/2` the integral `∫⟨λ⟩^{−1}dλ` diverges, which is why
  KM95D and KS97 add logarithms.

*Needs:* §1.2, §2.1; PDE §8.3.

### 2.3 Linear estimates

Let `1/2 < θ < 1`, `0 ≤ ε < 1 − θ` and `0 < T ≤ 1`. For `f ∈ H^s`, `g ∈ H^{s−1}` and
`F ∈ H^{s−1,θ+ε−1}`, let `u` solve `Pu = F` on `[0, T] × E` with data `(f, g)` by Duhamel's formula.
Prove:

    |u|_{𝓗^{s,θ}_T} ≤ C(‖f‖_{H^s} + ‖g‖_{H^{s−1}} + T^{ε/2}‖F‖_{s−1,θ+ε−1}),

with `C` independent of `T`, and that `u` is the unique solution of the equation with these data in
`C([0, T]; H^s) ∩ C¹([0, T]; H^{s−1})`.

See KS02, Theorem 5.5, p. 35, with Proposition 5.6 (a), pp. 35–36, and the setting (5.1)–(5.4),
pp. 29–30. KS02 state Theorem 5.5 and Theorem 5.3, p. 32, without proof; for Theorem 5.3 they refer
to Selberg's thesis (Princeton, 1999) and to Selberg's article on an estimate for the wave equation
(their [39]), and for Theorem 5.5 to the article; Tao, Exercise 2.73, p. 106, is the energy estimate
for `θ > 1/2`, and KM95D, Lemmas 4.1–4.3, pp. 127–128, are the analogues at `θ = 1/2` with
logarithmic weights. KS02 write the forcing term as `T^{ε/2}‖Λ₊^{−1}Λ₋^{ε−1}F‖_{X^s}`, which is
comparable to the norm used here.

Route: split `u` into the half-waves `v_± = ½(u ∓ iD⁻¹∂_tu)`, which solve
`(∂_t ∓ iD)v_± = ∓(i/2)D⁻¹F`, and apply FourierRestrictionSpacesAndKdV §1.4 (time cut-offs,
short-time gain `T^{b−b′}`) and §1.5 (Duhamel's formula) to each, with `h_± = ±|ξ|` and the weights
`⟨ξ⟩^s` and `⟨ξ⟩^{s−1}`; then `‖u‖_{s,θ} ≤ ‖v₊‖_{X^{w,θ}_{h₊}} + ‖v₋‖_{X^{w,θ}_{h₋}}` with
`w = ⟨ξ⟩^s`, since `⟨|τ| − |ξ|⟩ ≤ ⟨τ ∓ |ξ|⟩`. At frequencies `|ξ| ≤ 1` replace `D⁻¹` by the bounded
operator `sin(tD)/D` of the propagator and estimate in `L²` directly. Uniqueness is PDE §8.3's
energy uniqueness.

**Checks.**

- `F = 0`: the estimate is the cut-off bound for free waves of §2.1.
- `ε = 0`: the estimate without gain is FourierRestrictionSpacesAndKdV §1.5 for each half-wave.

*Needs:* §2.1; FourierRestrictionSpacesAndKdV §1.4–§1.5 and §1.7; PDE §8.3; SemilinearWaveEquations
Conventions.

### 2.4 Products

Let `d ≥ 2`, `s > d/2` and `1/2 < θ ≤ s − (d − 1)/2`. Prove:

- **Algebra.** `‖uv‖_{s,θ} ≤ C‖u‖_{s,θ}‖v‖_{s,θ}` (`exists_waveSobolevSq_mul_le`).
- **Modules.** `H^{a,α}·H^{s,θ} ⊆ H^{a,α}` for `0 ≤ α ≤ θ` and `−s + α < a ≤ s`, and for
  `−θ ≤ α ≤ 0` and `−s ≤ a < s + α`.
- **Below the cone.** For `a, b, c, α, β, γ ≥ 0` with `a + b + c > d/2` and `α + β + γ > 1/2`,
  `H^{a,α}·H^{b,β} ⊆ H^{−c,−γ}`; this holds for `d ≥ 1`.
- **Moser's estimate.** If moreover `θ ≤ 1`, then for smooth `Γ : ℝ^N → ℝ` with `Γ(0) = 0` there is
  a continuous `g` with `‖Γ(u)‖_{s,θ} ≤ g(‖u‖_{d/2+θ−1/2,θ})‖u‖_{s,θ}`.
- **The bound on `θ` is sharp.** For `θ > s − (d − 1)/2` the algebra estimate fails.

See KS02, Theorem 7.3, p. 40, proved on pp. 40–41; Theorem 7.2, p. 40, proved by interpolation with
Appendix A.2, pp. 66–68; Proposition A.1, p. 66; and Theorem 7.7, p. 42, which KS02 quote from
Selberg's thesis. Tao, (6.31), p. 294, claims the algebra property for all `b > 1/2`; the last item
shows that `θ ≤ s − (d − 1)/2` is needed.

Route (KS02): the Leibniz bound `⟨ξ + η⟩^s ≲ ⟨ξ⟩^s + ⟨η⟩^s` reduces the spatial weight to one factor
(KS02, Lemma 7.4, p. 41). For the hyperbolic weight, `⟨|τ + λ| − |ξ + η|⟩^θ` is bounded by
`⟨|τ| − |ξ|⟩^θ + ⟨|λ| − |η|⟩^θ + r^θ`, where `r = |ξ| + |η| − |ξ + η|` if `τλ ≥ 0` and
`r = |ξ + η| − ||ξ| − |η||` otherwise (KS02, Lemma 3.3, p. 20); the terms with `r^θ` are bilinear
estimates of §1.2 transferred by §2.2 (KS02, Theorem F). For the sharpness, take `ũ` and `ṽ` the
indicators of the unit neighbourhoods of two transverse sectors of angular width `1` of the forward
cone at `|ξ| ≈ N`: then the ratio `‖uv‖_{s,θ}/(‖u‖_{s,θ}‖v‖_{s,θ})` grows like
`N^{θ − s + (d−1)/2}`.

**Checks.**

- The sharpness computation: the two sets `A` and `B` have volume about `N^d`, so `‖u‖_{s,θ}` and
  `‖v‖_{s,θ}` are about `N^{s+d/2}`. Their sum set has volume about `N^{d+1}`, `1_A * 1_B` is about
  `N^{d−1}` on it, and there `|ξ + η| ≈ N` and `||τ| − |ξ|| ≈ N`; so `‖uv‖_{s,θ}` is about
  `N^{s+θ}·N^{d−1}·N^{(d+1)/2}`, and the ratio is `N^{θ − s + (d−1)/2}`.
- For `θ = 0` the algebra estimate would be `H^s·H^s ⊆ H^s` in space-time `L²_t`, which fails; the
  hyperbolic weight `θ > 1/2` supplies the bounded time behaviour of §2.1.

*Needs:* §1.2, §2.1–§2.2; DispersiveHarmonicAnalysis §3.1 (the Kato–Ponce inequality, for the
Moser estimate).

### 2.5 Null forms in `H^{s,θ}`

Let `d ≥ 2`, `s > d/2` and `1/2 < θ ≤ s − (d − 1)/2`. Prove:

- **The null-form estimate.** `‖Q₀(u, v)‖_{s−1,θ−1} ≤ C|u|_{s,θ}|v|_{s,θ}`
  (`exists_waveSobolevSq_nullFormST_le`).
- **With a coefficient and a gain.** If moreover `θ ≤ 1`, `0 ≤ ε ≤ min(1 − θ, s − (d − 1)/2 − θ)`
  and `Γ : ℝ^N → ℝ` is smooth, there are continuous `g, h` such that for `ℝ^N`-valued
  `u, U ∈ 𝓗^{s,θ}`, `‖Γ(u)Q₀(u^J, u^K)‖_{s−1,θ+ε−1} ≤ g(‖u‖_{s,θ})|u|²_{s,θ}` and the difference
  `Γ(u)Q₀(u^J, u^K) − Γ(U)Q₀(U^J, U^K)` is bounded by `h(‖u‖_{s,θ} + ‖U‖_{s,θ})|u − U|_{s,θ}` in the
  same norm.
- **The `∂_t` control is needed.** For every `θ < 1` the estimate fails with `‖u‖_{s,θ}‖v‖_{s,θ}` on
  the right.
- **Failure at the scaling-critical regularity.** For `d ≥ 2` the equation `Pu = Q₀(u, u)` is not
  well posed in `Ḣ^{d/2} × Ḣ^{d/2−1}`: there are smooth compactly supported data, arbitrarily small
  in that norm, whose classical solution ceases to exist in finite time. In `d = 3`, with the
  logarithmic norms `N_{s,δ}` of KM95D, (1.9), p. 104, the estimate
  `N_{s−1,−1/2}(Q(u, v)) ≤ CN_{s,1/2}(u)N_{s,1/2}(v)` holds for `Q = Q₀` and every `s > 3/2`, and
  fails for every `Q = Q_{αβ}` and every `3/2 < s < 2`.

See KS02, Theorem 7.1, p. 40, with Lemma 7.6, p. 42, and Theorem 7.5, p. 41, proved on pp. 42–43;
KM95D, Theorem 2 (i) and (iii), p. 105, with the counterexample for `Q₁₂` on pp. 123–126, whose
proof says that the case `Q_{0i}` is the same (their `s` is our `s − 1`); and Tao, Exercise 6.27,
p. 298, after Nirenberg; the hint of the exercise should
read `□e^{−φ} = 0`. Tao, (6.30), p. 294, claims the null-form estimate for all `b > 1/2`, which
fails for `b > s − (d − 1)/2` by the computation of §2.4, and (6.32) prints `F` on the left and
`∇_{t,x}v` on the right of one estimate. KS97, Theorems 1–3, pp. 902–905, prove the estimates at
`s = d/2` in weighted spaces with logarithms, which this roadmap does not state.

Route (KS02): by §1.1 the symbol of `Q₀` on two cones is a sum of products of `D₊D₋` weights; with
`α = 0` in KS02, Lemma 7.6, `Q₀(u, v)` is bounded by `D₊D₋(u′v′) + (D₊D₋u′)v′ + u′(D₊D₋v′)` for
`ũ′ = |ũ|`, `ṽ′ = |ṽ|`, so the estimate reduces to `𝓗^{s,θ}·𝓗^{s,θ} ⊆ 𝓗^{s,θ}`, which follows from
the algebra and module properties of §2.4 and Leibniz's rule for `∂_t`, and to
`H^{s−1,θ−1}·H^{s,θ} ⊆ H^{s−1,θ−1}` of §2.4. The gain `ε` uses Lemma 7.6 with `α = ε`, and the
coefficient `Γ(u)` Moser's estimate of §2.4. For the necessity of `∂_t`, take `ũ` and `ṽ` supported
where `|ξ| ≲ 1` and `|τ| ≈ M`: `Q₀(u, v)` contains `∂_tu∂_tv`, of size `M²`. For the ill-posedness,
`u = −log v` with `Pv = 0` (§1.1), and `Ḣ^{d/2}` does not embed in `L^∞`, so free waves `v` with
data close to `(1, 0)` in `Ḣ^{d/2} × Ḣ^{d/2−1}` and `v(0) > 0` can vanish at some positive time.

**Checks.**

- The symbol on the cone: for `u` and `v` with transforms on `τ = |ξ|`, the symbol of `Q₀` at
  `(|ξ|, ξ)` and `(|η|, η)` is `−4π²(|ξ||η| − ξ·η)`, which vanishes when `ξ` and `η` point in the
  same direction (§1.1); a non-null product such as `∂_tu∂_tv` has symbol `−4π²|ξ||η|` there.
- Exponents: at `d = 3`, `s = 3/2 + δ` allows `1/2 < θ ≤ 1/2 + δ`.

*Needs:* §1.1, §2.1–§2.4.

### Examples

The acceptance examples of this layer are free waves cut off in time, the transverse sectors of the
sharpness computation, and Nirenberg's transformation.

### Dependencies

Layer 1; FourierRestrictionSpacesAndKdV §1.2, §1.4–§1.5 and §1.7; PDE §8.3;
DispersiveHarmonicAnalysis §3.1; SemilinearWaveEquations Conventions.

## Layer 3: wave maps and their local theory

Throughout Layers 3–8, `N ⊆ ℝ^m` is a compact smooth submanifold without boundary, and
`II_p : T_pN × T_pN → (T_pN)^⊥` is its second fundamental form, the normal part of the second
derivative of curves: `II_p(γ′(0), γ′(0)) = γ″(0)^⊥` for smooth curves `γ` in `N` with `γ(0) = p`.
By SobolevMapsBetweenManifolds §9.2 there are `δ > 0` and a smooth `Π : ℝ^m → ℝ^m` with bounded
derivatives that equals the nearest-point retraction onto `N` on the tube
`T_{δ/2} = {z : dist(z, N) < δ/2}` and maps `T_{δ/2}` into `N`; `dΠ(p)` is the orthogonal projection
onto `T_pN` for `p ∈ N`. In Lean `N` is a compact set with a smooth retraction from an open
neighbourhood (`IsSmoothRetract`): its components are compact smooth submanifolds without boundary,
possibly of different dimensions, which changes nothing here, since a wave map takes values in one
component.

### 3.1 The wave map equation

A **wave map** on an interval `I` is a smooth `u : I × E → N` such that `Pu(t, x)` is orthogonal to
`T_{u(t,x)}N` at every point (`IsWaveMapOn`, with the tangent cone of `N` for `T_pN`). Prove:

- **Forms of the equation.** For smooth `u : I × E → N` the following are equivalent:
  - `u` is a wave map;
  - `Pu = II(u)(∂_tu, ∂_tu) − Σ_j II(u)(∂_ju, ∂_ju)`;
  - `Pu = F(u, ∂u)`, where `F(z, ∂u) = d²Π(z)(∂_tu, ∂_tu) − Σ_j d²Π(z)(∂_ju, ∂_ju)`;
  - in a chart `y` of `N` with Christoffel symbols `Γ^a_{bc}` of the induced metric,
    `P(y^a ∘ u) = −Γ^a_{bc}(y ∘ u)Q₀(y^b ∘ u, y^c ∘ u)` on the part of `I × E` mapped into the
    chart.
- **The extension.** `d²Π(p)(X, Y) = II_p(X, Y)` for `p ∈ N` and `X, Y ∈ T_pN`.
- **Spheres and hypersurfaces.** For `N = S^{m−1}`, `u` is a wave map exactly when
  `Pu = (|∇u|² − |∂_tu|²)u` (`isWaveMapOn_sphere_iff`). For `N = {f = 0}` with `∇f ≠ 0` on `N`, `u`
  is a wave map exactly when `Pu = −|∇f(u)|^{−2}∇f(u)(∇²f(u)(∂_tu, ∂_tu) − Σ_j∇²f(u)(∂_ju, ∂_ju))`.
- **Variational characterization.** Wave maps are the critical points of
  `½∬(|∂_tu|² − |∇u|²) dx dt` among smooth maps into `N`, for variations with compact support.
- **Examples.** If `Φ : N → N′` is totally geodesic and `u` is a wave map into `N`, `Φ ∘ u` is a
  wave map into `N′`; if `γ` is a geodesic of `N` parametrized by arc length and `Pφ = 0` for a real
  `φ`, `γ ∘ φ` is a wave map.

See Tataru, *Bull. Amer. Math. Soc.* 41 (2004) 185–204, (3), p. 186, and p. 187, whose `S` is `II`
and whose `□` is `P`; Tao, *Nonlinear Dispersive Equations*, (6.8)–(6.12), pp. 281–282, and
Exercises 6.2–6.3, p. 283 (exercises, without proof); and Shatah and Struwe, *Geometric Wave
Equations*, Courant Lecture Notes 2 (1998) (SS98), p. 4, p. 9 and p. 17, and Example 1.2. SS98,
(1.3), p. 4, (7.1), p. 81, and Example 1.1 print the equation with the wrong sign: for the geodesic
`u = (cos t, sin t, 0)` into `S²`, `□u = −∂_t²u = u`, while their right side gives `−u`; the error
is in the computation of `⟨□u, ν_l⟩` on p. 4, and p. 17, (7.7), p. 87, and §7.3 have the right sign.
Tao's (6.7), p. 281, omits the factor `½` in the Christoffel symbols, and the Lagrangian of Tataru's
survey, p. 186, omits the `½`. No source writes the equation through the extension `d²Π`; the form
`Pu = F(u, ∂u)` and **The extension** of §3.1 are this roadmap's, and they make the equation a
semilinear system on all of `ℝ^m`.

Route: differentiate `Π(γ(s)) = γ(s)` twice along a curve `γ` in `N`:
`dΠ(γ)γ″ + d²Π(γ)(γ′, γ′) = γ″`, and `γ″ − dΠ(γ)γ″` is the normal part of `γ″`; polarize. Applying
`P` to `u = Π(u)` gives `Pu = dΠ(u)Pu + F(u, ∂u)`, whose tangential and normal parts give the
equivalence. The chart form is the intrinsic computation of SS98, p. 9, with our sign of `Q₀`.

**Checks.**

- The geodesic test above: `u = (cos t, sin t, 0)` has `Pu = −u`, `|∂_tu|² = 1` and `∇u = 0`, so
  `(|∇u|² − |∂_tu|²)u = −u`.
- `S^{m−1}`: `Π(z) = z/|z|`, `d²Π(p)(X, X) = −|X|²p` for `p ∈ S^{m−1}` and `X ⊥ p`, so
  `F(u, ∂u) = (|∇u|² − |∂_tu|²)u`, matching the third item.
- `f(z) = |z|² − 1` in the hypersurface form gives `∇f = 2z`, `∇²f = 2I` and the sphere equation.

*Needs:* SobolevMapsBetweenManifolds §9.2; RiemannianGeometry R5a (the second fundamental form of an
isometric immersion); §1.1; Mathlib's `tangentConeAt` and `fderiv`.

### 3.2 Constraint propagation

Prove: let `u : [0, T) × E → ℝ^m` be a `C²` solution of `Pu = F(u, ∂u)`, with `F` of §3.1, such that
`u(0, x) ∈ N` and `∂_tu(0, x) ∈ T_{u(0,x)}N` for every `x`, and `u(0) − p` and `∂_tu(0)` have
compact support for some `p ∈ N`. Then `u` takes values in `N`, so it is a wave map.

For `N = S^{m−1}` this is Tao, Exercise 6.4, p. 284, an exercise with a hint; Tao, footnote 11,
p. 288, uses it to drop the constraint. No source treats general `N`; the route below is this
roadmap's.

Route: on the set where `u` stays in `T_{δ/2}`, `w = u − Π(u)` solves `Pw = −dΠ(u)F(u, ∂u)`, by the
computation of §3.1. Write `p = Π(u)`; then `∂u = dΠ(u)∂u + ∂w`, and `G(z, v) = dΠ(z)F(z, v)`
vanishes when `z ∈ N` and `v` is tangent, because `dΠ(p)` kills the normal vector `II_p(X, X)`. So
`|G(u, ∂u)| ≤ C(|w| + |∂w|)` on compact sets, `w` and `∂_tw` vanish at `t = 0`, and the local energy
inequality of SemilinearWaveEquations §1.2 with Grönwall's inequality gives `w = 0` on backward
cones. A continuity argument in `t` keeps `u` in `T_{δ/2}`.

**Checks.**

- `S^{m−1}`: `ψ = |u|² − 1` satisfies `Pψ = 2u·Pu + 2(|∂_tu|² − |∇u|²)`, and with `Pu = −Q₀(u, u)u`
  this is `Pψ = −2Q₀(u, u)ψ`, a linear equation for `ψ` with zero data, so `ψ = 0`.
- The tangency of `∂_tu(0)` is needed: for the sphere system `Pu = (|∇u|² − |∂_tu|²)u`, the solution
  constant in `x` with `u(0) = p` and `∂_tu(0) = p` has `ψ(0) = 0` but `∂_tψ(0) = 2`, so it leaves
  the sphere.

*Needs:* §3.1; SemilinearWaveEquations §1.2.

### 3.3 Energy, finite speed and scaling

Prove, for a wave map `u` on `I × E` with `u(t) − p` compactly supported for each `t`:

- **Energy.** `E(u(t)) = ½∫(|∂_tu|² + |∇u|²) dx` does not depend on `t`, and the energy–momentum
  tensor `T_{αβ} = ∂_αu·∂_βu − ½m_{αβ}∂^γu·∂_γu` is divergence free.
- **Local energy.** On truncated backward cones the identity of SemilinearWaveEquations §1.2 holds
  with `m = μ = 0` and flux `(1/(2√2))∫|∇u − ((x − x₀)/|x − x₀|)∂_tu|² dσ`.
- **Finite speed.** Two wave maps whose data agree on `{|x − x₀| ≤ R}` agree on
  `{|x − x₀| ≤ R − t}`.
- **Scaling.** `u_λ(t, x) = u(λt, λx)` is a wave map, and `‖u_λ(0)‖_{Ḣ^s} = λ^{s−d/2}‖u(0)‖_{Ḣ^s}`;
  the critical regularity is `s = d/2`, and the energy is critical for `d = 2`.

See SS98, §2.2.1, (2.4)–(2.6), pp. 11–12, and p. 17; Tao, (6.3)–(6.5), p. 280, and Exercise 6.17,
p. 296, for finite speed; Tataru's survey, p. 188. Tao's (6.5) omits the `½` on `|∇φ|²`, (6.3)
writes `u` for `φ`, and (6.2) says the Lagrangian scales by `λ^{d+1}`, where the factor is
`λ^{d−1}`. KS02, p. 12, print the scaling factor `λ^{n/2−s}` for `λ^{s−n/2}`.

Route: `Pu` is normal and `∂_tu` tangent, so `Pu·∂_tu = 0`, and the linear energy identity of
SemilinearWaveEquations §1.2 applies with no forcing term in the energy. For finite speed the
difference of two solutions of `Pu = F(u, ∂u)` satisfies
`|F(u, ∂u) − F(v, ∂v)| ≤ C(|u − v| + |∂(u − v)|)` on compact sets; argue as in
SemilinearWaveEquations §1.2.

**Checks.**

- `γ ∘ φ` of §3.1 with `φ` a free wave has energy density `½(|∂_tφ|² + |∇φ|²)`, the linear one.
- `d = 2`: `E(u_λ(0)) = E(u(0))` for the data rescaled by `u_λ(0) = u(0)(λ·)`,
  `∂_tu_λ(0) = λ∂_tu(0)(λ·)`.

*Needs:* §3.1; SemilinearWaveEquations §1.2.

### 3.4 Classical local theory

For `p ∈ N` and real `s`, the data space `𝒟^s(N, p)` is the set of pairs `(f, g)` with `f(x) ∈ N`,
`g(x) ∈ T_{f(x)}N`, `f − p ∈ H^s` and `g ∈ H^{s−1}`, with the distance of `H^s × H^{s−1}`. Prove:

- **Local well-posedness for `s > d/2 + 1`.** For data in `𝒟^s(N, p)` there are a time `T > 0`
  depending only on `‖(f − p, g)‖_{H^s × H^{s−1}}` and a unique solution `u` with
  `u − p ∈ C([0, T]; H^s)` and `∂_tu ∈ C([0, T]; H^{s−1})`, taking values in `N`; the
  data-to-solution map is continuous.
- **Continuation and persistence.** There is a maximal time `T*`, and if `T* < ∞` then
  `‖(u(t) − p, ∂_tu(t))‖_{H^s × H^{s−1}}` is unbounded on `[0, T*)`. If the data lie in `𝒟^{s′}`
  with `s′ > s`, the solution has that regularity on `[0, T*)`. Smooth data with `f − p` and `g`
  compactly supported (`IsWaveMapData`) give a smooth wave map on `[0, T*) × E`.
- **Composition.** For real `σ ≥ 0` and smooth `Φ : ℝ^{n₁} → ℝ^{n₂}` with `Φ(0) = 0` there is a
  continuous increasing `c` with `‖Φ(w)‖_{H^σ} ≤ c(‖w‖_{L^∞})‖w‖_{H^σ}` for
  `w ∈ H^σ ∩ L^∞(E; ℝ^{n₁})`, and for `σ > d/2`,
  `‖Φ(w) − Φ(w̄)‖_{H^σ} ≤ c(‖w‖_{H^σ} + ‖w̄‖_{H^σ})‖w − w̄‖_{H^σ}`.
- **`H²` for `d ≤ 3`, and `H^{(d+1)/2}`.** For `d ≤ 3` the same holds in `𝒟²(N, p)`, and for `d ≥ 3`
  in `𝒟^{(d+1)/2}(N, p)`; for `d = 2` in `𝒟^s(N, p)` for every `s > 3/2`.

See SS98, Definition 5.2, Remark 5.1 and Lemma 5.1, p. 56, Remark 5.3, p. 58, and p. 81, for the
classical theory, which SS98 obtain from the general theory of §5; Tao, (6.19)–(6.23), pp. 288–289,
and Exercise 6.19, p. 297, which works in one chart; KS02, p. 12; and SS98, Theorem 7.1, p. 83, and
Theorem 7.2, p. 85, with complete proofs of the third item. No source states the continuation
criterion for wave maps; it follows from the time depending only on the norm (SS98, Remark 5.1). No
source of this roadmap proves the composition estimate for real `σ`; the route below is the
Littlewood–Paley argument.

Route: by §3.1–§3.2, solve the system `Pv = F(p + v, ∂v)` for `v = u − p` with data `(f − p, g)`.
For `s > d/2 + 1` the energy estimate of PDE §8.3 for `∂^αv`, `|α| ≤ s − 1`, the Kato–Ponce
inequality of DispersiveHarmonicAnalysis §3.1 and the composition estimate (`H^{s−1}` is an algebra
and `∂v ∈ L^∞`; coefficients defined only near `N` are cut off first) give an a priori bound on a
time depending on the norm; iterate the linear equation and pass to the limit (the route of
SemilinearWaveEquations §2.4, applied to `ℝ^m`-valued `v`, gives the case of smooth compactly
supported data).

For the composition estimate write `Φ(w) = Σ_{k≥0}(Φ(S_{k+1}w) − Φ(S_kw))` with the Littlewood–Paley
partial sums `S_k` (`S₀ = 0`), so that the terms are `m_kΔ_kw` with `m_k = ∫₀¹ ∇Φ(S_kw + tΔ_kw) dt`
and `‖∂^αm_k‖_∞ ≤ C_α2^{k|α|}`, `C_α` depending on `‖w‖_∞`; then `f_k = m_kΔ_kw` has
`‖f_k‖₂ + 2^{−kM}‖∇^Mf_k‖₂ ≤ C‖Δ_kw‖₂`, and for `0 < σ < M` such a sum lies in `H^σ` with norm at
most `C(Σ_k 2^{2kσ}‖Δ_kw‖₂²)^{1/2}` by the Littlewood–Paley characterization of
DispersiveHarmonicAnalysis §1.2, since `‖Δ_jf_k‖₂ ≲ 2^{−M(j−k)₊}‖Δ_kw‖₂` and Schur's test sums over
`j` and `k`. The difference bound follows from
`Φ(w) − Φ(w̄) = ∫₀¹ ∇Φ(w̄ + t(w − w̄)) dt · (w − w̄)`, the first part applied to
`(w, w̄) ↦ ∫₀¹ (∇Φ(w̄ + t(w − w̄)) − ∇Φ(0)) dt`, and the algebra property.

For `H²`, with `D = ∇_{t,x}` as in SS98 (not the multiplier of the Conventions), SS98 estimate
`d/dt‖D²u‖₂² ≤ C‖D²u‖₂^α` with `α = 2, 3, 4` for `d = 1, 2, 3` using the energy and the
orthogonality of `II(u)(·,·)` to `∂_tu`, which removes the terms quadratic in `D²u` and leaves
`∫|Du|³|D²u|` (SS98, (7.4), p. 82). For `H^{(d+1)/2}` SS98 use the Hodge system (7.6), p. 84.

**Checks.**

- The threshold `d/2 + 1`: the right side `F(u, ∂u)` is quadratic in `∂u ∈ H^{s−1}`, and `H^{s−1}`
  is an algebra exactly when `s − 1 > d/2`.
- Free waves composed with a geodesic (§3.1) are smooth global solutions, so no blow-up holds for
  them.

*Needs:* §3.1–§3.3; PDE §1.4 and §8.3; DispersiveHarmonicAnalysis §1.2 and §3.1;
SemilinearWaveEquations §2.4.

### 3.5 Local theory above the scaling regularity

Let `d ≥ 2` and `s > d/2`. Prove:

- **Local well-posedness.** For data in `𝒟^s(N, p)` there are `T > 0` depending only on
  `‖(f − p, g)‖_{H^s × H^{s−1}}` and a solution `u` with `u − p ∈ C([0, T]; H^s)` and
  `∂_tu ∈ C([0, T]; H^{s−1})`, unique among those with `u − p` in `𝓗^{s,θ}_T` for some
  `1/2 < θ ≤ min(1, s − (d − 1)/2)`, and the data-to-solution map is locally Lipschitz in these
  norms. For smooth data in `𝒟^s(N, p)` the existence time depends only on the `H^s × H^{s−1}` norm
  (`exists_isWaveMapOn_of_sobolev`), and on that time the smooth solutions depend Lipschitz
  continuously on their data in `H^s × H^{s−1}` (`exists_sobolevSqVec_sub_le`).
- **Ill-posedness below.** For `N = S³` and `d = 3`, every `s < 3/2` admits smooth data, arbitrarily
  small in `H^s × H^{s−1}` around a constant, whose wave map blows up in finite time, so that it
  has no global smooth wave map (`exists_isWaveMapData_not_exists_global_of_lt`); for `d = 1` the
  data-to-solution map is not continuous at `Ḣ^{1/2} × Ḣ^{−1/2}`.

See KS02, Main Theorem (a), p. 3, proved in §7, pp. 39–43, through Theorem 7.5 with Theorem 5.5 and
Proposition 5.6 (a); KS02 attribute it to KM95D, Theorem 3, pp. 105–106 (`d = 3`), and to KS97,
Theorem 1, pp. 901–902, both of which assume a real-analytic `Γ`; KS02, footnote 2, p. 3, says that
most of the earlier results were for small data. For the ill-posedness see Tao, p. 294, with the
self-similar map (6.17), pp. 285–286, whose first denominator `t + |x|²` should read `t² + |x|²`,
and Tao, Exercise 6.9, pp. 285–286, and p. 296, for `d = 1`. Tataru's survey, p. 194, credits
`s > n/2` for `n ≥ 3` to KM93, which proves `H² × H¹` in `d = 3`; the statement for `s > 3/2` is the
1995 paper. General ill-posedness below `d/2` is a conjecture (KS02, pp. 12–13) and is not stated
here.

Route (KS02): in charts, or with the extension of §3.1, the equation is
`Pu^I = −Γ^I_{JK}(u)Q₀(u^J, u^K)` with smooth `Γ`. Iterate in `𝓗^{s,θ}_T`: the linear estimate of
§2.3 with gain `T^{ε/2}` and the estimate of §2.5 for `Γ(u)Q₀(u^J, u^K)` and its differences make
the Duhamel map a contraction on a ball for small `T`. Values in `N` follow from §3.2 for smooth
data and by density for the rest. For the `S³` blow-up, the equivariant map
`u(t, x) = (sin f · x/|x|, cos f)` with `f = 2 arctan(|x|/t)`, that is
`u = (2tx, t² − |x|²)/(t² + |x|²)` (Tao (6.17) with the corrected denominator and the last component
reflected), is a smooth wave map for `t < 0` that is singular at `(0, 0)`. Cut its data off outside
a ball, which by §3.3 does not change it near the vertex of the cone, and rescale.

**Checks.**

- `d = 3`, `s = 3/2 + η`: the admissible `θ` are `1/2 < θ ≤ 1/2 + η`.
- The self-similar map: for `u(t, x) = U(x/|t|)`, the solution `u(λt − 1, λx)` blows up at time
  `1/λ`, and its data have `Ḣ^s × Ḣ^{s−1}` norm `λ^{s−3/2}` times that of `(u(−1) − p, ∂_tu(−1))`
  (after the cut-off of the route). This tends to `0` as `λ → ∞` when `s < 3/2`; with `s > 3/2` it
  tends to infinity, consistent with the first item.

*Needs:* §1.1, §2.3–§2.5, §3.1–§3.4.

### Examples

The acceptance examples of this layer are the geodesic test of the sign, maps into spheres,
geodesics composed with free waves, and the self-similar map into `S³`.

### Dependencies

Layers 1–2; SobolevMapsBetweenManifolds §9.2; RiemannianGeometry R5a; SemilinearWaveEquations §1.2
and §2.4; PDE §1.4 and §8.3; DispersiveHarmonicAnalysis §1.2 and §3.1.

## Layer 4: small smooth data in three dimensions, and one dimension

### 4.1 Small data in three dimensions

For `k ≥ 0` and real `δ`, `H_{k,δ}(ℝ³)` is the weighted space of `φ` with
`σ^{δ+|α|}∂^αφ ∈ L²` for `|α| ≤ k`, where `σ(x) = ((1 + |x|²)/2)^{1/2}`. Let `d = 3`. Prove:

- **Christodoulou's theorem for semilinear null systems.** Let `G : ℝ^m × ℝ^{4m} → ℝ^m` be smooth
  near `(0, 0)`, quadratic in the second argument, `G^I(z, ∂u) = Σ_{J,K} c^I_{JK}(z)Q₀(u^J, u^K)`
  with smooth `c^I_{JK}`. There is `ε > 0` such that for data `(f, g)` with
  `‖f‖²_{H_{4,3}} + ‖g‖²_{H_{3,4}} < ε²`, the system `Pu = G(u, ∂u)` has a global solution in
  `H^{loc}_4(ℝ^{1+3})`, smooth when the data are, with
  `|u(t, x)| ≤ C((1 + (t + |x|)²)(1 + (t − |x|)²))^{−1/2}`.
- **Wave maps.** For every `p ∈ N` there is `ε > 0` such that smooth data `(f, g)` with values in
  `N` and `TN`, with `f − p` and `g` supported in the unit ball and `‖f − p‖²_{H⁴} + ‖g‖²_{H³} < ε`,
  have a global smooth wave map (`exists_global_isWaveMapOn_of_finrank_eq_three_of_small`).
- **Sideris's theorem.** Let `γ` be a geodesic of `N` parametrized by arc length and `(u¹, ũ)` Fermi
  coordinates along it, in which the Christoffel symbols vanish on `{ũ = 0}`. For `m₀ ≥ 10` there is
  a positive nondecreasing `φ`, depending on `m₀` and `N`, such that data whose vector-field
  energies of order `m₀` satisfy `E_{m₀}(u¹(0)) < ∞` and `E_{m₀}(ũ(0))φ(E_{m₀}(u¹(0))) < 1` have a
  global classical wave map, which stays in a given tubular neighbourhood of `γ`. The component `u¹`
  along the geodesic may be large.

See Christodoulou, *Comm. Pure Appl. Math.* 39 (1986) 267–282, Theorem, p. 269, with the assumptions
A1–A4 and the null condition, pp. 267–268; and Sideris, *Comm. Pure Appl. Math.* 42 (1989) 1–13,
Theorem, p. 4, and Corollary, pp. 4–5, with (1.1)–(1.11) and the example of `S²`, p. 5.
Christodoulou's theorem is for quasilinear quasidiagonal systems in odd dimension `n ≥ 3` with
`k = (n + 1)/2 + 2`; Christodoulou's `N` is the number of components and `□` is `−P`, and the
article does not mention wave maps. That the equation of a wave map in a chart satisfies these
assumptions, with the null condition for the whole nonlinearity, is this roadmap's observation.
Sideris writes `□ = −∂_α∂^α = P` and `Q(u, v) = −∂_αu∂^αv`, which is our `Q₀`, uses the eleven
vector fields of SemilinearWaveEquations §6.1 in the energies `E_m`, omits the local existence part
as standard (p. 8), and does not cite Christodoulou; Sideris calls the case of a small neighbourhood
of a point immediate in `ℝ^{1+3}` (p. 2). SemilinearWaveEquations §6.4 owns the constant-coefficient
case; the point here is the dependence of the coefficients on `u`.

Route: for the first item, Christodoulou's conformal method: Penrose's compactification maps the
Cauchy problem on `ℝ^{1+3}` to a local problem on `ℝ × S³`, where the null condition makes the
transformed nonlinearity smooth, and the local theory there gives a solution on the image of
Minkowski space; the decay is the conformal factor. Alternatively, the vector-field method of
SemilinearWaveEquations §6.3–§6.4, in which `c^I_{JK}(u)` and its derivatives along the fields are
bounded by the Klainerman–Sobolev inequality. For wave maps, write the equation of §3.1 in a chart
centred at `p` with `y(p) = 0`: `P(y ∘ u) = −Γ(y ∘ u)Q₀(y ∘ u, y ∘ u)`, which is of this form; the
decay keeps `y ∘ u` in the chart, and §3.2 is not needed. On the unit ball the weights `σ` are
bounded, so the weighted norms of the data are bounded by their `H⁴ × H³` norms in the chart.

**Checks.**

- The null condition for the whole nonlinearity: if every component `v_J` of `v` is a multiple
  `s_Jy`, `s_J ∈ ℝ`, of one null covector `y = (y₀, y′)`, then `G(z, v)` vanishes for every `z`,
  since the `Q₀` terms are `s_Js_K(y₀² − |y′|²) = 0`.
- Sideris's `S²` example: with `h = cos²u²(du¹)² + (du²)²`, `Γ¹₁₂ = −tan u²` and
  `Γ²₁₁ = cos u² sin u²`, which vanish on the equator `u² = 0`.
- Without the null condition the conclusion fails: `Pu = (∂_tu)²` has solutions with small smooth
  data that blow up (SemilinearWaveEquations §6.4).

*Needs:* §1.1, §3.1–§3.4; SemilinearWaveEquations §2.4 and §6.1–§6.4.

### 4.2 One space dimension

Let `d = 1`, with `η = t + x` and `ξ = t − x`. Prove:

- **The characteristic form.** A smooth `u` is a wave map exactly when
  `∂_η∂_ξu = II(u)(∂_ηu, ∂_ξu)`. Then `|∂_ξu|²` does not depend on `η` and `|∂_ηu|²` does not depend
  on `ξ`.
- **Global classical solutions.** For data in `𝒟²(N, p)` the solution of §3.4 is global, and data in
  `𝒟^s(N, p)` with `s > 2` keep their regularity. Smooth data with `f − p` and `g` compactly
  supported have a global smooth wave map (`exists_global_isWaveMapOn_of_finrank_eq_one`).
- **Finite energy.** For `(f, g)` with `f(x) ∈ N`, `∂_xf ∈ L²`, `g ∈ L²` and `g(x) ∈ T_{f(x)}N`
  there is a unique weak solution with `∂u ∈ C(ℝ; L²)` satisfying the energy inequality on every
  backward cone.

See SS98, Theorem 7.1, p. 83, for the `H²` theory, with the estimate (7.4), p. 82, and Theorem 7.3,
p. 87, with the characteristic form (7.7), p. 87, and the uniqueness argument (7.8), pp. 88–89; Tao,
Exercise 6.9, pp. 285–286, for the conservation laws (after Pohlmeyer), and p. 291 and p. 293. SS98
assume that `TN` has a global frame in the uniqueness proof of Theorem 7.3; their Notes, p. 132, say
that this is no loss of generality, and the route below works in local frames on small cones.
Tataru's survey, Problem 5, p. 190, credits the one-dimensional global theory to Gu (1980), Ginibre
and Velo (1982), and Ladyzhenskaya and Shubov (1981).

Route (SS98): in `d = 1`, `‖D²u‖₂`, with `D = ∇_{t,x}` as in §3.4, satisfies
`d/dt‖D²u‖₂² ≤ C‖D²u‖₂²` with a constant depending on the energy, because the orthogonality of §3.4
leaves only `∫|Du|³|D²u|`, which is at most `CE‖D²u‖₂²` since `‖Du‖²_∞ ≤ CE^{1/2}‖D²u‖₂` (SS98,
(7.4), p. 82); Grönwall's inequality and the continuation criterion of §3.4 give global existence.
The conservation laws follow from `∂_η|∂_ξu|² = 2∂_ξu·∂_η∂_ξu = 0`, since `∂_η∂_ξu` is normal and
`∂_ξu` tangent. For finite energy, approximate the data by smooth ones, use the energy and the local
energy inequality of §3.3 for compactness in `H¹_loc`, and prove uniqueness on small backward cones
in a local frame of `TN`, where the equation becomes a system with bounded coefficients for the
frame components of `∂_ηu` and `∂_ξu`.

**Checks.**

- `P = 4∂_η∂_ξ` in these coordinates, and
  `II(u)(∂_tu, ∂_tu) − II(u)(∂_xu, ∂_xu) = 4II(u)(∂_ηu, ∂_ξu)`, since `∂_t = ∂_η + ∂_ξ` and
  `∂_x = ∂_η − ∂_ξ`.
- A geodesic composed with `F(t + x) + G(t − x)` is a global wave map, and `|∂_ξu|² = G′(ξ)²`
  depends only on `ξ`.

*Needs:* §3.1–§3.4.

### Examples

The acceptance examples of this layer are the chart form of wave maps near a point, Sideris's
example of `S²` with Fermi coordinates along the equator, and geodesics composed with travelling
waves in one dimension.

### Dependencies

Layer 3; §1.1; SemilinearWaveEquations §2.4 and §6.1–§6.4.

## Layer 5: frames, the Coulomb gauge, and small critical data in `d ≥ 4`

In this layer `k` is the dimension of the component of `N` that contains the values of the wave map,
and `R` is the curvature tensor of `N`.

### 5.1 Frames and the Coulomb gauge

Let `u : I × E → N` be smooth with `u(t) − p` compactly supported for each `t`. An **orthonormal
frame** along `u` is a smooth orthonormal basis `e₁, …, e_k` of `T_{u(t,x)}N` depending on `(t, x)`.
Put `q_α^a = ∂_αu·e_a`, and let `A_α` be the `𝔰𝔬(k)`-valued connection form with
`(∂_αe_a)^⊤ = Σ_b (A_α)_{ba}e_b`. Prove:

- **Existence.** Orthonormal frames along `u` exist, since the pulled-back bundle `u*TN` over the
  contractible `I × E` is trivial. Two frames differ by a smooth `O : I × E → SO(k)`, which acts by
  `A ↦ OAO⁻¹ − (∂O)O⁻¹` and `q ↦ Oq`.
- **Curvature.** `∂_αA_β − ∂_βA_α + [A_α, A_β] = F_{αβ}`, where
  `(F_{αβ})_{ba} = ⟨R(∂_αu, ∂_βu)e_a, e_b⟩`.
- **The Coulomb gauge.** For `d ≥ 3` there are `ε > 0` and `C` such that if `‖du(t)‖_{L^d} < ε` for
  every `t ∈ I`, where `du = (∂_tu, ∇u)`, there is a frame, smooth in `(t, x)`, with
  `Σ_{i=1}^d ∂_iA_i = 0` that is constant at infinity and unique up to a constant rotation among
  frames with `‖A(t)‖_{Ẇ^{1,d/2}} ≤ Cε`, and then `ΔA_β + ∂_i[A_i, A_β] = ∂_iF_{iβ}` and
  `‖A(t)‖_{L^d} ≤ C‖A(t)‖_{Ẇ^{1,d/2}} ≤ C‖du(t)‖²_{L^d}`.
- **Gauge bounds.** For `d ≥ 4`, `1 ≤ j ≤ d/2`, `(j − 1)/(d/2 − 1) ≤ a ≤ 1` and
  `1/r = j/d + a/(2d)`,
  `‖∇^jA‖_{L^r} + ‖∇^{j−1}∂_tA‖_{L^r} ≤ C‖du‖^{2−a}_{L^{2d}}‖du‖^a_{Ḣ^{d/2−1}}`, and
  `‖A‖_{L^∞} ≤ C‖du‖²_{L^{(2d,2)}}` with the Lorentz space `L^{(2d,2)}`.
- **Lorentz spaces.** For `1 ≤ p < ∞` and `1 ≤ q ≤ ∞`, `L^{(p,q)}(E)` is the space of measurable `f`
  with `‖f‖_{(p,q)} = ‖t^{1/p}f*(t)‖_{L^q(dt/t)}` finite, where `f*` is the decreasing rearrangement
  of `|f|`; this is the Lorentz gauge of NoncommutativeIntegration §1.6 for the algebra `L^∞(E)` of
  its §1.5, which Tau Ceti realises from revision `34bc930` on as `TauCeti.eLorentzNorm`, and
  `L^{(p,p)} = Lᵖ` with equal
  norms. For `1 ≤ p₀ < p₁ ≤ ∞`, `0 < θ < 1` and `1/p = (1 − θ)/p₀ + θ/p₁`, the real interpolation
  space `(L^{p₀}, L^{p₁})_{θ,q}` is `L^{(p,q)}` with equivalent norms: NoncommutativeIntegration
  §2.5 for the commutative algebra `L^∞(E)` of its §1.5. Prove: Hölder's inequality
  `‖fg‖_{(r,s)} ≲ ‖f‖_{(p₁,q₁)}‖g‖_{(p₂,q₂)}` for `1/r = 1/p₁ + 1/p₂ < 1` and `1/s ≤ 1/q₁ + 1/q₂`;
  `‖|x|^{1−d} ∗ f‖_{L^∞} ≲ ‖f‖_{(d,1)}`; the Sobolev embedding `‖f‖_{(p,2)} ≲ ‖f‖_{Ḣ^{d/2−d/p}}` for
  `2 < p < ∞`; and, for the mixed norms of §5.3, `(L²L^{p₀}, L²L^{p₁})_{θ,2} = L²L^{(p,2)}` with
  equivalent norms.

See Shatah and Struwe, *Int. Math. Res. Not.* 2002, no. 11, 555–571 (SS02), §4.1, (4.2)–(4.6),
pp. 559–560, §4.2, (4.7)–(4.10), p. 560, and Lemma 4.1, (4.11)–(4.16), p. 561; and Nahmod, Stefanov
and Uhlenbeck, *Comm. Anal. Geom.* 11 (2003) 49–83 (NSU), Theorem 1.1, pp. 52–53, and Corollary 1.3,
p. 56, for the Coulomb gauge with `‖F‖_{L^∞_tL^{d/2}_x}` small. SS02 take `e_a ∘ u` for a global
frame of `TN`, reducing to parallelizable `TN` by a citation of Hélein, and credit the gauge to
Uhlenbeck. NSU write `L^∞_tẆ^{1,d/2}` for the smallness of `u` where `Ẇ^{1,d}` is meant (p. 52),
since `F = R(du, du)` is in `L^{d/2}` when `du ∈ L^d`.

Route: the frame of `u*TN` by parallel transport along rays from a point, which is smooth. The
curvature identity is Gauss's equation for the connection of `N`. For the Coulomb gauge apply
YangMillsConnectionsAndCaloricGauge §4.1 on balls `B_r` with `r → ∞`: the rescaled curvature has
`‖F‖_{L^{d/2}(B_r)} ≤ C‖du‖²_{L^d} < ε₀`, so the gauges on `B_r` are bounded in `Ẇ^{1,d/2}`
uniformly in `r`; after constant rotations a subsequence converges weakly in `W^{1,d/2}_loc` to a
Coulomb gauge on `E` with the bound. Uniqueness among small Coulomb gauges on `E` that are constant
at infinity is proved directly, and smoothness in `t` follows from the invertibility of the
linearized operator `Δ + [·, A]` (NSU, proof of Theorem 1.1, pp. 53–56). The elliptic equation is
`∂_i` of the curvature identity with `∂_iA_i = 0`; the gauge bounds follow from it by the
Hardy–Littlewood–Sobolev inequality and the bounds in Lorentz spaces above. For those, Hölder's
inequality reduces to the one-dimensional rearrangement inequality `(fg)*(t₁ + t₂) ≤ f*(t₁)g*(t₂)`,
the convolution bound to the duality of `L^{(d,1)}` and `L^{(d/(d−1),∞)}`, which contains
`|x|^{1−d}`, the Sobolev embedding to the Hardy–Littlewood–Sobolev bounds for the Riesz potential
`I_{d/2−d/p}` at two exponents on either side of `2`, interpolated by the real method and the
identity of NoncommutativeIntegration §2.5, and the mixed-norm identity to that identity at each
time: truncation of `u(s)` at the height `u(s)*(t^α)`, `1/α = 1/p₀ − 1/p₁`, gives decompositions
measurable in `s` that are optimal up to constants for the `K`-functional of `(L^{p₀}, L^{p₁})`
(Holmstedt's formula), so the `K`-functional of `(L²L^{p₀}, L²L^{p₁})` at `t` is comparable to
`‖K(t, u(s); L^{p₀}, L^{p₁})‖_{L²_s}`, and Fubini's theorem exchanges the norms of `L²(dt/t)` and
`L²_s`.

**Checks.**

- `N = S²` and `u` constant in `x`: the frame `e₁ = ∂_tu/|∂_tu|`, `e₂ = u × e₁` along a geodesic has
  `A = 0` and `q₀ = (|∂_tu|, 0)`.
- Scaling: `A_λ(t, x) = λA(λt, λx)` for `u(λt, λx)`, and `‖A‖_{L^d}` and `‖∇u‖_{L^d}` are invariant.
- The exponents: at `j = 1`, `a = 0` is allowed and `1/r = 1/d`, giving
  `‖∇A‖_{L^d} ≤ C‖du‖²_{L^{2d}}`, the Hölder bound for `R(du, du)`.

*Needs:* §3.1; YangMillsConnectionsAndCaloricGauge §1.3 and §4.1; RiemannianGeometry R5a (Gauss's
equation); PDE §2.2 (interpolation) and §2.3 (Calderón–Zygmund estimates); NoncommutativeIntegration
§1.5, §1.6 and §2.5 (Lorentz gauges and the real interpolation of `Lᵖ` couples); from Tau Ceti
revision `34bc930` on, its decreasing rearrangement, Lorentz gauge, K-method and
Hardy–Littlewood–Sobolev inequality.

### 5.2 The gauged equation

Prove: if `u` is a wave map and the frame is as in §5.1, then `D_αq_β − D_βq_α = 0` and
`D^αq_α = 0`, with `D_α = ∂_α + A_α`, and

    Pq_β = 2A^α∂_αq_β + (∂^αA_α)q_β + A^αA_αq_β + F_{βγ}q^γ.

In the Coulomb gauge the right side is a sum of terms `A·∂q`, `(∂_tA₀)q`, `A·A·q` and `F·q`, each at
least quadratic in `q` with `A` and `F` given by §5.1.

See SS02, §5, (5.2)–(5.7), p. 566, which writes `□ = ∂_t² − Δ` (our `P`), the curvature term as
`F^α_βq_α` without fixing the order of the indices, and `u_tt − Δu = B(u)(∂_αu, ∂^αu)` with
`B = −II` in our notation; SS02 call `B` the second fundamental form without fixing its sign.

Route: `D_αq_β − D_βq_α = 0` is the symmetry of the second covariant derivative of `u`, and
`D^αq_α = 0` is the wave map equation written in the frame. Apply `D^α` to the first identity,
commute with the curvature (§5.1), and expand.

**Checks.**

- `N` flat in a neighbourhood and `A = 0`: the equation is `Pq = 0`, the derivative of a free wave.
- The curvature term: `D^αD_αq_β = D^αD_βq_α = D_βD^αq_α + F^α{}_βq_α = F^α{}_βq_α`, and
  `D^αD_α = −P + 2A^α∂_α + (∂^αA_α) + A^αA_α`; since `F^α{}_βq_α = −F_{βγ}q^γ`, this is the
  displayed equation.

*Needs:* §5.1.

### 5.3 Small critical data in `d ≥ 4`

Let `d ≥ 4`. Prove: there is `ε₀ > 0`, depending on `d` and `N`, such that for data in
`𝒟^{d/2}(N, p)` with `‖f − p‖_{Ḣ^{d/2}} + ‖g‖_{Ḣ^{d/2−1}} < ε₀` there is a unique global wave map
`u` with `u − p ∈ C(ℝ; H^{d/2})`, `∂_tu ∈ C(ℝ; H^{d/2−1})` and `du ∈ L²(ℝ; L^{2d})`, satisfying

    sup_t ‖du(t)‖_{Ḣ^{d/2−1}} + ∫ ‖du(t)‖²_{L^{2d}} dt ≤ Cε₀;

data in `𝒟^s(N, p)`, `s > d/2`, give a solution in that class. In particular smooth data with
`f − p` and `g` compactly supported and small critical norm give a global smooth wave map
(`exists_global_isWaveMapOn_of_four_le_finrank_of_small`).

See SS02, Theorem 1.1, p. 556, for complete `N` with bounded curvature and second fundamental form
and all their derivatives, which includes compact `N`; the a priori estimates are §5, pp. 566–568,
and the existence §6, p. 569, by approximation with smooth solutions (§3.4). SS02 prove neither
continuous dependence on the data nor scattering, and uniqueness only in the class with
`du ∈ L²L^{2d}`. SS02, p. 556, credit `d ≥ 5` to Tao (Layer 6) and to Klainerman and Rodnianski, and
call `d = 4` the new case. Slips: SS02, p. 558, writes `ℝ⁴` for `ℝ^m`; the exponents in (5.21),
p. 568, `a₁ = (k₁ + 2)/(m/2 − 1)` and `a₂ = (k₂ + 1/2)/(m/2 − 1)` with `k₁ + k₂ = m/2 − 5/2`, sum to
`m/(m − 2)`, not `1` as the proof needs, and violate `a₁ ≤ 1` at `m = 5`; `a₁ = (k₁ + 1)/(m/2 − 1)`
makes the sum `1` and (5.24) holds with it. The smallness (1.4) is unsquared and (6.1) squared.

Route (SS02): by §3.4 smooth data give smooth local solutions. In the Coulomb gauge of §5.1, the
components `q_β` solve §5.2; apply the estimate

    ‖v‖_{L²L^{(2d,2)}} + ‖dv‖_{C⁰Ḣ^{d/2−2}}
        ≤ C(‖f‖_{Ḣ^{d/2−1}} + ‖g‖_{Ḣ^{d/2−2}} + ‖Pv‖_{L¹Ḣ^{d/2−2}})

(SS02, (5.9)–(5.12), from the endpoint Strichartz estimate of PDE §8.1 and §8.3 by the real
interpolation of §5.1), and bound `‖Pq‖_{L¹Ḣ^{d/2−2}} ≤ C‖du‖²_{L²L^{(2d,2)}}‖du‖_{L^∞Ḣ^{d/2−1}}`
((5.24)) with the gauge bounds of §5.1. A continuity argument closes the bound for small `ε₀`, the
continuation criterion of §3.4 together with persistence gives global smooth solutions, and weak
limits with Rellich's theorem give the rough ones. Uniqueness is the energy estimate (2.9),
pp. 557–558, for the difference of two solutions in the class.

**Checks.**

- Scaling: `‖f(λ·) − p‖_{Ḣ^{d/2}}` and `‖λg(λ·)‖_{Ḣ^{d/2−1}}` do not depend on `λ`, and neither does
  `∫‖du‖²_{L^{2d}}dt`.
- The repaired exponents in (5.21): `d = 5`, `k₁ = k₂ = 0` give `a₁ = 2/3`, `a₂ = 1/3`, with sum `1`
  (SS02's `a₁ = 4/3` exceeds `1`).
- Geodesics composed with free waves with small critical data are global (§3.1), consistent with the
  theorem.

*Needs:* §3.1–§3.4, §5.1–§5.2 (with the Lorentz spaces of §5.1); PDE §8.1 and §8.3 (the endpoint
Strichartz estimate).

### 5.4 Compact groups and symmetric spaces

Let `d ≥ 4` and let `N` be a compact Lie group `G ⊆ U(n)` with a bi-invariant metric, or a compact
Riemannian symmetric space `G/K` totally geodesically embedded in `G`. For a map `s` into `G` write
`b = ½g(s⁻¹ds)g⁻¹` and `a` for a connection in the Coulomb gauge. Prove:

- **The gauged system.** A wave map `s` gives, after a gauge `g`, a solution of the **modified wave
  map** system: `□φ + (a, b) = 0`, `□ψ + a ∧ b = 0` and `b = dφ + d*ψ`, with NSU's `□ = dd* + d*d`
  on forms, and `Δa_j + Σ_k∂_k[a_k, a_j] + Σ_k∂_k[b_k, b_j] = 0` for `j = 0, …, d`. Conversely
  `s = g₊⁻¹g₋`, where `(d + a ± b)g_± = 0`, reconstructs the map up to constant factors, with
  `g = g₋`.
- **Well-posedness of the modified system.** For data small in `Ḣ^{d/2} × Ḣ^{d/2−1}` the modified
  system has a unique global solution in the space `S` of NSU, §2, with Lipschitz dependence
  `sup_t ‖v₁(t) − v₂(t)‖_{Ḣ^{d/2}} ≤ C‖(f₁, g₁) − (f₂, g₂)‖_{Ḣ^{d/2} × Ḣ^{d/2−1}}`.
- **Wave maps.** For such data the wave map is global and unique among gauge transforms of solutions
  of the modified system in `S`.

See NSU, Theorem 1.4, p. 57, Theorem 1.5, p. 58, Corollary 1.6, p. 59, the spaces of §2, pp. 61–64,
Proposition 2.12 and Theorem 2.13, p. 69, Theorems 4.3 and 4.4, pp. 72–76, Theorem 4.7, p. 76, and
Theorems 5.3, 5.6 and 5.7, pp. 80–81; Theorem 5.7 is proved in a sketch. NSU state on p. 50 that no
continuous dependence is available for the wave map itself, and on p. 59 that the construction does
not apply to non-compact groups. Slips: Theorem 1.5, p. 58, writes `g = g⁺·g⁻` and Corollary 5.5,
p. 80, writes `s = g₊g₋⁻¹`, where `s = g₊⁻¹g₋` is meant; the derivation on p. 59 has brackets of the
opposite sign to (d)′.

Route (NSU): the flat connections `d + a ± b` encode `s`; the Coulomb condition on `a` gives the
elliptic equation for `a`, solved by a fixed point for small `b` (NSU, Proposition 3.1, p. 70); the
modified system is then a semilinear system for `(φ, ψ)` whose nonlinearity is bounded by the
multiplication theorem 2.13 in mixed Lebesgue–Besov spaces. Reconstruction: with
`(d + a ± b)g_± = 0`, `s = g₊⁻¹g₋` satisfies `s⁻¹ds = 2g₋⁻¹bg₋`, so `g = g₋` gives back
`b = ½g(s⁻¹ds)g⁻¹` and `a = −dg g⁻¹ + b` (NSU, Theorem 5.1, p. 78).

**Checks.**

- The reconstruction: differentiating `s = g₊⁻¹g₋` gives
  `s⁻¹ds = g₋⁻¹((a + b) − (a − b))g₋ = 2g₋⁻¹bg₋`.
- `G = U(1)` and `s = e^{iθ}`: the commutators vanish, so `Δa = 0` and `a = 0`, and `b = ½i dθ` with
  `θ` a free wave; then `g₊ = e^{−iθ/2}`, `g₋ = e^{iθ/2}` and `g₊⁻¹g₋ = e^{iθ} = s`, while
  `g₊g₋⁻¹ = s⁻¹`.

*Needs:* §5.1–§5.3; YangMillsConnectionsAndCaloricGauge §1.1 and §1.3; PDE §7.2 (Besov spaces) and
§8.3.

### Examples

The acceptance examples of this layer are frames along a geodesic, the scaling of the critical
norms, the repaired exponents of SS02 (5.21), and the abelian case of the modified system.

### Dependencies

Layer 3; YangMillsConnectionsAndCaloricGauge §1.1, §1.3 and §4.1; RiemannianGeometry R5a; PDE §2.2,
§2.3, §7.2, §8.1 and §8.3; NoncommutativeIntegration §1.5, §1.6 and §2.5; from Tau Ceti revision
`34bc930` on, its decreasing rearrangement, Lorentz gauge, K-method and Hardy–Littlewood–Sobolev
inequality.

## Layer 6: frequency envelopes and the microlocal gauge

In Layers 6–8, `P_k` and `P_{<k}` are the Littlewood–Paley projections of PDE §7.1 to frequencies
`|ξ| ≈ 2^k` and `|ξ| < 2^k`, `φ_k = P_kφ`, and for a wave map `φ` into `S^{m−1}` the equation reads
`Pφ = −Q₀(φ, φ)φ` with `Q₀(φ, φ) = |∂_tφ|² − |∇φ|²` (§3.1). The papers of Tao cited in this layer
and in Layer 8 write `□ = −P`, and their `∂_αφ^†∂^αφ` is `−Q₀(φ, φ)`; this roadmap gives arXiv pages
for them.

### 6.1 Strichartz spaces and frequency envelopes

Let `d ≥ 5`. For `k ∈ ℤ` put

    ‖φ‖_{Str_k} = sup_{(q,r)} 2^{k/q + kd/r}(‖φ‖_{L^q_tL^r_x} + 2^{−k}‖∂_tφ‖_{L^q_tL^r_x}),

over the pairs `2 ≤ q, r ≤ ∞` with `1/q + (d − 1)/(2r) ≤ (d − 1)/4`. A **frequency envelope** with
parameters `ε` and `0 < σ < 1/2` is a positive sequence `(c_k)` with `‖c‖_{ℓ²} ≤ ε` and
`2^{−σ|k−k′|}c_{k′} ≤ c_k ≤ 2^{σ|k−k′|}c_{k′}`; data `(f, g)` lie underneath `c` when
`‖P_kf‖_{Ḣ^{d/2}} + ‖P_kg‖_{Ḣ^{d/2−1}} ≤ c_k` for every `k`. Prove:

- **Strichartz estimate.** For `φ` with frequencies `|ξ| ≈ 2^k`,
  `‖φ‖_{Str_k} ≤ C(‖(φ(0), ∂_tφ(0))‖_{Ḣ^{d/2} × Ḣ^{d/2−1}} + 2^{k(d/2−1)}‖Pφ‖_{L¹_tL²_x})`.
- **Envelopes.** The sequence
  `c_k = Σ_{k′} 2^{−σ|k−k′|}(‖P_{k′}f‖_{Ḣ^{d/2}} + ‖P_{k′}g‖_{Ḣ^{d/2−1}})` is an envelope with
  `‖c‖_{ℓ²} ≤ C_σ‖(f, g)‖_{Ḣ^{d/2} × Ḣ^{d/2−1}}`, and `(f, g)` lie underneath it.
- **The trichotomy.** `P_k(P_{k₁}φ·P_{k₂}ψ) = 0` unless `k = k₂ + O(1)` and `k₁ ≤ k₂ + O(1)`
  (low–high), or `k = k₁ + O(1)` and `k₂ ≤ k₁ + O(1)` (high–low), or `k ≤ k₂ + O(1)` and
  `k₁ = k₂ + O(1)` (high–high).

See Tao, *Global regularity of wave maps I. Small critical Sobolev norm in high dimension*, *Int.
Math. Res. Not.* 2001, no. 6, 299–328, arXiv:math/0010068v3 (WM I), the estimates (12)–(18) and
Theorem 2.1, pp. 8–9, and Definition 3.1, (19)–(22), p. 9; and Tao, *Global regularity of wave maps
II. Small energy in two dimensions*, *Comm. Math. Phys.* 224 (2001) 443–544, arXiv:math/0011173v3
(WM II), §1, p. 7, for the trichotomy, a name WM I does not use, and Definition 1, p. 11.
Theorem 2.1 rests on the endpoint estimate of Keel and Tao. The pairs `(2, 4)` and `(2, d − 1)` of
WM I (13)–(14) are admissible exactly when `d ≥ 5`, which is why WM I is stated for `d ≥ 5`.

Route: PDE §8.3 for a single frequency, where `Ḣ^s` norms are powers of `2^k`, and PDE §8.1 at the
endpoint; the envelope properties from `Σ_k 2^{−σ|k|} < ∞`; the trichotomy from the supports of the
transforms.

**Checks.**

- Admissibility: `(q, r) = (2, 4)` needs `1/2 + (d − 1)/8 ≤ (d − 1)/4`, that is `d ≥ 5`.
- The envelope dominates the data: the term `k′ = k` of the sum is the data norm at frequency `2^k`.
- The `Str_k` norm of a free wave at frequency `2^k` with data of norm `1` in `Ḣ^{d/2} × Ḣ^{d/2−1}`
  is bounded, as the energy pair `(∞, 2)` gives `2^{kd/2}‖φ‖_{L^∞L²}`.

*Needs:* PDE §7.1, §8.1 and §8.3.

### 6.2 The paradifferential equation and the gauge

Let `φ` be a classical wave map into `S^{m−1}` on `[0, T] × E`, `d ≥ 5`, with data underneath an
envelope `c` with `ε` small, and put `φ̃ = P_{<−10}φ` and `ψ = P₀φ` (by scaling it suffices to study
frequency `1`). Prove:

- **The paradifferential decomposition.** `Pψ = −2A_α∂^αψ + error`, where
  `A_α = ∂_αφ̃ φ̃^† − φ̃ ∂_αφ̃^†` is antisymmetric and the error is acceptable: its `L¹_tL²_x` norm
  is at most `CC₀³εc₀`, provided `‖P_kφ‖_{Str_k} ≤ C₀c_k` for all `k`.
- **The microlocal gauge.** For `M` large, the matrices `U = 1 + Σ_{−M<k≤−10}U_k`, with
  `U_k = ((P_kφ)(P_{<k}φ)^† − (P_{<k}φ)(P_kφ)^†)U_{<k}` and `U_{<k} = 1 + Σ_{−M<k′<k}U_{k′}`,
  satisfy `‖U^†U − 1‖_{L^∞} + ‖∂_t(U^†U − 1)‖_{L^∞} ≤ CC₀²ε`, `‖U‖_{L^∞} + ‖U⁻¹‖_{L^∞} ≤ C`, and
  `‖∂_αU − A_αU‖_{L¹_tL^∞_x} ≤ CC₀²ε`; and `w = U⁻¹ψ` solves `Pw = error` with an acceptable error.

See WM I, Propositions 3.2–3.3, pp. 10–11, Definition 4.1, p. 11, Proposition 4.2, (30)–(38), p. 12,
Proposition 5.1, (41), p. 15, the equation (44), p. 16, the gauge (45), pp. 16–17, and
Proposition 6.1, (46)–(51), p. 17, with §7; and WM II, (47), p. 24, for the version with the factors
in the opposite order. Tao remarks after Proposition 6.1 that the gauge has no continuity estimate
in `φ`, which is why the method gives regularity and not well-posedness. Tataru, *Bull. Amer. Math.
Soc.* 41 (2004), §4.6, p. 200, writes the gauge as `U_{<k}A^α_{<k} + ∂^αU_{<k} = 0`. Slips: WM I,
p. 10, writes `[0, 1]` for `[0, T]`, and Definition 3.1 writes `c_k ∼ c′_k` for the envelope
comparison; Tataru's survey, p. 200, writes `u^i_k` for `φ^i_k`.

Route (WM I): expand `P_0(Q₀(φ, φ)φ)` by the trichotomy; the only term not acceptable by the
Strichartz bounds and Hölder's inequality is the low–low–high interaction `2φ̃∂_αφ̃^†∂^αψ`, which
equals `−2A_α∂^αψ + 2∂_αφ̃(φ̃^†∂^αψ)`; the last term is an acceptable error because `φ̃^†∂^αψ` is
small in `L²_tL²_x` (WM I, Proposition 5.1, (41), p. 15, the analogue of `φ^†∂φ = 0`) and
`∇_{t,x}φ̃` is bounded in `L²_tL^∞_x` (WM I, (29), p. 12). The gauge `U` solves `∂_αU ≈ A_αU`
frequency by frequency; antisymmetry of `A_α` makes `U` nearly orthogonal, and
`Pw = U⁻¹(Pψ + 2A_α∂^αψ)` plus acceptable errors cancels the bad term.

**Checks.**

- The connection is antisymmetric: `A_α^† = φ̃∂_αφ̃^† − ∂_αφ̃φ̃^† = −A_α`.
- The compatibility of `∂^αU = A^αU`: differentiating twice and using the symmetry of `∂^α∂^βU`
  gives `∂^αA^β − ∂^βA^α = [A^α, A^β]`, the zero-curvature condition of a pure gauge.
- Sign: with `□ = −P`, WM I (31) reads `Pψ = 2φ̃∂_αφ̃^†∂^αψ + error`, and Tataru (19), p. 199, with
  `□ = P`, carries an extra antisymmetrizing term that is of lower order since `φ·∂φ = 0`; with WM I
  (44), p. 16, both give `Pψ = −2A_α∂^αψ + error`.

*Needs:* §3.1, §6.1.

### 6.3 Small critical data in `d ≥ 5`

Let `d ≥ 5`, `s > d/2` and `|s′ − d/2| < 1/2`. Prove: there are `ε > 0` and `C`, depending on
`s′`, such that smooth data in `𝒟^s(S^{m−1}, p)` with `‖f − p‖_{Ḣ^{d/2}} + ‖g‖_{Ḣ^{d/2−1}} < ε` have
a global smooth wave map `φ` into `S^{m−1}` with

    sup_t ‖(φ(t) − p, ∂_tφ(t))‖_{Ḣ^{s′} × Ḣ^{s′−1}} ≤ C‖(f − p, g)‖_{Ḣ^{s′} × Ḣ^{s′−1}}

(`exists_global_isWaveMapOn_sphere_of_five_le_finrank_of_small`).

See WM I, Theorem 1.1, p. 3, proved in §§3–8 by the bootstrap Proposition 3.2. WM I does not claim
well-posedness at `Ḣ^{d/2}` or scattering (footnote 3, p. 3), and treats `d = 4` only in WM II.
Klainerman and Rodnianski extended the result to other targets in `d ≥ 5` (WM I, footnote 4).

Route (WM I): by §3.4 the solution is smooth as long as it exists. Bootstrap
`‖P_kφ‖_{Str_k} ≤ C₀c_k` on `[0, T]`: by §6.2, `w = U⁻¹P_kφ` (rescaled to frequency `1`) solves a
wave equation with acceptable forcing, so §6.1 gives `‖P_kφ‖_{Str_k} ≤ (C₀/2)c_k` for `ε` small. The
envelope bound controls the `Ḣ^{s′}` norms for `|s′ − d/2| < σ` and, with the energy for the `L²`
part, the `H^{s″} × H^{s″−1}` norm for some `d/2 < s″ < d/2 + σ`, so the smooth solution continues
by §3.5, whose existence time for smooth data depends only on that norm (WM I, p. 10, with
footnote 9). WM I, p. 9, fixes `0 < σ < 1/2` and lets `ε` depend on `σ`; taking `σ` between
`|s′ − d/2|` and `1/2` gives the range of `s′`, with `ε` depending on `s′`.

**Checks.**

- Geodesics of `S^{m−1}` composed with free waves of small critical norm are global smooth wave
  maps, consistent with the theorem.
- The range of `s′`: the envelope's ratio `2^{σ|k−k′|}` with `σ < 1/2` loses at most `2^{σ|k|}`,
  which is summable against `2^{(s′ − d/2)k}` exactly when `|s′ − d/2| < σ`.

*Needs:* §3.4–§3.5, §6.1–§6.2.

### Examples

The acceptance examples of this layer are free waves at one frequency, the canonical envelope of
given data, and geodesics of spheres composed with free waves.

### Dependencies

Layer 3; PDE §7.1, §8.1 and §8.3.

## Layer 7: null-frame function spaces

This layer builds the function spaces in which Layer 8 closes its estimates for `d = 2` and `d = 3`.
Throughout, `d ≥ 2`, the space-time frequency is `(τ, ξ)`, `D₀ = |ξ|` and `D₋ = ||τ| − |ξ||`, and
`Q_{<j}` is the space-time multiplier to `D₋ ≲ 2^j`; `Q^±_{<j}` restricts further to `±τ ≥ 0`.
`Ẋ^{s,θ,q}_k` is the space of functions at frequency `2^k` with norm
`(Σ_j (2^{sk}2^{θj}‖Q_jφ‖_{L²})^q)^{1/q}`, the dyadic, homogeneous form of the space of §2.1. Tao
writes `n` for `d`; Tao's and Tataru's `□` is `−P`.

### 7.1 Null frames and null-frame atoms

For `ω ∈ S^{d−1}` put `ω̃ = (1, ω)/√2`, `NP(ω) = {(t, x) : t + ⟨x, ω⟩ = 0}`, and the **null
coordinates** `t_ω = (t, x)·ω̃` and `x_ω = (t, x) − t_ωω̃ ∈ NP(ω)`, with the Euclidean inner product
of `ℝ × E`. A cap `κ` is a set `{ω : |ω − ω₀| < r}` with `0 < r < 2`, and `Cκ` has the same centre
and radius `Cr`. Define:

- `NFA[κ]`, the atomic space whose atoms are the `F` with
  `‖F‖_{L¹_{t_ω}L²_{x_ω}} ≤ dist(ω, κ)` for some `ω ∉ 2κ`;
- `NFA*[κ]`, with norm `sup_{ω ∉ 2κ} dist(ω, κ)‖φ‖_{L^∞_{t_ω}L²_{x_ω}}`;
- `PW[κ]`, the atomic space whose atoms are the `φ` with `‖φ‖_{L²_{t_ω}L^∞_{x_ω}} ≤ 1` for some
  `ω ∈ κ`;
- `‖φ‖_{S[k,κ]} = 2^{dk/2}‖φ‖_{NFA*[κ]} + |κ|^{−1/2}2^{k/2}‖φ‖_{PW[κ]} + 2^{dk/2}‖φ‖_{L^∞_tL²_x}`.

Prove:

- **Null frames are Euclidean.** `‖φ‖_{L²_{t_ω}L²_{x_ω}} = ‖φ‖_{L²_tL²_x}`.
- **Duality.** `|⟨F, φ⟩| ≤ ‖F‖_{NFA[κ]}‖φ‖_{NFA*[κ]}` and
  `|⟨F, φ⟩| ≲ 2^{−dk/2}‖F‖_{NFA[κ]}‖φ‖_{S[k,κ]}`; also `‖φ‖_{L^∞_tL²_x} ≲ 2^{−dk/2}‖φ‖_{S[k,κ]}`.
- **Scaling and nesting.** `‖φ(2^jt, 2^jx)‖_{S[k+j,κ]} = ‖φ‖_{S[k,κ]}`, and for `κ′ ⊆ κ`,
  `‖F‖_{NFA[κ′]} ≤ ‖F‖_{NFA[κ]}` and `‖φ‖_{S[k,κ]} ≲ ‖φ‖_{S[k,κ′]}`.
- **Products.** `‖φψ‖_{NFA[κ]} ≲ dist(κ, κ′)^{−1}‖φ‖_{L²_tL²_x}‖ψ‖_{PW[κ′]}` when `2κ ∩ 2κ′ = ∅`,
  and the corresponding bound of `‖φψ‖_{L²_tL²_x}` by `S[k,κ]` and `S[k′,κ′]` norms.
- **Square summability.** For a finitely overlapping family `K` of caps of radius `r` inside `κ`
  and `φ_{κ′}` with frequencies `≈ 1`, directions in `κ′` and modulation `D₋ ≲ r²`,
  `‖Σ_{κ′} φ_{κ′}‖_{S[0,κ]} ≲ (Σ_{κ′} ‖φ_{κ′}‖²_{S[0,κ′]})^{1/2}`.
- **Free waves.** `‖φ‖_{S[k,κ]} ≲ ‖φ‖_{Ẋ^{d/2,1/2,1}_k}` for `φ` with directions in `κ`.

See Tao, WM II (Layer 6), §8, pp. 38–43: the null frame and (63), p. 39, Definition 5, p. 39, and
Proposition 2, (66)–(75), pp. 40–41, with the definitions of `NFA*[κ]`, `PW[κ]` and `S[k,κ]`, (76),
in its proof, p. 41. WM II says that `NFA[κ]` appears implicitly in its reference [38], Tataru's
paper in *Comm. Partial Differential Equations* 23 (1998) (p. 39), and on p. 33 it credits the
null-frame spaces to its reference [39], Tataru 2001 (§7.3). WM II, footnote 19, notes that in
`d ≥ 3` Strichartz estimates and Hölder's inequality can replace the product bounds.

Route (WM II): the first three items are direct from the definitions; for the products, reduce `ψ`
to a `PW[κ′]` atom and apply Hölder's inequality in the null frame `ω ∈ κ′`, where
`dist(ω, κ) ≥ dist(κ′, κ)`; square summability by orthogonality in the angular variable; free waves
by writing a free wave with directions in `κ` as an average of plane waves, each of which is bounded
in `L²_{t_ω}L^∞_{x_ω}` for `ω ∈ κ`.

**Checks.**

- `ω̃` is a unit vector and `(1, −ω)` lies in `NP(ω)`, so `(t, x) ↦ (t_ω, x_ω)` is an isometry of
  `ℝ^{1+d}` onto `ℝ × NP(ω)`, which gives the first item.
- Nesting: if `κ′ ⊆ κ`, then `2κ′ ⊆ 2κ` and `dist(ω, κ′) ≥ dist(ω, κ)`, so every `NFA[κ]` atom is an
  `NFA[κ′]` atom.
- The `PW` product: if `‖ψ‖_{L²_{t_ω}L^∞_{x_ω}} ≤ 1` with `ω ∈ κ′`, then `ω ∉ 2κ` as `2κ ∩ 2κ′ = ∅`,
  and Hölder's inequality gives
  `‖φψ‖_{L¹_{t_ω}L²_{x_ω}} ≤ ‖φ‖_{L²L²} ≤ dist(ω, κ)·‖φ‖_{L²L²}/dist(κ′, κ)`, so `φψ` is that
  multiple of an `NFA[κ]` atom.
- Every term of `‖·‖_{S[k,κ]}` is invariant under `φ ↦ φ(2^jt, 2^jx)`, `k ↦ k + j`: for example
  `2^{dk/2}‖φ‖_{L^∞L²}` and `2^{k/2}‖φ‖_{L²_{t_ω}L^∞_{x_ω}}` both gain and lose `2^{dj/2}` and
  `2^{j/2}`.

*Needs:* §2.1; PDE §7.1.

### 7.2 Tao's spaces `S[k]` and `N[k]`

For `l > 10` let `K_l` be the caps of radius `2^{−l+5}` centred at a maximal `2^{−l}`-separated set
of `S^{d−1}`, and `P_{k,κ}` the multiplier to `|ξ| ≈ 2^k` with direction in `κ`. Define:

- `‖φ‖_{S[k]}`, on functions at frequency `2^k`, is the sum of `‖∇_{t,x}φ‖_{L^∞_tḢ^{d/2−1}}`,
  `‖∇_{t,x}φ‖_{Ẋ^{d/2−1,1/2,∞}_k}` and
  `sup_± sup_{l>10} (Σ_{κ∈K_l} ‖P_{k,±κ}Q^±_{<k−2l}φ‖²_{S[k,κ]})^{1/2}`, and
  `‖φ‖_{S_k} = sup_{k′} 2^{δ|k−k′|}‖P_{k′}φ‖_{S[k′]}` for a small `δ > 0`;
- `‖φ‖_{S(c)} = ‖φ‖_{L^∞L^∞} + sup_k c_k^{−1}‖P_kφ‖_{S[k]}` for a frequency envelope `c` (§6.1);
- `N[k]`, the atomic space at frequency `2^k` whose atoms are the `F` with
  `‖F‖_{L¹_tL²_x} ≤ 2^{−(d/2−1)k}`, the `F` with modulation `≈ 2^j` and
  `‖F‖_{L²_tL²_x} ≤ 2^{j/2}2^{−(d/2−1)k}`, and the `F = Σ_{κ∈K_l} F_κ` with `F_κ` at modulation
  `≲ 2^{k−2l}`, `±τ > 0`, direction in `κ/2` and `(Σ_κ ‖F_κ‖²_{NFA[κ]})^{1/2} ≤ 2^{−(d/2−1)k}`;
- `N_k`, the atomic space whose atoms are the `F` such that `2^{100d|k−k′|}F` is an `N[k′]` atom for
  some `k′` (WM II, Definition 8, p. 49, which prints `N[k]` for `N[k′]`).

Prove, with `χ_{k=k′} = 2^{−δ|k−k′|}`, `χ_{k≥k′} = 2^{−δ(k′−k)₊}` and `L` any translation-invariant
bilinear or trilinear form with an integrable kernel:

- **Energy.** `‖φ‖_{S_k} ≲ ‖Pφ‖_{N_k} + ‖(φ(0), ∂_tφ(0))‖_{Ḣ^{d/2} × Ḣ^{d/2−1}}` for `φ` at
  frequency `2^k`, and `‖F‖_{N_k} ≲ 2^{(d/2−1)k}‖F‖_{L¹_tL²_x}`.
- **Algebra.** `‖L(φ, ψ)‖_{S(c)} ≲ ‖φ‖_{S(c)}‖ψ‖_{S(c)}` and `‖φ‖_{L^∞L^∞} ≲ ‖φ‖_{S(c)}`.
- **Products.** `‖P_kL(φ, F)‖_{N_k} ≲ χ_{k≥k₂}‖φ‖_{S(c)}‖F‖_{N_{k₂}}`.
- **Null forms.** `‖P_kL(∂_αφ, ∂^αψ)‖_{N_k} ≲ χ_{k=max(k₁,k₂)}‖φ‖_{S_{k₁}}‖ψ‖_{S_{k₂}}`.
- **Trilinear.** `‖P_kL(φ⁽¹⁾, ∂_αφ⁽²⁾, ∂^αφ⁽³⁾)‖_{N_k}` is at most
  `χ_{k=max(k₁,k₂,k₃)}χ_{k₁≤min(k₂,k₃)}Π_i ‖φ⁽ⁱ⁾‖_{S_{k_i}}`.

See WM II, Theorem 3, (16)–(31), pp. 14–15; §9, pp. 43–44, for `K_l` and `P_{k,κ}`, (78);
Definition 6, (79), p. 45; (86)–(88), p. 48; and Definition 7, pp. 48–49, with (91). The energy
estimate is proved in §11, the products in §15, the algebra in §16, the null form estimate in §17
and the trilinear estimate in §18. Slips in Theorem 3, p. 15: (24) prints `2^{(n−1)k}` and (26)
prints `2^{nk}` and `2^{(n−1)k}`, where Definition 7 and (91), p. 49, give `2^{(n/2−1)k}`,
`2^{nk/2}` and `2^{(n/2−1)k}`; (27) has `‖ψ‖_{N_{k₂}}` for `‖F‖_{N_{k₂}}`, and (28) assumes
`φ ∈ S_{k₂}` while its bound uses `S_{k₁}`.

Route (WM II): for the energy estimate, a free wave at frequency `2^k` lies in `Ẋ^{d/2,1/2,1}_k`
after a cut-off in time, and hence in `S[k]` by the last item of §7.1 (WM II, Lemma 8); the Duhamel
term is bounded atom by atom, after removing the cut-off `1_{[0,∞)}(t)`, with truncations along null
planes for the null-frame atoms, which have energy bounds in the frame `ω ∉ 2κ` at the cost of
`1/dist(ω, κ)`. The other bounds come from the geometry of the cone (§13) and a core product
estimate (§14), by decomposition in frequency, modulation and angle, with the products of §7.1 for
nearly parallel interactions.

**Checks.**

- The units: `S[k]` and `S_k` are dimensionless, and the `L¹L²` atom bound `2^{−(d/2−1)k}` makes
  `‖Pφ‖_{N_k}` scale like `‖(φ(0), ∂_tφ(0))‖_{Ḣ^{d/2} × Ḣ^{d/2−1}}`. In `d = 2`, `Ḣ⁰ = L²` and
  `‖F‖_{L¹Ḣ⁰} = ‖F‖_{L¹L²}`, so the printed factor `2^{(n−1)k} = 2^k` of (24) is a slip.
- Modulation atoms against the second term of `S[k]`: if `F` has frequency `2^k`, modulation `2^j`
  and `‖F‖_{L²L²} = 2^{j/2}2^{−(d/2−1)k}`, the solution `u` of `Pu = F` with that support has
  `|τ² − |ξ|²| ≈ 2^{j+k}`, so
  `2^{(d/2−1)k}2^{j/2}‖∇_{t,x}u‖_{L²L²} ≈ 2^{(d/2−1)k}2^{j/2}2^{−j}‖F‖_{L²L²} = 1`.
- Functions with `2^{−k}∇_{t,x}φ ∈ Ẋ^{d/2,1/2,1}_k` lie in `S[k]`: the first two terms by the
  embedding `Ẋ^{s,1/2,1} ⊆ L^∞Ḣ^s`, the third by the last item of §7.1 and the finite overlap of the
  caps.

*Needs:* §1.1, §2.1, §2.3, §6.1, §7.1; PDE §7.1 and §8.1.

### 7.3 Tataru's spaces for Besov data in `d = 2, 3`

At frequency `λ = 2^k`, let `X^{θ,q}_λ` have norm `(Σ_μ μ^{θq}‖Q_{λμ}u‖^q_{L²})^{1/q}`, where
`Q_{λμ}` restricts to `|ξ| ≈ λ` and `D₋ ≈ μ`. Define:

- `Y_{λ,α}` for dyadic `α ≤ 1`, the atomic space whose atoms `u` have transforms within
  `α²λ/20` of the cone at frequency `λ` and, for each sector `R^j_α` of angle `α`, a direction `Θ_j`
  at angle `α_j ≥ α` from it with `Σ_j (λα_j)^{−2}‖PR^j_αu‖²_{L¹_{t_{Θ_j}}L²_{x_{Θ_j}}} ≤ 1` and
  `Σ_j α_j²‖R^j_αu‖²_{L^∞_{t_{Θ_j}}L²_{x_{Θ_j}}} ≤ 1`;
- `F_λ = X^{1/2,1}_λ + Σ_α Y_{λ,α}`, `G_λ = λ(PF_λ)′` formally, and
  `‖u‖_F = Σ_λ λ^{d/2}‖S_λu‖_{F_λ}`, `‖u‖²_{F^s} = Σ_λ λ^{2s}‖S_λu‖²_{F_λ}`.

Prove, for `d = 2, 3`:

- **Linear.** `F` contains the free waves with data in `Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}`,
  `F ⊆ C(Ḃ^{d/2}_{2,1}) ∩ Ċ¹(Ḃ^{d/2−1}_{2,1})`, and the solution of `Pu = f` with zero data maps
  `PF` to `F`; likewise for `F^s` with `Ḣ^s × Ḣ^{s−1}`.
- **Embeddings.** `X^{1/2,1}_λ ⊆ F_λ ⊆ X^{1/2,∞}_λ ∩ L^∞_tL²_x`, and
  `‖u‖_{L^∞} ≲ λ^{d/2}‖u‖_{F_λ}`.
- **Algebra.** `F` is an algebra, `F·PF ⊆ PF`, and
  `‖uv‖_{F^s} ≲ ‖u‖_F‖v‖_{F^s} + ‖u‖_{F^s}‖v‖_F`, with `(F ∩ F^s)·P(F ∩ F^s) ⊆ P(F ∩ F^s)`.

See Tataru, *On global existence and scattering for the wave maps equation*, *Amer. J. Math.* 123
(2001) 37–77, cited by the pages of Tataru's preprint `wm2b` (37 pp.): the requirements
(i)–(iv) and (i)′–(iv)′, p. 4, with (8); `X^{θ,q}_λ`, p. 8; §6: `F_λ` and `Y_{λ,α}`, p. 22,
Propositions 6.1–6.2 and Corollary 6.3, (29)–(31), pp. 22–23, Proposition 6.5 and `G_λ`, p. 25,
Proposition 6.6, p. 26, and Theorem 5, (41)–(45), p. 30; §7, pp. 35–36, for `F`, `F^s` and the
reduction of (iii)–(iv) to Theorem 5. Tataru's `Ḃ^{2,1}_s` is `Ḃ^s_{2,1}`, and Tataru's `n` is `d`.
Slips: p. 35 writes `S_λF` for `S_λu` in `‖u‖_{F^s}`; p. 30 says Theorem 5 is weaker than
"Theorems 3,5" for Theorems 3 and 4; p. 23 cites "Theorem 3.5" and "Proposition 5.2" for
Proposition 3.5 and Lemma 5.2.

Route (Tataru 2001): the linear properties from the characteristic energy estimates in a frame
transversal to each sector; the dyadic products of Theorem 5 by splitting each factor at distance
`μ` from the cone and using the null-frame energy bounds for the parts near it; the global algebra
properties by summing the dyadic estimates over the trichotomy of §6.1, which the `ℓ¹` sum over `λ`
makes possible at the critical exponent.

**Checks.**

- The scaling: `λ^{d/2}‖S_λu‖_{F_λ}` and the `Ḃ^{d/2}_{2,1}` norm of `S_λu(0)` both scale like
  `λ^{d/2}‖·‖_{L²}`, consistent with the first item.
- Why `ℓ¹`: with the `ℓ²` sum the algebra property fails already for `L^∞`, since
  `Ḣ^{d/2} ⊄ L^∞` while `Ḃ^{d/2}_{2,1} ⊆ L^∞`.

*Needs:* §2.1, §6.1, §7.1; PDE §7.1 and §8.1.

### 7.4 The `ℓ²` spaces and the Moser estimate

Prove: there are spaces `𝐒`, of functions modulo constants, and `𝐍` on `ℝ × E` with
`‖∇_{t,x}φ‖_{C(Ḣ^{d/2−1})} ≲ ‖φ‖_𝐒 ≲ ‖Pφ‖_𝐍 + ‖(φ(0), ∂_tφ(0))‖_{Ḣ^{d/2} × Ḣ^{d/2−1}}`, `ℓ²` sums of
dyadic pieces, `𝐒 ∩ L^∞` an algebra, the null form bound
`‖P_i(∂^αφ_k∂_αψ_j)‖_𝐍 ≲ 2^{−δ(k−i)₊}‖φ_k‖_𝐒‖ψ_j‖_𝐒`, the trilinear bound, and `𝐒` weakly closed;
and the **Moser estimate**: for `F` smooth with bounded derivatives,
`‖F(φ)‖_𝐒 ≲ ‖φ‖_𝐒(1 + ‖φ‖^K_𝐒)` with `K` depending only on `d`, and the same with `𝐒_c`, the space
with frequency envelope `c`, on the left and the first factor on the right.

See Tataru, *Rough solutions for the wave maps equation*, *Amer. J. Math.* 127 (2005) 293–377,
Theorem 4.1, (4.1)–(4.8), pp. 322–323, which it calls "essentially contained" in Theorem 3 of WM II,
and Theorem 4.3, (4.11)–(4.12), p. 326, proved in §9. Its dyadic pieces are those of §7.2; `𝐍` is
close to Tataru 2001's `PF`, and `𝐒` is enlarged so that `𝐒 ∩ L^∞` is an algebra (Tataru, *Bull.
Amer. Math. Soc.* 41 (2004), §4.4, p. 199).

Route (Tataru 2005): Theorem 4.1 from §7.2 by summing the dyadic bounds in `ℓ²`. For the Moser
estimate, choose a frequency envelope `c` with `‖c‖_{ℓ²} ≲ 1` and `‖φ‖_{𝐒_c} ≲ ‖φ‖_𝐒`, which
reduces (4.11) to (4.12), and prove the dyadic bound
`‖P_kF(φ)‖_𝐒 ≲ c_k‖φ‖_{𝐒_c}(1 + ‖φ‖_𝐒)^K`, (9.1), by an iterated paradifferential expansion of
`F(φ)`, using the dyadic structure (9.2) of the `𝐒` norm and the bound (9.3) of its null-frame part
(Tataru 2005, §9, pp. 355–356).

**Checks.**

- Constants: `F(φ) − F(0)` and `F(φ)` agree in `𝐒`, as `𝐒` is taken modulo constants, so the bound
  has no `F(0)` term.
- Linear `F(y) = ay` gives `‖aφ‖_𝐒 = |a|‖φ‖_𝐒`, consistent with the bound.

*Needs:* §7.2.

### Examples

The acceptance examples of this layer are plane waves in a null frame, the products of §7.1 for
separated caps, and free waves at one frequency in `S[k]`, `F_λ` and `𝐒`.

### Dependencies

§1.1, §2.1, §2.3 and Layer 6; PDE §7.1 and §8.1.

## Layer 8: small critical data in every dimension

In this layer `d ≥ 2`, and data are small in the scale-invariant space `Ḣ^{d/2} × Ḣ^{d/2−1}`, or in
the Besov space `Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}`, which embeds in `L^∞`. In `d = 2` the critical
space is the energy space `Ḣ¹ × L²`.

### 8.1 Spheres

Let `d ≥ 2`. Prove: there is `ε > 0` such that smooth data in `S^{m−1}` with `f − p` and `g`
compactly supported and `‖f − p‖_{Ḣ^{d/2}} + ‖g‖_{Ḣ^{d/2−1}} < ε` have a global smooth wave map
into `S^{m−1}` (`exists_global_isWaveMapOn_sphere_of_small`), and for `s` close to `d/2`,

    sup_t ‖(φ(t), ∂_tφ(t))‖_{Ḣ^s × Ḣ^{s−1}} ≤ C‖(f, g)‖_{Ḣ^s × Ḣ^{s−1}}.

See Tao, WM II (Layer 6), Theorem 1, p. 3, with the classical initial data of p. 2, Theorem 2,
p. 11, the outline, pp. 12–13, and the main Proposition 1, pp. 18–19; it uses the spaces of §7.2 and
the method of Layer 6, with the gauge of WM II, (47), p. 24. WM II proves global regularity of
classical solutions; it does not claim well-posedness or scattering (Tataru, *Bull. Amer. Math.
Soc.* 41 (2004), §4.3, p. 199). WM II's (47) says "for `k ≥ M`" where `k > −M` is meant, since
`U_k = 0` for `k ≤ −M`, and Definition 1 writes `c_k ∼ c′_k` for the envelope comparison.

Route (WM II, pp. 12–13): as in §6.3, assume `φ_k = P_kφ ∈ S_k`, the space of §7.2, and improve the
bound. As `|φ| = 1`, `φ ∈ S(c)`. The gauge `U_{≤k}`, a polynomial in `φ` and the `φ_{k′}` built as
in §6.2, lies in `S(c)`; the renormalized `w_k = U_{≤k−10}φ_k` has `Pw_k ∈ N_k` by the null form and
trilinear estimates of §7.2, so `w_k ∈ S_k` by the energy estimate; inverting `U_{≤k−10}` in `S(c)`
gives `φ_k ∈ S_k` with a better constant, and (31) of WM II puts `φ` underneath the envelope `Cc`.
The `Ḣ^s` bounds for `s` near `d/2` follow from the envelope, and, as in §6.3, the smooth solution
continues by §3.5.

**Checks.**

- In `d = 2`, `‖f − p‖_{Ḣ¹} + ‖g‖_{L²}` is comparable to the square root of the energy of §3.3, so
  the theorem is global regularity for small energy.
- A geodesic of `S^{m−1}` composed with a free wave of small critical norm is a global smooth wave
  map, consistent with the theorem.
- For `d ≥ 5` the theorem contains §6.3 for compactly supported data; the range of `s` there,
  `|s − d/2| < 1/2`, is explicit.

*Needs:* §3.1, §3.3–§3.5, §6.1–§6.3, §7.2.

### 8.2 General targets

Let `N` be as in Layer 3 and `d ≥ 2`. Prove: the wave map equation is well posed for small data in
`Ḣ^{d/2} × Ḣ^{d/2−1}` in the following sense.

- **Smooth solutions.** Smooth data with `f − p` and `g` compactly supported and small
  `Ḣ^{d/2} × Ḣ^{d/2−1}` norm have a global smooth wave map, with
  `sup_t ‖(φ(t), ∂_tφ(t))‖_{Ḣ^s × Ḣ^{s−1}} ≲ ‖(f, g)‖_{Ḣ^s × Ḣ^{s−1}}` for `s ≥ d/2`. For `d = 2`:
  `exists_global_isWaveMapOn_of_finrank_eq_two_of_small`.
- **Rough solutions.** Small data in `Ḣ^{d/2} × Ḣ^{d/2−1}` have a solution, bounded in
  `L^∞(Ḣ^{d/2} × Ḣ^{d/2−1})`, which is the unique limit of smooth solutions in
  `L^∞(H^{d/2} × H^{d/2−1})` locally.
- **Weak stability.** For `s < d/2` close to `d/2`, two smooth solutions `φ⁽¹⁾` and `φ⁽²⁾` satisfy
  `sup_t ‖w[t]‖_{Ḣ^s × Ḣ^{s−1}} ≲ ‖w[0]‖_{Ḣ^s × Ḣ^{s−1}}` for `w = φ⁽¹⁾ − φ⁽²⁾`, where
  `w[t] = (w(t), ∂_tw(t))`.
- **Continuous dependence.** For such `s`, convergence of the data in
  `(Ḣ^{d/2} × Ḣ^{d/2−1}) ∩ (Ḣ^s × Ḣ^{s−1})` implies convergence of the solutions in
  `L^∞(Ḣ^{d/2} × Ḣ^{d/2−1}) ∩ L^∞(Ḣ^s × Ḣ^{s−1})`.

See Tataru, *Rough solutions for the wave maps equation*, *Amer. J. Math.* 127 (2005) 293–377,
Theorem 1.2, (1.4)–(1.6), p. 296, for targets "uniformly isometrically embedded" in Euclidean space
(Definition 1.1, p. 294), which compact `N` are; its local version Theorem 1.3, pp. 296–297; the
spaces of §7.4; the bootstrap Theorem 6.1, the gauge of Lemma 6.3, the linearized equation in §7 and
the proof in §8. Dimensions: Theorem 1.2 states none, and p. 298 says that the article is focused on
`n = 2` and that the results hold in higher dimensions with many simplifications; p. 308 treats one
case of an estimate of §3 for `n = 2` only and leaves the other dimensions to the reader. Tataru,
*Bull. Amer. Math. Soc.* 41 (2004), Theorem 7, p. 190, states the result for `n ≥ 2`. Slips in
Theorem 1.2: (1.5) prints `H^{n/2}` without the dot on both sides, and (iv) concludes `φ_n − φ₀ → 0`
for `φ_n − φ`; the local form on p. 294 writes `u` for `φ`. D'Ancona and Georgiev showed that the
dependence on the data cannot be uniformly continuous in `Ḣ^{d/2} × Ḣ^{d/2−1}` (Tataru 2005,
p. 298), which is why (iv) adds the `Ḣ^s` norm. No source of this roadmap proves scattering for data
small in `Ḣ^{d/2} × Ḣ^{d/2−1}`, and this section does not state it.

Tataru's proof is written out for `d = 2`. For `d ≥ 3` the proof runs the same argument in the
`d`-dimensional spaces of §7.2 and §7.4; Tataru 2005, p. 298, says that it carries over with many
simplifications. For `d ≥ 4`, global smooth solutions for small critical data also follow from §5.3.

Route (Tataru 2005): write the equation as `□φ^i = −S^i_{jk}(φ)∂^αφ^j∂_αφ^k` with `S = −II` and
`□ = −P`, and bootstrap the `𝐒` and `𝐒_c` norms of §7.4 for a frequency envelope of the data
(Theorem 6.1, p. 337). Since `S^j_{il}(φ)∂φ^j = 0` (the values of `S` are normal to `N` and `∂φ` is
tangent), the paradifferential form of the equation can be written with the antisymmetric
coefficient `(A^l_j)_{<k−C} = (S^l_{ij}(φ)_{<k−C} − S^j_{il}(φ)_{<k−C})∂φ^i_{<k−C}`, so that
`□φ_k = 2A_{<k−C}∂φ_k + error` (Lemma 6.2, p. 339); a gauge `U_{<k−C} ∈ 𝐒` with
`U_{<k−C}U^t_{<k−C} − I` small in `L^∞`, built inductively by `U_k = −U_{<k−C}B(φ)_{<k−C}φ_k` as in
WM II, removes this term (Lemma 6.3, pp. 340–341), and the null form, trilinear and Moser estimates
of §7.4 bound the rest. The weak stability (1.6) comes from the linearized equation (§7, p. 346),
and the rough solutions and continuous dependence from (1.6) and the envelope bounds (§8, p. 350).

**Checks.**

- The sign `S = −II`: with `⟨S(X, Y), ν⟩ = ⟨∂_Xν, Y⟩` for a normal field `ν` and
  `II(X, Y) = (∂_XY)^⊥`, differentiating `⟨Y, ν⟩ = 0` gives `⟨S(X, Y), ν⟩ = −⟨II(X, Y), ν⟩`, so
  `□φ = −S(φ)(∂^αφ, ∂_αφ) = II(φ)(∂^αφ, ∂_αφ)`, which with `□ = −P` and `∂^α∂_α = −∂_t² + Σ_j ∂_j²`
  is `Pφ = II(∂_tφ, ∂_tφ) − Σ_j II(∂_jφ, ∂_jφ)`, the equation of §3.1.
- For `N = S^{m−1}`, `II_p(X, Y) = −⟨X, Y⟩p`, and the theorem contains §8.1 for compactly supported
  data.
- Scale invariance: `φ(λt, λx)` has the same `Ḣ^{d/2} × Ḣ^{d/2−1}` norm as `φ`, so smallness cannot
  be traded for time, and the result is global at once.

*Needs:* §3.1, §3.3–§3.4, §7.2, §7.4.

### 8.3 Besov data in `d = 2, 3`

Let `d ∈ {2, 3}` and `N` as in Layer 3. Prove:

- **Well-posedness.** There are `ε₀, C₀ > 0` such that data with
  `‖(f − p, g)‖_{Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}} < ε₀` have a global solution with
  `‖(φ(t), ∂_tφ(t))‖_{Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}} ≤ C₀`, which is the unique limit of smooth
  solutions and depends smoothly on the data; if also `(f, g) ∈ Ḣ^s × Ḣ^{s−1}` with `s > d/2`, then
  `‖(φ(t), ∂_tφ(t))‖_{Ḣ^s × Ḣ^{s−1}} ≤ C₁‖(f, g)‖_{Ḣ^s × Ḣ^{s−1}}` with `C₁` depending on `s`.
- **Scattering.** For such data there are unique free waves `φ^±` with data in
  `Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}` such that `φ(t) − φ^±(t) → 0` in `Ḃ^{d/2}_{2,1}` and
  `∂_t(φ − φ^±)(t) → 0` in `Ḃ^{d/2−1}_{2,1}` as `t → ±∞`; the maps from the data to the data of
  `φ^±` are local diffeomorphisms in `Ḃ^{d/2}_{2,1} × Ḃ^{d/2−1}_{2,1}` and in `Ḣ^s × Ḣ^{s−1}`,
  `s > d/2`.

See Tataru 2001 (§7.3), Theorem 1, (5)–(6), pp. 2–3, and Theorem 2, p. 3, for a compact Riemannian
target written in local coordinates as `□φ + Γ(φ)Q₀(φ, φ) = 0`, (3), where Tataru's `□` is `−P` and
Tataru's `Q₀` is minus ours; the fixed point scheme, (7), and the requirements (i)–(iv), p. 4. The
abstract states `n = 2, 3`; Theorem 1 does not restate it. Tataru 2001, p. 2, attributes the case
`n ≥ 4` to Tataru's paper in *Comm. Partial Differential Equations* 23 (1998); that case is not
stated here. Tataru 2001, p. 3, notes that finite speed of propagation gives local existence for
large Besov data, with a lifespan depending on the data.

Route (Tataru 2001): `Ḃ^{d/2}_{2,1} ⊆ L^∞` with a small norm, so `f` stays near `p` and the solution
near `p` stays in one chart of `N`; there, with `2Q₀(u, v) = P(uv) − uPv − vPu` (§1.1), the
nonlinearity is a sum of terms `a(φ)Pφ` and `b(φ)P(φ²)` with smooth `a` and `b`, and the contraction
`φ = φ₀ + P⁻¹𝒩(φ)`, with `P⁻¹` the Duhamel solution operator and `𝒩` the nonlinearity, closes in `F`
by the properties (i)–(iv) of §7.3, and in `F ∩ F^s` by (i)′–(iv)′. Scattering (Tataru 2001, p. 5):
the free evolution pulled back from `(φ(t), ∂_tφ(t))` converges as `t → ±∞` exactly when the four
limits (10) of `e^{∓it|D|}(i|D|φ ± ∂_tφ)` exist, which Proposition 6.2, p. 23, gives for every
function in `F` and `F^s` ((10) and Proposition 6.2 pair `e^{−it|D|}` with `i|D|φ − ∂_tφ`, a slip
against the free evolution `S(t)` of p. 5); the scattering maps are smooth because the fixed point
is, and their linearization at `0` is the identity because the nonlinearity is quadratic, so they
are local diffeomorphisms.

**Checks.**

- `Ḃ^{d/2}_{2,1} ⊆ L^∞`: `‖P_kf‖_{L^∞} ≲ 2^{kd/2}‖P_kf‖_{L²}`, summed over `k`; the same fails for
  `Ḣ^{d/2}`, whose functions can be unbounded, which is why §8.1 and §8.2 need the gauge.
- The identity `2Q₀(u, v) = P(uv) − uPv − vPu` with our `Q₀` is Tataru's (2) with Tataru's `□ = −P`
  and `Q₀ = −(ours)`.

*Needs:* §1.1, §3.1, §7.3; PDE §7.1 (Bernstein's inequalities) and §7.2 (Besov spaces).

### Examples

The acceptance examples of this layer are the sphere with geodesics composed with small free waves,
and Besov data concentrated at one frequency.

### Dependencies

§1.1; Layers 3, 6 and 7; PDE §7.1 and §7.2.

## Layer 9: smooth Yang–Mills–Higgs fields in `ℝ^{1+3}`

Layers 9–11 work on `ℝ^{1+3}` with the metric `diag(−1, 1, 1, 1)`, coordinates `x⁰ = t` and
`x¹, x², x³`, Greek indices from `0` to `3` and Latin indices from `1` to `3`, raised and lowered
with the metric. A structure group is a triple `(r, G, ⟨·,·⟩)` as in
YangMillsConnectionsAndCaloricGauge §1.1, which writes `N` for `r`: `G` a closed subgroup of `U(r)`,
its Lie algebra `𝔤 ⊆ 𝔲(r)`, and an `Ad(G)`-invariant inner product on `𝔤`. Here `N` stays the target
of Layers 3–8.

### 9.1 The Yang–Mills–Higgs system

Let `(r, G, ⟨·,·⟩)` be a structure group, `V` a finite-dimensional real inner product space with an
orthogonal representation `ρ : G → O(V)` and derivative `dρ : 𝔤 → 𝔰𝔬(V)`, and `P : V → ℝ` a
`G`-invariant polynomial of degree at most `4` with `P ≥ 0` and `P(0) = 0`, so that `∇P(0) = 0`
(EM II, p. 202: positivity and finite energy exclude constant and linear terms). For a smooth
`𝔤`-valued potential `A = A_α dx^α` and a smooth `φ : ℝ^{1+3} → V` put `D_αφ = ∂_αφ + dρ(A_α)φ`,
`D_αB = ∂_αB + [A_α, B]` for `𝔤`-valued `B`, and `F_{αβ} = ∂_αA_β − ∂_βA_α + [A_α, A_β]`. The
**Yang–Mills–Higgs system** (YMH) is

    D^αF_{αβ} = J_β,    D^αD_αφ = ∇P(φ),

where the current `J_β` is the `𝔤`-valued function with `⟨J_β, X⟩ = (dρ(X)φ, D_βφ)` for all `X ∈ 𝔤`.
For `V = 0` it is the **Yang–Mills equation** `D^αF_{αβ} = 0`. Prove:

- (YMH) are the Euler–Lagrange equations of
  `ℒ = −¼⟨F_{αβ}, F^{αβ}⟩ − ½(D_αφ, D^αφ) − P(φ)`.
- For every smooth `φ` with `D^αD_αφ = ∇P(φ)`, `D^βJ_β = 0`; and `D^βD^αF_{αβ} = 0` for every smooth
  potential. So the first equation is compatible with the second.
- **Gauge invariance.** For smooth `O : ℝ^{1+3} → G`, `(A, φ)` solves (YMH) exactly when
  `(O·A, ρ(O)φ)` does, where `O·A = Ad(O)A − (∂O)O⁻¹`. `F[O·A] = Ad(O)F[A]` and
  `D(O·A)(ρ(O)φ) = ρ(O)D(A)φ`.
- **The temporal gauge.** Every smooth solution is gauge equivalent to one with `A₀ = 0`: the
  solution `O` of `∂_tO = OA₀`, `O(0, x) = 1`, is smooth and `G`-valued, and `(O·A)₀ = 0`. In the
  temporal gauge put `E_j = F_{0j} = ∂_tA_j` and `π = ∂_tφ`. Then (YMH) is the evolution system

      ∂_tA_j = E_j,  ∂_tE_j = Σ_k D_kF_{kj} − J_j,  ∂_tφ = π,  ∂_tπ = Σ_k D_kD_kφ − ∇P(φ),

  together with the **constraint** `𝒞 = Σ_k D_kE_k + J₀ = 0`, where `⟨J₀, X⟩ = (dρ(X)φ, π)`.
  For smooth solutions of the evolution system, `∂_t𝒞 = −D^βJ_β = 0`, so the constraint holds for
  all times once it holds at `t = 0`.
- **Energy.** For smooth solutions whose fields `F` and `Dφ` decay with all derivatives faster
  than every power of `|x|`, the energy

      ℰ(t) = ∫ (½Σ_j |F_{0j}|² + ½Σ_{j<k} |F_{jk}|² + ½|D₀φ|² + ½Σ_j |D_jφ|² + P(φ)) dx

  is constant. Its density is gauge invariant. On backward cones
  `K = {(t, x) : |x − x₀| ≤ R − t, 0 ≤ t ≤ R}`, the energy in `{|x − x₀| ≤ R − t}` is non-increasing
  in `t`. So a solution whose data `(A_j, E_j, φ, π)` vanish on `{|x − x₀| ≤ R}` has `F = 0`,
  `Dφ = 0` and `P(φ) = 0` in `K`.

See Eardley and Moncrief (EM), *Comm. Math. Phys.* 83 (1982) 171–191 (EM I), (2.1)–(2.15),
pp. 173–175, for the Lagrangian (2.9), the Hamiltonian variables (2.13) and the temporal-gauge
system with the constraint (2.14)–(2.15); and *Comm. Math. Phys.* 83 (1982) 193–212 (EM II), (2.6)
and (2.10)–(2.16), pp. 195–197, for the hypotheses on `P` and the covariant wave equations satisfied
by `F` and `Dφ`. EM write `Tr` for minus the matrix trace, so that `Tr{θ_aθ_b} = δ_ab` for their
antisymmetric basis `θ_a` of `𝔤` (EM I, footnote 1, p. 174); their `Tr{−¼F_{μν}F^{μν}}` is the first
term of `ℒ` for the inner product `−tr(XY)`.

Route: the Euler–Lagrange computation; `D^βD^αF_{αβ} = ½[F^{βα}, F_{αβ}] = 0` by the commutator
identity of YangMillsConnectionsAndCaloricGauge §1.3, which holds on any open set of `ℝ⁴` because it
does not involve the metric; `D^βJ_β = 0` by differentiating `⟨J_β, X⟩` and using the Higgs equation
and the invariance of `P`. The constraint identity: in the temporal gauge
`∂_t(Σ_k D_kE_k) = Σ_k D_k∂_tE_k + Σ_k[E_k, E_k] = −Σ_k D_kJ_k`, because `Σ_{j,k} D_kD_jF_{jk} = 0`.
For the energy, contract the energy–momentum tensor
`T_{αβ} = ⟨F_{αγ}, F_β^γ⟩ − ¼m_{αβ}⟨F, F⟩ + (D_αφ, D_βφ) − m_{αβ}(½(Dφ, Dφ) + P(φ))`, whose
divergence vanishes on solutions, with `∂_t` and integrate over `K` against smooth cut-offs of the
cone, as in SemilinearWaveEquations §1.2. The flux through the mantle is non-negative because
`T(∂_t, ∂_t + ω·∇) ≥ 0` for unit `ω`.

**Checks.**

- **Maxwell–Klein–Gordon.** For `G = U(1)`, `𝔤 = iℝ` with `⟨ia, ib⟩ = ab`, `V = ℂ = ℝ²` with
  `ρ(e^{iθ})φ = e^{iθ}φ` and `P = 0`, write `A_α = ia_α` with real `a_α`. Then `D_α = ∂_α + ia_α`,
  `J_β = i Im(φ̄D_βφ)`, and (YMH) is (MKG) of Layer 10. Its temporal-gauge constraint is
  `Σ_k ∂_k∂_ta_k = −Im(φ̄∂_tφ)`.
- For `G = U(1)` and `φ = 0`, (YMH) is the linear Maxwell system `∂^αF_{αβ} = 0`. In the Coulomb
  gauge with `a₀` decaying at infinity, `a₀ = 0` and each `a_j` solves the free wave equation.
- A pure gauge `A = −(∂O)O⁻¹` with `φ = 0` has `F = 0` and solves the Yang–Mills equation, with zero
  energy.

*Needs:* YangMillsConnectionsAndCaloricGauge §1.1 and §1.3; Mathlib's `Matrix.unitaryGroup` and the
Picard–Lindelöf theorem (`IsPicardLindelof`); SemilinearWaveEquations §1.2 (the cut-off argument on
cones) and Mathlib's integration by parts on `ℝ³`.

### 9.2 Local existence and smoothness

For an integer `s ≥ 1` let `ℋ_s = (H^{s+1} × H^s)²` be the space of data `(A_j, E_j, φ, π)` on
`ℝ³`, with `A_j, E_j` in `𝔤` and `φ, π` in `V`. Prove (EM I):

- **Local existence.** For data in `ℋ_s` that satisfy the constraint, there are a maximal time
  `T* ∈ (0, ∞]` and a unique solution `u ∈ C([0, T*); ℋ_s)` of the integral equation below, with
  `‖u(t)‖_{ℋ_s} → ∞` as `t → T*` if `T* < ∞`. The constraint holds for all `t < T*`: for data in the
  domain of `𝒜` by the identity of §9.1, and in general by approximation with such data satisfying
  the constraint and continuous dependence. The same holds backwards in time.
- **Smoothness.** If the data lie in `ℋ_{s+k}` for an integer `k ≥ 1`, then `u` is `k` times
  continuously differentiable into `ℋ_s`, with `∂_t^ju ∈ C([0, T*); ℋ_{s+k−j})`. For `k ≥ 2` the
  potentials `A_j` and `φ` are `C^k` and `E_j`, `π` are `C^{k−1}` on `[0, T*) × ℝ³`, and `(A, φ)`
  with `A₀ = 0` is a classical solution of (YMH). In particular, smooth data with compact support
  that satisfy the constraint have a smooth solution on `[0, T*) × ℝ³`.

See EM I, Theorem 1, p. 179, Corollary 2, p. 180, Theorem 3, p. 182, Corollary 4, p. 183, and
Corollary 7, p. 184.

Route (EM I, §II A–B, pp. 175–178): split `A` and `E` into transverse and longitudinal parts. In the
temporal-gauge system the longitudinal part of `E` is constant in the linearized equations, so
`A^L(t) = A^L(0) + tE^L(0)` gains no regularity and the linearized flow is not a group on
`H^{s+1} × H^s`. EM replace `E^L` by `E^C`, the solution of the constraint
`∂_iE^C_i = [E_j, A_j] − (π·θ_aφ)θ_a` given by `E^C = ∇Δ⁻¹([E_j, A_j] − (π·θ_aφ)θ_a)`
((2.17)–(2.20)). The modified system (2.21) is `du/dt = 𝒜u + J(u)` with `𝒜` of (2.22), which
generates a group on every `(H^{s+1} × H^s)²` ((2.25)–(2.26)), and with `J` of (2.23) a locally
Lipschitz map of `ℋ_s` into itself ((2.30)–(2.32)). This uses that `H^s(ℝ³)` is an algebra for
`s > 3/2`, the estimate `‖Df‖_{L⁴} ≤ K‖D²f‖^{7/8}_{L²}‖f‖^{1/8}_{L²}` (2.31), and the smoothness of
`E^C`, proved in EM I's appendix. The contraction principle for Duhamel's formula (2.29) gives the
local solution, and its smoothness gives the differential equation for data in the domain of `𝒜`.
When the constraint holds, `E^C = E^L` along the solution, so it solves the unmodified system.

**Checks.**

- For `G = U(1)` and `φ = 0` the constraint is `div E = 0`, `E^C = 0`, and the modified system is
  the free flow `𝒜`: on divergence-free data it is the free Maxwell flow, and on `A = ∇χ`, `E = 0`
  it is constant, as the pure gauges of §9.1 should be.
- Scaling: `A_λ(t, x) = λA(λt, λx)`, `φ_λ = λφ(λt, λx)` solves (YMH) with `P` replaced by
  `λ⁴P(λ⁻¹·)`. So `ℋ_1 ∋ (A, E) ∈ H² × H¹` is subcritical; the critical space for `A` is `Ḣ^{1/2}`.

*Needs:* §9.1; Mathlib's Sobolev spaces `H^s` (`BesselPotentialSpace`) and
`MemSobolev.fourier_memL1`, which bounds `H^s` functions for `s > d/2`; DispersiveHarmonicAnalysis
§3.1, which with it gives the algebra property of `H^s` for `s > d/2`; PDE §1.4 (Gagliardo–Nirenberg
and Sobolev embeddings); PDE §3.4 (the Newtonian potential); the contraction principle.

### 9.3 The Cronström gauge and the bound on the curvature

Let `(A, φ)` be a smooth solution of (YMH) on `[0, T) × ℝ³` given by §9.2. Prove:

- **Cronström's gauge.** For a point `p = (t_p, x_p)` with `0 < t_p < T` there is a unique smooth
  `G`-valued `O` on the backward cone of `p` with `O(p) = 1` such that `Â = O·A` satisfies
  `(x − p)^μÂ_μ = 0`. Then `Â_ν(p + y) = ∫₀¹ λy^μF̂_{μν}(p + λy) dλ`, so `Â` is expressed through
  the curvature.
- **The `L^∞` bound.** `𝒩(t) = ‖F(t)‖²_{L^∞} + ‖Dφ(t)‖²_{L^∞}` satisfies
  `𝒩(t) ≤ f + g∫₀ᵗ 𝒩(s) ds` for `0 ≤ t < T`, where `f` and `g` are polynomials in the energy and in
  norms of the data. So `𝒩` stays bounded on bounded time intervals.

See EM II, (2.25)–(2.27), pp. 197–198, Appendix A, pp. 208–210, for the gauge, (2.44), p. 201, for
the gauge-invariant norm, and (2.78), p. 206, for the inequality.

Route (EM II, §II): `F` and `Dφ` solve covariant wave equations (EM II (2.14), (2.16)) of the form
`D^αD_α F = [F, F] + (terms in φ, Dφ)`. Represent `F̂(p)` by the fundamental solution of the wave
operator in three dimensions: Kirchhoff's formula over the backward light cone of `p`, in which, in
the Cronström gauge, the potential is given by the curvature. The terms quadratic in `F` integrate
against the cone measure, and the energy bounds the flux of `F` through the cone (§9.1), which
closes the linear inequality for `𝒩`. EM II, §II B, first assume `P = ½m²_{κλ}φ^κφ^λ + P^{(4)}` with
a positive-definite mass matrix ((2.49), p. 202); EM II, Appendix B, removes that assumption.

**Checks.**

- For `G = U(1)` the Cronström gauge is the radial gauge of the Maxwell field: for constant `F`,
  `Â_ν(p + y) = ½y^μF_{μν}`, the symmetric gauge of a constant field.
- The Cronström condition and `O(p) = 1` determine `W = O⁻¹` along each ray through `p` by the
  linear equation `dW/dλ + x^μA_μ(λx)W = 0`, `W(0) = 1` (EM II, (A.2)–(A.3)).

*Needs:* §9.1–§9.2; SemilinearWaveEquations §2.4 (Kirchhoff's formula in three dimensions) and
Conventions (the propagators `cos(tD)` and `D⁻¹sin(tD)`); Grönwall's inequality.

### 9.4 Global existence

Prove: for data `(A_j, E_j, φ, π) ∈ (H^{2+k} × H^{1+k})²` with an integer `k ≥ 3` satisfying the
constraint, there is a unique solution of (YMH) in the temporal gauge with
`u(t) ∈ (H^{2+k} × H^{1+k})²` for all `t ∈ ℝ`, and `A`, `φ` are `C^k` while `E`, `π` are `C^{k−1}`
on `ℝ^{1+3}`. So smooth data with compact support satisfying the constraint have a global smooth
solution in the temporal gauge, and the solution is unique among the smooth solutions with these
data.

For `G = U(r)` acting on `V = 0` this is `exists_global_isTemporalYangMills`, and for the
Maxwell–Klein–Gordon equation (Check of §9.1) it is `exists_global_isMKGSolution_temporal`.

See EM II, Theorem, p. 208, with the bounds (2.83)–(2.85), pp. 206–207, the energy estimates
(2.86)–(2.93), pp. 207–208, and the smoothness remark, p. 198. The step from the theorem for each
`k` to smooth data is persistence of regularity: the solution for `k + 1` is the solution for `k` by
uniqueness.

Route (EM II, §II C): by §9.2 the solution exists as long as its norm in `(H^{2+k} × H^{1+k})²`
stays finite. By §9.3, `F` and `Dφ` stay bounded in `L^∞`. Integrating `∂_tA_j = E_j` and `∂_tφ = π`
bounds `A` and `φ` in `L^∞` ((2.83)–(2.85)). The energies `ℰ₀` and `ℰ₁` of (2.86)–(2.87), equivalent
to the square of the `(H² × H¹)²` norm of `(A_j, E_j, φ, π)`, then satisfy linear differential
inequalities ((2.88)–(2.93)), and Grönwall's inequality bounds them. The smoothness results of §9.2
keep the solution in `(H^{2+k} × H^{1+k})²` (EM II, p. 198).

**Checks.**

- A solution of the Yang–Mills equation with data `(0, 0)` is `0`; with data a pure gauge
  `A_j = −(∂_jO)O⁻¹`, `E_j = 0` for `O` constant outside a compact set it is that pure gauge for all
  times, since it satisfies the constraint and the static field solves the evolution system.
- For `G = U(1)` and `φ = 0` the covariant wave equation of `F` is `PF_{αβ} = 0`, since
  `∂_γF_{αβ} + ∂_αF_{βγ} + ∂_βF_{γα} = 0` and `∂^αF_{αβ} = 0`; so the nonlinear terms of §9.3 vanish
  and `𝒩` is bounded by Kirchhoff's formula alone.

*Needs:* §9.1–§9.3; Grönwall's inequality.

### Examples

The acceptance examples of this layer are the Maxwell–Klein–Gordon equation as the case `G = U(1)`,
free Maxwell fields, pure gauges, and the Cronström gauge of a constant field.

### Dependencies

YangMillsConnectionsAndCaloricGauge §1.1 and §1.3; SemilinearWaveEquations Conventions, §1.2 and
§2.4; DispersiveHarmonicAnalysis §3.1; PDE §1.4 and §3.4.

## Layer 10: the Maxwell–Klein–Gordon equation at finite energy

The Maxwell–Klein–Gordon system (MKG) is the case `G = U(1)` of §9.1, written with a real potential
`a = (a₀, a₁, a₂, a₃)`, `D_α = ∂_α + ia_α` and `F_{αβ} = ∂_αa_β − ∂_βa_α`:

    ∂^αF_{αβ} = Im(φ̄D_βφ),    D^αD_αφ = m²φ,

with `m ≥ 0`; the massless case `m = 0` is the case `P = 0` of §9.1, and `m > 0` is `P = ½m²|φ|²`.
The spatial part is `a = (a₁, a₂, a₃)`, `E_j = F_{0j}` and `B = ∇ × a`.

### 10.1 The Coulomb gauge and its null structure

Prove:

- **Coulomb gauge.** If `(a, φ)` is a smooth solution with `a(t)` and `∂_ta(t)` in `Ḣ¹`, then
  `χ(t)`, defined up to a function of `t` by `∇χ = ∇Δ⁻¹div a`, the Fourier multiplier `ξξᵀ/|ξ|²`,
  bounded on `L²` and applied to the derivatives of `a`, gives the gauge equivalent solution
  `(a − dχ, e^{iχ}φ)` with `div a = 0`. In the Coulomb gauge (MKG) is

      Δa₀ = Im(φ̄D₀φ),    Pa_j = −𝐏_j Im(φ̄Dφ),    D^αD_αφ = m²φ,

  where `𝐏 = 1 − ∇Δ⁻¹div` is the Leray projection onto divergence-free fields, and
  `Pa_j = ∂_j∂_ta₀ − Im(φ̄D_jφ)` before projection. Expanded, the last equation reads
  `Pφ + m²φ = 2ia·∇φ − 2ia₀∂_tφ − i(∂_ta₀)φ + a₀²φ − |a|²φ`.
- **The null structure.** For divergence-free `a` with `a = ∇ × w`, `w = −Δ⁻¹(∇ × a)`, the term
  `a·∇φ = ½ε_{ijk}Q_{ji}(w_k, φ)`, a combination of the null forms `Q_{ij}` of §1.1 in the space
  variables. For complex `φ`, `ψ`, `(∇ × Im(φ̄∇ψ))_i = ½ε_{ijk}Im Q_{jk}(φ̄, ψ)`, so the source
  `𝐏 Im(φ̄∇φ) = −Δ⁻¹∇ × ∇ × Im(φ̄∇φ)` is `Δ⁻¹` applied to derivatives of `Q_{jk}` forms.
- **Back to the temporal gauge.** The solution `χ` of `∂_tχ = a₀`, `χ(0) = 0`, takes a Coulomb
  solution to the temporal gauge `(a − dχ, e^{iχ}φ)`, and the gauge-invariant quantities `E`, `B`,
  `|φ|` and `|D_αφ|` do not change.

See Klainerman and Machedon, *Duke Math. J.* 74 (1994) 19–44 (KM94), (1.3a)–(1.3c), p. 21,
(1.7a)–(1.7c) and (1.8), p. 24, Corollary, pp. 29–30, Proposition 2.2, p. 30, and (4.1b), p. 35.
KM94 write `D = ∂ + √−1·A` and `∂_αF^{αβ} = −Im(φ·\overline{D^βφ})`, which is the equation above,
and `□ = −P`. They define `𝒫B = Δ⁻¹(∇ × (∇ × B))`, which is **minus** the Leray projection, since
`∇ × ∇ × B = ∇(div B) − ΔB`; with this `𝒫`, their (1.7a) `□A_i = 𝒫 Im(φ·\overline{D_iφ})` agrees
with the equation above, but their remark that `𝒫B = B` for divergence-free `B` has the wrong sign.
KS02, (1.4a)–(1.4d) and (1.7)–(1.9), §1.2, write the Coulomb system in their model form ("MKG");
their p. 7 identity `A·∇u = ½Q_jk(u, B^{jk})` has the opposite sign, which does not affect their
estimates.

Route: `Δχ = div a` makes `a − ∇χ` divergence free; the Coulomb equations follow from (MKG) and
`div a = 0` by applying `𝐏` to the spatial Maxwell equations (`𝐏∇ = 0`) and taking the `β = 0`
component. The null-form identities are expansions of `ε_{ijk}` contractions.

**Checks.**

- `𝐏` is the identity on divergence-free fields and kills gradients; on the Fourier side it is the
  matrix `1 − ξξᵀ/|ξ|²`.
- With `φ = 0`, the Coulomb equations are `Δa₀ = 0` and `Pa = 0`: free Maxwell fields, with `a₀ = 0`
  among the solutions decaying at infinity.
- The expansion of `D^αD_αφ` in the first item, at `a₀ = 0` and constant `a = c` with `div a = 0`:
  `Pφ = 2ic·∇φ − |c|²φ` is solved by `φ = e^{−ic·x}ψ` with `Pψ = 0`, the gauge transform of a
  free wave by `χ = −c·x`.

*Needs:* §1.1; §9.1; PDE §3.4 (the Newtonian potential and `Δ⁻¹`, extended from compactly supported
data by density); Tau Ceti's `L²` Fourier multipliers with bounded symbols.

### 10.2 Finite-energy global well-posedness in the Coulomb gauge

Let `m = 0`. Coulomb data are `(a(0), ∂_ta(0), φ(0), ∂_tφ(0))` with `a(0)` and `∂_ta(0)`
divergence free and

    𝓘₀ = ‖∇a(0)‖₂ + ‖∂_ta(0)‖₂ + ‖φ(0)‖_{H¹} + ‖∂_tφ(0)‖₂ < ∞,

and `a₀` is determined at each time by `Δa₀ = Im(φ̄D₀φ)` with `∇a₀ ∈ L²`. A **finite-energy
solution** on an interval `I ∋ 0` has `φ ∈ C(I; H¹) ∩ C¹(I; L²)`, `a_α ∈ C(I; Ḣ¹)`,
`∂_ta ∈ C(I; L²)`, satisfies the Coulomb system in the sense of distributions, and takes the data at
`t = 0`. Write `𝓘(t)` for `𝓘₀` evaluated at time `t`. Prove:

- **Existence and uniqueness.** For Coulomb data with `𝓘₀ < ∞` there is a global finite-energy
  solution with (i) `𝓘(t) ≤ C(1 + |t|)𝓘₀` for a constant `C` depending on `𝓘₀`, and (ii)
  `∫_0^T (‖Pa(t)‖₂ + ‖Pφ(t)‖₂) dt < ∞` for every `T`. It is unique among the finite-energy solutions
  satisfying (i) and (ii). The energy `ℰ` of §9.1 is constant. For the smooth solutions of the next
  item, (i) is `exists_mkgNormSq_le`, with the sum of the squares of the four norms in `𝓘` in place
  of `𝓘²`.
- **Continuous dependence.** For every `R` and `T` there is `C` such that two such solutions with
  `𝓘₀ ≤ R` satisfy `sup_{|t|≤T} 𝓘[(a, φ) − (a′, φ′)](t) ≤ C 𝓘[(a, φ) − (a′, φ′)](0)`, where `𝓘[·]`
  is `𝓘` of the difference. For smooth solutions whose potentials `a₀(t)` and `a(t)` tend to `0` at
  infinity and whose fields `∇a₀`, `∇a`, `∂_ta`, `φ` and `∂_tφ` have square-integrable derivatives
  of every order at each time (`IsSmoothCoulombMKG`) this is `exists_mkgNormSq_sub_le`, which uses
  the sum of the squares of the four norms in place of `𝓘²`. The decay fixes the gauge:
  `(a₀ + χ′(t), a, e^{−iχ(t)}φ)` is again a smooth Coulomb solution with the same fields `∇a₀`, `∇a`
  and `∂_ta`, and with `χ(0) = χ′(0) = 0` it has the same data but differs from `(a₀, a, φ)`
  wherever `χ(t) ∉ 2πℤ`.
- **Persistence of regularity.** If moreover `∇a(0), ∂_ta(0) ∈ H^s`, `φ(0) ∈ H^{s+1}` and
  `∂_tφ(0) ∈ H^s` for an integer `s ≥ 1`, these memberships hold for all times.

See KM94, Main Theorem, pp. 24–25, with the technical assumption `φ(0) ∈ L²` (footnote 3, p. 21),
the generalized solutions defined on p. 22, Proposition 1.1, pp. 22–23 (the bound (i)),
Proposition 1.2, p. 25 (classical local existence), and Proposition 4.2 (b), p. 39 (continuous
dependence); the proof of the Main Theorem is §5, p. 43. The Main Theorem prints `ℰ ≤ 𝓘₀`, comparing
a quadratic quantity with a norm; the bound is `ℰ ≤ C𝓘₀²`. It also asserts `A(t) ∈ H^{s+1}`, while
only `∇a(0) ∈ H^s` is assumed; the persistence above is stated for `∇a`. KM94, p. 25, says
"construct finite energy solutions in the Coulomb gauge" where the context, the passage to the
temporal gauge, means the temporal gauge.

Route (KM94): approximate the data by smooth Coulomb data; classical solutions exist globally (§9.4,
in the Coulomb gauge by §10.1). On a time interval `[0, T*]` with `T*` depending only on `𝓘₀`, bound
the classical solutions using the null-form estimates of §1.3–§1.4 for the terms of §10.1 (KM94,
Proposition 2.1, quoted from KM93), the Strichartz estimates of PDE §8.3 for the remaining terms
(KM94, Proposition 2.3; `a₀` is handled elliptically), and KM94, Proposition 4.1, p. 36, for the
cubic terms; this gives the bounds of KM94 §3–§4 and the difference estimate of Proposition 4.2.
Pass to the limit; the energy and (i) extend the solution to all times.

**Checks.**

- Gauge invariance of the class: the energy `ℰ` is the same in the Coulomb and temporal gauges,
  while `𝓘` is not gauge invariant: `a = ∇χ` with `∇χ ∈ Ḣ¹` changes `𝓘` but not `ℰ`. Coulomb data
  exclude such pure gauges (`div ∇χ = Δχ = 0` forces `∇χ = 0` in `Ḣ¹`).
- Scaling: `a_λ = λa(λt, λx)` and `φ_λ = λφ(λt, λx)` solve (MKG) with `m = 0`, and
  `‖∇a_λ(0)‖₂ = λ^{1/2}‖∇a(0)‖₂`; the energy space is subcritical by half a derivative.

*Needs:* §1.3–§1.4, §9.1, §9.4, §10.1; PDE §8.3 (wave Strichartz estimates and the energy estimate);
SemilinearWaveEquations Conventions (Duhamel's formula).

### 10.3 The Lorenz gauge

Let `m > 0`. Finite-energy data are `(E(0), B(0), φ(0), ∂_tφ(0)) ∈ L² × L² × H¹ × L²` with
`div E(0) = −Im(φ̄(0)∂_tφ(0))` and `div B(0) = 0`. Prove: there is a unique global solution in the
Lorenz gauge `∂^αa_α = 0` with `φ ∈ C(ℝ; H¹) ∩ C¹(ℝ; L²)` and `E, B ∈ C(ℝ; L²)`, whose initial
potential is the one built from `(E(0), B(0))` with `a₀(0) = ∂_ta₀(0) = 0`; its energy
(with the mass term `½m²|φ|²`) is constant. In this gauge (MKG) is the system of wave equations
`Pa_α = −Im(φ̄D_αφ)` (lowered index), `D^αD_αφ = m²φ`, and the bilinear terms `a^α∂_αφ` are null
forms: with `a = a^{df} + a^{cf}` split into divergence-free and curl-free parts, `a^{df}·∇φ` is the
`Q_{ij}` form of §10.1, and `−a₀∂_tφ + Δ⁻¹∇∂_ta₀·∇φ` is a null form for the cone.

See Selberg and Tesfahun, *Comm. Partial Differential Equations* 35 (2010) 1029–1057,
arXiv:1001.5373v1 (ST), (1.7)–(1.8), pp. 1–2, the data (2.1)–(2.11), pp. 4–5, Theorem 2.5, pp. 5–6,
and the null structure (3.1)–(3.5), p. 7; arXiv pages. In ST's convention `D = ∂ − iA`, and ST write
the Maxwell source as `−J_μ` with `J_μ = Im(φ·\overline{D_μφ})`. The Euler–Lagrange equations of
`−¼F² − ½|Dφ|² − ½m²|φ|²` with `D = ∂ − iA` give `+J_μ`: with ST's sign the energy is not conserved,
`dℰ/dt = −2∫E·J` in ST's notation. With `+J_μ`, as above in the present convention, the argument of
ST goes through unchanged, since it uses only the null structure and the conserved energy. ST call
continuous dependence on the data and persistence of regularity standard and do not prove them; the
roadmap does not state them for this gauge.

Route (ST): the Lorenz gauge turns (MKG) into wave equations for `a_α` and `φ`. The local theory
(ST, Theorem 4.2, p. 11) is a contraction in the wave `H^{s,θ}` spaces of §2.3–§2.5 at `s = 1`, with
the null-form estimates of §2.5 for the terms of the item above; its time depends only on a norm of
the data that the energy controls (ST (2.5) and (2.8)). ST §6, p. 18, iterates it on intervals of
fixed length, making at each step the gauge transformation of ST, Remark 2.1, that restores the
initial potential `a₀ = ∂_ta₀ = 0`, and undoing it afterwards; ST §7 proves uniqueness in the
solution class above. The constraint propagates.

**Checks.**

- The sign of the source: for smooth solutions decaying in space and `J_j = Im(φ̄D_jφ)`, the field
  energy `½∫(|E|² + |B|²)` changes at the rate `−∫E·J` and the matter energy
  `½∫(|D₀φ|² + Σ_j|D_jφ|² + m²|φ|²)` at the rate `+∫E·J`, so `ℰ` is constant; with the opposite sign
  of the Maxwell source the two rates add up to `2∫E·J`.
- The Lorenz gauge condition is preserved: `P(∂^αa_α) = ∂^α(−Im(φ̄D_αφ)) = 0` by charge
  conservation (§9.1), so it holds for all times once `∂^αa_α` and its time derivative vanish at
  `t = 0`.

*Needs:* §2.3–§2.5, §9.1, §10.1; FourierRestrictionSpacesAndKdV §1.4–§1.5.

### Examples

The acceptance examples of this layer are free Maxwell fields, gauge transforms of free waves by
`e^{−ic·x}`, and the scaling of the energy space.

### Dependencies

§1.1, §1.3–§1.4, §2.3–§2.5 and Layer 9; PDE §3.4 and §8.3; SemilinearWaveEquations Conventions;
FourierRestrictionSpacesAndKdV §1.4–§1.5.

## Layer 11: the Yang–Mills equation at finite energy

Let `(r, G, ⟨·,·⟩)` be a structure group (Layer 9) and consider the Yang–Mills equation
`D^αF_{αβ} = 0` on `ℝ^{1+3}`. In the temporal gauge an **initial data set** is a pair `(A, E)` of
`𝔤`-valued `1`-forms on `ℝ³` with the constraint `Σ_k D_kE_k = 0`, where `D_k = ∂_k + [A_k, ·]`; its
magnetic field is `H = H[A]`, `H_{jk} = ∂_jA_k − ∂_kA_j + [A_j, A_k]`, and, as in Klainerman and
Machedon 1995 (cited in §11.1), `ℰ₀ = (½∫(|E|² + |H|²) dx)^{1/2}` is the square root of the energy
of §9.1, and `ℰ₀(D)` the same with the integral over `D`. The data have **finite energy** if
`ℰ₀ < ∞` and are **locally `H^s`** if `A ∈ H^s(B)` and `E ∈ H^{s−1}(B)` on every ball `B`. A
**development** in the temporal gauge is a solution with `A₀ = 0`, `A(0) = A` and `∂_tA(0) = E`. For
`x₀ ∈ ℝ³` and `0 < T < L` let `K_{T,L}(x₀) = {(t, x) : 0 ≤ t ≤ T, |x − x₀| + t ≤ L}` and
`B_{t,L} = {x : |x − x₀| < L − t}`.

### 11.1 Coulomb gauges on a ball

Let `B` be the unit ball of `ℝ³`. A **normalized Coulomb** data set on `B` has `div A = 0` in `B`
and `x·A = 0` on `∂B`. Prove:

- **Elliptic estimates on balls.** For `k = 0, 1`, `f ∈ H^k(B)` and `V ∈ H^{k+1}(B; ℝ³)` with
  `∫_B f = ∫_{∂B} x·V dS`, the Neumann problem `Δu = f` in `B`, `x·∇u = x·V` on `∂B` has a solution,
  unique up to a constant, with `‖∇u‖_{H^{k+1}(B)} ≤ C(‖f‖_{H^k(B)} + ‖V‖_{H^{k+1}(B)})`, and every
  `a ∈ H^{k+1}(B; ℝ³)` with `x·a = 0` on `∂B` has
  `‖a‖_{H^{k+1}(B)} ≤ C(‖curl a‖_{H^k(B)} + ‖div a‖_{H^k(B)})`; for `𝔤`-valued functions
  componentwise. For `k = 0` these are the gaps `lp-neumann-ball` and `lp-divcurl-normal-ball` that
  YangMillsConnectionsAndCaloricGauge contracts from PDE, at `p = 2` and `d = 3` (their `da` is
  `curl a` up to a constant factor); prove the case `k = 1`. By rescaling, both cases hold on the
  balls `B_r`, `½ ≤ r ≤ 1`, with `x/r` for `x` on `∂B_r` and `C` independent of `r`.
- **Coulomb gauges.** There are `δ > 0` and `C` such that for `A ∈ H¹(B)` with
  `‖H[A]‖_{L^{3/2}(B)} < δ` the gauge `O` of YangMillsConnectionsAndCaloricGauge §4.1 for `d = 3`,
  with `Ã = O·A` normalized Coulomb, satisfies `‖Ã‖_{H¹(B)} ≤ C‖H[A]‖_{L²(B)}`; its derivative
  satisfies `‖∂O‖_{H¹(B)} ≤ C_A‖A‖_{H¹(B)}`, and `‖∂O‖_{H²(B)} ≤ C_A‖A‖_{H²(B)}` when `A ∈ H²(B)`,
  where `C_A` depends on `‖A‖_{H¹(B)}`;
- **Lipschitz dependence.** For such `A` there are `ε > 0` and `C′`, depending on `‖A‖_{H¹(B)}`,
  such that every `A′` with `‖A − A′‖_{H¹(B)} < ε` has a normalized Coulomb gauge `O′` with
  `‖Ã − Ã′‖_{H¹(B)} + ‖O − O′‖_{H²(B)} ≤ C′‖A − A′‖_{H¹(B)}`.

Data with `ℰ₀(B) ≤ ε` have `‖H‖_{L^{3/2}(B)} ≤ |B|^{1/6}‖H‖_{L²(B)} ≤ √2|B|^{1/6}ε` by Hölder's
inequality, so small local energy gives Uhlenbeck's smallness condition.

See Klainerman and Machedon, *Finite energy solutions of the Yang–Mills equations in `ℝ^{3+1}`*,
*Ann. of Math.* 142 (1995) 39–119 (KM95), Theorem 5, p. 48, with the proof in §3, p. 75:
Proposition 3.2, which KM95 say is contained in Uhlenbeck, *Comm. Math. Phys.* 83 (1982) 31–42, and
Proposition 3.3, proved there after Uhlenbeck's Lemmas 2.6–2.8. KM95 let `C` depend on
`‖A‖_{L³(B)}`. With the bound `‖Ã‖_{W^{1,3/2}(B)} ≤ C₀‖H[A]‖_{L^{3/2}(B)}` of
YangMillsConnectionsAndCaloricGauge §4.1 the bound on `Ã` does not need to; the bounds on `∂O` do:
for `O₁ = exp(kfX)` with smooth `f` and `X ∈ 𝔤`, the pure gauge `A = −(∂O₁)O₁⁻¹` has `H[A] = 0` and
`‖A‖_{H¹(B)} ≈ k`, while its gauge `O = O₁⁻¹` has `‖∂O‖_{H¹(B)} ≈ k²`. Slip: Theorem 5 bounds
`‖O‖_{H²(B)}` by `C‖A‖_{H¹(B)}`, which fails for the constant gauges at `A = 0`.

Route: for the elliptic estimates with `k = 1`, rotations `R` preserve `B`, `Δ` and `x·∇`, so `u∘R`
solves the problem with data `f∘R` and `RᵀV∘R`, and the difference quotients of `u` along the
rotations about the coordinate axes solve problems of the same kind with data bounded in
`L²(B) × H¹(B)` by `‖f‖_{H¹(B)} + ‖V‖_{H²(B)}`; the case `k = 0` bounds them, and so the derivatives
of `∇u` in `H¹(B)` along the fields `x_i∂_j − x_j∂_i`, which span the tangent spaces of the spheres
`|x| = r`. Near `∂B` the radial derivative follows from `∂_r²u = f − (2/r)∂_ru − r^{−2}Δ_{S²}u`, and
PDE §5.1 gives the interior. For the div–curl estimate the rotations act on fields as Lie
derivatives, which commute with `curl` and `div` and keep `a` tangent, the case `k = 0` bounds them,
and `Δa = ∇div a − curl curl a` gives the radial derivative. For the Coulomb gauges, the normalized
Coulomb field satisfies `curl Ã = H − ½[Ã ∧ Ã]` and `div Ã = 0`; in the div–curl estimate the
quadratic term is at most `‖Ã‖_{L³}‖Ã‖_{L⁶} ≲ δ‖Ã‖_{H¹}` since `W^{1,3/2}(B) ⊆ L³(B)`, and is
absorbed. The bounds on `O` follow from `∂O = OA − ÃO`, which is `Ã = O·A` in the notation of §9.1,
with the div–curl estimate for `k = 1` when `A ∈ H²(B)`. For the Lipschitz dependence, KM95, §3:
move `A′` by the gauge `O` of `A`, correct the boundary condition by a gauge `e^U` (Uhlenbeck's
Lemmas 2.6 and 2.8), and the divergence by the implicit function theorem (Uhlenbeck's Lemma 2.7)
with the Neumann estimate for `k = 0`.

**Checks.**

- The integration by parts for `u = (−y, x, 0)`: `div u = 0`, `x·u = 0`, `|∇u|² = 2`,
  `curl u = (0, 0, 2)`, and `∫_B |∇u|² = 8π/3 = 16π/3 − ∫_{S²}(x² + y²) dS = 16π/3 − 8π/3`.
- `G = U(1)`: `Ã = A − ∇χ` with `Δχ = div A` in `B` and `∂_νχ = x·A` on `∂B`, and
  `‖∇Ã‖_{L²} ≤ ‖curl A‖_{L²} = ‖H‖_{L²}`, consistent with the Coulomb-gauge item.
- The `L^{3/2}` norm of `H` is invariant under `A ↦ λA(λx)`, so its smallness cannot come from
  scaling, while the energy can be made small by scaling (KM95, footnotes 5 and 6, p. 44).

*Needs:* YangMillsConnectionsAndCaloricGauge §1.3 and §4.1; §9.1; PDE §1.4 (the embedding
`W^{1,3/2}(B) ⊆ L³(B)` on the unit ball of `ℝ³`) and PDE §5.1 (interior regularity); gap
`lp-neumann-ball` (PDE) and gap `lp-divcurl-normal-ball` (PDE), as contracted in
YangMillsConnectionsAndCaloricGauge.

### 11.2 The Coulomb gauge in a cone

Prove: there is a universal `ε > 0` such that every normalized Coulomb data set `(A, E)` on the unit
ball `B₀`, with `(A, E) ∈ H²(B₀) × H¹(B₀)` and local energy `ℰ₀(B₀) < ε`, has a unique development
`(A₀, A)` in `K_{T*,1}` solving the Yang–Mills equation with `div A = 0`, the boundary condition
`n·PA = 0` on the mantle of the cone, where `n` is the exterior unit normal of `∂B_t`, the
normalization `∫_{∂B_t} ∂_tA₀ dS = 0`, and `A₀(0)` fixed by `∂_nA₀ = −ρ̄` and `∫_{∂B₀} A₀ dS = 8πρ̄`
on `∂B₀`, where `ρ̄ = (4π)^{−1}∫_{∂B₀} n·E dS`, with `A, A₀ ∈ C([0, T*]; H²(B_t))` and
`∂_tA ∈ C([0, T*]; H¹(B_t))`, where `T*` depends on the `H² × H¹` norm of the data. On
`0 < T < min(T*, ½)`:

- **Energy bounds.** `‖A(t)‖_{H¹(B_t)} + ‖∂_tA(t)‖_{L²(B_t)} ≤ Cℰ₀`, and `‖PA‖_{L²(K_T)}` and the
  norm `Y(A₀; T)` of KM95 (1.19b) are at most `Cℰ₀`, where `C` depends only on `ℰ₀`;
- **Continuous dependence.** For two such data sets the same norms of the difference of the
  developments are bounded by `C` times the `H¹ × L²` norm of the difference of the data.

So the time of existence in the Coulomb gauge depends only on the local energy.

See KM95, the derivation (1.7a)–(1.7c), p. 51, the Coulomb system (1.8a)–(1.8c) with the boundary
conditions (1.8d)–(1.8e) and the consequences (1.8f) and (1.9), all p. 52, and the normalization
(1.11a)–(1.11d) of `A₀` at `t = 0`, p. 54; Theorem 6, p. 49; Theorem 8, pp. 60–61, proved in §4,
pp. 81–95; Theorem 9, (1.19a)–(1.19c) and (1.20a)–(1.20c), p. 61, with Proposition 1.5, p. 62,
proved in §§5–6, pp. 95–118 (Theorems 5.1–5.3, pp. 96–109). KM95 write `□ = −P`. Of the bilinear
terms of (1.8b), `[A_j, ∂_jA_i]` is a null form because `div A = 0`, as for (MKG) in §10.1, and the
rest is controlled through its curl, using `div = 0` and the boundary condition (1.8d) (KM95,
Facts 1–2, p. 55).

Route (KM95): `A₀` is determined by the elliptic equations (1.8a) and (1.9): `A₀(0)` solves the
Neumann problem (1.11a)–(1.11d), and `∂_tA₀` the Laplace equation (1.9) with the Neumann condition
(1.8f), which is (1.8d) rewritten, normalized by (1.8e) (KM95, p. 54); `A` solves the wave equation
(1.8b) in the cone. Bound the bilinear terms by the null-form estimates of §1.3–§1.4 localized to
the cone, the cubic terms by Strichartz and Sobolev estimates, and `A₀` by the elliptic estimates of
§11.1 on the balls `B_t`; for small `ℰ₀` the resulting inequality of Proposition 1.5 closes on
`[0, T]` for every `T < min(T*, ½)`, and the same argument applied to differences gives the
continuous dependence.

**Checks.**

- `G = U(1)`: all commutators vanish, (1.8a) is `ΔA₀ = 0` and (1.8b) is `PA_i = ∂_t∂_iA₀`; with the
  boundary conditions and the normalization of `A₀(0)`, `A₀ = 0` and `A` is a free Coulomb Maxwell
  field, as in §10.1 with `φ = 0`.
- Remark 1 of KM95, p. 52: a solution of (1.8a)–(1.8c) gives `E_i = ∂_tA_i − ∂_iA₀ + [A₀, A_i]`
  and `H` solving the Yang–Mills equations, so the boundary conditions only select a solution.

*Needs:* §1.3–§1.4, §9.1, §10.1, §11.1; PDE §8.3 (Strichartz estimates).

### 11.3 Global finite-energy solutions in the temporal gauge

Prove:

- **Local `H²` theory.** Data in `H^s(B₀) × H^{s−1}(B₀)` on the unit ball, `s ≥ 2`, have a unique
  temporal-gauge development in `K_{T*,1}` with `A ∈ C(H^s(B_t))` and `∂_tA ∈ C(H^{s−1}(B_t))`,
  where `T*` depends on the `H² × H¹` norm; it continues on `[0, T]`, `T < ½`, while that norm
  stays bounded.
- **Main local estimates.** If moreover `ℰ₀(B₀) < ε`, the development exists for `0 < T < ½` with
  `‖A(t)‖_{H¹(B_t)} + ‖∂_tA(t)‖_{L²(B_t)} ≤ C(‖A(0)‖_{H¹(B₀)} + ‖E‖_{L²(B₀)})`, `C` depending on
  `ℰ₀` and `‖A(0)‖_{L³(B₀)}`, and with the corresponding Lipschitz bound for differences and the
  `H²` bound.
- **Smooth global solutions.** Finite-energy data that are locally `H²` have a unique global
  development in `[0, ∞) × ℝ³`, with the local `H¹` and `H²` bounds and the Lipschitz bound on
  every `K_{T,L}` with `L > 1`, the constants depending on `ℰ₀`, `T`, `L` and the local norms of the
  data in `B_{0,L+1}`.
- **Finite energy.** Every finite-energy data set that is locally `H¹` is a limit, locally in
  `H¹ × L²`, of smooth finite-energy data sets, and has a unique **admissible** development: a
  temporal-gauge solution with `A ∈ C([0, T]; H¹_loc) ∩ C¹([0, T]; L²_loc)` for every `T` that is a
  limit of smooth solutions in this topology.

See KM95, Theorems 1–4, pp. 45–47, with Proposition 1.1 (local energy), p. 43, Proposition 1.2
(approximation), p. 47, and the definition of admissible solutions, p. 47; Theorem 7, p. 50, for the
transfer from the Coulomb to the temporal gauge by `∂_tU = −A₀U`; the proof of Theorem 2 in three
steps, pp. 47–48; Theorems 1–4 are proved in §3, pp. 71–81. Theorem 1 is the localized form of
Eardley and Moncrief's local theory (§9.2). Slips: the local energy (1.4c), p. 43, lacks the square
root that (1.4b), p. 42, puts on `ℰ(t)²`; the label (1.5a) is used twice on p. 43; the scaling
factor `λ⁻¹` on p. 44 is that of `ℰ²`, while footnote 4 gives `λ^{−1/2}` for `ℰ`. Oh, *Finite energy
global well-posedness of the Yang–Mills equations on `ℝ^{1+3}`: an approach using the Yang–Mills
heat flow*, arXiv:1210.1557v2, Theorem 1.2, p. 3, and Main Theorem, p. 13, with arXiv:1210.1558v2,
Definitions 1.2–1.3 and Main Theorem, pp. 3–4, proves the global result again in the class
`A ∈ C(Ḣ¹ ∩ L³)`, `∂_tA ∈ C(L²)` with a different gauge, and calls the local part "a classical
result of Klainerman–Machedon" (arXiv:1210.1558v2, p. 4). Data in `Ḣ¹ ∩ L³ × L²` are locally `H¹`
and of finite energy, so they are covered by the last item.

Route (KM95): for the main local estimates, scale so that the energy in `B₀` is below `ε`, take the
normalized Coulomb gauge of §11.1, solve in the Coulomb gauge by §11.2, and return to the temporal
gauge by `U⁻¹·(A₀, A)` with `∂_tU = −A₀U`, `U(0) = O` (KM95's `U(0) = O⁻¹` refers to KM95's `O`, the
inverse of the `O` of §11.1), whose `H²` bounds come from the bounds of §11.2 on `A₀` (Theorem 7).
Smooth global solutions: cover `{t = 0}` by unit balls, solve in each cone, patch the temporal-gauge
solutions by their uniqueness, and repeat in time; the conserved energy keeps the step size fixed.
Finite energy: approximate by Proposition 1.2 and pass to the limit with the Lipschitz bound.

**Checks.**

- Scaling: `A_λ(t, x) = λA(λt, λx)` solves the equation when `A` does, and
  `∫|F_λ(0, x)|² dx = λ∫|F(0, x)|² dx`, so small `λ` makes the energy small; the energy of `A_λ` on
  a ball of radius `1` is `λ` times the energy of `A` on a ball of radius `λ`.
- Temporal gauge uniqueness: a time-independent gauge `O(x)` keeps `A₀ = 0` but changes the data
  `A(0)`, so uniqueness for given data is consistent with the residual gauge freedom.
- Smooth compactly supported data with the constraint are finite-energy and locally `H²`, and the
  third item gives a global solution, consistent with §9.4.

*Needs:* §9.1–§9.2, §9.4, §11.1–§11.2.

### Examples

The acceptance examples of this layer are abelian fields (`G = U(1)`), pure gauges `A = −(∂O)O⁻¹`
with zero energy, and the rescaling of finite-energy data to small energy.

### Dependencies

Layers 9 and 10; §1.3–§1.4; YangMillsConnectionsAndCaloricGauge §1.3 and §4.1; PDE §1.4, §5.1 and
§8.3; the gaps `lp-neumann-ball` and `lp-divcurl-normal-ball` (PDE).

## Layer 12: the Zakharov system

The **Zakharov system** for `u : ℝ × E → ℂ` and real `n : ℝ × E → ℝ` is

    i∂_tu + Δu = nu,    Pn = Δ|u|²,

with data `(u(0), n(0), ∂_tn(0)) = (u₀, n₀, n₁)`. In the **Hamiltonian form** a vector field
`V : ℝ × E → E` carries `∂_tn`: `∂_tn = −div V` and `∂_tV = −∇(n + |u|²)`, so that
`∂_t²n = Δn + Δ|u|²` (`IsZakharovSolution`). The energy space is `H¹ × L² × Ĥ⁻¹`, where
`Ĥ⁻¹ = {div V : V ∈ L²}` with norm `‖div V‖_{Ĥ⁻¹} = ‖V‖₂` for `V` a gradient field. The sources
cited in this layer use these signs and no coupling constants.

### 12.1 Conservation laws and scaling

Prove, for smooth solutions on `I × E` whose components and their derivatives decay faster than
every power of `|x|`:

- **Mass.** The mass `‖u(t)‖₂²` is constant.
- **Hamiltonian.** `H(u, n, V) = ∫ (|∇u|² + ½(n² + |V|²) + n|u|²) dx` is constant, and
  `H = ‖∇u‖₂² − ½‖u‖₄⁴ + ½‖n + |u|²‖₂² + ½‖V‖₂²`.
- **First-order form.** With `ω = (−Δ)^{1/2}` and `n_± = n ± iω⁻¹∂_tn`,
  `i∂_tu + Δu = ½(n₊ + n₋)u` and `(i∂_t ∓ ω)n_± = ±ω|u|²`.
- **Criticality.** Without the term `∓ωn_±` on the left, the first-order system is invariant under
  `u ↦ λ^{3/2}u(λ²t, λx)`, `n_± ↦ λ²n_±(λ²t, λx)`, and the top-order parts of the `Ḣ^k` and `Ḣ^ℓ`
  norms of `u₀` and `n₀` are invariant exactly at `(k, ℓ) = (d/2 − 3/2, d/2 − 2)`, the critical pair
  of GTV.

See Ginibre, Tsutsumi and Velo, *On the Cauchy problem for the Zakharov system*, *J. Funct. Anal.*
151 (1997) 384–436 (GTV), (1.1)–(1.2), p. 384, the first-order form (2.2)–(2.3), p. 391, with the
dilations (2.4)–(2.5) and the notion of criticality, p. 391 and p. 387; and Bourgain and Colliander,
*On wellposedness of the Zakharov system*, *Internat. Math. Res. Notices* 1996, no. 11, 515–546
(BC), the Hamiltonian form (8.2) and the conservation laws (8.3)–(8.4), p. 529, with the energy
space of the summary and footnote 1, p. 515. GTV write `□ = P` and `ν` for `d`.

Route: multiply the Schrödinger equation by `ū` and take imaginary parts for the mass. For `H`,
`d/dt(‖∇u‖₂² + ∫n|u|²) = ∫∂_tn|u|²` by the Schrödinger equation, and
`d/dt ½(‖n‖₂² + ‖V‖₂²) = ∫n∂_tn + ∫V·∂_tV = −∫∂_tn|u|²` by the Hamiltonian form and an integration
by parts. The first-order form is a computation with `∂_tn_± = ∂_tn ± iω⁻¹∂_t²n`.

**Checks.**

- The second form of `H`: `n|u|² + ½n² = ½(n + |u|²)² − ½|u|⁴`.
- `(i∂_t ∓ ω)n_± = ∓ω⁻¹(∂_t²n + ω²n)`, the terms `i∂_tn` cancelling, and the wave equation gives
  `∂_t²n + ω²n = Pn = Δ|u|² = −ω²|u|²`, so the right side is `±ω|u|²`.
- Criticality: `λ^{3/2}u₀(λx)` has `Ḣ^k` norm `λ^{3/2+k−d/2}‖u₀‖_{Ḣ^k}`, and `λ²n₀(λx)` has `Ḣ^ℓ`
  norm `λ^{2+ℓ−d/2}‖n₀‖_{Ḣ^ℓ}`; both exponents vanish at the critical pair, and `i∂_t` and `ω|u|²`
  both scale by `λ⁴` on `n_±`.
- `u = 0` decouples the system: `n` is a free wave and `H = ½(‖n‖₂² + ‖V‖₂²)` is its energy.

*Needs:* NonlinearSchrodingerEquations Conventions; SemilinearWaveEquations Conventions;
PDE §3.4.

### 12.2 Local well-posedness

Let `d ≥ 2`. Prove: the system is locally well posed for data in `H^k × H^ℓ × H^{ℓ−1}`, with
solutions in `C(I; H^k × H^ℓ × H^{ℓ−1})`, provided `ℓ ≤ k ≤ ℓ + 1` and

- `ℓ > d/2 − 2` and `2k − (ℓ + 1) > d/2 − 2`, for `d ≥ 4`;
- `ℓ ≥ 0` and `2k − (ℓ + 1) ≥ 0`, for `d = 2, 3`.

The solution is unique in the restriction spaces below, and the existence time depends on the norm
of the data. In particular, for `d = 2, 3`, the energy space `(k, ℓ) = (1, 0)` is covered, with an
existence time depending on `‖u₀‖_{H¹} + ‖n₀‖₂ + ‖n₁‖_{H^{−1}}`, and `‖div V‖_{H^{−1}} ≤ 2π‖V‖₂`.

See GTV, Proposition 1.1, (1.9)–(1.12), p. 388, and its precise form Proposition 3.1, p. 413: the
solution lies in `X^{k,b₁} × X^{ℓ,b}_± × X^{ℓ−1,b}_±` with (3.78) `|2b₁ − 1| ≤ ℓ + 1 − k ≤ 2b₁`,
(3.79) `k − ℓ ≤ 2b ≤ k − ℓ + 1` and (3.80) `|2b₁ − 1|, |2b − 1| ≤ ε`; the uniqueness argument,
pp. 415–416, first for a fixed time cut-off and then independent of it; and Remark 3.7, p. 416, for
the energy case `k = ℓ + 1`, which needs `b₁ = c₁ = ½`, where `X^{k,−c₁}` is the space in which GTV
estimate `nu` (p. 399). The spaces, p. 393, (2.14) and (2.19), are the restriction spaces of the
free Schrödinger group for `u` and of `e^{∓itω}` for `n_±`. GTV, p. 389, note that for `d ≤ 3` this
gives the local theory in the energy space used by BC. GTV, Proposition 1.2, treats `d = 1`, and
Proposition 3.2 indicates ill-posedness at `(½, −½)` in `d = 3`. Bejenaru, Herr, Holmer and Tataru,
*On the initial value problem for the Zakharov system in 2D*, arXiv:0811.3047v1 (BHHT), Theorem 1.1,
p. 2, extend the local theory in `d = 2` to data in `L² × H^{−1/2} × H^{−3/2}`; this roadmap does
not state that.

Route (GTV): pass to the first-order form of §12.1 and solve the Duhamel equations by contraction in
the restriction spaces of FourierRestrictionSpacesAndKdV §1.2 for the phases `|ξ|²` and `±|ξ|`, with
the time-localized linear estimates of FourierRestrictionSpacesAndKdV §1.4–§1.5. The nonlinear
estimates of `n_±u` and `ω|u|²` in these spaces are GTV §3, Lemmas 3.1–3.7, pp. 399–413, proved in
Fourier variables with the resonance identity (3.1), p. 400, between the paraboloid and the cone,
and Strichartz estimates for the Schrödinger group only: for the wave part GTV use no more than the
bound of the free half-wave in `C(H^ℓ)` (p. 391).

**Checks.**

- At `(k, ℓ) = (1, 0)` the conditions read `0 ≤ 1 ≤ 1` and `2 − 1 ≥ 0` in `d = 2, 3`; in `d = 4`,
  `ℓ = 0 > 0` fails, consistent with the energy space being critical there.
- The lowest pairs on `k − ℓ = ½`: `(d/2 − 3/2, d/2 − 2)` approached from above for `d ≥ 4`, and
  `(½, 0)` for `d = 2, 3` (GTV, p. 388).

*Needs:* §12.1; FourierRestrictionSpacesAndKdV §1.2 and §1.4–§1.5; NonlinearSchrodingerEquations
§1.1.

### 12.3 Global solutions in the energy space

Let `d ∈ {2, 3}`. Prove:

- **Two dimensions.** Let `C_GN` be the best constant in `‖f‖₄⁴ ≤ C‖∇f‖₂²‖f‖₂²` on `ℝ²`. Data with
  `C_GN‖u₀‖₂² < 2` in the energy space have a global solution with
  `sup_t (‖u(t)‖_{H¹} + ‖n(t)‖₂ + ‖V(t)‖₂) < ∞`; smooth data with `n₁ = −div V₀` and rapidly
  decreasing `u₀`, `n₀` and `V₀` have a global smooth solution, bounded in the energy norm
  (`exists_global_isZakharovSolution_of_mass_lt`). By SolitaryWavesAndBlowUp §3.3 and §4.5,
  `C_GN = 2‖Q‖₂^{−2}` for the ground state `Q` of `−ΔQ + Q = Q³`, so the condition is
  `‖u₀‖₂ < ‖Q‖₂`.
- **Three dimensions.** There is `c > 0` such that data in the energy space with `‖u₀‖₂²‖∇u₀‖₂² < c`
  and `‖u₀‖₂²H(0) < c` have a global solution with bounded energy norm, and smooth data a global
  smooth solution, bounded in the energy norm
  (`exists_global_isZakharovSolution_of_finrank_eq_three_of_small`). In particular this holds when
  `‖u₀‖_{H¹}` is small enough depending on `‖n₀‖₂ + ‖n₁‖_{Ĥ⁻¹}`.
- **Weak solutions.** In `d = 2, 3` the solution is the unique weak solution in the energy space
  with these conservation laws, and smooth data give smooth solutions as long as the energy norm
  stays finite.

See BC, §8, (8.1)–(8.12), pp. 529–530, §9, pp. 530–533, and §10, pp. 533–534, for `d = 2`, where BC
require "`‖u‖₂` small" and credit global existence to Added and Added, *C. R. Acad. Sci. Paris Sér.
I Math.* 299 (1984) 551–554; and BC, §11, the inequality (11.56), and Theorem 11.57, p. 545, for
`d = 3`. Slips in BC: p. 531 writes `H¹ × H² × Ĥ⁻¹` for the energy space `H¹ × L² × Ĥ⁻¹`, and the
reference [AA] is dated 1894 for 1984. BC state no explicit threshold in `d = 2`; BHHT, p. 4, state
the threshold as `‖u₀‖₂ ≤ ‖Q‖₂`, citing BC and Glangetas and Merle; the case of equality is not
stated here. BC's smallness of `‖u(0)‖_{H¹}` in Theorem 11.57 must depend on the wave data, since
`H(0)` contains `‖n₀‖₂² + ‖V₀‖₂²`; the second item makes this explicit.

Route: in `d = 2`, the second form of `H` in §12.1 and `‖u‖₄⁴ ≤ C_GN‖∇u‖₂²‖u‖₂²` give
`H ≥ ‖∇u‖₂²(1 − C_GN‖u₀‖₂²/2) + ½‖n + |u|²‖₂² + ½‖V‖₂²`, so `‖∇u(t)‖₂`, `‖n + |u|²‖₂` and `‖V(t)‖₂`
stay bounded by the conserved `H` and mass, and `‖n‖₂ ≤ ‖n + |u|²‖₂ + ‖u‖₄²`. The local theory of
§12.2 at `(1, 0)`, with an existence time depending only on the energy norm, then gives a global
solution, and BC §9 the persistence of smoothness. In `d = 3`, `‖u‖₄⁴ ≤ C‖∇u‖₂³‖u‖₂` (BC (11.56),
or SolitaryWavesAndBlowUp §3.3 with `α = 2`) gives `H ≥ X − (C/2)‖u₀‖₂X^{3/2}` for
`X = ‖∇u‖₂²`; the right side increases up to `X* = 16/(9C²‖u₀‖₂²)`, where it equals `X*/3`, so
`X(0) < X*` and `H(0) < X*/3` keep `X(t) < X*` by continuity.

**Checks.**

- The two-dimensional threshold: with `M = ‖u₀‖₂²` and `C_GN = 2/‖Q‖₂²`,
  `1 − C_GN M/2 = 1 − M/‖Q‖₂²`, positive exactly when `‖u₀‖₂ < ‖Q‖₂`.
- The three-dimensional bound: `f(X) = X − (C/2)M^{1/2}X^{3/2}` has `f′(X*) = 0` at
  `X*^{1/2} = 4/(3CM^{1/2})`, and `f(X*) = X*(1 − (C/2)M^{1/2}X*^{1/2}) = X*/3`.
- Data `(0, n₀, n₁)` give `u ≡ 0` and a free wave `n`, global for any size, consistent with the
  conditions, which involve only `u₀` and `H(0)`.

*Needs:* §12.1–§12.2; SolitaryWavesAndBlowUp §3.3 and §4.5.

### Examples

The acceptance examples of this layer are data with `u₀ = 0`, small Gaussian `u₀` with wave data
of any size in `d = 3`, and multiples `cQ` of the ground state with `|c| < 1` and `n₀ = −|cQ|²`,
`V₀ = 0` in `d = 2`.

### Dependencies

SemilinearWaveEquations Conventions; FourierRestrictionSpacesAndKdV §1.2 and §1.4–§1.5;
NonlinearSchrodingerEquations Conventions and §1.1; SolitaryWavesAndBlowUp §3.3 and §4.5; PDE §3.4.

## Downstream consumers

- Wave maps with large data — the threshold theorem for energy-critical wave maps in `d = 2`,
  concentration compactness and bubbling — use the null-frame spaces of Layer 7, the gauges of
  Layers 6 and 8 and the small-data theory of §8.2 and §8.3.
- Equivariant and corotational wave maps, their blow-up and the stability of the blow-up use the
  local theory of Layer 3, the energy identities of §3.3 and the one-dimensional theory of §4.2.
- The Yang–Mills and Maxwell–Klein–Gordon equations in higher dimensions and at the critical
  regularity, in Coulomb or caloric gauges, use the null-form estimates of Layers 1 and 2 and the
  gauge constructions of Layers 9–11.
- Systems with null structure in three space dimensions, among them quasilinear systems satisfying
  the null condition and the Einstein equations in wave coordinates, use Layer 1 and §4.1.
- The Zakharov system at low regularity, its subsonic limit and its blow-up use the conservation
  laws of §12.1 and the local theory of §12.2.

## Scope and ownership

This roadmap owns:
- the null forms `Q₀` and `Q_{αβ}` with the identity `2Q₀(φ, ψ) = P(φψ) − φPψ − ψPφ`, the
  Klainerman–Machedon estimates for free waves and for Duhamel terms, and the bilinear estimates of
  Foschi and Klainerman for free waves (Layer 1);
- the wave Sobolev spaces `H^{s,θ}` on `ℝ × E`, their transference principle on `E`, their linear
  estimates, products, Moser estimate and null-form estimates (Layer 2);
- wave maps into compact submanifolds of `ℝ^m`: the equation, constraint propagation, energy, finite
  speed of propagation and scaling, the classical local theory, local well-posedness for `s > d/2`
  and ill-posedness below it for maps into `S³` in `d = 3` (Layer 3); global smooth wave maps for
  small smooth data in `d = 3` and for all data in `d = 1` (Layer 4); and global wave maps for small
  data in `Ḣ^{d/2} × Ḣ^{d/2−1}`: by Coulomb frames in `d ≥ 4` and the modified wave map system for
  groups and symmetric spaces (Layer 5), by Tao's microlocal gauge into spheres (Layer 6 and §8.1),
  and by Tataru's function spaces into compact targets, with the Besov theory and scattering for
  `d = 2, 3` (§8.2 and §8.3);
- the composition estimate in `H^σ` of real order `σ ≥ 0` (§3.4), and, in the Lorentz spaces
  `L^{(p,q)}(E)`, Hölder's inequality, the convolution bound for `|x|^{1−d}`, the Sobolev embedding
  into `L^{(p,2)}` and the real interpolation of the mixed norms `L²Lᵖ` (§5.1);
- the null-frame spaces of Tao and Tataru and their estimates (Layer 7);
- the Yang–Mills–Higgs system on `ℝ^{1+3}`: its gauge invariance, temporal gauge and constraint,
  energy, the local theory of Eardley and Moncrief, the Cronström gauge and the global existence of
  smooth solutions (Layer 9);
- the Maxwell–Klein–Gordon equation on `ℝ^{1+3}` at finite energy, in the Coulomb gauge and, with a
  mass, in the Lorenz gauge (Layer 10);
- the Yang–Mills equation on `ℝ^{1+3}` at finite energy: the `H²` estimates for the Neumann problem
  and the div–curl system on balls, Coulomb gauges on balls and in cones, and the admissible
  temporal-gauge developments of finite-energy data that are locally `H¹` (Layer 11);
- the Zakharov system: its conservation laws, its local well-posedness in Sobolev spaces for
  `d ≥ 2`, and its global solutions in the energy space for `d = 2, 3` (Layer 12).

The neighbouring roadmaps own the following, and nothing of it is restated here.
- **SemilinearWaveEquations** owns the equation `Pu + m²u + μ|u|^{p−1}u = 0`, its classical
  solutions and Kirchhoff's formula (§2.4), the local energy identity and finite speed of
  propagation (§1.2), the commuting vector fields, the Klainerman–Sobolev inequality and the
  small-data theory for nonlinearities in `∂u` (§6.1–§6.3), and the null condition for
  constant-coefficient systems in three dimensions (§6.4). §4.1 here treats coefficients that depend
  on `u`.
- **PDE** owns Sobolev spaces and their embeddings (§1.4), interpolation (§2.2), Calderón–Zygmund
  theory (§2.3), the Newtonian potential (§3.4), interior elliptic regularity (§5.1),
  Littlewood–Paley theory (§7.1), Besov spaces (§7.2) and the Strichartz estimates (§8.1 and §8.3).
  The `L^p` estimates on balls for the Neumann problem and the div–curl system are the gaps
  `lp-neumann-ball` and `lp-divcurl-normal-ball` that YangMillsConnectionsAndCaloricGauge contracts
  from PDE; §11.1 uses them at `p = 2` and proves the `H²` estimates.
- **DispersiveHarmonicAnalysis** owns the Littlewood–Paley characterization of `H^{s,p}` (§1.2), the
  Kato–Ponce inequality (§3.1) and the fractional chain rule (§4.1). **CompressibleEulerEquations**
  owns the Gagliardo–Nirenberg, product, commutator and composition estimates in `Hᵏ` of integer
  order (§4.3); the composition estimate of §3.4 here is for real orders.
- **FourierRestrictionSpacesAndKdV** owns the spaces `X^{w,b}_h` of a phase `h`, their free
  solutions, time cut-offs, Duhamel's formula and restrictions to time intervals (§1.2–§1.5, §1.7),
  and the transference principle on circles (§1.3). §2.2 here proves it on `E`.
- **YangMillsConnectionsAndCaloricGauge** owns compact matrix structure groups (§1.1), the gauge
  identities for smooth potentials (§1.3), Uhlenbeck's lemma on the unit ball (§4.1), and the
  Yang–Mills heat flow and the caloric gauge on `ℝ⁴`, with frequency envelopes on `ℝ⁴` for them.
  §6.1 here defines frequency envelopes for the data of wave maps on `E`.
- **SmoothBundlesConnections** owns principal bundles, connections, curvature and gauge
  transformations (B3.1, B4.1 and B4.2); YangMillsConnectionsAndCaloricGauge §1.3 identifies the
  matrix formulas of Layers 9–11 with them.
- **NoncommutativeIntegration** owns the Lorentz gauges (§1.6) and the real interpolation
  `(L^{p₀}, L^{p₁})_{θ,q} = L^{(p,q)}` of `Lᵖ` couples (§2.5); §5.1 uses their commutative case on
  `E`, which Tau Ceti's scalar Lorentz gauge realises from revision `34bc930` on.
- **SobolevMapsBetweenManifolds** owns Sobolev maps between manifolds and the smooth retraction onto
  a compact submanifold of `ℝ^m` (§9.2). **RiemannianGeometry** owns immersions, the second
  fundamental form and Gauss's equation (R5a), and the nearest-point retraction (R6).
- **NonlinearSchrodingerEquations** owns the Cauchy theory of the nonlinear Schrödinger equation and
  its conserved quantities (§1.1). **SolitaryWavesAndBlowUp** owns the sharp Gagliardo–Nirenberg
  inequality (§3.3) and the ground state (§4.5).
- **RelativisticQuantumFieldTheory** §1.4 owns the linear Maxwell equations with given sources,
  their gauge fixing and the Coulomb-gauge source problem; the Coulomb and Lorenz gauges of the
  nonlinear systems in Layers 10 and 11 are owned here.
- **LocalVariationalFieldTheory** owns the calculus of Lagrangians on jet bundles, their
  Euler–Lagrange equations, conservation laws and gauge identities; §9.1 here computes the
  Euler–Lagrange equations of (YMH) in coordinates on `ℝ^{1+3}`.
- **SymmetricHyperbolicSystems** owns linear first-order symmetric hyperbolic systems and their
  energy estimates; this roadmap treats its own equations as second-order systems.

Not part of this roadmap:
- wave maps with large data: concentration compactness, bubbling, threshold theorems, and the
  construction and stability of blow-up;
- wave maps with critical Besov data in `d ≥ 4` (Tataru, 1998), scattering for small data in
  `Ḣ^{d/2} × Ḣ^{d/2−1}`, and wave maps into non-compact targets;
- the null-form estimates with logarithmic weights at `s = d/2`, and ill-posedness of wave maps
  below `d/2` beyond the examples of §3.5;
- continuous dependence and persistence of regularity for the Maxwell–Klein–Gordon equation in the
  Lorenz gauge;
- the Yang–Mills and Maxwell–Klein–Gordon equations in dimensions other than `3`, below the energy
  regularity, or in the caloric gauge of Oh, and the Yang–Mills heat flow on `ℝ³`;
- the Zakharov system in `d = 2` with data outside the range of §12.2, such as
  `L² × H^{−1/2} × H^{−3/2}` (Bejenaru, Herr, Holmer and Tataru), the Zakharov system in `d = 1`,
  its ill-posedness at `(½, −½)` in `d = 3`, its blow-up (Glangetas and Merle) and its subsonic
  limit, and the Klein–Gordon–Zakharov and Klein–Gordon–Schrödinger systems;
- the Einstein equations, quasilinear systems other than those of §4.1, and wave equations on curved
  backgrounds.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- The Fourier transform `𝓕` on finite-dimensional inner product spaces, the `L²` transform
  `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean:51`) and
  Plancherel's theorem for Schwartz functions, `SchwartzMap.integral_norm_sq_fourier`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean:308`). Used in the Conventions, §1.2,
  Layer 2 and `Suggested.lean`.
- The Sobolev spaces `TemperedDistribution.MemSobolev` and
  `TemperedDistribution.MemSobolev.fourier_memL1`
  (`Mathlib/Analysis/Distribution/Sobolev.lean:153` and `:245`), and `BesselPotentialSpace`
  (`Mathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean:47`). Used in the Conventions, §2.1
  and §9.2.
- `gradient` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean:83`), `lineDeriv`
  (`Mathlib/Analysis/Calculus/LineDeriv/Basic.lean:109`), the Laplacian `Δ` (`Laplacian.laplacian`,
  `Mathlib/Analysis/Distribution/DerivNotation.lean:264`, with its instance on functions at
  `Mathlib/Analysis/InnerProductSpace/Laplacian.lean:138`), and integration by parts,
  `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`
  (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean:226`). Used in §1.1, §9.1 and
  `Suggested.lean`.
- `deriv`, `fderiv`, `ContDiff`, `HasCompactSupport`, `MemLp`, `EuclideanSpace` and the lower
  Lebesgue integral. Used throughout and in `Suggested.lean`.
- `tangentConeAt` (`Mathlib/Analysis/Calculus/TangentCone/Defs.lean:66`). Used in §3.1 and
  `Suggested.lean`.
- `Matrix.unitaryGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean:105`). Used in §9.1.
- The Frobenius norm, `Matrix.frobeniusNormedAddCommGroup` and `Matrix.frobeniusNormedSpace`
  (`Mathlib/Analysis/Matrix/Normed.lean:537` and `:562`). Used in §9.1 and `Suggested.lean`.
- The Picard–Lindelöf theorem, `IsPicardLindelof` (`Mathlib/Analysis/ODE/PicardLindelof.lean:80`).
  Used in §9.1.
- Grönwall's inequality, `norm_le_gronwallBound_of_norm_deriv_right_le`
  (`Mathlib/Analysis/ODE/Gronwall.lean:134`). Used in §3.2, §4.2, §9.3 and §9.4.
- The contraction principle, `ContractingWith.fixedPoint`
  (`Mathlib/Topology/MetricSpace/Contracting.lean:276`). Used in §3.5, §8.3, §9.2, §10.3 and
  §12.2.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json`, `Suggested.lean`
imports no Tau Ceti module. §10.1 uses the `L²` Fourier multipliers with bounded symbols,
`MeasureTheory.Lp.fourierMultiplierCLM` (`TauCeti/Analysis/Fourier/L2Multiplier.lean:88`), and the
other layers use Tau Ceti declarations of that revision only through the contracts of PDE §1.4 and
§3.4 below. Tau Ceti `main` at revision `34bc930` has the following declarations, which §5.1 uses
for its Lorentz spaces; the PDE §3.4 contract below also uses the Hardy–Littlewood–Sobolev
inequality for its density extension (file paths under `TauCeti/`):

- The decreasing rearrangement `MeasureTheory.Measure.decreasingRearrangement`
  (`MeasureTheory/Function/DecreasingRearrangement.lean:124`).
- The Lorentz gauge `TauCeti.eLorentzNorm` (`MeasureTheory/Function/Lorentz.lean:86`), the class
  `TauCeti.MemLorentz` (`:107`) and `L^{(p,p)} = Lᵖ`, `TauCeti.eLorentzNorm_self` (`:226`).
- Compatible couples, `TauCeti.CompatibleCouple`
  (`Analysis/Normed/Interpolation/CompatibleCouple.lean:67`), and the real interpolation spaces of
  the K-method, `TauCeti.CompatibleCouple.kMethod`
  (`Analysis/Normed/Interpolation/RealMethod/Basic.lean:348`).
- The Hardy–Littlewood–Sobolev inequality, `TauCeti.exists_eLpNorm_rieszPotential_le`
  (`MeasureTheory/Integral/RieszPotential/Basic.lean:829`).

### From TauCetiRoadmap.SemilinearWaveEquations

- Conventions: the operator `P = ∂_t² − Δ`, the multiplier `D = 2π|ξ|`, the propagators `cos(tD)`
  and `D⁻¹sin(tD)`, Duhamel's formula and the `Ḣ^s` norms. Consumed in the Conventions, §1.1,
  §1.4, Layer 2, §2.3, §9.3, §10.2 and §12.1.
- §1.2: the local energy identity and finite speed of propagation on backward cones, through smooth
  cut-offs of the cone. Consumed in §3.2, §3.3 and §9.1.
- §2.4: classical solutions, Kirchhoff's formula in three dimensions and the classical local
  existence theory (`IsClassicalSolution`), stated there for real solutions; its route applies
  unchanged to vector-valued ones, which §6.4 there presupposes. Consumed in §3.4, §4.1 and §9.3.
- §6.1–§6.3: the commuting vector fields, the Klainerman–Sobolev inequality and the small-data
  theory for nonlinearities in `∂u`. Consumed in §4.1.
- §6.4: the null condition (`IsNullForm`) and global solutions of null systems in three dimensions.
  Consumed in §1.1, §1.3 and §4.1.

### From TauCetiRoadmap.PDE

- §1.4: the Gagliardo–Nirenberg–Sobolev and Morrey embeddings, on `ℝ^d` and on bounded Lipschitz
  domains. Consumed in §1.4, §3.4, §9.2 and §11.1.
- §2.2: the Marcinkiewicz and Riesz–Thorin interpolation theorems. Consumed in §5.1.
- §2.3: Calderón–Zygmund operators and their `L^p` bounds (`CalderonZygmundOperator`). Consumed in
  §5.1.
- §3.4: the fundamental solution of `−Δ` and the Newtonian potential (`TauCeti.newtonianKernel`),
  for compactly supported data; the uses here, `Δ⁻¹` of sources in `L^{6/5}(ℝ³)` and `∇Δ⁻¹div` on
  `L²`, extend it by density with the Hardy–Littlewood–Sobolev inequality and Plancherel's theorem.
  Consumed in §9.2, §10.1 and §12.1.
- §5.1: interior `H²` and `Hᵏ` regularity of weak solutions. Consumed in §11.1.
- §7.1: the dyadic partition of unity, Bernstein's inequalities and the Littlewood–Paley
  square-function theorem. Consumed in Layer 6, §7.1–§7.3 and §8.3.
- §7.2: the Besov spaces `B^s_{p,q}` and `Ḃ^s_{p,q}`. Consumed in §5.4 and §8.3.
- §8.1: the dispersive estimates and the endpoint Strichartz estimate of Keel and Tao. Consumed in
  §5.3, §6.1, §7.2 and §7.3.
- §8.3: the Strichartz estimates for the wave equation. Consumed in §2.2, §2.3, §3.4, §5.3, §5.4,
  §6.1, §10.2 and §11.2.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §1.2: the Littlewood–Paley characterization of `H^{s,p}` and `Ḣ^{s,p}`. Consumed in §1.2 and §3.4.
- §3.1: the Kato–Ponce inequality (`exists_eLpNorm_besselDeriv_mul_le`), which gives the algebra
  property of `H^s` for `s > d/2`. Consumed in §2.4, §3.4 and §9.2.

### From TauCetiRoadmap.FourierRestrictionSpacesAndKdV

- §1.2: the spaces `X^{w,b}_h` of a phase `h` and weight `w`, with the free solutions cut off in
  time. Consumed in §2.1 and §12.2.
- §1.4–§1.5: time cut-offs and Duhamel's formula in `X^{w,b}_h`. Consumed in §2.3, §10.3 and §12.2.
- §1.7: the restriction spaces on time intervals. Consumed in §2.1 and §2.3.

### From TauCetiRoadmap.NonlinearSchrodingerEquations

- Conventions: the equation `i∂_tu + Δu = …` and the norms of `H^s` and `H¹`. Consumed in §12.1.
- §1.1: the mass and the kinetic energy (`mass`, `kineticEnergy`). Consumed in §12.2.

### From TauCetiRoadmap.SolitaryWavesAndBlowUp

- §3.3: the best constant of the Gagliardo–Nirenberg inequality (`gagliardoNirenbergConst`,
  `potentialEnergy_le_gagliardoNirenbergConst_mul`), which is `2‖Q‖₂^{−2}` for `d = 2` and `α = 2`.
  Consumed in §12.3.
- §4.5: the ground state `Q` of `−ΔQ + Q = Q³` (`existsUnique_isPositiveRadialSolution`). Consumed
  in §12.3.

### From TauCetiRoadmap.YangMillsConnectionsAndCaloricGauge

- §1.1: compact matrix structure groups `(N, G, ⟨·,·⟩)`, written `(r, G, ⟨·,·⟩)` here. Consumed in
  Layer 9, §5.4 and §9.1.
- §1.3: the gauge identities for smooth potentials: the gauge action, `F[O·A] = Ad(O)F[A]`, the
  commutator identity and the Bianchi identity. Consumed in §5.1, §5.4, §9.1 and §11.1.
- §4.1: Uhlenbeck's lemma on the unit ball: a Coulomb gauge with
  `‖Ã‖_{W^{1,d/2}} ≤ C₀‖F[A]‖_{L^{d/2}}` for small `‖F[A]‖_{L^{d/2}}`, unique up to constants and
  continuous in `A`. Consumed in §5.1 and §11.1.
- The gaps `lp-neumann-ball` and `lp-divcurl-normal-ball` of its exact supplier contracts, which PDE
  must provide: for `1 < p < ∞` and `d ≥ 2`, the Neumann problem `Δu = f`, `∂_νu = ν·V` on the unit
  ball has a `W^{2,p}` solution with `‖∇u‖_{W^{1,p}} ≤ C(‖f‖_{L^p} + ‖V‖_{W^{1,p}})`, unique up to
  constants, and `‖a‖_{W^{1,p}} ≤ C(‖da‖_{L^p} + ‖∂^ℓa_ℓ‖_{L^p})` for `x^ℓa_ℓ = 0` on the boundary.
  Consumed in §11.1 at `p = 2` and `d = 3`.

### From TauCetiRoadmap.SobolevMapsBetweenManifolds

- §9.2: for a compact submanifold `N ⊆ ℝ^m`, a smooth `Π : ℝ^m → ℝ^m` with bounded derivatives that
  equals the nearest-point retraction on a tube around `N`, with `dΠ(p)` the orthogonal projection
  onto `T_pN`. Consumed in Layer 3 and §3.1.

### From TauCetiRoadmap.RiemannianGeometry

- R5a: the second fundamental form of an isometric immersion and Gauss's equation. Consumed in §3.1
  and §5.1.

### From TauCetiRoadmap.NoncommutativeIntegration

- §1.5 and §1.6: for the commutative algebra `L^∞(E)` with Lebesgue measure, its `Lᵖ` spaces are
  Mathlib's and `μ_t` is the decreasing rearrangement, so the Lorentz gauges of §1.6 are those of
  §5.1, which Tau Ceti realises from revision `34bc930` on as `eLorentzNorm`. Consumed in §5.1.
- §2.5: for a semifinite algebra `(M, τ)` and `1 ≤ p₀ < p₁ ≤ ∞`,
  `(Lp₀, Lp₁)_(θ,q) = L^(p,q)(M, τ)` with equivalent norms for `1 ≤ q ≤ ∞`. Consumed in §5.1.

## References

- I. Bejenaru, S. Herr, J. Holmer, D. Tataru, *On the initial value problem for the Zakharov system
  in 2D*, arXiv:0811.3047v1: Theorem 1.1, p. 2 (§12.2); p. 4 (§12.3).
- J. Bourgain, J. Colliander, *On wellposedness of the Zakharov system*, *Internat. Math. Res.
  Notices* 1996, no. 11, 515–546: footnote 1, p. 515, and (8.2)–(8.4), p. 529 (§12.1); §8,
  (8.1)–(8.12), pp. 529–530, §9, pp. 530–533, §10, pp. 533–534, (11.56) and Theorem 11.57, p. 545
  (§12.3). It credits the global solutions in `d = 2` to Added and Added, *C. R. Acad. Sci. Paris
  Sér. I Math.* 299 (1984) 551–554.
- D. Christodoulou, *Global solutions of nonlinear hyperbolic equations for small initial data*,
  *Comm. Pure Appl. Math.* 39 (1986) 267–282: the assumptions A1–A4 and the null condition,
  pp. 267–268, and the Theorem, p. 269 (§4.1).
- D. M. Eardley, V. Moncrief, *The global existence of Yang–Mills–Higgs fields in 4-dimensional
  Minkowski space. I. Local existence and smoothness properties*, *Comm. Math. Phys.* 83 (1982)
  171–191: (2.1)–(2.15), pp. 173–175, and footnote 1, p. 174 (§9.1); §II A–B, pp. 175–178,
  (2.17)–(2.32), Theorem 1, p. 179, Corollary 2, p. 180, Theorem 3, p. 182, Corollary 4, p. 183,
  Corollary 7, p. 184, and the appendix (§9.2).
- D. M. Eardley, V. Moncrief, *The global existence of Yang–Mills–Higgs fields in 4-dimensional
  Minkowski space. II. Completion of proof*, *Comm. Math. Phys.* 83 (1982) 193–212: (2.6) and
  (2.10)–(2.16), pp. 195–197, and p. 202 (§9.1); (2.25)–(2.27), pp. 197–198, (2.44), p. 201, (2.49),
  p. 202, (2.78), p. 206, §II B and Appendices A, pp. 208–210, and B (§9.3); (2.83)–(2.93),
  pp. 206–208, p. 198, and the Theorem, p. 208 (§9.4).
- D. Foschi, S. Klainerman, *Bilinear space-time estimates for homogeneous wave equations*, *Ann.
  Sci. École Norm. Sup.* (4) 33 (2000) 211–274: Definition 13.1, Lemma 13.2, (70)–(75), p. 250, and
  the identities and the proof of Corollary 13.3, p. 251 (§1.1); Theorem 1.1 and (3), pp. 212–213,
  the examples of §§5–6, pp. 221–231, §§7–12, pp. 231–249, Propositions 7.1 and 7.3, pp. 231–232,
  and Theorem 12.1 (§1.2); Corollaries 13.3–13.5, pp. 251–252, and Remark 13.6, p. 253 (§1.3).
- J. Ginibre, Y. Tsutsumi, G. Velo, *On the Cauchy problem for the Zakharov system*, *J. Funct.
  Anal.* 151 (1997) 384–436: (1.1)–(1.2), p. 384, p. 387, and (2.2)–(2.5), p. 391 (§12.1);
  Proposition 1.1, (1.9)–(1.12), p. 388, pp. 389 and 391, (2.14) and (2.19), p. 393, Lemmas 3.1–3.7,
  pp. 399–413, (3.1), p. 400, Proposition 3.1 and (3.78)–(3.80), p. 413, pp. 415–416, Remark 3.7,
  and Propositions 1.2 and 3.2 (§12.2).
- S. Klainerman, M. Machedon, *Space-time estimates for null forms and the local existence theorem*,
  *Comm. Pure Appl. Math.* 46 (1993) 1221–1268 (KM93): (1.4a)–(1.4b), p. 1222, and p. 1233 (§1.1);
  Theorem 3, p. 1224 (§1.2, §1.3); Theorem 2.3, p. 1228, Lemmas 2.6–2.7, pp. 1233–1234,
  Corollary 2.8 and Theorem 2.9, pp. 1236–1237, and Proposition 5.3, p. 1249 (§1.3); Theorem 1,
  pp. 1222–1223, Theorem 2, pp. 1223–1224, and Theorem 2.2, p. 1228 (§1.4). The erratum, S.
  Klainerman, M. Machedon, *Erratum to "Space-time estimates for null forms and the local existence
  theorem"*, two unnumbered pages, posted on Machedon's web page as
  `math.umd.edu/~matei/Errata2.pdf` (§1.4).
- S. Klainerman, M. Machedon, *On the Maxwell–Klein–Gordon equation with finite energy*, *Duke Math.
  J.* 74 (1994) 19–44 (KM94): (1.3a)–(1.3c), p. 21, (1.7a)–(1.7c) and (1.8), p. 24, the Corollary,
  pp. 29–30, Proposition 2.2, p. 30, and (4.1b), p. 35 (§10.1); footnote 3, p. 21, p. 22,
  Proposition 1.1, pp. 22–23, the Main Theorem, pp. 24–25, Proposition 1.2, p. 25, Propositions 2.1
  and 2.3, Proposition 4.1, p. 36, Proposition 4.2 (b), p. 39, and §5, p. 43 (§10.2).
- S. Klainerman, M. Machedon, *Finite energy solutions of the Yang–Mills equations in `ℝ^{3+1}`*,
  *Ann. of Math.* 142 (1995) 39–119 (KM95): (1.4b), p. 42, Proposition 1.1 and (1.4c)–(1.5a), p. 43,
  footnote 4, p. 44, Theorems 1–4, pp. 45–47, Proposition 1.2 and the admissible solutions, p. 47,
  the proof of Theorem 2, pp. 47–48, Theorem 7, p. 50, and §3, pp. 71–81 (§11.3); Theorem 5, p. 48,
  footnotes 5–6, p. 44, and §3, p. 75, with Propositions 3.2–3.3 (§11.1); Theorem 6, p. 49,
  (1.7a)–(1.7c), p. 51, (1.8a)–(1.8f) and (1.9), p. 52, (1.11a)–(1.11d), p. 54, Facts 1–2, p. 55,
  Theorem 8, pp. 60–61, Theorem 9, (1.19a)–(1.20c), p. 61, Proposition 1.5, p. 62, §4, pp. 81–95,
  and §§5–6, pp. 95–118, with Theorems 5.1–5.3, pp. 96–109 (§11.2).
- S. Klainerman, M. Machedon, *Smoothing estimates for null forms and applications*, *Duke Math. J.*
  81 (1995) 99–133 (KM95D): (1.9), p. 104 (§2.1, §2.5); Lemmas 4.1–4.3, pp. 127–128 (§2.3);
  Theorem 2 (i) and (iii), p. 105, and pp. 123–126 (§2.5); Theorem 3, pp. 105–106 (§3.5).
- S. Klainerman, S. Selberg, *Remark on the optimal regularity for equations of wave maps type*,
  *Comm. Partial Differential Equations* 22 (1997) 901–918 (KS97): Theorem 4, (8) and (9), p. 905
  (§1.2); §2, pp. 903–904 (§2.1); Theorems 1–3, pp. 902–905 (§2.5); Theorem 1, pp. 901–902 (§3.5).
- S. Klainerman, S. Selberg, *Bilinear estimates and applications to nonlinear wave equations*,
  *Commun. Contemp. Math.* 4 (2002) 223–295, arXiv:math/0101118v1 (KS02), arXiv pages: p. 2 (§1.1);
  Theorem C, p. 18 (§1.2); Definition 3.1, p. 18, (3.1), p. 19, p. 20, (3.2), p. 21,
  Proposition 3.9, Definition 3.10, Remark 3.11 and Proposition 3.12, p. 24, footnote 8, p. 29, and
  (6.1)–(6.2), p. 38 (§2.1); Theorem 5.3, p. 32 (§2.1, §2.3); Principle 3.2, Theorems D, E and F,
  pp. 19–20, Lemma 3.3, p. 20, Propositions 3.4–3.5, pp. 21–22, and Lemma 3.8, pp. 23–24 (§2.2);
  (5.1)–(5.4), pp. 29–30, Theorem 5.5 and Proposition 5.6 (a), pp. 35–36 (§2.3); Lemma 3.3, p. 20,
  Theorems 7.2–7.3, p. 40, pp. 40–41, Lemma 7.4, p. 41, Theorem 7.7, p. 42, and Appendix A,
  pp. 66–68 (§2.4); Theorems 7.1 and 7.5, pp. 40–41, Lemma 7.6, p. 42, and pp. 42–43 (§2.5); p. 12
  (§3.3, §3.4); the Main Theorem (a) and footnote 2, p. 3, pp. 12–13, and §7, pp. 39–43, through
  Theorem 7.5 with Theorem 5.5 and Proposition 5.6 (a) (§3.5); (1.4a)–(1.4d), (1.7)–(1.9) and p. 7
  (§10.1).
- A. Nahmod, A. Stefanov, K. Uhlenbeck, *On the well-posedness of the wave map problem in high
  dimensions*, *Comm. Anal. Geom.* 11 (2003) 49–83 (NSU): Theorem 1.1, pp. 52–53, with its proof,
  pp. 53–56, and Corollary 1.3, p. 56 (§5.1); p. 50, Theorem 1.4, p. 57, Theorem 1.5, p. 58,
  Corollary 1.6, p. 59, §2, pp. 61–64, Proposition 2.12 and Theorem 2.13, p. 69, Proposition 3.1,
  p. 70, Theorems 4.3–4.4, pp. 72–76, Theorem 4.7, p. 76, Theorems 5.3, 5.6 and 5.7, pp. 80–81, and
  Theorem 5.1, p. 78, and Corollary 5.5, p. 80 (§5.4).
- S.-J. Oh, *Finite energy global well-posedness of the Yang–Mills equations on `ℝ^{1+3}`: an
  approach using the Yang–Mills heat flow*, arXiv:1210.1557v2: Theorem 1.2, p. 3, and the Main
  Theorem, p. 13 (§11.3).
- S.-J. Oh, *Gauge choice for the Yang–Mills equations using the Yang–Mills heat flow and local
  well-posedness in `H¹`*, arXiv:1210.1558v2: Definitions 1.2–1.3 and the Main Theorem, pp. 3–4, and
  p. 4 (§11.3).
- S. Selberg, A. Tesfahun, *Finite-energy global well-posedness of the Maxwell–Klein–Gordon system
  in Lorenz gauge*, *Comm. Partial Differential Equations* 35 (2010) 1029–1057, arXiv:1001.5373v1
  (ST), arXiv pages: (1.7)–(1.8), pp. 1–2, (2.1)–(2.11), pp. 4–5, Remark 2.1, Theorem 2.5, pp. 5–6,
  (3.1)–(3.5), p. 7, Theorem 4.2, p. 11, §6, p. 18, and §7 (§10.3).
- J. Shatah, M. Struwe, *Geometric Wave Equations*, Courant Lecture Notes in Mathematics 2 (1998)
  (SS98): (1.3) and p. 4, p. 9, p. 17, Examples 1.1–1.2, (7.1), p. 81, and (7.7), p. 87 (§3.1);
  §2.2.1, (2.4)–(2.6), pp. 11–12, and p. 17 (§3.3); Definition 5.2, Remark 5.1 and Lemma 5.1, p. 56,
  Remark 5.3, p. 58, p. 81, (7.4), p. 82, Theorem 7.1, p. 83, (7.6), p. 84, and Theorem 7.2, p. 85
  (§3.4); (7.4), p. 82, Theorem 7.1, p. 83, Theorem 7.3 and (7.7), p. 87, (7.8), pp. 88–89, and the
  Notes, p. 132 (§4.2).
- J. Shatah, M. Struwe, *The Cauchy problem for wave maps*, *Int. Math. Res. Not.* 2002, no. 11,
  555–571 (SS02): §4.1, (4.2)–(4.6), pp. 559–560, §4.2, (4.7)–(4.10), p. 560, and Lemma 4.1,
  (4.11)–(4.16), p. 561 (§5.1); §5, (5.2)–(5.7), p. 566 (§5.2); Theorem 1.1, p. 556, with (1.4),
  p. 558, (2.9), pp. 557–558, §5, (5.9)–(5.24), pp. 566–568, and §6, p. 569, with (6.1) (§5.3).
- T. C. Sideris, *Global existence of harmonic maps in Minkowski space*, *Comm. Pure Appl. Math.* 42
  (1989) 1–13: the Theorem, p. 4, the Corollary, pp. 4–5, (1.1)–(1.11), the example of `S²`, p. 5,
  and pp. 2 and 8 (§4.1).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, Amer. Math. Soc., 2006: (6.28), p. 293 (§1.1); (6.29), p. 293 (§1.3,
  §1.4); Exercise 6.23, p. 298 (§1.3); Exercise 2.73, p. 106 (§2.1, §2.3); (6.31), p. 294 (§2.4);
  (6.30) and (6.32), p. 294, and Exercise 6.27, p. 298 (§2.5); (6.7)–(6.12), pp. 281–282, and
  Exercises 6.2–6.3, p. 283 (§3.1); Exercise 6.4, p. 284, and footnote 11, p. 288 (§3.2); (6.2),
  (6.3)–(6.5), p. 280, and Exercise 6.17, p. 296 (§3.3); (6.19)–(6.23), pp. 288–289, and
  Exercise 6.19, p. 297 (§3.4); (6.17) and Exercise 6.9, pp. 285–286, and pp. 294 and 296 (§3.5);
  Exercise 6.9, pp. 285–286, and pp. 291 and 293 (§4.2).
- T. Tao, *Global regularity of wave maps I. Small critical Sobolev norm in high dimension*, *Int.
  Math. Res. Not.* 2001, no. 6, 299–328, arXiv:math/0010068v3 (WM I), arXiv pages: Theorem 1.1 and
  footnote 3, p. 3, and footnote 4, p. 4 (§6.3); (12)–(18) and Theorem 2.1, pp. 8–9, and
  Definition 3.1, (19)–(22), p. 9 (§6.1); Definition 3.1, Propositions 3.2–3.3, pp. 10–11,
  Definition 4.1, p. 11, (29), Proposition 4.2 and (30)–(38), p. 12, Proposition 5.1 and (41),
  p. 15, (44), p. 16, (45), pp. 16–17, Proposition 6.1 and (46)–(51), p. 17, and §7 (§6.2); §§3–8,
  p. 9, and Proposition 3.2 and footnote 9, p. 10 (§6.3).
- T. Tao, *Global regularity of wave maps II. Small energy in two dimensions*, *Comm. Math. Phys.*
  224 (2001) 443–544, arXiv:math/0011173v3 (WM II), arXiv pages: p. 7 and Definition 1, p. 11
  (§6.1); (47), p. 24 (§6.2, §8.1); §8, pp. 38–43, with (63), Definition 5, p. 39, Proposition 2 and
  (66)–(76), pp. 40–41, pp. 33 and 39, and footnote 19 (§7.1); Theorem 3, (16)–(31), pp. 14–15, §9,
  pp. 43–44, (78), Definition 6 and (79), p. 45, (86)–(88), p. 48, Definition 7 and (91), pp. 48–49,
  Lemma 8, and §§11 and 13–18 (§7.2); Theorem 3 (§7.4); Theorem 1, pp. 2–3, Theorem 2, p. 11, the
  outline, pp. 12–13, and Proposition 1, pp. 18–19 (§8.1).
- D. Tataru, *The wave maps equation*, *Bull. Amer. Math. Soc.* 41 (2004) 185–204: (3), p. 186, and
  p. 187 (§3.1); p. 188 (§3.3); p. 194 (§3.5); Problem 5, p. 190 (§4.2); (19) and §4.6, pp. 199–200
  (§6.2); §4.4, p. 199 (§7.4); §4.3, p. 199 (§8.1); Theorem 7, p. 190 (§8.2).
- D. Tataru, *On global existence and scattering for the wave maps equation*, *Amer. J. Math.* 123
  (2001) 37–77, cited by the pages of Tataru's preprint (37 pages): (i)–(iv), (i)′–(iv)′ and
  (8), p. 4, p. 8, §6, pp. 22–26, with Propositions 6.1–6.2, Corollary 6.3 and (29)–(31), pp. 22–23,
  Propositions 6.5–6.6, pp. 25–26, Theorem 5 and (41)–(45), p. 30, and §7, pp. 35–36 (§7.3);
  Theorems 1–2, (3) and (5)–(7), pp. 2–4, p. 5, (10), and Proposition 6.2, p. 23 (§8.3).
- D. Tataru, *Rough solutions for the wave maps equation*, *Amer. J. Math.* 127 (2005) 293–377:
  Theorem 4.1 and (4.1)–(4.8), pp. 322–323, Theorem 4.3 and (4.11)–(4.12), p. 326, and §9,
  (9.1)–(9.3), pp. 355–356 (§7.4); Definition 1.1, p. 294, Theorem 1.2 and (1.4)–(1.6), p. 296,
  Theorem 1.3, pp. 296–297, pp. 298 and 308, Theorem 6.1, p. 337, Lemma 6.2, p. 339, Lemma 6.3,
  pp. 340–341, §7, p. 346, and §8, p. 350 (§8.2).
- K. Uhlenbeck, *Connections with `L^p` bounds on curvature*, *Comm. Math. Phys.* 83 (1982) 31–42:
  named in KM95, §3, as the source of its Proposition 3.2 and of the Lemmas 2.6–2.8 used in its
  proof of Proposition 3.3 (§11.1).
