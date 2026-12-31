# Roadmap: Finite element exterior calculus

**Summary.** Which finite element spaces preserve both the differential equations and the topology of a
domain? On a triangulated planar ring, a curl-free field can have nonzero circulation around the hole. The
discrete problem must retain exactly one independent class of such fields modulo gradients.

This roadmap builds full and trimmed polynomial differential forms, their face moments and the compatible
simplicial de Rham complexes. For a closed Hilbert complex, finite dimensional subcomplexes admitting
uniformly graph-norm bounded cochain projections give uniformly stable mixed approximations of the Hodge
Laplacian. The error is bounded by best approximation of the flux, solution and harmonic component, with a
correction for the discrepancy of the harmonic spaces.

For the maximal weak exterior derivative on a fixed bounded Lipschitz polyhedral domain, construct these
projections with uniform square-integrable bounds. Use conforming shape-regular simplicial meshes of fixed
compatible orders. In one dimension bound the ratio of adjacent lengths. Prove that inclusion induces an
isomorphism on cohomology on every mesh. For square-integrable loads prove convergence in the two graph norms
and the harmonic component's square-integrable norm as the maximum cell diameter tends to zero.

SobolevDifferentialForms supplies weak differentiation, gluing and continuous Hodge theory.
MixedAndNonconformingFiniteElements supplies the polynomial vector spaces and discrete Poincaré estimate.
GalerkinMethodsAndLagrangeFiniteElements supplies meshes, variational solvability and scalar
interpolation. The gap from EigenvalueApproximationAndAdaptiveFiniteElements measures harmonic
approximation.

Layers 1–3 build polynomial spaces, local elements and assembled complexes. Layers 4–5 establish the abstract
stability and error theory independently of the mesh construction. Layer 6 constructs the projections. Layer 7
compares cohomology and derives convergence and rates.

## Conventions

- Work over `ℝ`. Take `E_n` to be `EuclideanSpace ℝ (Fin n)` with Lebesgue measure and the standard
  orientation. Use `TauCeti.Covector E k` with its Gram norm and evaluate via `ofCovector`. The increasing
  coordinate wedges are orthonormal. Use the shuffle wedge with `vol(e_1, …, e_n) = 1`.
- Write `P_r^k` for full and `T_r^k` for trimmed polynomial `k`-forms of order `r`. Use total degree.
  Set `P_r^k = 0` for `r < 0` and `T_r^k = 0` for `r < 1`, including `T_0^0 = 0` in moment tables.
  Test the bounds before natural subtraction. Terms outside the form degrees `0, …, n` are zero.
  Model degree lowering by `k + 1 → k` and a separate zero endpoint.
- Count the whole simplex among its faces. Use its intrinsic dimension and parametrize `[a_0, …, a_m]` by
  the affine map taking `0, e_1, …, e_m` to these vertices. Order global vertices once and use this order
  for face homotopies. Deleting position `i` gives sign `(−1)^i`, counting from zero.
- Use `TauCeti.SimplicialMesh n`, `n ≥ 1`, with closed cells `K`, diameters `h_K` and `h = max_K h_K`
  (`meshSize`). On bare meshes assume `HasConnectedStars` for facet assembly. In domain results
  `domainOpens` equals a fixed nonempty bounded polyhedral open set `Ω` satisfying `Set.IsLipschitzDomain`
  (locally one side of a Lipschitz graph). Use the connected-stars implication in §3.1. For estimates
  assume `IsShapeRegular`, `h_K ≤ 2σ r_in(K)`. In dimension one assume `h_K ≤ τ h_L` for every ordered
  pair of adjacent intervals, uniformly over the sequence. A fixed mesh gives a constant sequence. No
  nesting is needed.
- Quantify constants before the meshes and functions. Family bounds may depend on `Ω, n, σ`, fixed orders
  and the stated `τ`. Display dependence on any free smoothing parameter. Best errors use
  `Metric.infDist`.
- AFW06 and AFW10 refer to the linked texts in References. The prose specifies the targets. Lean sketches
  illustrate interfaces.

## Layer 1: Polynomial differential forms

### 1.1 Coefficients and exterior differentiation

For `r ≥ 0` define `P_r^k(E_n)` as the submodule of covector fields whose evaluations on constant tuples are
polynomial functions of degree at most `r`. Take `P` to be
`TauCeti.polynomialsDegLE (Fin n) r` in the construction below.

```lean
import TauCeti.Analysis.InnerProductSpace.Covector

namespace TauCetiRoadmap.FiniteElementExteriorCalculus
open TauCeti

/-- §1.1. Forms whose evaluations on every constant tuple belong to the scalar space P. -/
noncomputable def formsWithCoeffs (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (k : ℕ)
    (P : Submodule ℝ (E → ℝ)) : Submodule ℝ (E → Covector E k) :=
  ⨅ v : Fin k → E, P.comap
    ({ toFun := fun u x => Covector.coefficientCLM v (u x)
       map_add' := by intros; funext x; simp
       map_smul' := by intros; funext x; simp } : (E → Covector E k) →ₗ[ℝ] (E → ℝ))

end TauCetiRoadmap.FiniteElementExteriorCalculus
```

Give the linear equivalence with tuples of `MvPolynomial.restrictTotalDegree` indexed by increasing
`k`-tuples, extensionality, basis independence and injectivity of restriction to any nonempty open set
even modulo almost-everywhere equality. Prove `dim P_r^k = binom(n, k) binom(n + r, n)` for `r ≥ 0` and
decompose it by homogeneous coefficient degree into `H_s^k`, `0 ≤ s ≤ r`. For `n > 0` count homogeneous
monomials to get `dim H_s^k = binom(n + s − 1, n − 1) binom(n, k)`. The covector factor still uses all `n`
coordinate directions.

Show that `∑_(j, I) ∂_j u_I dx^j ∧ dx^I` evaluates to `extDeriv` of `∑_I u_I dx^I`. Bundle
`d : P_r^k → P_(r − 1)^(k + 1)`, including the zero map on constants. Prove `d² = 0`, the graded product
rule and the wedge degree bound `r + s` for factors of degrees at most `r, s`. AFW10 §5.1.1.

*Needs:* SobolevDifferentialForms §1.1; SobolevPolynomialApproximation §1.2; Mathlib `MvPolynomial.pderiv`,
`extDeriv`; Tau Ceti `Covector.coefficientCLM`, `TauCeti.extDeriv_pairedWedge`.

**Checks.** `d(x dy − y dx) = 2 dx ∧ dy`. In dimension zero only constant scalars remain. On the empty open
set restriction loses even the constants.

### 1.2 Koszul contraction and trimmed spaces

Set `(κ_a u)_x = ι_(x − a) u_x`, inserting in the first slot, zero on scalars. Write `κ = κ_0`. Prove
linearity, graded Leibniz, `κ_a^2 = 0`, `κ_a − κ_b = ι_(b − a)` and `κ H_s^k ⊆ H_(s + 1)^(k − 1)`. Euler's
identity gives `(dκ + κd)u = (s + k)u` on `H_s^k`. For `s + k > 0` prove the two terms divided by `s + k`
are complementary projections onto the exact and Koszul images respectively. Deduce the homogeneous
primitive `κ u/(s + k)` of a closed form, then sum. In degree zero the residual is evaluation at the
origin. In degree one compare with the scalar primitive of constant coefficient zero.

For `r ≥ 1` define `T_r^k = P_(r − 1)^k + κ P_(r − 1)^(k + 1)`. Prove independence of centre, directness
with second summand replaced by `κ H_(r − 1)^(k + 1)`, and the test
`u ∈ T_r^k ⇔ (u ∈ P_r^k and κ u ∈ P_r^(k − 1))`. Derive

```text
P_(r−1)^k ⊆ T_r^k ⊆ P_r^k
T_r^0 = P_r^0,    T_r^n = P_(r−1)^n  (n > 0)
dim T_r^k = binom(r+k−1,k) binom(n+r,n−k).
```

A closed member of `T_r^k` lies in `P_(r − 1)^k`, by applying the homogeneous identity to its highest
part. AFW06 Theorems 3.1–3.4, AFW10 Theorems 5.1–5.4.

*Needs:* §1.1; SobolevPolynomialApproximation §1.6; Mathlib `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`; Tau
Ceti `MvPolynomial.existsUnique_mem_restrictTotalDegree_pderiv_eq`.

**Checks.** For `x dy` the two terms are `d(xy)` and `x dy − y dx`. Their sum is `2x dy`. Both vanish for `1`.
On a triangle `T_1^1` has basis `dx, dy, x dy − y dx`.

