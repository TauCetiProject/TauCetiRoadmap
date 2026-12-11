# Roadmap: classical solutions of linear elasticity

**Summary.** This roadmap proves the classical closed-form solutions of isotropic linear
elasticity as theorems about explicit displacement fields: each field solves the Lamé (Navier)
system `μΔu + (λ + μ)∇(div u) = 0` (with the centrifugal body force for the rotating disc) on its
domain, and its stress `λ (div u) I + μ(∇u + ∇uᵀ)` has the stated values and boundary tractions.
The hypotheses on the constants are that combinations such as `μ`, `λ + μ`, `λ + 2μ` are nonzero
(positive for the complex-potential theorems). A material whose energy is positive definite in
`ℝⁿ` (`μ > 0`, `nλ + 2μ > 0`) satisfies them; in dimensions `2` and `3` this includes every
physical material (`μ > 0`, `3λ + 2μ > 0`), in plane strain and in plane stress.

Headline theorems:

- **Lamé's shells.** In `ℝⁿ`, `n ≥ 2`, the radial fields `(A + B/‖x‖ⁿ) x` are the radial
  solutions of the Lamé system off the origin; the shell `a < ‖x‖ < b` carries the pressures
  `p_a` inside and `p_b` outside exactly for one pair `A, B`, which gives Lamé's thick-walled sphere
  (`n = 3`) and tube in plane strain (`n = 2`), with the hoop stress
  `p(a² + b²)/(b² − a²)` at the bore of a tube under internal pressure `p`. A cavity of radius `a`
  in an unbounded body under pressure `p` has stresses `−p(a/r)ⁿ` and `p(a/r)ⁿ/(n − 1)`.
- **The rotating disc.** For the plane model with Poisson's ratio `ν`, a solid disc of radius `b`
  spinning at angular velocity `ω` has radial stress `(3 + ν)ρω²(b² − r²)/8`; with a central hole
  of radius `a` the hoop stress at the hole is `ρω²((3 + ν)b² + (1 − ν)a²)/4`, which tends to twice
  the central stress of the solid disc as `a → 0`.
- **Kirsch's hole.** For every far-field stress `(s₁₁, s₂₂, s₁₂)` there is an explicit plane
  field that leaves a circular hole free of traction, tends to the far field at infinity, and has
  the hoop stress `s₁₁ + s₂₂ − 2(s₁₁ − s₂₂) cos 2θ − 4s₁₂ sin 2θ` on the hole: the stress
  concentration factor is `3` in uniaxial tension, `2` in equal biaxial tension and `4` in shear.
- **Volterra's dislocations.** The edge dislocation (complex potentials `γ log z`, `γ̄ log z`) and
  the screw dislocation `(b/2π) θ e₃` solve the Lamé system off a cut, their displacements jump by
  the Burgers vector across the cut, and their stresses are single-valued and of order `1/r`; the
  screw dislocation stores `(μb²/4π) log(R/r₀)` per unit length in the annulus `r₀ < r < R`.
- **Saint-Venant's torsion.** The twist field `τ(−x₂x₃, x₁x₃, φ(x₁, x₂))` solves the Lamé system
  exactly where `φ` is harmonic; for the equilateral triangle of side `s` the warping function is a
  cubic and the torsional rigidity is `μ√3 s⁴/80`.

The roadmap consumes EllipticSystemsAndElasticity, whose Lamé operator on `ℝⁿ`, plane Lamé
operator and Kolosov's theorem (holomorphic potentials give plane solutions) carry Layers 1–5,
and HalfSpaceElasticityAndHertzContact, whose stress on `ℝⁿ` it uses. The half-space fields of that
roadmap and the bounded-domain theory of the first are the neighbours; this roadmap supplies the
explicit fields on shells, exterior domains, slit planes and prisms.

Layer 1 treats radial fields in `ℝⁿ`: Lamé's fields, the shell, the cavity, and the
classification of radial solutions. Layer 2 is the rotating disc. Layer 3 solves plane problems
by complex potentials: Kirsch's hole and the edge dislocation. Layer 4 is the screw dislocation and
its energy. Layer 5 is Saint-Venant's torsion and the equilateral triangle.

## Conventions

- `Eⁿ = EuclideanSpace ℝ (Fin n)`, coordinates `x 0, x 1, …`, written `x₁, x₂, …` in prose (so
  `x₁` is `x 0`), `eᵢ` the coordinate vectors, `r = ‖x‖`. Plane displacements are maps `ℂ → ℂ`,
  `z = x + iy`, `u = u₁ + iu₂`, as in EllipticSystemsAndElasticity §5.3.
- The Lamé constants are `λ, μ` (`lam`, `mu` in Lean). `lameOperator λ μ u x i` is
  `μΔuᵢ + (λ + μ)∂ᵢ(div u)` (EllipticSystemsAndElasticity §4.4), written `(Lu)ᵢ`; on `ℂ → ℂ` the
  plane operator is `planeLameOperator` and the plane divergence `planeDiv` (§5.3 there).
