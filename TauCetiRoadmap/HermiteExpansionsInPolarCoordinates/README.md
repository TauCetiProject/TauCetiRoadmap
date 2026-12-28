# Roadmap: Hermite expansions in polar coordinates

**Summary.** The polynomials orthogonal for the Gaussian measure on `ℝᵈ` have two natural bases. In
Cartesian coordinates the basis consists of products of Hermite polynomials in the single
coordinates. In polar coordinates it consists of a Laguerre polynomial in `|x|²` times a harmonic
polynomial. This roadmap develops the passage between them, with all constants, in every dimension
`d ≥ 1`. Its tool is the operator `exp(−Δ/2)` on polynomials. It turns monomials into products of
Hermite polynomials; it turns `|x|²ⁿ h`, for a homogeneous harmonic polynomial `h` of degree `l`,
into a constant times the Laguerre polynomial of degree `n` and parameter `l + d/2 − 1` at `|x|²/2`,
times `h`; and it carries the algebraic Fischer pairing to the Gaussian inner product.

The main results are these. If orthonormal bases of the harmonic polynomials of each degree are
chosen, the normalized products of Laguerre and harmonic polynomials are a Hilbert basis of the
real or complex Gaussian `L²`, and, with the Gaussian factor, of `L²(ℝᵈ)`. They are the joint
eigenfunctions of the number operator and the Laplacian of the sphere, and the functions on `ℝᵈ` are
eigenfunctions of the Fourier transform with the eigenvalue `(−i)^{2n+l}`. The bilinear generating
function of the Laguerre polynomials, the formula of Hille and Hardy, is proved for every real
parameter and gives Mehler's kernel in polar coordinates. For two independent standard Gaussian
vectors, products of Hermite polynomials are expanded in the rotated pair with orthogonal
coefficients, and integrals of a function of the difference reduce to one variable. For two
independent Gaussian vectors with any covariance matrices, a barycentre is given that is independent
of the difference. The derivatives of the Gaussian are the Cartesian Hermite tensors, and the
projection onto harmonic polynomials is explicit.

The two bases are used together in the harmonic analysis of the Fourier transform, in the quantum
mechanics of the isotropic oscillator and in the kinetic theory of gases, where the Laguerre
polynomials are named after Sonine. The harmonic polynomials, the Fischer pairing and the product
Hermite basis are in Tau Ceti. [LaguerreJacobi](../LaguerreJacobi/README.md) supplies the Laguerre
polynomials and their orthogonality in one variable.
[OrnsteinUhlenbeckSemigroup](../OrnsteinUhlenbeckSemigroup/README.md) supplies Mehler's formula in
Cartesian form, which is given its polar form here.
[SpecialFunctionsHigherSpheres](../SpecialFunctionsHigherSpheres/README.md) and
[SpecialFunctionsMotionGroupsBessel](../SpecialFunctionsMotionGroupsBessel/README.md) treat the
Fourier transform in polar coordinates by Bessel functions, where this roadmap uses polynomials.

Layer 1 is the algebra of the heat operator over a commutative `ℚ`-algebra. Layer 2 gives the polar
Hilbert basis of the Gaussian `L²` with its norms. Layer 3 treats the operators that are diagonal in
it: the number operator, the Laplacian of the sphere, the Fourier transform and the Laguerre
generating kernel. Layer 4 is about two Gaussian vectors. Layer 5 is about Cartesian tensors:
derivatives of the Gaussian and the explicit harmonic projection.

## Conventions

- `σ` is a finite type with `d` elements, `E = EuclideanSpace ℝ σ`, and `γ` is Mathlib's standard
  Gaussian measure `stdGaussian E`, of density `(2π)^(−d/2) e^(−|x|²/2)`. In Layers 2 to 5 a
  polynomial is identified with its function on `E`.
- `Δ` is the Laplacian `laplacian` of polynomials, `r² = Σ Xᵢ²` is `normSq`, and `H_l` is the space
  `harmonicSubmodule` of harmonic homogeneous polynomials of degree `l`; these are Tau Ceti's. `P_k`
  is the space of homogeneous polynomials of degree `k`.
- `L_n^{(a)}` is Tau Ceti's Laguerre polynomial `laguerre a n`, with `L_n^{(a)}(0) = (a + 1)_n/n!`.
  The Sonine polynomial of Chapman and Cowling with parameters `m`, `n` is `L_n^{(m)}`.
- `He_n` is Mathlib's `Polynomial.hermite n`, monic and orthogonal for `e^(−x²/2)`.
- `jetPairing p q = Σ_α α! p_α q_α` is Tau Ceti's Fischer pairing, which is the value at the origin
  of `p(∂)q`. Tau Ceti states it for a polynomial `p` and a power series `q`; here `q` is a
  polynomial, read as a power series.
- `(a)_n` is the rising factorial. The mean over the unit sphere, `⨍`, is for the surface measure
  divided by its total mass; for `d = 1` the sphere is `{−1, 1}`.
- `𝕜` is `ℝ` or `ℂ`. Polynomials in Layer 2 have real coefficients, and `L²` is the space of
  functions with values in `𝕜`; a real orthonormal basis of it is a basis for either field.
- For `h ∈ H_l` put `a = l + d/2 − 1` and `Φ_{n,h}(x) = L_n^{(a)}(|x|²/2) h(x)`, written
  `laguerreHarmonic n l h`. Its degree is `k = 2n + l`.
- The Fourier transform is Mathlib's, with the kernel `e^(−2πi⟨x, ξ⟩)`.

## Layer 1: the heat operator on polynomials

`R` is a commutative `ℚ`-algebra. For `t ∈ R` let `heatMap t p = Σ_j t^j/j! · Δ^j p`, a finite sum
and a linear map in `p`, and let `hermiteMap p = heatMap (−1/2) p`, written `𝓗 p`.

### 1.1 The heat operator and Hermite polynomials

- **Finiteness** (`laplacian_pow_eq_zero`, `heatMap_eq_sum`): `Δ^j p = 0` for `p` homogeneous of
  degree `n < j`, and for `deg p ≤ N` the sum over `j ≤ N` is `heatMap t p`. The proofs are given in
  `Suggested.lean`.
- **Group law** (`heatMap_heatMap`): `heatMap s` after `heatMap t` is `heatMap (s + t)`.
- **Leading part**: `heatMap 0` is the identity, `heatMap t p = p` if `deg p < 2`, and otherwise
  `heatMap t p − p` has degree at most `deg p − 2`. So `𝓗` is a linear bijection, with the inverse
  `heatMap (1/2)`, that keeps the degree and the leading homogeneous part.
- **Monomials** (`hermiteMap_prod_X_pow`): `𝓗(∏ Xᵢ^{αᵢ}) = ∏ He_{αᵢ}(Xᵢ)`.
- **One variable**: `heatMap (−t/2) Xⁿ` is Tau Ceti's `hermiteHeat n t`, the Hermite polynomial with
  the variance parameter `t`.
- **Orthonormal rows** (`hermiteMap_aeval_toMvPolynomial`): if `A` is a matrix with `A Aᵀ = 1`, not
  necessarily square, then `𝓗(p ∘ A) = (𝓗 p) ∘ A`.
- **Commutation**: `𝓗(Xᵢ p) = Xᵢ 𝓗p − ∂ᵢ 𝓗p` and `𝓗(∂ᵢ p) = ∂ᵢ 𝓗p`.