### 1.3 Affine traces and the compatible sequences

For `F(x) = Bx + b` between Euclidean spaces prove functoriality of pullback, compatibility with wedge and
`d`, and `F^* κ_(F(a)) = κ_a F^*`. Hence both families are preserved. For an affine embedding prove
surjectivity of trace by an affine left inverse, transitivity, and vanishing above face dimension.

For `r ≥ 1` prove `dP_r^k = dT_r^k = P_(r − 1)^(k + 1) ∩ ker d = T_r^(k + 1) ∩ ker d` by §1.2. Fix
terminal degree `s ≥ 0` and put `A^n = P_s^n`. Reading backwards, a target `P_t^(k + 1)` requires source
index `r = t + 1`, a target `T_t^(k + 1)` requires `r = t`. Choose either source `P_r^k, T_r^k` at that
index, writing `P_r^0` in degree zero. This defines a **compatible sequence**. Prove exactness augmented
by constants on a cell and on each face after restriction and truncation at its dimension. AFW10
§§5.1.3–5.1.4, (73), (76).

*Needs:* §1.2; Mathlib `extDeriv_pullback`, `ContinuousAlternatingMap.compContinuousLinearMap`; Tau Ceti
`Covector.ofCovectorL`.

**Checks.** `P_1^0 → P_1^1 → P_0^2` on a triangle fails exactness since `x dx` has no affine primitive.
For `s = 0` in three dimensions the all-trimmed choice has dimensions `4, 6, 4, 1`. On `z = 0` the trace
of `dz` vanishes.

Check the indexing of `preceding`, where `.trimmed t` encodes order `t + 1`.
In degree one, `preceding 1 .trimmed (.full 0) = .trimmed 0` and
`preceding 1 .full (.trimmed 2) = .full 3`. In degree zero the two families agree, so
`preceding 0 .trimmed (.trimmed 0) = .full 1`.

## Layer 2: Face moments and canonical interpolation

### 2.1 Oriented integration and the two moment systems

Transport `ContDiffOn.integral_extDerivWithin_fullSimplex` along ordered face maps. Prove linearity, the
permutation sign, affine reparametrization, evaluation at a vertex and agreement of positively oriented
unit volume with Euclidean Hausdorff measure. With pullbacks implicit on faces, for `C¹` forms of degrees
`k, m − k − 1` near an `m`-face `f` prove

```text
∫_f du ∧ q = ∑_(i=0)^m (−1)^i ∫_(f_i) u ∧ q − (−1)^k ∫_f u ∧ dq.
```

For each `m`-face `f`, `m ≥ k`, use `q ↦ ∫_f tr_f u ∧ q` in the dual of the indicated
test space, for `r ≥ 1`.

| Trial space | Test space on `f` |
| --- | --- |
| `P_r^k` | `T_(r + k − m)^(m − k)(f)` |
| `T_r^k` | `P_(r + k − m − 1)^(m − k)(f)` |

Use `faceMoment` with the trace first and the test second. For `P_0^n` use just the cell integral.
On a point use evaluation. Construct the linear map to the product of
these duals. Give its change-of-order formula including pullback of test polynomials. Restriction selects the
corresponding blocks. AFW06 §§4.1, 4.5–4.6, 4.9 and AFW10 Theorem 5.5.

*Needs:* §1.3; GalerkinMethodsAndLagrangeFiniteElements §2.1; Tau Ceti `fullSimplex`,
`ContDiffOn.integral_extDerivWithin_fullSimplex`; Mathlib `Module.Dual`,
`MeasureTheory.Measure.euclideanHausdorffMeasure`.

**Checks.** `∫_[a,b] du = u(b) − u(a)`. Reversing two vertices of the standard triangle changes the
integral of `dx ∧ dy` from `1/2` to `−1/2`. On a triangle `P_1^1` has two moments per edge, `T_1^1` one,
and `T_2^1` has six edge and two interior moments.

### 2.2 Unisolvence and face extensions

Prove the moment map is a linear equivalence. On an `m`-simplex put `t = r + k − m`.

1. For `u ∈ P_r^k` with zero traces opposite vertices `1, …, m`, show the coefficient of `dλ_I` in
   coordinates `λ_1, …, λ_m` is `p_I ∏_(j ∉ I, j ≥ 1) λ_j` with `p_I ∈ P_t^0`. Testing against signed
   complementary wedges with coefficients `p_I` proves separation by **full** `P_t^(m − k)` tests, by
   positivity in the interior.
2. If all proper traces vanish, the stated interior moments force `du = 0`. For `k < m`, integrate by
   parts against `P_t^(m − k − 1)`, whose derivatives lie in `P_(t − 1)^(m − k)`, allowed for either
   family. Apply step 1 to `du` with indices `r − 1, k + 1`. In top degree closedness is automatic.
3. For a trimmed trial use §1.2 and step 1 at degree `r − 1`. For a full trial, exact tests pair to zero
   by Stokes. Prove `P_t^(m − k) = T_t^(m − k) + dP_(t + 1)^(m − k − 1)` for `t ≥ 1` by §1.2. If `t = 0`
   then `m − k = r > 0` and all constant tests are exact. For `t < 0` step 1 already gives zero. Thus step
   1 applies in every case.

Treat the terminal constant top form directly by its integral. Induct on face dimension and separately sum
the test dimensions with face counts `binom(n + 1, m + 1)` to obtain bijectivity. Invert to give the dual
basis and reconstruction. Extend a face bubble (zero proper traces) by zeroing all other blocks. Prove
restriction to larger faces respects extension and restriction to faces not containing the given face is
zero. Deduce the direct sum by faces and extension of compatible boundary data. AFW06 Lemmas 4.5–4.7, 4.11
and Theorems 4.8–4.10, 4.12–4.14, AFW09 §§4–5.

*Needs:* §2.1; Mathlib `LinearEquiv.ofBijective`, `Module.finrank`.

**Checks.** The quadratic scalar bubble space on a triangle is zero. The cubic one is spanned by
`λ_0 λ_1 λ_2`, with integral `1/120` on the standard triangle. Boundary data alone miss this
coefficient.

### 2.3 Canonical interpolants

Define `I_K^k` by matching all moments of a continuous form. Prove linearity, reproduction, naturality
under affine simplex **isomorphisms**, compatibility with face restriction, and a uniform-norm bound on
the reference cell. For `C¹` inputs prove `dI_K^k = I_K^(k + 1)d` for all four transitions in §1.3. For a
target moment on an `m`-face put `t = r + k − m`. Its test lies in `T_t^(m − k − 1)` or `P_t^(m − k − 1)`.
Its derivative lies in `P_(t − 1)^(m − k)` and its facet traces in `P_t^(m − k − 1)`. Both fit either
source's moments. Apply §2.1 to the interpolation error. Include terminal `P_0^n` by Stokes with test `1`.
Identify top interpolation with the cellwise orthogonal `L²` projection. AFW06 Lemma 4.24 and Theorem 5.2.

*Needs:* §§2.1–2.2.

**Checks.** On `[0, 1]` the linear interpolant of `x^2` has derivative equal to the mean of `2x`. Smooth
bumps equal to one at zero and supported in `[0, 1/j]` relative to the interval (`j ≥ 2`) converge to zero
in `L²` but their interpolants equal `1 − x`. This rules out an `L²`-bounded extension.

## Layer 3: From local elements to global complexes

### 3.1 Assembly and canonical interpolation

Let `A_h^k` be the families `u_K ∈ A^k(K)` with identical tangential pullbacks on common faces. Identify this
space with one dual moment block per global face, using the global ordering on both sides. Sum the block
dimensions and construct the dual basis supported in closed face stars. Give the change of coordinates under
vertex reordering.

On a Lipschitz domain apply GalerkinMethodsAndLagrangeFiniteElements §2.2.1 to get
`HasConnectedStars`. Show that matching on shared facets suffices. At a relative interior point of a
common face take a chain of incident cells joined across facets. Show that each intervening facet
contains the face. Deduce matching by restricting along the chain. Prove closure under cellwise `d`.
Assemble `I_h` on compatible piecewise continuous forms and prove commutation on compatible piecewise smooth
forms (each piece smooth on a neighbourhood of its closed cell). AFW06 §§5.1–5.2, AFW10 §5.2.

*Needs:* §2.3; GalerkinMethodsAndLagrangeFiniteElements §2.2, §2.2.1;
Tau Ceti `SimplicialMesh.toSimplicialComplex`, `SimplicialMesh.HasConnectedStars`.

**Checks.** Two triangles sharing an edge have four vertex and five Whitney edge unknowns. Reversing the
common edge negates its integral in both local descriptions, leaving the assembled field unchanged.

