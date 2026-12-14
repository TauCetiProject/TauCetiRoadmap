# Roadmap: boundary integral equations and boundary elements

**Summary.** This roadmap builds the theory of boundary integral equations for the Laplace
equation, from the function spaces on the boundary of a domain to the convergence of Galerkin
boundary element methods:
- the boundary Sobolev spaces of order one half, as the range of the trace and through the
  Slobodeckij energy, their dual, the Gelfand triple with the square-integrable functions and the
  weak conormal derivative;
- the fundamental solution, single- and double-layer potentials on twice continuously
  differentiable boundaries in the plane and in space, the compactness of weakly singular surface
  kernels, the jump relations of the potentials and of their normal derivatives with their uniform
  forms, Green's representation of harmonic functions, the Hölder continuity of the single layer,
  the hypersingular operator and Calderón's identity;
- the second-kind integral equations of potential theory: the bijectivity of one half minus the
  double-layer operator and of its adjoint, the nullspaces of one half plus these operators and
  the natural charge, and the solution of the interior Dirichlet and Neumann problems;
- on Lipschitz boundaries in space: the potentials as functions of finite energy with their jumps,
  and the mapping property of the single-layer operator between boundary spaces of orders
  −1/2 + s and 1/2 + s for |s| < 1/2;
- the ellipticity of the single-layer and hypersingular forms, the single-layer operator as an
  isomorphism with a quasi-optimal Galerkin method, and Galerkin methods for operators that satisfy
  a Gårding inequality.

