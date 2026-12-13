# Roadmap: orthogonal polynomials on the unit circle

**Summary.** A probability measure `μ` on the unit circle that no finite set carries has monic
orthogonal polynomials `Φₙ` in `L²(μ)`, and they obey Szegő's recursion
`Φₙ₊₁(z) = z Φₙ(z) − conj(αₙ) Φₙ*(z)` with the reversed polynomial `Φₙ*(z) = zⁿ conj(Φₙ(1/conj z))`.
The numbers `αₙ = −conj(Φₙ₊₁(0))`, the Verblunsky coefficients, play for the circle the part the
Jacobi parameters play for the line. This roadmap proves:

- the recursion, `‖Φₙ‖² = ∏_{j<n} (1 − |αⱼ|²)`, `|αₙ| < 1`, the zeros of `Φₙ` in the open disc,
  the extremal property of `Φₙ`, and the Toeplitz determinant
  `det (c_{j−k})_{j,k<n} = ∏_{j<n} ‖Φⱼ‖²` for the moments `c_k = ∫ zᵏ dμ`;
- Geronimus' theorem: the Schur parameters of the Schur function of `μ` are the `αₙ`;
  Verblunsky's theorem: `μ ↦ (αₙ)` is a bijection from nontrivial probability measures onto
  sequences in the open disc, and a measure carried by exactly `N + 1` points corresponds to
  `α₀, …, α_{N−1}` in the open disc with `|α_N| = 1`; the Bernstein–Szegő approximations
  `‖Φₙ‖² |Φₙ|⁻² dm` keep `α₀, …, αₙ₋₁`, have all later coefficients `0`, and converge weakly to `μ`;
- the Christoffel–Darboux formula and the Christoffel function; the paraorthogonal polynomials
  `z Φₙ − conj(β) Φₙ*`, `|β| = 1`, whose `n + 1` zeros are distinct points of the circle carrying a
  positive quadrature exact for `zᵏ`, `|k| ≤ n`; the CMV matrix, a five-diagonal unitary matrix
  built from `2 × 2` blocks of the `αₙ`, which is the matrix of multiplication by `z` in the
  orthonormalized Laurent basis `1, z, z⁻¹, z², …` and whose top left `n × n` block has
  characteristic polynomial `Φₙ`;
- Szegő's theorem: for `dμ = w dm + dμₛ`, `∏_{j<n} (1 − |αⱼ|²) → exp ∫ log w dm`, and to `0`
  unless `w > 0` almost everywhere with `log w` integrable, whatever the singular part; the
  Kolmogorov–Krein theorem that polynomials are dense in `L²(μ)` exactly when `∑ |αₙ|² = ∞`; the
  Szegő function `D` with Szegő's asymptotics `φₙ* → D⁻¹` locally uniformly on the disc and the
  limit `(1 − |ζ|²) |D(ζ)|²` of the Christoffel function; and Szegő's strong theorem for the
  weights `|p|⁻²`, `p` a polynomial of degree `m` without zeros on the circle, in the exact form
  `Dₙ(w) e^{−n L̂(0)} = exp ∑_{k≥1} k |L̂(k)|²` for every size `n ≥ m`, `L = log w`.

The roadmap is a synthesis of Simon's survey *OPUC on one foot*, Golinskii's chapter on
orthogonal polynomials on the unit circle in the *Encyclopedia of Special Functions*, Khrushchev's
*Orthogonal Polynomials and Continued Fractions* (Chapter 8), Ismail's
*Classical and Quantum Orthogonal Polynomials in One Variable* (Chapter 8) and Nikolski's
*Toeplitz Matrices and Operators* (§§5.6–5.7). The layers follow proof dependency, not any one of
them: Simon's induction proves Geronimus' and Verblunsky's theorems together from Schur's theorem,
Khrushchev's argument gives Szegő's theorem with an arbitrary singular part, and Nikolski's
Cauchy-determinant computation gives the exact strong theorem.

The nearest roadmaps and library areas are these.
[PositiveDefiniteSequencesAndToeplitzForms](../PositiveDefiniteSequencesAndToeplitzForms/README.md)
owns Toeplitz sections, circle moments and their positivity (§§3.1–3.4) and the truncated
trigonometric moment problem (Layer 5); this roadmap uses the Tau Ceti implementation of its
§§3.1–3.2 and consumes its §5.3. [NevanlinnaPickInterpolation][npi] owns Schur functions, the
Schur algorithm and Schur's theorem (its §§1.1–2.4, with §§1.1–1.3 in Tau Ceti); Layer 2 consumes
them and owns their link to measures.
[ToeplitzOperators](../OperatorTheory/ToeplitzOperators/README.md) owns Toeplitz operators on the
Hardy space, and Tau Ceti owns the Herglotz representation and the boundary Hardy space that
Layers 2 and 4 use. On the real line,
[SpecialFunctionsOrthogonalPolynomialsGeneral][sfopg]
owns orthogonal polynomials of measures on `ℝ`, and leaves the Szegő class to a roadmap on the
circle; the roadmap on stationary time series and linear prediction owns the real Durbin–Levinson
algorithm.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/`.

## How to read the build

Layer 1 defines the monic orthogonal polynomials of a measure on the circle by Gram–Schmidt and
proves the Szegő recursion with its consequences: norms, zeros, the extremal property and the
Toeplitz determinants. Layer 2 identifies the Verblunsky coefficients with the Schur parameters
of the measure (Geronimus) and proves that they parametrize the measures (Verblunsky), with the
Bernstein–Szegő approximations. Layer 3 uses Layers 1–2 for kernels, paraorthogonal polynomials
and the CMV matrix. Layer 4 proves Szegő's theorems; its routes use Layers 1–3 and the Hardy
space of Tau Ceti. Each subsection has bold headlines with a Lean name, a locator with its printed
page or a proof route, and a *Needs:* line; each layer ends with **Checks.** and *Dependencies*.
The numbers in the Checks are recomputed from the definitions at 50 significant digits (40 for
§4.4, where they come from numerical quadrature).

## Conventions

- **Measures and inner product.** Measures live on Mathlib's `Circle`. The inner product of
  `L²(μ)` is antilinear in its first argument, `polyInner μ p q = ∫ conj(p z) q z dμ`, as in
  Simon. Normalized arc length is `arcMeasure`, the measure `TauCeti.circleDensityMeasure` with
  density `1`. A measure is *nontrivial* (`IsNontrivial`) when no finite set carries it, the
  condition `μ sᶜ ≠ 0` for every finite `s` that Tau Ceti's
  `MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff` uses.
- **Polynomials.** `monicOP μ n` is Gram–Schmidt applied to `1, X, X², …` in `L²(μ)`. With Lean's
  division by zero the definition needs no hypothesis; for a measure carried by `N + 1` points the
  polynomials of degree at most `N + 1` are the true ones, and later ones are not used. The
  reversed polynomial of degree `n` is `reversedPoly n p`: conjugate the coefficients and reflect
  them at `n`, so `reversedPoly n p (z) = zⁿ conj(p(1/conj z))`. The orthonormal polynomials are
  `φₙ = Φₙ / ‖Φₙ‖` and are written through `Φₙ` and `verblunskyProd`.
- **Verblunsky coefficients.** `verblunsky μ n = −conj(Φₙ₊₁(0))`, Simon's and Golinskii's
  convention, and `verblunskyProd μ n = ∏_{j<n} (1 − |αⱼ|²)`. Khrushchev writes `aₙ` for the
  same numbers.
- **Moments and Toeplitz determinants.** `MeasureTheory.Measure.circleMoment`, written
  `circleMoment μ k = ∫ zᵏ dμ` for `k : ℤ`, and `TauCeti.toeplitzSection`, where
  `toeplitzSection φ n` has entry `φ (j − k)` in row `j` and column `k`, are Tau Ceti's
  (`TauCeti/Analysis/PositiveDefinite/`), the definitions of
  PositiveDefiniteSequencesAndToeplitzForms §§3.1–3.2. The Gram matrix `⟨zʲ, zᵏ⟩ = c(k − j)` is the
  transpose of the section, with the same determinant. Here `Dₙ` is the determinant of size `n`;
  Simon, Golinskii, Khrushchev and Nikolski write `Dₙ` for size `n + 1`.
- **Schur functions.** `TauCeti.IsSchurFunction` and `TauCeti.schurStep`
  (`TauCeti/Analysis/Complex/Pick/Schur.lean`) are the definitions of
  [NevanlinnaPickInterpolation][npi] §§1.1–1.2, and `schurParam` is a verbatim copy of its §2.1.
  The Schur function of `μ` is `measureSchur μ`, built from Tau Ceti's Herglotz transform
  `μ.herglotzTransform w = ∫ (z + w)/(z − w) dμ(z)`.
- **Weights and junk values.** `weight μ` is the Radon–Nikodym derivative of `μ` with respect to
  `arcMeasure`, converted to a real number. `Real.log 0 = 0` in Mathlib, so the Szegő condition
  (`SzegoCondition`) asks both that the weight be positive almost everywhere and that its logarithm
  be integrable; without the first conjunct a weight vanishing on half the circle would give the
  junk value `exp(½ log 2) > 1` for a limit that is `0` (Checks of Layer 4). Fourier coefficients
  are `circleFourier f k = ∫ z⁻ᵏ f(z) dm`.
- **CMV matrices.** Infinite matrices are functions `ℕ → ℕ → ℂ`. With `ρ = √(1 − |α|²)`,
  `cmvTheta α = [[conj α, ρ], [ρ, −α]]`, `cmvL` is `Θ(α₀) ⊕ Θ(α₂) ⊕ ⋯`, `cmvM` is
  `1 ⊕ Θ(α₁) ⊕ Θ(α₃) ⊕ ⋯` and `cmvMatrix = L M` (Simon's convention); every row of `L` has at most
  two nonzero entries, so the product is a finite sum.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.OrthogonalPolynomialsOnTheUnitCircle`.

## Layer 1: monic orthogonal polynomials and the Szegő recursion

### 1.1 Gram–Schmidt and the extremal property

**Definitions.** `arcMeasure`, `IsNontrivial`, `polyInner`, `monicOP` (see *Conventions*).

- **Orthogonality** (`monicOP_monic_and_orthogonal`): for a finite measure, `Φₙ` is monic of
  degree `n` and `⟨zᵏ, Φₙ⟩ = 0` for `k < n` (Simon, *OPUC on one foot*, §2; Golinskii,
  p. 200). No nontriviality is needed: a `Φₖ` of norm `0` vanishes `μ`-almost everywhere, so
  dropping it from the projection changes nothing.
- **Extremal property** (`polyInner_monicOP_le`): among monic polynomials of degree `n`, `Φₙ` has
  the least norm in `L²(μ)` (Golinskii, Theorem 9.1.1, p. 201).

*Proof route.* Induction on `n` with the Hermitian symmetry of `polyInner`: each subtracted
projection is orthogonal to the earlier `Φₖ`, and the `Φₖ`, `k < n`, span the polynomials of degree
less than `n` up to a `μ`-null part. For the extremal property, `P − Φₙ` has degree less than `n`,
so `‖P‖² = ‖Φₙ‖² + ‖P − Φₙ‖²`.