### 3.2 Realization in the weak complex

Map broken polynomial families to `W^k = L²Λ^k(Ω)` by their values on open cells. Prove injectivity,
and compute inner products by summing over cells. For a full-dimensional simplex prove its interior
is a Lipschitz domain. At a boundary point take the inward direction towards the barycentre. Each
active facet inequality describes a half-space above an affine graph in this direction. Their finite
maximum is Lipschitz and inactive inequalities stay strict locally. Apply the gluing criterion with
a separate representative on each closed cell. Identify the approximate tangent
with the facet direction on relative interiors and show that lower-dimensional intersections are
surface-null. A shared facet's relative interior lies in `Ω` by the opposite half-space descriptions.
Continuity upgrades almost-everywhere tangential equality to polynomial equality.

Deduce that the broken field lies in `V^k = HΛ^k(Ω)` exactly when it assembles, with weak `d` equal to
cellwise `d`. For necessity first restrict the weak derivative to each open cell. Prove sufficiency also
for compatible piecewise smooth forms. Write `V_h^k` for the image of `A_h^k` in `V^k`, `S_h^k` for its
value image in `W^k`. Prove finite dimensionality and closedness in the respective norms and identify the
graph of the restricted derivative. Construct the graph and value subspaces of `exists_realizations`.
Identify the degree-`k` Sobolev space of forms at `p = 2` isometrically with the graph by value and
derivative. Use SobolevDifferentialForms §§2.1 and 3.4 to identify the graph test in `weakPair` with the
maximal differential. AFW06 Lemma 5.1, AFW10 Theorem 5.7.

*Needs:* §3.1; SobolevDifferentialForms §2.1, §3.1, §3.4, §5.1, §5.4; MixedAndNonconformingFiniteElements §4.2;
Tau Ceti `Set.IsLipschitzDomain`, `SimplicialMesh.restrict_domainOpens`, `SimplicialMesh.restrict_domain`.

**Checks.** Split a square along `x = 0`. The form `sign(x) dx` has matching tangential
traces and weak derivative zero since `dx ∧ dx = 0`. Replacing `dx` by `dy` gives unequal traces
and a singular derivative on the interface since `dx ∧ dy ≠ 0`.

### 3.3 Classical elements and vector proxies

Under the endpoint identifications of SobolevDifferentialForms §3.5 at `p = 2`, identify the
assembled zero-forms with continuous Lagrange elements of the same degree and the assembled top
forms with broken polynomials times volume.

For `n ≥ 2` use `v ↦ ι_v vol` to identify `T_r^(n − 1)` with Raviart–Thomas order `r − 1`. For a facet
oriented by a chosen normal first, trace gives the normal flux. For a positively ordered cell and an
interior one-form test `η` the wedge equals `(−1)^(n − 1)η(v) vol`. Thus the moment conditions give the
existing flux interpolant. Identify assembled families with `rtFamilies` using one normal per shared
facet. For `n = 1` the proxy is scalar multiplication of the unit `0`-form, `RT_k = P_(k + 1)` with
matching endpoint values, and divergence is differentiation.

Verify `ι_v vol = ⋆ v♭` with the chosen orientation. Apply
SobolevDifferentialForms §3.7 to identify the graph of weak `d` in degree `n − 1` with the
divergence graph on `L²` fields. Its §3.6 treats fields with a full weak derivative.
Under the proxy prove that the assembled value space is exactly the `L²` image of `rtFamilies`
and the graph is the set of pairs of such fields and their cellwise divergences. Use normal
continuity and uniqueness of weak divergence for both inclusions.

In three dimensions use `v♭` in degree one. Identify `T_r^1` with Nédélec order `r − 1` by the highest
homogeneous part's `x · v = 0` test. Intertwine the trimmed sequence with the polynomial de Rham sequence
of MixedAndNonconformingFiniteElements §4.3. For invertible `F(x) = Bx + b` derive pullbacks `Bᵀ(v ∘ F)`
and `det(B)B⁻¹(v ∘ F)` in degrees one and two. Identify assembled one-forms with the tangentially
continuous space. Show the weak curl equation is `∫ w · φ = ∫ v · curl φ` for all compactly supported
smooth vector tests. Match both graph norms. AFW10 §§4.1–4.2, 5.2.

*Needs:* §3.2; GalerkinMethodsAndLagrangeFiniteElements §4.1, §4.2; MixedAndNonconformingFiniteElements
§§4.1–4.3, §6.1; SobolevDifferentialForms §1.2, §3.5, §3.7; IncompressibleFluids §1.1.

**Checks.** Across `z = 0` a nonzero jump parallel to `e_3` is allowed in `H(curl)` and excluded in
`H(div)`. A nonzero jump parallel to `e_1` reverses this. A reflection negates the volume form.

### 3.4 The Whitney isomorphism

From the finite vertex set and faces of `M.toSimplicialComplex` form the corresponding
`AbstractSimplicialComplex`. Prove that its ordered cells are exactly the ordered mesh faces. Take real
cochains to be the dual of `TauCeti.OrderedSimplicialChain`, with coboundary dual to its boundary. Define
`R` by integrating a compatible piecewise smooth `k`-form on each oriented `k`-face. For
`f = [i_0, …, i_k]` define `W` of its dual generator on a containing cell by

```text
w_f = k! ∑_(j=0)^k (−1)^j λ_(i_j) ⋀_(0≤l≤k, l≠j) dλ_(i_l)
```

with the wedge in increasing order of `l` (empty wedge equal to one), and by zero elsewhere. See
`whitneyValue` and `reduce_whitney`. This is `k!` times AFW06 (4.3), so the oriented integral on `f` is
one. Prove trace compatibility, `w_f ∈ T_1^k`, `∫_g w_f = δ_(fg)` for globally ordered faces, `Rd = ∂^*R`
and `dW = W∂^*`. Deduce `RW = 1`, `WR = I_h` for the Whitney sequence, and a cochain isomorphism onto that
sequence. Prove its inclusion in every compatible sequence and the retraction by `WR`. AFW06 Theorem 4.1,
AFW10 §5.6.

*Needs:* §3.1; Tau Ceti `OrderedSimplicialChain.boundary_single_one`,
`OrderedSimplicialChain.boundary_boundary`; Mathlib `Module.Dual`.

**Checks.** On `[0, e_1, e_2]`, `w_(12) = x dy − y dx` integrates to one on `[e_1, e_2]` and zero on the
other edges. Its derivative is `2 dx ∧ dy`, whose integral is one. Omitting the factorial in degree two
breaks `RW = 1`.

## Layer 4: Approximation of Hilbert complexes

### 4.1 Domain spaces and subcomplexes

Use successive closed densely defined `LinearPMap` differentials on real Hilbert spaces `W^j` with
`ran d^(j − 1) ⊆ ker d^j` and closed ranges. Write `V^j` for the graph space of `d^j`, with
`‖v‖_V^2 = ‖v‖² + ‖dv‖²` and unmarked norm in `W`. Set `Z^j = ker d^j`, `B^j = ran d^(j − 1)` and
`ℌ^j = Z^j ∩ (B^j)ᗮ`. Use the library equivalence with ordinary cohomology. Prove that `d : V^j → V^(j + 1)`
has norm at most one. Transport the orthogonal splitting to the graph domain. In particular,
`P_B, P_ℌ, P_Z` take `V` into itself and the graph and ambient pairings agree against cycles.

Give a continuous linear equivalence between `V^j ∩ (Z^j)ᗮ` and `B^(j + 1)` via `d`, with inverse bounded by
the graph Poincaré constant `c_P ≥ 1`. Convert an ambient inequality with constant `c` to `c_P = √(1 + c^2)`.
For finite dimensional subspaces `V_h^j ≤ V^j` preserved by `d`, construct the restricted complex using the
inherited `W` inner products. Write `S_h^j` for the image in `W^j` under graph projection onto the value
coordinate. Identify its cycles `Z_h = Z ∩ V_h`, boundaries `B_h = dV_h^(j − 1)` and harmonics
`ℌ_h = Z_h ∩ B_hᗮ` in the ambient space. AFW10 §§3.1.3, 3.3.

*Needs:* SobolevDifferentialForms §6.1; Tau Ceti `LinearPMap.graphSpace`, `LinearPMap.inner_toGraphSpace`,
`LinearPMap.harmonicSpaceEquivCohomology`, `LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm`.

**Checks.** For multiplication by `2` on `ℝ` the sharp ambient and graph constants are `1/2` and
`√5/2`. With zero differential the graph and ambient norms coincide and all vectors are harmonic if the
incoming map is zero.

