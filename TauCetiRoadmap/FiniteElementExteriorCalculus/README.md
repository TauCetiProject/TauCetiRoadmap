# Roadmap: Finite element exterior calculus

**Summary.** Which finite element spaces preserve both the differential equations and the topology of a domain?
On a triangulated planar ring, a curl-free field can have nonzero circulation around the hole. The discrete
problem must retain exactly one independent class of such fields modulo gradients.

This roadmap builds full and trimmed polynomial differential forms, their face moments and the compatible
simplicial de Rham complexes. For a closed Hilbert complex, finite dimensional subcomplexes admitting uniformly
graph-norm bounded cochain projections give uniformly stable mixed approximations of the Hodge Laplacian. The
error is bounded by best approximation of the flux, solution and harmonic component, with a correction for the
discrepancy of the harmonic spaces.

For the maximal weak exterior derivative on a fixed bounded Lipschitz polyhedral domain, construct these
projections with uniform square-integrable bounds. Use conforming shape-regular simplicial meshes of fixed
compatible orders. In one dimension bound the ratio of adjacent lengths. Prove that inclusion induces an
isomorphism on cohomology on every mesh. For square-integrable loads prove convergence in the two graph norms
and the harmonic component's square-integrable norm as the maximum cell diameter tends to zero.

SobolevDifferentialForms supplies weak differentiation, gluing and continuous Hodge theory.
MixedAndNonconformingFiniteElements supplies the polynomial vector spaces and discrete Poincaré estimate.
GalerkinMethodsAndLagrangeFiniteElements supplies meshes, variational solvability and scalar interpolation. The
gap from EigenvalueApproximationAndAdaptiveFiniteElements measures harmonic approximation.

Layers 1–3 build polynomial spaces, local elements and assembled complexes. Layers 4–5 establish the abstract
stability and error theory independently of the mesh construction. Layer 6 constructs the projections. Layer 7
compares cohomology and derives convergence and rates.

## Conventions

- Work over $\mathbb R$. Take $E_n$ to be `EuclideanSpace ℝ (Fin n)` with Lebesgue measure and the standard
  orientation. Use `TauCeti.Covector E k` with its Gram norm and evaluate via `ofCovector`. The increasing
  coordinate wedges are orthonormal. Use the shuffle wedge with $\mathrm{vol}(e_1,\ldots,e_n)=1$.
- Put $P_r^k=\mathcal P_r\Lambda^k$ and $T_r^k=\mathcal P_r^-\Lambda^k$. Use total degree, $P_r^k=0$ for $r<0$
  and $T_r^k=0$ for $r<1$, including $T_0^0=0$ in moment tables. Test the bounds before natural subtraction.
  Terms outside the form degrees $0,\ldots,n$ are zero. Model degree lowering by $k+1\to k$ and a separate zero
  endpoint.
- Count the whole simplex among its faces. Use its intrinsic dimension and parametrize $[a_0,\ldots,a_m]$ by the
  affine map taking $0,e_1,\ldots,e_m$ to these vertices. Order global vertices once and use this order for face
  homotopies. Deleting position $i$ gives sign $(-1)^i$, counting from zero.
- Use `TauCeti.SimplicialMesh n`, $n\ge1$, with closed cells $K$, diameters $h_K$ and $h=\max_K h_K$
  (`meshSize`). On bare meshes assume `HasConnectedStars` for facet assembly. In domain results
  `domainOpens` equals a fixed nonempty bounded polyhedral open set $\Omega$ satisfying
  `Set.IsLipschitzDomain` (locally one side of a Lipschitz graph). Deduce connected stars in §3.1.
  For estimates assume `IsShapeRegular`, $h_K\le 2\sigma r_{\rm in}(K)$. In dimension one assume
  $h_K\le\tau h_L$ for every ordered pair of adjacent intervals, uniformly over the sequence.
  A fixed mesh gives a constant sequence. No nesting is needed.
- Quantify constants before the meshes and functions. Family bounds may depend on $\Omega,n,\sigma$, fixed
  orders and the stated $\tau$. Display dependence on any free smoothing parameter. Best errors use
  `Metric.infDist`.
- AFW06 and AFW10 refer to the linked texts in References. The prose specifies the targets. Lean sketches
  illustrate interfaces.

## Layer 1: Polynomial differential forms

### 1.1 Coefficients and exterior differentiation

For $r\ge0$ define $P_r^k(E_n)$ as the submodule of covector fields whose evaluations on constant tuples are
polynomial functions of degree at most $r$. Take $P$ to be
`TauCeti.polynomialsDegLE (Fin n) r` in the construction below.

```lean
import TauCeti.Analysis.InnerProductSpace.Covector

namespace TauCetiRoadmap.FiniteElementExteriorCalculus
open TauCeti

noncomputable def formsWithCoeffs (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (k : ℕ)
    (P : Submodule ℝ (E → ℝ)) : Submodule ℝ (E → Covector E k) :=
  ⨅ v : Fin k → E, P.comap
    ({ toFun := fun u x => Covector.coefficientCLM v (u x)
       map_add' := by intros; funext x; simp
       map_smul' := by intros; funext x; simp } : (E → Covector E k) →ₗ[ℝ] (E → ℝ))

end TauCetiRoadmap.FiniteElementExteriorCalculus
```

Give the linear equivalence with tuples of `MvPolynomial.restrictTotalDegree` indexed by increasing $k$-tuples,
extensionality, basis independence and injectivity of restriction to any nonempty open set even modulo
almost-everywhere equality. Prove $\dim P_r^k=\binom nk\binom{n+r}n$ for $r\ge0$ and decompose it by homogeneous
coefficient degree into $H_s^k$, $0\le s\le r$.

Show that $\sum_{j,I}\partial_j u_I\,dx^j\wedge dx^I$ evaluates to `extDeriv` of $\sum_I u_I dx^I$. Bundle
$d:P_r^k\to P_{r-1}^{k+1}$, including the zero map on constants. Prove $d^2=0$, the graded product rule and the
wedge degree bound $r+s$ for factors of degrees at most $r,s$. AFW10 §5.1.1.

*Needs:* SobolevDifferentialForms §1.1; SobolevPolynomialApproximation §1.2; Mathlib `MvPolynomial.pderiv`,
`extDeriv`; Tau Ceti `Covector.coefficientCLM`, `TauCeti.extDeriv_pairedWedge`.

**Checks.** $d(x\,dy-y\,dx)=2\,dx\wedge dy$. In dimension zero only constant scalars remain. On the empty open
set restriction loses even the constants.

### 1.2 Koszul contraction and trimmed spaces

Set $(\kappa_a u)_x=\iota_{x-a}u_x$, inserting in the first slot, zero on scalars. Write $\kappa=\kappa_0$.
Prove linearity, graded Leibniz, $\kappa_a^2=0$, $\kappa_a-\kappa_b=\iota_{b-a}$ and
$\kappa H_s^k\subseteq H_{s+1}^{k-1}$. Euler's identity gives $(d\kappa+\kappa d)u=(s+k)u$ on $H_s^k$. For
$s+k>0$ prove the two terms divided by $s+k$ are complementary projections onto the exact and Koszul images
respectively. Deduce the homogeneous primitive $\kappa u/(s+k)$ of a closed form, then sum. In degree zero the
residual is evaluation at the origin. In degree one compare with the scalar primitive of constant coefficient
zero.

For $r\ge1$ define $T_r^k=P_{r-1}^k+\kappa P_{r-1}^{k+1}$. Prove independence of centre, directness with second
summand replaced by $\kappa H_{r-1}^{k+1}$, and the test
$u\in T_r^k\iff (u\in P_r^k\ \land\ \kappa u\in P_r^{k-1})$. Derive

$$
P_{r-1}^k\subseteq T_r^k\subseteq P_r^k,\quad
T_r^0=P_r^0,\quad T_r^n=P_{r-1}^n\ (n>0),\quad
\dim T_r^k=\binom{r+k-1}k\binom{n+r}{n-k}.
$$

A closed member of $T_r^k$ lies in $P_{r-1}^k$, by applying the homogeneous identity to its highest part. AFW06
Theorems 3.1–3.4, AFW10 Theorems 5.1–5.4.

*Needs:* §1.1; SobolevPolynomialApproximation §1.6; Mathlib `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`; Tau
Ceti `MvPolynomial.existsUnique_mem_restrictTotalDegree_pderiv_eq`.