- `stress λ μ u x i j = λ (div u) δᵢⱼ + μ(∂ⱼuᵢ + ∂ᵢuⱼ)` on `Eⁿ` (HalfSpaceElasticityAndHertzContact
  §1.1, with its `partialDeriv` and `divergence`), and `planeStress λ μ u z` is the same formula as
  a `2 × 2` matrix for `u : ℂ → ℂ`, indices `0, 1` for `x, y`. The traction on a surface with unit
  normal `n` is `σn`; a pressure `p` on the surface `‖x‖ = a` is the condition `σx = −p x` there.
  On spheres of a radial field `σ = σ_θθ I + (σ_rr − σ_θθ) x xᵀ/r²`; `σ_rr` is the radial stress
  and `σ_θθ` the hoop stress.
- Plane problems use one pair of constants `λ, μ`. Plane strain is the case where these are the
  three-dimensional constants; plane stress replaces `λ` by `λ* = 2λμ/(λ + 2μ)` (Love, Art. 102
  (67); EllipticSystemsAndElasticity §5.2). With `ν₂ = λ/(λ + 2μ)` (written `ν` in Layer 2) and
  `κ = (λ + 3μ)/(λ + μ)`, plane stress gives `ν₂ = ν`, Poisson's ratio `ν = λ/(2(λ + μ))` of the
  material, and `κ = (3 − ν)/(1 + ν)`; plane strain gives `κ = 3 − 4ν`.
- Complex potentials: `kolosovDisplacement λ μ φ ψ = (κφ − z conj(φ′) − conj(ψ))/(2μ)`, the
  displacement of EllipticSystemsAndElasticity §5.3; `log` and `arg` are Mathlib's principal
  branches (`Complex.log`, `Complex.arg`, argument in `(−π, π]`), smooth on `Complex.slitPlane`, the
  complement of `(−∞, 0]`.
- Dislocations: the jump of a displacement across the negative real axis (the half-plane
  `x₂ = 0, x₁ < 0`) is its limit from `x₂ > 0` minus its limit from `x₂ < 0`; the Burgers vector is
  this jump.
- Junk values: `lameRadial A B 0 = 0`, `radialField f 0 = 0` and Lean's `x / 0 = 0` never enter a
  statement, which looks only at points off the origin or off the cut, except where the field is a
  polynomial (`B = 0` in Layer 2).
- `Δ` is Mathlib's Laplacian (`Laplacian.laplacian`), `∂ⱼf(x) = partialDeriv f j x`. Integrals are
  Bochner integrals for Lebesgue measure on `ℂ` and `E²`.

## Layer 1: radial fields in `ℝⁿ`

### 1.1 Lamé's radial fields

Define `lameRadial A B x = (A + B/‖x‖ⁿ) x`. Prove (`lameRadial_solution`): for all `λ, μ, A, B`
and every `n`, the field is smooth on `Eⁿ ∖ {0}` and at every `x ≠ 0`

- `L(lameRadial A B)(x) = 0`, and
- `σᵢⱼ = ((nλ + 2μ)A + 2μB/rⁿ) δᵢⱼ − 2nμB xᵢxⱼ/rⁿ⁺²`.

Hence `σx = σ_rr x` with `σ_rr = (nλ + 2μ)A − 2(n − 1)μB/rⁿ`, and the hoop stress is
`σ_θθ = (nλ + 2μ)A + 2μB/rⁿ`.

*Needs:* EllipticSystemsAndElasticity §4.4; HalfSpaceElasticityAndHertzContact §1.1; Mathlib
smoothness of the norm off the origin, `iteratedFDeriv_two_apply` and the symmetry of second
derivatives (`ContDiffAt.isSymmSndFDerivAt`).

(Proved here; Love, Art. 98 (v) for `n = 3` and Art. 100 (55) for `n = 2`.) Write
`v(x) = x/rⁿ`. Off the origin `∂ⱼvᵢ = δᵢⱼ/rⁿ − n xᵢxⱼ/rⁿ⁺²`, symmetric in `i, j`, so
`div v = n/rⁿ − n/rⁿ = 0` and `Δvᵢ = ∑ⱼ ∂ⱼ∂ⱼvᵢ = ∑ⱼ ∂ⱼ∂ᵢvⱼ = ∂ᵢ div v = 0`. Thus `Lv = 0`, and
`L(Ax) = 0` since `Ax` is linear. `lameOperator` is read through `iteratedFDeriv_two_apply` as the
coordinate second derivatives of a field `C²` near `x`. For the stress, `div u = nA` and
`∂ⱼuᵢ + ∂ᵢuⱼ = 2Aδᵢⱼ + 2B(δᵢⱼ/rⁿ − n xᵢxⱼ/rⁿ⁺²)`. Contracting with `x` gives `σ_rr`, and on a
vector orthogonal to `x` the stress acts by `σ_θθ`.

**Checks.** `n = 3`: `σ_rr = (3λ + 2μ)A − 4μB/r³`, `σ_θθ = (3λ + 2μ)A + 2μB/r³` (Love, Art. 98
(iii) with `U = Ar + B/r²`). `n = 1`: `x/|x|` is locally constant off `0` and `σ = (λ + 2μ)A`. The
stress at a point: for `n = 2`, `λ = μ = 1`, `A = 0`, `B = 1`,
at `x = (3, 4)`, `σ₀₀ = 2/25 − 4·9/625 = 14/625`.

### 1.2 The shell under pressure

Prove (`lameRadial_shell_iff`): let `n ≥ 2`, `0 < a < b`, `μ ≠ 0`, `nλ + 2μ ≠ 0` and
`p_a, p_b ∈ ℝ`. The field `lameRadial A B` satisfies `σx = −p_a x` on `‖x‖ = a` and `σx = −p_b x` on
`‖x‖ = b` exactly when

