# Roadmap: Weyl’s tube formula and curvature measures

**Summary.** Compute tube volumes from the differential of the normal
exponential map. For compact smooth submanifolds without boundary in Euclidean
space, prove that sufficiently small tube volumes are polynomials with intrinsic
curvature coefficients in every codimension. Prove the space-form version and
Federer’s local formula for closed sets of positive reach. Bound normal
images even past the first self-intersection by averaging over affine slices.

RiemannianGeometry supplies the immersion and Jacobi equations.
GeometricMeasureTheory supplies area and coarea. Layers 1–2 integrate the
Euclidean Jacobian. Layer 3 gives the all-radius bound. Layers 4–5 extend
the ambient metric and the regularity of the base in separate directions.

## Conventions

Let $M^m\hookrightarrow E^n$ be a smooth compact embedded manifold without boundary
in a finite-dimensional real inner product space, $c=n-m>0$. Write $\omega_a$ for
the volume of the Euclidean unit ball in dimension $a$, with $\omega_0=1$.
Prove that there is a radius $r_0>0$ such that for every $0<r<r_0$,

$$
\operatorname{vol}_n\{y:\exists x\in M,\ \|y-x\|<r\}
=\omega_c r^c\sum_{q=0}^{\lfloor m/2\rfloor}
\frac{r^{2q}}{\prod_{a=1}^q(c+2a)}
\int_M K_{2q}\,dV_M.
$$

