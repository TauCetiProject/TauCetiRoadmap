# Roadmap: mathematical quantum theory, a dictionary

**Summary.** The Landau–Pekar formula for the effective mass of the strong-coupling polaron and
Sellke's almost-quartic lower bound on that mass, the strong braiding of smeared intertwining
operators of completely rational conformal nets, the cases of equality in the Lieb–Solovej
inequality for Wehrl-type entropies of `SU(N)` coherent states, and the percolation transition of
the arboreal gas in dimension at least three are stated in a vocabulary drawn from four parts of
mathematical quantum theory. This roadmap is a dictionary of the core of that vocabulary, at the
generality those theorems use: the polaron's functionals, operators and path measures; coherent
states and Wehrl entropies; conformal nets and the nets of vertex operator algebras, the conformal-net
side of the strong braiding; and the Grassmann calculus in which the arboreal gas is analysed. Each
definition comes with the elementary facts and examples that test it, and the roadmap proves none of
those theorems. Beyond elementary facts it proves one analytic theorem, the finiteness of the polaron
partition function, without which the polaron path measure is not defined.

The four strands share no hypotheses. The polaron strand works on `L²(ℝ³)` and on the bosonic Fock
space over it, with the Coulomb coupling function `v(x) = π^(−3/2)|x|^(−2)`; the net strand works
with von Neumann algebras on a separable Hilbert space indexed by the open arcs of the circle; the
coherent-state strand works in the symmetric tensor powers of `ℂ^N`; the Grassmann strand works in
the exterior algebra of a finite-dimensional real or complex vector space.

The headline statements are these.

- *Pekar scaling.* For every coupling `α > 0` the minimal Pekar energy `e_Pek(α)`, the infimum of
  `‖∇ψ‖² − α∫∫|ψ(x)|²|ψ(y)|²|x − y|⁻¹dxdy` over normalised `ψ ∈ H¹(ℝ³)`, satisfies
  `−α² ≤ e_Pek(α) = α²e_Pek(1) < 0`.
- *Polaron path measures.* If `B` is a Brownian motion in `ℝ³`, then for every `α ≥ 0` and `T > 0`
  the retarded Coulomb interaction `I_T = ∫₀ᵀ∫₀ᵀe^(−|t−s|)|B_t − B_s|⁻¹dsdt` is almost surely finite
  and `exp(αI_T)` is integrable, so the Fröhlich polaron path measure is a probability measure on
  paths, invariant under rotations.
- *Complete rationality is stable under tensor products.* If two conformal nets on the circle are
  split, strongly additive and of finite μ-index, so is their tensor product, and its μ-index is the
  product of theirs. The roadmap proves the two facts this rests on: the tensor product of two
  conformal nets is a conformal net, and the two-interval inclusions of a strongly additive
  conformal net are irreducible.
- *Coherent states and Grassmann Gaussians.* For a density operator `ρ` on `Sym^M(ℂ^N)`, the Husimi
  function `R ↦ ⟨(Re₁)^(⊗M), ρ(Re₁)^(⊗M)⟩` integrates to `1/C(N + M − 1, M)` against Haar
  probability on `SU(N)`. For odd generators `ξ_x, η_x` the Berezin integral of
  `exp(Σ_(x,y)ξ_xA_(xy)η_y)` is `det A`, and for odd generators `θ_i` and an antisymmetric `A` the
  Berezin integral of `exp(½Σ_(i,j)θ_iA_(ij)θ_j)` is the Pfaffian of `A`.

QuantumFoundations supplies the Fock space and its operators and, in its layer on free particles,
the total momentum and the effective mass of a translation-invariant system. StochasticCalculus
supplies Wiener measure, and WienerChaosAndMalliavinCalculus the Clark–Ocone formula in `ℝ^d` on
which the finiteness of the partition function rests. VonNeumannAlgebras and Subfactors supply
tensor products, type I factors and the index of a conditional expectation, with its product law
under tensor products. The layers are described below.

## How to read the build

Layer 1 defines Pekar's functional and its minimisers. Layer 2 defines the Fröhlich Hamiltonian as
the operator of a limit of cut-off quadratic forms, its Lee–Low–Pines fibres and fibre energies, the
energy–momentum effective mass and the Landau–Pekar mass constant. Layer 3 defines the retarded
Coulomb interaction of a Brownian path, the polaron path measure, the effective diffusion
coefficient of a family of path measures and the diffusive effective mass. Layer 4 defines intervals
of the circle and positive-energy representations of its diffeomorphism group, Möbius covariant and
conformal nets, their tensor products and representations, the minimal index of an inclusion of
factors of any type, the representation category, the split property, strong additivity, the
μ-index and complete rationality. Layer 5 defines unitary vertex operator algebras, energy bounds,
smeared vertex operators, strong locality and the conformal net of a strongly local vertex operator
algebra. Layer 6 defines coherent states, Husimi functions and generalised Wehrl entropies. Layer 7
defines Grassmann algebras with body and soul, functions of even elements and the Berezin integral.
Layers 1–3, 4–5, 6 and 7 are independent of each other.

## Conventions

- **Hilbert spaces.** Hilbert spaces are complex and inner products are conjugate-linear in the
  first variable, as in QuantumFoundations' Conventions. A density operator is a positive
  trace-class operator of trace `1`.
- **Fock space.** `F = F_s(L²(ℝ³))` is the symmetric Fock space of QuantumFoundations §6.3 with
  vacuum `Ω`, number operator `N = dΓ(1)` and second quantisation `Γ(U)`, `dΓ(A)`; `a(f)` and `a†(f)`
  are the annihilation and creation operators of QuantumFoundations §6.4, with `a(f)` conjugate-linear
  in `f`, `[a(f), a†(g)] = ⟨f, g⟩` and `‖a^#(f)Ψ‖ ≤ ‖f‖‖(N + 1)^(1/2)Ψ‖`. Witness of the
  conjugate-linearity: `a(ie)e = ⟨ie, e⟩Ω = −iΩ` for a unit vector `e` (QuantumFoundations §6.4,
  Checks). The rescaled operators of the strong-coupling form are `a_α(f) = α⁻¹a(f)`, with
  `[a_α(f), a_α†(g)] = α⁻²⟨f, g⟩`.
- **Fourier transform and momentum.** Momentum is `P_j = −i∂_j`. The Fourier transform in which
  momentum is multiplication by the momentum variable `p` is the unitary `F₁ψ(p) =
  (2π)^(−3/2)∫e^(−ip·x)ψ(x)dx` of NoncompactQuantumSymmetry P.5 at `ℏ = 1`, which QuantumFoundations
  §8.1 relates to Mathlib's transform. Witness: `F₁` fixes `e^(−|x|²/2)` (QuantumFoundations §8.1,
  Checks).
- **The coupling function.** `v(x) = π^(−3/2)|x|^(−2)` on `ℝ³`, and `v_x = v(· − x)`. Its transform
  is `F₁v(p) = (√2·π|p|)⁻¹`, and `v∗v = |x|⁻¹`: by the composition formula of RieszPotentialTheory
  §1.2 with `n = 3`, `α = β = 1`, `∫|x − y|⁻²|y|⁻²dy = π³|x|⁻¹`. The ultraviolet cut-off `v^Λ` has
  `F₁v^Λ = 1_(|p| ≤ Λ)F₁v`; it lies in `L²(ℝ³)`, with `‖v^Λ‖² = ∫_(|p|≤Λ)(2π²|p|²)⁻¹dp = 2Λ/π`.
- **Kinetic energy.** A particle of bare mass `m > 0` has kinetic energy `−Δ/(2m)`
  (QuantumFoundations §8.2). The polaron papers use two masses: `m = 1/2` (kinetic energy `−Δ`) in
  the standard and strong-coupling forms, `m = 1` (kinetic energy `−Δ/2`) in the form whose path
  measure is a Brownian tilt. Witness: the free effective mass is `m` (2.3, Checks), `1/2` for `−Δ`
  and `1` for `−Δ/2`.
- **Brownian paths.** Brownian motion in `ℝ^d` is standard, `E|B_t − B_s|² = d|t − s|`, with
  generator `Δ/2`; Wiener measure on paths started at `0` is that of StochasticCalculus §1.2. The
  retarded Coulomb interaction integrates over both time orders: the integral over `s < t` alone is
  half of it (3.1).
- **The circle.** `S¹ = {z ∈ ℂ : |z| = 1}`, the rotations are `r(t)z = e^(it)z`, and a
  positive-energy representation has `U(r(t)) = e^(itL₀)` with `L₀ ≥ 0`. Witness: on a unitary
  vertex operator algebra (5.1) `L₀` acts on the weight-`n` space by `n ≥ 0`, and the rotation acts
  there by `e^(int)`.
- **Index.** The index of a faithful normal conditional expectation `E` between factors is Kosaki's
  `Ind(E) = E⁻¹(1) ∈ [1, ∞]`, with `E⁻¹` the inverse operator-valued weight of Subfactors §2.5; the
  minimal index is its infimum over expectations (4.5). Witness: `ℂ ⊂ M₂(ℂ)` has minimal index `4`,
  and the expectation `Tr(h·)` with `h = diag(1/5, 4/5)` has index `25/4` (Subfactors §2.5, Checks).
- **Coherent states.** `H_M = Sym^M(ℂ^N)` is the range of the symmetriser `P₊` on `(ℂ^N)^(⊗M)`
  (QuantumFoundations §6.2), with `SU(N)` acting by `R ↦ R^(⊗M)`; `dR` is Haar probability on `SU(N)`
  (RepresentationTheory/CompactGroups §0.1) and `v₀ = e₁`.
- **Grassmann algebras.** `Λ_K(V)` is Mathlib's `ExteriorAlgebra K V` for `K = ℝ` or `ℂ` and `V`
  finite-dimensional with an ordered basis of odd generators; Grassmann derivatives act from the left.
  Witness: `∂_ξ(ξη) = η` while `∂_ξ(ηξ) = −η` (7.3).
- **Formal statements.** `Suggested.lean` states the headline theorems of 1.1, 3.2, 6.2 and 7.3
  against the pinned libraries, with the few definitions they need, each named at its section. Three
  modelling choices are made there. `H¹(ℝ³)` is the set of `ψ ∈ L²(ℝ³)` of finite kinetic energy,
  computed on the Fourier side with Mathlib's unitary transform `𝓕ψ(ξ) = ∫e^(−2πi⟨x, ξ⟩)ψ(x)dx`, in
  which `‖∇ψ‖² = ∫(2π|ξ|)²|𝓕ψ(ξ)|²dξ`. The tensor power `(ℂ^N)^(⊗M)` is the coordinate space of
  functions on multi-indices `i : {1, …, M} → {1, …, N}`, the coordinate at `i` being the coefficient
  of `e_(i(1)) ⊗ ⋯ ⊗ e_(i(M))`, with the `ℓ²` inner product. The Grassmann algebra on odd
  generators indexed by a finite linearly ordered set `ι` is `ExteriorAlgebra K (ι → K)`. The
  statements of Layer 2 need the symmetric Fock space over `L²(ℝ³)` with its unbounded creation
  and annihilation operators and its second quantisation `dΓ`, which neither pinned library has
  (Tau Ceti has the full, unsymmetrised Fock space only). The headline of Layer 4, the stability of
  complete rationality under tensor products, needs the Möbius group of the circle with its
  positive-energy representations, through which a conformal net is defined, and the index of a
  faithful normal conditional expectation, built from operator-valued weights, through which the
  μ-index is defined; neither pinned library has these (Tau Ceti has C*-conditional expectations,
  with no operator-valued weight and no index). Layers 2, 4 and 5 are therefore stated in prose.
  The spatial tensor product of von Neumann algebras on which 4.3 builds is in the pinned Tau Ceti,
  as `VonNeumannAlgebra.spatialTensor`.
- **Sources.** Papers are cited by the numbering of the arXiv version named in the references, which
  for Gui is the 2026 version. "Recorded" marks a theorem stated with its locator that no definition
  here assumes and no target here proves.

## Layer 1: Pekar's functional

### 1.1 The Pekar functional

For `ψ ∈ H¹(ℝ³)` with `‖ψ‖₂ = 1` and `φ ∈ L²(ℝ³)` (complex-valued, with no normalisation) define the
*joint Pekar energy*

    E_Pek(ψ, φ) = ‖∇ψ‖² + ‖φ‖² − 2 Re⟨φ, v∗|ψ|²⟩,

its *field reduction* `F_Pek(φ) = inf_ψ E_Pek(ψ, φ)`, its *particle reduction*
`𝒫(ψ) = inf_φ E_Pek(ψ, φ)` and the *minimal Pekar energy* `e_Pek = inf_φ F_Pek(φ) = inf_ψ 𝒫(ψ)`
(Brooks–Seiringer Part I, §1, (1.2); Brooks, §1, (1.5); Seiringer, §1.2, (1.15)). This is the
strong-coupling normalisation, in which the classical field replaces the rescaled operators `a_α`.
For a coupling `α > 0` define the *Pekar energy at coupling `α`*

    E_α(ψ, φ) = ‖∇ψ‖² + ‖φ‖² − 2√α Re⟨φ, v∗|ψ|²⟩,

with `F_α`, `𝒫_α` and `e_Pek(α)` defined from it in the same way, so that `E_Pek = E_1`. `E_α` is
the classical replacement of the field in the standard form of the Fröhlich Hamiltonian (2.1), whose
coupling function carries the factor `√α` (Seiringer, §1.1, (1.9)).

API, proved here:

- *Well defined.* For normalised `ψ ∈ H¹(ℝ³)`, `ρ = |ψ|²` lies in `L¹ ∩ L³`, so `v∗ρ ∈ L²(ℝ³)` with
  `‖v∗ρ‖² = D(ρ, ρ) = ∫∫ρ(x)ρ(y)|x − y|⁻¹dxdy`, by `v∗v = |x|⁻¹` and the Sobolev embedding; so
  `E_α(ψ, φ)` is a real number.
- *Completing the square.* `E_α(ψ, φ) = 𝒫_α(ψ) + ‖φ − √α v∗|ψ|²‖²` and
  `𝒫_α(ψ) = ‖∇ψ‖² − α D(|ψ|², |ψ|²)`.
- *Field reduction as a spectral bottom.* `F_α(φ) = ‖φ‖² + inf σ(−Δ − 2√α v∗Re φ)`, the bottom of the
  spectrum of a Schrödinger operator (SchrodingerOperatorsAndSpectralTypes §2.1; Brooks, (1.5)).
- *Scaling.* With `ψ_λ(x) = λ^(3/2)ψ(λx)`, `𝒫_α(ψ_λ) = λ²‖∇ψ‖² − αλD(|ψ|², |ψ|²)`; at `λ = α` this is
  `α²𝒫_1(ψ)`, so `e_Pek(α) = α² e_Pek(1)`.
- *Finite and negative.* `−α² ≤ e_Pek(α) < 0` for every `α > 0`. For the lower bound, Hardy's
  inequality `∫|ψ(x)|²|x − y|⁻²dx ≤ 4‖∇ψ‖²` in `ℝ³` (the exterior Hardy bound of
  CriticalDispersiveScattering §1.2 centred at `y`, with `R → 0`) and the Cauchy–Schwarz inequality
  give `∫|ψ(x)|²|x − y|⁻¹dx ≤ 2‖∇ψ‖` for normalised `ψ`, so `D(|ψ|², |ψ|²) ≤ 2‖∇ψ‖` and
  `𝒫_α(ψ) ≥ ‖∇ψ‖² − 2α‖∇ψ‖ ≥ −α²`. For negativity, `𝒫_α(ψ_λ) < 0` for
  `0 < λ < αD(|ψ|², |ψ|²)/‖∇ψ‖²`, since `D(ρ, ρ) > 0` for `ρ ≠ 0`.
- *Symmetries.* Translating `ψ` and `φ` together, rotating them together, and multiplying `ψ` by a
  constant phase leave `E_α` unchanged.

*Needs:* QuantumFoundations §8.2; SchrodingerOperatorsAndSpectralTypes Layers 2 and 4; PDE Layer 1;
RieszPotentialTheory §1.2; CriticalDispersiveScattering §1.2; Mathlib `MeasureTheory.convolution`,
`TemperedDistribution.MemSobolev`, `MeasureTheory.Lp.fourierTransformₗᵢ`.

Lean: `kineticEnergy` is `‖∇ψ‖² ∈ [0, ∞]` on the Fourier side, `coulombEnergy` is
`D(|ψ|², |ψ|²) ∈ [0, ∞]`, `pekarEnergy` is `e_Pek(α)` as an extended real number, the infimum of
`𝒫_α` over normalised `ψ` of finite kinetic energy, and `pekarEnergy_scaling` states the scaling
law with the bounds `−α² ≤ e_Pek(α) < 0`.