`A = (p_a aⁿ − p_b bⁿ)/((nλ + 2μ)(bⁿ − aⁿ))` and `B = (p_a − p_b) aⁿbⁿ/(2(n − 1)μ(bⁿ − aⁿ))`.

Then, for `a ≤ r ≤ b`,
`σ_rr = (p_a aⁿ − p_b bⁿ)/(bⁿ − aⁿ) − (p_a − p_b) aⁿbⁿ/((bⁿ − aⁿ) rⁿ)` and
`σ_θθ = (p_a aⁿ − p_b bⁿ)/(bⁿ − aⁿ) + (p_a − p_b) aⁿbⁿ/((n − 1)(bⁿ − aⁿ) rⁿ)`, independent of
`λ, μ`.

*Needs:* §1.1.

(Love, Art. 98 (vi) for `n = 3`, Art. 100 (56)–(57) for `n = 2`; the general case is proved
here.) By §1.1, `σx = σ_rr(r) x`, and spheres of radius `a, b` contain points with a nonzero
coordinate, so the two conditions say `σ_rr(a) = −p_a` and `σ_rr(b) = −p_b`: the linear system
`(nλ + 2μ)A − 2(n − 1)μB/aⁿ = −p_a`, `(nλ + 2μ)A − 2(n − 1)μB/bⁿ = −p_b`, whose determinant
`2(n − 1)μ(nλ + 2μ)(bⁿ − aⁿ)/(aⁿbⁿ)` is nonzero. The formulas for `σ_rr`, `σ_θθ` follow by
substitution.

**Checks.**

- Love's sphere (`n = 3`, outer pressure `p₀` at `r₀ = b`, inner `p₁` at `r₁ = a`): the radial
  displacement `Ar + B/r²` is
  `(p₁r₁³ − p₀r₀³) r/((3λ + 2μ)(r₀³ − r₁³)) + r₀³r₁³(p₁ − p₀)/(4μ(r₀³ − r₁³) r²)`; for `p_b = 0` the
  greatest hoop stress is at the inner surface, `p_a(b³ + 2a³)/(2(b³ − a³))`.
- Lamé's tube (`n = 2`, `p_b = 0`): `σ_θθ(a) = p_a(a² + b²)/(b² − a²)`; at `a = 1`, `b = 2`,
  `p_a = 1` this is `5/3`. For `n = 3` and the same data `σ_θθ(1) = 5/7` and `σ_θθ(2) = 3/14`.
- `n = 1` is excluded: there `σ_rr = (λ + 2μ)A` does not involve `B`, the system is singular, and
  the conditions with `p_a = p_b` hold for every `B`.
- Shrink fit (Love, Art. 101). An inner shell `a < r < c` free inside and an outer shell
  `c < r < b` free outside, pressed together by a pressure `P` at `r = c`, have radial
  displacements at `r = c` differing by
  `δ = P c^{n+1} n (bⁿ − aⁿ)(λ + 2μ)/(2(n − 1)μ(nλ + 2μ)(cⁿ − aⁿ)(bⁿ − cⁿ))`.
  For `n = 2` in plane stress (`λ ↦ λ*`) this is `P = Eδ(b² − c²)(c² − a²)/(2c³(b² − a²))`,
  `E = μ(3λ + 2μ)/(λ + μ)`; for `n = 2`, `λ = μ = 1`, `a = 1`, `c = 2`, `b = 3`, `δ = 16P/5`.

### 1.3 The pressurised cavity

Prove (`lameRadial_cavity_iff`): let `n ≥ 2`, `a > 0`, `μ ≠ 0`, `nλ + 2μ ≠ 0`, `p ∈ ℝ`. The field
`lameRadial A B` satisfies `σx = −p x` on `‖x‖ = a` and every stress component tends to `0` as
`‖x‖ → ∞` exactly when `A = 0` and `B = p aⁿ/(2(n − 1)μ)`. Then `σ_rr = −p(a/r)ⁿ` and
`σ_θθ = p(a/r)ⁿ/(n − 1)` for `r > 0`.

*Needs:* §1.1.

(Proved here; Love, Art. 98 (v), the origin inside a cavity.) By §1.1 the stress is
`(nλ + 2μ)A δᵢⱼ + O(r⁻ⁿ)`, since `|xᵢxⱼ|/rⁿ⁺² ≤ r⁻ⁿ`; its limit is `0` exactly when
`(nλ + 2μ)A = 0`, that is `A = 0`. The traction condition is then `−2(n − 1)μB/aⁿ = −p`.

**Checks.** `n = 3`: hoop stress `pa³/(2r³)`, half the pressure at the wall; `n = 2`: the
pressurised circular hole, `σ_θθ = pa²/r²`. Without the condition at infinity the field with
`A = 1`, `B = (n λ + 2μ + p) aⁿ/(2(n − 1)μ)` also carries the pressure `p` on the wall.

### 1.4 Radial solutions are Lamé's

Define `radialField f x = (f(‖x‖)/‖x‖) x` for a profile `f : ℝ → ℝ`. Prove
(`radialField_lameOperator_eq_zero_iff`): let `n ≥ 1`, `0 ≤ a < b`, `λ + 2μ ≠ 0`, and `f` of class
`C²` on `(a, b)`. Then `L(radialField f) = 0` on the shell `a < ‖x‖ < b` exactly when there are
`A, B` with `f(r) = Ar + B/rⁿ⁻¹` for `a < r < b`. On the shell, `radialField f` is then
`lameRadial A B`.