Dunkl–Xu use this operator in the proof of Lemma 7.2.6, p. 219, for the Laplacian of a reflection
group; the present case is the trivial group. Route: `∂ᵢ` commutes with `Δ`, and the exponential
series of commuting nilpotent operators multiply. For monomials, `Δ = Σ ∂ᵢ²` is a sum of commuting
operators in separate variables, so the case `d = 1` suffices, where `Σ_j (−1/2)^j/j! · (Xⁿ)^{(2j)}`
is the explicit form of `He_n`. For orthonormal rows, `Δ(p ∘ A) = (Δp) ∘ A` since
`Σ_j A_{ij}A_{i'j} = δ_{ii'}`; for square `A` this is in Tau Ceti, and the same computation holds
for rectangular `A`.

*Needs:* Tau Ceti `MvPolynomial.laplacian`,
`MvPolynomial.laplacian_linearSubst_of_mul_transpose_eq_one`, `TauCeti.hermiteHeat`; Mathlib
`MvPolynomial.pderiv`, `Matrix.toMvPolynomial`, `Polynomial.hermite`.

**Checks.**

- `𝓗 X² = X² − 1`, `𝓗 X³ = X³ − 3X` and `𝓗(X₁²X₂) = (X₁² − 1)X₂`.
- With `A = (3/5, 4/5)`, a single row: `He₂(3x/5 + 4y/5) = 𝓗((3X/5 + 4Y/5)²)`.
- Negative control: for `A = (1, 1)`, whose row is not of unit length, `(X + Y)² − 1` is not
  `𝓗((X + Y)²) = (X + Y)² − 2`.
- The harmonic polynomials are fixed: `𝓗 h = h` for `Δh = 0`.

### 1.2 The Gaussian average and the Fischer pairing

- **Adjoint of the Laplacian** (`jetPairing_normSq_mul`):
  `jetPairing (r² p) q = jetPairing p (Δq)`. The proof is given in `Suggested.lean`: `Xᵢ` is adjoint
  to `∂ᵢ`, twice in each coordinate.
- **Gaussian average** (`integral_eval_add_stdGaussian`): for a real polynomial and `t ≥ 0`,
  `∫ p(x + √(2t) y) dγ(y) = (heatMap t p)(x)`.
- **Isometry** (`integral_hermiteMap_mul_hermiteMap`): `∫ 𝓗p · 𝓗q dγ = jetPairing p q`.

The isometry is Theorem 7.2.7 of Dunkl–Xu, p. 219. Route: both sides of the second target are
products over the coordinates for a monomial, and in one variable `∫ y^{2j} dγ = (2j)!/(2^j j!)`.
For the isometry take monomials; it becomes `∫ He_m He_n dγ = n! δ_{mn}`.

*Needs:* §1.1; Mathlib `ProbabilityTheory.stdGaussian`; Tau Ceti `MvPolynomial.jetPairing`,
`MvPolynomial.jetPairing_mul_X`, `Polynomial.integral_hermite_mul_hermite_gaussianReal`.

**Checks.**

- `t = 1/2`, `p = X²`: `∫ (x + y)² dγ(y) = x² + 1`.
- `p = q = X₁X₂`: both sides of the isometry are `1`; for `p = q = X₁²` they are `2`.
- Homogeneous polynomials of different degrees are orthogonal for the Fischer pairing, while
  `∫ X⁴·X² dγ = 15` for the monomials themselves: without `𝓗` the isometry fails.
- For `p = r²`, `q = X₁²`: `jetPairing (r²) (X₁²) = 2 = Δ X₁²`.

### 1.3 Radial powers times harmonic polynomials

- **Conversion** (`hermiteMap_normSq_pow_mul`): for `h ∈ H_l`,

      𝓗(r^{2n} h) = (−2)ⁿ n! L_n^{(l + d/2 − 1)}(r²/2) h.

- **All Hermite polynomials.** Let `R` be a field. With `p = Σ_j r^{2j} h_j`, `h_j ∈ H_{k−2j}`, the
  Fischer decomposition of a homogeneous `p` of degree `k ≥ 0` in `d ≥ 1` variables,
  `𝓗p = Σ_j (−2)^j j! L_j^{(k−2j+d/2−1)}(r²/2) h_j`. With §1.1 this writes each product of Hermite
  polynomials in the polar polynomials, and conversely.

This is Lemma 7.2.6 of Dunkl–Xu, p. 219. Route: Tau Ceti's formula for `Δ(r^{2(j+1)}h)` gives
`Δ^j(r^{2n}h) = 4^j j! C(n, j) (n + a − j + 1)_j r^{2(n−j)}h` with `a = l + d/2 − 1`, and the sum
over `j` is the explicit sum of `L_n^{(a)}` read backwards.

*Needs:* §1.1; Tau Ceti `MvPolynomial.harmonicSubmodule`, `MvPolynomial.laplacian_normSq_pow_mul`,
`MvPolynomial.existsUnique_sum_normSq_pow_mul_eq`, `Polynomial.laguerre`.

**Checks.**

- `n = 1`, `h = 1`: `r² − d = −2(d/2 − r²/2)`.
- `d = 1`, `l = 0, 1`: `He_{2n}(x) = (−2)ⁿ n! L_n^{(−1/2)}(x²/2)` and
  `He_{2n+1}(x) = (−2)ⁿ n! x L_n^{(1/2)}(x²/2)`.
- `d = 2`: with `z = X₁ + iX₂` over `ℂ`, `h = z^l` gives, at the point `√2 w`, the complex Hermite
  polynomial `H_{n+l,n}(w, w̄)` of Dunkl–Xu (2.6.14), p. 43, times `2^{n+l/2}`.
- Verified in exact arithmetic for `d = 1, 2, 3`, `n ≤ 3` and harmonic `h` of degree at most `3`.
- Negative control: `X₁²` is not harmonic, and `𝓗(r² X₁²)` is not a multiple of
  `L_1^{(d/2+1)}(r²/2) X₁²`.

### 1.4 Radial polynomials in Cartesian form

- **Laguerre as a sum of products** (`laguerre_normSq_eq_sum_hermite`):

      (−2)ⁿ L_n^{(d/2−1)}(r²/2) = Σ_{|β| = n} ∏ᵢ He_{2βᵢ}(Xᵢ)/βᵢ!.

- **One coefficient.** For `h ∈ H_l` and a multi-index `α` with `|α| = 2n + l`, the coefficient of
  `∏ He_{αᵢ}(Xᵢ)` in `𝓗(r^{2n}h)` is the coefficient of `X^α` in `r^{2n}h`, and
  `∫ Φ_{n,h} ∏ He_{αᵢ}(xᵢ) dγ` is `α!/((−2)ⁿ n!)` times that number.

Route: apply `𝓗` to the multinomial expansion of `r^{2n}`, using §§1.1 and 1.3 with `h = 1`.

*Needs:* §§1.1, 1.2, 1.3; Mathlib `Finset.piAntidiag`.

**Checks.**

- `d = 2`, `n = 1`: `−2L_1^{(0)}(r²/2) = r² − 2 = He₂(X₁) + He₂(X₂)`.
- `d = 3`, `n = 2`: the coefficient of `He₂(X₁)He₂(X₂)` in `𝓗(r⁴)` is `2`, and that of `He₄(X₁)` is
  `1`.
