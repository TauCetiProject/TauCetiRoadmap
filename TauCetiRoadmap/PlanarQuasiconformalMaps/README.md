# Roadmap: Planar quasiconformal maps

**Summary.** A quasiconformal map of a plane domain is a homeomorphism that solves a Beltrami
equation `f_z̄ = μ f_z` with `|μ|` bounded away from 1: infinitesimally it carries circles to
ellipses of bounded eccentricity. This roadmap develops the theory of these maps in the plane and
on the Riemann sphere as it is used in complex analysis and holomorphic dynamics: the conformal
modulus of path families, the regularity and the calculus of complex dilatations, the solution
of the Beltrami equation on the sphere and on domains, pullbacks of Beltrami coefficients under
holomorphic and quasiregular maps, the linearized equation `∂̄v = μ`, and the theorems that allow
quasiconformal maps to be glued and extended to the boundary.

The headline theorems are these.

- **Modulus.** The modulus of the family of paths joining the two boundary circles of the
  annulus `r < |z| < R` is `2π / log(R/r)`, and the moduli of disjoint ring domains nested in a
  ring domain add up to at most its modulus (Grötzsch).
- **Regularity.** A quasiconformal map is absolutely continuous on lines, differentiable almost
  everywhere with positive Jacobian almost everywhere, and carries sets of measure zero to sets
  of measure zero.
- **Analytic and geometric definitions agree.** A homeomorphism of a plane domain is
  `K`-quasiconformal, or the conjugate of a `K`-quasiconformal map, exactly when it multiplies
  the modulus of every quadrilateral by at most `K`.
- **Uniqueness.** Two quasiconformal maps with the same Beltrami coefficient differ by a
  conformal map. In particular a quasiconformal map with coefficient zero is conformal.
- **The Beltrami equation on the sphere.** Every measurable `μ` with `‖μ‖_∞ < 1` is the
  coefficient of exactly one quasiconformal homeomorphism of the sphere fixing `0`, `1` and
  `∞`; it depends holomorphically on `μ`, and continuously on `μ` for bounded almost everywhere
  convergence. On a simply connected domain the equation has a solution mapping onto the unit
  disc.
- **Stoilow factorization.** A quasiregular map of a plane domain is a holomorphic map
  composed with a quasiconformal map. If a quasiregular self-map `g` of the sphere preserves a
  Beltrami coefficient `μ`, the solution of the Beltrami equation for `μ` conjugates `g` to a
  rational map.
- **The linearized equation.** For bounded `μ` the equation `∂̄v = μ` has exactly one continuous
  solution on the plane that vanishes at `0` and `1` and is `o(|ζ|²)` at infinity, given by an
  explicit integral, and it is the derivative at `t = 0` of the normalized solutions for
  `tμ`.
- **Gluing.** A homeomorphism that is quasiconformal off a closed set of σ-finite length is
  quasiconformal; a homeomorphism that agrees on a compact set with a quasiconformal map and is
  quasiconformal off it is quasiconformal (Rickman).
- **Boundary values.** The boundary values of a quasiconformal self-map of the upper half-plane
  are quasisymmetric, and every quasisymmetric homeomorphism of the line is such a boundary
  value (Beurling and Ahlfors).

The [TeichmullerGeometry](../TeichmullerGeometry/README.md) roadmap owns the definition of a
quasiconformal map by the Beltrami equation, the measurable Riemann mapping theorem on the plane
with its dependence on one complex parameter, and the compactness of normalized families; this
roadmap takes these as its starting point. The
[QuasiregularMaps](../QuasiregularMaps/README.md) roadmap supplies quasiregular maps in every
dimension, their planar description and the identification of continuous Sobolev maps with maps
absolutely continuous on lines. The Tau Ceti library supplies Wirtinger derivatives, weak
derivatives, Weyl's lemma for the `∂̄`-equation, the Cauchy and Beurling transforms, the Riemann
mapping theorem and Carathéodory's boundary extension. The
[QuasiconformalDeformationsOfRationalMaps](../QuasiconformalDeformationsOfRationalMaps/README.md)
roadmap applies Layers 3 to 6 to rational maps.

Layer 1 is the modulus of path families in the plane. Layer 2 is the analytic theory on plane
domains. Layer 3 moves to the sphere and to parameters. Layer 4 treats pullbacks, quasiregular
maps and invariant coefficients. Layer 5 is the linearized equation. Layer 6 is removability
and gluing. Layer 7 is the boundary behaviour.

## Conventions

- **Measure.** `dA` is Lebesgue measure on `ℂ`, Mathlib's `MeasureTheory.volume`. "Almost
  everywhere" refers to it. On the sphere `OnePoint ℂ` a set is null when its intersection with
  `ℂ` is null.
- **Domains.** A *domain* is a nonempty connected open subset of `ℂ` or of the sphere. The
  sphere is Mathlib's `OnePoint ℂ` with Tau Ceti's complex structure, with charts `z` on `ℂ`
  and `1/z` near `∞`. A *Möbius map* is the action of an element of `GL (Fin 2) ℂ`.
- **Wirtinger derivatives.** For a map `f` on an open `Ω ⊆ ℂ` with a locally square integrable
  weak derivative, `f_z` and `f_z̄` are the weak Wirtinger derivatives of TeichmullerGeometry
  §7.4, the same as those of QuasiregularMaps §2.10. The class of such continuous maps is
  written `W^{1,2}_loc(Ω)`.
- **Beltrami coefficients.** A *Beltrami coefficient* on a measurable set `E ⊆ ℂ` is a
  measurable `μ : E → ℂ` with `‖μ‖_∞ < 1`, the essential supremum of `|μ|`. Two coefficients
  that agree almost everywhere are identified (`IsBeltramiCoefficientOn` for a function on
  `ℂ` restricted to `E`). Put `K(μ) = (1 + ‖μ‖_∞)/(1 − ‖μ‖_∞)`. A Beltrami coefficient on a
  measurable subset `E` of the sphere is one on `E ∩ ℂ`: it is expressed in the coordinate `z`.
- **Quasiconformal maps.** For an open `Ω ⊆ ℂ`, a *quasiconformal map* on `Ω` is a
  quasiconformal map in the sense of TeichmullerGeometry §7.4: an injective continuous
  `f : Ω → ℂ` of class `W^{1,2}_loc(Ω)` with `f_z̄ = μ f_z` almost everywhere for a Beltrami
  coefficient `μ` on `Ω`. By invariance of domain `f(Ω)` is open and `f : Ω → f(Ω)` is a
  homeomorphism. The coefficient `μ` is determined almost everywhere (§2.1) and is written
  `μ_f`, the *complex dilatation* of `f`; `f` is *`K`-quasiconformal* when `K(μ_f) ≤ K`. Such
  maps preserve orientation. A *conformal map* is an injective holomorphic map. The Beltrami
  equation for a continuous map of class `W^{1,2}_loc(Ω)` is `SolvesBeltramiOn`, and a
  quasiconformal map with coefficient `μ` is `IsQuasiconformalOn`.
- **Quasiregular maps.** A `K`-quasiregular map on an open `Ω ⊆ ℂ` is one in the sense of
  QuasiregularMaps §§2.9 and 2.10: a continuous map of class `W^{1,2}_loc(Ω)` with
  `|f_z̄| ≤ k |f_z|` almost everywhere, `k = (K − 1)/(K + 1)`. In the library this is
  `TauCeti.IsQuasiregularOn`.
- **Paths.** A *path* is a continuous map `γ : I → ℂ` on an interval `I ⊆ ℝ`. It is *locally
  rectifiable* when it has bounded variation on every compact subinterval (Mathlib's
  `LocallyBoundedVariationOn`).
- **Homes.** `TauCeti/Analysis/Quasiconformal/Modulus/` for Layer 1,
  `TauCeti/Analysis/Quasiconformal/Planar/` for Layers 2, 4, 6 and 7,
  `TauCeti/Analysis/Quasiconformal/Sphere/` for Layer 3 and
  `TauCeti/Analysis/Quasiconformal/VectorField/` for Layer 5.

## Layer 1: the modulus of path families

### 1.1 Modulus and extremal length

