# Roadmap: tangential bordism, geometric cycles and characteristic numbers

**Summary.** Two closed smooth manifolds are bordant when together they form the boundary of
a compact manifold, one of them with reversed orientation if they are oriented. If the
manifolds carry continuous maps to a space X, and boundaries may map into a subspace A, the
relation gives groups Ω_n(X,A) for every pair. This roadmap constructs these groups
geometrically, from actual manifolds, collars and bordisms, for unoriented, oriented and Spin
manifolds and more generally for any stable normal structure ξ. It compares them with the
corresponding Thom spectra and computes their classical invariants. Throughout, X is not
presumed a smooth manifold and maps to it are only continuous.

The first main result is that, with their geometric boundary maps, the groups Ω^ξ_n(X,A) form
an unreduced homology theory on CW pairs. The Pontryagin–Thom construction, which collapses the
complement of a tubular neighbourhood of an embedded manifold, gives natural isomorphisms
Ω^ξ_n(X,A) ≅ π_n(Mξ ∧ Σ∞(X/A)) on all CW pairs, where Mξ is the Thom spectrum of ξ.

At a point, the unoriented bordism ring ΩO_* is the polynomial ring
`F₂[x_d : d > 0, d ≠ 2^j − 1]`, with RP^d as generator in even degrees and an explicit
hypersurface in a product of two real projective spaces in odd degrees. Over a pair (X,A), an unoriented class is detected by its
Stiefel–Whitney numbers taken against cohomology classes of (X,A); in particular a closed
manifold whose Stiefel–Whitney numbers all vanish is a boundary. For oriented bordism the
roadmap carries out Wall's calculation: ΩSO_* has no odd torsion and no element of order four,
and its quotient by torsion is `ℤ[h_{4k}]`.

In low dimensions the roadmap proves the tables of ΩO_n, ΩSO_n and ΩSpin_n for n ≤ 4. For
instance, ΩSpin_2 ≅ ℤ/2 is detected by the Arf invariant of the quadratic form that a Spin
structure on a surface Σ induces on H_1(Σ;F₂). For n = 1 and n = 3 every closed smooth
n-manifold bounds a compact smooth (n+1)-manifold, and for 1 ≤ n ≤ 3 every closed oriented one
is an oriented boundary. Every oriented smooth three-manifold that is Hausdorff and second
countable, with boundary allowed and no compactness or connectedness assumed, has a smooth
positively oriented frame of its tangent bundle. The Atiyah–Bott–Shapiro map MSpin → ko to
connective real K-theory is an isomorphism on π_n for n < 8 and onto for n = 8.

Finally, the roadmap asks which homology classes come from manifolds. For every space X and
n ≤ 6, each class of H_n(X;ℤ) is f_*[M] for a closed oriented smooth n-manifold M and a
continuous f : M → X. In each degree one positive integer N, independent of X and of the class,
makes N times every class realizable. The range is sharp: a degree-seven class of L × L, for
the lens space L = S⁷/C₃, is not realized. With coefficients F₂ every class in every degree is
realized by a closed manifold, orientable or not. These three positive theorems also hold for
pairs (X,A) in degrees n ≥ 1, using compact manifolds whose boundary maps into A. The kernel of
the Atiyah–Bott–Shapiro map ΩSpin_n → KO_n is the image of a transfer that sends a Spin manifold
with a map to BPSp(3) to the total space of the induced bundle with fibre HP².

The roadmap builds on GeneralizedCohomology, which provides the Thom spectra and the
Atiyah–Bott–Shapiro orientation MSpin → KO. StringOrientation provides the Pontryagin–Thom
isomorphism on coefficient groups and the Cayley plane OP² with its group F₄.
BordismFormalGroups uses the Steenrod operations, the Adams towers and the unoriented
coefficients. PositiveScalarCurvature uses the transfer and the kernel theorem.

After the quadratic algebra of Layer 1, Layers 2 and 3 build the differential topology, the
bordisms and the homology theory, and Layer 4 the Steenrod operations and Adams towers. Layer 5
proves the Pontryagin–Thom comparison and Layer 6 computes the coefficient rings. Layers 7 and 8
treat the Atiyah–Bott–Shapiro comparison and low dimensions, Layer 9 the Cayley plane, and
Layer 10 realization and transfers. `Suggested.lean` states the realization, bounding and
parallelization theorems and two results of Layer 2; its docstring says what the library lacks
to state the other headlines.

## How to read the build

Layer 1 records the finite quadratic algebra consumed from GeometricTopology
Layer 4.3.1.
Layers 2–3 construct geometry,
witnesses and the homology theory; Layer 4 constructs ordinary operations and
Adams towers independently of bordism coefficients. Layer 5 proves the finite
and stable structured comparison, and Layer 6 computes O and SO coefficients.
Layers 7–8 give ABS and low geometric classifications. Layer 9 consumes
StringOrientation S1.5's Cayley plane and F₄ and adds explicit charts and
their comparison with S1.5's smooth structure, the Clifford module, the
transitivity of F₄ on Jordan frames, sign witnesses and the HP^k Pontryagin
classes, and Layer 10 proves realization and projective-transfer theorems. The parenthesized B labels are stable target
locators: each subsection's Needs line specifies the actual inputs, including
independent subtargets within its layer.

Within each B-labelled subsection, “item n” means Bk.n for that same k;
it does not mean the nth subsection of the enclosing layer.

## Conventions

O/SO/Spin mean stable unoriented, oriented and Spin structures, with explicit
finite-rank representatives and stabilization. A normal diagram ξ consists of
actual maps B_k→BO(k), pullbacks of the designated universal bundles,
stabilization isomorphisms over B_k→B_(k+1), and their unit/composition laws.
For sums/products specify the compatible block-sum and permutation maps of
G5's bundle-diagram interface. Do not replace these data by an uninterpreted
predicate saying that a manifold has a structure.

For a stable rank-zero tangent classifier θ, the normal class is its inverse
and the corresponding normalized Thom spectrum is M(−θ). Construct that
inverse and its tangent–normal bundle isomorphisms. A fixed-rank MTθ(d)=
Th(−γ_d) has a different degree shift and may have negative homotopy groups;
it is not silently substituted for connective classical bordism.

Use outward-normal-first boundary orientation, the convention of the pinned
`TauCeti.boundaryOrientation`. A positively oriented interval
has boundary [1]−[0]; use the interval-first positively oriented cylinder I×M and reverse it when fitting
the M⊔(−N) witness convention. An oriented bordism from M to N
has boundary M ⊔ (−N), with its actual identifying diffeomorphism and induced
Spin/normal data. All parameter maps to X are continuous. X is not presumed a
smooth manifold. Relative cycles have maps (M,∂M)→(X,A); relative bordisms
have an additional face mapping into A, collars along every face and compatible
corner intersections. Stabilizations, signs and face identifications are data
with proved comparison laws.

Geometric groups have degrees n≥0, extended by zero in negative degrees for
the connective classical diagrams. They are graded modules over coefficients.
External products land in Ω_(p+q)(X×Y), and a dimension-shifted transverse
intersection product requires a smooth manifold target without boundary
and its separate construction: any such target for O, an oriented one for
SO and a Spin one for Spin, since the intersection inherits its structure
from the pulled-back normal bundle of the target's diagonal. There is no ordinary covariant bordism ring on every space X.

## Layer 1: finite quadratic prerequisites

### 1.1 Arf interface for Spin surfaces (B3.2(a))

Consume GeometricTopology Layer 4.3.1's finite nonsingular-F₂ quadratic
Arf algebra on native quadratic forms, itemized in the exact supplier
contracts. Its symplectic-basis formula, basis
independence, isometry invariance, orthogonal-sum additivity, hyperbolic and
anisotropic plane classification, integer Gauss sum, q-zero counts and
q-zero Lagrangian criterion supply B3.2(b)–(c). The finite algebra precedes
Seifert surfaces and geometric bordism; this roadmap constructs the
Spin-surface quadratic refinement and the geometric surgery/filling
comparison, using SpinGeometry's circle lifts (G6 item 5) and surface lifts
(G4.3–G4.4).

**Checks.**

- The zero-dimensional refinement has Arf 0 and Gauss sum 1.
- The hyperbolic plane q(x,y)=xy has Arf 0 and a q-zero line.
- The anisotropic plane q(x,y)=x²+xy+y² has Arf 1 and no nonzero q-zero
  vector; the Lie-spin torus in B3.2(b) realizes this refinement.
- Two copies of the anisotropic plane have a q-zero diagonal subspace of
  dimension 2, as required by the surgery criterion in B3.2(c).

*Needs:* GeometricTopology Layer 4.3.1 (the finite quadratic Arf algebra).

### Examples

The zero, hyperbolic and anisotropic forms distinguish the imported algebra;
B3.2(b)–(c) construct its geometric Spin-surface realizations and fillings.

### Dependencies

GeometricTopology Layer 4.3.1; SpinGeometry
G4.3–G4.4 and G6 item 5 supply the Spin lifts for the geometric applications.

## Layer 2: cycles, structures and collared geometry

### 2.1 Relative differential topology (B1.6)

Own the differential-topology inputs of the geometric theory that the
suppliers do not state. Each is a smooth statement on Hausdorff manifolds
over finite-dimensional real models with corners in Mathlib's sense, with
the countability hypothesis it states. The statements whose routes run
through depth strata (Sard on sources with corners, the parametric and
relative transversality theorems, corner rounding) assume in addition that
the source is boundaryless, is modelled on the half-space, or carries
DifferentialGeometry 5.5b's smooth face structure: a model with corners in
Mathlib's sense need not have faces, since its range is only convex with
nonempty interior. The smoothing theorem assumes no face data. The orientation carrier (pinned `TauCeti.Manifold.Orientation`)
and its chart signs, the oriented-atlas
criterion and face-indexed corners are DifferentialGeometry 2.1, 2.2 and
5.5b; manifold Sard in equal dimensions is Tau Ceti's
`TauCeti.dense_isRegularValue`, in all dimensions for boundaryless sources
it is DifferentialGeometry 10.2's, and its extension to sources with
boundary and face-structured corners is a target of this item; collars, gluing along a piece of the boundary and handle attachment
are GeometricTopology Layer1; tubular neighbourhoods of embeddings between
manifolds on boundaryless models are Tau Ceti's
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` and smooth
proper exhaustion functions are `TauCeti.exists_contMDiffMap_isProperMap_nonneg`;
the CW structure on
`|K|` is Tau Ceti's `AbstractSimplicialComplex.realizationCWComplex` and the
existence of Whitehead's smooth triangulation is GeometricTopology Layer11.3.
This item owns the following.
- **Neat Euclidean embeddings.** Mathlib's
  `exists_embedding_euclidean_of_compact` gives, for a compact Hausdorff
  smooth manifold over any model with corners, a smooth closed embedding
  with injective derivative into some EuclideanSpace. For a compact
  manifold with collared boundary (GeometricTopology Layer1's collar)
  construct from it an embedding into a half-space R^(N−1)×[0,∞) that
  meets the boundary hyperplane exactly in ∂M, orthogonally along the
  collar, and that extends a prescribed neat embedding of ∂M after increasing the
  ambient dimension if necessary; give the
  relative version for bordisms with two end faces and a free face. Prove
  that any two such embeddings become isotopic rel boundary after a
  common stabilization. In a common Euclidean model use
  F_θ=(cosθ e₀,sinθ e₁), then apply inverse block rotation. At least one
  nonzero scalar coordinate factor preserves injectivity and the injective
  derivative; compactness gives an embedding. The endpoints are (e₀,0)
  and (e₁,0). Where e₀=e₁ on a prescribed collar the rotated map equals
  (e₀,0). Reparametrization gives a collared isotopy trace, and its
  derivative identifies the endpoint stabilized normal bundles. For neat
  embeddings keep the common nonnegative collar coordinate fixed and
  rotate only the remaining Euclidean coordinates.
- **Depth strata.** Let M be a smooth n-manifold, n≥1, over a
  finite-dimensional real model with corners I, carrying
  DifferentialGeometry 5.5b's smooth face structure. For 0≤k≤n its depth-k
  stratum is the subspace M_k of points x with `I.depth x = k`, for Tau
  Ceti's `ModelWithCorners.depth`; on each of 5.5b's quadrant charts q_U
  this is the number of vanishing coordinates of q_U(x), by
  `IsLocalDiffeomorphAt.depth_eq` and
  `ModelWithCorners.depthAt_modelWithCornersEuclideanQuadrant`, so it is
  5.5b's depth. 5.5b gives no manifold structure on M_k; construct it.
  Near x∈M_k, on the part of U where the coordinates positive at q_U(x)
  stay positive, M_k is the set where the k coordinates vanishing at q_U(x)
  vanish, an open subset of the relative interior of an (n−k)-dimensional
  coordinate face of the quadrant; deleting those k coordinates is a chart
  of M_k on `EuclideanSpace ℝ (Fin (n−k))`. Its transitions are
  restrictions of 5.5b's transition diffeomorphisms, which match the
  vanishing coordinates by 5.5b's germ bijection, and are smooth. Prove
  that these charts make M_k a boundaryless (n−k)-manifold whose topology
  is the subspace topology, Hausdorff and second countable, hence
  Lindelöf, as a subspace of M; that its inclusion into M is smooth with
  injective derivative, a coordinate insertion in these charts; that M_0
  is the interior of M, an open subset, by
  `ModelWithCorners.depth_eq_zero_iff`; and that the n+1 strata
  partition M.
- **Sard in unequal dimensions.** Let f:M→N be a smooth map from a
  Lindelöf (second-countable in particular) manifold M to a manifold N
  with corners, both over finite-dimensional real models, with no relation
  between the two dimensions. Its critical set is the set of points where
  `mfderiv` is not surjective (the negation of `TauCeti.IsRegularPoint`).
  For M without boundary over any model with corners the image of the
  critical set is `TauCeti.IsNullSet` in N by DifferentialGeometry 10.2's
  Sard theorem in all dimensions, consumed here. Prove the same conclusion,
  so that by `TauCeti.IsNullSet.dense_compl` the regular values of f are
  dense, for two further classes of source: M modelled on the Euclidean
  half-space of dimension n≥1 (`isNullSet_image_criticalPoints_halfSpace`),
  which with 10.2's boundaryless case is Lee, Theorem 6.10, p.129, for
  manifolds with or without boundary; and M carrying DifferentialGeometry
  5.5b's smooth face structure, quadrant and product corners included.
  10.2's route, the flat Morse–Sard theorem read in pairs of charts, does
  not reach these sources: the flat theorem asks for `ContDiffAt` at each
  point, and at a boundary point a chart representative is smooth only
  within the model range (f(t)=t on [0,∞) reads as t↦max(t,0) in the
  pinned chart, not differentiable at 0). Route, strata: a point of a
  stratum of M that is critical for f is critical for the restriction of f
  to that stratum, since the derivative of the restriction is `mfderiv`
  composed with the inclusion of the stratum's tangent space; so the
  critical values of f lie in the union of the critical values of the
  restrictions, each a smooth map from a boundaryless manifold that is
  Lindelöf (M is second countable, being Lindelöf with second-countable
  chart domains), whose critical values are null by DifferentialGeometry
  10.2, and there are finitely
  many strata. On the half-space model the strata are the interior, an
  open subset, and the boundary with the pinned charts
  `TauCeti.boundaryChartedSpace`, boundaryless by
  `TauCeti.isManifold_boundary`, whose inclusion is the smooth embedding
  `TauCeti.isSmoothEmbedding_subtypeVal_boundary`; on a face-structured M
  they are the depth strata M_k of the preceding bullet, built from
  DifferentialGeometry 5.5b's local quadrant data and the pinned depth. The face
  structure is a hypothesis of the corner statement: a model with corners
  in Mathlib's sense carries no face data and need not admit any. The
  closed round cone z≥√(x²+y²) in ℝ³ is the range of such a model, and no
  diffeomorphism carries a neighbourhood of its vertex onto an open subset
  of the quadrant model, since a diffeomorphism maps tangent cones linearly
  onto tangent cones and the cone's tangent cone at the vertex is round
  while every tangent cone of the quadrant is polyhedral.
  The pinned manifold theorems do not give this:
  `TauCeti.isNullSet_image_criticalPoints` and
  `TauCeti.dense_isRegularValue` require `finrank ℝ E = finrank ℝ E'`, and
  `ContMDiff.isMeagre_image_criticalPoints` concludes meagreness only.