- Negative control: with `L_n^{(0)}` in place of `L_n^{(d/2−1)}` the formula fails for `d = 3`,
  `n = 1`, where the constant term is `−3` and not `−2`.

## Layer 2: polar bases of the Gaussian `L²`

### 2.1 Orthogonality and norms

- **Inner products** (`integral_laguerreHarmonic_mul`): for `d ≥ 1`, `h ∈ H_l` and `h' ∈ H_{l'}`,

      ∫ Φ_{n,h} Φ_{m,h'} dγ = δ_{nm} δ_{ll'} · 2^l (d/2)_{n+l}/n! · ⨍ h h'.

- **Harmonic polynomials**: `jetPairing h h' = ∫ h h' dγ = 2^l (d/2)_l ⨍ h h'` for `h, h' ∈ H_l`.

This is the calculation in the proof of Theorem 7.2.7 of Dunkl–Xu, p. 220. Route: polar coordinates,
the substitution `t = r²/2`, and the norm `Γ(n + a + 1)/n!` of `L_n^{(a)}` for the weight
`t^a e^{−t}`. For `l ≠ l'` the isometry of §1.2 gives `∫ h h' dγ = jetPairing h h' = 0`, and with
polar coordinates `⨍ h h' = 0`. The normalizing constant printed after Dunkl–Xu (5.1.6), p. 140, for
the weight `e^{−|x|²}`, is not correct: the squared norm of `L_j^{(n−2j+(d−2)/2)}(|x|²)Y(x)` is
`(d/2)_{n−j}/j!`.