The densities below are intrinsic, with $K_0=1$ and $K_2$ half the scalar curvature.
No orientation or global normal frame is assumed. The reference is
[Weyl, *On the volume of tubes*](https://doi.org/10.2307/2371513), Euclidean case.
A second target bounds the image of a normal disc bundle at **every** radius by
curvature integrals of affine sections. This also applies to noncompact submanifolds.

## Layer 1: Normal coordinates and measure

### 1.1 Normal addition

Use second countable Hausdorff manifolds, the induced metric, and the orthogonal
normal bundle. Compare the smooth tubular neighbourhood with the normal-bundle
construction discussed on [Lean Zulip](https://leanprover-community.github.io/archive/stream/217875-Is-there-code-for-X%3F/topic/The.20Thom.20isomorphism.20for.20a.20normal.20bundle.html). Identify its Euclidean fibres with the normal spaces in Tau Ceti’s
[TubularNeighborhood.NearestPoint](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Geometry/Manifold/TubularNeighborhood/NearestPoint.lean).
For $F(x,v)=x+v$, prove invertibility of the differential at the zero section.
In the compact case extract a uniform disc radius on which $F$ is a diffeomorphism
onto the metric thickening. Identify the inverse as nearest point and residual
vector, prove uniqueness and smoothness and give the corresponding closed-disc
statement at each strictly smaller radius. Use the empty union for an empty base.

*Needs:* GeometricTopology §1.5 and RiemannianGeometry R5a.

### 1.2 Bundle integration

Construct iterated integration over the base density and Euclidean normal fibres,
including their unit spheres with surface mass $c\omega_c$ (counting both signs for
$c=1$). Prove frame independence, the chart formula with base Gram determinant,
agreement with normalized Hausdorff measure, polar disintegration and change of
variables under fibre isometries. Give nonnegative and absolutely integrable signed
versions. Use a countable disjoint Borel refinement of charts to count each base
point once. Prove measurability in the Lebesgue completion for images of Borel sets.

*Needs:* §1.1, DifferentialGeometry §5.5a and GeometricMeasureTheory §2.3.

### 1.3 The tube Jacobian

Take $\langle S_v X,Y\rangle=\langle B(X,Y),v\rangle$ for the second fundamental
form $B$. Show that the normal connection contributes an off-diagonal block in
the differential of $F$, giving absolute Jacobian $|\det(I-S_v)|$. Apply the area
formula with multiplicity on every Borel part of the disc bundle, using compact
chart exhaustion to justify local Lipschitz bounds. On an injective nonsingular
disc bundle remove the absolute value by continuity along rays. For arbitrary
radii deduce an upper bound for image volume, including over restricted base sets.

*Needs:* §1.2.

## Layer 2: Integrating the determinant

### 2.1 Moments and coefficients

Use the coefficient convention in [Suggested.lean](Suggested.lean), `sigma` and
`sigma_smul`. Define $\sigma_i(A)=[t^i]\det(I-tA)$ for endomorphisms. Prove invariance under
conjugation, the signed principal-minor and exterior-power trace formulas,
homogeneity and vanishing above dimension. Prove the unit-ball moment formula.
Odd moments vanish. For $2q$ coordinate factors, sum products of Kronecker deltas
over pair partitions, multiplied by $\omega_c/\prod_{a=1}^q(c+2a)$.
Prove the constants by rotational invariance, contraction and radial integration.
Include dimension one and the empty product. Recover `normalBall_secondMoment`
and the even-term integration identity `normalBall_det`.

*Needs:* Mathlib matrix determinants, polynomial coefficients and Euclidean volume.

### 2.2 Intrinsic contractions

In an orthonormal tangent frame write $R_{ab}^{ij}=\langle R(e_a,e_b)e_j,e_i\rangle$,
positive on the sectional diagonal of the unit sphere. With repeated indices summed
and the generalized delta the determinant of the matrix of ordinary deltas, set

$$
K_{2q}=\frac{1}{4^q q!}
\delta^{a_1\ldots a_{2q}}_{b_1\ldots b_{2q}}
\prod_{\ell=1}^q R_{a_{2\ell-1}a_{2\ell}}^{b_{2\ell-1}b_{2\ell}}.
$$

Prove frame independence, smoothness and naturality under local isometries. Expand
the determinant in minors, integrate each homogeneous term over the normal ball
and use the Gauss equation on each paired pair of second fundamental forms. Derive
the displayed constants including the pairing multiplicity. Obtain the formula
pointwise in the base, before integration.

*Needs:* §§1.3, 2.1.

### 2.3 Weyl’s formula

Prove the opening equality, also for the part with nearest point in any specified
Borel subset of $M$. Show that the outer normal sphere bundle has null image, so
the closed tube has the same volume. Recover the base volume as the leading limit
and prove uniqueness of all coefficients. Check finite point sets, a closed space
curve of length $L$ giving $\pi r^2L$, and a round two-sphere of radius $a$ in
three-space giving $8\pi a^2r+8\pi r^3/3$ for $r<a$.

*Needs:* §2.2.

## Layer 3: Absolute curvature and affine slices

### 3.1 Bounds without injectivity

Drop compactness. For a Borel base part $D$ define
$A_i(D)=\int_D\int_{S(N_x)}|\sigma_i(S_\nu)|\,d\nu\,dV_M$ with values in the
extended nonnegative reals. Prove additivity on disjoint parts, isometry invariance
and scaling of degree $m-i$. Bound the volume of $F$ on normal discs of radius
$r>0$ over $D$ by $\sum_{i=0}^m A_i(D)r^{c+i}/(c+i)$. For a closed embedded
submanifold prove coverage of its metric tube by minimizing distance. For a cut
of the base retain the normal image, since closest points on an artificial boundary
can have nonnormal residuals.

*Needs:* §§1.3, 2.1.

### 3.2 The signed angular identity

Fix $0\le i\le m$, $j=c+i$, $k=n-j$, a tangent plane $T$, its normal space $N$,
a unit $\nu\in N$ and a symmetric endomorphism $A$ of $T$. Average over $j$-planes
$H$ with invariant probability. Put $B=P_H|_N$, $J=\sqrt{\det(B^*B)}$ and
$V=T\cap H$. Prove integrability and the identity

$$
\int \frac{J^2}{\|B\nu\|^j}\det(-P_V A|_V)\,dH
=\frac{\omega_j\omega_k}{\binom nj\omega_n}\sigma_i(A).
$$

Use zero on rank-deficient projections. Prove the scalar moment by conditioning
on the projected unit vector and evaluating the remaining Gram determinant,
and the signed minor average by invariance under rotations of $T$. Check $k=0$.
Retain cancellation until the signed identity has been obtained.

*Needs:* §3.1 and IntegralGeometryOfConvexBodies §§4.1–4.3.

### 3.3 Section curvature and the tube estimate

For offsets $b\in H^\perp$ use Lebesgue measure divided by $\omega_k$. Prove
transversality for almost every offset, compute the shape operator of the slice in
$H+b$ by compression and division by $\|B\nu\|$, and prove that projected normal
directions have spherical Jacobian $J/\|B\nu\|^c$. Combine with the offset coarea
Jacobian $J$. Prove joint measurability in orthogonal matrix, point and normal using
chart derivatives. Apply Tonelli to nonnegative densities, treating positive and
negative parts separately before passage to a countable atlas.

For $D\subseteq M\cap B(a,\rho)$ with $\rho>0$, suppose for each $i$ that almost
every transverse section has absolute top curvature over its part in $D$ at most
$j\omega_j d_i$, where $d_i\ge0$. This is the integral over the slice unit normal
bundle of the absolute shape determinant. Identify it by area with the integral
of the number of preimages of the normal direction, so a uniform regular-fibre
bound $d_i$ suffices. Prove, using the offset support ball,

$$
A_i(D)\le 2\omega_n j\binom nj d_i\rho^k,\qquad
\operatorname{vol}_n F(\{(x,v):x\in D,\ \|v\|<r\})
\le 2\omega_n\sum_{i=0}^m\binom n{c+i}d_i\rho^{m-i}r^{c+i}.
$$

*Needs:* §3.2, DifferentialGeometry §10.2 and GeometricMeasureTheory §2.4.

## Layer 4: Normal exponentials

### 4.1 The local formula with multiplicities

Let $f:M^m\to N^n$ be a smooth isometric immersion of second countable
Riemannian manifolds without boundary, $c=n-m>0$. Work on the domain of
the normal exponential, with no completeness or properness hypothesis.
Along the geodesic of initial unit normal $\nu$, construct the Jacobi fields
with initial data $(df(X),-df(S_\nu X))$ for a tangent orthonormal basis and
$(0,W)$ for an orthonormal basis of $\nu^\perp$ in the normal space.
Use the normal connection to lift base directions. Prove that the volume
of the parallelepiped of these fields and the radial unit vector at time $t$
is the Jacobian against $dV_M\,d\nu\,dt$.

Integrate on arbitrary Borel parts of the polar domain, counting preimages
in $N$. Prove the change of variables for nonnegative weights and integrable
signed weights. On a normal neighbourhood with unique minimizing footpoint
deduce the local metric tube formula. Supply a uniform such radius for compact
embedded bases. Show how the flat calculation of §1.3 follows, including the
polar factor at $c=1$.

*Needs:* §§1.1–1.3, RiemannianGeometry R2, R4, R5a and GeometricMeasureTheory §2.3.

### 4.2 Space forms

Assume constant sectional curvature $\kappa$. Write $s=s_\kappa(t)$ for the
solution of $s''+\kappa s=0$, $s(0)=0$, $s'(0)=1$ and put $C=s'$.
Solve the Jacobi equations to get the absolute value of
$s^{c-1}\det(CI-s S_\nu)$. On a uniform minimizing nonsingular normal
neighbourhood of radius greater than $r$, prove the volume over a Borel
footprint $D$ of relatively compact closure is

$$
\omega_c\sum_{q=0}^{\lfloor m/2\rfloor}
\frac{c+2q}{\prod_{a=1}^q(c+2a)}
\int_D K_{2q}(R_M-\kappa R_1)\,dV_M
\int_0^r s_\kappa(t)^{c-1+2q} C(t)^{m-2q}\,dt .
$$

Here $R_1$ is the algebraic curvature tensor of sectional curvature one
on each tangent space. Apply the Gauss equation to the curvature difference
and pass from ball to sphere moments in §2.1 by homogeneity. Avoid division
by $C$, which may vanish. Check geodesic balls, totally geodesic submanifolds
in the sphere and hyperbolic space, local space-form quotients and the flat
limit coefficient by coefficient.

*Needs:* §§2.1–2.3, 4.1.

## Layer 5: Local Steiner formula

### 5.1 Parallel hypersurfaces

For any nonempty closed $A\subset E^n$ define reach as the supremum of
radii within which every point at strictly smaller distance has a unique
nearest point. Allow infinite reach. Compare with the compact definition.
For positive reach prove extension of minimizing rays up to that distance,
a Lipschitz estimate for the projection $\pi_A$ on each strictly smaller
closed tube and the gradient formula for squared distance. Prove each offset
$\{d_A=t\}$ for $0<t<\operatorname{reach}(A)$ is a $C^{1,1}$ hypersurface.
Construct its almost everywhere self-adjoint tangential normal derivative.

For any closed interval inside this range and reference level $u$ in it,
use $(y,t)\mapsto y+(t-u)\nabla d_A(y)$ to parametrize the strip. Prove
bi-Lipschitz estimates, preservation of the footpoint and the area formula
with determinant $\det(I+(t-u)D_{\rm tan}\nabla d_A(y))$.
Justify its sign simultaneously throughout the interval by the inverse
Lipschitz estimates and continuity in $t$.

*Needs:* §1.2, TopologicalDataAnalysis §5.2 and GeometricMeasureTheory §§2.3–2.4.

### 5.2 Curvature measures

Construct unique locally finite signed Radon measures $C_j(A,-)$ supported
on $A$, $0\le j<n$, such that for every bounded Borel $B\subset E^n$ and
$0<r<\operatorname{reach}(A)$,

$$
\operatorname{vol}_n\{y:0<d_A(y)\le r,\ \pi_A(y)\in B\}
=\sum_{j=0}^{n-1}\omega_{n-j}r^{n-j} C_j(A,B).
$$

Put $C_n(A,B)=\operatorname{vol}_n(A\cap B)$ for the full tube. Integrate
the determinant on strips, identify overlapping polynomials and pass to
zero by continuity of finite volume on bounded sets. Recover the measures
by interpolation at distinct radii. Prove locality on open sets, covariance
under Euclidean motions and homogeneity of degree $j$. Include the empty set
with zero measures. Compare with the convex Steiner coefficients and recover
§2.3 by matching powers. Extend that comparison to closed embedded $C^{1,1}$
manifolds of positive reach by applying area in Lipschitz normal frames with
almost everywhere defined second fundamental form. Check an interval including
its endpoint masses and a convex body with interior.

*Needs:* §§2.3, 5.1 and IntegralGeometryOfConvexBodies §1.2.

## Scope and ownership

This roadmap owns the normal Jacobians, tube identities and slice estimates.
The general convex valuation theory belongs to IntegralGeometryOfConvexBodies.
The regular-fibre counts used in §3.3 may come from any source, including
Pfaffian systems. Positive reach alone gives the Euclidean polynomial of §5.2.
In variable ambient curvature the general result is the Jacobi integral of §4.1.

## Exact supplier contracts

### From GeometricTopology

§1.5 supplies smooth tubular neighbourhoods.

### From RiemannianGeometry

R2, R4 and R5a supply Jacobi fields, space forms and the second fundamental form.

### From DifferentialGeometry

§§5.5a and 10.2 supply integration and transversality.

### From GeometricMeasureTheory

§§2.3–2.4 supply area and coarea in charts.

### From IntegralGeometryOfConvexBodies

§1.2 and §§4.1–4.3 supply convex Steiner coefficients and invariant measures of planes.

### From TopologicalDataAnalysis

§5.2 supplies the compact reach and projection conventions.

## References

- [Weyl, On the volume of tubes](https://doi.org/10.2307/2371513).
- Federer, *Curvature measures*, Transactions of the AMS 93 (1959), §5.

[PfaffianTubes](https://github.com/Paul-Lez/PfaffianTubes), particularly its
[signed Chern–Crofton argument](https://github.com/Paul-Lez/PfaffianTubes/blob/main/SIGNED_CHERN_CROFTON.md),
is a source for Layer 3. Coordinate adaptation with the authors. Keep the estimates
independent of a Pfaffian presentation. Pfaffian functions
owns regular zero counting. Align the chart argument with Mathlib’s
[area formula](https://github.com/leanprover-community/mathlib4/pull/39120) and
[embedded submanifold work](https://github.com/leanprover-community/mathlib4/pull/26087).