### 4.2 Cochain projections and cohomology

Use bounded linear `π^j : V^j → V^j` with image in `V_h^j`, fixing it and satisfying `dπ^j = π^(j + 1)d`.
Use the same map in a shared degree. Show that ambient projections onto `S_h^j` commuting on the domains
restrict to graph projections, bounded by the larger of the two successive ambient bounds. Establish
`B_h^j = B^j ∩ V_h^j` via the following single square.

```lean
import Mathlib.LinearAlgebra.Projection
import TauCeti.NumericalAnalysis.Galerkin.CochainProjection

namespace TauCetiRoadmap.FiniteElementExteriorCalculus

/-- §4.2. A commuting projection makes every ambient boundary in T a boundary from S. -/
theorem map_eq_range_inf {V U : Type*}
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup U] [NormedSpace ℝ U]
    (d : V →L[ℝ] U) (S : Submodule ℝ V) (T : Submodule ℝ U)
    (P : V →L[ℝ] V) (Q : U →L[ℝ] U)
    (hP : LinearMap.IsProj S P) (hQ : LinearMap.IsProj T Q)
    (comm : ∀ v, d (P v) = Q (d v)) :
    S.map d.toLinearMap = LinearMap.range d.toLinearMap ⊓ T := by
  apply le_antisymm
  · rintro _ ⟨v, hv, rfl⟩
    refine ⟨⟨v, rfl⟩, ?_⟩
    have h := hQ.map_mem (d v)
    rw [← comm, hP.map_id v hv] at h
    exact h
  · rintro w ⟨⟨v, hv⟩, hw⟩
    change d v = w at hv
    exact ⟨P v, hP.map_mem v, (comm v).trans (by rw [hv, hQ.map_id w hw])⟩

end TauCetiRoadmap.FiniteElementExteriorCalculus
```

Apply the library lifting and Poincaré results to `d : V^j → V^(j + 1)`, using `‖dv‖_V = ‖dv‖`. In
particular the discrete graph constant is at most `c_P‖π^j‖` (enlarge to at least one in stability
estimates). Construct the induced quotient maps. Projection after inclusion is identity, so inclusion is
injective on cohomology. If `‖q − π^j q‖ < ‖q‖` for every nonzero harmonic `q`, prove both maps are
isomorphisms by testing `π^j q ∈ B_h^j` against `q`. AFW10 Theorems 3.4 and 3.6.

*Needs:* §4.1; Tau Ceti `TauCeti.norm_le_of_cochainProjection`,
`TauCeti.exists_mem_apply_eq_and_norm_le_of_cochainProjection`; Mathlib `LinearMap.IsProj`.

**Checks.** With zero differential on `ℝ²`, projection onto one axis loses a class. For `d(x, y) = x` and
discrete line `ℝ(1, 1)` mapping to `ℝ`, orthogonal projection sends `(1, 0)` to `(1/2, 1/2)` and
fails commutation with the identity on the target.

### 4.3 The harmonic gap

Measure gaps in the ambient space. Define `μ_h = ‖(1 − π^k)|_(ℌ^k)‖_(ℌ^k → W^k)`. Use the
operator norm so `μ_h = 0` on a zero harmonic space. Prove

```text
‖q − P_(ℌ_h) q‖ ≤ ‖q − π^k q‖                (q ∈ ℌ)
‖q_h − P_ℌ q_h‖ ≤ ‖(1 − π^k) P_ℌ q_h‖        (q_h ∈ ℌ_h)
gap(ℌ, ℌ_h) ≤ μ_h.
```

For the second line, `π(q_h − P_ℌ q_h)` is a discrete boundary. Use this orthogonality before
Cauchy–Schwarz. For finite dimensional harmonics, pointwise convergence of the projections on harmonics gives
`μ_h → 0` by expanding on an orthonormal basis. AFW10 Theorem 3.5.

*Needs:* §4.2; EigenvalueApproximationAndAdaptiveFiniteElements §1.2.

**Checks.** For `a ∈ ℝ` take the complex `ℝ → ℝ² → 0` with `t ↦ (t, 0)`. Use
discrete spaces `0, ℝ(a, 1), 0` and middle projection `(x, y) ↦ (ay, y)`. Then `μ_h = |a|` and the gap is
`|a|/√(1 + a^2)`. For `a ≠ 0` a discrete harmonic vector need not be harmonic.

## Layer 5: The mixed Hodge Laplacian

### 5.1 Continuous equations and stability

Use §4.1 and let `d_0 : V^(k − 1) → V^k`, `d_1 : V^k → V^(k + 1)` be the graph-space differentials. Take
`X = V^(k − 1) × V^k × ℌ^k` with the inherited product maximum norm. Given `f ∈ W^k`, find
`(σ, u, p) ∈ X` such that for all `(τ, v, q) ∈ X`, with ambient pairings,

```text
(σ, τ) − (dτ, u) = 0
(dσ, v) + (du, dv) + (p, v) = (f, v)
(u, q) = 0.
```

Bundle the sum of the first two left sides minus the third as a bounded bilinear form `B` on
`V^(k − 1) × V^k × V^k`. Use graph pairings in the extension, subtracting `(d_0 σ, d_0 τ)_V` from
`(σ, τ)_V` to recover the ambient flux pairing. Pairings against boundaries and harmonic fields reduce to
ambient ones. Restrict to `X` for the continuous problem.

Prove `‖B(x, ·)|_X‖ ≥ (3(1 + c_P^2) + 1)⁻¹‖x‖_X`. For `x = (σ, u, p)` write `u = b + q + z`
as boundary, harmonic and orthogonal-to-cycles parts. Lift `b = d_0 w` with `‖w‖_V ≤ c_P‖b‖`
and use `‖z‖_V ≤ c_P‖d_1 u‖` by §4.1. Put `K = 1 + c_P^2`, `τ = Kσ − 2w` and test against
`y = (τ, Ku + d_0 τ + p, Kp − q)`. Prove `‖y‖_X ≤ (3K + 1)‖x‖_X` by contractivity and
`B(x, y) ≥ ‖x‖_X^2` by absorbing `2|(σ, w)_V|` into `c_P^2‖σ‖_V^2 + ‖b‖²`.
Use `B(y, x) = B(Jx, Jy)` for `J(σ, u, p) = (σ, −u, p)` to separate the other slot. Apply
Banach–Nečas–Babuška to obtain the continuous linear solution operator and `‖x‖_X ≤ C‖f‖`.

Recover `p = P_ℌ f`, `σ = (d^(k − 1))^* u` and `Δ u = f − p` with `u ⊥ ℌ`. Verify both
adjoint domains from the test equations and prove the converse with `LinearPMap.hodgeLaplacian`. AFW10
(18)–(22), Theorems 3.1–3.2.

*Needs:* §4.1; GalerkinMethodsAndLagrangeFiniteElements §1.1; Tau Ceti
`ContinuousLinearMap.bijective_iff_infSup`, `LinearPMap.mem_graph_hodgeLaplacian_iff`.

**Checks.** If `f` is harmonic the triple is `(0, 0, f)`. Dropping the constraint permits every harmonic
translate of `u`. In degree zero the incoming variable is absent.

### 5.2 Discrete equations and harmonic constraints

For a family as in §4.2 with `‖π_h^j‖_(V → V) ≤ M` in the relevant degrees, use the three equations of
§5.1 on `X_h = V_h^(k − 1) × V_h^k × ℌ_h^k`. Restrict the same form `B`. For the discrete inf-sup estimate
of MixedAndNonconformingFiniteElements §8.1 (Arnold, Theorem 5.4), apply the test of §5.1 inside the
discrete spaces with `c_P` replaced by `c_P M`. Use §4.2 for the discrete lift and Poincaré bound. Verify
that the middle and next projections fix the two discrete images. The discrete cycles and boundaries are
finite dimensional. Repeat the slot argument of §5.1 and convert the maximum to a sum with factor at most
three. Obtain unique solvability and `‖σ_h‖_V + ‖u_h‖_V + ‖p_h‖ ≤ C(c_P, M)‖f‖`. With adjoints in the discrete
ambient inner products prove `p_h = P_(ℌ_h) f`, `σ_h = d_h^* u_h` and `Δ_h u_h = P_(S_h^k) f − p_h`.

Prove the following kernel test by testing with the unknowns. In the homogeneous first two equations with
`p_h = 0` and no third equation, precisely `(0, q_h)` with `q_h ∈ ℌ_h` solve the system. Thus with
derivative matrices `D_j` and mass matrices `M_j` the harmonic space is the simultaneous kernel of `D_k` and
`D_(k − 1)ᵀM_k`. AFW10 (31), Theorem 3.8 and Lemma 3.10.