For a locally rectifiable path `γ : I → ℂ` and a Borel function `ρ : ℂ → [0, ∞]`, the *line
integral* `∫_γ ρ ds` is the Lebesgue–Stieltjes integral `∫_I ρ(γ(t)) ds_γ(t)`, where `s_γ` is
the variation function of `γ` from a base point of `I` (Mathlib's `variationOnFromTo`), a
monotone function whose Stieltjes measure does not depend on the base point. For a `C¹` path it
is `∫_I ρ(γ(t)) |γ′(t)| dt`.

Let `Γ` be a set of paths. A Borel `ρ : ℂ → [0, ∞]` is *admissible* for `Γ` when
`∫_γ ρ ds ≥ 1` for every locally rectifiable `γ ∈ Γ`. The **modulus** of `Γ` is

    M(Γ) = inf { ∫ ρ² dA : ρ admissible for Γ } ∈ [0, ∞],

and its **extremal length** is `λ(Γ) = 1/M(Γ)`, with `1/0 = ∞` and `1/∞ = 0`. For paths on
`[0, 1]` the line integral, set to `∞` on a path of unbounded variation so that such a path
imposes no condition, is `lineIntegral`, and the modulus is `pathModulus`. Prove (Ahlfors,
*Lectures on Quasiconformal Mappings*, Chapter I, Sections A and D; Lehto and Virtanen,
*Quasiconformal Mappings in the Plane*, Chapter I):

- `M(∅) = 0`; `Γ₁ ⊆ Γ₂` implies `M(Γ₁) ≤ M(Γ₂)`; `M(⋃_n Γ_n) ≤ ∑_n M(Γ_n)` for countably many
  families.
- **Minorization.** If every `γ ∈ Γ₁` has a restriction to a subinterval that belongs to `Γ₂`,
  then `M(Γ₁) ≤ M(Γ₂)`.
- **Parallel rule.** If `E_n` are pairwise disjoint Borel sets and every path of `Γ_n` has its
  image in `E_n`, then `M(⋃_n Γ_n) = ∑_n M(Γ_n)`.
- **Serial rule.** If `E₁`, `E₂` are disjoint Borel sets, every path of `Γ_i` has its image in
  `E_i`, and every `γ ∈ Γ` has a restriction in `Γ₁` and a restriction in `Γ₂`, then
  `λ(Γ) ≥ λ(Γ₁) + λ(Γ₂)`.
- **Length–area bound.** If every `γ ∈ Γ` has image in a Borel set `E` and length at least
  `L > 0`, then `M(Γ) ≤ area(E)/L²`.
- **Conformal invariance.** For a conformal map `h` on an open set containing the images of
  the paths of `Γ`, `M(h ∘ Γ) = M(Γ)`. The same holds for `z ↦ h(z̄)`.
- The paths of `Γ` that are not locally rectifiable do not affect `M(Γ)`. If `Γ` contains a
  constant path then `M(Γ) = ∞`.

*Needs:* Mathlib `eVariationOn`, `LocallyBoundedVariationOn`, `variationOnFromTo`,
`StieltjesFunction`, `MeasureTheory.lintegral`,
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.

**Checks.**

- The family of paths through a fixed point `z₀` that leave `D(z₀, 1)` has modulus `0`: for
  `0 < ε < 1` the function `ρ_ε(z) = (|z − z₀| log(1/ε))⁻¹` on `ε < |z − z₀| < 1`, and `0`
  elsewhere, is admissible, with `∫ ρ_ε² dA = 2π / log(1/ε) → 0`. By scaling and countable
  subadditivity the family of all nonconstant paths through `z₀` has modulus `0`.
- A constant path has `∫_γ ρ ds = 0` for every `ρ`, so no `ρ` is admissible and the infimum
  over the empty set is `∞`.
- The modulus is not additive for families that share a carrier: for `Γ₁ = Γ₂`,
  `M(Γ₁ ∪ Γ₂) = M(Γ₁) < 2 M(Γ₁)` when `0 < M(Γ₁) < ∞`. The parallel rule needs the disjoint
  sets.

### 1.2 Rectangles, annuli and quadrilaterals

For sets `D`, `α`, `β ⊆ ℂ`, `joiningPaths D α β` is the family of paths `γ : [0, 1] → ℂ` that
join `α` to `β` through `D`: `γ` is continuous, `γ(0) ∈ α`, `γ(1) ∈ β` and `γ((0, 1)) ⊆ D`.
Prove the two model computations (Ahlfors, Chapter I, Section D, Examples 1 and 2).

- **Rectangle.** For `a, b > 0` and `R = (0, a) × (0, b)`, the family of paths in `R` that
  join the vertical sides (paths `γ : [0, 1] → closure R` with `γ((0, 1)) ⊆ R`,
  `Re γ(0) = 0`, `Re γ(1) = a`) has modulus `b/a`, and the family joining the horizontal sides
  has modulus `a/b`.
- **Annulus.** For `0 < r < R < ∞` and `A = {r < |z| < R}`, the family
  `joiningPaths A {|z| = r} {|z| = R}` of paths joining the two boundary circles through `A` has
  modulus `2π / log(R/r)` (`pathModulus_joiningPaths_annulus`), and the family of closed paths
  in `A` with winding number `±1` about `0` has modulus `log(R/r) / (2π)`.

A **quadrilateral** `Q = (D; α, β)` (`IsQuadrilateral D α β`) is a Jordan domain `D ⊆ ℂ` (a
bounded domain whose boundary is a Jordan curve, Tau Ceti's `TauCeti.IsJordanCurve`) with two
disjoint closed subarcs `α`, `β` of its boundary, neither a single point. `Γ(Q)` is the family
`joiningPaths D α β`, and `M(Q) = M(Γ(Q))`.
The *conjugate* quadrilateral `Q* = (D; α*, β*)` has for `α*`, `β*` the closures of the two
components of `∂D ∖ (α ∪ β)`. Prove (Lehto and Virtanen, Chapter I, §§2 to 4):

- **Canonical map.** For every quadrilateral `Q` there are `a, b > 0` and a homeomorphism of
  `closure D` onto `[0, a] × [0, b]`, conformal on `D`, carrying `α` and `β` to the horizontal
  sides; the ratio `a/b` is determined by `Q`, and `M(Q) = a/b`.
- **Reciprocity.** `0 < M(Q) < ∞` and `M(Q) · M(Q*) = 1`.
- **Monotonicity.** If `α ⊆ α′` and `β ⊆ β′` then `M(D; α, β) ≤ M(D; α′, β′)`.

Route for the canonical map: a Riemann map of `D` extends to a homeomorphism of closures
(Carathéodory); compose with a Möbius map onto the upper half-plane carrying the four end
points of `α`, `β` to `−1/κ, −1, 1, 1/κ` for some `0 < κ < 1`; the elliptic integral
`w ↦ ∫₀^w dt / √((1 − t²)(1 − κ² t²))` maps the half-plane conformally onto a rectangle with
those four points going to the vertices. Up to an affine map this is Tau Ceti's Schwarz–Christoffel
map onto `(−K, K) × (0, K′)`, `TauCeti.bijOn_sub_schwarzChristoffelPrimitive_div_rectangle`.

*Needs:* §1.1; Tau Ceti `TauCeti.riemannMapping`,
`TauCeti.exists_continuousOn_closedBall_bijOn_ball_of_isJordanCurve_frontier`,
`TauCeti.IsJordanCurve`, `TauCeti.bijOn_sub_schwarzChristoffelPrimitive_div_rectangle`; Mathlib
`Complex.cpow`, `intervalIntegral`.

**Checks.**

- For the square `a = b` both families of the rectangle have modulus `1`, in agreement with
  reciprocity and the symmetry of the square.
- For the rectangle, `ρ = 1/a` on `R` is admissible for the paths joining the vertical sides,
  which have length at least `a`, and gives `∫ρ² = ab/a² = b/a`; the lower bound is
  Cauchy–Schwarz on horizontal segments. With `ρ = 1/a` on all of `ℂ` the integral would be
  infinite: the extremal metric is supported on `R`.
- For the annulus the two moduli are reciprocal: `(2π/log(R/r)) · (log(R/r)/2π) = 1`. As
  `r → 0` the modulus of the joining family tends to `0`, in agreement with the first Check of
  §1.1.

### 1.3 Ring domains and Grötzsch's inequality

A **ring domain** is a domain `A ⊆ ℂ` whose complement in the sphere has exactly two connected
components. Let `Γ_A` be the family of paths in `A` joining them: paths `γ : (0, 1) → A` whose
cluster sets at `0` and at `1` lie in different components of the complement. The **modulus**
of `A` is `mod(A) = λ(Γ_A) = 1/M(Γ_A) ∈ (0, ∞]`. Prove (Ahlfors, Chapter I, Section D;
Lehto and Virtanen, Chapter I, §6; Milnor, *Dynamics in One Complex Variable: Introductory
Lectures*, Appendix B: Corollary B.4 and the remark after it for monotonicity, Corollary B.5
for Grötzsch's inequality with two rings):

- `mod{r < |z| < R} = log(R/r) / (2π)`, and `mod(A) = ∞` exactly when one of the two
  complementary components is a single point.
- **Canonical map.** A ring domain with `mod(A) = m < ∞` is mapped conformally onto
  `{1 < |w| < exp(2π m)}`, and two round annuli `{1 < |w| < R}`, `{1 < |w| < R′}` are
  conformally equivalent only if `R = R′`.
- **Monotonicity.** If `A′ ⊆ A` are ring domains and `A′` separates the complementary
  components of `A`, then `mod(A′) ≤ mod(A)`.
- **Grötzsch's inequality.** If `A₁, A₂, …` are pairwise disjoint ring domains contained in a
  ring domain `A`, each separating the complementary components of `A`, then
  `∑_n mod(A_n) ≤ mod(A)`.
- **Nested rings.** If `D ⊆ ℂ` is a bounded simply connected domain, `E ⊆ D` is compact and
  connected, and `D ∖ E` contains pairwise disjoint ring domains `A_n`, each separating `E`
  from `∂D`, with `∑_n mod(A_n) = ∞`, then `E` is a single point.
- **Extremal rings.** For `0 < r < 1` the *Grötzsch ring* `𝔻 ∖ [0, r]`, and for `P > 0` the
  *Teichmüller ring* `T(P) = ℂ ∖ ([−1, 0] ∪ [P, ∞))`, are ring domains of finite modulus. The
  map `r ↦ mod(𝔻 ∖ [0, r])` is a decreasing homeomorphism of `(0, 1)` onto `(0, ∞)`, the map
  `P ↦ mod T(P)` is an increasing homeomorphism of `(0, ∞)` onto itself, and
  `mod T(P) = 2 mod(𝔻 ∖ [0, 1/√(1 + P)])` (Bhayo and Vuorinen, §2, the identity (2.1) for
  `n = 2`; the inversion `z ↦ 1/z` carries their Grötzsch ring with parameter `s` onto
  `𝔻 ∖ [0, 1/s]`).
- **Grötzsch's extremal problem.** A ring domain contained in `𝔻` that separates `0` and `r`
  from the unit circle has modulus at most `mod(𝔻 ∖ [0, r])` (Tao, *246C notes 2*, Theorem 38).
- **Teichmüller's extremal problem.** If the bounded complementary component of a ring domain
  `A ⊆ ℂ` contains two distinct points `a`, `b` and the unbounded one contains a point `c`, then
  `mod(A) ≤ mod T(|c − a|/|b − a|)` (Bhayo and Vuorinen, Lemma 2.8, with `d = ∞`).
- **Bounds.** For `0 < r < 1`, `log(1/r) < 2π mod(𝔻 ∖ [0, r]) < log(4/r)`; hence, for `P > 0`,
  `log(1 + P) < 2π mod T(P) < log(16(1 + P))` (Kargar, Rainio and Vuorinen, (2.18), for the
  function `μ(r)`, which is `2π mod(𝔻 ∖ [0, r])` by Bhayo and Vuorinen, §4).

Route: Grötzsch's inequality is the serial rule of §1.1 applied to `Γ_A` and the families
`Γ_{A_n}`. For the canonical map, fill in the bounded complementary component and take a
Riemann map of the resulting simply connected domain to `𝔻`, sending a point of that component
to `0`; a branch of the logarithm maps the image of `A` onto a simply connected domain
invariant under `w ↦ w + 2πi`, which a Riemann map commuting with the translation carries onto
a vertical strip; the exponential returns to a round annulus.

*Needs:* §§1.1, 1.2; Tau Ceti `TauCeti.riemannMapping`; Mathlib `Complex.log`, `Complex.exp`.

**Checks.**

- `{1 < |z| < 2}` and `{2 < |z| < 4}` in `{1 < |z| < 4}`: `log 2/2π + log 2/2π = log 4/2π`,
  equality in Grötzsch's inequality.
- `{1 < |z| < 4}` and `{1 < |z| < 5}` are not conformally equivalent, although they are
  homeomorphic; the modulus is a conformal invariant and not a topological one.
- `𝔻 ∖ {0}` has modulus `∞` and is not conformally equivalent to any `{1 < |w| < R}`.
- The convention matters by a factor `2π`: with `mod = log(R/r)` Grötzsch's inequality is
  unchanged but `mod(A) = λ(Γ_A)` fails.
- `mod T(1) = 1/2`. The Möbius map `z ↦ (z − 1)/(z + 1)` preserves the upper half-plane and
  carries its boundary arcs `[−1, 0]`, `[1, ∞]` onto `[∞, −1]`, `[0, 1]`, so by reciprocity
  (after a Möbius map onto `𝔻`) the paths joining `[−1, 0]` to `[1, ∞)` in the upper half-plane
  have modulus `1`. The reflection `z ↦ z̄` preserves `T(1)`, and the parallel rule with the
  symmetric extension of the extremal metric gives `M(Γ_{T(1)}) = 2`. The identity above then gives `mod(𝔻 ∖ [0, 1/√2]) = 1/4`, and
  both values satisfy the bounds: `log 2 < π < log 32` and `log √2 < π/2 < log(4√2)`. Without
  the factor `2` in the identity, `2π mod(𝔻 ∖ [0, 1/√2])` would be `π > log(4√2)`.

### Dependencies

Layer 1 uses Mathlib's functions of bounded variation and Tau Ceti's Riemann mapping theorem
with Carathéodory's extension.

## Layer 2: the analytic theory on plane domains

### 2.1 Regularity

Let `f` be a `K`-quasiconformal map on an open `Ω ⊆ ℂ`. Prove (Ahlfors, Chapter II, Sections B
and C; Lehto and Virtanen, Chapters III and IV; Astala, Iwaniec and Martin, *Elliptic Partial
Differential Equations and Quasiconformal Mappings in the Plane*, Chapter 3; for the first item
also Tao, *246C notes 2*, Proposition 31, for the definition by quadrilaterals):

- `f` is absolutely continuous on lines in the sense of QuasiregularMaps §5.1.
- `f` is differentiable at almost every point of `Ω`, and at such points its Wirtinger
  derivatives are the weak ones.
- The Jacobian `J_f = |f_z|² − |f_z̄|²` is locally integrable, and
  `area(f(E)) = ∫_E J_f dA` for every measurable `E ⊆ Ω`.
- `f` carries null sets to null sets and measurable sets to measurable sets, and so does
  `f⁻¹`. Hence `J_f > 0` and `f_z ≠ 0` almost everywhere, and the coefficient `μ = f_z̄/f_z` in
  the Beltrami equation is determined almost everywhere.
- `|f_z|² ≤ J_f / (1 − k²)` and `‖Df‖² ≤ K J_f` almost everywhere, with
  `k = (K − 1)/(K + 1)`; hence `∫_E ‖Df‖² dA ≤ K · area(f(E))`.
- `f⁻¹ : f(Ω) → Ω` is `K`-quasiconformal (TeichmullerGeometry §7.4), and for `u` of class
  `W^{1,2}_loc(f(Ω))` the composite `u ∘ f` is of class `W^{1,2}_loc(Ω)` with the chain rule
  holding almost everywhere and `∫_E ‖D(u ∘ f)‖² dA ≤ K ∫_{f(E)} ‖Du‖² dA`.

Differentiability almost everywhere with `J_f > 0` almost everywhere, and the preservation of
null sets by `f`, are `ae_differentiableAt_det_pos_and_measure_image_null`.

Route: absolute continuity on lines is QuasiregularMaps §5.2. Differentiability almost
everywhere holds for every open map with partial derivatives almost everywhere (Gehring and
Lehto, *On the total differentiability of functions of a complex variable*). The area formula
with inequality `∫_E J_f ≤ area(f(E))` holds for every almost everywhere differentiable
homeomorphism; equality and the preservation of null sets use the `W^{1,2}` bound.

*Needs:* TeichmullerGeometry §7.4; QuasiregularMaps §§2.4, 2.10, 5.1, 5.2; Tau Ceti
`TauCeti.HasWeakFDerivOn`, `TauCeti.IsACLOn`; Mathlib
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.

**Checks.**

- `f(z) = z + a z̄`, `|a| < 1`: `J_f = 1 − |a|²`, and the image of the unit square has area
  `1 − |a|²`.
- `f(z) = z |z|^(α−1)`, `0 < α < 1`: `μ_f = ((α − 1)/(α + 1)) · z/z̄`, `K = 1/α`, and
  `f_z` is unbounded near `0`; it is square integrable there, since
  `|f_z|² ≍ |z|^(2α − 2)` is locally integrable in the plane.
- A homeomorphism of the form `(x, y) ↦ (x + c(y), y)` with `c` the Cantor function is
  differentiable almost everywhere with `μ = 0` almost everywhere and is not conformal: it is
  not absolutely continuous on lines. The Sobolev hypothesis is part of the definition.

### 2.2 The calculus of complex dilatations

Let `f` be quasiconformal on `Ω`, and `g` quasiconformal on `Ω` or on `f(Ω)` as the formula
requires. Prove (Ahlfors, Chapter I, Section C; Lehto and Virtanen, Chapter IV, §5):

- **Chain rule.** For `u` of class `W^{1,2}_loc(f(Ω))`,
  `(u ∘ f)_z = (u_w ∘ f) f_z + (u_w̄ ∘ f) \overline{f_z̄}` and
  `(u ∘ f)_z̄ = (u_w ∘ f) f_z̄ + (u_w̄ ∘ f) \overline{f_z}` almost everywhere.
- **Inverse.** `μ_{f⁻¹}(f(z)) = −(f_z / \overline{f_z}) μ_f(z)` for almost every `z`.
- **Quotient.** For `f`, `g` quasiconformal on `Ω`,

      μ_{g ∘ f⁻¹}(f(z))
        = (f_z / \overline{f_z}) · (μ_g(z) − μ_f(z)) / (1 − \overline{μ_f(z)} μ_g(z))

  for almost every `z`.
- **Conformal factors.** For `h` conformal on `f(Ω)`, `μ_{h ∘ f} = μ_f`. For `h` conformal
  with `h(Ω′) ⊆ Ω`, `μ_{f ∘ h} = (μ_f ∘ h) · \overline{h′}/h′`.
- **Dilatation of a quotient.** The smallest `K` for which `g ∘ f⁻¹` is `K`-quasiconformal
  satisfies `(K − 1)/(K + 1) = ‖(μ_g − μ_f)/(1 − \overline{μ_f} μ_g)‖_∞`. In particular
  `K(g ∘ f⁻¹) ≤ K(f) K(g)`, and `‖μ_f − μ_g‖_∞ ≤ ε` gives
  `(K − 1)/(K + 1) ≤ ε / (1 − ‖μ_f‖_∞ ‖μ_g‖_∞)`.

*Needs:* §2.1; TeichmullerGeometry §7.4.

**Checks.**

- `f(z) = z + a z̄` and `g = f`: the quotient formula gives `μ_{id} = 0`.
- `f(z) = z + a z̄`, `g = id`: `μ_{f⁻¹} ∘ f = −a`, and directly
  `f⁻¹(w) = (w − a w̄)/(1 − |a|²)` has `μ = −a`.
- `h(z) = z²` on a half-plane and `μ_f = c` constant: `μ_{f ∘ h} = c z̄/z`, of the same
  modulus and not constant; the coefficient transforms as a form of type `(−1, 1)`, not as a
  function.

### 2.3 Conformality and uniqueness

Prove:

- **Weyl's lemma.** A continuous `f` of class `W^{1,2}_loc(Ω)` with `f_z̄ = 0` almost
  everywhere is holomorphic on `Ω`. This is Tau Ceti's
  `TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`.
- A quasiconformal map with `μ_f = 0` almost everywhere is conformal, and a conformal map is
  `1`-quasiconformal.
- **Uniqueness.** If `f`, `g` are quasiconformal on `Ω` and `μ_f = μ_g` almost everywhere,
  then `g ∘ f⁻¹ : f(Ω) → g(Ω)` is conformal (`exists_conformal_comp_of_same_dilatation`).
- If `f` is quasiconformal on `Ω` and `u` is continuous of class `W^{1,2}_loc(Ω)` with
  `u_z̄ = μ_f u_z` almost everywhere, then `u ∘ f⁻¹` is holomorphic on `f(Ω)`
  (`exists_holomorphic_comp_of_solvesBeltramiOn`).

Route: a conformal map is smooth with `f_z̄ = 0`, and a quasiconformal map with `μ_f = 0` is
holomorphic by Weyl's lemma. For uniqueness, `g ∘ f⁻¹` is of class `W^{1,2}_loc` by §2.1 and has
coefficient `0` by the quotient formula of §2.2, so it is holomorphic by Weyl's lemma, and it is
injective. The last item is the same argument with the chain rule of §2.2 applied to `u ∘ f⁻¹`.

*Needs:* §§2.1, 2.2; Tau Ceti `TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`,
`TauCeti.HasWeakFDerivOn.hasWeakConjWirtingerDerivOn`.

**Checks.**

- The last item with `u` not injective: `u = f²` satisfies the same Beltrami equation as `f`
  and `u ∘ f⁻¹(w) = w²`.
- The Cantor shear of §2.1 has `u_z̄ = 0` almost everywhere pointwise and is not holomorphic;
  the equation in Weyl's lemma is the weak one.

### 2.4 The geometric definition

Let `Ω ⊆ ℂ` be a domain and `f : Ω → ℂ` continuous and injective. Prove (Ahlfors, Chapter II,
Sections A and B; Lehto and Virtanen, Chapter IV, §§1 to 3; Tao, *246C notes 2*, Definition 22,
Exercise 36 (ii) for ring domains and Proposition 27 for the last item):

- If `f` is `K`-quasiconformal, then `M(Γ)/K ≤ M(f ∘ Γ) ≤ K M(Γ)` for every family `Γ` of
  paths in `Ω`. In particular `M(Q)/K ≤ M(f(Q)) ≤ K M(Q)` for every quadrilateral
  `Q = (D; α, β)` with `closure D ⊆ Ω`, where `f(Q) = (f(D); f(α), f(β))`, and
  `mod(A)/K ≤ mod(f(A)) ≤ K mod(A)` for every ring domain `A` with closure in `Ω`.
- Conversely, if `M(f(Q)) ≤ K M(Q)` for every quadrilateral `Q` with `closure D ⊆ Ω`, then
  either `f` is `K`-quasiconformal or `z ↦ \overline{f(z)}` is. With the first item this is the
  equivalence `isQuasiconformalOn_or_conj_iff_pathModulus_le`.
- A homeomorphism that is `K`-quasiconformal on a neighbourhood of every point of `Ω` is
  `K`-quasiconformal on `Ω`.

Route for the converse: the modulus condition on small rectangles gives absolute continuity on
lines (Ahlfors, Chapter II, Section B, Theorem 2) and, at points of differentiability, the
bound on the eccentricity of the derivative; then `‖Df‖² ≤ K |J_f|` and the area formula give
local square integrability.

*Needs:* §§1.1, 1.2, 1.3, 2.1; QuasiregularMaps §5.2.

**Checks.**

- `f(x + iy) = Kx + iy` maps the rectangle `(0, a) × (0, b)` with its horizontal sides to
  `(0, Ka) × (0, b)`: the modulus `a/b` is multiplied by exactly `K`, and for the conjugate
  quadrilateral by `1/K`.
- `f(z) = z̄` preserves all moduli and is not quasiconformal in the sense of the Conventions,
  which fixes the orientation; the converse statement has two alternatives for this reason.
- `f(z) = z |z|^(α−1)` maps `{r < |z| < R}` to `{r^α < |z| < R^α}`, multiplying the modulus by
  `α = 1/K`.

### 2.5 Distortion

Prove (Ahlfors, Chapter III, Section C; Lehto and Virtanen, Chapter II, §§3 and 9; for the
constant `16`, Mori, *On an absolute constant in the theory of quasi-conformal mappings*, as
recorded in Bhayo and Vuorinen, *On Mori's theorem for quasiconformal maps in the n-space*, §1):

- **Mori's theorem.** If `f` is a `K`-quasiconformal map of `𝔻` onto `𝔻` with `f(0) = 0`,
  then `|f(z₁) − f(z₂)| ≤ 16 |z₁ − z₂|^(1/K)` for all `z₁, z₂ ∈ 𝔻`.
- **Local Hölder continuity.** A `K`-quasiconformal map on `Ω` is Hölder continuous with
  exponent `1/K` on every compact subset of `Ω`.
- **Circular distortion.** There is a function `λ : [1, ∞) → [1, ∞)` such that every
  `K`-quasiconformal map `f` of `ℂ` onto `ℂ` satisfies
  `|f(z₁) − f(z₀)| ≤ λ(K) |f(z₂) − f(z₀)|` whenever `|z₁ − z₀| = |z₂ − z₀|`.
- **Quasisymmetry.** There is, for each `K`, a homeomorphism `η_K : [0, ∞) → [0, ∞)` such
  that every `K`-quasiconformal map of `ℂ` onto `ℂ` satisfies
  `|f(z₁) − f(z₀)| ≤ η_K(|z₁ − z₀|/|z₂ − z₀|) · |f(z₂) − f(z₀)|` for all `z₀`, `z₁` and
  `z₂ ≠ z₀`.

Route: the modulus of the ring domain separating `{z₀, z₁}` from `{z₂, ∞}` is bounded above
and below by functions of `|z₁ − z₀|/|z₂ − z₀|` (the Grötzsch and Teichmüller extremal rings of
§1.3), and is changed by at most the factor `K` (§2.4).

*Needs:* §§1.3, 2.4.

**Checks.**

- `f(z) = z |z|^(1/K − 1)` is `K`-quasiconformal on `𝔻` with `|f(z) − f(0)| = |z|^(1/K)`: the
  exponent `1/K` cannot be improved.
- For `K = 1` the maps of the first item are rotations and the bound reads
  `|z₁ − z₂| ≤ 16 |z₁ − z₂|`.
- The circular distortion bound is a statement about maps of the whole plane: the Koebe
  function `z/(1 − z)²` on `𝔻` has `max/min` of `|f|` on `|z| = r` equal to
  `((1 + r)/(1 − r))²`, unbounded as `r → 1`.

### 2.6 Limits

Let `f_n` be `K`-quasiconformal maps on a domain `Ω ⊆ ℂ` converging locally uniformly on `Ω`
to `f : Ω → ℂ`. Prove (Lehto and Virtanen, Chapter II, §5 and Chapter IV, §5; Tao, *246C notes
2*, Theorem 33, for a limit that is a homeomorphism):

- `f` is either constant or a `K`-quasiconformal map on `Ω`.
- If `f` is not constant and `μ_{f_n} → μ` almost everywhere on `Ω`, then `μ_f = μ` almost
  everywhere.
- If `f` is not constant, then `f_n⁻¹ → f⁻¹` locally uniformly on `f(Ω)`: every compact
  subset of `f(Ω)` is contained in `f_n(Ω)` for all large `n`.

*Needs:* §§2.1, 2.2, 2.4; TeichmullerGeometry §7.4; Tau Ceti
`TauCeti.hasWeakConjWirtingerDerivOn_of_tendsto_setLIntegral_enorm_sub`.

**Checks.**

- `f_n(z) = z/n` on `ℂ` are conformal and converge to the constant `0`.
- Locally uniform convergence of the maps does not give convergence of the coefficients: the
  maps `f_n(x + iy) = x + iy + (2n)⁻¹ sin(n x)` have `μ_{f_n} = c/(4 + c)` with
  `c = cos(n x)`, so `|μ_{f_n}| ≤ 1/3`, and they converge uniformly to the identity, whose
  coefficient is `0`, while `μ_{f_n}` converges at almost no point. The second item has the
  convergence of the coefficients as a hypothesis.

### Dependencies

Layer 2 uses Layer 1, TeichmullerGeometry §7.4, QuasiregularMaps §§2.4, 2.10, 5.1, 5.2 and Tau
Ceti's weak Wirtinger calculus.

## Layer 3: the sphere and parameters

### 3.1 Quasiconformal maps of the sphere

Let `U` be an open subset of the sphere. A continuous injective `f : U → OnePoint ℂ` is
**`K`-quasiconformal** when its expression in every pair of the two charts of the sphere is
`K`-quasiconformal on the open subset of `ℂ` where that expression is defined; this is the
chart-invariant notion of TeichmullerGeometry §7.4 on the Riemann surface `OnePoint ℂ`. Its
complex dilatation `μ_f` is the Beltrami coefficient on `U` that is the dilatation of
`z ↦ f(z)` in the coordinate `z` of the source, on `U ∩ ℂ` minus the point `f⁻¹(∞)`. Prove:

- `μ_f` does not depend on the chart of the target, and `|μ_f|` does not depend on the chart of
  the source: in the coordinate `ζ = 1/z` the coefficient is
  `μ_f(1/ζ) · ζ²/\overline{ζ}²`.
- **Isolated points.** If `Ω ⊆ ℂ` is open, `p ∈ Ω` and `f : Ω → ℂ` is continuous and
  injective and `K`-quasiconformal on `Ω ∖ {p}`, then `f` is `K`-quasiconformal on `Ω`. Hence
  `f : U → OnePoint ℂ` is `K`-quasiconformal if and only if its restriction to
  `(U ∩ ℂ) ∖ {f⁻¹(∞)}` is a `K`-quasiconformal map into `ℂ`.
- Möbius maps are `1`-quasiconformal, and a quasiconformal homeomorphism of the sphere with
  `μ_f = 0` almost everywhere is a Möbius map.
- The statements of §§2.1, 2.2, 2.3 and 2.6 hold for maps of open subsets of the sphere, with
  "locally uniformly" referring to the uniformity of the sphere (Mathlib's
  `uniformSpaceOfCompactR1`), and with the conclusion of the first item of §2.6 reading: the
  limit is constant, or `K`-quasiconformal.

Route for isolated points: `∫ ‖Df‖² ≤ K · area(f(D ∖ {p}))` is finite on a small disc `D`, and
a continuous function of class `W^{1,2}` off a point with square integrable derivative is of
class `W^{1,2}` across the point. Route for the change of chart: the conformal factors of §2.2,
with `w ↦ 1/w` in the target, which leaves `μ_f` unchanged, and `h(ζ) = 1/ζ` in the source, for
which `\overline{h′}/h′ = ζ²/\overline{ζ}²`. Route for Möbius maps: they are conformal off one
point, so `1`-quasiconformal by §2.3 and the item on isolated points; conversely a quasiconformal
homeomorphism of the sphere with `μ_f = 0` is holomorphic off two points by §2.3, hence on the
sphere, so it is a rational function of degree one (Tau Ceti's
`TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`).

*Needs:* §§2.1, 2.2, 2.3, 2.6; TeichmullerGeometry §7.4; Tau Ceti `OnePoint.instIsManifold`,
`OnePoint.instContMDiffConstSMul`, `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`;
Mathlib `uniformSpaceOfCompactR1`.

**Checks.**

- `f(z) = 1/z` has `μ_f = 0`; computing in the coordinate `z` alone, with `f` regarded as a
  map `ℂ ∖ {0} → ℂ`, already gives `f_z̄ = 0`.
- For `μ_f = c` constant on `ℂ` the coefficient in the coordinate `ζ = 1/z` is
  `c ζ²/\overline{ζ}²`, not constant; `|μ_f|` is the same.
- The statement on isolated points assumes continuity at the point: `z ↦ 1/z` is conformal on
  `𝔻 ∖ {0}` and has no continuous extension to `0` with values in `ℂ`. With values in the
  sphere it extends, and is a Möbius map.

### 3.2 Normalized solutions

For a Beltrami coefficient `μ` on `ℂ`, let `φ_μ : OnePoint ℂ → OnePoint ℂ` be the extension
by `φ_μ(∞) = ∞` of the homeomorphism of `ℂ` given by `measurable_riemann_mapping`
(TeichmullerGeometry §7.4): the solution of `f_z̄ = μ f_z` fixing `0` and `1`. Prove (Ahlfors,
Chapter V, Section B; McMullen, *Riemann Surfaces, Dynamics and Geometry*, Theorem 5.27):

- `φ_μ` is a `K(μ)`-quasiconformal homeomorphism of the sphere fixing `0`, `1` and `∞`, with
  `μ_{φ_μ} = μ`, and it is the only one.
- **Uniqueness up to Möbius maps.** Every quasiconformal homeomorphism `g` of the sphere with
  `μ_g = μ` almost everywhere is `A ∘ φ_μ` for exactly one Möbius map `A`.
- `φ_0 = id`. For a quasiconformal homeomorphism `g` of the sphere fixing `0`, `1`, `∞`,
  `g = φ_{μ_g}`.
- **Compact support.** If `μ = 0` almost everywhere outside `D(0, R)`, then `φ_μ` is conformal
  on `{|z| > R} ∪ {∞}`, and there are unique `a ≠ 0`, `b` with
  `a φ_μ(z) + b = z + O(1/z)` as `z → ∞`.
- **Symmetry.** If `μ(z̄) = \overline{μ(z)}` almost everywhere, then
  `φ_μ(z̄) = \overline{φ_μ(z)}`, so `φ_μ` preserves the real line and the upper half-plane.
  If `μ(1/z̄) = \overline{μ(z)} · z²/z̄²` almost everywhere, then
  `φ_μ(1/z̄) = 1/\overline{φ_μ(z)}`, so `φ_μ` preserves the unit circle and `𝔻`.

*Needs:* §§2.2, 2.3, 3.1; TeichmullerGeometry §7.4.

**Checks.**

- `μ = a` constant, `|a| < 1`: `φ_μ(z) = (z + a z̄)/(1 + a)`.
- `μ = a` on `𝔻` and `0` elsewhere: `φ_μ(z) = (z + a z̄)/(1 + a)` for `|z| ≤ 1` and
  `(z + a/z)/(1 + a)` for `|z| ≥ 1`; the two formulas agree on the unit circle, where
  `z̄ = 1/z`, and the map is conformal outside the disc.
- Without the normalization uniqueness fails: `2 φ_μ` has the same coefficient.
- For real `a` the first example commutes with complex conjugation; for `a = i/2` it does not,
  and `μ(z̄) = \overline{μ(z)}` fails.

### 3.3 Solutions on domains

Prove:

- **Open sets.** For an open subset `U` of the sphere and a Beltrami coefficient `μ` on `U`,
  there is a quasiconformal `f : U → OnePoint ℂ` with `μ_f = μ`, namely the restriction of
  `φ_ν` with `ν = μ` on `U` and `0` elsewhere; and every quasiconformal `g` on `U` with
  `μ_g = μ` is `h ∘ f` for a conformal map `h` of `f(U)` onto `g(U)`.
- **The disc.** For a Beltrami coefficient `μ` on `𝔻` there is exactly one homeomorphism
  `f^μ` of the closed unit disc onto itself that is quasiconformal on `𝔻` with coefficient `μ`
  and fixes `0` and `1`. It is the restriction of `φ_ν`, where `ν = μ` on `𝔻` and
  `ν(z) = \overline{μ(1/z̄)} · z²/z̄²` for `|z| > 1`. Every quasiconformal map of `𝔻` onto `𝔻`
  with coefficient `μ` is `A ∘ f^μ` for a holomorphic automorphism `A` of `𝔻`.
- **Simply connected domains.** For a simply connected domain `U` of the sphere whose
  complement has at least two points, and a Beltrami coefficient `μ` on `U`, there is a
  quasiconformal map of `U` onto `𝔻` with coefficient `μ`, unique up to composition with an
  automorphism of `𝔻`. For `U ⊆ ℂ` this is `exists_isQuasiconformalOn_image_eq_ball`.
- **Self-maps of the plane.** A quasiconformal map of `ℂ` into `ℂ` is onto `ℂ` (Tao, *246C
  notes 2*, Proposition 37).

Route: on open sets, `φ_ν` restricted to `U` has coefficient `μ` (§3.2) and the comparison with
`g` is the uniqueness of §2.3. On the disc, `ν` satisfies the second symmetry condition of §3.2,
so `φ_ν` preserves `𝔻` and the unit circle; uniqueness is §2.3 with the classification of the
automorphisms of `𝔻`. On a simply connected domain, compose the solution on `U` with a Riemann
map of its image, which is simply connected with at least two points in its complement.

*Needs:* §§2.3, 3.1, 3.2; Tau Ceti `TauCeti.riemannMapping`,
`TauCeti.exists_forall_unitDisc_eq_unitDiscStandardAutomorphismEquiv`.

**Checks.**

- `μ = 0` on `𝔻`: `f^μ = id`.
- On `U = ℂ`, whose complement in the sphere is one point, there is no quasiconformal map
  onto `𝔻`: its inverse composed with `φ_μ` would be a quasiconformal map of the disc onto the
  plane, and `𝔻` and `ℂ` are not quasiconformally equivalent by the last item.
- `μ = a` on `𝔻`: the map `(z + a z̄)/(1 + a)` has the right coefficient on `𝔻` and maps `𝔻`
  onto an ellipse, not onto `𝔻`; `f^μ` is its composite with a Riemann map of the ellipse.

### 3.4 Dependence on parameters

Let `k < 1`. Prove (Ahlfors, Chapter V, Section C; Ahlfors and Bers, *Riemann's mapping theorem
for variable metrics*, Theorems 10 and 11):

- **Continuity.** If `μ_n`, `μ` are Beltrami coefficients on `ℂ` with `‖μ_n‖_∞ ≤ k` and
  `μ_n → μ` almost everywhere, then `φ_{μ_n} → φ_μ` uniformly on the sphere, that is uniformly
  in the chordal distance `Complex.chordalDist` on `ℂ`
  (`tendsto_chordalDist_normalized_solution`).
- **Lipschitz dependence.** For each `R` there is `C = C(k, R)` with
  `|φ_μ(z) − φ_ν(z)| ≤ C ‖μ − ν‖_∞` for `|z| ≤ R` and `‖μ‖_∞, ‖ν‖_∞ ≤ k`.
- **Holomorphic dependence.** Let `T` be an open subset of `ℂⁿ` and `t ↦ μ_t` a map from `T`
  to `L^∞(ℂ)` with `‖μ_t‖_∞ ≤ k` that is holomorphic as a map into the Banach space `L^∞(ℂ)`.
  Then for each `z ∈ ℂ` the function `t ↦ φ_{μ_t}(z)` is holomorphic on `T`, and
  `(t, z) ↦ φ_{μ_t}(z)` is continuous on `T × ℂ`
  (`differentiableOn_and_continuousOn_normalized_solution`).
- For a fixed Beltrami coefficient `μ` and `r < 1`, the family `t ↦ tμ` on the open set
  `{t ∈ ℂ : |t| ‖μ‖_∞ < r}` is of this kind with `k = r`. Hence `t ↦ φ_{tμ}(z)` is holomorphic
  on `{t : |t| ‖μ‖_∞ < 1}`.

Route: the case `n = 1` of holomorphic dependence is TeichmullerGeometry §7.4; several
parameters follow from one by Hartogs' theorem on separate analyticity, or by Osgood's lemma
from the joint continuity. Continuity follows from the compactness of normalized
`K`-quasiconformal maps (TeichmullerGeometry §7.4), the convergence of coefficients (§2.6) and
uniqueness (§3.2).

*Needs:* §§2.6, 3.1, 3.2; TeichmullerGeometry §7.4; Tau Ceti `Complex.chordalDist`; Mathlib
`DifferentiableOn`, `MeasureTheory.Lp`.

**Checks.**

- `μ_t = t` constant: `φ_{μ_t}(z) = (z + t z̄)/(1 + t)` is holomorphic in `t` for `|t| < 1`
  and not holomorphic in `z`.
- `μ_t = t̄` constant is not a holomorphic family, and `φ_{μ_t}(z) = (z + t̄ z̄)/(1 + t̄)` is
  not holomorphic in `t`.
- Almost everywhere convergence without a uniform bound `k < 1` does not suffice: for
  `μ_n = 1 − 1/n` the maps `φ_{μ_n}(x + iy) = x + iy/(2n − 1)` converge to a map that is not
  injective.

### Dependencies

Layer 3 uses Layer 2 and TeichmullerGeometry §7.4.

## Layer 4: pullbacks and quasiregular maps

### 4.1 Pullback of Beltrami coefficients

Let `U`, `V` be open subsets of `ℂ` and `g : U → V` a map that is either quasiconformal, or
holomorphic and not constant on any component of `U`, or more generally quasiregular and not
constant on any component (§4.2). For a Beltrami coefficient `μ` on `V` define the **pullback**

    (g^*μ)(z) = (g_z̄(z) + μ(g(z)) \overline{g_z(z)}) / (g_z(z) + μ(g(z)) \overline{g_z̄(z)})

at the points where `g` is differentiable with positive Jacobian, and `0` elsewhere. Prove
(Branner and Fagella, *Quasiconformal Surgery in Holomorphic Dynamics*, Chapter 1):

- `g⁻¹(N)` is null for every null `N ⊆ V`, so `g^*μ` depends only on the class of `μ`; it is
  measurable, and `K(g^*μ) ≤ K(g) K(μ)`. Pointwise,
  `|g^*μ(z)| ≤ (|μ_g(z)| + |μ(g(z))|) / (1 + |μ_g(z)| |μ(g(z))|)`.
- For holomorphic `g`, `(g^*μ)(z) = μ(g(z)) · \overline{g′(z)}/g′(z)` where `g′(z) ≠ 0`, and
  `|g^*μ| = |μ| ∘ g` almost everywhere.
- `g^*0 = μ_g`, and `μ_{f ∘ g} = g^*μ_f` almost everywhere for `f` quasiconformal on `V`, or
  quasiregular on `V` and not constant on any component of `V` (the complex dilatation of §4.2).
- **Functoriality.** `(g ∘ h)^*μ = h^*(g^*μ)` and `id^*μ = μ`.
- For a quasiconformal map `f` of `U` onto `V` the **pushforward** `f_*μ = (f⁻¹)^*μ` satisfies
  `f_*(f^*ν) = ν`, `f^*(f_*μ) = μ` and `f_*μ_f = 0`.
- **The sphere.** For open subsets `U`, `V` of the sphere and `g : U → V` quasiconformal, or
  holomorphic or quasiregular (§4.2) and nowhere locally constant, `g^*μ` is defined by the same
  formula in the coordinate `z` on `(U ∩ ℂ) ∖ g⁻¹(∞)`. For a Möbius map `A`, `A^*` is the change
  of coordinates of §3.1, and the properties above hold.

Route for quasiregular `f`: by the chain rule `(f ∘ g)_z̄ / (f ∘ g)_z = g^*μ_f` at almost every
`z` at which `g` is differentiable with `J_g > 0` and `f` is differentiable at `g(z)` with
`f_w ≠ 0`; the remaining points form a null set, because `g⁻¹` of a null set is null and
`J_f > 0` almost everywhere (§4.2).

*Needs:* §§2.1, 2.2, 3.1, 4.2; Mathlib `AnalyticAt.eventually_constant_or_nhds_le_map_nhds`.

**Checks.**

- `g(z) = z²`, `μ = c` constant: `g^*μ = c z̄/z`, with `|g^*μ| = |c|`.
- `g(z) = z + a z̄`, `μ = 0`: `g^*0 = a = μ_g`.
- `g(z) = 2z`: `g^*μ = μ(2z)`; the derivative factor is `1` because `g′` is real and
  positive. For `g(z) = iz`, `g^*μ(z) = −μ(iz)`: the factor `\overline{g′}/g′ = −1` is not
  trivial for a rotation by a quarter turn.
- A constant map has no pullback in this sense: the preimage of a null set containing the
  value is everything. The hypothesis "not constant on any component" is needed.

### 4.2 Quasiregular maps and Stoilow factorization

Let `Ω ⊆ ℂ` be open and `g` a `K`-quasiregular map on `Ω`. Its **complex dilatation** is
`μ_g = g_z̄/g_z` where `g_z ≠ 0` and `0` where `g_z = 0`, a Beltrami coefficient on `Ω` with
`K(μ_g) ≤ K`. Prove (Lehto and Virtanen, Chapter VI, §2; Astala, Iwaniec and Martin, Chapter
5, §5.5):

- **Stoilow factorization.** There are a `K`-quasiconformal map `φ` on `Ω` with
  `μ_φ = μ_g` and a holomorphic `h : φ(Ω) → ℂ` with `g = h ∘ φ`. If `g = h₁ ∘ φ₁` is another
  such factorization with `φ₁` quasiconformal and `h₁` holomorphic and nowhere locally
  constant, then `φ₁ ∘ φ⁻¹` is conformal. The existence is
  `exists_quasiconformal_holomorphic_factorization`, which states `μ_φ = μ_g` as the Beltrami
  equation `g_z̄ = μ_φ g_z` almost everywhere.
- A quasiregular map that is constant on no component of `Ω` is open and has discrete fibres;
  it is differentiable almost everywhere with `J_g > 0` almost everywhere; images and
  preimages of null sets are null.
- An injective `K`-quasiregular map is `K`-quasiconformal.
- **Composition.** If `g` is `K`-quasiregular on `Ω`, `g(Ω) ⊆ Ω′` and `g′` is
  `K′`-quasiregular on `Ω′`, then `g′ ∘ g` is `K K′`-quasiregular. In particular `f ∘ g` and
  `g ∘ f` are quasiregular for `f` quasiconformal and `g` holomorphic.
- **The sphere.** A continuous map `g : U → OnePoint ℂ` on an open subset of the sphere is
  `K`-quasiregular when its expressions in the charts are. Then `g = h ∘ φ` with `φ`
  `K`-quasiconformal on `U` and `h : φ(U) → OnePoint ℂ` holomorphic; for `U` the whole sphere,
  `φ` can be taken to be `φ_{μ_g}` and `h` is then a rational map.

Route for the factorization: let `φ` be a quasiconformal map on `Ω` with `μ_φ = μ_g` (§3.3).
By §2.1 the composite `h = g ∘ φ⁻¹` is of class `W^{1,2}_loc`, and by the chain rule
`h_w̄ = 0` almost everywhere; by Weyl's lemma (§2.3) `h` is holomorphic. The other statements
follow from the corresponding properties of holomorphic maps and of `φ`.

*Needs:* §§2.1, 2.2, 2.3, 3.1, 3.3; QuasiregularMaps §§2.9, 2.10; Tau Ceti
`TauCeti.IsQuasiregularOn`.

**Checks.**

- `g(z) = (z + a z̄)²`: `φ(z) = z + a z̄`, `h(w) = w²`. At `z = 0` the derivative of `g`
  vanishes and `μ_g(0)` is set to `0`; a single point does not affect the class of `μ_g`.
- `g(z) = z̄²` is not quasiregular: `g_z = 0` and `g_z̄ ≠ 0` off the origin.
- A quasiregular map need not be a local homeomorphism (the first example at `0`), and a
  factorization with `h` constant is not unique: every `φ` works.

### 4.3 Invariant coefficients and conjugation to holomorphic maps

Prove (Branner and Fagella, Chapters 1 and 5; Shishikura, *On the quasiconformal surgery of
rational functions*, §3, Lemma 1, p. 7, the fundamental lemma of quasiconformal surgery, which
combines the conjugation with an invariant coefficient built from bounded visits):

- **Integration of a pulled-back coefficient.** Let `g : U → V` be quasiregular and nowhere
  locally constant between open subsets of the sphere, `μ` a Beltrami coefficient on `V`, and
  `f`, `f̃` quasiconformal maps on `V`, `U` with `μ_f = μ` and `μ_{f̃} = g^*μ`. Then
  `f ∘ g ∘ f̃⁻¹ : f̃(U) → f(V)` is holomorphic.
- **Conjugation.** Let `g` be a quasiregular map of the sphere to itself, not constant, and
  `μ` a Beltrami coefficient on the sphere with `g^*μ = μ` almost everywhere. Then
  `φ_μ ∘ g ∘ φ_μ⁻¹` is a rational map. Its degree is the number of preimages under `g` of
  every point outside a finite set.
- **Bounded visits.** Let `g` be a `K`-quasiregular map of the sphere to itself, not constant,
  and `A` a measurable set with `μ_g = 0` almost everywhere outside `A`. Suppose there is `N`
  such that for almost every `z` the orbit `z, g(z), g^[2](z), …` meets `A` at most `N` times.
  Then `μ(z) = lim_n μ_{g^[n]}(z)` exists for almost every `z`, the sequence being eventually
  constant; `μ` is a Beltrami coefficient with `K(μ) ≤ K^N`; `g^*μ = μ`; and `μ = 0` almost
  everywhere on the set of points whose orbit never meets `A`.
- **Uniformly quasiregular iterates.** Under the hypotheses of the previous item every iterate
  `g^[n]` is `K^N`-quasiregular.

Route for bounded visits: `μ_{g^[n+1]} = (g^[n])^*μ_g` by §4.1, which equals `μ_{g^[n]}` at
`z` when `g^[n](z) ∉ A`; and the pointwise bound of §4.1 multiplies the local dilatation by at
most `K` at each visit to `A`.

*Needs:* §§2.3, 3.2, 3.3, 4.1, 4.2; Tau Ceti
`TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`.

**Checks.**

- `g(z) = z²` and `μ = 0`: `g^*0 = 0` and the conjugate is `g` itself.
- `g(z) = z²` and `μ(z) = c z/z̄` with `−1 < c < 1`:
  `g^*μ(z) = c (z²/z̄²)(z̄/z) = c z/z̄ = μ(z)`, so `μ` is invariant. Here
  `φ_μ(z) = z |z|^(α − 1)` with `α = (1 + c)/(1 − c)`, and `φ_μ ∘ g ∘ φ_μ⁻¹ = g`.
- `g(z) = z²` and `μ(z) = c z̄/z`: `g^*μ(z) = c (z̄²/z²)(z̄/z) = c z̄³/z³ ≠ μ` for `c ≠ 0`.
- For `g` quasiconformal with `μ_g = a ≠ 0` constant and `A` the whole sphere, every orbit
  meets `A` infinitely often and the hypothesis fails; the iterates of `z ↦ z + a z̄` are
  quasiconformal with dilatation tending to infinity when `a` is real.

### Dependencies

Layer 4 uses Layers 2 and 3 and QuasiregularMaps §§2.9, 2.10.

## Layer 5: the linearized Beltrami equation

### 5.1 The normalized solution of `∂̄v = μ`

For `μ ∈ L^∞(ℂ)` and `ζ ∈ ℂ` define

    v_μ(ζ) = −(1/π) ∫_ℂ μ(z) · ζ(ζ − 1) / (z (z − 1)(z − ζ)) dA(z).

This is `qcVectorField μ ζ`. The kernel is `1/(z − ζ) + (ζ − 1)/z − ζ/(z − 1)`. Prove
(Ahlfors, Chapter V, Section C; McMullen, Theorem 5.28):

- The integral converges absolutely for every `ζ`: the kernel is `O(|z|⁻³)` at infinity and
  has integrable singularities at `0`, `1` and `ζ`. The map `μ ↦ v_μ(ζ)` is complex linear,
  `v_μ(0) = v_μ(1) = 0`, and `|v_μ(ζ)| ≤ C ‖μ‖_∞ (1 + |ζ| log(2 + |ζ|))` with an absolute
  constant `C`.
- **Modulus of continuity.** For each `R` there is `C_R` with
  `|v_μ(ζ₁) − v_μ(ζ₂)| ≤ C_R ‖μ‖_∞ |ζ₁ − ζ₂| (1 + log(1/|ζ₁ − ζ₂|))` for `|ζ₁|, |ζ₂| ≤ R`
  and `0 < |ζ₁ − ζ₂| ≤ 1`.
- **The equation.** `v_μ` has a weak derivative that is locally in `L^p` for every `p < ∞`,
  and `∂̄v_μ = μ` weakly on `ℂ` (Tau Ceti's `TauCeti.HasWeakConjWirtingerDerivOn`). For `μ`
  with compact support, `v_μ(ζ) = Tμ(ζ) + (ζ − 1) Tμ(0) − ζ Tμ(1)` with `T` the Cauchy
  transform `TauCeti.cauchyTransform`. The continuity of `v_μ` and the equation are
  `qcVectorField_continuous_and_hasWeakConjWirtingerDerivOn`.
- **Uniqueness.** If `v : ℂ → ℂ` is continuous, `∂̄v = μ` weakly, and
  `v(ζ) = O(|ζ|²)` as `ζ → ∞`, then `v − v_μ` is a polynomial of degree at most 2. If moreover
  `v(ζ) = o(|ζ|²)` and `v(0) = v(1) = 0`, then `v = v_μ` (`eq_qcVectorField`).
- **Holomorphy.** `v_μ` is holomorphic on every open set on which `μ = 0` almost everywhere.
- **Conformal change of variable.** Let `h : Ω′ → Ω` be a conformal map between open subsets
  of `ℂ`, and `v : Ω → ℂ` continuous with a weak derivative locally in `L²` and `∂̄v = ν`
  weakly on `Ω` for some `ν ∈ L^∞_loc(Ω)`. Then `∂̄(v ∘ h) = (ν ∘ h) · \overline{h′}` weakly on
  `Ω′`, and `∂̄((v ∘ h)/h′) = (ν ∘ h) · \overline{h′}/h′`: the vector field `v ∂/∂z` and the
  coefficient `ν` transform by `h` as in §4.1.
- **Inversion.** The function `w ↦ −w² v_μ(1/w)`, the coefficient of the vector field
  `v_μ ∂/∂ζ` in the coordinate `w = 1/ζ`, extends continuously by `0` to `w = 0`, and the
  extension is `v_ν` for `ν(w) = μ(1/w) w²/\overline{w}²`, the coefficient `μ` in the
  coordinate `w` (§3.1).

A continuous `v : ℂ → ℂ` with `∂̄v ∈ L^∞` weakly and `v(ζ) = O(|ζ|²)` is called a
**quasiconformal vector field** on the sphere; `v_μ` is the one vanishing at `0`, `1` and `∞`.
This section uses no solution of the Beltrami equation: `v_μ` is an explicit integral, and the
change of variable is the substitution `z = h(w)` with Jacobian `|h′(w)|²` in the integrals
against test functions.

*Needs:* Tau Ceti `TauCeti.cauchyTransform`, `TauCeti.HasWeakConjWirtingerDerivOn`,
`TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`, `TauCeti.beurlingLp`; Mathlib
`MeasureTheory.integral`, `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`,
`Differentiable.exists_eq_polynomial_eval_of_isBigO_pow`.

**Checks.**

- The kernel identity at `ζ = 0`: `1/z − 1/z = 0`; at `ζ = 1`: `1/(z − 1) − 1/(z − 1) = 0`.
- `μ = 1` on `𝔻` and `0` elsewhere: `Tμ(ζ) = ζ̄` for `|ζ| ≤ 1` and `1/ζ` for `|ζ| ≥ 1`, so
  `v_μ(ζ) = ζ̄ − ζ` on the closed disc and `1/ζ − ζ` outside it. It vanishes at `0` and `1`,
  is continuous across the circle, holomorphic outside the disc, and `O(|ζ|)` at infinity.
- `μ(z) = z/z̄` on `ℂ`: `v_μ(ζ) = ζ log|ζ|²`. It satisfies `∂̄v = ζ/ζ̄`, vanishes at `0` and
  `1`, and is `o(|ζ|²)`. It is not Lipschitz at `0` and not `O(|ζ|)` at infinity: the
  logarithms in the two estimates are needed.
- Without a growth condition uniqueness fails by any entire function; with `O(|ζ|²)` the
  ambiguity is the three-dimensional space of holomorphic vector fields on the sphere.

### 5.2 The first variation of the normalized solution

Prove (Ahlfors, Chapter V, Section C; McMullen, §5.9): for `μ ∈ L^∞(ℂ)` and every `R`,

    sup_{|ζ| ≤ R} |φ_{tμ}(ζ) − ζ − t v_μ(ζ)| = O(|t|²)   as t → 0 in ℂ.

In particular `∂/∂t φ_{tμ}(ζ)` at `t = 0` is `v_μ(ζ)` (`hasDerivAt_normalized_solution`). More
generally, if `t ↦ μ_t` is a holomorphic map from a neighbourhood of `0` in `ℂ` to `L^∞(ℂ)` with
`μ_0 = 0` and derivative `ν` at `0`, then `∂/∂t φ_{μ_t}(ζ)` at `t = 0` is `v_ν(ζ)`.

Route: for `μ` with compact support, `φ_{tμ}` normalized by `z + O(1/z)` is
`z + T(tμ + tμ S(tμ) + ⋯)` with `S` the Beurling transform, so its derivative at `t = 0` is
`Tμ`; renormalizing at `0` and `1` gives `v_μ`. The general case follows by writing `μ` as a
sum of a coefficient supported in the disc and one supported outside it, and using the
inversion `w = 1/ζ` and the composition of solutions. The error term `O(|t|²)` follows from the
holomorphy of `t ↦ φ_{tμ}(ζ)` (§3.4), a bound on `|φ_{tμ}(ζ)|` uniform for `|ζ| ≤ R` and
`|t| ≤ 1/(2‖μ‖_∞)`, and Cauchy's estimates.

*Needs:* §§3.2, 3.4, 5.1; TeichmullerGeometry §7.4; Tau Ceti `TauCeti.cauchyTransform`,
`TauCeti.beurlingL2`.

**Checks.**

- `μ = 1` on `𝔻`: by the Check of §3.2 with `a = t`,
  `φ_{tμ}(ζ) = (ζ + t ζ̄)/(1 + t) = ζ + t(ζ̄ − ζ) + O(t²)` on the disc and
  `(ζ + t/ζ)/(1 + t) = ζ + t(1/ζ − ζ) + O(t²)` outside it, in agreement with the Check of §5.1.
- `μ = 1` on `ℂ`: `φ_{tμ}(ζ) = (ζ + t ζ̄)/(1 + t)`, so the derivative is `ζ̄ − ζ`, which is
  `v_μ` for the constant coefficient `1`: it vanishes at `0` and `1`, has `∂̄v = 1` and is
  `O(|ζ|)`.
- The derivative in `t̄` vanishes: `t ↦ φ_{tμ}(ζ)` is holomorphic. For the real one-parameter
  family `s ↦ φ_{sμ}`, `s ∈ ℝ`, the derivative is still `v_μ`.

### Dependencies

Layer 5 uses Layer 3, TeichmullerGeometry §7.4 and Tau Ceti's Cauchy and Beurling transforms.

## Layer 6: removability and gluing

### 6.1 Removable sets

Prove (Lehto and Virtanen, Chapter V, §3; Tao, *246C notes 2*, Theorem 34, proves the case of a
finite union of real-analytic arcs):

- **Sets of σ-finite length.** Let `Ω ⊆ ℂ` be open and `E ⊆ Ω` closed in `Ω` and a countable
  union of sets of finite one-dimensional Hausdorff measure (Mathlib's
  `MeasureTheory.Measure.hausdorffMeasure 1`). If `f : Ω → ℂ` is continuous and injective and
  `K`-quasiconformal on `Ω ∖ E`, then `f` is `K`-quasiconformal on `Ω`, with the same complex
  dilatation (`isQuasiconformalOn_of_isQuasiconformalOn_diff`).
- In particular points, line segments, circles and rectifiable arcs are removable, and a
  homeomorphism of a domain that is conformal off such a set is conformal.
- **Quasiregular maps.** With `Ω` and `E` as in the first item, let `g : Ω → ℂ` be continuous
  and `K`-quasiregular on `Ω ∖ E`, with `∫_{C ∖ E} ‖Dg‖² dA < ∞` for every compact `C ⊆ Ω`.
  Then `g` is `K`-quasiregular on `Ω`.
- **Reflection.** Let `f` be a `K`-quasiconformal map of the upper half-plane `ℍ` into itself
  that extends continuously to `ℍ ∪ I` for an open interval `I ⊆ ℝ`, with `f(I) ⊆ ℝ` and the
  extension injective. Then `F(z) = f(z)` on `ℍ ∪ I` and `F(z) = \overline{f(z̄)}` below is
  `K`-quasiconformal on the union of `ℍ`, `I` and the lower half-plane, with
  `μ_F(z̄) = \overline{μ_f(z)}`.

Route for the first item: `E` has measure zero, almost every horizontal and vertical line
meets `E` in a countable set, and a continuous function on an interval that is absolutely
continuous on the components of the complement of a countable closed set, with integrable
derivative, is absolutely continuous; so `f` is absolutely continuous on lines, and the bound
`‖Df‖² ≤ K J_f` holds almost everywhere.

*Needs:* §§2.1, 2.4; QuasiregularMaps §§5.1, 5.2; Mathlib
`MeasureTheory.Measure.hausdorffMeasure`.

**Checks.**

- The Cantor shear of §2.1 is conformal off `ℝ × C`, the points whose ordinate lies in the
  Cantor set `C`, a closed set of measure zero that is not of σ-finite length, and is not
  conformal: measure zero is not enough.
- `f(x + iy) = x + iy` for `y ≥ 0` and `x + 2iy` for `y < 0` is a homeomorphism of `ℂ` that is
  conformal above the real line and `2`-quasiconformal below it, with `μ_f = −1/3` there; by
  the first item it is `2`-quasiconformal on `ℂ`.

### 6.2 Rickman's lemma

Prove (Douady and Hubbard, *On the dynamics of polynomial-like mappings*, §I.5, Lemma 2,
p. 303): let `U ⊆ ℂ` be open, `C ⊆ U` compact, and `φ`, `Φ : U → ℂ` continuous and injective.
Suppose `φ` is quasiconformal on `U`, `Φ` is quasiconformal on `U ∖ C`, and `Φ = φ` on `C`.
Then `Φ` is quasiconformal on `U`, and `Φ_z = φ_z`, `Φ_z̄ = φ_z̄` almost everywhere on `C`. In
particular `μ_Φ = μ_φ` almost everywhere on `C`, and
`K(Φ) ≤ max(K(φ), K(Φ|_{U ∖ C}))` (`isQuasiconformalOn_piecewise_of_eqOn_compact`).

Route: reduce to bounded images. The real and imaginary parts `u` of `Φ − φ` are continuous,
vanish on `C` and are of class `W^{1,2}_loc` off `C`; the truncations `η_n ∘ u`, with `η_n` a
smooth function vanishing near `0` and equal to `x ∓ 1/n` for `±x > 2/n`, vanish near `C`, are
of class `W^{1,2}` and form a Cauchy sequence, whose limit is `u` with `Du = 0` almost
everywhere on `C`.

*Needs:* §§2.1, 2.3; Tau Ceti `TauCeti.HasWeakFDerivOn`.

**Checks.**

- `C` of measure zero: the conclusion on derivatives is empty and the statement is a
  removability theorem for compact sets on which the map is known to agree with a
  quasiconformal map. For `C = [0, 1] × C₀` with `C₀` the Cantor set, the points of abscissa
  in `[0, 1]` and ordinate in `C₀`, the Cantor shear `Φ` and `φ = id` do not agree on `C`, and
  the lemma does not apply.
- `C = closure 𝔻`, `φ = id`, `Φ = id` on `C` and `Φ(z) = z |z|^(α − 1)` outside: `Φ` is
  quasiconformal on `ℂ`, with `μ_Φ = 0` on the disc.

### 6.3 Interpolation on annuli

Prove (Branner and Fagella, Chapter 2):

- **Round annuli.** Let `0 < r₁ < r₂` and `0 < s₁ < s₂`, and for `j = 1, 2` let
  `a_j : ℝ → ℝ` be `C¹` with `a_j′ > 0` and `a_j(θ + 2π) = a_j(θ) + 2π`. Then

      H(exp(x + iθ)) = exp( L(x) + i ((1 − τ(x)) a₁(θ) + τ(x) a₂(θ)) ),

  with `τ(x) = (x − log r₁)/(log r₂ − log r₁)` and
  `L(x) = (1 − τ(x)) log s₁ + τ(x) log s₂`, is a homeomorphism of
  `{r₁ ≤ |z| ≤ r₂}` onto `{s₁ ≤ |w| ≤ s₂}` that is a `C¹` diffeomorphism and a quasiconformal
  map on the open annulus and restricts to `r_j exp(iθ) ↦ s_j exp(i a_j(θ))` on the boundary
  circles.
- **Radial extension.** For `a : ℝ → ℝ` of class `C¹` with `a′ > 0` and
  `a(θ + 2π) = a(θ) + 2π`, the map `r exp(iθ) ↦ r exp(i a(θ))` is a quasiconformal
  homeomorphism of `ℂ ∖ {0}`, of maximal dilatation `max(sup a′, sup 1/a′)`, preserving every
  circle about `0`; with `0 ↦ 0` and `∞ ↦ ∞` it is a quasiconformal homeomorphism of the
  sphere.
- **`C¹` diffeomorphisms.** An orientation-preserving `C¹` diffeomorphism between open subsets
  of `ℂ` is quasiconformal on every relatively compact open subset of its domain, and on its
  whole domain when `|f_z̄| ≤ k |f_z|` there for some `k < 1`.
- **Analytic boundaries.** Let `A`, `A′` be ring domains each bounded by two disjoint
  real-analytic Jordan curves, and `ψ₀ : ∂A → ∂A′` a homeomorphism that is a real-analytic
  diffeomorphism on each curve, carries the outer curve to the outer curve, and preserves the
  boundary orientation. Then `ψ₀` extends to a homeomorphism `closure A → closure A′` that is
  quasiconformal on `A`.

Route for `C¹` diffeomorphisms: the bound `|f_z̄| ≤ k |f_z|` makes `f` quasiregular (Tau Ceti's
`TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le`), and an injective quasiregular
map is quasiconformal (§4.2); on a relatively compact open subset the continuity of the
derivative gives such a bound. Route for analytic boundaries: the conformal map of `A` onto a
round annulus (§1.3) extends to a real-analytic diffeomorphism of the closures by the Schwarz
reflection principle across the analytic curves (Tau Ceti's charted reflection
`TauCeti.exists_differentiableOn_eqOn_chartedReflection_of_symmetric`); in the round model the
boundary maps are of the form required by the first item.

*Needs:* §§1.3, 2.1, 4.2; QuasiregularMaps §2.7; Tau Ceti's Schwarz reflection principle
(`TauCeti/Analysis/Complex/Conformal/Reflection/Principle.lean`),
`TauCeti.exists_differentiableOn_eqOn_chartedReflection_of_symmetric`,
`TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le`.

**Checks.**

- `a₁ = a₂ = id`, `s_j = r_j`: `H = id`.
- `a₁ = id`, `a₂(θ) = θ + 2π`: both boundary maps are the identity and `H` is a full Dehn
  twist, `H(r e^{iθ}) = r e^{i(θ + 2π τ)}`; it is quasiconformal and not homotopic to the
  identity relative to the boundary. The extension is not unique.
- With `a₂′` vanishing at a point the map `H` is still a homeomorphism but its dilatation is
  unbounded near the outer circle; the hypothesis `a_j′ > 0` is used.

### Dependencies

Layer 6 uses Layers 1, 2 and 4, QuasiregularMaps §§2.7, 5.1, 5.2 and Tau Ceti's reflection
principles.

## Layer 7: boundary behaviour

### 7.1 Extension to the boundary

Prove (Ahlfors, Chapter IV, Section A; Lehto and Virtanen, Chapter I, §8 and Chapter II, §8):

- A quasiconformal map of `𝔻` onto `𝔻` extends to a homeomorphism of the closed disc, and by
  `F(1/z̄) = 1/\overline{F(z)}` to a quasiconformal homeomorphism of the sphere with the same
  maximal dilatation.
- A quasiconformal map of a Jordan domain onto a Jordan domain extends to a homeomorphism of
  the closures.
- A quasiconformal map of `ℍ` onto `ℍ` extends to a homeomorphism of `ℍ ∪ ℝ ∪ {∞}`.

Route: by §3.3 the map is `A ∘ f^μ` with `f^μ` the restriction of a homeomorphism of the
sphere; for Jordan domains compose with Riemann maps and use Carathéodory's theorem.

*Needs:* §3.3; Tau Ceti
`TauCeti.exists_continuousOn_closedBall_bijOn_ball_of_isJordanCurve_frontier`.

**Checks.**

- The statement fails for homeomorphisms that are not quasiconformal: `z ↦ z exp(i/(1 − |z|))`
  is a diffeomorphism of `𝔻` with no continuous extension to any boundary point.
- A conformal map of `𝔻` onto a slit disc does not extend injectively; the target is not a
  Jordan domain.

### 7.2 Quasisymmetric maps and the Beurling–Ahlfors extension

An increasing homeomorphism `h : ℝ → ℝ` is **`M`-quasisymmetric**, `M ≥ 1`, when

    1/M ≤ (h(x + t) − h(x)) / (h(x) − h(x − t)) ≤ M     for all x ∈ ℝ and t > 0.

This is `IsQuasisymmetric M h`. Prove (Ahlfors, Chapter IV, Sections A and B; Beurling and
Ahlfors, *The boundary correspondence under quasiconformal mappings*):

- **Boundary values.** There is a function `M(K)`, with `M(K) → 1` as `K → 1`, such that the
  boundary values on `ℝ` of every `K`-quasiconformal map of `ℍ` onto `ℍ` fixing `∞` are
  `M(K)`-quasisymmetric (`exists_isQuasisymmetric_boundary_values`).
- **Extension.** For an `M`-quasisymmetric `h` the map `F = beurlingAhlfors h`,

      F(x + iy) = ½ ∫₀¹ (h(x + ty) + h(x − ty)) dt + i ∫₀¹ (h(x + ty) − h(x − ty)) dt,

  is a `C¹` diffeomorphism of `ℍ` onto `ℍ`, is `K`-quasiconformal with `K` depending only on
  `M`, and extends continuously to `ℝ` by `h` (`beurlingAhlfors_isQuasiconformalOn`).
- **Basic properties.** Quasisymmetric maps form a group under composition; the family of
  `M`-quasisymmetric maps fixing `0` and `1` is compact for locally uniform convergence; an
  `M`-quasisymmetric map is Hölder continuous on compact sets.
- **Affine naturality.** For real affine maps `A`, `B` with positive slope, the extension of
  `A ∘ h ∘ B` is `A ∘ F ∘ B`, with `A`, `B` acting on `ℍ`.

Route for the boundary values: for `a < b < c`, the modulus of the family of paths joining
`[a, b]` to `[c, ∞)` in `ℍ` (a quadrilateral of §1.2 after a Möbius map onto `𝔻`) is a
continuous strictly decreasing function of `(c − b)/(b − a)`, equal to `1` when the ratio is `1`,
since the reflection `z ↦ 2b − z̄` then exchanges the quadrilateral with its conjugate. A
`K`-quasiconformal self-map of `ℍ` fixing `∞` extends to `ℝ` (§7.1) and changes this modulus by
a factor in `[1/K, K]` (§2.4), so the ratio of the boundary values lies in an interval
`[1/M(K), M(K)]` that shrinks to `{1}` as `K → 1`.

*Needs:* §§1.2, 2.4, 2.5, 7.1; QuasiregularMaps §2.7.

**Checks.**

- `h(x) = x`: `F(z) = z`. `h(x) = 2x`: `F(z) = 2z`.
- `h(x) = x³` is quasisymmetric: with `x = st` the ratio is
  `(3s² + 3s + 1)/(3s² − 3s + 1)`, a continuous positive function of `s` tending to `1` at
  `±∞`. `h(x) = x` for `x ≤ 0` and `x²` for `x ≥ 0` is not: at `x = 0` the ratio
  `t²/t = t` is unbounded above and tends to `0`. So it is not the boundary value of a
  quasiconformal self-map of `ℍ`.
- A quasisymmetric map need not be absolutely continuous, so the boundary values of a
  quasiconformal map can carry a set of positive length to a set of length zero; no statement
  here asserts otherwise.

### Dependencies

Layer 7 uses Layers 1, 2 and 3, QuasiregularMaps §2.7 and Tau Ceti's Carathéodory extension.

## Scope and ownership

This roadmap owns:

- the modulus and extremal length of path families in the plane, quadrilaterals, ring domains
  and Grötzsch's inequality (Layer 1);
- the regularity of planar quasiconformal maps, the calculus of complex dilatations, the
  equivalence of the analytic and the geometric definition, Mori's theorem and circular
  distortion, and limits of quasiconformal maps with convergent coefficients (Layer 2);
- quasiconformal maps of the sphere and of its domains, the normalized solution `φ_μ` on the
  sphere, solutions on open sets, on the disc and on simply connected domains, and continuous
  and holomorphic dependence on several parameters (Layer 3);
- pullbacks and pushforwards of Beltrami coefficients, planar quasiregular maps and Stoilow
  factorization, and the conjugation of a quasiregular map with an invariant coefficient to a
  holomorphic map, with the bounded-visits criterion (Layer 4);
- the normalized solution operator of `∂̄v = μ`, quasiconformal vector fields on the sphere and
  the first variation of `φ_μ` (Layer 5);
- removable sets, Rickman's lemma and interpolation on annuli (Layer 6);
- boundary extension, quasisymmetric maps of the line and the Beurling–Ahlfors extension
  (Layer 7).

The quasisymmetric boundary values of §7.2, with `M(K) → 1` as `K → 1`, and the removability of
circles and of the other sets of σ-finite length in §6.1 are owned here in their general planar
form. GeometricallyFiniteKleinianGroups §10.4 (boundary values) and
SurfaceSubgroupsOfHyperbolicThreeManifolds §3.6 (removability of a circle) use them.

The following belong elsewhere.

- TeichmullerGeometry §7.4 owns the weak Wirtinger derivatives, the definition of a
  quasiconformal map by the Beltrami equation with its chart invariance and its composition
  and inverse laws, the measurable Riemann mapping theorem `measurable_riemann_mapping` on `ℂ`
  with holomorphic dependence on one parameter, and the compactness of normalized
  `K`-quasiconformal maps of the sphere. None of these is proved again here; Layer 3 extends
  the normalized solution to the sphere and the parameter theorem to several parameters.
  Teichmüller's theorem, extremal maps and the Teichmüller metric are TeichmullerGeometry
  §7.5, and the Douady–Earle extension is used there.
- QuasiregularMaps owns quasiregular maps in every dimension, the planar inequality
  `|f_z̄| ≤ k |f_z|` (§2.10), `C¹` maps (§2.7), and `ACL^p` maps with their identification with
  continuous Sobolev maps (§§5.1 to 5.3). The moduli of this roadmap are planar only: the
  modulus of path families in `ℝⁿ`, the inequalities of Poletsky and Väisälä and Reshetnyak's
  theorem in dimension `n` are not here.
- The Cauchy transform, the Beurling transform and Weyl's lemma are in Tau Ceti.
- The applications to rational maps (invariant coefficients of a rational map, straightening,
  the absence of wandering components) belong to QuasiconformalDeformationsOfRationalMaps.
- The following are not part of this roadmap: holomorphic motions and the λ-lemma;
  quasicircles, quasidiscs and conformal welding; extremal quasiconformal maps and Teichmüller
  spaces of plane domains; area distortion and the sharp `L^p` integrability of the
  derivative; maps of finite distortion and David's theorem; quasiconformal maps in dimension
  greater than 2.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/EMetricSpace/BoundedVariation.lean`: `eVariationOn`,
  `LocallyBoundedVariationOn`. `Mathlib/Topology/EMetricSpace/VariationOnFromTo.lean`:
  `variationOnFromTo`.
  `Mathlib/MeasureTheory/Measure/Stieltjes.lean`: `StieltjesFunction`, with the measure of
  `Monotone.stieltjesFunction` for the line integral.
- `Mathlib/MeasureTheory/Function/Jacobian.lean`:
  `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.
- `Mathlib/MeasureTheory/Measure/Hausdorff.lean`: `MeasureTheory.Measure.hausdorffMeasure`.
- `Mathlib/MeasureTheory/Function/LpSpace/Basic.lean`: `MeasureTheory.Lp`.
- `Mathlib/Topology/UniformSpace/OfCompactT2.lean`: `uniformSpaceOfCompactR1`.
- `Mathlib/Analysis/Complex/Liouville.lean`:
  `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow`.
- `Mathlib/AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean`: `IsSimplyConnected`.
- `Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean`: `UpperHalfPlane.upperHalfPlaneSet`.
- `Mathlib/Analysis/Complex/OpenMapping.lean`:
  `AnalyticAt.eventually_constant_or_nhds_le_map_nhds`.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Analysis/Complex/Wirtinger/Basic.lean`: `TauCeti.wirtingerDeriv`,
  `TauCeti.conjWirtingerDeriv`. `TauCeti/Analysis/Complex/Wirtinger/Weak.lean`:
  `TauCeti.HasWeakConjWirtingerDerivOn`, `TauCeti.HasWeakFDerivOn.hasWeakConjWirtingerDerivOn`,
  `TauCeti.hasWeakConjWirtingerDerivOn_of_tendsto_setLIntegral_enorm_sub`.
  `TauCeti/Analysis/Complex/Wirtinger/Weyl.lean`:
  `TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`.
- `TauCeti/Analysis/Sobolev/WeakDeriv/Basic.lean`: `TauCeti.HasWeakFDerivOn`.
- `TauCeti/Analysis/Complex/Pompeiu/Basic.lean`: `TauCeti.cauchyTransform`.
  `TauCeti/Analysis/Complex/Wirtinger/Beurling/Basic.lean`: `TauCeti.beurlingL2`,
  `TauCeti.beurlingLp`.
- `TauCeti/Analysis/Quasiregular/Euclidean.lean`: `TauCeti.IsQuasiregularOn`.
  `TauCeti/Analysis/Quasiregular/Beltrami.lean`:
  `TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le`, a `C¹` map with
  `|f_z̄| ≤ k |f_z|`, `0 ≤ k < 1`, is `(1 + k)/(1 − k)`-quasiregular.
  `TauCeti/Analysis/Calculus/ACL/Basic.lean`: `TauCeti.IsACLOn`.
- `TauCeti/Analysis/Complex/Conformal/RiemannMapping/Existence.lean`: `TauCeti.riemannMapping`.
  `TauCeti/Analysis/Complex/Conformal/Caratheodory.lean`:
  `TauCeti.exists_continuousOn_closedBall_bijOn_ball_of_isJordanCurve_frontier`.
  `TauCeti/Topology/JordanCurve/Basic.lean`: `TauCeti.IsJordanCurve`.
  `TauCeti/Analysis/Complex/Conformal/Reflection/Principle.lean` and
  `TauCeti/Analysis/Complex/Conformal/Reflection/Circle/Principle.lean`: the Schwarz reflection
  principle across a line and across a circle.
  `TauCeti/Analysis/Complex/Conformal/Reflection/Arc.lean`:
  `TauCeti.exists_differentiableOn_eqOn_chartedReflection_of_symmetric`, the reflection
  principle across an analytic arc.
  `TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Polygon/Rectangle.lean`:
  `TauCeti.bijOn_sub_schwarzChristoffelPrimitive_div_rectangle`, the Schwarz–Christoffel map
  with prevertices `−1/κ, −1, 1, 1/κ` of the upper half-plane onto `(−K, K) × (0, K′)`.
  `TauCeti/Analysis/Complex/ChordalDist.lean`: `Complex.chordalDist`.
  `TauCeti/Analysis/Complex/Conformal/UnitDisc/Automorphism/Classification.lean`:
  `TauCeti.exists_forall_unitDisc_eq_unitDiscStandardAutomorphismEquiv`.
- `TauCeti/Geometry/Manifold/Instances/OnePoint/Basic.lean`: `OnePoint.instIsManifold`.
  `TauCeti/Geometry/Manifold/Instances/OnePoint/Moebius.lean`:
  `OnePoint.instContMDiffConstSMul`.
- `TauCeti/Analysis/Complex/RiemannSurface/RationalFunction.lean`:
  `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`.

### From TauCetiRoadmap.TeichmullerGeometry

- §7.4: the weak Wirtinger derivatives `f_z`, `f_z̄` of a `W^{1,2}_loc` map; quasiconformal
  maps and `K(f)`; chart invariance; `K(f ∘ g) ≤ K(f) K(g)` and `K(f⁻¹) = K(f)`;
  `measurable_riemann_mapping`, the unique `W^{1,2}_loc` homeomorphism of `ℂ` fixing `0` and
  `1` with `f_z̄ = μ f_z`; holomorphic dependence of its values on one complex parameter;
  compactness of normalized `K`-quasiconformal self-maps of the sphere, with equicontinuity of
  the maps and their inverses.

### From TauCetiRoadmap.QuasiregularMaps

- §2.4: the Jacobian of a quasiregular map is nonnegative and locally integrable. §2.7: `C¹`
  maps of bounded distortion are quasiregular. §2.9: quasiregular maps on Euclidean domains.
  §2.10: in the plane, `K`-quasiregular is `|f_z̄| ≤ k |f_z|`, and a quasiconformal map of
  TeichmullerGeometry §7.4 with coefficient `μ` is an injective `K`-quasiregular map with
  `K = (1 + ‖μ‖_∞)/(1 − ‖μ‖_∞)`. The converse, that an injective `K`-quasiregular map is
  `K`-quasiconformal, is §4.2 above.
- §5.1: `ACL` and `ACL^p` maps. §5.2: a continuous map is `ACL^p` if and only if it is of
  class `W^{1,p}_loc`.

## References

- L. V. Ahlfors, *Lectures on Quasiconformal Mappings*, second edition, University Lecture
  Series 38, American Mathematical Society, 2006: Chapter I (extremal length, Sections A, C and
  D), Chapter II (the analytic definition, Sections A to C), Chapter III (Mori's theorem,
  Section C), Chapter IV (boundary correspondence, Sections A and B), Chapter V (the mapping
  theorem and dependence on parameters, Sections B and C).
- L. V. Ahlfors and L. Bers, *Riemann's mapping theorem for variable metrics*, Ann. of Math.
  (2) 72 (1960), 385–404.
- K. Astala, T. Iwaniec and G. Martin, *Elliptic Partial Differential Equations and
  Quasiconformal Mappings in the Plane*, Princeton Mathematical Series 48, Princeton
  University Press, 2009: Chapter 3 (the foundations of quasiconformal mappings), Chapter 5
  (the measurable Riemann mapping theorem; §5.5, Stoilow factorization).
- A. Beurling and L. V. Ahlfors, *The boundary correspondence under quasiconformal mappings*,
  Acta Math. 96 (1956), 125–142.
- B. A. Bhayo and M. Vuorinen, *On Mori's theorem for quasiconformal maps in the n-space*,
  [arXiv:0906.2853](https://arxiv.org/abs/0906.2853) (version 5): §1 (Mori's constant), §2 (the
  Grötzsch and Teichmüller rings, the identity (2.1), Lemma 2.8), §4 (the function `μ(r)` and
  its relation to the Grötzsch ring).
- B. Branner and N. Fagella, *Quasiconformal Surgery in Holomorphic Dynamics*, Cambridge
  Studies in Advanced Mathematics 141, Cambridge University Press, 2014: Chapter 1
  (quasiconformal geometry), Chapter 2 (extensions and interpolations), Chapter 5 (general
  principles of surgery).
- A. Douady and J. H. Hubbard, *On the dynamics of polynomial-like mappings*, Ann. Sci. École
  Norm. Sup. (4) 18 (1985), 287–343: §I.5, Lemma 2 (Rickman), p. 303.
- F. W. Gehring and O. Lehto, *On the total differentiability of functions of a complex
  variable*, Ann. Acad. Sci. Fenn. Ser. A I 272 (1959): the almost everywhere differentiability
  used in the route of §2.1.
- R. Kargar, O. Rainio and M. Vuorinen, *Landen transformations applied to approximation*,
  [arXiv:2212.09336](https://arxiv.org/abs/2212.09336) (version 3): the bounds (2.18) for `μ(r)`.
- O. Lehto and K. I. Virtanen, *Quasiconformal Mappings in the Plane*, second edition,
  Grundlehren 126, Springer, 1973: Chapter I (geometric definition, quadrilaterals and
  rings), Chapter II (distortion and convergence), Chapters III and IV (analytic properties
  and the analytic definition), Chapter V (§3, removable sets), Chapter VI (§2, quasiregular
  functions).
- C. T. McMullen, *Riemann Surfaces, Dynamics and Geometry*, course notes, Harvard University,
  on the author's web page: §5.9, Theorems 5.27 and 5.28 with the examples that follow them.
- J. Milnor, *Dynamics in One Complex Variable: Introductory Lectures*,
  [arXiv:math/9201272](https://arxiv.org/abs/math/9201272): Appendix B (length–area and the
  modulus of an annulus; Corollary B.4 and the remark after it, monotonicity; Corollary B.5,
  Grötzsch's inequality).
- A. Mori, *On an absolute constant in the theory of quasi-conformal mappings*, J. Math. Soc.
  Japan 8 (1956), 156–166: the constant `16` in the Hölder bound for `K`-quasiconformal self-maps
  of the disc fixing `0`. Read in Bhayo and Vuorinen, §1, which states that `16` cannot be
  replaced by a smaller constant independent of `K`.
- S. Rickman, *Removability theorems for quasiconformal mappings*, Ann. Acad. Sci. Fenn.
  Ser. A I 449 (1969).
- M. Shishikura, *On the quasiconformal surgery of rational functions*, Ann. Sci. École Norm.
  Sup. (4) 20 (1987), 1–29: §3, Lemma 1 (the fundamental lemma for qc-surgery), p. 7.
- T. Tao, *246C notes 2: Circle packings, conformal maps, and quasiconformal maps*, 2018,
  [terrytao.wordpress.com/2018/04/12/246c-notes-2-circle-packings-conformal-maps-and-quasiconformal-maps](https://terrytao.wordpress.com/2018/04/12/246c-notes-2-circle-packings-conformal-maps-and-quasiconformal-maps/):
  Definition 22 (quasiconformality by quadrilaterals), Propositions 27, 31 and 37, Theorems 33,
  34 and 38 (Grötzsch's modulus theorem), Exercise 36.

### Existing formalizations

- [no-wandering-domains](https://github.com/will1491/no-wandering-domains) by Ziang Li and
  Yusheng Luo (described in *Formalization of Sullivan's No Wandering Domains Theorem in Lean*,
  [arXiv:2609.16027](https://arxiv.org/abs/2609.16027)), on Lean and Mathlib `v4.33.0` with the
  RMT4 and Carleson projects as dependencies and without `sorry` or added axioms, contains Lean
  proofs of the measurable Riemann mapping theorem (`mrmt_exists`, `mrmt_unique_normalized`,
  and, in `QC/MRMT/AnalyticDependence.lean`, `mrmt_holomorphic_dependence_principal` for the
  holomorphic dependence on `t` along `t ↦ tμ` with `μ` compactly supported), of the
  equivalence of the analytic and the geometric definition of a quasiconformal map of `ℂ`
  (`qc_analytic_iff_geometric`: a solution of the Beltrami equation with `‖μ‖_∞ ≤ (K − 1)/(K + 1)`
  is the same as a sense-preserving homeomorphism multiplying the moduli of quadrilaterals by
  at most `K`), of the `L²` isometry and `L^p` bounds of the Beurling transform, and of the
  solution of `∂̄v = μ` on the sphere by the Cauchy transform. Its quadrilaterals are
  parametrized by the closed unit square rather than given by Jordan domains, and its
  quasiconformal maps are maps of `ℂ`. Coordinate with its authors before integrating code, as
  required by the repository's contribution rules; it is not a dependency of these targets.