*Needs:* §1.1.

(Love, Art. 98 (iv)–(v) and Art. 100 (54)–(55) for `n = 3, 2`; proved here for every `n`.) Write
`u = h(r)x` with `h = f/r`, of class `C²` near every point of the shell. Then
`∂ⱼuᵢ = hδᵢⱼ + h′xᵢxⱼ/r`, symmetric, so as in §1.1 `Δuᵢ = ∂ᵢ div u` and
`Lu = (λ + 2μ)∇ div u`. Here `div u = nh + rh′ = f′ + (n − 1)f/r =: g(r)` and
`∇ div u = g′(r) x/r`. So `Lu = 0` on the shell exactly when `g′ = 0` on `(a, b)` (evaluate at
`x = r e₁`), that is `g` is a constant `c` on the interval. Then `(rⁿ⁻¹f)′ = rⁿ⁻¹g = c rⁿ⁻¹`, so
`rⁿ⁻¹f = c rⁿ/n + B` and `f = Ar + B/rⁿ⁻¹` with `A = c/n`. Conversely such `f` has
`g = nA`.

**Checks.** `n = 1`: the profiles are `Ar + B` and the field is `(A|x| + B) sign x`. The
reduction `Lu = (λ + 2μ)(f″ + (n − 1)(f′/r − f/r²)) x/r` holds for `f = r³`, `eʳ`, `r² log r`
at `n = 1, …, 4`. Without `λ + 2μ ≠ 0` the statement fails: for `λ = −2μ` every radial field
solves `Lu = 0`, for instance `f(r) = r²`.

### Examples

- The thick-walled sphere and the tube of Lamé are §1.2 at `n = 3` and `n = 2`, and the cavity of
  §1.3 is the limit `b → ∞` of §1.2 with `p_b = 0`: `A → 0` and `B → p aⁿ/(2(n − 1)μ)`.

### Dependencies

EllipticSystemsAndElasticity §4.4 (`lameOperator`); HalfSpaceElasticityAndHertzContact §1.1
(`stress`); Mathlib calculus on `Eⁿ`.

## Layer 2: the rotating disc

### 2.1 The rotating field

Define, in the plane `E²` with constants `λ, μ`,
`rotatingDisc λ μ ρ ω A B x = (A + B/r² − ρω²r²/(8(λ + 2μ))) x`. Prove (`rotatingDisc_solution`):
let `λ + 2μ ≠ 0` and `ν = λ/(λ + 2μ)`. At every `x ≠ 0`, and at every `x` when `B = 0`,

- `L(rotatingDisc)(x) + ρω² x = 0`, and
- `σ = σ_θθ I + (σ_rr − σ_θθ) xxᵀ/r²` with `σ_rr = 2(λ + μ)A − 2μB/r² − (3 + ν)ρω²r²/8` and
  `σ_θθ = 2(λ + μ)A + 2μB/r² − (1 + 3ν)ρω²r²/8` (at `x = 0` the second term is `0`).

*Needs:* §1.1.

(Love, Art. 102 (67), (71)–(73); proved here.) The `A`, `B` parts are §1.1 at `n = 2`. The part
`w = −C r² x`, `C = ρω²/(8(λ + 2μ))`, is a polynomial with symmetric gradient
`−C(r²δᵢⱼ + 2xᵢxⱼ)`, so `Lw = (λ + 2μ)∇ div w = (λ + 2μ)∇(−4Cr²) = −8C(λ + 2μ)x = −ρω²x`. The
stress of `h(r)x` is `λ(2h + rh′)I + 2μ(hI + h′xxᵀ/r)`. With `h = A + B/r² − Cr²` this gives
`σ_θθ = 2(λ + μ)A + 2μB/r² − (4λ + 2μ)Cr²` and `σ_rr − σ_θθ = 2μrh′ = −4μB/r² − 4μCr²`, where
`(4λ + 2μ)C = (1 + 3ν)ρω²/8` and `(4λ + 6μ)C = (3 + ν)ρω²/8`.

**Checks.** With `λ = λ*` (plane stress), `ν` is Poisson's ratio and the formulas are Love's (71)
without the terms in `z`, which average to zero over the thickness.

### 2.2 Free discs

Prove (`rotatingDisc_free_iff`): let `μ ≠ 0`, `λ + μ ≠ 0`, `λ + 2μ ≠ 0`, `ν = λ/(λ + 2μ)`,
`0 < a < b`.

- **Solid disc.** With `B = 0` the rim `‖x‖ = b` is free of traction exactly when
  `A = (3 + ν)ρω²b²/(16(λ + μ))`; then `σ_rr = (3 + ν)ρω²(b² − r²)/8` and
  `σ_θθ = ρω²((3 + ν)b² − (1 + 3ν)r²)/8`.
- **Disc with a hole.** Both rims `‖x‖ = a, b` are free exactly when
  `A = (3 + ν)ρω²(a² + b²)/(16(λ + μ))` and `B = (3 + ν)ρω²a²b²/(16μ)`; then
  `σ_rr = (3 + ν)ρω²(a² + b² − r² − a²b²/r²)/8` and
  `σ_θθ = ρω²((3 + ν)(a² + b² + a²b²/r²) − (1 + 3ν)r²)/8`, and at the hole
  `σ_θθ(a) = ρω²((3 + ν)b² + (1 − ν)a²)/4`.