*Needs:* §4.2, §5.1; MixedAndNonconformingFiniteElements §8.1;
Mathlib `LinearMap.toMatrix`, `Matrix.transpose`.

**Checks.** With incoming column `(1, 1)ᵀ`, outgoing zero and `M_k = diag(1, 2)`, `(2, −1)`
is harmonic and `(1, −1)` is not.

### 5.3 Quasi-optimality with the harmonic correction

Under §5.2, for `w ∈ V^j` put `E_h(w) = inf_(v_h ∈ V_h^j)‖w − v_h‖_V`. With `C` depending only on the
continuous Poincaré and uniform graph projection bounds prove the estimate of AFW10 Theorem 3.9
(`mixed_quasiOptimal`).

```text
‖σ − σ_h‖_V + ‖u − u_h‖_V + ‖p − p_h‖
  ≤ C (E_h(σ) + E_h(u) + E_h(p) + μ_h E_h(P_B u)).
```

Here `E_h(p)` uses the whole degree-`k` space. First prove `B(x − x_h, y_h) = −(u, q_h)` for
`y_h = (τ_h, v_h, q_h)`. Bound the error using discrete stability, arbitrary discrete comparison triples
and `‖P_(ℌ_h) u‖`. Compare `p` with `P_(ℌ_h) p` by §4.3. For a unit `q_h ∈ ℌ_h` prove
`(u, q_h) = (P_B u − π P_B u, q_h − P_ℌ q_h)`. Use §4.3 and `‖(1 − π)w‖_V ≤ (1 + M)E_h(w)` to conclude.
Deduce convergence if `E_h(w) → 0` for every `w` in the two graph spaces, since `μ_h ≤ 1 + M`.

*Needs:* §4.3, §5.2; Mathlib `Metric.infDist`.

**Checks.** In the tilted-line example of §4.3 take `f = (1, 0)`. Then `σ = 1`, `u = (1, 0)` and `p = 0`,
while `u_h = 0` and `p_h = a(a, 1)/(1 + a^2)`. Thus the residual against a discrete harmonic test can be
nonzero even when `f` is a boundary.

## Layer 6: Uniformly bounded cochain projections

### 6.1 Scaling and face neighbourhoods

For `F_K:K̂ → K` the reference map show `‖F_K^* u‖_(2, K̂) ≃ h_K^(k − n/2)‖u‖_(2, K)` and the uniform norm
counterpart with exponent `k`. Use fixed bases of reference moment tests. Bound `‖I_K u‖_(2, K)` by
`C h_K^(n/2 − k)` times the largest absolute moment of `F_K^* u`. For fixed-degree polynomial inputs deduce
`‖I_Ku‖_(2, K) ≤ C‖u‖_(2, K)` by norm equivalence, and use scalar inverse estimates to bound
`‖v‖_(∞, K)+h_K‖∇ v‖_(∞, K)` by `C h_K^(−n/2)‖v‖_(2, K)`. AFW06 §§5.3–5.4.

Let `ω_K` be the union of cells meeting `K`. Derive bounded overlap by counting incident cells at its
vertices. Compare diameters on the patch by connected stars and shape regularity in `n ≥ 2`, and
directly by the adjacent-length bound in `n = 1`. For fixed `A > 0` and all
sufficiently small `ε > 0`, the `Aε h_K` neighbourhood of `K` in `closure(Ω)` lies in
`ω_K`. More precisely, if all barycentric coordinates of `x` within a face `f` exceed `C_A ε`, every
cell within `Aε h_K` of `x` contains `f`. Bound the exceptional strip by `Cε` times the face
measure. At vertices the strip is empty.

Use global linear hats. For a vertex of `K` their gradients are bounded by `C/h_K` on the star and vanish
elsewhere. Sum along short polygonal paths in `Ω` cut by cell faces and pass to the closure. A positive
value forces vertex incidence. For the neighbourhood claim use a coordinate at least `1/(n + 1)`. This
adapts the geometry in AFW06 Lemma 5.5 to graded meshes.

*Needs:* §3.1; GalerkinMethodsAndLagrangeFiniteElements §2.1, §2.2, §4.1, §5.3; Tau Ceti
`Affine.Simplex.cellJacobian`, `SimplicialMesh.ncard_cells_meeting_le`,
`Set.IsLipschitzDomain.exists_segment_chain`.

**Checks.** Under `F(x) = hx` a constant `k`-covector pulls back with factor `h^k`. In dimension one two
intervals of lengths `1` and `δ` have shape constant one regardless of their diameter ratio.

### 6.2 A smooth local scale and inward deformations

Construct a smooth positive `g_h` on a neighbourhood of `closure(Ω)` with `c h_K ≤ g_h ≤ C h_K` on each
cell and `‖Dg_h‖_∞ ≤ C`. Interpolate the minimum incident diameter at vertices. Use §6.1 to bound its
slopes and global Lipschitz constant (for distant points use boundedness). Extend preserving the Lipschitz
constant, clamp between the minimum and maximum diameters and convolve at a sufficiently small fixed
multiple of the minimum diameter. Prove the comparisons using the Lipschitz error. As in Licht, Lemma 7.7,
smooth the scale itself. A jump in its derivative can make the regularized pullback discontinuous.

Construct a smooth bounded inward field `b` with bounded derivative and constants `a, t_0 > 0` such that
`x + t(b(x) + aB̄_1) ⊆ Ω` for `x ∈ closure(Ω)` and `0 < t < t_0`. In a finite cover by Lipschitz graph
charts choose inward vertical directions with a common cone margin on smaller charts. Add an interior
patch and combine by a smooth partition of unity. Prove the inclusion for the combination by taking
successive steps of lengths `t` times the weights at `x`, with the same ball perturbation in each step.
Keep the partial sums inside every active chart by the support margins. Use the positive distance to the
boundary on the interior patch. Use the inward deformation of EG §2.1, Lemma 2.1.

For `|y| ≤ 1` put `Φ_y(x) = x + ε g_h(x)(b(x) + ay)`. Prove that, for one uniform upper bound on `ε`,
these maps send the closure into `Ω`, move points of `K` by at most `Cε h_K`, and are smooth
diffeomorphisms from `Ω` onto their images with `‖DΦ_y − I‖ ≤ Cε` and uniformly bounded inverse
derivatives. For injectivity bound the Lipschitz constant of the displacement by `Cε < 1`. AFW10 §5.5, CW
§§3–5 and EG §6.

*Needs:* §6.1; Tau Ceti `Set.IsLipschitzDomain`; Mathlib `SmoothPartitionOfUnity`, `ContDiffBump`, Lipschitz
extension, convolution and the inverse function theorem.

**Checks.** On the unit interval take `b(x) = 1 − 2x` on `[0, 1]` and `a = 1/2`. For `0 < t < 1/2` the
image stays in `[t/2, 1 − t/2]`. Pure translations cannot give this property at both endpoints.

### 6.3 Smoothing by averaging pullbacks

Fix a nonnegative smooth kernel `ρ` supported in the open unit ball with integral one. Define for every
degree

```text
ℛ_(ε,h)^k u = ∫ ρ(y) Φ_y^* u dy
Q_(ε,h)^k = I_h^k ℛ_(ε,h)^k.
```

Prove independence of representatives and smoothness near the closure by changing variables from `y` to
`z = Φ_y(x)` at fixed `x`. Write the resulting kernel with Jacobian `(aε g_h(x))^(−n)` and the
alternating pullback of `DΦ_y(x)`. Prove differentiation under the integral on a neighbourhood where the
supports stay inside `Ω`. Establish uniform `L²` boundedness of `ℛ` by change of variables at
fixed `y`, and

```text
‖ℛ_(ε,h) u‖_(∞,K) ≤ C (ε h_K)^(−n/2) ‖u‖_(2,ω_K)
‖Q_(ε,h) u‖_(2,K) ≤ C ε^(−n/2) ‖u‖_(2,ω_K).
```

For `u ∈ V^k` prove `dℛ^k u = ℛ^(k + 1) du` using restriction to each image, weak pullback and the
weak test identity under the integral. Deduce `dQ^k u = Q^(k + 1) du`. On a fixed mesh prove
`ℛ_(ε, h)u → u` in `L²` as `ε↓0` by density of compactly supported smooth
coefficients and the uniform bound. By commutation this holds also in graph norm. AFW10 §5.5, CW §§3–5 and EG
Lemmas 3.1–3.2, Theorem 3.3. Use EG §§5.2 and 6 for variable-scale shrinking, with §6.2 supplying a
smooth scale and the pullback acting in every degree.