*Needs:* §§1.2, 1.3; LaguerreJacobi §2.3; Mathlib `MeasureTheory.Measure.toSphere`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`, `Real.Gamma`.

**Checks.**

- `d = 3`, `n = 1`, `h = X₁`: both sides are `5/2`.
- `d = 1`, `h = 1`: `(1/2)_n/n! = (2n)!/(4ⁿ (n!)²)`, which agrees with `∫ He_{2n}² dγ = (2n)!`.
- The printed constant: for `n = 2`, `j = 1` it would give `1/2` for the square of `d/2 − |x|²`,
  whose mean for the weight `π^(−d/2) e^(−|x|²)` is `d/2`.
- Negative control: `r²X₁` and `X₁` have the inner product `d + 2 ≠ 0`; the Laguerre polynomial is
  needed.

### 2.2 The polar Hilbert basis

- **Basis** (`exists_hilbertBasis_laguerreHarmonic`): let `d ≥ 1` and for each `l` let `(Y_{l,i})ᵢ`
  be a basis of `H_l` that is orthonormal for `⨍`. Then the functions

      (n! / (2^l (d/2)_{n+l}))^{1/2} L_n^{(l+d/2−1)}(|x|²/2) Y_{l,i}(x)

  form a Hilbert basis of `L²(γ; 𝕜)`, indexed by `n` and `(l, i)`.
- **Degree spaces**: let `W_k = 𝓗(P_k)`. Then `W_k` is the space of polynomials of degree at most
  `k` orthogonal to all polynomials of lower degree, it is spanned by the products `∏ He_{αᵢ}(xᵢ)`
  with `|α| = k`, and it is the orthogonal sum over `2n + l = k` of the spaces
  `{Φ_{n,h} : h ∈ H_l}`. Its dimension is `C(d + k − 1, k)`.
- **Change of basis**: the matrix between the two orthonormal bases of `W_k` is orthogonal, and its
  entries are those of §1.4 divided by the norms.

Route: polynomials are dense in `L²(γ)`, by the product Hermite basis, which Tau Ceti has for the
product measure on `σ → ℝ`, a measure that the measurable equivalence of this space with `E` carries
to `γ`; by the Fischer decomposition and §1.3 the span of the polar functions contains `𝓗(P_k)` for
every `k`; orthogonality is §2.1.

*Needs:* §§1.2, 1.3, 1.4, 2.1; Tau Ceti `TauCeti.gaussianHermitePiBasis`,
`MvPolynomial.finrank_harmonicSubmodule`; Mathlib `HilbertBasis`,
`ProbabilityTheory.map_pi_eq_stdGaussian`.

**Checks.**

- `d = 3`: the dimensions `1, 3, 6, 10, 15, 21` of `W_k`, `k ≤ 5`, are the sums of `2l + 1` over
  `l = k, k − 2, …`.
- `d = 1`: `H_l = 0` for `l ≥ 2`, and the basis is that of the normalized `He_k` up to signs.
- `d = 2`, `k = 2`: `W_2` is spanned by `r² − 2`, `x₁² − x₂²` and `x₁x₂`.
- Negative control: `H_0` alone gives a basis of the radial functions in `L²(γ)` only.

### 2.3 Other Gaussian measures and Lebesgue measure

- **Gaussian measures.** For `u ∈ E` and an invertible linear map `A` of `E` the functions of §2.2
  at `A⁻¹(x − u)` are a Hilbert basis of `L²` of the Gaussian measure with mean `u` and covariance
  `AAᵀ`.
- **Lebesgue measure** (`exists_hilbertBasis_laguerreHarmonic_volume`): the functions
  `N_{n,l} L_n^{(l+d/2−1)}(2π|x|²)Y_{l,i}(x)e^{−π|x|²}`, with
  `N_{n,l}² = 2^{d/2} n! (4π)^l/(2^l (d/2)_{n+l})`, are a Hilbert basis of `L²(E; 𝕜)`. They are
  Schwartz functions.

Route: the affine map carries one Gaussian measure to the other, and multiplication by the square
root of the density is an isometry onto `L²(E)`; for the second statement take `A = (4π)^{−1/2} I`.

*Needs:* §2.2; Mathlib `ProbabilityTheory.multivariateGaussian`.

**Checks.**

- `n = l = 0`: `N² = 2^{d/2}`, and `∫ e^{−2π|x|²} dx = 2^{−d/2}`.
- `d = 1`, `n = 0`, `l = 1`: `N² = 4π√2`, and `∫ x² e^{−2πx²} dx = 1/(4π√2)`.
- Negative control: the function `L_1^{(d/2−1)}(π|x|²)e^{−π|x|²}` is not orthogonal to `e^{−π|x|²}`;
  the argument `2π|x|²` is forced by the weight.

## Layer 3: operators diagonal in the polar basis

### 3.1 The number operator and the Laplacian of the sphere

On polynomials let `Nu = x·∇u − Δu`, with `x·∇` written `euler`, and let
`Λu = r²Δu − (x·∇)²u − (d − 2) x·∇u`, written `angularLaplacian`.

- **Joint eigenspaces** (`eigen_iff_exists_laguerre_mul_harmonic`): for `d ≥ 1` and `n, l ≥ 0`, a
  polynomial `p` satisfies `Np = (2n + l)p` and `Λp = −l(l + d − 2)p` if and only if
  `p = L_n^{(l+d/2−1)}(r²/2)h` for some `h ∈ H_l`.
- **Commutation**: `N` and `Λ` commute; `𝓗` intertwines `x·∇` with `N`, that is `N𝓗 = 𝓗(x·∇)`, and
  commutes with `Λ`.
- **Meaning of `Λ`**: for `d ≥ 2`, `r ≥ 0` and `|ω| = 1`, `(Λu)(rω)` is the value at `ω` of the
  Laplace–Beltrami operator of the unit sphere applied to the function `u(r ·)`.

The differential equation of `W_k` is Dunkl–Xu (5.1.7), p. 140, and the polar form of the Laplacian
is their Proposition 4.1.6, p. 117. Route: the homogeneous part of degree `k` of `p` in `N p = kp`
shows `p ∈ 𝓗(P_k)`; since `Λ` acts on `r^{2j}h`, `h ∈ H_l`, as `−l(l + d − 2)`, the claim follows
from the Fischer decomposition when these numbers differ for the values `l = k, k − 2, …` that
occur. For the last target write `u` as a sum of terms `r^{2j}h` and use the eigenvalue of `h` on
the sphere, which is in Tau Ceti. On products of Hermite polynomials `N` is the operator `−L` of
OrnsteinUhlenbeckSemigroup, whose eigenvalues are stated there.

*Needs:* §§1.1, 1.3; Tau Ceti `MvPolynomial.existsUnique_sum_normSq_pow_mul_eq`,
`TauCeti.laplaceBeltrami_harmonicSphereRestriction`.

**Checks.**

- For `d ≥ 2` the numbers `l(l + d − 2)` increase strictly with `l`. For `d = 1` they are `0` for
  `l = 0` and `l = 1`, which have different parity, so that they do not occur for the same `k`.
- `d = 3`, `p = X₁(r² − 5)`: `Np = 3p` and `Λp = −2p`.
- Negative control: for `d = 1` the equation `Λp = 0` alone holds for `1` and for `X`; `N` is
  needed.
- Negative control: `r² − 3` for `d = 2` satisfies `Λp = 0`, and it is not an eigenfunction of `N`.

### 3.2 The Fourier transform

- **Exponential moments** (`integral_hermiteMap_mul_cexp`): for a real polynomial `p`, `ζ ∈ ℂᵈ` and
  `ζ·ζ = Σ ζᵢ²`, `∫ (𝓗p)(x) e^{Σ ζᵢxᵢ} dγ(x) = p(ζ)e^{ζ·ζ/2}`.
- **Real frequencies**: for `p` homogeneous of degree `k` and `ξ ∈ E`, the case `ζ = −iξ` is
  `∫ (𝓗p)(x) e^{−i⟨ξ,x⟩} dγ(x) = (−i)^k p(ξ) e^{−|ξ|²/2}`.
- **Eigenfunctions** (`fourier_laguerre_mul_harmonic`): for `h ∈ H_l` the function
  `L_n^{(l+d/2−1)}(2π|x|²)h(x)e^{−π|x|²}` is an eigenfunction of the Fourier transform with the
  eigenvalue `(−i)^{2n+l}`.
- **Four eigenspaces**: by §2.3 the Fourier transform of `L²(E; ℂ)` is diagonal in the polar basis,
  and its eigenspace for `(−i)^j` is the closed sum of the spaces with `2n + l ≡ j` modulo `4`.

The moments and the eigenfunctions are Proposition 7.7.2, p. 251, and Theorem 7.7.5, p. 252, of
Dunkl–Xu, who take the kernel `e^{−i⟨x, y⟩}` and the factor `(2π)^{−d/2}`. Route: the first
statement is the isometry of §1.2 against the exponential series, or the shift of the Gaussian by
`ζ` and §1.2. For the second, multiply `𝓗p`, `p` of degree `k`, by the square root of the density.
By a shift, the integral of `𝓗p` against `e^{−i⟨x,η⟩/2}` for the Gaussian measure of covariance `2I`
is `(heatMap (1/2) p)(−iη) e^{−|η|²/4}`. The first factor is `(−i)^k (𝓗p)(η)`, since `Δ^j` lowers
the degree by `2j` and `(−i)^{−2j} = (−1)^j`. The substitution `x = √(4π) y`, `η = √(4π) ξ` gives
the kernel `e^{−2πi⟨y,ξ⟩}`. For `d ≥ 2` the theorem of Bochner in SpecialFunctionsHigherSpheres, for
`l ≥ 1`, and the radial case and the Laguerre eigenfunctions of the Hankel transform in
SpecialFunctionsMotionGroupsBessel give a second proof.

*Needs:* §§1.2, 1.3, 2.3; Mathlib `fourierIntegral_gaussian`.

**Checks.**

- `d = 1`, `n = l = 1`, at `ξ = 0.4`: the transform is `0.1196997419 i`, which is `i` times the
  function.
- `d = 3`, `n = 1`, `l = 0`, at `|ξ| = 0.7`: the transform is `0.3386662518`, which is minus the
  function.
- `k = 1`: `∫ x e^{−iξx} dγ = −iξ e^{−ξ²/2}`; the factor `(+i)^k` would belong to the other sign of
  the kernel.
- Negative control: `r²e^{−π|x|²}` is not an eigenfunction.

### 3.3 The Hille–Hardy formula

- **Generating function** (`hasSum_laguerre_mul_pow`): for real `a` and `x` and `|r| < 1`,
  `Σ_n L_n^{(a)}(x) rⁿ = (1 − r)^{−a−1} e^{−xr/(1−r)}`.
- **Hille–Hardy** (`hasSum_hilleHardy`): for real `a`, `x`, `y` and `|r| < 1`, with `1/Γ` equal to
  zero at the poles of `Γ`, both series converge and

      Σ_n n!/Γ(n+a+1) · L_n^{(a)}(x)L_n^{(a)}(y) rⁿ
        = (1 − r)^{−a−1} e^{−(x+y)r/(1−r)} Σ_m (xyr/(1−r)²)^m/(m! Γ(m+a+1)).

- **Bessel form**: for `xyr > 0` the right side of the last formula is
  `(1 − r)^{−1} e^{−(x+y)r/(1−r)} (xyr)^{−a/2} I_a(2√(xyr)/(1 − r))`.
- **Mehler's kernel in polar coordinates.** For `|ρ| < 1` let `K_ρ(x, y)` be Mehler's kernel on `E`,
  the sum of `ρ^{|α|} ∏ He_{αᵢ}(xᵢ)He_{αᵢ}(yᵢ)/α!`. Then, with
  `Z_l(x, y) = Σᵢ Y_{l,i}(x)Y_{l,i}(y)`,

      K_ρ(x, y) = Σ_l 2^{−l} Z_l(x, y) Σ_n c_{n,l} ρ^{2n+l} L_n^{(a)}(|x|²/2) L_n^{(a)}(|y|²/2),
      c_{n,l} = n!/(d/2)_{n+l}, a = l + d/2 − 1,

  and the sum over `n` is given by the Hille–Hardy formula at `r = ρ²`.

The first formula is (6.2.4), p. 283, of Andrews–Askey–Roy, and the Bessel form of the second is
their (6.2.25), p. 288, for `a > −1`. Tau Ceti has another generating function, with the parameter
`m − n` in the term of degree `n`.

Route for the generating function: insert the explicit sum of `L_n^{(a)}` and exchange the sums. The
sum over `n` for a fixed power `x^k` is the binomial series of `(1 − r)^{−a−k−1}`, for every real
`a`.

Route for the Hille–Hardy formula. For `a > −1`, `x > 0` and `y > 0` insert the explicit sum of
`L_n^{(a)}(y)`; the inner sums are derivatives in `x` of the generating function, by
`(x^{a+k}e^{−x}L_n^{(a+k)}(x))^{(k)} = (n + k)!/n! · x^a e^{−x}L_{n+k}^{(a)}(x)`, which follows from
Rodrigues' formula. Put `X = x/(1 − r)` and `t = −yr/(1 − r)`. Rodrigues' formula after scaling
gives `(x^{a+k}e^{−x/(1−r)})^{(k)} = k! x^a e^{−x/(1−r)} L_k^{(a)}(X)`, so the left side is
`(1 − r)^{−a−1} e^{−xr/(1−r)} Σ_k L_k^{(a)}(X) t^k/Γ(k + a + 1)`. By the explicit sum and an
exchange of absolutely convergent sums,
`Σ_k L_k^{(a)}(X) t^k/Γ(k + a + 1) = e^t Σ_m (−Xt)^m/(m! Γ(m + a + 1))`, and `−Xt = xyr/(1 − r)²`.
This is the proof in Andrews–Askey–Roy, pp. 288–289. For the other parameters regard both sides as
functions of complex `a`, `x`, `y`, at fixed `r`. The right side is entire, since `1/Γ` is entire
and the series converges locally uniformly. So is the left side. First,
`|L_n^{(a)}(x)| ≤ L_n^{(|a|)}(−|x|) ≤ C ρ^{−n}` for each `ρ < 1`, with `C` locally bounded in `a`
and `x`, by the generating function with nonnegative terms. Secondly, for `N` with `Re a + N ≥ 0`
and `n ≥ N` one has `|n!/Γ(n + a + 1)| ≤ n^N |1/Γ(a + N + 1)|`, because
`Γ(n + a + 1) = Γ(a + N + 1)(a + N + 1)_{n−N}` and `|(a + N + 1)_{n−N}| ≥ (n − N)!`. The two sides
agree for `a > −1` and `x, y > 0`, hence everywhere.

Route for Mehler's kernel: for each `k` the sum `Σᵢ eᵢ(x)eᵢ(y)` over an orthonormal
basis `(eᵢ)` of the finite-dimensional space `W_k` does not depend on the basis, for all
`x` and `y`. Take the two bases of §2.2, multiply by `ρ^k` and sum over `k`. The series may be
rearranged, since it converges absolutely by the Cauchy–Schwarz inequality and `K_{|ρ|}(x, x) < ∞`.

*Needs:* §2.2; LaguerreJacobi §§1.1, 1.3; SpecialFunctionsBessel §1.3; OrnsteinUhlenbeckSemigroup
§1.2.

**Checks.**

- `a = 0.5`, `x = 1.2`, `y = 0.7`: at `r = 0.4` both sides are `1.196667162`, and at `r = −0.4` both
  are `1.0428039`.
- `y = 0`: the Hille–Hardy formula is the generating function divided by `Γ(a + 1)`.
- The generating function to first order in `r`: `L_1^{(a)}(x) = a + 1 − x`.
- `d = 1`, `a = ∓1/2`: the two series are the even and the odd part of Mehler's formula.
- `x = 1.2`, `y = 0.7`, `r = 0.4`: both sides are `0.406357920` for `a = −1`, where the term `n = 0`
  is zero, `0.0993902425` for `a = −2` and `0.0764949978` for `a = −2.5`.
- Mehler's kernel for `d = 2`, `ρ = −0.6`, `x = (0.3, −0.7)`, `y = (1.1, 0.25)`: both sides are
  `0.802485877`.
- Negative control: with `xyr/(1 − r)` in place of `xyr/(1 − r)²` the right side at `a = 0.5`,
  `x = 1.2`, `y = 0.7`, `r = 0.4` is `0.969680874`.

## Layer 4: two Gaussian vectors

### 4.1 Rotations of a pair

Let `c, s` be elements of a commutative ring `R` with `c² + s² = 1`; in the third target `R = ℝ`.
For `x, y ∈ E` the map `(x, y) ↦ (cx + sy, −sx + cy)` is an orthogonal map of `E × E`.

- **One dimension** (`hermite_mul_hermite_rotation`): for `x, y ∈ R`,

      He_m(cx + sy) He_n(−sx + cy) = Σ_{j=0}^{m+n} b^{m,n}_j He_j(x) He_{m+n−j}(y),

  where `b^{m,n}_j` (`rotationBracket`) is the coefficient of `x^j y^{m+n−j}` in
  `(cx + sy)^m(−sx + cy)^n`.
- **Orthogonality** (`sum_rotationBracket_mul`): for `m + n = m' + n' = N`,
  `Σ_j j!(N − j)! b^{m,n}_j b^{m',n'}_j = m! n! δ_{mm'}`.
- **Any dimension**: for `p, q` homogeneous of degrees `j` and `k`, `(𝓗p)(cx + sy)(𝓗q)(−sx + cy)` is
  `𝓗` of the polynomial `p(cx + sy)q(−sx + cy)` in `2d` variables. So it is a finite combination of
  products `Φ(x)Φ'(y)` of polar functions with total degree `j + k`. For normalized polar functions
  the coefficients form an orthogonal matrix, they are Fischer pairings of polynomials in `2d`
  variables, and they are invariant under the simultaneous action of `O(d)`.

Route for the second target: the pair `(cX + sY, −sX + cY)` is a substitution along a matrix `A`
with `A Aᵀ = 1`. The substitution along `Aᵀ` is its adjoint for the Fischer pairing, by Tau Ceti, so
the substitution along `A` preserves the pairing. Apply this to `X^m Y^n` and `X^{m'}Y^{n'}`. The
first target for a `ℚ`-algebra is §1.1 for the same substitution, evaluated at `(x, y)`. It holds in
every commutative ring, because it holds in `ℤ[c, s, x, y]/(c² + s² − 1)`, a free module over
`ℤ[c, x, y]`, which embeds into its tensor product with `ℚ`. For the third target use §1.1 and the
isometry of §1.2 in `2d` variables.

*Needs:* §§1.1, 1.2, 2.2; Tau Ceti `MvPolynomial.jetPairing_subst_toMvPolynomial`.

**Checks.**

- `c = s = 1/√2`, `m = n = 1`: `(x + y)(y − x)/2 = −½He₂(x) + ½He₂(y)`; the product `He₁(x)He₁(y)`
  does not occur.
- `c = 3/5`, `s = 4/5`, `m = 2`, `n = 1`: `b_0, …, b_3` are `48/125, 8/125, −69/125, −36/125`, and
  `Σ_j j!(3 − j)! b_j² = 2`.
- `c = s = 1/√2` and `E = ℝ³`: with `ℓ(x) = 3/2 − |x|²/2`,
  `ℓ((x + y)/√2) = ½ℓ(x) + ½ℓ(y) − ½⟨x, y⟩`, in which a product of two functions of angular degree
  one appears.
- For `n = 0` the first target is Tau Ceti's `Polynomial.hermite_aeval_mul_add_mul`, with
  `b^{m,0}_j = C(m, j) c^j s^{m−j}`.
- Negative control: `He₂(x + y)` with unscaled arguments has a constant term in the expansion; total
  degree is conserved for rotations only.

### 4.2 Functions of the difference

- **Reduction to one variable** (`integral_comp_sub_mul_hermiteMap`): let `p`, `q` be homogeneous of
  degrees `j`, `k` and let `F(z)(1 + |z|)^{j+k}` be integrable for `γ`. Then

      ∬ F((x − y)/√2) (𝓗p)(x)(𝓗q)(y) dγ(x)dγ(y) = (−1)^k 2^{−(j+k)/2} ∫ F(z) 𝓗(pq)(z) dγ(z).

- **Radial functions.** If moreover `d ≥ 1`, `F(z) = f(|z|)`, `p = r^{2n}h` and `q = r^{2m}h'` with
  `h ∈ H_l` and `h' ∈ H_{l'}`, the integral vanishes for `l ≠ l'`; and for `l = l'` it is
  `(−1)^l 2^{−(n+m+l)} ⨍ h h' · ∫ F 𝓗(r^{2(n+m+l)}) dγ`.
- **Moments that occur**: in the radial case the integral is a combination of `∫ F |z|^{2i} dγ`,
  `0 ≤ i ≤ n + m + l`, with rational coefficients depending on `n`, `m`, `l` and `d` only, times
  `⨍ h h'`.

These formulas reduce bilinear integrals over two variables with a kernel in their difference to
integrals in one variable. Route: put `z = (x − y)/√2` and `w = (x + y)/√2`. By §1.1 the product is
`𝓗` of `p((w + z)/√2)q((w − z)/√2)`, and the average over `w` keeps the terms free of `w`, which are
`p(z/√2)q(−z/√2)`. In the radial case replace `hh'` by its mean on spheres, using that the average
over rotations commutes with `𝓗`.

*Needs:* §§1.1, 1.2, 1.3, 2.1; Mathlib `ProbabilityTheory.stdGaussian_map`.

**Checks.**

- `F = 1`: both sides are `0` for `j + k > 0`, since a Hermite polynomial of positive degree has
  mean `0`.
- `d = 2`, `p = q = X₁X₂`, `F = |z|⁴`: both sides are `2`.
- `d = 2`, `p = X₁²`, `q = X₁X₂`, `F = z₁³z₂`: both sides are `3/2`.
- Negative control: with `(+1)^k` in place of `(−1)^k` the case `p = q = X₁`, `F = z₁²` has the
  wrong sign; the left side is `−1`.

### 4.3 The barycentre and the difference

Let `U`, `V` be independent random vectors in `E`, Gaussian with means `u₁`, `u₂` and positive
semidefinite covariance matrices `S₁`, `S₂`. Let `(S₁ + S₂)⁺` be the Moore–Penrose inverse, Tau
Ceti's `Matrix.covariancePseudoInverse`, and put `K = S₁(S₁ + S₂)⁺` and
`B = U − K(U − V) = (1 − K)U + KV`.

- **Law and independence** (`indepFun_barycentre_sub`): `B` and `U − V` are independent, and `B` is
  Gaussian with mean `u₁ − K(u₁ − u₂)` and covariance `S₁ − K S₁`.
- **Inverse variances**: if `S₁` and `S₂` are positive definite,
  `B = (S₁^{−1} + S₂^{−1})^{−1}(S₁^{−1}U + S₂^{−1}V)`, with covariance `(S₁^{−1} + S₂^{−1})^{−1}`.
- **Converse for scalar covariances** (`indepFun_smul_add_smul_sub_iff`): if `Sᵢ = vᵢI` with
  `vᵢ ≥ 0` and `d ≥ 1`, then `aU + bV` and `U − V` are independent if and only if `av₁ = bv₂`.
- **Weighted means.** For `m₁, m₂ > 0` and `d ≥ 1` the vector `(m₁U + m₂V)/(m₁ + m₂)`, with
  covariances as in the converse, is independent of `U − V` if and only if `m₁v₁ = m₂v₂`. If the
  common value is `T`, the covariances of the two vectors are `T/(m₁ + m₂)` and `T(1/m₁ + 1/m₂)`
  times `I`. In kinetic theory `m₁`, `m₂` are masses, `mᵢvᵢ` are temperatures, and the two vectors
  are the velocity of the centre of mass and the relative velocity.

Route: the independent pair `(U, V)` is jointly Gaussian, and so is its linear image `(U, U − V)`,
whose law is identified by its mean and covariance. It has the covariance blocks `S₁`, `S₁` and
`S₁ + S₂`, so Tau Ceti's theorem on the residual of a Gaussian regression, which allows a singular
second block, gives the independence. For the law, `K(S₁ + S₂) = S₁`, because the kernel of
`S₁ + S₂` is contained in that of `S₁`. So the covariance `(1 − K)S₁(1 − K)ᵀ + K S₂ Kᵀ` of `B` is
`S₁ − K S₁`. In the converse the covariance of `aU + bV` and `U − V` is `(av₁ − bv₂)I`, which for
jointly Gaussian vectors is zero if and only if they are independent.

*Needs:* Mathlib `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.HasLaw`,
`ProbabilityTheory.IndepFun.hasGaussianLaw`,
`ProbabilityTheory.HasGaussianLaw.indepFun_of_covariance_inner`; Tau Ceti
`Matrix.covariancePseudoInverse`, `ProbabilityTheory.HasLaw.indepFun_gaussianResidual`.

**Checks.**

- `S₁ = [[2, 1], [1, 2]]`, `S₂ = diag(1, 3)`: `K = [[9, 1], [3, 5]]/14` and the covariance of `B` is
  `[[9, 3], [3, 15]]/14`.
- `S₁ = diag(1, 0)`, `S₂ = diag(2, 0)`, a singular sum: `K = diag(1/3, 0)`, and the covariance of
  `B` is `diag(2/3, 0)`.
- `S₂ = 0`: `K` is the projection onto the range of `S₁`, and `B` is almost surely the constant
  `u₁ − K(u₁ − u₂)`, which is independent of everything. It is `V` if `S₁` is invertible.
- Negative control: with `m₁ = m₂ = 1`, `v₁ = 2`, `v₂ = 1`, the covariance of `(U + V)/2` and
  `U − V` is `½I`, not `0`.
- If `v₁ = v₂ = 0` every `a`, `b` satisfies the condition, and both vectors are constant.

## Layer 5: Cartesian tensors

### 5.1 Derivatives of the Gaussian

- **Rodrigues' formula** (`iteratedFDeriv_exp_neg_norm_sq`): for `x ∈ E` and `w₁, …, w_k ∈ E`, the
  `k`-th derivative of `e^{−|x|²/2}` in the directions `w₁, …, w_k` is
  `(−1)^k e^{−|x|²/2} 𝓗(∏_j ⟨w_j, ·⟩)(x)`.
- **Hermite tensors.** The symmetric `k`-tensor `H^{(k)}(x)` with the components
  `H^{(k)}(x)(w₁, …, w_k) = 𝓗(∏_j ⟨w_j, ·⟩)(x)` satisfies `∫ H^{(k)}(w)H^{(m)}(w') dγ = 0` for
  `k ≠ m`, and for `k = m` the integral is the permanent `Σ_π ∏_j ⟨w_j, w'_{π(j)}⟩`.
- **Expansion.** For `f` of class `C^k` whose derivatives of order at most `k` are bounded by a
  polynomial, `∫ f H^{(k)}(w₁, …, w_k) dγ = ∫ D^k f(w₁, …, w_k) dγ`.

The definition of the tensors by derivatives and their orthogonality are (4.1.1)–(4.1.3) of Zhdanov,
pp. 79–80, after Grad. Route: `𝓗(⟨w, ·⟩p) = ⟨w, x⟩𝓗p − ∂_w 𝓗p` by §1.1, which is the recursion of
the derivatives. The integrals in the second target are §1.2, and the third target is by induction
on `k` from the same recursion and Tau Ceti's integration by parts for Gaussian measures, where the
bounds on the derivatives give the integrability.

*Needs:* §§1.1, 1.2; Mathlib `iteratedFDeriv`; Tau Ceti
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`.

**Checks.**

- `k = 2`: the components are `xᵢxⱼ − δᵢⱼ`. For `k = 3` they are `xᵢxⱼx_m − xᵢδⱼₘ − xⱼδᵢₘ − x_mδᵢⱼ`.
- `d = 2`: `∂₁²∂₂ e^{−|x|²/2} = −(x₁² − 1)x₂ e^{−|x|²/2}`.
- Norms: `∫ (x₁² − 1)² dγ = 2` and `∫ (x₁x₂)² dγ = 1`, the permanents for `(e₁, e₁)` and `(e₁, e₂)`.
- Negative control: the components of one tensor are not orthonormal, since `H^{(2)}(e₁, e₂)` and
  `H^{(2)}(e₂, e₁)` are the same function.

### 5.2 The harmonic projection

For `p` homogeneous of degree `k` put

    Π_k p = Σ_{j ≤ k/2} (−1)^j r^{2j}Δ^j p / (2^j j! ∏_{i<j}(2k + d − 4 − 2i)).

- **Projection** (`harmonicProjection_spec`): for `d ≥ 1`, `Π_k p ∈ H_k` and `r²` divides
  `p − Π_k p`.
- **Uniqueness**: over a field `Π_k` is the projection of `P_k` onto `H_k` along `r²P_{k−2}`, with
  `P_{k−2} = 0` for `k < 2`, and it is self-adjoint for the Fischer pairing.
- **All components**: `p = Σ_j r^{2j} Π_{k−2j}(Δ^j p)/(4^j j! (k − 2j + d/2)_j)`.
- **Trace-free tensors**: under the correspondence of symmetric `k`-tensors with `P_k`, `H_k`
  corresponds to the trace-free tensors, and `Π_k` to the subtraction of traces. For a unit vector
  `w` and `d ≥ 2`, `Π_k(⟨w, ·⟩^k)(x)` is a multiple of `|x|^k` times the zonal polynomial of degree
  `k` at `⟨w, x⟩/|x|`.

The projection and the expansion in all components are Theorem 7.1.15 of Dunkl–Xu, p. 214, for the
trivial reflection group. Route: `Δ(r^{2j}Δ^j p)` is a combination of `r^{2j−2}Δ^j p` and
`r^{2j}Δ^{j+1}p`, and the coefficients cancel in pairs. The factors of the denominators with
`j ≤ k/2` are positive for `d ≥ 1`.

*Needs:* §1.2; Tau Ceti `MvPolynomial.IsHomogeneous.laplacian_normSq_pow_mul`,
`MvPolynomial.existsUnique_sum_normSq_pow_mul_eq`; SpecialFunctionsHigherSpheres §3.3.

**Checks.**

- `Π₂(XᵢXⱼ) = XᵢXⱼ − δᵢⱼr²/d`.
- `d = 3`, `Π₄(X₁⁴) = X₁⁴ − (6/7)r²X₁² + (3/35)r⁴`.
- `d = 1`: `Π_k(X^k) = 0` for `k ≥ 2`.
- Negative control: without the last term, `X₁⁴ − (6/7)r²X₁²` for `d = 3` has the Laplacian
  `−(12/7)r² ≠ 0`.

## Worked examples

### Thirteen polynomials in dimension three

In dimension three consider the span of the functions `1`; `xᵢ`; `|x|² − 3`; `xᵢxⱼ − δᵢⱼ|x|²/3`; and
`xᵢ(|x|² − 5)`. In kinetic theory these are the thirteen moments of Grad. In the notation of Layer 2
they are, up to constant factors, `Φ_{n,h}` for `(n, l) = (0, 0), (0, 1), (1, 0), (0, 2), (1, 1)`,
in the numbers `1 + 3 + 1 + 5 + 3 = 13`. The functions of different groups are orthogonal for `γ`,
and the integrals of the squares are `1`, `1`, `6`, `1` for `x₁x₂` and `4/3` for `x₁² − |x|²/3`, and
`10`. The space is not the space of all polynomials of degree at most three, of dimension `20`: the
functions with `(n, l) = (0, 3)`, seven in number, are absent. The function `x₁(|x|² − 3)` is not a
member of the basis; its inner product with `x₁` is `2`.

## Downstream consumers

- Linearized collision operators commute with rotations. The polar basis reduces them to matrices in
  `n` for each `l`, and §4.2 computes the entries for kernels in the relative velocity.
- Moment equations of kinetic theory in Cartesian form use §§5.1 and 5.2, and transport coefficients
  are computed in the radial form of §2.2. The change of basis identifies the two.
- Averages of a function of the difference of two Gaussian vectors with unequal variances, such as
  reaction rates in a mixture of two gases, use §4.3.
- The isotropic quantum oscillator in dimension `d` has the functions of §2.3 as eigenfunctions,
  with §3.1 for the energy and the angular momentum.

## Scope and ownership

This roadmap owns the operator `exp(tΔ)` on polynomials in several variables and its values on
monomials and on `r^{2n}h`; the isometry of the Fischer pairing with the Gaussian inner product; the
polar Hilbert bases of §§2.2 and 2.3 and the change of basis; the joint eigenspaces of §3.1; the
eigenfunctions of §3.2 in dimension `d`; the generating function of the Laguerre polynomials with a
fixed parameter, the Hille–Hardy formula and the polar form of Mehler's kernel; the brackets of
§4.1, the reduction of §4.2 and the barycentre of §4.3; Rodrigues' formula in several variables and
the explicit harmonic projection.

It does not own:

- The Hermite bases of `L²` of the Gaussian measure in one and several variables, in Tau Ceti by the
  completed roadmap [OrthogonalL2Bases](../../Completed/OrthogonalL2Bases/README.md), which are
  consumed. Products of Hermite polynomials along a Hilbert basis of an infinite-dimensional space
  belong to [WienerChaosAndMalliavinCalculus](../WienerChaosAndMalliavinCalculus/README.md) §2.2.
- The product basis of Hermite functions of `L²(ℝᵈ)` and the second derivatives of its members: Tau
  Ceti, in `Analysis/SpecialFunctions/Hermite/Function/Pi`. It is the Cartesian counterpart of the
  second basis of §2.3.
- The heat polynomials in one variable, with their Gaussian averages and their value at time `−1/2`:
  [HeatEquationOnTheLineAndWidder](../HeatEquationOnTheLineAndWidder/README.md) §4.2. They are
  `heatMap t Xⁿ` for `d = 1`; here the operator acts on polynomials in several variables.
- The Poisson kernel of a general orthogonality measure:
  [SpecialFunctionsOrthogonalPolynomialsGeneral](../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md)
  §8.2. For `a > −1` the Hille–Hardy formula evaluates this kernel for the Laguerre weight.
- The Laguerre polynomials, their orthogonality and their bases in one variable: LaguerreJacobi
  Layers 1 and 2. Its tensor bases, Layer 5, are products in independent variables on the orthant
  and not the bases here.
- The Fischer pairing, harmonic polynomials, the Fischer decomposition with its uniqueness, the
  dimension of `H_l`, the eigenvalue on the sphere, the Hermite polynomials with a variance
  parameter and the Fourier transform of the Hermite functions in one variable: Tau Ceti.
  Completeness on the sphere: [RiemannianGeometry](../RiemannianGeometry/README.md) R8.2.
- Zonal polynomials, the addition theorem, the Funk–Hecke formula and the theorem of Bochner:
  SpecialFunctionsHigherSpheres. Its §4.6 has the Fourier transform of a radial function times a
  harmonic polynomial as a Hankel transform.
- The Hankel transform and its Laguerre eigenfunctions in the radial variable:
  SpecialFunctionsMotionGroupsBessel §5.2, and the Fourier transform of radial functions, its §5.3.
  §3.2 is a statement in `ℝᵈ` with a proof by polynomials.
- The Fourier transform of a harmonic polynomial times a Gaussian:
  [GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
  §4.3. It is the case `n = 0` of §3.2.
- The semigroup with the generator `−N`, Mehler's kernel and its Cartesian series:
  OrnsteinUhlenbeckSemigroup §§1.2 and 2.4.
- The oscillator in one dimension:
  [QuantumHarmonicOscillator](../QuantumHarmonicOscillator/README.md), which leaves several
  dimensions outside its scope.
- Conditional laws of Gaussian vectors and the independence of the residual of a Gaussian
  regression: Tau Ceti. In §4.3 the independence is an application of it to the pair `(U, U − V)`.
- Characterizations of the Gaussian law by independence, such as the theorem of Kac and Bernstein:
  [CharacterizationsOfTheNormalLaw](../CharacterizationsOfTheNormalLaw/README.md) §4.2. In §4.3 the
  vectors are Gaussian by hypothesis.
- Independence of the fitted value and the residual in a linear model:
  [GaussianLinearModels](../GaussianLinearModels/README.md) §3.4.
- Matrix elements of representations of the Heisenberg groups:
  [SpecialFunctionsAffineHeisenbergGroups](../SpecialFunctionsAffineHeisenbergGroups/README.md),
  which leaves the relations between Hermite and Laguerre polynomials outside its scope.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial.IsHomogeneous`, `MvPolynomial.pderiv`, `Matrix.toMvPolynomial`,
  `Polynomial.hermite`, `Finset.piAntidiag` (Layer 1).
- `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map`,
  `ProbabilityTheory.map_pi_eq_stdGaussian`, `ProbabilityTheory.multivariateGaussian`,
  `ProbabilityTheory.HasLaw`, `ProbabilityTheory.IndepFun.hasGaussianLaw`,
  `ProbabilityTheory.HasGaussianLaw.indepFun_of_covariance_inner` (Layers 1, 2 and 4).
- `HilbertBasis`, `MeasureTheory.Measure.toSphere`,
  `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`, `Real.Gamma` (Layer 2).
- `fourierIntegral_gaussian` (§3.2), `iteratedFDeriv` (§5.1).

### From Tau Ceti

- `RingTheory/MvPolynomial/Harmonic`: `MvPolynomial.laplacian`, `MvPolynomial.normSq`,
  `MvPolynomial.harmonicSubmodule`; the Laplacian of `r^{2(k+1)}h`,
  `MvPolynomial.laplacian_normSq_pow_mul`, and of `r^{2a}q` for homogeneous `q`,
  `MvPolynomial.IsHomogeneous.laplacian_normSq_pow_mul`; the Fischer decomposition with its
  uniqueness, `MvPolynomial.existsUnique_sum_normSq_pow_mul_eq`; the dimension,
  `MvPolynomial.finrank_harmonicSubmodule` (§§1.1, 1.3, 2.2, 3.1, 5.2).
- `MvPolynomial.laplacian_linearSubst_of_mul_transpose_eq_one` in
  `RingTheory/MvPolynomial/Harmonic/Orthogonal`: the Laplacian under an orthogonal substitution
  (§1.1).
- `RingTheory/MvPolynomial/JetPairing/Basic`: `MvPolynomial.jetPairing` and the adjoint of `Xᵢ`,
  `MvPolynomial.jetPairing_mul_X` (§1.2). `RingTheory/MvPolynomial/JetPairing/LinearSubstitution`:
  the adjoint of a linear substitution, `MvPolynomial.jetPairing_subst_toMvPolynomial` (§4.1).
- `TauCeti.hermiteHeat` in `RingTheory/Polynomial/Hermite/Heat` (§1.1), and the rotation formula
  `Polynomial.hermite_aeval_mul_add_mul` in `RingTheory/Polynomial/Hermite/Rotation`, a Check in
  §4.1.
- `Polynomial.laguerre` in `RingTheory/Polynomial/Laguerre/Basic`, with its explicit coefficients
  (§1.3).
- `Polynomial.integral_hermite_mul_hermite_gaussianReal`, the orthogonality of the Hermite
  polynomials on the line (§1.2), and `TauCeti.gaussianHermitePiBasis`, the product Hermite basis of
  the Gaussian `L²` (§2.2).
- `TauCeti.laplaceBeltrami_harmonicSphereRestriction` in
  `Geometry/Manifold/Riemannian/Sphere/Harmonic`: the eigenvalue on the sphere (§3.1).
- `Matrix.covariancePseudoInverse` in `Analysis/Matrix/CovariancePseudoInverse`, and
  `ProbabilityTheory.HasLaw.indepFun_gaussianResidual` in
  `Probability/Distributions/Gaussian/Conditional/Basic` (§4.3).
- `TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian` in
  `Probability/Distributions/Gaussian/IntegrationByParts/Multivariate` (§5.1).

### From LaguerreJacobi

- §1.1: the explicit sum, and §1.3: Rodrigues' formula, in §3.3; §2.3: the orthogonality relation
  with the norms, in §2.1.

### From SpecialFunctionsHigherSpheres

- §3.3: the zonal harmonic, in §5.2.

### From SpecialFunctionsBessel

- §1.3 of [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md): the function `I_a`, for the
  Bessel form in §3.3.

### From OrnsteinUhlenbeckSemigroup

- §1.2: Mehler's formula in dimension `d` and its absolute convergence, in §3.3.

## Beyond this roadmap

- Reflection groups and the operators of Dunkl, for which Dunkl–Xu, Chapter 7, state the results of
  Layers 1 to 3 in general.
- Closed sums for the coefficients of §4.1 in dimension three, with the angular parts coupled by
  Clebsch–Gordan coefficients.
- Matrix argument: Hermite and Laguerre polynomials on spaces of matrices.

## Prior formalization

[lean-plasma](https://github.com/bjbraams/lean-plasma) (B. Braams, Apache 2.0), at the commit
`800389f`, proves the following without `sorry`. Module names are relative to
`Alpha/Mathematics/SpecialFunctions/`.

- `SoninePolynomial`: the Laguerre polynomials with real parameter `a > −1`, under the name of
  Sonine, with their orthogonality and norms.
- `SonineMoments`: the radial integrals of §2.1 in dimension three.

## References

- G. E. Andrews, R. Askey and R. Roy, *Special Functions*, Cambridge University Press, 1999.
- S. Chapman and T. G. Cowling, *The Mathematical Theory of Non-Uniform Gases*, third edition,
  Cambridge University Press, 1970; §7.5, p. 127, for the Sonine polynomials.
- C. F. Dunkl and Y. Xu, *Orthogonal Polynomials of Several Variables*, second edition, Cambridge
  University Press, 2014.
- V. M. Zhdanov, *Transport Processes in Multicomponent Plasma*, Taylor and Francis, 2002.