**Checks.** For $x\,dy$ the two terms are $d(xy)$ and $x\,dy-y\,dx$. Their sum is $2x\,dy$. Both vanish for $1$.
On a triangle $T_1^1$ has basis $dx,dy,x\,dy-y\,dx$.

### 1.3 Affine traces and the compatible sequences

For $F(x)=Bx+b$ between Euclidean spaces prove functoriality of pullback, compatibility with wedge and $d$, and
$F^*\kappa_{F(a)}=\kappa_a F^*$. Hence both families are preserved. For an affine embedding prove surjectivity
of trace by an affine left inverse, transitivity, and vanishing above face dimension.

For $r\ge1$ prove $dP_r^k=dT_r^k=P_{r-1}^{k+1}\cap\ker d=T_r^{k+1}\cap\ker d$ by §1.2. Fix terminal degree
$s\ge0$ and put $A^n=P_s^n$. Reading backwards, a target $P_t^{k+1}$ requires source index $r=t+1$, a target
$T_t^{k+1}$ requires $r=t$. Choose either source $P_r^k,T_r^k$ at that index, writing $P_r^0$ in degree zero.
This defines a **compatible sequence**. Prove exactness augmented by constants on a cell and on each face after
restriction and truncation at its dimension. AFW10 §§5.1.3–5.1.4, (73), (76).

*Needs:* §1.2; Mathlib `extDeriv_pullback`, `ContinuousAlternatingMap.compContinuousLinearMap`; Tau Ceti
`Covector.ofCovectorL`.

**Checks.** $P_1^0\to P_1^1\to P_0^2$ on a triangle fails exactness since $x\,dx$ has no affine primitive. For
$s=0$ in three dimensions the all-trimmed choice has dimensions $4,6,4,1$. On $z=0$ the trace of $dz$ vanishes.

## Layer 2: Face moments and canonical interpolation

### 2.1 Oriented integration and the two moment systems

Transport `ContDiffOn.integral_extDerivWithin_fullSimplex` along ordered face maps. Prove linearity, the
permutation sign, affine reparametrization, evaluation at a vertex and agreement of positively oriented unit
volume with Euclidean Hausdorff measure. With pullbacks implicit on faces, for $C^1$ forms of degrees $k,m-k-1$
near an $m$-face $f$ prove

$$
\int_f du\wedge q=\sum_{i=0}^m(-1)^i\int_{f_i}u\wedge q
                    -(-1)^k\int_f u\wedge dq .
$$

For each $m$-face $f$, $m\ge k$, use $q\mapsto\int_f\operatorname{tr}_f u\wedge q$ in the dual of the indicated
test space, for $r\ge1$.

| Trial space | Test space on $f$ |
| --- | --- |
| $P_r^k$ | $T_{r+k-m}^{m-k}(f)$ |
| $T_r^k$ | $P_{r+k-m-1}^{m-k}(f)$ |

Use `faceMoment` with the trace first and the test second. For $P_0^n$ use just the cell integral.
On a point use evaluation. Construct the linear map to the product of
these duals. Give its change-of-order formula including pullback of test polynomials. Restriction selects the
corresponding blocks. AFW06 §§4.1, 4.5–4.6, 4.9 and AFW10 Theorem 5.5.

*Needs:* §1.3; GalerkinMethodsAndLagrangeFiniteElements §2.1; Tau Ceti `fullSimplex`,
`ContDiffOn.integral_extDerivWithin_fullSimplex`; Mathlib `Module.Dual`,
`MeasureTheory.Measure.euclideanHausdorffMeasure`.

**Checks.** $\int_{[a,b]}du=u(b)-u(a)$. Reversing two vertices of the standard triangle changes the integral of
$dx\wedge dy$ from $1/2$ to $-1/2$. On a triangle $P_1^1$ has two moments per edge, $T_1^1$ one, and $T_2^1$ has
six edge and two interior moments.

### 2.2 Unisolvence and face extensions

Prove the moment map is a linear equivalence. On an $m$-simplex put $t=r+k-m$.

1. For $u\in P_r^k$ with zero traces opposite vertices $1,\ldots,m$, show the coefficient of $d\lambda_I$ in
   coordinates $\lambda_1,\ldots,\lambda_m$ is $p_I\prod_{j\notin I,\,j\ge1}\lambda_j$ with $p_I\in P_t^0$.
   Testing against signed complementary wedges with coefficients $p_I$ proves separation by **full** $P_t^{m-k}$
   tests, by positivity in the interior.
2. If all proper traces vanish, the stated interior moments force $du=0$. For $k<m$, integrate by parts against
   $P_t^{m-k-1}$, whose derivatives lie in $P_{t-1}^{m-k}$, allowed for either family. Apply step 1 to $du$ with
   indices $r-1,k+1$. In top degree closedness is automatic.
3. For a trimmed trial use §1.2 and step 1 at degree $r-1$. For a full trial, exact tests pair to zero by
   Stokes. Prove $P_t^{m-k}=T_t^{m-k}+dP_{t+1}^{m-k-1}$ for $t\ge1$ by §1.2. If $t=0$ then $m-k=r>0$ and all
   constant tests are exact. For $t<0$ step 1 already gives zero. Thus step 1 applies in every case.

Treat the terminal constant top form directly by its integral. Induct on face dimension and separately sum the
test dimensions with face counts $\binom{n+1}{m+1}$ to obtain bijectivity. Invert to give the dual basis and
reconstruction. Extend a face bubble (zero proper traces) by zeroing all other blocks. Prove restriction to
larger faces respects extension and restriction to faces not containing the given face is zero. Deduce the
direct sum by faces and extension of compatible boundary data. AFW06 Lemmas 4.5–4.7, 4.11 and Theorems 4.8–4.10,
4.12–4.14, AFW09 §§4–5.

*Needs:* §2.1; Mathlib `LinearEquiv.ofBijective`, `Module.finrank`.

**Checks.** The quadratic scalar bubble space on a triangle is zero. The cubic one is spanned by
$\lambda_0\lambda_1\lambda_2$, with integral $1/120$ on the standard triangle. Boundary data alone miss this
coefficient.

### 2.3 Canonical interpolants

Define $I_K^k$ by matching all moments of a continuous form. Prove linearity, reproduction, naturality under
affine simplex **isomorphisms**, compatibility with face restriction, and a uniform-norm bound on the reference
cell. For $C^1$ inputs prove $dI_K^k=I_K^{k+1}d$ for all four transitions in §1.3. For a target moment on an
$m$-face put $t=r+k-m$. Its test lies in $T_t^{m-k-1}$ or $P_t^{m-k-1}$. Its derivative lies in $P_{t-1}^{m-k}$
and its facet traces in $P_t^{m-k-1}$. Both fit either source's moments. Apply §2.1 to the interpolation error.
Include terminal $P_0^n$ by Stokes with test $1$. Identify top interpolation with the cellwise orthogonal $L^2$
projection. AFW06 Lemma 4.24 and Theorem 5.2.

*Needs:* §§2.1–2.2.

**Checks.** On $[0,1]$ the linear interpolant of $x^2$ has derivative equal to the mean of $2x$. Smooth bumps
equal to one at zero and supported in $[0,1/j]$ relative to the interval ($j\ge2$) converge to zero in $L^2$ but
their interpolants equal $1-x$. This rules out an $L^2$-bounded extension.

## Layer 3: From local elements to global complexes

### 3.1 Assembly and canonical interpolation

Let $A_h^k$ be the families $u_K\in A^k(K)$ with identical tangential pullbacks on common faces. Identify this
space with one dual moment block per global face, using the global ordering on both sides. Sum the block
dimensions and construct the dual basis supported in closed face stars. Give the change of coordinates under
vertex reordering.

For a Lipschitz domain obtain `HasConnectedStars` from
`TauCeti.SimplicialMesh.hasConnectedStars_of_isLipschitzDomain`. Use connected stars to show that
matching on shared facets suffices. At a relative interior point of a common face take a chain of
incident cells joined across facets and prove that each intervening facet contains the whole face.
Deduce matching on that face by restricting along the chain. Prove closure under cellwise $d$.
Assemble $I_h$ on compatible piecewise continuous forms and prove commutation on compatible piecewise smooth
forms (each piece smooth on a neighbourhood of its closed cell). AFW06 §§5.1–5.2, AFW10 §5.2.

