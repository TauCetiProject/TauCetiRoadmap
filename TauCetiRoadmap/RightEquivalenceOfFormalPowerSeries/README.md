# Roadmap: right equivalence of formal power series

**Summary.** Elementary catastrophe theory classifies the germs of functions at a critical point
up to a change of coordinates, and describes their small deformations. This roadmap builds the
formal part of that classification, for formal power series `f ∈ K⟦x₁, …, xₙ⟧` over a field `K`
up to right equivalence: `g` is right equivalent to `f` when `g = φ(f)` for a `K`-algebra
automorphism `φ`. The invariants are the Jacobian ideal `J(f) = (∂₁f, …, ∂ₙf)`, the Milnor number
`μ(f) = dim K⟦x⟧/J(f)` and the corank `n − rank H(f)` of the Hessian at the origin. Everything
is formal: smooth and analytic germs, stability and Thom's theorem are not treated.

The headline theorems are these.

- *Finite determinacy, in every characteristic (Boubakri, Greuel and Markwig).* If
  `0 ≠ f ∈ 𝔪²` has order `o` and `𝔪^(k+2) ⊆ 𝔪² J(f)`, then every `g` with
  `f − g ∈ 𝔪^(2k+3−o)` is right equivalent to `f`.
- *Splitting lemma (`char K ≠ 2`).* Every `f ∈ 𝔪²` is right equivalent to
  `a₁x₁² + ⋯ + a_r x_r² + g(x_{r+1}, …, xₙ)` with `r = rank H(f)`, all `aᵢ ≠ 0` and `g ∈ 𝔪³`;
  and if two such sums with the same quadratic part are right equivalent, their residual parts
  are right equivalent in the remaining variables.
- *Complete unfoldings.* If `f ∈ 𝔪²` and `g₁, …, g_p ∈ 𝔪` span `𝔪` modulo `J(f)`, every unfolding
  `G(x, t)` of `f` is induced from `F(x, s) = f + ∑ gᵢ sᵢ`: `G(Φ(x, t), t) = F(x, ϕ(t)) + α(t)`
  for a coordinate change `Φ` that is the identity at `t = 0` and fixes `t`.
- *Normal forms (`char K = 0`).* A germ of corank at most one with finite Milnor number `μ` is
  right equivalent to `∑ aᵢxᵢ²` or to `∑_{i≠j} aᵢxᵢ² + c xⱼ^(μ+1)` with `c ≠ 0` (the fold,
  cusp, swallowtail, butterfly and so on). A germ of corank at least two with `μ ≤ 4` has
  corank two and `μ = 4`, and is right equivalent to `∑ aᵢxᵢ² + C(xⱼ, x_l)` for a binary cubic
  `C` with nonzero discriminant; over `ℝ`, `C` is `x³ − 3xy²` (elliptic umbilic) when the
  discriminant is positive and `x³ + y³` (hyperbolic umbilic) when it is negative.

The roadmap rests on Mathlib's substitution and partial derivatives of multivariate power
series and on Tau Ceti's chain rule for substitution. The smooth Morse lemma, owned by Tau Ceti,
is not restated; the formal splitting lemma is its corank-`r` analogue on another carrier.

Layer 1 proves that automorphisms are substitutions, the formal inverse function theorem, the
invariance of `J(f)` and `μ(f)`. Layer 2 proves the determinacy
criterion. Layer 3 proves the one-variable normal form, the splitting lemma and the
`3`-determinacy of the umbilics. Layer 4 proves the completeness of unfoldings and the normal
forms.

## Conventions

`K` is a field and `σ` a finite type; `K⟦x⟧` is Mathlib's `MvPowerSeries σ K`, a local ring
with maximal ideal `𝔪`, the series with zero constant term (`IsLocalRing.maximalIdeal`). `𝔪^k`
is the ideal power, so `𝔪^0 = K⟦x⟧`; for finite `σ`, `f ∈ 𝔪^k` exactly when every coefficient of
total degree `< k` vanishes. The order `ord f` is Mathlib's `MvPowerSeries.order`, the least
total degree of a nonzero coefficient (`⊤` for `0`). `∂ᵢ` is Mathlib's `MvPowerSeries.pderiv`.

Right equivalence (`IsRightEquiv f g`) means `g = φ(f)` for a `K`-algebra automorphism `φ` of
`K⟦x⟧`; it is an equivalence relation (inverse and composition of automorphisms). By 1.1, `φ`
is the substitution `xᵢ ↦ φ(xᵢ)`, so `φ(f)` is `f(φ(x₁), …, φ(xₙ))`. A series `f` is
`k`-determined (`IsDetermined k f`) when every `g` with `f − g ∈ 𝔪^(k+1)` is right equivalent
to `f`.

The Jacobian ideal is `J(f) = (∂₁f, …, ∂ₙf)` (`jacobianIdeal`) and the Milnor number is
`μ(f) = length_K K⟦x⟧/J(f)` in `ℕ∞` (`milnorNumber`), which is the `K`-dimension when finite.
These are the standard definitions (Greuel, Definition 1.2). For a family `a : σ → K⟦x⟧`,
`linearPart a` is the matrix whose `(i, j)` entry is the coefficient of `xⱼ` in `aᵢ`. The
Hessian `H(f)` (`hessian`) is the matrix `((∂ᵢ∂ⱼf)(0))`, and `corank f = n − rank H(f)` with
`n = |σ|`. For `f ∈ 𝔪²` and `char K ≠ 2`, `H(f)` is the polar matrix of the degree-two part of
`f`, which is `(1/2) xᵀH(f)x`. `IsFreeOf S g` says that no monomial of `g` contains a variable
of `S`; such series form a subring identified with `K⟦xⱼ : j ∉ S⟧`.