*Needs:* §§6.1–6.2, §3.2; SobolevDifferentialForms §2.1, §4.1; Mathlib Bochner integration, Fubini, change of
variables and differentiation under the integral.

**Checks.** `ℛ^0` fixes constants. For a coordinate function `x_i`, `dℛ^0 x_i` is the average
of the `i`th rows of `DΦ_y`. Averaging the coefficients of `dx_i` without the pullback matrix generally gives
a different answer.

### 6.4 Near-identity estimate and correction

For `n ≥ 1` and `v_h ∈ S_h^k` prove

```text
‖(1 − Q_(ε,h)^k) v_h‖_(2,K) ≤ C ε ‖v_h‖_(2,ω_K).
```

Subtract each reference moment of `v_h` using reproduction. Off the strip in §6.1 the displaced point lies
in a cell containing the face. Compare with that cell's value at the original point. Only the tangential
values must agree. Use the inverse gradient bound on the displacement and multilinearity with
`‖DΦ_y − I‖ ≤ Cε` on the pushed tangents. On the strip use the uniform inverse bound times the strip
measure. Scale back and sum squares by bounded overlap. For boundary faces show explicitly that displaced
points remain inside `Ω` and all comparisons off the strip are within a single closed cell. This addresses
the boundary issue in Licht, Remark 7.12. In dimension one the vertex strip is empty. Each displaced
endpoint is in an incident interval by §6.1, whose length is comparable by the adjacent-length bound. For
interval moments the exceptional set has length at most `Cε h_K`. Compare AFW06 Lemmas 5.4–5.5, CW §5 and
EG Lemma 6.1.

Choose one `ε` for all degrees and meshes with `‖(1 − Q^k)|_(S_h^k)‖ ≤ 1/2`. Prove `Q^k|_(S_h^k)`
bounded below by `1/2`. By finite dimensionality it is invertible with inverse norm at most two.
Set `π_h^k = (Q^k|_(S_h^k))⁻¹ Q^k`, included in `W^k`. Prove it
fixes `S_h^k`, has that range and is uniformly bounded on `W^k`. For `u ∈ V^k` prove
`dπ_h^k u = π_h^(k + 1) du` by applying `Q^(k + 1)` to both sides and using injectivity on `S_h^(k + 1)`.
Give the graph restriction and uniform bound (`exists_uniform_projections`). AFW06 Theorem 5.6, AFW10
Theorem 5.9 and CW Corollary 5.3.

**Compatibility with Raviart–Thomas elements.** In dimension one every compatible sequence
is `P_(k + 1)^0 → P_k^1`. Transport the two projections through §3.3 to obtain a commuting
flux and pressure pair under the adjacent-length bound `τ`. Conversely, any such pair gives
the whole cochain projection with the same bound. The interval pair at Tau Ceti revision
`38ecd6e11b53` is an example (see References).

For `n ≥ 2`, when the sequence ends in `T_(k + 1)^(n − 1) → P_k^n`, transport the last two
projections through §3.3. Prove that their images are the `L²` flux space and the broken
pressure space and that every weak divergence pair maps into the discrete divergence graph.
This recovers the projection property of MixedAndNonconformingFiniteElements §6.2 for `n ≥ 2`.
The same flux projection must also commute with the preceding differential. No standalone
divergence projection is needed as an input.

*Needs:* §§6.1–6.3, §3.3, §4.2; Mathlib `LinearMap.injective_iff_surjective`.

**Checks.** If `Q = 3P/4` for a projection `P`, correction gives `P`. The corrected top map cannot in
general be the orthogonal projection of §2.3. On one interval with Whitney elements that would force the
slope of the projected scalar to equal the endpoint difference. The bumps in §2.3 contradict `L²`
boundedness since slope is bounded on the finite dimensional affine space.

The one-dimensional grading hypothesis matters even for Whitney elements. On `(−1, 1)` put a cell of
length `0 < δ < 1` at the centre and one interval on each side. Let `v_w` rise linearly from zero to
one across the central interval of width `w`, constant outside. The scalar projection fixes `v_δ`.
For `w = √δ`, `‖v_w − v_δ‖_2 = (w − δ)/√(12w)`. If both projection norms are bounded
by `C`, endpoint evaluation on the two outer affine pieces bounds the change in the middle endpoint
difference by `O(Cδ^(1/4))`. Commutation bounds that difference for the projected `v_w` by
`C√δ ‖v_w'‖_2 = Cδ^(1/4)`. Hence `1 ≤ C' Cδ^(1/4)` for a fixed `C'`.
Thus shape regularity alone cannot give the uniform bounds. For each fixed higher order the same argument uses
bounded endpoint evaluation on the outer polynomial spaces. The scalar space still contains
the piecewise affine ramp.

## Layer 7: Cohomology, approximation and convergence

### 7.1 Cohomology on a fixed mesh

**Discrete comparison.** On an ordered `m`-simplex let `h_i` pull back along `(t, x) ↦ (1 − t)x + t a_i`,
insert `∂_t` first and integrate from zero to one. Set `h_i = 0` on functions. Prove
`dh_i + h_i d = ev_(a_i) − 1` with evaluation by the constant map. For compatible piecewise smooth forms set

```text
H u = −∑_(p=0)^(m−1) ∑_(i_0<⋯<i_p) w_(i_0,…,i_p) ∧ h_(i_p) ⋯ h_(i_0) u.
```

The sum is empty for a vertex. Prove smoothness on closed cells and compatibility with face restriction.
Terms involving an absent vertex have zero Whitney trace. Prove `dH + Hd = 1 − WR` by pairing the
vertex-deletion terms with the derivatives of the Whitney forms. Identify the remaining iterated integrals
with face integrals by parametrizing a face as successive cones, keeping the insertion vector `a_i − x`
fixed during pullback at `x` and excluding the degenerate parameter faces of measure zero. Use Dupont's
contraction with the opposite sign. For the polynomial identity see Lunardon §§3–5, especially Lemma 3.7
and Theorems 3.8, 4.3 and 5.1. Prove the smooth extension here by differentiation under the integral and
Stokes.

On `A_h^•` use `I_hH` as the homotopy, since `I_h` fixes both `A_h^•` and its Whitney subcomplex.
Thus `R` and `W` induce inverse isomorphisms with simplicial cohomology. In degree zero identify one constant
per vertex-edge component.

*Needs:* §2.1, §3.4; Mathlib interval integration, differentiation under the integral and change of variables.

**Weak comparison.** Prove that inclusion of the assembled complex into the maximal weak complex induces
an isomorphism in every degree (`inclusion_iso`). Injection follows from the bounded retraction. For
surjectivity smooth a weak cycle `z` at fixed mesh by §6.3 as `ε↓0`. The smooth cycles satisfy
`z_ε − WRz_ε = dHz_ε` weakly by gluing. Pass to the limit in the closed sum `B^k + W(ker ∂^*)` of a closed
space and a finite dimensional one. This proves the conclusion of AFW10 §5.6 without evaluating any face
integral on an arbitrary `L²` representative.

On harmonic representatives identify the isomorphism as `P_ℌ|_(ℌ_h)` with inverse
`P_(ℌ_h) π_h|_ℌ`, independent of the chosen projection. Conclude exactness in a positive
degree iff simplicial cohomology vanishes there.

*Needs:* §3.2, §3.4, §4.2, §6.3, §6.4; SobolevDifferentialForms §6.2, §7.4.

**Checks.** On `[0, 1]`, `H(g dx)(x) = ∫_0^x g(t) dt − x∫_0^1 g(t) dt`, so `H(d(x^2)) = x^2 − x`. On a single
simplex only the constant class survives.

### 7.2 Ambient and graph approximation

Let `a_j` be the largest degree of full polynomials contained in `A^j`. It equals `r` for `P_r^j` and `T_r^0`,
and `r − 1` for `T_r^j` with `j > 0`. Let `|w|_m` be the Euclidean norm of the vector of coordinate `W^(m, 2)`
seminorms, with `|w|_0 = ‖w‖`. For integers `0 ≤ m ≤ a_j + 1` and coefficients in `W^(m, 2)` prove

```text
‖w − π_h^j w‖ ≤ (1 + ‖π_h^j‖) inf_(z_h ∈ S_h^j) ‖w − z_h‖ ≤ C h^m |w|_m.
```