*Needs:* §2.3; GalerkinMethodsAndLagrangeFiniteElements §2.2; Tau Ceti `SimplicialMesh.toSimplicialComplex`,
`SimplicialMesh.HasConnectedStars`, `SimplicialMesh.hasConnectedStars_of_isLipschitzDomain`.

**Checks.** Two triangles sharing an edge have four vertex and five Whitney edge unknowns. Reversing the common
edge negates its integral in both local descriptions, leaving the assembled field unchanged.

### 3.2 Realization in the weak complex

Map broken polynomial families to $W^k=L^2\Lambda^k(\Omega)$ by their values on open cells. Prove injectivity,
and compute inner products by summing over cells. Use
`Affine.Simplex.isLipschitzDomain_interior_closedInterior` for each full-dimensional cell and apply the
gluing criterion with a separate representative on each closed cell. Identify the approximate tangent
with the facet direction on relative interiors and show that lower-dimensional intersections are
surface-null. A shared facet's relative interior lies in $\Omega$ by the opposite half-space descriptions.
Continuity upgrades almost-everywhere tangential equality to polynomial equality.

Deduce that the broken field lies in $V^k=H\Lambda^k(\Omega)$ exactly when it assembles, with weak $d$ equal to
cellwise $d$. For necessity first restrict the weak derivative to each open cell. Prove sufficiency also for
compatible piecewise smooth forms. Write $V_h^k$ for the image of $A_h^k$ in $V^k$, $S_h^k$ for its value image
in $W^k$. Prove finite dimensionality and closedness in the respective norms and identify the graph of the
restricted derivative. Construct the graph and value subspaces of `exists_realizations`.
Identify `TauCeti.HForm` isometrically with the graph space of `TauCeti.weakExtDerivPMap`
by value and derivative. AFW06 Lemma 5.1, AFW10 Theorem 5.7.

*Needs:* §3.1; SobolevDifferentialForms §2.1, §3.1, §3.4, §5.1, §5.4; MixedAndNonconformingFiniteElements §4.2;
Tau Ceti `Affine.Simplex.isLipschitzDomain_interior_closedInterior`, `SimplicialMesh.restrict_domainOpens`,
`SimplicialMesh.restrict_domain`, `TauCeti.hasWeakExtDerivOn_sign_smul_iff`.

**Checks.** On a planar domain meeting $x=0$, apply `TauCeti.hasWeakExtDerivOn_sign_smul_iff`.
The form $\operatorname{sign}(x)\,dx$ has matching tangential traces and weak derivative zero since
$dx\wedge dx=0$. Replacing $dx$ by $dy$ gives a singular derivative on the interface since
$dx\wedge dy\ne0$.

### 3.3 Classical elements and vector proxies

Use `TauCeti.W1p.equivWpForm` at $p=2$ to identify the assembled zero-forms with continuous Lagrange
elements of the same degree. Under `TauCeti.WpForm.valueEquivOfFinrankLE` identify the assembled
top forms with broken polynomials times volume.

For $n\ge2$ use $v\mapsto\iota_v\mathrm{vol}$ to identify $T_r^{n-1}$ with Raviart–Thomas order
$r-1$. For a facet oriented by a chosen normal first, trace gives the normal flux. For a positively ordered cell
and an interior one-form test $\eta$ the wedge equals $(-1)^{n-1}\eta(v)\mathrm{vol}$. Thus the moment
conditions give the existing flux interpolant. Identify assembled families with `rtFamilies` using one normal
per shared facet. For $n=1$ the proxy is scalar multiplication of the unit $0$-form, $RT_k=P_{k+1}$
with matching endpoint values, and divergence is differentiation.

Verify $\iota_v\mathrm{vol}=\star v^\flat$ with the chosen orientation. Apply
`Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn` to identify the graph of
weak $d$ in degree $n-1$ with the divergence graph on $L^2$ fields. Restrict this identification to
the assembled Raviart–Thomas space and recover `rtDivergenceGraph` without assuming a full weak gradient.

In three dimensions use $v^\flat$ in degree one. Identify $T_r^1$ with Nédélec order $r-1$ by the highest
homogeneous part's $x\cdot v=0$ test. Intertwine the trimmed sequence with `TauCeti.polynomial_deRham_exact`.
For invertible $F(x)=Bx+b$ derive pullbacks $B^{\mathsf T}(v\circ F)$ and $\det(B)B^{-1}(v\circ F)$ in degrees
one and two. Identify assembled one-forms with the tangentially continuous space. Show the weak curl equation is
$\int w\cdot\phi=\int v\cdot\operatorname{curl}\phi$ for all compactly supported smooth vector tests. Match both
graph norms. AFW10 §§4.1–4.2, 5.2.

*Needs:* §3.2; GalerkinMethodsAndLagrangeFiniteElements §4.1, §4.2; MixedAndNonconformingFiniteElements
§§4.1–4.3, §6.1; SobolevDifferentialForms §1.2, §3.5, §3.6; IncompressibleFluids §1.1;
Tau Ceti `W1p.equivWpForm`, `WpForm.valueEquivOfFinrankLE`,
`Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn`,
`SimplicialMesh.mem_rtDivergenceGraph_of_hasWeakDivergenceOn`.

**Checks.** Across $z=0$ a nonzero jump parallel to $e_3$ is allowed in $H(\mathrm{curl})$ and excluded in
$H(\mathrm{div})$. A nonzero jump parallel to $e_1$ reverses this. A reflection negates the volume form.

### 3.4 The Whitney isomorphism

From the finite vertex set and faces of `M.toSimplicialComplex` form the corresponding
`AbstractSimplicialComplex`. Prove that its ordered cells are exactly the ordered mesh faces. Take real cochains
to be the dual of `TauCeti.OrderedSimplicialChain`, with coboundary dual to its boundary. Define $R$ by
integrating a compatible piecewise smooth $k$-form on each oriented $k$-face. For $f=[i_0,\ldots,i_k]$ define
$W$ of its dual generator on a containing cell by

$$
w_f=k!\sum_{j=0}^k(-1)^j\lambda_{i_j}\,
 d\lambda_{i_0}\wedge\cdots\wedge\widehat{d\lambda_{i_j}}\wedge
 \cdots\wedge d\lambda_{i_k},
$$

and by zero elsewhere. See `whitneyValue` and `reduce_whitney`. This is $k!$ times AFW06 (4.3),
so the oriented integral on $f$ is one. Prove trace
compatibility, $w_f\in T_1^k$, $\int_g w_f=\delta_{fg}$ for globally ordered faces, $Rd=\partial^*R$ and
$dW=W\partial^*$. Deduce $RW=1$, $WR=I_h$ for the Whitney sequence, and a cochain isomorphism onto that
sequence. Prove its inclusion in every compatible sequence and the retraction by $WR$. AFW06 Theorem 4.1, AFW10
§5.6.

*Needs:* §3.1; Tau Ceti `OrderedSimplicialChain.boundary_single_one`,
`OrderedSimplicialChain.boundary_boundary`; Mathlib `Module.Dual`.

**Checks.** On $[0,e_1,e_2]$, $w_{12}=x\,dy-y\,dx$ integrates to one on $[e_1,e_2]$ and zero on the other edges.
Its derivative is $2\,dx\wedge dy$, whose integral is one. Omitting the factorial in degree two breaks $RW=1$.

## Layer 4: Approximation of Hilbert complexes

### 4.1 Domain spaces and subcomplexes

Use successive closed densely defined `LinearPMap` differentials on real Hilbert spaces $W^j$ with
$\operatorname{ran}d^{j-1}\subseteq\ker d^j$ and closed ranges. Write $V^j$ for the graph space of $d^j$, with
$\|v\|_V^2=\|v\|^2+\|dv\|^2$ and unmarked norm in $W$. Set $Z^j=\ker d^j$, $B^j=\operatorname{ran}d^{j-1}$ and
$\mathfrak H^j=Z^j\cap(B^j)^\perp$. Use the library equivalence with ordinary cohomology. Prove that
$d:V^j\to V^{j+1}$ has norm at most one. Transport the orthogonal splitting to the graph domain. In particular,
$P_B,P_{\mathfrak H},P_Z$ take $V$ into itself and the graph and ambient pairings agree against cycles.