**Checks.**

- For each fixed admissible `ψ` the minimising field is `φ = v∗|ψ|²` (at `α = 1`), real and
  nonnegative, by completing the square; a functional written with `+2Re⟨φ, v∗|ψ|²⟩` would be
  minimised by `−v∗|ψ|²` and give the same minimum, so the sign of the optimal field is the test.
- The particle reduction is `‖∇ψ‖² − ‖v∗|ψ|²‖²`, and `‖v∗ρ‖² = ∫∫ρ(x)ρ(y)|x − y|⁻¹dxdy` because
  `v∗v = |·|⁻¹`; with the kernel `(2π²)⁻¹|x|⁻²` of `(−Δ)^(−1/2)` in place of `v` the double integral
  would carry the factor `(4π)⁻¹`.
- Translating `ψ` and `φ` together leaves `E_Pek` unchanged, and so does replacing `ψ` by `e^(iθ)ψ`;
  translating `ψ` alone does not, since `⟨φ, v∗|ψ(· − a)|²⟩ = ⟨φ(· + a), v∗|ψ|²⟩`.
- `F_Pek(0) = 0`, approached and not attained: for a normalised `ψ ∈ C_c^∞(ℝ³)` the dilations `ψ_λ`
  have `‖∇ψ_λ‖² = λ²‖∇ψ‖² → 0` as `λ → 0`, and `‖∇ψ‖ = 0` forces `ψ = 0`.
- The Gaussian trial state `ψ(x) = π^(−3/4)e^(−|x|²/2)` has `‖∇ψ‖² = 3/2` and
  `D(|ψ|², |ψ|²) = E|X − Y|⁻¹ = √(2/π)` for independent `X, Y` with density `|ψ|²`, since `X − Y` is
  standard Gaussian in `ℝ³`; minimising `(3/2)λ² − √(2/π)λ` over the dilations gives
  `e_Pek(1) ≤ −1/(3π) ≈ −0.106`, inside the bounds `−1 ≤ e_Pek(1) < 0`. With the kernel of
  `(−Δ)^(−1/2)` in place of `v`, the Coulomb term would carry the factor `(4π)⁻¹` and the trial
  value would be `16π²` times smaller in modulus.

### 1.2 Pekar minimisers

At coupling `α > 0`, a *particle minimiser* is a normalised `ψ ∈ H¹(ℝ³)` with `𝒫_α(ψ) = e_Pek(α)`,
a *field minimiser* is a `φ ∈ L²(ℝ³)` with `F_α(φ) = e_Pek(α)`, and a *minimising pair* is a pair
`(ψ, φ)` with `E_α(ψ, φ) = e_Pek(α)`; the *field of* a particle minimiser `ψ` is `√α v∗|ψ|²`, which
depends on `|ψ|²` only (Brooks–Seiringer Part I, §1, (1.2) and the opening of the paragraph headed
"Proof strategy of Theorem 1.1"; Brooks, §1, after (1.9)). A *centred representative* is a
minimising pair `(ψ, φ)` with `ψ ≥ 0` and `φ` radial; it is a datum, supplied when used, and neither
its existence nor its uniqueness is part of any definition. At `α = 1`, `φ_Pek` denotes the field of
a centred representative.

Recorded, not assumed: minimisers exist, and every minimising pair at `α = 1` is
`(e^(iθ)ψ_Pek(· − a), φ_Pek(· − a))` for one centred representative `(ψ_Pek, φ_Pek)`, some `a ∈ ℝ³`
and `θ ∈ ℝ` (Lieb's theorem, as restated with its citation in Brooks–Seiringer Part I, §1, and in
Brooks, §1, after (1.9)).

API, proved here:

- `(ψ, φ)` is a minimising pair exactly when `ψ` is a particle minimiser and `φ = √α v∗|ψ|²`, by
  completing the square (1.1); then `φ` is a field minimiser, real and nonnegative.
- `ψ` is a particle minimiser at coupling `1` exactly when `ψ_α(x) = α^(3/2)ψ(αx)` is one at
  coupling `α`, and the field of `ψ_α` is `x ↦ α^(5/2)φ(αx)` for the field `φ` of `ψ`, by the scaling
  of 1.1: `|ψ_α|²(y) = α³|ψ|²(αy)` and `v(x − z/α) = α²v(αx − z)` give
  `(v∗|ψ_α|²)(x) = α²(v∗|ψ|²)(αx)`, and the field at coupling `α` carries the further factor `√α`.

*Needs:* §1.1; CriticalDispersiveScattering §1.2; Mathlib `TemperedDistribution.MemSobolev`.

**Checks.**

- If `ψ` is a minimiser, so are `ψ(· − a)` and `e^(iθ)ψ` for `a ∈ ℝ³` and `θ ∈ ℝ`, since `𝒫_α`
  depends on `|ψ|²` and `∇ψ` only through translation-invariant integrals.
- `|ψ|` is a minimiser whenever `ψ` is: the diamagnetic inequality `|∇|ψ|| ≤ |∇ψ|`
  (CriticalDispersiveScattering §1.2) gives `‖∇|ψ|‖ ≤ ‖∇ψ‖`, and the interaction depends on `|ψ|²`
  only.
- Scaling: if `ψ₁` minimises at coupling `1`, then `ψ_α(x) = α^(3/2)ψ₁(αx)` minimises at coupling
  `α`, and `e_Pek(α) = α²e_Pek(1)`; for `α ≠ 1` the opposite dilation `α^(−3/2)ψ₁(x/α)` gives
  `α⁻²‖∇ψ₁‖² − D(|ψ₁|², |ψ₁|²)`, which is not `α²𝒫_1(ψ₁)`: stationarity of `λ ↦ 𝒫_1((ψ₁)_λ)` at
  `λ = 1` gives `D(|ψ₁|², |ψ₁|²) = 2‖∇ψ₁‖²`, so the difference is `(α − α⁻¹)²‖∇ψ₁‖² > 0`. At
  `α = 1` both dilations are the identity.
- Scaling of the pair: for `φ_α(x) = α^(5/2)φ(αx)`, `‖φ_α‖² = α²‖φ‖²` and
  `√α⟨φ_α, v∗|ψ_α|²⟩ = α²⟨φ, v∗|ψ|²⟩`, so `E_α(ψ_α, φ_α) = α²E_1(ψ, φ)` term by term; and
  `‖∇φ_α‖² = α⁴‖∇φ‖²`, so `m_LP(φ_α) = α⁴m_LP(φ)` for the functional `m_LP` of 2.4, the power of
  `α` in the Landau–Pekar formula (2.3, Checks). The power `α²φ(αx)` would give the field term
  `α‖φ‖²` and the gradient factor `α³`.
- The minimising field `√α v∗|ψ|²` is real and nonnegative, so a field minimiser is never a
  nonzero purely imaginary `φ`: for `φ = iχ`, `χ` real, `Re⟨φ, v∗|ψ|²⟩ = 0` and `E_α(ψ, iχ) ≥ E_α(ψ, 0)`.

### Examples

The dilations `λ^(3/2)ψ(λx)` of a normalised test function; the zero field; the fields
`√α v∗|ψ|²` of Gaussian `ψ`.

### Dependencies

1.1 uses QuantumFoundations §8.2, SchrodingerOperatorsAndSpectralTypes Layers 2 and 4, PDE Layer 1
and RieszPotentialTheory §1.2. 1.2 uses 1.1, and CriticalDispersiveScattering §1.2 in a Check.

## Layer 2: the Fröhlich Hamiltonian and the energy–momentum effective mass

### 2.1 The Fröhlich Hamiltonian

Work on `H = L²(ℝ³) ⊗ F ≅ L²(ℝ³; F)` (VonNeumannAlgebras Layer 2). For a kinetic coefficient
`κ > 0`, a field coefficient `ν > 0` and a coupling `γ ≥ 0`, and for `g ∈ L²(ℝ³)`, the *cut-off
operator* is

    H^g = κ(−Δ) ⊗ 1 + ν 1 ⊗ N − γ(a(g_x) + a†(g_x)),

where the last term is the decomposable operator `(IΨ)(x) = (a(g_x) + a†(g_x))Ψ(x)` with
`g_x = g(· − x)`. It is self-adjoint and bounded below on `D(−Δ ⊗ 1) ∩ D(1 ⊗ N)`, by Kato–Rellich
(SchrodingerOperatorsAndSpectralTypes §2.3), because
`‖IΨ‖ ≤ 2‖g‖‖(1 ⊗ (N + 1))^(1/2)Ψ‖` gives `I` relative bound `0`. Let `Q` be the form domain of
`−Δ ⊗ 1 + 1 ⊗ N` with its form norm, and `q_Λ` the quadratic form of `H^(v^Λ)` on `Q`. The
*Fröhlich form* with parameters `(κ, ν, γ)` is `q(Ψ) = lim_(Λ→∞) q_Λ(Ψ)` on `Q`, when the limit
exists for every `Ψ ∈ Q`; the *Fröhlich Hamiltonian* is the self-adjoint operator associated with
`q` by the representation theorem of OperatorTheory/UnboundedOperators §4.7, when `q` is closed and
bounded below on `Q` (Seiringer, §1.1 and §1.3; Brooks–Seiringer Part I, §1, after (1.1)). It is
defined through
the forms: the singular creator `a†(v_x)` is never applied as an operator. The three forms of the
papers are:

- the *standard form* `H_α`, with `(κ, ν, γ) = (1, 1, √α)`: `−Δ + N − √α(a(v_x) + a†(v_x))`
  (Seiringer, §1.1, (1.8)–(1.9));
- the *strong-coupling form* `h_α`, for `α > 0`, with `(κ, ν, γ) = (1, α⁻², α⁻¹)`:
  `−Δ + α⁻²dΓ(1) − a_α†(v_x) − a_α(v_x)` (Brooks–Seiringer Part I, §1, (1.1); Brooks, §1, (1.2));
- the *Feynman form* `H_α^F`, with `(κ, ν, γ) = (1/2, 1, √α)`: kinetic energy `−Δ/2`
  (Dybalski–Spohn, §1, (1.1), whose coupling term has the opposite sign, which the unitary `Γ(−1)`
  removes).

Recorded, not assumed: for all `(κ, ν, γ)` the limit exists on `Q`, and `q` is closed and bounded
below with `(1 + ε)q₀ + C_ε ≥ q ≥ (1 − ε)q₀ − C_ε` for the free form `q₀` (`γ = 0`) and every
`ε > 0` (Lieb–Yamazaki, as given for the standard form in Seiringer, §1.3, (1.20)–(1.25) and the
remark after (1.26); every `(κ, ν, γ)` reduces to the standard form by the scaling law below and
multiplication by `ν`); the operator domain is identified by the Gross transformation (Seiringer,
§1.4).

API, proved here:

- *Cut-off adjointness and domain bound.* For `g ∈ L²`, `a(g_x)` and `a†(g_x)` are mutually adjoint on
  the finite-particle vectors of `L²(ℝ³; F)`, and the bound on `I` above holds.
- *Translation invariance at cut-off.* `H^g` commutes with the joint translations of
  QuantumFoundations §8.5, so it commutes strongly with the total momentum.
- *Scaling.* With `U_λ` the unitary dilation of particle and field by `λ > 0`,
  `U_λ* H^(v^Λ)(κ, ν, γ) U_λ = H^(v^(Λ/λ))(λ²κ, ν, λ^(1/2)γ)`, from `v(λy) = λ⁻²v(y)`, the cut-off moving from
  `Λ` to `Λ/λ`; so
  `α⁻²H_α` is unitarily equivalent to `h_α` (`λ = α`; Seiringer, §1.2, (1.11)–(1.13)) and `H_α` to
  `H^F_(α/√2)` (`λ = 1/√2`), first at finite cut-off and then for the forms.
- *Classical replacement.* For `φ ∈ L²(ℝ³)` let `Ω_φ = e^(−α²‖φ‖²/2)⊕_n (n!)^(−1/2)(αφ)^(⊗n)`, so that
  `a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ`. For normalised `ψ ∈ H¹(ℝ³)` the cut-off strong-coupling form at
  `ψ ⊗ Ω_φ` is `E_Pek(ψ, φ)` of 1.1 with `v^Λ` in place of `v` (Brooks–Seiringer Part I, §1, after
  (1.1)).

*Needs:* §1.1; QuantumFoundations §§6.3, 6.4 and 8.5; OperatorTheory/UnboundedOperators §4.7;
SchrodingerOperatorsAndSpectralTypes §2.3; VonNeumannAlgebras Layer 2.

**Checks.**

- For an `L²` cut-off `v^Λ`, `a(v^Λ_x)` and `a†(v^Λ_x)` are adjoints on the finite-particle core:
  `⟨a†(f)Φ, Ψ⟩ = ⟨Φ, a(f)Ψ⟩` fibrewise (QuantumFoundations §6.4).
- On a product `ψ ⊗ Ω` the cut-off interaction has expectation `0`, since `a(f)Ω = 0`, and
  `NΩ = 0`; so the expectation of the cut-off `h_α` is `‖∇ψ‖²`.
- With the coupling set to zero the strong-coupling form is `−Δ ⊗ 1 + α⁻² 1 ⊗ N`, and its
  Lee–Low–Pines fibre (2.2) is `(p − P_f)² + α⁻²dΓ(1)`.
- `[a_α(f), a_α†(g)] = α⁻²[a(f), a†(g)] = α⁻²⟨f, g⟩`; replacing `a_α` by `αa` would give
  `α²⟨f, g⟩`.
- The scaling law on a product state: for normalised `ψ` and the coherent vector of `z ∈ L²`, the
  dilated pair `(λ^(3/2)ψ(λ·), λ^(3/2)z(λ·))` has kinetic energy `λ²‖∇ψ‖²`, the same number expectation,
  and interaction `λ^(1/2)` times that of `(ψ, z)` with the cut-off `Λ/λ`, because
  `v^Λ(u/λ) = λ²v^(Λ/λ)(u)`; at `γ = 0` and `λ = α` this is `α²(−Δ) + N = α²(−Δ + α⁻²N)`, the
  interaction-free part of `α²h_α`.

### 2.2 Lee–Low–Pines fibres and fibre energies

For `p ∈ ℝ³` and parameters `(κ, ν, γ)`, the *fibre operator* on `F` is

    H(p) = κ(p − P_f)² + νN − γ(a(v) + a†(v)),

where `P_f = dΓ(P)` is the field momentum of QuantumFoundations §8.5; at cut-off `v^Λ` it is
self-adjoint on `D(P_f²) ∩ D(N)` by Kato–Rellich, and for `v` itself it is the operator of the limit
`q_p` of the cut-off forms on the form domain of `P_f² + N`, by the same definition as in 2.1
(Brooks, §1, (1.14); Dybalski–Spohn, §1, (1.4)). The *fibre energy* is `E(p) = inf σ(H(p))` (Dybalski–Spohn,
(1.5)). In the strong-coupling form, `H(p) = (p − P_f)² + α⁻²dΓ(1) − a_α†(v) − a_α(v)`, the
Lee–Low–Pines fibre form at strong coupling, and its fibre energy is written `E_α(p)`.

API, proved here:

- *Fibre decomposition at cut-off.* The Lee–Low–Pines unitary of QuantumFoundations §8.5 carries the
  cut-off Hamiltonian `H^(v^Λ)` of 2.1 to the direct integral over `p` of the cut-off fibres, and the
  total momentum to multiplication by `p`; the computation uses `e^(ix·P_f)a(v_x)e^(−ix·P_f) = a(v)`
  and `e^(ix·P_f)(−i∇_x)e^(−ix·P_f) = −i∇_x − P_f`.
- *Rotation covariance.* `Γ(R)H(p)Γ(R)* = H(Rp)` for `R ∈ SO(3)`, because `v` is radial; so
  `E(Rp) = E(p)`.

Recorded, not assumed: the fibre energy is the bottom of the joint spectrum of the total momentum
and the Hamiltonian above `p`, `E(p) = inf{E : (p, E) ∈ σ(P_tot, H)}` (Brooks, §1, after (1.14);
Brooks–Seiringer Part II, §1), and `E(p) ≥ E(0)` (Dybalski–Spohn, (1.6), derived there from a Kato
inequality in the paragraph after (1.10); attributed to Gross in Sellke, §1).

*Needs:* §2.1; QuantumFoundations §§8.1 and 8.5; OperatorTheory/UnboundedOperators §2.5;
SchrodingerOperatorsAndSpectralTypes §2.3.

**Checks.**