A binary cubic `P = a X³ + b X² + c X + d` (Mathlib's `Cubic K`) gives the form
`cubicForm P u v = a u³ + b u²v + c uv² + d v³`, and its discriminant is Mathlib's
`Cubic.discr P = b²c² − 4ac³ − 4b³d − 27a²d² + 18abcd`. For `f ∈ K⟦x, y⟧`, `cubicPart f` collects
the coefficients of `x³, x²y, xy², y³`. Two facts about these, checked as exact polynomial
identities in `a, b, c, d` and the entries of `L` (they hold over `ℤ`):

- (D1) If `C(x, y) = cubicForm P x y` and `C_L = C ∘ L` for a `2 × 2` matrix `L`, then
  `discr(C_L) = (det L)^6 discr(C)`.
- (D2) Let `C_x, C_y` be the partial derivatives of `C`. The `4 × 4` matrix of coefficients of
  the cubics `x C_x, y C_x, x C_y, y C_y` (columns `x³, …, y³`) has determinant `−3 discr P`.
  The `6 × 5` matrix of coefficients of the quartics `x²C_x, xyC_x, y²C_x, x²C_y, xyC_y, y²C_y`
  has as its six `5 × 5` minors `discr P` times `−3c, 6b, −9a, −9d, 6c, −3b` (rows
  `x²C_x, …, y²C_y` in this order, columns `x⁴, x³y, …, y⁴`, each minor omitting one row, from
  the last row omitted to the first).

An unfolding of `f ∈ K⟦x_σ⟧` with parameters `t_τ` is a series `G ∈ K⟦x_σ, t_τ⟧`
(`MvPowerSeries (σ ⊕ τ) K`) with `G(x, 0) = f`, where `G(x, 0)` is the substitution
`xᵢ ↦ xᵢ, tⱼ ↦ 0`. Series in `x` alone and in `t` alone are viewed in `K⟦x, t⟧` through Mathlib's
`MvPowerSeries.rename` along `Sum.inl` and `Sum.inr`.

## Layer 1: automorphisms and invariants

### 1.1 Automorphisms are substitutions

Every `K`-algebra automorphism `φ` of `K⟦x⟧` has `φ(xᵢ) ∈ 𝔪` for all `i`, and `φ(f)` is the
substitution `f(φ(x₁), …, φ(xₙ))` for every `f`: `algEquiv_eq_subst`. Greuel, footnote 7 on
p. 25, uses this description of automorphisms. (Proved here.)

Route. For `c ∈ K` with `c ≠ 0`, `xᵢ − c` is a unit (constant coefficient `−c`,
`MvPowerSeries.isUnit_iff_constantCoeff`), so `φ(xᵢ) − c = φ(xᵢ − c)` is a unit and its
constant coefficient is not `0`. Hence the constant coefficient of `φ(xᵢ)` is no nonzero `c`:
it is `0`. Then `a = (φ(xᵢ))ᵢ` satisfies `HasSubst` (`hasSubst_of_constantCoeff_zero`), and
`ψ = substAlgHom` agrees with `φ` on each `xᵢ`, hence on polynomials. Both send `𝔪` into `𝔪`,
since `𝔪` is generated by the `xᵢ`, hence `𝔪^k` into `𝔪^k`. Given `f` and `k`, write `f = p + r`
with `p` the polynomial of terms of degree `< k` and `r ∈ 𝔪^k`; then
`φ(f) − ψ(f) = φ(r) − ψ(r) ∈ 𝔪^k`. As `k` is arbitrary, `φ(f) = ψ(f)`.

*Needs:* Mathlib's `MvPowerSeries.isUnit_iff_constantCoeff`, `hasSubst_of_constantCoeff_zero`,
`substAlgHom`.

### 1.2 The formal inverse function theorem

Let `a : σ → K⟦x⟧` have zero constant terms. There is an automorphism `φ` with `φ(xᵢ) = aᵢ` for
all `i` exactly when `det(linearPart a) ≠ 0`: `exists_algEquiv_iff_det_ne_zero`. Greuel states
this in footnote 7 on p. 25 without proof. (Proved here.)

Checks. For `n = 1`, `a = x + x²` gives an automorphism (inverse `x − x² + 2x³ − ⋯`); `a = x²`
has linear part `0`, and `x ↦ x²` is not surjective (`x` is not a series in `x²`). For `σ`
empty the matrix is empty with determinant `1`, and the identity is the automorphism.

Route. If `φ` exists, let `bⱼ = φ⁻¹(xⱼ)`; by 1.1 both maps are substitutions and
`xᵢ = φ⁻¹(φ(xᵢ)) = aᵢ(b)`. The coefficient of `xⱼ` in `aᵢ(b)` is `∑ₗ L(a)ᵢₗ L(b)ₗⱼ`, since the
terms of degree `≥ 2` of `aᵢ` contribute only degree `≥ 2` (the `b` lie in `𝔪`). So
`L(a) L(b) = 1` and `det L(a) ≠ 0`. Conversely let `L = L(a)` be invertible. Composing with the
linear substitution `xᵢ ↦ ∑ⱼ (L⁻¹)ᵢⱼ xⱼ` (an automorphism, inverse `x ↦ Lx`; compositions of
substitutions by `subst_comp_subst_apply`) reduces to `L(a) = 1`, that is `aᵢ = xᵢ + hᵢ` with
`hᵢ ∈ 𝔪²`. Let `ψ = substAlgHom a` and `N = ψ − id` (a `K`-linear map).

- `N(𝔪^k) ⊆ 𝔪^(k+1)`. For a monomial of degree `k`, `ψ(x^α) = ∏ (xᵢ + hᵢ)^αᵢ ∈ x^α + 𝔪^(k+1)`.
  An `f ∈ 𝔪^k` is `∑_{|α|=k} x^α f_α`, and
  `ψ(f) − f = ∑ (ψ(x^α) − x^α) ψ(f_α) + ∑ x^α (ψ(f_α) − f_α)`, where `ψ(f_α) − f_α ∈ 𝔪` because
  `ψ` fixes constants and maps `𝔪` into `𝔪`.
- `ψ` is injective: if `f ≠ 0` has order `k`, `ψ(f) ∈ f + 𝔪^(k+1)` has the same nonzero
  degree-`k` part.
- `ψ` is surjective: given `g`, put `f₀ = 0` and `f_{j+1} = fⱼ + eⱼ` with `eⱼ = g − ψ(fⱼ)`.
  Then `e_{j+1} = −N(eⱼ)`, so `eⱼ ∈ 𝔪^j` by induction. The coefficients of degree `< j` of `fⱼ`
  are final from step `j` on, so the `fⱼ` define a series `f` with `f − fⱼ ∈ 𝔪^j`, and
  `ψ(f) − g = ψ(f − fⱼ) − eⱼ ∈ 𝔪^j` for every `j`. Hence `ψ(f) = g`.

So `ψ` is a bijective algebra map, an automorphism (`AlgEquiv.ofBijective`).

The case `L(a) = 1` of the surjectivity step is proved on Tau Ceti main after the pin
(`MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X` and
`MvPowerSeries.subst_eq_X_of_subst_eq_X`, file
`TauCeti/RingTheory/MvPowerSeries/ImplicitFunction.lean`); once the pin includes it, that step
is a citation.

*Needs:* 1.1; Mathlib's `subst_comp_subst_apply`, `substAlgHom`, `AlgEquiv.ofBijective`.

### 1.3 Invariance of the Jacobian ideal and the Milnor number

For every automorphism `φ` and every `f`, `φ(J(f)) = J(φ(f))` (as ideals: the image ideal), and
`μ(φ(f)) = μ(f)`: `map_jacobianIdeal`. Greuel, p. 6 (stated as straightforward). (Proved here.)

Route. By 1.1, `φ` is the substitution of `aⱼ = φ(xⱼ)`. Tau Ceti's chain rule
`MvPowerSeries.pderiv_subst` gives `∂ᵢ(φ(f)) = ∑ⱼ φ(∂ⱼf) ∂ᵢaⱼ`, so `J(φ(f)) ⊆ φ(J(f))`. The
matrix `M = (∂ᵢaⱼ)` has constant terms `L(a)ᵀ`, invertible by 1.2, so `det M` is a unit and `M`
is invertible over `K⟦x⟧`; solving gives each `φ(∂ⱼf)` as a combination of the `∂ᵢ(φ(f))`, so
`φ(J(f)) ⊆ J(φ(f))`. The isomorphism `K⟦x⟧/J(f) ≅ K⟦x⟧/J(φ(f))` induced by `φ`
(`Ideal.quotientEquivAlg`) is `K`-linear, so the lengths agree.

*Needs:* 1.1, 1.2; Tau Ceti's `MvPowerSeries.pderiv_subst`; Mathlib's `Ideal.quotientEquivAlg`.

### Examples

For `f = x² + y²` over `ℚ`, `J(f) = (x, y) = 𝔪` and `μ(f) = 1`. For `f = x³ + y³` over a field
of characteristic `0`, `J(f) = (x², y²)`, a basis of `K⟦x, y⟧/J(f)` is `1, x, y, xy`, and
`μ(f) = 4`. For `f = x²y`, `J(f) = (xy, x²) ⊆ (x)`, so all `yᵏ` are independent modulo `J(f)`
and `μ(f) = ⊤`.

### Dependencies

Mathlib's power-series substitution, partial derivatives and length; Tau
Ceti's `MvPowerSeries.pderiv_subst`.

## Layer 2: finite determinacy

### 2.1 The determinacy criterion of Boubakri, Greuel and Markwig

Let `K` be any field, `0 ≠ f ∈ 𝔪²` of order `o`, and `k` a natural number with
`𝔪^(k+2) ⊆ 𝔪² J(f)`. Then `f` is `(2k + 2 − o)`-determined:
`isDetermined_of_pow_le_mul_jacobianIdeal`. Source: [BGM], Theorem 2.1(a), p. 4, with the proof
on pp. 4–6 and Lemma 2.2, pp. 6–7. The hypothesis forces `o ≤ k + 1`, so `2k + 2 − o ≥ k + 1`.
Combined with the bound `𝔪^μ ⊆ J(f)` for finite `μ = μ(f)` ([Greuel], p. 13, by Nakayama's
lemma; not a target here, see Scope): if `μ(f)` is finite, the hypothesis holds with
`k = μ(f)`, since `𝔪^(μ+2) = 𝔪² 𝔪^μ ⊆ 𝔪² J(f)`, and `f` is `(2μ(f) + 2 − o)`-determined
([BGM], Corollary 2.4).

Checks. `f = x³ + y³` (characteristic not `3`): `J(f) = (x², y²)` and the products of
`x², xy, y²` with `x², y²` give all quartic monomials, so `𝔪⁴ ⊆ 𝔪² J(f)`; with `k = 2`, `o = 3`,
`f` is `3`-determined. `f = x⁴` in one variable (characteristic `0`): `𝔪² J(f) = (x⁵)`, so the least
`k` is `3`, and `f` is `4`-determined; it is not `3`-determined, since `g = x⁵` has `f − g ∈ 𝔪⁴`
and order `5 ≠ 4`, while right equivalence preserves the order (by 1.1 and 1.2, automorphisms
map `𝔪^k` onto `𝔪^k`). `f = x²y`: `J(f) ⊆ (x)` and `y^(k+2) ∉ (x)`, so no `k` satisfies the
hypothesis.

Route ([BGM]). Let `σ` be nonempty (otherwise `𝔪 = 0` and no `f ≠ 0` lies in `𝔪²`). The partial
derivatives have order `≥ o − 1`, so `𝔪^(k+2) ⊆ 𝔪² J(f) ⊆ 𝔪^(o+1)` and `k + 2 ≥ o + 1`. Put
`N = 2k + 2 − o ≥ k + 1` and `M = N − k ≥ 1`, and let `g − f ∈ 𝔪^(N+1)`.

- Step. Suppose `f'` is right equivalent to `f` (so `ord f' = o` and, by 1.3,
  `𝔪^(k+2) ⊆ 𝔪² J(f')`, since `φ(𝔪) = 𝔪`) and `g − f' ∈ 𝔪^(N+p)` with `p ≥ 1`. Since
  `𝔪^(N+p) = 𝔪^(M+p−2) 𝔪^(k+2) ⊆ 𝔪^(M+p) J(f')`, write `g − f' = ∑ bᵢ ∂ᵢf'` with
  `bᵢ ∈ 𝔪^(M+p)`. The substitution `φ_p : xᵢ ↦ xᵢ + bᵢ` is an automorphism (1.2; `bᵢ ∈ 𝔪²`).
  Expanding `f'(x + z) = ∑_α h_α(x) z^α` with `h_0 = f'`, `h_{eᵢ} = ∂ᵢf'` and
  `ord h_α ≥ o − |α|`, one gets `φ_p(f') = f' + ∑ bᵢ∂ᵢf' + h` with `h = ∑_{|α|≥2} h_α b^α`, a
  term of which has order `≥ o − |α| + (M+p)|α| ≥ o + 2(M+p−1) = N + 2p ≥ N + p + 1` (as
  `o + 2M = N + 2`). So `g − φ_p(f') = −h ∈ 𝔪^(N+p+1)`.
- Iteration. Starting from `f₀ = f` and `p = 1`, put `f_p = φ_p(f_{p−1})` and
  `ϕ_p = φ_p ∘ ⋯ ∘ φ₁`, so `f_p = ϕ_p(f)` and `g − f_p ∈ 𝔪^(N+p+1)`.
- Limit ([BGM], Lemma 2.2). For every series `u`, `φ_p(u) − u ∈ 𝔪^(M+p)` (the difference lies
  in the ideal of the `bᵢ`). Hence `ϕ_p(xᵢ)` converges coefficientwise to some `xᵢ + bᵢ` with
  `bᵢ ∈ 𝔪^(M+1)`, the substitution `ϕ` of these limits is an automorphism by 1.2, and
  `ϕ(f) − ϕ_p(f) ∈ 𝔪^j` once `ϕ(xᵢ) − ϕ_p(xᵢ) ∈ 𝔪^j` for all `i`. So `ϕ(f) − g ∈ 𝔪^j` for every
  `j`, and `ϕ(f) = g`.

*Needs:* 1.1, 1.2, 1.3.

### Examples

For `f = x²` in one variable over a field of characteristic not `2`, `J(f) = 𝔪`, the least `k`
is `1`, `o = 2`, and `f` is `2`-determined: every `x² + (terms of degree ≥ 3)` is right
equivalent to `x²`. In characteristic `2`, `J(x²) = 0` and the criterion does not apply.

### Dependencies

Layer 1.

## Layer 3: splitting lemma and normal forms

### 3.1 The normal form in one variable

Let `m` be a natural number with `(m : K) ≠ 0`, and let `f ∈ K⟦x⟧` (one variable) have order
`m` with coefficient `c` at `xᵐ`. Then `f` is right equivalent to `c xᵐ`:
`isRightEquiv_smul_X_pow`. (Proved here.)

Checks. Over `ℝ`, `x² + x³` is right equivalent to `x²`. The hypothesis `(m : K) ≠ 0` is needed:
over `𝔽₂`, `x² + x³` is not right equivalent to `x²`, since `φ(x²) = φ(x)²` is a square while
`x²(1 + x)` is not (in characteristic `2` the squares have only even exponents).

Route. Write `f = xᵐ u` with `u(0) = c ≠ 0` and `w = u/c`, so `w(0) = 1`. Root lemma: a series
`w` with `w(0) = 1` has an `m`-th root `v` with `v(0) = 1` whenever `(m : K) ≠ 0`. Start with
`v₀ = 1` and put `v_{e+1} = vₑ − rₑ/m` with `rₑ = vₑ^m − w`. If `vₑ(0) = 1` and `rₑ ∈ 𝔪^j` with
`j ≥ 1`, then `v_{e+1}(0) = 1`, `v_{e+1}^m ≡ vₑ^m − rₑ vₑ^(m−1) = w + rₑ(1 − vₑ^(m−1))` modulo
`𝔪^(2j)`, and `rₑ(1 − vₑ^(m−1)) ∈ 𝔪^(j+1)`; so `r_{e+1} ∈ 𝔪^(j+1)`. As `r₀ = 1 − w ∈ 𝔪`,
`rₑ ∈ 𝔪^(e+1)` for all `e`, the `vₑ` converge coefficientwise, and the limit `v` has `v^m = w`.
(The same iteration works in any number of variables.)
The substitution `ρ : x ↦ x v` is an automorphism by 1.2 (linear part `v(0) = 1`), and
`ρ(c xᵐ) = c xᵐ vᵐ = xᵐ u = f`.

*Needs:* 1.1, 1.2.

### 3.2 The splitting lemma: existence

Let `char K ≠ 2` and `f ∈ 𝔪²`. There are a set `S` of `rank H(f)` variables, nonzero `aᵢ` for
`i ∈ S`, and `g ∈ 𝔪³` free of the variables of `S`, with `∑_{i∈S} aᵢxᵢ² + g` right equivalent
to `f`: `exists_splitting`. Greuel, Theorem 2.6(1), pp. 22 and 26, states the result for
convergent and formal power series and refers its existence part to another article; the route
below is a complete proof. (Proved here.)

Checks. `f = x² + xy + y³` over `ℚ` has `H(f)` with rows `(2, 1)` and `(1, 0)`, of rank `2`; so
`S = {x, y}`, `g` is free of both variables and lies in `𝔪³`, hence `g = 0`, and `f` is right
equivalent to a nondegenerate quadratic form. `f = 0` gives `S = ∅` and `g = 0`.

Route. Step A (linear part). Over `char K ≠ 2` the symmetric matrix `H(f)` is congruent to a
diagonal matrix (`LinearMap.BilinForm.exists_orthogonal_basis`): `PᵀH(f)P = diag(2a'ᵢ)` with
`P` invertible. The linear substitution `x ↦ Px` is an automorphism (1.2), its image `f₀` has
degree-two part `∑ a'ᵢxᵢ²`, and `rank H(f) = rank diag(2a'ᵢ)` is the number `|S|` of nonzero
`a'ᵢ`; put `S = {i : a'ᵢ ≠ 0}` and `aᵢ = a'ᵢ`.

Step B (one variable). Let `T ⊆ S` and let `h ∈ 𝔪²` be free of the variables of `S \ T`, with
degree-two part `∑_{j∈T} aⱼxⱼ²`, and `i ∈ T`. Work in the variables outside `S \ T`;
automorphisms built there extend by the identity on the variables of `S \ T` (1.2: the linear
part is block diagonal). Put `F = ∂ᵢh`, with linear part `2aᵢxᵢ`.

- Implicit function. The substitution `Λ : xᵢ ↦ F, xⱼ ↦ xⱼ (j ≠ i)` has linear part of
  determinant `2aᵢ ≠ 0`, so it is an automorphism (1.2). Let `c = Λ⁻¹ ∘ x`; then `cⱼ = xⱼ` for
  `j ≠ i` and `F(c) = Λ⁻¹(Λ(xᵢ)) = xᵢ`. Let `ψ` be `cᵢ` with `xᵢ ↦ 0`; then `ψ` is free of `xᵢ`,
  and substituting `xᵢ ↦ 0` into `F(c) = xᵢ` gives `F(x with xᵢ := ψ) = 0`
  (`subst_comp_subst_apply`). Its linear part gives `2aᵢ ψ_lin = 0` (the other linear
  coefficients of `F` are the off-diagonal entries `0`), so `ψ ∈ 𝔪²`.
- Translation. `τ : xᵢ ↦ xᵢ + ψ` (other variables fixed) is an automorphism (linear part `1`).
  Put `h₁ = τ(h)`. By the chain rule (`MvPowerSeries.pderiv_subst`) and since `ψ` is free of
  `xᵢ`, `∂ᵢh₁ = τ(F)`, and `τ(F)` vanishes at `xᵢ = 0`. Write `h₁ = h' + xᵢk` with `h'` the part
  of `h₁` free of `xᵢ`; then `∂ᵢh₁ = k + xᵢ∂ᵢk` vanishes at `xᵢ = 0`, so `k` has no term free of
  `xᵢ` and `k = xᵢu`. Thus `h₁ = h' + xᵢ²u`. Since `h ∈ 𝔪²` and `τ(xⱼ) − xⱼ ∈ 𝔪²`,
  `h₁ − h ∈ 𝔪³` (as in 1.2), so `u(0) = aᵢ` and `h'` has degree-two part `∑_{j∈T, j≠i} aⱼxⱼ²`.
- Square root. By the root lemma of 3.1 with `m = 2`, `u/aᵢ = v²` with `v(0) = 1`. The
  substitution `ρ : xᵢ ↦ xᵢv` is an automorphism (linear part `1`) fixing `h'` (free of `xᵢ`), and
  `ρ(aᵢxᵢ² + h') = aᵢxᵢ²v² + h' = h₁`. So `aᵢxᵢ² + h'` is right equivalent to `h`, by `τ⁻¹ ∘ ρ`,
  which fixes every `xⱼ` with `j ≠ i`.

Step C. Apply Step B to `f₀`, `T = S`, and then repeatedly to the residual `h'` with `T`
smaller by one; the automorphisms fix the variables already split off, so the terms `aⱼxⱼ²`
already obtained are kept. After `|S|` steps the residual `g` is free of `S`, lies in `𝔪²`, and
has degree-two part `0`, so `g ∈ 𝔪³`.

*Needs:* 1.1, 1.2, 3.1 (root lemma); Tau Ceti's `MvPowerSeries.pderiv_subst`; Mathlib's
`LinearMap.BilinForm.exists_orthogonal_basis`, `subst_comp_subst_apply`.

### 3.3 The splitting lemma: uniqueness of the residual part

Let `char K ≠ 2`, `S` a set of variables, `aᵢ ≠ 0` for `i ∈ S`, `q = ∑_{i∈S} aᵢxᵢ²`, and
`g₀, g₁ ∈ 𝔪³` free of `S`. If `q + g₀` and `q + g₁` are right equivalent, then `g₁ = φ(g₀)` for an
automorphism `φ` that fixes `xᵢ` for `i ∈ S` and sends each `xⱼ`, `j ∉ S`, to a series free of
`S`; that is, `g₀` and `g₁` are right equivalent in `K⟦xⱼ : j ∉ S⟧`: `residual_unique`.
Source: Greuel, Proposition 2.7(1), pp. 22–24, proof on pp. 23–24.

Route (Greuel). Let `φ(q + g₀) = q + g₁` and write `φ(xᵢ) = lᵢ + kᵢ`, `lᵢ` linear, `kᵢ ∈ 𝔪²`.
Comparing degree two and degree `≥ 3`: `∑ aᵢlᵢ² = q` and
`∑_{i∈S} aᵢkᵢ(2lᵢ + kᵢ) + g₀(φ(xⱼ) : j ∉ S) = g₁` (∗). Put `Fᵢ = 2lᵢ + kᵢ` for `i ∈ S`.

- The `Fᵢ` can be solved for the `xᵢ`, `i ∈ S`. From `∑ aⱼlⱼ² = q`, `∂q/∂xᵢ = 2aᵢxᵢ` is a
  `K`-combination of the `lⱼ`, so the linear forms `lⱼ` restricted to the variables of `S` span
  them, and `det(∂lᵢ/∂xⱼ)_{i,j∈S} ≠ 0`. The substitution `xᵢ ↦ Fᵢ (i ∈ S)`, `xⱼ ↦ xⱼ (j ∉ S)` is
  an automorphism (1.2), and as in the implicit function step of 3.2 there are `ψᵢ` free of `S`,
  in `𝔪`, with `Fᵢ(ψ, x_{S^c}) = 0` for all `i ∈ S`.
- Substituting `xᵢ ↦ ψᵢ` (`i ∈ S`) into (∗) kills the first sum and leaves
  `g₀(φ'ⱼ) = g₁` with `φ'ⱼ = φ(xⱼ)(ψ, x_{S^c})`, free of `S`.
- `φ'` is an automorphism of `K⟦x_{S^c}⟧`. The family `(Fᵢ)_{i∈S}, (φ(xⱼ))_{j∉S}` has linear part
  with rows `2lᵢ` and `lⱼ`, of determinant `2^|S|` times that of `φ`, so it is the family of an
  automorphism (1.2) and generates `𝔪`. Substituting `xᵢ ↦ ψᵢ` maps these generators to
  `0` and `φ'ⱼ`, and maps `𝔪` onto `𝔪_{S^c}`; so the `φ'ⱼ` generate `𝔪_{S^c}`, their linear parts
  span the linear forms in `x_{S^c}`, and `det L(φ') ≠ 0`. By 1.2 `φ'` is an automorphism.
  Extended by `xᵢ ↦ xᵢ` on `S` (block-diagonal linear part, 1.2) it is the required `φ`.

*Needs:* 1.1, 1.2; Mathlib's `subst_comp_subst_apply`.

### 3.4 The umbilics are 3-determined

Let `char K ∉ {2, 3}` and `f ∈ 𝔪³ ⊆ K⟦x, y⟧` with `discr(cubicPart f) ≠ 0`. Then `f` is right
equivalent to its cubic part `C = cubicForm (cubicPart f) x y`: `isRightEquiv_cubicPart`.
(Proved here.)

Checks. `C = x³ − 3xy²` has discriminant `108`, `x³ + y³` has `−27`, `x²y + y³` has `−4`.
`C = x²y` has discriminant `0`, and `x²y + y⁴` is not right equivalent to `x²y`: by 1.3 they
would have the same Milnor number, but `μ(x²y + y⁴) = 5` in characteristic `0` while
`μ(x²y) = ⊤`.

Route. Since `discr` vanishes at `a = b = c = d = 0`, `C ≠ 0`, so `C ∈ 𝔪²` has order `3`. By
(D2) and `char K ∉ {2, 3}`, some `5 × 5` minor of the quartic matrix is a nonzero multiple of
`discr ≠ 0` times a nonzero coefficient, so the six quartics `x^βC_x, x^βC_y` (`|β| = 2`) span
all quartic forms; each lies in `𝔪² J(C)`, and the quartic monomials generate `𝔪⁴`. So
`𝔪⁴ ⊆ 𝔪² J(C)`, and 2.1 with `k = 2`, `o = 3` shows that `C` is `3`-determined. As
`C − f ∈ 𝔪⁴`, `f` is right equivalent to `C`.

*Needs:* 2.1; identity (D2).

### 3.5 Real umbilics

For `f ∈ 𝔪³ ⊆ ℝ⟦x, y⟧`: if `discr(cubicPart f) > 0`, `f` is right equivalent to `x³ − 3xy²`; if
`discr(cubicPart f) < 0`, to `x³ + y³`: `real_umbilics`. (Proved here.)

Route. By 3.4, `f` is right equivalent to its cubic part `C`. It remains to find an invertible
real `2 × 2` matrix `M` with `C = model ∘ M`; the substitution `(x, y) ↦ M(x, y)` is then an
automorphism (1.2) carrying the model to `C`.

- Roots. By (D1) and a rotation, assume the coefficient `a` of `x³` is nonzero (a nonzero cubic
  form vanishes on at most three lines). Then `C = a ∏ (x − rₖy)` over `ℂ`, and
  `Cubic.discr_eq_prod_three_roots` gives `discr = a⁴ ((r₁ − r₂)(r₁ − r₃)(r₂ − r₃))²`. A real
  cubic has three real roots or one real root and a pair `s, s̄` with `s ∉ ℝ`. Three distinct
  real roots give `discr > 0`; one real root `r` and `s, s̄` give
  `(r − s)²(r − s̄)² = |r − s|⁴ > 0` and `(s − s̄)² < 0`, so `discr < 0`; a repeated root gives
  `0`. So `discr > 0` exactly when `C` is a product of three pairwise independent real linear
  forms, and `discr < 0` exactly when `C` is a real linear form times a definite quadratic form.
- `discr > 0`. The model `x(x − √3y)(x + √3y)` is also a product of three pairwise independent
  real linear forms. Given three pairwise independent vectors `u₁, u₂, u₃` of `ℝ²`, write
  `u₃ = αu₁ + βu₂` (`α, β ≠ 0`); the matrix with columns `αu₁, βu₂` sends `e₁, e₂, e₁ + e₂` to
  multiples of `u₁, u₂, u₃`. Composing two such maps gives `M₀` with `C ∘ M₀⁻¹` vanishing on the
  three lines of the model; so `C ∘ M₀⁻¹ = λ·model` with `λ ≠ 0` (a binary cubic vanishing on
  three distinct lines is a multiple of their product). As the model is homogeneous of degree
  three, `λ·model = model ∘ (λ^(1/3) · 1)` with the real cube root, and `M = λ^(1/3) M₀`.
- `discr < 0`. `C = ℓ·Q` with `ℓ` linear and `Q` definite, and the model is
  `(x + y)(x² − xy + y²)`, of the same kind. By Sylvester's law
  (`QuadraticForm.equivalent_signType_weighted_sum_squared`) there are invertible `M₁, M₂` with
  `Q ∘ M₁ = ±(x² + y²)` and `(x² − xy + y²) ∘ M₂ = x² + y²`. Rotations preserve `x² + y²` and act
  transitively on lines, so after a rotation the linear factors are proportional too, and
  `C ∘ M₁ R = λ·(model ∘ M₂)` for a rotation `R` and `λ ≠ 0`. Scaling by `λ^(1/3)` as before
  finishes.

*Needs:* 1.2, 3.4; identity (D1); Mathlib's `Cubic.discr_eq_prod_three_roots`,
`QuadraticForm.equivalent_signType_weighted_sum_squared`.

### Examples

Over `ℝ`, `x² − y² + x³` splits with `S = {x, y}` and `g = 0`. `x² + y³` (two variables) splits
with `S = {x}`, `g = y³`; by 3.1 any `x² + c y³ + (higher terms in y)` with `c ≠ 0` has the
residual part right equivalent to `c y³`. Over `ℝ`, `x³ + 3xy² + x⁴` has cubic part with
coefficients `(1, 0, 3, 0)` and discriminant `−4·1·27 = −108 < 0`, so it is right equivalent to
`x³ + y³`.

### Dependencies

Layers 1 and 2; Tau Ceti's `MvPowerSeries.pderiv_subst`; Mathlib's quadratic-form
diagonalisation and `Cubic.discr`.

## Layer 4: unfoldings and normal forms

### 4.1 Complete unfoldings

Let `f ∈ 𝔪² ⊆ K⟦x_σ⟧`, and let `g : κ → K⟦x_σ⟧` (`κ` finite) take values in `𝔪` and span `𝔪`
modulo `J(f)`: every `h ∈ 𝔪` is `∑ cᵢgᵢ` plus an element of `J(f)`, with `cᵢ ∈ K`. Let
`G ∈ K⟦x_σ, t_τ⟧` be an unfolding of `f`. Then there are an automorphism `Φ` of `K⟦x, t⟧` with
`Φ(tⱼ) = tⱼ` and `Φ(xᵢ)(x, 0) = xᵢ`, series `ϕᵢ ∈ K⟦t⟧` with `ϕᵢ(0) = 0`, and `α ∈ K⟦t⟧` with
`α(0) = 0`, such that `Φ(G) = f + ∑ᵢ gᵢ ϕᵢ(t) + α(t)`, that is
`G(Φ(x, t), t) = F(x, ϕ(t)) + α(t)` for `F(x, s) = f + ∑ gᵢsᵢ`: `exists_inducing_of_span`.
Source: Greuel, Theorem 2.4, pp. 20–21 (the completeness part, proved there for convergent
series through an approximation theorem; the formal case below replaces it by convergence in
powers of `t`).

Checks. For `σ` empty, `𝔪 = 0`, `f = 0`, and the statement holds with `Φ = id`, `α = G`. For the
constant unfolding `G = f`, take `Φ = id`, `ϕ = 0`, `α = 0`. If `κ` is empty the hypothesis says
`𝔪 ⊆ J(f)`, and every unfolding is `f + α(t)` after a change of coordinates.

Route (Greuel, formal case). A solution of order `e` is `(Φ, ϕ, α)` with `Φᵢ` polynomials in `t`
over `K⟦x⟧` with `Φᵢ(x, 0) = xᵢ`, and `ϕᵢ, α` polynomials in `t` vanishing at `0`, such that
`G(Φ, t) − F(x, ϕ) − α ∈ (t)^(e+1)`, where `(t)` is the ideal of the parameters.

- Order `0`: `Φ = x`, `ϕ = 0`, `α = 0`, since `G(x, 0) = f`.
- Step. Let `∑_{|ν|=e+1} h_ν(x)t^ν` be the part of `t`-degree `e + 1` of the difference. By the
  hypothesis applied to `h_ν − h_ν(0) ∈ 𝔪`, `h_ν = b_{0ν} + ∑ⱼ b_{jν}gⱼ + ∑ᵢ h_{νi}∂ᵢf` with
  `b ∈ K`. Put `Φ'ᵢ = Φᵢ − ∑ h_{νi}t^ν`, `ϕ'ⱼ = ϕⱼ + ∑ b_{jν}t^ν`, `α' = α + ∑ b_{0ν}t^ν`. Taylor's
  formula (the increments have `t`-degree `e + 1 ≥ 1`, products of two have `t`-degree
  `≥ e + 2`) and `∂ᵢG(Φ(x, t), t) ≡ ∂ᵢf` modulo `(t)` give
  `G(Φ', t) ≡ G(Φ, t) − ∑_ν (∑ᵢ h_{νi}∂ᵢf) t^ν`, while `F(x, ϕ') = F(x, ϕ) + ∑_ν (∑ⱼ b_{jν}gⱼ)t^ν`
  exactly (`F` is linear in `s`). So `(Φ', ϕ', α')` is a solution of order `e + 1`.
- Limit. Each step changes only terms of `t`-degree `e + 1`, so the solutions converge
  coefficientwise to `(Φ, ϕ, α)` agreeing with the order-`e` solution modulo `(t)^(e+1)`.
  Substitution respects congruence modulo `(t)^(e+1)` (if `Φ ≡ Φ'` then `G(Φ, t) − G(Φ', t)` lies
  in the ideal of the differences), so the equation holds modulo `(t)^(e+1)` for every `e`,
  hence exactly. The substitution `xᵢ ↦ Φᵢ, tⱼ ↦ tⱼ` has block-triangular linear part with
  identity diagonal blocks (`Φᵢ ≡ xᵢ` modulo `(t)`), so it is an automorphism (1.2), and by
  1.1 applying it to `G` is `G(Φ, t)`.

*Needs:* 1.1, 1.2.

### 4.2 Normal forms in corank at most one

Let `char K = 0`, `f ∈ 𝔪²` with `corank f ≤ 1` and `μ(f) = μ` a natural number. Then `f` is
right equivalent to `∑_{i∈S} aᵢxᵢ²` with `S` all variables, all `aᵢ ≠ 0`, and then `μ = 1`; or
to `∑_{i∈S} aᵢxᵢ² + c xⱼ^(μ+1)` with `S` all variables but `xⱼ`, all `aᵢ ≠ 0` and `c ≠ 0`:
`classification_corank_le_one`. (Proved here.)

Checks. `f = x² + xy³` over `ℚ`: `H(f)` has rank `1`; `J(f) = (2x + y³, 3xy²)`, and modulo
`2x + y³` the second generator is `−(3/2)y⁵`, so `μ(f) = 5` and `f` is right equivalent to
`a x² + c y⁶` (the butterfly; completing the square gives `a = 1`, `c = −1/4`). For `σ` empty,
`f = 0`, `J(f) = 0`, `μ = 1`, the corank is `0`, and the first case holds with the empty sum.

Route. (i) By 3.2, `f` is right equivalent to `q + R` with `q = ∑_{i∈S} aᵢxᵢ²`, `|S| = rank H(f)`,
`R ∈ 𝔪³` free of `S`; by 1.3, `μ(q + R) = μ`. (ii) Milnor number of a split sum:
`J(q + R) = (xᵢ : i ∈ S) + (∂ⱼR : j ∉ S)`, since `∂ᵢ(q + R) = 2aᵢxᵢ` for `i ∈ S`. Setting
`xᵢ = 0` for `i ∈ S` maps `K⟦x⟧` onto the series free of `S`, with kernel `(xᵢ : i ∈ S)` (a series
vanishing there has no term free of `S`); so `K⟦x⟧/J(q + R) ≅ B/J_B(R)` with
`B = K⟦xⱼ : j ∉ S⟧`, and `μ(q + R) = dim B/J_B(R)`. (iii) Corank `0`: `B = K`, `R ∈ 𝔪³` is `0`, and
`μ = dim K = 1`. (iv) Corank `1`, `S^c = {j}`: `R ≠ 0`, as `R = 0` gives `dim B = ⊤`. If `R` has
order `m ≥ 3`, then `dR/dxⱼ` has order `m − 1` (characteristic `0`), so `J_B(R) = (xⱼ^(m−1))` and
`μ = m − 1`. By 3.1, `R` is right equivalent to `c xⱼ^m` in `B`, `c ≠ 0`; extended by the identity
on `S` (1.2) this fixes `q`, and `m = μ + 1`.

*Needs:* 1.2, 1.3, 3.1, 3.2.

### 4.3 Corank at least two with Milnor number at most four

Let `char K = 0`, `f ∈ 𝔪²` with `corank f ≥ 2` and `μ(f) ≤ 4`. Then `μ(f) = 4`, `corank f = 2`,
and `f` is right equivalent to `∑_{i∈S} aᵢxᵢ² + cubicForm P xⱼ x_l` where `xⱼ ≠ x_l` are the two
variables outside `S`, all `aᵢ ≠ 0`, and `discr P ≠ 0`: `classification_corank_two`.
(Proved here.)

Checks. `x³ + y³ + z²` has corank `2` and `μ = 4`. The bound `μ ≤ 4` cannot be raised to `5`
with the same conclusion: `x²y + y⁴` has corank `2` and `μ = 5`, and its cubic part `x²y` has
discriminant `0`. `x³ + y³ + z³` has corank `3` and `μ = 8`.

Route. (i) As in 4.2, `f` is right equivalent to `q + R` with `R ∈ 𝔪³` in the `t = corank f`
variables outside `S`, and `μ(f) = dim B/J_B(R)`. (ii) As `R ∈ 𝔪_B³`, every `∂R ∈ 𝔪_B²` and
`𝔪_B J_B(R) ⊆ 𝔪_B³`, so modulo `𝔪_B³` the ideal `J_B(R)` is spanned by the `t` quadratic parts
of the `∂R`. Hence `μ(f) ≥ dim B/(J_B(R) + 𝔪_B³) ≥ (1 + t + t(t+1)/2) − t = 1 + t(t+1)/2`. With
`μ ≤ 4` and `t ≥ 2` this forces `t = 2` and `μ = 4`. (iii) Let `P = cubicPart R` (in the two
variables) and `C` its form. Modulo `𝔪_B⁴`, `J_B(R)` is spanned by `∂ⱼR, ∂_lR` and the four
cubics `xC_x, yC_x, xC_y, yC_y` (`𝔪_B² ∂R ⊆ 𝔪_B⁴`). If `discr P = 0`, the four cubics are
dependent by (D2), the span has dimension `≤ 5`, and `μ ≥ 10 − 5 = 5`, a contradiction. So
`discr P ≠ 0`. (iv) By 3.4 in `B`, `R` is right equivalent to `C`; extending by the identity on
`S` (1.2) gives the normal form.

*Needs:* 1.2, 1.3, 3.2, 3.4; identity (D2).

### Examples

By 4.1, with `f = x⁴` in characteristic `0` (`J = (x³)`, `𝔪/J` spanned by `x, x²`), the unfolding
`x⁴ + s₁x + s₂x²` is complete: this is the cusp catastrophe. With `f = x³` it is
`x³ + s x` (the fold). With `f = x³ + y³` (`J = (x², y²)`, `𝔪/J` spanned by `x, y, xy`) it is
`x³ + y³ + s₁x + s₂y + s₃xy` (the hyperbolic umbilic); with `f = x³ − 3xy²`
(`J = (x² − y², xy)`, `𝔪/J` spanned by `x, y, x²`) it is `x³ − 3xy² + s₁x + s₂y + s₃x²` (the
elliptic umbilic). By 4.2, the corank-one germs with `μ = 2, 3, 4, 5` have the normal forms
`c x³, c x⁴, c x⁵, c x⁶` plus a nondegenerate quadratic form in the other variables.

### Dependencies

Layers 1–3.

## Scope and ownership

Owned here: the right-equivalence theory of formal power series in finitely many variables over
a field, as listed in the layers. Everything is formal: smooth and analytic germs, Malgrange's
preparation theorem, and the passage from formal to smooth normal forms are not treated. The
smooth Morse lemma and the parametric Morse lemma are in pinned Tau Ceti
(`TauCeti/Analysis/Calculus/Morse/`, for example `TauCeti.exists_parametric_morse_normal_form`)
and are not restated; MorseTheory, MorseNovikov and AffineMorseLefschetz consume them.

Not treated here: the sharper characteristic-zero criterion `𝔪^(k+1) ⊆ 𝔪² J(f)` implies
`k`-determined; the converse statements (`k`-determined implies `𝔪^(k+1) ⊆ 𝔪 J(f)`, and finitely
determined implies `μ(f)` finite, [BGM] Theorem 2.5 and Greuel Theorem 1.14), whose proofs use
tangent spaces to orbits of algebraic group actions and Gröbner bases; contact equivalence and
the Tjurina number; the lifting property of versal unfoldings and semiuniversality; the
parabolic umbilic `x²y + y⁴` and the rest of Thom's list in corank two beyond `μ = 4`; Arnold's
classification of simple singularities; Whitney's theorem on stable maps of the plane; and the
counting of critical points in the cusp catastrophe.

Prior formalization. The PaperLib library of google-deepmind/formal-papers (Apache-2.0, commit
`91adefe`) contains the following; none of it is a dependency of Tau Ceti, and no route here uses
it.

- `PaperLib/RingTheory/MvPowerSeries/InverseFunction.lean` proves the formal inverse function
  theorem over any commutative ring, for families with a two-sided compositional inverse
  (`MvPowerSeries.isFormalCoordAuto_iff_isUnit_det`, `MvPowerSeries.isFormalCoordAuto_tfae`,
  `MvPowerSeries.formalCoordAlgEquiv`), and a formal implicit function theorem
  (`MvPowerSeries.existsUnique_implicitSolution`). Target 1.2 is the same theorem in our own
  shape (existence of a `K`-algebra automorphism); every route needs it and neither pin has it,
  so it is stated here.
- `PaperLib/AlgebraicGeometry/SingularityTheory/MilnorAlgebra.lean` defines the Jacobian ideal
  and Milnor number for a family of derivations (`RingTheory.jacobianIdeal`,
  `RingTheory.milnorNumber`), and `.../SingularityTheory/FiniteDeterminacy.lean` proves the bound
  `𝔪^μ ⊆ J(f)` for finite `μ = μ(f)`
  (`MvPowerSeries.maximalIdeal_pow_le_jacobianIdeal_of_milnorNumber_le`) and the invariance of
  `μ` under adding terms of order `≥ μ + 2` (`MvPowerSeries.milnorNumber_add_of_order_ge`); it
  has no right equivalence and no determinacy theorem.
- `PaperLib/Geometry/WaveFront/D4Singularity.lean` proves that a smooth germ `ℝ² → ℝ` is locally
  right equivalent by a smooth diffeomorphism to `u³ + uv²` or `u³ − uv²` exactly when its
  `2`-jet vanishes and its cubic discriminant has the corresponding sign
  (`WaveFront.isD4PlusAt_iff`, `WaveFront.isD4MinusAt_iff`), with the real binary cubic normal
  forms (`WaveFront.exists_linearEquiv_binaryCubic_eq_d4PlusModel` and its `Minus` variant): the
  smooth analogue of 3.4–3.5.
- `PaperLib/AlgebraicGeometry/VanishingCycles/MilnorTjurinaQuasihomog/MilnorTjurinaSaito.lean`
  computes the Milnor numbers of the ADE polynomials
  (`PaperLib.AlgebraicGeometry.MilnorMumfordCongruence.adeSimpleSingularity_milnorNumber_compute`);
  `PaperLib/Analysis/Bifurcation/Cusp.lean` counts the critical points of the cusp potential
  (`Bifurcation.ncard_cuspNormalForm_eq_zero_eq_three_iff` and its companions); and
  `PaperLib/Geometry/WaveFront/PlanarRecognition.lean` proves Whitney's recognition of folds of
  plane maps (`WaveFront.isPlanarFoldAt_iff_satisfiesPlanarFoldCriterionAt`).

## Exact supplier contracts

Pins: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`.

### From Mathlib

- `MvPowerSeries.subst`, `MvPowerSeries.HasSubst`, `MvPowerSeries.substAlgHom`,
  `MvPowerSeries.hasSubst_of_constantCoeff_zero` (finite `σ`, zero constant terms),
  `MvPowerSeries.subst_comp_subst_apply` (`subst b (subst a f) = subst (subst b ∘ a) f` under
  `HasSubst a`, `HasSubst b`) (`Mathlib/RingTheory/MvPowerSeries/Substitution.lean`): 1.1–4.1.
- `MvPowerSeries.pderiv` (`Mathlib/RingTheory/MvPowerSeries/Derivative.lean`),
  `MvPowerSeries.rename` (`Mathlib/RingTheory/MvPowerSeries/Rename.lean`),
  `MvPowerSeries.order` (`Mathlib/RingTheory/MvPowerSeries/Order.lean`): statements.
- `MvPowerSeries.isUnit_iff_constantCoeff`, `MvPowerSeries.instIsLocalRing`
  (`Mathlib/RingTheory/MvPowerSeries/Inverse.lean`): 1.1.
- `AlgEquiv.ofBijective` (1.2); `Ideal.quotientEquivAlg`
  (`Mathlib/RingTheory/Ideal/Quotient/Operations.lean`) (1.3).
- `LinearMap.BilinForm.exists_orthogonal_basis` (`Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`:
  `[Invertible 2]`, symmetric form, finite dimension) (3.2).
- `Cubic.discr`, `Cubic.discr_eq_prod_three_roots` (`Mathlib/Algebra/CubicDiscriminant.lean`:
  `P.a ≠ 0` and the roots of the mapped cubic are `{x, y, z}`) (3.4, 3.5);
  `QuadraticForm.equivalent_signType_weighted_sum_squared`
  (`Mathlib/LinearAlgebra/QuadraticForm/Real.lean`) (3.5).

### From Tau Ceti

- `MvPowerSeries.pderiv_subst` (`TauCeti/RingTheory/MvPowerSeries/Derivative.lean`): for
  `HasSubst a` with finite source variables,
  `pderiv i (subst a f) = ∑ j, subst a (pderiv j f) * pderiv i (a j)` (1.3, 3.2).

## References

- [BGM] Y. Boubakri, G.-M. Greuel, T. Markwig, *Invariants of hypersurface singularities in
  positive characteristic*, Rev. Mat. Complut. 25 (2012), 61–85; arXiv:1005.4503v3,
  https://arxiv.org/abs/1005.4503v3 (page numbers of the arXiv version).
- [Greuel] G.-M. Greuel, *Hypersurface singularities in any characteristic*,
  arXiv:2602.02042v2, https://arxiv.org/abs/2602.02042v2 (page numbers of the arXiv version).