Give a continuous linear equivalence between $V^j\cap(Z^j)^\perp$ and $B^{j+1}$ via $d$, with inverse bounded by
the graph Poincaré constant $c_P\ge1$. Convert an ambient inequality with constant $c$ to $c_P=\sqrt{1+c^2}$.
For finite dimensional subspaces $V_h^j\le V^j$ preserved by $d$, construct the restricted complex using the
inherited $W$ inner products. Write $S_h^j$ for the image in $W^j$ under graph projection onto the value
coordinate. Identify its cycles $Z_h=Z\cap V_h$, boundaries $B_h=dV_h^{j-1}$ and harmonics
$\mathfrak H_h=Z_h\cap B_h^\perp$ in the ambient space. AFW10 §§3.1.3, 3.3.

*Needs:* SobolevDifferentialForms §6.1; Tau Ceti `LinearPMap.graphSpace`, `LinearPMap.inner_toGraphSpace`,
`LinearPMap.harmonicSpaceEquivCohomology`, `LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm`.

**Checks.** For multiplication by $2$ on $\mathbb R$ the sharp ambient and graph constants are $1/2$ and
$\sqrt5/2$. With zero differential the graph and ambient norms coincide and all vectors are harmonic if the
incoming map is zero.

### 4.2 Cochain projections and cohomology

Use bounded linear $\pi^j:V^j\to V^j$ with image in $V_h^j$, fixing it and satisfying $d\pi^j=\pi^{j+1}d$. Use
the same map in a shared degree. Show that ambient projections onto $S_h^j$ commuting on the domains restrict to
graph projections, bounded by the larger of the two successive ambient bounds. Establish $B_h^j=B^j\cap V_h^j$
via the following single square.

