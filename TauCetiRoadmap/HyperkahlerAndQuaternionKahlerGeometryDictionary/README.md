# Roadmap: hyperkähler and quaternion-Kähler geometry, a dictionary

**Summary.** This roadmap states the objects in which work on hyperkähler 4-manifolds,
hyperkähler moduli spaces and quaternion-Kähler geometry states its theorems, each in the
generality those theorems need, with the short facts that make it meaningful and computed examples
that fix every convention. Manifolds are smooth and Hausdorff, metrics are smooth, and every
complex structure is orthogonal for the metric.

The layers below build, in order: quaternionic Hermitian structures, and definite triples of
2-forms on an oriented 4-space with the metric they determine (Layer 0); hyperkähler structures,
hyperkähler triples on oriented 4-manifolds and the twistor sphere (Layer 1); hyperkähler moment
maps and quotients (Layer 2); the Gibbons–Hawking construction, multi-centre metrics and the
Taub–NUT space (Layer 3); gravitational instantons and the six families of model ends ALE, ALF,
ALG, ALG*, ALH and ALH* (Layer 4); special Kähler manifolds and their period matrix (Layer 5);
quaternion-Kähler structures, quaternionic projective space and quotients of quaternionic
hyperbolic space (Layer 6); the ADHM quotient with its Nakajima metric, and the moduli spaces of
monopoles on ℝ³ (Layer 7).

Three theorems show what the definitions say.

1. **Closed triples.** On a Riemannian manifold, three orthogonal almost complex structures I, J,
   K with IJ = K are parallel for the Levi-Civita connection, that is form a hyperkähler
   structure, exactly when their three Kähler forms are closed; equivalently, three 2-forms that
   are pointwise a standard quaternionic triple define a hyperkähler structure exactly when they
   are closed. A hyperkähler metric is Ricci-flat.
2. **Quotients.** Let a Lie group G act on a second-countable hyperkähler manifold of dimension
   4m without boundary, preserving its three Kähler forms, with a hyperkähler moment map. If G
   acts freely and properly on the level of the moment map at a value fixed by the coadjoint
   action, that level is a submanifold and its quotient by G is hyperkähler of dimension
   4m − 4 dim G. On the ADHM data (B₁, B₂, i, j) for ℂⁿ and ℂ^r, the unitary group U(n) acts
   freely on the level (t/2i)·1 of the real moment map for every real t ≠ 0, so for r ≥ 1 the
   ADHM quotient is a hyperkähler manifold of dimension 4nr.
3. **Gibbons–Hawking.** For a smooth positive function V on an open set of a flat 3-manifold
   and a circle bundle with connection θ, the triple dx_i ∧ θ + V dx_j ∧ dx_k, which is
   pointwise a hyperkähler triple for the metric V g + V⁻¹θ², is closed, and so a hyperkähler
   triple, exactly when dθ = ∗dV; V is then harmonic. With V = 1/(2r) on the bundle of degree −1
   it is flat ℝ⁴ minus a point.

**How it sits in Tau Ceti.** Kähler forms, Hodge stars, self-dual forms and connection forms come
from the Tau Ceti library, and ComplexKahlerGeometry identifies Kähler with parallel complex
structures. HamiltonianReduction supplies moment maps, regular levels and form descent for the
quotients; SmoothBundlesConnections free proper quotients, circle bundles, connections and gauge
groups; RiemannianGeometry curvature, submersions and quotients by isometries;
RealSemisimpleLieGroups the symmetric space ℍH^m. The roadmap proves no classification, existence
or Torelli theorem: it is the vocabulary in which those results are stated.

## Conventions