- With the interaction removed, `H(p) = κ(p − P_f)² + νN`, and `E(p) = min(κ|p|², ν)`: the
  vacuum sector gives `κ|p|²`, and an `n`-phonon sector, `n ≥ 1`, has energies
  `κ|p − Σk_i|² + nν ≥ nν`, with infimum `ν` at `n = 1`, `k₁ = p`. In the strong-coupling form this
  is `min(|p|², α⁻²)`, the continuum threshold `α⁻²` of Brooks–Seiringer Part II, (1.1); a fibre
  energy `κ|p|²` for all `p` would miss the one-phonon threshold.
- `q_p[Ω] = κ|p|²`: `P_fΩ = 0`, `NΩ = 0`, and the cut-off interaction has vacuum expectation `0`
  for every `Λ`. For `γ > 0` this is a form value and not `⟨Ω, H(p)Ω⟩`, since `Ω` is not in the
  domain of `H(p)`: the unit one-phonon vector `f_R = v^R/‖v^R‖`, of bounded momentum support, has
  `q_p(f_R, Ω) = −γ⟨f_R, v^Λ⟩ = −γ‖v^R‖ = −γ√(2R/π)` for every cut-off `Λ ≥ R`, unbounded in `R`,
  while a vector of the domain would give `|⟨f_R, H(p)Ω⟩| ≤ ‖H(p)Ω‖`.
- `E(Rp) = E(p)` for every rotation `R`; at zero coupling, `min(κ|Rp|², ν) = min(κ|p|², ν)`.

### 2.3 The energy–momentum effective mass

For a Fröhlich Hamiltonian with parameters `(κ, ν, γ)`, the *energy–momentum effective mass*
`M_eff ∈ [0, ∞]` is the effective mass, in the sense of QuantumFoundations §8.6, of its fibre energy
`p ↦ E(p)` of 2.2:

    M_eff = lim_(p→0) |p|²/(2(E(p) − E(0))),