```lean
import Mathlib.LinearAlgebra.Projection
import TauCeti.NumericalAnalysis.Galerkin.CochainProjection

namespace TauCetiRoadmap.FiniteElementExteriorCalculus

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

Apply the library lifting and Poincaré results to $d:V^j\to V^{j+1}$, using $\|dv\|_V=\|dv\|$. In particular the
discrete graph constant is at most $c_P\|\pi^j\|$ (enlarge to at least one in stability estimates). Construct
the induced quotient maps. Projection after inclusion is identity, so inclusion is injective on cohomology. If
$\|q-\pi^jq\|<\|q\|$ for every nonzero harmonic $q$, prove both maps are isomorphisms by testing
$\pi^jq\in B_h^j$ against $q$. AFW10 Theorems 3.4 and 3.6.

*Needs:* §4.1; Tau Ceti `TauCeti.norm_le_of_cochainProjection`,
`TauCeti.exists_mem_apply_eq_and_norm_le_of_cochainProjection`; Mathlib `LinearMap.IsProj`.

**Checks.** With zero differential on $\mathbb R^2$, projection onto one axis loses a class. For $d(x,y)=x$ and
discrete line $\mathbb R(1,1)$ mapping to $\mathbb R$, orthogonal projection sends $(1,0)$ to $(1/2,1/2)$ and
fails commutation with the identity on the target.

### 4.3 The harmonic gap

Measure gaps in the ambient space. Define $\mu_h=\|(1-\pi^k)|_{\mathfrak H^k}\|_{\mathfrak H^k\to W^k}$. Use the
operator norm so $\mu_h=0$ on a zero harmonic space. Prove

$$
\begin{aligned}
\|q-P_{\mathfrak H_h}q\|&\le\|q-\pi^k q\| &&(q\in\mathfrak H),\\
\|q_h-P_{\mathfrak H}q_h\|&\le
 \|(1-\pi^k)P_{\mathfrak H}q_h\| &&(q_h\in\mathfrak H_h),\\
\operatorname{gap}(\mathfrak H,\mathfrak H_h)&\le\mu_h .
\end{aligned}
$$

For the second line, $\pi(q_h-P_{\mathfrak H}q_h)$ is a discrete boundary. Use this orthogonality before
Cauchy–Schwarz. For finite dimensional harmonics, pointwise convergence of the projections on harmonics gives
$\mu_h\to0$ by expanding on an orthonormal basis. AFW10 Theorem 3.5.

*Needs:* §4.2; EigenvalueApproximationAndAdaptiveFiniteElements §1.2.

**Checks.** For $a\in\mathbb R$ take the complex $\mathbb R\to\mathbb R^2\to0$ with $t\mapsto(t,0)$. Use
discrete spaces $0,\mathbb R(a,1),0$ and middle projection $(x,y)\mapsto(ay,y)$. Then $\mu_h=|a|$ and the gap is
$|a|/\sqrt{1+a^2}$. For $a\ne0$ a discrete harmonic vector need not be harmonic.

## Layer 5: The mixed Hodge Laplacian

### 5.1 Continuous equations and stability

Use §4.1 and let $d_0:V^{k-1}\to V^k$, $d_1:V^k\to V^{k+1}$ be the graph-space differentials. Take
$X=V^{k-1}\times V^k\times\mathfrak H^k$ with the inherited product maximum norm. Given $f\in W^k$, find
$(\sigma,u,p)\in X$ such that for all $(\tau,v,q)\in X$, with ambient pairings,

$$
\begin{aligned}
(\sigma,\tau)-(d\tau,u)&=0,\\
(d\sigma,v)+(du,dv)+(p,v)&=(f,v),\\
(u,q)&=0.
\end{aligned}
$$

Use `ContinuousLinearMap.mixedHodgeForm` for $B$ on $V^{k-1}\times V^k\times V^k$.
Identify `ContinuousLinearMap.mixedHodgeSpace` at $\top,\top$ with $X$. Expand `mixedHodgeForm_apply`.
Subtracting $(d_0\sigma,d_0\tau)_V$ from $(\sigma,\tau)_V$ recovers the ambient flux pairing.
Graph pairings against boundaries and harmonic fields reduce to ambient ones. Hence on these triples the
form adds the first two left sides and subtracts the third, also for tests with a different closed multiplier.

Apply `TauCeti.infSup_restrict_mixedHodgeForm` at $\top,\top$. Use §4.1 for contractivity, a bounded lift
of each boundary and Poincaré on the kernel complement. The kernels and boundary space are closed, so the
orthogonal projections exist. For a common bound $c_P\ge1$ obtain
$\|B(x,\cdot)|_X\|\ge(3(1+c_P^2)+1)^{-1}\|x\|_X$.
Use $B(y,x)=B(Jx,Jy)$ for $J(\sigma,u,p)=(\sigma,-u,p)$ to separate the other slot. Apply
Banach–Nečas–Babuška to obtain the continuous linear solution operator and $\|x\|_X\le C\|f\|$.

Recover $p=P_{\mathfrak H}f$, $\sigma=(d^{k-1})^*u$ and $\Delta u=f-p$ with $u\perp\mathfrak H$. Verify both
adjoint domains from the test equations and prove the converse with `LinearPMap.hodgeLaplacian`. AFW10
(18)–(22), Theorems 3.1–3.2.

*Needs:* §4.1; GalerkinMethodsAndLagrangeFiniteElements §1.1; Tau Ceti
`TauCeti.infSup_restrict_mixedHodgeForm`, `ContinuousLinearMap.bijective_iff_infSup`,
`LinearPMap.mem_graph_hodgeLaplacian_iff`.

**Checks.** If $f$ is harmonic the triple is $(0,0,f)$. Dropping the constraint permits every harmonic translate
of $u$. In degree zero the incoming variable is absent.

### 5.2 Discrete equations and harmonic constraints

For a family as in §4.2 with $\|\pi^j_h\|_{V\to V}\le M$ in the relevant degrees, use the three equations of
§5.1 on $X_h=V_h^{k-1}\times V_h^k\times\mathfrak H_h^k$. Identify this space with
`ContinuousLinearMap.mixedHodgeSpace` at the two discrete subspaces. Restrict the same
`ContinuousLinearMap.mixedHodgeForm`. Apply `TauCeti.infSup_restrict_mixedHodgeForm_of_cochainProjection`
(Arnold, Theorem 5.4) with $C=c_PM$. Verify that the middle and next projections fix the two discrete
images. Finite dimensionality gives the required projections onto discrete cycles and boundaries.
Repeat the slot argument of §5.1 and convert the maximum to a sum with factor at most three. Obtain
unique solvability and
$\|\sigma_h\|_V+\|u_h\|_V+\|p_h\|\le C(c_P,M)\|f\|$. With adjoints in the discrete ambient inner products prove
$p_h=P_{\mathfrak H_h}f$, $\sigma_h=d_h^*u_h$ and $\Delta_h u_h=P_{S_h^k}f-p_h$.

Prove the following kernel test by testing with the unknowns. In the homogeneous first two equations with
$p_h=0$ and no third equation, precisely $(0,q_h)$ with $q_h\in\mathfrak H_h$ solve the system. Thus with
derivative matrices $D_j$ and mass matrices $M_j$ the harmonic space is the simultaneous kernel of $D_k$ and
$D_{k-1}^{\mathsf T}M_k$. AFW10 (31), Theorem 3.8 and Lemma 3.10.

*Needs:* §4.2, §5.1; MixedAndNonconformingFiniteElements §8.1; Tau Ceti
`TauCeti.infSup_restrict_mixedHodgeForm_of_cochainProjection`; Mathlib `LinearMap.toMatrix`, `Matrix.transpose`.

**Checks.** With incoming column $(1,1)^{\mathsf T}$, outgoing zero and $M_k=\operatorname{diag}(1,2)$, $(2,-1)$
is harmonic and $(1,-1)$ is not.

### 5.3 Quasi-optimality with the harmonic correction

Under §5.2, for $w\in V^j$ put $E_h(w)=\inf_{v_h\in V_h^j}\|w-v_h\|_V$. With $C$ depending only on the
continuous Poincaré and uniform graph projection bounds prove the estimate of AFW10 Theorem 3.9
(`mixed_quasiOptimal`).

$$
\|\sigma-\sigma_h\|_V+\|u-u_h\|_V+\|p-p_h\|
 \le C\bigl(E_h(\sigma)+E_h(u)+E_h(p)+\mu_h E_h(P_Bu)\bigr).
$$

Here $E_h(p)$ uses the whole degree-$k$ space. First prove $B(x-x_h,y_h)=-(u,q_h)$ for $y_h=(\tau_h,v_h,q_h)$.
Bound the error using discrete stability, arbitrary discrete comparison triples and $\|P_{\mathfrak H_h}u\|$.
Compare $p$ with $P_{\mathfrak H_h}p$ by §4.3. For a unit $q_h\in\mathfrak H_h$ prove
$(u,q_h)=(P_Bu-\pi P_Bu,q_h-P_{\mathfrak H}q_h)$. Use §4.3 and $\|(1-\pi)w\|_V\le(1+M)E_h(w)$ to conclude.
Deduce convergence if $E_h(w)\to0$ for every $w$ in the two graph spaces, since $\mu_h\le1+M$.

*Needs:* §4.3, §5.2; Mathlib `Metric.infDist`.

**Checks.** In the tilted-line example of §4.3 take $f=(1,0)$. Then $\sigma=1$, $u=(1,0)$ and $p=0$, while
$u_h=0$ and $p_h=a(a,1)/(1+a^2)$. Thus the residual against a discrete harmonic test can be nonzero even when
$f$ is a boundary.

## Layer 6: Uniformly bounded cochain projections

### 6.1 Scaling and face neighbourhoods

For $F_K:\widehat K\to K$ the reference map show $\|F_K^*u\|_{2,\widehat K}\simeq h_K^{k-n/2}\|u\|_{2,K}$ and
the uniform norm counterpart with exponent $k$. Use fixed bases of reference moment tests. Bound
$\|I_K u\|_{2,K}$ by $C h_K^{n/2-k}$ times the largest absolute moment of $F_K^*u$. For fixed-degree polynomial
inputs deduce $\|I_Ku\|_{2,K}\le C\|u\|_{2,K}$ by norm equivalence, and use scalar inverse estimates to bound
$\|v\|_{\infty,K}+h_K\|\nabla v\|_{\infty,K}$ by $C h_K^{-n/2}\|v\|_{2,K}$. AFW06 §§5.3–5.4.

Let $\omega_K$ be the union of cells meeting $K$. Derive bounded overlap by counting incident cells at its
vertices. Compare diameters on the patch by connected stars and shape regularity in $n\ge2$, and
directly by the adjacent-length bound in $n=1$. For fixed $A>0$ and all
sufficiently small $\epsilon>0$, the $A\epsilon h_K$ neighbourhood of $K$ in $\overline\Omega$ lies in
$\omega_K$. More precisely, if all barycentric coordinates of $x$ within a face $f$ exceed $C_A\epsilon$, every
cell within $A\epsilon h_K$ of $x$ contains $f$. Bound the exceptional strip by $C\epsilon$ times the face
measure. At vertices the strip is empty.

Use global linear hats. For a vertex of $K$ their gradients are bounded by $C/h_K$ on the star and vanish
elsewhere. Sum along short polygonal paths in $\Omega$ cut by cell faces and pass to the closure. A positive
value forces vertex incidence. For the neighbourhood claim use a coordinate at least $1/(n+1)$. This adapts the
geometry in AFW06 Lemma 5.5 to graded meshes.

*Needs:* §3.1; GalerkinMethodsAndLagrangeFiniteElements §2.1, §2.2, §4.1, §5.3; Tau Ceti
`Affine.Simplex.cellJacobian`, `SimplicialMesh.ncard_cells_meeting_le`,
`Set.IsLipschitzDomain.exists_segment_chain`.

**Checks.** Under $F(x)=hx$ a constant $k$-covector pulls back with factor $h^k$. In dimension one two intervals
of lengths $1$ and $\delta$ have shape constant one regardless of their diameter ratio.

### 6.2 A smooth local scale and inward deformations

Construct a smooth positive $g_h$ on a neighbourhood of $\overline\Omega$ with $c h_K\le g_h\le C h_K$ on each
cell and $\|Dg_h\|_\infty\le C$. Interpolate the minimum incident diameter at vertices. Use §6.1 to bound its
slopes and global Lipschitz constant (for distant points use boundedness). Extend preserving the Lipschitz
constant, clamp between the minimum and maximum diameters and convolve at a sufficiently small fixed multiple of
the minimum diameter. Prove the comparisons using the Lipschitz error. As in Licht, Lemma 7.7,
smooth the scale itself. A jump in its derivative can make the regularized pullback discontinuous.

Construct a smooth bounded inward field $b$ with bounded derivative and constants $a,t_0>0$ such that
$x+t(b(x)+a\overline B_1)\subset\Omega$ for $x\in\overline\Omega$ and $0<t<t_0$. In a finite cover by Lipschitz
graph charts choose inward vertical directions with a common cone margin on smaller charts. Add an interior
patch and combine by a smooth partition of unity. Prove the inclusion for the combination by taking successive
steps of lengths $t$ times the weights at $x$, with the same ball perturbation in each step. Keep the partial
sums inside every active chart by the support margins. Use the positive distance to the boundary on the interior
patch. Use the inward deformation of EG §2.1, Lemma 2.1.

For $|y|\le1$ put $\Phi_y(x)=x+\epsilon g_h(x)(b(x)+ay)$. Prove that, for one uniform upper bound on $\epsilon$,
these maps send the closure into $\Omega$, move points of $K$ by at most $C\epsilon h_K$, and are smooth
diffeomorphisms from $\Omega$ onto their images with $\|D\Phi_y-I\|\le C\epsilon$ and uniformly bounded inverse
derivatives. For injectivity bound the Lipschitz constant of the displacement by $C\epsilon<1$. AFW10 §5.5, CW
§§3–5 and EG §6.

*Needs:* §6.1; Tau Ceti `Set.IsLipschitzDomain`; Mathlib `SmoothPartitionOfUnity`, `ContDiffBump`, Lipschitz
extension, convolution and the inverse function theorem.

**Checks.** On the unit interval take $b(x)=1-2x$ on $[0,1]$ and $a=1/2$. For $0<t<1/2$ the image stays in
$[t/2,1-t/2]$. Pure translations cannot give this property at both endpoints.

### 6.3 Smoothing by averaging pullbacks

Fix a nonnegative smooth kernel $\rho$ supported in the open unit ball with integral one. Define for every
degree

$$
\mathcal R_{\epsilon,h}^k u=\int \rho(y)\,\Phi_y^*u\,dy,\qquad
Q_{\epsilon,h}^k=I_h^k \mathcal R_{\epsilon,h}^k.
$$

Prove independence of representatives and smoothness near the closure by changing variables from $y$ to
$z=\Phi_y(x)$ at fixed $x$. Write the resulting kernel with Jacobian $(a\epsilon g_h(x))^{-n}$ and the
alternating pullback of $D\Phi_y(x)$. Prove differentiation under the integral on a neighbourhood where the
supports stay inside $\Omega$. Establish uniform $L^2$ boundedness of $\mathcal R$ by change of variables at
fixed $y$, and

$$
\|\mathcal R_{\epsilon,h}u\|_{\infty,K}
 \le C(\epsilon h_K)^{-n/2}\|u\|_{2,\omega_K},\qquad
\|Q_{\epsilon,h}u\|_{2,K}
 \le C\epsilon^{-n/2}\|u\|_{2,\omega_K}.
$$

For $u\in V^k$ prove $d\mathcal R^ku=\mathcal R^{k+1}du$ using restriction to each image, weak pullback and the
weak test identity under the integral. Deduce $dQ^ku=Q^{k+1}du$. On a fixed mesh prove
$\mathcal R_{\epsilon,h}u\to u$ in $L^2$ as $\epsilon\downarrow0$ by density of compactly supported smooth
coefficients and the uniform bound. By commutation this holds also in graph norm. AFW10 §5.5, CW §§3–5 and EG
Lemmas 3.1–3.2, Theorem 3.3. Use EG §§5.2 and 6 for variable-scale shrinking, with §6.2 supplying a
smooth scale and the pullback acting in every degree.

*Needs:* §§6.1–6.2, §3.2; SobolevDifferentialForms §2.1, §4.1; Mathlib Bochner integration, Fubini, change of
variables and differentiation under the integral.

**Checks.** $\mathcal R^0$ fixes constants. For a coordinate function $x_i$, $d\mathcal R^0x_i$ is the average
of the $i$th rows of $D\Phi_y$. Averaging the coefficients of $dx_i$ without the pullback matrix generally gives
a different answer.

### 6.4 Near-identity estimate and correction

Use the interval pair below for $n=1$. For $n\ge2$ prove for $v_h\in S_h^k$ that

$$
\|(1-Q_{\epsilon,h}^k)v_h\|_{2,K}\le C\epsilon\|v_h\|_{2,\omega_K}.
$$

Subtract each reference moment of $v_h$ using reproduction. Off the strip in §6.1 the displaced point lies in a
cell containing the face. Compare with that cell's value at the original point. Only the tangential values must
agree. Use the inverse gradient bound on the displacement and multilinearity with $\|D\Phi_y-I\|\le C\epsilon$
on the pushed tangents. On the strip use the uniform inverse bound times the strip measure. Scale back and sum
squares by bounded overlap. For boundary faces show explicitly that displaced points remain inside
$\Omega$ and all comparisons off the strip are within a single closed cell. This addresses the boundary
issue in Licht, Remark 7.12. Compare AFW06 Lemmas 5.4–5.5, CW §5 and EG Lemma 6.1.

Choose one $\epsilon$ for all degrees and meshes with $\|(1-Q^k)|_{S_h^k}\|\le1/2$. Prove $Q^k|_{S_h^k}$
invertible with inverse norm at most two. Set $\pi_h^k=(Q^k|_{S_h^k})^{-1}Q^k$, included in $W^k$. Prove it
fixes $S_h^k$, has that range and is uniformly bounded on $W^k$. For $u\in V^k$ prove $d\pi_h^ku=\pi_h^{k+1}du$
by applying $Q^{k+1}$ to both sides and using injectivity on $S_h^{k+1}$. Give the graph restriction and uniform
bound (`exists_uniform_projections`). AFW06 Theorem 5.6, AFW10 Theorem 5.9 and CW Corollary 5.3.

**Compatibility with Raviart–Thomas elements.** In dimension one every compatible sequence reduces to
$P_{k+1}^0\to P_k^1$. For `exists_uniform_projections` use
`SimplicialMesh.exists_boundedCommutingProjection_div_one` with the adjacent-length bound $\tau$.
Transport the pair through §3.3 to get the two cochain projections with the same uniform bound.
The smoothing in §6.3 still applies to weak cycles in §7.1.

For $n\ge2$, when the sequence ends in $T_{k+1}^{n-1}\to P_k^n$, transport the last two
projections through §3.3. Show that they project onto `rtFamiliesL2 k` and
`brokenPolyLp 2 k` and send weak divergence pairs into `rtDivergenceGraph`. Use
`mem_rtFamiliesL2_iff` and `mem_rtDivergenceGraph_iff` to recover the cellwise identities.
These are the properties of the pair in `SimplicialMesh.exists_boundedCommutingProjection_div`
on shape-regular meshes with connected stars. Here the same flux projection must also commute
with the preceding differential.

*Needs:* §§6.1–6.3, §3.3, §4.2; Tau Ceti `ContinuousLinearMap.exists_isProj_of_mul_norm_le`,
`ContinuousLinearMap.exists_commutingProjection_of_mul_norm_le`, `SimplicialMesh.mem_rtFamiliesL2_iff`,
`SimplicialMesh.mem_rtDivergenceGraph_iff`, `SimplicialMesh.exists_boundedCommutingProjection_div_one`,
`SimplicialMesh.exists_isShapeRegular_not_exists_bounded_divergence_projection`.

**Checks.** If $Q=3P/4$ for a projection $P$, correction gives $P$. The corrected top map cannot in general be
the orthogonal projection of §2.3. On one interval with Whitney elements that would force the slope of the
projected scalar to equal the endpoint difference. The bumps in §2.3 contradict $L^2$ boundedness since slope is
bounded on the finite dimensional affine space.

The one-dimensional grading hypothesis matters even for Whitney elements. On $(-1,1)$ put a cell of
length $0<\delta<1$ at the centre and one interval on each side. Let $v_w$ rise linearly from zero to
one across the central interval of width $w$, constant outside. The scalar projection fixes $v_\delta$.
For $w=\sqrt\delta$, $\|v_w-v_\delta\|_2=(w-\delta)/\sqrt{12w}$. If both projection norms are bounded
by $C$, endpoint evaluation on the two outer affine pieces bounds the change in the middle endpoint
difference by $O(C\delta^{1/4})$. Commutation bounds that difference for the projected $v_w$ by
$C\sqrt\delta\,\|v_w'\|_2=C\delta^{1/4}$. Hence $1\le C' C\delta^{1/4}$ for a fixed $C'$.
Thus shape regularity alone cannot give the uniform bounds. For the obstruction at every fixed
Raviart–Thomas order use `SimplicialMesh.exists_isShapeRegular_not_exists_bounded_divergence_projection`.

## Layer 7: Cohomology, approximation and convergence

### 7.1 Cohomology on a fixed mesh

**Discrete comparison.** On an ordered $m$-simplex let $h_i$ pull back along $(t,x)\mapsto(1-t)x+t a_i$, insert
$\partial_t$ first and integrate from zero to one. Set $h_i=0$ on functions. Prove
$dh_i+h_i d=\operatorname{ev}_{a_i}-1$ with evaluation by the constant map. For compatible piecewise smooth
forms set

$$
H u=-\sum_{p=0}^{m-1}\sum_{i_0<\cdots<i_p}
w_{i_0\ldots i_p}\wedge h_{i_p}\cdots h_{i_0}u .
$$

The sum is empty for a vertex. Prove smoothness on closed cells and compatibility with face restriction. Terms
involving an absent vertex have zero Whitney trace. Prove $dH+Hd=1-WR$ by pairing the vertex-deletion terms with
the derivatives of the Whitney forms. Identify the remaining iterated integrals with face integrals by
parametrizing a face as successive cones, keeping the insertion vector $a_i-x$ fixed during pullback at $x$ and
excluding the degenerate parameter faces of measure zero. Use Dupont's contraction with the opposite sign.
For the polynomial identity see Lunardon §§3–5, especially Lemma 3.7 and Theorems 3.8, 4.3 and 5.1.
Prove the smooth extension here by differentiation under the integral and Stokes.

On $A_h^\bullet$ use $I_hH$ as the homotopy, since $I_h$ fixes both $A_h^\bullet$ and its Whitney subcomplex.
Thus $R$ and $W$ induce inverse isomorphisms with simplicial cohomology. In degree zero identify one constant
per vertex-edge component.

*Needs:* §2.1, §3.4; Mathlib interval integration, differentiation under the integral and change of variables.

**Weak comparison.** Prove that inclusion of the assembled complex into the maximal weak complex induces an
isomorphism in every degree (`inclusion_iso`). Injection follows from the bounded retraction. For
surjectivity smooth a weak cycle $z$ at fixed mesh by §6.3 as $\epsilon\downarrow0$.
The smooth cycles satisfy
$z_\epsilon-WRz_\epsilon=dHz_\epsilon$ weakly by gluing. Pass to the limit in the closed sum
$B^k+W(\ker\partial^*)$ of a closed space and a finite dimensional one. This proves the conclusion of AFW10 §5.6
without evaluating any face integral on an arbitrary $L^2$ representative.

On harmonic representatives identify the isomorphism as $P_{\mathfrak H}|_{\mathfrak H_h}$ with inverse
$P_{\mathfrak H_h}\pi_h|_{\mathfrak H}$, independent of the chosen projection. Conclude exactness in a positive
degree iff simplicial cohomology vanishes there.

*Needs:* §3.2, §3.4, §4.2, §6.3, §6.4; SobolevDifferentialForms §6.2, §7.4.

**Checks.** On $[0,1]$, $H(g\,dx)(x)=\int_0^x g(t)\,dt-x\int_0^1g(t)\,dt$, so $H(d(x^2))=x^2-x$. On a single
simplex only the constant class survives.

### 7.2 Ambient and graph approximation

Let $a_j$ be the largest degree of full polynomials contained in $A^j$. It equals $r$ for $P_r^j$ and $T_r^0$,
and $r-1$ for $T_r^j$ with $j>0$. Let $|w|_m$ be the Euclidean norm of the vector of coordinate $W^{m,2}$
seminorms, with $|w|_0=\|w\|$. For integers $0\le m\le a_j+1$ and coefficients in $W^{m,2}$ prove

$$
\|w-\pi_h^jw\|\le(1+\|\pi_h^j\|)\inf_{z_h\in S_h^j}\|w-z_h\|
\le C h^m |w|_m .
$$

In one dimension and $m\ge1$ use GalerkinMethodsAndLagrangeFiniteElements §5.1 for the continuous
scalar interpolant of degree $a_0$ at the Lagrange nodes, including both endpoints. Set $p=2$, the
supplier's regularity index to $m$ and its error derivative order to zero. Point evaluation is bounded
since $1<2m$. Sum the squared cell estimates. For top forms use the cellwise $L^2$ projection and
polynomial approximation on intervals, including degree zero. Neither step needs a global grading bound.

In higher dimensions for $m\ge1$ apply Scott–Zhang coefficientwise with degree $\max(1,a_j)$ and
the supplier's index $m-1$. When $a_j\ge1$ its continuous result belongs to the assembled space.
When $a_j=0$ we have $m=1$. Apply $I_h$ to the piecewise linear result $v$.
Subtract the cell mean and use §6.1, reproduction of constants and scalar
approximation by constants to get $\|v-I_Kv\|_{2,K}\le Ch_K\|\nabla v\|_{2,K}$. Sum and use the Scott–Zhang
gradient estimate at index zero. For $m=0$ use stability. This proves the integer bounds in AFW10 Theorem 5.9 by
an alternative to the Clément estimate in Theorem 5.8.

Deduce strong convergence for all $w\in W^j$ by density as $h\to0$. For $w\in V^j$, $j<n$, use commutation to
prove the same convergence for $dw$ and the bound $\|d(w-\pi_h^jw)\|\le Ch^t|dw|_t$ for $0\le t\le a_{j+1}+1$
when the coefficients of $dw$ belong to $W^{t,2}$. Thus the projections converge in graph norm on every domain
vector.

*Needs:* §3.1, §6.1, §6.4; GalerkinMethodsAndLagrangeFiniteElements §4.2, §5.1, §5.2;
SobolevPolynomialApproximation §1.3, §4.1, §5.1; Mathlib density of smooth compactly supported
functions in `MeasureTheory.Lp`.

**Checks.** For $P_r^0\to T_r^1$ the scalar and derivative orders for smooth inputs are $r+1$ and $r$. Whitney
one-forms on a triangle contain all constants but miss $x\,dx$, so their full polynomial degree is zero.

### 7.3 Convergence of the mixed Hodge method

For the maximal weak complex and $f\in L^2\Lambda^k(\Omega)$ prove uniform stability, the estimate of §5.3 and
convergence of all three unknowns as $h\to0$ without extra regularity. Deduce $\mu_h\to0$ and gap convergence by
finite dimensionality. For $1\le m\le a_k+1$, if every harmonic $q$ has coefficients in $W^{m,2}$ with
$|q|_m\le A\|q\|$, prove $\mu_h\le CAh^m$.

With integer indices and the respective coefficient regularities of §7.2, write $A_j(w;m,t)=h^m|w|_m+h^t|dw|_t$,
omitting the derivative term at the top. Using $dp=dP_Bu=0$, bound the left side of §5.3 by

$$
C\left(A_{k-1}(\sigma;m_\sigma,t_\sigma)+A_k(u;m_u,t_u)
+h^{m_p}|p|_{m_p}+\mu_h h^b|P_Bu|_b\right),
\qquad 0\le m_p,b\le a_k+1 .
$$

Omit the flux term at $k=0$. For $T_r^\bullet$ deduce order $h^r$ if the coefficients of the applicable terms
$\sigma,d\sigma,u,du,p,P_Bu$ belong to $W^{r,2}$. Use AFW10 Theorems 3.5, 3.9 and §5.6. Compare
AFW06 Theorem 7.4 for quasi-optimality, Corollary 7.5 for rates and Theorem 7.10 for rates under
domain regularity. The displayed estimate assumes the indicated coefficient regularity directly.

*Needs:* §4.3, §5.3, §7.2; SobolevDifferentialForms §6.2, §7.4.

**Checks.** For $k=0$ on a connected domain the mean-zero Neumann problem has $p$ equal to the mean of $f$. For
$f=1$ both solutions have $u=0,p=1$. At top degree $(du,dv)$ vanishes identically.

## Worked examples

- **One interval (§7.3).** On $(0,1)$ with the Whitney pair, $k=0$ and $f=x-1/2$, verify $p=p_h=0$,
  $u=x^2/4-x^3/6-1/24$ and $u_h=(x-1/2)/12$. Check the mean and both endpoint derivatives of $u$. Test the
  discrete equation against $1$ and $x$.
- **A tetrahedron (§§3.4, 5.2).** On $[0,e_1,e_2,e_3]$ compute the Whitney derivative matrices as transposed
  incidence matrices. Verify ranks $3,3,1$, zero consecutive products and harmonic dimensions $1,0,0,0$.
- **A square ring (§7.1).** Join corresponding vertices of concentric aligned squares of sides two and four,
  then split each quadrilateral along a diagonal. For eight vertices, sixteen edges and eight triangles verify
  incidence ranks $7,8$ by a spanning tree and triangle elimination from the boundary. Deduce dimensions $1,1,0$
  for every compatible order and the weak complex. Orient a simple dual path from the inner to the outer
  boundary. Its signed crossings of primal edges, including both boundary edges, give a cocycle with unit
  circulation up to sign around the hole. Prove that applying $W$ and taking the discrete harmonic
  representative preserves the circulation.

## Downstream consumers

The curl space and commuting projection supply a conforming Maxwell discretization. The harmonic comparison
counts zero modes for spectral approximation. The face extensions give local bases for assembly.

## Scope and ownership

This roadmap owns the arbitrary-dimensional form families, their assembly, the Whitney comparison, simultaneous
projections for a compatible sequence, and mixed Hodge source-problem estimates with natural boundary
conditions. MixedAndNonconformingFiniteElements §6.2 owns the standalone Raviart–Thomas projection
pair and discrete inf-sup estimate. Reuse existing smoothing and projection results wherever their
hypotheses apply. Section 6.4 identifies the last square of the full cochain projection under this
roadmap's mesh hypotheses. It requires no separate construction of a vector projection pair.

Relative boundary conditions, fractional rates, the improved $L^2$ estimates of AFW10 Theorem 3.11,
eigenvalue estimates, elasticity and adaptive methods are outside scope.

**Prior formalization.** [archiebrowne/FEEC](https://github.com/archiebrowne/FEEC) develops polynomial
complexes, Whitney forms on a simplex, discrete stability, harmonic gaps and error estimates, overlapping
Layers 1, 3, 4 and 5. Its convergence theorems concern intervals and tensor-product boxes. Here the target
is the full range of compatible orders on simplicial meshes of Lipschitz polyhedra. Compare the interfaces
before implementation and coordinate with the author before any port. No code reuse is assumed.

## Exact supplier contracts

### From SobolevDifferentialForms

- §1.1 supplies the Gram fibre to §1.1 here. For §3.3 use §§1.2 and 2.1 for the Hodge star and weak
  differentiation, §3.5 for the scalar and top-degree isometries, and the weak divergence equivalence
  in Tau Ceti's implementation of §3.6. Section 3.3 identifies the finite element subspaces under these maps.
- §§3.1, 3.4, 5.1 and 5.4 supply the domain, closed operator, trace and gluing criterion in §3.2. §§2.1 and 4.1
  supply restriction and weak pullback on each deformation image in §6.3.
- §6.1 supplies Hodge theory to §4.1. §§6.2 and 7.4 give the maximal complex, closed ranges and finite
  dimensional harmonics in §§7.1 and 7.3.

### From MixedAndNonconformingFiniteElements

§4.2 supplies simplex facet geometry in §3.2. §§4.1–4.3 and 6.1 supply the polynomial proxies, flux
interpolation and normal-continuous assembly in §3.3. Use §8.1 through the library's discrete Poincaré bound in §4.2
and mixed Hodge transfer in §5.2. For the divergence square in §6.4 use the Tau Ceti declarations
below with their dimension-specific mesh hypotheses.

### From GalerkinMethodsAndLagrangeFiniteElements

Use §1.1 for solvability in §5.1, §§2.1–2.2 for reference cells, incidence and overlap in §§2.1, 3.1 and 6.1,
§§4.1–4.2 for scalar assembly in §§3.3, 6.1 and 7.2, §5.1 for interval nodal interpolation and §5.2 for
Scott–Zhang at $p=2$ in §7.2. Use §5.3 for the inverse estimates in §6.1.

### From SobolevPolynomialApproximation

Use §§1.2 and 1.6 for evaluated polynomial spaces and the scalar primitive in §§1.1–1.2. Use §1.3 for compatible
`Wkp` seminorms, §4.1 for local polynomial approximation and §5.1 for bounded point evaluation in §7.2.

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

- For Layers 1–3 use `TauCeti.Covector.coefficientCLM`, `Covector.inner_eq_sum` and `Covector.ofCovectorL`. The
  bundled `Covector.pullback` is for isometric equivalences. For general affine maps compose the underlying
  alternating map with the derivative. Use `TauCeti.extDeriv_pairedWedge` and
  `ContDiffOn.integral_extDerivWithin_fullSimplex` for Stokes on `TauCeti.fullSimplex`.
- In `TauCeti.SimplicialMesh` use `toSimplicialComplex`, `restrict_domainOpens`, `restrict_domain`,
  `ncard_cells_meeting_le` and `cellDiam_le_pow_mul_cellDiam_of_inter_nonempty`. Use
  `TauCeti.OrderedSimplicialChain.boundary` for incidence signs and `Set.IsLipschitzDomain.exists_segment_chain`
  for the path bound.
- For §3.1 use
  [`TauCeti.SimplicialMesh.hasConnectedStars_of_isLipschitzDomain`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/FiniteElement/ConnectedStars.lean)
  to pass from the domain hypothesis to facet connectivity. For §3.2 use
  [`Affine.Simplex.isLipschitzDomain_interior_closedInterior`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Sobolev/LipschitzDomain/Simplex.lean)
  to apply the trace and gluing results on simplex interiors.
- Use [`TauCeti.hasWeakExtDerivOn_sign_smul_iff`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Sobolev/DifferentialForm/Jump.lean)
  for the jump check in §3.2. In §3.3 use
  [`TauCeti.W1p.equivWpForm`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Sobolev/DifferentialForm/Endpoints.lean)
  and [`TauCeti.WpForm.valueEquivOfFinrankLE`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Sobolev/DifferentialForm/Wp.lean)
  at the endpoints. Apply
  [`Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Sobolev/DifferentialForm/Divergence.lean)
  with Lebesgue measure, then use `SimplicialMesh.mem_rtDivergenceGraph_of_hasWeakDivergenceOn`
  for the discrete graph.