The nearest roadmaps are [PDE](../PDE/README.md), whose trace on Lipschitz domains (§1.6) and
fundamental solution (§3.4) are the starting point; the family roadmap on second-kind integral
equations, whose Fredholm theorems in dual systems are applied to the boundary operators;
[GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md),
whose Céa lemma gives the single-layer Galerkin bound; and
[GeometricMeasureTheory](../GeometricMeasureTheory/README.md), whose outer normal and divergence
theorem on Lipschitz domains give Green's formula for the conormal derivative. The roadmap is a
multi-source synthesis of Sauter–Schwab, Kress, Colton–Kress and Ern–Guermond (see
[References](#references)). Headlines that restate a source result cite a theorem, definition,
section or equation number with its printed page; corollaries and adaptations, among them every
item of 2.5 and 2.6, carry a proof route.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry a
Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the headlines without a Lean name are
targets of the same standing, stated in prose.

Suggested home: `TauCeti/NumericalAnalysis/BoundaryElement/`, with Layer 1 under
`TauCeti/Analysis/Sobolev/LipschitzDomain/` next to the trace.

## How to read the build

Layer 1 is analysis on the boundary of a bounded Lipschitz domain. It takes the trace and its
kernel from Tau Ceti and identifies the trace space with the Slobodeckij space of order one half.
The trace space is realised as the orthogonal complement of the kernel of the trace in the first
Sobolev space, so it is a Hilbert space with the quotient norm and needs no fractional Sobolev
theory to be defined. Its dual is the space of order minus one half. The outer normal of the
boundary is defined pointwise and compared with the measure-theoretic normal of
GeometricMeasureTheory, whose divergence theorem gives Green's formula for the conormal
derivative.

Layers 2 and 3 are classical potential theory on twice continuously differentiable boundaries in
the plane and in space, with continuous densities. Layer 2 proves the jump relations, Green's
representation and the Hölder theory of the potentials with Calderón's identity; Layer 3
turns the boundary value problems into second-kind equations on the continuous functions of the
boundary and solves them with the Fredholm theory of SecondKindIntegralEquations.

Layers 4 and 5 are the variational theory on Lipschitz boundaries in space. Layer 4 shows that the
potentials of densities in the spaces of Layer 1 have finite energy on both sides and jump as in
Layer 2; Layer 5 turns the energy identities into ellipticity of the boundary forms and applies
the abstract Galerkin theory, closing with the Gårding case, which covers the second-kind
operators of Layer 3 in the energy spaces.

The layers are in build order: each layer needs only earlier layers and the suppliers. Layers 2–3
do not use Layer 1, and Layers 4–5 use Layers 1 and 2.

## Conventions

- **Ambient space.** `Ambient E` is Tau Ceti's space `WithLp 2 (ℝ × E)` for a finite-dimensional
  real inner product space E: the Euclidean space of dimension m = 1 + finrank E on which Tau
  Ceti's Lipschitz domains and boundary trace are defined. The plane is finrank E = 1, space is
  finrank E = 2. Layers 2–3 assume one of the two; Layers 4–5 assume space.
- **Surface measure.** `boundaryMeasure` is the normalized Euclidean Hausdorff measure of
  dimension finrank E restricted to the frontier, the measure of Tau Ceti's trace;
  `surfaceMeasure` is the same measure on the subtype of the frontier, so that continuous
  densities are elements of the space of continuous functions on the compact boundary.
- **Fractional energies are extended reals.** `slobodeckijEnergy` is the double integral of
  |g(x) − g(y)|² / |x − y|^(k + 2s), with k the dimension of the boundary, and
  `slobodeckijNormSq` adds the squared L² norm. The dual quantity `boundaryDualNormSq` is the
  supremum over square-integrable g of |∫ φ g|² over the squared Slobodeckij norm of g, in the
  extended reals, so it is defined for every density and is infinite when the density is not in
  the dual space. `boundarySobolev` is the set of square-integrable classes of finite energy.
- **Normals.** `IsOuterUnitNormalAt` describes an outer unit normal at a boundary point by its
  length, its direction (points inside on one side, outside the closure on the other) and its
  orthogonality to the boundary. `outerUnitNormal` chooses one, and is zero where none exists; on
  twice continuously differentiable boundaries it exists everywhere, and on Lipschitz boundaries
  almost everywhere. It is a pointwise object, needed because Layer 2 uses the normal at every
  boundary point. The measure-theoretic outer normal `TauCeti.outerNormal` of
  GeometricMeasureTheory (§6.2), defined through the perimeter measure, is a different
  declaration; the two agree almost everywhere on a Lipschitz boundary (1.4).
- **Normalisation of the operators.** The fundamental solution is −(2π)⁻¹ log |z| in the plane and
  (4π |z|)⁻¹ in space (`laplaceKernel`), and the double-layer kernel is the derivative of the
  fundamental solution in the normal direction at the source point (`doubleLayerKernel`). The
  boundary operator K is the double-layer integral at a boundary point, and K′ the integral with
  the normal at the target point (`adjointDoubleLayer`). Kress writes 2K and 2K′ for these. With
  this normalisation the jump relations read K φ ∓ φ/2 and the Gauss integral on the boundary is
  −1/2.
- **Junk values.** The kernels vanish at coincident points (log 0 = 0 and 0⁻¹ = 0), a set of
  surface measure zero. Gradients of potentials are taken only off the boundary, where the
  potentials are smooth (Layer 2.2). Constants in bounds are explicit and quantified before the
  densities.
- **Compact boundaries.** Layers 2–3 take `CompactSpace (frontier Ω)` as an instance, so that
  `C(frontier Ω, ℝ)` carries the sup norm; it follows from boundedness and is stated because the
  carrier needs it.
- **Galerkin conventions** follow
  [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md):
  best approximation is `Metric.infDist`, coercivity and inf-sup constants are explicit positive
  reals.
- **Integral operators on the boundary** are continuous linear maps `A` with `IsKernelOperator`,
  the definition of SecondKindIntegralEquations (§1.2), copied verbatim.

## Layer 1: the boundary spaces of order one half

### 1.1 Slobodeckij energies and boundary Sobolev spaces

Define `slobodeckijEnergy`, `slobodeckijNormSq`, `boundarySobolev` and `boundaryDualNormSq` as in
the Conventions. The norm is that of Sauter–Schwab, Definition 2.4.1, p. 58, written with the
Euclidean distance on the surface in place of charts; Proposition 2.4.2, p. 58, shows that the
chart norm does not depend on the charts, and the intrinsic form is equivalent to it because the
chart maps are bi-Lipschitz (proof route). Ern–Guermond I, §3.2, p. 30 (the paragraph before
Definition 3.9), defines the same space through charts. The dual of order −s is Sauter–Schwab
(2.89), p. 59.

**Checks.**

- Constants have energy 0; on the unit circle, cos(mθ) has energy 2π²|m| at s = 1/2 (quadrature
  with 2000 nodes: 19.729, 39.439, 59.129 for m = 1, 2, 3, against 19.739, 39.478, 59.218), the
  value forced by the Fourier characterization.
- Negative control: the indicator of a half circle has infinite energy at s = 1/2 (the quadrature
  grows by 4 log 2 ≈ 2.77 per doubling: 26.59, 29.36, 32.13, 34.91) and finite energy at s = 1/4
  (15.76, 15.96, 16.09, 16.19), so a jump is in the spaces of order below one half only.
- Comparison with the library's circle energy: `TauCeti.CircleSobolev.slobodeckijEnergy` on the
  circle of length 2π uses the arc distance, Lebesgue measure in one variable and the normalized
  measure in the other. For cos(mθ) at s = 1/2 it is ∫ (1 − cos mh)/h² dh over (−π, π), which is
  2.4306, 5.6726, 8.7753 for m = 1, 2, 3, against 2π²|m| here, so the two energies are not
  proportional. They are equivalent: chord ≤ arc ≤ (π/2)·chord puts the energy here between 2π
  and π³/2 times the library's at s = 1/2. A statement on the circle says which of the two it
  means.

### 1.2 The trace space and its dual

- **The trace space** (`HHalf`): the orthogonal complement `traceSpace` of the kernel of Tau
  Ceti's trace `TauCeti.W1p.frontierTrace` in the first Sobolev space at p = 2, a Hilbert space;
  its norm is the quotient norm of the first Sobolev space by the zero-trace subspace, by Tau
  Ceti's `TauCeti.W1p.ker_frontierTrace`. The inclusion `HHalf.subtypeL` is the lifting of minimal
  norm and `HHalf.traceL` its trace.
- **Injectivity of the trace on the trace space** (`HHalf.traceL_injective`): the kernel meets its
  orthogonal complement only in zero. A proved Check in `Suggested.lean`, not a target.
- **The dual space** (`HMinusHalf`) is the dual of the trace space, and `ofL2` embeds the
  square-integrable densities by φ ↦ (v ↦ ∫ φ · traceL v dσ).

**Checks.**

- On the interval (0, 1) (finrank E = 0) the boundary is two points with the counting measure, and
  the trace space is the two-dimensional span of eˣ and e⁻ˣ, the solutions of u − u″ = 0, which
  are orthogonal to the zero-trace space in the inner product ∫ u v + u′ v′ (quadrature of the
  pairing of eˣ with sin πx: 1.4·10⁻¹⁶).
- Negative control: the complement must be taken in the inner product of the first Sobolev space.
  In the L² inner product of the domain the zero-trace space is dense, its complement is zero, and
  the trace space would be trivial.

### 1.3 The trace is onto the Slobodeckij space

- **Range and lifting** (`range_frontierTrace_eq_boundarySobolev`): on a bounded Lipschitz domain,
  (i) the range of the trace on the first Sobolev space is the Slobodeckij space of order 1/2;
  (ii) the energy of a trace is at most C times the squared Sobolev norm; (iii) every function of
  finite energy is the trace of a function whose squared Sobolev norm is at most C times its
  squared Slobodeckij norm. Sauter–Schwab, Theorem 2.6.8, p. 65, and Theorem 2.6.11, p. 66;
  Ern–Guermond I, Theorem 3.10 (iii), p. 31; for simply connected planar domains with twice
  continuously differentiable boundary, Kress, Theorem 8.15, p. 155, and Theorem 8.17, p. 156.
- **Norm equivalence** (`exists_norm_sq_equiv_slobodeckijNormSq`): on the trace space the squared
  norm and the squared Slobodeckij norm of the trace are equivalent. Proof route: the lower bound
  is (ii) applied to the lifting, the upper bound is (iii) with the minimality of the lifting.
- **The Gelfand triple** (`injective_ofL2_and_denseRange`): the embedding of the square-integrable
  densities into the dual space is injective with dense range. Sauter–Schwab, Proposition 2.5.2,
  p. 60. Proof route: injectivity is density of the traces in L², and the range is dense because
  the trace space is reflexive and the embedding of the trace space into L² is injective.

**Checks.**

- The boundary of the interval: every pair of values has finite energy (exponent k + 2s = 1 and two
  points), so (i) says the trace is onto ℝ², which is the endpoint map of PDE §1.1.
- Negative control: the indicator of a half circle is square-integrable on the unit circle but has
  infinite energy (1.1), so by (i) it is not the trace of any function of the first Sobolev space
  of the disk; a statement with the range equal to all of L² is false.

### 1.4 The normal and the weak conormal derivative

- **The normal almost everywhere** (`ae_isOuterUnitNormalAt`): on a bounded Lipschitz domain an
  outer unit normal exists at almost every boundary point. Sauter–Schwab, Theorem 2.7.1, p. 67.
  Proof route: at a boundary point (γ(y), y) of a chart of PDE §1.6 in which the domain lies above
  the graph of the Lipschitz function γ and γ is differentiable at y, the vector
  (−1, ∇γ(y))/√(1 + |∇γ(y)|²), transported by the chart's isometry, is an outer unit normal, and
  the only one: near the point the boundary is a graph with a tangent hyperplane there, so the
  orthogonality condition fixes the line and the direction condition the sign. By Rademacher's
  theorem and the Lipschitz-graph surface measure of PDE §1.6 these points have full measure.
- **Agreement with the measure-theoretic normal** (`ae_outerUnitNormal_eq_outerNormal`): on a
  bounded Lipschitz domain, `outerUnitNormal` equals Tau Ceti's `TauCeti.outerNormal` of the
  domain (in the whole space, for Lebesgue measure) at almost every boundary point. Proof route:
  GeometricMeasureTheory §6.2 gives the same chart formula for the measure-theoretic normal at
  almost every boundary point; compare with the route above. With it, the divergence theorem of
  §6.2 holds with `outerUnitNormal` and the surface measure of this roadmap.

- **Definition** (`conormalDerivative`): for u in the first Sobolev space, the functional that
  sends v to the integral over Ω of ∇u · ∇(lifting of v). For weakly harmonic u it is the
  functional ∫ ∇u · ∇w for any w with trace v, since two such w differ by an element of the
  zero-trace space.
- **Green's formula** (`conormalDerivative_eq_integral`): if U is twice continuously
  differentiable, harmonic on Ω, and u is its restriction, then the conormal derivative is
  v ↦ ∫ ⟨∇U, ν⟩ · traceL v dσ. Sauter–Schwab, Definition 2.7.6 and Theorem 2.7.7, p. 69. Proof
  route: for w smooth with compact support, the divergence theorem of GeometricMeasureTheory §6.2
  applied to the field χ w ∇U, with χ a cut-off equal to 1 near the closed domain, together with
  ΔU = 0 on Ω, gives ∫ ∇U · ∇w = ∫ ⟨∇U, ν⟩ w dσ with the measure-theoretic normal, which the
  agreement above replaces by `outerUnitNormal`; the restrictions of such w are dense in the first
  Sobolev space of Ω (extension of PDE §1.6, density of PDE §1.2), and both sides are continuous
  in w, the right side through the trace.

*Needs:* 1.2; PDE §§1.2, 1.6; GeometricMeasureTheory §6.2.

**Checks.**

- The unit cube: the normal exists except on the edges, a set of surface measure zero, and on
  the faces it is ±eᵢ, the measure-theoretic normal of the cube in GeometricMeasureTheory §6.2.

- On the unit disk, U = x₁ has normal derivative cos θ on the circle, and the formula gives
  ∫ ∇U · ∇w = ∫ cos θ · w dθ for every w: for w = U both sides equal π.

## Layer 2: layer potentials on twice continuously differentiable boundaries

### 2.1 Twice continuously differentiable domains and the normal

- **Definition** (`IsC2Domain`): open, and at each boundary point, after a rigid motion taking the
  point to the origin, the domain inside a normal cylinder is the region above the graph of a
  twice continuously differentiable function vanishing with its derivative at the origin. Kress,
  §2.5, p. 30, defines the class by charts onto half-balls; the graph form is equivalent by the
  implicit function theorem (proof route).
- **Lipschitz property** (`IsC2Domain.isLipschitzDomainWith`): such a domain is a Lipschitz
  domain with every positive constant, by Tau Ceti's
  `TauCeti.isLipschitzDomainWith_of_contDiffAt_fderiv_eq_zero`. A proved Check in `Suggested.lean`,
  not a target.
- **The normal** (`IsC2Domain.isOuterUnitNormalAt`): at every boundary point `outerUnitNormal` is an
  outer unit normal, it is the only one, and it is continuous on the boundary. Proof route: in the
  chart the normal is (−1, ∇φ)/√(1 + |∇φ|²) transported by the rigid motion; uniqueness from the
  orthogonality condition and the direction condition. It is the continuous classical normal of a
  C¹ domain in GeometricMeasureTheory §6.2.
- **Kress's normal estimates** (`exists_abs_inner_outerUnitNormal_le`): on a bounded boundary,
  |⟨ν(x), x − y⟩| ≤ L |x − y|² and |ν(x) − ν(y)| ≤ L |x − y|. Kress, Lemma 6.16, p. 88, which
  proves the plane and refers to the literature for space; the same chart argument applies.

**Checks.**

- The unit disk: the normal at x is x, ⟨x, x − y⟩ = |x − y|²/2, so L = 1/2 is admissible for the
  first estimate and L = 1 for the second.
- Negative control: the square is Lipschitz but not twice continuously differentiable at a
  corner; there the orthogonality condition fails for every unit vector, so the square has no
  normal at its corners and `outerUnitNormal` is zero there.

### 2.2 The fundamental solution and the potentials

- **Harmonicity of the fundamental solution** (`harmonicOnNhd_laplaceKernel`): `laplaceKernel`
  is harmonic off the origin in the plane and in space. Kress, Theorem 6.2, p. 76. Proof route:
  transport Tau Ceti's `TauCeti.planarNewtonianKernel` and the kernel of
  `TauCeti.newtonianKernel_three` by a linear isometry onto the ambient space.
- **Definitions** (`singleLayerPotential`, `doubleLayerPotential`, `adjointDoubleLayer`): the
  integrals of the density against the fundamental solution, against its normal derivative at the
  source point and at the target point. Kress, Definition 6.14, p. 87; Sauter–Schwab (3.4)–(3.5),
  p. 102.
- **Harmonic off the boundary, single layer continuous** (`harmonicOnNhd_layerPotentials`): for a
  continuous density both potentials are harmonic off the boundary, and the single-layer potential
  is continuous on the whole space. Kress, the remark after Definition 6.14 and Theorem 6.15,
  p. 87.

**Checks.**

- The kernel matches Tau Ceti's: (4π|z|)⁻¹ is `TauCeti.newtonianKernel_three`; in the plane it is
  `TauCeti.planarNewtonianKernel` after identifying the plane with the complex numbers.
- The unit sphere, density 1: the single layer is 1 on the closed ball and 1/|x| outside
  (quadrature of ∫ |x − y|⁻¹ over the sphere at a boundary point: 12.566370614 = 4π).

### 2.3 Weakly singular surface kernels

- **Compactness** (`exists_isKernelOperator_isCompactOperator_of_weaklySingular`): a kernel
  continuous off the diagonal of the boundary with |k(x, y)| ≤ M |x − y|^(α − d), where d is the
  dimension of the boundary and 0 < α ≤ d, defines a compact integral operator on the continuous
  functions of the boundary. Kress, (2.9) and Theorem 2.30, p. 31. Proof route: as for the
  Lebesgue case of SecondKindIntegralEquations (§1.3), with the cut-off kernels and the surface
  estimate from the charts: the integral of |x − y|^(α − d) over the boundary points y within
  distance r of x is at most C r^α.

**Checks.**

- On the unit circle the double-layer kernel is the constant −1/(4π): continuous, α = d = 1.
- Negative control: the kernel |x − y|^(−d) (α = 0) is not integrable on the boundary, and no
  compact operator is defined; the bound α > 0 cannot be dropped.

### 2.4 Jump relations

- **The double layer** (`tendsto_doubleLayerPotential`): at a boundary point the double-layer
  potential tends to K φ(x) − φ(x)/2 from inside and to K φ(x) + φ(x)/2 from outside. Kress,
  Theorem 6.18, p. 89; Sauter–Schwab, Theorem 3.3.1, p. 115, in the trace sense.
- **The normal derivative of the single layer** (`tendsto_normalDerivative_singleLayerPotential`):
  along the normal, ⟨ν(x), ∇S φ(x ∓ hν(x))⟩ tends to K′φ(x) ± φ(x)/2 as h decreases to 0. Kress,
  Theorem 6.19, p. 90.
- **No jump of the normal derivative of the double layer**
  (`tendsto_normalDerivative_doubleLayerPotential_sub`). Kress, Theorem 6.20, p. 91.
- **Gauss's integral** (`integral_doubleLayerKernel`): the integral of the double-layer kernel is
  −1 inside, −1/2 on the boundary and 0 outside the closure. Kress, Example 6.17, (6.27), p. 88,
  which gives −2, −1, 0 for twice the integral, the normalisation of his K.
- **K and K′ are compact and adjoint** (`exists_boundaryOperators`): both are compact integral
  operators on the continuous functions of the boundary, adjoint for ⟨φ, ψ⟩ = ∫ φ ψ dσ. Kress,
  (6.35)–(6.36), p. 91, with Lemma 6.16 for the weak singularity and Theorem 2.30.

*Needs:* 2.1, 2.2, 2.3.

**Checks.**

- The unit circle, φ = cos θ: K φ = 0, and the double layer is −r cos θ/2 inside and cos θ/(2r)
  outside (quadrature at r = 0.5, 0.9, 1.5, 2: −0.25, −0.45, 0.3333, 0.25), with the limits
  ∓ cos θ/2 of the first relation.
- The same density for the single layer: r cos θ/2 inside and cos θ/(2r) outside (0.25 at r = 0.5
  and r = 2), normal derivatives cos θ/2 and −cos θ/2, and K′ cos θ = 0, as the second relation
  requires.
- Gauss: on the ellipse with semi-axes 2 and 1 (400-node Nyström), the row sums of K are −1/2, the
  double layer of 1 is −1.0 at (0.3, 0.2) and below 10⁻¹⁶ at (3, 0.5); on the unit sphere the
  boundary value is −0.5 and the inside value −1.0 (quadrature).
- Negative control: with Kress's normalisation the boundary value of Gauss's integral would be −1;
  the halved operators are the convention here.

### 2.5 Green's representation, uniform jump relations and the surface estimate

Throughout this section and the next, Ω is a bounded domain of class C² (2.1) in the plane or in
space, d is the dimension of its boundary (1 in the plane, 2 in space) as in 2.3, h decreases to 0,
and a limit along the normal is uniform when it is uniform in the boundary point x.

- **The surface estimate** (`lintegral_rpow_le_of_isC2Domain`): for 0 < α ≤ d there is C such
  that, for every point x of the ambient space and every r > 0, the integral of |x − y|^(α − d)
  over the boundary points y with |x − y| < r is at most C r^α. Proof route: for x on the
  boundary, the charts of 2.1 bound the measure of the boundary points within distance t of x by
  a multiple of t^d, and the layer-cake formula gives the bound. For x off the boundary with a
  nearest boundary point x′, every boundary point y has |x − y| ≥ |x′ − y|/2, and the points with
  |x − y| < r have |x′ − y| < 2r.
- **Green's representation** (`eq_singleLayerPotential_sub_doubleLayerPotential`): let u be
  harmonic in Ω and continuous on its closure, and let ⟨ν(x), ∇u(x − hν(x))⟩ converge uniformly to
  a continuous function g on the boundary. Then u = S g − D u in Ω, and S g − D u = 0 outside the
  closure of Ω, where D takes the boundary values of u as its density. Kress, Chapter 6, states it
  for functions continuously differentiable up to the boundary. Proof route: for small h the
  parallel set of the points of Ω at distance more than h from the boundary has the boundary
  {x − hν(x)}, a C¹ surface with normal ν(x) at x − hν(x), since ν is C¹ on a C² boundary (2.1),
  and the normal estimates of 2.1 make x ↦ x − hν(x) injective for small h. On the parallel set
  minus a small ball about the evaluation point, Green's second identity for u and the
  fundamental solution follows from the divergence theorem of GeometricMeasureTheory §6.2, and the
  integral over the small sphere tends to the value of u (2.2). Transport the integrals to the
  boundary by x ↦ x − hν(x), whose surface Jacobian tends to 1 uniformly, and let h → 0 with the
  uniform convergence of u and of its normal derivative. Outside the closure there is no singular
  point.
- **Uniform jump relations** (`tendstoUniformly_doubleLayerPotential`,
  `tendstoUniformly_normalDerivative_singleLayerPotential`,
  `tendstoUniformly_normalDerivative_doubleLayerPotential_sub`): for a continuous density the three
  limits of 2.4 along the normal are uniform. The restriction of the double-layer potential to Ω
  extends continuously to the closure of Ω, and its restriction to the complement of the closure
  extends continuously to the closure of that complement. Proof route: Kress's proofs of the three
  relations (Theorems 6.18–6.20, pp. 89–91) bound the error at x ± hν(x) by the constants of the
  normal estimates of 2.1, the modulus of continuity of the density and the surface estimate, all
  uniform on the boundary. Every point of Ω near the boundary is y − hν(y) for a unique nearest
  boundary point y, so the uniform limits along the normals and the continuity of K φ give the
  extensions.

*Needs:* 2.1, 2.2, 2.3, 2.4 (the surface estimate needs 2.1 alone); GeometricMeasureTheory §6.2.

**Checks.**

- The unit sphere, Y_n a spherical harmonic of degree n: S Y_n is r^n Y_n/(2n + 1) inside and
  r^(−n−1) Y_n/(2n + 1) outside, and D Y_n is −(n + 1) r^n Y_n/(2n + 1) inside and
  n r^(−n−1) Y_n/(2n + 1) outside; the jumps are −Y_n and Y_n, as 2.4 requires. For u = x₁ =
  r Y_1, g = Y_1, and S g − D u is r Y_1/3 + 2r Y_1/3 = x₁ inside and
  r^(−2) Y_1/3 − r^(−2) Y_1/3 = 0 outside.
- The surface estimate on the unit sphere with x on the sphere and α = 1: the boundary points
  within distance t of x form a cap of area πt² for t ≤ 2, so the integral of |x − y|^(−1) over
  them is 2πr for r ≤ 2.
- Negative control: harmonicity cannot be dropped. For u = |x|² on the unit ball in space, g = 2,
  and since S 1 = 1 and D 1 = −1 inside, S g − D u = 3 at the centre, while u = 0 there.

### 2.6 Hölder continuity, the hypersingular operator and Calderón's identity

A function on the boundary is α-Hölder if it is α-Hölder for the distance of the ambient space,
and of class `C^{1,α}` (`IsC1HolderOn`) if it is the restriction of a continuously differentiable
function on the ambient space whose derivative is α-Hölder on the boundary. Fix 0 < α < 1.

- **The single layer** (`exists_holderWith_singleLayerPotential`,
  `isC1Holder_singleLayerPotential`): for a continuous density the single-layer potential on the
  boundary is α-Hölder; for an α-Hölder density it is of class `C^{1,α}`. Colton–Kress, Chapter 2,
  and Kress, Chapter 7. Proof route: split the boundary integral at x and x′ into the points
  within distance 2|x − x′| of x, bounded by the surface estimate of 2.5, and the rest, bounded by
  the mean value theorem for the kernel. For the derivative, write the gradient of the kernel
  against φ(y) − φ(x) plus φ(x) times the gradient of S 1 along the boundary, and apply the same
  splitting to the weakly singular kernel that results. In the far part this leaves
  (φ(x′) − φ(x)) times the integral of ∇_xΦ(x′, y) over |x − y| ≥ 2|x − x′|, which is bounded
  uniformly: in a chart at x′ its tangential part is c_d|t|^(−d−1)t plus O(|t|^(1−d)), whose odd
  part cancels over annuli as in the Hölder bound for T below, and its normal part is
  O(|t|^(1−d)) by the normal estimates of 2.1.
  - K and K′ map continuous densities to α-Hölder functions by the same splitting. For boundary
    points with |x − y| ≥ 2|x − x′| their kernels change by at most C|x − x′||x − y|^(−d),
    because the numerators ⟨ν(y), x − y⟩ and ⟨ν(x), x − y⟩ are O(|x − y|²) and change by
    O(|x − x′||x − y|) when x moves to x′, by the normal estimates of 2.1.
    Summed over dyadic shells, the far part is at most C|x − x′|(1 + |log|x − x′||), which is at
    most C|x − x′|^α.
  - The gradient of S 1 along the boundary is α-Hölder. The tangential derivatives
    `M_jk = ν_j ∂_k − ν_k ∂_j` have integral 0 over the boundary. For f of class C² near the
    boundary, times a cut-off equal to 1 near it, this is the divergence theorem of
    GeometricMeasureTheory §6.2 for the divergence-free field `∂_k f e_j − ∂_j f e_k`; for f of
    class C¹ near the boundary it follows by approximation. Off the boundary
    `∂_k S 1(x) = −∫ ∂_(y_k) Φ(x, y) dσ(y)`. Write `∂_(y_k) = Σ_j ν_j M_jk + ν_k ∂_ν(y)` and move
    `M_jk` onto `ν_j`: `∂_k S 1 = S ψ_k − D ν_k` with the continuous densities
    `ψ_k = Σ_j M_jk ν_j`. S ψ_k is continuous (2.2), D ν_k has uniform limits along the normals
    (2.5), and the limits from the two sides differ by ν(x) (2.4). As for the extensions in 2.5,
    these limits give the derivatives along curves in the boundary, so the gradient of S 1 along
    the boundary is the tangential part of S ψ − K ν. It is α-Hölder by the first half of this
    item and the bound for K.
- **The hypersingular operator**
  (`tendstoUniformly_normalDerivative_doubleLayerPotential_of_isC1HolderOn`): for a density φ of
  class `C^{1,α}`, ⟨ν(x), ∇Dφ(x ∓ hν(x))⟩ converges uniformly from both sides to one limit T φ(x),
  and T φ is α-Hölder. This T is minus the hypersingular operator of 4.2 and 5.1. Proof route: at a
  boundary point x write φ(y) = φ(x) + ℓ(y) + ρ(y), where ℓ(y) = ⟨∇Φ̃(x), y − x⟩ for a `C^{1,α}`
  extension Φ̃ of φ, so that |ρ(y)| ≤ C|y − x|^(1+α) uniformly in x. For |x − y| < δ integrate
  ∇Φ̃ − ∇Φ̃(x) along a C¹ curve in the boundary from x to y of length at most L|x − y|, which the
  charts of 2.1 provide;
  for |x − y| ≥ δ, ρ is bounded, so |ρ(y)| ≤ C ≤ Cδ^(−1−α)|x − y|^(1+α).
  - The constant: D 1 is Gauss's integral of 2.4, locally constant off the boundary.
  - The linear part: ℓ is harmonic on the whole space, so 2.5 gives D ℓ = S(∂_ν ℓ) − ℓ in Ω and
    D ℓ = S(∂_ν ℓ) outside the closure. By 2.5's uniform jump of the normal derivative of the
    single layer, both one-sided normal derivatives tend to K′(∂_ν ℓ)(x) − ∂_ν ℓ(x)/2. The
    densities ∂_ν ℓ are combinations of the components of ν with coefficients bounded in x.
  - The remainder: the gradient of the double-layer kernel at z is O(|z − y|^(−d−1)), and
    |z − y| ≥ c|x − y| for z = x ∓ hν(x) by the normal estimates of 2.1. Against ρ the integrand
    is O(|x − y|^(α − d)), integrable by the surface estimate, and dominated convergence gives
    the limit at each x. It is uniform in x: by the surface estimate the boundary points within a
    small distance of x contribute uniformly little, and on the rest the integrand converges
    uniformly.

  The Hölder bound. By the three parts, at each boundary point z,
  T φ(z) = Σ_i ∂_iΦ̃(z)(K′ν_i(z) − ν_i(z)/2) + R(z), where R(z) is the integral of
  H(z, y) = ⟨ν(z), ∇_z ∂_ν(y)Φ(z, y)⟩ against the remainder ρ_z at z. The sum is α-Hölder by the
  bound for K′ in the first item. For R take boundary points x, x′ with r = |x − x′|. Over
  |x − y| < 2r both integrands are O(|z − y|^(α − d)), and the surface estimate gives C r^α.
  Over |x − y| ≥ 2r write H(x, y)ρ_x − H(x′, y)ρ_x′ as (H(x, y) − H(x′, y))ρ_x plus
  H(x′, y)(ρ_x − ρ_x′).
  - With ν extended as a C¹ field near the boundary, the mean value theorem gives
    |H(x, y) − H(x′, y)| ≤ C r|x − y|^(−d−2). Summed over dyadic shells, the first term is at
    most C r^α.
  - ρ_x − ρ_x′ is the affine function c + ⟨w, y − x′⟩ with |c| ≤ C r^(1+α) and |w| ≤ C r^α.
    Against |H(x′, y)| ≤ C|x′ − y|^(−d−1) the constant gives C r^α. In a chart at x′ with
    tangential coordinate t, H(x′, y) is c_d|t|^(−d−1) plus O(|t|^(1−d)). Against ⟨w, y − x′⟩ the
    odd part cancels over the annuli |t| > s and the rest is integrable, so the linear part gives
    at most C|w|; replacing the region by such an annulus changes it by at most C|w|.
- **Calderón's identity** (`normalDerivative_doubleLayerPotential_singleLayerPotential`): for an
  α-Hölder density χ, T S χ = K′K′χ − χ/4, where S χ on the boundary is of class `C^{1,α}` by the
  first item. Proof route: u = S χ is harmonic in Ω and continuous on its closure, and by 2.5 its
  normal derivative from inside converges uniformly to K′χ + χ/2. Green's representation (2.5)
  gives S χ = S(K′χ + χ/2) − D(S χ) in Ω. The normal derivative from inside, by 2.5's uniform jump
  of the single layer, gives K′χ + χ/2 = (K′ + 1/2)(K′χ + χ/2) − T S χ, which is the identity.

*Needs:* 2.1, 2.2, 2.3, 2.4, 2.5; GeometricMeasureTheory §6.2.

**Checks.**

- The unit sphere, Y_n of degree n: S Y_n = Y_n/(2n + 1) and K′Y_n = −Y_n/(2(2n + 1)) on the
  sphere, and by 2.5's formulas T Y_n = −n(n + 1) Y_n/(2n + 1). Then
  T S Y_n = −n(n + 1) Y_n/(2n + 1)², and K′K′Y_n − Y_n/4 = (1 − (2n + 1)²) Y_n/(4(2n + 1)²) is
  the same.
- The gradient of S 1 on the unit sphere: ψ_k = −2ν_k, and S ψ_k − D ν_k is 0 inside and
  −x_k/r³ outside, the gradient of S 1, which is 1 inside and 1/r outside.
- The unit circle, cos nθ with n ≥ 1: S cos nθ = cos nθ/(2n), K′ cos nθ = 0 and
  T cos nθ = −(n/2) cos nθ, so both sides of Calderón's identity are −cos nθ/4.
- Negative control: Hölder continuity of the derivative cannot be dropped. On the unit circle
  φ = Σ_(n≥2) cos(nθ)/(n² log n) is continuously differentiable, because the series of
  derivatives −Σ sin(nθ)/(n log n) has decreasing coefficients b_n with n b_n → 0 and so converges
  uniformly. But the normal derivatives of D φ from inside, −(1/2) Σ r^(n−1) cos(nθ)/(n log n) at
  radius r, tend to −∞ at θ = 0 as r → 1, since Σ 1/(n log n) diverges.

## Layer 3: the integral equations of potential theory

The boundary is connected throughout this layer, as in Kress, §6.2, p. 83.

### 3.1 Uniqueness

- **Interior Dirichlet problem**, consumed from Tau Ceti:
  `TauCeti.eqOn_of_harmonicOnNhd_of_eqOn_frontier` says that two functions harmonic on the
  interior of a compact set, continuous on it and equal on its frontier are equal on it, in every
  dimension (the weak maximum principle of PDE §3.2; Kress, Theorem 6.12, p. 85, and the remark on
  p. 86 that no regularity of the boundary is needed). For a twice continuously differentiable
  domain it applies to the closure, whose interior is the domain and whose frontier is the
  boundary.
- **Exterior Dirichlet problem**: a function harmonic outside the closed domain, continuous up to
  the boundary and zero on it, that tends to 0 at infinity in space or is bounded in the plane, is
  zero. Kress, Theorem 6.12, pp. 85–86. Proof route: the maximum principle on the region between
  the boundary and large spheres; in the plane, Kress's argument with the mean value property.
- **Interior Neumann problem**: a harmonic function on a bounded domain with a twice continuously
  differentiable boundary, continuous on the closure, whose normal derivative exists in the sense
  of uniform limits along the normal and vanishes, is constant. Kress, Theorem 6.13, p. 86.
- **Exterior Neumann problem**: a function harmonic outside the closed domain, continuous up to
  the boundary, whose normal derivative vanishes in the same sense and which tends to 0 at
  infinity, is zero. Kress, Theorem 6.13, p. 86.

### 3.2 The spectrum of the boundary operators at ±1/2

- **Bijectivity** (`bijective_half_sub_boundaryOperators`): `halfIdentity` minus K and minus K′
  are bijective on the continuous functions of the boundary. Kress, Theorem 6.21, p. 92. Proof
  route: for φ with (1/2 − K) φ = 0 the double layer vanishes in the domain by the interior
  Dirichlet uniqueness of 3.1, its outer normal derivative vanishes by the no-jump relation of
  2.4, so it vanishes outside by the exterior Neumann uniqueness, and φ, its jump, is zero;
  bijectivity of both by the Fredholm alternative in the dual system of
  SecondKindIntegralEquations (§2.1) with the adjointness of 2.4.
- **The nullspaces at −1/2** (`ker_half_add_boundaryOperators`): the nullspace of one half plus K
  is spanned by the constant 1, that of one half plus K′ by the natural charge ψ₀, whose integral
  is 1 and whose single-layer potential is constant on the closed domain. Kress, Theorem 6.21,
  p. 92, (6.37). Proof route: for φ with (1/2 + K) φ = 0 the double layer vanishes outside by the
  exterior Dirichlet uniqueness, so it is constant in the domain by the no-jump relation and the
  interior Neumann uniqueness, and φ is constant; Gauss's integral of 2.4 puts 1 in the nullspace.

*Needs:* 2.4, 3.1; SecondKindIntegralEquations §2.1, for the Fredholm alternative.

**Checks.**

- Unit circle: K φ = K′ φ = −(1/(4π)) ∫ φ dθ, so one half plus K annihilates the constants and
  ψ₀ = 1/(2π).
- Ellipse with semi-axes 2 and 1 (400-node Nyström): the smallest singular value of one half minus
  K is 1/3; the two smallest of one half plus K are 3·10⁻¹⁷ and 1/3; ψ₀ ranges over
  [0.0796, 0.1592] with integral 1, and its single layer is −0.0645318 at (0, 0), (1, 0.3) and
  (−0.5, −0.4).
- Negative control for the bijectivity: the shell between two concentric spheres has a
  disconnected boundary. On the inner sphere its outer normal points to the centre, so the double
  layer of the indicator φ of the inner sphere is +1 in the hole and 0 in the shell and outside;
  the jump relation from the shell gives K φ = 1/2 on the inner sphere and K φ = 0 on the outer
  one, so (1/2 − K) φ = 0 and one half minus K is not injective. The nullspace of one half plus K
  stays spanned by 1 there. Annulus 1 < r < 2 in the plane (Nyström, 200 nodes per circle): the
  smallest singular values of one half minus K are 1·10⁻¹⁶ and 1/4, those of one half plus K
  9·10⁻¹⁷ and 1/4.
- Negative control for the nullspace: for two disjoint balls the double layer of the indicator ψ
  of the first sphere is −1 in the first ball and 0 elsewhere, so K ψ = −ψ/2 and the nullspace of
  one half plus K is two-dimensional. Two unit disks with centres 3 apart (same Nyström): the two
  smallest singular values of one half plus K are 5·10⁻¹⁷ and 7·10⁻¹⁷, the third 0.425. The
  connectedness hypothesis cannot be dropped from either statement.

### 3.3 The Dirichlet and Neumann problems

- **Interior Dirichlet problem** (`exists_unique_interior_dirichlet`): for continuous boundary data
  f there is a function harmonic on the domain and continuous on its closure with boundary values
  f, unique on the closure, and it is the double layer of the solution of (1/2 − K) φ = −f. Kress,
  Theorems 6.22 and 6.23, p. 93. Existence and uniqueness are in Tau Ceti: uniqueness is 3.1, and
  existence is Perron's solution under the exterior sphere condition,
  `TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere` (PDE §3.4),
  transported by a linear isometry onto the ambient space, since a bounded twice continuously
  differentiable domain has an exterior ball at each boundary point (from the chart). The content
  of this headline is the solvability of the integral equation by 3.2 and the representation of
  the solution by the double layer, through the jump relation of 2.4.
- **Interior Neumann problem** (`exists_half_add_adjoint_eq_iff`): (1/2 + K′) ψ = g is solvable
  exactly when ∫ g dσ = 0, and the single layer of a solution has interior normal derivative g.
  Kress, Theorems 6.26 and 6.27, p. 94.

*Needs:* 3.2; PDE §3.4; SecondKindIntegralEquations §2.1, for the solvability condition.

**Checks.**

- Unit circle, f = cos θ: φ = −2 cos θ solves (1/2 − K) φ = −f (K cos θ = 0), and its double layer
  is r cos θ inside, the harmonic extension.
- Negative control: g = 1 has integral 2π ≠ 0 on the unit circle and no Neumann solution, as the
  divergence theorem requires.

## Layer 4: potentials on Lipschitz boundaries in space

### 4.1 Single and double layers of finite energy

`ballOpens` and `exteriorOpens` are the ball of radius R and the ball minus the closed domain, for
a ball containing the closed domain.

- **The single layer** (`exists_singleLayerPotential_mem_W1p`): for a square-integrable density,
  the single layer is in the first Sobolev space of the ball, so its trace does not jump, with
  norm at most C times the dual norm of the density; and ∫ ∇Sφ · ∇χ = ∫ φ χ dσ for continuously
  differentiable χ with compact support in the ball, which is the jump −φ of the conormal
  derivative. Sauter–Schwab, Theorem 3.1.16, p. 112, and Theorem 3.3.1, p. 115.
- **The double layer** (`exists_doubleLayerPotential_mem_W1p`): for a density of finite energy, the
  double layer is in the first Sobolev space of the domain and of the exterior region, the outer
  trace minus the inner trace is the density, the conormal derivatives do not jump
  (∫ over the two pieces of ∇Dψ · ∇χ is 0), and the squared norms are bounded by C times the
  squared Slobodeckij norm. Same locators. The exterior region is assumed Lipschitz, which holds
  when the closed domain lies in the ball; the statement needs the hypothesis to form the outer
  trace.

*Needs:* 1.2, 1.3, 1.4, 2.2; PDE §3.4 for the fundamental solution in the distributional sense.

**Checks.**

- The unit sphere, density 1: the single layer has ∫ |∇S1|² = 4π (all outside the ball), and the
  double layer is −1 inside and 0 outside, with jump 1 and no gradient.
- Negative control for the sign of the conormal jump: for φ = 1 on the unit sphere and a radial χ
  equal to 1 near the closed ball, the left side is −4π ∫₁^∞ χ′(r) dr = 4π, the area of the
  sphere, so the identity holds with +∫ φ χ dσ and fails with the opposite sign.

### 4.2 The boundary operators between the spaces

- **The single-layer operator** (`exists_slobodeckijNormSq_singleLayerPotential_le`): for
  t = 1/2 + s in (0, 1), the squared Slobodeckij norm of order t of the single layer on the
  boundary is at most C times the squared dual norm of order −(1 − t) of the density.
  Sauter–Schwab, Theorem 3.1.16, p. 112; the restriction |s| < 1/2 is Remark 3.1.18, p. 113.
- **The other operators**, for |s| < 1/2: the inner and outer traces K₋ and K₊ of the double
  layer map order 1/2 + s to itself; the inner and outer conormal derivatives K′₋ and K′₊ of the
  single layer map order −1/2 + s to itself; the hypersingular operator, minus the conormal
  derivative of the double layer, maps order 1/2 + s to −1/2 + s. By the jumps of 4.1,
  K₊ − K₋ is the identity and K′₊ − K′₋ is minus the identity. Sauter–Schwab, Theorem 3.1.16,
  p. 112, and Theorem 3.3.1, p. 115.

*Needs:* 4.1, 1.3.

**Checks.**

- The unit sphere: the single layer of a spherical harmonic of degree n is Yₙ/(2n + 1) on the
  sphere; for n = 0 it is 1 (quadrature: 1.0000000000000089), consistent with a gain of one order.

## Layer 5: ellipticity and Galerkin methods

### 5.1 Ellipticity

- **The single-layer form** (`singleLayerPotential_coercive`): ∫ φ Vφ dσ equals the energy of the
  single layer on the complement of the boundary, and is at least c times the squared dual norm.
  Sauter–Schwab, Theorem 3.5.3, p. 151, and (3.100). Proof route: the energy identity from 4.1 and
  the decay of the single layer at infinity; the bound from the trace of 4.1 in the dual form of
  1.3.
- **The hypersingular form** (`doubleLayerPotential_coercive`): for a connected boundary, the
  energy of the double layer bounds c times the infimum over constants a of the squared
  Slobodeckij norm of ψ − a. Sauter–Schwab, Theorem 3.5.3, p. 151, and (3.103), p. 152, under
  Convention 2.7.2, p. 67, which takes the domain and its exterior connected; for a bounded
  Lipschitz domain in space this is the connectedness of the boundary used here.

**Checks.**

- The unit sphere, φ = 1: ∫ φ Vφ dσ = 4π, and the exterior energy of 1/|x| is 4π (both computed).
- Negative control: two disjoint balls, ψ the indicator of the first sphere: its double layer is
  −1 in the first ball and 0 elsewhere, so the energy is 0 while ψ is not constant; the
  connectedness hypothesis of the hypersingular bound cannot be dropped.
- Negative control: in the plane the single layer of the constant 1 on the unit circle vanishes on
  the closed disk, since the mean of log |x − y| over the circle is log max(|x|, 1) (quadrature at
  0 and (0.5, 0.2): below 10⁻¹⁶). So ∫ φ Vφ dσ = 0 for φ = 1, the form is not coercive in the
  plane, and 5.1 is stated in space.

### 5.2 The single-layer operator and its Galerkin method

- **Isomorphism and Galerkin bound** (`exists_singleLayerOperator`): the single layer extends from
  the square-integrable densities to a continuous bijection from the dual space onto the trace
  space with c‖λ‖² ≤ λ(Vλ); on every finite-dimensional subspace the Galerkin equation has a
  unique solution, and its error is at most ‖V‖/c times the distance to the subspace.
  Sauter–Schwab, Theorem 3.5.3, p. 151, and, for the unique solvability with the weaker constant
  1 + ‖V‖/c, Theorem 4.2.1, pp. 223–224. Proof route: extend by density (1.3) and the bound of
  5.1; bijectivity by the Lax–Milgram lemma; the constant ‖V‖/c is Céa's lemma of
  GalerkinMethodsAndLagrangeFiniteElements (§1.3) for the form (λ, μ) ↦ μ(Vλ).

*Needs:* 5.1, 1.3.

**Checks.**

- Trivial subspace: the Galerkin solution is 0 and the bound ‖λ‖ ≤ ‖V‖/c ‖λ‖ holds because
  c ≤ ‖V‖, from c‖λ‖² ≤ λ(Vλ) ≤ ‖V‖ ‖λ‖².

### 5.3 Galerkin methods under a Gårding inequality

- **Convergence** (`eventually_galerkin_quasiOptimal_of_garding`): on a Hilbert space over ℝ or ℂ,
  let A be coercive, T compact, A + T injective, and let the finite-dimensional trial spaces
  approximate every element. Then A + T is bijective, and for all large n the Galerkin operator
  satisfies a uniform discrete inf-sup condition (with `Submodule.starProjection`), the Galerkin
  equation has a unique solution, and its error is at most C times the distance to the trial
  space. Sauter–Schwab, Theorem 4.2.9, p. 229, and Remark 4.2.8, p. 229; Kress, Theorem 13.7,
  p. 244. The trial spaces need not be nested. Proof route: bijectivity from the Fredholm
  alternative, since A + T = A(I + A⁻¹T) and I + A⁻¹T has index zero (Tau Ceti's
  `TauCeti.isFredholm_one_sub` and `ContinuousLinearMap.index_one_sub_eq_zero`, as in
  SecondKindIntegralEquations §2.1); the uniform inf-sup bound by contradiction with weak
  compactness and the strong convergence of the orthogonal projections; the error bound by
  Babuška's bound of GalerkinMethodsAndLagrangeFiniteElements (§1.3).

**Checks.**

- On ℓ² truncated to 400 coordinates, A = I and T = −3vvᵀ + 2wvᵀ with v ∝ (1/k), w ∝ ((−1)ᵏ/k^1.5):
  the discrete inf-sup constants are 2.25, 0.883, 0.899, 0.893 for n = 1, 2, 3, 5 and converge to
  the smallest singular value 0.8922; the ratio of the Galerkin error to the best error for
  u = (k^−1.2) is 1.52, 1.30, 1.19, 1.11, 1.06, 1.03 for n = 1, 2, 3, 5, 10, 20, tending to 1.
- Negative control (eventually, not always): on ℓ², A = I, T = −c vvᵀ with c = 1/v₁² = π²/6 ≈
  1.6449: A + T is injective (its eigenvalue on v is 1 − c ≈ −0.645) but the first Galerkin matrix
  is 0, singular; the inf-sup constants for n = 2, 3, 10 are 0.25, 0.361, 0.550 (they are
  |1 − (1⁻² + 2⁻² + ⋯ + n⁻²)|, whatever the truncation).
- Negative control: T = −A gives A + T = 0, not injective, and no Galerkin equation is solvable
  for u ≠ 0; the injectivity hypothesis cannot be dropped.

## Downstream consumers

- Boundary element spaces on surface meshes and their approximation rates consume the dual space
  and the Galerkin bounds of 5.2 and 5.3.
- Domain decomposition with boundary elements and the Steklov–Poincaré operator consume the trace
  space and its dual (1.2) and the ellipticity of 5.1.
- Collocation and Nyström methods for the second-kind equations of Layer 3 consume the compactness
  of 2.4 and the bijectivity of 3.2.
- [TimeHarmonicScattering](../TimeHarmonicScattering/README.md) consumes the definitions of the
  Conventions and of 2.1, 2.2, 2.6 and 4.1, which it copies; 1.4 and 2.1 for Green's formulas,
  uniqueness and Maxwell's equations; 2.2 for the Laplace kernel; 2.1–2.6 for the Helmholtz layer
  potentials, the interior eigenvalues and the Burton–Miller equation; 3.2 for the regularizer in
  the plane; and 4.1 for the exterior region of a Lipschitz obstacle.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Owned here:
- the boundary Sobolev spaces of order one half and their dual, as the trace space and through
  the Slobodeckij energy, the Gelfand triple and the weak conormal derivative;
- the pointwise outer unit normal and its agreement with the measure-theoretic normal;
- the fundamental solution of the Laplace operator in the plane and in space as a function on
  Tau Ceti's ambient space, the layer potentials and the boundary operators, weakly singular
  integral operators on surfaces, the jump relations and their uniform forms, Green's
  representation by layer potentials, the Hölder continuity of the single layer, the
  hypersingular operator and Calderón's identity;
- the second-kind boundary integral equations of potential theory and the interior Dirichlet and
  Neumann problems through them;
- the mapping properties of the potentials on Lipschitz boundaries in space for orders within one
  half of the energy space, and the ellipticity of the single-layer and hypersingular forms;
- Galerkin methods for the single-layer equation and for operators satisfying a Gårding
  inequality.

Not owned:
- the trace on Lipschitz domains, its kernel and the Lipschitz-graph surface measure (PDE §1.6,
  realised in Tau Ceti);
- the fundamental solution on Euclidean space and on the plane as functions, the weak maximum
  principle with the uniqueness of the Dirichlet problem, and Perron's solution of the Dirichlet
  problem under the exterior sphere condition (PDE §§3.2, 3.4, realised in Tau Ceti);
- the measure-theoretic outer normal of a Lipschitz domain, its chart formula and the divergence
  theorem on Lipschitz domains
  ([GeometricMeasureTheory](../GeometricMeasureTheory/README.md) §6.2, the normal realised in Tau
  Ceti);
- Sobolev–Slobodeckij spaces on the whole space
  ([ClassicalApproximationSpaces](../ClassicalApproximationSpaces/README.md), CA-D07); the
  energies here live on the boundary;
- the Fredholm property of I − K for compact K (Tau Ceti) and the spectral theory of compact
  operators ([BanachAlgebras](../BanachAlgebras/README.md) §8.1);
- the Fredholm theorems in dual systems and the compactness of weakly singular kernels on subsets
  of Euclidean space with Lebesgue measure (SecondKindIntegralEquations §§1.3, 2.1);
- Céa's lemma, Babuška's bound and the discrete inf-sup theory
  ([GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)
  §§1.2–1.3);
- Gårding's inequality for elliptic forms on domains and the Fredholm alternative for elliptic
  boundary value problems (PDE §§4.1, 4.3); 5.3 is the abstract Galerkin statement and does not
  restate them.

Boundary in one sentence: everything that lives on the boundary of a domain and is built from the
Laplace fundamental solution is here; traces, interior potential theory, abstract Fredholm theory
and abstract Galerkin bounds are consumed.

## Exact supplier contracts

### From Mathlib

- `InnerProductSpace.HarmonicOnNhd`, gradients of real functions on inner product spaces,
  `Submodule.starProjection`, `Metric.infDist`, the Euclidean Hausdorff measure, the eigenvalue
  alternative and the theory of compact operators.
- `TendstoUniformly`, `HolderWith`, `HolderOnWith` and the lower Lebesgue integral (2.5, 2.6).

### From Tau Ceti

- **Lipschitz domains and the trace** (`TauCeti/Analysis/Sobolev/LipschitzDomain/`):
  `TauCeti.W1p.frontierTrace`, `TauCeti.W1p.ker_frontierTrace`,
  `TauCeti.W1p.frontierTrace_ae_eq_of_continuousOn`,
  `TauCeti.isLipschitzDomainWith_of_contDiffAt_fderiv_eq_zero`.
- **Fundamental solutions** (`TauCeti/Analysis/PDE/FundamentalSolution/`):
  `TauCeti.newtonianKernel_three`, `TauCeti.planarNewtonianKernel`.
- **The Dirichlet problem** (`TauCeti/Analysis/InnerProductSpace/Laplacian/Comparison.lean`,
  `TauCeti/Analysis/PDE/Perron/Barrier.lean`): `TauCeti.eqOn_of_harmonicOnNhd_of_eqOn_frontier`
  (3.1), `TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere`
  (3.3).
- **The measure-theoretic normal**
  (`TauCeti/Analysis/BoundedVariation/ReducedBoundary/Basic.lean`): `TauCeti.outerNormal` (1.4).
- **The circle energy** (`TauCeti/Analysis/Sobolev/Circle/Slobodeckij.lean`):
  `TauCeti.CircleSobolev.slobodeckijEnergy`, compared in a Check of 1.1.
- **Fredholm theory** (`TauCeti/Analysis/Fredholm/CompactPerturbation.lean`):
  `TauCeti.isFredholm_one_sub`, `ContinuousLinearMap.index_one_sub_eq_zero` (5.3).

### From [PDE](../PDE/README.md)

- §1.6: the trace on bounded Lipschitz domains, its kernel, the extension operator and the graph
  surface measure (Layers 1 and 4).
- §1.2: the density of smooth functions in the first Sobolev space (1.4).
- §3.2: the weak maximum principle (3.1).
- §3.4: the fundamental solution and its distributional Laplacian (2.2, 4.1), and Perron's
  solution of the Dirichlet problem under the exterior sphere condition (3.3).

### From [GeometricMeasureTheory](../GeometricMeasureTheory/README.md)

- §6.2: on a bounded Lipschitz domain almost every boundary point is in the reduced boundary, the
  outer normal in a chart is (−1, ∇γ)/√(1 + |∇γ|²) almost everywhere, and the divergence theorem
  holds for compactly supported continuously differentiable fields against the surface measure;
  on a C¹ domain the normal is the continuous classical normal (1.4, 2.1, 2.5, 2.6).

### From SecondKindIntegralEquations

- §1.2: `IsKernelOperator`, copied verbatim (2.3, 2.4, Layer 3).
- §1.3: the compactness of weakly singular kernels on subsets of Euclidean space, as the model for
  2.3.
- §2.1: the first and second Fredholm theorems and the Fredholm alternative in dual systems of
  Banach spaces, for compact operators adjoint in a nondegenerate pairing (3.2, 3.3).

### From [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)

- §1.3: Céa's lemma (5.2) and Babuška's bound (5.3).

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- General second-order operators with constant coefficients, the Helmholtz equation and the
  Maxwell system: their fundamental solutions are not available on Tau Ceti's ambient space, and
  the Helmholtz operators lose ellipticity at interior eigenvalues.
- The endpoint orders s = ±1/2, which need regularity of the domain beyond Lipschitz
  (Sauter–Schwab, Remark 3.1.18, p. 113), and the spaces on open surfaces with their extension by
  zero.
- Existence for the exterior problems, whose uniqueness is in 3.1: the Dirichlet problem with the
  modified double layer (Kress, Theorems 6.24–6.25, pp. 93–94) and the Neumann problem by the
  single layer (Theorems 6.28–6.29, p. 95).
- The single-layer form in the plane, which is coercive only after a scaling of the domain or on
  densities of mean zero.
- Boundary element spaces on surface meshes, their approximation and inverse estimates, the
  convergence rates of the Galerkin methods, and the quadrature of the singular integrals.

## Prior formalization

lean-NASC (github.com/bjbraams/lean-NASC, commit 609a366) proves without `sorry` a form of 5.3,
eventually_galerkin_wellPosed_compactPerturbation in NASC/BoundaryElements.lean: over ℂ, for a
form coercive in modulus plus a compact operator with injective sum and dense finite-dimensional
trial spaces, the Galerkin equations are eventually uniquely solvable with a uniform
quasi-optimal bound (without the bijectivity and inf-sup conclusions). It states with `sorry` a
trace bound and an ellipticity bound for the single layer in space, the normal-derivative jump on
a circle (NASC/BoundaryElements.lean), and the range of the trace (NASC/FiniteElements.lean).
Tau Ceti (commit 2fd255d) proves the trace on bounded Lipschitz domains with its kernel, the
Newtonian kernels with their harmonicity off the singularity, the uniqueness of the Dirichlet
problem on compact sets and its solvability by Perron's method under the exterior sphere
condition (so the existence and uniqueness conclusions of 3.3), the measure-theoretic outer normal
with the Gauss–Green formula against the perimeter measure, and the Slobodeckij energy on the
circle. Mathlib (commit 1b1ccf4) has
harmonic functions, and no fractional Sobolev spaces on surfaces or layer potentials.

## References

- S. A. Sauter and C. Schwab, *Boundary Element Methods*, Springer Series in Computational
  Mathematics 39, Springer, 2011. Cited as Sauter–Schwab.
- R. Kress, *Linear Integral Equations*, 3rd ed., Applied Mathematical Sciences 82, Springer,
  2014. Cited as Kress.
- D. Colton and R. Kress, *Integral Equation Methods in Scattering Theory*, Wiley, 1983; reprinted
  as SIAM Classics in Applied Mathematics 72, 2013. Cited as Colton–Kress.
- A. Ern and J.-L. Guermond, *Finite Elements I: Approximation and Interpolation*, Texts in
  Applied Mathematics 72, Springer, 2021. Cited as Ern–Guermond I.