when `E(p) > E(0)` for small `p ≠ 0` and the limit exists (Brooks–Seiringer Part II, §1, the
definition before Corollary 1.2; Brooks, §1, (1.6); Sellke, §1, (1.1)). For the strong-coupling form,
defined for `α > 0` only, it is written `m_eff(α)` (Brooks's notation) or `M_eff(α)`
(Brooks–Seiringer's), and for the Feynman form `M_eff^F(α)`.

API, proved here:

- *Unit independence.* The standard and strong-coupling forms have the same effective mass at every
  `α > 0`: the scaling law of 2.1 gives `E^(std)_α(p) = α² E_α(p/α)`, so the two quotients agree at
  `p` and `p/α`.
- *Feynman form.* `M_eff` of `H_α` is `½M_eff^F(α/√2)`: the dilation `λ = 1/√2` of 2.1 gives
  `E_α^(std)(p) = E^F_(α/√2)(√2 p)`.

*Needs:* §2.2; QuantumFoundations §8.6.

**Checks.**

- At zero coupling `γ = 0`, `E(p) = min(κ|p|², ν)` (2.2), so `M_eff = 1/(2κ)`: `1/2` for the
  standard form `H_0`, `1` for the Feynman form `H^F_0`, the bare masses of the Conventions. The
  strong-coupling form has `γ = α⁻¹` and no zero-coupling case: removing its interaction at a fixed
  `α > 0` gives the parameters `(1, α⁻², 0)`, again with `M_eff = 1/2`, an operator that is not
  `h_α`.
- The Feynman relation holds at zero coupling, where both forms are defined:
  `M_eff(H_0) = 1/2 = ½·M_eff^F(0)`, while a relation without the factor `½` would give `1`.
- Recorded (Brooks, Theorem 1.1, with the upper bound of Brooks–Seiringer Part II, Corollary 1.2):
  `α⁻⁴m_eff(α) → m_LP` as `α → ∞`, with `m_LP` of 2.4.

### 2.4 The Landau–Pekar mass constant

For `φ ∈ H¹(ℝ³)` put `m_LP(φ) = (2/3)‖∇φ‖²`. The *Landau–Pekar mass constant* is
`m_LP = m_LP(φ_Pek) = (2/3)∫_(ℝ³)|∇φ_Pek|²` for the field `φ_Pek` of a centred representative at
coupling `1` (1.2), in the strong-coupling normalisation of the field and the coupling, the
normalisation of 1.1 and 2.1 (Brooks–Seiringer Part II, §1, the definition of `m` before Theorem
1.1, whose displayed Pekar potential `−2(−Δ)^(−1/2)Re φ` is to be read as `−2v∗Re φ`, as in Part I,
(1.2), and in Brooks, (1.5): since `v∗ = 2√π(−Δ)^(−1/2)`, the displayed potential defines another
functional; Brooks, §1, after (1.9)). A radial representative is used when one is supplied; its
existence and uniqueness are not part of the definition. By the recorded Lieb theorem of 1.2 and the
first two Checks, the value does not depend on the minimiser chosen.

*Needs:* §§1.1–1.2 and §2.3; PDE Layer 1; Mathlib `MeasureTheory.integral_fun_norm_addHaar`.

**Checks.**

- Translations of `φ` leave `m_LP(φ)` unchanged.
- Rotations of `φ` leave `m_LP(φ)` unchanged, since `|∇(φ∘R)| = |∇φ|∘R` for `R ∈ O(3)`.
- For radial `φ(x) = f(|x|)` in `H¹`, `m_LP(φ) = (2/3)·4π∫₀^∞r²|f′(r)|²dr = (8π/3)∫₀^∞r²|f′(r)|²dr`,
  whenever the radial derivative formula applies.
- For normalised `ψ ∈ H¹`, `‖∇(v∗|ψ|²)‖² = 4π‖ψ‖₄⁴`, because `−Δ(v∗v∗ρ) = −Δ(|·|⁻¹∗ρ) = 4πρ`; so
  the field of a particle minimiser at coupling `α` has `m_LP(√α v∗|ψ|²) = (8πα/3)‖ψ‖₄⁴`. With the
  kernel of `(−Δ)^(−1/2)` in place of `v` the value would be `(2α/3)‖ψ‖₄⁴`, smaller by `4π`.

### Examples

The interaction-free Hamiltonians `κ(−Δ) + νN` and their fibres; product states `ψ ⊗ Ω` and
`ψ ⊗ Ω_φ`; the three forms `H_α`, `h_α`, `H^F_α` related by dilations.

### Dependencies

2.1 uses 1.1 for the classical replacement. It also uses QuantumFoundations §§6.3, 6.4 and 8.5,
OperatorTheory/UnboundedOperators §4.7, SchrodingerOperatorsAndSpectralTypes §2.3 and
VonNeumannAlgebras Layer 2. 2.2 uses 2.1. It also uses QuantumFoundations §§8.1 and 8.5,
OperatorTheory/UnboundedOperators §2.5 and SchrodingerOperatorsAndSpectralTypes §2.3. 2.3 uses 2.2
and QuantumFoundations §8.6. 2.4 uses 1.1, 1.2 and 2.3, and PDE Layer 1.

## Layer 3: polaron path measures and the diffusive effective mass

### 3.1 The retarded Coulomb interaction

For `T > 0` and a continuous path `B : [0, T] → ℝ³` define

    I_T(B) = ∫₀ᵀ∫₀ᵀ e^(−|t−s|)|B_t − B_s|⁻¹ ds dt ∈ [0, ∞],

the Coulomb potential integrated against the exponentially retarded kernel over both time orders,
with no factor `1/2`, as a nonnegative extended (`lintegral`) integral in which `|0|⁻¹ = ∞`
(Sellke, §1, (1.2)).

API, proved here:

- `I_T` is lower semicontinuous on `C([0, T]; ℝ³)` with the uniform topology, by Fatou's lemma, hence
  Borel measurable.
- `I_T(B)` depends only on the increments of `B`, and `I_T(OB + a) = I_T(B)` for `O ∈ O(3)` and
  `a ∈ ℝ³`.
- `∫∫_(0≤s<t≤T) e^(−(t−s))|B_t − B_s|⁻¹ ds dt = I_T(B)/2`, since the integrand is symmetric in
  `(s, t)` and the diagonal has measure zero.

*Needs:* StochasticCalculus §1.2; Mathlib `MeasureTheory.lintegral`; Tau Ceti
`TauCeti.Probability.IsBrownian`.

Lean: `retardedCoulomb` is `I_T(B)` for a path `B` defined on `[0, ∞)`, its values on `[0, T]`
entering an extended double integral, with `|0|⁻¹ = ∞`.

**Checks.**

- For every Lipschitz path, `I_T(B) = ∞`: if `|B_t − B_s| ≤ L|t − s|`, the integrand is at least
  `e^(−T)/(L|t − s|)`, which is not integrable near the diagonal; in particular `B_t = vt` and the
  constant paths give `∞`. So `I_T` is finite only on paths rougher than Lipschitz.
- Under Wiener measure, `E|B_t − B_s|⁻¹ = √(2/(π|t − s|))` in `ℝ³` (`|B_t − B_s|/√|t − s|` has the
  chi law with three degrees of freedom, whose inverse mean is `√(2/π)`), so
  `E I_T = 2∫₀ᵀ∫₀ᵗe^(−r)√(2/(πr))drdt ≤ 2·√(2/π)·Γ(1/2)·T = 2√2·T < ∞`.
- `I_T` is unchanged by `B ↦ OB + a`, `O ∈ O(3)`, while the scaling `B ↦ cB`, `c > 0`, divides it
  by `c`.

### 3.2 The Fröhlich polaron path measure

Let `W_T` be three-dimensional Wiener measure on `C₀([0, T]; ℝ³)` (StochasticCalculus §1.2). For
`α ≥ 0` and `T > 0` the *partition function* is `Z_(α,T) = ∫exp(αI_T)dW_T ∈ [1, ∞]`, and the
*Fröhlich polaron path measure* is the tilt

    dP̂_(α,T) = Z_(α,T)⁻¹ exp(αI_T) dW_T,

Mathlib's `MeasureTheory.Measure.tilted` of `W_T` by the real function `α·(I_T).toReal`, which
equals `αI_T` `W_T`-almost surely because `E_(W_T)I_T ≤ 2√2T < ∞` (3.1, Checks); `tilted` is the
zero measure when `exp(α·(I_T).toReal)` is not integrable, and it is the displayed measure once
`Z_(α,T) < ∞` (Sellke, §1, (1.2)). The tilt by `exp(α∫∫_(s<t)e^(−(t−s))|B_t − B_s|⁻¹dsdt)` is
`P̂_(α/2,T)`, by 3.1.

Prove the exponential integrability of the retarded Coulomb interaction: `Z_(α,T) < ∞` for every
`α ≥ 0` and `T > 0`, so that `P̂_(α,T)` is a probability measure (Bley–Thomas, Theorem 2.2, with
`d = 3`, `θ = 1` and the nonincreasing coupling `f(r) = 2αe^(−r)`; Sellke, §1, after (1.2)). Route:
Bley–Thomas's bound on the moment generating function of the double integral (Bley–Thomas,
§§4.1–4.2), applied to regularised interactions. For `ε > 0` let `I_T^ε` be `I_T` with the kernel
`(|x|² + ε²)^(−1/2)` in place of `|x|⁻¹`. This kernel is smooth and bounded with bounded
derivatives, so `A_ε = αI_T^ε` lies in `𝔻¹,²`, with its derivative taken through the double
integral: Riemann sums of the double integral are smooth cylinder functionals converging to `A_ε`
in the graph norm, and the derivative is closed (WienerChaosAndMalliavinCalculus §4.2; Bley–Thomas,
Appendix A.1, which regularises the action in the same way). The Clark–Ocone formula for the
three-dimensional Brownian motion, WienerChaosAndMalliavinCalculus §7.4, writes `A_ε` as
`E A_ε + ∫₀ᵀρ_t·dB_t` with `ρ_t = E[D_tA_ε | 𝓕_t]`; Hölder's inequality and the bound
`E exp(∫pρ·dB − (p²/2)∫|ρ_t|²dt) ≤ 1` for the nonnegative exponential supermartingale
(StochasticCalculus §5.4) give, for `p > 1`,
`E e^(A_ε) ≤ e^(E A_ε)(E exp((p²/(2(p − 1)))∫₀ᵀ|ρ_t|²dt))^(1 − 1/p)` (Bley–Thomas, Lemma 4.1); and
the heat-kernel convolution estimate of Bley–Thomas, Lemma 4.2, bounds `∫₀ᵀ|ρ_t|²dt` so that the
last expectation is finite. Neither bound depends on `ε`: `E A_ε ≤ αE I_T ≤ 2√2αT` (3.1, Checks),
and at `θ = 1`, `d = 3` the estimate of Lemma 4.2 on the time-integrated heat-kernel average of
`∇|·|⁻¹` at a point does not depend on the point, while `(|x|² + ε²)^(−1/2)` is the convolution of
`|x|⁻¹` with the radial probability density `(3ε²/(4π))(|x|² + ε²)^(−5/2)`, so the same estimate
holds for its gradient. As `ε ↓ 0`, `I_T^ε ↑ I_T` pathwise, and monotone convergence gives
`Z_(α,T) = lim_(ε↓0) E e^(A_ε) < ∞`. No membership of `I_T` itself in `𝔻¹,²` is used.

API, proved here:

- `Z_(α,T)` is nondecreasing in `α`, and `Z_(0,T) = 1`.
- `P̂_(α,T)` is invariant under `B ↦ OB` for `O ∈ O(3)`, because `W_T` is (StochasticCalculus §1.4)
  and `I_T` is (3.1).

*Needs:* §3.1; StochasticCalculus §§1.2, 1.4 and 5.4; WienerChaosAndMalliavinCalculus §§4.2 and
7.4; Mathlib `MeasureTheory.Measure.tilted`; Tau Ceti `TauCeti.Probability.IsBrownian`.

Lean: `integrable_exp_retardedCoulomb` states the exponential integrability for every Brownian
motion `W` in `ℝ³` under a probability measure `P`, Tau Ceti's `TauCeti.Probability.IsBrownian`,
whose path law on `[0, T]` is `W_T`: for `α ≥ 0` and `T > 0`, `I_T` of the paths of `W` is almost
surely finite and `exp(αI_T)` is `P`-integrable.

**Checks.**

- `α = 0` gives `P̂_(0,T) = W_T`.
- `Z_(α,T) ≥ 1`, since `I_T ≥ 0` and `α ≥ 0`.
- `P̂_(α,T)` is invariant under rotations and reflections of `ℝ³`.
- `Z_(α,T) ≥ exp(α E_(W_T)I_T)` by Jensen's inequality, and `E_(W_T)I_T ≤ 2√2T` (3.1), so the
  Jensen bound is finite and is not the finiteness statement.

### 3.3 The effective diffusion coefficient

Let `d ≥ 1` and `(Q_T)_(T>0)` a family of probability measures, `Q_T` on `C([0, T]; ℝ^d)`, with
`E_(Q_T)|B_T|² < ∞`. Its *effective diffusion coefficient* is

    σ² = lim_(T→∞) (dT)⁻¹ E_(Q_T)|B_T|²,

when the limit exists (Sellke, §1, (1.3)). It belongs to the family, not to one process: the measure
changes with `T`. For families of paths started at `0` it is `lim (dT)⁻¹E_(Q_T)|B_T − B₀|²`.

*Needs:* Mathlib `MeasureTheory.integral`.

The Checks below use §3.2 (the polaron family at `α = 0`), StochasticCalculus §1.2 (Wiener
measure) and StochasticCalculus §1.4 (scaling and the Brownian bridge); the definition uses none of
them.

**Checks.**

- Brownian motion (`Q_T = W_T` for every `T`) has `E|B_T|² = dT`, so `σ² = 1`; so does the polaron
  family `P̂_(0,T)`.
- If `Q_T` is the law of `√c` times Brownian motion, `σ² = c`.
- If `Q_T` is the Brownian bridge from `0` to `0` on `[0, T]` (StochasticCalculus §1.4; in each
  coordinate, Tau Ceti's real-valued `TauCeti.brownianBridge`), then `B_T = 0` and `σ² = 0`,
  although each `Q_T` is locally as rough as Brownian motion: the notion depends on the family, not
  on local path properties.

### 3.4 The effective mass of the Fröhlich polaron

For `α ≥ 0` let `Q_(α,T)` be three-dimensional Brownian motion on `[0, T]` reweighted by
`exp(α∫∫_(0≤s<t≤T)e^(−(t−s))|X_t − X_s|⁻¹dsdt)` and normalised, that is `P̂_(α/2,T)` of 3.2, and let

    σ²(α) = lim_(T→∞) (3T)⁻¹ E_(Q_(α,T))|X_T − X₀|²

be its effective diffusion coefficient (3.3), when the limit exists; free Brownian motion has
`σ² = 1`. The *effective mass of the Fröhlich polaron* is `m_eff(α) = 1/σ²(α) ∈ [0, ∞]`, with
`1/0 = ∞` and `1/∞ = 0` (Sellke, §1, (1.3); Dybalski–Spohn, §1, (1.8) and §2, (2.5)–(2.7)).
This function is not the strong-coupling effective mass that 2.3 also writes `m_eff(α)` in Brooks's
notation, which is defined for `α > 0` only: by the unit relations of 2.3 that one is
`½M_eff^F(α/√2)`, the effective mass of the standard form `H_α`, whose value at `α = 0` is `1/2`
(2.3, Checks) where the function here is `1`, and the recorded limit `α⁻⁴m_eff(α) → m_LP` of 2.3 is
about it. Granted Spohn's theorem below, the function here is `M_eff^F(α)`, which for `α > 0` is
`2·m_eff(√2·α)` in terms of the strong-coupling mass of 2.3.

Recorded, not assumed: the energy–momentum definition, `E(P) = E(0) + |P|²/(2m_eff(α)) + o(|P|²)`
for the fibre energies of the Feynman form `H^F_α` of 2.1 and 2.2, that is `m_eff(α) = M_eff^F(α)`
of 2.3, agrees with this one; this is Spohn's theorem (Spohn 1987, as restated in Dybalski–Spohn,
§1, (1.8), and in Sellke, §1, which notes that it rests on a functional central limit theorem for
the path measures with convergence of second moments). The pairing of `H^F_α` with the tilt by
`α∫∫_(s<t)` is Dybalski–Spohn's: their Feynman–Kac formula (2.5) with the Fröhlich kernel (2.7)
weights the path by `exp((α/2)∫∫e^(−|s−s′|)|q(s) − q(s′)|⁻¹dsds′)`.

*Needs:* §§2.1–2.3 and §§3.2–3.3; StochasticCalculus §1.2.

**Checks.**

- At `α = 0` the path measure is Brownian motion with `E|X_T − X₀|² = 3T`, so `σ² = 1` and
  `m_eff = 1`.
- At `α = 0` the fibre energy of `H^F_0` is `E₀(P) = min(|P|²/2, 1)`, which is `|P|²/2` for
  `|P| ≤ √2`, so the energy–momentum definition also gives `m_eff = 1`; for the standard form `H_0`
  it would give `1/2`, which is why the pairing matters.
- The reweighting depends only on increments, so the law of `X_T − X₀` does not depend on `X₀`.
- Sellke's measure `P̂_(α,T)` of 3.2 is `Q_(2α,T)`: its effective mass at `α` is `m_eff(2α)`.

### Examples

Brownian motion, scaled Brownian motion and Brownian bridges as families; linear and constant paths
as paths with infinite retarded interaction.

### Dependencies

3.1 uses StochasticCalculus §1.2. 3.2 uses 3.1, StochasticCalculus §§1.2, 1.4 and 5.4 and
WienerChaosAndMalliavinCalculus §§4.2 and 7.4. 3.3 uses only Mathlib. 3.4 uses 2.1, 2.2,
2.3, 3.2 and 3.3, and StochasticCalculus §1.2.

## Layer 4: conformal nets on the circle

### 4.1 Intervals, the Möbius group and positive energy

Let `𝓘` be the set of nonempty, non-dense open arcs `I ⊂ S¹`, and `I′` the interior of `S¹ ∖ I`,
again in `𝓘`. `Diff₊(S¹)` is the orientation-preserving diffeomorphism group of the circle with its
topological group structure (GeometricTopology §3.1). `Möb ⊂ Diff₊(S¹)` is the subgroup of maps
`z ↦ (αz + β)/(β̄z + ᾱ)` with `|α|² − |β|² = 1`, the boundary action of the automorphisms of the
unit disc, isomorphic to `PSU(1, 1) ≅ PSL(2, ℝ)` (BallQuotientsAndComplexHyperbolicLattices §1.6);
it contains the rotations `r(t)`. For `I ∈ 𝓘`, `Diff_I(S¹)` is the subgroup of diffeomorphisms that
fix `I′` pointwise (Gui, §2.1; Carpi–Kawahigashi–Longo–Weiner, §3.1). A *strongly continuous
projective unitary representation* of `Diff₊(S¹)` on `H` is a continuous homomorphism into `U(H)/𝕋`
with the quotient of the strong topology (QuantumFoundations §7.2). A strongly continuous unitary
representation `U` of `Möb` has *positive energy* when the generator `L₀` of
`t ↦ U(r(t)) = e^(itL₀)` is a positive operator (Carpi–Kawahigashi–Longo–Weiner, §3.2).

API, proved here:

- `Möb` acts transitively on `𝓘`, and simply transitively on positively oriented triples of distinct
  points of `S¹`; `gI′ = (gI)′` for `g ∈ Möb`.
- `U(r(2π)) = 1` forces `σ(L₀) ⊆ ℤ`.

*Needs:* GeometricTopology §3.1; BallQuotientsAndComplexHyperbolicLattices §1.6; QuantumFoundations
§7.2; Mathlib `Circle`.

**Checks.**

- The rotation `r(π)` maps the upper half-circle to the lower one, which is its `′`.
- The trivial representation has positive energy, with `L₀ = 0`; the representation of the rotations
  on `L²(S¹)` by `f ↦ f∘r(−t)` sends `zⁿ` to `e^(−int)zⁿ`, so `L₀zⁿ = −nzⁿ` and it does not have
  positive energy, while `f ↦ f∘r(t)` restricted to the Hardy space does.
- The reflection `z ↦ z̄` maps `𝓘` to itself and the upper half-circle to the lower one, but it
  reverses orientation and lies neither in `Möb` nor in `Diff₊(S¹)`: it carries the positively
  oriented triple `(1, i, −1)` to the negatively oriented `(1, −i, −1)`.

### 4.2 Möbius covariant nets and conformal nets

A *Möbius covariant net* on `S¹` assigns to every `I ∈ 𝓘` a von Neumann algebra `A(I)` on a fixed
separable Hilbert space `H₀` such that: `A(I₁) ⊆ A(I₂)` for `I₁ ⊆ I₂` (isotony); `A(I₁)` and `A(I₂)`
commute when `I₁ ∩ I₂ = ∅` (locality); there is a strongly continuous unitary representation `U` of
`Möb` with `U(g)A(I)U(g)* = A(gI)` (covariance); `U` has positive energy; and there is a unit
vector `Ω`, invariant under `U`, unique up to a phase with this property, and cyclic for the von
Neumann algebra generated by all the `A(I)`. A *diffeomorphism-covariant conformal net*, or
*conformal net*, is a Möbius covariant net with a strongly continuous projective unitary
representation of `Diff₊(S¹)` that extends `U`, satisfies `U(g)A(I)U(g)* = A(gI)` for every `g`, and
has `U(g) ∈ A(I)` for `g ∈ Diff_I(S¹)`; the vacuum is the vector invariant under the unitary
representation of `Möb` (Gui, §2.1 (a)–(e); Carpi–Kawahigashi–Longo–Weiner, §1 for the axioms and
§3.3 for their consequences; Kawahigashi, §3.1). For a projective representation the conditions
are on any representing unitary, which differ by phases.

Recorded, not assumed: additivity, Haag duality `A(I)′ = A(I′)`, the Reeh–Schlieder property, and
the dichotomy that every `A(I)` is a type III₁ factor or every `A(I)` is `ℂ1` (Gui, §2.1 (1)–(4);
Carpi–Kawahigashi–Longo–Weiner, §3.3 (1)–(7)).

API, proved here:

- *Equivalence.* An isomorphism of nets is a unitary `H₀ → H₀′` carrying `Ω` to `Ω′` and each `A(I)`
  onto `A′(I)`.
- *The trivial net.* `A(I) = ℂ1` on `H₀ = ℂ`, with `U ≡ 1` and `Ω = 1`.
- *Comparison.* The Haag–Kastler nets of RelativisticQuantumFieldTheory §4.2 are indexed by bounded
  regions of Minkowski space with Poincaré covariance; the nets here are indexed by arcs of the
  circle with Möbius or diffeomorphism covariance, and neither notion contains the other.

*Needs:* §4.1; VonNeumannAlgebras Layers 1 and 4; QuantumFoundations §7.2; Mathlib
`VonNeumannAlgebra`.

**Checks.**

- The trivial net, with `U ≡ 1`, is a conformal net: locality and isotony are trivial, `L₀ = 0`, and
  every unit vector of `ℂ` is the vacuum up to a phase.
- `Ω` is fixed by every rotation, so `L₀Ω = 0`.
- `Möb` acts transitively on `𝓘` (4.1), so all the `A(I)` are spatially isomorphic, by unitaries
  `U(g)`.
- Uniqueness of the vacuum is not automatic: for a conformal net `A`, the net
  `I ↦ A(I) ⊕ A(I) = {x ⊕ y}` on `H₀ ⊕ H₀` with `U ⊕ U` satisfies every other condition, with the
  cyclic invariant vector `(Ω, Ω)/√2`, and its invariant vectors span the two-dimensional space of
  `(Ω, 0)` and `(0, Ω)`.

### 4.3 Tensor products of nets

For Möbius covariant nets `A` on `H_A` and `B` on `H_B`, the *tensor product net* is
`(A ⊗ B)(I) = A(I) ⊗̄ B(I)` on `H_A ⊗ H_B`, with `U_A ⊗ U_B` and `Ω_A ⊗ Ω_B`
(Carpi–Kawahigashi–Longo–Weiner, §3.3, (36)–(38)). Here `M ⊗̄ N` is the spatial tensor product,
the von Neumann algebra generated by the `x ⊗ 1` and `1 ⊗ y` (VonNeumannAlgebras Layer 2), which
is Tau Ceti's `VonNeumannAlgebra.spatialTensor`.

API, proved here:

- *`A ⊗ B` is a Möbius covariant net, and a conformal net when `A` and `B` are*
  (Carpi–Kawahigashi–Longo–Weiner, §3.3, after (38)). Isotony, locality, covariance and positive
  energy (`L₀ = L₀^A ⊗ 1 + 1 ⊗ L₀^B`) hold factor by factor, and `Ω_A ⊗ Ω_B` is invariant and
  cyclic, since `(A ⊗ B)(I)` contains `A(I) ⊗ 1` and `1 ⊗ B(I)`. Uniqueness of the vacuum: identify
  an invariant vector `ξ` with a Hilbert–Schmidt operator `T` from the conjugate space `H̄_B` to
  `H_A` (VonNeumannAlgebras Layer 4), so that `U_A(g)T = TŪ_B(g)` for `g ∈ Möb`. Then `T*T` is
  compact and commutes with `Ū_B`, so its eigenspaces for nonzero eigenvalues are
  finite-dimensional invariant subspaces, and `Möb` acts trivially on each: in a finite-dimensional
  unitary representation of `Möb ≅ PSL(2, ℝ)` (4.1), the images of `τ(s) = [[1, s], [0, 1]]` act by
  `e^(isP)` with `P` Hermitian, and `δ(t)τ(s)δ(t)⁻¹ = τ(e^t s)` for `δ(t) = diag(e^(t/2), e^(−t/2))`
  makes `P` unitarily equivalent to `e^tP` for every `t`, so `P = 0`; the same holds for the
  transposes `τ(s)ᵀ`, and the two families generate `PSL(2, ℝ)`. By uniqueness of the vacuum of `B`
  the range of `T*T` lies in `ℂΩ̄_B`, so `T` has rank at most one, and `TΩ̄_B`, invariant under
  `U_A`, lies in `ℂΩ_A`; hence `ξ ∈ ℂ(Ω_A ⊗ Ω_B)`. For conformal nets, `g ↦ U_A(g) ⊗ U_B(g)` is a
  projective representation of `Diff₊(S¹)` that extends `U_A ⊗ U_B`, well defined because phases
  multiply, continuous because the tensor product of unitaries is jointly strongly continuous, and
  with `U_A(g) ⊗ U_B(g) ∈ A(I) ⊗̄ B(I)` for `g ∈ Diff_I(S¹)`.
- `((A ⊗ B)(I))′ = A(I)′ ⊗̄ B(I)′`, by the commutation theorem (VonNeumannAlgebras §11.3).
- For `E = I₁ ∪ I₃` with `I₁, I₃ ∈ 𝓘` of disjoint closures, `(A ⊗ B)(E) = A(E) ⊗̄ B(E)`, where
  `A(E) = A(I₁) ∨ A(I₃)`: the left side contains `A(I_j) ⊗ 1` and `1 ⊗ B(I_j)`.

*Needs:* §§4.1 and 4.2; VonNeumannAlgebras Layers 2 and 4; VonNeumannAlgebras §11.3; Tau Ceti
`VonNeumannAlgebra.spatialTensor`.

**Checks.**

- `A ⊗ (trivial net) ≅ A`, by `H_A ⊗ ℂ ≅ H_A`.
- `((A ⊗ B)(I))′ = A(I)′ ⊗̄ B(I)′`; for the trivial `B` this is `A(I)′`.

### 4.4 Representations of a conformal net

A *representation* of a conformal net `A` is a family `π = (π_I)_(I∈𝓘)` of normal unital
*-representations `π_I` of `A(I)` on one separable Hilbert space `H_π`, with `π_(I₂)|A(I₁) = π_(I₁)`
for `I₁ ⊆ I₂`. A morphism `π → π′` is a bounded operator `T : H_π → H_π′` with `Tπ_I(x) = π′_I(x)T`
for all `I` and `x ∈ A(I)`. The *vacuum representation* is the identity family on `H₀`. `π` is
*irreducible* when `H_π ≠ 0` and its self-intertwiners are the scalars (Gui, §2.1; Kawahigashi,
§3.2). The *zero representation*, on `H_π = 0`, is a representation whose self-intertwiners
`B(0) = {0} = ℂ1` are the scalars; it is not irreducible.

Recorded, not assumed: every representation is covariant for the central extension of the universal
cover of `Diff₊(S¹)` of Gui, §2.1, (2.1)–(2.4) (Gui, §2.1, citing Henriques).

*Needs:* §4.2; VonNeumannAlgebras Layer 4.

**Checks.**

- The vacuum representation and finite direct sums of representations are representations.
- For a unitary `W : H_π → K`, `(Wπ_I(·)W*)_I` is a representation isomorphic to `π`.
- The self-intertwiners of `π` form the von Neumann algebra `⋂_I π_I(A(I))′`, and `π` with
  `H_π ≠ 0` is irreducible exactly when this algebra is `ℂ1`; for the vacuum representation of a
  conformal net it is `⋂_I A(I)′ = (⋁_I A(I))′ = ℂ1`. `Diff₊(S¹)` is generated by the `Diff_I(S¹)`
  (Carpi–Kawahigashi–Longo–Weiner, §3.1, after Remark 3.1), so the axiom `U(g) ∈ A(I)` of 4.2
  puts a representing unitary of each `U(g)`, `g ∈ Möb`, in `⋁_I A(I)`; an element `X` of the
  commutant then commutes with `U(Möb)`, `XΩ` is invariant and equals `cΩ` by uniqueness of the
  vacuum, and `X = c` because `Ω`, cyclic for `⋁_I A(I)`, separates its commutant.

### 4.5 The minimal index of an inclusion of factors

Let `N ⊆ M` be a unital inclusion of factors of any type on a Hilbert space. For a faithful normal
conditional expectation `E : M → N` the *index* is `Ind(E) = E⁻¹(1) ∈ [1, ∞]`, with `E⁻¹` the
inverse operator-valued weight of Subfactors §2.5, whose construction does not use a trace or the
II₁ hypothesis of that roadmap's Conventions. The *minimal index* is

    [M : N]_min = inf_E Ind(E) ∈ [1, ∞],

over the faithful normal conditional expectations `E : M → N`, with `[M : N]_min = ∞` when there is
none (Kawahigashi, §2.4, for factors of type III; Subfactors §2.5 for II₁ factors). The name is
also that of Kawahigashi–Longo–Müger, §2, who define the index of an expectation through the best
Pimsner–Popa constant instead; on `ℂ ⊂ M_n(ℂ)` with the normalised trace that constant is `1/n`,
tested on a rank-one projection, so their index is `n` where Kosaki's is `n²` (first Check below).
The two indices agree when `N` is an infinite factor and `M` acts on a separable Hilbert space: then
for every faithful normal `E` the best constant `λ` with `E(x) ≥ λx` on `M₊` is `Ind(E)⁻¹`, with
`λ = 0` exactly when `Ind(E) = ∞`, so the two minimal indices agree as well (Baillet–Denizeau–Havet,
Remarque 3.8 and Propositions 3.22 and 3.28; their index is Kosaki's on factors, by Remarque 3.8).
This section states the minimal index for factors of every type because Subfactors §2.5 defines it
for inclusions of II₁ factors, while the μ-index and the statistical dimension are minimal indices
of inclusions of type III factors.

API, proved here:

- *Trivial inclusion.* `[M : M]_min = 1`, attained by the identity.
- *Agreement.* For II₁ factors `[M : N]_min` is the minimal index of Subfactors §2.5.
- *Irreducible inclusions.* If `N′ ∩ M = ℂ1` there is at most one normal conditional expectation
  of `M` onto `N` (Kawahigashi, §2.4); when there is one, it is faithful, because its support
  projection lies in `N′ ∩ M`, and the minimal index is its index.

Tensor products of expectations are taken from Subfactors §2.7: for faithful normal conditional
expectations `E_i : M_i → N_i` between factors, `E₁ ⊗ E₂` is a faithful normal conditional
expectation of `M₁ ⊗̄ M₂` onto `N₁ ⊗̄ N₂`, with `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹`, so that
`Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)`, a product of scalars because the `M_i` and `N_i` are factors.

*Needs:* Subfactors §§2.5 and 2.7; VonNeumannAlgebras §§11.2 and 11.4.

**Checks.**

- `ℂ ⊂ M_n(ℂ)` on `ℂⁿ` has minimal index `n²`, attained at the normalised trace; `Tr(h·)` with
  `h = diag(1/5, 4/5)` has index `Tr(h⁻¹) = 25/4 > 4` (Subfactors §2.5, Checks).
- For a factor `N`, `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)` has minimal index `n²`. Every conditional expectation
  `E` onto `N ⊗ 1` is `id ⊗ ω` for a state `ω` of `M_n(ℂ)`: by bimodularity `E(1 ⊗ m)` commutes
  with `N ⊗ 1`, so it lies in the centre of `N ⊗ 1` and is a scalar `ω(m)`. For faithful
  `ω = Tr(h·)` the tensor law gives `Ind(id ⊗ ω) = Ind(id)·Tr(h⁻¹) = Tr(h⁻¹) ≥ n²`, by the first
  Check, with equality at `ω = tr`.
- For II₁ factors with the trace-preserving expectation `E_N`, `Ind(E_N) = [M : N]`, and the minimal
  index can be smaller: the diagonal corner inclusion with parameter `t ≠ 1/2` of Subfactors §2.5,
  Checks, has `[M : N] = (t(1 − t))⁻¹ > 4` and minimal index `4`.

### 4.6 Localised endomorphisms, statistical dimension and the representation category

`Rep(A)` is the C*-category of representations of 4.4 and their morphisms
(CategoricalOperatorAlgebras §CA1a). For `I₀ ∈ 𝓘`, a representation `π` with `H_π = H₀` is
*localised in `I₀`* when `π_(I₀′) = id`. When moreover `ρ = π_(I₀)` maps `A(I₀)` into itself, which
the recorded Haag duality and additivity of 4.2 give for every conformal net, `ρ` is the *localised
endomorphism* of `π` (Kawahigashi, §3.2). For a net whose
local algebras are type III factors every representation on a nonzero Hilbert space is unitarily
equivalent to one localised in any given `I₀` (Kawahigashi, §3.2, recorded); the zero
representation is equivalent to none, since `H₀` contains the unit vector `Ω`. The *statistical
dimension* of such a `π` is

    d(π) = [A(I₀) : ρ(A(I₀))]_min^(1/2) ∈ [1, ∞],

by 4.5 (Kawahigashi, §2.7 and §3.2); two localised representatives in `I₀` differ by `Ad(u)`, `u` a
unitary of `A(I₀)`, and have the same index. For a net of type III factors, the *tensor product* of
`Rep(A)` is the composition of localised transportable endomorphisms, extended to the whole net,
with unit the vacuum representation, and the *braiding* is given by the statistics operators
`ε±(λ, μ)` of charge transporters (Kawahigashi, §3.2, Theorem 3.11; Gui, §2.1, equivalently by
Connes fusion, Subfactors §1.2). By the recorded dichotomy of 4.2 this covers every conformal net
except the trivial one, whose `A(I) = ℂ1` force `H₀ = ℂΩ` by cyclicity. For the trivial net, whose
representations are `λ ↦ λ1_(H_π)` and which has no localised representative on `H_π ≠ ℂ`,
`Rep(A)` is the category of separable Hilbert spaces with the Hilbert tensor product (Connes fusion
over `ℂ`) and the flip as braiding, and the intrinsic dimension of a finite-dimensional `H_π` is
`dim H_π`. `Rep^f(A)` is the
full subcategory of dualisable objects, those with a conjugate in the sense of
CategoricalOperatorAlgebras §CA2a. The zero representation is the zero object of `Rep(A)`, its own
conjugate, with intrinsic dimension `0`; the statistical dimension, which is at least `1`, is
defined for nonzero representations only.

Recorded, not assumed: `Rep(A)` with this tensor product and braiding is a braided C*-tensor
category (Gui, §2.1, citing Fredenhagen–Rehren–Schroer; Kawahigashi, Theorem 3.11); `d(π)` does not
depend on `I₀` (Kawahigashi, §3.2); for a net of type III factors a nonzero `π` is dualisable
exactly when `d(π) < ∞`, and then `d(π)` is its intrinsic dimension, so `Rep^f(A)` is rigid
(Kawahigashi, §3.2; the endomorphism dimension of CategoricalOperatorAlgebras §CA9 is the same number).

*Needs:* §§4.4 and 4.5; Subfactors Layer 1 and Subfactors §§2.4 and 2.5;
RelativisticQuantumFieldTheory §4.6; BraidedFusionAndModularData §0.1; CategoricalOperatorAlgebras
§§CA1a and CA2a; Mathlib `CategoryTheory.BraidedCategory`.

**Checks.**

- The vacuum representation is localised in every `I₀` with `ρ = id`, is the tensor unit, and has
  `d = 1`.
- A localised automorphism, `ρ(A(I₀)) = A(I₀)`, has index `1`, so `d = 1`, and is invertible in
  `Rep^f(A)`, with inverse `ρ⁻¹`.
- For the trivial net, `Rep(A)` is the category of separable Hilbert spaces, `Rep^f(A)` that of
  finite-dimensional ones, and the braiding is the flip, which is symmetric: the double braiding
  `c_(Y,X)c_(X,Y)` is the identity. So `Rep^f(A)`, a fusion category with the one simple object `ℂ`,
  is its own transparent centre in the sense of BraidedFusionAndModularData §0.1.
- The two statistics operators satisfy `ε⁻(λ, μ) = ε⁺(μ, λ)*` (Kawahigashi, Theorem 3.11); the
  braiding is symmetric exactly when `ε⁺(λ, μ) = ε⁻(λ, μ)` for all `λ, μ`, as in the four-dimensional case of
  RelativisticQuantumFieldTheory §4.6 and for the trivial net, while on the circle the two can
  differ (Kawahigashi, §3.2), which is why `Rep(A)` is braided and not, in general, symmetric.

### 4.7 Split property

A Möbius covariant net, or any net of von Neumann algebras `I ↦ A(I)` with a vacuum, has the *split
property* if for all `I, J ∈ 𝓘` with the closure of `I` inside `J` there is a type I factor `F` with
`A(I) ⊆ F ⊆ A(J)` (Carpi–Kawahigashi–Longo–Weiner, §3.3, (42); Kawahigashi–Longo–Müger, §2).

Recorded, not assumed: for a Möbius covariant net (4.2), whose `A(I)` are factors by the recorded
dichotomy of 4.2, the split property is equivalent to the natural isomorphism
`A(I) ∨ A(J′) ≅ A(I) ⊗̄ A(J′)`, `xy ↦ x ⊗ y` (Kawahigashi–Longo–Müger, §2, which states the
equivalence for nets of factors under its standing hypotheses of irreducibility and Haag duality on
`S¹`; the nets of 4.2 satisfy both, Carpi–Kawahigashi–Longo–Weiner, §1); the trace-class condition
`Tr(e^(−βL₀)) < ∞` for all `β > 0` implies the split property (Carpi–Kawahigashi–Longo–Weiner,
§3.3).

*Needs:* §§4.2 and 4.3; VonNeumannAlgebras Layers 2 and 3.

**Checks.**

- The trivial net has the split property, with `F = ℂ1 = B(ℂ)`.
- A type I factor that splits `A(I) ⊆ A(J)` also splits `A(I₀) ⊆ A(J₀)` for `I₀ ⊆ I` and
  `J ⊆ J₀`, by isotony.
- If `F` splits `(I, J)`, then `U(g)FU(g)*`, a type I factor, splits `(gI, gJ)` for `g ∈ Möb`, so the
  property is Möbius invariant.
- If `F_A` and `F_B` split `(I, J)` for `A` and `B`, then `F_A ⊗̄ F_B`, a type I factor, splits it
  for `A ⊗ B` (4.3).

### 4.8 Strong additivity

A Möbius covariant net is *strongly additive* if `A(I) = A(I₁) ∨ A(I₂)` whenever `I ∈ 𝓘`, `p ∈ I`
and `I₁, I₂` are the two components of `I ∖ {p}` (Carpi–Kawahigashi–Longo–Weiner, §3.3, (43);
Kawahigashi–Longo–Müger, §2).

Recorded, not assumed: for the restriction to `ℝ` of a conformal net, strong additivity is
equivalent to Haag duality on `ℝ` (Kawahigashi–Longo–Müger, §3, after Definition 8).

*Needs:* §§4.1, 4.2 and 4.3.

**Checks.**

- Isotony always gives `A(I₁) ∨ A(I₂) ⊆ A(I)`, so strong additivity is the reverse inclusion.
- `Möb` acts transitively on positively oriented triples of points (4.1), so by covariance one
  interval with one removed point suffices.
- The trivial net is strongly additive.
- Strong additivity passes to `A ⊗ B`: `(A ⊗ B)(I₁) ∨ (A ⊗ B)(I₂)` contains `(A(I₁) ∨ A(I₂)) ⊗ 1 =
  A(I) ⊗ 1` and `1 ⊗ B(I)`, hence `A(I) ⊗̄ B(I)`.

### 4.9 The μ-index

For a Möbius covariant net `A`, `E = I₁ ∪ I₃` with `I₁, I₃ ∈ 𝓘` of disjoint closures, and `E′` the
interior of `S¹ ∖ E`, put `A(E) = A(I₁) ∨ A(I₃)`. The *μ-index of `A` at `E`* is the minimal index

    μ_A(E) = [A(E′)′ : A(E)]_min ∈ [1, ∞]

of 4.5, defined at each `E` for which `A(E)` and `A(E′)` are factors (then so is `A(E′)′`, and the
minimal index of 4.5, an index of inclusions of factors, applies); when it is defined at every `E`
and does not depend on `E` it is the *μ-index* `μ_A`
(Kawahigashi–Longo–Müger, §2, Proposition 5, and §3, after Definition 8;
Carpi–Kawahigashi–Longo–Weiner, §3.3, (44)).

Recorded, not assumed: for split, strongly additive nets the index does not depend on `E`
(Kawahigashi–Longo–Müger, Proposition 5 (a)); for split conformal nets it does not depend on `E`
(Carpi–Kawahigashi–Longo–Weiner, §3.3).

API, proved here:

- *Irreducibility.* For a strongly additive conformal net and every `E`, `A(E)′ ∩ A(E′)′ = ℂ1`, so
  the inclusion `A(E) ⊆ A(E′)′` is irreducible and `A(E)` and `A(E′)′` are factors
  (Kawahigashi–Longo–Müger, §2, Proposition 1 and the paragraph after it, and Proposition 5 (b)).
  Route: cutting an arc `J ∈ 𝓘` at those endpoints of `E` that lie in it and applying strong
  additivity at each cut gives `A(J) ⊆ A(E) ∨ A(E′)`, since each piece lies in one of the four arcs
  of `S¹` minus the endpoints of `E`, two of them in `E` and two in `E′`; so `A(E) ∨ A(E′)` contains
  `⋁_J A(J) = B(H₀)` (4.4, Checks), and `A(E)′ ∩ A(E′)′ = (A(E) ∨ A(E′))′ = ℂ1`. By locality the
  centres of `A(E)` and of `A(E′)′` lie in this relative commutant.

By the dichotomy of 4.2 these inclusions are of the kind on which the two indices of 4.5 agree: for a
net of type III factors, `A(E)` contains the type III factor `A(I₁)`, so wherever `μ_A(E)` is defined
it is an infinite factor on the separable `H₀`, and for the trivial net both indices of `ℂ ⊆ ℂ` are
`1`. So the μ-index here is that of Kawahigashi–Longo–Müger, and the results of that paper recorded
here and in 4.10 apply to it.

*Needs:* §§4.2, 4.4, 4.5 and 4.8.

**Checks.**

- Locality gives `A(E) ⊆ A(E′)′`, so the inclusion whose index is taken exists; for split nets of
  factors both sides are factors (Kawahigashi–Longo–Müger, §2), so 4.5 applies. So do both sides
  of an irreducible inclusion: the centres of `A(E)` and of `A(E′)′` lie in `A(E)′ ∩ A(E′)′`.
- For the trivial net `A(E) = ℂ = A(E′)′`, and the μ-index is `1`.
- `μ_A(gE) = μ_A(E)` for `g ∈ Möb`, since `U(g)` carries the inclusion at `E` onto that at `gE`.

### 4.10 Complete rationality

A conformal net is *completely rational* if it has the split property, is strongly additive and has
finite μ-index (Carpi–Kawahigashi–Longo–Weiner, §3.3; Kawahigashi–Longo–Müger, §3, Definition 8,
whose Haag duality on `ℝ` is strong additivity for conformal nets; Kawahigashi, §3.4).

Recorded, not assumed: for a completely rational conformal net, `μ_A = Σ d(π_i)²` over the classes
of irreducible representations of finite statistical dimension, which are therefore finitely many,
and the braiding of `Rep^f(A)` is nondegenerate in the sense of BraidedFusionAndModularData §1.2
(Kawahigashi–Longo–Müger, Theorem 33 and Corollary 37, whose modular PCT hypothesis holds for
conformal nets by §3 there; Kawahigashi, §3.4).

*Needs:* §§4.3, 4.5 and 4.7–4.9; BraidedFusionAndModularData §1.2.

**Checks.**

- The trivial net is completely rational, with μ-index `1`.
- If `A` and `B` are completely rational, so is `A ⊗ B`, and `μ_(A⊗B) = μ_A·μ_B`. `A ⊗ B` is a
  conformal net (4.3), split and strongly additive (4.7 and 4.8, Checks). At each `E` its
  two-interval inclusion is `A(E) ⊗̄ B(E) ⊆ A(E′)′ ⊗̄ B(E′)′` (4.3), and the inclusions for `A`, `B`
  and `A ⊗ B` are irreducible (4.9). So each has at most one normal conditional expectation (4.5):
  those for `A` and `B` exist because their μ-indices are finite, the tensor product of the two is
  one for `A ⊗ B` (4.5), and `μ_(A⊗B)(E) = μ_A(E)·μ_B(E) = μ_A·μ_B` for every `E`; in particular the
  index of `A ⊗ B` does not depend on `E`, with no appeal to Proposition 5 (a) for `A ⊗ B`.

### Examples

The trivial net; tensor products of nets; direct sums as non-examples of uniqueness of the vacuum;
the inclusions `ℂ ⊂ M_n(ℂ)` and `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)`.

### Dependencies

4.1 uses GeometricTopology §3.1, BallQuotientsAndComplexHyperbolicLattices §1.6 and
QuantumFoundations §7.2. 4.2 uses 4.1, VonNeumannAlgebras Layers 1 and 4 and QuantumFoundations
§7.2. 4.3 uses 4.1 and 4.2, and VonNeumannAlgebras Layers 2 and 4 and VonNeumannAlgebras §11.3.
4.4 uses 4.2 and VonNeumannAlgebras Layer 4. 4.5 uses Subfactors §§2.5 and 2.7 and
VonNeumannAlgebras §§11.2 and 11.4. 4.6 uses 4.4 and 4.5. It also uses Subfactors Layer 1,
Subfactors §§2.4 and 2.5, RelativisticQuantumFieldTheory §4.6, BraidedFusionAndModularData §0.1 and
CategoricalOperatorAlgebras §§CA1a and CA2a. 4.7 uses 4.2, and 4.3 in a Check. It also uses
VonNeumannAlgebras Layers 2 and 3. 4.8 uses 4.1 and 4.2, and 4.3 in a Check. 4.9 uses 4.2, 4.4,
4.5 and 4.8. 4.10 uses 4.3, 4.5, 4.7, 4.8 and 4.9, and BraidedFusionAndModularData §1.2.

## Layer 5: conformal nets of vertex operator algebras

### 5.1 Unitary vertex operator algebras

A *unitary vertex operator algebra* is a vertex operator algebra `V` with conformal vector `ν`
(VertexOperatorAlgebrasAndTensorCategories Layer 0) and a scalar product `(·|·)` on `V`, linear in
the second variable, that is *normalised*, `(Ω|Ω) = 1`, and *invariant*: there is an antilinear
automorphism `θ` of the vertex operator algebra, an antilinear vertex algebra automorphism with
`θν = ν`, the *PCT operator*, such that `(θ·|·)` is an invariant bilinear form in the sense of
contragredient modules (VertexOperatorAlgebrasAndTensorCategories Layer 1)
(Carpi–Kawahigashi–Longo–Weiner, §5.1 and Definition 5.2, with the antilinear automorphisms of a
vertex operator algebra as in the paragraph after Corollary 4.11).

API, proved here:

- *Uniqueness of the PCT operator.* For a given normalised invariant scalar product, `θ` is unique,
  an involution and antiunitary (Carpi–Kawahigashi–Longo–Weiner, Proposition 5.1).
- *Unitary Virasoro action.* `(L_n a|b) = (a|L_(−n)b)` for all `n ∈ ℤ` (Carpi–Kawahigashi–Longo–Weiner,
  (86)), so distinct `L₀`-eigenspaces are orthogonal and `V_n = 0` for `n < 0`.
- *Simplicity.* `V` is simple exactly when `V₀ = ℂΩ` (Carpi–Kawahigashi–Longo–Weiner, Proposition
  5.3).

*Needs:* VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1.

**Checks.**

- `V = ℂΩ` with `ν = 0` and `c = 0` is unitary, with `θ` the complex conjugation.
- The Virasoro vertex operator algebra with central charge `c < 0` is not unitary:
  `‖L₋₂Ω‖² = (Ω|L₂L₋₂Ω) = (Ω|(4L₀ + c/2)Ω) = c/2 < 0`.
- For the conformal vector, `L₂ν = L₂L₋₂Ω = (c/2)Ω`, so `(L₂ν|Ω) = c/2 = (ν|ν) = (ν|L₋₂Ω)`, as
  `(L_n a|b) = (a|L_(−n)b)` requires; the rule `(L_n a|b) = (a|L_n b)` would give `(ν|L₂Ω) = 0`.

### 5.2 Energy bounds and smeared vertex operators

Let `(V, (·|·))` be unitary, with modes `a_n` of a homogeneous `a ∈ V_d` indexed so that
`Y(a, z) = Σ a_n z^(−n−d)`. `a` satisfies *polynomial energy bounds* if there are integers
`s, k > 0` and `M > 0` with `‖a_n b‖ ≤ M(|n| + 1)^s‖(L₀ + 1)^k b‖` for all `n` and `b ∈ V`; `V` is
*energy-bounded* when every `a ∈ V` satisfies energy bounds (Carpi–Kawahigashi–Longo–Weiner, §6,
(100); Gui, §3.1). For a homogeneous `a` satisfying energy bounds and `f ∈ C^∞(S¹)` with Fourier
coefficients `f̂_n = (2π)⁻¹∫f(e^(iϑ))e^(−inϑ)dϑ`, let `Y₀(a, f)` be the operator with domain `V` in
the Hilbert space completion `H` of `V` given by `Y₀(a, f)b = Σ_n f̂_n a_n b`: the series converges
in `H` because `‖f̂_n a_n b‖ ≤ M(|n| + 1)^s|f̂_n|‖(L₀ + 1)^k b‖` and the `f̂_n` decay faster than
every power of `|n|`. It is closable because its adjoint is densely defined, and the *smeared vertex
operator* `Y(a, f)` is its closure (Carpi–Kawahigashi–Longo–Weiner, §6, (105)–(108), for
energy-bounded `V`). For energy-bounded `V`, `Y₀(a, f)` is defined in the same way for every
`a ∈ V`, the modes being linear in `a`, and `Y(a, f)` is again its closure.

API, proved here:

- `‖Y(a, f)b‖ ≤ M‖f‖_s‖(L₀ + 1)^k b‖` with `‖f‖_s = Σ(|n| + 1)^s|f̂_n|`, so `⋂_k D((L₀ + 1)^k)` is
  a common invariant core (Carpi–Kawahigashi–Longo–Weiner, (108)–(110)).
- `e^(itL₀)Y(a, f)e^(−itL₀) = Y(a, f_t)` with `f_t(z) = f(e^(−it)z)` (Carpi–Kawahigashi–Longo–Weiner,
  (111)).
- Energy bounds pass to unitary subalgebras and to tensor products (Carpi–Kawahigashi–Longo–Weiner,
  §6, the remark after (100) for subalgebras and Corollary 6.2 for tensor products). A *unitary
  subalgebra* of `V` is a vertex subalgebra `W` compatible with the grading,
  `W = ⊕_n (W ∩ V_n)`, and closed under adjoint modes: `(a_n)⁺b ∈ W` for homogeneous `a ∈ W`,
  `b ∈ W` and `n ∈ ℤ`, where `(a_n)⁺` is the adjoint of `a_n` on `V` for `(·|·)`
  (Carpi–Kawahigashi–Longo–Weiner, Definition 5.22; equivalently `θW ⊆ W` and `L₁W ⊆ W`,
  Proposition 5.23).

*Needs:* §5.1; OperatorTheory/UnboundedOperators §5.1; Mathlib `LinearPMap.closure`, `fourierCoeff`.

**Checks.**

- The vacuum: `Ω ∈ V₀` has `Ω_n = δ_(n,0)1`, so `Y(Ω, f) = f̂₀·1 = (2π)⁻¹∫f(e^(iϑ))dϑ`; a mode
  convention without the shift by `d − 1` would give `f̂₋₁`.
- The conformal vector `ν ∈ V₂` has `ν_n = L_n` and satisfies energy bounds with `s = 2`, `k = 1`
  and a constant `M` depending on `c`: the Goodman–Wallach estimate bounds `‖L_n a‖` by such a
  constant times `(|n| + 1)^(3/2)‖(L₀ + 1)a‖` (Carpi–Kawahigashi–Longo–Weiner, Proposition 3.2).
  The constant cannot be the `√(c/2)` printed there when `0 < c < 2`: at `n = 0` the bound on a
  vector of weight `h` reads `h ≤ √(c/2)(h + 1)`, and in `L(1/2, 0)` the vector `ν = L₋₂Ω`, of
  weight `2` with `‖ν‖² = c/2 = 1/4`, has `‖L₀ν‖ = 2‖ν‖`, while `√(c/2)‖(L₀ + 1)ν‖ = (3/2)‖ν‖`. At
  `n = 0` the constant `1` suffices, since `‖L₀a‖ ≤ ‖(L₀ + 1)a‖`.
- For `f = 1` and `a ∈ V_d` satisfying energy bounds, `f̂_n = δ_(n,0)`, so `Y₀(a, 1) = a₀` on `V`,
  the mode preserving the `L₀`-grading, and `Y(a, 1)` is its closure in `H`. The two have different
  domains already for the vacuum of `L(1/2, 0)`, where `V ≠ H`: `Y₀(Ω, 1)` is the identity of `V`
  and `Y(Ω, 1)` that of `H`.

### 5.3 Strongly local vertex operator algebras and their conformal nets

Let `(V, (·|·))` be an energy-bounded unitary vertex operator algebra with Hilbert space completion
`H₀`. For `I ∈ 𝓘`, `A_V(I)` is the von Neumann algebra on `H₀` generated by the closed operators
`Y(a, f)` of 5.2 for homogeneous `a ∈ V` and `f ∈ C^∞(S¹)` supported in `I`, the smallest von
Neumann algebra with which they are all affiliated (VonNeumannAlgebras Layer 10)
(Carpi–Kawahigashi–Longo–Weiner, §6, (114)). `V` is *strongly local* when `A_V(I₁)` and `A_V(I₂)`
commute for disjoint `I₁, I₂ ∈ 𝓘` (Carpi–Kawahigashi–Longo–Weiner, Definition 6.7; Gui, §3.3). For
such `V`, the *net of `V`* is `I ↦ A_V(I)` with the positive-energy representation of `Diff₊(S¹)` on
`H₀` integrating the Virasoro action (Carpi–Kawahigashi–Longo–Weiner, Theorem 3.4, which gives a
representation of the universal cover of `Diff₊(S¹)`, one of `Diff₊(S¹)` because `e^(2πiL₀) = 1` on
`V`) and the vacuum `Ω`.

Recorded, not assumed: for `V` simple and strongly local the net of `V` is an irreducible conformal
net, the Carpi–Kawahigashi–Longo–Weiner theorem (Carpi–Kawahigashi–Longo–Weiner, Theorem 6.8). The
construction is the circle analogue of the field-to-net passage of RelativisticQuantumFieldTheory
§4.4.

API, proved here:

- *Isotony.* `A_V(I₁) ⊆ A_V(I₂)` for `I₁ ⊆ I₂`.
- *One condition.* `V` is strongly local exactly when `A_V(I) ⊆ A_V(I′)′` for all `I`, the form of
  Carpi–Kawahigashi–Longo–Weiner, Definition 6.7: disjoint `I₁, I₂` have `I₂ ⊆ I₁′`.

*Needs:* §§4.2 and 5.2; VertexOperatorAlgebrasAndTensorCategories Layer 0;
OperatorTheory/UnboundedOperators §5.1; VonNeumannAlgebras Layer 10.

**Checks.**

- For the trivial vertex operator algebra `V = ℂΩ` (`c = 0`), `H₀ = ℂ`, `Y(Ω, f) = f̂₀`, and `A_V` is
  the trivial net.
- Isotony is immediate, since a function supported in `I₁` is supported in `I₂ ⊇ I₁`.
- The smeared vacuum field is the scalar `(2π)⁻¹∫f` (5.2), a nonzero element of `A_V(I)` for
  `∫f ≠ 0`.
- Simplicity is needed for the recorded theorem: the direct sum of two copies of a simple strongly
  local `V` with the same central charge, with vacuum `Ω₁ + Ω₂` and scalar product halved, has
  `V₀ ⊇ span(Ω₁, Ω₂)`, and its net has a two-dimensional space of `Möb`-invariant vectors.

### Examples

The trivial vertex operator algebra; unitary Virasoro vertex operator algebras `L(c, 0)` for the
allowed `c`; direct sums as non-simple examples.

### Dependencies

5.1 uses VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1. 5.2 uses 5.1 and
OperatorTheory/UnboundedOperators §5.1. 5.3 uses 4.2 and 5.2, and
VertexOperatorAlgebrasAndTensorCategories Layer 0, OperatorTheory/UnboundedOperators §5.1 and
VonNeumannAlgebras Layer 10.

## Layer 6: coherent states, Husimi functions and Wehrl entropies

### 6.1 Coherent states

For a compact group `G` with Haar probability `dg`, a continuous irreducible unitary representation
`π` on a finite-dimensional `H` and a unit vector `v₀ ∈ H`, the *coherent family* is
`e_g = π(g)v₀`, `g ∈ G` (Lieb–Solovej, §1). The *symmetric `SU(N)` coherent states*: for `N ≥ 1`,
`M ≥ 0`, in `H_M = Sym^M(ℂ^N)`, the range of the symmetriser on `(ℂ^N)^(⊗M)` with `R ↦ R^(⊗M)`, the
coherent vector of a unit `v ∈ ℂ^N` is `e_v = v^(⊗M)` and the *coherent state* is the rank-one
density operator `|e_v⟩⟨e_v|`, which depends only on `[v] ∈ ℂP^(N−1)`; equivalently
`e_R = (Rv₀)^(⊗M)` for `R ∈ SU(N)`, the orbit of the highest-weight vector `v₀^(⊗M)`, `v₀ = e₁`.
`N = 2` gives the Bloch coherent states of spin `M/2` (Lieb–Solovej, §2; Nicola–Riccardi–Tilli, §2,
before (2.2)).

API, proved here:

- *Irreducibility.* `H_M` is an irreducible representation of `SU(N)` (Lieb–Solovej, Appendix A; for
  `N = 2`, `TauCeti.SU2.isIrreducible_symPower`, on the algebraic symmetric power, which is
  isomorphic to `H_M` as a representation).
- *Resolution of the identity.* `∫_G |e_g⟩⟨e_g| dg = (dim H)⁻¹·1`, by Schur's lemma
  (RepresentationTheory/CompactGroups §2.3): the integral commutes with `π` and has trace `1`.

*Needs:* QuantumFoundations §6.2; RepresentationTheory/CompactGroups §§0.1 and 2.3;
GeometricQuantization §5.2; Mathlib `Matrix.specialUnitaryGroup`, `PiTensorProduct`; Tau Ceti
`SymmetricPower.finrank_eq_choose`, `TauCeti.SU2.isIrreducible_symPower`.

Lean: in the coordinate model of the tensor power (Conventions), `symmetricTensors N M` is
`Sym^M(ℂ^N)`, the tensors invariant under every permutation of the `M` factors, and
`coherentVector M R` is `e_R = (Re₁)^(⊗M)`, with coordinates `i ↦ ∏_k R_(i(k), 1)`.

**Checks.**

- `dim H_M = C(N + M − 1, M)` (`SymmetricPower.finrank_eq_choose`); for `N = 2` it is `M + 1`, the
  spin-`M/2` representation, and it is GeometricQuantization §5.2's `binomial(n + k, n)` at
  `n = N − 1`, `k = M`.
- `⟨v^(⊗M), w^(⊗M)⟩ = ⟨v, w⟩^M`, so `|⟨e_v, e_w⟩|² = |⟨v, w⟩|^(2M)`.
- `∫_(SU(N))|e_R⟩⟨e_R|dR = (dim H_M)⁻¹·1` for Haar probability, by Schur's lemma; the trace of the
  left side is `∫‖e_R‖²dR = 1`.
- For `N = M = 2` the symmetric unit vector `(e₁ ⊗ e₂ + e₂ ⊗ e₁)/√2` is not a multiple of any
  `v ⊗ v`: its coefficient matrix `[[0, 1], [1, 0]]/√2` has rank `2`, while `v ⊗ v` has `vvᵀ`, of rank
  at most `1`; so not every unit vector of `H_M` is coherent.

### 6.2 Husimi functions

Let `ρ` be a density operator on a Hilbert space `H` and `(e_z)_(z∈Z)` a family of unit vectors,
measurable in `z`, with a resolution of the identity `∫_Z |e_z⟩⟨e_z| dμ(z) = 1` in the weak sense
for a measure `μ` on `Z`. The *Husimi function*, or lower (covariant) symbol, of `ρ` is
`u_ρ(z) = ⟨e_z, ρe_z⟩ ∈ [0, 1]`, a probability density for `μ` (Lieb–Solovej, §1, (1);
Nicola–Riccardi–Tilli, §2, (2.2)). For the `SU(N)` coherent states of 6.1 it is the function
`u_ρ(R) = ⟨e_R, ρe_R⟩` on `SU(N)`, constant on the fibres of `R ↦ [Rv₀]`, with
`μ = dim H_M · dR` (Nicola–Riccardi–Tilli, (2.3)); for Glauber coherent states it is the Husimi
distribution of SegalBargmannSpaceAndCoherentStates, Layer 3, Examples. The time–frequency
Berezin transform of TimeFrequencyAnalysis §4.4 is the case of a family of time–frequency shifts of
one window.

Prove the *Husimi integral*: `∫u_ρ dμ = Tr ρ = 1` by the resolution of the identity, and in the
`SU(N)` case, for every density operator `ρ` on `H_M`, `∫_(SU(N)) u_ρ(R) dR = 1/dim H_M =
1/C(N + M − 1, M)` for Haar probability `dR`, by the resolution of the identity of 6.1
(Nicola–Riccardi–Tilli, (2.3)).

*Needs:* §6.1; QuantumFoundations §3.3; SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3;
TimeFrequencyAnalysis §4.4.

Lean: `husimi ρ R` is `u_ρ(R) = Re⟨e_R, ρe_R⟩` for an operator `ρ` on the tensor power, and
`integral_husimi` states the Husimi integral for `ρ` positive of trace `1` with range in
`symmetricTensors N M`, `N ≥ 1`, and for every left-invariant Borel probability measure on `SU(N)`,
which is Haar probability.

**Checks.**

- The qubit, `N = 2`, `M = 1`, `ρ = |e₁⟩⟨e₁|`: `u_ρ(R) = |R₁₁|²`, which is uniform on `[0, 1]` under
  Haar measure, so its integral is `1/2 = 1/dim ℂ²`; the normalisation `μ = dR` in place of
  `μ = dim H_M · dR` would make `u_ρ` a density of total mass `1/2`, not a probability density.
- For `ρ = |e_w⟩⟨e_w|` in the `SU(N)` case with `M ≥ 1`, `u_ρ(v) = |⟨v, w⟩|^(2M)`, which equals `1`
  exactly at `[v] = [w]`; for `M = 0`, `H_0 = ℂ` and `u_ρ ≡ 1`, so the restriction `M ≥ 1` is needed.
- Covariance: `u_(R′ρR′*)(R) = u_ρ(R′⁻¹R)`, where `R′` acts by `R′^(⊗M)`.
- For a pure Glauber state `|f⟩⟨f|` and `μ = π⁻¹d²α`, the density against Lebesgue measure is
  `π⁻¹|⟨ψ_α, f⟩|²` (SegalBargmannSpaceAndCoherentStates §3.3 with `g = f`); the normalisation
  `(2π)⁻¹` would give total mass `1/2`.

### 6.3 Generalised Wehrl entropies

For a density operator `ρ` with Husimi function `u_ρ` and a measurable `Φ : [0, 1] → ℝ` with
`Φ∘u_ρ` integrable (in the `SU(N)` case, where `μ` is finite, for instance `Φ` bounded; when
`μ(Z) = ∞`, as for Glauber coherent states, for instance `|Φ(t)| ≤ Ct`, which gives
`∫|Φ(u_ρ)| dμ ≤ C∫u_ρ dμ = C`), the *generalised Wehrl entropy* in the
`SU(N)` case is `S_Φ(ρ) = ∫_(SU(N)) Φ(u_ρ(R)) dR` for Haar probability, and in general
`S_Φ(ρ) = ∫_Z Φ(u_ρ) dμ`. The *Wehrl entropy* is the case `Φ(t) = −t log t`, Mathlib's
`Real.negMulLog`, with `μ` normalised so that `u_ρ dμ` is a probability measure; for `SU(N)` this is
`dim H_M` times `S_Φ`. Lieb–Solovej, §1, (1) and Theorem 2.1, and Nicola–Riccardi–Tilli, (1.1) and
Theorem 1.1, state the entropy and the inequality for `S_Φ` itself, against Haar probability, so in
their normalisation the qubit Check below has the value `∫₀¹(−t log t)dt = 1/4`.

*Needs:* §§6.1 and 6.2; Mathlib `MeasureTheory.Measure.haar`, `Real.negMulLog`.

**Checks.**

- `S_Φ(R′ρR′*) = S_Φ(ρ)` for `R′ ∈ SU(N)`, by the covariance of 6.2 and invariance of Haar measure.
- For `Φ(t) = t`, `S_Φ(ρ) = 1/dim H_M` for every `ρ`.
- The qubit, `N = 2`, `M = 1`, `ρ = |e₁⟩⟨e₁|`: `u_ρ(R) = |R₁₁|²`, uniform on `[0, 1]` under Haar
  measure (the first column of a Haar unitary is uniform on `S³ ⊂ ℂ²`), so the Wehrl entropy is
  `2∫₀¹(−t log t)dt = 2·(1/4) = 1/2`.
- For the maximally mixed state `ρ = 1/dim H_M`, `u_ρ ≡ 1/dim H_M` and `S_Φ = Φ(1/dim H_M)`.
- For Glauber coherent states, `μ = π⁻¹d²α` has infinite mass: `Φ ≡ 1` is bounded and continuous,
  yet `∫Φ(u_ρ) dμ = μ(ℂ) = ∞`, so boundedness gives integrability only for finite `μ`; `Φ(t) = t`,
  with `|Φ(t)| ≤ t`, gives `∫u_ρ dμ = 1` (6.2).

### Examples

Bloch coherent states (`N = 2`); the maximally mixed state; Glauber coherent states as the
non-compact comparison.

### Dependencies

6.1 uses QuantumFoundations §6.2, RepresentationTheory/CompactGroups §§0.1 and 2.3 and
GeometricQuantization §5.2. 6.2 uses 6.1. It also uses QuantumFoundations §3.3 and
SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3, and TimeFrequencyAnalysis §4.4 in a comparison.
6.3 uses 6.1 and 6.2.

## Layer 7: Grassmann algebras and Berezin integration

### 7.1 Grassmann algebras: parity, body and soul

For `K = ℝ` or `ℂ` and a finite-dimensional `K`-vector space `V` with ordered basis
`ξ₁, …, ξ_N`, the *Grassmann algebra* is `Λ = Λ_K(ξ₁, …, ξ_N)`, Mathlib's `ExteriorAlgebra K V`. Its
`ℤ/2`-grading into even and odd parts is induced by `ExteriorAlgebra.gradedAlgebra`. The *body*
`a₀ ∈ K` of `a ∈ Λ` is its degree-`0` component, and its *soul* is `n = a − a₀`, the sum of the
components of positive degree. The decomposition is that of Bauerschmidt–Brydges–Slade, §11.3.2,
which speaks of the degree-zero part and does not use the words body and soul; the roadmap uses them
as names for the two parts.

API, proved here:

- `a ↦ a₀` is a `K`-algebra homomorphism `Λ → K`, and the soul is nilpotent, `n^(N+1) = 0`; an even
  soul has `n^(⌊N/2⌋+1) = 0`.
- Even elements are central, odd elements anticommute, and odd elements square to `0`.

*Needs:* Mathlib `ExteriorAlgebra`, `ExteriorAlgebra.gradedAlgebra`; SymplecticFieldTheory §0.3.

Lean: for odd generators indexed by a type `ι`, `grassmannGen i` is the generator `θ_i`, the image
of the `i`-th basis vector in `ExteriorAlgebra K (ι → K)`, for `K = ℝ` or `ℂ`.

**Checks.**

- `dim Λ = 2^N`.
- `ξ₁ξ₂` is even and central, `(ξ₁ + ξ₂ξ₃ξ₄)² = 0` since `ξ₁ + ξ₂ξ₃ξ₄` is odd, while the even
  element `ξ₁ξ₂ + ξ₃ξ₄` has square `2ξ₁ξ₂ξ₃ξ₄ ≠ 0` and cube `0`, as `⌊4/2⌋ + 1 = 3` predicts.
- On a purely odd `V`, the free supercommutative algebra of SymplecticFieldTheory §0.3 over `ℚ`,
  extended to `K`, is `Λ`; an even generator would instead give a polynomial factor.

### 7.2 Functions of even elements

For an even `a ∈ Λ` with body `a₀` and soul `n`, and `f` smooth near `a₀` (`K = ℝ`) or holomorphic
near `a₀` (`K = ℂ`), put

    f(a) = Σ_(k≥0) f^((k))(a₀) nᵏ/k!,

a finite sum since `n` is nilpotent; for commuting even `a₁, …, a_J` and `f` smooth or holomorphic
near `(a₁₀, …, a_J₀)`, use the multivariable Taylor sum. This defines exponentials, square roots and
inverses of even elements with suitable body (Bauerschmidt–Crawford–Helmuth, §1.2, (1.11);
Bauerschmidt–Brydges–Slade, §11.3.2; Bauerschmidt–Crawford–Helmuth–Swan, §2.1, (2.2)).

API, proved here:

- `f ↦ f(a)` is a `K`-algebra homomorphism from germs at `a₀` to the even part of `Λ`, compatible
  with composition, `(g∘f)(a) = g(f(a))`.
- An even element is invertible exactly when its body is nonzero, and then `a⁻¹ = f(a)` for
  `f(t) = 1/t`.

*Needs:* §7.1; Mathlib `iteratedDeriv`, `taylorWithinEval`, `IsNilpotent`.

**Checks.**

- For odd generators `ξ, η`: `√(1 − 2ξη) = 1 − ξη` and `(1 − ξη)⁻¹ = 1 + ξη`, since `(ξη)² = 0`.
- `exp(a + b) = exp(a)exp(b)` for commuting even `a, b`; for instance
  `exp(ξ₁η₁ + ξ₂η₂) = (1 + ξ₁η₁)(1 + ξ₂η₂)`, whose degree-`4` part `ξ₁η₁ξ₂η₂` is the second-order
  Taylor term `(ξ₁η₁ + ξ₂η₂)²/2`.
- `ξη` has body `0` and is not invertible: `(ξη)c` has no degree-`0` part for any `c`.

### 7.3 Grassmann derivatives and the Berezin integral

For a generator `ξ` of `Λ`, the *Grassmann derivative* `∂_ξ` is the odd derivation with
`∂_ξ(ξF) = F` and `∂_ξF = 0` for `F` not containing `ξ`, Mathlib's `CliffordAlgebra.contractLeft` of
the dual basis vector of `ξ` on `ExteriorAlgebra K V` (Bauerschmidt–Crawford–Helmuth–Swan, §2.1,
(2.4)). For a Grassmann algebra generated by odd `ξ_x, η_x`, `x` in a finite ordered set `Λ₀`, the
*Berezin integral* `∫∏_x dη_x dξ_x F` is the coefficient of the top monomial `∏_x ξ_xη_x` of `F`,
the order of the pairs being immaterial since each `ξ_xη_x` is even; equivalently it is the
composite of the `∂_(η_x)∂_(ξ_x)` over all `x` (Bauerschmidt–Crawford–Helmuth, §1.2, after (1.13);
Bauerschmidt–Brydges–Slade, §11.3.2). The hyperbolic fermionic integral of
Bauerschmidt–Crawford–Helmuth–Swan, (2.5), is another functional: it applies the same derivatives to
`∏_x z_x⁻¹F` with `z_x = 1 − ξ_xη_x`, so at one site it gives `∂_η∂_ξ(1 + ξη) = 1` on the constant
`1`, where the integral here gives `0`. For odd generators
`θ₁, …, θ_m` in a fixed order, the Berezin integral is the coefficient of `θ₁θ₂⋯θ_m`. Integrands
built from functions of even elements (7.2) are integrated through their expansion in the
generators.

API, proved here:

- The integral is `K`-linear, vanishes on every element of degree less than the top degree, and
  vanishes on `∂_ξG` for every generator `ξ`.
- Gaussian integrals: `∫∏_x dη_x dξ_x exp(Σ_(x,y)ξ_xA_(xy)η_y) = det A` for every square matrix `A`
  over `K` indexed by a finite ordered set (Bauerschmidt–Brydges–Slade, §11.3.2, Exercise 11.3.3 (ii),
  in the variables `ξ = ψ̄`, `η = ψ`), and, for odd generators `θ_i` indexed by a finite ordered
  set and an antisymmetric `A` over it, `∫exp(½Σ_(i,j)θ_iA_(ij)θ_j) = Pf(A)`, the Pfaffian of
  QuadraticMajoranaHamiltonians §1.1; for an odd number of generators both sides are `0`.

*Needs:* §§7.1 and 7.2; QuadraticMajoranaHamiltonians Layer 1; Mathlib
`CliffordAlgebra.contractLeft`, `ExteriorAlgebra.algebraMapInv`, `IsNilpotent.exp`, `Matrix.det`;
Tau Ceti `Matrix.pfaffian`.

Lean: `grassmannDeriv i` is `∂_(θ_i)`; `berezin` is the Berezin integral on generators indexed by a
finite linearly ordered `ι`, the coefficient of `θ_(i₁)⋯θ_(i_m)` with `i₁ < ⋯ < i_m`, computed by
applying `∂_(θ_(i₁))`, then `∂_(θ_(i₂))`, …, then `∂_(θ_(i_m))` and taking the degree-`0` part. The
exponential of the nilpotent Gaussian exponent is Mathlib's `IsNilpotent.exp`.
`berezin_exp_gaussian` states the first Gaussian integral with `ξ_x = θ_(x,0)` and `η_x = θ_(x,1)`
for `(x, j)` in `X × {0, 1}` ordered lexicographically, so that the increasing product of the
generators is `∏_x ξ_xη_x`, and `berezin_exp_pfaffian` states the second with Tau Ceti's
`Matrix.pfaffian`.

**Checks.**

- One site: `∫dηdξ ξη = 1` and `∫dηdξ ηξ = −1`, while `1`, `ξ` and `η` integrate to `0`.
- Two sites: the degree-`4` part of `exp(Σξ_xA_(xy)η_y)` is `(A₁₁A₂₂ − A₁₂A₂₁)ξ₁η₁ξ₂η₂`, since
  `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`; so the Gaussian integral is `det A`, and a sign error in the reordering would
  give the permanent `A₁₁A₂₂ + A₁₂A₂₁`.
- Scaling: for one site and every `λ ∈ K`, `∫dηdξ F(λξ, η) = λ∫dηdξ F(ξ, η)`, the inverse of the
  bosonic rule `∫f(λx)dx = λ⁻¹∫f(x)dx` for `λ > 0`. For real `λ ≠ 0` the bosonic factor is
  `|λ|⁻¹`: at `λ = −1` and the indicator `f` of `[−1, 1]`, `∫f(λx)dx = 2 = |λ|⁻¹∫f`, while
  `λ⁻¹∫f = −2`. And `∫∂_(ξ_x)G = 0`.
- Pfaffian: for `n = 1`, `exp(½(θ₁A₁₂θ₂ + θ₂A₂₁θ₁)) = 1 + A₁₂θ₁θ₂`, with integral `A₁₂ = Pf(A)`;
  for `n = 2` the top coefficient is `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃`, the Pfaffian on `Fin 4` of
  QuadraticMajoranaHamiltonians §1.1.

### Examples

The one- and two-site algebras; `z_x = 1 − ξ_xη_x`; Gaussian integrals with diagonal and with
antisymmetric matrices.

### Dependencies

7.1 uses only Mathlib, and SymplecticFieldTheory §0.3 in a Check. 7.2 uses 7.1. 7.3 uses 7.1 and
7.2, and QuadraticMajoranaHamiltonians Layer 1.

## Downstream consumers

The theorems the definitions serve are those of the six papers of the References: the
strong-coupling energy–momentum relation and the Landau–Pekar formula (Brooks–Seiringer Part II;
Brooks), the almost-quartic lower bound on the effective mass (Sellke), the strong braiding of
smeared intertwining operators (Gui), the cases of equality of the Lieb–Solovej inequality
(Nicola–Riccardi–Tilli) and the percolation transition of the arboreal gas
(Bauerschmidt–Crawford–Helmuth). A roadmap that states them cites the sections above.

## Scope and ownership

This roadmap owns the definitions of Layers 1–7: the Pekar functional and its minimisers, the
Fröhlich Hamiltonian as a form limit, its fibres and the effective masses of the polaron, the
retarded Coulomb interaction and the polaron path measure, the effective diffusion coefficient,
intervals of the circle with positive-energy representations, Möbius covariant and conformal nets,
their tensor products, representations, representation category, split property, strong
additivity, μ-index and complete rationality, the minimal index of an inclusion of factors of any
type, unitary and energy-bounded vertex operator algebras, smeared vertex operators and the nets of
strongly local vertex operator algebras, coherent states, Husimi functions and generalised Wehrl
entropies, and Grassmann algebras with functions of even elements and the Berezin integral.

It leaves to named roadmaps:

- Fock space, second quantisation, creation and annihilation operators, the free Hamiltonian,
  density operators and projective representations: QuantumFoundations §§3.3, 6.1–6.4, 7.2 and
  8.1–8.2. The total momentum of a particle coupled to a bosonic field and the Lee–Low–Pines
  unitary: QuantumFoundations §8.5. The energy–momentum relation and the effective mass of a
  translation-invariant system: QuantumFoundations §8.6.
- Strong commutation, joint spectral measures, closed forms and their operators, Kato–Rellich and
  cores: OperatorTheory/UnboundedOperators §§2.3, 2.5, 4.7 and 5.1 and
  SchrodingerOperatorsAndSpectralTypes §§2.1 and 2.3. Hardy's inequality and the diamagnetic
  inequality: CriticalDispersiveScattering §1.2.
- Wiener measure, its rotation invariance and Brownian bridges, and stochastic exponentials:
  StochasticCalculus §§1.2, 1.4 and 5.4. The Malliavin derivative and its domain `𝔻¹,²`:
  WienerChaosAndMalliavinCalculus §4.2. The Clark–Ocone formula for a Brownian motion in `ℝ^d`:
  WienerChaosAndMalliavinCalculus §7.4, whose real case is WienerChaosAndMalliavinCalculus §7.3.
- Haag–Kastler nets on Minkowski space and their four-dimensional DHR theory:
  RelativisticQuantumFieldTheory §§4.2 and 4.6.
- Connes fusion, the index of a conditional expectation and the minimal index of an inclusion of II₁
  factors: Subfactors §§1.2 and 2.5. Tensor products of operator-valued weights, of spatial
  derivatives and of inverse weights, with the product law of indices: Subfactors §2.7. C*-tensor
  categories and conjugates: CategoricalOperatorAlgebras §§CA1a and CA2a.
- Von Neumann algebras, tensor products, the commutation theorem, type I factors, affiliation and
  operator-valued weights: VonNeumannAlgebras Layers 1–4 and 10 and §§11.2–11.4.
- Conformal vertex operator algebras and contragredients: VertexOperatorAlgebrasAndTensorCategories
  Layers 0 and 1.
- Glauber coherent states and their resolution of the identity: SegalBargmannSpaceAndCoherentStates
  §§3.2 and 3.3; the time–frequency Berezin transform: TimeFrequencyAnalysis §4.4.
- Haar measure and Schur's lemma for compact groups: RepresentationTheory/CompactGroups §§0.1 and 2.3.
- Pfaffians: QuadraticMajoranaHamiltonians Layer 1, realised in Tau Ceti as `Matrix.pfaffian`; the
  free supercommutative algebra over `ℚ`: SymplecticFieldTheory §0.3.
- Already in the libraries at the pins and used as they stand: the exterior algebra with its grading
  and contraction, Taylor polynomials, the nilpotent exponential, the `L²` Fourier transform,
  Sobolev membership and tilted measures (Mathlib); Brownian motion in an inner product space,
  Brownian bridges, the dimension of symmetric powers, the compact group `SU(N)` and the spatial
  tensor product of von Neumann algebras (Tau Ceti). The
  names are in the supplier contracts below.

It does not treat the theorems of the papers it serves: existence and uniqueness of Pekar
minimisers, ultraviolet stability of the Fröhlich Hamiltonian, the strong-coupling and
effective-mass theorems and Spohn's equivalence, the Kawahigashi–Longo–Müger and
Carpi–Kawahigashi–Longo–Weiner theorems, the Lieb–Solovej inequality and its cases of equality, and
supersymmetric localisation. Each is recorded where a definition meets it. Nor does it define the
rest of the vocabulary of two of them: the unitary modules of a vertex operator algebra with their
smeared intertwining operators, the energy bounds, strong intertwining property and strong braiding
of those operators (Gui, §1.2, Theorem II), and the arboreal gas on a weighted graph
(Bauerschmidt–Crawford–Helmuth, §1.1, (1.1)); they belong to the roadmaps that state those theorems.

## Exact supplier contracts

### From Mathlib

`ExteriorAlgebra`, `ExteriorAlgebra.gradedAlgebra` (the exterior algebra and its grading by degree),
`CliffordAlgebra.contractLeft` (contraction, the Grassmann derivative at the zero quadratic form),
`Matrix.det`, `iteratedDeriv`, `taylorWithinEval`, `IsNilpotent`, `Matrix.specialUnitaryGroup`,
`PiTensorProduct`, `MeasureTheory.Measure.haar`, `MeasureTheory.Measure.tilted`,
`MeasureTheory.lintegral`, `MeasureTheory.convolution`, `MeasureTheory.integral_fun_norm_addHaar`,
`TemperedDistribution.MemSobolev`, `MeasureTheory.Lp.fourierTransformₗᵢ` (the unitary Fourier
transform on `L²`, `Mathlib/Analysis/Fourier/LpSpace.lean`), `ExteriorAlgebra.algebraMapInv` (the
degree-`0` part), `IsNilpotent.exp` (the exponential of a nilpotent element,
`Mathlib/RingTheory/Nilpotent/Exp.lean`), `ContinuousLinearMap.IsPositive`, `LinearMap.trace`,
`MeasureTheory.Measure.IsMulLeftInvariant`, `Real.negMulLog`, `VonNeumannAlgebra`, `Circle`,
`CategoryTheory.BraidedCategory`, `LinearPMap.closure`, `fourierCoeff`. Mathlib's
`ProbabilityTheory.IsBrownianReal` is real-valued; the three-dimensional process is Tau Ceti's.

### From Tau Ceti

`TauCeti.Probability.IsBrownian` (Brownian motion with values in an inner product space, a centred
Gaussian process with covariance `min(s, t)⟨u, v⟩` and almost surely continuous paths,
`TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean`),
`TauCeti.brownianBridge`, `SymmetricPower.finrank_eq_choose` (the dimension `C(N + M − 1, M)`),
`TauCeti.SU2.isIrreducible_symPower`, `Matrix.pfaffian` (the signed sum over perfect matchings,
`TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.lean`), the compact topological group
structure on `Matrix.specialUnitaryGroup n 𝕜` (its topological group and compact space instances,
with `TauCeti.Matrix.isCompact_specialUnitaryGroup`, `TauCeti/Topology/Algebra/UnitaryGroup.lean`),
used for the Haar probability of 6.1–6.3, and
`VonNeumannAlgebra.spatialTensor` (the spatial tensor product of von Neumann algebras on the
completed Hilbert tensor product, with `VonNeumannAlgebra.IsFactor.spatialTensor` and the
commutation laws `VonNeumannAlgebra.commutant_spatialTensor_top_right` and
`VonNeumannAlgebra.spatialTensor_commutant_le_commutant_spatialTensor`,
`TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`), realising `⊗̄` in 4.3.

### From TauCetiRoadmap.QuantumFoundations

§3.3 (density operators), §6.1 (tensor products), §6.2 (the symmetric subspace and `P₊`), §6.3 (Fock
space, `Γ`, `dΓ`, `N`), §6.4 (creation and annihilation, the CCR, the domain bound), §7.2
(projective unitary representations), §8.1 (momentum and the transform adapter), §8.2 (the free
Hamiltonian `−Δ/(2m)`), §8.5 (the field momentum `P_f = dΓ(P)`, the total momentum as the generator
of the joint translations, the Lee–Low–Pines unitary taking the total momentum to multiplication by
`p`, and the decomposability of bounded operators commuting with the joint translations; for
`d ≥ 1`, used at `d = 3`), §8.6 (the joint spectrum of strongly commuting momenta and a Hamiltonian,
the energy–momentum relation, the effective mass of a function on a neighbourhood of `0` in `ℝ^d`,
with values in `[0, ∞]`, and the inverse-curvature formula for radial functions twice differentiable
at `0`).

### From TauCetiRoadmap.OperatorTheory/UnboundedOperators

§2.3 (strong commutation), §2.5 (the joint spectral measure of strongly commuting self-adjoint
operators), §4.7 (closed forms and their operators), §5.1 (cores).

### From TauCetiRoadmap.SchrodingerOperatorsAndSpectralTypes

§2.1 (the bottom of the spectrum), §2.3 (Kato–Rellich with a lower bound), Layer 4 (`H²(ℝ^d)`, the
free Laplacian and its form domain `H¹(ℝ^d)`).

### From TauCetiRoadmap.PDE

Layer 1 (Sobolev spaces).

### From TauCetiRoadmap.RieszPotentialTheory

§1.2 (the composition formula of Riesz potentials, which gives `v∗v = |x|⁻¹`).

### From TauCetiRoadmap.CriticalDispersiveScattering

§1.2 (the diamagnetic inequality and the exterior Hardy bound
`∫_(|x|≥R)|f|²|x|⁻² ≤ (2/(d − 2))²∫_(|x|≥R)|∇f|²` for `f ∈ Ḣ¹`, `d ≥ 3`, used at `d = 3` with
`R → 0`).

### From TauCetiRoadmap.StochasticCalculus

§1.2 (Wiener measure on `C₀([0, T]; V)` for finite-dimensional real inner product spaces `V`), §1.4
(orthogonal invariance, scaling and Brownian bridges), §5.4 (stochastic exponentials: the
expectation bound for nonnegative exponential supermartingales and Novikov's criterion).

### From TauCetiRoadmap.WienerChaosAndMalliavinCalculus

WienerChaosAndMalliavinCalculus §7.4 (the Clark–Ocone formula for a Brownian motion `B` in `ℝ^d` on
`[0, T]`: every square-integrable adapted `ℝ^d`-valued process `u` is in the domain of the
divergence and its Itô integral is a divergence of `u`, which is the only one, so that it is
`δ(u)`, when `B` generates the σ-algebra of the probability space up to null sets; and
`F = E F + Σ_j∫₀ᵀE[D^(j)_tF | 𝓕_t]dB^j_t` for `F ∈ 𝔻¹,²` measurable for the Brownian σ-algebra;
used at `d = 3` for the regularised interactions `F = αI_T^ε` of 3.2),
§4.2 (the Sobolev space `𝔻¹,²` as the domain of the closure of the derivative of smooth cylinder
functionals, used to put `αI_T^ε` in `𝔻¹,²`).

### From TauCetiRoadmap.VonNeumannAlgebras

Layer 1 (von Neumann algebras), Layer 2 (Hilbert and spatial tensor products), Layer 3 (type I
factors), Layer 4 (normal representations, and the unitary identification of the Hilbert–Schmidt
operators `H → K` with `K ⊗̄ conjugate(H)`, for 4.3), Layer 10 (affiliated operators), §11.2
(tensor products of weights), §11.3 (the standard form and the commutation theorem
`(M ⊗̄ N)′ = M′ ⊗̄ N′`), §11.4 (operator-valued weights and spatial derivatives).

### From TauCetiRoadmap.Subfactors

Layer 1 (correspondences and Connes fusion), §2.4 (statistical dimension of bifinite bimodules),
§2.5 (the inverse operator-valued weight, the index of an expectation and, for II₁ factors, the
minimal index), §2.7 (the tensor products of normal faithful semifinite operator-valued weights, of
spatial derivatives and of inverse weights, for unital inclusions of von Neumann algebras with no
factor or trace hypothesis; for factors, `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)`). Section 2.7 rests on
Haagerup's theorem on composite weights, that for a normal faithful semifinite operator-valued
weight `T : M₊ → N̂₊` and faithful normal semifinite weights `ψ, ψ′` on `N` the weight `ψ ∘ T` is
faithful normal semifinite with `σ_t^(ψ∘T)|_N = σ_t^ψ` and `(D(ψ′ ∘ T) : D(ψ ∘ T))_t =
(Dψ′ : Dψ)_t` (Hiai, Proposition 8.6 and Theorem 8.7, p. 71, proved through Theorem 8.10 and Lemma
8.14), and on the determination of a weight by its Connes cocycle with respect to a fixed one (Hiai,
Proposition 9.6, p. 86), both of which it states.

### From TauCetiRoadmap.CategoricalOperatorAlgebras

§CA1a (C*-categories), §CA2a (C*-tensor categories and conjugates), §CA9 (the dimension of
endomorphisms of properly infinite factors, for comparison).

### From TauCetiRoadmap.GeometricTopology

§3.1 (the topological group `Diff(M)` of a compact manifold and its open and closed
orientation-preserving subgroup `Diff⁺(M)`, used for `M = S¹`).

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

§1.6 (`PU(1, 1) ≅ PSL(2, ℝ)` as topological groups, by the Cayley transform).

### From TauCetiRoadmap.RelativisticQuantumFieldTheory

§§4.2, 4.4 and 4.6 (Haag–Kastler nets, the passage from fields to bounded nets, and the
four-dimensional category of transportable finite-statistics endomorphisms with its reconstruction),
for comparison.

### From TauCetiRoadmap.BraidedFusionAndModularData

§0.1 (centralisers and the transparent centre) and §1.2 (triviality of the transparent centre and
factorizability, the nondegeneracy of the braiding).

### From TauCetiRoadmap.VertexOperatorAlgebrasAndTensorCategories

Layer 0 (conformal vertex operator algebras and their Virasoro modes) and Layer 1 (modules and
contragredients, with invariant bilinear forms).

### From TauCetiRoadmap.RepresentationTheory/CompactGroups

§0.1 (Haar probability on a compact group) and §2.3 (Schur's lemma).

### From TauCetiRoadmap.GeometricQuantization

§5.2 (the dimension `binomial(n + k, n)` of `Sym^k`).

### From TauCetiRoadmap.SegalBargmannSpaceAndCoherentStates

§§3.2 and 3.3 (Glauber coherent states, their resolution of the identity with the measure
`π⁻¹d²α`, and the Husimi distribution of Layer 3, Examples).

### From TauCetiRoadmap.TimeFrequencyAnalysis

§4.4 (the Berezin transform of a family of time–frequency shifts), for comparison.

### From TauCetiRoadmap.QuadraticMajoranaHamiltonians

Layer 1 (Pfaffians, with §1.1's value on `Fin 4`).

### From TauCetiRoadmap.SymplecticFieldTheory

§0.3 (the free supercommutative algebra over `ℚ`), for comparison.

### From TauCetiRoadmap.NoncompactQuantumSymmetry

§P.5 (the unitary Fourier transform `F₁` at `ℏ = 1`), for the Conventions.

## References

- [Sellke24] M. Sellke, *Almost quartic lower bound for the Fröhlich polaron's effective mass via
  Gaussian domination*, Duke Math. J. 173 (2024); arXiv:2212.14023.
- [BrooksSeiringer24] M. Brooks, R. Seiringer, *The Fröhlich polaron at strong coupling, Part II:
  energy-momentum relation and effective mass*, Publ. Math. IHÉS 140 (2024); arXiv:2211.03353.
- [BrooksSeiringer22a] M. Brooks, R. Seiringer, *The Fröhlich polaron at strong coupling, Part I:
  the quantum correction to the classical energy*, Comm. Math. Phys. 404 (2023); arXiv:2207.03156.
- [Brooks26] M. Brooks, *Proof of the Landau–Pekar formula for the effective mass of the polaron at
  strong coupling*, Invent. Math. 246 (2026); arXiv:2409.08835.
- [Seiringer21] R. Seiringer, *The polaron at strong coupling*, Rev. Math. Phys. 33 (2021);
  arXiv:1912.12509.
- [DybalskiSpohn20] W. Dybalski, H. Spohn, *Effective mass of the polaron, revisited*, Ann. Henri
  Poincaré 21 (2020); arXiv:1908.03432.
- [BleyThomas17] G. A. Bley, L. E. Thomas, *Estimates on functional integrals of quantum mechanics and
  non-relativistic quantum field theory*, Comm. Math. Phys. 350 (2017); arXiv:1512.00356.
- [Spohn87] H. Spohn, *Effective mass of the polaron: a functional integral approach*, Ann. Physics
  175 (1987).
- [Gui26] B. Gui, *Unbounded field operators in categorical extensions of conformal nets*, Invent.
  Math. 244 (2026); arXiv:2001.03095.
- [CKLW18] S. Carpi, Y. Kawahigashi, R. Longo, M. Weiner, *From vertex operator algebras to conformal
  nets and back*, Mem. Amer. Math. Soc. 254 (2018); arXiv:1503.01260.
- [KLM01] Y. Kawahigashi, R. Longo, M. Müger, *Multi-interval subfactors and modularity of
  representations in conformal field theory*, Comm. Math. Phys. 219 (2001); arXiv:math/9903104.
- [Kawahigashi15] Y. Kawahigashi, *Conformal field theory, tensor categories and operator algebras*,
  J. Phys. A 48 (2015); arXiv:1503.05675.
- [BDH88] M. Baillet, Y. Denizeau, J.-F. Havet, *Indice d'une espérance conditionnelle*, Compositio
  Math. 66 (1988). Remarque 3.8 and Propositions 3.22 and 3.28, for the agreement of the two indices
  in 4.5.
- [LiebSolovej16] E. H. Lieb, J. P. Solovej, *Proof of the Wehrl-type entropy conjecture for
  symmetric SU(N) coherent states*; arXiv:1506.07633.
- [NicolaRiccardiTilli26] F. Nicola, F. Riccardi, P. Tilli, *The Wehrl-type entropy conjecture for
  symmetric SU(N) coherent states: cases of equality and stability*, Duke Math. J. 175 (2026);
  arXiv:2412.10940.
- [BauerschmidtCrawfordHelmuth24] R. Bauerschmidt, N. Crawford, T. Helmuth, *Percolation transition
  for random forests in d ≥ 3*, Invent. Math. 237 (2024); arXiv:2107.01878.
- [BCHS21] R. Bauerschmidt, N. Crawford, T. Helmuth, A. Swan, *Random spanning forests and hyperbolic
  symmetry*; arXiv:1912.04854.
- [BBS19] R. Bauerschmidt, D. C. Brydges, G. Slade, *Introduction to a renormalisation group method*,
  Lecture Notes in Math. 2242 (2019); arXiv:1907.05474.
- [Hiai20] F. Hiai, *Concise lectures on selected topics of von Neumann algebras*, 2020;
  arXiv:2004.02383. Proposition 8.6, Theorems 8.7 and 8.10, Lemma 8.14 and Proposition 9.6, for the
  composite weights of Subfactors §2.7 (supplier contracts).