- In `LinearPMap` use `graphSpace`, `inner_toGraphSpace`, `harmonicSpaceEquivCohomology` and
  `mem_graph_hodgeLaplacian_iff`. Use `TauCeti.norm_le_of_cochainProjection` and
  `TauCeti.exists_mem_apply_eq_and_norm_le_of_cochainProjection` for graph estimates and
  `ContinuousLinearMap.bijective_iff_infSup` for the mixed system.
- On Tau Ceti's **main branch**, use the [mixed Hodge API](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/Galerkin/Mixed/HodgeLaplacian.lean)
  in §§5.1–5.2. It supplies `ContinuousLinearMap.mixedHodgeForm`, `ContinuousLinearMap.mixedHodgeSpace`,
  `TauCeti.infSup_restrict_mixedHodgeForm` and `TauCeti.infSup_restrict_mixedHodgeForm_of_cochainProjection`.
- Also on **main**, use
  [`WpForm.value`, `WpForm.extDeriv` and `weakExtDerivPMap_apply_value`](https://github.com/TauCetiProject/TauCeti/tree/main/TauCeti/Analysis/Sobolev/DifferentialForm)
  for §3.2,
  [`TauCeti.polynomial_deRham_exact`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/RingTheory/MvPolynomial/Nedelec.lean)
  and
  [`rtFamiliesL2` and `rtDivergenceGraph`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/CommutingProjection.lean)
  for §§3.3 and 6.4, and
  [projection correction](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Normed/Operator/ObliqueProjection.lean)
  for §6.4. Apply the commuting-pair result to the graph of the discrete differential. Uniqueness of the inverse
  on its range makes adjacent squares agree.
- For §6.4 use the following results in `TauCeti.SimplicialMesh` on **main**.
  [`exists_boundedCommutingProjection_div_one`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/Interval.lean)
  supplies the interval pair. The need for a mesh restriction follows from
  [`exists_isShapeRegular_not_exists_bounded_divergence_projection`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/GradedInterval.lean).
  For $n\ge2$ compare the last square with
  [`exists_boundedCommutingProjection_div`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/BoundedProjection.lean).
- For a characterization of the standalone pair see
  [`TauCeti.SimplicialMesh.exists_commutingProjection_iff_exists_pressureReconstruction`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/PressureReconstruction.lean).
  The criterion asks for an $L^2$-bounded linear reconstruction $R$ of broken pressures in $H^1_0$
  that preserves their moments and satisfies $\|\nabla Rq\|_2\le C\|P_{RT}\nabla Rq\|_2$, where
  $P_{RT}$ is the $L^2$-orthogonal projection onto the flux space. The simultaneous construction
  in §§6.1–6.4 is independent of this criterion.

## References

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
- **Arnold–Guzmán.** D. N. Arnold and J. Guzmán, [Local $L^2$-bounded commuting projections](https://arxiv.org/abs/2104.00184).
  The local alternative uses contractible extended stars and uniform patch bounds (Assumption 2.4).
  Layer 6 avoids those extra hypotheses.
- **Dupont.** J. L. Dupont, [Curvature and Characteristic Classes](https://doi.org/10.1007/BFb0065364),
  Lecture Notes in Mathematics 640, Springer, 1978, for the simplicial contraction.
- **Lunardon.** L. Lunardon, [Some remarks on Dupont contraction](https://arxiv.org/pdf/1807.02517), §§3–5. The
  homotopy convention there is projection minus identity.
- **Lean interfaces.** The
  [Zulip discussion of wedges](https://leanprover-community.github.io/archive/stream/116395-maths/topic/Properties.20of.20wedge.20product.20of.20differential.20forms.html)
  concerns continuous alternating maps and their product laws. Mathlib
  [#45314](https://github.com/leanprover-community/mathlib4/pull/45314),
  [#45317](https://github.com/leanprover-community/mathlib4/pull/45317) and
  [#45315](https://github.com/leanprover-community/mathlib4/pull/45315) address elementary exterior derivative
  operations and manifold forms. Follow Mathlib's interfaces for these operations.