*Needs:* §2.1.

(Love, Art. 102 (71) and (73); proved here.) By §2.1 the traction on `‖x‖ = c` is `σ_rr(c) x`;
the solid case is one linear equation with coefficient `2(λ + μ) ≠ 0`, the annular case a system
with determinant `4μ(λ + μ)(b² − a²)/(a²b²) ≠ 0`.

**Checks.** `λ = μ = 1` (`ν = 1/3`), `ρ = ω = 1`, `b = 2`: the solid disc has `σ_rr = σ_θθ = 5/3`
at the centre; with `a = 1` the hoop stress at the hole is `7/2`, and as `a → 0` it tends to
`(3 + ν)ρω²b²/4 = 10/3`, twice the central stress.

### Examples

- Love's rotating disk of thickness `2l` in generalized plane stress is §2.2 with `λ = λ*`.

### Dependencies

Layer 1.

## Layer 3: plane problems by complex potentials

### 3.1 Kirsch's hole

Define `planeStress` (Conventions), `kolosovDisplacement`, and, for a radius `a` and a far-field
stress `(s₁₁, s₂₂, s₁₂)`, with `Γ = (s₁₁ + s₂₂)/4` and `Γ′ = (s₂₂ − s₁₁)/2 + i s₁₂`,

`kirschPhi(z) = Γz − conj(Γ′)a²/z`, `kirschPsi(z) = Γ′z − 2Γa²/z − conj(Γ′)a⁴/z³`.

Prove (`kirsch_solution`): let `μ > 0`, `λ + μ > 0`, `a > 0` and `u = kirschDisplacement`, the
Kolosov displacement of these potentials. Then

- `planeLameOperator λ μ u z = 0` for `z ≠ 0`;
- on `|z| = a`, `z = a e^{iθ}`, the traction `σ(cos θ, sin θ)` vanishes and the hoop stress is
  `σ_θθ = s₁₁ + s₂₂ − 2(s₁₁ − s₂₂) cos 2θ − 4s₁₂ sin 2θ`;
- `σ(z) → (s₁₁, s₁₂; s₁₂, s₂₂)` as `|z| → ∞`.

*Needs:* EllipticSystemsAndElasticity §5.3.

(Proved here; the uniaxial case `s₁₁ = T`, `s₂₂ = s₁₂ = 0` is Kirsch's hole of
EllipticSystemsAndElasticity §5.3, whose potentials are these.) The potentials are holomorphic on
`ℂ ∖ {0}`, so the first item is Kolosov's theorem,
`TauCetiRoadmap.EllipticSystemsAndElasticity.planeLameOperator_kolosov`. For the stress, with
`∂_z̄ = (∂₁ + i∂₂)/2`: `2μ∂_z u = κφ′ − conj(φ′)` and `2μ∂_z̄ u = −z conj(φ″) − conj(ψ′)`, whence
`σ₁₁ + σ₂₂ = 2(λ + μ) Re(2∂_z u) = 4 Re φ′` (as `κ − 1 = 2μ/(λ + μ)`) and
`σ₂₂ − σ₁₁ + 2iσ₁₂ = −4μ conj(∂_z̄ u) = 2(z̄φ″ + ψ′)`. In polar components
`σ_rr + σ_θθ = σ₁₁ + σ₂₂` and `σ_θθ − σ_rr + 2iσ_rθ = e^{2iθ}(σ₂₂ − σ₁₁ + 2iσ₁₂)`. Here
`φ′ = Γ + conj(Γ′)a²/z²`, `φ″ = −2conj(Γ′)a²/z³` and `ψ′ = Γ′ + 2Γa²/z² + 3conj(Γ′)a⁴/z⁴`; at
`z = a e^{iθ}` this gives `σ_rr = σ_rθ = 0` and `σ_θθ = 4Γ + 4 Re(conj(Γ′)e^{−2iθ})`, the stated
hoop stress. As `|z| → ∞`, `φ′ → Γ`, `z̄φ″ → 0`, `ψ′ → Γ′`, so `σ₁₁ + σ₂₂ → s₁₁ + s₂₂` and
`σ₂₂ − σ₁₁ + 2iσ₁₂ → s₂₂ − s₁₁ + 2is₁₂`.

**Checks.**

- Uniaxial tension `T`: `σ_θθ = T(1 − 2 cos 2θ)`, `3T` at `θ = ±π/2` and `−T` at `θ = 0`.
- Equal biaxial tension `T`: `σ_θθ = 2T` everywhere on the hole.
- Shear `s₁₂ = τ`: `σ_θθ = −4τ sin 2θ`, `4τ` at `θ = −π/4`; equivalently `s₁₁ = T`, `s₂₂ = −T`
  gives `−4T cos 2θ`.
- The hoop stress does not depend on `λ, μ`.

### 3.2 Volterra's edge dislocation

Define, for `b ∈ ℂ` and `γ = −iμb/(π(κ + 1))`, `edgeDislocation λ μ b` as the Kolosov
displacement of `φ = γ log z`, `ψ = conj(γ) log z`. Prove (`edgeDislocation_solution`): let
`μ > 0`, `λ + μ > 0` and `D = μ(λ + μ)/(π(λ + 2μ))`. Then