*Needs:* Mathlib `Polynomial.Monic`; Tau Ceti `TauCeti.integral_circleDensityMeasure`.

### 1.2 The Szegő recursion

**Definitions.** `reversedPoly`, `verblunsky`.

- **Szegő recursion** (`monicOP_succ`): for a nontrivial finite measure,
  `Φₙ₊₁ = z Φₙ − conj(αₙ) Φₙ*` and `Φₙ₊₁* = Φₙ* − αₙ z Φₙ` (Simon, (2.17) and (2.27), §2;
  Golinskii, (9.2.1) and (9.2.3), p. 202; Khrushchev, (8.34), p. 333).
- Target in prose: Geronimus' uniqueness theorem, that `Φ_N` determines `Φ₀, …, Φ_{N−1}` and
  `α₀, …, α_{N−1}` through the inverse recursion `z Φₙ = ρₙ⁻² (Φₙ₊₁ + conj(αₙ) Φₙ₊₁*)` (Simon,
  Theorem 2.4 and (2.30); Golinskii, p. 202).

*Proof route.* `Φₙ₊₁ − z Φₙ` has degree at most `n` and is orthogonal to `z, …, zⁿ`, because
`⟨zʲ, z Φₙ⟩ = ⟨zʲ⁻¹, Φₙ⟩` on the circle. The map `p ↦ reversedPoly n p` is antiunitary on the
polynomials of degree at most `n` (since `|z| = 1` on the circle) and carries the orthogonal
complement of `1, …, zⁿ⁻¹` onto that of `z, …, zⁿ`; for a nontrivial measure these polynomials are
`n + 1` independent vectors, so that complement is the line through `Φₙ*`. The constant is read off
at `0`, where `Φₙ*(0) = 1`. The reversed form is the image of the first under
`reversedPoly (n + 1)`.

*Needs:* 1.1; Mathlib `Polynomial.reflect`, `Polynomial.coeff_reflect`.

### 1.3 Norms and the Verblunsky coefficients

**Definition.** `verblunskyProd μ n = ∏_{j<n} (1 − |αⱼ|²)`.

- **Norms** (`norm_verblunsky_lt_one_and_polyInner`): for a nontrivial probability measure,
  `|αₙ| < 1` for every `n` and `‖Φₙ‖² = ∏_{j<n} (1 − |αⱼ|²)` (Simon, Theorem 2.1, §2; Golinskii,
  (9.2.4), p. 202).

*Proof route.* Simon's: multiplication by `z` is unitary, `Φₙ* ⊥ Φₙ₊₁` and `‖Φₙ*‖ = ‖Φₙ‖`, so the
recursion gives `‖Φₙ‖² = ‖Φₙ₊₁‖² + |αₙ|² ‖Φₙ‖²`. A nonzero polynomial vanishes at finitely many
points, so `‖Φₙ‖ > 0` for a nontrivial measure, and `‖Φ₀‖² = μ(univ) = 1`.

*Needs:* 1.2.

### 1.4 Zeros

- **Zeros in the disc** (`norm_lt_one_of_isRoot_monicOP`): for a nontrivial finite measure every
  zero of `Φₙ` lies in the open unit disc (Simon, Theorem 4.1, §4; Golinskii, p. 200;
  Khrushchev, Lemma 8.30, p. 342).

*Proof route.* Golinskii's: if `Φₙ(z₀) = 0` write `Φₙ = (z − z₀) P` with `deg P = n − 1`. Then
`Φₙ ⊥ P`, so `‖z P‖² = ‖Φₙ + z₀ P‖² = ‖Φₙ‖² + |z₀|² ‖P‖²`, and `‖z P‖ = ‖P‖` gives
`(1 − |z₀|²) ‖P‖² = ‖Φₙ‖² > 0`.

*Needs:* 1.1, 1.3.

### 1.5 Toeplitz determinants

- **Toeplitz determinants** (`det_toeplitzSection_circleMoment`): for a nontrivial probability
  measure, `det (toeplitzSection (circleMoment μ) n) = ∏_{j<n} ∏_{i<j} (1 − |αᵢ|²)` (Simon, (8.1),
  §8; Golinskii, §9.3, p. 207; Khrushchev, (8.61), p. 339, with (8.71), p. 341).
- Target in prose: the first Szegő limit theorem for Toeplitz determinants, `Dₙ₊₁/Dₙ = ‖Φₙ‖²`
  decreases and `Dₙ^{1/n}` has the same limit (Golinskii, (9.3.1), p. 207; Nikolski, §5.6.1,
  p. 271); it is this headline with 1.3 and Cesàro's lemma.

*Proof route.* The Gram matrix of `1, z, …, zⁿ⁻¹` is the transpose of the Toeplitz section. The
change of basis to `Φ₀, …, Φₙ₋₁` is unitriangular, so the Gram determinant equals that of the
diagonal Gram matrix of the `Φⱼ`, which is `∏ ‖Φⱼ‖²`; conclude with 1.3.

*Needs:* 1.1, 1.3; Tau Ceti `TauCeti.toeplitzSection`, `MeasureTheory.Measure.circleMoment`;
Mathlib `Matrix.det_mul`, `Matrix.det_transpose`.

### Checks

Here `½m + ½δ₁` is half arc length plus half the Dirac mass at `1`, and the exponential example
is `e^{2a cos θ} dm / I₀(2a)` with `a = 0.7`.

- `arcMeasure` has total mass `1` and `∫ zᵏ d(arcMeasure) = 0` for `k ≠ 0`, by
  `TauCeti.circleAverage_sub_zpow`.
- `arcMeasure` with the factor `(2π)⁻¹` dropped from its density has mass `2π`, not `1`
  (negative control on the normalization).
- `arcMeasure` and `½m + ½δ₁` are nontrivial; `δ_ζ` and `(δ₁ + δ₋₁)/2` are not.
- A measure with countably many atoms of masses `2⁻ᵏ` at distinct points is nontrivial, though
  its support is not the circle (negative control against reading `IsNontrivial` as full support).
- `polyInner μ 1 1 = μ(univ)` and `polyInner μ (Xʲ) (Xᵏ) = circleMoment μ (k − j)`.
- `polyInner μ (C I) 1 = −I · μ(univ)`: antilinear in the first argument (negative control on the
  opposite convention).
- For `arcMeasure`, `Φₙ = Xⁿ`; for `δ_ζ`, `Φ₁ = X − ζ`; for `½m + ½δ₁`, `Φ₁ = X − ½`.
- For two atoms (masses `0.6`, `0.4` at `e^{0.2iπ}`, `e^{−0.7iπ}`) the orthogonality of
  `monicOP_monic_and_orthogonal` holds for `n = 2, 3, 4` (errors below `10⁻⁵⁰`), while the
  recursion of `monicOP_succ` fails at `n = 3` (error `0.282`): nontriviality is needed there and
  not in 1.1.
- `reversedPoly 1 (X − a) = 1 − conj(a) X`, and `reversedPoly 2 (X − a) = X − conj(a) X²`: the
  degree index matters.
- `|reversedPoly n p (w)| = |p(w)|` on the circle for `natDegree p ≤ n`; reflecting without
  conjugating gives `1 − a X`, and at `a = 0.3 + 0.4i`, `w = e^{0.9i}` the moduli differ by
  `0.72588029` (negative control).
- `verblunsky` of `arcMeasure` is `0`; of `δ_ζ` it is `α₀ = conj ζ` with `|α₀| = 1`; of
  `½m + ½δ₁` it is `αₙ = 1/(n + 2)`.
- Without the conjugation, `−Φₙ₊₁(0)` in place of `αₙ` breaks the recursion for the weight
  `|1 − (0.3 + 0.5i) z|² e^{2a cos(θ − 0.4)}` (error `1.11`; negative control).
- `verblunskyProd` of `arcMeasure` is `1`; of `½m + ½δ₁` it is `(n + 2)/(2(n + 1))`; of the two-atom
  measure it is `0` from `n = 2` on.
- For `μ = 2 · arcMeasure`, `‖Φ₀‖² = 2 ≠ verblunskyProd μ 0 = 1`: the probability normalization is
  needed in 1.3 and 1.5 (negative control).
- The recursion, the norm formula and `det (toeplitzSection (circleMoment μ) n) = ∏ ‖Φⱼ‖²` hold to
  `10⁻⁵⁰` for `½m + ½δ₁`, the exponential example, three atoms and `arcMeasure`; for the
  exponential example the determinants of sizes `0, 1, 2, 7` are `1`, `1`, `0.674617829886915`,
  `0.0747878038684891`, and for `½m + ½δ₁` sizes `2` and `7` give `0.75` and `0.0625`.