In one dimension and `m ≥ 1` use GalerkinMethodsAndLagrangeFiniteElements §5.1 for the continuous
scalar interpolant of degree `a_0` at the Lagrange nodes, including both endpoints. Set `p = 2`, the
supplier's regularity index to `m` and its error derivative order to zero. Point evaluation is bounded
since `1 < 2m`. Sum the squared cell estimates. For top forms use the cellwise `L²` projection and
polynomial approximation on intervals, including degree zero. Neither step needs a global grading bound.

In higher dimensions for `m ≥ 1` apply Scott–Zhang coefficientwise with degree `max(1, a_j)` and the
supplier's index `m − 1`. When `a_j ≥ 1` its continuous result belongs to the assembled space. When
`a_j = 0` we have `m = 1`. Apply `I_h` to the piecewise linear result `v`. Subtract the cell mean and use
§6.1, reproduction of constants and scalar approximation by constants to get
`‖v − I_Kv‖_(2, K) ≤ Ch_K‖∇ v‖_(2, K)`. Sum and use the Scott–Zhang gradient estimate at index zero. For
`m = 0` use stability. This proves the integer bounds in AFW10 Theorem 5.9 by an alternative to the
Clément estimate in Theorem 5.8. Use AFW06 Theorem 5.6 for the projection construction. For trimmed
forms of positive degree the full polynomial subspace stops at degree `r − 1`, so the general
approximation bound stops at order `r`.

Deduce strong convergence for all `w ∈ W^j` by density as `h → 0`. For `w ∈ V^j`, `j < n`, use commutation
to prove the same convergence for `dw` and the bound `‖d(w − π_h^j w)‖ ≤ Ch^t|dw|_t` for
`0 ≤ t ≤ a_(j + 1) + 1` when the coefficients of `dw` belong to `W^(t, 2)`. Thus the projections converge in
graph norm on every domain vector.

*Needs:* §3.1, §6.1, §6.4; GalerkinMethodsAndLagrangeFiniteElements §4.2, §5.1, §5.2;
SobolevPolynomialApproximation §1.3, §4.1, §5.1; Mathlib density of smooth compactly supported
functions in `MeasureTheory.Lp`.

**Checks.** For `P_r^0 → T_r^1` the scalar and derivative orders for smooth inputs are `r + 1` and `r`.
Whitney one-forms on a triangle contain all constants but miss `x dx`, so their full polynomial degree is
zero.

### 7.3 Convergence of the mixed Hodge method

For the maximal weak complex and `f ∈ L²Λ^k(Ω)` prove uniform stability, the estimate of §5.3 and
convergence as `h → 0` without extra regularity. Use `mixed_convergence` for the flux and solution
in graph norm and the multiplier in L², and `mixed_convergence_zero` for the solution and multiplier
when the flux is absent. Deduce `μ_h → 0` and gap convergence by finite dimensionality.
For `1 ≤ m ≤ a_k + 1`, if every harmonic `q` has coefficients in `W^(m, 2)` with
`|q|_m ≤ A‖q‖`, prove `μ_h ≤ CAh^m`.

With integer indices and the respective coefficient regularities of §7.2, write
`A_j(w;m, t) = h^m|w|_m + h^t|dw|_t`, omitting the derivative term at the top. Using `dp = dP_B u = 0`,
bound the left side of §5.3 by

```text
C (A_(k−1)(σ; m_σ, t_σ) + A_k(u; m_u, t_u)
   + h^(m_p) |p|_(m_p) + μ_h h^b |P_B u|_b),    0 ≤ m_p, b ≤ a_k + 1.
```

Omit the flux term at `k = 0`. For `T_r^•` deduce order `h^r` if the coefficients of the applicable terms
`σ, dσ, u, du, p, P_B u` belong to `W^(r, 2)`. Use AFW10 Theorems 3.5, 3.9 and §5.6. Compare
AFW06 Theorem 7.4 for quasi-optimality, Corollary 7.5 for rates and Theorem 7.10 for rates under
domain regularity. The displayed estimate assumes the indicated coefficient regularity directly.

*Needs:* §4.3, §5.3, §7.2; SobolevDifferentialForms §6.2, §7.4.

**Checks.** For `k = 0` on a connected domain the Neumann problem with mean-zero solution has `p` equal to
the mean of `f`. For `f = 1` both solutions have `u = 0, p = 1`. At top degree `(du, dv)` vanishes
identically.

## Worked examples

- **One interval (§7.3).** On `(0, 1)` with the Whitney pair, `k = 0` and `f = x − 1/2`, verify
  `p = p_h = 0`, `u = x^2/4 − x^3/6 − 1/24` and `u_h = (x − 1/2)/12`. Check the mean and both endpoint
  derivatives of `u`. Test the discrete equation against `1` and `x`.
- **A tetrahedron (§§3.4, 5.2).** On `[0, e_1, e_2, e_3]` compute the Whitney derivative matrices as
  transposed incidence matrices. Verify ranks `3, 3, 1`, zero consecutive products and harmonic dimensions
  `1, 0, 0, 0`.
- **A square ring (§7.1).** Join corresponding vertices of concentric aligned squares of sides two and
  four, then split each quadrilateral along a diagonal. For eight vertices, sixteen edges and eight
  triangles verify incidence ranks `7, 8` by a spanning tree and triangle elimination from the boundary.
  Deduce dimensions `1, 1, 0` for every compatible order and the weak complex. Orient a simple dual path
  from the inner to the outer boundary. Its signed crossings of primal edges, including both boundary
  edges, give a cocycle with unit circulation up to sign around the hole. Prove that applying `W` and
  taking the discrete harmonic representative preserves the circulation.

## Downstream consumers

The curl space and commuting projection supply a conforming Maxwell discretization. The harmonic comparison
counts zero modes for spectral approximation. The face extensions give local bases for assembly.

## Scope and ownership

This roadmap owns the arbitrary-dimensional form families, their assembly, the Whitney comparison,
simultaneous projections for a compatible sequence, and mixed Hodge source-problem estimates with natural
boundary conditions. MixedAndNonconformingFiniteElements §6.2 owns the standalone Raviart–Thomas
projection pair and discrete inf-sup estimate. Reuse existing smoothing and projection results wherever
their hypotheses apply. Section 6.4 identifies the last square of the full cochain projection under this
roadmap's mesh hypotheses. It requires no separate construction of a vector projection pair.

Relative boundary conditions, fractional rates, the improved `L²` estimates of AFW10 Theorem 3.11,
eigenvalue estimates, elasticity and adaptive methods are outside scope.