- the edge dislocation solves the plane Lamé system on the slit plane;
- for every `x < 0` its limits at `x` from above and from below exist and differ by `b`;
- on the slit plane, with `b = b₁ + ib₂`, `z = x + iy`, `r = |z|`,
  `σ₁₁ = D(−b₁y(3x² + y²) + b₂x(x² − y²))/r⁴`, `σ₂₂ = D(b₁y(x² − y²) + b₂x(x² + 3y²))/r⁴`,
  `σ₁₂ = D(b₁x(x² − y²) + b₂y(x² − y²))/r⁴`.

*Needs:* §3.1; EllipticSystemsAndElasticity §5.3.

(Love, Art. 156A (5) and (c), Volterra's many-valued displacements; proved here.) `log` is
holomorphic on the slit plane, so the first item is Kolosov's theorem. With
`log z = log|z| + i arg z`, `2μu = κγ log z − γ̄ z/z̄ − γ conj(log z)`; as `z → x < 0` from above
`arg z → π` (Mathlib `Complex.tendsto_arg_nhdsWithin_im_nonneg_of_re_neg_of_im_zero`) and from
below `arg z → −π` (`Complex.tendsto_arg_nhdsWithin_im_neg_of_re_neg_of_im_zero`), while
`z/z̄` is continuous at `x`; the jump of `2μu` is `2πiγ(κ + 1)`, so the jump of `u` is
`πiγ(κ + 1)/μ = b`. The stresses come from the formulas of the route of §3.1 with
`φ′ = γ/z`, `φ″ = −γ/z²`, `ψ′ = γ̄/z`, and `μ/(κ + 1) = μ(λ + μ)/(2(λ + 2μ))`.

Love's many-valued displacement (6) of Art. 156A (c) has the same jump as the field with
`b = iπA/(λ + 2μ)`, but it also carries a line force: its normal traction (8) has the resultant
`(2π(λ + μ)A/(λ + 2μ), 0)` on every circle about the origin. The stress of the field here is that
of Love's (6) plus his one-valued displacement (9) with `A₁ = −(λ + μ)A/(λ + 2μ)`, which removes
the force; this force-free field is the edge dislocation of the dislocation literature.

**Checks.**

- Plane strain: `D = μ/(2π(1 − ν))`, the classical prefactor.
- `b = 1` (`b₂ = 0`): on the positive real axis (`y = 0`, `x > 0`), `σ₁₂ = D/x` and
  `σ₁₁ = σ₂₂ = 0`.
- The resultant force on every circle `|z| = R` is `0`: the field is a dislocation without a
  line force.

### Examples

- The circular hole under internal pressure of §1.3 (`n = 2`) has potentials `φ = 0`,
  `ψ = −pa²/z`, and the Kirsch field with `s₁₁ = s₂₂ = T` adds `ψ = −Ta²/z` to the uniform field.

### Dependencies

EllipticSystemsAndElasticity §5.3; Mathlib's complex logarithm and argument.

## Layer 4: the screw dislocation

### 4.1 The screw dislocation

Define `screwDislocation b x = (b/2π) arg(x₁ + ix₂) e₃` on `E³`. Prove
(`screwDislocation_solution`): for all `λ, μ, b`,

- at every `x` with `x₁ + ix₂` in the slit plane, `L(screwDislocation b)(x) = 0`, and the only
  nonzero stresses are `σ₁₃ = σ₃₁ = −μb x₂/(2π(x₁² + x₂²))` and `σ₂₃ = σ₃₂ = μb x₁/(2π(x₁² + x₂²))`;
- for `x₁ < 0`, the third component at `(x₁, t, x₃)` has limits as `t → 0⁺` and `t → 0⁻` that
  differ by `b`.

*Needs:* §1.1.

(Love, Art. 156A (5), the discontinuity `l₃` in `w`; proved here.) The field is `w e₃` with
`w = (b/2π) arg`, smooth where `arg` is (it is the imaginary part of the holomorphic `log`), and
harmonic in `x₁, x₂`; `div u = ∂₃w = 0` and `Δu = (Δw)e₃ = 0`, so `Lu = 0`. The stresses are
`μ∂₁w`, `μ∂₂w` with `∇ arg = (−x₂, x₁)/(x₁² + x₂²)`. As `t → 0⁺` (`t → 0⁻`), `arg(x₁ + it)` tends
to `π` (to `−π`) by the two Mathlib limits cited in §3.2, so `w` jumps by `b`.

### 4.2 Energy per unit length

Define `strainEnergyDensity λ μ u x = (1/4) ∑ᵢⱼ σᵢⱼ(∂ⱼuᵢ + ∂ᵢuⱼ)`, the density `σ : e(u)/2`.
Prove (`integral_screwDislocation_energy`): for `0 < r₀ < R`,
`∫_{r₀ < |z| < R} W(z₁, z₂, 0) dz = (μb²/4π) log(R/r₀)`, where `W` is the strain-energy density of
the screw dislocation and `z = z₁ + iz₂`.

*Needs:* §4.1; Mathlib polar coordinates (`integral_comp_polarCoord_symm`).

(Proved here.) Off the negative real axis, a null set, §4.1 gives
`W = μ((∂₁w)² + (∂₂w)²)/2 = μb²/(8π²r²)`. In polar coordinates the integral is
`∫_{r₀}^{R} ∫_{−π}^{π} μb²/(8π²r²) r dθ dr = (μb²/4π) log(R/r₀)`.

**Checks.** `W` does not depend on `λ`; the energy grows without bound as `r₀ → 0` or `R → ∞`.

### Examples

- On a hollow cylinder `r₀ < r < R` the screw dislocation leaves both cylindrical surfaces free
  of traction, since `σ₁₃x₁ + σ₂₃x₂ = 0`; the edge dislocation of §3.2 does not (for `b = 1`, at
  `z = R` the traction is `(0, D/R)`).

### Dependencies

§1.1 (definitions); Mathlib's argument with its limits at the cut, and polar coordinates.

## Layer 5: Saint-Venant's torsion

### 5.1 The torsion field

Define `saintVenantField τ φ x = τ(−x₂x₃, x₁x₃, φ(x₁, x₂))` for a warping function
`φ : E² → ℝ`. Prove (`saintVenantField_solution`): let `μτ ≠ 0`, `U ⊆ E²` open, `φ` of class `C²`
on `U`, and `(x₁, x₂) ∈ U`. Then `L(saintVenantField τ φ)(x) = 0` exactly when
`Δφ(x₁, x₂) = 0`, and the only nonzero stresses at `x` are `σ₁₃ = σ₃₁ = μτ(∂₁φ − x₂)` and
`σ₂₃ = σ₃₂ = μτ(∂₂φ + x₁)`.

*Needs:* §1.1.

(Love, Art. 216 (1)–(5); proved here.) The gradient has `∂₂u₁ = −τx₃`, `∂₃u₁ = −τx₂`,
`∂₁u₂ = τx₃`, `∂₃u₂ = τx₁`, `∂₁u₃ = τ∂₁φ`, `∂₂u₃ = τ∂₂φ`, all others `0`; so `div u = 0`,
`σ₁₂ = 0`, and `Lu = μΔu = μτ(0, 0, Δφ)`.

**Checks.** The traction on a lateral surface with normal `(ν₁, ν₂, 0)` is
`μτ((∂₁φ − x₂)ν₁ + (∂₂φ + x₁)ν₂) e₃`, which vanishes exactly when `∂_νφ = x₂ν₁ − x₁ν₂`, Love's
boundary condition (5). `φ = 0` is the circular section: the stress `μτ(−x₂, x₁)` is tangent to
every circle about the axis.

### 5.2 The equilateral triangle

Define the triangle `T_a = {x₁ < a, x₁ − √3x₂ + 2a > 0, x₁ + √3x₂ + 2a > 0}` of altitude `3a` with
centroid `0`, and `φ_a(x₁, x₂) = (3x₁²x₂ − x₂³)/(6a)`. Prove (`equilateralTriangle_torsion`): for
`a > 0`, `φ_a` is harmonic, satisfies `∂_νφ_a = x₂ν₁ − x₁ν₂` on each side for its outward unit
normal `ν = (1, 0)`, `(−1/2, √3/2)`, `(−1/2, −√3/2)`, and

`∫_{T_a} (x₁² + x₂² + x₁∂₂φ_a − x₂∂₁φ_a) = 9√3a⁴/5`.

With §5.1 the torsion field of `φ_a` solves the Lamé system in the prism over `T_a` with free
lateral surface, and the twisting couple is `Cτ` with torsional rigidity `C = 9√3μa⁴/5`, which is
`μ√3s⁴/80` for the side `s = 2√3a`.

*Needs:* §1.1; Mathlib interval integrals and Fubini on `E²`.

(Love, Art. 222 for `φ_a`, as the conjugate of `ψ = −(x₁³ − 3x₁x₂²)/(6a)`; Art. 216 (7) for the
rigidity; the value is proved here.) `∂₁₁φ_a = x₂/a = −∂₂₂φ_a`. On `x₁ = a`, `∂₁φ_a = x₁x₂/a = x₂`;
on the other two sides the condition is the same identity after substituting `x₁ = ±√3x₂ − 2a`.
The integrand is `x₁² + x₂² + x₁(x₁² − x₂²)/(2a) − x₁x₂²/a`; integrating over
`|x₂| < (x₁ + 2a)/√3` and then `−2a < x₁ < a` gives `9√3a⁴/5`.

**Checks.** The polar moment `∫_{T_a}(x₁² + x₂²)` is `3√3a⁴`, and the ratio of the rigidity to it
is `3/5`, below `1`, the value for the disc (`φ = 0`).

### Examples

- The disc, the ellipse and the annulus are the classical sections whose scalar torsion problem
  is outside this roadmap (Scope and ownership).

### Dependencies

§1.1 (definitions); Mathlib calculus and integration on `E²`.

## Scope and ownership

**Owned here.** The radial fields `lameRadial`, `radialField`, `rotatingDisc`, the plane stress
`planeStress`, Kolosov's displacement `kolosovDisplacement`, Kirsch's potentials and
displacement, the two dislocation fields, the strain-energy density, the Saint-Venant field, the
triangle and its warping function, and the twelve theorems above.

**Consumed.** EllipticSystemsAndElasticity owns the Lamé operator (§4.4), the plane divergence and
plane Lamé operator, Kolosov's theorem and the completeness of the representation (§5.3); its
Kirsch check (§5.3) is the uniaxial case of §3.1, and its plane strain and plane stress (§5.2)
define the reading of Layers 2–3. HalfSpaceElasticityAndHertzContact owns the stress, the
divergence and the partial derivative on `Eⁿ` (§1.1); its half-space solutions are not used.
The strain `strainLp` and divergence `w1pDiv` of EllipticSystemsAndElasticity are read from weak
gradients of Sobolev maps on an open set, while the fields here are classical and singular at the
origin or the cut, so the pointwise objects of HalfSpaceElasticityAndHertzContact are used. Tau
Ceti's `TauCeti.Stokes.stress` (`TauCeti/Analysis/PDE/Stokes/LocalIdentities.lean`) is the
Newtonian stress `−pI + μ(Du + Duᵀ)` of a velocity and a pressure on `ι → ℝ`, whose norm is the
sup norm; the radial statements need the Euclidean norm, and the elastic stress has no pressure
field, so it is not used.

**Not treated.**

- Uniqueness among all fields. Within radial fields, §1.4 and the constant-matching of §§1.2,
  1.3, 2.2 give uniqueness. Uniqueness of the traction problems among all `H¹` fields (up to rigid
  motions) is a statement of EllipticSystemsAndElasticity §4.2, and identifying a classical field
  on a shell with a weak solution needs a Gauss–Green formula with boundary traces; neither is
  used here. Exterior problems (cavity, hole, dislocations) have no uniqueness statement here.
- Inglis's elliptic hole and other conformal-map solutions; cracks and stress intensity factors.
- Love's three-dimensional corrections to the rotating disc and shaft (the terms in `z`), and
  rotating spheres.
- The torsion of rectangles (Saint-Venant's series), flexure of cantilevers, and the scalar
  torsion problem of the disc, the ellipse and the annulus, whose torsion functions and
  rigidities are in google-deepmind/formal-papers (Prior formalization).
- Dislocations in finite bodies (Love's hollow cylinders with free surfaces), dislocation
  interactions (Peach–Koehler), and core regularisations.

**Prior formalization.** No public Lean development proves these closed forms. Related work:

- google-deepmind/formal-papers (commit `91adefe6`, PaperLib), `Analysis/Spectral/
  TorsionalRigidity/`: a variational torsional rigidity on open sets of `Eⁿ`, its values for the
  disc and the ellipse, the Saint-Venant inequality (`QuantitativeSaintVenant.lean`), and the
  annulus stress function `TauCeti.PDE.annulusTorsionStressFunction` (`MultiplyConnected.lean`).
  These are the scalar Prandtl problem; the elastic derivation of §5.1 and the triangle are not
  there.
- google-deepmind/formal-papers-2024 (commit `cd973309`), arXiv 2410.22720,
  `DislocationElasticity.lean`: Cai's core-regularised edge-dislocation stress
  `Papers.arxiv_2410_22720.regDislocationStress2D`, a definition, with its divergence-free property
  for a positive core radius (`Papers.arxiv_2410_22720.regDislocationStress2D_div_free`) and decay
  of the associated strain. No displacement, Lamé system or Burgers jump.
- facebookresearch/atlas-lean (commit `9b10bd32`), `PhyslibExt/Reliability/
  PhysicalFailureEvents.lean`: engineering formulas such as `Reliability.shaftShearStress` as
  definitions; no elastic fields.

## Exact supplier contracts

### From Mathlib

- `iteratedFDeriv_two_apply`, `ContDiffAt.isSymmSndFDerivAt`: second derivatives as iterated
  partials, and their symmetry.
- `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`: `Δ` as a sum of second
  partials.
- `Complex.slitPlane`, `Complex.isOpen_slitPlane`, `Complex.differentiableAt_log`
  (`Complex.slitPlane` membership), `Complex.tendsto_arg_nhdsWithin_im_nonneg_of_re_neg_of_im_zero`,
  `Complex.tendsto_arg_nhdsWithin_im_neg_of_re_neg_of_im_zero`.
- `integral_comp_polarCoord_symm` (polar coordinates on `ℝ²`), `MeasureTheory.integral_prod`.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

- `lameOperator` (§4.4), `planeDiv`, `planeLameOperator` (§5.3): definitions, copied verbatim.
- `TauCetiRoadmap.EllipticSystemsAndElasticity.planeLameOperator_kolosov`
  (§5.3): for `μ > 0`, `λ + μ > 0`, `φ, ψ` holomorphic on an open
  `Ω ⊆ ℂ` and `z ∈ Ω`, the Kolosov displacement solves `planeLameOperator λ μ u z = 0`. Used in
  §§3.1–3.2.

### From TauCetiRoadmap.HalfSpaceElasticityAndHertzContact

- `partialDeriv`, `divergence`, `stress` (§1.1): definitions, copied verbatim.

## References

- [Love] A. E. H. Love, *A Treatise on the Mathematical Theory of Elasticity*, 3rd ed., Cambridge
  University Press, 1920 (archive.org item `cu31924001072259`): Arts. 98, 100–102 (pp. 139–146),
  Art. 156A (pp. 221–226), Arts. 216 and 222 (pp. 316–317, 324).
- [Elasticity] EllipticSystemsAndElasticity, §§4.4, 5.2, 5.3 (this repository).
- [Hertz] HalfSpaceElasticityAndHertzContact, §1.1 (this repository).