- **Manifolds and metrics.** Manifolds are smooth, Hausdorff and modelled on finite-dimensional
  real spaces (Mathlib's `IsManifold` over a model with corners). A Riemannian metric is a smooth
  fibre metric on the tangent bundle (Mathlib's `Bundle.RiemannianBundle` with
  `IsContMDiffRiemannianBundle`), its Levi-Civita connection is Mathlib's
  `CovariantDerivative.leviCivitaConnection`, and a section A of End(TM) is *parallel* when its
  covariant derivative for the induced connection on End(TM) (Tau Ceti's `CovariantDerivative.hom`)
  vanishes. The closed-triple criterion and the Ricci-flatness of §1.1 and the closedness
  criterion of §3.1 are identities between tensors at each point, which hold at boundary points as
  well; they are made for manifolds with boundary or corners too, and the two closedness
  criteria also without the Hausdorff hypothesis, which they do not use (the Ricci tensor of Tau
  Ceti is defined on Hausdorff manifolds, so Ricci-flatness keeps it). Every other statement
  about manifolds is made for manifolds without boundary that are second countable, the setting of
  HamiltonianReduction (its Conventions 2) and of SmoothBundlesConnections B1.4, except where a
  manifold with boundary is named as such (the closed domain {r ≥ R} of §4.2). Without these
  hypotheses the regular-level atlas and the free proper quotient theorem fail at boundary points
  (Check of §2.2), and a closed half-space of ℝ⁴ would be a gravitational instanton (§4.1).
- **Quaternions.** ℍ has basis 1, i, j, k with ij = k, the inner product ⟨p, q⟩ = Re(p̄q) and
  coordinates q = x₀ + x₁i + x₂j + x₃k; ℍ^m carries the sum of these inner products (Mathlib's
  `Quaternion` with its inner product space structure). The standard complex structures I, J, K
  on ℍ^m are left multiplication by i, j, k in every component. They commute with right
  multiplication by quaternions, so ℍ^m is a right ℍ-module. A *quaternionic subspace* is one
  invariant under I, J and K, that is a left ℍ-submodule; the quaternionic line through q ≠ 0 is
  ℍq. The right lines qℍ are not quaternionic in this sense (for q = (1, i), J(1, i) = (j, −k) while
  the element of qℍ with first entry j is (j, k)); they are the lines of the projective and
  hyperbolic spaces of Layer 6, where Q is spanned by right multiplications, the mirror convention.
  Witness: on ℍ, I sends (1, i, j, k) to (i, −1, k, −j) and IJ = K. Right multiplications
  R_i, R_j, R_k satisfy R_iR_j = R_(ji) = −R_k, so a convention built on them would have IJ = −K.
- **Kähler forms.** For an orthogonal almost complex structure A of a metric g the Kähler form
  is ω_A(u, v) = g(Au, v), so that g(u, v) = ω_A(u, Av). This is Tau Ceti's
  `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` and the metric
  `TauCeti.SmoothTwoForm.Compatible.metric` of a compatible pair, g(u, w) = σ(u, Jw), and the
  convention of ComplexKahlerGeometry. Witness, with
  eᵃ = dx_a on ℍ: ω_I = e⁰¹ + e²³, ω_J = e⁰² − e¹³, ω_K = e⁰³ + e¹². Freed's (2.2) writes
  ω_T(ξ₁, ξ₂) = g(ξ₁, Tξ₂), which is −ω_T here; Freed's (1.5) and (1.16), used in Layer 5, agree
  with the convention here (on ℂ with τ = i both give ω = dx ∧ dy).
- **Orientation and self-duality.** ℍ^m is oriented by the complex orientation of I; on ℍ this is
  dx₀ ∧ dx₁ ∧ dx₂ ∧ dx₃. The three forms above are self-dual for it, ω_a ∧ ω_b = 2δ_ab dvol, and
  each of I, J, K is compatible with the orientation in the sense of Tau Ceti's
  `TauCeti.SmoothAlmostComplexStructure.IsCompatibleOrientation`. A triple (ω₁, ω₂, ω₃) with
  complex structures J_a, ω_a(u, v) = g(J_a u, v), is *oriented* when J₁J₂ = J₃. Replacing ω₃ by
  −ω₃ keeps every relation ω_a ∧ ω_b = 2δ_ab dvol and destroys this one, which is why CVZ24
  (remark after (1.1)) allows that replacement; the orientation condition here fixes the sign
  once.
- **Holomorphic symplectic form.** σ = ω_J + iω_K is of type (2, 0) for I:
  σ(Iu, v) = −ω_K(u, v) + iω_J(u, v) = iσ(u, v). This is the normalisation of K3Surfaces §2.1.
- **Moment maps.** As in HamiltonianReduction: ξ_M(x) is the derivative at t = 0 of exp(tξ)·x,
  and a moment map satisfies d⟨μ, ξ⟩ = ι_(ξ_M)ω. Imaginary quaternions are identified with ℝ³ by
  the basis i, j, k. Witness: the circle e^(it) acting on ℍ by q ↦ qe^(it) commutes with I, J, K,
  has ξ_M(q) = qi for ξ = 1, and the triple of moment maps μ(q) = −½ qiq̄, that is
  μ_a(q) = ½ Re(iq̄e_aq) with (e₁, e₂, e₃) = (i, j, k). So μ(1) = (−½, 0, 0) and |μ(q)| = ½|q|².
- **Circle bundles and connections.** The circle is ℝ/2πℤ, acting with generator ∂_φ. A
  connection on a principal circle bundle P → B is a real 1-form θ with θ(∂_φ) = 1, invariant
  under the action, and its curvature is the 2-form F on B with dθ = π*F (SmoothBundlesConnections
  B3.1 and B4.1 in their real identification). On the charted total space of a smooth principal
  `Circle`-bundle this is Tau Ceti's `TauCeti.PrincipalBundle.IsConnectionForm`, a form with values
  in the Lie algebra of `Circle`, read in ℝ through a linear functional. The Chern number over a
  closed oriented surface S is (1/2π)∫_S F (SmoothBundlesConnections B6.2–B6.3). The fibre of P
  through a point has length 2π/√V in the metric of Layer 3. Sign witness: with q = z₁ + jz₂, the
  action q ↦ qe^(it) is (z₁, z₂) ↦ (z₁e^(it), z₂e^(it)), so the bundle q ↦ ½qiq̄ of §3.1 over the
  sphere |y| = ½ is the Hopf bundle of SmoothBundlesConnections B6.2, with the same connection
  Im(z̄ dz) on the unit sphere. B6.2 finds ∫F = 2π for the orientation of ℂP¹ in which z ↦ [1 : z]
  preserves orientation; the map [z₁ : z₂] ↦ ½qiq̄ sends ∂_u, ∂_v at z = 0 to −e₃, −e₂ at the point
  (½, 0, 0), a negative frame for the sphere oriented as a boundary, so the Chern number is −1 here.
- **Gibbons–Hawking orientation.** On an open set of ℝ³ or of a flat quotient ℝ³/Λ with parallel
  coordinates x₁, x₂, x₃, the base is oriented by dx₁ ∧ dx₂ ∧ dx₃ and ∗ is its flat Hodge star.
  The total space is oriented by dx₁ ∧ dx₂ ∧ dx₃ ∧ θ, and the triple is
  ω_i = dx_i ∧ θ + V dx_j ∧ dx_k for (i, j, k) a cyclic permutation of (1, 2, 3). Witness: take
  as Gibbons–Hawking coordinates y = (y₁, y₂, y₃) = −μ = ½ qiq̄ on ℍ ∖ 0, with V = 1/(2|y|) and
  θ = V⟨qi, ·⟩. At q = 1, in the coordinates x₀, …, x₃ of ℍ, one has dy₁ = dx₀, dy₂ = dx₃,
  dy₃ = −dx₂ and θ = dx₁, so dy₁ ∧ dy₂ ∧ dy₃ ∧ θ = dx₀ ∧ dx₁ ∧ dx₂ ∧ dx₃ and
  (ω₁, ω₂, ω₃) = (ω_I, ω_J, ω_K). The orderings of SZ24 §3.1.1 (its ω₁ = V dx ∧ dy + dz ∧ θ is ω₃
  here, a cyclic relabelling) and of CVZ24 (2.7)–(2.9)
  ((ω_I, ω_J, ω_K) = (ω₃, −ω₂, ω₁) with (x₁, x₂, x₃) = (x, y, θ₂)) are rotations of this triple of
  determinant one, so they are oriented as well.
- **Curvature.** R(X, Y) = ∇_X∇_Y − ∇_Y∇_X − ∇_[X,Y], sectional curvature
  K(u, v) = ⟨R(u, v)v, u⟩ for orthonormal u, v, and Ric(Y, Z) = tr(X ↦ R(X, Y)Z), as in
  RiemannianGeometry. The curvature norm |Rm| is Tau Ceti's Hilbert–Schmidt
  `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm`, the sum of Rm(e_i, e_j, e_k, e_l)² over
  all orthonormal indices. Witness: the unit sphere Sⁿ has |Rm|² = 2n(n − 1), which is 24 for
  n = 4; a sum over i < j, k < l would give 6. Humbert writes R with the opposite sign, so his
  (2.24) and (2.27) state sectional curvature −4 in the convention here.
- **Monopoles.** 𝔰𝔲(2) carries the inner product ⟨X, Y⟩ = −½ tr(XY), for which iσ₁, iσ₂, iσ₃
  (Pauli matrices) are orthonormal; it is oriented by this basis. Then Φ = diag(i, −i) has
  |Φ| = 1, matching KS15 (1.3) and (2.53); the inner product −tr would give |Φ|² = 2. Curvature is
  F_A = dA + ½[A ∧ A] and ∇_AΦ = dΦ + [A, Φ], as in YangMillsConnectionsAndCaloricGauge. ℝ³ is
  oriented by dx₁ ∧ dx₂ ∧ dx₃, and the charge is the degree of Φ/|Φ| on large spheres oriented as
  boundaries of balls.
- **Monopole moduli notation.** M_k is the framed moduli space (dimension 4k), N_k = M_k/U(1) the
  unframed one (dimension 4k − 1), M_k^c the centred framed space (dimension 4k − 3) and
  M⁰_k = M_k^c/U(1) the reduced space (dimension 4k − 4), as in KS15 (Definition 2.7, (2.41),
  (2.42), Definition 2.10 and the remarks after it). KR24 §6 writes N_k for the centred space
  M_k/ℝ³; the notation here is KS15's.
- **Asymptotic decay.** A quantity is O(r^(−a)) on an end when it is bounded by C r^(−a) for r
  large. Decay of a tensor of order δ means decay of its k-th covariant derivatives at the rate
  r^(−δ−k) for every k ≥ 0, measured with the model metric and its Levi-Civita connection.

## Layer 0: quaternionic linear algebra

### 0.1 Quaternionic Hermitian structures

Let (W, g) be a Euclidean space. A *quaternionic Hermitian structure* on W is a triple (I, J, K) of
g-orthogonal complex structures with IJ = K. Its Kähler forms are ω_I, ω_J, ω_K with the
convention above, and the *standard triple* is the one of ℍ^m (Conventions). Prove:

- **Algebra.** IJ = K forces JK = I, KI = J and IJ = −JI; dim W = 4m; for (a, b, c) ∈ ℝ³,
  (aI + bJ + cK)² = −(a² + b² + c²). Every quaternionic Hermitian structure is isometric to the
  standard one on ℍ^m: an orthonormal basis of the form {v_l, Iv_l, Jv_l, Kv_l} exists, by
  induction on m using the orthogonal complement of span(v, Iv, Jv, Kv).
- **The forms determine the structure.** Write ω♭: W → W* for u ↦ ω(u, ·). Then
  I = (ω_K♭)⁻¹ ∘ ω_J♭, J = (ω_I♭)⁻¹ ∘ ω_K♭ and K = (ω_J♭)⁻¹ ∘ ω_I♭, and g(u, v) = ω_I(u, Iv). So a
  triple of 2-forms is *standard at a point* when some linear isomorphism carries it to the
  standard triple, and then it determines g, I, J and K.
- **Stabilisers.** The linear maps preserving (ω_I, ω_J, ω_K) form the group Sp(m) of
  g-orthogonal maps commuting with I, J and K; those preserving (I, J, K) form GL(m, ℍ), acting
  on ℍ^m by right multiplication of rows by invertible quaternionic matrices (Hit92 §3.1), and
  Sp(m) is the subgroup of quaternionic unitary matrices (AᴴA = 1). For m = 1 the second group is
  ℍ^× acting by right multiplication and the first is Sp(1), the unit quaternions, identified with
  SU(2) by the complex-matrix representation of ℍ.

*Needs:* Mathlib `Quaternion`, `Matrix.unitaryGroup`, `Matrix.specialUnitaryGroup`; Tau Ceti
`TauCeti.AlmostComplexStructure`, `Quaternion.toComplexMatrix` (the star-algebra embedding of ℍ
in 2 × 2 complex matrices, which identifies Sp(1) with SU(2)) and `TauCeti.isCompact_unitary_quaternion`
(the compact group Sp(m) of quaternionic unitary matrices; Tau Ceti's
`TauCeti.quaternionUnitaryIsometry` lets it act on columns from the left, commuting with right
scalars, the mirror image of the action on rows here).

**Checks.**

- On ℍ, I(1) = i, I(i) = −1, I(j) = k, I(k) = −j; J(1) = j, J(i) = −k; IJ(1) = I(j) = k = K(1).
- (I + J)² = I² + IJ + JI + J² = −2 because IJ + JI = 0, matching −(1 + 1 + 0); for the pair
  (I, I), which commutes, (I + I)² = −4, so the formula needs anticommutation.
- The formula I = (ω_K♭)⁻¹ ∘ ω_J♭ on ℍ: ω_J♭(1) = e², ω_K♭ sends i to e², so I(1) = i. The
  right-multiplication triple has R_iR_j = −R_k and its forms e⁰¹ − e²³, e⁰² + e¹³, e⁰³ − e¹²
  are anti-self-dual, so it is not standard for the orientation above.
- Stabiliser dimensions for m = 1: dim Sp(1) = 3, dim GL(1, ℍ) = 4; the scaling by 2 preserves
  (I, J, K) but multiplies each ω_a by 4.

### 0.2 Definite triples on an oriented four-dimensional space

Let W be an oriented real vector space of dimension 4 with a positive volume form μ, and
ω = (ω₁, ω₂, ω₃) three 2-forms. Define the symmetric matrix Q by ω_a ∧ ω_b = 2Q_ab μ. The triple is
*definite* when Q is positive definite (SZ24, Definition 2.9). Prove:

- **The metric.** A definite triple spans a 3-dimensional subspace on which the wedge pairing is
  positive definite. There is a unique metric g_ω on W for which every ω_a is self-dual and whose
  volume form is det(Q)^(1/3) μ. Route: the self-dual subspace of a metric is a maximal positive
  subspace of the wedge pairing, a positive 3-space determines a conformal class (the standard
  correspondence between conformal classes on an oriented 4-space and maximal positive subspaces
  of Λ²), and the volume normalisation fixes the scale.
- **Independence.** g_ω does not depend on μ: replacing μ by fμ replaces Q by Q/f and leaves
  det(Q)^(1/3)μ unchanged. For A ∈ GL(3, ℝ) the triple Aω (with (Aω)_a = Σ_b A_ab ω_b) spans the
  same 3-space, has matrix AQAᵀ and volume form |det A|^(2/3) det(Q)^(1/3) μ, so its metric is
  |det A|^(1/3) g_ω; for A ∈ O(3) the metric is unchanged.
- **Hyperkähler triples.** A definite triple is *hyperkähler* when det(Q)^(−1/3) Q is the identity
  (SZ24, Definition 2.10, which phrases it as the metric being hyperkähler). Then
  ω_a ∧ ω_b = 2δ_ab dvol_(g_ω), the maps J_a with ω_a(u, v) = g_ω(J_a u, v) are orthogonal complex
  structures, and J₁J₂ = ±J₃. The triple is an *oriented hyperkähler triple* when J₁J₂ = J₃; this
  holds exactly when some orientation-preserving linear isomorphism carries ω to the standard
  triple of ℍ. Replacing ω₃ by −ω₃ turns an unoriented one into an oriented one (CVZ24, remark
  after (1.1)).

*Needs:* §0.1; Tau Ceti `Orientation.hodgeStar` (pointwise) and `TauCeti.selfDualSubspace`; Tau Ceti
`TauCeti.exists_almostComplexStructure_inner_eq_iff` (a 2-form is the Kähler form of a
compatible complex structure exactly when it is self-dual or anti-self-dual of norm √2) and
`TauCeti.AlmostComplexStructure.ofSelfDual`.

**Checks.**

- The standard triple with μ = dx₀ ∧ dx₁ ∧ dx₂ ∧ dx₃ has Q = Id, so g_ω is Euclidean.
- Scaling: for c ≠ 0, cω has matrix c²Q and det(c²Q)^(1/3) = c² det(Q)^(1/3), so the volume form
  is multiplied by c² and g_(cω) = |c| g_ω (volume scales as the square of a metric in dimension
  4); for c = −1 the triple −ω has the metric of ω.
  2·(standard) has Q = 4Id, normalised matrix Id, and is the hyperkähler triple of the metric
  2g_Euclid.
- A rotation A ∈ SO(3) gives AQAᵀ with the same determinant and the same metric; A = diag(1, 1, −1)
  gives an unoriented hyperkähler triple, with J₁J₂ = −J₃.
- (ω_I, ω_J, ω_J + ω_K) has Q with rows (1, 0, 0), (0, 1, 1), (0, 1, 2), positive definite with
  determinant 1, so g_ω is Euclidean; the normalised matrix is Q ≠ Id, and indeed |ω_J + ω_K|² = 4
  ≠ 2, so the third form is the Kähler form of no complex structure. The triple is definite and
  not hyperkähler.
- (ω_I, ω_J, ω_I) has singular Q, and the right-multiplication triple has Q = −Id for this
  orientation: neither is definite.

### Examples

The standard triple of ℍ^m; its images under Sp(m) and under SO(3) rotations of the triple; the
anti-self-dual triple of right multiplications, which is standard for the opposite orientation.

### Dependencies

Mathlib `Quaternion`; Tau Ceti pointwise Hodge star, self-dual subspaces and almost complex
structures; Tau Ceti compact symplectic groups.

## Layer 1: hyperkähler structures

### 1.1 Hyperkähler structures

Let (M, g) be a smooth Riemannian manifold, with Levi-Civita connection ∇ (Conventions). Define
`IsHyperkahler`: three smooth almost complex structures I, J, K (J₁, J₂, J₃ in the formal
statements) form a *hyperkähler structure* on (M, g) when each is g-orthogonal, IJ = K, and each is ∇-parallel (CVZ24,
Definition 1.1, in dimension 4; Hit92 §2.1). The conditions on K follow from those on I and J and
IJ = K (g(IJu, IJv) = g(Ju, Jv) = g(u, v), and ∇K = (∇I)J + I(∇J)); they are listed so that the
three structures enter alike. By §0.1, dim M is then a multiple of 4. Equivalently
(g, I), (g, J), (g, K) are Kähler in the sense of ComplexKahlerGeometry §6.1 and IJ = K: by Tau
Ceti's `TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`,
applied to the Levi-Civita connection of g (torsion-free and metric), a g-orthogonal almost
complex structure is Levi-Civita-parallel exactly when its Kähler form is closed and its Nijenhuis
tensor vanishes; `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` is the
same statement for the metric of a compatible pair (ω, A), which for ω = ω_A has the values of g.
The *Kähler triple* is (ω_I, ω_J, ω_K), with ω_A(u, v) = g(Au, v). Prove:

- **Closed triples (Hit92, Theorem 2).** Let I, J, K be g-orthogonal smooth almost complex
  structures with IJ = K. Then (I, J, K) is a hyperkähler structure exactly when ω_I, ω_J and ω_K
  are closed (`isHyperkahler_iff_isClosed_kahlerTwoForm`). Through §0.1 this is the criterion for
  forms alone: three smooth 2-forms on M that are standard at every point define a metric and three
  almost complex structures, and these form a hyperkähler structure exactly when the three forms
  are closed. Route: let σ = ω_J + iω_K. Its kernel in the complexified tangent bundle is the
  −i-eigenbundle T^(0,1) of I. For X, Y sections of the kernel, dσ(X, Y, Z) = −σ([X, Y], Z), so a
  closed σ has involutive kernel; by Tau Ceti's
  `TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff` the
  Nijenhuis tensor of I vanishes. With ω_I closed, I is parallel by
  `TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`; the
  same argument with the cyclic permutations gives J and K. Conversely parallel forms are closed,
  by the same theorem.
- **Ricci-flatness.** A hyperkähler metric is Ricci-flat: its Ricci tensor vanishes at every point
  (`IsHyperkahler.ricciTensor_eq_zero`). Route: on a Kähler manifold the Ricci form
  ρ(X, Y) = Ric(IX, Y) is −½ Σ_l ⟨R(X, Y)e_l, Ie_l⟩ for an orthonormal frame (e_l), by the first
  Bianchi identity (RiemannianGeometry §1.1) and ∇I = 0. Each R(X, Y) commutes with I, J and K,
  and for an endomorphism A commuting with J the trace of I ∘ A vanishes, because J⁻¹IJ = −I; so
  ρ = 0 and Ric = 0.
- **Operations.** Products of hyperkähler manifolds (with the product triple), open subsets,
  and quotients by groups acting freely and properly discontinuously by isometries preserving
  I, J and K are hyperkähler. The quotient carries the descended metric and forms
  (RiemannianGeometry R4, item 7, with Tau Ceti's `Bundle.ContMDiffRiemannianMetric.quotient`
  and `TauCeti.SmoothForm.descend`).

*Needs:* Conventions, §0.1; ComplexKahlerGeometry §1.3 (eigenbundles and the Nijenhuis tensor),
§6.1; RiemannianGeometry §1.1, R4 item 7; Mathlib `CovariantDerivative.leviCivitaConnection`,
`CovariantDerivative.IsLeviCivitaConnection`; Tau Ceti `TauCeti.SmoothAlmostComplexStructure`,
`TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`, `TauCeti.SmoothForm.IsClosed`,
`CovariantDerivative.hom`, `TauCeti.SmoothTwoForm.IsKahler`,
`TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero`,
`TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`,
`TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`,
`CovariantDerivative.ricciTensor`; for the quotients, Tau Ceti
`Submodule.instLieAddGroupOrbitRelQuotient`, `TauCeti.instIsManifoldAddQuotient`,
`Bundle.ContMDiffRiemannianMetric.quotient` and `TauCeti.SmoothForm.descend`.

**Checks.**

- Flat ℍ^m with the standard triple; its quotient ℍ^m/Λ by a lattice of translations, a flat
  hyperkähler torus with the descended metric and forms.
- The K3 structure of K3Surfaces §2.1 is a compact hyperkähler 4-manifold, with the same
  normalisation σ = ω_J + iω_K.
- On ℝ⁴ with g = f·g_Euclid, f = 4/(1 + |x|²)², the triple f·(ω_I, ω_J, ω_K) is standard at every
  point for g but not closed (d(fω_I) = df ∧ ω_I ≠ 0, since wedge with ω_I is injective on
  1-forms); g is the round metric of S⁴ minus a point, with Ric = 3g ≠ 0, so no closedness-free
  version of the closed-triple criterion can hold.
- The Ricci-form identity on the unit S² with its complex structure: Ric = g, ρ(e₁, Ie₁) = 1, and
  Σ_l ⟨R(e₁, Ie₁)e_l, Ie_l⟩ = ⟨−Ie₁, Ie₁⟩ + ⟨e₁, −e₁⟩ = −2, so the factor is −½.
- The relation IJ = K is a condition of its own: on flat ℍ the constant structures (I, J, −K) are
  each orthogonal and parallel, with closed forms ω_I, ω_J, −ω_K, but IJ = K ≠ −K, so they are not
  a hyperkähler structure in this order; a predicate that asked only for three parallel orthogonal
  structures would accept them.
- The ℤ/2 acting on ℍ by q ↦ −q preserves the triple but fixes 0, so ℍ/{±1} is not a manifold
  and is excluded by the freeness hypothesis.

### 1.2 Hyperkähler triples on oriented four-manifolds

Let M be an oriented 4-manifold. A *hyperkähler triple* on M is a triple ω = (ω₁, ω₂, ω₃) of
closed 2-forms that is an oriented hyperkähler triple at every point (§0.2). Its metric g_ω is the
pointwise metric of §0.2; it is smooth. (SZ24, §2.4 and Definition 2.10; CVZ24, Definition 1.1.)
Prove:

- The J_a with ω_a(u, v) = g_ω(J_a u, v) form a hyperkähler structure on (M, g_ω) with Kähler
  triple ω, by §1.1; conversely the Kähler triple of a hyperkähler structure on a 4-manifold
  oriented by I is a hyperkähler triple. So the two notions are the same datum in dimension 4.
- Every ω_a is self-dual for g_ω and ω_a ∧ ω_b = 2δ_ab dvol_(g_ω).
- A *definite triple* of closed forms (SZ24, Definition 2.9) has a smooth metric g_ω; the
  triple is hyperkähler exactly when its normalised matrix is the identity and it is oriented.

*Needs:* §0.2, §1.1; Tau Ceti `TauCeti.SmoothTwoForm.exists_smoothAlmostComplexStructure_inner_eq_iff`,
`TauCeti.SmoothForm.selfDualForms`, `TauCeti.riemannianVolumeForm`.

**Checks.**

- The standard triple on ℝ⁴ and on ℝ⁴/ℤ⁴.
- The triple f·(standard) of the §1.1 check is pointwise hyperkähler for the metric f·g_Euclid,
  every ω_a is self-dual for it, and the triple is not closed; the metric is not hyperkähler.
- A rotation of a hyperkähler triple by a constant A ∈ SO(3) is again a hyperkähler triple with
  the same metric; a constant A ∈ O(3) of determinant −1 gives a closed triple with the same metric
  that is not oriented.

### 1.3 The twistor sphere

Let (M, g, I, J, K) be hyperkähler. For u = (a, b, c) ∈ S² put I_u = aI + bJ + cK (Hit92 §2.1).
Prove:

- I_u is a g-orthogonal, ∇-parallel complex structure, with Kähler form
  ω_(I_u) = aω_I + bω_J + cω_K, so (g, I_u) is Kähler.
- For A ∈ SO(3) the rotated triple (Σ_b A_1b I_b, Σ_b A_2b I_b, Σ_b A_3b I_b), with
  (I₁, I₂, I₃) = (I, J, K), is again a hyperkähler structure on (M, g), a *hyperkähler rotation*;
  its Kähler triple is the rotated triple of forms.

*Needs:* §1.1.

**Checks.**

- I_(−u) = −I_u, and I_u for u = (1, 0, 0), (0, 1, 0), (0, 0, 1) are I, J, K.
- u = (1/√2, 1/√2, 0): I_u² = ½(I² + IJ + JI + J²) = −1.
- A = diag(1, 1, −1) has determinant −1 and gives (I, J, −K), for which IJ = K ≠ −K: rotations of
  determinant −1 do not give hyperkähler structures.
- On a K3 surface the sphere is the one of K3Surfaces §5.2.

### Examples

Flat ℍ^m and flat tori ℍ^m/Λ; products; the K3 structure of K3Surfaces §2.1; the Gibbons–Hawking
metrics of Layer 3 and the quotients of Layer 2.

### Dependencies

Layer 0; ComplexKahlerGeometry §1.3, §6.1; RiemannianGeometry §1.1, R4 item 7; K3Surfaces §2.1,
§5.2 (Checks only); Tau Ceti Kähler forms, Levi-Civita connection, Ricci tensor, self-dual forms,
form descent and quotient metrics.

## Layer 2: hyperkähler moment maps and quotients

### 2.1 Hyperkähler moment maps

Let (X, g, I, J, K) be hyperkähler and let a Lie group G with Lie algebra 𝔤 act smoothly on X
preserving ω_I, ω_J and ω_K (hence g, I, J and K, by §0.1). A *hyperkähler moment map* is a triple
μ = (μ₁, μ₂, μ₃) : X → 𝔤* ⊗ ℝ³ in which μ_a is an equivariant moment map for ω_a in the sense of
HamiltonianReduction §R1.3, with (ω₁, ω₂, ω₃) = (ω_I, ω_J, ω_K) (Hit92 §3.3). Prove:

- **Differential.** ⟨dμ_a(v), ξ⟩ = g(I_a ξ_X, v), so ker dμ_x = (I𝔤·x + J𝔤·x + K𝔤·x)^⊥, by the
  differential identity of HamiltonianReduction §R3.0.
- **Holomorphic part (Hit92 §3.6).** μ_ℂ = μ₂ + iμ₃ : X → 𝔤* ⊗ ℂ satisfies
  dμ_ℂ(Iv) = i dμ_ℂ(v): it is I-holomorphic, and it is a moment map for σ = ω_J + iω_K.
- **Central levels.** Let ζ ∈ 𝔤* ⊗ ℝ³ be fixed by the coadjoint action and x ∈ μ⁻¹(ζ). Then the
  four subspaces 𝔤·x, I𝔤·x, J𝔤·x and K𝔤·x of T_xX are mutually orthogonal: equivariance gives
  g(I_a ξ_X, η_X) = ⟨dμ_a(η_X), ξ⟩ = 0 at a coadjoint-fixed value, and g(Iξ_X, Jη_X) =
  −g(ξ_X, Kη_X) = 0.
- **Operations.** Restriction to a closed subgroup, adding a coadjoint-fixed constant, and
  rotating the triple by A ∈ SO(3) (which rotates μ by A) give hyperkähler moment maps.

*Needs:* Layer 1; HamiltonianReduction §R1.3, §R3.0; Tau Ceti
`TauCeti.SmoothTwoForm.IsMomentMap`, `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`.

**Checks.**

- The circle on ℍ by q ↦ qe^(it): μ(q) = −½ qiq̄ (Conventions). At q = 1 and v = j,
  dμ(v) = −½(jiq̄ + qi(−j)) = −½(−k − k) = k, and g(I_a·(qi), v) for the three a gives
  (⟨i·i, j⟩, ⟨j·i, j⟩, ⟨k·i, j⟩) = (0, 0, 1): the components agree.
- The adjoint action of a compact group G with an Ad-invariant inner product on 𝔤 ⊗ ℍ, with
  A = A₀ + A₁i + A₂j + A₃k (Hit92 §3.9): identifying 𝔤* with 𝔤 by the inner product,
  μ₁ = [A₀, A₁] + [A₂, A₃], μ₂ = [A₀, A₂] + [A₃, A₁], μ₃ = [A₀, A₃] + [A₁, A₂], and
  μ_ℂ = [α, β] with α = A₀ + iA₁, β = A₂ + iA₃ in 𝔤 ⊗ ℂ. The sign is fixed by
  d⟨μ₁, ξ⟩(v) = ⟨−[ξ, A₁], v₀⟩ + ⟨[ξ, A₀], v₁⟩ + ⟨−[ξ, A₃], v₂⟩ + ⟨[ξ, A₂], v₃⟩ = ω_I(ξ_X, v);
  the opposite sign of μ₁ would give −ω_I.
- A symmetry of one Kähler form need not preserve the triple: the circle q ↦ e^(it)q acting by
  left multiplication preserves g and I and has the ω_I moment map −½|q|², but it conjugates J to
  L_(je^(−2it)), so it preserves neither ω_J nor ω_K and has no hyperkähler moment map.

### 2.2 The hyperkähler quotient

Let (X⁴ⁿ, g, I, J, K) be hyperkähler, with X without boundary and second countable (Conventions), G
a Lie group acting smoothly and preserving the triple, μ a hyperkähler moment map, and
ζ ∈ 𝔤* ⊗ ℝ³ coadjoint-fixed. Suppose G acts freely and properly on Z = μ⁻¹(ζ). Prove (Hit92,
Theorem 3; HKLR87 §3):

- **Regularity.** μ is a submersion at every point of Z: by §2.1 the map
  𝔤³ → T_xX, (ξ₁, ξ₂, ξ₃) ↦ Iξ₁·x + Jξ₂·x + Kξ₃·x is injective when 𝔤_x = 0, so dμ_x is onto. Z,
  with Tau Ceti's regular-level atlas (`TauCeti.regularLevelChartedSpace`,
  `TauCeti.isManifold_regularLevel`) for μ regarded as a map to the finite-dimensional space
  𝔤* ⊗ ℝ³, is a submanifold of dimension 4n − 3 dim G with tangent space
  T_xZ = 𝔤·x ⊕ H_x, where H_x = (𝔤·x + I𝔤·x + J𝔤·x + K𝔤·x)^⊥.
- **Quotient.** Q = Z/G is a manifold of dimension 4n − 4 dim G and π : Z → Q is a principal
  G-bundle, by the free proper quotient theorem of SmoothBundlesConnections B1.4; at the pins,
  Tau Ceti's slice charts `ProperSMul.orbitRelQuotientChartedSpace` and
  `ProperSMul.instIsManifoldOrbitRelQuotient` make the orbit space of a free proper smooth action
  on a boundaryless manifold a smooth manifold of that dimension. The horizontal
  space H_x is invariant under I, J and K, and dπ_x maps it isomorphically onto T_(π x)Q.
- **Descended structure.** Each i*ω_a is closed, G-invariant and basic, and its kernel on T_xZ is
  exactly 𝔤·x = ker dπ_x. Indeed, if v ∈ T_xZ and ω_a(v, ·) vanishes on T_xZ, then I_a v lies in
  (T_xZ)^⊥ = I𝔤·x + J𝔤·x + K𝔤·x, so v ∈ 𝔤·x + I_b𝔤·x + I_c𝔤·x with {a, b, c} = {1, 2, 3}; as
  v ⊥ I_b𝔤·x + I_c𝔤·x and the four subspaces are mutually orthogonal, v ∈ 𝔤·x. So the generic
  descent of HamiltonianReduction §R3.0 gives unique
  symplectic forms ω̄_a on Q with π*ω̄_a = i*ω_a. Give Q the metric ḡ for which dπ_x : H_x → T_(π x)Q
  is an isometry, the metric of the Riemannian submersion (RiemannianGeometry §1.3), and the
  complex structures induced on T_(π x)Q from H_x.
- **Hyperkähler.** (Q, ḡ) with the induced complex structures is hyperkähler with Kähler triple
  (ω̄₁, ω̄₂, ω̄₃): the triple is standard at every point, because it is the restriction of a
  standard triple to the quaternionic subspace H_x, and it is closed, so §1.1 applies.
- **Compact groups.** If G is compact, properness is automatic, so freeness on Z suffices.

The level is a regular level of the combined map μ, not of a single μ_a, so HamiltonianReduction
§R3.0a does not apply as stated; the construction above uses its ingredients (the regular level,
B1.4 and the descent of §R3.0) directly.

*Needs:* §1.1, §2.1; HamiltonianReduction §R3.0; SmoothBundlesConnections B1.4;
RiemannianGeometry §1.3; Tau Ceti `ProperSMul.orbitRelQuotientChartedSpace`,
`ProperSMul.instIsManifoldOrbitRelQuotient`, `TauCeti.regularLevelChartedSpace`,
`TauCeti.isManifold_regularLevel`, `TauCeti.range_mfderiv_coe_regularLevel`,
`TauCeti.isSmoothEmbedding_coe_regularLevel`, `TauCeti.SmoothForm.descendedForm`,
`TauCeti.SmoothTwoForm.isSymplectic_descendedForm_iff`.

**Checks.**

- The circle on ℍ, ζ ≠ 0: μ⁻¹(ζ) = {q : qiq̄ = −2ζ} is one free orbit and Q is a point, of
  dimension 4 − 4 = 0. At ζ = 0, μ⁻¹(0) = {0} and the action is not free there.
- The circle acting diagonally on ℍ² by right multiplication, ζ ≠ 0: the level avoids 0, the
  action is free (qe^(it) = q with q ≠ 0 forces e^(it) = 1), and Q is a 4-manifold, the
  Eguchi–Hanson space (Hit92 §3.8, which identifies it with T*ℂP¹; for ℍⁿ the quotient is a
  hyperkähler metric on T*ℂP^(n−1) of dimension 4n − 4).
- The same action at ζ = 0: μ⁻¹(0) = {(q, qju) : u ∈ e^(iℝ)}, and the action
  (q, qju) ↦ (qe^(it), qe^(it)·e^(−it)jue^(it)) = (qe^(it), qe^(it)jue^(2it)) normalises u to 1 up to
  e^(it) = −1. So μ⁻¹(0)/S¹ is ℍ/{±1}, with metric 2|dq|² since the slice q ↦ (q, qj) is
  horizontal. The action is free on μ⁻¹(0) ∖ {0} but not at 0, and the quotient is a cone, not a
  manifold: the freeness hypothesis is needed.
- Dimension bookkeeping: forgetting the quotient by G leaves dimension 4n − 3 dim G, odd when
  dim G is odd, which carries no hyperkähler structure.
- The boundary hypothesis is needed. On the closed unit ball of ℍ² with the flat triple, the
  diagonal circle (q₁, q₂) ↦ (q₁e^(it), q₂e^(it)) and μ = −½(q₁iq̄₁ + q₂iq̄₂), take ζ = −½i. Since
  |q_a iq̄_a| = |q_a|², |μ| ≤ ½|q|² ≤ ½, with equality only for |q| = 1 and q_a iq̄_a = |q_a|² i,
  that is q₁, q₂ ∈ ℂ. So Z is the sphere {|q₁|² + |q₂|² = 1} of ℂ², of dimension 3 rather than
  4·2 − 3 = 5, the action on it is free and dμ is onto there, and Z/S¹ = S² has dimension 2 rather
  than 4. The open ball, without boundary, has Z = ∅.

### Examples

Points as quotients of ℍ; the Eguchi–Hanson space and the hyperkähler metrics on T*ℂP^(n−1)
(Hit92 §3.8); the ADHM quotients of §7.1.

### Dependencies

Layer 1; HamiltonianReduction §R1.3, §R3.0; SmoothBundlesConnections B1.4; RiemannianGeometry
§1.3; Tau Ceti moment maps, regular levels and form descent.

## Layer 3: the Gibbons–Hawking construction

### 3.1 Gibbons–Hawking metrics

The data are:

- a flat 3-manifold ℝ³/Λ, Λ a discrete group of translations of rank 0, 1, 2 or 3, with parallel
  coordinate 1-forms dx₁, dx₂, dx₃, and an open subset B;
- a smooth positive function V on B;
- a principal circle bundle π : P → B with a connection θ of curvature F.

The *Gibbons–Hawking metric* is g = V(dx₁² + dx₂² + dx₃²) + V⁻¹θ² on P, with the triple
ω_i = dx_i ∧ θ + V dx_j ∧ dx_k for cyclic (i, j, k) and the orientation of the Conventions (SZ24
§3.1.1; CVZ24 (2.6)–(2.10)). Prove:

- **Pointwise.** In the orthonormal coframe E_i = V^(1/2)dx_i, E₄ = V^(−1/2)θ the triple is
  E_i ∧ E₄ + E_j ∧ E_k, an oriented hyperkähler triple at every point, with dvol_g = V dx₁ ∧ dx₂ ∧
  dx₃ ∧ θ.
- **Closedness.** dω_i = −dx_i ∧ π*F + dV ∧ dx_j ∧ dx_k, so the triple is closed exactly when
  F = ∗dV. Then F is closed, so V is harmonic; and (P, g) with this triple is hyperkähler by §1.2.
  The equivalence uses neither the positivity of V nor the flat geometry beyond its coframe, nor
  the normalisation θ(∂_φ) = 1: it holds over every oriented Riemannian 3-manifold with closed
  1-forms dx₁, dx₂, dx₃ forming a positively oriented orthonormal coframe, for every smooth V, and
  for every real 1-form on P in place of θ, since dV ∧ dx_j ∧ dx_k = dx_i ∧ ∗dV and, on the
  4-dimensional tangent spaces of P, a 2-form whose wedge with each of the three covectors
  π*dx₁, π*dx₂, π*dx₃ vanishes is zero, these being independent because dπ is onto. That θ is a
  connection, non-zero on ∂_φ, is what makes g a metric (the pointwise bullet), not what closedness
  uses. With θ a connection form of a smooth principal `Circle`-bundle read in ℝ through a linear
  functional, it is `gibbonsHawking_isClosed_iff`.
- **Existence.** For V positive and harmonic on B, a bundle with connection of curvature ∗dV
  exists exactly when the class of ∗dV/2π in H²(B; ℝ) is integral, and the connection is then
  unique up to gauge and the addition of flat connections (SmoothBundlesConnections B6.2, B6.5).
- **Symmetry.** The circle action preserves g and the triple, with ι_(∂_φ)ω_i = −dx_i, so x = −μ
  for the moment map of the Conventions. The metric has fibre length 2π/√V.

*Needs:* Layer 1; SmoothBundlesConnections B3.1, B4.1, B6.2, B6.3, B6.5; DifferentialGeometry
12.3; Mathlib `InnerProductSpace.HarmonicOnNhd`, `Circle` with its Lie group structure; Tau Ceti
`TauCeti.SmoothForm.hodgeStar` and `TauCeti.SmoothForm.addDescend` (forms on ℝ³/Λ),
`TauCeti.PrincipalBundle.IsConnectionForm` and `TauCeti.PrincipalBundle.exists_isConnectionForm`
(connection forms on the charted total space `TauCeti.ManifoldTotalSpace`),
`TauCeti.SmoothForm.mpullback`, `TauCeti.SmoothForm.wedge`, `TauCeti.SmoothForm.mapCoeff`,
`TauCeti.SmoothForm.funSMulₗ`, `TauCeti.mextDerivₗ`, `TauCeti.riemannianVolumeForm` and
`TauCeti.alternatingFormInner`.

**Checks.**

- V ≡ 1 on the trivial bundle with θ = dφ: g = dx₁² + dx₂² + dx₃² + dφ², the flat ℝ³ × S¹ with
  circle of length 2π, and the triple is the standard flat one.
- V = 1/(2|x|) on ℝ³ ∖ 0 with the bundle q ↦ ½qiq̄ of ℍ ∖ 0 (Conventions): the metric is flat
  (horizontal vectors v have |dx(v)| = |q||v| and V|q|²|v|² = |v|²; the fibre direction qi has
  V⁻¹θ(qi)² = |q|² = |qi|²), and ∫ over the sphere |x| = r of ∗dV is −2π, Chern number −1.
- On the trivial bundle over ℝ³ ∖ 0 there is no connection with curvature ∗d(1/(2|x|)), since its
  integral over spheres is −2π ≠ 0.
- V = 1 + x₁², positive and not harmonic: d∗dV = ΔV dx₁ ∧ dx₂ ∧ dx₃ = 2 dx₁ ∧ dx₂ ∧ dx₃ ≠ 0, so ∗dV
  is the curvature of no connection.
- The sign of the second term is tied to the orientation: in the coframe above,
  ω_i = E_i ∧ E₄ + E_j ∧ E_k is self-dual for E₁ ∧ E₂ ∧ E₃ ∧ E₄ (∗(E₁ ∧ E₄) = E₂ ∧ E₃), while
  dx_i ∧ θ − V dx_j ∧ dx_k = E_i ∧ E₄ − E_j ∧ E_k is anti-self-dual and gives no oriented triple.
- The closedness criterion concerns this triple, not the metric. If F = −∗dV with V nonconstant,
  then dω_i = 2 dx_i ∧ π*(∗dV) is non-zero for some i, while the anti-self-dual triple
  dx_i ∧ θ − V dx_j ∧ dx_k is closed (its differential is −dx_i ∧ π*F − dV ∧ dx_j ∧ dx_k = 0), so g
  is hyperkähler for the opposite orientation. For V = 1/(2|x|) on the bundle q ↦ ½qiq̄ with the
  circle acting by q ↦ qe^(−it) and θ = −θ₀, θ₀ the connection of the second Check, g is again the
  flat metric of ℍ ∖ 0.

### 3.2 Multi-centre metrics and the Taub–NUT space

Let p₁, …, p_N be distinct points of ℝ³, N ≥ 1, c ≥ 0, and V = c + Σ_j 1/(2|x − p_j|) on
B = ℝ³ ∖ {p₁, …, p_N}. Let P → B be the circle bundle of Chern number −1 on every small sphere
around each p_j, with a connection of curvature ∗dV (§3.1; unique up to gauge since H¹(B; ℝ) = 0).
The *multi-centre metric* is the Gibbons–Hawking metric of these data; the *Taub–NUT space* is
the case N = 1, c = λ > 0. For c > 0 these are the multi-Taub–NUT spaces of SZ24, Remark 6.10;
Hit92 §2.4 obtains Taub–NUT from its twistor space. Prove:

- **Smooth extension.** Adding one point over each p_j gives a smooth 4-manifold X ⊇ P on which g
  and the triple extend smoothly, and the circle action extends with the added points as its
  fixed points. Route: near p_j write V = 1/(2r) + h with h smooth and harmonic, r = |x − p_j|,
  and θ = θ₀ + π*α with θ₀ the connection of the flat model (§3.1 Check) and α a smooth 1-form with
  dα = ∗dh. In the coordinate q of the flat model, with r = ½|q|², V₀⁻¹ = |q|²,
  V₀⁻¹θ₀ = ⟨qi, dq⟩ and the vertical part P₀ = ⟨qi, dq⟩²/|q|² of the flat metric g₀,
  g = (1 + 2rh)(g₀ − P₀) + (1 + 2rh)⁻¹(P₀ + 2⟨qi, dq⟩α + |q|²α²), and
  P₀((1 + 2rh)⁻¹ − (1 + 2rh)) = −⟨qi, dq⟩²(2h + |q|²h²)/(1 + 2rh) is smooth; every other term is
  a product of smooth functions of q.
- **Completeness.** X is complete and hyperkähler (§3.1, §1.1), with Kähler triple the extended
  forms. Route for completeness: g ≥ V π*(dx₁² + dx₂² + dx₃²), and V ≥ a/|x| for |x| ≥ max_j |p_j|
  with a = N/4 > 0 (and V ≥ c when c > 0), so a curve whose projection leaves every ball has length
  at least ∫ (a/r)^(1/2) dr = ∞; the extended projection X → ℝ³ is proper, its fibres being the
  circles and the added points, so closed bounded subsets of X are compact and the Riemannian
  distance is complete (Mathlib `complete_of_proper`).

*Needs:* §3.1; SmoothBundlesConnections B6.2, B6.5; Mathlib `complete_of_proper`.

**Checks.**

- N = 1, c = 0 is flat ℍ (§3.1 Check). N = 1, c = λ > 0 is Taub–NUT: the fibre length 2π/√V
  tends to 2π/√λ, the integral of ∗dV over large spheres is −2π, and λ → 0 recovers the flat metric.
- Volume growth of Taub–NUT: dvol = V dx ∧ θ, so the region r < ρ has volume
  2π ∫ V dx ≈ (8π²λ/3)ρ³: cubic.
- N = 2, c = 0 has V = 1/|x| + O(|x|⁻²) and Chern number −2 on large spheres, the
  Gibbons–Hawking data of ℍ/{±1} (rescaling the fibre by 2 and the base by ½ turns
  V = 1/(2|x|) into 2/(2|x|)); so its end is the end of ℍ/{±1}, to which the Eguchi–Hanson space
  of §2.2 is asymptotic.
- The coefficient 1/2 is forced: V = c + 1/|x − p| has flux −4π, Chern number −2, and the added
  point is an orbifold point with group ℤ/2, not a smooth point.

### Examples

Flat ℝ³ × S¹ and its quotients by translations; flat ℍ; multi-Taub–NUT and multi-Eguchi–Hanson
metrics; the model ends of Layer 4.

### Dependencies

Layer 1; SmoothBundlesConnections B3.1, B4.1, B6.2, B6.3, B6.5; DifferentialGeometry 12.3; Tau
Ceti Hodge star and form descent.

## Layer 4: gravitational instantons and their ends

### 4.1 Gravitational instantons

A *gravitational instanton* is a connected, complete, non-compact hyperkähler 4-manifold
(X, g, I, J, K) with ∫_X |Rm|² dvol < ∞, where |Rm| is the curvature norm of the Conventions and
the integral is against the Riemannian volume (SZ24 §1, which allows flat examples; CVZ24,
Definition 1.2, adds "non-flat", kept here as a separate hypothesis). Completeness is
completeness of the Riemannian distance (Mathlib `IsRiemannianManifold`). Prove:

- **Invariance.** Being a gravitational instanton is invariant under hyperkähler rotations
  (§1.3), under scaling g ↦ c²g with the triple scaled by c² (the energy ∫|Rm|² dvol is
  scale-invariant in dimension 4), and under isometries.
- **Flat examples.** Flat ℝ⁴/Γ' with Γ' a discrete group of translations of rank at most 3 is a
  flat gravitational instanton; rank 4 is compact and excluded.

*Needs:* §1.1, §1.2; DifferentialGeometry 12.4; Mathlib `IsRiemannianManifold`,
`IsContinuousRiemannianBundle`; Tau Ceti `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm`,
`TauCeti.riemannianVolume`.

**Checks.**

- ℝ⁴, ℝ³ × S¹, ℝ² × T² and ℝ × T³ are flat gravitational instantons, with energy 0.
- Taub–NUT: |Rm| = O(r⁻³) and the volume of {r < ρ} is O(ρ³), so ∫|Rm|² converges like
  ∫ r⁻⁶ r² dr.
- Scaling: for g ↦ c²g, |Rm|² ↦ c⁻⁴|Rm|² and dvol ↦ c⁴ dvol, so the energy is unchanged; in
  dimension n it would scale by c^(n−4).
- A flat hyperkähler torus ℝ⁴/ℤ⁴ and a K3 surface are compact and excluded; ℝ⁴ minus a point is
  incomplete and excluded.

### 4.2 Asymptotic to a model end

A *model end* is a hyperkähler 4-manifold (E, g_E, ω^E) with a proper smooth function r : E →
(R₀, ∞). A Riemannian 4-manifold (X, g) is *asymptotic to E of order δ > 0* if there are a regular
value R > R₀ of r, an open set U ⊂ X with compact closure and a diffeomorphism Φ from the manifold
with boundary {r ≥ R} onto X ∖ U such that |∇^k_(g_E)(Φ*g − g_E)|_(g_E) = O(r^(−δ−k)) for every
k ≥ 0 (CC21, Definition 2.1, whose bounded domain and closed model end are U and {r ≥ R}; SZ24
§6.4, the convention before Definition 6.8, with "for some δ > 0"). Since Φ is a homeomorphism onto
the closed set X ∖ U, Φ(y) leaves every compact subset of X as r(y) → ∞, and X ∖ Φ({r > R'}) is
compact for every R' ≥ R. The section Φ*g − g_E of the bundle of
symmetric bilinear forms is differentiated with the connection induced by the Levi-Civita
connection of g_E. Three variants are named:

- *with the triple*: X is hyperkähler and also |∇^k_(g_E)(Φ*ω_a − ω^E_a)|_(g_E) = O(r^(−δ−k))
  (CVZ24, (1.2)–(1.3) and Definition 1.3);
- *in a weight s*: the rate r^(−δ−k) is replaced by s^(−δ−k) for a given proper function s on E
  (CVZ24, Definition 1.8, with s = rV^(1/2) on ALG* ends, defined before it);
- *exponentially*: the rate is e^(−δr) for every k (Hei12, Definition 1.4(ii)).

Prove:

- **Independence of the reference.** If Φ*g − g_E = O(r^(−δ)) with all derivatives as above, the
  same estimates hold with norms and derivatives taken in Φ*g, for the same δ; so SZ24's
  formulation, which measures with g, defines the same notion. Route: for large r the two metrics
  are uniformly equivalent, ∇^(Φ*g) − ∇^(g_E) is O(r^(−δ−1)) by the Koszul formula, and induction
  on k.
- **Composition.** Let φ be an isometry of the model end with c⁻¹r ≤ r ∘ φ ≤ cr for some c ≥ 1
  (and φ*ω^E = ω^E for the variant with the triple). If Φ exhibits order δ on {r ≥ R}, then for
  every regular value R' ≥ cR of r the restriction of Φ ∘ φ to {r ≥ R'} exhibits order δ, with the
  constant in the k-th estimate multiplied by c^(δ+k). Route: φ maps {r ≥ R'} into {r ≥ R}, so
  Φ ∘ φ is a diffeomorphism onto a closed subset of X whose complement lies in
  U ∪ Φ({R ≤ r ≤ cR'}), which has compact closure because r is proper; and
  (Φ ∘ φ)*g − g_E = φ*(Φ*g − g_E) is bounded at y by the estimate at φ(y), where r ≥ c⁻¹r(y). With
  φ the identity (c = 1) this says that R may be enlarged, U growing to U ∪ Φ({R ≤ r < R'}).
- **Weights.** On an ALG* end (§4.6), s = rV^(1/2) with V ≍ log r, so for each δ' < δ, decay in r
  of order δ implies decay in s of order δ', and decay in s of order δ implies decay in r of order
  δ. The classes "asymptotic of some order" in r and in s coincide.

*Needs:* §4.1; Tau Ceti `CovariantDerivative.iteratedCovariantDerivative`,
`CovariantDerivative.continuousMultilinearMap` (the induced connection on multilinear maps).

**Checks.**

- The identity of ℝ⁴ makes it asymptotic to the ALE end with Γ = 1 of every order.
- g = (1 + (1 + |x|²)^(−1/2))g_Euclid on ℝ⁴ (a metric used only to test the decay notion) is
  asymptotic to the flat end with Φ = id of order 1 and not of order 2: the k = 0 term is
  (1 + |x|²)^(−1/2)|g_Euclid| = 2(1 + |x|²)^(−1/2), which is at least |x|⁻¹ for |x| ≥ 1.
- Changing r by a bounded amount, r' = r + c, does not change the notion, because r'/r → 1.
- The closed domain is needed. With an open domain {r > R} and a compact complement K, the
  two-ended flat T³ × ℝ would be asymptotic to the ALH end of §4.7 with K = ∅: Φ(x, t) = (x, ψ(t))
  for a diffeomorphism ψ : (R, ∞) → ℝ equal to the identity on [R + 2, ∞) has Φ*g − g_E = 0 for
  t ≥ R + 2. With the closed domain, X ∖ U ≅ T³ × [R, ∞) has one end, so X has one end, and
  T³ × ℝ is excluded.
- The bound on r ∘ φ is needed. On E = T³ × ℝ with its flat metric and the triple of §4.7, the
  function r = e^t is proper onto (0, ∞), and φ(t, x) = (−t, −x) is an isometry preserving each
  dt ∧ dx_i + dx_j ∧ dx_k; but r ∘ φ = 1/r, so Φ ∘ φ is defined only on {r ≤ 1/R}, which contains
  no set {r ≥ R'}.

### 4.3 ALE ends

Let Γ ⊂ Sp(1) be a finite subgroup acting on ℍ by right multiplication q ↦ qγ, which commutes
with I, J, K and is free on ℍ ∖ 0. The *ALE model end* is ({|q| > R}/Γ, g_flat, ω^flat) with the
flat metric and triple descended (Tau Ceti `Bundle.ContMDiffRiemannianMetric.quotient` and
`TauCeti.SmoothForm.descend`) and r = |q| (CC21 §2, model 1, where Γ ⊂ SU(2) acts freely on S³).
Prove: the action is free and properly discontinuous on ℍ ∖ 0, the quotient is a hyperkähler
4-manifold (§1.1), and its volume between radii R and ρ is (π²/2)(ρ⁴ − R⁴)/|Γ|.

*Needs:* §1.1; RiemannianGeometry R4 item 7; Tau Ceti `Quaternion.toComplexMatrix` (Sp(1) ≅
SU(2)), `TauCeti.instIsManifoldQuotient`, `Bundle.ContMDiffRiemannianMetric.quotient`,
`TauCeti.SmoothForm.descend`.

**Checks.**

- Γ = 1 gives ℝ⁴ minus a ball; Γ = {±1} gives the end of ℍ/{±1}, the space μ⁻¹(0)/S¹ of §2.2, to
  which the Eguchi–Hanson space is asymptotic.
- The cyclic group generated by left multiplication by i acts freely on the unit sphere of ℍ but
  conjugates J to L_iL_jL_i⁻¹ = L_(iji⁻¹) = −J: it preserves the metric and not the triple, so its
  quotient is not an ALE model end.
- Volume growth is quartic: the unit ball of ℝ⁴ has volume π²/2.

### 4.4 ALF ends

- *A_k, k ∈ ℤ*: the Gibbons–Hawking metric over {|x| > R} ⊂ ℝ³ with V = c + (k + 1)/(2|x|), c > 0,
  on the circle bundle of Chern number −(k + 1) over the spheres, with R so large that V > 0 (SZ24,
  Definition 6.8(1); CC21 §2, model 2).
- *D_k, k ∈ ℤ*: the quotient of an A_(2k−5) end by an involution ι that acts freely, covers
  x ↦ −x and satisfies ι*θ = −θ (SZ24, Definition 6.8(2); CC21 §2, model 3).

The function r is |x| on the base. Prove:

- **The involution.** ι preserves the metric and the triple: x ↦ −x sends dx_i to −dx_i, fixes
  dx_j ∧ dx_k and V, so dx_i ∧ θ + V dx_j ∧ dx_k is fixed exactly when ι*θ = −θ. Such an ι exists.
  For k = 2 the bundle is trivial and ι(x, φ) = (−x, −φ). Otherwise put n = |4 − 2k|, even and
  positive: the bundle of Chern number 4 − 2k over the spheres is the quotient of the bundle
  q ↦ ½qiq̄ of ℍ ∖ 0 (§3.1 Checks), or of the same map with the circle acting in reverse, by the
  n-th roots of unity acting on the right. With θ₀ the form descended from ℍ, which takes the
  value 1/n on the generator q ↦ qi/n of the quotient circle, the connection of the quotient
  bundle is nθ₀ (−nθ₀ for the reversed circle), of curvature ±n·∗d(1/(2|x|)) = ∗d((k − 2)/|x|) =
  ∗dV, the constant c contributing nothing. Right multiplication by j normalises this group
  (e^(iα)j = je^(−iα)), covers x ↦ −x since (qj)i(qj)‾ = −qiq̄, pulls θ₀, hence ±nθ₀, back to its
  negative, squares to −1, which lies in the group because n is even, and fixes no orbit; so it
  induces ι. Two such involutions differ by a gauge transformation preserving θ, hence by a
  constant rotation R_α of the fibres (the base is connected), and R_(α/2) conjugates one to the
  other; so the D_k end is unique up to an isomorphism preserving the triple.
- **Sign of k.** Every k ∈ ℤ gives a model end. That a non-flat gravitational instanton asymptotic
  to an A_k or D_k end has k ≥ 0 is a theorem (SZ24, proof of Theorem 6.9 and Remark 6.10, citing
  Minerbe and Biquard–Minerbe), not part of the definition.

*Needs:* §3.1, §3.2.

**Checks.**

- A_(−1) is ℝ³ × S¹ minus B_R × S¹ (V = c, trivial bundle); A₀ is the Taub–NUT end; the
  multi-centre metric with k + 1 centres and c > 0 has V = c + (k + 1)/(2|x|) + O(|x|⁻²), the A_k
  potential to that order.
- D₂ is the quotient of ℝ³ × S¹ minus B_R × S¹ by (x, φ) ↦ (−x, −φ) (CC21 §2, model 3).
- For k ≠ 2 the group generated by the n-th roots of unity and j, n = |4 − 2k|, is binary
  dihedral of order 2n = 4|k − 2|, CC21's group of order 4|e| with k = 2 − e.
- An involution covering x ↦ −x with ι*θ = θ would send ω_i to −dx_i ∧ θ + V dx_j ∧ dx_k: not a
  symmetry of the triple.
- Volume growth is cubic: 2π∫_(R<|x|<ρ) V dx = (8π²c/3)ρ³ + O(ρ²).

### 4.5 ALG ends

Let β ∈ (0, 1] and Λ ⊂ ℂ a lattice with e^(2πiβ)Λ = Λ. Take the sector {(U, V) : arg U ∈ [0, 2πβ]}
in ℂ × ℂ/Λ and identify (U, V) on its first edge with (e^(2πiβ)U, e^(−2πiβ)V) on the second, with the
flat metric Re(dU ⊗ dŪ + dV ⊗ dV̄) and the triple ((i/2)(dU ∧ dŪ + dV ∧ dV̄), Re(dU ∧ dV),
Im(dU ∧ dV)). The *ALG_β model end* is the part {|U| > R}, with r = |U| (CVZ24, Definition 2.3,
whose lattices are L(ℤ + ℤτ); SZ24, Definition 6.11, which also allows β = 1). Prove:

- **Well defined.** The identification preserves the metric and the triple, since dU ∧ dV is
  multiplied by e^(2πiβ)e^(−2πiβ) = 1; it is well defined on ℂ/Λ because e^(−2πiβ)Λ = Λ. The result
  is a hyperkähler 4-manifold fibred by flat tori ℂ/Λ over the flat cone C_β minus a ball
  (LengthSpacesAndPointedLimitsDictionary §3.5).
- **Crystallographic restriction.** e^(2πiβ) preserves a lattice only if its order is 1, 2, 3, 4 or 6,
  so β ∈ {1/6, 1/4, 1/3, 1/2, 2/3, 3/4, 5/6, 1}. For β ∈ {1/4, 3/4} the lattice is similar to ℤ[i],
  for β ∈ {1/6, 1/3, 2/3, 5/6} to ℤ[e^(2πi/3)] (CVZ24, Table 2.1, whose columns are the seven
  values β < 1), and for β ∈ {1/2, 1} every lattice occurs, since ±1 preserves every lattice.
- **Volume.** {R < |U| < ρ} has volume πβ(ρ² − R²)·Area(ℂ/Λ): quadratic growth.

*Needs:* §1.1; ComplexKahlerGeometry §7.6 (the flat torus ℂ/Λ); LengthSpacesAndPointedLimitsDictionary
§3.1, §3.5; Mathlib `IsZLattice`.

**Checks.**

- With q = U + Vj, the triple is (ω_I, ω_J, ω_K): U = x₀ + ix₁ and V = x₂ + ix₃ give
  (i/2)(dU ∧ dŪ + dV ∧ dV̄) = e⁰¹ + e²³ and dU ∧ dV = (e⁰² − e¹³) + i(e⁰³ + e¹²).
- β = 1 is the product ℂ × T² minus a solid cylinder; β = 1/2 is its quotient by (U, V) ↦ (−U, −V).
- β = 2/5 is impossible: rotation by 4π/5 preserves no lattice.
- The identification (U, V) ~ (e^(2πiβ)U, e^(2πiβ)V) would multiply dU ∧ dV by e^(4πiβ) ≠ 1 for
  β ≠ 1/2, 1: it does not preserve ω₂ and ω₃.

### 4.6 ALG* ends

Let ν ∈ ℤ_(>0) and κ₀ ∈ ℝ. On ℝ³ with coordinates (θ₁, θ₂, θ₃) let σ₁, σ₂, σ₃ act by
θ₁ ↦ θ₁ + 2π; (θ₂, θ₃) ↦ (θ₂ + 2π, θ₃ + 2πθ₁); θ₃ ↦ θ₃ + 2π²/ν. The quotient is the Heisenberg
nilmanifold of degree 2ν. On (R, ∞) × this nilmanifold, with x + iy = re^(iθ₁), put
Θ = (ν/π)(dθ₃ − θ₂dθ₁) and V = κ₀ + (ν/π) log r, R > e^((π/ν)(1−κ₀)). The Gibbons–Hawking data are
the base (ℝ² ∖ B_R) × S¹ with coordinates (x, y, θ₂), the potential V and the connection Θ. Let
g_(κ₀) and ω^(κ₀) be the quotient of this Gibbons–Hawking metric and triple by
ι(r, θ₁, θ₂, θ₃) = (r, θ₁ + π, −θ₂, −θ₃). For a scale L > 0 the ALG*_ν *model end with parameters
κ₀ and L* is this quotient with the metric L²g_(κ₀) and the triple L²ω^(κ₀), and with the function
r (CVZ24 §2.1, (2.1)–(2.10) and the rescaling after them, and Definition 1.8; SZ24,
Definition 6.12, type I*_ν, which has no scale parameter and no constant: its potential 2ν·log r,
taken over a circle factor of length 1 (the source fixes no length; 1 is the length for which the
bundle has degree 2ν), is the model here with
L = (2π)^(−1/2) and κ₀ = −(ν/π)·log 2π, by the rescaling V' = V/L², x' = L²x, as in the Checks of §4.8).
Prove:

- **Gibbons–Hawking data.** Θ is invariant under σ₁, σ₂, σ₃, the fibre θ₃ has Θ-length
  (ν/π)(2π²/ν) = 2π, and dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV for the base orientation dx ∧ dy ∧ dθ₂. The
  torus {r = r₀} carries Chern number (1/2π)(ν/π)(2π)² = 2ν, matching σ₂σ₁ = σ₃^(2ν)σ₁σ₂.
- **The involution.** ι normalises the group (ισ₂ι⁻¹ = σ₃^ν σ₂⁻¹, ισ₃ι⁻¹ = σ₃⁻¹, ι² = σ₁), acts
  freely (it moves θ₁ by π), sends Θ to −Θ and (x, y, θ₂) to (−x, −y, −θ₂), and so preserves V and
  each ω_i = dx_i ∧ Θ + V dx_j ∧ dx_k.
- **Growth.** V > 1 on r > R; the distance to a fixed point grows like r(log r)^(1/2), and the
  volume of {r < ρ} like ρ² log ρ, which is quadratic in the distance.

**Catch.** SZ24, Definition 6.12(2), describes the involution as covering the rotation by π on the
circle factor. With θ₂ ↦ θ₂ + π the base map (x, y, θ₂) ↦ (−x, −y, θ₂ + π) preserves the base
orientation, its lift must preserve Θ, and then dx ∧ Θ + V dy ∧ dθ₂ goes to its negative: such a
map preserves only the form dθ₂ ∧ Θ + V dx ∧ dy of the triple. The involution that preserves the
triple is CVZ24's ι. That no instanton is asymptotic to the end before the quotient (type I_k) is a
theorem (SZ24, Remark 6.14), not part of the definition.

*Needs:* §3.1; SmoothBundlesConnections B6.2; Tau Ceti `TauCeti.instIsManifoldQuotient`,
`Bundle.ContMDiffRiemannianMetric.quotient`, `TauCeti.SmoothForm.descend`.

**Checks.**

- ισ₂ι⁻¹ computed: (θ₁, θ₂, θ₃) ↦ (θ₁, θ₂ − 2π, θ₃ − 2πθ₁ + 2π²), which is σ₃^ν σ₂⁻¹ since
  ν·2π²/ν = 2π².
- CVZ24's (ω_I, ω_J, ω_K) is (ω₃, −ω₂, ω₁) in the ordering here, a rotation of determinant one.
- The trivial bundle over (ℝ² ∖ B_R) × S¹ with V ≡ 1 and θ = dφ gives the flat (ℝ² ∖ B_R) × T², an
  ALG end with β = 1, not an ALG* end: its level sets are flat 3-tori, not nilmanifolds of
  degree 2ν ≠ 0.
- The lower bound on R gives V > 1: at r = R, V = κ₀ + (ν/π)·(π/ν)(1 − κ₀) = 1.
- The scale is a parameter of its own. For L = 1 the torus {r, θ₁ fixed} spanned by θ₂ and θ₃ has
  area (ν/π)·2π·(2π²/ν) = 4π² for every ν, κ₀ and r (the θ₂-circle has length 2πV^(1/2), the
  fibre 2πV^(−1/2)), and the ball of radius d about a fixed point has volume 2π³d²(1 + o(1)), from
  the volume 2π³ρ²V(ρ)(1 + o(1)) of {r < ρ} and the distance ρV(ρ)^(1/2)(1 + o(1)) to r = ρ. With
  scale L these are 4π²L² and 2π³L²d², and the volume constant does not change under asymptotic
  equivalence; so without L the family would contain no rescaling of its models.

### 4.7 ALH ends

The *ALH model end* is T³ × (R, ∞) with a flat metric h + dt² on T³ × ℝ and the triple
ω_i = dt ∧ dx_i + dx_j ∧ dx_k for parallel coordinates x_i on T³ orthonormal for h, with r = t (SZ24,
Definition 6.15; Hei12, Definition 1.4(ii)). CC21 §2, models 5–6, separates the two-ended product
T³ × ℝ, which splits off a line, from this end. Prove: the triple is the standard flat triple under
(t, x₁, x₂, x₃) = (x₀, x₁, x₂, x₃) and descends to the quotient by the lattice of T³.

*Needs:* §1.1; Tau Ceti `Submodule.instLieAddGroupOrbitRelQuotient`,
`TauCeti.instIsManifoldAddQuotient`, `TauCeti.SmoothForm.addDescend`.

**Checks.**

- Volume growth is linear: vol(T³ × (R, ρ)) = (ρ − R)vol(T³).
- The Gibbons–Hawking metric over T² × (R, ∞) with V ≡ 1 and the trivial bundle, θ = dφ, is this
  end with T³ = T² × S¹ and t = x₃; the potential V = 2πbz/A, with A the area of T² and b a
  positive integer, gives the ALH* end of §4.8 instead.

### 4.8 ALH* ends

The ALH*_b *model end*, b ∈ ℤ_(>0), with area A > 0, is the Gibbons–Hawking metric over
T² × (z₀, ∞), with T² flat of area A, coordinates (x₁, x₂) on T² and x₃ = z, potential
V = 2πbz/A and a connection of curvature ∗dV = (2πb/A) dvol_(T²), with r = z (HSVZ22 §2.2, (2.19),
the Calabi model; SZ24, Definition 6.16, which fixes A = 2π, so that V = bz). The circle
bundle over each torus has Chern number b, so the level sets are Heisenberg nilmanifolds of degree
b (HSVZ22 §2.1). Prove: the flux of ∗dV through each torus is 2πb, so the bundle has Chern
number b and the connection exists and is unique up to gauge and flat connections (§3.1); V > 0
on z > z₀ ≥ 0, so the data define a hyperkähler metric there; and the distance and volume growth
below.

*Needs:* §3.1; SmoothBundlesConnections B6.2, B6.5.

**Checks.**

- ∫_(T²) ∗dV = (2πb/A)·A = 2πb, Chern number b, for every A.
- b > 0 is needed for V > 0 on z > 0; b = 0 gives V = 0, no metric (HSVZ22 §2.2 notes that a
  constant potential gives the ALH geometry instead).
- The distance to infinity grows like (2/3)(2πb/A)^(1/2) z^(3/2) and the volume of {z < ρ} like
  2π²bρ², so volume grows like (distance)^(4/3).
- Scaling: L²g with the fibre circle kept (Θ unchanged) has potential V' = V/L² in the base
  coordinates x' = L²x, so the torus has area A' = L⁴A, z' = L²z and V' = 2πbz'/A': again a model,
  with the same b. The area is a parameter of its own: (area of the section T² × {z} in the
  metric V g_(T²))·(fibre length)² = (AV)(4π²/V) = 4π²A, which is 8π³ for every b when A = 2π and
  is multiplied by L⁴ under scaling.
- A = 2π gives V = bz, the normalisation of SZ24, Definition 6.16; HSVZ22 (2.19) keeps A free.

### 4.9 The six asymptotic types

A complete Riemannian 4-manifold is *of type* ALE, ALF, ALG, ALG*, ALH or ALH* if it is
asymptotic (§4.2) of some order δ > 0 to a model end of §4.3, §4.4, §4.5, §4.6, §4.7 or §4.8
respectively (SZ24 §6.4 and Definitions 6.8, 6.11, 6.12, 6.15 and 6.16); for
ALG* the decay may equivalently be measured in s (§4.2). The type carries its parameters: Γ; A_k or
D_k with c; (β, Λ); (ν, κ₀, L); the flat T³; (b, A). Being of a given type with given parameters is
invariant under isometries.

*Needs:* §4.2–§4.8.

**Checks.**

- The volume growth exponents of the model ends are 4, 3, 2, 2, 1 and 4/3.
- Taub–NUT is ALF of type A₀; the multi-centre metric with c = 0 and N centres is ALE with
  Γ = ℤ/N (its potential is N/(2|x|) + O(|x|⁻²)); ℂ × T² is ALG with β = 1; ℝ × T³ is not ALH, since
  it has two ends (§4.2, Checks).
- Every family is closed under scaling g ↦ L²g, ω ↦ L²ω, so by §4.1 a rescaled instanton keeps its
  type: ALE by q ↦ Lq (R ↦ LR); ALF with the same k and c' = c/L², since x' = L²x and V' = V/L²
  give V' = c/L² + (k + 1)/(2|x'|); ALG with the lattice LΛ; ALH with the flat metric L²h on T³;
  ALG* with its scale multiplied by L; ALH* with A' = L⁴A (§4.8, Checks).
- A complete Riemannian 4-manifold asymptotic to a model end of one type is asymptotic to no
  model end of another type: the volume growth exponents separate all types except ALG and ALG*,
  and those are separated by the topology of the level sets (flat 3-manifolds against infranil
  manifolds of non-zero degree).

### Examples

Flat ℝ⁴/Γ' with Γ' a translation group of rank 0–3; Taub–NUT and multi-Taub–NUT (ALF-A_k);
Eguchi–Hanson and the multi-centre metrics with c = 0 (ALE); ℂ × T² (ALG₁).

### Dependencies

Layers 1–3; DifferentialGeometry 12.4; RiemannianGeometry R4 item 7; SmoothBundlesConnections
B6.2, B6.5; ComplexKahlerGeometry §7.6; LengthSpacesAndPointedLimitsDictionary §3.1, §3.5; Tau
Ceti curvature norm, Riemannian volume, iterated covariant derivatives, quotient metrics and form
descent.

## Layer 5: special Kähler geometry

### 5.1 Special Kähler manifolds

Let (M, ω, I) be a Kähler manifold of complex dimension n. A *special Kähler structure* on M is a
real connection ∇ on TM that is flat, torsion-free and symplectic (∇ω = 0) and satisfies
d^∇I = 0, where I is viewed as a TM-valued 1-form and d^∇ is the exterior covariant derivative
(Fre99, Definition 1.1; SZ24, Definition 3.8). Prove:

- **Flat Darboux coordinates.** A flat, torsion-free, symplectic connection is equivalent to an
  atlas of flat Darboux coordinates (x^i, y_j), with ω = Σ dx^i ∧ dy_i, ∇dx^i = ∇dy_j = 0 and
  transition maps in the affine symplectic group Sp(2n, ℝ) ⋉ ℝ^(2n) (Fre99 (1.3)–(1.6)). Route:
  flatness gives parallel local coframes, torsion-freeness makes them closed and hence exact, and
  ∇ω = 0 makes the coefficients of ω constant.
- **The (1, 0)-form of the condition.** With π^(1,0) = ½(id − iI) the projection onto T^(1,0)M,
  d^∇π^(1,0) = ½(T^∇ − i d^∇I), where T^∇ = d^∇(id) is the torsion. So a flat symplectic connection
  is special exactly when d^∇π^(1,0) = 0, and that single equation already forces
  torsion-freeness (Fre99, (1.7) and Remark 1.19).
- **Flat Kähler case.** If ∇I = 0, then ∇g = 0, ∇ is the Levi-Civita connection and the metric is
  flat (Fre99, Remark 1.17).

*Needs:* Conventions, §1.1; ComplexKahlerGeometry §6.1; SmoothBundlesConnections B4.1 (exterior
covariant derivative), B5.2 (flat connections); Tau Ceti `TauCeti.SmoothTwoForm.IsKahler`.

**Checks.**

- Flat ℂⁿ with ∇ the trivial connection: ∇I = 0, so d^∇I = 0.
- The cone C_β, 0 < β < 1: the Kähler form (i/2)β²|ζ|^(2β−2)dζ ∧ dζ̄ on ℂ* with the flat connection
  for which Re z and Re w = −Im z are parallel, z = ζ^β, w = iz (SZ24, Example 3.12). It is the flat
  cone of LengthSpacesAndPointedLimitsDictionary §3.5 with cone angle 2πβ, and its fibre tori give
  the ALG ends of §4.5.
- Fre99, Remark 1.20: F(z) = z³/6 on the upper half-plane gives the metric Im(z)|dz|², a special
  Kähler metric with Gauss curvature 1/(2(Im z)³) > 0, which is incomplete (the distance
  ∫ (Im z)^(1/2) d(Im z) to the real axis is finite). So special Kähler metrics need not be flat;
  the positive sign agrees with Lu's non-negativity of the scalar curvature (Fre99, Remark 1.35),
  and the incompleteness with Lu's theorem that complete special Kähler manifolds are flat
  (Fre99, Remark 1.18).
- A Kähler manifold with a flat torsion-free symplectic connection need not be special: on ℂ
  with coordinate x + iy, ω = dx ∧ dy and ∇ the connection for which x and y' = y + x² are
  parallel, ∇ is flat and torsion-free (its parallel coframe dx, dy' is closed) and symplectic
  (ω = dx ∧ dy'), so (x, y') are flat Darboux coordinates. A special structure would give, by
  Fre99 Proposition 1.38(a) and Definition 1.37, holomorphic z, w with Re z = x and Re w = −y',
  but y + x² is not harmonic (Δ(y + x²) = 2), so ∇ is not special. By contrast the linear change
  (x, x + y) gives the special structure with z = x + iy, w = (−1 + i)z and τ = −1 + i.

### 5.2 Special and conjugate special coordinates

Let (M, ω, I, ∇) be special Kähler. Holomorphic coordinates z^i are *special* when
∇ Re(dz^i) = 0. Special coordinates z^i and flat Darboux coordinates (x^i, y_j) are *adapted* when
Re z^i = x^i, and special coordinates z^i, w_j are *conjugate* when for some flat Darboux
coordinates Re z^i = x^i and Re w_j = −y_j (Fre99, Definition 1.37, with this sign). For a
conjugate pair the *period matrix* is τ_ij = ∂w_j/∂z^i. Prove:

- **Existence and freedom (Fre99, Proposition 1.38(a)–(c)).** Every flat Darboux system has
  adapted special coordinates, unique up to z^i ↦ z^i + c^i with c^i purely imaginary. Every
  special coordinate system z^i has an adapted flat Darboux system, unique up to
  (x, y) ↦ (x, y + Ax + b) with A real symmetric and b ∈ ℝⁿ, and so conjugate coordinates, unique
  up to w_j ↦ w_j + A_jk z^k + B_j with A real symmetric and B ∈ ℂⁿ.
- **The prepotential.** τ is symmetric and holomorphic; locally w_j = ∂F/∂z^j for a holomorphic
  F, unique up to adding (1/2)A_ij z^i z^j + B_i z^i + C with A real symmetric, and
  ω = (i/2) Im(τ_ij) dz^i ∧ dz̄^j, with Kähler potential K = (1/2) Im(w_i z̄^i) (Fre99,
  (1.11)–(1.16)). So Im τ is positive definite.
- **Change of conjugate pair.** Two conjugate pairs are related by (z, w) = P(z̃, w̃) + (a, b) with
  P ∈ Sp(2n, ℝ) and a, b ∈ ℂⁿ, and then τ = (Dτ̃ + C)(Bτ̃ + A)⁻¹ for P with blocks A, B, C, D
  (Fre99, Proposition 1.38(d), (1.39)–(1.40)). In dimension one, continuing a conjugate pair
  around a loop gives (z, w) ↦ P(z, w) + (a, b) with P ∈ SL(2, ℝ) and (a, b) ∈ ℂ² (SZ24, (3.5));
  the real part of (a, b) is the translation part of the affine holonomy of ∇ along the loop,
  written in the flat coordinates (Re z, Re w) = (x, −y), so (a, b) ∈ iℝ² exactly when that
  holonomy has no translation part in these coordinates, as for the cones C_β. (SZ24, Remark 3.10,
  states the purely imaginary case as if it were general; its own (3.5) allows any (a, b) ∈ ℂ².)

*Needs:* §5.1.

**Checks.**

- F = (i/2)Σ(z^i)² gives w = iz, τ = i·Id, Re w = −Im z = −y and ω = Σ dx^i ∧ dy_i: the flat ℂⁿ.
- Dimension one, P with blocks (A, B, C, D) = (0, −1, 1, 0): z = −w̃, w = z̃, τ = 1/(−τ̃) = −1/τ̃,
  and Im(−1/τ̃) = Im τ̃/|τ̃|² > 0.
- Adding (1/2)A z² with A real changes τ by A and leaves ω unchanged, since Im A = 0; adding
  (i/2)z² would change ω by (i/2)·dz ∧ dz̄ = dx ∧ dy.
- The cone C_β: τ ≡ i, and continuing (z, w) = (ζ^β, iζ^β) once counterclockwise around 0 gives
  (cos(2πβ)z + sin(2πβ)w, −sin(2πβ)z + cos(2πβ)w), a rotation of trace 2cos(2πβ), which has
  finite order exactly when β is rational.
- The flat cylinder ℂ/ℤ with ω = dx ∧ dy and ∇ the trivial connection (special Kähler, as for flat
  ℂ in §5.1): the conjugate pair z = x + iy, w = iz continues once around the generator to
  (z + 1, w + i), with linear part the identity and translation (1, i), whose real part (1, 0) is
  the holonomy x ↦ x + 1. Any other conjugate pair (z′, w′) = P(z, w) + (a, b), P ∈ SL(2, ℝ), has
  translation P(1, i), with real part the first column of P, never zero: the translation of a
  conjugate pair need not be purely imaginary.
- With the opposite sign Re w = +y, flat ℂ would have w = −iz, τ = −i and
  (i/2) Im τ dz ∧ dz̄ = −dx ∧ dy = −ω: the sign in the definition is what makes Im τ positive.

### Examples

Flat ℂⁿ; the cones C_β; the upper half-plane with F = z³/6.

### Dependencies

Layer 1 (Kähler conventions); ComplexKahlerGeometry §6.1; SmoothBundlesConnections B4.1, B5.2;
LengthSpacesAndPointedLimitsDictionary §3.5 and §4.5 here (Checks only).

## Layer 6: quaternion-Kähler structures

### 6.1 Quaternion-Kähler structures

Let (M, g) be a Riemannian manifold of dimension 4m with m ≥ 2. A *quaternion-Kähler structure*
is a rank-3 smooth subbundle Q ⊂ End(TM) that is parallel for the connection induced by the
Levi-Civita connection and is locally spanned by g-orthogonal almost complex structures J₁, J₂ and
J₃ = J₁J₂ (Sal82 §1 and Bes87 Chapter 14; Hit92 §9.2 describes these manifolds by
holonomy in Sp(m)·Sp(1), which by the holonomy principle is the existence of such a parallel Q;
Hum26 §2.3.2 uses the bundle Q of local structures J₁, J₂, J₃ and its metric, without the parallel
condition). The *unit sphere bundle*
Z ⊂ Q consists of the J ∈ Q with J² = −1. Prove:

- **Algebra.** At each point, Q with the metric making (J₁, J₂, J₃) orthonormal does not depend
  on the local frame; Z is the set of aJ₁ + bJ₂ + cJ₃ with a² + b² + c² = 1; Q is closed under
  commutators and is isomorphic to 𝔰𝔭(1) as a Lie algebra.
- **Parallel criterion.** Let a group of isometries act transitively on M and preserve Q (by
  conjugation with differentials), and suppose some isometry in it fixes a point p, has
  differential −id at p and preserves Q. Then Q is parallel. Route: the orthogonal projection P_Q
  onto Q is a tensor with four slots, so ∇P_Q at p has five and is negated by an isometry with
  differential −id; invariance makes it zero at p, and transitivity everywhere. Q is parallel
  exactly when ∇P_Q = 0.
- **Hyperkähler manifolds.** A hyperkähler structure gives the quaternion-Kähler structure
  Q = span(I, J, K).

*Needs:* §0.1, §1.1; RiemannianGeometry §1.1, §1.3; Mathlib
`CovariantDerivative.leviCivitaConnection`; Tau Ceti `CovariantDerivative.continuousMultilinearMap`
(the connection induced on endomorphisms and multilinear maps).

**Checks.**

- Quaternionic projective space ℍP^m = S^(4m+3)/Sp(1), with the quotient metric of
  RiemannianGeometry §1.3 (curvature between 1 and 4), the lines being qℍ and Sp(m + 1) acting on
  columns from the left: on the horizontal space (qℍ)^⊥ at q the
  right multiplications by i, j, k change under q ↦ qu into right multiplications by u⁻¹iu, u⁻¹ju,
  u⁻¹ku, so their span Q is well defined while no single one descends; Sp(m + 1) acts transitively
  preserving Q, and diag(1, −1, …, −1) has differential −id at [1 : 0 : … : 0], so Q is parallel.
- In dimension 4 every oriented Riemannian manifold has the parallel rank-3 bundle of orthogonal
  complex structures compatible with its orientation (the endomorphisms corresponding to Λ⁺), so
  the definition with m = 1 would hold for every oriented 4-manifold; this is why m ≥ 2 is
  required.
- Parallelism is not automatic. On flat ℍ² let X be the rotation in the (1, i)-plane of the first
  factor, X = ½(L_i + R_i) there and 0 on the second factor, and Q'_x = A(x)QA(x)⁻¹ with
  A(x) = exp(x₀X) and Q = span(I, J, K). At each point Q' is spanned by the orthogonal complex
  structures AIA⁻¹, AJA⁻¹, AKA⁻¹ with (AIA⁻¹)(AJA⁻¹) = AKA⁻¹, but its derivative at 0 in the
  direction x₀ contains [X, J], which is L_k on the first factor and 0 on the second, not an
  element of Q; so Q' is not parallel, while Q is.

### 6.2 Quaternionic hyperbolic space and its quotients

Let m ≥ 1. Quaternionic hyperbolic space ℍH^m is the symmetric space Sp(m, 1)/(Sp(m) × Sp(1)) in
the ball model of RealSemisimpleLieGroups §5.8: the unit ball of ℍ^m with the metric
g_ℍ𝔹 = |dx|²/(1 − |x|²) + |⟨x, dx⟩|²/(1 − |x|²)², ⟨x, dx⟩ = Σ_l x̄_l dx_l, on which Sp(m, 1) acts by
x ↦ (Ax + b)(cx + d)⁻¹. Define Q on ℍH^m as the span of the right multiplications by i, j, k on
T_xℍ^m = ℍ^m; this description in the ball model is this roadmap's, and Q is the bundle of Hum26
§2.3.2. Prove:

- **Quaternion-Kähler.** For m ≥ 2, Q is a quaternion-Kähler structure. Route: the differential of
  x ↦ (Ax + b)(cx + d)⁻¹ is u ↦ (A − yc)u(cx + d)⁻¹ with y the image point: left multiplication by
  the matrix A − yc, which is right ℍ-linear and so commutes with every right multiplication,
  composed with right multiplication by s = (cx + d)⁻¹, which conjugates right multiplication by an
  imaginary unit q to right multiplication by s⁻¹qs; so Sp(m, 1) preserves Q, and x ↦ −x has
  differential −id at 0. The parallel criterion of §6.1 applies.
- **Curvature.** Planes span(v, Jv) with J ∈ Z have sectional curvature −4 (Hum26 (2.27), citing
  Bes87 (14.44)), and every sectional curvature lies in [−4, −1] (RealSemisimpleLieGroups §5.8);
  the values are those of the supplier section.
- **Quotients.** A torsion-free discrete subgroup Γ ⊂ Sp(m, 1) acts freely and properly
  discontinuously (RealSemisimpleLieGroups §5.6; it does not contain −1, which acts trivially), so
  ℍH^m/Γ is a complete Riemannian manifold (RiemannianGeometry R4 item 7), and for m ≥ 2 Q
  descends to a quaternion-Kähler structure, since Γ preserves Q. The compact quotients are those
  of Hum26 §2.3.

*Needs:* §6.1; RealSemisimpleLieGroups §5.6 and §5.8; RiemannianGeometry R4 item 7.

**Checks.**

- m = 1: |⟨x, dx⟩|² = |x|²|dx|², so g_ℍ𝔹 = |dx|²/(1 − |x|²)², which is ¼ of the curvature −1 ball
  metric 4|dx|²/(1 − |x|²)²: real hyperbolic 4-space of curvature −4, consistent with every plane
  of ℍ being of the form span(v, vq).
- At 0, the planes span(v, vi) have curvature −4 and totally real planes span(v, w) with
  w ⊥ vℍ have curvature −1, so the pinching constant is 1/4.
- For a unit quaternion a, the map x ↦ xa (componentwise) is an isometry fixing 0, and since
  (uq)a = (ua)(a⁻¹qa) it conjugates right multiplication by q to right multiplication by a⁻¹qa:
  it preserves Q while moving the individual R_i, R_j, R_k.
- Ricci curvature: for a unit vector v the orthonormal planes through v are the three planes
  span(v, vq) of curvature −4 and 4m − 4 planes span(v, w), w ⊥ vℍ, of curvature −1, so
  Ric = −(12 + 4m − 4)g = −4(m + 2)g; for m = 1 this is −12 = 3·(−4). ℍH^m is Einstein with negative
  scalar curvature, hence not hyperkähler (§1.1).

### Examples

Hyperkähler manifolds of dimension at least 8; ℍP^m; ℍH^m and its compact quotients.

### Dependencies

Layers 0–1; RiemannianGeometry §1.1, §1.3, R4 item 7; RealSemisimpleLieGroups §5.6, §5.8.

## Layer 7: hyperkähler moduli spaces

### 7.1 ADHM data and the Nakajima metric

Let n, r ≥ 0 (the cases of interest have n, r ≥ 1). Define `ADHMData`, the *ADHM data space* M(n, r) = End(ℂⁿ)² ⊕ Hom(ℂ^r, ℂⁿ) ⊕
Hom(ℂⁿ, ℂ^r) ∋ (B₁, B₂, i, j), with the flat metric Re tr of the Hermitian inner products and the
quaternionic structure J(B₁, B₂, i, j) = (B₂*, −B₁*, j*, −i*), I = multiplication by √−1 and
K = IJ (Car11 §2, written there for r = 1; the formula is the same for every r). J is antilinear
with J² = −1, so IJ = −JI and (I, J, K) is a quaternionic Hermitian structure. Define
`ADHMData.unitaryAction`, the action of U(n) by g·(B₁, B₂, i, j) = (gB₁g⁻¹, gB₂g⁻¹, gi, jg⁻¹),
preserving the triple, with complex moment map μ_ℂ = [B₁, B₂] + ij ∈ 𝔤𝔩_n(ℂ) and real moment map
`ADHMData.realMoment`, μ_ℝ = (1/2i)([B₁, B₁*] + [B₂, B₂*] + ii* − j*j) ∈ 𝔲(n) (Car11 §2; NY03 §3.3,
in the proof of Theorem 3.7, for the algebraic description in every rank). The *ADHM quotient* at
a level t ≠ 0 is the hyperkähler quotient (§2.2) of M(n, r) by U(n) at μ_ℝ = (t/2i)·1, μ_ℂ = 0,
on which U(n) acts freely (below). The *centred* version (r = 1) replaces End(ℂⁿ)² by trace-free
matrices; its quotient with its metric is the *Nakajima metric* g_n on the centred Hilbert scheme
of points (Car11 §2; KR24 §4, (4.1)). Prove:

- **Moment maps.** μ_ℝ and μ_ℂ are U(n)-equivariant and μ_ℂ is I-holomorphic. Pair 𝔲(n) with
  itself by ⟨X, Y⟩ = −tr(XY) and write μ_ℂ = μ_J + iμ_K with μ_J = ½(μ_ℂ − μ_ℂ*) and
  iμ_K = ½(μ_ℂ + μ_ℂ*), so μ_J, μ_K ∈ 𝔲(n). Then (μ_ℝ, μ_J, μ_K) is a hyperkähler moment map for
  (ω_I, ω_J, ω_K).
- **Freeness.** For real t ≠ 0, an element of U(n) fixing a point of the level μ_ℝ = (t/2i)·1 of
  the real moment map alone is the identity (`ADHMData.eq_one_of_unitaryAction_eq`). So U(n) acts
  freely on the ADHM level and on the centred level, both contained in it. Route: let
  g ∈ U(n) fix (B₁, B₂, i, j). As B₁ and B₂ commute with g they preserve ker(g − 1) and
  V' = im(g − 1), which is ker(g − 1)^⊥ because g is unitary; so B₁*, B₂* preserve both as well.
  gi = i gives im i ⊆ ker(g − 1), and jg = j gives j = 0 on V'. Compressing
  [B₁, B₁*] + [B₂, B₂*] + ii* − j*j = t·1 to V' and taking traces gives 0 = t·dim V', so V' = 0
  and g = 1. U(n) is compact, so the action is proper and §2.2 applies.
- **Scaling.** Multiplication by λ > 0 maps the level t to the level λ²t and multiplies the
  quotient metric by λ² (Car11 §2.1).
- **Dimension.** For t ≠ 0 and r ≥ 1 the quotient has real dimension 4nr (and 4n − 4 in the
  centred case r = 1). For r = 0 and n ≥ 1 the level is empty, since [B₁, B₁*] + [B₂, B₂*] has
  trace 0 while t·1 has trace nt ≠ 0.

Cited, not stated: the identification of the quotient with the moduli space of framed torsion-free
sheaves on ℙ² (with the Hilbert scheme of n points on ℂ² for r = 1), which is nonsingular of complex
dimension 2nr (NY03 §3.1; Nak99 Chapter 2).

*Needs:* §2.1, §2.2; Mathlib `Matrix.unitaryGroup`.

**Checks.**

- Equivariance: μ_ℂ(g·x) = g[B₁, B₂]g⁻¹ + gij g⁻¹ = gμ_ℂ(x)g⁻¹.
- n = r = 1: B₁, B₂ are scalars, μ_ℂ = ij, μ_ℝ = (1/2i)(|i|² − |j|²); at μ_ℂ = 0 and t > 0 the level
  is {j = 0, |i|² = t} (i, j here the data, not quaternion units), the circle acts freely on it,
  and the quotient is ℂ² ∋ (B₁, B₂) with its flat metric, of dimension 4 = 4nr.
- Centred n = 2, r = 1: the quotient has dimension 4·2 − 4 = 4, and it is T*ℂP¹ (KR24 §4, after
  (4.1)), the Eguchi–Hanson space.
- At t = 0 the level contains (B₁, B₂, 0, 0) with B₁, B₂ commuting diagonal matrices, whose
  stabiliser contains the maximal torus: the action is not free (in the freeness route V' ≠ 0 and
  the trace identity reads 0 = 0). For r = 1 the quotient is the singular space (ℂ²)ⁿ/S_n
  (centred: (ℂ²)ⁿ₀/S_n, Car11 §2.1).
- The level is non-empty for every t ≠ 0 when r ≥ 1, also in the centred case. For t > 0 take B₂ = 0, j = 0,
  B₁e_m = b_m e_(m+1) for m < n, B₁e_n = 0, and i sending the first basis vector of ℂ^r to c e₁
  and the others to 0: [B₁, B₁*] + ii* is diagonal with entries |c|² − |b₁|², then
  |b_(m−1)|² − |b_m|², then |b_(n−1)|², which is t·1 for |b_m|² = (n − m)t and |c|² = nt, and B₁
  is nilpotent, hence trace-free. For t < 0, (B₁, B₂, i, j) ↦ (B₁*, −B₂*, j*, i*) is a
  U(n)-equivariant isometry carrying the level t to the level −t.

### 7.2 Monopole configurations and the Bogomolny equation

Let G be a compact matrix structure group in the sense of YangMillsConnectionsAndCaloricGauge §1.1
(a closed subgroup of the unitary group U(N) with an Ad(G)-invariant inner product on 𝔤; SU(2)
with the inner product of the Conventions is one), and P → ℝ³ a principal G-bundle (trivial,
since ℝ³ is contractible). A *configuration* is a pair (A, Φ) of a connection A and a section Φ
of the adjoint bundle, the Higgs field. It is a *monopole* if it satisfies the *Bogomolny equation*
∗F_A = ∇_AΦ and has finite Yang–Mills–Higgs action ∫_(ℝ³)(|F_A|² + |∇_AΦ|²) < ∞ (KS15, (1.1)–(1.2);
Hit92 §7). For G = SU(2) with the inner product of the Conventions, the *mass* is lim |Φ| at
infinity when it exists, normalised to 1 by (1.3) of KS15, and the *charge* k is the degree of Φ/|Φ|
on large spheres (KS15, Definition 2.6). Prove:

- **Gauge invariance.** The gauge group of SmoothBundlesConnections B4.2, acting as in
  YangMillsConnectionsAndCaloricGauge §1.3, preserves the equation, the action and |Φ|.
- **Second-order equations.** A solution of the Bogomolny equation satisfies the Yang–Mills–Higgs
  equations d_A^*F_A = [∇_AΦ, Φ] and ∇_A^*∇_AΦ = 0. Route: on ℝ³, d_A^* = ∗d_A∗ on 2-forms and
  −∗d_A∗ on 1-forms, and ∗∗ = 1. So d_A^*F_A = ∗d_A(∇_AΦ) = ∗[F_A, Φ] = [∗F_A, Φ] = [∇_AΦ, Φ],
  and ∇_A^*∇_AΦ = −∗d_A∗∇_AΦ = −∗d_AF_A = 0 by the Bianchi identity.
- **Orientation.** (A, −Φ) solves ∗F_A = −∇_AΦ, the anti-Bogomolny equation, and has charge −k.
- **Scaling.** For λ > 0 and φ_λ(x) = λx, if (A, Φ) is a monopole of mass m then
  (φ_λ*A, λ·Φ∘φ_λ) is a monopole of mass λm, because ∗φ_λ*F = λ·φ_λ*(∗F) for 2-forms on ℝ³
  (KS15, discussion after Definition 2.6, rescales the metric instead).

*Needs:* YangMillsConnectionsAndCaloricGauge §1.1, §1.3; SmoothBundlesConnections B3.1,
B4.1, B4.2; DifferentialGeometry Layers 0–2 (forms, d, Hodge star on ℝ³); Tau Ceti
`TauCeti.gaugeCurvature` and `TauCeti.gaugeCovariantDeriv` (F_A = dA + ½[A ∧ A] and
∇_AΦ = dΦ + [A, Φ] for connections d + A on a trivial bundle).

**Checks.**

- The charge-one solution: with t_a = −(i/2)σ_a and W(r) = (1 − 2r/sinh 2r)/r, the configuration
  A_l = W(r) Σ_(a,m) ε_(alm) x̂_m t_a, Φ = (coth 2r − 1/(2r)) Σ_a x̂_a iσ_a solves ∗F_A = ∇_AΦ, has
  |Φ| = 1 − 1/(2r) + O(e^(−4r)) and charge 1 (Φ/|Φ| = x̂ in the oriented basis iσ_a), matching
  KS15 (2.53) with k = 1. Its action is 4π (numerically 12.41 on r < 40 plus the tail 2π/40),
  matching KS15 (2.38), ‖F_A‖² + ‖∇_AΦ‖² = 4πmk.
- The same configuration with −Φ solves ∗F_A = −∇_AΦ and fails ∗F_A = ∇_AΦ.
- With the inner product −tr instead of −½tr the same solution would have |Φ| → √2 and action 8π.
- A flat connection with Φ = 0 solves the equation with mass 0; KS15 (after Definition 2.6) notes
  that mass 0 forces this, which is why m > 0 is required for the charge.

### 7.3 Moduli spaces of SU(2) monopoles

Fix G = SU(2), mass 1 and charge k ≥ 1. The *framed configuration space* consists of monopoles
(§7.2) with prescribed admissible boundary data at infinity in the radial compactification of ℝ³,
and the *framed moduli space* M_k is its quotient by the gauge transformations that are the
identity at infinity (KS15, Definition 2.9 and (2.39)–(2.41)). The *unframed moduli space* N_k is
the quotient by all gauge transformations (KS15, Definition 2.7). At a point the *deformation
space* is the L²-kernel of the linearised operator L_(A,Φ) (Bogomolny equation plus Coulomb gauge),
with the *L² metric* G_k(a, φ) = ∫(|a|² + |φ|²) (KS15, (1.4)–(1.7)). The circle acts on M_k by
t·(A, Φ) = e^(tΦ)·(A, Φ), with N_k = M_k/U(1) (KS15, (2.42)). The *centre* of a monopole is the
v ∈ ℝ³ with |Φ|(z) = 1 − k/(2|z|) − k v·z/(2|z|³) + O(|z|⁻³); this is the norm of KS15's expansion
Φ = iσ₃(1 − k/(2|z|) − k v·z/(2|z|³)) + O(|z|⁻³) in a gauge adapted to the boundary data (KS15,
(2.53) and Definition 2.10, mass 1). The *centred space* M_k^c is the set of monopoles with centre
0, and the *reduced space* is M⁰_k = M_k^c/U(1) (KS15 §2.7, remarks after Definition 2.10). Prove:

- **Actions.** Translations of ℝ³ act on M_k and move the centre by the translation vector (KS15
  (2.54)); the circle action and translations commute and preserve the L² inner product of
  deformations; rotations of ℝ³ act on N_k.
- **Well defined.** The L² inner product of deformations is gauge-invariant, and the centre is
  well defined on N_k, because |Φ| is gauge-invariant.
- **The circle.** t = π acts trivially on M_k: e^(πΦ) is −1 at infinity, the constant gauge
  transformation −1 acts trivially on configurations, and −e^(πΦ) is the identity at infinity, so
  it is framed. The action therefore factors through ℝ/πℤ.

**Catch.** KS15, after (2.42), states that the action has period 2π/m and is non-trivial for
0 < t < 2π/m because e^(tΦ) is not framed. At t = π/m the transformation e^(tΦ) is indeed not
framed, but it differs from the framed −e^(tΦ) by the central −1, so it acts trivially: the
effective period is π/m. The quotient N_k = M_k/U(1) is unaffected.

Cited, not stated: that M_k is a smooth complete hyperkähler manifold of dimension 4k for G_k
(KS15 after (2.41)) and N_k a manifold of dimension 4k − 1; that the induced action of ℝ/πℤ is
free, isometric and triholomorphic with hyperkähler moment map the centre map, so that M⁰_k is a
hyperkähler quotient of dimension 4k − 4 (KS15 §2.7, stated there without proof; AH88);
that N₁ = ℝ³ and M₁ = ℝ³ × S¹; and that M⁰_k has a k-fold universal cover M̃⁰_k
and M_k a cover isometric to the Riemannian product ℝ³ × S¹ × M̃⁰_k (KS15 (2.55), citing AH88;
KR24 §6, (6.2)). The dimension count dim M⁰_k = 4k − 4 is bookkeeping under that citation.

*Needs:* §7.2, §2.2 (for the reading of M⁰_k as a hyperkähler quotient); SmoothBundlesConnections
B2.2 (the Hilbert space of L² sections), B4.2; YangMillsConnectionsAndCaloricGauge §1.3.

**Checks.**

- Translating the charge-one solution of §7.2 by c ∈ ℝ³ gives centre c, consistent with
  Φ_c(z) = Φ(z − c) having v + c in place of v (KS15 (2.54)); the solution of §7.2 has centre 0.
- For k = 1 the four dimensions 4k, 4k − 1, 4k − 3 and 4k − 4 are 4, 3, 1 and 0, matching the cited
  M₁ = ℝ³ × S¹, N₁ = ℝ³, M₁^c = S¹ and M⁰₁ a point.

### Examples

The charge-one monopole and its translates; the ADHM quotient for n = r = 1 (flat ℂ²) and the
centred n = 2 quotient (T*ℂP¹).

### Dependencies

Layers 1–2; YangMillsConnectionsAndCaloricGauge §1.1, §1.3; SmoothBundlesConnections B2.2,
B3.1, B4.1, B4.2; DifferentialGeometry Layers 0–2.

## Downstream consumers

LengthSpacesAndPointedLimitsDictionary names gravitational-instanton roadmaps among the consumers
of its Layers 1–2; this roadmap uses its §3.1 and §3.5 and supplies nothing back. The following
results are stated in this vocabulary, and a roadmap on any of them consumes the sections named:

- the classification and compactification of gravitational instantons (SZ24, Theorem 1.2 and
  Corollary 1.3) use §1.2, Layer 3, Layer 4 and Layer 5;
- Torelli theorems for ALG and ALG* gravitational instantons (CVZ24, Theorems 1.5, 1.7, 1.10 and
  1.12) use §1.2, §4.2, §4.5, §4.6 and §4.9;
- collapsing of hyperkähler metrics on K3 surfaces (SZ24, Theorem 1.1; HSVZ22) uses §4.6, §4.8 and
  Layer 5 for the special Kähler limits;
- the L²-cohomology of the Nakajima metric and of monopole moduli spaces (KR24, Theorems 4.5 and
  6.5) uses §2.2, §7.1 and §7.3; a statement about the Riemannian manifold M⁰_k also needs the
  smoothness and the hyperkähler property of the monopole moduli spaces (KS15 after (2.41); AH88),
  which §7.3 cites and which lie outside this roadmap;
- entropy rigidity near rank-one locally symmetric metrics (Hum26 §2.3) uses §6.1 and §6.2.

## Scope and ownership

**Owned here.** The twenty-five sections above:

- quaternionic Hermitian structures and the standard triple (§0.1); definite triples on an
  oriented 4-space, their metric and the hyperkähler and oriented conditions (§0.2);
- hyperkähler structures in every dimension 4m, with the closed-triple criterion and
  Ricci-flatness (§1.1); hyperkähler triples on oriented 4-manifolds (§1.2); the twistor sphere and
  hyperkähler rotations (§1.3);
- hyperkähler moment maps (§2.1) and the hyperkähler quotient (§2.2);
- Gibbons–Hawking metrics over flat 3-manifolds (§3.1); multi-centre metrics and the Taub–NUT
  space (§3.2);
- gravitational instantons (§4.1); asymptotic to a model end, with its triple, weighted and
  exponential variants (§4.2); the ALE, ALF, ALG, ALG*, ALH and ALH* model ends and manifolds
  (§4.3–§4.9);
- special Kähler manifolds (§5.1); special and conjugate special coordinates, the prepotential and
  the period matrix (§5.2);
- quaternion-Kähler structures for m ≥ 2 with the parallel criterion (§6.1); the quaternion-Kähler
  structure of ℍH^m and of its quotients (§6.2);
- the ADHM data space, its moment maps, the freeness of the U(n) action on the levels t ≠ 0, the
  quotient and the Nakajima metric (§7.1); monopole configurations, the Bogomolny equation, mass
  and charge (§7.2); the framed, unframed, centred and reduced monopole moduli spaces with their L²
  inner product (§7.3).

No other roadmap defines any of these. K3Surfaces §2.1 and §5.2 state
only the K3 cases of §1.1 and §1.3 and are recovered as Checks.

**Cited, not redefined.**

- Kähler structures and the equivalence of closed Kähler forms with parallel complex structures:
  Tau Ceti, with ComplexKahlerGeometry §1.3 and §6.1. Flat complex tori: ComplexKahlerGeometry
  §7.6.
- Moment maps, their differential identity, regular levels and generic form descent:
  HamiltonianReduction §R1.3, §R3.0, with Tau Ceti. The symplectic quotient at a regular level of
  one equivariant moment map is HamiltonianReduction §R3.0a and Tau Ceti's
  (`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isManifold_orbitRelQuotient`); the hyperkähler
  quotient of §2.2 is taken at a level of three moment maps at once and is owned here.
- The free proper quotient theorem, connections, curvature, gauge groups, flat connections,
  circle bundles, Chern classes and the torsor of connections of fixed curvature:
  SmoothBundlesConnections B1.4, B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5, with Tau Ceti's
  quotient manifold theorem, connection forms on smooth principal bundles and gauge curvature.
- Curvature identities, Riemannian submersions with the metric of ℍP^m, and quotients by free
  properly discontinuous isometric actions: RiemannianGeometry §1.1, §1.3, R4 item 7.
- Forms, the Hodge star, the Laplace–Beltrami operator and the Riemannian volume:
  DifferentialGeometry Layers 0–2, 12.3, 12.4, with Tau Ceti.
- Structure groups and gauge identities on ℝ^d: YangMillsConnectionsAndCaloricGauge §1.1, §1.3.
- The symmetric space ℍH^m, its ball model, metric and curvature, and quotients by discrete
  subgroups: RealSemisimpleLieGroups §5.6 and §5.8.
- Flat cones: LengthSpacesAndPointedLimitsDictionary §3.1, §3.5.

**Comparison only, no supply.** K3Surfaces §2.1 and §5.2 (the K3 cases of §1.1 and §1.3).

**Outside this roadmap.**

- Classifications: SZ24, Theorem 1.2; Kronheimer's ALE classification; Minerbe's ALF-A_k
  classification; the ALF-D_k, ALG and ALH results of Chen–Chen. For non-flat instantons, the
  positivity k ≥ 0 for ALF ends and the non-existence of ALG₁ and of I_k ends (SZ24, Remarks 6.10
  and 6.14).
- Existence and uniqueness of instantons with prescribed asymptotics (Tian–Yau, Hein); Torelli
  theorems (CVZ24, Theorems 1.5 and 1.10); improved decay (SZ24, Theorem 6.19; CC21).
- Twistor spaces and their integrability, Hitchin's twistor correspondence (Hit92, Theorem 1), and
  the twistor theory of quaternion-Kähler manifolds.
- The Einstein property of quaternion-Kähler metrics, Swann bundles and quaternion-Kähler
  quotients; the 4-dimensional convention "self-dual Einstein".
- The hyperkähler metric on the cotangent bundle of a special Kähler manifold (Fre99 §2).
- The identification of ADHM quotients with moduli of framed sheaves and Hilbert schemes;
  smoothness, completeness and the hyperkähler property of monopole moduli spaces; Nahm's
  equations; Hitchin moduli spaces; QALE and QFB metrics and their L²-cohomology.
- Compact irreducible holomorphic symplectic manifolds and asymptotically conical Calabi–Yau
  metrics in higher dimensions; K3 surfaces themselves (K3Surfaces).

## Exact supplier contracts

### From Mathlib

- `Quaternion` with its inner product space structure: the quaternions and ℍ^m (0.1).
- `Matrix.unitaryGroup`, `Matrix.specialUnitaryGroup`: Sp(1) ≅ SU(2) (0.1), U(n) for the ADHM
  action (7.1) and SU(2) for monopoles (7.2).
- `IsRiemannianManifold`: completeness through the Riemannian distance (4.1).
- `InnerProductSpace.HarmonicOnNhd`: harmonic potentials (3.1).
- `IsZLattice`: lattices of translations (1.1, 3.1, 4.5, 4.7).
- `MulAction.instChartedSpaceQuotient`, `isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul`,
  `properlyDiscontinuousSMul_iff_properSMul`: quotients by discrete groups (1.1, 4.3, 4.4, 4.6, 6.2).
- `IsManifold`, `Bundle.RiemannianBundle`, `IsContMDiffRiemannianBundle` and
  `IsContinuousRiemannianBundle`: smooth manifolds and the standing Riemannian hypotheses
  (Conventions, 1.1, 4.1).
- `CovariantDerivative.leviCivitaConnection`, `CovariantDerivative.IsLeviCivitaConnection`: the
  Levi-Civita connection (Conventions, 1.1, 6.1).
- `Matrix.conjTranspose`: adjoints in the ADHM moment maps (7.1).
- `Circle` with its Lie group structure modelled on `EuclideanSpace ℝ (Fin 1)`: the structure group
  of the Gibbons–Hawking bundles (3.1).
- `complete_of_proper`: completeness of the multi-centre metrics (3.2).

### From Tau Ceti

- `TauCeti.AlmostComplexStructure`, `Quaternion.toComplexMatrix`,
  `TauCeti.isCompact_unitary_quaternion`, `TauCeti.quaternionUnitaryIsometry`: linear complex
  structures, the complex-matrix representation of ℍ and the compact group Sp(m) (0.1).
- `TauCeti.SmoothAlmostComplexStructure`, `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`,
  `TauCeti.SmoothAlmostComplexStructure.IsCompatibleOrientation`: almost complex structures,
  their Kähler forms with ω(u, w) = ⟪Ju, w⟫, and orientation compatibility (Conventions, 1.1, 1.2).
- `TauCeti.SmoothTwoForm.Compatible`, `TauCeti.SmoothTwoForm.IsKahler`,
  `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero`: Kähler pairs and their
  equivalence with Levi-Civita-parallel complex structures, for the metric of the pair (1.1).
- `TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`: for the
  ambient metric and a torsion-free metric connection, an orthogonal almost complex structure is
  parallel exactly when its Kähler form is closed and its Nijenhuis tensor vanishes (1.1).
- `TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`: the
  Nijenhuis tensor through involutivity of T^(0,1) (1.1).
- `TauCeti.SmoothForm.IsClosed`: closed forms (1.1).
- `CovariantDerivative.hom`: the connection induced on End(TM), through which parallel complex
  structures are stated (Conventions, 1.1).
- `TauCeti.exists_almostComplexStructure_inner_eq_iff`, `TauCeti.AlmostComplexStructure.ofSelfDual`,
  `TauCeti.SmoothTwoForm.exists_smoothAlmostComplexStructure_inner_eq_iff`: complex structures
  from self-dual forms of norm √2 (0.2, 1.2).
- `Orientation.hodgeStar`, `TauCeti.SmoothForm.hodgeStar`, `TauCeti.selfDualSubspace`,
  `TauCeti.SmoothForm.selfDualForms`: the Hodge star and self-dual forms (0.2, 1.2, 3.1).
- `CovariantDerivative.ricciTensor`: the Ricci tensor (1.1).
- `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm`, `TauCeti.riemannianVolume`,
  `TauCeti.riemannianVolumeForm`: the curvature norm and the Riemannian volume (1.2, 3.1, 4.1).
- `CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`:
  iterated covariant derivatives of the bilinear-form bundle with the induced connection (4.2).
- `TauCeti.SmoothTwoForm.IsMomentMap`, `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`: moment maps
  (2.1).
- `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel`,
  `TauCeti.range_mfderiv_coe_regularLevel`, `TauCeti.isSmoothEmbedding_coe_regularLevel`: the
  regular level of the hyperkähler moment map (2.2).
- `TauCeti.SmoothForm.descendedForm`, `TauCeti.SmoothTwoForm.isSymplectic_descendedForm_iff`:
  descent along the quotient submersion (2.2).
- `ProperSMul.orbitRelQuotientChartedSpace`, `ProperSMul.instIsManifoldOrbitRelQuotient`: the
  quotient manifold theorem for free proper smooth actions on boundaryless manifolds (2.2).
- `TauCeti.ManifoldTotalSpace`, `TauCeti.PrincipalBundle.IsConnectionForm`,
  `TauCeti.PrincipalBundle.exists_isConnectionForm`: connection forms on the charted total space
  of a smooth principal bundle, with values in the Lie algebra, and their existence (Conventions,
  3.1, 3.2).
- `TauCeti.SmoothForm.mpullback`, `TauCeti.SmoothForm.wedge`, `TauCeti.SmoothForm.mapCoeff`,
  `TauCeti.SmoothForm.funSMulₗ`, `TauCeti.SmoothForm.ofFunction`, `TauCeti.mextDerivₗ`,
  `TauCeti.alternatingFormInner`: pullback, wedge, change of coefficients, multiplication by
  functions, exterior derivative and the pointwise inner product of forms, in which the
  Gibbons–Hawking criterion is stated (3.1).
- `TauCeti.gaugeCurvature`, `TauCeti.gaugeCovariantDeriv`: curvature and covariant derivative of a
  connection d + A on a trivial bundle (7.2).
- `TauCeti.instIsManifoldQuotient`, `TauCeti.isLocalDiffeomorph_quotientMk`,
  `Bundle.ContMDiffRiemannianMetric.quotient`,
  `Bundle.ContMDiffRiemannianMetric.isLocalRiemannianIsometry_quotient`, `TauCeti.SmoothForm.descend`,
  `TauCeti.SmoothForm.addDescend`: quotients by free properly discontinuous actions with their
  metrics and forms (1.1, 3.1, 4.3, 4.4, 4.6, 4.7, 6.2).
- `Submodule.instLieAddGroupOrbitRelQuotient`, `TauCeti.instIsManifoldAddQuotient`: lattice
  quotients of vector spaces (1.1, 4.7).

### From TauCetiRoadmap.ComplexKahlerGeometry

- §1.3 (type calculus, the Nijenhuis tensor and the eigenbundles): 1.1.
- §6.1 (Kähler metrics and ∇J = 0): 1.1, 5.1.
- §7.6 (complex tori): 4.5.

### From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction

- Conventions (the signs of moment maps and fundamental vector fields): Conventions, 2.1.
- §R1.3 (moment maps and their operations): 2.1.
- §R3.0 (the differential identity, level data and generic form descent): 2.1, 2.2. Its §R3.0a
  treats a level of a single moment map and is not used.

### From TauCetiRoadmap.SmoothBundlesConnections

- B1.4 (the free proper quotient theorem and its principal bundle): 2.2.
- B2.2 (fibre metrics and the Hilbert space of square-integrable sections): 7.3.
- B3.1 (principal connections, in the real identification for the circle): 3.1, 7.2.
- B4.1 (curvature and the exterior covariant derivative): 3.1, 5.1, 7.2.
- B4.2 (the gauge group): 7.2, 7.3.
- B5.2 (holonomy and flat connections): 5.1.
- B6.2, B6.3 (the first Chern class, circle bundles and rank-one Chern–Weil): 3.1, 3.2, 4.4, 4.6,
  4.8.
- B6.5 (fixed curvature and the torsor of connections): 3.1, 3.2, 4.8.

### From TauCetiRoadmap.RiemannianGeometry

- Conventions (curvature signs): Conventions.
- §1.1 (curvature identities): 1.1, 6.1.
- §1.3 (Riemannian submersions and the metric of ℍP^m): 2.2, 6.1.
- R4 item 7 (quotients by free properly discontinuous groups of isometries): 1.1, 4.3, 6.2.

### From TauCetiRoadmap.DifferentialGeometry

- Layers 0–2 (forms, d, orientations): throughout.
- 12.3 (Laplace–Beltrami): 3.1. 12.4 (Riemannian volume): 4.1.

### From TauCetiRoadmap.YangMillsConnectionsAndCaloricGauge

- Conventions, §1.1 (compact matrix structure groups, closed subgroups of U(N) with
  Ad-invariant inner products) and §1.3 (gauge identities): 7.2, 7.3.

### From TauCetiRoadmap.RealSemisimpleLieGroups

- §5.6 (quotients by discrete subgroups: a torsion-free discrete subgroup acts freely, and the
  quotient is a complete Riemannian manifold): 6.2.
- §5.8 (quaternionic hyperbolic space): the group Sp(m, 1) of the form z̄₀w₀ − Σ z̄_l w_l on the
  right ℍ-module ℍ^(m+1), its transitive action on the ball model of lines zℍ with ⟨z, z⟩ > 0 by
  x ↦ (Ax + b)(cx + d)⁻¹ with stabiliser of 0 the image of Sp(1) × Sp(m), the invariant metric
  g_ℍ𝔹 = |dx|²/(1 − |x|²) + |⟨x, dx⟩|²/(1 − |x|²)² with Killing metric 8(m + 2)·g_ℍ𝔹, sectional
  curvature in [−4, −1] with −4 exactly on the planes span(v, vq) and −1 exactly on the planes
  span(v, w) with w ⊥ vℍ, and Ric = −4(m + 2)·g_ℍ𝔹: 6.2.

### From TauCetiRoadmap.K3Surfaces

- §2.1 and §5.2 (the K3 hyperkähler structure and its twistor sphere): Checks of 1.1 and 1.3.

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- §3.1 (the cone metric) and §3.5 (flat cones): the base C_β of the ALG ends (4.5) and the special
  Kähler cones (5.1).

## References

Locators refer to the arXiv versions listed, whose numbering is used; Hit92 is cited by section
and theorem. Five works (HKLR87, Sal82, Bes87, Nak99 and AH88) are cited by locator, their text
not consulted: each is cited for a result this roadmap does not state, or beside an open source
that gives the same statement (Hit92 §9.2 for the parallel condition of §6.1).

- S. Sun, R. Zhang, *Collapsing geometry of hyperkähler 4-manifolds and applications*, Acta Math.
  232 (2024); arXiv:2108.12991v2 (SZ24).
- G. Chen, J. Viaclovsky, R. Zhang, *Torelli-type theorems for gravitational instantons with
  quadratic volume growth*, Duke Math. J. 173 (2024); arXiv:2112.07504v2 (CVZ24).
- G. Chen, X. Chen, *Gravitational instantons with faster than quadratic curvature decay (I)*,
  Acta Math. 227 (2021); arXiv:1505.01790v2 (CC21).
- H.-J. Hein, *Gravitational instantons from rational elliptic surfaces*, J. Amer. Math. Soc. 25
  (2012); arXiv:1003.2646v3, titled there *Complete Calabi–Yau metrics from P²#9P̄²* (Hei12).
- H.-J. Hein, S. Sun, J. Viaclovsky, R. Zhang, *Nilpotent structures and collapsing Ricci-flat
  metrics on K3 surfaces*; arXiv:1807.09367v1 (HSVZ22).
- N. Hitchin, *Hyperkähler manifolds*, Séminaire Bourbaki exp. 748, Astérisque 206 (1992); Numdam
  (Hit92).
- D. Freed, *Special Kähler manifolds*, Comm. Math. Phys. 203 (1999); arXiv:hep-th/9712042v2
  (Fre99).
- T. Humbert, *Katok's entropy conjecture near real and complex hyperbolic metrics*, Duke Math. J.
  175 (2026); arXiv:2409.11197v3 (Hum26).
- G. Carron, *On the quasi-asymptotically locally Euclidean geometry of Nakajima's metric*,
  J. Inst. Math. Jussieu 10 (2011); arXiv:0811.3870v1, titled there *On the QALE geometry of
  Nakajima's metric* (Car11).
- H. Nakajima, K. Yoshioka, *Lectures on instanton counting*; arXiv:math/0311058v1 (NY03).
- C. Kottke, F. Rochon, *L²-cohomology of quasi-fibered boundary metrics*; arXiv:2103.16655v3
  (KR24).
- C. Kottke, M. Singer, *Partial compactification of monopoles and metric asymptotics*;
  arXiv:1512.02979v1 (KS15).
- N. Hitchin, A. Karlhede, U. Lindström, M. Roček, *Hyperkähler metrics and supersymmetry*, Comm.
  Math. Phys. 108 (1987) (HKLR87).
- S. Salamon, *Quaternionic Kähler manifolds*, Invent. Math. 67 (1982) (Sal82).
- A. Besse, *Einstein manifolds*, Springer (1987), Chapter 14 (Bes87).
- H. Nakajima, *Lectures on Hilbert schemes of points on surfaces*, Amer. Math. Soc. (1999),
  Chapter 2 (Nak99).
- M. Atiyah, N. Hitchin, *The geometry and dynamics of magnetic monopoles*, Princeton (1988)
  (AH88).