- **Transversality.** For boundaryless sources, compact targets,
  parameters in an open subset of a finite-dimensional real vector space,
  smooth maps in the relative theorem and no control of the homotopy, the
  three theorems of this bullet are AlgebraicTopology 8.13's (parametric
  transversality, Lee, Theorem 6.35; smoothing into compact manifolds, Lee,
  Theorem 6.26; relative transversality, Lee, Theorem 6.36), consumed here
  for those cases. This item states the smoothing theorem for sources over
  any model with corners and the two transversality theorems, facewise,
  for sources that are boundaryless, modelled on the half-space, or carry
  DifferentialGeometry 5.5b's face structure, with the strata of the Sard
  bullet; the parametric theorem allows in addition a boundaryless
  parameter manifold S and a non-compact target N, the relative theorem a
  continuous map smooth near the fixed set, and both the smoothing and the
  relative theorem control the homotopy by a neighbourhood of the
  diagonal. It proves these general forms for every source class by the
  routes below; the Checks with S=N=ℝ² and S=N=ℝ are instances of the
  parametric theorem, not of 8.13's. From DifferentialGeometry 10.2's Sard theorem, applied
  on the depth strata as in the Sard bullet, prove the parametric transversality
  theorem: if M is such a source and is Lindelöf (second countable in
  particular), F:M×S→N is smooth, with S and N without
  boundary (S an open subset of a finite-dimensional real vector space in
  particular), and the restriction
  of F to (depth stratum)×S is transverse to a closed embedded
  submanifold Z⊂N for every stratum of M, the interior included, then the
  s∈S for which F(−,s) fails to be transverse to Z on some stratum form a
  `TauCeti.IsNullSet` in S, so the good parameters are dense. M is second
  countable, being Lindelöf with second-countable chart domains, and so is
  each stratum. For a stratum and the source S₀ of the preferred chart of
  S at a point, the bad parameters in S₀ are the critical values of the
  projection to S₀ of the embedded submanifold F⁻¹(Z)∩(stratum×S₀), a
  boundaryless second-countable manifold, null by DifferentialGeometry
  10.2's Sard theorem; `TauCeti.IsNullSet` is
  tested in the preferred chart at each point, so no countability
  hypothesis on S is needed. That
  projection has source dimension
  dim(stratum)+dim S−codim Z, equal to dim S only when
  dim(stratum)=codim Z, so the pinned equal-dimension
  `TauCeti.isNullSet_image_criticalPoints` does not apply to it; there are
  countably many strata (Lee, Theorem 6.35, pp.145–146, for the
  boundaryless theorem).
  Prove relative smoothing for a compact boundaryless Hausdorff target P:
  for a Hausdorff sigma-compact manifold M over any finite-dimensional
  real model with corners, with no face data assumed, a closed
  C⊆M, an open U⊇C, a continuous f:M→P smooth on U and a neighbourhood D
  of the diagonal of P, f is homotopic rel C to a smooth g by a homotopy F
  that stays in D: (F(t,x),f(x))∈D for every time t and every x∈M
  (`exists_contMDiff_homotopicRel`; Lee, Theorem 6.26, p.141, for sources
  with boundary; for boundaryless M and D=P×P this is AlgebraicTopology
  8.13's smoothing theorem, and the statement here differs from it in
  admitting corners and in the control D
  of the homotopy, which 8.13 does not state). Route: embed P in a Euclidean space V by
  `exists_embedding_euclidean_of_compact`, a smooth embedding e:P→V in the
  sense of `TauCeti.SmoothEmbedding`; the pinned
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` gives an
  open W⊇e(P) and a diffeomorphism Φ from the normal bundle of e onto W
  sending the zero section to e, and r=π∘Φ⁻¹, π the bundle projection, is a
  smooth submersive retraction r:W→P. That theorem asks for boundaryless
  models; when J has corners, first re-chart P on E': every point of P is
  an interior point, so by chart independence of interior points each
  extended chart of P lands in the interior of the range of J, an open
  subset of E', and these extended charts make P a smooth manifold on
  𝓘(ℝ,E') whose identity map to P is a diffeomorphism. Choose a constant
  ε>0 such that for every p∈P the ε-ball about e(p) lies in W and r maps
  it into {q | (q,p)∈D}: the pairs (v,p) with v∈W and (r(v),p)∈D form a
  neighbourhood of the compact set of pairs (e(p),p), since r∘e is the
  identity and D is a neighbourhood of the diagonal, so such an ε exists
  because P is compact. Mathlib's
  `Continuous.exists_contMDiff_approx_and_eqOn`, valid over any model with
  corners, gives a smooth g̃:M→V within ε of e∘f and equal to it on C; put
  g=r∘g̃, with homotopy t↦r((1−t)e(f)+tg̃) along the segments, which lie in
  those ε-balls, so the homotopy stays in D.
  Deduce relative transversality for such an M that is in addition
  boundaryless, modelled on the half-space, or face-structured as in the
  parametric theorem, the same P, C and U, a neighbourhood D of the
  diagonal of P and a closed embedded Z⊂P: a continuous f:M→P, smooth on
  U, whose restriction to every depth stratum is transverse to Z on U is
  homotopic rel C, by a homotopy that stays in D, to a smooth g transverse
  to Z on every depth stratum (for boundaryless M, smooth f and D=P×P this
  is AlgebraicTopology 8.13's relative transversality, which takes f
  smooth and states no control of the homotopy). First smooth f rel a
  closed neighbourhood of C inside U, by a homotopy that stays in a
  neighbourhood D₁ of the diagonal with D₁∘D₁⊆D, which exists because P is
  compact. With e:P→V, r:W→P as above, a radius δ>0, at most the ε that
  the smoothing route gives for D₁, so that the δ-neighbourhood of e(P)
  lies in W, the open δ-ball S⊂V and β=ψ² for a smooth cutoff ψ:M→[0,1]
  vanishing near C and equal to 1 off the interior of that neighbourhood, put
  F(x,s)=r(e(f(x))+β(x)s): where β(x)>0 every face restriction of F is a
  submersion in s, and where β(x)=0 the point x lies in U and dβ_x=0, so
  each slice has derivative df_x there; take g=F(−,s) for s outside the
  null set, with homotopy t↦F(−,ts), which stays in D₁, so that the two
  homotopies together stay in D. For a
  boundaryless Hausdorff second-countable target N that is not compact,
  and a compact source, apply both to the double P_N of a compact
  neighbourhood W_N of the image (constructed below), with c also a
  regular value of the exhaustion on Z so that Z∩W_N doubles to a closed
  embedded submanifold, and keep the homotopy inside the interior W° of
  W_N by taking D=(W°×W°)∪(P_N×(P_N∖f(M))), a neighbourhood of the
  diagonal because the compact image f(M) lies in W°.
  Apply this to the zero section of the finite smooth Grassmannian Thom
  spaces of B5.3. The homotopy fixes the prescribed face data on C at
  every time; any face required to stay fixed in its entirety is included
  in C and must already satisfy this facewise transversality condition.
  This relative facewise theorem extends Lee’s Theorem 6.36,
  pp.146–147, and AlgebraicTopology 8.13's relative transversality, to
  half-space and face-structured sources, to continuous f and to a
  homotopy controlled by D. Transverse preimages are neat submanifolds with normal
  bundle the pulled-back normal bundle of Z.
- **Corner rounding.** For manifolds with boundary M and N construct a
  smooth structure with boundary on M×N, and on a gluing along part of a
  boundary, by rounding the codimension-two corner in polar coordinates
  of a product collar; prove independence of the rounding up to
  diffeomorphism fixed away from a collar of the corner, its comparison
  with DifferentialGeometry 5.5b's faces, and compatibility with
  orientations, Spin and normal structures and maps to X.
- **Neighbourhoods and doubles.** For a compact subset K of a
  Hausdorff second-countable smooth manifold M without boundary,
  construct a compact smooth codimension-zero submanifold with boundary
  containing K in its interior: M is sigma-compact, being second countable
  and locally compact, so the pinned
  `TauCeti.exists_contMDiffMap_isProperMap_nonneg` gives a smooth proper
  exhaustion function f:M→ℝ; take a regular value c of f, dense by DifferentialGeometry 10.2's Sard theorem
  (boundaryless source of dimension dim M, target dimension 1), with c above the maximum
  of f on K, and use f⁻¹((−∞,c]). For a
  compact M with collared boundary construct its double as
  GeometricTopology Layer1's full-boundary gluing of M and its reversal
  along the collar, with the reflection, the inclusion of M and the
  restriction of tangent, orientation and Spin data.

Its API includes:

- Neat embeddings, transverse inverse images and relative approximations retain the prescribed faces and their normal bundles.
- Rounding is fixed off the corner collar; compact neighbourhoods and doubles restrict to the original tangent/Spin data.
- The depth strata of a face-structured n-manifold are boundaryless manifolds of dimensions n−k whose inclusions are injective immersions, they partition the manifold, and the depth-zero stratum is its interior.

**Checks.**

- On the quadrant [0,∞)², M_0 is the open quadrant, M_1 the two open half-axes {0}×(0,∞) and (0,∞)×{0}, a 1-manifold with two components, and M_2 the origin, a 0-manifold. Taking the closed facets {x₀=0} and {x₁=0} as strata would put the origin in both, where neither is boundaryless, and the boundary set M_1∪M_2, an L-shaped union, is not a manifold at the origin.
- On the cube [0,1]³ the strata M_0, M_1, M_2, M_3 have 1, 6, 12 and 8 components (open cube, open faces, open edges, vertices), of dimensions 3, 2, 1, 0; the dimension of M_k is n−k, not n−1 for every boundary stratum.
- On the half-space [0,∞)×ℝ, M_1 is the line {0}×ℝ and M_2 is empty.
- For f:[0,∞)→ℝ², t↦(t,0), every point is critical, the boundary point 0 included, and the image, a closed half-line, is null in ℝ²; the equal-dimension theorem does not apply to it. For the projection [0,∞)×ℝ→ℝ, (t,s)↦s, the derivative is (0 1) at every point, boundary points included, so there is no critical point, and the image ℝ is not null: the theorem bounds the critical values only.
- For M a point and f:M→ℝ² the critical set is M and its image is one point, null; this is the parametric theorem with S=N=ℝ², Z={0} and F(pt,s)=s, whose bad parameters are {0}, and no theorem assuming equal model dimensions applies to a map from a 0-manifold to ℝ².
- The Lindelöf hypothesis cannot be dropped: on M=ℝ²_δ×[0,∞), the plane with the discrete topology times the half-line, a half-space manifold that is not Lindelöf, the map f(c,t)=c into ℝ² has derivative 0 at every point, so every point is critical, and its critical values form all of ℝ², which is not null.
- The Lindelöf hypothesis of the parametric theorem cannot be dropped either: on M=ℝ_δ, the line with the discrete topology (a boundaryless 0-manifold that is not Lindelöf), with S=N=ℝ, Z={0} and F(m,s)=s−m, F is transverse to Z since ∂F/∂s=1, but each slice F(−,s) has derivative 0 and meets Z at m=s, so every s∈ℝ is a bad parameter and the bad set ℝ is not null. For M=ℤ with the same F, a countable 0-manifold, the bad set is ℤ, which is null.
- A manifold modelled on the closed round cone z≥√(x²+y²) in ℝ³ (a model with corners in Mathlib's sense, convex with nonempty interior) with a point at the vertex is a source of the smoothing theorem, whose route uses no strata, and admits no face structure, so it is outside the Sard and transversality statements for corner sources; the same three-manifold charted only on the interior of the cone is boundaryless and is covered by DifferentialGeometry 10.2's Sard theorem. The closed unit disc in ℝ², by contrast, admits half-plane charts at each boundary point, its boundary circle being smooth, so a manifold on it can be given that face structure.
- For the proper exhaustion f(x)=|x|² on ℝⁿ with n≥2 the critical set is {0}, the only critical value is 0, and every c>0 is regular with f⁻¹((−∞,c]) the closed ball; the one-dimensional target excludes the equal-dimension theorem when n≠1.
- On M=[0,∞) with f(t)=t² into ℝ the boundary point 0 is critical for f and for the restriction of f to the stratum {0}; with f(t)=t the boundary point is regular for f (derivative 1) but critical for that restriction, so the inclusion of the critical set of f into the union of the critical sets of the stratum restrictions holds, and its converse fails.
- The function t↦t has a regular zero with derivative 1; t↦t² at 0 has derivative 0 and is not a transverse model.
- On M=[0,1], C={0}, Z={0}⊂ℝ, f(t)=t has ambient derivative 1 but derivative of rank 0 on the fixed endpoint face: no homotopy rel C can make that face transverse. The map f(t)=1+t misses Z on that face and satisfies the fixed-face condition.
- With C=M a smooth f is returned unchanged. For M=P the unit circle in ℂ, with W=ℂ∖{0} and r(z)=z/|z|, smoothing the constant map gives a map of degree 0, never the identity; the approximation g̃ alone leaves the circle, which is why r is applied.
- For M=P the unit circle, C=∅, f the identity and D the pairs (p,q) with |p−q|<1, the smooth map g(z)=−z is homotopic to f by rotation, but |g(z)−z|=2 for every z, so no homotopy from f to g stays in D and g is not an admissible output; a statement without D would accept it. With D=P×P the theorem asserts only a homotopy rel C.
- On M=P=Circle with Z={1} and C=∅, the constant map at 1 is not transverse to Z, and for every parameter outside the null set the perturbed map misses 1, so its preimage is empty.
- The rounded quadrant has one smooth boundary arc; the corner point cannot be kept as a smooth boundary chart unchanged.
- The double of [0,1] is S¹; the double of the empty manifold is empty.
- For a compact interval K in ℝ an exhaustion sublevel with larger radius contains K in its interior; equality at the endpoint radius fails this interior condition.

*Needs:* Mathlib `exists_embedding_euclidean_of_compact` and `Continuous.exists_contMDiff_approx_and_eqOn`; Tau Ceti `TauCeti.IsNullSet`, `TauCeti.IsRegularPoint`, `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` and `TauCeti.exists_contMDiffMap_isProperMap_nonneg`, and for half-space sources `TauCeti.boundaryChartedSpace`, `TauCeti.isManifold_boundary` and `TauCeti.isSmoothEmbedding_subtypeVal_boundary`, and for the depth strata `ModelWithCorners.depth`, `ModelWithCorners.depth_eq_zero_iff`, `IsLocalDiffeomorphAt.depth_eq` and `ModelWithCorners.depthAt_modelWithCornersEuclideanQuadrant`; DifferentialGeometry §10.2's Sard theorem in all dimensions for boundaryless sources, DifferentialGeometry §5.5b's local quadrant data for the depth strata of face-structured corner sources, and DifferentialGeometry §5.5b for corner rounding; GeometricTopology §§1.1 and 1.3 (collars and gluing); AlgebraicTopology 8.13 for boundaryless sources.

### 2.2 Model transport and structures (B1.1)

Construct the model-transport adapter along the ordered continuous linear
equivalence E_p×E_q≃L[ℝ]E_(p+q), for E_n=EuclideanSpace ℝ (Fin n).
Transport charts and IsManifold/BoundarylessManifold, prove identity,
composition, associativity and block-permutation laws, and compare tangent,
orientation and Spin bundles under the same adapter. Closed sources use
the boundaryless E_n model; n-dimensional relative sources use the native
Euclidean half-space model of dimension n (n>0), and bordism witnesses
use `modelWithCornersEuclideanHalfSpace (n+1)`. Face-indexed corner
models come from DifferentialGeometry 5.5b's abstract boundary and B1.6's
corner rounding.
Dimension0 has empty boundary and no half-space-of-dimension0 model.
Construct O/SO/Spin cycles over X and compatible ξ-normal cycles. Reuse
native SingularManifold for closed sources, with T2 and second-countable
hypotheses. Give actual oriented frame reductions, Spin double-cover
lifts and normal classifier maps with bundle isomorphisms. Compare
finite representatives of stable structures, all higher stabilizations,
pullbacks, diffeomorphisms and changes of classifier lift by homotopy.
Use `TauCeti.Manifold.Orientation`, the carrier DifferentialGeometry 2.1
specifies and the pin declares, as the single
manifold-orientation carrier, read pointwise through native
`Orientation ℝ (TangentSpace I x) (Fin n)` for the actual dimension-n
model I of the cycle or witness. This is the positive-scalar ray of a
nonzero alternating top form, used as the pointwise datum. Reuse
its locally compatible tangent-chart sections and AlgebraicTopology 6.3's
comparison with the integral homological orientation system, whose point
generator is the signed image of the ordered-simplex class in a chart and
from which the fundamental classes used in B2.4 are built; construct the
adapters to these cycle and witness records. Compare that point generator
with the pinned `TauCeti.localOrientationOfManifoldOrientation` on
boundaryless manifolds modelled on a real inner-product space of dimension
m≥1: prove that the two differ by a sign u_m∈{±1} depending only on m (both
are carried along translations and orientation-preserving linear isometries
of the model, and both change sign under reversal), and compute u_m in every
dimension m≥1. Through the reduced connecting map and radial projection to
S^(m−1) the computation compares the boundary of AlgebraicTopology 6.3's
ordered simplex, its outward-first sphere class, with the pinned
`TauCeti.reducedSingularHomologySphereIso` of the standard basis, using
AlgebraicTopology 6.3's comparison units between its outward-first sphere
classes and the pin's native sphere generators. In dimension one u₁=−1:
on ℝ at 0 the pinned generator has connecting-map image [−1]−[1], while
AlgebraicTopology 6.3's segment [−1,1] has [1]−[−1]. So u_m times the pinned
generators is AlgebraicTopology 6.3's point generator, and cycles and
witnesses are oriented by the latter. For n>0 prove equivalence with the chosen
oriented orthonormal frame/SO reductions; the comparisons retain the
actual orientation, rather than only existence of a reduction.
Compare with refinements of native
`TauCeti.orientationPreservingGroupoid` only for the boundaryless model
in every dimension n≥1, where DifferentialGeometry 2.2's oriented-atlas
criterion is consumed, and for half-space and corner models of
dimension at least2, where this roadmap proves it: composing a boundary chart with a reflection
of a tangential coordinate (in a corner chart, a swap of two coordinates)
makes it positive. In model dimension1 with boundary the comparison
fails for the compact witnesses that occur: [0,1] has no such atlas,
since a half-line chart at 0 is increasing and one at 1 is
decreasing, so some transition has negative derivative, although [0,1]
is oriented. The library agrees: `TauCeti.orientable_closedBall` orients
the closed ball of every dimension n≥1 (`NeZero n`), dimension one
included, in the sense of `TauCeti.Orientable`, whose chart signs absorb
negative transition Jacobians; the
restriction to dimension at least2 belongs to this roadmap's
oriented-atlas comparison, not to the library. There, and so for every bordism witness of a
zero-dimensional cycle and every one-dimensional relative source,
compare only through DifferentialGeometry 2.1's chart signs and the
frame and determinant descriptions. Reversal, derivative pullback, the
ordered product and the outward-first boundary orientation on this datum
are the pinned `TauCeti.Manifold.Orientation.neg`,
`TauCeti.Manifold.Orientation.pullback`, `TauCeti.Manifold.Orientation.prod`
and `TauCeti.boundaryOrientation` (From Tau Ceti). The last orients the
boundary of every cycle or witness modelled on a half-space, so the end
faces of an absolute bordism witness and the boundary of a relative cycle
need no construction here; and the pinned
`TauCeti.IsOrientedAtlas.orientation` passes from an oriented atlas to an
orientation. For a witness with corners, the outward-first orientation of
the sheets of its abstract boundary, the opposite orientations of the two
lifts at a codimension-two corner and the product boundary sign are
DifferentialGeometry 5.5b's; identify the free and end faces of the
witness records with unions of those sheets, and their orientations with
those of M, −N and the free face. Prove that the frame, local-homology
(AlgebraicTopology 6.3's point generator) and determinant descriptions
agree in every dimension, and that every orientation of a manifold with a
half-space or corner model of dimension at least2 comes from an oriented
atlas (for boundaryless models of dimension n≥1 this is DifferentialGeometry
2.2's criterion).
In dimension0 explicitly retain a sign σ(x)∈{+1,−1} at each point:
it selects the positive or negative ray of the scalar-valued empty
alternating form. Reuse native `Orientation.eq_or_eq_neg_of_isEmpty`;
every empty basis gives the positive ray, while the negative ray is a
separate orientation. Native `Orientation.map_of_isEmpty` fixes both
rays under every zero-dimensional linear automorphism. Thus a bare
rank0 atlas or SO(0) frame reduction does not replace this sign datum.
Identify this same σ with SpinGeometry G5.0's rank0 orientation sign
and signed real grading τ_σ=σ Id: the positive real point-line is even,
the negative point-line odd. Prove the comparison through positive-rank
stabilized oriented/Spin tangent data, with the specified trivial-line
orientation and coherent stabilization maps. Keep σ separate from the
geometric μ2 Spin-lift datum; native algebraic Spin(0) is the trivial
unit branch, and the μ2 branch has its own cofinal comparison.
Reversal changes σ, ordered products multiply point signs, and the
fundamental 0-class is the sum of σ(x)[x]. For the positively oriented
interval the outward-first rule gives ∂[0,1]=[1]−[0], the endpoint rays
that `TauCeti.orientationAt_boundaryOrientation_interval_left` and
`TauCeti.orientationAt_boundaryOrientation_interval_right` compute for
`TauCeti.Manifold.Orientation.interval`, with the same signs after Spin
forgetting. The degree-zero coefficient groups are
computed in B2.4, after the quotient exists.
Empty manifolds, disconnected zero-manifolds and products with points
retain these data and laws. The pinned `TauCeti.Manifold.Orientation`,
the carrier of DifferentialGeometry 2.1, is the only manifold-orientation
carrier used, and no one-line native theorem is restated.

Its API includes:

- Identity transport preserves the source and parameter map; composition and block sums preserve the same bundle identifications.
- Orientation reversal, ordered products and stabilization preserve their specified Spin/frame comparisons.

**Checks.**

- At dimension 0 the two point rays give signed counts +1 and −1 although their empty bases coincide.
- The positive interval has endpoint signs (−1,+1), with total 0; two positive signs would violate the boundary rule.
- Swapping two oriented one-dimensional factors has determinant −1; swapping a zero-dimensional factor has determinant +1.
- On the interval-first cylinder I×[0,1] with orientation (e_t,e_s), the outward-first faces are [0,1] with direction +e_s at t=1 (det(e_t,e_s)=+1) and −e_s at t=0 (det(−e_t,−e_s)=+1), and on the free face +e_t at s=0 (det(−e_s,e_t)=+1) and −e_t at s=1, which is minus the product orientation of I×∂[0,1]=I×([1]−[0]), the sign (−1)^(dim I) of DifferentialGeometry 5.5b's product rule. Reversing the cylinder puts +[0,1] at t=0 and −[0,1] at t=1, the M⊔(−N) convention with M=N=[0,1]; inward-first faces would give the opposite end signs.
- On ℝ with its increasing orientation, the pin's oriented-chart generator at 0 has reduced connecting-map image [−1]−[1] (the zero-sphere generator [−b₀]−[b₀] with b₀=1), while AlgebraicTopology 6.3's segment [−1,1] has [1]−[−1], so u₁=−1; identifying the two generators without u₁ would reverse the fundamental class of every oriented 1-manifold and give the positive interval the boundary [0]−[1], against the outward-first rule.

*Needs:* Tau Ceti `TauCeti.Manifold.Orientation`, `TauCeti.Manifold.Orientation.neg`, `TauCeti.Manifold.Orientation.pullback`, `TauCeti.Manifold.Orientation.prod`, `TauCeti.boundaryOrientation`, `TauCeti.Manifold.Orientation.interval`, `TauCeti.IsOrientedAtlas.orientation`, `TauCeti.orientable_closedBall`, `TauCeti.localOrientationOfManifoldOrientation` and `TauCeti.reducedSingularHomologySphereIso`; B1.6 corner models; DifferentialGeometry §§2.1–2.2 and 5.5b; AlgebraicTopology 6.3; SpinGeometry Layer 4–§5.0; GeneralizedCohomology Layer 5 bundle diagrams.

### 2.3 Quotient and bundle adapters (B1.5)

Supply the example/witness geometry before its bordism applications:
smooth free finite-action quotients from SmoothBundlesConnections B1.4's free proper principal
quotient (finite discrete groups are zero-dimensional Lie groups), including
their chart/covering/compactness and tangent-bundle comparisons; smooth
mapping tori from GeometricTopology Layer1's collared full-boundary gluing,
with explicit monodromy and
boundary identifications; unit disk/sphere bundles as smooth manifolds with
boundary using their fibre half-space charts, radial collars and native
vector-bundle transition maps. Compare all these chosen carriers with the
literal quotient/total-space sets and their topology. Consume Whitehead's
smooth triangulation of every smooth manifold without boundary
(GeometricTopology Layer11.3, on the pinned carrier `TauCeti.IsSmoothTriangulation`)
and the CW structure on the realization of a finite simplicial complex
(Tau Ceti `AbstractSimplicialComplex.realizationCWComplex`). Own here the relative
refinement in which a collared boundary, or a chosen
union of faces, is a subcomplex: for every compact smooth manifold N with
boundary there are a finite simplicial complex K, a subcomplex L and a
homeomorphism h:|K|→N that restricts to a smooth embedding with injective
derivative on each closed simplex and carries |L| onto ∂N, and every such
triangulation of ∂N extends to one of N (Munkres, Theorem 10.6, p.104).
For a compact manifold with corners carrying DifferentialGeometry 5.5b's
face structure the same holds with a chosen union of faces in place of ∂N. Triangulate the boundary first and extend over the
collar by the product subdivision, or triangulate the double of B1.6
compatibly with its reflection. CalibratedGeometry 2.4 consumes this
theorem. This gives native finite CW pairs
for compact sources/witnesses; it precedes B2 weak-pair invariance and B5
lifting, independently of the bordism coefficients.

Its API includes:

- Imported quotient projections identify descended tangent data and preserve the cycle parameter map.
- Mapping tori retain monodromy; disc and sphere bundles retain their radial collar and boundary structure.
- Relative triangulation identifies the designated faces with a subcomplex and preserves the resulting pair maps.

**Checks.**

- Translation of ℤ on ℝ gives ℝ/ℤ=S¹ and a principal ℤ projection; the irrational ℝ-flow on T² is not proper and does not give a Hausdorff quotient.
- The free circle action on S³ gives CP¹ and the Hopf principal projection, whose fibre is S¹ rather than a discrete covering fibre.
- The identity mapping torus of S¹ is T²; a reflection gives the nonorientable Klein bottle.
- The trivial real line disc bundle over a point is [−1,1] with two boundary points; its rank-zero disc is a point with empty sphere boundary.
- The interval has two vertex cells and one edge, with its boundary the two-vertex subcomplex.

*Needs:* B1.6; SmoothBundlesConnections B1.4; GeometricTopology §§1.1, 1.3 and 11.3; Tau Ceti `AbstractSimplicialComplex.realizationCWComplex` and `TauCeti.IsSmoothTriangulation`; CharacteristicClasses C1 bundle carriers.

### 2.4 Collared witnesses (B1.2)

Construct compact smooth collared bordism witnesses with continuous
parameter maps and actual structured boundary diffeomorphisms. Construct
cylinders, reversed witnesses, disjoint union and gluing. Use collars to
arrange constant parameter maps on the gluing collar, prove collar-choice
independence, and round product/gluing corners relative to fixed faces.
Prove that stabilized bundle structures glue and the induced boundary
structures have the stated signs. Prove reflexivity, symmetry and
transitivity by these witnesses, including their relative versions.

The ordinary oriented witnesses and collar gluing are Milnor–Stasheff,
Chapter 17, Theorem 17.1 and Lemma 17.2, pp.206–207; parameter maps occur in
Miller, Chapter 1, §1, Definitions 1.1–1.2, pp.1–2, and stable structure
lifts in Chapter 2, §1, Definitions 1.1 and 1.3, pp.39–41. The simultaneous
relative-face, structure-gluing and rounding comparisons here extend those
constructions using B1.1, B1.5 and B1.6, with the boundary data retained.

Its API includes:

- The cylinder is a reflexivity witness, reversal swaps its ends, and collar gluing composes witnesses.
- Disjoint union and rounding respect maps to X and boundary structure identifications.

**Checks.**

- The empty witness has empty boundary and zero signed count.
- Gluing two positive intervals at their matched endpoints leaves one negative and one positive endpoint, total 0.
- An interval with constant parameter x witnesses cancellation at x; it cannot cancel points in two different components of X.

*Needs:* B1.1, B1.5–B1.6; GeometricTopology §§1.1 and 1.3 (collars and collared gluing).

### 2.5 Relative cycles (B1.3)

Construct relative cycles and bordisms on pairs and triples; a free boundary
face maps into A. Keep face intersections and map restrictions in the
witness. Prove invariance under changing a relative representative by an
allowed collar homotopy, and compatibility of structure forgetting with
every witness operation. Give O/SO/Spin/complex/quaternionic normal
forgetting maps through the fixed G5 coordinate and orientation adapters.

Its API includes:

- Face restrictions commute at corners, and forgetting structure commutes with every face map.
- Collar homotopies fix boundary values and give equivalent relative representatives.

**Checks.**

- For A empty there is no free face, recovering the absolute cycles.
- For ([0,1],{0,1}), the relative interval has boundary [1]−[0], not zero in H₀({0,1}).
- For X=A every relative class becomes zero; forgetting the free face would leave an incorrect absolute class.

*Needs:* B1.1–B1.2; DifferentialGeometry §5.5b; GeneralizedCohomology Layer 5 structure maps.

### 2.6 Small representatives (B1.4)

Prove a small-representative theorem before defining a small quotient:
compact smooth cycles admit embeddings in some finite Euclidean space,
with codes for closed embedded representatives, finite atlases and
parameter maps in explicitly bounded universes. Construct equivalences
with the native bundled carrier and prove universe-lift comparisons.
Quotienting all Type-u manifolds does not itself produce a Type-u group.

Its API includes:

- Embedded codes represent every compact cycle and witness, and equivalence of codes preserves the parameter map.
- Changing universe transports quotient classes through mutually inverse maps.

**Checks.**

- A point embeds in ℝ⁰ and has one image point; the empty manifold gives the empty code.
- Two distinct points require an injective embedding in a larger ambient space; ℝ⁰ cannot encode them as two distinct image points.
- Two points mapped to different components retain two parameter values even if their tangent data agree.

*Needs:* B1.1–B1.3; Mathlib `exists_embedding_euclidean_of_compact`; B1.5 finite triangulations.

### 2.7 Quartic and elliptic filling examples (B1.7)

Construct the Fermat quartic as the projective zero locus Σ z_i⁴=0
in CP³, using AffineMorseLefschetz A0's projective zero-locus carrier and
ComplexKahlerGeometry K7.1's atlas. The derivatives 4z_i³ cannot all vanish
at a projective point, so its tangent-normal sequence has normal line 𝒪(4).
Use AffineMorseLefschetz A5 and A6's Veronese comparison to prove simple
connectivity. The adjunction trivialization of the canonical line gives the
Spin lift. Prove c₁=0, c₂=6h², ⟨h²,[K3]⟩=4, p₁=−12h²,
χ=24 and signature −16, independently of any bordism table
(Milnor–Stasheff, Problem 16-D, p.203; IndexTheory I7.2).

Construct the rational elliptic surface E(1) by blowing up the nine transverse
base points of a generic pencil of plane cubics. Use the local incidence
blowup charts (the tautological line over CP¹ glued to the punctured plane),
with exceptional normal line 𝒪(−1), and prove the oriented comparison
E(1)≃CP²#9(−CP²). Prove existence of the required pencil by transverse
intersection in the finite-dimensional cubic parameter space; the base
points come from the intersection of two cubics, rather than from nine
arbitrary points. Construct the smooth fibration away from its nodal values,
the regular torus fibre F, its trivial oriented normal bundle, and sections.
Use the local complex node uv=t, with its annular fibre and positive Dehn
twist, to compare the marked vanishing cycles with the two generators of H₁(F).
Prove the fibre class is 3H−ΣE_i and is characteristic, F²=0, χ(E(1))=12
and signature −8 (Gompf–Stipsicz, §§3.1 and 8.3).

Remove an open normal disc bundle of a regular fibre. On this compact
complement construct the Spin structure from the canonical bundle
trivialization away from the fibre, retaining the meromorphic two-form
and the actual boundary map ∂(E(1) minus F)→T²×S¹. Prove that its
restriction is the Lie Spin structure on all three circle factors by
comparing these frames and the outward normal; vanishing of w₂ alone
does not specify this boundary lift. Prove simple connectivity using the
marked vanishing cycles and the section, and signature −8 by the
relative intersection form. The induced stable framing is not asserted
to be the product Lie framing. These constructions supply the K3 and
Lie-spin T³ filling used by B3, including the actual boundary data.

Their API includes:

- Projective coordinate changes and the tangent-normal sequence preserve
  the chosen quartic carrier, complex orientation and canonical-line Spin lift.
- Blowup charts, exceptional classes and the regular-fibre tube identify
  the complement's boundary and restriction of its Spin structure.
- Reversing orientation negates signature; changing a tube through an isotopy
  transports its boundary identification and Spin lift.

**Checks.**

- On the Fermat quartic, vanishing of all four derivatives forces z₀=z₁=z₂=z₃=0, which is not a projective point; the affine cone does have this singular vertex.
- A degree-one plane in CP³ has c₁=3h, whereas the quartic has c₁=(4−4)h=0; the Spin argument uses the latter equality.
- For the quartic, c₂[M]=6·4=24 and p₁[M]=−12·4=−48, hence
  signature −48/3=−16 and Â=48/24=2. Its orientation reversal gives +16 and −2.
- Each blowup has exceptional square −1, so nine blowups give the intersection matrix diag(1,−1,…,−1); replacing these by trivial disc bundles would give nine zero squares and the wrong signature.
- For E(1), (3H−ΣE_i)²=9−9=0, χ=3+9=12 and signature=1−9=−8;
  deleting F×D² changes neither Euler characteristic nor signature.
- On the specified boundary, the three circle restrictions are nonbounding,
  giving (1,1,1) in the bounding/nonbounding convention. A meridian bounding
  a Spin disc would give (1,1,0) and would not identify the Lie Spin filling.

*Needs:* B1.5–B1.6; Mathlib `sigPos` and `sigNeg` for the signature of the relative intersection form; AffineMorseLefschetz A0, A5–A6; ComplexKahlerGeometry K7.1; CharacteristicClasses C3; SpinGeometry Layer 4; IndexTheory I7.2.

### Examples

Signed points, collared intervals, the Hopf quotient, the Fermat quartic and the marked E(1) complement fix the geometric conventions.

### Dependencies

DifferentialGeometry §§2.1–2.2, 5.5b and 10.2; Tau Ceti `TauCeti.IsNullSet`, the depth `ModelWithCorners.depth` and the orientation carrier `TauCeti.Manifold.Orientation` with its pinned reversal, pullback, product and boundary orientation, the CW structure `AbstractSimplicialComplex.realizationCWComplex`, the carrier `TauCeti.IsSmoothTriangulation`, the tube theorem `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` and the exhaustion function `TauCeti.exists_contMDiffMap_isProperMap_nonneg`; AlgebraicTopology 6.3 and 8.13; GeometricTopology Layers 1 and 11.3; SmoothBundlesConnections B1.4; SpinGeometry G4; AffineMorseLefschetz A0, A5–A6; ComplexKahlerGeometry K7.1.

## Layer 3: geometric bordism as a homology theory

### 3.1 Bordism quotient (B2.1)

Define the actual witness Setoid and its quotient using B1's small
representatives. Construct zero, addition and inverses by geometric
witnesses: unoriented inverse is the same cycle; oriented/Spin inverse
reverses the chosen orientation/structure. Prove all abelian group laws,
pushforward identity/composition and homotopy invariance. Prove 2ΩO=0
by a cylinder with its structured boundary identification.

Its API includes:

- The geometric operations descend to an abelian group and continuous maps induce functorial homomorphisms.
- Homotopic maps induce the same homomorphism, and twice any unoriented class is zero.

**Checks.**

- The empty cycle gives 0 and disjoint union with it preserves a point class.
- In SO, (+pt)+(−pt)=0; (+pt)+(+pt) has signed count 2 and is nonzero.
- In O, two points bound an interval and 1+1=0 in F₂.

The classical coefficient relation is the cobordism relation of Milnor–Stasheff, Chapter 17, Lemma 17.2; the parameter and pair versions are constructed here from B1.

*Needs:* B1.1–B1.4 witnesses and small representatives.

### 3.2 Products and coefficient action (B2.2)

Construct external products, coefficient action, the point unit and all
graded associativity/symmetry laws (native SingularManifold.prod supplies
the point case; construct parameter maps to X×Y on that product source),
with product tangent/normal models
and corner-rounding witnesses. In SO/Spin the interchange sign is
(−1)^(pq); retain the actual orientation and Spin permutation lifts.
For n≥1 and chosen image-point paths in X construct the connected-sum
trace over X: make each selected source-ball map constant by a supported
homotopy and map the connecting handle along that path. Prove connected
sum is bordant to disjoint union, with chosen structure gluings. Without
such a path, apply the statement only within a path component of X. For disconnected
cycles sum over components; do not introduce an unsupported dimension0
connected-sum operation.

For external products over spaces use Miller, Chapter 1, §1, p.2;
for the oriented coefficient product and its interchange sign use
Milnor–Stasheff, Chapter 17, pp.207–208. The relative structured products and
connected-sum comparison here are additional geometric constructions:
the latter attaches a single one-handle between the chosen balls on the
outgoing boundary of the disjoint cylinders, using the selected path in X.

Its API includes:

- External products are associative and unital over a point, with the stated interchange sign.
- Connected-sum traces preserve parameter maps when their chosen image points are joined by a path.

**Checks.**

- Positive point times negative point has sign −1; positive point is the multiplicative unit.
- Two one-dimensional SO factors interchange with sign −1=(-1)¹; two even-dimensional factors have sign +1.
- For two isolated target points x,y, the classes (1,0),(0,1) cannot be joined by a connected-sum trace over that target.

*Needs:* B2.1; B1.1 model/structure transport and B1.6 rounding; GeometricTopology Layer 1 handles.

### 3.3 Boundary and homology theory (B2.3)

Construct boundary Ω_n(X,A)→Ω_(n−1)(A), pair/triple long exact
sequences, excision and Mayer–Vietoris with their actual witness maps.
Use smooth separating hypersurfaces and collars for geometric excision
and prove naturality and connecting-map signs. Prove arbitrary disjoint
unions and filtered CW continuity from compact source support. For
arbitrary spaces/pairs compare with singular CW approximations and the
homotopy-cofiber pair convention; identify when literal subset relative
groups agree, rather than assuming every A→X is a cofibration.

Its API includes:

- Boundary is natural for pair maps and is the connecting homomorphism in the pair and triple sequences.
- Excision, disjoint unions and filtered CW continuity preserve the actual representative comparisons.

**Checks.**

- An interval over its endpoint pair maps to (−1,1), whose image under the sum map to ℤ is 0.
- For (X,X), every relative group is 0; for (X,empty), it is the absolute group.
- A finite collection of points in an infinite discrete space has finitely supported coordinates, not an arbitrary infinite product element.

That bordism of maps from closed manifolds, with any stable tangential structure, is a generalized homology theory is Freed, *Bordism: Old and New*, Lecture 12, p.103; for unoriented bordism it is Miller, Chapter 1, §4, Theorem 4.2 with the remark after it, p.10, deduced there through the Thom spectrum MO, a route not used here. The pair and arbitrary-CW extension is constructed here from the collar and finite-support arguments of B1; it is not asserted to be the coefficient theorem of Thom IV.8.

*Needs:* B2.1; B1.3 relative faces, B1.5 finite support and B1.6 separating hypersurfaces; AlgebraicTopology Layers 2–3 and AlgebraicTopology §§4.5 and 4.10 (cofibrations, homotopy cofibres and CW approximation).

### 3.4 Orientation maps (B2.4)

Construct the fundamental-class orientation maps ΩSO_n(X,A)→H_n(X,A;Z)
and ΩO_n(X,A)→H_n(X,A;F2) by f_*[M,∂M]. Prove witness invariance from
AlgebraicTopology's relative fundamental class: for a compact oriented
witness W the boundary map sends [W,∂W] to [∂W], whose image in H_(n−1)
of W vanishes by exactness (Miller, Chapter 1, §1, pp.1–2, for the
witness argument and both orientation maps). Prove naturality, products and exact
sequences; the comparison with G5's spectral Thom-orientation maps is
B5.5. Spin maps factor through SO. In degree0 at a point these maps are
the signed count ΩSO_0→Z and the mod2 count ΩO_0→F2: witness invariance
at n=1 says the signed boundary count of every compact oriented
1-manifold is zero (and its unoriented boundary count even), which is
the relative fundamental class statement above, so no classification of
compact 1-manifolds is used. Prove them isomorphisms (Milnor–Stasheff,
§17.2, p.209 of the TeXromancers edition, for ΩSO_0≅Z by the signed
count): k·(+pt) is a right inverse, and a zero-manifold of signed count zero bounds disjoint
arcs pairing its positive and negative points (in O, pairing any two
points). Then +pt is the unit, ΩSpin_0→ΩSO_0 is an isomorphism through
B1.1's point signs, and forgetting to O sends the signed count to its
mod2 class. On a smooth target N without boundary construct transverse
intersection with dimension shift p+q−dim N, for O on every such N with
mod2 duality, for SO on oriented N and for Spin on Spin N, and prove its
comparison with ordinary cup/intersection under Poincaré–Lefschetz
duality, with all compact-support/relative hypotheses. The O case on
RP2 is a Check: two lines meet transversely in one point, so
[RP1]·[RP1]=[pt]≠0 in ΩO_0=F2, although RP2 is not orientable.

Its API includes:

- Fundamental classes descend through witnesses and commute with products and boundary.
- The degree-zero point orientation is signed count for SO/Spin and its reduction modulo two for O.

**Checks.**

- Positive and negative points map to +1 and −1; both forget to 1 in F₂.
- Points over x and y map to (1,0) and (0,1) in H₀({x,y};ℤ), and the constant target map sends both to 1.
- Two projective lines in RP² intersect in one point, giving 1 in F₂ despite nonorientability of RP².

*Needs:* B2.1–B2.3; AlgebraicTopology Layer 6 relative fundamental classes and duality; B1.6 transverse representatives.

### Examples

Points in distinct target components and the relative interval test parameter dependence and the connecting map.

### Dependencies

Layer 2; AlgebraicTopology Layers 2–6; GeneralizedCohomology G1.1.

## Layer 4: ordinary operations and Adams towers

### 4.1 Higher diagonals and squares (B4.1)

Construct the integral higher diagonals on AT's designated normalized
singular/simplicial Z chains using the actual free periodic Z[C2]
resolution, with natural degree-i maps D_i, graded tensor flip T and
D0 equal to AT's Alexander–Whitney diagonal. Pin the signed equation
`dD_i−(−1)^i D_i d=(1+(−1)^i T)D_(i−1)` for i≥1;
in particular `dD1+D1d=AW−T AW`. Prove unit/normalization,
relative-chain compatibility, acyclic-model construction and coherent
natural comparison of choices. Define the signed integral cup_i by
unsigned evaluation `(a⊗b)(x⊗y)=a(x)b(y)` on these same
diagonals, with AT's cochain differential δφ=φ∘∂ and cup0 equal
to AT's cup. Prove coefficient reduction to the F2 cup_i below. For degree2 integral c pin the identity
`δ(c cup1 δc)=c cup δc−δc cup c−δc cup1 δc`.
FourManifolds owns the resulting Z4 Pontryagin square, using
`c cup c+c cup1 δc`; its higher diagonals are supplied here.
Over F2 the equation is `dD_i+D_i d=D_(i−1)+T D_(i−1)`.
Prove unit/normalization and relative compatibility on the designated
normalized singular/simplicial cochains. Supply coherent higher symmetric-group diagonals needed
for Cartan and Adem; binary diagonal homotopies alone are insufficient.
Define Sq^k[c]=[c cup_(n−k)c], and prove well-definedness, naturality,
Sq0=id, instability, top square, addition, Cartan, Adem, suspension
stability and Sq1=Bockstein. Include all CW sets and relative groups.
Items1–2 precede Wu/MO/bordism consequences and depend only on AT/G
and graded algebra. Item3's Thom formula Sq(U_ξ)=w(ξ)U_ξ for real vector
bundles is owned here and uses no topological-manifold input; a
comparison of Stiefel–Whitney classes defined by the Thom identity on
TOP bundles with CC's linear classes along BO→BTOP restricts to this
formula on vector bundles and consumes item3 as well as items1–2. Smooth
Wu/Thom-number consequences here do not consume any TOP
tangent-microbundle comparison.

The higher-diagonal and square API includes:

- Integral diagonals satisfy the signed chain homotopy equation, and reduction modulo two removes its signs.
- Cup₀ is the ordinary cup product, and the induced squares are stable natural operations on absolute and relative cohomology.

**Checks.**

- On the positive edge [0,1], AW has terms [0]⊗[0,1]+[0,1]⊗[1]; AW−T AW is the boundary of −[0,1]⊗[0,1].
- For a degree-one generator a of H*(RP∞;F₂), Sq¹a=a² and Sq²a=0; replacing the instability bound by strict inequality would erase the top square.
- On a², Cartan gives Sq¹(a²)=2a³=0 and Sq²(a²)=a⁴. On the unit, Sq⁰1=1 and Sqⁱ1=0 for i>0.

For the properties of the ordinary squares use Hatcher, *Algebraic
Topology*, §4.L: naturality, additivity, Cartan, suspension stability, the
top square with instability, Sq⁰=id and Sq¹ the Bockstein of
0→ℤ/2→ℤ/4→ℤ/2→0 are its properties (1)–(7), p.489, proved in Theorem 4L.12,
p.504, and the Adem relations are stated on p.496 and proved in Theorem
4L.13, p.506. For the F₂ cup-i equation and the formula
Sq^k[c]=[c cup_(n−k)c] use Medina-Mardones, *New formulas for cup-i products
and fast computation of Steenrod squares*, Definition 1 with equation (5),
p.6, and Definition 2, p.7 (arXiv v3), which define the squares from any
cup-i construction on ordered simplicial chains. For the Thom identity use
Milnor–Stasheff, Chapter 8, pp.100–101 of the edition in the References,
where w_i is defined by Sq^i of the Thom class and §8.1 verifies the
axioms. The signed integral higher-diagonal construction is the extension
specified by the displayed chain equation.

*Needs:* AlgebraicTopology Layers 2–3 and 6 normalized cochains and cup product; DGAInfinity Layer 0 signed tensors.

### 4.2 Steenrod algebra, transgression and Adams convergence (B4.2)

Construct the stable operations on HF2 through actual EM universal
classes, loop comparison and G's HA model. Prove the Steenrod algebra
has its admissible basis and the dual Hopf polynomial generators ξ_i
of degree2^i−1, with coproduct and conjugation. On DGFloer Layer1's
multiplicative cohomology Serre spectral sequence of a Serre fibration
F→E→B over a simply connected CW base, construct the transgression as
the additive relation H^(q−1)(F)⊃dom→H^q(B)/indeterminacy given by
δ on H^(q−1)(F)→H^q(E,F)←H^q(B,*) and identify it with d_q from
E_q^(0,q−1) to E_q^(q,0). Prove Kudo's theorem: Sq^i of a transgressive
class is transgressive and the transgressions commute with Sq^i; prove
Borel's transgression theorem: if H*(F;F2) has a simple system of
transgressive generators and E is acyclic, then H*(B;F2) is the
polynomial algebra on their transgressions. Prove Serre's actual
H*(K(F2,n)) computation from the path-loop fibration K(F2,n−1)→P→K(F2,n)
by these theorems and induction on n, then
stabilize with the justified G3 Milnor/eventual-degree comparison to
H*(HF2)=A. Formal Adem relations do not alone compute this operation
algebra. Supply the module/comodule and graded tensor conventions.
Construct the mod2 Adams tower from the actual HF2 unit/smash fibres,
its exact couple and Ext_A bar-resolution E2 page. Reuse native
CategoryTheory.SpectralSequence and SpectralObject page/homology
objects; Adams dr has bidegree (r,r−1) on (s,t), lowering t−s
by1. Construct the ModuleCat F2 page adapter from the integral
homotopy exact couple; do not create a second page carrier. For every
bounded-below spectrum X prove strong convergence to π_* of the HF2
nilpotent completion of X, and identify that completion with
GeneralizedCohomology's derived2-completion. When each π_n X is finitely
generated this is π_*(X)⊗Z_2; this covers S, S/2, MO, MSO, MSpin, MU, ko
and their smash products with finite complexes. Finite mod2 homology
in each degree does not suffice for the tensor form: the Moore spectrum
of Z/2^∞ has π_0=Z/2^∞, whose classical completion is zero, while its
derived completion has π_1=Z_2. Control the tower lim1 and
multiplicative/naturality comparisons.
Prove their degreewise finite generation before converting a completed
surjection to a2-local coefficient surjection; completion is not silently
identified with localization.

The transgression, operation-algebra and Adams APIs include:

- Transgression is the specified relation modulo indeterminacy and agrees with the Serre differential; the prime-two simple system means a vector-space basis of ordered squarefree monomials, without prescribing each generator's square.
- The tower induces the native spectral sequence with natural multiplicative Ext comparison, and the completed abutment is compared to tensor completion only under the stated finite-generation hypothesis.

**Checks.**

- In F₂[a], the elements a,a²,a⁴,… form a simple system: a³=a·a² and a⁴ is the next element, not zero.
- The path-loop fibration of K(F₂,2) has the degree-one class transgressing to its degree-two fundamental class; squares of simple-system elements cannot be killed by declaring independent exterior factors.
- d₂ sends (s,t)=(1,2) to (3,3), so the stem drops from 1 to 0, not from 1 to 2.
- For the Prüfer group the classical completion is 0 whereas the first derived-completion group is ℤ₂, excluding the tensor formula without finite generation.

The algebraic Borel input is Guillou–Weibel v1, Theorem 6.2, p.18, at ℓ=2;
the Steenrod algebra computation is Miller, Chapter 1, Theorem 11.2.

*Needs:* B4.1; DGFloer Layer 1 items 2–4; AlgebraicTopology §§8.8c, 8.10 and 8.11b (EM models, universal classes and loop comparison); GeneralizedCohomology Layers 2–3 HA, towers and completion.

### 4.3 Thom and Wu classes (B4.3)

Prove Sq(U_ξ)=w(ξ)U_ξ for the same CC ordinary real Thom class,
including relative Thom quotients, stabilization, pullback and sums.
Construct Wu classes on closed manifolds by the actual duality pairing
and prove w(TM)=Sq(v). Give boundary/relative variants with their
correct pairings. FourManifolds consumes this generic package for
dimension4/SpinC/torsion consequences. Homeomorphic, indeed homotopy
equivalent smooth closed manifolds have matching SW numbers through
Wu/duality; item5 turns this into equality of unoriented bordism classes.
This does not identify their stable tangent bundles.

The Wu-class API includes:

- Duality determines each Wu class from the operation pairing, and the total class satisfies the stated Thom–Wu comparison.
- Diffeomorphisms and the stated relative duality comparisons preserve those classes and their characteristic numbers.

**Checks.**

- For RP², w₁=a, w₂=a², v₁=a and v₂=0; Sq(v)=1+a+a² has the required top term.
- On S², w₂ evaluates χ(S²)=2=0 modulo two and all positive Wu numbers vanish.
- For a trivial line, Sq(U)=U and w=1; for the tautological real line over RP∞, Sq¹U=aU, excluding the trivial-bundle formula.

The duality construction and its relation with w are Milnor–Stasheff,
Chapter 11, Theorem 11.14.

*Needs:* B4.1–B4.2; CharacteristicClasses C2–C3 ordinary Thom classes; AlgebraicTopology Layer 6 duality.

### 4.4 Odd-prime operations and simple systems (B4.7)

Construct the ordinary odd-prime Steenrod package on the same AT carriers:
for every odd prime p, a free C_p resolution and actual p-fold coherent
diagonal define P^i and the mod-p Bockstein β. Prove naturality, addition,
degree 2i(p−1), instability/top power, Cartan, Adem with β, suspension,
relative compatibility and the integral coefficient/Bockstein comparison
(Hatcher, *Algebraic Topology*, §4.L: properties (1)–(6) of Pⁱ, pp.489–490,
the Adem relations for Pⁱ and βPⁱ, p.496, and Theorem 4L.16, p.513).
Build the actual p²-fold/wreath-product C_p≀C_p⊂Σ_(p²) diagonal
comparisons and homotopies needed for odd Adem, not only a binary
p-fold resolution. These coherent resolutions and comparisons extend
the same higher-symmetric construction used in item1.
Fix the Milnor conventions by ξ_i of degree 2(p^i−1), τ_i of degree
2p^i−1, τ_0 dual to β, and their explicit Hopf coproduct/conjugation;
define Q_0=β and Q_(i+1)=P^(p^i)Q_i−Q_iP^(p^i), with the
corresponding dual pairing. Prove the admissible and dual-Hopf bases and
the odd-prime EM/path-loop comparison. At an odd prime p the
transgression of item2 is unchanged, and Kudo's theorem has two parts:
P^i and β of a transgressive class are transgressive, and the
transgression commutes with P^i and satisfies τβ=−βτ; and Kudo's transgression theorem, for transgressive
y∈H^(2k)(F;F_p) with τy=z, says that y^(p−1)⊗z survives to E_r,
r=2k(p−1)+1, with d_r(y^(p−1)⊗z)=−βP^k z, a class of degree
2kp+2, the transpotence of y (Guillou–Weibel, arXiv:1301.0872v1,
Theorem 6.5(1)–(3), p.19; the construction here proves the topological
cochain instance with the same differential sign). Borel's
transgression theorem uses a p-simple system: a totally ordered collection
of positive-degree homogeneous elements whose ordered monomials form an
F_p-vector-space basis, with exponents 0,…,p−1 on even elements and 0,1
on odd elements. No relation setting the pth powers to zero is imposed.
For a first-quadrant multiplicative spectral sequence with
E2=V⊗W as bigraded algebras, V=E2^(*,0), W=E2^(0,*), E∞=F_p in
bidegree (0,0), and such a system of transgressive generators in W,
prove that V is freely graded-commutative on their transgressions and
on the transpotences of the even elements. For an even y of degree 2k,
these have degrees 2k+1 and 2kp+2 respectively (Guillou–Weibel,
arXiv:1301.0872v1, Definition 6.1 and Theorem 6.2, p.18, specializing
the coefficient algebra to F_p; this restates Borel's theorem as cited
there from McCleary, Theorem 6.21). For a Serre fibration over a simply
connected CW base require the multiplicative E2 tensor comparison and
F_p-acyclic total space; degreewise finite-dimensional fibre cohomology
suffices for that tensor comparison, while the algebra theorem itself
uses the displayed E2 hypothesis. With the fixed transgression sign,
Kudo's secondary class is −βP^k τy; its sign does not change the
polynomial generator. Prove Cartan's computation of H*(K(Z/p,n);F_p) from these forms by induction
on n.

Use DGAInfinity Layer0's
signed graded tensor/dual infrastructure for the odd Hopf object and
its exterior Q_i: the braiding is (−1)^(|a||b|), so ordinary ungraded
HopfAlgCat is not substituted for it. Keep internal Steenrod t degree
distinct from the projective-resolution/Ext s degree. Consume native
categorical Ext and DGA bar/cobar/projective-module APIs, constructing
the homogeneous graded-module/Ext comparison and Yoneda-product signs.
Do this rather than using an abstract
relation algebra as an unexplained operation algebra. The same coherent
diagonal construction supplies each prime; Four's Z4 Pontryagin square
is a separate cup_i consumer.
For every odd prime p construct the HF_p Adams tower on the same native
spectral-sequence page carrier, its exact couple, bar-resolution Ext_(A_p)
E2 page and multiplicative/naturality comparisons, and prove item2's
convergence statement at p: strong convergence to π_* of the HF_p
nilpotent completion, which is the derived p-completion and equals
π_*(X)⊗Z_p when X is bounded below with finitely generated homotopy
groups. This tower uses no Pontryagin–Thom construction and no bordism
coefficient; it is the odd-prime tower consumed by item8 and
BordismFormalGroups.

The odd-prime and p-simple-system API includes:

- The bounded-exponent ordered monomials give unique vector-space coordinates; multiplication uses the original algebra and may carry to the next simple-system element.
- The transgressions and secondary transgressions freely generate the base algebra under precisely the displayed spectral-sequence hypotheses.
- Ordinary operations preserve coefficient, suspension, relative and product comparisons; the tower retains its completed abutment.

**Checks.**

- For K(Z/p,1)→P→K(Z/p,2), H*(K(Z/p,1);F_p)=Λ(x)⊗F_p[y], y=βx, with
  p-simple generators x, y, y^p, y^(p²), …; the powers carry between
  successive elements, so y^p is nonzero. The theorem gives
  H*(K(Z/p,2);F_p)=F_p[ι₂,βP^1βι₂,…]⊗Λ(βι₂,P^1βι₂,…): degree3 is
  spanned by βι₂, whose square is zero, and degree 2p+2 contains the
  transpotence βP^1βι₂. Reading item2's statement at p would make βι₂
  polynomial, with (βι₂)²≠0 in degree6, and would miss βP^1βι₂.
- At p=3, y³ is the next simple-system element in degree6, whereas
  an independent truncated factor would give y³=0.
- At p=3 the first transpotence βP^1βι₂ for K(Z/3,2) lies in degree8,
  while the second exterior generator P^1βι₂, after βι₂ in degree3, lies
  in degree 3+2(3−1)=7.
- At p=3, y⁴=y·y³ has base-three digits (1,1), while y⁹ is the next basis-system element; neither value is zero in F₃[y].
- With τx=ι₂ and y=βx, τy=−βι₂=2βι₂ at p=3; applying β again gives zero on both sides since β²=0.
- The degree-three generator z has z²=−z², hence z²=0 at p=3; at p=2 this argument yields no vanishing. The transpotence has degree 2·3+2=8.

*Needs:* B4.1–B4.2 coherent diagonals and towers; DGFloer Layer 1 item 2's multiplicative Serre sequence and item 4's loop-fibre identification ΩK(A,n)≃K(A,n−1); AlgebraicTopology §§8.8c, 8.10 and 8.11b (EM models, universal classes, loop comparison and cohomology suspension); GeneralizedCohomology Layers 2–3; DGAInfinity Layer 0 graded tensors.

### Examples

The path-loop fibration of K(ℤ/3,2) has an odd square-zero degree-three transgression and a degree-eight transpotence.

### Dependencies

AlgebraicTopology Layers 2–6, 8; DGFloer Layer 1 items 2–4; GeneralizedCohomology G2–G3; CharacteristicClasses C2–C3; DGAInfinity Layer 0.

## Layer 5: finite and stable structured Pontryagin–Thom

### 5.1 Normal classifier and collapse (B5.1)

Construct finite ξ_k-normal embedded cycles M^n⊂R^(n+k), with actual
Gauss/classifier lift ℓ:M→B_k and pullback isomorphism ν_M≃ℓ*ξ_k, where
ξ_k is the pullback of the designated universal γ_k along B_k→BO(k).
A classifier record consists of a continuous map ℓ, continuous linear fibre
isomorphisms and the induced homeomorphism of total spaces over M; require
the total-space map to send (x,v) to (x,ℓ_x(v)). Supplement it by
the pinned quotient normal bundle `TauCeti.SmoothEmbedding.NormalSpace`
of the specified embedding of a closed cycle and its tubular
neighbourhood `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`
(any two tubes being isotopic by GeometricTopology Layer1), the map
B_k→BO(k), its designated universal γ_k, and a specified homotopy
between the projected lift and the embedding's Gauss map, transporting
the bundle isomorphism along that homotopy.
Construct neat collared embedded bordisms in R^(n+k)×I and their
relative versions. Retain the actual embedding, Gauss lift, normal-bundle
isomorphism and map to the parameter space as part of each finite cycle.
Give compatible isotopy/structure-homotopy witnesses. Define the
coefficient collapse as GeneralizedCohomology G5.2's unframed collapse
S^(n+k)→Th ν_M of the embedding, followed by the Thom map of the
bundle map ν_M→ξ_k covering the lift ℓ:M→B_k into the designated G/CC
Thom quotient; own here only that ξ-factor, the half-space version for
collared relative cycles and bordisms, and their invariance. Item4 constructs the
collapse-with-parameter from these same tube data and the retained map
to X; keep that coordinate in its bordism invariance. For a fixed embedded smooth
normal-structured cycle prove independence of tubular/radius choices
and of auxiliary approximation or corner-rounding choices through the
specified compatible relative isotopies or embedded ξ-bordisms. Prove
invariance under those witnesses, preserving the actual boundary/collar
and normal-structure data. This does not identify arbitrary embeddings
of an abstract cycle, nor distinct smooth structures, at fixed codimension.
The generic tube is an open-subset diffeomorphism, including empty
embeddings; whole-total-space PartialDiffeomorph corollaries retain
their nonempty-source hypothesis.

The underlying classifier-factor collapse and its parameter coordinate are
Miller, Chapter 1, §§2–3, pp.3–7; Chapter 2, §1, pp.39–41 introduces the
stable lift data. Thom, §IV.4, Theorem IV.6, p.74 gives the classical
embedded comparison. The arbitrary ξ_k lift and relative-face adapters
here are additional constructions from the specified bundle maps and
collars; Thom IV.8, p.75 is only the stable coefficient comparison.

Its API includes:

- The classifier isomorphism covers the identity of M on total spaces and is fibrewise linear.
- Compatible structure homotopies and tubular isotopies give embedded structured bordisms and the same collapse class.

**Checks.**

- A trivial normal line with constant classifier collapses a positive point to a degree-one S¹ map.
- Changing the normal framing sign gives degree −1; an unmarked bundle isomorphism cannot identify those framed cycles.
- The empty embedded cycle collapses to the basepoint and requires no nonempty tubular-domain hypothesis.

*Needs:* B1.1–B1.6; Tau Ceti `TauCeti.SmoothEmbedding.NormalSpace` and `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`; GeometricTopology §1.5 (tube uniqueness); CharacteristicClasses C1–C2; GeneralizedCohomology G5.2 unframed collapse and GeneralizedCohomology G5.3 normal diagrams.

### 5.2 Finite embedded comparison (B5.2)

For parameter space a point, construct the finite-codimension collapse
map from the quotient below to based homotopy classes [S^(n+k),Th(ξ_k)],
under the actual compact/CW/cofibration hypotheses, and prove it well
defined on embedded ξ-bordism classes. Item3 constructs its inverse by
transversality and proves both composites are identities; the
bijection is that theorem. Compare Euclidean and sphere embeddings with the marked-point
and ambient identifications specified. The source remains the quotient
of actual finite embedded ξ-normal cycles by the compatible embedded
bordisms of item1, not a quotient of abstract ξ-manifolds alone.
As a regression, let n=0, k=1, B_1={a,b} and ξ_1 be the trivial line.
Its Thom space is S1∨S1. The same four labelled signed normal points
a+,b+,a−,b− placed in R in that order have based collapse word
aba^(-1)b^(-1), whereas order a+,a−,b+,b− gives 1. Prove the former
is nontrivial in the free fundamental group, while both cycles have the
same abstract labels and signs. Keep this general ξ/finite-base case;
the framed-point specialization does not remove its embedding dependence.
The finite carrier is a based set until its group law is constructed;
k=0 does not inherit
stable disjoint-union addition. In particular a finite embedded
0-manifold in R0 has at most one point. Type π_(n+k) only with its
actual low-dimensional/component convention. Give every finite-stage
inclusion, suspension map, stable-range comparison and diagram.
Construct here the finite-rank framed interface used by this
specialization: for r≥1 and d≥0, compact closed smooth
d-submanifolds of a marked S^(d+r), missing infinity and equipped with
ordered normal rank-r frames, modulo actual collared rank-r embedded
bordisms missing the marked axis, correspond to based sphere-map classes.
The interface includes tube/regular-value choices, both inverse witnesses,
naturality, pinch addition and the domain-reflection inverse, with frames
transported by its derivative. It has no stable Bott, stable J or
Freudenthal premise; r=0 remains a separate finite based-set carrier.
It is proved from the general ξ construction of items2–3 with B_r a
point, not derived from the stable PT theorem. Its forward map is the
pinned framed collapse: an ordered normal frame of a closed
d-submanifold S of S^(d+r) missing the marked point is a global linear
trivialization of its quotient normal bundle, so
`TauCeti.SmoothEmbedding.exists_isFramedTube` gives a framed tube
S×ℝ^r→S^(d+r) and `TauCeti.pontryaginThomSphereMap` its collapse onto
S^r, the complement of the tube going to the basepoint. Prove that
this map is the item-1 collapse with B_r a point under the dictionary
below. Independence of the tube is
`TauCeti.pontryaginThomCollapseMap_homotopic` applied to the isotopy of
tubes of GeometricTopology Layer1, and invariance under homotopy of
frames is `TauCeti.pontryaginThomCollapseMap_comp_prodUnitsHomeomorph_homotopic`;
invariance under framed bordism, the inverse, the bijection and pinch
addition are the targets of this item.

In the specialization ξ_r equal to the trivial rank-r bundle over a
point, use that honest-rank unstable framed Pontryagin–Thom
theorem. Construct the actual carrier dictionary:
a classifier lift to a point and the chosen pullback isomorphism
ν_M≃R^r are exactly an ordered normal frame; compare this dictionary
on neat embedded bordisms, isotopies and structure homotopies, with
the punctured marked sphere/Euclidean ambient conventions fixed.
For r≥1 and d≥0 transport that bijection to
π_(d+r)(S^r), including the empty cycle, both inverse witnesses,
pinch/compression addition and its actual low-degree group laws.
Compare the unmarked and marked presentations by the actual
free/based homotopy action: the target is simply connected for r≥2,
while π1(S^1) acts trivially when r=1. Transport the regular-value
differential framing, radial degree-one collapse, relative smoothing
and collared homotopies through these carrier isomorphisms; no claim
that an arbitrary trace already misses the chosen axis is used.
Keep r=0's finite carrier and component conventions separate.
This B5 owns the finite-rank framed-sphere construction, the
ξ-structured carrier comparison and its general finite/stable
extension. Compare finite suspension with the stable PT map only
after the finite comparison, using the fixed sphere/disk, normal/
tangent, ordered target-frame and boundary conventions.

Its API includes:

- Collapse and regular inverse image are inverse on the finite embedded classes with the same normal lifts.
- Framed specialization, marked sphere comparison and suspension preserve the normal-frame data.

**Checks.**

- Ordered labelled points a+,b+,a−,b− give the reduced nontrivial word aba⁻¹b⁻¹; ordering a+,a−,b+,b− gives 1.
- For a single framed point, degree-one and constant sphere maps give respectively one positive point and the empty inverse image.
- At n=k=0, ℝ⁰ contains at most one embedded point, so arbitrary disjoint-union addition is not a finite-stage operation.

The classical stable coefficient theorem is Thom IV.8, p.75, and its form for every bundle diagram is StringOrientation S2.2; neither states a bijection at a fixed finite rank k. The finite embedded ξ statement here is a target extending that setting, with the embedding dependence of the labelled four-point example; its proof requires the actual two inverse constructions in B5.1–3, with compact sources and CW classifiers.

*Needs:* B5.1 and B5.3 inverse; B1.6 transversality; Tau Ceti `TauCeti.SmoothEmbedding.exists_isFramedTube`, `TauCeti.pontryaginThomSphereMap`, `TauCeti.pontryaginThomCollapseMap_homotopic` and `TauCeti.pontryaginThomCollapseMap_comp_prodUnitsHomeomorph_homotopic`; GeneralizedCohomology G5.2 Thom quotients. Construction of the forward map uses B5.1 and these pinned declarations alone.

### 5.3 Inverse for CW classifiers (B5.3)

Construct item2's coefficient inverse for arbitrary CW B_k without
assuming that it is smooth. Replace B_k→BO(k) by G2.10's `MappingPathSpace` endpoint
Serre fibration,
pull back over finite smooth Grassmannian carriers, approximate a map
into the projected universal Thom space away from the basepoint, and
apply B1.6's relative/parametric transversality there. Lift the homotopy to
the ξ data and retain the resulting normal-bundle isomorphism. Prove
the two inverse bordisms and independence of finite-stage approximation,
lifts and perturbations. A fibrewise or set-level inverse is insufficient.

Its API includes:

- The mapping-path replacement transports the normal lift along the smoothing homotopy.
- The inverse is unchanged under finite-stage refinement, relative perturbation and compatible lift homotopy.

**Checks.**

- For B_k a point, the normal lift is the ordered frame and the inverse of degree one is a positive framed point.
- A constant map at the Thom basepoint has empty regular inverse image.
- For the two-point base and rank one, the commutator word has four labelled points as inverse image; forgetting their order would collapse its nontrivial class.

Thom IV.8, p.75 supplies the classical coefficient comparison, not a theorem for arbitrary ξ and arbitrary pairs, and StringOrientation S2.2 supplies the stable isomorphism without a fixed-rank inverse. The mapping-path, Grassmannian approximation and lift-transport steps at fixed rank k are the extension proved here; each retains the stated finite-dimensional compact source and CW base hypotheses.

*Needs:* B5.1; B1.6 relative transversality; GeneralizedCohomology G2.10 mapping paths; CharacteristicClasses C1 finite Grassmannians. The two identities complete B5.2 without assuming its bijectivity.

### 5.4 Stable transformation on pairs (B5.4)

Stabilize the ξ_k carriers along the actual G5 diagram, transporting
normal structures by its specified bundle maps. Only here compare with
abstract stable ξ-cycles: retain the chosen stable tangent/normal datum,
its bundle isomorphisms and homotopies, and require both embedded
representatives to realize that same datum through the stated comparisons.
For closed M consume G5.2's comparison of two embeddings after a common
stabilization, an isotopy with its normal-bundle comparison, and
construct here the transport of the ξ-lift along it. For the relative
version use B1.6's stabilized block-rotation isotopy, with the common neat
collar coordinate fixed, and its collared trace; apply it only to embeddings
with the same prescribed boundary embedding and collar identification.
Construct the endpoint normal-bundle identifications
ν_(ei,0)≃ν_ei⊕R^N, derivative/Gauss homotopies, lifted ξ structures and
the comparison with the fixed abstract stable datum. These are required
proofs with coherence under further stabilization, not an unconditional
identification of arbitrary normal structures. Prove the resulting
structure-preserving isotopy/bordism comparison and its collapse/suspension
square before concluding independence of embedding choices for that
abstract stable ξ-cycle. Prove separation of disjoint sums and all
classifier/block-permutation laws in the same stabilized diagram.

*Needs:* B5.1–B5.3; B1.1 structured cycles and block-permutation laws; B1.6 stabilized block-rotation isotopy and its collared trace; Tau Ceti `TauCeti.SmoothEmbedding.NormalSpace`; GeneralizedCohomology G5.2 comparison of embeddings after a common stabilization and GeneralizedCohomology G5.3 normal diagrams; CharacteristicClasses C1 bundle carriers.

**B5.4a. Collapse with a continuous parameter.** Use the single geometric
ξ-bordism homology theory of B1/B2, with the actual normal diagram and
its structure maps; prove B2's witness/excision/continuity constructions
for these ξ-structures before comparing theories. The finite bijection
of items2–3 is its coefficient construction. Items 4a–4b construct the
theory over spaces and pairs, which StringOrientation S2.2 does not state;
S2.2's coefficient isomorphism enters only in item 4c. For a closed embedded cycle
(M,e,lift,ν-isomorphism,f), f:M→X continuous, construct
`PT_(k,X):S^(n+k)→Th(ξ_k)∧X₊`. On a smaller normal disc tube use
its inverse to write a point as (m,v); send it to the smash class of
`(lift(m),v)` in the designated Thom quotient and f(m) in X. Map the
tube boundary and the complement to the basepoint. Use the actual
rescaling to the disc/sphere quotient and bundle isomorphism, not an
arbitrary global trivialization of ν. Prove continuity by quotient
gluing on the closed disc/complement; the value at infinity is the
basepoint and the empty cycle gives the constant map. Use G's
convenient pointed product/smash models and their quotient comparisons.
Arbitrary X is only a continuous coordinate: no smoothness or
transversality in X is required.

For a compatible embedded ξ-bordism W with its continuous F:W→X,
construct the full collapse homotopy using F on the tube footpoint
throughout the trace. Retain its endpoint/collar restrictions and
normal-structure homotopies. Prove independence of tube/radius and
auxiliary smoothing choices through those same parameter-preserving
traces, naturality for every continuous X→Y and invariance under a
homotopy of f. Compare with the coefficient collapse after X→pt.
Prove the finite suspension square for the actual ξ stabilization
bundle map and G's increasing-left suspension coordinates. Pass to the
stable class using these squares and prove compatibility with the
stabilized embedding/structure comparison already constructed above.
No finite-stage bijection over a parameter space is needed here.

*Needs:* B5.4 stabilized embedding comparison; B5.1–B5.3; B1.1–B1.6 and B2.1–B2.3 geometric ξ-bordism; Tau Ceti `TauCeti.SmoothEmbedding.NormalSpace` and `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`; GeometricTopology §1.5 (tube uniqueness and closed disc bundles); GeneralizedCohomology G5.2 unframed collapse and GeneralizedCohomology G5.3 Thom spectra from diagrams; CharacteristicClasses C1 bundle carriers.

**B5.4b. Relative faces and boundary comparison.** For a CW pair (X,A)
represent a relative cycle by a compact collared M with f(∂M)⊂A.
Make f constant in the collar direction by the explicit collar
retraction homotopy, keeping its boundary values; retain this homotopy
in the representative comparison. Use a neat embedding into a finite
half-space, with the given boundary embedding and normal ξ data on
its boundary face, and a product-compatible normal tube. Compactifying
the half-space gives a disc D^(n+k) with its boundary sphere. Construct
the actual map of pairs
`(D^(n+k),S^(n+k−1))→(Th(ξ_k)∧X₊,Th(ξ_k)∧A₊)`.
Its boundary uses the restricted map to A, and its infinity and
tube-complement parts use the basepoint. Pass through the quotient
comparison to obtain a based map to `Th(ξ_k)∧(X/A)`. On a relative
bordism keep the two end faces and the entire free face mapping into A;
the collared corner/tube construction supplies the required homotopy
of maps of pairs. Prove choice-independence and pair/triple naturality.
At n=0 the boundary is empty; interpret its boundary map as zero rather
than a negative-dimensional sphere. Stabilize first when a positive
ambient dimension is needed; retain the finite rank0 carrier of item2.

Construct the comparison with the homotopy-cofiber group for an
arbitrary map A→X through its mapping-cylinder CW replacement, retaining
both comparison maps and homotopies. For a CW subcomplex the actual
cofibration quotient identifies this with X/A; at A=∅ use X₊.
Do not assert that a literal quotient computes every arbitrary pair.
Compare the geometric free-face boundary with the spectral connecting
morphism by restricting the disc collapse to its boundary sphere.
Use outward-normal-first tangent orientations, the induced boundary
normal-bundle identification and G's fixed increasing-left suspension
order. Construct the sphere/Thom block-permutation adapters and prove
their sign equations, so that `δ_spectral PT=PT ∂_geometric` under
those fixed adapters. Check the positively oriented interval has
boundary [1]−[0] with the positive point unit; prove the same boundary
square in every degree, with no freely chosen simultaneous sign change.

*Needs:* B5.4 and B5.4a; B1.1 block-permutation laws, B1.2–B1.3 collared and relative cycles and B1.6 neat half-space embeddings; B2.3 boundary; Tau Ceti `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`; GeometricTopology §§1.1 and 1.5 (collars and product-compatible tubes); AlgebraicTopology §4.5 (mapping-cylinder replacement and cofibration quotients); GeneralizedCohomology G1.1 and GeneralizedCohomology G1.3 pair connecting maps; GeneralizedCohomology G5.3 Thom spectra from diagrams.

**B5.4c. Natural transformation and CW comparison.** On the stable
geometric quotients construct the actual homomorphisms
`PT_(X,A):Ω^ξ_n(X,A)→π_n(Mξ∧Σ∞(X/A))`.
Prove them well-defined and natural, preserving the preceding boundary
and suspension comparisons. Compare disjoint union with sphere pinch
after stabilization, inverses and the point unit when the ξ diagram
has a unit. With the supplied block-sum maps prove external products
and coefficient actions through the actual Thom/smash permutation
diagrams, retaining the SO/Spin Koszul signs. Prove structure forgetting
using the specified maps of normal diagrams, not an untyped change of
structure predicate. Prove the excision and ordered Mayer–Vietoris
squares using B2's separating-hypersurface/collar witnesses and G1's
actual pair/cofiber connecting maps. Thus this is a morphism of the
specified homology theories, not merely a natural family at a point.

Prove the wedge/direct-sum and filtered-CW continuity squares. Compact
cycles, bordisms and their homotopies have image in a finite subcomplex
after the chosen CW comparisons; use the finite-support theorem for
small arbitrary cell sets. On the spectral side use G's sphere
compactness, smash/homotopy-colimit and cofiber comparisons. Retain
injectivity as well as surjectivity in these colimit comparisons; a
class becoming zero has a compact witness at a later finite stage.
The coefficient transformation is an isomorphism by StringOrientation
S2.2. Identify the point specialization Ω^ξ_n(pt) of the geometric theory
with S2.2's θ-bordism group of the same G5 bundle diagram: a cycle of B1–B2
is a compact manifold with a stable normal ξ-lift taken as data, and the
collar, embedding and witness records of B1–B2 are proved to exist for
every S2.2 cycle and bordism, so the two quotients coincide. Identify
PT_pt with S2.2's Pontryagin–Thom map, both the collapse onto a normal
tube of an embedding in a sphere with the stabilized embedding comparison
above. S2.2's isomorphism Ω^θ_n≅π_nMθ, natural in maps of diagrams and
multiplicative for product diagrams, then transports along these
identifications, together with its unit and suspension compatibilities.
Compare the stabilized finite inverse identities of items2–3 with S2.2's
inverse under the same identification; they give the inverse at each
finite rank, which S2.2 does not state. The Thom cells have dimensions
at least their bundle rank, so prove Mξ connective and the negative
coefficient groups zero, matching the geometric zero extension. These
statements require no coefficient ring calculation from B3, B4 or B6.

Prove that the geometric ξ-bordism groups with B2's boundary maps form
an unreduced homology theory on CW pairs in GeneralizedCohomology
G1.1's sense (homotopy invariance, the pair sequence with its connecting
map, excision and the direct-sum wedge axiom, from B2.3 and the squares
above), and that PT_(X,A) is a G1.1 morphism of theories, preserving the
boundary and suspension identifications with the fixed signs. Together
with the coefficient isomorphism above, G3.3's arbitrary-CW comparison
theorem gives the natural group isomorphisms
`Ω^ξ_n(X,A)≃π_n(Mξ∧Σ∞(X/A))` on all CW pairs, with the
preceding products, units, suspension, boundary/MV and forgetting
squares; no separate cell induction is carried out here. For absolute
X and a stable normal structure given by a fibration over BO this is
Thom's isomorphism Ω^G_n(X)≅π_n(MG∧X₊) as Miller states it, with the
proof left to the reader along the lines of his Chapter 1 (Chapter 2,
§1, Theorem 1.4, p.41); the pair form, the fixed-rank inverse and the
morphism of theories are the targets owned here.
Transport through the specified singular CW/homotopy-cofiber replacement
for arbitrary spaces/pairs. Construct the tangent–normal comparison
M(−θ) with the O/SO/Spin spectra on these actual transformations.
Construct the complex instance: take B_(2r)=B_(2r+1)=BU(r), with
BU(r)→BO(2r) the realification of the designated universal bundle,
BU(r)→BO(2r+1) its sum with the trivial line, the rank-2r→2r+1
stabilization the trivial-line inclusion and the rank-(2r+1)→(2r+2)
stabilization BU(r)→BU(r+1) with the bundle isomorphism
ε_ℂ=ε_ℝ⊕ε_ℝ. Prove that its Thom spectrum is GeneralizedCohomology
G5.4's MU^(2) by G5.3's cofinal reindexing to even ranks, and that
Ω^U_n(X,A)≃MU_n(X,A) through this transformation, together with the
comparison between stably complex tangent and complex normal structures.
MU's coefficient calculation, characteristic-number detection and
generators remain BordismFormalGroups'.
As an over-space test, positive points over the two components of
X={x,y} give the two distinct basis vectors of ΩSO_0(X)=Z² and of
MSO_0(X), while X→pt sums the coordinates. Include the relative
endpoint boundary test and the labelled four-point finite coefficient
test; neither its labels nor the map to X may be discarded.

Its API includes:

- Stabilization transports the fixed abstract normal datum and the continuous parameter map.
- The stable PT transformation commutes with boundary, external product, forgetting and CW colimits.

**Checks.**

- For e₀=e₁=e, inverse block rotation sends (cosθ e,sinθ e) to (e,0), fixing every prescribed collar point.
- Positive points over two target components give (1,0) and (0,1) on both geometric and spectral sides; forgetting the target sums them.
- The relative positive interval maps to the difference of its endpoint collapses, +1 at 1 and −1 at 0.
- The finite commutator word ab a⁻¹b⁻¹ has zero stabilized abelianized label counts (0,0), while its finite word is nontrivial.

The passage from this coefficient comparison to pairs is via the separately constructed homology-theory transformation and GeneralizedCohomology G3.3, not an extra assertion attributed to Thom IV.8.

*Needs:* B5.1–B5.3; B1.6 stabilized isotopy; B2.1–B2.3; StringOrientation S2.2 coefficient isomorphism; GeneralizedCohomology G1.1, G3.3 and G5.2–G5.4.

### 5.5 Framed and ordinary comparisons (B5.5)

Define the stable framed PT map as the special case of item4 with B a
point and ξ trivial, whose Thom spectrum is the sphere spectrum S. The
stable framed isomorphism Ω^fr_n≅π_nS is StringOrientation S2.3's, the
case of S2.2 for the contractible diagram; identify this specialization
with it through item4c's point comparison, and prove that its degree-zero
value is the signed count. Compare
the finite unstable framed embedded specialization of item2, which S2.3
does not state, with its stabilization. Compare the
fundamental-class maps of B2 with the actual Thom-to-HA spectral maps.
Pin the positive interval boundary [1]−[0] and G's increasing left
suspension/collapse coordinates. Prove the comparison of the geometric
boundary operator with the spectral connecting morphism on an interval
and in all dimensions; no simultaneous sign renormalization is left free.

The framed isomorphism is Miller, Chapter 2, §1, Theorem 1.4,
p.41 specialized to the trivial sequence of structure groups, whose Thom
spectrum is the sphere spectrum; it is consumed from StringOrientation S2.3,
not reproved. The ordinary fundamental-class map is Chapter 1,
§1, pp.1–2, and the ordinary Thom orientation is Chapter 1, §5, pp.12–14.
The relative boundary comparison with the fixed left-suspension sign is
proved here from B5.4 and the supplier’s connecting morphisms.

Its API includes:

- The framed transformation is natural under stabilization and preserves the point unit.
- Ordinary orientation maps agree through the same spectral Thom orientation and boundary adapters.

**Checks.**

- A positive framed point has stable degree +1 and a reversed framing has degree −1.
- The empty manifold gives stable degree 0.
- The interval boundary gives 1−1=0 after passage to coefficients, with the endpoint signs retained before augmentation.

*Needs:* B5.4; B2.4; StringOrientation S2.3 framed isomorphism; GeneralizedCohomology Layer 5 Thom-to-ordinary orientation and sphere spectrum.

### 5.6 Umkehr comparison (B5.6)

For a smooth map g:N^d→P^e between closed smooth manifolds, construct
an umkehr g!:Ω^ξ_n(P)→Ω^ξ_(n+d−e)(N) when the stable virtual normal bundle
g*TP−TN carries specified stable ξ-normal data and the normal diagram has
the coherent sum maps needed to combine those data with a cycle. Use the
resulting Mξ Thom orientation in the spectral construction. For O every real virtual bundle is oriented; for SO and Spin
require respectively the compatible oriented and Spin virtual normal data.
Use an embedding of g into P×ℝ^r and its normal Thom collapse, independent
of the stabilized embedding. More explicitly, for the graph embedding
i=(g,j):N→P×ℝ^r, its normal bundle ν_i has rank r+e−d and
ν_i⊕TN≅g*TP⊕ε^r. Derive the umkehr by composing the collapse
Σ^r P₊→Th(ν_i) with the Mξ Thom isomorphism: suspension adds r
to homological degree and the Thom isomorphism subtracts r+e−d,
giving n+d−e. This is the structured graph-collapse construction of
B5.1 and B5.4, using the tubular construction and stabilized normal
comparison of GeneralizedCohomology G5.2 on the graph; the transverse
relative extension below is proved by B1.6 and B5.4b. On a transverse smooth representative
f:M→P it is the fibre product M×_P N with its induced stable structure;
for continuous f use B1.6 approximation and its comparison witnesses.
Prove the geometric-to-spectral comparison with GeneralizedCohomology G5's
finite Atiyah duality. Prove the projection formula for the coefficient action,
functoriality for composable maps with the sum of their virtual normal data,
and transverse base change for a Cartesian square of closed smooth manifolds,
with the pulled-back normal orientation. For the relative version let A⊂P be a closed embedded submanifold, assume
g transverse to A, and put B=g⁻¹(A). Use cycles f:(M,∂M)→(P,A) whose
interior and boundary restrictions are transverse to g; relative approximation
is fixed near prescribed faces only when all incident face restrictions
are already transverse there, as in B1.6. Construct
g!:Ω^ξ_n(P,A)→Ω^ξ_(n+d−e)(N,B) by the fibre product and its collared
boundary, and prove its comparison with B5.4b. For open interiors use
the compact support retained by these relative cycles and collapse maps;
finite duality is applied to the compact manifolds, not their interiors.

Its API includes:

- Identity umkehr is the identity, and composite umkehr maps have degree shifts that add.
- Transverse fibre products realize the same class as the spectral Thom collapse.
- Pair boundaries and transverse pullbacks commute with the specified orientation adapters.

**Checks.**

- For the identity N→N the shift is d−d=0 and the fibre product is M.
- Stabilizing a graph embedding by one coordinate changes the suspension degree from r to r+1 and the normal rank from r+e−d to r+1+e−d; both give the shift d−e.
- For a point inclusion in an oriented circle, the shift is −1; a degree-one circle cycle has one positive preimage point.
- Two transverse projective lines in RP² have one mod2 intersection point, although there is no SO fundamental orientation on RP².

*Needs:* B5.1, B5.4–B5.5; B1.6; GeneralizedCohomology G4.3's homological Thom isomorphism, G5.1–G5.2 finite duality and G5.3's bundle diagrams.

### 5.7 Bordism AHSS (B5.7)

Construct the connective bordism skeletal/Atiyah–Hirzebruch spectral
sequence (AHSS) with actual geometric filtration, and compare it with
the spectral one through item4's isomorphism. Give E2=H_p(X,A;Ω_q),
naturality, coefficient monodromy where present, differentials and
convergence; finite total degree gives finite filtration for connective
coefficients. Do not infer collapse from an additive coefficient list.
The absolute spectral sequence of a homology theory on a CW complex X,
with E2=H_p(X;h_q(point)), its convergence for finite-dimensional X and
its naturality in X are Hatcher, *Spectral Sequences*, Chapter 1, §1.1,
General Homology Theories and Naturality, pp.18–19; the form on a CW
pair, the finite-total-degree convergence for connective coefficients on
an arbitrary CW pair and the comparison with the geometric filtration are
the targets owned here.

Its API includes:

- The geometric skeletal filtration and its spectral counterpart agree under PT.
- Pair maps preserve the filtration, differentials and finite-total-degree convergence.

**Checks.**

- For X a point only filtration p=0 survives and the abutment is Ω_q.
- For connective coefficients and total degree 0 only (p,q)=(0,0) contributes.
- For two target components degree-zero coefficients are two copies of Ω₀, not their sum collapsed to a single copy.

*Needs:* B5.4; AlgebraicTopology Layer 4 CW skeleta; GeneralizedCohomology Layer 3 homotopy-colimit and spectral filtration comparisons.

### Examples

The labelled four-point commutator distinguishes finite embeddings; its stable label counts vanish.

### Dependencies

Layers 2–3; StringOrientation S2.2–S2.3; Tau Ceti `TauCeti.SmoothEmbedding.NormalSpace`, `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`, `TauCeti.SmoothEmbedding.exists_isFramedTube` and the framed collapse `TauCeti.pontryaginThomSphereMap` with its homotopy invariance; GeometricTopology Layer 1; GeneralizedCohomology G1.1, G2.10, G3.3 and G5.2–G5.4; CharacteristicClasses C1–C2.

## Layer 6: unoriented and oriented coefficient rings

### 6.1 Additive MO splitting (B4.4)

Compute H*(MO;F2) and its A action from the Thom formula; prove the
actual A-free basis and degree counts. Construct the underlying/additive
equivalence MO≃∨_d Σ^d HF2 with the specified multiplicities
(Miller, Chapter 1, Theorems 12.3–12.4, pp.32–34). Justify
HF2 detection: first compute π0MO=F2 and nullhomotope2 id_MO using
its ring unit. The comparison cofiber has bounded-exponent homotopy,
so a least nonzero group would be detected by stable integral Hurewicz
and mod2 reduction. Prove wedge/product comparison using connectivity
and finitely many basis degrees below any bound. Alternatively prove
the full convergent Adams/2-completion route. No E∞ HF2-algebra
splitting is inferred from this additive equivalence.

The additive splitting API includes:

- The basis degrees give the multiplicities and both maps of the underlying spectral equivalence.
- Connectivity gives the degreewise wedge/product comparison; it supplies no multiplicative HF₂-algebra equivalence.

**Checks.**

- In degree zero the multiplicity is one and π₀MO=F₂.
- Degrees 1,2,3 have multiplicities 0,1,0, matching the absence of generators in degrees 1 and 3.
- Degree 4 has two monomials, x₄ and x₂²; counting only indecomposables would give the wrong multiplicity one.

*Needs:* B4.2–B4.3; CharacteristicClasses C3 cohomology of BO; GeneralizedCohomology G5.4 MO and stable Hurewicz. The alternative Adams route uses B4.2.

### 6.2 Characteristic-number detection (B4.5)

Define all SW numbers and the joint invariants
⟨w_I(TM) cup f* a,[M,∂M]⟩, with
a∈H^(n−|I|)(X,A;F2). Prove their witness invariance and the converse
detection theorem for ΩO_n(X,A). At a point, the assertion that a closed
manifold with all Stiefel–Whitney numbers zero bounds, and the equivalent
comparison of two closed manifolds, are Thom IV.10 and Corollary IV.11,
p.77. Prove the arbitrary-CW-pair extension here using B5.4's comparison,
B4.4's additive MO splitting and AlgebraicTopology Layer 6's
field-coefficient duality: the joint invariants evaluate the ordinary
homology components of the split theory against all complementary-degree
classes. No finite-dimensionality assumption on the relative homology
groups is imposed; characteristic numbers at a point do not detect all
cycles over X. Give the resulting constructive nullbordism consequence.

Its API includes:

- Every partition and complementary-degree relative class gives a witness-invariant number.
- All such numbers together detect the class, including its parameter map.

**Checks.**

- At a point in degree 0 the empty partition evaluates 1 on one point and 0 on the empty cycle.
- Over {x,y}, the degree-zero class supported at x evaluates 1 on the x-point and 0 on the y-point.
- On RP², w₁² and w₂ both evaluate 1; on S² both evaluate 0 modulo two.

*Needs:* B4.4 and B5.4; B2.4; AlgebraicTopology Layer 6 field-coefficient duality.

### 6.3 MO multiplication and real hypersurfaces (B4.6)

Prove ΩO_*≃F2[x_d : d>0, d≠2^j−1] as a graded ring by its actual
geometric multiplication. For even d take RP^d. For odd d with d+1=
2^r(2s+1), r,s≥1, take the real(1,1) incidence hypersurface
H(2^r,2^(r+1)s) in RP^m×RP^n, of dimension m+n−1=d.
Treat the incidence equation as a section of the tensor of the two
dual real tautological lines; in affine trivializations prove its derivative
is surjective on its zero set and construct the regular-value submanifold
of the projective incidence subtype defined by that equation. Compare overlapping level
charts, the normal line and the inclusion, using B1.6's transversality and AT's
real projective atlas. Prove representative independence, smooth regularity and
w(TH)=(1+x)^(m+1)(1+y)^(n+1)/(1+x+y).
Compute its top Newton number as binom(m+n,m) mod2 and prove it
equals1 by Lucas; m,n≥2 eliminates the exceptional pure-power terms
(Milnor–Stasheff, Problems 16-D–F, TeXromancers edition, pp.203–204).
Both are even, so this odd generator is orientable; choose its orientation.
The factors (1+x)^(m+1), (1+y)^(n+1) are CharacteristicClasses C7.3a's
`w(T RP^m)`. Prove the even RP
Newton value d+1=1 mod2, the indecomposable criterion, independence
and spanning. Use monomial symmetric characteristic numbers for
products: Newton-power products lose repeated factors in characteristic2.

Its API includes:

- Rescaling either projective representative multiplies the incidence equation by a nonzero scalar, preserving its zero locus.
- The normal line is the tensor of the dual tautological lines; its tangent SW formula gives the top Newton value.

**Checks.**

- For m,n≥1, (e₀,e₁) has incidence 0 and (e₀,e₀) has incidence 1, separating membership from the entire product.
- For H_R(2,4), dimension is 5 and the top Newton number is binom(6,2)=15=1 modulo two.
- For H_R(1,2), the dimension is 2 and its Newton number is 0, whereas binom(3,1)=1 modulo two; the m,n≥2 hypothesis is necessary.
- RP² has top Newton number 3=1 modulo two; RP¹ has 2=0.

*Needs:* B4.4–B4.5 and B5.4; B1.6; CharacteristicClasses C7.3a; AlgebraicTopology real projective carriers.

### 6.4 Odd-primary oriented coefficients (B4.8)

Using item7's HF_p Adams tower, consume CharacteristicClasses C3.6's finite
and stable BSO cohomology over Z[1/2]/F_p and its actual plane-torus
restriction. Prove the odd Thom formula on the same real oriented Thom
class `P(U)=∏_j(1+x_j^(p−1))U`; derive it from the oriented2-plane
class/top-power calculation, the supplied injective splitting and Cartan,
then stabilize and prove pullback/relative compatibility. Include Euler
classes at finite even rank, rather than treating finite BSO as stable.
Compute H_*(MSO;F_p) with its actual Thom-ring multiplication and
A_p* coaction, consuming CC C3.3's away2 Whitney multiplicativity
and the proved Künneth comparison for the BSO coproduct. Prove the orientation-to-HF_p homology map has image
P_*=F_p[ξ_1,ξ_2,…], hitting each ξ_i up to decomposables by the
Thom reduced-power/Newton calculation. Construct compatible triangular
lifts and the Milnor–Moore **comodule-algebra** splitting
`H_*(MSO;F_p)≃P_*⊗C`, where C is polynomial on degree4k
generators with 2k+1≠p^j. Prove its coaction/multiplication and
Poincaré series `∏_(2k+1≠p^j)(1−t^(4k))⁻¹`; C's monomials give
the degreewise basis. A vector-space/module decomposition alone cannot
compute a coefficient ring. Dualize degreewise to the corresponding
A_p//E(Q_0,Q_1,…) summands, and prove A_p free as a right E-module
by the actual Milnor basis. Construct multiplicative change-of-rings for
the infinite exterior Hopf subalgebra by finite/bar comparisons. Obtain
the **algebra** `E2=F_p[v_0,v_1,…]⊗C`, |v_i|=(1,2p^i−1),
with v_0 detecting p and stems2(p^i−1). Prove the even-stem collapse,
all p-adic/additive/product extensions and absence of p-torsion. Construct
p-local comparison via degreewise finite generation and separated complete
filtrations, and lift the algebra generators to obtain the p-local polynomial
coefficient ring. B4.8 owns this spectral multiplicative proof; B6.1 owns
explicit geometric generator representatives and the integral Newton lattice.
The transport of these results to MSpin along StringOrientation S5.3's
equivalence is B3.4's: BordismFormalGroups F2 consumes this item's
exterior change-of-rings and B4.7's tower, and BordismFormalGroups F3–F5
are inputs of S5.3's Hovey splitting, so nothing here consumes S5.3.
These targets depend only on AT ordinary cochains/EM, G spectral/Thom
foundations (MSO is GeneralizedCohomology G5.4's Thom spectrum),
CC's early rings and item7; they use no Pontryagin–Thom
construction, and no MU or formal-group universality is presumed.

The classical odd-primary calculation is Milnor, §4, Theorems 4–5, p.519; the multiplicative Adams and parameter compatibility assertions here are additional proof targets.

The odd-primary comodule and Adams API includes:

- The triangular lifts give an algebra and comodule comparison, retaining the Thom product.
- The Ext algebra generators and complete filtration determine all additive and product extensions at each odd prime.

**Checks.**

- At p=3, v₀ has bidegree (1,1) and stem 0, while v₁ has (1,5) and stem 4; the degree-four C generator is absent because 2·1+1=3.
- At p=5, v₁ has stem 8 and C retains its degree-four generator; 2·1+1=3 is not a power of 5.
- At p=3 the series ∏(1−t^(4k))⁻¹ of C over 2k+1≠3^j begins 1+t⁸+t¹²+⋯, with no t⁴ term, while H₄(MSO;F₃) is one-dimensional: its class is ξ₁∈P_* of degree 2(3−1)=4. A series over every k≥1 would count degree four twice.

*Needs:* B4.7; CharacteristicClasses C3.3 and C3.6; GeneralizedCohomology G3.9 and G5.4. No geometric PT input is used.

### 6.5 Rational and odd-local oriented generators (B6.1)

Prove rational ΩSO_*≃Q[CP2,CP4,…], with generator degrees4j and
partition-indexed products, through stable BSO rational homology and
B5 PT. Use G5's finite Thom Hurewicz range and degreewise stable
comparison; then prove multiplication and spanning. Establish degreewise
finite generation by finite-type Thom homology and the stable Serre-class
comparison before using arithmetic/completion arguments. Using B4.7–8,
compute every odd-primary Hurewicz indecomposable lattice and its top
Pontryagin Newton functional. Prove the Milnor–Novikov local generator
criterion: in degree4k its gcd is p when 2k+1 is a power of p, and
a unit otherwise. Give geometric polynomial generators with that gcd
as actual bordism representatives. Construct the complex (1,1) Milnor
hypersurface H_C(m,n) as the zero locus of `Σ z_i w_i` in the same
CKG/G projective carriers CP^m×CP^n, a section of O(1,1), for m,n≥2.
Give representative descent, holomorphic regularity, actual smooth compact
subtype/normal-line charts and the tangent Chern formula; this concrete
carrier is owned here, independently of B4.6's real one. For m+n=2k+1
prove its Pontryagin Newton number `s_k=−binom(m+n,m)`, while
CP^(2k) has s_k=2k+1 (Milnor–Stasheff, Problems 16-C–E,
TeXromancers edition, pp.203–204). Prove the arithmetic gcd of binom(N,j),
0<j<N, is p if N=p^r and1 otherwise; indices j=1,N−1 contribute
N, supplied by CP^(N−1), so no false hypersurface formula at m=1
is used. Form the explicit integral Bézout combinations and choose their
orientations to give the Milnor generator number. Prove multiplicative
independence/spanning locally; item2 combines these odd-local
calculations with its 2-primary Wall lattice. Establish absence
of odd torsion directly from B4.8, before the Wall/transfer conclusions;
neither MU torsion-freeness nor Quillen universality is imported. At a fixed finite
oriented Grassmannian retain possible Euler classes: varying only the
complement rank of oriented2-planes does not give the stable BSO
partition count. Prove the signature genus additive, multiplicative and
bordism invariant by Thom's argument (the boundary of a compact oriented
manifold has signature zero, from the Lagrangian image of H^(2k)(W;ℝ)), and
consume IndexTheory I7.2's `sign(M)=⟨L(TM),[M]⟩` rather than proving
the signature theorem again; compute CP2 signature1 and the rational degree8
basis CP4,CP2×CP2. Finite kernel/cokernel requires the stated finite-type
hypotheses, not only an isomorphism after tensoring with Q.

Its API includes:

- The complex-bilinear incidence equation descends to a section of 𝒪(1,1), and its zero locus has the specified complex orientation.
- The tangent-normal sequence and complex-to-real Newton comparison give integral characteristic numbers and their localization gcd.

**Checks.**

- Incidence on (e₀,e₁) is 0 and on (e₀,e₀) is 1; for v=w=(1,i,0), the bilinear value is 0 while the Hermitian value is 2.
- H_C(2,3) has complex dimension 4 and Pontryagin Newton number −binom(5,2)=−10.
- CP⁴ has Newton number 5; gcd(5,10)=5, whereas CP² has 3 and generates the degree-four lattice.
- H_C(1,1) is CP¹: its Chern Newton number is +2, not −2, explaining the m,n≥2 hypothesis.

*Needs:* B4.7–B4.8; B5.4; B1.6; CharacteristicClasses C3; GeneralizedCohomology G3.9 and Layer 5 stable Hurewicz; ComplexKahlerGeometry K7.1; IndexTheory I7.2.

### 6.6 Wall calculation and integral SO ring (B6.2)

Construct Wall cycles with an actual integral lift of w1, classified by
the homotopy pullback BO→RP∞←S1 and the designated determinant
line isomorphism. Construct the cut-at-a-regular-point operation to SO
bordism, the exact sequence ΩSO --2→ΩSO→W→ΩSO[−1], its
relative/space version. Realize the determinant pullback over S1 as
the mapping torus of the designated orientation-reflection automorphism ρ
of the universal oriented bundle, and construct its Thom spectrum MW as
`cofib(1−ρ:MSO→MSO)`, with the actual cut/boundary sign. Through
B5 and explicit geometric orientation-reversal witnesses, prove ρ acts
as−1 on every ΩSO_*(X,A), giving the displayed multiplication2 exact
sequence from the actual mapping-torus cofiber and geometric2-action. Compute the S1 Wang/Serre sequence
with its actual monodromy and lifted universal w_i classes, then use
the Thom comparison to construct
`H*(MW;F2)≃H*(MO;F2)/(w1²)` as A-modules. Prove all Steenrod
compatibility through the actual Thom map, not solely a graded dimension
count. Combine this with Wall's free direct summand to prove the point
coefficient forgetful map W→ΩO injective; it is not the definition of every
space-level Wall group as a subset of ΩO(X). Prove Wall's actual
cohomological calculation before the polynomial presentation. Separate
the geometric square-zero cut derivation ∂_1 on W from the degree−2
graded-dual derivation ∂_2 on C dual to δ_2=multiplication by w1²
on the transported H*BO Thom module R. On the polynomial dual basis
prove ∂_2σ(1)=0, ∂_2σ(2)=1, ∂_2σ(i)=σ(i−2) for i>2 and
the Leibniz rule; ∂_2 is not a chain differential (∂_2²σ(4)=1).
Prove δ_2 injective, construct τ_i in ker∂_2 for i not a power of2
with leading σ(i), and include σ(1) and σ(2^j)² in the kernel.
Prove the triangular greatest-term description of **imδ_2 in R**
(Lemmas8–12), not an impossible restriction on the surjective ∂_2.
Pin Wall's old braces `{a,b}=binom(a+b,a) mod2`, in particular the
τ_(2i) coefficient `{i−k,2k−i−1}=binom(k−1,i−k)` for
nonnegative indices, with his explicit admissible i,k choices. Show (w1)^2 H*BO·U
is a free direct summand in B4's A-free H*MO (Theorem1), and identify
the ker∂_1/im∂_1 dual with the mod2 Pontryagin-number subspace
(Lemma13). Prove CP^n∼_O(RP^n)^2 by its full SW-number calculation
(Lemma7). Use these explicit summand/detection statements and the
cofiber comparison to prove W→MO injectivity and the algebra below;
listing Wall's coefficient conclusion does not discharge these targets.
Choose the Wall-adapted unoriented polynomial generators Y: for
k≥1 not a power of2, write k=2^(r−1)(2s+1), r≥1,s≥1, and use
Dold P(2^r−1,2^r s) in degree2k−1 and its reflection mapping
torus Q in degree2k. For powers2 use RP^(2^j). Construct their free
C2 quotient/mapping-torus smooth carriers and actual characteristic
classes; compare this generator system with B4's Milnor/RP system.
Prove W=F2[Y_(2k),Y_(2k−1) : k not a power of2;
Y_(2^j)^2 : j≥1], with δY_(2k)=Y_(2k−1), δodd=0 and
δY_(2^j)^2=0. Prove H(W,δ)=F2[Y_(2k)^2:k≥1].
Combine item1's odd-local generator calculations with this 2-primary
lattice to obtain the integral free quotient Z[h_(4k)].
Construct torsion-free oriented generators h_(4k) with
forget(h_(4k))=Y_(2k)^2 and top Pontryagin Newton number ±p
when2k+1 is a power of a prime p, and ±1 otherwise. Prove there
is no odd torsion or order4 and the integral SO characteristic-number
converse using both Pontryagin and SW numbers. Give the complete
graded ring as the pullback of Z[h_(4k)] and kerδ⊂W over
H(W,δ), using h_(4k)↦[Y_(2k)^2] after mod2 reduction. Prove
this presentation and its actual multiplication, including nonzero
torsion products; do not replace it by a direct product of free and
torsion rings or infer it from rational coefficients.

The coefficient calculation follows Wall, Lemmas 7–13 and Theorem 1, pp.292–311; the space-level cofiber and structure transport are constructions here, not consequences of a point-only injectivity theorem.

The Wall-cycle, cut and generator API includes:

- A Wall cycle retains its integral determinant lift; pullback, disjoint union and products preserve that chosen lift.
- Cutting realizes the connecting map of the mapping-torus cofiber, and the point injection into MO is proved separately.
- The two derivations have the stated distinct degrees; the polynomial and pullback presentations preserve multiplication.

**Checks.**

- On RP², the nonzero w₁ cannot lift to H¹(RP²;ℤ)=0, so an arbitrary unoriented cycle is not a Wall cycle with that lift.
- On the oriented point the reflection acts by −1, so 1−ρ=2 on ℤ; replacing it by 1+ρ would give zero.
- The dual derivation satisfies ∂₂σ₄=σ₂ and ∂₂²σ₄=1, whereas the cut differential satisfies ∂₁²=0.
- In the first torsion degree, δY₆=Y₅ and δY₅=0; Y₅²=δ(Y₆Y₅) is still nonzero in the polynomial Wall algebra. This distinguishes nonzero torsion products from a square-zero torsion ideal.

*Needs:* B4.3–B4.6, B4.8 and B6.1; B5.4; B1.5 mapping tori and quotient adapters; CharacteristicClasses C1–C3.

### Examples

H_R(2,4) has Newton number 1 modulo two; H_C(2,3) has Pontryagin Newton number −10.

### Dependencies

Layers 2–5; CharacteristicClasses C3.6 and C7.3a; GeneralizedCohomology G3.9 and G5.4; IndexTheory I7.2.

## Layer 7: ABS and the low Spin comparison

### 7.1 Geometric ABS and real Dirac comparison (B3.0)

**Geometric ABS genus and Dirac comparison.** Before any coefficient
classification construct α_n(X,A):ΩSpin_n(X,A)→KO_n(X,A) from B5's
structured Pontryagin–Thom comparison and G5.5's actual multiplicative
ABS orientation MSpin→KO. Prove naturality, witness invariance,
relative exact-sequence and product compatibility; write α(M)∈KO_n
for its point specialization. Construct here, once, the connective ABS
map D:MSpin→ko, ko=`spectrumConnectiveCover KO 0`: MSpin is connective
(B5.4c), so G3.8's coreflection lifts G5.5's ABS orientation through
ko→KO, uniquely up to homotopy, and the lift is a map of homotopy ring
spectra. B3.4 and B6.6 consume this D.
Construct spinABSDiracIndexComparison for every closed smooth Spin
n-manifold: α(M) is the real Clifford-graded analytic index of its
untwisted Spin Dirac operator. Consume SpinGeometry's
`realCliffordSpinorBundle`, `realSpinDiracClosedRealization` and
`realSpinDiracIndexClass`: these use the actual real H1/L2 module and
positive external Cl_n action, not the complex Hermitian bundle or
ordinary integer index. Identify the normalized principal symbol
with G5.5's ABS Thom family, including tangent/normal duality,
chirality, stabilization and the actual Bott/Morita sign adapters.
Prove the embedding/excision comparison in this real Clifford-graded
Spin-symbol case by extending Index I2.5's analytic excision and I5.4's complex embedding argument
using the real Clifford-equivariant normal Bott operator constructed below,
SpinGeometry's real Dirac/symbol and local regularity APIs, and G5.5's
realMixedCliffordIndexClassification and realNegativeCliffordFamilyIndex. This is a comparison theorem owned here, not an
asserted real-index consequence of an integer complex-index formula.
Construct the fibrewise normal Bott insertion on an actual tube,
with G5's ordered Cl(c,0)⊗Cl(0,c) exterior-module Morita cancellation
retaining the external KO_n degree. Prove its Gaussian zero-mode
reduction, complement invertibility and bounded-transform homotopies,
the supported extension/excision square, and independence of the
embedding, tube and ambient stabilization. Compare that actual
Fredholm class with the PT collapse and normal ABS Thom class.
Include Spin-isometry naturality, metric/connection independence,
bordism invariance, products and orientation reversal. Retain every
dimension, including the mod2 KO indices invisible to complexification.
B6 owns the further equivariant associated-family comparison used by
its projective transfers; equality on point indices does not supply it.

Construct spinABSComplexificationGenus for closed Spin4k-manifolds:
`c(α(M))=⟨Â(TM),[M]⟩·u^(2k) ∈ KU_(4k)`, with TopK's chosen u.
Build the spin-specific Thom-character square from G5.5's complexified
ABS class and CC C6's character/pushforward machinery: the normalized
correction is `ch(c(U_ABS(ν)))=U_HZ(ν)·Â(ν)^−1`, with the period
powers retained. Prove it from the Spin-character/Koszul representative
and the fixed ordinary Thom unit, not division by a possibly vanishing
Euler class on M. Prove the universal correction using finite-rank
Spin classifiers, their rational torus restriction, normalized Spin
characters and compact finite approximations as in CC C6, then pull
back to the actual normal bundle. Apply the KU pushforward to an embedding with
8j-dimensional ambient space, use Â(ν)Â(TM)=1, and compare the
rational coefficient character. CC's `ch(u)=−v` gives
`ch(u^(2k))=v^(2k)`, so no sign is discarded. Since KU_(4k)=Z and
its rational character is injective, obtain the displayed integral
equality and integrality of this genus. These constructions use no
low bordism table, K3 bordism classification or transfer-kernel theorem.

The geometric genus and connective lift API includes:

- The transformation respects the fixed Spin normal data, pair boundaries, products and orientation reversal.
- The real Clifford comparison preserves KO degree, while complexification gives the stated integral Â genus in dimensions divisible by four.

**Checks.**

- The positive point has genus +1 and the negative point −1; the empty cycle has genus 0.
- The nonbounding Spin circle maps to η in KO₁=ℤ/2; its complexification vanishes in KU₁, so a complex-only comparison cannot detect it.
- On the complex-oriented K3, −p₁/24=48/24=2 and c(a)=2u², giving α=a; on K3×K3, α=a²=4b.

The ABS Thom class is Atiyah–Bott–Shapiro, §§10–11; the real geometric-to-analytic
comparison here is constructed using the named Spin, Index and spectral suppliers.

*Needs:* B5.4; GeneralizedCohomology G3.8 and G5.5; SpinGeometry G5.0 and G6.0; CharacteristicClasses C6; TopologicalKTheory T5–T7; IndexTheory I2.5 and I5.4; PseudodifferentialOperators P5–P6.

### 7.2 Comparison with connective KO below degree eight (B3.4)

Prove that B3.0's D:MSpin→ko is an isomorphism on π_n for n<8 and
onto for n=8, from its actual Thom/cohomology and Steenrod calculation.
The comparison below degree eight is Anderson–Brown–Peterson's. Its
2-primary input, that H*(MSpin;F2) is induced up from A(1) on F2 plus a
module vanishing below degree eight, so that the Adams E₂-terms of MSpin
and of ko both equal Ext over A(1) of F2 in stems below eight, is
Beaudry–Campbell, Theorem 5.1.1 and Corollary 5.1.2, p.42, with
H*ko=A//A(1) at their Remark 3.2.2, p.18; the resulting groups π₀–π₄
of MSpin, namely ℤ, ℤ/2, ℤ/2, 0, ℤ, are the MSpin row of their
Figure 31, p.41.
Compute H*(BSpin;F2) and H*(MSpin;F2) on the stable classifiers from
B4's operations and CC's universal Spin classes, through the actual
Bμ2→BSpin→BSO Serre sequence, B4.2's Steenrod-compatible
transgressions, the Thom comparison and degreewise Milnor maps; resolve
products and extensions. This full A-module calculation is owned here,
not presumed from an unwritten CC Spin-ring theorem. Prove H*ko=A//A(1),
A(1)=⟨Sq1,Sq2⟩, using G's actual connective model, its
ordinary-cohomology/covers comparison and the operation action. Compute
D*:H*ko→H*MSpin on the Thom class and its degree counts below9.
B6.6 consumes these calculations. Consume
B4.2's mod2 Adams convergence and G3.9's finite-generation completion
comparison. Own the odd-primary Spin coefficient ring and KO comparison
here. Consume StringOrientation S5.3's equivalence MSpin[1/2]≃MSO[1/2],
proved there from the K(ℤ/2,1) fibre of BSpin→BSO, DGFloer Layer 1
items 2 and 4 and CharacteristicClasses C2's Thom isomorphism, with no
BordismFormalGroups input; S5.3's Hovey splitting, which uses
BordismFormalGroups F3–F5, is not consumed. Its localization
MSpin_(p)≃MSO_(p) at each odd p transports B4.8's comodule-algebra
splitting, Adams E₂ algebra and p-local polynomial ring to MSpin: the
forgetful map π_*MSpin_(p)→π_*MSO_(p) is a ring isomorphism. Use it
with the independent oriented coefficient ring from B6.1–2. First use B1.7's quartic K3 carrier,
c1=0,c2=24,p1=−48 and signature−16; B3.0 computes its complex index2.
Use B3.0's spinABSComplexificationGenus: p1=−48 gives Â(K3)=2,
hence c(α(K3))=2u². TopK's c(a)=2u² and injectivity of
c:KO4→KU4 give α(K3)=a, before any low bordism classification.
B3.0's spinABSDiracIndexComparison identifies this geometric genus
with the supplied analytic index. At odd p, signature−16
makes K3 a unit generator in degree4; α(K3)=a gives the isomorphism.
Degree0 follows the actual ring unit and the other degrees below8
vanish on both sides by these independent tables. In degree8,
α(K3×K3)=a²=4b is onto since4 is a unit at odd p. Combine these
prime comparisons to prove the low geometric KO-index theorem;
none of its inputs uses the B3 coefficient table. ABS is not asserted
a stable equivalence in every degree. Hence
signature/16 sends complex K3 to −1; orientation reversal gives the
displayed positive ΩSpin_4 generator for σ/16; its ABS value is −a.
For a closed Spin four-manifold M, B3.0's spinABSDiracIndexComparison
identifies α(M) with SpinGeometry's `realSpinDiracIndexClass`,
SpinGeometry G6.7 gives `realSpinDiracIndexClass = α_ℍ·a` for the
quaternionic index α_ℍ, and IndexTheory I7.5's integral equality gives
σ(M)=−16α_ℍ. Hence α(M)=−(σ(M)/16)a. Rokhlin's divisibility of σ(M) by
16 is I7.5's Rokhlin theorem, consumed rather than proved again. As a consistency check of the sign conventions, B3.0's
complexification genus with c(a)=2u², Â₄=−p1/24 and IndexTheory
I7.2's σ=⟨p1,[M]⟩/3 give `2k=⟨Â(TM),[M]⟩=−σ(M)/8` for α(M)=k·a, the
same value; on complex K3, σ=−16 gives k=1, matching α(K3)=a above.
Use the below8 ABS isomorphism and the chosen K3 orientation to prove
both directions of the degree-four classification.

**Checks.**

- At degree 0 the comparison sends the positive point to 1 in ko₀=ℤ.
- At degree 4 the complex-oriented K3 gives α=a and signature/16=−1; reversing its orientation gives −a and +1.
- In degree 8, K3×K3 maps to 4b, which generates after localization at every odd prime but not at 2. The separate 2-primary argument is necessary.
- For every odd p, positive cohomology of B(C₂) over F_p vanishes, whereas at p=2 its degree-one class is nonzero. Thus the odd comparison does not identify Spin and SO at 2: π₁MSpin=ℤ/2 while π₁MSO=0.

*Needs:* B3.0 and B1.7; B4.2, B4.7–B4.8; B6.1–B6.2; StringOrientation S5.3 (its equivalence MSpin[1/2]≃MSO[1/2]); CharacteristicClasses C3; GeneralizedCohomology G3.9 and G5.4; TopologicalKTheory T5–T7; SpinGeometry G6.7; IndexTheory I7.2 and I7.5.

### Examples

The complex-oriented K3 has Â=2 and α=a; reversing orientation gives α=−a.

### Dependencies

Layers 4–6 and B1.7; StringOrientation S5.3; GeneralizedCohomology G3.8–G3.9 and G5.5; SpinGeometry G5.0, G6.0, G6.7; TopologicalKTheory T5–T7; CharacteristicClasses C6; IndexTheory I2.5, I5.4, I7.2, I7.5; PseudodifferentialOperators.

## Layer 8: low geometric classifications and fillings

### 8.1 Spin-surface quadratic refinement (B3.2(b))

Consume SpinGeometry's actual two circle
lifts (G6 item 5: the trivial Spin(1)=ℤ/2 cover and the connected double
cover of the oriented frame bundle) and all Spin structures on a closed
surface Σ (G4.3 for existence, G4.4 for the H¹(Σ;F₂)-torsor). Construct the
induced quadratic form q on H1(Σ;F2) by restricting the Spin structure
to embedded curves with their framing from Σ, with q=0 on a curve
bounding an embedded disc and q=1 on the Lie-framed circle of the
product torus. Prove the circle-framing rule, the polarization
q(x+y)=q(x)+q(y)+x·y with the mod2 intersection pairing, nonsingularity
of that pairing by mod2 Poincaré duality, naturality under Spin
diffeomorphisms and boundary compatibility for collared surfaces.
For a closed Spin surface this is the dimension-two case of Atiyah,
Theorem 5 and its proof, pp.59–60: with a Spin structure fixed, the
quadratic function takes the class dual to an embedded circle to the
Spin-bordism class of that circle with its induced Spin structure, and
its bilinear form is the intersection pairing; Atiyah, Theorem 2, p.48,
is the same function on square roots of the canonical bundle.

Its API includes:

- The refinement is natural under Spin diffeomorphisms and has the intersection pairing as polarization.
- Restriction to a bounding curve gives value 0, while the Lie-framed torus generators give value 1.

**Checks.**

- A disc boundary has q=0, excluding a convention that calls the bounding circle nonbounding.
- The Lie-spin torus has q(a)=q(b)=q(a+b)=1 and Arf 1.
- S² has H₁=0 and Arf 0; disconnected surfaces use the orthogonal direct sum.

*Needs:* §1.1 (GeometricTopology Layer 4.3.1); SpinGeometry G4.3–G4.4 existence and torsor of lifts on Σ, and G6 item 5 circle and torus lifts; AlgebraicTopology Layer 6 H₁ and mod2 duality. No bordism coefficient calculation is used.

### 8.2 Spin-surface filling classification (B3.2(c))

Use B3.2(a) (GeometricTopology Layer 4.3.1), B3.2(b) and surgery on q-zero curves to
prove ΩSpin_2≃F2 by Arf(q): realize a q-zero Lagrangian by disjoint
embedded curves, attach the corresponding two-handles to Σ×I and cap
the resulting spheres; conversely, the kernel of H1(∂W;F2)→H1(W;F2) for a
compact Spin three-manifold W is a q-zero Lagrangian, by relative
duality and extension of the framing, so the boundary has Arf zero. The
product Lie-spin torus has q(a)=q(b)=1, hence Arf1, and generates. This
is the degree2 coefficient; a nonsingular algebraic quadratic form alone
is not the geometric bordism theorem.

Compare Atiyah, §4, Proposition 4.1 and Theorem 3′, p.58: his
Spin-boundary criterion uses the mod2 Spin index and yields the count
of bounding Spin structures. Here B3.2(b)’s geometric quadratic refinement,
the realization of its q-zero Lagrangian and the actual surgery filling
are constructed from the stated geometric suppliers; the algebraic
classification alone is not cited as a proof of this filling theorem.

**Checks.**

- The sphere has zero H₁ and bounds a Spin ball, giving Arf 0 on both sides.
- A torus refinement with q(a)=q(b)=0 has a q-zero line and the corresponding handlebody filling.
- The product Lie-spin torus has Arf 1, so it cannot be the entire Spin boundary; two copies have Arf 0 and admit the surgery construction.

*Needs:* §1.1 (GeometricTopology Layer 4.3.1) and §8.1; Layers 2–3; GeometricTopology Layer 1 handles; AlgebraicTopology Layer 6 relative duality.

### 8.3 Spin three-manifolds (B3.3)

Prove ΩSpin_3=0 from B3.4's below8 ABS comparison, π₃ko=0
and B5's geometric PT inverse: GeneralizedCohomology G5.4 identifies ko
with G3.8's connective cover τ_(≥0)KO, so π₃ko=π₃KO, and TopologicalKTheory
T7's KO coefficient in degree −3 is 0. The value π₃MSpin=0 is the
stem-three entry of the MSpin row of Beaudry–Campbell, Figure 31, p.41;
the comparison behind it is B3.4's, with the locators given in 7.2. Construct the specified Lie-spin T3 filling
as the E(1) fibre complement in B1.7; use its boundary Spin identification
and complex-oriented signature −8. Distinguish its induced framing
from the Lie framing. Let η∈π₁S be the class of the circle with its Lie
(left-invariant) framing under B5.5's comparison with StringOrientation
S2.3's Ω^fr_n≅π_nS; it is the generator of π₁S (Freed, *Bordism: old and
new*, Lecture 5, (5.57), p.45). Prove that η³=12ν≠0 in π₃S≅ℤ/24, with
StringOrientation S2.3's generator ν (Hatcher, *Algebraic Topology*,
§4.2, p.385). Route: B4.2's mod2 Adams spectral sequence of the sphere
has E₂ spanned in stems at most five by h₀ⁱ (stem0), h₁, h₁², and h₂,
h₀h₂, h₀²h₂=h₁³ (stem3), stems4 and5 being zero, so no differential
leaves or enters stems1–3 (a differential from h₁ would hit the
h₀-tower, which detects π₀S=ℤ); η≠0 because forgetting the framing sends
the Lie-framed circle to the nonbounding Spin circle, nonzero in
ΩSpin_1≅ko₁=ℤ/2 by B3.4, so h₁ detects η and h₁³≠0 detects η³; and
2η=0 gives 2η³=0, so η³ is the element 12ν of order two. By B5.4c's
external products the product Lie framing of T³ represents η³, although
its Spin image is zero. A signature-zero Borromean
trace does not identify the specified Lie Spin structure.

**Checks.**

- S³ with its unique Spin lift bounds the Spin D⁴ and has class 0.
- The specified Lie-spin T³ bounds the signature −8 complement, so its Spin bordism class is 0 despite its nonzero product stable framing.
- In framed coefficients the product represents η³=12ν, of order 2 in ℤ/24, while its KO image lies in KO₃=0. Forgetting a frame is not an injective invariant.
- The 2-primary relation η³=4ν, read in ℤ/24, would give an element of order 6, not 2: 4ν generates the subgroup of order 6. Only 12ν has order two, and its image in the 2-component ℤ/8 is four times the generator, matching h₀²h₂.

*Needs:* B3.4, B4.2, B5.4–B5.5 and B1.7; StringOrientation S2.3 for Ω^fr_n≅π_nS, π₃S≅ℤ/24 and ν; TopologicalKTheory T7 KO coefficients; GeneralizedCohomology G3.8 and G5.4 connective cover.

### 8.4 Low coefficient tables and three-dimensional parallelization (B3.1)

Prove the coefficient tables in degrees0–4, including the map and inverse
on the displayed generators:

| n | ΩO_n | ΩSO_n | ΩSpin_n |
| --- | --- | --- | --- |
| 0 | F2, one point | Z, positive point | Z, positive Spin point |
| 1 | 0 | 0 | F2, nonbounding Spin circle |
| 2 | F2, RP2 | 0 | F2, odd-Arf Spin torus |
| 3 | 0 | 0 | 0 |
| 4 | F2², RP4 and RP2×RP2 | Z, CP2 | Z, a Spin K3 with reversed complex orientation |

Give nullbordism witnesses for the zero entries and bordism-invariant
detection plus spanning for the nonzero entries. The zero entries of the
O and SO columns are the headlines `closedManifold_isBoundary`: for n=1
and n=3 every closed smooth n-manifold is diffeomorphic to the boundary
of a compact smooth (n+1)-manifold; and
`closedOrientedManifold_isOrientedBoundary`: for 1≤n≤3 every closed
oriented smooth n-manifold is, by an orientation-preserving
diffeomorphism, the outward-first oriented boundary of a compact oriented
smooth (n+1)-manifold. Both are stated on Tau Ceti's boundary charts
`TauCeti.boundaryChartedSpace`; the second also asserts the smooth-manifold
structure of the boundary, which `TauCeti.isManifold_boundary` provides,
and uses `TauCeti.boundaryOrientation`. ΩO_3=0 is Thom, after
Théorème IV.12, p.79, and ΩSO_n=0 for 1≤n≤3 is his Théorème IV.13,
p.81, which attributes n=3 to Rokhlin. The Spin column in degrees0–4,
ℤ, ℤ/2, ℤ/2, 0, ℤ, is the MSpin row of Beaudry–Campbell, Figure 31, p.41.
In ΩO_4 prove
[CP2]=[RP2×RP2] using the full Stiefel–Whitney number comparison.
The O column consumes B4/B5's MO calculation and geometric PT. For
the SO column, degrees0,1 use points and oriented circle disks. In
degrees2,3 use B4's Wu calculation to prove every oriented source
is Spin; every surface admits an Arf-zero refinement and B3.2(c)'s
surgery gives its filling, while B3.3's Spin3 theorem gives the
dimension3 filling. For ΩSO4 use B6.1's rank/generator computation
and B6.2's integral Wall presentation, whose degree4 torsion branch
is zero and whose h4 has Pontryagin Newton number±3. Compare CP2
by its signature1 to obtain the integral generator and inverse.
Neither B6 input uses this low-group table. Rational Hurewicz alone
cannot establish the absence of2-torsion or an integral index.
**Oriented three-manifold parallelization.** Prove that every oriented smooth Hausdorff
second-countable three-manifold, with boundary allowed and without a
compactness or connectedness assumption, has a smooth orientation-preserving
vector-bundle isomorphism `TM≃M×ℝ³`. Construct its actual three vector
fields, their pointwise basis and smooth inverse; for a chosen Riemannian
metric obtain an oriented orthonormal frame by smooth Gram–Schmidt.
This is an honest rank-three trivialization. The closed case is
Benedetti–Lisca, *Framing 3-manifolds with bare hands*, arXiv:1806.04991v2,
Theorem 1, p.1; their §2.1, pp.2–3 describes the Wu/Spin proof.
The boundary, noncompact and componentwise extensions are proved here
by the compact-neighbourhood and obstruction arguments below.

The headline `orientedThreeManifold_parallelization` uses a chosen
`TauCeti.IsOrientedAtlas` on the native half-space model of dimension three.
It produces a pointwise `Module.Basis` of the native `TangentSpace`, with
positive determinant after differentiation of every chart in that atlas.
The map from M×ℝ³ to `TangentBundle` sends (x,c) to the linear combination
of the frame with coefficients c; its inverse sends a tangent vector to
its basepoint and basis coordinates. Both maps are smooth and are inverse
by `Module.Basis.equivFun`; no frame or trivialization is assumed.

For a closed source use the preceding Wu/Spin conclusion. Extend w₂=0
to noncompact sources by testing against every mod2 singular two-cycle,
whose support is compact. Consume B1.6's compact smooth codimension-zero
neighborhoods and collared doubles: place that support in the interior
of such a neighborhood and restrict the closed double's vanishing w₂
back to it. Field-coefficient UCT and naturality then give w₂(TM)=0.
Handle boundary by a collared oriented double of M and restriction;
prove the tangent-bundle comparisons through these collars. This uses
closed-manifold Wu duality only on the compact doubles.

Choose the actual Spin lift through SpinGeometry G4. Consume
SpinRepresentations L7's native Hamilton-quaternion comparison and its
topological refinement `Spin(3)≃S³`; derive π₀,π₁,π₂=0 using the sphere
homotopy/Hurewicz interfaces. Let M°=M∖∂M be the interior of M, which is
M itself when ∂M is empty: a boundaryless Hausdorff second-countable
smooth three-manifold whose inclusion into M is a homotopy equivalence
(GeometricTopology Layer1.1). On the at-most-three-dimensional CW model
of a smooth triangulation h:|K|→M° (a homeomorphism satisfying
`TauCeti.IsSmoothTriangulation`, which exists by GeometricTopology Layer11.3's
Whitehead triangulation theorem and is infinite when M° is not compact;
|K| carries the pinned CW structure `AbstractSimplicialComplex.realizationCWComplex`,
defined for every simplicial complex on a linearly ordered vertex type, with
one n-cell for each face with n+1 vertices; K is countable and
locally finite because M° is second countable and locally compact),
use CC's numerable-principal-bundle classification and AT8's relative
obstruction construction to build a section of the pullback of this Spin
principal bundle over successive cells. Transport the trivialization back
along the homotopy equivalence |K|→M°→M, using bundle homotopy invariance
over the paracompact M. Its associated
SO(3) frame trivializes TM continuously. Smooth its three sections by
locally finite bundle-chart approximation, with a pointwise error bound
keeping the determinant positive; prove the resulting frame and inverse
smooth. Include componentwise assembly. This is a
consequence of the existing Spin and bundle constructions; SpinGeometry's
early lift criterion does not depend on this bordism application.

**Checks.**

- In dimension 0 the O count is 1 modulo two and the SO/Spin signed point count is 1; opposite signs cancel in the latter groups.
- RP⁴ has (w₄,w₂²) evaluations (1,0), while RP²×RP² has (1,1), so the two degree-four O generators are independent.
- CP² has signature 1 and SW-number vector (1,1), matching RP²×RP² after forgetting orientation; complex K3 has signature/16=−1 in Spin degree four.
- The empty manifold bounds the empty W in every degree. A point does not bound: a compact 1-manifold has an even number of boundary points, with signed count 0, so both nullbordism headlines exclude n=0. RP² has odd Euler characteristic and does not bound, so n=2 is excluded from `closedManifold_isBoundary`; CP² has signature 1 and is not an oriented boundary, so n=4 is excluded from `closedOrientedManifold_isOrientedBoundary`.
- S³ with either orientation is the oriented boundary of D⁴ with the matching orientation, by `TauCeti.boundaryOrientation_neg`; T³ bounds T²×D², and the nonorientable RP²×S¹ bounds RP²×D².
- The coordinate frame on ℝ³ and on the closed half-space has determinant 1, with coordinate maps inverse to each other; negating its first vector gives determinant −1 and fails positivity for the same orientation.
- A countable disjoint union of oriented half-spaces admits the componentwise coordinate frames, each of determinant 1; compactness and connectedness are unnecessary. On the empty manifold the frame and both total-space maps are empty functions.
- The closed half-space ℍ³ has boundary and is not compact, so it has neither a finite triangulation nor B1.5's compact relative one; the obstruction route runs on its interior ℝ²×(0,∞)≅ℝ³, whose smooth triangulation is infinite and locally finite, and the inclusion of the interior is a homotopy equivalence of contractible spaces. For the solid torus S¹×D², and for S¹×[0,1)×ℝ, the interior and the manifold are both homotopy equivalent to S¹; the closed unit ball D³ is compact, yet its interior's triangulation is infinite.

*Needs:* B2.4; §8.2, B3.3–B3.4; B4.3–B4.6; B6.1–B6.2; B1.5–B1.6; GeometricTopology Layers 1.1 and 11.3; Tau Ceti `AbstractSimplicialComplex.realizationCWComplex` and `TauCeti.IsSmoothTriangulation`, and for the nullbordism headlines `TauCeti.boundaryChartedSpace`, `TauCeti.isManifold_boundary`, `TauCeti.boundaryOrientation` and `TauCeti.Manifold.Orientation.IsOrientationPreservingAt`; SpinGeometry Layer 4; SpinRepresentations Layer 7; AlgebraicTopology Layer 8; CharacteristicClasses C1.

### 8.5 Projective boundary constructions (B3.5)

Construct explicit projective bounding manifolds for every positive n:
the disk bundle of γ_C^⊗2 on CP^(n−1) has boundary RP^(2n−1),
through the actual lens-space quotient ±1. The oriented rank3 disk
bundle of Im End_H(γ_H) over HP^(n−1) has sphere boundary
CP^(2n−1), through the twistor S2 bundle and actual homogeneous
comparison. Prove the boundary orientations, dimensions 2n and4n−1,
smooth diffeomorphisms and all induced structures. With the base
HP chart `(1,w)H`, w∈H^(n−1), oriented by (1,i,j,k) in each
coordinate, and imaginary-fibre basis (i,j,k),
orient the latter disk total space by (−1)^n to match the complex
CP boundary orientation; prove this sign from the right-complex basis
(1,j), complex structure given by right multiplication by i, and the
H-linear extension J_ℓ of right-i from the complex line ℓ. The fibre map
qC↦q i q⁻¹ has degree −1: at q=1 the chart q=1+j(x+iy)
has derivative (x,y)↦−2xk−2yj. The horizontal real-complex
comparison contributes (−1)^(n−1), so the total sign is (−1)^n. For n=1 give D2 and D3 separately. Positive-dimensional projective generators elsewhere
must not be used to replace these filling constructions.

For the complex projective bounding construction see Milnor–Stasheff,
§16.3, p.194. Its fibre over HP^(n−1) is S², as the real dimension
difference (4n−2)−(4n−4)=2 requires. The actual homogeneous comparison
and outward-first sign above are proved here. For the real projective
construction, the fibrewise map from the unit sphere of γ_C to that of
γ_C^⊗2, v↦v⊗v, identifies precisely v and −v; it therefore identifies
the boundary with S^(2n−1)/{±1}. Its smooth quotient comparison uses
SmoothBundlesConnections B1.4 (Lee, Theorems 21.10 and 21.13,
pp.544–545 and 549); the chosen disk filling and its orientation are constructed here.

The disk-filling API includes:

- Boundary identifications preserve the selected projective carriers and the computed outward-first orientation.
- Tautological coordinate changes and the homogeneous comparisons transport the same disk bundle and its boundary structure.

**Checks.**

- At n=1 the real-projective boundary is S¹=∂D² and the complex-projective boundary is S²=∂D³.
- At the chart q=1, the Hopf derivative sends (1,0) to −2k and (0,1) to −2j; its oriented determinant is negative, giving fibre degree −1.
- At n=2 the horizontal factor contributes −1 and the fibre factor −1, giving total +1=(-1)²; at n=1 the total sign is −1.

*Needs:* B1.5 disc and sphere bundles; GeneralizedCohomology Layer 4 quaternionic projective carriers; CharacteristicClasses C1–C3; DifferentialGeometry §§2.1–2.2 boundary orientations.

### Examples

The odd Spin torus has Arf 1; the Lie Spin T³ bounds the specified signature −8 complement.

### Dependencies

Layers 1–7; StringOrientation S2.3; SpinGeometry G4; AlgebraicTopology Layers 6 and 8; GeometricTopology Layers 1 and 11.3; Tau Ceti `AbstractSimplicialComplex.realizationCWComplex`, `TauCeti.IsSmoothTriangulation`, `TauCeti.boundaryChartedSpace`, `TauCeti.isManifold_boundary` and `TauCeti.boundaryOrientation`; SpinRepresentations Layer 7; TopologicalKTheory T7; GeneralizedCohomology G3.8, G4 and G5.4.

## Layer 9: exceptional projective geometry

### 9.1 Idempotent Cayley plane (B3.6)

StringOrientation S1.5 owns the Cayley plane OP², the trace-one
idempotents of the exceptional Jordan algebra J₃(𝕆) of 3×3 Hermitian
octonionic matrices, which S1.5 takes to be LieHighestWeight §8.5's
compact real Albert algebra `compactAlbertAlgebra` over the Cayley–Dickson
division octonions `TauCeti.DivisionOctonionReal`, in its fixed
27-coordinate Euclidean topology. S1.5 also owns the compactness of OP²,
its smooth structure as F₄/Spin(9), its cells, cohomology ring and
characteristic classes; consume all of them, and define no second
carrier. There is no module/associative projectivization over O.
On S1.5's OP² construct the three charts on A_ii>0: for the first use
`P(x,y)=vv*/(1+N(x)+N(y))`, v=(1,x,y), with entries v_i star(v_j),
inverse `(A_10/A_00,A_20/A_00)` and the fixed Hermitian coordinate
comparison. Order the two nonpivot indices increasingly in each chart:
chart1 has `(A_01/A_11,A_21/A_11)` and chart2 has
`(A_02/A_22,A_12/A_22)`. Give these charts and **actual** transition
maps; e.g.
first-to-second is `(x,y)↦(x⁻¹,y x⁻¹)` on x≠0. Use the supplied
two-generator associative subalgebra and its conjugation closure for these
identities, rather than regrouping arbitrary triple products. Prove coverage,
chart inverses and smooth transitions, and that these charts make S1.5's
OP² an embedded 16-dimensional submanifold of the 27-dimensional Albert
carrier, with inclusion, tangent and smooth-map criteria on this subset.
That this chart structure is S1.5's smooth structure is B3.7's quotient
comparison. The CW decomposition S⁸∪e¹⁶ with octonionic Hopf attaching map, the ring
H*(OP²;ℤ)=ℤ[u]/(u³) with |u|=8, connectedness and simple connectivity are
S1.5's. Exhibit S1.5's cells in these charts: the projective line is the
trace-one idempotents in the lower Hermitian2×2 corner, with its two
octonionic inverse charts and explicit homeomorphism to S8, and the top
cell is the image of D16 under v=(sqrt(1−N(z)),z_1,z_2), z∈O², N(z)≤1,
taking vv*, whose S15 boundary is the octonionic Hopf map to that S8.
Prove that this characteristic map is S1.5's attaching map in these
charts, so that S1.5's cellular and cup conclusions, including Hopf
invariant1, hold in these coordinates.

Its API includes:

- The idempotent charts cover S1.5's OP² and their inverse transition maps preserve the Jordan equations.
- The cell characteristic maps identify the same manifold with one cell in dimensions 0,8,16.

**Checks.**

- At (x,y)=(0,0), P is diag(1,0,0); its trace and squared trace are 1.
- At (x,y)=(1,0), the first two diagonal entries and their off-diagonal entries are 1/2, and P²=P.
- At (x,y)=(i,j), with i,j the quaternion units (i,0),(j,0) of the pinned octonion basis, v=(1,i,j) and 1+N(x)+N(y)=3, so A_11=1/3, A_01=star(i)/3=−i/3 and A_21=j star(i)/3=k/3; chart1 reads (−i,k), which is (x⁻¹,y x⁻¹) since y x⁻¹=j(−i)=k. The opposite order x⁻¹y=(−i)j=−k would give (−i,−k), so the transition records the order of the octonion product.

The idempotent and projective geometry is Baez, §§3.4 and 4.2; the chart, cell and smooth-structure comparisons are constructed here.

*Needs:* StringOrientation S1.5; LieHighestWeight §§8.4–8.5 compact Albert algebra and division octonions; AlgebraicTopology Layers 4 and 6 cells and cup products; Mathlib finite-dimensional real topology.

### 9.2 Compact automorphisms and Spin isotropy (B3.7)

StringOrientation S1.5 owns F₄, the automorphism group of
`compactAlbertAlgebra`, as a compact connected Lie group of dimension 52,
its smooth transitive action on OP², and its isotropy group at
E_0=diag(1,0,0), a subgroup isomorphic to Spin(9) that acts on the
16-dimensional Peirce complement by the real spin representation; consume
all of these, and construct no second group or Lie structure. Own here the
following comparisons on S1.5's group.

Compare the Lie algebra of S1.5's F₄, a closed subgroup of the general
linear group of the 27-dimensional carrier (LieGroups Layer 2's Lie
algebra of a closed subgroup), with the Lie algebra of compact Albert
derivations: X lies in it exactly when exp(tX) is an automorphism for
every real t, that is, when X is a derivation. The type-F4 comparison is
owned here: compose this Lie(F₄)≃Der(J) identification with LieHighestWeight
Layer 8's `compactAlbertDerivation_complexification` and
`compactAlbertDerivation_killing_negDef`. Connectedness is S1.5's; prove
simple connectivity here from the Spin(9) principal fibration F₄→OP² and
S1.5's cell model. Export the real derivation Lie-algebra isomorphism, its
complexification to split typeF4 and the negative-definite Killing form.
Use LieGroups Layer4's full-faithful simply connected integration
equivalence to prove uniqueness among connected simply connected
real Lie groups with this actual real derivation Lie algebra. No
undefined designated complex F4 group or its real-form classification
is a prerequisite.
The tangent witness of S1.5's transitivity on the Albert carrier is the
supplier's inner derivations on the Peirce tangent space: for
x∈J_(1/2)(E), `4[L_x,L_E](E)=x`, so exponentiating these skew-adjoint
derivations gives elements of F₄ and an orbit map that is a submersion at
E, which the quotient comparison below needs.
Construct the explicit native Spin9 inclusion through the Peirce
decomposition at E_0:
J≃R E_0 ⊕ (R⊕R9) ⊕ S9, S9≃O². The vector Clifford action on O²
for (t,a)∈R⊕O is `(x,y)↦(tx+ay,star(a)x−ty)`; prove the positive
Euclidean Clifford relation and adjointness. S1.5 states that the isotropy
acts on the 16-dimensional complement by the real spin representation;
this roadmap owns this concrete real16-dimensional Cliff(9,0) module with
its pinned volume sign; no designated real Spin9
module is presumed in SpinRepresentations. Pin O's basis to
`(1,0),(i,0),(j,0),(k,0),(0,1),(0,i),(0,j),(0,k)` in the Cayley–Dickson
pair model, R9 to t followed by that basis, and S9 to column0 entries
`(A_10,A_20)=(star(offDiag 2),offDiag 1)`. The lower traceless block
`[[t,a],[star(a),−t]]` acts by twice its Jordan product on this Peirce
space. Prove the ordered positive Clifford volume acts as −id, and
compare its native Clifford lift and Spin action with
`spinGroup (TauCeti.realCliffordForm 9 0)`;
compare the quotient at volume−1 with the corresponding real matrix
factor of SpinRepresentations L7's Cliff(p,q) algebra table.
Verify every Peirce product and faithfulness, so that the native Spin
group acts on J by automorphisms fixing E_0: this is a continuous
injective homomorphism from `spinGroup (TauCeti.realCliffordForm 9 0)`
into S1.5's isotropy group at E_0. Identify its image with that group
from S1.5's theorem, without a second stabilizer computation. The native
group is a Lie group at the pin on the range of `spinGroup.toUnits` in the
Clifford units, with the closed-subgroup smooth structure
`TauCeti.CliffordAlgebra.realCliffordSpinUnitsRangeLieGroup`. Precompose
the homomorphism with the inverse of the topological group isomorphism
`TauCeti.CliffordAlgebra.realCliffordSpinContinuousMulEquivUnitsRange 9`
from `spinGroup` onto that range: the result is a continuous homomorphism
from the range carrier into S1.5's isotropy group, a closed subgroup of
S1.5's F₄ with LieGroups Layer 2's closed-subgroup structure, and it is
smooth by automatic smoothness
(`ContinuousMonoidHom.toContMDiffMonoidMorphism`). Its dimension is 36: the
pinned projection to the special orthogonal range carrier is a local
diffeomorphism
(`TauCeti.CliffordAlgebra.isLocalDiffeomorph_realCliffordSpinToSpecialOrthogonalSmoothRange`),
and the Lie algebra of that carrier is the skew-symmetric 9×9 matrices
(`TauCeti.CliffordAlgebra.realCliffordSpecialOrthogonalLieEquivSo`), which
`CliffordAlgebra.bivectorEquivSo` identifies with ⋀²ℝ⁹, of dimension
binom(9,2)=9·8/2=36 by Mathlib's `exteriorPower.finrank_eq`; on the Spin
carrier itself, `TauCeti.CliffordAlgebra.realCliffordSpinLieEquivQuadratic`
and `CliffordAlgebra.bivectorExteriorEquivQuadraticLieSubalgebra` give the
same count without the projection. An injective Lie-group homomorphism has injective
differential, so the image is a subgroup of dimension 36 in S1.5's isotropy
group, which is isomorphic to Spin(9) and so compact, connected and of
dimension 36; the image is open, hence all of it. This identifies S1.5's Spin(9) with the
native group, and its action on the Peirce complement with the Clifford
module above, volume sign included. Supply inverse continuous/smooth
comparisons on these actual group maps.
Derive from S1.5's transitivity on OP² that S1.5's F₄ acts transitively on
ordered Jordan frames: triples (E₁,E₂,E₃) of pairwise orthogonal trace-one
idempotents with E₁+E₂+E₃=1 (LieHighestWeight §8.5 identifies the
trace-one idempotents with the primitive ones and shows that every complete
orthogonal primitive frame has three members). By S1.5's theorem some
automorphism sends E₁ to E_0. It then sends E₂ and E₃ into the Peirce
0-space of E_0, the Hermitian 2×2 block in the last two indices, whose
trace-one idempotents are ½(1−E_0+X) for X=[[t,a],[star(a),−t]] with
t²+N(a)=1, since X²=(t²+N(a))(1−E_0). These form the unit sphere S⁸ of
the traceless part ℝ⁹=ℝ⊕O of that block, and E₃=1−E_0−E₂ is determined
by E₂. The native Spin group acts on this ℝ⁹ by its vector action
`CliffordAlgebra.spinToSpecialOrthogonal`: the Peirce product of the block
with the Peirce complement is the Clifford action, and an automorphism
acting on the complement by a Spin element x preserves that product only
if it acts on ℝ⁹ by conjugation by x. The vector action is onto the special
orthogonal group of
`TauCeti.realCliffordForm 9 0`
(`CliffordAlgebra.spinToSpecialOrthogonal_surjective_of_posDef` with
`TauCeti.posDef_realCliffordForm_zero`), and SO(9) is transitive on S⁸.
Hence the isotropy group at E_0, identified above with the native group, is
transitive on the frames whose first member is E_0.
Construct the quotient homeomorphism and diffeomorphism F₄/Spin(9)≃OP²
onto B3.6's chart structure from the orbit map at E_0 and
SmoothBundlesConnections B1.4's free proper principal quotient, not an
abstract existence equivalence: the orbit map is smooth into the
27-dimensional carrier, hence into the embedded submanifold of B3.6, and
the tangent witness makes it a submersion at E_0, hence everywhere by
equivariance. Thus the identity of OP² is a diffeomorphism from S1.5's
homogeneous smooth structure to B3.6's chart structure. Give smooth local
sections in the charts, the tangent isotropy comparison and all
chart/homogeneous-carrier compatibility laws.

Its API includes:

- The orbit map at diag(1,0,0) induces a diffeomorphism from S1.5's F₄/Spin(9) onto OP² with B3.6's chart structure, so the two smooth structures on OP² agree.
- The Peirce Clifford module carries the native Spin group of the positive-definite nine-dimensional real Clifford form isomorphically onto S1.5's isotropy group at diag(1,0,0), and that group acts on the Peirce complement by this module, the ordered volume acting as −1.
- S1.5's F₄ acts transitively on the ordered Jordan frames of the compact Albert algebra; its isotropy group at diag(1,0,0) acts transitively on the trace-one idempotents orthogonal to diag(1,0,0), which form an 8-sphere.

**Checks.**

- The identity automorphism fixes diag(1,0,0) and every Peirce component.
- The Clifford vector (t,a)=(1,0) acts as (x,y)↦(x,−y), whose square is +id.
- The vector (0,1) swaps (x,y), again with square +id; it anticommutes with the previous vector, fixing the positive Clifford convention.
- Write C₀ for the t-generator and C₁,…,C₈ for the eight ordered octonion generators above, composing rightmost first. Then C₀C₁⋯C₈ sends (1,0)∈𝕆² to (−1,0). Replacing only C₈ by −C₈ sends it to (1,0), although all generator squares and pairwise anticommutation relations persist; this excludes the opposite-volume representation.
- In the block of the last two indices, X=[[0,1],[1,0]] (t=0, a=1) gives the trace-one idempotent with all four entries 1/2, orthogonal to diag(1,0,0). X=[[1,1],[1,−1]] has X²=2·(1−E_0), and ½(1−E_0+X) squares to ¼(3(1−E_0)+2X), which is not ½(1−E_0+X). So the idempotents form the sphere t²+N(a)=1, not the whole nine-dimensional traceless part.
- The frames (E_0,diag(0,1,0),diag(0,0,1)) and (E_0,diag(0,0,1),diag(0,1,0)) correspond to the antipodal points t=1 and t=−1, a=0, of S⁸. The antipodal map of ℝ⁹ has determinant −1 and is not in SO(9), but the rotation by π in the plane of t and the real part of a lies in SO(9) and exchanges the two points. So ordered frames, and not only unordered ones, form a single orbit.
- The ordered frames fibre over OP² (dimension 16) with fibre S⁸, so they form a 24-dimensional orbit, and the stabilizer of a frame has dimension 52−24=28. The action is therefore transitive but not simply transitive.

*Needs:* B3.6; StringOrientation S1.5; SmoothBundlesConnections B1.4; LieGroups Layers 2 and 4; LieHighestWeight §8.5 derivations, primitive idempotents and frames; SpinRepresentations Layer 7; Tau Ceti `TauCeti.CliffordAlgebra.realCliffordSpinUnitsRangeLieGroup`, `TauCeti.CliffordAlgebra.realCliffordSpinContinuousMulEquivUnitsRange`, `TauCeti.CliffordAlgebra.isLocalDiffeomorph_realCliffordSpinToSpecialOrthogonalSmoothRange`, `TauCeti.CliffordAlgebra.realCliffordSpecialOrthogonalLieEquivSo`, `TauCeti.CliffordAlgebra.realCliffordSpinLieEquivQuadratic`, `CliffordAlgebra.bivectorEquivSo`, `CliffordAlgebra.bivectorExteriorEquivQuadraticLieSubalgebra`, `CliffordAlgebra.spinToSpecialOrthogonal_surjective_of_posDef`, `TauCeti.posDef_realCliffordForm_zero` and `ContinuousMonoidHom.toContMDiffMonoidMorphism`; Mathlib `exteriorPower.finrank_eq`.

### 9.3 Normal Bott comparison and sign witness (B3.8)

StringOrientation S1.5 owns w₂(OP²)=0 and the unique Spin structure,
p₁=p₃=0, p₂=6u, p₄=39u², the Euler class 3u², χ=3, signature 1 and the
orientation ⟨u²,[OP²]⟩=1, and the unique String lift class obtained from
S1.3 with H⁴(OP²;ℤ)=0 for existence and H³(OP²;ℤ)=0 for uniqueness;
consume them in item6's chart coordinates, which item7 identifies with
S1.5's smooth structure. Own here the sign witness that pins
S1.5's generator u in the chart coordinates of item6, independently of
the homogeneous computation S1.5 cites. The tangent isotropy bundle
restricted to OP1=S8 is TS8 plus its normal real8-dimensional
half-spin/Hopf bundle. Construct this normal bundle comparison from the
Peirce charts and S1.5's Spin9 isotropy with its Spin8 subgroup, in
item7's Clifford identification; compare its actual
clutching with TopK T7's Cl(0,8) real Bott unit. Use the complexification
`c(b)=u_KU^4` and CC's top Chern/Newton formula to obtain p2=±6 times
the degree8 generator and e_normal=±1, computing the signs through that
explicit clutching comparison, and prove that the generator so singled
out is S1.5's u, normalized by p₂=6u. Prove that the cup/intersection
computation in item6's cells gives signature1 in the u² orientation;
with IndexTheory I7.2's L-genus theorem, whose geometric proof uses no
bordism coefficient, this recovers p4=39u² from
`(381p4−19p2²)/14175=signature` on the torsion-free carrier, a
consistency witness for S1.5's value, not a second owner of it. Consumers
of the Spin and String data of OP² use S1.5's statements on S1.5's
carrier; no second OP2 is defined here.

For the homogeneous characteristic calculation compare Borel–Hirzebruch, §19, Theorem 19.4; the specified Bott clutching and sign comparison are proof obligations here.

The normal comparison API includes:

- The normal Bott comparison fixes the generator u in the chart coordinates and the induced fundamental class used by every characteristic number.
- The signs of the normal Euler class and of p₂ are computed from the same clutching map, so one convention fixes both.

**Checks.**

- With p₂=6u and p₄=39u², (381·39−19·36)/14175=1, fixing the signature sign; replacing u by −u changes p₂ to −6u but leaves p₂², p₄ and the signature unchanged, so the clutching witness, not the signature, pins u.
- The normal bundle of OP¹=S⁸ in OP² has Euler number ⟨u²,[OP²]⟩=±1, so it is nontrivial; a trivial normal bundle would force u²=0.
- The CW cells in dimensions 0,8,16 give H³=H⁴=0 and χ=3, so S1.5's lift class is unique; on S³ the constant map to K(ℤ,4) has zero obstruction but nullhomotopy classes forming H³(S³;ℤ)=ℤ, the control that S1.3's H³ hypothesis excludes.

*Needs:* B3.6–B3.7; StringOrientation S1.3 and S1.5; TopologicalKTheory T7; CharacteristicClasses C3; IndexTheory I7.2.

### 9.4 Projective structure comparisons (B3.9)

Prove the RP² and CP² rows of the projective-plane structure table on
these designated carriers, and import the HP² and OP² rows from
StringOrientation S1.5:

| Carrier | Orientation | Spin | Degree-four obstruction test |
| --- | --- | --- | --- |
| RP2 | w1≠0 | absent | no oriented Spin lift |
| CP2, complex orientation | oriented | w2 is nonzero mod2 hyperplane | no Spin lift |
| HP2, standard quaternionic orientation | oriented | unique Spin lift | p1=2u; any integral λ with 2λ=p1 equals u≠0 |
| OP2, orientation u² above | oriented | unique Spin lift | H4=H3=0: one String lift class (StringOrientation S1.5) |

For every k≥1 prove `p(T HP^k)=(1+u)^(2k+2)(1+4u)^(−1)` in
H*(HP^k;Z)=Z[u]/(u^(k+1)), using G's right-H tautological carrier, the
quaternionic Euler sequence and exact complex/real sign adapters, so u is
the negative of G's ordinary c2 coordinate (Borel–Hirzebruch I, §15.5,
equation (13), p.519, with q=k+1 and u=−c₂ of the designated
quaternionic line regarded as a complex rank-two bundle). At k=1 this is p=1 for S4;
at k=2 it is p1=2u,p2=7u², agreeing with StringOrientation S1.5's
p(HP²)=1+2u+7u², and signature1 by I7.2's L-genus
(7p2−p1²)/45=(49−4)/45=1. S1.5 states only k=2; the formula for every k
is proved here, and PositiveScalarCurvature consumes it
for its HP^k examples. Prove CP2 w2 and RP2 w1 by the single AT/CC
projective carriers. This table separates the actual structure obstructions;
the kernel theorem for Cayley-plane bundles is StringOrientation S5's.

**Checks.**

- For HP¹, (1+u)⁴/(1+4u)=1 modulo u², agreeing with p₁(TS⁴)=0.
- For HP² the expansion gives p₁=2u, p₂=7u², and (7·7−4)/45=1; an integral half-class is u≠0.
- CP² has w₂ equal to the nonzero hyperplane class, while RP² has nonzero w₁. Neither reaches the Spin obstruction test on the OP² carrier.

*Needs:* B3.8; StringOrientation S1.5; GeneralizedCohomology Layer 4; CharacteristicClasses C3 and C7.3a; IndexTheory I7.2.

### Examples

HP² has p₁=2u and p₂=7u²; OP² has p₂=6u and p₄=39u².

### Dependencies

Layers 2 and 4; StringOrientation S1.3 and S1.5; SmoothBundlesConnections B1.4; LieHighestWeight Layer 8; LieGroups Layers 2 and 4; SpinRepresentations Layer 7; TopologicalKTheory T7; CharacteristicClasses C3, C7; GeneralizedCohomology G4; AlgebraicTopology Layers 4 and 6; IndexTheory I7.2; the pinned Tau Ceti Spin range Lie group, its topological isomorphism with `spinGroup`, its local-diffeomorphism projection, the bivector identifications of both Lie algebras and the surjective vector action (From Tau Ceti); Mathlib `exteriorPower.finrank_eq`.

## Layer 10: realization and projective transfers

### 10.1 Homology realization and its sharp range (B6.3)

Prove orientation-map surjectivity ΩSO_n(X,A)→H_n(X,A;Z)
for0≤n≤6, ΩO_n(X,A)→H_n(X,A;F2) in every degree, and Thom's
multiplicative theorem in every degree: for each n one integer N_n≥1,
independent of (X,A) and of the class, with N_n·z in the image of
ΩSO_n(X,A)→H_n(X,A;Z) for every z, hence the rational SO surjection.
Construct geometric preimages,
using B4/B5 for mod2 and B5.7's connective bordism AHSS for Z.
For the multiplicative theorem let F be the fibre of the Thom class
MSO→HZ, so π_qF=ΩSO_q for q≥1 and π_qF=0 for q≤0 by B5.4c. The
obstruction to lifting z∈H_n(X,A;Z) along MSO∧(X/A)→HZ∧(X/A) is the
image of z under the connecting map δ:HZ→ΣF smashed with X/A. The
G3.8 connective cover τ_(≥n)F smashed with the connective X/A has no
homotopy below degree n, so the obstruction vanishes once its image
under the cofibre map F→F/τ_(≥n)F does. Maps HZ→Σ(F/τ_(≥n)F) form a
finite group: F/τ_(≥n)F has the finitely generated homotopy groups
ΩSO_q, 1≤q≤n−1, and no others, and H^j(HZ;B) is finite for j≥1 and
every finitely generated abelian group B, because HZ has finite type
and H^*(HZ;Q) is Q in degree 0. With N_n the exponent of that group the
obstruction of N_n·z is N_n times that of z and vanishes, so N_n·z lifts
to ΩSO_n(X,A) for every class z in degree n of every pair.
For the integral range use the actual connective AHSS and rational
surjectivity: the first possible differential from H_n(−;Z) is d5 to
H_(n−5)(−;ΩSO_4=Z), hence has torsion image. In degree5 its H0
target is torsion free. In degree6 reduce to finite support on X/A,
detect any possible finite torsion H1 class by a componentwise map to
B(Z/m), m≥2, and obtain H6(B(Z/m);Z)=0 for every m from ClassifyingSpaces
Stage4's identification with `groupHomology` and Mathlib's
`Rep.FiniteCyclicGroup.groupHomologyIsoEven`: for trivial coefficients Z
the even-degree complex is Z→Z→Z with maps 0 and the norm m, whose
middle homology is ker(m)=0. Naturality kills d5, with no mod3 operation
prerequisite for the positive n≤6 range.
Handle also d6 into H0(−;ΩSO_5=F2): maps of each nonbasepoint
component to S0 detect this target while H6(S0;Z)=0, so d6 is zero.
Prove the quotient-component and finite-support comparisons for pairs,
then arbitrary CW and singular CW approximations. For the degree7
obstruction consume B4.7's mod3 P1/β and compute the first MSO
Postnikov operation/d5 with its conjugation sign. Construct the specified
counterexample explicitly: L=S7/C3 for scalar multiplication on C4,
V=L×L, v_i∈H1(L;F3),u_i=β_3v_i and
`z=PD_Z(β_Z(v1 v2 u2²))∈H7(V;Z)`.
Prove the lens-cell/ring and integral-Bockstein comparisons, with
`ρβ_Z(v1v2u2²)=u1v2u2²−v1u2³` and
`P1β_3(v1v2)=u1³v2−v1u2³`. Their cup product is
`−v1v2u1³u2³`, which pairs nontrivially with [V]. Identify the
dual first MSO obstruction in the same ordinary/spectral sign convention
and prove nonrepresentability, so the range has its correct limit. The positive
range and counterexample use distinct parts of this same operation API.

For A=∅ the integral statements need no bordism group. A class z of
H_n(X;Z) lies in the image of the orientation map exactly when z=f_*[M]
for a closed oriented smooth n-manifold M and a continuous f:M→X, and
B2.4's f_*[M] is the pinned
`TauCeti.HomologicalOrientation.mapFundamentalClass` of the homological
orientation that AlgebraicTopology 6.3's bijection attaches to the
orientation of M. So the absolute integral statements are three targets,
for every topological space X in `Type`, CW or not, and closed smooth M in
`Type` with a homological orientation, empty and disconnected M allowed:

- for n≤6 every z∈H_n(X;Z) is f_*[M] for some such M and continuous f
  (`exists_mapFundamentalClass_eq`);
- for each n there is N≥1 such that for every X and every z∈H_n(X;Z) the
  class N·z is f_*[M] for some such M and f
  (`exists_pos_forall_mapFundamentalClass_eq_nsmul`);
- some compact X has a class z∈H_7(X;Z) that is f_*[M] for no closed
  smooth 7-manifold M, no homological orientation of M and no continuous
  f (`exists_not_mapFundamentalClass_eq_seven`); V=L×L with the class z
  above is the witness.

The mod-2 statement and the statements on pairs need no bordism group
either. A class z of H_n(X;F2) lies in the image of ΩO_n(X)→H_n(X;F2)
exactly when z=f_*[M]₂ for a closed smooth n-manifold M, orientable or
not, and a continuous f:M→X, with [M]₂ the class of H_n(M;F2) whose
image in every local group H_n(M,M∖{x};F2) is nonzero (supplier
contracts, From Tau Ceti).
For a pair (X,A) of a space and an arbitrary subset, a class z of
H_n(X,A;Z) or H_n(X,A;F2) lies in the image of the orientation map
exactly when z=f_*μ for a compact smooth n-manifold M with boundary, a
continuous f:M→X with f(∂M)⊆A, and a relative fundamental class μ of
H_n(M,∂M): integrally one whose image generates H_n(M,M∖{x};Z) at every
interior point x, which exists exactly when M is orientable and is then
[M,∂M] for the orientation it induces on the interior; mod 2 the one
whose image in H_n(M,M∖{x};F2) is nonzero at every interior point. The
half-space model needs n≥1; in degree zero the pair statements follow
from the absolute ones, since H_0(X)→H_0(X,A) is onto. So the mod-2 and
pair statements are four more targets, for every topological space X in
`Type`, every subset A⊆X and compact smooth M in `Type`, empty and
disconnected M allowed:

- in every degree n every z∈H_n(X;F2) is f_*[M]₂ for a closed smooth
  n-manifold M and a continuous f
  (`exists_modTwoFundamentalClass_map_eq`);
- for 1≤n≤6 every z∈H_n(X,A;Z) is f_*μ for a compact smooth n-manifold
  M with boundary, a relative fundamental class μ of M and a continuous
  f with f(∂M)⊆A (`exists_relFundamentalClass_map_eq`);
- for each n≥1 there is N≥1 such that for every pair (X,A) and every
  z∈H_n(X,A;Z) the class N·z is such an f_*μ
  (`exists_pos_forall_relFundamentalClass_map_eq_nsmul`);
- in every degree n≥1 every z∈H_n(X,A;F2) is f_*μ for a compact smooth
  n-manifold M with boundary, orientable or not, its relative mod-2
  fundamental class μ and a continuous f with f(∂M)⊆A
  (`exists_modTwoRelFundamentalClass_map_eq`).

Pass from CW pairs to every pair (X,A) of a space and a subset through
singular CW approximation of the pair, which induces isomorphisms on the
singular homology of X and of A and so, by the five lemma, of (X,A); the
absolute statements are the case A=∅. In
`exists_not_mapFundamentalClass_eq_seven` the quantifier over
homological orientations ranges over the orientations of M and no more:
by AlgebraicTopology 6.3 every homological orientation of a smooth M
comes from exactly one smooth orientation.

**Checks.**

- A positive point realizes 1 in H₀(pt;ℤ), and the empty cycle realizes 0.
- A negative point realizes −1 in H₀(pt;ℤ): reversing the homological orientation negates f_*[M] (the pinned `TauCeti.HomologicalOrientation.mapFundamentalClass_neg`), so the realized classes form a subgroup, sums coming from disjoint unions.
- Two positive points over one point realize 2 in H₀(pt;ℤ); a version requiring M connected would realize only ±1 there, so the absolute statements must allow disconnected M.
- For m=3 the positive even cyclic-group homology is ker(3:ℤ→ℤ)=0, whereas odd homology is ℤ/3; reversing these parities would not kill the asserted d₅ target test.
- In the degree-seven example the product coefficient is −1=2 modulo three, not zero, so the obstruction genuinely evaluates nontrivially.
- The identity of RP² realizes the nonzero class of H₂(RP²;F₂)=F₂, whereas H₂(RP²;ℤ)=0: the mod-2 statement is not the reduction of an integral one, and a version requiring orientable M would miss this class.
- On (X,A)=([0,1],{0,1}) the identity of the interval, with μ the relative class of H₁([0,1],{0,1};ℤ)=ℤ generating at every interior point, realizes a generator, and its endpoints map into A; a version allowing only closed M would realize only 0 there, since H₁([0,1];ℤ)=0.
- For the Möbius band B, H₂(B,∂B;F₂)=F₂ while H₂(B,∂B;ℤ)=0, because the boundary circle is twice the core in H₁(B;ℤ)=ℤ. The identity of B realizes the nonzero mod-2 class; no compact orientable surface does, since its mod-2 push-forward is the reduction of its integral push-forward, which lies in H₂(B,∂B;ℤ)=0.
- In degree seven the multiplicative integer is divisible by 3. The class z of V is the Poincaré dual of an integral Bockstein, so 3z=0; N≡1 or 2 modulo 3 would give N·z=z or −z, neither of which is realized, whereas 3z=0 is realized by the empty manifold. In degrees at most six N=1 is allowed.

The realization theorems for finite polyhedra are Thom, Théorèmes III.2
(mod2, every degree), III.3 (integral, degree at most five) and III.4 (a
nonzero multiple N·z of every integral class z of dimension n, with N
depending only on n, hence the rational surjection),
p.59, and Corollaire III.7 (integral, degree six), p.62; the
non-realizable integral classes in every degree at least seven are his
Théorème III.9, and the L⁷×L⁷ example at p=3, pp.62–63. The AHSS
argument above proves the integral range 0≤n≤6, which Thom states for
finite polyhedra, for pairs and arbitrary CW targets, and the operation
identities of the lens-space example are proved by the explicit
operation calculations above.

*Needs:* B2.4, B4.4, B4.7, B5.4, B5.7 and B6.1–B6.2; ClassifyingSpaces Stage 4; Mathlib `Rep.FiniteCyclicGroup.groupHomologyIsoEven`, `ModelWithCorners.interior` and `ModelWithCorners.compl_interior`; Tau Ceti `TauCeti.HomologicalOrientation.mapFundamentalClass`, `TauCeti.HomologicalOrientation.mapFundamentalClass_neg`, `TauCeti.existsUnique_singularHomology_localHomologyRestriction_eq_of_invariant`, `TauCeti.localHomology`, `TauCeti.localHomologyRestriction`, `TopPair.singularHomologyMap` and `TopPair.ofSubsetMap`; AlgebraicTopology Layers 4 and 6 (6.3's bijection between smooth and homological orientations and its compact-boundary fundamental class, 6.4's fundamental classes over a coefficient ring); GeneralizedCohomology G3.8 connective covers.

### 10.2 Associated-family transfers (B6.4)

Construct the general associated-F-bundle bordism transfer for a closed
smooth fibre F (compact with empty boundary), a specified G-action by
smooth diffeomorphisms continuous in the C∞ topology, a chosen compatible
G-equivariant vertical tangential structure, and numerable principal
G-bundles. For each parameter pair it sends the class of
a base cycle with map into BG×X to the actual total-space cycle over
X; relative boundaries map into A. The total space needs a smooth
principal bundle over the smooth source. Consume CharacteristicClasses
C1.4: for compact Lie G a continuous principal G-bundle over a smooth
base has a smooth representative, and its relative homotopy version
keeps the bundle fixed where it is already smooth. For other structure
groups require the smooth representatives and their relative concordance
comparisons as input on cycles and witnesses. Apply the compact Lie group
smoothing theorem on a compact source or witness M with corners, relative
to a neighbourhood of a closed union of faces C on which P is already smooth; apply the same
relative version on M×I rel M×{0,1}∪C×I for uniqueness up to a smooth
isomorphism that is the identity near C. Apply it to the
structure groups SO3, PU3⋊C2 and PSp3 below, and to witnesses with
their faces. Build its spectrum-level map from
compatible fat-embedding spaces, normal bundles and Thom collapses.
Prove connectivity bounds for those spaces, skeletal section extension,
compatibility at all stabilizations and global parameter homotopy
independence. Stagewise homotopies do not alone remove phantom or
lim1 obstructions. Prove module/pullback/base-change/composition laws
and the geometric-to-spectral transfer comparison (Führing §3,
pp.359–363, especially the closed-fibre hypothesis on p.359 and
Proposition 3.4, p.362). Prove the extension to pairs and collared
witnesses here: the boundary of P×_G F over M is exactly
(P|∂M)×_G F, so its parameter map lands in A.

Its API includes:

- Transfer sends a base class to its actual total space and shifts degree by the fibre dimension.
- Pullback, products, module actions and composition preserve the coherent geometric-to-spectral comparison.

**Checks.**

- For trivial group and base point, transfer sends 1 to [F]; the empty base sends 0 to 0.
- For a trivial F-bundle over M the result is [M]·[F], in dimension dim M+dim F.
- For F=S¹ with its chosen orientation, ∂(I×S¹)=S¹−S¹; the two end coefficients are +1 and −1 and sum to 0.
- For G trivial, base point and A empty, F=I would give a total space with two boundary points and is excluded. The square I×I has four boundary edges, whereas I×S¹ has only its two end circles; compactness alone would not justify the boundary formula.

*Needs:* Layers 2–3 and B5.4; CharacteristicClasses C1.3–C1.4; GeneralizedCohomology Layer 5 bundle-diagram collapses and coherent comparison.

### 10.3 Orientation kernels (B6.5)

Compute the positive-degree point orientation kernels as the actual
transfer images
ΩO_(n−2)(BSO3)→ΩO_n→H_n(pt;F2)=0 and
ΩSO_(n−4)(B(PU3 semidirect C2))→ΩSO_n→H_n(pt;Z)=0
for n>0, using zero groups in negative domain degrees.
The orientation target in positive degree is zero, but the specified
transfer-image theorem still needs its full proof. For RP2 construct
the SO3 projective-plane bundle and its actual normal data; unoriented
bases are essential. For CP2 retain complex conjugation in the
structure group: it preserves fibre orientation, and its mapping torus
P(1,2) detects the degree5 torsion branch. PU3-only bundles miss it.
Construct that structure group here. Let G be the group of real-linear
automorphisms of C³ of the form v↦Av or v↦A v̄ with A∈U(3), modulo the
circle of scalars, which is normal but not central (conjugating the
scalar λ by v↦v̄ gives λ̄); composition gives (A,ε)(B,δ)=(A·ε(B),εδ)
with ε(B)=B̄ when ε is conjugation, so G=PU3⋊C2. Realize it through
X↦AXA⁻¹ and X↦A X̄ A⁻¹ as a closed subgroup of the general linear group
of the real Lie algebra su3. This representation is faithful: Ad has
kernel the centre on SU3, and conjugation is not inner, since it acts by
−1 on the diagonal Cartan subalgebra and −1 is not in the Weyl group S3
of SU3, while an inner automorphism preserving that subalgebra acts by a
Weyl element. Give G the closed-subgroup smooth structure by native
`TauCeti.Lie.nonempty_embeddedLieSubgroupData_lieSubalgebraOfSubgroup_of_isClosed`,
prove it compact with two components, and construct its smooth action
[v]↦[Av], [v]↦[A v̄] on the CP2 carrier; conjugation on CP2 has degree
(−1)²=+1, so the action preserves orientation. Take its classifying
space from the numerable universal bundle and CharacteristicClasses
C1.3's smooth finite approximations, and build the associated CP2
bundle by item4.
Prove the requisite A-comodule split-surjections, convergent mod2
Adams calculation with extensions, the free-part Newton gcd criterion,
localized-to-integral comparison and transfer-domain structures. The
kernels are additive images of bordism classes, not just ideals
generated by the single point-fibre classes [RP2] or [CP2].

For the oriented transfer use Führing, Theorems 1.1 and 1.3, pp.355–357, and for the unoriented analogue §9; the displayed groups and structure actions are part of the theorem.

The projective structure-group and orientation-kernel API includes:

- The semidirect action retains conjugation and its scalar-circle quotient, and its associated CP² bundle has oriented vertical tangent data.
- The point transfer images equal the full positive-degree orientation kernels, as additive subgroup images with the specified domain structures.

**Checks.**

- Complex conjugation has degree (−1)²=+1 on CP², while conjugation on the scalar circle sends i to −i; the scalar circle is normal but not central in the semilinear group.
- The RP² fibre over a point gives the nonzero degree-two O generator; the CP² fibre gives the signature-one degree-four SO generator.
- The CP² conjugation mapping torus P(1,2) has w₁=0 and w₂w₃ number 1, detecting the degree-five branch that connected PU₃ monodromy would miss.

*Needs:* B6.4; B4.2, B4.6, B4.8 and B6.1–B6.2; SmoothBundlesConnections B1.4; LieGroups Layer 2 closed-subgroup charts; CharacteristicClasses C1.3.

### 10.4 Spin-to-KO kernel (B6.6)

Construct PSp3=Sp3/{±1} and the universal HP2 homogeneous bundle
using G's same smooth quaternionic carriers. Prove its vertical tangent
Spin lift: the isotropy representation of Sp2×Sp1 on H² descends
through the diagonal central element. Pin the isotropy path
(diag(q,q),q) for q:1→−1 in Sp1: its tangent action on H² is
conjugation in each block, giving two2π rotations in SO8 and the
trivial π1(SO8) class. Prove the lifted central−1 acts as+1 on
the actual Spin bundle, so the canonical Sp3 action descends to
PSp3, rather than supplying only a projective spinor action. Construct
T:Σ8 MSpin smash BPSp3₊→MSpin and its geometric transfer.
Use B3.0's connective ABS map D:MSpin→ko.
Construct a spectrum-level nullhomotopy of D∘T in the same coherent
operator/Thom model. Take the metric on HP2 from RiemannianGeometry R1:
the quotient of the round S11 by the right unit-quaternion action, with
its Riemannian submersion from Sp3/(Sp2×Sp1). Prove it PSp3-invariant:
Sp3 acts on S11⊂H³ by left multiplication through isometries commuting
with the right Sp1 action, and −1 acts trivially on the quotient. R1's
sectional-curvature bounds 1≤K≤4 give Scal≥8·7=56>0 by tracing over
an orthonormal frame of the eight-dimensional tangent space, which is
all the Lichnerowicz step uses (the exact value is 16·2·4=128 in
PositiveScalarCurvature's normalization). First construct the single
PSp3-equivariant real Cl(0,8)-linear Dirac operator on HP2 with this
invariant metric and the Spin lift above. Its Lichnerowicz gap gives an
equivariant invertible bounded
transform and an explicit index-zero contraction in G5's graded real
Clifford configuration. Consume Index's equivariant embedding proof for
the complex symbol comparison; own here its real Clifford refinement,
the PSp3-equivariant spinor/L2/Sobolev domains and continuous transforms,
and the actual homogeneous Thom/Koszul comparison for the associated
PSp3-representation embedding. Descend this fixed equivariant construction
along EG×_G(−) to the whole numerable universal bundle, proving local
transition compatibility, pullback and stabilization. This supplies one
coherent Borel index comparison and contraction globally. Extend it
MSpin-linearly using multiplicativity of D. Finally use G's
connective-cover mapping vanishing: Σ8 MSpin∧BG₊ is8-connective, so
its maps and homotopies into KO uniquely lift through ko. A zero point
α-value or unrelated zero classes on finite skeleta do not supply these
comparison maps. Let F=hofib(D:MSpin→ko) and construct from this nullhomotopy the lift
of the transfer through the fibre, a map Σ8 MSpin∧BG₊→F.

For the2-primary calculation construct the following usable ordinary
cohomology and Adams APIs, rather than treating a kernel statement as
a supplier. On G= PSp3 and H=P(Sp2×Sp1), prove
`H*(BG;F2)=F2[t2,t3,t8,t12]` and
`H*(BH;F2)=F2[u2,u3,u4,u8]`, with degrees given by subscripts.
Fix t2 as the central Spin/Sp lifting obstruction, t3=Sq1 t2,
and fix t8,t12 through the actual adjoint representations below. Prove
these complete rings, finite-dimensionality in every degree and all
extensions using the central-extension Serre sequences, quaternionic
sphere/flag bundles and comparison with the elementary subgroup;
a restriction formula alone is insufficient to prove the ring.
For the ordered C2^4 subgroup generated by
`[i,i,i],[j,j,j],[−1,1,1],[1,−1,1]`, write degree1 classes
x1,x2,y1,y2 in that order. Prove
t2=x1²+x1x2+x2², t3=x1x2(x1+x2),
s1=t3 y2+t2 y2²+y2⁴, s2=t3 y1+t2 y1²+y1⁴,
t8=s1²+s1s2+s2² and t12=s1s2(s1+s2).
Pin the real4-dimensional Rij action as q↦h_i q h_j^(-1).
Its restricted total SW class is1+t2+t3+s_ij; the three
imaginary-quaternion summands have class1+t2+t3. Thus the
real21-dimensional adjoint representation has
w8=t8+t2⁴ and w12=t12+t2⁶+t3⁴. These equations specify global
t8,t12 without defining them only after restriction. Prove restriction
injectivity and the full Sq1,Sq2 table:
Sq1(t2)=t3, Sq1(t3)=Sq1(t8)=Sq1(t12)=0,
Sq2(t2)=t2², Sq2(t3)=t2t3, Sq2(t8)=0,
Sq2(t12)=t2t12. Derive all monomial actions by Cartan.
The homogeneous bundle π:BH→BG has
π*t2=u2, π*t3=u3, π*t8=u4²+u8 and π*t12=u4u8.
Prove H*(BH) is free over H*(BG) on1,u4,u4², with
u4³+t8u4+t12=0. Its vertical tangent has
`w(τ)=1+(u4+u2²)+(u3²+u2u4)+u3u4+u8`.
Prove the Gysin formula π!1=π!u4=0, π!u4²=1 and its
H*(BG)-linearity through the actual mod2 Thom orientation.
Compute T* from this Gysin map, the characteristic classes of −τ
(the inverse of w(τ)), and the Whitney coproduct on H*(MSpin),
proving compatibility with Steenrod operations and with the lift to F.
Name these exports projectiveSymplecticThreeCohomologyModTwo,
projectiveSymplecticThreeSqOneTwo,
spinHpTwoVerticalThomGysin and spinHpTwoTransferCohomology.

Construct the Anderson–Brown–Peterson input from B3.4's H*(BSpin;F2),
H*(MSpin;F2) and H*ko=A//A(1). Index the KO-Pontryagin characteristic maps by
finite partitions I with every part>1, allowing the empty partition,
and let n(I) be the sum of its parts. Define the actual KO-Pontryagin
classes by the formal-power-series identity
`π_(t/(1+t)^2)(ξ)=λ_t(ξ−rank ξ)`, with π0=1; substitution by
t/(1+t)^2 has leading coefficient1, so construct its integral
compositional inverse and the unique coefficients πi. Consume
TopK's real exterior powers and λ sum/product laws; prove stable
naturality, Whitney multiplication and the oriented-real-plane test
π1(ℓ_ℝ)=[ℓ_ℝ]−2 with higher πi=0. Set π^I=∏_j π^(i_j).
Build the space-level universal operations on the same stable BO/BSO classifier
using coherent exterior-power and virtual-difference maps, transport
them through G's Ω∞KO comparison, and pull back to G5.0's stable
BSpin. Prove their skeletal mapping-space/Milnor comparison, retaining
or proving vanishing of the actual lim1 obstruction as required; a
compatible sequence of finite classes alone does not choose a
represented universal KO class. Construct the actual connected-cover
spectra C_k=G3.8 spectrumConnectiveCover KO k, with π_i=0 for i<k,
and the canonical map to KO;
C_0=ko. Pin Stong's BO(k,…,∞) notation by its8j-th space
BO(8j+k,…,∞), with the required loop intermediates and rank-component
convention at0. These are connected-cover coordinates, not a formula
Σ^k ko for every k. Construct the Spin characteristic maps into C_(k(I)),
where k(I)=4n(I) for even n(I) and4n(I)−2 for odd n(I), with the
empty-partition map the actual ABS map D. Prove the ABP skeletal
filtration theorem for the represented universal π^I: construct a
specified coherent nullhomotopy on the (k(I)−1)-skeleton and the
resulting map on its quotient. That quotient's suspension spectrum
is k(I)-connective, so G3.8's coreflection gives a chosen lift
`Σ∞BSpin₊→C_(k(I))`, with its map to KO and retained homotopy.
Prove the obstruction/cohomology calculation selecting these lifts;
do not infer a unique lift directly from MSpin's connectivity.
The empty partition uses the augmentation and ko unit. Construct
the characteristic spectrum map by the actual Thom diagonal
`MSpin→MSpin∧BSpin₊`, then ABS smashed with this lift, then the
coherent ko-module action `ko∧C_k→C_k` supplied by G3.8.
Export spinKOPontryaginClass, spinKOPontryaginCoverLift and
spinABPCharacteristicMap, including their chosen homotopies.
Calculate their cohomology
on explicit admissible/partition bases and prove the combined map is
injective with free A-module cokernel. Choose its graded free basis z_i,
construct the corresponding maps into Σ^|z_i|HF2, compute the
degreewise basis multiplicities and prove the resulting ABP map a
2-local equivalence. Prove degreewise finite connectivity and the
wedge/product comparison, obtaining the actual ABP wedge equivalence
of MSpin_(2) in G's spectral model. This includes the cover maps and
bottom ABS comparison, not only an additive coefficient table.
Construct its spectrum right inverse s:ko_(2)→MSpin_(2), with
D∘s=id and homology multiplication compatibility. The right inverse
is not asserted to be a ring-spectrum map. For MSpin-module spectra
prove the natural extended A(1)_*-comodule description of homology,
using the H*ko-module indecomposables and this homology comparison;
no associative ko-action on MSpin is inferred from s.
Resolve the A(1) modules appearing in the transfer calculation by
explicit graded free resolutions. Include the trivial module, the
augmentation ideal I, the Joker J and K, with their defining Sq
action matrices and exact shifts pinned from those matrices. For
H*(BG), decompose the actual polynomial module as
F2[t8,t12²]⊗(F2[t2,t3]⊕t12 F2[t2,t3]); the second summand has
Sq2(f t12)=(Sq2 f+t2 f)t12 and Sq1(f t12)=Sq1(f)t12.
Construct its decomposition into these finite A(1) modules and free
summands with degreewise multiplicities. Prove the needed split-injection
criterion by these modules and Q0=Sq1 Margolis homology, then apply
it to the computed transfer, not to an arbitrary A-module injection.
Compute Ext and the natural transfer maps by the actual resolutions,
including multiplicative change of rings. Pin the check
Ext_(A(1))(F2,F2)=F2[h0,h1,a,b]/(h0h1,h1³,h1a,a²+h0²b),
with bidegrees (s,t) of h0,h1,a,b equal(1,1),(1,2),(3,7),(4,12),
and the ko extensions η³=0,2η=0,a_KO²=4b_KO in the same
Bott normalization. Compute the Ext tables for every I,J,K/free
summand used here, not only the displayed trivial-module ring.
Prove spinHpTwoTransferLift_cohomology_splitInjective as an actual
A-module split injection H*F→H*(Σ8 MSpin∧BG₊), and prove the
source's mod2 Adams sequence collapses by these resolutions and the
ABP comparisons. Construct a natural convergent map of Adams sequences,
prove surjectivity on E∞ and filtration completeness/lifting, then
pass from2-completion to2-local point homotopy using the degreewise
finite-generation theorem. These are construction/proof prerequisites
for spinHpTwoTransfer_pointKernelAtTwo, not consequences of the
desired kernel equality.

At odd primes use B3.4's ΩSpin_(p)=ΩSO_(p) ring, which is B4.8's oriented ring transported by B3.4 along StringOrientation S5.3's equivalence, together
with concrete Kreck–Stolz bundles. For n≥2 and0≤r≤n−2 construct
E_r=γ1⊕γ2⊕H over HP^r×HP^(n−r−2) and its right-quaternionic
projectivization P(E_r) with fibre HP2, Spin lift and classifying map
into BPSp3. Orient HP^j so that u^j evaluates1, where
u=−c2(Cγ_H); explicitly transport this orientation from G4.0a's
standard right-H charts (the sign is(−1)^j). Use the corresponding
fibre orientation and prove
`s_n(P(E_r))=−2 (binom(2n,2(r+1))−1)` for its Pontryagin Newton
number in real dimension4n. Derive it from G4.5's integral BSp3
and Sp2×Sp1 torus/tautological APIs: the actual vertical weights are
x1±x3,x2±x3, and the Gysin map extracts the x3⁴ coefficient in
the rank3 projective-bundle relation. Prove the gcd of these numbers
is2^a p when2n+1 is a p-power and2^a otherwise, where a=2 for
n=2^j−1 and a=1 otherwise. Prove the integral binomial gcd lemma
and its2-adic valuation, with n=2,3 and r=0/basepoint cases checked.
Since powers of2 are units at odd primes, actual Bézout combinations
of these total spaces give all positive-degree Spin ring generators
in degrees≥8; the degree4 generator maps injectively to KO.
Prove the point KO-kernel is the transfer image at every odd prime,
including products/module linearity and integral localization descent.
Together with the2-local result obtain
`ker(ΩSpin_n→KO_n)=im(ΩSpin_(n−8)(BPSp3)→ΩSpin_n)`
integrally, with negative domain groups zero. Arbitrary-X transfers
exist by item4; an arbitrary-X kernel equality is a separate theorem
with its actual hypotheses. PSC consumes this point algebraic/geometric
kernel for its metric and surgery converse.

The transfer, cohomology and ABP construction APIs include:

- The equivariant Spin lift descends to PSp₃ and the Dirac contraction descends over the whole classifying space, retaining its chosen nullhomotopy and fibre lift.
- The BG/BH generators, restriction, Steenrod and Gysin formulas determine the transfer as a comodule map; resolutions compute the induced Ext maps and filtration extensions.
- KO-Pontryagin classes retain their represented universal maps and chosen connected-cover lifts; the characteristic maps assemble into an additive 2-local equivalence with the specified bottom ABS map.

**Checks.**

- The isotropy path makes two full plane rotations, so its π₁(SO₈) class is 1+1=0; one rotation would give 1 and would not descend to the claimed Spin lift.
- On an HP² fibre, u₄ restricts to its degree-four generator and π!u₄²=1 while π!1=π!u₄=0 by degree. At the trivial subgroup t₂=t₃=t₈=t₁₂=0.
- The adjoint correction terms have degrees 8 and 12: at x₁=1,x₂=y₁=y₂=0 in the polynomial test, t₂=1,t₃=t₈=t₁₂=0, so w₈=w₁₂=1. Omitting the correction terms would give zero.
- For a real oriented plane, λ_t(ℓ_ℝ−2)=1+([ℓ_ℝ]−2)t/(1+t)², so π₁=[ℓ_ℝ]−2 and higher π_i=0; the zero virtual bundle has π₀=1 and π_i=0 for i>0.
- For partition I empty, n(I)=k(I)=0 and the characteristic map is D; I=(2) has k=8 and I=(3) has k=10, excluding the uniform formula 4n(I).
- In the trivial-module Ext ring, a has (s,t)=(3,7), hence stem 4; a² and h₀²b both have (6,14). The KO extension is a_KO²=4b_KO, not b_KO.
- For n=2,r=0 the projective-bundle Newton number is −2(6−1)=−10; for n=3,r=0,1 it is −2(15−1)=−28 in each case, with gcd 28=4·7.

The Newton family and gcd are Kreck–Stolz §4, Proposition 4.2 and Lemma 4.3,
pp.244–245; its homology comparison is §6. The integral point-kernel theorem is
Rosenberg–Stolz Theorem 3.3, p.8, with the distinct prime-local arguments
explained immediately after it. Its route uses that paper’s §§3–4, the ABP
splitting and Stolz's 2-primary transfer theorem; none of these statements
asserts an arbitrary-parameter-space kernel equality.

*Needs:* B6.4; B3.0, B3.4; B4.2, B4.7–B4.8 and B6.1–B6.2; GeneralizedCohomology G3.8–G3.9 and Layers 4–5; TopologicalKTheory T5–T7; RiemannianGeometry R1; IndexTheory I2–I5.

### Examples

The CP² conjugation mapping torus detects the degree-five torsion branch; the HP² fibre has positive scalar curvature and zero KO index.

### Dependencies

Layers 2–8; AlgebraicTopology Layers 4 and 6; CharacteristicClasses C1.3–C1.4; ClassifyingSpaces Stage 4; GeneralizedCohomology G3.8 and G4–G5; RiemannianGeometry R1; IndexTheory I2–I5; TopologicalKTheory T5–T7; Tau Ceti `TauCeti.HomologicalOrientation.mapFundamentalClass`.

## Downstream consumers

BordismFormalGroups consumes the ordinary operation and Adams interfaces,
B4's MO coefficients and the geometric cycles with their Pontryagin–Thom
comparison. FourManifolds consumes B1.7's concrete
examples, B3.2's quadratic/filling results with the Spin-surface quadratic
refinement, B4's ordinary Wu package, B5.2's finite embedded
Pontryagin–Thom comparison and B3.3's relation η³=12ν for the Lie framing
of T³. StringOrientation and EllipticCohomology precede this roadmap and consume
nothing from it. PositiveScalarCurvature consumes the associated-family transfer,
point KO-kernel, homogeneous tangent and HP^k Pontryagin calculations for its
metric and surgery results. CalibratedGeometry 2.4 consumes B1.5's relative
triangulations. AlgebraicTopology consumes nothing from B1.6: its 8.13
owns the boundaryless-source smoothing and transversality into compact
targets that its classifying maps into Circle, RP^N and CP^N use, and
B1.6 consumes 8.13 for those special cases of its statements. These
consumers provide no prerequisite of the targets above, except that
AlgebraicTopology supplies those special cases of B1.6 and inputs of
B2–B6, and that BordismFormalGroups, whose F2 and F6 consume
B4.1–B4.2, B4.4–B4.8 and B5.4 and whose F3–F5 build on F2, supplies
inputs of StringOrientation S2.3's stem (through EllipticCohomology E4.S
and E5) and S5.3's Hovey splitting. The
supply is layered: B3.3, B3.4 and B5.5, the only consumers of S2.3 and
S5.3, are used by none of the items BordismFormalGroups consumes nor by
anything those items need, and
B3.4 takes from S5.3 only its equivalence MSpin[1/2]≃MSO[1/2], whose proof
there uses no BordismFormalGroups item. B5.4 takes from S2.2 only the
isomorphism Ω^θ_n≅π_nMθ for a general bundle diagram θ. Its route in
S2.2 (the collapse onto a tubular neighbourhood from GeometricTopology
Layer 1, Thom's transversality theorem for maps into Thom spaces,
GeneralizedCohomology G5's bundle diagrams and G5.3's Thom spectrum)
uses neither S2.1 nor EllipticCohomology E5; S2.2's *Needs:* lists S2.1
for its application to String bordism. S2.1 in turn takes from E5 only
MString, its comparison with G5.3's sequential Thom spectrum and the E∞
map MString→MSpin, which EllipticCohomology builds from
GeneralizedCohomology G3.8 and G5.3–G5.5 alone; the BordismFormalGroups
inputs of E5 enter only its other targets.

## Scope and ownership

BordismFormalGroups owns real/complex orientation formal laws, completed
projective coordinates and coefficient-law universality. StringOrientation is
a supplier of this roadmap: S1.1–S1.4 own the normalized String obstruction λ,
its classifiers and lifts, and S1.3 the existence and H³-torsor of lifts; S1.5
owns the Cayley plane OP² as the trace-one idempotents of the exceptional Jordan
algebra, F₄ with its transitive action and Spin(9) isotropy, the cells S⁸∪e¹⁶,
the ring H*(OP²;ℤ)=ℤ[u]/(u³), the classes p₂=6u, p₄=39u², Euler class 3u²,
signature 1, the unique Spin structure and the unique String lift class, and the
value p(HP²)=1+2u+7u²; S2.2 owns the structured Pontryagin–Thom isomorphism
Ω^θ_n≅π_nMθ for every bundle diagram θ, S2.3 the framed isomorphism
Ω^fr_n≅π_nS and the stem π₃S≅ℤ/24 with generator ν, and S5.3 the equivalence
MSpin[1/2]≃MSO[1/2]. StringOrientation S4–S5 and EllipticCohomology own the
Witten genus and the Cayley-plane kernel theorem; neither consumes anything
from here. StringOrientation S2.3's stem (through EllipticCohomology E4.S
and E5) and S5.3's Hovey splitting rest on BordismFormalGroups, whose F2
and F6 consume B4.1–B4.2, B4.4–B4.8 and B5.4 above (F2 the Adams towers,
the MO coefficients and B5.4's MU comparison, F6 the Steenrod and Adams
carriers) and whose F3–F5 build on F2; of S5.3 only the equivalence is
consumed, by B3.4, and S2.3 is consumed by B3.3 and B5.5. None of
B4.1–B4.2, B4.4–B4.8 and B5.4, and nothing that they need, uses these
three items. Of S2.2, B5.4 consumes only the isomorphism Ω^θ_n≅π_nMθ for
a general bundle diagram θ, whose route there uses neither S2.1 nor
EllipticCohomology E5; the argument is in Downstream consumers. Layer 9
above consumes S1.5's OP² and F₄, which S1.5 builds on LieHighestWeight
Layer 8's compact Albert algebra, and defines neither again. It adds to
S1.5 only the explicit idempotent charts on OP² and the comparison of
their smooth structure with S1.5's through SmoothBundlesConnections B1.4,
the Peirce Clifford module with its pinned volume sign and the
identification through it of S1.5's isotropy group with the native
Spin(9), the transitivity of S1.5's F₄ on ordered Jordan frames, derived
from S1.5's transitivity on OP² in 9.2 (LieHighestWeight Layer 8 leaves
this theorem to this roadmap's B3), the type-F₄ comparison of the Lie algebra of S1.5's
F₄, the Bott clutching sign witness for u, and the Pontryagin classes of every HP^k.
PositiveScalarCurvature owns connection-metric
estimates, surgery and PSC classification; it consumes the bordism transfer
and KO kernel interfaces above.

Neither owned nor used here: the integral Hopf invariant one theorem and
the classification of parallelizable spheres. The stable
trivialization `TSⁿ⊕ε¹≅ε^(n+1)`, the tangent classes of RP^m and the
non-immersion of RP^(2^k) in R^(2^(k+1)−2) are CharacteristicClasses C7.3
and C7.3a. No item above uses these theorems except the cited tangent
classes. Owned here: the mod p Steenrod algebras and Adams towers (B4.1–2,
B4.7), which BordismFormalGroups consumes, and the subalgebra
A(1)=⟨Sq1,Sq2⟩, its Q0 Margolis split-injection
criterion and the A(1) resolutions of B6.6; the finite Steenrod
sub-Hopf algebras beyond A(1) and general Margolis theory remain
BordismFormalGroups'. The finite-rank framed Pontryagin–Thom bijection
(B5.2), the geometric bordism theories over spaces and pairs with their
Pontryagin–Thom morphism of homology theories (B5.4) and the ΩSpin_2 filling
theorem (B3.2(c)) are owned here; the stable coefficient isomorphisms
Ω^θ_n≅π_nMθ and Ω^fr_n≅π_nS are StringOrientation S2.2 and S2.3, which B5.4c
and B5.5 consume and compare with the finite constructions. B3.3 owns the
stable-stem relations η≠0 in π₁S and η³=12ν≠0 in π₃S≅ℤ/24, for η the
Lie-framed circle and ν StringOrientation S2.3's generator; no earlier
roadmap states them, and later roadmaps that use the relation consume
B3.3; FourManifolds, which lists B3.3 among its suppliers, uses it for
the Lie framing of T³.

SmoothBundlesConnections B1.4 owns free proper smooth quotients and their
principal/submersion comparison; B1.5 imports them and adds only cycle-structure
adapters. B1.7 owns the concrete quartic and elliptic-fibre-complement data
needed for the bordism comparisons; FourManifolds consumes these constructions
and this roadmap's quadratic, Wu and filling theorems. No FourManifolds
construction is a supplier to this roadmap; StringOrientation supplies the
sections named above and consumes nothing from here.

Sard's theorem in all dimensions for boundaryless sources is
DifferentialGeometry 10.2's, read from the flat Morse–Sard theorem in pairs
of charts; that flat theorem asks for `ContDiffAt` at every point, which a
chart representative of a map from a manifold with boundary has only at
interior points. B1.6 owns the extension of 10.2's theorem to sources
modelled on the half-space or carrying DifferentialGeometry 5.5b's smooth
face structure, by restriction to the depth strata, where 10.2 applies;
the boundaryless-manifold structure of the
depth strata of such face-structured sources, which 5.5b does not give;
the smoothing of continuous maps into compact
boundaryless targets relative to a closed set, by a homotopy in a
prescribed neighbourhood of the diagonal of the target, for sources over
any model with corners (`exists_contMDiff_homotopicRel`); and, for sources
with that face structure, the parametric transversality theorem, facewise
relative transversality and the reduction of non-compact targets through
doubles. AlgebraicTopology 8.13 states the smoothing, parametric and
relative transversality theorems for boundaryless sources, compact
targets, parameters in an open subset of a finite-dimensional real vector
space, a smooth map in the relative theorem and no control of the
homotopy. Those are the special cases of B1.6's statements that B1.6
consumes from 8.13. B1.6's statements differ from them in the source
class (corners, facewise), in allowing a boundaryless parameter manifold S
and a non-compact target N in the parametric theorem, a continuous map
smooth near the fixed set in the relative theorem, and a homotopy that
stays in a prescribed neighbourhood of the diagonal in the smoothing and
relative theorems; B1.6 proves these general forms for every source class
by the routes of 2.1. AlgebraicTopology consumes nothing from B1.6. B1.5 owns smooth
triangulations of compact manifolds with boundary, and of compact manifolds
with corners carrying that face structure with a chosen union of faces, in
which the boundary or those faces form a subcomplex. CalibratedGeometry 2.4 consumes them and adds its vertex orders,
ordered parametrizations and integral fundamental chains.

Finite quadratic Arf classification and the Seifert knot/proper-link dictionary
are GeometricTopology Layer 4.3.1; the finite algebra this roadmap consumes
from it is listed in the exact supplier contracts. This roadmap owns their
Spin-surface refinement and bordism applications.
SpinGeometry G4 supplies geometric Spin lifts. Generic bundle classifiers and
Thom spectra remain CharacteristicClasses C1–C2 and GeneralizedCohomology G5.

## Exact supplier contracts

### From Mathlib

Use native `SingularManifold` in Mathlib Geometry/Manifold/Bordism.lean, its
map, sum and product, and the witness/quotient shape of the unoriented-bordism
proposal for Mathlib,
[mathlib4#31350](https://github.com/leanprover-community/mathlib4/pull/31350). The proposed witness shape does not replace the constructions above.
Add Hausdorffness. Second countability follows from compactness and the
Euclidean chart model by native `ChartedSpace.secondCountable_of_sigmaCompact`.
Use finite-dimensional real models, native model-with-corners manifolds,
`Diffeomorph` and native continuous/smooth vector-bundle objects, with
`ContMDiffVectorBundle` on smooth bases. A classifier into an arbitrary CW
B_k and its pulled-back bundle are continuous, as B5 requires.
The signature of a real intersection form is t₊−t₋ for Mathlib's `sigPos`
and `sigNeg` in `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`, the
largest dimensions of positive- and negative-definite subspaces of the
associated quadratic form on a finite-dimensional real vector space.
Singular homology with integral coefficients is Mathlib's
`AlgebraicTopology.singularHomologyFunctor` from
`Mathlib/AlgebraicTopology/SingularHomology/Basic.lean`, evaluated at
`ModuleCat.of ℤ (ULift ℤ)` and at a space in `Type`, the carrier of the
realization targets of 10.1.

### From Tau Ceti

Use `TauCeti.IsOrientedAtlas` and
`TauCeti.IsOrientedAtlas.det_fderivWithin_pos` from
`TauCeti/Geometry/Manifold/Orientation/OrientedAtlas.lean` for the chosen orientation in
`orientedThreeManifold_parallelization`: the atlas covers the manifold,
lies in its maximal smooth atlas, and has positive transition determinants.
Use `TauCeti.IsNullSet` from `TauCeti/Geometry/Manifold/Measure.lean`, the
chartwise null sets of a manifold (null in every extended chart for every
additive Haar measure on the model), with `TauCeti.IsNullSet.biUnion` and
`TauCeti.IsNullSet.dense_compl`, and `TauCeti.IsRegularPoint` from
`TauCeti/Geometry/Manifold/RegularValue.lean`, surjectivity of `mfderiv` at
a point, as the carriers of B1.6's Sard theorem and of DifferentialGeometry
10.2's, which it consumes. The flat input of 10.2's chart route is the
Morse–Sard theorem `TauCeti.addHaar_image_criticalPoints_eq_zero` from
`TauCeti/Analysis/Calculus/Sard/OutermostStratum.lean`: for a map between
finite-dimensional real normed spaces E and F of any two dimensions, of
class C^k at every point of a set U with k ≥ (dim E)²+1 (`ContDiffAt`, an
open-neighbourhood condition), the image of the
points of U where the Fréchet derivative is not surjective is null for
every additive Haar measure on F. On the half-space a chart representative
is smooth within the model range only: for f(t)=t on [0,∞) it is
t↦max(t,0), not differentiable at 0; this is why B1.6 passes to strata.
The manifold Sard theorems at the pin do
not cover B1.6's uses: `TauCeti.isNullSet_image_criticalPoints` and
`TauCeti.dense_isRegularValue` from
`TauCeti/Geometry/Manifold/Sard/EqualDimension.lean` assume models of equal
dimension, and `ContMDiff.isMeagre_image_criticalPoints` from
`TauCeti/Geometry/Manifold/Sard/Meagre.lean` concludes meagreness, not
nullity, for boundaryless manifolds.
Use `ModelWithCorners.depth` from
`TauCeti/Geometry/Manifold/Corners/Depth.lean` as the stratification of
B1.6's face-structured sources: the depth of a point x is the depth of
its image in the preferred extended chart, which for a finite-dimensional
model is the codimension of the largest linear subspace contained in the
positive tangent cone of the model range there. At the pin it is chart
independent on a C¹ manifold (`ModelWithCorners.depthAt_extend_eq_depth`),
zero exactly at interior points (`ModelWithCorners.depth_eq_zero_iff`),
preserved by local diffeomorphisms (`IsLocalDiffeomorphAt.depth_eq`), and
on the quadrant model the number of vanishing coordinates
(`ModelWithCorners.depthAt_modelWithCornersEuclideanQuadrant`). The pin
defines no charts or manifold structure on its level sets, and its
abstract boundary in `TauCeti/Geometry/Manifold/Corners/AbstractBoundary.lean`
is a topological space without charts; B1.6 constructs the strata.
Use `TauCeti.Manifold.Orientation` from
`TauCeti/Geometry/Manifold/Orientation/Basic.lean`, the quotient of
`OrientationLift` by the simultaneous reversal of the model orientation
and of all chart signs, as the manifold-orientation carrier that
DifferentialGeometry 2.1 specifies; it is defined for every model with
corners, boundary and corner points included. Use `TauCeti.Orientable`
from the same file, the existence of such an orientation indexed by
`Fin (finrank ℝ E)`, hence of a compatible orientation of every tangent
space; its chart signs absorb the signs of the transition Jacobians, so
it imposes no positivity condition on any atlas.
Use `TauCeti.orientable_closedBall` from
`TauCeti/Geometry/Manifold/Orientation/ClosedBall.lean`: the closed unit
ball of a real inner-product space of dimension n, modelled on the
half-space of dimension n, is orientable for every n with `NeZero n`,
dimension one included, the orientation being the pullback of the ambient
one along the inclusion.
Use the operations the pin declares on this carrier. Reversal is
`TauCeti.Manifold.Orientation.neg`, whose tangent orientation is the
negative one at every point (`TauCeti.Manifold.Orientation.orientationAt_neg`,
both in `TauCeti/Geometry/Manifold/Orientation/Basic.lean`). Pullback is
`TauCeti.Manifold.Orientation.pullback` from
`TauCeti/Geometry/Manifold/Orientation/Pullback.lean`, along a C¹ map whose
manifold derivative is invertible at every point, for an index type of
cardinality the source model dimension; by
`TauCeti.Manifold.Orientation.eq_pullback_iff` it is the unique orientation
for which the map satisfies the pointwise
`TauCeti.Manifold.Orientation.IsOrientationPreservingAt` of
`TauCeti/Geometry/Manifold/Orientation/Preserving.lean` everywhere. The
ordered product is `TauCeti.Manifold.Orientation.prod` on the product
model, the first factor's tangent directions before the second's
(`TauCeti.Manifold.Orientation.orientationAt_prod`, in
`TauCeti/Geometry/Manifold/Orientation/Prod.lean`). The outward-first
boundary orientation is `TauCeti.boundaryOrientation` from
`TauCeti/Geometry/Manifold/Boundary/InducedOrientation.lean`, on the
boundary of a manifold modelled on the half-space of dimension n+1 for
every n≥0, the zero-dimensional boundary included:
`TauCeti.boundaryOrientation_spec` says that an outward vector followed by
an oriented basis of the boundary tangent space is oriented for the
ambient orientation, and `TauCeti.boundaryOrientation_neg` that reversal
commutes with passage to the boundary. The boundary of a manifold modelled on the half-space of dimension n+1
is the set `(𝓡∂ (n+1)).boundary W` of Mathlib's boundary points with
`TauCeti.boundaryChartedSpace` from
`TauCeti/Geometry/Manifold/Boundary/Charts.lean`, whose charts delete the
vanishing normal coordinate of the ambient preferred charts; by
`TauCeti.isManifold_boundary` it is a boundaryless C^k manifold on
`EuclideanSpace ℝ (Fin n)` for every k≠0 whenever W is one on the half-space,
and by `TauCeti.isSmoothEmbedding_subtypeVal_boundary` (same file) its
inclusion into W is a C^k smooth embedding.
The nullbordism headlines `closedManifold_isBoundary` and
`closedOrientedManifold_isOrientedBoundary` are stated on this carrier,
with `TauCeti.boundaryOrientation` and the pointwise
`TauCeti.Manifold.Orientation.IsOrientationPreservingAt`.
The increasing orientation of
[a,b] for a<b is `TauCeti.Manifold.Orientation.interval` from
`TauCeti/Geometry/Manifold/Orientation/Interval.lean`; its boundary
orientation is the negative ray at a and the positive ray at b
(`TauCeti.orientationAt_boundaryOrientation_interval_left` and
`TauCeti.orientationAt_boundaryOrientation_interval_right`). An oriented
atlas with a model orientation determines an orientation,
`TauCeti.IsOrientedAtlas.orientation` from
`TauCeti/Geometry/Manifold/Orientation/Atlas.lean`, boundary and corner
points included; the converse, that every orientation comes from an
oriented atlas, is not at the pin. On a boundaryless manifold modelled on
a real inner-product space of dimension n+1,
`TauCeti.localOrientationOfManifoldOrientation` from
`TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Chart.lean`
sends an orientation and a point x to a generator of
H_(n+1)(M, M∖{x}; ℤ) (`TauCeti.LocalOrientation`), the one selected by the
oriented preferred chart, and reversal to its negative
(`TauCeti.localOrientationOfManifoldOrientation_neg`). That generator is
normalised, through the chart, the reduced connecting map and radial
projection, by the sphere generator `TauCeti.reducedSingularHomologySphereIso`
of an oriented orthonormal basis b from
`TauCeti/AlgebraicTopology/Singular/Sphere.lean`, which in degree zero is
[−b₀]−[b₀]; so on ℝ with its increasing orientation the generator at 0 has
connecting-map image [−1]−[1] and is minus the class of the increasing
segment from −1 to 1. The pin declares transport-invariant families of
local orientations, `TauCeti.HomologicalOrientation` from
`TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Homological.lean`,
but no declaration relating them to `TauCeti.Manifold.Orientation`: it does
not prove that the generators of
`TauCeti.localOrientationOfManifoldOrientation` form a
`TauCeti.HomologicalOrientation`.
For a compact Hausdorff space M in `Type` with a chart model E of finite
dimension n and an `o : TauCeti.HomologicalOrientation M E n`,
`TauCeti.HomologicalOrientation.fundamentalClass` from
`TauCeti/AlgebraicTopology/Singular/LocalHomology/FundamentalClass.lean`
is the unique class of H_n(M;ℤ) restricting to o at every point, and
`TauCeti.HomologicalOrientation.mapFundamentalClass` (same file) is its
image f_*[M] in H_n(X;ℤ) under a continuous f:M→X, for X in `Type`;
reversing o negates it
(`TauCeti.HomologicalOrientation.mapFundamentalClass_neg`). The absolute
integral realization targets of 10.1 are stated on these. The pin names
no mod-2 fundamental class and no relative fundamental class of a compact
manifold with boundary (`TauCeti.HomologicalOrientation.fundamentalClassOn`
is the class along a compact subset of a boundaryless manifold), but both
are determined by their local images, and the remaining 10.1 targets are
stated through them. Use
`TauCeti.existsUnique_singularHomology_localHomologyRestriction_eq_of_invariant`
from `TauCeti/AlgebraicTopology/Singular/LocalHomology/Section.lean`,
stated for every coefficient module: for F2 coefficients every path
transport fixes the nonzero local class, so a compact Hausdorff M charted
on a real vector space of finite dimension n has exactly one class of
H_n(M;F2) whose image under `TauCeti.localHomologyRestriction` (from
`TauCeti/AlgebraicTopology/Singular/LocalHomology/System.lean`) in every
local group H_n(M,M∖{x};F2) is nonzero. That class is the mod-2
fundamental class [M]₂ (Hatcher, §3.3, Theorem 3.26 and the definition
after it, p.236), AlgebraicTopology 6.4's fundamental class for the
coefficient ring F2. For a compact M with boundary, `TauCeti.localHomology`
of Mathlib's `ModelWithCorners.interior` is H_n(M,∂M), because
`ModelWithCorners.compl_interior` identifies the complement of the
interior with the boundary. A relative fundamental class is a class of
it whose image in H_n(M,M∖{x}) generates at every interior point x
(Hatcher, §3.3, p.253): AlgebraicTopology 6.3 characterizes its
compact-boundary class [M,∂M] in the same way. With integral coefficients
such a class exists exactly when M is orientable, and it is then [M,∂M]
for the orientation it induces on the interior. The push-forward along
f:(M,∂M)→(X,A) is `TopPair.singularHomologyMap` from
`TauCeti/AlgebraicTopology/Singular/Relative.lean` of
`TopPair.ofSubsetMap` from `TauCeti/Topology/Category/TopPair.lean`.
Use `AbstractSimplicialComplex.realizationCWComplex` from
`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Basic.lean`
as the CW structure on the realization |K| of a simplicial complex. It is
defined for every abstract simplicial complex K on a linearly ordered vertex
type, finite or infinite, on `Realization K` with its weak topology; the
order only enumerates the vertices of each face, and every vertex type
admits one. Its n-cells are the faces with n+1 vertices
(`AbstractSimplicialComplex.realizationCellEquiv`), its closed cells are the
realized closed simplices, and the union of its cells of dimension less
than n is the set of points with at most n nonzero barycentric coordinates
(`AbstractSimplicialComplex.skeletonLT_realizationCWComplex`). Use
`TauCeti.IsSmoothTriangulation` from
`TauCeti/Geometry/Manifold/SmoothTriangulation/Basic.lean` as the carrier
of a smooth triangulation: a homeomorphism `Realization K ≃ₜ M` whose
restriction to every closed simplex is, in barycentric coordinates, the
restriction of a map that is Cⁿ within the simplex with derivative
injective on the directions of the simplex. The pin proves no existence
theorem for it; existence is GeometricTopology Layer11.3.
Use the pinned tubular neighbourhood theorem
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` from
`TauCeti/Geometry/Manifold/TubularNeighborhood/Existence.lean`: for a smooth
embedding `TauCeti.SmoothEmbedding` between finite-dimensional manifolds on
boundaryless models (`I.Boundaryless`), the target Hausdorff and second
countable, and an open set containing the image, the whole intrinsic quotient
normal bundle (fibre a model space of the codimension) is diffeomorphic to an
open subset of that set, the zero section going to the embedding; neither
compactness nor closedness of the image is assumed. Use
`TauCeti.exists_contMDiffMap_isProperMap_nonneg` from
`TauCeti/Geometry/Manifold/Exhaustion.lean`: a sigma-compact Hausdorff smooth
manifold over any finite-dimensional real model with corners, the empty
manifold included, has a nonnegative smooth proper function to ℝ. Use the
framed Pontryagin–Thom collapse of
`TauCeti/Geometry/Manifold/PontryaginThom/Basic.lean`: for a framed tube
`τ:S×V→M` (`TauCeti.IsFramedTube`, an open embedding extending the core along
the zero section) of a compact S in a Hausdorff space M, the collapse
`TauCeti.pontryaginThomCollapseMap` to `OnePoint V` and, for V=ℝᵏ, its
sphere form `TauCeti.pontryaginThomSphereMap` to the unit sphere of
`EuclideanSpace ℝ (Fin (k+1))`, sending the complement of the tube to a chosen
basepoint; isotopic tubes give homotopic collapses
(`TauCeti.pontryaginThomCollapseMap_homotopic`), and so do framings changed
by homotopic families of linear automorphisms
(`TauCeti.pontryaginThomCollapseMap_comp_prodUnitsHomeomorph_homotopic`).
Framed tubes exist inside any open neighbourhood of the image of a smooth
embedding of manifolds on boundaryless models into a Hausdorff second-countable
target whose quotient normal bundle carries a global linear trivialization
(`TauCeti.SmoothEmbedding.exists_isFramedTube` in
`TauCeti/Geometry/Manifold/PontryaginThom/Existence.lean`). The pin has no
bordism invariance, inverse, bijection or group law for this collapse.
Use the native compact Spin group of B3.7 as the range of `spinGroup.toUnits`
for `TauCeti.realCliffordForm 9 0` in the Clifford units, a Lie group by the
closed-subgroup structure
`TauCeti.CliffordAlgebra.realCliffordSpinUnitsRangeLieGroup` from
`TauCeti/Geometry/Lie/CliffordAlgebra/Spin/Projection.lean`; the same file
gives the special orthogonal range carrier its closed-subgroup Lie structure,
with the operator-norm topology on matrices, and identifies its Lie algebra
with the skew-symmetric matrices
(`TauCeti.CliffordAlgebra.realCliffordSpecialOrthogonalLieEquivSo`) and the
Spin carrier's with the quadratic Clifford elements
(`TauCeti.CliffordAlgebra.realCliffordSpinLieEquivQuadratic`), for every n,
dimensions zero and one included. The smooth projection between the two
carriers is a local diffeomorphism
(`TauCeti.CliffordAlgebra.isLocalDiffeomorph_realCliffordSpinToSpecialOrthogonalSmoothRange`
from `TauCeti/Geometry/Lie/CliffordAlgebra/Spin/LocalDiffeomorph.lean`), and
a continuous homomorphism between finite-dimensional real Lie groups is
smooth (`ContinuousMonoidHom.toContMDiffMonoidMorphism` from
`TauCeti/Geometry/Lie/AutomaticSmoothness.lean`). Both Lie algebras have
dimension n(n−1)/2 by composing pinned declarations, although none states
the count for general n (`TauCeti.finrank_so_three` states it for n=3):
`CliffordAlgebra.bivectorEquivSo` from
`TauCeti/LinearAlgebra/CliffordAlgebra/StandardBivector.lean` identifies
⋀²ℝⁿ with the skew-symmetric n×n matrices,
`CliffordAlgebra.bivectorExteriorEquivQuadraticLieSubalgebra` from
`TauCeti/LinearAlgebra/CliffordAlgebra/CliffordExteriorSquare.lean`
identifies the exterior square of the underlying module linearly with the
quadratic Clifford elements of any quadratic form over a commutative ring in
which 2 is invertible, and Mathlib's `exteriorPower.finrank_eq` from
`Mathlib/LinearAlgebra/ExteriorPower/Basis.lean` gives ⋀²ℝⁿ dimension
binom(n,2). The group `spinGroup (TauCeti.realCliffordForm n 0)` is
isomorphic as a topological group to its units range
(`TauCeti.CliffordAlgebra.realCliffordSpinContinuousMulEquivUnitsRange` from
`TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/Projection.lean`). For a
positive-definite form on a finite-dimensional real vector space, the vector
action `CliffordAlgebra.spinToSpecialOrthogonal` of its Spin group is onto
its special orthogonal group
(`CliffordAlgebra.spinToSpecialOrthogonal_surjective_of_posDef` from
`TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Real/Basic.lean`); the form
`TauCeti.realCliffordForm n 0` is positive definite
(`TauCeti.posDef_realCliffordForm_zero`).
The orientation and closed-subgroup declarations in the contracts below
retain their native hypotheses and chosen smooth structures.