**Prior formalization.** [archiebrowne/FEEC](https://github.com/archiebrowne/FEEC) develops polynomial
complexes, Whitney forms on a simplex, discrete stability, harmonic gaps and error estimates, overlapping
Layers 1, 3, 4 and 5. Its convergence theorems concern intervals and tensor-product boxes. Here the target
is the full range of compatible orders on simplicial meshes of Lipschitz polyhedra. Compare the interfaces
before implementation and coordinate with the author before any port. No code reuse is assumed.

## Exact supplier contracts

### From SobolevDifferentialForms

- §1.1 supplies the Gram fibre to §1.1 here. For §3.3 use its §§1.2 and 2.1 for the Hodge star and weak
  differentiation, §3.5 for both endpoint isometries and §3.7 for the weak divergence equivalence. The
  finite element identifications belong to §3.3 here.
- §§3.1, 3.4, 5.1 and 5.4 supply the domain, closed operator, trace and gluing criterion in §3.2. §§2.1
  and 4.1 supply restriction and weak pullback on each deformation image in §6.3.
- §6.1 supplies Hodge theory to §4.1. §§6.2 and 7.4 give the maximal complex, closed ranges and finite
  dimensional harmonics in §§7.1 and 7.3.

### From MixedAndNonconformingFiniteElements

§4.2 supplies simplex facet geometry in §3.2. §§4.1–4.3 and 6.1 supply the polynomial proxies, flux
interpolation and normal-continuous assembly in §3.3. Use §8.1 for the discrete Poincaré bound in
§4.2 and the mixed Hodge transfer in §5.2. Section 6.4 here compares the last square with the
standalone projection in the supplier's §6.2 under the mesh assumptions of this roadmap.

### From GalerkinMethodsAndLagrangeFiniteElements

Use §1.1 for solvability in §5.1, §§2.1–2.2 for reference cells, incidence and overlap in §§2.1, 3.1 and
6.1, and §2.2.1 for connected stars in §3.1. Use §§4.1–4.2 for scalar assembly in §§3.3, 6.1 and 7.2.
For §7.2 use §5.1 for interval nodal interpolation and §5.2 for Scott–Zhang at `p = 2`. Use §5.3
for the inverse estimates in §6.1.

### From SobolevPolynomialApproximation

Use §§1.2 and 1.6 for evaluated polynomial spaces and the scalar primitive in §§1.1–1.2. Use §1.3 for
compatible `Wkp` seminorms, §4.1 for local polynomial approximation and §5.1 for bounded point evaluation
in §7.2.

### From IncompressibleFluids

Use §1.1 for weak divergence against scalar test functions in §3.3.

### From EigenvalueApproximationAndAdaptiveFiniteElements

Use §1.2 for the distance gap and its orthogonal projection formula in §4.3, with directed gap from zero equal
to zero.

### From Mathlib

- Use `MvPolynomial.restrictTotalDegree`, `MvPolynomial.homogeneousSubmodule`, `MvPolynomial.funext` and
  `MvPolynomial.pderiv`. Use
  [`extDeriv`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/DifferentialForm/Basic.html#extDeriv),
  `extDerivWithin`, `extDeriv_extDeriv`, `extDeriv_pullback`, `ContinuousAlternatingMap.compContinuousLinearMap` and
  `OrthonormalBasis.exteriorPower` for Layers 1–2.
- Use `Affine.Simplex`, `convexHull`, `Module.Dual` and `MeasureTheory.Measure.euclideanHausdorffMeasure` for
  faces. For Layers 4–5 use
  [`LinearPMap`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/LinearPMap.html#LinearPMap),
  `LinearPMap.adjoint`, `LinearMap.IsProj`, `Submodule.starProjection` and `Metric.infDist`.
- Use `MeasureTheory.Lp` over `volume.restrict Ω`, `ContDiffBump`, `SmoothPartitionOfUnity`,
  `MeasureTheory.integral_integral_swap` and `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` in
  Layers 6–7.

### From Tau Ceti

- For Layers 1–3 use `TauCeti.Covector.coefficientCLM`, `Covector.inner_eq_sum` and
  `Covector.ofCovectorL`. The bundled `Covector.pullback` is for isometric equivalences. For general
  affine maps compose the underlying alternating map with the derivative. Use
  `TauCeti.extDeriv_pairedWedge` and `ContDiffOn.integral_extDerivWithin_fullSimplex` for Stokes on
  `TauCeti.fullSimplex`.
- In `TauCeti.SimplicialMesh` use `toSimplicialComplex`, `restrict_domainOpens`, `restrict_domain`,
  `ncard_cells_meeting_le` and `cellDiam_le_pow_mul_cellDiam_of_inter_nonempty`. Use
  `TauCeti.OrderedSimplicialChain.boundary` for incidence signs and
  `Set.IsLipschitzDomain.exists_segment_chain` for the path bound.
- In `LinearPMap` use `graphSpace`, `inner_toGraphSpace`, `harmonicSpaceEquivCohomology` and
  `mem_graph_hodgeLaplacian_iff`. Use `TauCeti.norm_le_of_cochainProjection` and
  `TauCeti.exists_mem_apply_eq_and_norm_le_of_cochainProjection` for graph estimates and
  `ContinuousLinearMap.bijective_iff_infSup` for the mixed system.

## References

### Tau Ceti implementations

The links below point to Tau Ceti revision `38ecd6e11b53`. Some of these implementations
postdate the revision pinned by this repository. Each section lists its prerequisites in its
*Needs* paragraph. `Suggested.lean` uses no declarations that require the newer revision.

- For §§3.1–3.2 see [connected stars](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/FiniteElement/ConnectedStars.lean),
  [simplex interiors](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/LipschitzDomain/Simplex.lean) and
  [the jump criterion](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/Jump.lean).
  The identification of `HForm` with the graph uses [`WpForm.value` and `WpForm.extDeriv`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/Wp.lean)
  and [`weakExtDerivPMap_apply_value`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/ClosedOperator.lean).
- For §3.3 see [`W1p.equivWpForm`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/Endpoints.lean),
  [`WpForm.valueEquivOfFinrankLE`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/Wp.lean),
  [the weak divergence equivalence](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/Divergence.lean),
  [`polynomial_deRham_exact`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/RingTheory/MvPolynomial/Nedelec.lean) and
  [`rtFamiliesL2` and `rtDivergenceGraph`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/CommutingProjection.lean).
- For §§5.1–5.2 see the [mixed Hodge form and space](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/Galerkin/Mixed/HodgeLaplacian.lean)
  `ContinuousLinearMap.mixedHodgeForm` and `ContinuousLinearMap.mixedHodgeSpace`. The estimates are
  `TauCeti.infSup_restrict_mixedHodgeForm` at the two full spaces and
  `TauCeti.infSup_restrict_mixedHodgeForm_of_cochainProjection` at the discrete ones.
- Section 6.4 corresponds to [projection correction](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Normed/Operator/ObliqueProjection.lean) and
  [`SimplicialMesh.exists_boundedCommutingProjection_div_one`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/Interval.lean)
  for the interval pair. See also the [graded interval obstruction](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/GradedInterval.lean)
  and the [higher-dimensional divergence square](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/BoundedProjection.lean).
- For the standalone pair see the [pressure reconstruction criterion](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/PressureReconstruction.lean).
  It characterizes the two projections independently of the simultaneous construction in §6.4.

### Literature and related Lean work

- **AFW10.** D. N. Arnold, R. S. Falk and R. Winther,
  [Finite element exterior calculus: from Hodge theory to numerical stability](https://arxiv.org/pdf/0906.4325),
  [Bulletin of the American Mathematical Society 47 (2010)](https://doi.org/10.1090/S0273-0979-10-01278-4).
  Theorem numbers use the preprint.
- **AFW06.** D. N. Arnold, R. S. Falk and R. Winther,
  [Finite element exterior calculus, homological techniques, and applications](https://www-users.cse.umn.edu/~arnold/papers/acta.pdf),
  Acta Numerica 15 (2006), 1–155.
- **AFW09.** D. N. Arnold, R. S. Falk and R. Winther,
  [Geometric decompositions and local bases for spaces of finite element differential forms](https://arxiv.org/pdf/0806.1255),
  Computer Methods in Applied Mechanics and Engineering 198 (2009), 1660–1672, §§4–5 on extension operators and
  dual decompositions.
- **CW.** S. H. Christiansen and R. Winther,
  [Smoothed projections in finite element exterior calculus](https://doi.org/10.1090/S0025-5718-07-02081-9),
  Mathematics of Computation 77 (2008), 813–829. Variable smoothing on shape-regular meshes.
- **EG.** A. Ern and J.-L. Guermond,
  [Mollification in strongly Lipschitz domains with application to continuous and discrete de Rham complex](https://arxiv.org/pdf/1509.01325),
  §§2–3, 5.2 and 6. Shrinking maps and variable-scale smoothing.
- **Arnold.** D. N. Arnold, *Finite Element Exterior Calculus*, CBMS-NSF 93, SIAM, 2018,
  Theorems 5.3–5.4 on stability.
- **Ern–Guermond I.** A. Ern and J.-L. Guermond, *Finite Elements I: Approximation and Interpolation*,
  Springer, 2021, Theorem 23.12, p. 296, for the divergence square.
- **Licht.** M. W. Licht, [Smoothed projections over weakly Lipschitz domains](https://arxiv.org/abs/1612.02756),
  §§7.2–7.3 on the mesh scale and boundary estimates.
- **Arnold–Guzmán.** D. N. Arnold and J. Guzmán, [Local L²-bounded commuting projections](https://arxiv.org/abs/2104.00184).
  The local alternative uses contractible extended stars and uniform patch bounds (Assumption 2.4).
  Layer 6 avoids those extra hypotheses.
- **Dupont.** J. L. Dupont, [Curvature and Characteristic Classes](https://doi.org/10.1007/BFb0065364),
  Lecture Notes in Mathematics 640, Springer, 1978, for the simplicial contraction.
- **Lunardon.** L. Lunardon, [Some remarks on Dupont contraction](https://arxiv.org/pdf/1807.02517), §§3–5. The
  homotopy convention there is projection minus identity.
- **Lean interfaces.** The
  [Zulip discussion of wedges](https://leanprover-community.github.io/archive/stream/116395-maths/topic/Properties.20of.20wedge.20product.20of.20differential.20forms.html)
  concerns continuous alternating maps and their product laws. Follow the proposed Mathlib interfaces
  for [zero and negation of alternating maps](https://github.com/leanprover-community/mathlib4/pull/45314),
  [`extDerivWithin_zero` and `extDerivWithin_neg`](https://github.com/leanprover-community/mathlib4/pull/45317)
  and [`Manifold.DifferentialForm` and its exterior derivative](https://github.com/leanprover-community/mathlib4/pull/45315).