- The determinants of size `n + 1` (Simon's `Dₙ`) are not `∏_{j<n} ‖Φⱼ‖²`: for the exponential
  example at `n = 1` they are `0.674617829887` and `1` (negative control on the index).
- The largest modulus of a zero of `Φ₇` is `0.967689763901` for `½m + ½δ₁` and `0.248244872837`
  for the exponential example.

### Dependencies

Layer 1 uses Tau Ceti's moments, Toeplitz sections and measures on the circle; no other layer.

## Layer 2: Geronimus' and Verblunsky's theorems

### 2.1 Geronimus' theorem

**Definition.** `measureSchur μ z = (F(z) − 1)/(z (F(z) + 1))` for `z ≠ 0` and `F′(0)/2` at
`0`, where `F = μ.herglotzTransform` is the Carathéodory function of `μ`.

- **Schur function of a measure** (`isSchurFunction_measureSchur`): for a probability measure,
  `measureSchur μ` is a Schur function (Khrushchev, Theorem 8.2, p. 323; Simon, (2.4)–(2.5),
  §2).
- **Geronimus' theorem** (`schurParam_measureSchur`): for a nontrivial probability measure the
  Schur parameters of `measureSchur μ` are the Verblunsky coefficients (Simon, Theorem 3.1, §3;
  Khrushchev, Theorems 8.20–8.21, p. 335).
- Target in prose: for a probability measure carried by exactly `N + 1` points, `z · measureSchur μ`
  is a finite Blaschke product of degree `N + 1`, so the Schur parameters `γ₀, …, γ_{N−1}` lie in
  the open disc and `|γ_N| = 1` (Simon, (2.9), §2); and `γₙ = αₙ` for `n ≤ N`.

*Proof route.* Schur function: `F = μ.herglotzTransform` is holomorphic on the disc with
`Re F ≥ 0` and `F(0) = 1`, so `g = (F − 1)/(F + 1)` maps the disc into the closed disc with
`g(0) = 0`, and the Schwarz lemma gives `|g(z)| ≤ |z|`; `g(z)/z` extends holomorphically by
`g′(0) = F′(0)/2`.

Finite support: for `μ = ∑ mⱼ δ_{zⱼ}` the function `F(w) = ∑ mⱼ (zⱼ + w)/(zⱼ − w)` is rational of
degree `N + 1` with `Re F > 0` on the open disc and `Re F = 0` on the circle off the atoms, so
`z f = (F − 1)/(F + 1)` is rational, holomorphic near the closed disc and of modulus one on the
circle. Divided by the finite Blaschke product of its zeros in the disc it has no zero near the
closed disc and modulus one on the circle, so it is a constant of modulus one by the maximum
modulus principle applied to it and its inverse (the argument of NevanlinnaPickInterpolation
§2.4). That roadmap's §2.4 then gives the parameters. The equality `γₙ = αₙ` for
`n ≤ N` is the last step of the next paragraph, applied to `μ`: both formulas for
`conj(c_{n+1})` hold for it when `n ≤ N`, by the prose target of 2.2.

Geronimus' theorem, by Simon's induction (proof of Theorem 3.1, §3). Write `c_k = ∫ zᵏ dμ`, so that
`F(w) = 1 + 2 ∑_{k≥1} conj(c_k) wᵏ`; Simon's moments are the conjugates `conj(c_k)`. Verblunsky's
formula (Simon, (3.12)) says that `conj(c_{n+1}) − αₙ ∏_{j<n} (1 − |αⱼ|²)` is a polynomial `Pₙ` in
`α₀, …, αₙ₋₁` and their conjugates, the same for every nontrivial probability measure; it follows
from 1.2 and `⟨Φₙ*, 1⟩ = ‖Φₙ‖²`. Schur's expansion of `F = (1 + z f)/(1 − z f)` gives
`conj(c_{n+1}) − γₙ ∏_{j<n} (1 − |γⱼ|²) = Qₙ(γ₀, …, γₙ₋₁)` for another universal polynomial `Qₙ`
(Simon, (3.6)–(3.7)). Suppose `αⱼ = γⱼ` for `j < n` for every nontrivial measure. Fix one, with
first parameters `a₀, …, aₙ₋₁`. For each `g` in the open disc, the sequence
`a₀, …, aₙ₋₁, g, 0, 0, …` is the parameter sequence of a Schur function `f`
(NevanlinnaPickInterpolation §2.3), which is not a finite Blaschke product (its §2.4); Tau Ceti's
Herglotz representation of `(1 + z f)/(1 − z f)` gives a probability measure with Schur function
`f`, which is nontrivial by the finite-support target. Its value of `conj(c_{n+1})` is `g R + Qₙ(a)`
with `R = ∏ (1 − |aⱼ|²) > 0`, and also lies in the closed disc of centre `Pₙ(a)` and radius `R`,
because its `αₙ` lies in the open disc (1.3). So the open disc of centre `Qₙ(a)` and radius `R` lies
in the closed disc of centre `Pₙ(a)` and the same radius, which forces `Pₙ(a) = Qₙ(a)`; comparing
the two formulas for the given measure gives `αₙ = γₙ`.

*Needs:* 1.2, 1.3; [NevanlinnaPickInterpolation][npi] §§2.1, 2.3 and 2.4; Tau Ceti
`TauCeti.IsSchurFunction`, `TauCeti.schurStep`, `TauCeti.IsSchurFunction.schurStep`,
`TauCeti.schurUnstep`, `TauCeti.IsSchurFunction.schurUnstep` (that roadmap's §§1.1–1.3),
`TauCeti.exists_isFiniteMeasure_eq_herglotzTransform_add`,
`MeasureTheory.Measure.differentiableOn_herglotzTransform`,
`MeasureTheory.Measure.re_herglotzTransform_nonneg`; Mathlib
`Complex.norm_le_norm_of_mapsTo_ball`, `Complex.norm_le_of_forall_mem_frontier_norm_le`.

### 2.2 Verblunsky's theorem

- **Uniqueness** (`eq_of_verblunsky_eq`): nontrivial probability measures with the same Verblunsky
  coefficients are equal (Simon, §2, the paragraph before Theorem 2.3; Golinskii, Theorem 9.2.1,
  p. 203).
- **Existence** (`exists_verblunsky_eq`): every sequence in the open disc is the sequence of
  Verblunsky coefficients of a nontrivial probability measure (Simon, Theorem 2.3, §2, proved in
  §3; Khrushchev, Theorem 8.34, p. 344).
- Target in prose: for probability measures carried by no fewer than `n` points (by 2.3, those
  with `α₀, …, αₙ₋₂` in the open disc), the moments `c₁, …, cₙ` are polynomials in
  `α₀, …, αₙ₋₁` and their conjugates, the same polynomials for all such measures (Simon, (3.12);
  Golinskii, p. 203).

*Proof route.* Uniqueness: by 1.2 the `αⱼ` determine every `Φₙ`, and `∫ Φₙ dμ = 0` for `n ≥ 1`
determines the moments inductively; trigonometric polynomials are dense in `C(Circle)`
(Stone–Weierstrass), so the measures agree. Existence (Simon, §3): the sequence is a Schur sequence,
so NevanlinnaPickInterpolation §2.3 gives a Schur function `f` with these parameters;
`F = (1 + z f)/(1 − z f)` has nonnegative real part and `F(0) = 1`, so Tau Ceti's Herglotz
representation gives a probability measure `μ` with Carathéodory function `F`, whose Schur function
is `f`. `f` is not a finite Blaschke product (NevanlinnaPickInterpolation §2.4), so `μ` is
nontrivial by the finite-support target of 2.1, and by 2.1 its Verblunsky coefficients are the given
ones. The moment target: by the recursion of 1.2 up to index `n − 1`, the coefficients of
`Φ₀, …, Φₙ` are polynomials in `α₀, …, αₙ₋₁` and their conjugates, and `∫ Φₖ dμ = ⟨1, Φₖ⟩ = 0` for
`1 ≤ k ≤ n` (1.1) gives `c_k` recursively. The proof of 1.2 at index `k` uses only that
`1, z, …, zᵏ` are independent in `L²(μ)`, which holds for `k < n` when no fewer than `n` points
carry `μ`.

*Needs:* 1.2, 2.1 (with its finite-support target); [NevanlinnaPickInterpolation][npi]
§§2.3–2.4; Tau Ceti
`TauCeti.exists_isFiniteMeasure_eq_herglotzTransform_add`; Mathlib
`MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`,
`ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints`.

### 2.3 Measures with finitely many points

- **Finite support** (`norm_verblunsky_of_card`): a probability measure carried by `N + 1` points
  and by no fewer has `|αₙ| < 1` for `n < N` and `|α_N| = 1` (Simon, Theorem 2.1, §2).
- **Finite Verblunsky theorem** (`existsUnique_verblunsky_finite`): for `α₀, …, α_{N−1}` in the
  open disc and `|α_N| = 1` exactly one probability measure carried by `N + 1` points has these
  coefficients of index at most `N` (Simon, §2: the space of sequences and the paragraph before
  Theorem 2.3 for uniqueness, Theorem 2.3 for existence).

*Proof route.* Finite support: the argument of 1.3 for `n < N`, and `‖Φ_{N+1}‖ = 0` because
`Φ_{N+1}` vanishes on the `N + 1` points, while `‖Φ_N‖ > 0`. Existence: as in 2.2, with the Schur
sequence that stops at `N`: by NevanlinnaPickInterpolation §§2.3–2.4 it is the parameter
sequence of a finite Blaschke product `f` of degree `N`. Then `B = z f` has degree `N + 1`, takes
the value `1` at exactly `N + 1` points `ζⱼ` of the circle, all simple, and
`F = (1 + B)/(1 − B)` is rational, purely imaginary on the circle off the `ζⱼ`, with `F(0) = 1`;
by partial fractions it is the Herglotz transform of `∑ mⱼ δ_{ζⱼ}` with `mⱼ > 0`, and that
measure has Schur function `f`. By 2.1 and the finite-support target of 2.1 its coefficients are
the given ones.
Uniqueness: two such measures share the moments `c_k`, `|k| ≤ N + 1` (the prose target of 2.2
with `n = N + 1`, and `c₋ₖ = conj(c_k)`);
their Toeplitz section of size `N + 2` is not positive definite
(`MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff`), and
PositiveDefiniteSequencesAndToeplitzForms §5.3 says that at most one finite measure has these
moments.

*Needs:* 1.3, 2.1, 2.2; [NevanlinnaPickInterpolation][npi] §§2.3–2.4;
PositiveDefiniteSequencesAndToeplitzForms §5.3; Tau Ceti
`MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff`.

### 2.4 Bernstein–Szegő approximations

**Definition.** `bernsteinSzego μ n = ‖Φₙ‖² |Φₙ(z)|⁻² d(arcMeasure)(z)`.

- **Coefficients** (`verblunsky_bernsteinSzego`): for a nontrivial probability measure,
  `bernsteinSzego μ n` is a nontrivial probability measure with Verblunsky coefficients
  `α₀, …, αₙ₋₁, 0, 0, …` (Simon, Theorem 4.3, §4; Golinskii, Theorem 9.2.2, p. 203; Khrushchev,
  Lemma 8.35 and Corollary 8.36, pp. 344–345).
- **Weak convergence** (`tendsto_integral_bernsteinSzego`): `∫ g d(bernsteinSzego μ n) → ∫ g dμ`
  for every continuous `g` (Golinskii, Theorem 9.2.2, p. 203; Khrushchev, Corollary 8.37,
  p. 345).
- Target in prose: a monic polynomial `P` of degree `n` with all zeros in the open disc is the
  `n`-th monic orthogonal polynomial of the probability measure `c |P|⁻² dm`, whose Verblunsky
  coefficients vanish from index `n` on, and `c = ∏_{j<n} (1 − |αⱼ|²)` for its coefficients
  (Simon, Proposition 4.2 and the proof of Theorem 4.3, §4; Khrushchev, Lemma 8.35, p. 344).

*Proof route.* The prose target, Simon's proof: `P` has no zeros on the circle, so the density
is continuous and positive; `⟨zʲ, P⟩ = 0` in `L²(|P|⁻² dm)` for `j < n`, by the contour-integral
computation of Proposition 4.2 (`P*` has no zeros in the closed disc), so `P` is the `n`-th monic
polynomial; `⟨zʲ, zᵏ P⟩ = 0` for `j < n + k` gives `Φₙ₊ₖ = zᵏ P`, hence `αⱼ = 0` for `j ≥ n`, and
1.3 gives `c`. The coefficients: apply the prose target to `P = Φₙ`, whose zeros lie in the open
disc by 1.4; Geronimus' uniqueness theorem (prose target of 1.2) gives the first `n` coefficients,
and then `c = ‖Φₙ‖²` by 1.3.
Weak convergence: by the prose target of 2.2 the moments `c_k`, `|k| ≤ n`, of `bernsteinSzego μ n`
are those of `μ`; all are probability measures and trigonometric polynomials are dense in
`C(Circle)`.

*Needs:* 1.2, 1.3, 1.4, 2.2; Mathlib
`ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints`.

### Checks

- `measureSchur (δ_ζ)` is the constant `conj ζ`; at `ζ = e^{0.3iπ}`, `w = 0.37` it is
  `0.587785252292 − 0.809016994375 i`, equal to `α₀ = conj ζ`.
- `measureSchur arcMeasure = 0`, since its Carathéodory function is `1`.
- `measureSchur μ 0 = ∫ conj z dμ = α₀`, while the plain Cayley transform `(F − 1)/(F + 1)`
  vanishes at `0` for every probability measure (negative control on the factor `1/z`).
- Geronimus' theorem holds to `10⁻⁵⁰` for the first eight parameters of `½m + ½δ₁` and of the
  exponential example and for the three parameters of three atoms (masses `0.5, 0.3, 0.2` at
  `e^{0.1iπ}, e^{0.8iπ}, e^{−0.5iπ}`), computed by the Schur algorithm on the power series of
  `measureSchur μ`.
- For three atoms `|α₂| = 1` and for two atoms `α₁ = −i`, as 2.3 says.
- For the complex weight of Layer 1, `α₀ = 0.346245985673553 − 0.556050578699408 i` and
  `c₁ = conj(α₀)`; the moment formula of 2.1 holds as `c₂ = conj(α₁)(1 − |α₀|²) + conj(α₀)²` to
  `10⁻⁵⁰`, and the Schur parameters of `measureSchur μ` equal `α₀, …, α₃` to `10⁻⁵⁰`.
- The unconjugated formula `c₂ = α₁(1 − |α₀|²) + α₀²` is off by `0.569183100195` for that weight
  (negative control on the moment convention; a real example such as `½m + ½δ₁` cannot detect it).
- For three atoms, `|measureSchur μ| = 1` at `e^{0.3i}`, `e^{1.7i}` and `e^{4i}`, as the
  finite-support target of 2.1 says, while `|measureSchur μ (0.5)| = 0.51970599579`.
- `bernsteinSzego arcMeasure n = arcMeasure` for every `n`, since `Φₙ = zⁿ`.
- For the exponential example and for the complex weight of Layer 1 with `n = 2`,
  `bernsteinSzego μ 2` has mass `1.0` and coefficients `α₀, α₁, 0, 0, 0` (to `10⁻⁵⁰`).
- Without the factor `‖Φₙ‖²` the density has mass `1.54930335213` and `1.90053083825` in these two
  cases (negative control on the normalization).

### Dependencies

Layer 2 uses Layer 1, [NevanlinnaPickInterpolation][npi] §§2.1, 2.3 and 2.4 with Tau Ceti's
implementation of its §§1.1–1.3, PositiveDefiniteSequencesAndToeplitzForms §5.3, Tau Ceti's
positivity of moment sections and Tau Ceti's Herglotz representation.

## Layer 3: kernels, paraorthogonal polynomials and the CMV matrix

### 3.1 The Christoffel–Darboux formula and the Christoffel function

**Definition.** `christoffel μ n ζ`, the infimum of `∫ |P|² dμ` over polynomials `P` of degree at
most `n` with `P(ζ) = 1`; the set is nonempty (`P = 1`) and bounded below by `0`.

- **Christoffel–Darboux formula** (`christoffelDarboux`): for a nontrivial probability measure and
  all `z, ζ`, `(1 − conj(ζ) z) ∑_{k≤n} conj(φₖ(ζ)) φₖ(z)` equals
  `conj(φₙ₊₁*(ζ)) φₙ₊₁*(z) − conj(φₙ₊₁(ζ)) φₙ₊₁(z)`, written through `Φₖ` and `verblunskyProd`
  (Simon, Theorem 2.5, §2; Golinskii, Theorem 9.2.7, p. 205).
- **Christoffel function** (`christoffel_eq`): `christoffel μ n ζ = 1/∑_{k≤n} |φₖ(ζ)|²` for every
  complex `ζ` (Golinskii, Theorem 9.2.6, p. 205).

*Proof route.* The formula by induction on `n` from the matrix form of the recursion: the
right-hand side changes by `(1 − conj(ζ) z) conj(φₙ₊₁(ζ)) φₙ₊₁(z)` from `n` to `n + 1` (Simon's
proof of Theorem 2.5). The Christoffel function: `K(z) = ∑ conj(φₖ(ζ)) φₖ(z)` reproduces values at
`ζ` on polynomials of degree at most `n`, and Cauchy–Schwarz gives the minimum
`1/K(ζ)` at `P = K/K(ζ)`.

*Needs:* 1.2, 1.3.

### 3.2 Paraorthogonal polynomials

**Definition.** `paraOP μ β n = z Φₙ − conj(β) Φₙ*`.

- **Zeros and quadrature** (`paraOP_roots`): for a nontrivial probability measure and `|β| = 1`,
  `paraOP μ β n` has `n + 1` distinct zeros, all on the unit circle, and there are positive weights
  `w` on them with `∫ zᵏ dμ = ∑ w(zⱼ) zⱼᵏ` for `|k| ≤ n`. The zeros on the circle are Simon's remark
  after Theorem 5.3, §5, which writes the polynomial with `β` where this roadmap has `conj(β)` (the
  same family, as `β` runs over the circle); distinct zeros and the quadrature are an adaptation
  with the route below.

*Proof route.* By 2.3 there is a probability measure `ν` carried by `n + 1` points with Verblunsky
coefficients `α₀, …, αₙ₋₁, β`. Its first `n + 1` monic polynomials are those of `μ`, and the
recursion of 1.2 at index `n` holds for `ν` (its proof needs only that `1, …, zⁿ` are independent
in `L²(ν)`; see the prose target of 2.2), so `Φₙ₊₁(ν) = paraOP μ β n`, and it vanishes on the
`n + 1` points carrying `ν` because its norm in `L²(ν)` is `0` (2.3); a monic polynomial of degree
`n + 1` with `n + 1` distinct zeros has no others. The masses of `ν` are the weights, and the
moments `c_k(ν) = c_k(μ)` for `|k| ≤ n` by the prose target of 2.2 (`c_{−k} = conj c_k`).

*Needs:* 1.2, 2.2, 2.3.

### 3.3 The CMV matrix

**Definitions.** `cmvTheta`, `cmvL`, `cmvM`, `cmvMatrix` (see *Conventions*), and the CMV basis
`cmvBasis μ`: `χ₂ₘ = z⁻ᵐ φ₂ₘ*` and `χ₂ₘ₋₁ = z⁻⁽ᵐ⁻¹⁾ φ₂ₘ₋₁`.

- **Unitarity** (`cmvMatrix_unitary`): for coefficients in the closed disc the CMV matrix has
  orthonormal columns and rows and is five-diagonal (Simon, (5.5)–(5.8), §5; Golinskii,
  (9.5.1)–(9.5.3), p. 221).
- **The CMV representation** (`integral_cmvBasis`): for a nontrivial probability measure the CMV
  basis is orthonormal in `L²(μ)` and `⟨χᵢ, z χₖ⟩ = cmvMatrix (verblunsky μ) i k` (Simon,
  Proposition 5.1 and Theorem 5.2, §5; Golinskii, pp. 221–222, with Theorem 9.5.1, p. 222).
- **Characteristic polynomial** (`charpoly_cmvMatrix`): the top left `n × n` block of
  `cmvMatrix (verblunsky μ)` has characteristic polynomial `Φₙ` (Simon, Theorem 5.3, §5;
  Golinskii, (9.5.7), p. 223).
- Target in prose: the CMV basis spans the Laurent polynomials (the span of `χ₀, …, χ₂ₘ` is that of
  `z⁻ᵐ, …, zᵐ`), hence is an orthonormal basis of `L²(μ)`, and `μ` is the spectral measure of the
  CMV matrix at the first basis vector: `(Cᵏ)₀₀ = ∫ zᵏ dμ` (Simon, §5; Golinskii, p. 222).

*Proof route.* Unitarity: each `Θ(α)` with `|α| ≤ 1` is unitary and symmetric, so `L` and `M`
are unitary, and the products have the band structure of Simon's (5.8). The representation: Simon's
Proposition 5.1 (the `χₖ` are the orthonormalization of `1, z, z⁻¹, z², …`, by the projection
formulas (5.3)) and Theorem 5.2 (each row of `L` and `M` is the recursion of 1.2 in the form
`z φ₂ₙ = conj(α₂ₙ) φ₂ₙ* + ρ₂ₙ φ₂ₙ₊₁`). Characteristic polynomial: the top left block is unitarily
equivalent to the compression of multiplication by `z` to the polynomials of degree less than `n`
(Simon's sketch of Theorem 5.3); in that space the compression maps `zⁿ⁻¹` to `zⁿ − Φₙ` and
`zʲ` to `zʲ⁺¹` for `j < n − 1`, so it is the companion matrix of `Φₙ`, with characteristic
polynomial `Φₙ` whether or not the zeros are distinct.

*Needs:* 1.2, 1.3; Mathlib `Matrix.charpoly`, `Matrix.det_mul`.

### Checks

The measure is the complex weight of Layer 1 unless stated otherwise.

- The Christoffel–Darboux formula holds to `10⁻⁵⁰` at `z = 0.3 + 0.4i`, `ζ = −0.5 + 0.2i` for
  `½m + ½δ₁`, the exponential example and `arcMeasure` with `n = 4`, and for three atoms with
  `n = 1`.
- `christoffel arcMeasure n 0 = 1` and `christoffel arcMeasure n ζ = (1 − |ζ|²)/(1 − |ζ|^{2n+2})`
  for `|ζ| < 1`.
- For the exponential example, `n = 4` and `ζ = 0.5 + 0.2i`, `1/∑|φₖ(ζ)|² = 0.920758369923553`,
  attained by `K/K(ζ)`; the competitor `P = 1` gives `1`, and `P = 1 + (z − ζ)` gives more.
- Without the constraint `P(ζ) = 1` the infimum would be `0`, attained by `P = 0` (negative
  control).
- `paraOP arcMeasure β n = X^{n+1} − conj β`: its zeros are the `(n + 1)`-st roots of `conj β`,
  with weights `1/(n + 1)`, exact for `|k| ≤ n` and not for `k = n + 1`, where the rule gives
  `conj β` and the moment is `0`.
- For `n = 3` and `β = e^{1.1i}` the four zeros have modulus `1`, smallest mutual distance
  `1.025243244`, weights `0.314280129053`, `0.151078074269`, `0.492495869012`, `0.0421459276657`
  (sum `1`), the rule is exact for `|k| ≤ 3` to `10⁻⁵⁰`, and its error at `k = 4` is `0.516819`.
- With `|β| = 0.5` the zeros have moduli between `0.7465` and `0.9004` (negative control on
  `|β| = 1`).
- `cmvTheta a` is symmetric and unitary for `|a| ≤ 1`; for `a = 2`, `ρ = √(−3)` is `0` in Lean and
  `cmvTheta 2 = diag(2, −2)` is not unitary (negative control on `‖α n‖ ≤ 1`).
- `cmvL α 0 0 = conj α₀` and `cmvL α 1 1 = −α₀`; `cmvL` is symmetric.
- `cmvM α 0 0 = 1`, `cmvM α 0 1 = 0`, `cmvM α 1 1 = conj α₁` and `cmvM α 1 2 = ρ₁` (the block
  offset).
- `cmvMatrix α 0 0 = conj α₀` and `cmvMatrix α 0 1 = conj(α₁) ρ₀`, Simon's (5.8); every entry with
  `|i − k| > 2` vanishes, and rows and columns are orthonormal to `10⁻⁵⁰` for `i, k < 6`.
- The characteristic polynomials of the top left blocks of sizes `1, 2, 3, 5` equal `Φ₁, Φ₂, Φ₃, Φ₅`
  to `10⁻⁴⁹`.
- `Θ` with `α` and `conj α` exchanged is still unitary, but the block of size `2` then has
  characteristic polynomial differing from `Φ₂` by `1.47613` in some coefficient (negative control
  on the convention).
- `cmvBasis arcMeasure` is `1, z, z⁻¹, z², z⁻², …`; for the complex weight the first seven
  `χₖ` are orthonormal and `⟨χᵢ, z χₖ⟩ = cmvMatrix i k` to `10⁻⁵⁰`.
- With `φ₂ₘ` in place of `φ₂ₘ*`, `arcMeasure` gives `χ₂ = z = χ₁`, not orthonormal (negative
  control).

### Dependencies

Layer 3 uses Layers 1 and 2.

## Layer 4: Szegő's theorems

### 4.1 Szegő's theorem

**Definitions.** `weight μ`, the density of `μ` with respect to `arcMeasure`, and
`SzegoCondition μ`: `weight μ > 0` almost everywhere and `log (weight μ)` integrable.

- **Szegő's theorem** (`tendsto_verblunskyProd`): for a probability measure with the Szegő
  condition, `∏_{j<n} (1 − |αⱼ|²) → exp ∫ log w dm` (Khrushchev, Theorem 8.43, p. 347; Simon,
  Theorem 8.1, §8; Golinskii, Theorem 9.3.1, p. 207; Nikolski, §5.6, p. 270).
- **The degenerate case** (`tendsto_verblunskyProd_zero`): without the Szegő condition the products
  tend to `0` (Khrushchev, Theorem 8.43, p. 347, where `∫ log w dm = −∞`).
- Target in prose: the Szegő condition holds if and only if `∑ |αₙ|² < ∞` (Simon, Corollary 8.3,
  §8; Golinskii, (9.3.4), p. 207); it is the two headlines with the fact that `∏ (1 − xⱼ)`,
  `0 ≤ xⱼ < 1`, has a positive limit exactly when `∑ xⱼ < ∞`.

- Target in prose: the image of the normalized Haar measure of the additive circle `ℝ/ℤ` under
  `AddCircle.homeomorphCircle` is `arcMeasure`, so Lebesgue's differentiation theorem on the
  additive circle `ℝ/ℤ` (with the Vitali family `IsUnifLocDoublingMeasure.vitaliFamily`, Mathlib's
  instance for Haar measure on `AddCircle`) and Tau Ceti's Hardy space, both on the additive circle
  `ℝ/ℤ`, transfer to `Circle`. Route: both measures are rotation-invariant probability measures, and
  `TauCeti.integral_circleDensityMeasure` computes integrals against `arcMeasure` as circle
  averages; compare Fourier coefficients.

Neither headline needs nontriviality: a measure carried by `N + 1` points fails the Szegő condition
and has `1 − |α_N|² = 0` by 2.3.

*Proof route.* Khrushchev's proof (Theorem 8.43, pp. 347–349). Khrushchev writes `aₙ` for the
Verblunsky coefficients and `α` for the limit of the leading coefficients `κₙ = ‖Φₙ‖⁻¹` of the
orthonormal polynomials `φₙ = κₙ Φₙ`, so that his `log α⁻²` is `lim log ∏ (1 − |aⱼ|²)`. The
products decrease, so their limit `P` exists.

Lower bound, `P ≥ exp ∫ log w dm` under the Szegő condition: `Φₙ*` has no zeros in the closed disc
(1.4) and `Φₙ*(0) = 1`, so `∫ log |Φₙ*|² dm = 0` by Jensen's formula. Since `|Φₙ*| = |Φₙ|` on the
circle, Jensen's inequality for the convex exponential gives
`‖Φₙ‖² ≥ ∫ |Φₙ*|² w dm ≥ exp ∫ log(|Φₙ*|² w) dm = exp ∫ log w dm` (Khrushchev, (8.90)–(8.91);
`w > 0` almost everywhere is used to write `|Φₙ*|² w = exp log(|Φₙ*|² w)`).

Upper bound, assuming `P > 0`: then the Szegő condition holds and `P ≤ exp ∫ log w dm`. Let
`hₙ = log |φₙ|⁻²`, so `|φₙ|⁻² dm = bernsteinSzego μ n` and `∫ hₙ dm = log ∏_{j<n} (1 − |αⱼ|²)`.
- `(log⁺ x)² ≤ x` gives `∫ (hₙ⁺)² dm ≤ ∫ |φₙ|⁻² dm = 1` (Khrushchev, (8.92) and Exercise 8.18),
  and then `∫ hₙ⁻ dm = ∫ hₙ⁺ dm − ∫ hₙ dm ≤ 1 − log P` (Khrushchev, (8.93)); this is where `P > 0`
  is used.
- The positive measures `hₙ⁺ dm` and `hₙ⁻ dm` have bounded mass on the compact circle. Tau Ceti's
  `TauCeti.exists_ultrafilter_tendsto_integral_of_isTightMeasureSet`, applied with the filter
  `atTop` on `ℕ` to the measures on `Circle ⊕ Circle` that carry `hₙ⁺ dm` on one copy and `hₙ⁻ dm`
  on the other, and with `S` their range (tight, since `Circle ⊕ Circle` is compact, and of mass at
  most `2 − log P`), gives an ultrafilter `U ≤ atTop` along which both converge weakly, to `λ⁺` and
  `λ⁻`. The `L²` bound passes to the limit as `∫ g dλ⁺ ≤ ‖g‖_{L²(m)}`
  for continuous `g ≥ 0`, so `λ⁺ = ψ⁺ dm` is absolutely continuous; write `λ⁻ = ψ⁻ dm + νₛ` with
  `νₛ` singular (Lebesgue decomposition; Khrushchev, (8.94)–(8.95)).
- For an arc `I` whose end points are atoms of neither `νₛ` nor `μ` (all but countably many),
  Jensen's inequality on `I` gives `exp((1/|I|) ∫_I hₙ dm) ≤ (1/|I|) ∫_I |φₙ|⁻² dm` (Khrushchev,
  (8.96)). Along `U` the left side tends to `exp((λ⁺(I) − λ⁻(I))/|I|)` and the right side to
  `μ(I)/|I|` by 2.4, by the portmanteau theorem for sets with null frontier after normalizing the
  masses (Khrushchev, (8.97)–(8.98), via his Theorem 8.6).
- Shrinking the arcs to almost every point (Lebesgue's differentiation theorem, transported by the
  prose target above: `λ⁺(I)/|I| → ψ⁺`, `λ⁻(I)/|I| → ψ⁻`, `μ(I)/|I| → w`) gives `ψ⁺ − ψ⁻ ≤ log w`
  almost everywhere (Khrushchev, (8.99)). As `ψ⁺ − ψ⁻` is integrable, `w > 0` almost everywhere,
  and `ψ⁺ − ψ⁻ ≤ log w ≤ w` makes `log w` integrable: the Szegő condition holds.
- Finally
  `log P = lim_U ∫ hₙ dm = λ⁺(Circle) − λ⁻(Circle) = ∫ (ψ⁺ − ψ⁻) dm − νₛ(Circle) ≤ ∫ log w dm`
  (Khrushchev, (8.100)).

The two headlines follow. Under the Szegő condition the lower bound gives `P > 0`, and the upper
bound gives equality. Without it, `P > 0` would give the Szegő condition by the upper bound, so
`P = 0`.

*Needs:* 1.3, 1.4, 2.4; Tau Ceti
`TauCeti.exists_ultrafilter_tendsto_integral_of_isTightMeasureSet`,
`TauCeti.integral_circleDensityMeasure`; Mathlib `MeromorphicOn.circleAverage_log_norm`,
`ConvexOn.map_integral_le`, `convexOn_exp`, `VitaliFamily.ae_tendsto_rnDeriv`,
`IsUnifLocDoublingMeasure.vitaliFamily`, `AddCircle.homeomorphCircle`,
`MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto`,
`MeasureTheory.Measure.rnDeriv`, `MeasureTheory.Measure.haveLebesgueDecomposition_add`.

### 4.2 The Kolmogorov–Krein theorem

- **Density of polynomials** (`polynomial_dense_iff`): for a nontrivial probability measure,
  polynomials are dense in `L²(μ)` if and only if `∑ |αₙ|² = ∞` (Simon, Theorem 2.2, §2; Ismail,
  Theorem 8.5.2, p. 245).
- Target in prose: with 4.1, polynomials are dense exactly when the Szegő condition fails, and the
  distance from `1` to `z · (polynomials)` in `L²(μ)` is `exp(½ ∫ log w dm)` (Nikolski, §5.6,
  p. 270; Golinskii, p. 221).

*Proof route.* Simon's sketch: `‖Φₙ‖` is the distance from `z⁻¹` to the polynomials of degree
less than `n` (multiplication by `z⁻¹` is unitary and `‖Φₙ‖ = ‖(1 − P_{[1,n]}) 1‖`), so
`z⁻¹` lies in the closure of the polynomials exactly when `‖Φₙ‖ → 0`, that is (1.3) when
`∑ |αₙ|² = ∞`. If `z⁻¹` is in the closure, then so is `z⁻¹ P = P(0) z⁻¹ + (polynomial)` for every
polynomial `P`, hence so are all `z⁻ᵏ`; trigonometric polynomials are dense in `C(Circle)` and
continuous functions are dense in `L²(μ)`.

*Needs:* 1.3; Mathlib `MeasureTheory.MemLp.exists_boundedContinuous_eLpNorm_sub_le`,
`ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints`.

### 4.3 The Szegő function and Szegő's asymptotics

**Definition.** `szegoFunction μ z = exp(½ ∫ (ζ + z)/(ζ − z) log w(ζ) dm(ζ))` (Simon, (8.10), §8;
Golinskii, (9.3.5), p. 207).

- **Szegő's asymptotics** (`tendstoLocallyUniformlyOn_reversedPoly`): under the Szegő condition,
  `φₙ*(z) → D(z)⁻¹` locally uniformly on the open disc (Simon, Theorem 8.4 (iii), §8).
- **Christoffel function** (`tendsto_christoffel`): under the Szegő condition,
  `christoffel μ n ζ → (1 − |ζ|²) |D(ζ)|²` for `|ζ| < 1` (Ismail, Theorem 8.5.1, p. 245, where
  the limit is written through the Poisson integral of `log w`; Ismail, Theorem 8.5.4 (i), p. 246,
  for the kernel form).
- Target in prose (the Szegő function): `D` is holomorphic and zero-free on the disc,
  `D(0)² = exp ∫ log w dm`, and `|D(z)|² ≤ P[w](z)`, the Poisson integral of `w` (Simon,
  (8.10)–(8.11), §8; Golinskii, (9.3.5), p. 207). Route: `log w dm` is the difference of the finite
  measures `log⁺ w dm` and `log⁻ w dm`, so `D` is the exponential of half the difference of their
  Tau Ceti Herglotz transforms; its real part is `½ P[log w]`, and Jensen's inequality for the
  convex exponential against the probability measure `P_z dm` gives the bound.
- Target in prose (`L¹` convergence of Poisson integrals): for `g` integrable on the circle,
  `P[g](r ·) → g` in `L¹(dm)` as `r → 1`. Route: for continuous `g`, by dominated convergence from
  Tau Ceti's pointwise `TauCeti.tendsto_planarPoissonIntegral` with the bound `sup |g|`; in general
  from `‖P[g](r ·)‖₁ ≤ ‖g‖₁` (Fubini, the kernel being positive with mean `1`) and the density of
  continuous functions in `L¹` (`arcMeasure` is weakly regular, being finite on a metric space).
- Target in prose (boundary values): `D` is the disk function of an element `D*` of Tau Ceti's
  Hardy space (transported to `Circle` by the prose target of 4.1) with `‖D*‖² ≤ 1` and `|D*|² = w`
  almost everywhere (Simon, (8.11), §8; Golinskii, p. 208). Route: `P[w]` is a harmonic majorant of
  `|D|²` (Tau Ceti's `TauCeti.harmonicOnNhd_planarPoissonIntegral`), and a holomorphic function on
  the disc with a harmonic majorant `u` of its squared modulus is the disk function of a Hardy
  element of squared norm at most `u(0)`
  (`TauCeti.HardySpace.exists_eqOn_diskFunction_of_harmonic_majorant`).
  Tau Ceti's `TauCeti.HardySpace.tendsto_eLpNorm_diskFunction_sub` gives `D(r ·) → D*` in `L²`,
  hence along a sequence `rₖ → 1` almost everywhere (convergence in measure, then a subsequence);
  `log |D(r ·)|² = P[log w](r ·) → log w` in `L¹` by the previous target, hence almost everywhere
  along a further subsequence, so `|D*|² = w`.
- Target in prose (polynomial multiples): for a polynomial `q` and a Hardy element `x` there is a
  Hardy element with boundary function `q x` and disk function `q · x.diskFunction`. Route: by
  linearity it suffices to take `q = zᵏ`; multiplication by the `k`-th Fourier mode shifts the
  Fourier coefficients up by `k`, so the product is in the Hardy space
  (`TauCeti.fourierLp_natCast_smul_mem_hardySubmodule`), and `TauCeti.HardySpace.diskFunction_def`
  gives its disk function.
- Target in prose: `∫ |φₙ* − D*⁻¹|² w dm → 0` and `∫ |φₙ|² dμₛ → 0` (Simon, Theorem 8.4 (i)–(ii)).

*Proof route.* Simon's proof of Theorem 8.4. By the boundary-value target,
`∫ φₙ* D* dm = φₙ*(0) D(0)`, which tends to `1` by 4.1 (`φₙ*(0) = ‖Φₙ‖⁻¹`); expanding
`∫ |φₙ* − D*⁻¹|² w dm + ∫ |φₙ*|² dμₛ = ‖φₙ*‖² + 1 − 2 Re ∫ φₙ* D* dm → 0`, with
`‖φₙ*‖_{L²(μ)} = 1` and `|D*|² = w`, gives (i)–(ii) and `∫ |φₙ* D* − 1|² dm → 0`. By the
polynomial-multiples target, `φₙ* D − 1` is the disk function of a Hardy element whose norm is that
`L²` distance, and Tau Ceti's bound `|F(z)| ≤ ‖x‖/√(1 − |z|²)` gives `φₙ* D → 1` locally uniformly;
`D` is zero-free, so `φₙ* → D⁻¹` locally uniformly. The Christoffel limit: by 3.1 at `z = ζ`,
`(1 − |ζ|²) ∑_{k≤n} |φₖ(ζ)|² = |φₙ₊₁*(ζ)|² − |φₙ₊₁(ζ)|²`; the left side is increasing and bounded
by the right, which converges, so `φₙ(ζ) → 0` and the sum tends to `|D(ζ)|⁻²/(1 − |ζ|²)`; conclude
with 3.1's `christoffel_eq`.

*Needs:* 3.1, 4.1 (with its transport target); Tau Ceti `TauCeti.HardySpace.diskFunction`,
`TauCeti.HardySpace.diskFunction_def`, `TauCeti.HardySpace.diskFunction_apply_zero`,
`TauCeti.HardySpace.norm_diskFunction_le`, `TauCeti.HardySpace.tendsto_eLpNorm_diskFunction_sub`,
`TauCeti.HardySpace.exists_eqOn_diskFunction_of_harmonic_majorant`,
`TauCeti.fourierLp_natCast_smul_mem_hardySubmodule`, `TauCeti.tendsto_planarPoissonIntegral`,
`TauCeti.harmonicOnNhd_planarPoissonIntegral`, `MeasureTheory.Measure.herglotzTransform`; Mathlib
`ConvexOn.map_integral_le`, `convexOn_exp`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`,
`MeasureTheory.MemLp.exists_boundedContinuous_eLpNorm_sub_le`,
`MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm`,
`MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`.

### 4.4 Szegő's strong theorem for Bernstein–Szegő weights

**Definition.** `circleFourier f k = ∫ z⁻ᵏ f(z) dm(z)`.

- **Exact strong theorem** (`det_toeplitzSection_mul_exp_of_polynomial`): for a nonzero polynomial
  `p` of degree `m` without zeros on the circle and `L = −2 log |p|`, the weight `w = e^L = |p|⁻²`
  has `Dₙ(w) e^{−n L̂(0)} = exp ∑_{k≥1} k |L̂(k)|²` for every size `n ≥ m`. Nikolski, Exercise
  5.7.4, p. 302, states this for sizes `n + 1` with `n ≥ m`, with the right-hand side written as
  `exp((1/4π) ∫_𝔻 |[w]′/[w]|² dx dy)` for the outer function `[w]` of modulus `w`; the solution,
  pp. 302–304, gives it from size `m`. The form `exp ∑ k |L̂(k)|²` is derived: `log [w]` has real
  part `L` on the circle, so `log [w] = L̂(0) + 2 ∑_{k≥1} L̂(k) zᵏ`, and the area integral of
  `|∑ aₖ k zᵏ⁻¹|²` over the disc is `π ∑ k |aₖ|²` (the Dirichlet-space identity of Nikolski,
  §5.6.5.1, p. 285).
- Target in prose: the right-hand side equals `∏_{j,l} zⱼ conj(zₗ)/(zⱼ conj(zₗ) − 1)` over the
  zeros of `p` reflected outside the disc (Nikolski, solution of Exercise 5.7.4, p. 304).
- Target in prose: in Verblunsky terms, the normalized weight has `αⱼ = 0` for `j ≥ m` (prose
  target of 2.4) and `∏_{j<m} (1 − |αⱼ|²)^{−(j+1)} = exp ∑ k |L̂(k)|²`, by 1.5.

*Proof route.* Nikolski's solution, with the steps he takes from §5.6.1(ii), p. 271, proved here.
A zero at the origin is dropped: the factor `z` has modulus one on the circle, so dividing it out
leaves `w` unchanged and lowers `m`, and the statement for the lower degree covers every size
`n ≥ m`. Reflecting a nonzero zero `a` inside the disc, that is replacing the factor `z − a` by
`1 − conj(a) z`, changes neither `|p|` on the circle nor the right-hand side, so assume all zeros
`z₀, …, z_{m−1}` lie outside the closed disc. Both sides are unchanged when `w` is
multiplied by a positive constant, so normalize it to a probability measure. Constancy: the monic
polynomial `P = zᵐ conj(p(1/conj z))/conj(p(0))` has its zeros `1/conj(zⱼ)` in the open disc and
`|P| = |p|/|p(0)|` on the circle, so by the prose target of 2.4 the coefficients of `w dm` vanish
from index `m`; by 1.5 the ratio of consecutive determinants is then `∏_{j<m} (1 − |αⱼ|²)` from size
`m` on, which equals its limit `exp L̂(0)` by 4.1. So `Dₙ(w) e^{−n L̂(0)}` is constant for `n ≥ m`.
At size `m`, for distinct zeros, Lagrange interpolation writes the Toeplitz form as `V* A V` with
`|det V| = |a|^{−m} ∏_{k<j} |zₖ − zⱼ|^{−1}` and `A = (1/(conj(zⱼ) zₖ − 1))`, the Gram matrix of the
Szegő kernels, whose determinant is a Cauchy determinant (Nikolski, Exercise 5.7.5, p. 304, proved
there by induction on the size). `exp L̂(0) = |p(0)|⁻²` (Jensen's formula, the zeros being outside
the disc) and `L̂(k) = ∑ⱼ zⱼ⁻ᵏ/k` for `k ≥ 1` give the product form of the right-hand side; repeated
zeros follow by continuity of both sides in the zeros.

*Needs:* 1.5, 2.4 (with its prose target), 4.1; Tau Ceti `TauCeti.toeplitzSection`; Mathlib
`Matrix.det_mul`, `MeromorphicOn.circleAverage_log_norm`.

### Checks

- `weight arcMeasure = 1` almost everywhere; `weight (½m + ½δ₁) = ½` almost everywhere;
  `weight δ_ζ = 0` almost everywhere.
- `SzegoCondition` holds for `arcMeasure` and for `½m + ½δ₁` (the singular half is irrelevant),
  and fails for `δ_ζ`.
- For `½m + ½δ₁`, `αₙ = 1/(n + 2)` and `∏_{j<n} (1 − |αⱼ|²) = (n + 2)/(2(n + 1))`, which tends
  to `½ = exp ∫ log ½ dm`.
- For the exponential example `∏_{j<30} (1 − |αⱼ|²) = 0.6437512260551289889111578 = 1/I₀(1.4)`,
  which is `exp ∫ log w dm`.
- For the weight `2` on the upper half circle and `0` on the lower half, the products are
  `0.0422144083547`, `0.00134851049872`, `1.33234334706 · 10⁻⁶`, `1.27830356395 · 10⁻¹²` at
  `n = 5, 10, 20, 40`, while the junk value `exp ∫ log w dm` with `log 0 = 0` is
  `exp(½ log 2) = 1.41421356237` (negative control: the positivity conjunct of `SzegoCondition` is
  needed).
- `szegoFunction arcMeasure = 1`; for the exponential example `D(z) = e^{az}/√I₀(2a)`, and at
  `z = 0.5 + 0.2i` the values `φₙ*(z)` for `n = 5, 10, 20, 29` are
  `0.86969794807643179685 − 0.12255981782830270729 i`, then
  `0.8696967246770779472 − 0.12255931051578300246 i`, and from `n = 20` on
  `0.86969672467708849534 − 0.12255931051559307065 i`, which is `1/D(z)`.
- `szegoFunction μ 0 ^ 2 = exp ∫ log w dm`; with the factor `½` dropped the value at `0` is its
  square (negative control).
- For the same example and `ζ = 0.5 + 0.2i`, `christoffel μ n ζ` is `0.92051093792659433345`,
  `0.92041280216262252485`, `0.92041259982907912219`, `0.92041259982822792948` at
  `n = 5, 10, 20, 28`, and `(1 − |ζ|²) |D(ζ)|² = 0.9204125998282278869`.
- `circleFourier 1 k` is `1` for `k = 0` and `0` otherwise; for `f(z) = z`, `circleFourier f 1 = 1`
  and `circleFourier f (−1) = 0`, so the kernel is `z⁻ᵏ` (negative control on the sign).
- For `p = 0.7 (z − 2)(z − 3 − i)`, `m = 2`: the left side is `1.99233716475095785440613` at size
  `1` and `2.043422733077905491698595` at sizes `2, …, 5`, equal to `exp ∑ k |L̂(k)|²` and to the
  product over the zeros.
- For `p = (z − 0.5i)(z + 1.6)(z − 1.2 + 1.1i)`, with a zero inside the disc, `m = 3`: sizes `1, 2`
  give `1.115617828658708615014503` and `1.19222737668216772683418`, sizes `3, …, 6` give
  `1.237843667494922843410327`, the right-hand side (negative control: the theorem fails below
  size `m`).
- For the smooth weight `e^{2a cos θ}`, `a = 0.7`, outside the scope of 4.4, the normalized
  determinants are `1.553395099731216509981871`, `1.627877336342187435153204`,
  `1.632316219955360490792103`, `1.632316219955378970122414` at sizes `1, 2, 8, 12`, approaching
  `exp(a²) = 1.632316219955378970122418` as the general strong theorem (*Beyond this roadmap*)
  predicts; `exp ∑_{k∈ℤ} |k| |L̂(k)|² = exp(2a²) = 2.66445624193` is the wrong normalization.

### Dependencies

Layer 4 uses Layers 1–3 and Tau Ceti's Hardy space and Poisson integrals.

## Downstream consumers

- Prediction theory of stationary sequences: the Kolmogorov–Szegő formula for the one-step
  prediction error of a complex stationary sequence with spectral measure `μ` is 4.1 with the
  prose target of 4.2; the roadmap on stationary time series and linear prediction leaves it out
  of its scope.
- Rakhmanov's theorem, the Szegő mapping and the Geronimus relations, and the transfer of Szegő
  asymptotics to orthogonal polynomials on `[−2, 2]` (*Beyond this roadmap*) start from Layers
  2–4; [AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials][apt] assigns these to a roadmap on
  orthogonal polynomials on the circle (its *Beyond this roadmap*).
- Linear statistics of the circular unitary ensemble, whose eigenvalue law is owned by
  [RandomMatrices](../RandomMatrices/README.md) (its §5.4), are Toeplitz determinants through
  Heine's identity, which neither roadmap owns; 1.5 and 4.4 are the finite and exact forms of the
  asymptotics they use.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the monic orthogonal polynomials of a measure on the circle, the reversed polynomials, the
  Verblunsky coefficients and their products, and the targets of Layer 1;
- the Schur function of a measure, Geronimus' theorem, Verblunsky's theorem in the infinite and
  finite cases, and the Bernstein–Szegő approximations (Layer 2);
- the Christoffel–Darboux formula and the Christoffel function, the paraorthogonal polynomials
  with their quadrature, and the CMV matrix with its basis and characteristic polynomials
  (Layer 3);
- Szegő's theorem with its degenerate case, the Kolmogorov–Krein theorem, the Szegő function with
  Szegő's asymptotics and the limit of the Christoffel function, and the exact strong theorem for
  Bernstein–Szegő weights (Layer 4).

**Not owned here.**

- PositiveDefiniteSequencesAndToeplitzForms owns Toeplitz sections, circle moments, the
  positivity of moment sections (§3.2), Toeplitz determinants as positivity tests (§3.3) and the
  truncated trigonometric moment problem (Layer 5). Tau Ceti implements its §§3.1–3.2
  (`TauCeti/Analysis/PositiveDefinite/`), which this roadmap uses, and this roadmap consumes its
  §5.3; its own Toeplitz-determinant target 1.5 is the product formula through the Verblunsky
  coefficients, which that roadmap leaves out of its scope.
- [NevanlinnaPickInterpolation][npi] owns Schur functions, the Schur step, Schur parameters,
  Schur's theorem, finite Blaschke products, Pick's theorem and the Carathéodory–Fejér problem for
  Schur functions. Tau Ceti implements its §§1.1–1.3 (`TauCeti/Analysis/Complex/Pick/`), which
  this roadmap uses; this roadmap copies `schurParam` verbatim and consumes its §§2.1–2.4.
  Measures, orthogonal polynomials and Geronimus' theorem are outside that roadmap's scope and
  owned here.
- Tau Ceti owns the Herglotz representation of holomorphic functions with nonnegative real part
  (`TauCeti/Analysis/Complex/Herglotz/Basic.lean`), the measures `TauCeti.circleDensityMeasure`, the
  boundary Hardy space with its disk functions (`TauCeti/Analysis/Fourier/Hardy/`), the planar
  Poisson integral, the description of the Hardy space of the disc by harmonic majorants
  (`TauCeti/Analysis/Fourier/Hardy/HarmonicMajorant.lean`) and Prokhorov's compactness for finite
  measures; all are consumed, none restated.
  Herglotz's theorem on positive-definite sequences is in the pinned Tau Ceti
  (`TauCeti/Analysis/Bochner/Herglotz.lean`) and is not used here.
- [ToeplitzOperators](../OperatorTheory/ToeplitzOperators/README.md) owns Toeplitz and Hankel
  operators on the Hardy space, the Brown–Halmos theorem, Fredholm theory and the stability of
  finite sections. The Toeplitz matrices here are finite sections of moment sequences, studied
  through orthogonal polynomials; nothing is restated, and the general strong theorem that would
  connect the two is in *Beyond this roadmap*.
- [SpecialFunctionsOrthogonalPolynomialsGeneral][sfopg]
  owns orthogonal polynomials of measures on `ℝ` (monic polynomials, recurrence, Christoffel–
  Darboux, quadrature) and assigns the Szegő and Nevai classes to a roadmap on the circle;
  [ZerosOfOrthogonalPolynomials](../ZerosOfOrthogonalPolynomials/README.md) and
  [HankelFormsAndRealMomentProblems](../HankelFormsAndRealMomentProblems/README.md) leave Szegő
  theory out of scope. The pinned Tau Ceti implements the real-line monic orthogonal polynomials,
  orthogonal systems and the three-term recurrence (`TauCeti/Analysis/OrthogonalPolynomials/`) for
  measures on `ℝ` and real polynomials; they do not apply to measures on `Circle`. The real-line
  statements are not restated here.
- The roadmap on stationary time series and linear prediction owns the Yule–Walker equations, the
  Durbin–Levinson algorithm with partial autocorrelations, the factorization of the real
  autocovariance determinant into prediction errors and Wold's decomposition, for real stationary
  sequences in real inner product spaces. A symmetric measure on the circle has real moments and
  real Verblunsky coefficients, and 1.2–1.5 restricted to such measures are the same algebra: with
  the sequence `zᵗ` in `L²(μ)`, 1.5 corresponds to that roadmap's factorization of the
  autocovariance determinant into prediction errors (its §1.2), and the norm recursion of 1.3 to
  its Durbin–Levinson error recursion (its §2.1), with partial autocorrelation `−αₙ` up to
  convention; this
  roadmap states them for complex measures on the circle and does not restate the real time-series
  forms, and that roadmap leaves the Kolmogorov–Szegő formula and orthogonal polynomials on the
  circle out of its scope.
- [DiracScatteringAndNonlinearFourierTransform][dirac]
  owns a Szegő condition for Dirac spectral measures on the line (its §6.8) and Fatou's theorem on
  the half-plane (its §2.4); neither is restated, and Layer 4 does not use them.
- [ConformalMappingPartII](../ConformalMappingPartII/README.md) owns finite Blaschke products
  compatible with a boundary and the Herglotz representation of a normalized logarithm (its
  §§3.1–3.3); nothing passes between that roadmap and this one.
- The roadmap on Jacobi operators and indeterminate moment problems owns Jacobi matrices on `ℓ²`
  and their spectral measures; [AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials][apt] owns
  `n`-th root asymptotics and regularity on the line. The CMV matrix is the circle
  analogue of the former, and nothing is shared.

## Exact supplier contracts

### From Mathlib

- `Polynomial.Monic`: monic polynomials. Used in §1.1.
- `Polynomial.reflect`, `Polynomial.coeff_reflect` (`Mathlib/Algebra/Polynomial/Reverse.lean`):
  reflection of coefficients, used for `reversedPoly`. Used in §1.2.
- `Matrix.charpoly`, `Matrix.det_mul`, `Matrix.det_transpose`: characteristic polynomials and
  determinants. Used in §§1.5, 3.3, 4.4.
- `MeasureTheory.Measure.rnDeriv`, `MeasureTheory.Measure.haveLebesgueDecomposition_add`
  (`Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean`): the decomposition
  `μ = μₛ + w · m`. Used in §4.1.
- `MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`
  (`Mathlib/MeasureTheory/Measure/HasOuterApproxClosed.lean`) and
  `ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints`
  (`Mathlib/Topology/ContinuousMap/StoneWeierstrass.lean`): finite measures are determined by
  integrals of continuous functions, and trigonometric polynomials are dense in `C(Circle)`. Used
  in §§2.2, 2.4, 4.2.
- `MeasureTheory.MemLp.exists_boundedContinuous_eLpNorm_sub_le`
  (`Mathlib/MeasureTheory/Function/ContinuousMapDense.lean`): continuous functions are dense in
  `L^p`. Used in §§4.2, 4.3.
- `ConvexOn.map_integral_le` (`Mathlib/Analysis/Convex/Integral.lean`) with `convexOn_exp`:
  Jensen's inequality, applied to the exponential on all of `ℝ`. Used in §§4.1, 4.3.
- `MeasureTheory.tendsto_integral_of_dominated_convergence`,
  `MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm` and
  `MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`: dominated convergence, and almost
  everywhere convergence along a subsequence from `L^p` convergence. Used in §4.3.
- `MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto`
  (`Mathlib/MeasureTheory/Measure/Portmanteau.lean`): weak convergence gives convergence on sets
  with null frontier. Used in §4.1.
- `AddCircle.homeomorphCircle` and `IsUnifLocDoublingMeasure.vitaliFamily`: the circle as `ℝ/ℤ`,
  and the Vitali family of closed balls of a doubling measure (Mathlib provides the doubling
  instance for Haar measure on `AddCircle`). Used in §§4.1, 4.3.
- `MeromorphicOn.circleAverage_log_norm` (`Mathlib/Analysis/Complex/JensenFormula.lean`): Jensen's
  formula, giving `∫ log |Φₙ*| dm = log |Φₙ*(0)| = 0`. Used in §4.1.
- `VitaliFamily.ae_tendsto_rnDeriv` (`Mathlib/MeasureTheory/Covering/Differentiation.lean`):
  Lebesgue's differentiation theorem for Radon–Nikodym derivatives. Used in §4.1.
- `Complex.norm_le_norm_of_mapsTo_ball` (`Mathlib/Analysis/Complex/Schwarz.lean`): the Schwarz
  lemma; `Complex.norm_le_of_forall_mem_frontier_norm_le` (`Mathlib/Analysis/Complex/AbsMax.lean`):
  the maximum modulus principle. Used in §2.1.

### From Tau Ceti

- `TauCeti.toeplitzSection` (`TauCeti/Analysis/PositiveDefinite/Toeplitz.lean`, imported through
  `CircleMoment.lean`), `MeasureTheory.Measure.circleMoment` and
  `MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff`
  (`TauCeti/Analysis/PositiveDefinite/CircleMoment.lean`, imported): Toeplitz sections and circle
  moments, the definitions of PositiveDefiniteSequencesAndToeplitzForms §§3.1–3.2, and that
  roadmap's §3.2 theorem that the section of size `n` of the moments of a finite measure is
  positive definite exactly when no set of fewer than `n` points carries the measure. Used in
  §§1.5, 2.3, 4.4.
- `TauCeti.IsSchurFunction`, `TauCeti.schurStep`, `TauCeti.IsSchurFunction.schurStep`
  (`TauCeti/Analysis/Complex/Pick/Schur.lean`, imported through `InverseStep.lean`),
  `TauCeti.schurUnstep` and `TauCeti.IsSchurFunction.schurUnstep`
  (`TauCeti/Analysis/Complex/Pick/InverseStep.lean`, imported): Schur functions, the Schur step
  and its inverse, each mapping Schur functions to Schur functions, NevanlinnaPickInterpolation
  §§1.1–1.3. Used in §§2.1–2.3.
- `TauCeti.circleDensityMeasure`, `TauCeti.integral_circleDensityMeasure`,
  `TauCeti.circleAverage_sub_zpow` (`TauCeti/MeasureTheory/Group/Circle.lean`, imported): measures
  on `Circle` with continuous density, their integrals as circle averages, and orthogonality of the
  characters. Used for `arcMeasure` and in §§1.1, 4.4.
- `MeasureTheory.Measure.herglotzTransform`,
  `MeasureTheory.Measure.differentiableOn_herglotzTransform`,
  `MeasureTheory.Measure.re_herglotzTransform_nonneg` and
  `TauCeti.exists_isFiniteMeasure_eq_herglotzTransform_add`
  (`TauCeti/Analysis/Complex/Herglotz/Basic.lean`, imported): the Herglotz transform
  `∫ (z + w)/(z − w) dμ(z)`, holomorphic with nonnegative real part, and the representation of
  every holomorphic function on the disc with nonnegative real part as such a transform plus an
  imaginary constant. Used in §§2.1–2.3.
- `TauCeti.exists_ultrafilter_tendsto_integral_of_isTightMeasureSet`
  (`TauCeti/MeasureTheory/Measure/Prokhorov.lean`, imported): a family of measures that frequently
  lies along a filter `l` in a tight set of uniformly bounded mass converges weakly along an
  ultrafilter `U ≤ l` to a finite measure. Used in §4.1 with `l = atTop` on `ℕ` and the range of
  the sequence as the set.
- `TauCeti.HardySpace.diskFunction`, `TauCeti.HardySpace.diskFunction_def`,
  `TauCeti.HardySpace.diskFunction_apply_zero`, `TauCeti.HardySpace.norm_diskFunction_le`,
  `TauCeti.HardySpace.tendsto_eLpNorm_diskFunction_sub`
  (`TauCeti/Analysis/Fourier/Hardy/DiskFunction.lean`, imported),
  `TauCeti.fourierLp_natCast_smul_mem_hardySubmodule` (`TauCeti/Analysis/Fourier/Hardy/Basic.lean`,
  imported through it) and `TauCeti.HardySpace.exists_eqOn_diskFunction_of_harmonic_majorant`
  (`TauCeti/Analysis/Fourier/Hardy/HarmonicMajorant.lean`, imported): the holomorphic function of a
  boundary Hardy function as a power series in its Fourier coefficients, its value at `0`, the
  bound `|F(w)| ≤ ‖x‖/√(1 − |w|²)`, the `L²` convergence of its circle restrictions, the
  invariance of the Hardy space under multiplication by `zᵏ`, `k ≥ 0`, and the converse of the
  harmonic-majorant bound: a holomorphic function on the disc whose squared modulus has a harmonic
  majorant `u` is the disk function of a Hardy element of squared norm at most `u(0)`. The Hardy
  space lives on the additive circle `ℝ/ℤ` and is transported to `Circle` by the prose target of
  4.1. Used in §4.3.
- `TauCeti.tendsto_planarPoissonIntegral` and `TauCeti.harmonicOnNhd_planarPoissonIntegral`
  (`TauCeti/Analysis/Complex/Poisson/Integral.lean`, imported): the Poisson integral of continuous
  boundary data tends to the boundary value, and the Poisson integral of integrable boundary data
  is harmonic in the disc. Used in §4.3.

### From other roadmaps

- [PositiveDefiniteSequencesAndToeplitzForms][pdstf] §5.3: a finite measure is determined by
  the moments `c_k`, `|k| < N`, when the section of size `N` is not positive definite. Used in
  §2.3.
- [NevanlinnaPickInterpolation][npi] §2.1: Schur parameters (`schurParam` copied verbatim in
  `Suggested.lean`, over Tau Ceti's `TauCeti.schurStep`), and the parameters of a Schur function
  form a Schur sequence; §2.3: every Schur sequence is the parameter sequence of a Schur function;
  §2.4: a Schur function is a finite Blaschke product of degree `n` exactly when its parameters
  stop at `n` with modulus one. Used in §§2.1–2.3.

## Beyond this roadmap

- **The general strong Szegő theorem.** For `w = e^L` with `L` real, bounded and
  `∑ |k| |L̂(k)|² < ∞`, `Dₙ(w) e^{−n L̂(0)} → exp ∑_{k≥1} k |L̂(k)|²` (Szegő 1952 and Widom 1976;
  Nikolski, Theorem 5.6.8, p. 286), and Ibragimov's sharp form
  `∏ (1 − |αⱼ|²)^{−(j+1)} = exp ∑ n |L̂(n)|²` for every absolutely continuous measure with the
  Szegő condition (Simon, Theorem 8.5; Golinskii, Theorem 9.3.2, p. 208), with the
  Golinskii–Ibragimov theorem that `∑ n |αₙ|² < ∞` forces `μₛ = 0`. The proofs read here
  (Nikolski, §5.6.5; Böttcher and Silbermann, §10.4) use determinants `det(I + K)` of trace-class
  perturbations of the identity on the Hardy space. The pinned libraries have no such determinant;
  [RandomMatrices](../RandomMatrices/README.md) §8.3 plans the trace functional and the Fredholm
  determinant of trace-class operators on Tau Ceti's operator-ideal carriers. The pinned Tau Ceti
  has the Schatten classes (`TauCeti/Analysis/OperatorIdeal/Family/Schatten.lean`), the classical
  Hankel operators and Widom's identity for finite Toeplitz sections
  (`TauCeti/Analysis/Fourier/Hardy/Widom.lean`). What the general theorem still needs is that the
  Hankel operators of `w` and `w⁻¹` are Hilbert–Schmidt for the symbol class above, so that the
  Hankel products in Widom's identity are trace class, and the value `exp ∑_{k≥1} k |L̂(k)|²` of
  the Fredholm determinant of the product of the Toeplitz operators of `w` and `w⁻¹`; 4.4 is the
  case that needs none.
- **Rakhmanov's theorem** (`w > 0` almost everywhere implies `αₙ → 0`; Khrushchev, Theorem 8.59,
  p. 358), Khrushchev's formula and the theory of Erdős and Rakhmanov measures (Khrushchev,
  §§8.4–8.6; Simon, §7). The proofs use boundary values of bounded holomorphic functions on the
  disc almost everywhere (Fatou's theorem on the disc), which the pinned libraries do not have;
  [DiracScatteringAndNonlinearFourierTransform][dirac] §§2.4–2.5 plans them on the upper
  half-plane, and no roadmap states the disc form.
- **The Szegő mapping and the Geronimus relations** between measures on `[−2, 2]` and symmetric
  measures on the circle (Simon, §11; the mapping itself is Golinskii, Theorem 9.1.3, p. 201),
  with their consequences on the line: the Denisov–Rakhmanov theorem, Szegő asymptotics outside
  `[−2, 2]`, and the Killip–Simon theorem. They need Jacobi parameters of measures on the line and,
  for Denisov–Rakhmanov, Rakhmanov's theorem.
- **Baxter's theorem**, the Szegő condition with Pollaczek singularities, exponential decay of the
  coefficients, periodic coefficients and the theorems of Simon's §§6, 8–10.

## References

- B. Simon, *OPUC on one foot*, Bull. Amer. Math. Soc. 42 (2005); cited by section, theorem and
  equation numbers of the preprint [arXiv:math/0502485v1][simon], without page numbers, which
  differ from the printed version.
- L. Golinskii, *Orthogonal polynomials on the unit circle*, Chapter 9 of M. E. H. Ismail (ed.),
  with assistance by W. Van Assche, *Encyclopedia of Special Functions: The Askey–Bateman Project*,
  Vol. 1, Cambridge University Press, 2020, pp. 199–241.
- S. Khrushchev, *Orthogonal Polynomials and Continued Fractions: From Euler's Point of View*,
  Encyclopedia of Mathematics and its Applications 122, Cambridge University Press, 2008,
  Chapter 8 (pp. 322–425).
- M. E. H. Ismail, *Classical and Quantum Orthogonal Polynomials in One Variable*, Encyclopedia of
  Mathematics and its Applications 98, Cambridge University Press, 2005, Chapter 8 (pp. 222–253).
- N. Nikolski, *Toeplitz Matrices and Operators*, Cambridge Studies in Advanced Mathematics 182,
  Cambridge University Press, 2020, §§5.6–5.7.
- A. Böttcher and B. Silbermann, *Analysis of Toeplitz Operators*, 2nd ed., Springer, 2006, §10.4.

[simon]: https://arxiv.org/abs/math/0502485
[sfopg]: ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[npi]: ../NevanlinnaPickInterpolation/README.md
[dirac]: ../DiracScatteringAndNonlinearFourierTransform/README.md
[pdstf]: ../PositiveDefiniteSequencesAndToeplitzForms/README.md
[apt]: ../AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials/README.md