### From TauCetiRoadmap suppliers

| Supplier | Consumed interface | Boundary |
| --- | --- | --- |
| [AlgebraicTopology](../AlgebraicTopology/README.md), Layers2–4,6,8 and 8.13 | arbitrary CW skeleta/cofibrations, ordinary chains/cochains/products, relative fundamental classes and duality, 6.3's homological orientation system and its comparison with smooth orientations, EM carriers and representability; 8.13's smoothing of continuous maps into a compact boundaryless manifold relative to a closed set, parametric transversality and relative transversality, for boundaryless sigma-compact Hausdorff second-countable sources, compact targets, parameters in an open subset of a finite-dimensional real vector space, a smooth map in the relative theorem and no control of the homotopy | B4 owns the integral higher diagonals and generic ordinary mod2 cup-i/Sq/Adem/Wu package; ordinary cohomology carriers remain AT; B1.6 owns the Sard theorem in unequal dimensions for half-space and face-structured sources and the generalizations of 8.13's three theorems: to sources over any model with corners (smoothing) and, facewise, to sources with DifferentialGeometry 5.5b's face structure (transversality), to a boundaryless parameter manifold and a non-compact target (parametric), to a continuous map smooth near the fixed set (relative), and to a homotopy in a prescribed neighbourhood of the diagonal (smoothing and relative) |
| [DifferentialGeometry](../DifferentialGeometry/README.md), 2.1, 2.2, 5.5b, 10.2 | 2.1's manifold orientation, the pinned `TauCeti.Manifold.Orientation` (the quotient of `OrientationLift`, a model orientation with locally constant chart signs obeying the transition-Jacobian rule); 2.2's oriented-atlas criterion for boundaryless manifolds, in the direction from an orientation to an oriented atlas (2.2's orientation-preserving maps, pullback and product orientations and the direction from an oriented atlas to an orientation are realised at the pin and consumed from it, as in From Tau Ceti); 5.5b's smooth face structure (its local quadrant data and the depth they count) and face-indexed abstract boundary of a manifold with corners, with the outward-first orientation of its sheets and the product boundary sign; 5.5b gives no manifold structure on the depth strata, which B1.6 constructs from those quadrant charts for its corner Sard and transversality theorems; 10.2's Sard theorem in all dimensions, consumed for boundaryless sources: for a C^∞ map f:M→N between manifolds over finite-dimensional real models, M boundaryless and Lindelöf, the image of the points where `mfderiv` is not surjective is `TauCeti.IsNullSet` in N, with no relation between the two dimensions | B1.1 owns the comparisons of this one orientation with cycle and witness records (the faces of a witness among 5.5b's boundary sheets included), frames, local homology, half-space and corner atlases in dimension at least2, and the point sign σ; B1.6 extends 10.2's Sard theorem to half-space and face-structured sources through their depth strata and derives its transversality theorems from 10.2 applied on those strata |
| [GeometricTopology](../GeometricTopology/README.md), Layer1, Layer4.3.1 and Layer11.3 | finite nonsingular-F₂ quadratic Arf algebra (Layer4.3.1, itemized below); collar neighbourhoods, gluing along a codimension-zero piece of the boundary, handle attachment and the isotopy uniqueness of tubular neighbourhoods (Layer1; their existence for boundaryless models is the pinned `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`), and the interior of a second-countable manifold with boundary as a boundaryless manifold whose inclusion is a homotopy equivalence (Layer1.1); the existence of Whitehead's smooth triangulation of a smooth manifold, a homeomorphism satisfying the pinned `TauCeti.IsSmoothTriangulation` (Layer11.3) | B1.6 owns neat embeddings, relative/parametric transversality with relative Whitney approximation, corner rounding, compact neighbourhoods, doubles; B1.5 owns the relative boundary triangulation |
| [SmoothBundlesConnections](../SmoothBundlesConnections/README.md), B1.4 | free proper smooth quotients, their principal projections and submersion uniqueness, homogeneous spaces and native discrete quotient comparison | B1.5 only adapts their tangent and structure data to cycles |
| StringOrientation S1.3, S1.5, S2.2, S2.3, S5.3 | S1.3's existence criterion and H³-torsor of String lifts; S1.5's Cayley plane OP² (trace-one idempotents of LieHighestWeight §8.5's compact Albert algebra), a closed smooth 16-manifold F₄/Spin(9), F₄ (its automorphism group) as a compact connected 52-dimensional Lie group with its smooth transitive action and Spin(9) isotropy acting on the Peirce complement by the real spin representation, the cells, H*(OP²;ℤ)=ℤ[u]/(u³), p₂=6u, p₄=39u², the Euler class 3u², signature 1, the unique Spin structure and String lift class, and p(HP²)=1+2u+7u²; S2.2's isomorphism Ω^θ_n≅π_nMθ for every G5 bundle diagram θ, natural and multiplicative; S2.3's Ω^fr_n≅π_nS and π₃S≅ℤ/24 with generator ν; S5.3's equivalence MSpin[1/2]≃MSO[1/2] alone, whose proof there uses no BordismFormalGroups item, and not its Hovey splitting | B5 owns the finite-rank bijections, the theories over spaces and pairs and the comparison of their point specializations with S2.2–S2.3; B4.8 owns the odd-primary oriented Adams and comodule-algebra calculation and B3.4 its transport to MSpin; Layer 9 defines neither OP² nor F₄ again and owns the idempotent charts and their comparison with S1.5's smooth structure, the Peirce Clifford module and its identification of S1.5's isotropy group with the native Spin(9), the transitivity of F₄ on ordered Jordan frames derived from S1.5's transitivity on OP², the type-F₄ Lie-algebra comparison, the sign witness and the HP^k Pontryagin formula |
| [DGFloer](../DGFloer/README.md), Layer1 items2–4 | item 2's ordinary homology and multiplicative cohomology Serre spectral sequence of a Serre fibration over a CW base, with local coefficients, and item 3's convergence theorems for the spectral sequence of a filtered complex; item 4's functorial abelian Eilenberg–MacLane spaces K(A,n) with their uniqueness, and its identification of the loop fibre ΩK(A,n) of the path-loop fibration with K(A,n−1) for n≥2 | B4.2 owns transgression, Kudo's theorem and Borel's transgression theorem, and B4.7 their odd-prime forms; the path-loop inductions computing H*(K(F₂,n);F₂) and H*(K(Z/p,n);F_p) are B4.2's and B4.7's |
| [DGAInfinity](../DGAInfinity/README.md), Layer 0 | ℤ-graded modules with the Koszul sign rule: homogeneous multilinear maps of a degree, tensor products, duals under finite-projectivity hypotheses, and the braiding x⊗y↦(−1)^(deg x·deg y) y⊗x of the symmetric monoidal structure on cochain complexes | B4.1 builds its signed integral higher diagonals on it and B4.7 its odd Hopf objects and exterior Q_i; the Steenrod and Adams constructions and their Ext and Yoneda-product signs are here |
| [GeneralizedCohomology](../GeneralizedCohomology/README.md), G1–G5 | actual spectral homology on pairs, G1.1 morphisms of theories, G3.3's arbitrary-CW comparison theorem, G3.8 connective covers, finite duality and G5.2's unframed Thom collapse with its stabilized embedding comparison, compatible universal bundle diagrams with cofinal reindexing, MO/MSO/MSpin/MU^(2) and quaternionic smooth carriers, G5.5's ABS orientation | geometric cycles, ξ-lifts and PT, coefficient rings and transfer/kernel calculations are here |
| [TopologicalKTheory](../TopologicalKTheory/README.md), T1/T3–5/T7; [CharacteristicClasses](../CharacteristicClasses/README.md), C1–C4/C6, C1.3, C1.4, C7.3, C7.3a | fixed-rank classifiers, chosen ordinary Thom quotient, w/c/p/Euler classes, character/Thom corrections and algebraic ABS conventions; C1.3's finite faithful unitary representations of compact Lie groups and their smooth Stiefel approximations of BG; C1.4's smooth representatives of continuous principal bundles with compact structure group over smooth bases, with their relative homotopy versions; `TSⁿ⊕ε¹≅ε^(n+1)`, `w(T RP^m)=(1+a)^(m+1)` and the immersion normal bundle | B3.0 owns the Spin ABS genus comparison; B4 compares Sq with these same w classes; B6 supplies bordism calculations |
| [SpinGeometry](../SpinGeometry/README.md), G4, G5.0, G6.0, G6 item 5, G6.7 | Spin lifts (G4.3 existence, G4.4 the H¹ torsor) on every oriented base, in particular on closed surfaces; G6 item 5's two circle lifts (the trivial Spin(1)=ℤ/2 cover and the connected double cover of the oriented frame bundle) and all torus lifts through H¹; G5.0's `realCliffordSpinorBundle` P×_Spin(n)Cl(0,n) with its negative tangent and positive external Clifford actions and signed grading; G6.0's `realSpinDiracClosedRealization` on the H1 domain, `realSpinLichnerowiczFormula` and `realSpinDiracIndexClass` in KO_n through GeneralizedCohomology G5.5's `realMixedCliffordIndexClassification`; G6.7's equation `realSpinDiracIndexClass = α·a` in KO₄ for the quaternionic index α | B3.0 compares that analytic class with the geometric ABS/PT genus; B3 proves Spin bordism classifications |
| [RiemannianGeometry](../RiemannianGeometry/README.md), R1 | the quotient metric on HP^d from the round S^(4d+3), its Riemannian submersion from Sp(d+1)/(Sp(d)×Sp(1)) and its sectional-curvature bounds 1 and 4 | B6.6 proves PSp3-invariance and positive scalar curvature on HP2 |
| [ClassifyingSpaces](../ClassifyingSpaces/README.md), Stage4 | `H_*(BG;ℤ)` identified with Mathlib's `groupHomology` of the trivial module | B6.3 applies it to finite cyclic groups |
| [LieHighestWeight](../RepresentationTheory/LieHighestWeight/README.md), §§8.4–8.5 (the compact real algebra suppliers and the formally real Albert supplier); [LieGroups](../RepresentationTheory/LieGroups/README.md), Layers2,4; [SpinRepresentations](../RepresentationTheory/SpinRepresentations/README.md), Layer7 | `TauCeti.DivisionOctonionReal` with positive conjugation, norm and two-generator associativity; `compactAlbertAlgebra` with positive trace form, Peirce decomposition and primitive = trace-one idempotents; `compactAlbertDerivation_complexification` and `compactAlbertDerivation_killing_negDef`; generic closed subgroup smooth charts; the real Clifford classification and `Spin(3)≃S³` | StringOrientation S1.5 owns OP² and F₄ on this carrier; B3 owns the idempotent charts, the Peirce Clifford comparison, automorphism transitivity on Jordan frames and the type-F₄ Lie-algebra comparison on them, distinct from native split Zorn/Albert forms; SmoothBundlesConnections B1.4 owns free proper smooth quotients as principal bundles |
| IndexTheory, I1/I2/I3/I5, I7.2, I7.5; PseudodifferentialOperators; G5 graded operator comparison | compact elliptic/Dirac symbol-index and local regularity, Hilbert/Clifford configuration index; I7.2's `sign(M)=⟨L(TM),[M]⟩`; I7.5's integral equality σ(M)=−16α for the quaternionic index α of a closed Spin four-manifold and its Rokhlin theorem that σ(M) is divisible by 16 | B3.0 owns the closed Spin ABS/real-Dirac comparison; B6 constructs the homogeneous HP2 associated-family comparison and global transfer nullhomotopy |
| AffineMorseLefschetz A0, A5, A6; ComplexKahlerGeometry K7.1 | polynomial projective zero-locus carrier, smooth projective atlas, weak Lefschetz and Veronese comparison | B1.7 specializes them to the Fermat quartic and constructs its characteristic numbers |

What is consumed from GeometricTopology Layer 4.3.1: for a
finite-dimensional F₂ vector space V with a quadratic form q whose polar
bilinear form is nondegenerate, so that dim V = 2m with m ≥ 0, the Arf
invariant Arf(q) ∈ F₂ given on a symplectic basis (a_i, b_i) by Σ q(a_i)q(b_i),
with its independence of the symplectic basis, invariance under isometry and
additivity under orthogonal sums; the decomposition of (V, q) into hyperbolic
planes (q(x,y)=xy, Arf 0) and anisotropic planes (q(x,y)=x²+xy+y², Arf 1), with
dimension and Arf classifying (V, q) up to isometry; the integer Gauss sum
`Σ_v (−1)^(q v) = (−1)^Arf(q) · 2^m`; the q-zero count
`2^(2m−1) + (−1)^Arf(q) · 2^(m−1)` for m ≥ 1, with count 1 for m = 0; and the
equivalence of Arf(q) = 0 with the existence of an m-dimensional subspace on
which q vanishes. Every use above cites GeometricTopology Layer 4.3.1, where
the algebra is specified, and nothing here derives it from the geometric
theorems that consume it.

## References

- R. Thom, *Quelques propriétés globales des variétés différentiables*,
  Commentarii Math. Helv.28(1954),17–86,
  [primary paper](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Thom1954.pdf),
  Théorèmes III.2–III.4, p.59, Corollaire III.7, p.62, and III.9 with the
  L⁷×L⁷ example, pp.62–63, for geometric realization; Théorème IV.12 and the low unoriented groups
  after it, pp.79–80, and Théorème IV.13, p.81, for the low oriented groups.
- C. T. C. Wall, *Determination of the Cobordism Ring*, Annals of Math.
  72(1960),292–311, [primary paper](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/cobord.pdf).
- J. M. Lee, *Introduction to Smooth Manifolds*, 2nd ed., Springer GTM218,
  2013, Chapter 6 for Sard's theorem, Whitney approximation and parametric
  transversality, and Theorems 21.10 and 21.13 for the quotient manifold theorem.
- A. Hatcher, *Spectral Sequences*, Chapter 1,
  [author's page](https://pi.math.cornell.edu/~hatcher/SSAT/SSch1.pdf),
  §1.1, pp.18–19, for the Atiyah–Hirzebruch spectral sequence of a homology
  theory, its finite-dimensional convergence and its naturality.
- J. Munkres, *Elementary Differential Topology*, rev. ed., Annals of Math.
  Studies 54, Princeton, 1966, Chapter II, Definition 8.3 and Theorem 10.6,
  pp.80–81 and 104, for smooth triangulations and their extension from the
  boundary.
- J. Milnor, *On the cobordism ring Ω\* and a complex analogue, Part I*,
  Amer. J. Math.82(1960),505–521, §4, Theorems 4–5, p.519,
  for the odd-primary Thom-module calculation and absence of odd torsion.
- M. F. Atiyah, R. Bott and A. Shapiro, *Clifford modules*, Topology3,
  Suppl.1(1964),3–38, for the ABS Thom class and orientation of B3.0.
- D. W. Anderson, E. H. Brown and F. P. Peterson, *The structure of the
  Spin cobordism ring*, Annals of Math.86(1967),271–298, for the 2-local
  splitting of MSpin used in B6.6 and the comparison MSpin→ko below
  degree eight of B3.4 and B3.3; the located statements used there are
  Beaudry–Campbell's below.
- A. Beaudry and J. Campbell, *A guide for computing stable homotopy
  groups*, [arXiv:1801.07530v2](https://arxiv.org/abs/1801.07530v2), 2018,
  Remark 3.2.2, p.18, for H*ko=A//A(1); Theorem 5.1.1 and Corollary 5.1.2,
  p.42, for Anderson–Brown–Peterson's description of H*(MSpin;F2) below
  degree eight and the resulting agreement of Adams E₂-terms with ko; and
  the MSpin row of Figure 31, p.41, for the groups ΩSpin_n, n≤4, of B3.1,
  B3.3 and B3.4. These are the v2 locators.
- J. McCleary, *A User's Guide to Spectral Sequences*, 2nd ed., Cambridge
  Studies in Advanced Mathematics58, 2001, Chapter 6, for transgression,
  Kudo's transgression theorem with its transpotence differential, Borel's
  transgression theorem at 2 and at odd primes, and the Serre and Cartan
  computations of the mod p cohomology of Eilenberg–MacLane spaces.
- R. E. Stong, *Notes on Cobordism Theory*, Princeton University Press,1968;
  J. Milnor and J. Stasheff, *Characteristic Classes*, Princeton,1974,
  [institutional TeXromancers edition](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/milnor-stasheff2.pdf),
  Problems 16-C–F, pp.203–204 of that edition, for the complex-to-real
  Newton comparison and the real/complex incidence hypersurfaces;
  Chapter 17 for bordism and Chapter 18 for the classical Thom comparison.
- H. Miller, *Notes on Cobordism*, MIT lecture notes, version December 5, 2001,
  [institutional copy](https://rezk.web.illinois.edu/miller-lecture-notes.pdf), for the spectral MO
  computation and the distinction between additive splitting and ring proof;
  Chapter 1, §4, Theorem 4.2 with the remark after it, p.10, for unoriented
  bordism of spaces as a homology theory.
- S. Führing, *Bordism and projective space bundles*, Münster J. Math.
  15(2022),355–388,
  [primary paper](https://www.uni-muenster.de/FB10/mjm/vol_15/mjm_vol_15_11.pdf).
- J. Rosenberg and S. Stolz, *A stable version of the Gromov–Lawson
  conjecture*, [author manuscript](https://math.umd.edu/~jmr/StableGLConj4.pdf),
  Theorem 3.3, p.8, for the HP2 transfer, its 2-local proof and separate odd-prime refinement.
- John Baez, [The Octonions](https://arxiv.org/abs/math/0105155),
  §§2.2,3.4,4.2, for the division algebra, Albert idempotent charts and F4/Spin9.
- Borel–Hirzebruch, [Characteristic Classes and Homogeneous Spaces I](https://hirzebruch.mpim-bonn.mpg.de/id/eprint/162/1/19_Characteristic%20classes%20and%20homogeneous%20spaces%20I.pdf),
  §19, especially Theorem19.4, for the Cayley-plane isotropy/class calculation.

- M. Kreck and S. Stolz, *HP2-bundles and elliptic homology*,
  Acta Math.171(1993),231–261,
  [primary paper](https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/6490-11511_2006_Article_BF02392533.pdf),
  §4, Proposition 4.2 and Lemma 4.3, pp.244–245, for the concrete
  quaternionic bundles and Newton gcd; §6 for the
  homology-ko comparison and transfer splitting distinctions.
- S. Stolz, *Simply connected manifolds of positive scalar curvature*,
  Annals of Math.136(1992),511–540,
  [publisher record](https://doi.org/10.2307/2946598), for the2-local
  HP2 transfer theorem and A(1) calculations.

- B. Guillou and C. Weibel, *Unstable operations in étale and motivic cohomology*,
  [arXiv:1301.0872v1](https://arxiv.org/abs/1301.0872v1), 2013,
  Definition 6.1, Theorem 6.2 and Theorem 6.5, pp.18–19. The algebra theorem
  is used with coefficient algebra F_p; the cochain construction supplies
  its ordinary topological application. These are the v1 locators.

- R. Gompf and A. Stipsicz, *4-Manifolds and Kirby Calculus*, AMS GSM 20,
  1999, §§3.1 and 8.3, for quartic and rational elliptic examples and their
  handle descriptions; the marked boundary Spin comparison is an additional
  target here, not inferred from characteristic-number equality.

- M. F. Atiyah, *Riemann surfaces and spin structures*, Ann. Sci. École Norm.
  Sup. (4) 4 (1971), 47–62,
  [open archive](https://www.numdam.org/item/ASENS_1971_4_4_1_47_0/),
  Theorem 2, p.48, and Theorem 5 with its proof, pp.59–60, for the
  quadratic function of a Spin surface, its values on embedded circles and
  its intersection-pairing polarization; §4, Proposition 4.1 and
  Theorem 3′, p.58, for the mod2 Spin-index boundary criterion and the
  count of bounding surface Spin structures.
- A. Hatcher, *Algebraic Topology*, Cambridge, 2002,
  [author's page](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf), §4.2,
  p.385, for η³=12ν in π₃S≅ℤ/24 and its 2-primary form η³=4ν; §4.L,
  properties (1)–(7) of Sqⁱ, p.489, and (1)–(6) of Pⁱ, pp.489–490, the Adem
  relations, p.496, and Theorems 4L.12, 4L.13 and 4L.16, pp.504, 506 and
  513, for the Steenrod operations of B4.1 and B4.7.
- A. M. Medina-Mardones, *New formulas for cup-i products and fast
  computation of Steenrod squares*,
  [arXiv:2105.08025v3](https://arxiv.org/abs/2105.08025v3), 2022,
  Definition 1 with equation (5), p.6, and Definition 2, p.7, for the F₂
  cup-i equation and the squares Sq^k[c]=[c cup_(n−k)c] of B4.1. These are
  the v3 locators.
- D. S. Freed, *Bordism: Old and New*, lecture notes, 2013,
  [author's page](https://web.ma.utexas.edu/users/dafr/bordism.pdf),
  Lecture 5, Proposition 5.55 and (5.57), p.45, for the stable framing of a
  compact Lie group and the Lie-framed circle as the generator of π₁S;
  Lecture 12, p.103, for bordism of maps as a generalized homology theory.
- R. Benedetti and P. Lisca, *Framing 3-manifolds with bare hands*, 2018,
  [arXiv:1806.04991v2](https://arxiv.org/abs/1806.04991v2), Theorem 1, p.1,
  and §2.1, pp.2–3, for closed three-manifold parallelization and its Wu/Spin route.
