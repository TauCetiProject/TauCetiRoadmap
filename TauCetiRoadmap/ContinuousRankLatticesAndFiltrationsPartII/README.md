# Roadmap: continuous rank lattices and their filtrations, part II

**Summary.** This roadmap builds a metric strand on CAT(0) spaces, some with a cone structure (a cone point 0 with a scaling action of the nonnegative reals), and a filtration strand on continuous rank lattices. They meet in the cone theorem: the square-integrable filtrations of a continuous rank lattice, with the L² distance of ContinuousRankLatticesAndFiltrations, form a Hadamard space (a complete CAT(0) space), and dilation makes it a metric cone. CAT(0) never includes completeness.

Headline statements:

- *Geodesic points and metric cones.* In a CAT(0) metric space, for x, y and t ∈ [0, 1], exactly one point p satisfies d(z, p)² ≤ (1 − t)·d(z, x)² + t·d(z, y)² − t(1 − t)·d(x, y)² for every z, and 1-Lipschitz maps of CAT(0) metric spaces that preserve d(x, y) preserve this point. With a cone structure, the pairing ⟨x, y⟩ = (‖x‖² + ‖y‖² − d(x, y)²)/2, ‖x‖ = d(x, 0), is homogeneous and superadditive: ⟨z, x⟩ + ⟨z, y⟩ ≤ ⟨z, x ⊞ y⟩. If x ⊞ x′ = 0, translation by x is an isometry of the cancellation set {z : ⟨z, x⟩ + ⟨z, x′⟩ = 0}, and compatible families of such pairs lie in one flat set, where every ⟨z, ·⟩ is additive.
- *Ultralimits and three inequalities.* Along any ultrafilter on any index set, at any scales, rescaled ultralimits of Hadamard spaces are Hadamard, with coordinatewise geodesic points; if the factors carry cone structures and the base points are their cone points, coordinatewise scaling is a cone structure on the ultralimit, with coordinatewise box sums. Spaces with the quadrilateral inequality have Enflo type 2 with constant 1. In a CAT(0) metric space, inductive means of weighted samples approach every minimiser b of their weighted squared-distance sum G at mean-square rate G(b)/(n + 1). In a Hadamard space, d(y, C)² ≤ d(y, A)² + d(y, B)² when A is closed, convex and nonempty, B is nonempty and C ⊇ proj_A(B).
- *The cone theorem and opposite filtrations.* On the Hadamard space 𝔉(L) of L² filtrations, const_0 and the dilations form a cone structure whose box sum is the sup-convolution, x ⊞ y = x ∗ y, and whose pairing is the mixed moment, ⟨x, y⟩ = M(x, y); so M(z, x) + M(z, y) ≤ M(z, x ∗ y) for all filtrations. x ∗ x′ = const_0 exactly when the joint rank measure is carried by the antidiagonal, and then ⟨z, x⟩ + ⟨z, x′⟩ = 0 exactly when every value S of z satisfies S = (S ⊓ x_a) ⊔ (S ⊓ x′_(−a)) at every non-atom a of the rank measure of x.
- *The canonical filtration.* Let P be a sublattice of L containing ⊥ and ⊤, and deg supermodular and closed on P with deg(⊥) = 0 and integrated degree ID_deg(y) ≤ B·‖y‖ for finite-step filtrations y with values in P. Then exactly one filtration h has its values in P, satisfies deg(S) ≤ ⟨1_S, h⟩ on P with equality at its values, and has deg(⊤) = m(h). Its norm ‖h‖ is the least nonnegative such B.

Neighbours: CATZeroSpaces and Tau Ceti supply the CAT(0) theory, LengthSpacesAndPointedLimitsDictionary the rescaled spaces, and ContinuousRankLatticesAndFiltrations the lattices, their filtrations and the L² distance.

## How to read the build

- Layers 1–6 are the metric strand: geodesic points and a dense criterion for Hadamard spaces (Layer 1); projections, barycentres and fixed points (Layer 2); squared Busemann limits (Layer 3); metric cone structures (Layer 4); three inequalities (Layer 5); products, rescaling and ultralimits (Layer 6).
- Layers 7–10 are the filtration strand: the cone theorem (Layer 7); functional calculus and maps of lattices (Layer 8); opposite filtrations (Layer 9); slope maximisers and the canonical filtration (Layer 10).

Layers 7–10 use Layers 1, 2 and 4. Layers 5 and 6 are final results of the metric strand, and no later layer uses them.

## Conventions

- **Spaces.** X is a metric space with distance d, unless a statement says pseudometric. A statement that survives replacing a point by one at distance 0 is made on pseudometric spaces where that is the natural generality (3.1, 5.1, 6.2).
- **Monotonicity.** "Increasing" and "decreasing" are weak, as in the base: a constant function or sequence is both. Strict monotonicity is always said explicitly.
- **CAT(0).** CAT(0) means Tau Ceti `TauCeti.IsCATZeroSpace`: X is a geodesic space, and the CN inequality holds at every metric midpoint. Completeness is not part of it. A Hadamard space is a complete CAT(0) metric space.
  - The CN inequality of m for x, y at z is d(z, m)² ≤ (d(z, x)² + d(z, y)²)/2 − d(x, y)²/4.
  - A CN point of x, y satisfies it at every z.
  - A metric midpoint m of x, y has d(x, m) = d(m, y) = d(x, y)/2.
- **Geodesic segments.** Tau Ceti `TauCeti.IsGeodesicSegment γ x y` for γ : ℝ → X: γ(0) = x, γ(1) = y, and d(γ(s), γ(t)) = abs(s − t)·d(x, y) for s, t ∈ [0, 1].
- **Convex sets and projections.** Convex means geodesically convex in the sense of CATZeroSpaces §3.1. In a Hadamard space, proj_K(y) is the nearest point of a closed convex nonempty K (CATZeroSpaces §3.3). For any nonempty C, d(y, C) is the infimum of d(y, c) over c ∈ C.
- **Concave functions.** f : X → ℝ is geodesically concave if t ↦ f(γ(t)) is concave on [0, 1] for every geodesic segment γ. Equivalently, −f is 0-convex along geodesics in the sense of Tau Ceti `TauCeti.ConvexAlongGeodesics`.
- **Group actions.** A group G acts on X by isometries: Mathlib `[Group G] [MulAction G X] [IsIsometricSMul G X]`.
- **Weights.** A probability vector is a finite family w_1, …, w_k ≥ 0 with sum 1.
- **Busemann functions.** For an isometric ray γ : [0, ∞) → X, Tau Ceti `TauCeti.busemann γ x` is ⨆_t (t − d(γ(t), x)). It is the negative of the other common convention lim_t (d(γ(t), x) − t), so it is concave, not convex, on a CAT(0) space.
- **Cone structures.** These are defined in 4.1, with the norm ‖x‖, the pairing ⟨x, y⟩ and the box sum x ⊞ y.
- **The base.** "Base k.n" is section k.n of ContinuousRankLatticesAndFiltrations, and its notation is used unchanged:
  - L is a continuous rank lattice, with rank val and rank distance rd;
  - 𝔉(L) is its set of L² filtrations (base 3.1), with the distance d (base 5.1, 5.3);
  - ν_(x,y) and μ_x are the joint rank measure and the rank measure (base 4.2), and σ_(x,S) is the slice measure (base 4.3(e));
  - m and M are the first and mixed moments (base 4.3);
  - const_c, 1_S, shift_c and finite-step filtrations are as in base 3.2;
  - φ∘x, the dilation a·x, truncation and discretisation are as in base 3.3;
  - x ∗ y is the convolution (base 7.1), and ID_deg is the integrated degree (base Layer 8).

  F_a(S) = deg(S) − a·val(S) is the slope functional at level a.
- **Partial objects.** Geodesic points, projections, barycentres, circumcentres, ultralimit distances and the canonical filtration are given by existence and uniqueness statements. A formalisation may define them by choice. No statement depends on values outside its hypotheses.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of CATZeroSpaces, LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations, and earlier sections.
- **Sources.** AAC26 locates statements, with SS = P/Framework/SubmoduleSystems and MU = P/MetricUltralimits under its folder projects/11-abc-roth-subspace-class-groups/src/.
  - The terms geodesic point and opposite are the source's, and its box, written ⊞₂ there, is the box sum ⊞ here. None of its machine-made theorem names is used, and the statements here are self-contained.
  - Its own CAT(0) class bundles completeness and the existence of CN points for all pairs; every statement here is made on Tau Ceti's class instead.
  - Its "radial action" is the cone structure here.
  - KL97 is a classical comparison.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. There:
  - geodesic points, box sums and nearest points are predicates (`IsGeodesicPoint`, `IsBoxSum`), never choices; in a CAT(0) metric space they determine their point (1.1);
  - a cone structure is a point together with a map ℝ≥0 × X → X satisfying the laws of a monoid action and the axioms of 4.1 (`IsConeStructure`), and the pairing based at the cone point is `basedPairing`; for a Mathlib action `MulAction ℝ≥0 X` the map is the action;
  - the filtration strand restates, with the same bodies, the definitions of ContinuousRankLatticesAndFiltrations that its statements need (`IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `SquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`), together with const_c, 1_S and the dilation of base 3.2 and 3.3 (`constFiltration`, `oneStepFiltration`, `filtrationDilation`); as there, L carries its complete-lattice structure, moments are integrals against joint rank measures, and a metric on 𝔉(L) is tied to `filtrationDist` by a hypothesis;
  - the rescaled ultralimit is the separation quotient of the type of admissible families (`AdmissibleFamily`), for a pseudometric tied to the 𝒰-limit by a hypothesis, whose existence is 6.2(a);
  - the geodesically convex sets of CATZeroSpaces §3.1 are restated as `IsGeodesicallyConvexSet`.

  Every headline statement is in the Lean file. The other targets, their Checks and the worked examples are not restated there.

## Layer 1: Geodesic points and a dense criterion

### 1.1 Geodesic points

Let X be a CAT(0) metric space, x, y ∈ X and t ∈ [0, 1]. Write D = d(x, y).

- (a) There is exactly one point p_t(x, y) with d(z, p)² ≤ (1 − t)·d(z, x)² + t·d(z, y)² − t(1 − t)·D² for every z ∈ X.
- (b) p_t(x, y) is the point at time t of every geodesic segment from x to y. This links (a) to the uniqueness of geodesic segments: two geodesic segments from x to y agree on [0, 1], Tau Ceti `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`. In particular d(p_s(x, y), p_t(x, y)) = abs(s − t)·D, and p_(1/2)(x, y) is the unique metric midpoint of x, y.
- (c) p_t(x, y) is the only point p with d(x, p) ≤ t·D and d(p, y) ≤ (1 − t)·D.
- (d) Let Y be a CAT(0) metric space and f : X → Y 1-Lipschitz with d(f(x), f(y)) = D. Then f(p_t(x, y)) = p_t(f(x), f(y)).

Lean: `IsGeodesicPoint` for the inequality of (a), `existsUnique_isGeodesicPoint` for (a), and `IsGeodesicPoint.map` for (d).

Route:

- (a) *Existence.* X is geodesic. For a geodesic segment γ from x to y, the point γ(t) satisfies the inequality by `TauCeti.IsGeodesicSegment.dist_sq_le`.
- (a) *Uniqueness.* Let p, p′ both satisfy it. Put z = x and z = y in the inequality of p′: d(x, p′)² ≤ t²D² and d(y, p′)² ≤ (1 − t)²D². Now put z = p′ in the inequality of p. The right side is at most (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0.
- (b) Every segment point γ(t) satisfies (a), so it is p_t. (So two segments from x to y agree on [0, 1], which is the Tau Ceti declaration cited in (b).) Then d(γ(s), γ(t)) = abs(s − t)·D for one segment γ gives the distance formula.
- (c) p_t satisfies both bounds by (b). For any p with both bounds, put z = p in (a). The right side is at most (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0.
- (d) d(f(x), f(p_t)) ≤ t·D and d(f(p_t), f(y)) ≤ (1 − t)·D. Since d(f(x), f(y)) = D, (c) in Y concludes.

*Needs:* Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`.

**Checks.**

- *Euclidean space.* In ℝⁿ, p_t(x, y) = (1 − t)x + ty, and (a) is the identity ‖z − p‖² = (1 − t)‖z − x‖² + t‖z − y‖² − t(1 − t)‖x − y‖².
- *Degenerate pair.* If x = y, then p_t = x for every t: by (c), d(x, p) ≤ 0.
- *Endpoints.* p_0 = x and p_1 = y: at t = 0, (c) forces d(x, p) = 0.
- *Isometry is not needed in (d).* The projection of ℝ² onto the first axis is 1-Lipschitz, and it preserves the distance of (0, 0) and (2, 0). It sends the midpoint (1, 0) to 1, the midpoint of 0 and 2.
- *Distance preservation is needed in (d).* On the tripod with legs of length 1 and centre o, let f collapse one leg onto o; it is 1-Lipschitz. Let x be the end of the collapsed leg and y the end of another leg. Then d(x, y) = 2 but d(f(x), f(y)) = 1. The point p_(1/4)(x, y) lies on the collapsed leg, so f sends it to o, while p_(1/4)(o, y) is at distance 1/4 from o.

(AAC26, SS/CAT0Geometry/IsClosedConvexNonempty.lean, SS/CAT0Geometry/LeOfSqLeSqInterLeft.lean, SS/CAT0Geometry/PriorityNormedAddCommGroup.lean.)

### 1.2 A dense criterion for Hadamard spaces

Let X be a complete metric space and D ⊆ X dense. Suppose that for any x, y ∈ D there is m ∈ X satisfying the CN inequality for x, y at every z ∈ D. Then X is a Hadamard space.

Route:

- *All z.* For fixed x, y and m both sides of the CN inequality are continuous in z. So it holds at every z ∈ X.
- *Approximation.* For x, y ∈ X take x_k → x and y_k → y in D, with CN points m_k, and put D_k = d(x_k, y_k).
  - The inequality of m_n at z = x_n gives d(x_n, m_n) ≤ D_n/2. So d(m_n, x_k) ≤ D_n/2 + d(x_n, x_k), and likewise for y.
  - The inequality of m_k at z = m_n gives d(m_n, m_k)² ≤ ((D_n/2 + d(x_n, x_k))² + (D_n/2 + d(y_n, y_k))²)/2 − D_k²/4.
  - The right side tends to 0, because D_n and D_k tend to d(x, y). So (m_k) is Cauchy. Its limit is a CN point of x, y, by continuity of both sides.
- *Conclusion.* X is complete and every pair has a CN point. CATZeroSpaces §1.1, (ii) ⇒ (i), concludes.

*Needs:* CATZeroSpaces §1.1; Mathlib `cauchySeq_tendsto_of_complete`.

**Checks.**

- *Euclidean plane.* D = ℚ² ⊆ ℝ², with m the midpoint of x, y, which lies in ℚ². The CN inequality is Apollonius's identity.
- *Completeness is needed.* X = D = ℚ²: every pair has a CN point (its midpoint), but ℚ² is not geodesic, so it is not CAT(0).
- *The CN condition is needed.* The circle of length 4, with D the dyadic points, is complete. Take the antipodal points 0 and 2 and any m, and put a = d(0, m), so that d(m, 2) = 2 − a. At z = m + 2 the CN inequality would read 4 ≤ ((2 − a)² + a²)/2 − 1. The right side is at most 1. By continuity it also fails at dyadic z near m + 2.

(AAC26, SS/CAT0Geometry/IsCompleteCAT0.lean, SS/CAT0Geometry/PriorityNormedAddCommGroup.lean.)

### Examples

Real inner product spaces, with p_t the affine combination; ℚ² ⊆ ℝ² as a dense set of CN points; ℚ² and the circle as non-examples.

### Dependencies

1.1 uses Tau Ceti's CAT(0) class and its strong convexity inequality along geodesic segments. 1.2 uses CATZeroSpaces §1.1.

## Layer 2: Projections, barycentres and fixed points

### 2.1 Equivariance and monotone limits of projections

Let X be a Hadamard space, x ∈ X, and K_n ⊆ X closed, convex and nonempty.

- (a) Let K ⊆ X be closed, convex and nonempty, and f : X → Y distance-preserving into a metric space Y. Then f(proj_K(x)) is the unique point of f(K) nearest to f(x). If Y is a Hadamard space, f(K) is closed and convex, and f(proj_K(x)) = proj_(f(K))(f(x)).
- (b) Let K_n be decreasing, and put K = ⋂_n K_n, which is closed and convex but may be empty, and p_n = proj_(K_n)(x). Then K is nonempty exactly when d(x, p_n) is bounded, and then p_n → proj_K(x).
- (c) Let K_n be increasing, and let C be the closure of ⋃_n K_n. Then C is closed, convex and nonempty, and proj_(K_n)(x) → proj_C(x).

(b) and (c) hold verbatim for families (K_α) indexed by a directed set, decreasing or increasing along it, with nets in place of sequences: the routes below use no countability, and Cauchy nets converge in X.

Route:

- (a) d(f(x), f(k)) = d(x, k) for k ∈ K, so nearest points correspond. In a Hadamard Y:
  - f(K) is complete, hence closed;
  - f maps geodesic segments to geodesic segments, and Y has unique geodesics (1.1(b)), so f(K) is convex.
- (b) Put r_n = d(x, p_n), an increasing sequence. If K ≠ ∅, r_n ≤ d(x, K).
  - Conversely, let r_n increase to r < ∞. For k ≥ n, p_k ∈ K_n. The Pythagoras inequality of CATZeroSpaces §3.3 gives d(p_n, p_k)² ≤ r_k² − r_n². So (p_n) is Cauchy. Its limit p lies in every K_n, hence in K, and d(x, p) = r.
  - Every q ∈ K has d(x, q) ≥ r_n for all n. So p is the nearest point.
- (c) ⋃ K_n is convex, since any two of its points lie in one K_n. Its closure is convex by Busemann convexity (CATZeroSpaces §2.1): segments between limits are limits of segments.
  - r_n = d(x, proj_(K_n)(x)) decreases to d(x, C).
  - For k ≥ n, the point proj_(K_n)(x) lies in K_k. Pythagoras gives d(proj_(K_n)(x), proj_(K_k)(x))² ≤ r_n² − r_k². Conclude as in (b).

*Needs:* 1.1; CATZeroSpaces §§2.1, 3.1, 3.3.

**Checks.**

- *Half-planes in ℝ².* K_n = {(u, v) : v ≥ n} decreases to ∅, and d(0, proj_(K_n)(0)) = n is unbounded, as (b) requires.
- *Discs.* K_n = closed disc of radius 1 + 1/n about 0 decreases to the unit disc. For x = (3, 0), proj_(K_n)(x) = (1 + 1/n, 0) → (1, 0).
- *Increasing segments.* K_n = [−n, n] × {0} in ℝ², C = ℝ × {0}, x = (5, 1). Then proj_(K_n)(x) = (min(n, 5), 0), which tends to (5, 0) = proj_C(x).
- *Equivariance into a non-Hadamard target.* Embed [0, 1] isometrically onto an arc of length 1 in the circle of length 4. The nearest point of the arc to the image of x is the image of proj, as (a) requires, although the circle is not CAT(0).

(AAC26, SS/CAT0Geometry/UnivEqProj.lean, SS/CAT0Geometry/ClosureGtProj.lean, which have (a) for isometries between Hadamard spaces, and (b) and (c) for directed families; the form of (a) for an arbitrary metric target follows by the route above.)

### 2.2 Barycentres in convex sets and along isometric embeddings

Let X be a Hadamard space, x_1, …, x_k ∈ X, and w a probability vector. The barycentre b_w(x) is the minimiser of G(z) = Σ_i w_i·d(z, x_i)². CATZeroSpaces §3.2 gives:

- its existence, since G is continuous and midpoint 1-strongly convex;
- the variance inequality d(z, b)² + Σ_i w_i·d(b, x_i)² ≤ Σ_i w_i·d(z, x_i)²;
- uniqueness, by the variance inequality at a second minimiser.

CATZeroSpaces §3.4 gives d(b_w(x), b_w(y)) ≤ Σ_i w_i·d(x_i, y_i). In Tau Ceti's terms, b_w(x) is the quadratic Fréchet barycentre of the measure Σ_i w_i·δ_(x_i): `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff` identifies the barycentres of `TauCeti.IsFrechetBarycenter` at exponent 2 with the minimisers of G, and `TauCeti.subsingleton_frechetBarycenters_two` gives uniqueness on a CAT(0) space. New here:

- (a) b_w(x) lies in every closed convex set C containing x_1, …, x_k.
- (b) For every distance-preserving f : X → Y into a Hadamard space Y, f(b_w(x)) = b_w(f(x_1), …, f(x_k)).

Route:

- (a) Put q = proj_C(b_w(x)). Projections are 1-Lipschitz (CATZeroSpaces §3.3, remark) and fix each x_i ∈ C. So d(q, x_i) ≤ d(b_w(x), x_i), hence G(q) ≤ G(b_w(x)). By uniqueness, q = b_w(x).
- (b) f(X) is closed and convex in Y (2.1(a)). By (a) in Y, the barycentre of the f(x_i) lies in f(X), say at f(z). The function G_Y equals G on f(X) through f. So z minimises G, and z = b_w(x).

*Needs:* 2.1; CATZeroSpaces §§3.2, 3.3, 3.4; Tau Ceti `TauCeti.IsFrechetBarycenter`, `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff`, `TauCeti.subsingleton_frechetBarycenters_two`.

**Checks.**

- *Euclidean space.* b_w(x) = Σ_i w_i·x_i, and (a) says it lies in the convex hull.
- *Degenerate weights.* With w = (1, 0, …, 0), b_w(x) = x_1. Points of weight 0 can be dropped.
- *Tripod.* On the tripod with legs of length 1, let the three ends have weight 1/3 each. The barycentre is the centre o: the value of G at o is 1, and at distance s ∈ (0, 1] along a leg it is ((1 − s)² + 2(1 + s)²)/3 = 1 + (2s + 3s²)/3 > 1.

(AAC26, SS/CAT0Geometry/UnivEqProj.lean, SS/CAT0Geometry/IsClosedConvexNonempty.lean.)

### 2.3 Fixed sets and fixed points near an orbit

Let a group G act on X by isometries, and write Fix(G) for its fixed set.

- (a) If X is CAT(0), Fix(G) is closed and convex.
- (b) Let X be a Hadamard space, x ∈ X and r ≥ 0 with d(g·x, x) ≤ r for every g ∈ G. Then G has a fixed point q with d(q, x) ≤ r, lying in every closed convex set that contains the orbit G·x. The existence of a fixed point is the fixed point theorem CATZeroSpaces §4.2; new here are the bound d(q, x) ≤ r and the location of q, both of which hold for the circumcentre of the orbit.
- (c) Let X be a Hadamard space, G finite, and y ∈ X. The barycentre of the family (g·y)_(g∈G) with uniform weights is proj_(Fix(G))(y).

Route:

- (a) Fix(G) is an intersection of closed sets. For fixed points x, y and g ∈ G, 1.1(d) gives g·p_t(x, y) = p_t(g·x, g·y) = p_t(x, y).
- (b) The orbit is nonempty and bounded. Let c be its circumcentre (CATZeroSpaces §4.1). Each g is an isometry and permutes the orbit, so g·c is again a circumcentre of it, and g·c = c by the uniqueness in CATZeroSpaces §4.1; this is the route of CATZeroSpaces §4.2. Its circumradius is at most the circumradius at x, which is at most r. Since x lies in the orbit, d(c, x) ≤ r.
  - For a closed convex C containing the orbit, proj_C(c) has circumradius at most that of c, because projections are 1-Lipschitz and fix the orbit.
  - So proj_C(c) is also a circumcentre, and equals c by uniqueness.
- (c) Write b for the barycentre.
  - For h ∈ G, h·b is the barycentre of the permuted family (hg·y)_g by 2.2(b), so h·b = b. Hence Fix(G) is nonempty, and it is closed and convex by (a).
  - For q ∈ Fix(G), (1/#G)·Σ_g d(q, g·y)² = (1/#G)·Σ_g d(g⁻¹·q, y)² = d(q, y)².
  - So b minimises d(·, y)² over Fix(G), and b = proj_(Fix(G))(y).

*Needs:* 1.1, 2.2; CATZeroSpaces §§3.3, 4.1, 4.2; Mathlib `IsIsometricSMul`, `isometry_smul`.

**Checks.**

- *Reflection of ℝ.* G = {±1} acting by multiplication and y = 3. The orbit is {3, −3}, its barycentre is 0, and Fix(G) = {0} with proj(3) = 0, as (c) requires. In (b) with x = 3 and r = 6, the fixed point 0 is within 3 of x.
- *Rotation of ℝ².* The rotation by π/2 generates a group of order 4, and the orbit of y = (1, 0) is the four unit vectors. Their barycentre is 0, and Fix = {0}, as (c) requires.
- *A bound r is needed in (b).* Translations of ℝ by ℤ move 0 by unbounded amounts, and they have no fixed point.
- *Convex sets in (b).* For the reflection of ℝ with x = 3, the fixed point 0 lies in every closed interval containing {3, −3}. It does not lie in the closed nonconvex set {3, −3}.

(AAC26, SS/CAT0Geometry/UnivEqProj.lean, SS/CAT0Geometry/UnivEqProj2.lean, SS/CAT0Geometry/PriorityNormedAddCommGroup.lean.)

### Examples

Nested discs and half-planes in ℝ²; weighted means in ℝⁿ; the tripod; finite rotation and reflection groups of the plane.

### Dependencies

2.1 uses 1.1 and CATZeroSpaces §§2.1, 3.1 and 3.3. 2.2 uses 2.1 and CATZeroSpaces §§3.2–3.4. 2.3 uses 1.1, 2.2 and CATZeroSpaces §§3.3, 4.1 and 4.2.

## Layer 3: Busemann limits in squared form

### 3.1 Squared Busemann limits

Let X be a pseudometric space, c ≥ 0, and γ : [0, ∞) → X with d(γ(s), γ(t)) = c·abs(s − t). For n ∈ X and t > 0 put

f_t(n) = (d(γ(0), γ(t))² − d(n, γ(t))²)/(2t).

- (a) As t → ∞, f_t(n) converges to a limit b_γ(n).
  - For c > 0, b_γ = c·β, where β is Tau Ceti `TauCeti.busemann` of the unit-speed ray ρ(s) = γ(s/c).
  - For c = 0, b_γ = 0.
- (b) b_γ is c-Lipschitz and b_γ(γ(0)) = 0. For ξ > 0, the ray t ↦ γ(ξt) has limit ξ·b_γ.
- (c) If X is a CAT(0) metric space:
  - b_γ is geodesically concave;
  - d(n, γ(1))² ≤ d(n, γ(0))² + c² − 2b_γ(n) for every n.

Route:

- (a) *c > 0.* Put u = ct and D_u = d(n, ρ(u)) = d(n, γ(t)). Then f_t(n) = c·(u − D_u)·(u + D_u)/(2u).
  - u − D_u is `TauCeti.busemannApprox` of ρ at u, which tends to β(n) (`TauCeti.tendsto_busemannApprox`).
  - abs(D_u − u) ≤ d(n, ρ(0)), so (u + D_u)/(2u) → 1.
- (a) *c = 0.* d(n, γ(t)) = d(n, γ(0)) for every t, so f_t(n) = −d(n, γ(0))²/(2t) → 0.
- (b) β is 1-Lipschitz (`TauCeti.lipschitzWith_busemann`). Also f_t(γ(0)) = 0 for every t. For the reparametrised ray, f_t equals ξ·f_(ξt).
- (c) *Concavity.* By `TauCeti.convexAlongGeodesics_dist_sq`, the function n ↦ −d(n, γ(t))² is concave along geodesic segments. So each f_t is geodesically concave, and pointwise limits of concave functions are concave.
- (c) *The inequality.* For t ≥ 1, the point γ(1) has d(γ(0), γ(1)) = c and d(γ(1), γ(t)) = c(t − 1). So γ(1) = p_(1/t)(γ(0), γ(t)) by 1.1(c). Apply 1.1(a) at z = n, and write d(n, γ(t))² = c²t² − 2t·f_t(n). The result is d(n, γ(1))² ≤ (1 − 1/t)·d(n, γ(0))² + c² − 2f_t(n). Let t → ∞.

*Needs:* 1.1; Tau Ceti `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`, `TauCeti.convexAlongGeodesics_dist_sq`.

**Checks.**

- *The line.* On ℝ with γ(t) = t, f_t(n) = (2nt − n²)/(2t) → n. So b_γ(n) = n, and the inequality of (c) is (n − 1)² ≤ n² + 1 − 2n, an equality.
- *Speed.* On ℝ with γ(t) = 2t, f_t(n) = (4nt − n²)/(2t) → 2n = c·β(n) with c = 2 and β(n) = n.
- *The plane.* In ℝ² with γ(t) = (t, 0) and n = (a, e): b_γ(n) = a, and (c) reads (a − 1)² + e² ≤ a² + e² + 1 − 2a, an equality.
- *The tripod.* Let γ run out along one leg from the centre o, with c = 1. For n at distance s on another leg, d(n, γ(t)) = s + t, so b_γ(n) = −s. For n at distance s on γ's leg, b_γ(n) = s. Along the segment from the point at distance s on a leg other than γ's, through o, to the point at distance s on γ's leg, b_γ runs linearly from −s to s. Along a segment between two legs other than γ's, b_γ is minus the distance to o, a concave function with a kink at o. The inequality of (c) at n on another leg reads (s + 1)² ≤ s² + 1 + 2s, an equality.
- *Sign convention.* b_γ increases along γ: b_γ(γ(s)) = c²s, since f_t(γ(s)) = (c²t² − c²(t − s)²)/(2t) = c²s − c²s²/(2t). Under the other common convention the limit would be −c²s. For γ(t) = 2t on ℝ this is b_γ(2s) = 4s, as in the Check "Speed".

(AAC26, SS/CAT0Geometry/HstTendstoCoeAtTop.lean, SS/CAT0Geometry/LeOfTendstoOfTendstoConstMul.lean, SS/CAT0Geometry/IsClosedConvexNonempty.lean.)

### Examples

Lines in ℝ and ℝ²; rays in the tripod.

### Dependencies

3.1 uses 1.1 and Tau Ceti's Busemann functions and convexity of the squared distance.

## Layer 4: Metric cone structures

### 4.1 Cone structures, norm and pairing

A cone structure on a metric space X is a point 0 ∈ X together with an action (a, x) ↦ a·x of the multiplicative monoid of nonnegative reals (Mathlib `MulAction ℝ≥0 X`), such that for all x, y and a, b ≥ 0:

- 0·x = 0, where the scalar 0 acts and the result is the point 0;
- d(a·x, a·y) = a·d(x, y);
- d(a·x, b·x) = abs(a − b)·d(x, 0).

The norm is ‖x‖ = d(x, 0) and the pairing is ⟨x, y⟩ = (‖x‖² + ‖y‖² − d(x, y)²)/2. Then a·0 = 0, ‖a·x‖ = a‖x‖, and ⟨x, x⟩ = ‖x‖².

Let X be a CAT(0) metric space with a cone structure. For all x, y, z and a, b ≥ 0:

- (a) a·x = p_a(0, x) for a ∈ [0, 1].
- (b) ⟨a·x, b·y⟩ = ab·⟨x, y⟩.
- (c) abs(⟨x, y⟩) ≤ ‖x‖·‖y‖.
- (d) ⟨z, ·⟩ is ‖z‖-Lipschitz and geodesically concave.
- (e) For γ(t) = t·z, the limit b_γ of 3.1 is ⟨z, ·⟩.

Route:

- (a) d(0, a·x) = a‖x‖ and d(a·x, x) = (1 − a)‖x‖. Apply 1.1(c).
- (b) ⟨a·x, a·y⟩ = a²⟨x, y⟩ follows from the axioms, so it is enough to show ⟨a·x, y⟩ = a⟨x, y⟩.
  - For a ∈ [0, 1], 1.1(a) at z = y with p = a·x = p_a(0, x) gives d(y, a·x)² ≤ (1 − a)‖y‖² + a·d(x, y)² − a(1 − a)‖x‖². Expanded, this says ⟨a·x, y⟩ ≥ a⟨x, y⟩.
  - Apply that bound to the pair (y, a·x): a²⟨x, y⟩ = ⟨a·y, a·x⟩ ≥ a⟨y, a·x⟩. So ⟨a·x, y⟩ ≤ a⟨x, y⟩ for a > 0. The case a = 0 is ⟨0, y⟩ = 0.
  - For a > 1 apply the case 1/a to a·x.
- (c) The triangle inequality gives abs(‖x‖ − ‖y‖) ≤ d(x, y) ≤ ‖x‖ + ‖y‖.
- (d) *Lipschitz bound.* Reshetnyak's inequality (CATZeroSpaces §1.3) for (z, 0, x, y) reads d(z, x)² + ‖y‖² ≤ ‖x‖² + d(y, z)² + 2‖z‖·d(x, y). That is ⟨z, y⟩ − ⟨z, x⟩ ≤ ‖z‖·d(x, y).
- (e) ⟨t·z, n⟩ = t⟨z, n⟩ by (b). So f_t(n) = (t²‖z‖² − d(n, t·z)²)/(2t) = ⟨z, n⟩ − ‖n‖²/(2t).
- (d) *Concavity.* By (e) and 3.1(c), ⟨z, ·⟩ = b_γ is geodesically concave.

Lean: `IsConeStructure` records the point 0 and the scaling as a function ℝ≥0 → X → X with the action laws 1·x = x and (ab)·x = a·(b·x) among its fields, so it carries the same data as a `MulAction` with the axioms above. `basedPairing` is the pairing, and `IsConeStructure.basedPairing_smul_smul` states (b).

*Needs:* 1.1, 3.1; CATZeroSpaces §1.3, which Tau Ceti has as `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`; Mathlib `MulAction`, `NNReal`.

**Checks.**

- *Inner product spaces.* A real inner product space with the usual scaling and 0 is a cone structure, and ⟨x, y⟩ is the inner product.
- *The half-line.* [0, ∞) ⊆ ℝ with multiplication is a cone structure on a CAT(0) space, with ⟨x, y⟩ = xy.
- *The axioms are independent of CAT(0).* ℝ² with the sup norm and the usual scaling is a cone structure on a non-CAT(0) space. There, for x = (1, 0) and y = (1, 1), ⟨x, y⟩ = (1 + 1 − 1)/2 = 1/2, while d(x/2, y) = 1 gives ⟨x/2, y⟩ = (1/4 + 1 − 1)/2 = 1/8 ≠ 1/4. So (b) fails without CAT(0).
- *Non-examples.* The trivial action a·x = x for a > 0 violates d(a·x, a·y) = a·d(x, y). The action a·x = a²x on ℝ violates d(a·x, b·x) = abs(a − b)·d(x, 0), since abs(a² − b²) ≠ abs(a − b) in general.

(AAC26, SS/CAT0Geometry/RadialMetricAction.lean, SS/CAT0Geometry/TendstoLimUnderEqGe2.lean, SS/CAT0Geometry/PowEqMatrix.lean.)

### 4.2 The box sum

On a CAT(0) metric space with a cone structure, x ⊞ y = 2·p_(1/2)(x, y). For all x, y, z, x′, y′ and a, b ≥ 0:

- (a) ‖x ⊞ y‖² = ‖x‖² + ‖y‖² + 2⟨x, y⟩, d(x, x ⊞ y) = ‖y‖, and ⟨x, x ⊞ y⟩ = ‖x‖² + ⟨x, y⟩.
- (b) *Superadditivity.* ⟨z, x⟩ + ⟨z, y⟩ ≤ ⟨z, x ⊞ y⟩.
- (c) p_t(x, y) = ((1 − t)·x) ⊞ (t·y) for t ∈ [0, 1].
- (d) The following laws hold:
  - x ⊞ y = y ⊞ x and x ⊞ 0 = x;
  - a·(x ⊞ y) = (a·x) ⊞ (a·y) and (a·x) ⊞ (b·x) = (a + b)·x.
- (e) d(x ⊞ y, x′ ⊞ y′) ≤ d(x, x′) + d(y, y′).
- (f) *Criterion.* If ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩, then w = x ⊞ y.

Route: let m = p_(1/2)(x, y), so that d(x, m) = d(m, y) = d(x, y)/2.

- (a) *The norm of m.* The CN inequality at z = 0 gives ‖m‖² ≤ (‖x‖² + ‖y‖²)/2 − d(x, y)²/4.
  - For the reverse inequality, compute d(2·m, x)² = 4‖m‖² + ‖x‖² − 4⟨m, x⟩ from 4.1(b), with 2⟨m, x⟩ = ‖m‖² + ‖x‖² − d(x, y)²/4. This gives d(2·m, x)² = 2‖m‖² − ‖x‖² + d(x, y)²/2, and likewise for y.
  - The CN inequality at z = 2·m, where d(2·m, m) = ‖m‖, then gives ‖m‖² ≥ (‖x‖² + ‖y‖²)/2 − d(x, y)²/4.
  - Multiplying the equality by 4 gives the formula for ‖x ⊞ y‖², and substituting it gives d(x, x ⊞ y) = ‖y‖. The last identity follows from these two.
- (b) The CN inequality at z, with the value of ‖m‖² from (a), reads 2⟨z, m⟩ ≥ ⟨z, x⟩ + ⟨z, y⟩. Then ⟨z, x ⊞ y⟩ = 2⟨z, m⟩ by 4.1(b).
- (c) Put w = ((1 − t)·x) ⊞ (t·y). By (a) and (b),
  - d(x, w)² = ‖x‖² + ‖w‖² − 2⟨x, w⟩ ≤ t²·d(x, y)², and likewise d(w, y)² ≤ (1 − t)²·d(x, y)².
  - Then 1.1(c) applies.
- (d) Midpoints are symmetric, and the midpoint of x and 0 is (1/2)·x by 4.1(a).
  - Scaling by a > 0 multiplies distances by a, so it maps metric midpoints to metric midpoints.
  - The midpoint of a·x and b·x is ((a + b)/2)·x, because d(a·x, c·x) = abs(a − c)·‖x‖.
- (e) Busemann convexity (CATZeroSpaces §2.1) bounds d(m, m′) by half the right side.
- (f) By (b), d(w, x ⊞ y)² = ‖w‖² + ‖x ⊞ y‖² − 2⟨w, x ⊞ y⟩ ≤ ‖w‖² − ‖x ⊞ y‖² ≤ 0.

Lean: `IsBoxSum` says that a point is 2·m for a point m satisfying the inequality of 1.1(a) at time 1/2, and `IsConeStructure.basedPairing_add_le` states (b).

*Needs:* 1.1, 4.1; CATZeroSpaces §2.1, which Tau Ceti has as `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.

**Checks.**

- *Inner product spaces.* x ⊞ y = x + y, and (b) is an equality.
- *The half-line.* On [0, ∞), x ⊞ y = x + y.
- *The tripod as a cone.* The tripod with infinite legs and centre 0, scaled along legs, is a cone structure on a CAT(0) space. For x and y at distances 1 and 2 on different legs:
  - the midpoint is at distance 1/2 from 0 on y's leg, so x ⊞ y is at distance 1 on y's leg;
  - ‖x ⊞ y‖² = 1 = 1 + 4 + 2⟨x, y⟩ with ⟨x, y⟩ = (1 + 4 − 9)/2 = −2;
  - d(x, x ⊞ y) = 2 = ‖y‖.

  On different legs ⟨u, v⟩ = −‖u‖·‖v‖. For z at distance 1 on the third leg, ⟨z, x⟩ = −1, ⟨z, y⟩ = −2 and ⟨z, x ⊞ y⟩ = −1. So (b) reads −3 ≤ −1, strict.

(AAC26, SS/CAT0Geometry/RadialMetricAction.lean, SS/CAT0Geometry/BoxMatrixIdentityEq.lean, SS/CAT0Geometry/PriorityNormedAddCommGroup.lean.)

### 4.3 Projections onto scaling-stable sets and translation along a direction

Let X be a CAT(0) metric space with a cone structure.

- (a) Let X be complete, and K ⊆ X closed, convex, nonempty and stable under scaling. For z ∈ X put p = proj_K(z). Then ⟨z, p⟩ = ‖p‖², and ⟨z, u⟩ ≤ ⟨p, u⟩ for every u ∈ K.
- (b) For all x, y, v, the function t ↦ d(x ⊞ t·v, y ⊞ t·v) is decreasing on [0, ∞).

Route:

- (a) *First identity.* The points a·p, a ≥ 0, lie in K. By 4.1(b), d(z, a·p)² = ‖z‖² + a²‖p‖² − 2a⟨z, p⟩, and this is least at a = 1. If ‖p‖ > 0 its derivative vanishes there; if ‖p‖ = 0 both sides are 0.
- (a) *Second inequality.* Expand the Pythagoras inequality d(z, p)² + d(p, u)² ≤ d(z, u)² of CATZeroSpaces §3.3 in norms and pairings. With the first identity it becomes ⟨z, u⟩ ≤ ⟨p, u⟩.
- (b) Put τ = t/(1 + t).
  - By 4.2(c), (d), x ⊞ t·v = (1 + t)·p_τ(x, v).
  - For 0 ≤ σ ≤ τ < 1, the point p_τ(x, v) lies on the segment from p_σ(x, v) to v at time (τ − σ)/(1 − σ), by 1.1(b).
  - Busemann convexity (CATZeroSpaces §2.1) for the segments from p_σ(x, v) and from p_σ(y, v) to v gives d(p_τ(x, v), p_τ(y, v)) ≤ ((1 − τ)/(1 − σ))·d(p_σ(x, v), p_σ(y, v)).
  - Multiply by 1 + t = 1/(1 − τ).

*Needs:* 1.1, 4.1, 4.2; CATZeroSpaces §§2.1, 3.3.

**Checks.**

- *Inner product spaces.* For a closed convex cone K, (a) is the classical characterisation of the projection onto a cone. The distance in (b) is constant: d(x + tv, y + tv) = d(x, y).
- *A strict decrease on the tripod cone.* Let x and y be at distance 1 on legs 1 and 2, and v at distance 1 on leg 3. Then d(x, t·v) = 1 + t.
  - For t ≤ 1, x ⊞ t·v lies at distance 1 − t on leg 1 and y ⊞ t·v at distance 1 − t on leg 2, so the distance is 2(1 − t).
  - For t ≥ 1, both lie at distance t − 1 on leg 3, so the distance is 0.
- *Half-line.* On [0, ∞) with K = [0, ∞) and z = 3, p = 3 and ⟨z, p⟩ = 9 = ‖p‖².

(AAC26, SS/CAT0Geometry/TendstoLimUnderEqGe2.lean for (a), SS/CAT0Geometry/BoxMatrixIdentityEq.lean for (b).)

### 4.4 Flat sets

In a CAT(0) metric space with a cone structure, a flat set is a set K such that:

- 0 ∈ K;
- K is closed under scaling and ⊞;
- ⟨z, x ⊞ y⟩ = ⟨z, x⟩ + ⟨z, y⟩ for all z, x, y ∈ K.

For every flat set K:

- (a) ⊞ is associative on K.
- (b) d(x ⊞ z, y ⊞ z) = d(x, y) for x, y, z ∈ K.
- (c) The closure of K is a flat set.

Route:

- (a) Put w = (x ⊞ y) ⊞ z and w′ = x ⊞ (y ⊞ z), both in K.
  - By 4.2(a) and additivity, ‖w‖² and ‖w′‖² both equal ‖x‖² + ‖y‖² + ‖z‖² + 2(⟨x, y⟩ + ⟨x, z⟩ + ⟨y, z⟩).
  - Additivity, with ⟨u, u ⊞ v⟩ = ‖u‖² + ⟨u, v⟩ from 4.2(a), gives ⟨w, w′⟩ = ⟨w, x⟩ + ⟨w, y⟩ + ⟨w, z⟩. This is the same sum.
  - So d(w, w′)² = ‖w‖² + ‖w′‖² − 2⟨w, w′⟩ = 0.
- (b) Expand d(x ⊞ z, y ⊞ z)² with 4.2(a) and additivity. Every term with z cancels.
- (c) Pairings are continuous (4.1(d)) and ⊞ is continuous (4.2(e)).

Lean: `IsFlatSet` is the definition.

*Needs:* 4.1, 4.2; in the Checks only, Mathlib `ConvexCone`.

**Checks.**

- *Inner product spaces.* Every convex cone containing 0 is flat. The open half-line (0, ∞) ⊆ ℝ is a convex cone in Mathlib's sense (`ConvexCone` asks only for positive scalars) and is not flat, since it lacks 0.
- *The tripod cone.* The union of two legs is flat: it is isometric to ℝ with its cone structure. The whole tripod is not: for x, y, z at distance 1 on the three legs, x ⊞ y = 0, but ⟨z, x⟩ + ⟨z, y⟩ = −2 ≠ 0.

(AAC26, SS/CAT0Geometry/RadialMetricAction.lean, SS/CAT0Geometry/BoxMatrixIdentityEq.lean, which have the definition and (a); (b) and (c) follow by the route above.)

### 4.5 Opposite pairs and their cancellation sets

In a CAT(0) metric space with a cone structure, x and x′ are opposite if x ⊞ x′ = 0. Their cancellation set is E(x, x′) = {z : ⟨z, x⟩ + ⟨z, x′⟩ = 0}.

- (a) x and x′ are opposite exactly when 0 is their midpoint. Then ‖x′‖ = ‖x‖, d(x, x′) = 2‖x‖ and ⟨x, x′⟩ = −‖x‖². Conversely, ‖x′‖ = ‖x‖ and ⟨x, x′⟩ ≤ −‖x‖² imply that x and x′ are opposite.
- (b) Let x, x′ be opposite and E = E(x, x′). Then:
  - ⟨z, x⟩ + ⟨z, x′⟩ ≤ 0 for every z, so E = {z : ⟨z, x⟩ + ⟨z, x′⟩ ≥ 0};
  - E is closed, convex, stable under scaling and ⊞, and contains 0, x and x′;
  - ⟨·, x⟩ and ⟨·, x′⟩ are additive on E;
  - (z ⊞ x) ⊞ x′ = z for z ∈ E;
  - d(z ⊞ x, w ⊞ x) = d(z, w) and ⟨z, w ⊞ x⟩ = ⟨z, w⟩ + ⟨z, x⟩ for z, w ∈ E.
- (c) *Composition.* Let (x, x′) and (y, y′) be opposite pairs with y, y′ ∈ E(x, x′). Then:
  - x, x′ ∈ E(y, y′);
  - x ⊞ y and x′ ⊞ y′ are opposite;
  - E(x, x′) ∩ E(y, y′) ⊆ E(x ⊞ y, x′ ⊞ y′).

Route:

- (a) From 2·m = 0, m = (1/2)·(2·m) = 0. Then d(x, 0) = d(0, x′) = d(x, x′)/2. For the converse, ‖x ⊞ x′‖² = ‖x‖² + ‖x′‖² + 2⟨x, x′⟩ ≤ 0 by 4.2(a).
- (b) Write g(z) = ⟨z, x⟩ + ⟨z, x′⟩.
  - *Sign.* g(z) ≤ ⟨z, x ⊞ x′⟩ = ⟨z, 0⟩ = 0 by 4.2(b).
  - *Shape.* g is continuous, homogeneous (4.1(b)) and geodesically concave (4.1(d)). So E = {g ≥ 0} is closed, scaling-stable and convex, and then ⊞-stable. Also g(x) = ‖x‖² − ‖x‖² = 0.
  - *Additivity.* For z, w ∈ E, 4.2(b) gives ⟨z ⊞ w, x⟩ ≥ ⟨z, x⟩ + ⟨w, x⟩ and the same for x′. The sum of the two left sides is g(z ⊞ w) = 0, and the sum of the right sides is g(z) + g(w) = 0. So both are equalities.
  - *Cancellation.* Put u = z ⊞ x ∈ E. Then ⟨u, x′⟩ = ⟨z, x′⟩ − ‖x‖², so ‖u ⊞ x′‖² = ‖z‖² + 2g(z) = ‖z‖². Also ⟨z, u⟩ + ⟨z, x′⟩ = ‖z‖² + g(z) = ‖z‖² by 4.2(a). The criterion 4.2(f) gives z = u ⊞ x′.
  - *Isometry.* d(z ⊞ x, w ⊞ x) ≤ d(z, w) by 4.2(e). Conversely, by cancellation, d(z, w) = d((z ⊞ x) ⊞ x′, (w ⊞ x) ⊞ x′) ≤ d(z ⊞ x, w ⊞ x).
  - *Translated pairing.* 4.2(b) gives ⟨z, w ⊞ x⟩ ≥ ⟨z, w⟩ + ⟨z, x⟩. Cancellation and 4.2(b) give ⟨z, w⟩ ≥ ⟨z, w ⊞ x⟩ + ⟨z, x′⟩, and −⟨z, x′⟩ = ⟨z, x⟩.
- (c) *Symmetry.* Additivity of ⟨·, x⟩ on E(x, x′) at y ⊞ y′ = 0 gives ⟨y, x⟩ = −⟨y′, x⟩. That is, x ∈ E(y, y′), and likewise x′ ∈ E(y, y′).
  - *The norms.* The same computation with x′ gives ⟨x, y⟩ = ⟨x′, y′⟩, so ‖x ⊞ y‖ = ‖x′ ⊞ y′‖.
  - *The pairing.* Put u = x ⊞ y. The translated pairing of (b) in E(x, x′) gives ⟨u, x′ ⊞ y′⟩ = ⟨u, y′⟩ + ⟨u, x′⟩. Additivity gives ⟨u, x′⟩ = −‖x‖² − ⟨x, y⟩ in E(x, x′), and ⟨u, y′⟩ = −⟨x, y⟩ − ‖y‖² in E(y, y′). So ⟨u, x′ ⊞ y′⟩ = −‖u‖², and (a) applies.
  - *The cancellation sets.* For z in both sets, the translated pairing in each gives ⟨z, x ⊞ y⟩ + ⟨z, x′ ⊞ y′⟩ = g(z) + (⟨z, y⟩ + ⟨z, y′⟩) = 0.

Lean: `cancellationSet` is E(x, x′), and `IsConeStructure.boxSum_isometry_of_opposite` states the part of (b) on translation by x: it maps E into E, preserves distances there, and is inverted by translation by x′.

*Needs:* 4.1, 4.2.

**Checks.**

- *Inner product spaces.* The opposite of x is −x, and E(x, −x) is the whole space. The identities of (b) are those of a vector space.
- *The half-line.* Only 0 has an opposite.
- *The tripod cone.* No point other than 0 has an opposite in the half-line, but in the tripod the point at distance 1 on leg 1 has opposites at distance 1 on legs 2 and 3. So opposites need not be unique. For x on leg 1 and x′ on leg 2, both at distance 1, E(x, x′) is the union of legs 1 and 2. A point z at distance s on leg 3 has g(z) = −2s < 0.

(AAC26, SS/CAT0Geometry/ProdMkLeftHn.lean, SS/CAT0Geometry/BoxMatrixIdentityEq.lean, SS/L2Filtrations/TopComapBoundConstData.lean.)

### 4.6 A flat set through compatible opposite pairs

Let X be a CAT(0) metric space with a cone structure. Let (x_j, x′_j), j ∈ J, be opposite pairs that are compatible: x_k, x′_k ∈ E(x_j, x′_j) for all j, k ∈ J. Put E_J = ⋂_j E(x_j, x′_j), with E_∅ = X, and let K be the set of y ∈ E_J that have an opposite y′ ∈ E_J with E_J ⊆ E(y, y′). Then:

- K is a flat set;
- K contains every x_j and x′_j;
- every pairing sum ⟨·, x_j⟩ + ⟨·, x′_j⟩ vanishes on K.

Route:

- *The family.* x_j ∈ E_J by compatibility, with opposite x′_j ∈ E_J and E_J ⊆ E(x_j, x′_j). Likewise for x′_j.
- *Zero and scaling.* 0 ∈ K with opposite 0, since E(0, 0) = X. For y ∈ K and a > 0, a·y′ is an opposite of a·y by 4.2(d), and E(a·y, a·y′) = E(y, y′) by 4.1(b).
- *Box sums.* Let y, w ∈ K with opposites y′, w′. Then w, w′ ∈ E_J ⊆ E(y, y′). So 4.5(c) applies:
  - y ⊞ w and y′ ⊞ w′ are opposite;
  - E_J ⊆ E(y, y′) ∩ E(w, w′) ⊆ E(y ⊞ w, y′ ⊞ w′).

  Both box sums lie in E_J by 4.5(b).
- *Flatness.* For z, y, w ∈ K, we have z, y ∈ E_J ⊆ E(w, w′). The translated pairing of 4.5(b) gives ⟨z, y ⊞ w⟩ = ⟨z, y⟩ + ⟨z, w⟩.

Lean: `IsConeStructure.exists_isFlatSet_of_compatible` states the existence of such a flat set.

*Needs:* 4.1, 4.2, 4.4, 4.5.

**Checks.**

- *Inner product spaces.* Every family (x_j, −x_j) is compatible, and K is the whole space.
- *The tripod cone.* The pairs (x, x′) on legs 1 and 2 and (y, y′) on legs 1 and 3 are not compatible: y′ ∉ E(x, x′). The single pair (x, x′) gives K = legs 1 and 2, a flat set isometric to ℝ.

(AAC26, SS/FiniteMassSystems/ExistsTopComapBound.lean, SS/CAT0Geometry/ProdMkLeftHn.lean.)

### Examples

Real inner product spaces; the half-line; the tripod cone with infinite legs, where superadditivity is strict and opposites are not unique.

### Dependencies

4.1 uses 1.1, 3.1 and CATZeroSpaces §1.3. 4.2 uses 1.1, 4.1 and CATZeroSpaces §2.1. 4.3 uses 1.1, 4.1–4.2 and CATZeroSpaces §§2.1, 3.3. 4.4 and 4.5 use 4.1–4.2. 4.6 uses 4.1–4.2 and 4.4–4.5.

## Layer 5: Three inequalities

### 5.1 The cube inequality

Let X be a pseudometric space with the quadrilateral inequality: for all w, x, y, z,

d(w, y)² + d(x, z)² ≤ d(w, x)² + d(x, y)² + d(y, z)² + d(z, w)².

Every CAT(0) pseudometric space has this property, with no completeness, and so does every ultrametric space (CATZeroSpaces §1.3).

For q ≥ 0 and every map s ↦ x_s from {0, 1}^q to X:

Σ_s d(x_s, x_(s̄))² ≤ Σ_s Σ_(i=1..q) d(x_s, x_(s⊕e_i))².

Here s̄ is the complementary vertex, and s ⊕ e_i changes the i-th coordinate. This is Enflo type 2 with constant 1.

Route: induction on q.

- *Small cases.* For q = 0 both sides are 0. For q = 1 both sides are 2d(x_0, x_1)².
- *Splitting.* For the step from q to q + 1 write s = (s′, ε). For each s′ ∈ {0, 1}^q, apply the quadrilateral inequality to (x_(s′,0), x_(s̄′,0), x_(s̄′,1), x_(s′,1)), and sum over s′.
- *Diagonals.* The diagonals d(x_(s′,0), x_(s̄′,1)) and d(x_(s̄′,0), x_(s′,1)) are the distances d(x_s, x_(s̄)). Over all s′ they give the left side for q + 1.
- *Sides.* The sides along the last coordinate give Σ_s d(x_s, x_(s⊕e_(q+1)))².
- *Inductive hypothesis.* The other sides are the diagonal sums of the two q-cubes s′ ↦ x_(s′,0) and s′ ↦ x_(s′,1). By the inductive hypothesis they are bounded by the edge sums along the first q coordinates.

Lean: `sum_dist_sq_compl_le`, with the quadrilateral inequality as a hypothesis. There a vertex s is the set of its coordinates equal to 1, so s̄ is its complement and s ⊕ e_i its symmetric difference with {i} (Mathlib `symmDiff`).

*Needs:* CATZeroSpaces §1.3.

**Checks.**

- *A flat square.* In ℝ with q = 2 and x_s = s_1 + s_2 (values 0, 1, 1, 2), the left side is 4 + 4 + 0 + 0 = 8, and the right side counts four unit edges twice, 8. This is an equality.
- *The ℓ¹ plane.* The quadrilateral inequality is needed. In ℝ² with the ℓ¹ norm and x_s = s, the left side is 4·2² = 16, and the right side is 4·2·1 = 8. The ℓ¹ plane also fails the quadrilateral inequality for the unit square: 4 + 4 > 1 + 1 + 1 + 1.
- *Ultrametric.* Take the three-point space {a, b, c} with all distances 1, and x_(0,0) = x_(1,1) = a, x_(1,0) = b, x_(0,1) = c. The left side is 0 + 0 + 1 + 1 = 2, and the right side is 8.

(AAC26, SS/CAT0Geometry/DistLePow.lean, for its complete CAT(0) spaces; the form for spaces with the quadrilateral inequality follows by the route above.)

### 5.2 Inductive means

Let X be a CAT(0) metric space, z_1, …, z_N ∈ X, w a probability vector, and b a minimiser of G(y) = Σ_j w_j·d(y, z_j)². No completeness is assumed. In a Hadamard space b exists and is the barycentre of 2.2. Put V = Σ_j w_j·d(z_j, b)².

The inductive mean of a finite sequence y_0, …, y_n is m_n, where m_0 = y_0 and m_(k+1) = p_(1/(k+2))(m_k, y_(k+1)). Then for every n ≥ 0,

Σ_(j_0,…,j_n) w_(j_0)⋯w_(j_n)·d(m_n(z_(j_0), …, z_(j_n)), b)² ≤ V/(n + 1).

*Group orbits.* Let X be a Hadamard space, a finite group G act on X by isometries, and y ∈ X. Let p be the projection of y onto the fixed set. Then the average over (g_0, …, g_n) ∈ G^(n+1) of d(m_n(g_0·y, …, g_n·y), p)² is at most d(y, p)²/(n + 1).

Route:

- *The recursion.* Let a_k be the weighted average of d(m_k, b)² over (j_0, …, j_k), so a_0 = V. Put t = 1/(k + 2).
  - 1.1(a) at z = b gives d(b, m_(k+1))² ≤ (1 − t)·d(b, m_k)² + t·d(b, z_(j_(k+1)))² − t(1 − t)·d(m_k, z_(j_(k+1)))².
  - Average over j_(k+1). The variance inequality at z = m_k bounds Σ_j w_j·d(m_k, z_j)² below by d(m_k, b)² + V. It holds for any minimiser b of G with no completeness: G is midpoint 1-strongly convex by the CN inequality, and CATZeroSpaces §3.2 gives the variance inequality for such a minimiser on a geodesic space.
  - This gives a_(k+1) ≤ ((k + 1)/(k + 2))²·a_k + V/(k + 2)².
- *Induction.* If a_k ≤ V/(k + 1), then a_(k+1) ≤ V·((k + 1) + 1)/(k + 2)² = V/(k + 2).
- *Group orbits.* Take z_g = g·y with uniform weights. Then b = p by 2.3(c), and V = (1/#G)·Σ_g d(y, g⁻¹·p)² = d(y, p)².

Lean: `sum_prod_mul_dist_sq_le` states the weighted bound, with b given as a minimiser and the inductive means given through the inequality of 1.1(a).

*Needs:* 1.1, 2.2, 2.3; CATZeroSpaces §3.2.

**Checks.**

- *Running averages.* In ℝ the inductive mean is the running average (y_0 + ⋯ + y_n)/(n + 1), and the bound is an equality.
  - For z = (0, 1) with weights (1/2, 1/2): b = 1/2 and V = 1/4.
  - At n = 1 the four inductive means are 0, 1/2, 1/2, 1, and the average of d(m_1, b)² is (1/4 + 0 + 0 + 1/4)/4 = 1/8 = V/2.
- *Reflection.* G = {±1} on ℝ, y = 3, p = 0. At n = 1 the means are 3, 0, 0, −3, with average square 9/2 = d(y, p)²/2.
- *n = 0.* The bound is the definition of V.

(AAC26, SS/CAT0Geometry/DistLePow.lean, which has the group-orbit form; the weighted bound for a finite family, and its form without completeness, follow by the route above.)

### 5.3 Projections onto three sets

Let X be a Hadamard space, A closed, convex and nonempty, B nonempty, and C ⊆ X a set containing proj_A(B). Then for every y ∈ X,

d(y, C)² ≤ d(y, A)² + d(y, B)².

Here d(y, A) = d(y, proj_A(y)). When B is also closed and convex, d(y, B) = d(y, proj_B(y)), and the right side is d(y, proj_A(y))² + d(y, proj_B(y))².

Route:

- *A lemma.* For u, v ∈ X, d(u, proj_A(v))² ≤ d(u, proj_A(u))² + d(u, v)². To see it, put p = proj_A(u) and p′ = proj_A(v).
  - The quadrilateral inequality (CATZeroSpaces §1.3) for (u, p, p′, v) gives d(u, p′)² + d(p, v)² ≤ d(u, p)² + d(p, p′)² + d(p′, v)² + d(v, u)².
  - The Pythagoras inequality at v (CATZeroSpaces §3.3) gives d(v, p′)² + d(p′, p)² ≤ d(v, p)².
- *Conclusion.* For v ∈ B, the point proj_A(v) lies in C, so the lemma at u = y gives d(y, C)² ≤ d(y, A)² + d(y, v)². Take the infimum over v ∈ B.

Lean: `IsGeodesicallyConvexSet` restates the convexity of CATZeroSpaces §3.1, and `infDist_sq_le_add_of_nearest_mem` is the statement, with C given as a set containing every nearest point in A of a point of B.

*Needs:* CATZeroSpaces §§1.3, 3.1, 3.3; Mathlib `Metric.infDist`.

**Checks.**

- *Coordinate axes.* In ℝ² take A the first axis, B the second, and C = {0} = proj_A(B). For y = (a, e), both sides equal a² + e².
- *The lemma for u ∈ A.* It reads d(u, proj_A(v)) ≤ d(u, v), since proj_A fixes u and is 1-Lipschitz.
- *The family form.* For a family K(S) indexed by finite sets, take A = K(S), B = K(T) and C = K(S ∩ T). The hypothesis K(S) ∩ K(T) = K(S ∩ T) is not used, only proj_(K(S))(K(T)) ⊆ K(S ∩ T).
- *A two-point B.* In ℝ² take A the first axis, B = {(0, 1), (0, −1)} and C = {0} = proj_A(B). For y = (3, 1), d(y, C)² = 10, d(y, A)² = 1 and d(y, B)² = 9, so the inequality is an equality.

(AAC26, SS/CAT0Geometry/DistLePow.lean, which has the lemma and the family form of the Checks; the form for a nonempty B follows by the route above.)

### Examples

Squares and cubes in ℝ and in ultrametric spaces; the ℓ¹ plane as a non-example; running averages; coordinate axes.

### Dependencies

5.1 uses CATZeroSpaces §1.3. 5.2 uses 1.1, 2.2, 2.3 and CATZeroSpaces §3.2. 5.3 uses CATZeroSpaces §§1.3, 3.1 and 3.3.

## Layer 6: Products, rescaling and ultralimits

### 6.1 Finite products and rescaled spaces

- (a) Let ι be a finite type and X_i CAT(0) metric spaces. Then the L² product `PiLp 2 X`, with d(x, y)² = Σ_i d(x_i, y_i)², is CAT(0). Its geodesic points are coordinatewise, and it is a Hadamard space if every X_i is.
- (b) Let X be CAT(0) and c > 0. Then the rescaled space of X by c of LengthSpacesAndPointedLimitsDictionary §2.1 (a copy of X with distance c·d) is CAT(0), with the same geodesic points. It is a Hadamard space if X is, by the completeness statement of 2.1 there.

Real inner product spaces (`TauCeti.instIsCATZeroSpace`), binary L² products and convex subsets (CATZeroSpaces §6.1 and its remark) are imported, not restated.

Route:

- (a) *Distances.* `PiLp.dist_eq_sum` at p = 2.
- (a) *Geodesics.* The family of geodesic segments of the factors is a geodesic segment of the product, since d² = (s − t)²·Σ_i d(x_i, y_i)².
- (a) *Midpoints.* A metric midpoint of the product is a metric midpoint in each coordinate. Let d_i be the coordinate distances of the two points and a_i, b_i those to the midpoint. Then Σ a_i² = Σ b_i² = d²/4 and d_i ≤ a_i + b_i. So d² ≤ Σ(a_i + b_i)² ≤ d², and equality forces a_i = b_i = d_i/2. The CN inequality is the sum of those of the factors.
- (a) *Completeness.* `PiLp.completeSpace`.
- (b) The identification with X is a dilation of ratio c (LengthSpacesAndPointedLimitsDictionary §2.1). So geodesic segments and metric midpoints correspond, and the CN inequality is homogeneous of degree 2 in the distance. The rescaled space is complete exactly when X is (2.1 there).

*Needs:* 1.1; CATZeroSpaces §6.1; LengthSpacesAndPointedLimitsDictionary §2.1; Mathlib `PiLp`, `PiLp.dist_eq_sum`, `PiLp.completeSpace`.

**Checks.**

- *Euclidean space.* `PiLp 2` of n copies of ℝ is Euclidean ℝⁿ.
- *Degenerate products.* For ι empty, the product is one point. For one factor it is isometric to that factor.
- *The ℓ¹ product fails.* CATZeroSpaces §6.1 checks that the ℓ¹ product of two lines is not CAT(0). So the exponent 2 is needed.
- *Rescaling ℝ.* Rescaling ℝ by c is isometric to ℝ through x ↦ cx.

(AAC26, MU/CAT0Ultralimits/MetricSpaceDist.lean.)

### 6.2 Rescaled ultralimits

Let I be any set, 𝒰 any ultrafilter on I, (X_i, o_i) pointed pseudometric spaces and s_i real numbers.

- A family x = (x_i) ∈ ∏_i X_i is admissible if abs(s_i)·d(x_i, o_i) is bounded on some member of 𝒰.
- For admissible x, y put ρ(x, y) = 𝒰-lim abs(s_i)·d(x_i, y_i).
- The rescaled ultralimit X_𝒰 is the metric quotient of the admissible families for ρ, Mathlib `SeparationQuotient`. Write [x] for the class of x.

Statements:

- (a) ρ is a well-defined pseudometric, so X_𝒰 is a metric space. Families that agree on a member of 𝒰 have the same class.
- (b) X_𝒰 is complete if 𝒰 is countably incomplete (some sequence of members of 𝒰 has empty intersection, that is, 𝒰 is not a Mathlib `CountableInterFilter`), or if X_i is complete for every i in some member of 𝒰. Every nonprincipal ultrafilter on a countable set is countably incomplete, and every ultrafilter on every index set is covered when the factors are complete.

Route:

- (a) abs(s_i)·d(x_i, y_i) ≤ abs(s_i)·d(x_i, o_i) + abs(s_i)·d(o_i, y_i) is bounded on a member of 𝒰. A real family bounded on a member of 𝒰 has a 𝒰-limit, since closed intervals are compact (`isCompact_iff_ultrafilter_le_nhds`, `tendsto_nhds_limUnder`). The triangle inequality passes to 𝒰-limits.
- (b) By `Metric.complete_of_convergent_controlled_sequences`, it is enough to show that every sequence [u^n] with ρ(u^n, u^(n+1)) < 2^(−n) converges.
  - Let B_n be the set of i with abs(s_i)·d(u^k_i, u^(k+1)_i) < 2^(−k) for all k < n. This is a finite intersection of members of 𝒰, decreasing in n, with B_0 = I.
  - If 𝒰 is countably incomplete, choose decreasing members U_n of 𝒰 with U_0 = I and empty intersection, and replace each B_n by B_n ∩ U_n. Otherwise let A ∈ 𝒰 be a member on which the X_i are complete, and replace B_n by B_n ∩ A for n ≥ 1. The B_n stay decreasing members of 𝒰 with B_0 = I.
  - Put n(i) = sup{n : i ∈ B_n} ∈ ℕ ∪ {∞}. In the first case n(i) < ∞ for every i. In the second, n(i) = ∞ implies i ∈ A.
  - Define v_i as follows:
    - v_i = u^(n(i))_i when n(i) < ∞;
    - v_i is a limit of the Cauchy sequence (u^n_i) in the complete X_i when n(i) = ∞ and s_i ≠ 0;
    - v_i = o_i when n(i) = ∞ and s_i = 0.
  - Then abs(s_i)·d(u^n_i, v_i) ≤ 2^(1−n) for every i ∈ B_n. So v is admissible, and ρ(u^n, v) ≤ 2^(1−n).

Lean: `AdmissibleFamily` is the type of admissible families, the subtype of the product cut out by Mathlib `Filter.IsBoundedUnder` along 𝒰, and `exists_pseudoMetricSpace_admissibleFamily` states (a): some pseudometric on it is the 𝒰-limit of the rescaled distances.

*Needs:* Mathlib `Ultrafilter`, `CountableInterFilter`, `SeparationQuotient`, `SeparationQuotient.instMetricSpace`, `isCompact_iff_ultrafilter_le_nhds`, `tendsto_nhds_limUnder`, `Metric.complete_of_convergent_controlled_sequences`; in the Checks only, ContinuousRankLatticesAndFiltrations §11.4.

**Checks.**

- *Principal ultrafilters.* For the principal ultrafilter at i₀ with s_(i₀) = 1, every family is admissible, and X_𝒰 is isometric to X_(i₀), or to its metric quotient when X_(i₀) is only pseudometric. A principal ultrafilter is countably complete, so the completeness of the factors in the second case of (b) is needed: X_(i₀) = ℚ gives ℚ.
- *Incomplete factors.* For X_i = ℚ, o_i = 0, s_i = 1 and a nonprincipal 𝒰 on ℕ, [x] ↦ 𝒰-lim x_i is an isometry of X_𝒰 onto ℝ: ρ(x, y) = abs(𝒰-lim x_i − 𝒰-lim y_i), and a rational sequence converging to r is sent to r. So X_𝒰 is complete although no factor is, as the first case of (b) says. This is the setting of KL97, Lemma 2.4.2 (p. 132): nonprincipal ultrafilters on ℕ, s_i = 1 and arbitrary pointed metric spaces.
- *Asymptotic cone of ℝ.* For X_i = ℝ, o_i = 0, s_i = 1/i and a nonprincipal 𝒰 on ℕ, [x] ↦ 𝒰-lim x_i/i is an isometry of X_𝒰 onto ℝ.
- *Zero scales.* If s_i = 0 on a member of 𝒰, X_𝒰 is one point.
- *Base ultraproducts.* Base 11.4 forms an ultraproduct of continuous rank lattices with bounded total ranks. Its metric space (L, rd) is the rescaled ultralimit with s_i = 1 and o_i = ⊥, where every family is admissible. The lattice structure is the base's; the general metric carrier is the one here.

(AAC26, MU/CAT0Ultralimits/SeparationQuotientMetricSpace.lean, MU/CAT0Ultralimits/CompleteSpace.lean, MU/CAT0Ultralimits/MkCongr2.lean, which have (a) and the completeness when every factor is complete; the countably incomplete case follows by the route above.)

### 6.3 Ultralimits of Hadamard spaces and of cones

In the setting of 6.2:

- (a) If every X_i is a Hadamard space, then X_𝒰 is a Hadamard space, and p_t([x], [y]) = [(p_t(x_i, y_i))_i].
- (b) Let every X_i be a metric space with a cone structure, with o_i = 0_i. Then a·[x] = [(a·x_i)] and the point [(0_i)] form a cone structure on X_𝒰, and:
  - ‖[x]‖ = 𝒰-lim abs(s_i)·‖x_i‖;
  - ⟨[x], [y]⟩ = 𝒰-lim s_i²·⟨x_i, y_i⟩;
  - box sums are coordinatewise: if u_i = 2·m_i for every i in a member of 𝒰, where m_i satisfies the inequality of 1.1(a) at time 1/2 for x_i, y_i, then (m_i), with m_i = 0_i off that member, is admissible, [m] satisfies that inequality for [x], [y] in X_𝒰, and [u] = 2·[m].

  Neither completeness nor CAT(0) of the X_i is used. When every X_i is a Hadamard space, the points m_i are the midpoints of 1.1, X_𝒰 is a Hadamard space by (a), and the last clause reads [x] ⊞ [y] = [(x_i ⊞ y_i)].

Route:

- (a) *Well-defined.* The family (p_t(x_i, y_i)) is admissible, since d(o_i, p_t(x_i, y_i)) ≤ d(o_i, x_i) + d(x_i, y_i). Its class depends only on [x] and [y], by Busemann convexity (CATZeroSpaces §2.1).
- (a) *The inequality.* Multiply the inequality of 1.1(a) in each coordinate by s_i² and take 𝒰-limits. So the class satisfies 1.1(a) in X_𝒰 at every [z]. In particular CN points exist.
- (a) *Conclusion.* X_𝒰 is complete by 6.2(b), and CATZeroSpaces §1.1 makes it CAT(0). The uniqueness in 1.1(a) identifies the geodesic points.
- (b) *Scaling.* a·x is admissible, since d(a·x_i, 0_i) = a‖x_i‖. Its class depends only on [x], since d(a·x_i, a·y_i) = a·d(x_i, y_i). The three axioms pass to 𝒰-limits.
- (b) *Formulas.* The norm and pairing are polynomials in distances.
- (b) *Box sums.* The inequality of 1.1(a) at z = x_i gives d(x_i, m_i) ≤ d(x_i, y_i)/2, so (m_i) is admissible. Multiplying the inequality by s_i² and taking 𝒰-limits, as in (a), gives it at every [z]. The family (2·m_i) is the scaling of (m_i) and agrees with u on a member of 𝒰, so [u] = 2·[m] by 6.2(a). For Hadamard factors, the uniqueness in 1.1(a), applied in X_𝒰, makes [m] the midpoint of [x] and [y].

Lean: `separationQuotient_admissibleFamily_hadamard` states (a) and `exists_isConeStructure_separationQuotient` states (b) without the two limit formulas, which follow from the distance formula; there the factors are metric spaces with cone structures, and box sums are the predicate `IsBoxSum`. Both take the pseudometric on the admissible families as a hypothesis tied to the 𝒰-limit, so they do not depend on how 6.2(a) is proved.

*Needs:* 1.1, 4.1, 4.2, 6.2; CATZeroSpaces §§1.1, 2.1.

**Checks.**

- *Euclidean space.* Constant X_i = ℝⁿ with s_i = 1/i and a nonprincipal 𝒰 on ℕ gives ℝⁿ, through [x] ↦ 𝒰-lim x_i/i. Its box sum is +, as (b) requires.
- *The tripod cone.* Constant X_i = the tripod cone with s_i = 1 and a principal 𝒰 gives the tripod cone back. The coordinatewise box sum of 6.3(b) is that of 4.2, Checks.
- *Base points at the cone points are needed in (b).* Take X_i = ℝ with a·x = ax, s_i = 1, a nonprincipal 𝒰 on ℕ and o_i = i. The family x_i = i is admissible, but x_i ⊞ x_i = 2·x_i = 2i lies at distance i from o_i, unbounded on every member of 𝒰. So neither [x] ⊞ [x] nor 2·[x] is given coordinatewise, and the cone points 0_i form no admissible family. Yet X_𝒰 is isometric to ℝ, through [x] ↦ 𝒰-lim (x_i − i).
- *Classical counterpart.* KL97 §2.4.2, Lemma 2.4.2 and Lemma 2.4.4 (p. 132), treat nonprincipal ultrafilters on ℕ and spaces with curvature bounded above by κ. (a) extends their case κ = 0 to every ultrafilter on every index set and to all scales.

(AAC26, MU/CAT0Ultralimits/MkCongr2.lean, MU/CAT0Ultralimits/CompleteSpace.lean, MU/UltraproductsAndIdempotents/SeparationQuotientZeroSmul.lean.)

### Examples

Euclidean spaces as L² products; rescaled lines; the asymptotic cone of ℝ; principal ultrapowers; the ultrapower of ℚ along a nonprincipal ultrafilter, which is ℝ; the ultraproduct metric of base 11.4.

### Dependencies

6.1 uses 1.1, CATZeroSpaces §6.1 and LengthSpacesAndPointedLimitsDictionary §2.1. 6.2 uses Mathlib's ultrafilters and separation quotients. 6.3 uses 1.1, 4.1–4.2, 6.2 and CATZeroSpaces §§1.1 and 2.1.

## Layer 7: The cone of L² filtrations

Throughout, L is a continuous rank lattice and 𝔉(L) the set of its L² filtrations with the distance d of base 5.1 and 5.3.

### 7.1 Convolution midpoints

For x, y ∈ 𝔉(L) put m = (1/2)·(x ∗ y), the dilation by 1/2 of the convolution.

- (a) d(x, m) = d(m, y) = d(x, y)/2. So m is a metric midpoint of x, y, for all x and y.
- (b) For z ∈ 𝔉(L), m satisfies the CN inequality for x, y at z exactly when M(z, x) + M(z, y) ≤ M(z, x ∗ y). More precisely, the right side of the CN inequality minus its left side equals M(z, x ∗ y) − M(z, x) − M(z, y).
- (c) If x and y are finite-step, m is a CN point of x, y.

Route: write w = x ∗ y.

- *Scaling.* By base 4.4 with φ the identity and ψ(t) = t/2 (base 3.3), M(u, (1/2)·w) = M(u, w)/2 for every u, and M((1/2)·w, (1/2)·w) = M(w, w)/4.
- *Convolution moments.* Base 7.2(c) gives M(w, w) = M(x, x) + M(y, y) + 2M(x, y) and M(x, w) = M(x, x) + M(x, y). Base 7.2(a) gives w = y ∗ x.
- (a) Base 5.1(c) gives d(x, m)² = M(x, x) + M(w, w)/4 − M(x, w) = (M(x, x) + M(y, y) − 2M(x, y))/4 = d(x, y)²/4. The same holds for y by symmetry.
- (b) Expand both sides of the CN inequality with base 5.1(c) and the identities above. Every term cancels except M(z, w) − M(z, x) − M(z, y).
- (c) Base 8.3.

*Needs:* ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.1, 7.2, 8.3.

**Checks.**

- *Two lines.* In K² with normalised dimension, let ℓ₁, ℓ₂, ℓ₃ be distinct lines, x = 1_(ℓ₁) and y = 1_(ℓ₂).
  - x ∗ y = const_1 (base 7.1, Checks), so m = const_(1/2).
  - d(x, m)² = ∫ (s − 1/2)² dμ_x = 1/4 = d(x, y)²/4.
  - At z = 1_(ℓ₃), the CN inequality reads 1/4 ≤ (1 + 1)/2 − 1/4 = 3/4. The difference 1/2 is M(z, const_1) − 0 − 0 = m(z).
- *Measure algebra.* For the filtrations of X and Y, m is the filtration of (X + Y)/2. The CN inequality is the parallelogram identity in L², an equality.

(AAC26, SS/L2Filtrations/DistIdentity.lean, SS/L2Filtrations/MixedMoment.lean.)

### 7.2 The cone theorem

- (a) (𝔉(L), d) is a Hadamard space.
- (b) The point const_0 and the dilations (a, x) ↦ a·x form a cone structure on 𝔉(L). For it:
  - x ⊞ y = x ∗ y;
  - ⟨x, y⟩ = M(x, y) = ∫ st dν_(x,y);
  - ‖x‖² = M(x, x) = ∫ a² dμ_x.

Route:

- (a) 𝔉(L) is complete (base 6.2), and the finite-step filtrations are dense in it (base 6.4(a)). Any two finite-step filtrations have a CN point, valid at every z (7.1(c)). The dense criterion 1.2 concludes.
- (b) *Action.* 1·x = x and (ab)·x = a·(b·x) by base 3.3(a); 0·x = const_0 by base 3.3(b).
- (b) *Axioms.* By base 4.4 and 5.1(b), d(a·x, a·y)² = ∫ (as − at)² dν_(x,y) = a²·d(x, y)². Also d(a·x, b·x)² = (a − b)²·∫ s² dμ_x, and ∫ s² dμ_x = d(x, const_0)².
- (b) *Norm and pairing.* The norm is d(x, const_0). The pairing formula is base 5.1(c).
- (b) *Box sum.* By (a) and 1.1(b), x and y have exactly one metric midpoint. By 7.1(a) it is (1/2)·(x ∗ y). So x ⊞ y = 2·((1/2)·(x ∗ y)) = x ∗ y.

Lean: `isCATZeroSpace_squareIntegrableFiltration` states (a) and `exists_isConeStructure_squareIntegrableFiltration` states (b), each for a metric on the L² filtrations given as a hypothesis equal to the distance of base 5.1. `constFiltration` is const_c and `filtrationDilation` is the dilation of base 3.3.

*Needs:* 1.1, 1.2, 4.1, 4.2, 7.1; ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 5.3, 6.2, 6.4; in the Checks only, ContinuousRankLatticesAndFiltrations §1.4(b) and Tau Ceti `TauCeti.FiniteMeasuredSets`.

**Checks.**

- *Measure algebra.* Let L be the measure algebra of a probability space (Tau Ceti `TauCeti.FiniteMeasuredSets`, base 1.4(b)).
  - X ↦ ({X ≥ a})_a is an isometric bijection from L² onto 𝔉(L). It is onto because X(ω) = sup{a ∈ ℚ : ω ∈ A_a} for representatives A_a of the values x_a.
  - It carries + to ∗, scaling by a ≥ 0 to dilation, and E[XY] to the pairing. So the cone is a Hilbert space.
- *Two lines.* In K² with normalised dimension:
  - ‖1_ℓ‖² = 1/2, ⟨1_(ℓ₁), 1_(ℓ₂)⟩ = 0 and d(1_(ℓ₁), 1_(ℓ₂))² = 1;
  - 1_(ℓ₁) ⊞ 1_(ℓ₂) = const_1, of norm² 1 = 1/2 + 1/2 + 2·0, as 4.2(a) requires.
- *Not a Hilbert space.* ⟨1_(ℓ₃), 1_(ℓ₁) ⊞ 1_(ℓ₂)⟩ = m(1_(ℓ₃)) = 1/2, while ⟨1_(ℓ₃), 1_(ℓ₁)⟩ + ⟨1_(ℓ₃), 1_(ℓ₂)⟩ = 0. So {1_(ℓ₁), 1_(ℓ₂), 1_(ℓ₃)} lies in no flat set.
- *Weighted flags.* For the subspaces of Kⁿ with normalised dimension, every filtration is finite-step, and 𝔉(L) is the space of weighted flags. For two flags in a common adapted basis with weights λ_i and λ′_i, ν is (1/n)·Σ_i δ_(λ_i, λ′_i). So d² = (1/n)·Σ_i (λ_i − λ′_i)², the normalised Euclidean distance in a common apartment of the vector building (comparison).
- *Total rank 0.* 𝔉(L) is one point.

(AAC26, SS/L2Filtrations/DistIdentity.lean, SS/L2Filtrations/TopComapBoundConstData.lean, SS/L2Filtrations/IsClosedMembership.lean.)

### 7.3 Superadditivity of the mixed moment

For all x, y, z ∈ 𝔉(L), M(z, x) + M(z, y) ≤ M(z, x ∗ y). This extends base 8.3 from finite-step x, y to all filtrations.

Route: 4.2(b) with the identifications of 7.2(b). Equivalently: by 7.2(a) the metric midpoint (1/2)·(x ∗ y) satisfies the CN inequality, and 7.1(b) translates it.

Lean: `integral_mul_add_integral_mul_le_supConv`, with the mixed moments as integrals against joint rank measures.

*Needs:* 4.2, 7.1, 7.2.

**Checks.**

- *Two lines.* For z = 1_(ℓ₃): 0 + 0 < 1/2.
- *Measure algebra.* E[ZX] + E[ZY] = E[Z(X + Y)], an equality.
- *Not finite-step.* In the measure algebra of Lebesgue measure on [0, 1], take X(ω) = ω and Y(ω) = ω². Both filtrations have infinitely many values, which base 8.3 does not cover. For Z = X, M(z, x) + M(z, y) = 1/3 + 1/4 = M(z, x ∗ y).

(AAC26, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/TopComapBoundConstData.lean, which have the finite-step case and the cone structure of 7.2; the general case follows by the route above.)

### Examples

The Hilbert space L² of a probability space; weighted flags and the vector building; the two- and three-line configurations of K².

### Dependencies

7.1 uses ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.1–7.2 and 8.3. 7.2 uses 1.1, 1.2, 4.1–4.2, 7.1 and ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 5.3, 6.2 and 6.4. 7.3 uses 4.2 and 7.1–7.2.

## Layer 8: Functional calculus and maps of lattices

### 8.1 Functional calculus

Let φ and ψ be increasing functions ℝ → ℝ with linear growth (base 3.3), and x, y ∈ 𝔉(L). The image of ν_(x,y) under (s, t) ↦ (φ(s), ψ(t)) is ν_(φ∘x, ψ∘y), which is base 4.4 and is not restated.

- (a) d(φ∘x, ψ∘y)² = ∫ (φ(s) − ψ(t))² dν_(x,y), and ⟨φ∘x, ψ∘y⟩ = ∫ φ(s)ψ(t) dν_(x,y). In particular d(φ∘x, ψ∘x)² = ∫ (φ − ψ)² dμ_x.
- (b) If φ is K-Lipschitz, then x ↦ φ∘x is K-Lipschitz.
- (c) (φ∘x) ⊞ (ψ∘x) = (φ + ψ)∘x. The set of φ∘x, over increasing φ with linear growth, is a flat set.
- (d) *Discretisation.* For δ > 0 and θ ∈ ℝ, the discretisation g∘x with mesh δ and offset θ satisfies d(x, g∘x) ≤ δ·val(⊤)^(1/2).
- (e) *Truncation.* The truncations of x at A tend to x as A → ∞.
- (f) *Shift sandwich.* If δ ≥ 0, x ≤ shift_δ(y) and y ≤ shift_δ(x), then d(x, y) ≤ δ·val(⊤)^(1/2).

Route:

- (a) Base 4.4 and 5.1(b), and 7.2(b) here.
- (b) (φ(s) − φ(t))² ≤ K²(s − t)².
- (c) *Box sum.* Apply the criterion 4.2(f) with w = (φ + ψ)∘x. By (a), ‖w‖² = ∫ (φ + ψ)² dμ_x = ‖φ∘x‖² + ‖ψ∘x‖² + 2⟨φ∘x, ψ∘x⟩, which is ‖(φ∘x) ⊞ (ψ∘x)‖² by 4.2(a). Also ⟨w, φ∘x⟩ + ⟨w, ψ∘x⟩ = ∫ (φ + ψ)² dμ_x.
- (c) *Flat set.* The set contains const_0 = 0∘x and is closed under scaling (base 3.3(a)) and ⊞. The pairing ⟨χ∘x, (φ + ψ)∘x⟩ = ∫ χ·(φ + ψ) dμ_x is additive.
- (d) The discretisation map g satisfies 0 ≤ s − g(s) < δ. By (a), d² ≤ δ²·μ_x(ℝ) = δ²·val(⊤).
- (e) d² = ∫ (s − max(−A, min(s, A)))² dμ_x ≤ ∫_(abs(s)>A) s² dμ_x, which tends to 0 by dominated convergence.
- (f) x_a ≤ y_(a−δ) for every a. By base 4.3(c), ν_(x,y)([a, ∞) × (−∞, a − δ)) = rel(x_a, y_(a−δ)) = 0. The set {t < s − δ} is the union of these sets over rational a, so s − t ≤ δ for ν_(x,y)-almost every (s, t). Symmetrically t − s ≤ δ, and base 5.1(b) concludes.

*Needs:* 4.2, 4.4, 7.2; ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 4.4, 5.1; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`; in the Checks only, ContinuousRankLatticesAndFiltrations §6.4.

**Checks.**

- *Measure algebra.* φ∘x is the filtration of φ(X), and (c) is φ(X) + ψ(X).
- *Sharp sandwich.* x = const_0 and y = const_δ satisfy the hypotheses of (f), and d(x, y) = δ·val(⊤)^(1/2).
- *Uniform variable.* For X uniform on [0, 1] with δ = 1/n and θ = 0, d² = 1/(3n²) ≤ 1/n² = δ²·val(⊤) (base 6.4, Checks).
- *Sharp Lipschitz constant.* φ(s) = 2s gives the dilation by 2, which multiplies distances by exactly 2.
- *A flat set in the two-line plane.* For x = 1_ℓ, the functional calculus of x consists of the filtrations with values ⊤ ⊇ ℓ ⊇ 0 at two increasing levels. It is isometric to {(u, v) ∈ ℝ² : u ≤ v} with the Euclidean metric divided by √2, whose squared distance is ((u − u′)² + (v − v′)²)/2.

(AAC26, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/IsClosedMembership.lean, SS/FiniteMassSystems/ShiftIsCompl.lean.)

### 8.2 Maps of lattices

Let f : L → L′ be a monotone map of continuous rank lattices with val′∘f = val and f(⊤) = ⊤. Then f(⊥) = ⊥, and for x ∈ 𝔉(L), f∘x : a ↦ f(x_a) lies in 𝔉(L′) (base 3.4).

- (a) rel′(f(u), f(v)) ≤ rel(u, v) for u, v ∈ L. So the map x ↦ f∘x:
  - is 1-Lipschitz;
  - preserves norms, const_0 and dilations;
  - satisfies ⟨f∘x, f∘y⟩ ≥ ⟨x, y⟩.
- (b) If d(f∘x, f∘y) = d(x, y), then f∘(x ∗ y) = (f∘x) ∗ (f∘y).
- (c) Suppose f also preserves ⊓. Then:
  - f is a lattice embedding;
  - x ↦ f∘x is an isometry that preserves joint rank measures and ∗;
  - its image is the set of z ∈ 𝔉(L′) with every value in f(L).
- (d) *Morphisms and actions.* A rank-preserving morphism of finite-mass systems (base 12.1) satisfies (c) on each lattice Sub(ι) of distinguished subspaces (base 10.3). A group G acting on a finite-mass system by rank-preserving automorphisms therefore acts on each 𝔉(Sub(ι)), by isometries that fix const_0 and commute with dilations and ∗. Layer 2 applies to this action.
- (e) *Controlled maps.* Let f instead be monotone with f(⊤) = ⊤ and f(⊥) = ⊥, and suppose there is C ≥ 0 with val′(f(u)) − val′(f(v)) ≤ C·(val(u) − val(v)) whenever v ≤ u. Then x ↦ f∘x is C^(1/2)-Lipschitz.

Route:

- (a) *Relative ranks.* f(u ⊓ v) ≤ f(u) ⊓ f(v), so rel′(f(u), f(v)) ≤ val(u) − val(u ⊓ v).
- (a) *The map.* The distance of base 5.1 is defined through the integrals of rel, so it does not increase. Norms are preserved because μ_(f∘x) = μ_x. For a > 0, (a·x)_b = x_(b/a), so f commutes with dilations; and f∘const_0 = const_0. The pairing is then (‖x‖² + ‖y‖² − d²)/2.
- (b) x ↦ f∘x is a 1-Lipschitz map of CAT(0) spaces (7.2(a)). By 1.1(d) it preserves the midpoint, and it commutes with dilation by 2. Then 7.2(b) gives ⊞ = ∗.
- (c) *Embedding.* rel′(f(u), f(v)) = rel(u, v). If f(u) ≤ f(v), then rel(u, v) = 0 and u ≤ v. Modularity gives val′(f(u) ⊔ f(v)) = val(u ⊔ v), so f preserves ⊔.
- (c) *Measures and image.* val′(f(x_a) ⊓ f(y_b)) = val(x_a ⊓ y_b), so ν_(f∘x, f∘y) = ν_(x,y). For z with values in f(L), put x_a = f⁻¹(z_a). It is decreasing. Left-continuity and conditions (3)–(6) of base 3.1 follow from val(x_a) = val′(z_a), strict monotonicity and base 1.3(b).
- (d) Base 12.1: rank-preserving morphisms preserve rank and meets, and preserve the total mass, so they send ⊤ to ⊤.
- (e) rel′(f(u), f(v)) ≤ val′(f(u)) − val′(f(u ⊓ v)) ≤ C·rel(u, v). So d² does not increase by more than the factor C.

*Needs:* 1.1, 2.3, 7.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1.

**Checks.**

- *A strict contraction.* Let L be the measure algebra of the uniform measure on {1, 2, 3}, and L′ the subspaces of K³ with normalised dimension. Let f send:
  - {i} to ℓ_i, for three distinct lines ℓ_i in a plane Π;
  - every two-element set to Π;
  - ∅ and {1, 2, 3} to 0 and K³.

  f is monotone, preserves val and ⊤, but not ⊓. For x = 1_({1,2}) and y = 1_({1,3}), d(x, y)² = rd = 2/3, while f∘x = f∘y = 1_Π. The pairing rises from 1/3 to 2/3.
- *Sharp controlled constant.* The doubling map U ↦ U × U from K² to K⁴ with val = dim has C = 2 (base 3.4, Checks). It sends 1_(ℓ₁), 1_(ℓ₂), at d² = rd(ℓ₁, ℓ₂) = 2, to filtrations at d² = rd(ℓ₁ × ℓ₁, ℓ₂ × ℓ₂) = 4 = C·2.
- *General linear groups.* GL(V) acts on the system of subspaces of the V^ι (base 12.1, Checks), and so by isometries on the space of weighted flags of V^ι.

(AAC26, SS/CAT0Geometry/DistBound.lean, SS/FiniteMassSystems/ComapSubmodule2.lean, SS/L2Filtrations/MixedMoment.lean.)

### Examples

Functions of a random variable; the functional calculus of one flag as a flat sector; three lines in a plane as images of a three-point measure algebra; the doubling map; GL(V) acting on weighted flags.

### Dependencies

8.1 uses 4.2, 4.4, 7.2 and ContinuousRankLatticesAndFiltrations §§3.2–3.3, 4.3, 4.4 and 5.1. 8.2 uses 1.1, 2.3, 7.2 and ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.4, 4.2, 5.1, 10.3 and 12.1.

## Layer 9: Opposite filtrations

x, x′ ∈ 𝔉(L) are opposite if x ∗ x′ = const_0, that is, if x ⊞ x′ = 0 in the cone of 7.2.

### 9.1 Opposite filtrations and complements

- (a) x and x′ are opposite exactly when s + t = 0 for ν_(x,x′)-almost every (s, t).
- (b) If so, then:
  - μ_(x′) is the image of μ_x under s ↦ −s;
  - val(x_a ⊓ x′_(−b)) = μ_x([a, b]) for a ≤ b.
- (c) If so, then for every a:
  - x_a ⊔ x′_(−a) = ⊤, and x_a ⊓ x′_(−a) = ⊥ exactly when μ_x({a}) = 0;
  - x_a and ⨆_(b>−a) x′_b are always complements.
- (d) Conversely, if x_a and x′_(−a) are complements for every a in a dense subset of ℝ, then x and x′ are opposite.

Route:

- (a) ‖x ∗ x′‖² = ∫ (s + t)² dν_(x,x′), by base 7.1, and 7.2(b) here.
- (b) ν_(x,x′) is the image of μ_x under s ↦ (s, −s). Its second marginal is μ_(x′) (base 4.3(a)), and ν_(x,x′)(Q(a, −b)) = μ_x([a, b]).
- (c) *The pair x_a, x′_(−a).* By (b), val(x_a ⊓ x′_(−a)) = μ_x({a}). By modularity, val(x_a ⊔ x′_(−a)) = μ_x([a, ∞)) + μ_x((−∞, a]) − μ_x({a}) = val(⊤). Strict monotonicity concludes.
- (c) *The regularised pair.* Base 4.3(d) with U = [a, ∞) and V = (−a, ∞) gives val(x_a ⊓ ⨆_(b>−a) x′_b) = μ_x(∅) = 0. The join has full rank as before.
- (d) Let G₀ be a countable dense subset of the given set (`Dense.exists_countable_dense_subset`).
  - For a ∈ G₀, the meet condition gives ν(Q(a, −a)) = 0. The join condition gives ν({s < a, t < −a}) = 0 by inclusion–exclusion.
  - Each point with s + t > 0 lies in some Q(a, −a) with a ∈ G₀, and each point with s + t < 0 in some {s < a, t < −a}.
  - So s + t = 0 almost everywhere.

Lean: `supConv_eq_constFiltration_zero_iff` states (a).

*Needs:* 7.2; ContinuousRankLatticesAndFiltrations §§4.2, 4.3, 7.1; Mathlib `Dense.exists_countable_dense_subset`.

**Checks.**

- *Measure algebra.* The opposite of the filtration of X is that of −X, and {X ≥ a} and {−X ≥ −a} meet in {X = a}, which is null exactly when P(X = a) = 0.
- *Two lines.* In K² with normalised dimension, let x = 1_ℓ and x′ = shift_(−1)(1_(ℓ′)) for a line ℓ′ ≠ ℓ.
  - x′ is ⊤ for a ≤ −1, ℓ′ for −1 < a ≤ 0, and 0 after.
  - On quadrants, ν(Q(1, 0)) = val(ℓ ⊓ ℓ′) = 0, ν(Q(1, −1)) = ν(Q(0, 0)) = 1/2 and ν(Q(0, −1)) = 1. So ν_(x,x′) = (δ_(1,−1) + δ_(0,0))/2, and x, x′ are opposite.
  - Every ℓ′ ≠ ℓ gives an opposite, so opposites are not unique. ℓ′ = ℓ does not: then ν(Q(1, 0)) = 1/2.
- *Complements at atoms.* In the same example μ_x({0}) = 1/2, and x_0 ⊓ x′_0 = ℓ′ has rank 1/2 = μ_x({0}), as (b) requires.

(AAC26, SS/CAT0Geometry/ValueEqZero.lean, SS/FiniteMassSystems/ShiftIsCompl.lean, SS/L2Filtrations/TopComapBoundConstData.lean.)

### 9.2 The cancellation set of an opposite pair

Let x, x′ be opposite. Write D(S) = ⟨1_S, x⟩ + ⟨1_S, x′⟩ for S ∈ L, and Z(D) = {S : D(S) = 0}.

- (a) D(S) ≤ 0, D(⊥) = D(⊤) = 0, and D is supermodular. Moreover D(S) = 0 exactly when S = (S ⊓ x_a) ⊔ (S ⊓ x′_(−a)) for every a with μ_x({a}) = 0.
- (b) For z ∈ 𝔉(L), ⟨z, x⟩ + ⟨z, x′⟩ = ∫ D(z_a) da. It vanishes exactly when D(z_a) = 0 for every a.
- (c) Z(D) is a sublattice containing ⊥ and ⊤, and it is closed in (L, rd).
- (d) E(x, x′) is the set of z ∈ 𝔉(L) with all values in Z(D). It is closed, convex, stable under dilation and ∗, and contains x and x′. On it the following hold:
  - (z ∗ x) ∗ x′ = z;
  - d(z ∗ x, w ∗ x) = d(z, w);
  - M(z, w ∗ x) = M(z, w) + M(z, x);
  - M(·, x) and M(·, x′) are additive.

Route:

- (a) *Sign and values.* D ≤ 0 by 4.5(b). D(⊤) = m(x) + m(x′) = 0 by 9.1(b), and 1_⊥ = const_0. D is supermodular by base 8.1(a).
- (a) *The integral.* By the layer-cake formula of base 8.1(b), with b = −a in the second integral, D(S) = ∫ (val(S ⊓ x_a) + val(S ⊓ x′_(−a)) − val(S)) da.
- (a) *The integrand.* At a non-atom a, x_a ⊓ x′_(−a) = ⊥ (9.1(c)). Modularity turns the integrand into val((S ⊓ x_a) ⊔ (S ⊓ x′_(−a))) − val(S) ≤ 0, which is zero exactly under the join condition.
  - The atoms are countable, hence Lebesgue-null (`MeasureTheory.Measure.countable_meas_pos_of_disjoint_iUnion`).
  - The integrand is continuous at every non-atom a: the slice measures satisfy σ_(x,S) ≤ μ_x and σ_(x′,S) ≤ μ_(x′) (base 4.3(e)), so they have no atom there.
  - So vanishing almost everywhere is vanishing at every non-atom.
- (b) *The formula.* Base 8.1(b) gives M(z, x) = ID_deg(z) for deg(S) = M(1_S, x), and likewise for x′. Since D(⊤) = 0, the sum is ∫ D(z_a) da.
- (b) *Every level.* D ≤ 0, so the sum is 0 exactly when D(z_a) = 0 for almost every a. D is continuous in rank distance by the Hölder bound of base 8.1(c). Each value z_a is the rd-limit of z_b as b increases to a (base 1.3(b)). So D(z_a) = 0 at every a.
- (c) For S, T ∈ Z(D), D(S ⊔ T) + D(S ⊓ T) ≥ 0, and both terms are ≤ 0. D is continuous, so Z(D) is closed.
- (d) Combine (b) with 4.5(b) and 7.2(b).

Lean: `integral_mul_add_integral_mul_eq_zero_iff` states (a) and (b) together: ⟨z, x⟩ + ⟨z, x′⟩ = 0 exactly when every value of z satisfies the join condition of (a). There the condition μ_x({a}) = 0 is written val(x_a) = val(⨆_(c>a) x_c), its form by base 1.3(b) and 4.2.

*Needs:* 4.5, 7.2, 9.1; ContinuousRankLatticesAndFiltrations §§1.3, 3.2, 4.2, 4.3, 8.1; Mathlib `MeasureTheory.Measure.countable_meas_pos_of_disjoint_iUnion`; in the Checks only, ContinuousRankLatticesAndFiltrations §7.2.

**Checks.**

- *Two lines.* Take x = 1_ℓ and x′ = shift_(−1)(1_(ℓ′)) as in 9.1, and a third line ℓ″.
  - From the integral of (a), D(ℓ) = D(ℓ′) = 0 and D(ℓ″) = −1/2. So Z(D) = {0, ℓ, ℓ′, K²}.
  - Directly, ⟨1_(ℓ″), x⟩ = 0, and ν_(1_(ℓ″), x′) = (δ_(1,−1) + δ_(0,0))/2, so ⟨1_(ℓ″), x′⟩ = −1/2.
  - The join condition fails for ℓ″ at a = 1/2: (ℓ″ ⊓ ℓ) ⊔ (ℓ″ ⊓ ℓ′) = 0 ≠ ℓ″.
- *Measure algebra.* x′ = −X, and D ≡ 0, since the measure algebra is distributive. E(x, x′) is all of 𝔉(L).
- *Translation in the example.* E(x, x′) consists of the filtrations with values in {0, ℓ, ℓ′, K²}. On them ∗ x is a translation: for z = 1_(ℓ′), z ∗ x = 1_(ℓ′) ∗ 1_ℓ = const_1, and const_1 ∗ x′ = shift_1(x′) = 1_(ℓ′) = z.

(AAC26, SS/CAT0Geometry/ShiftConst.lean, SS/CAT0Geometry/BoxMatrixIdentityEq.lean, SS/FiniteMassSystems/ShiftIsCompl.lean, SS/L2Filtrations/TopComapBoundConstData.lean.)

### 9.3 Flat sets of filtrations through opposite pairs

Let (x_j, x′_j), j ∈ J, be opposite pairs in 𝔉(L), with D_j as in 9.2. Suppose D_j vanishes on every value of every x_k and x′_k. Then there is a flat set K ⊆ 𝔉(L) with the following properties:

- K contains every x_j and x′_j;
- every member of K has all its values in the closed sublattice ⋂_j Z(D_j);
- ⟨z, x_j⟩ + ⟨z, x′_j⟩ = 0 for every z ∈ K and every j.

Route: by 9.2(b) and (d), the hypothesis says x_k, x′_k ∈ E(x_j, x′_j) for all j, k. Then 4.6 gives K, and 9.2(d) translates its properties.

*Needs:* 4.6, 9.2; in the Checks only, ContinuousRankLatticesAndFiltrations §7.2.

**Checks.**

- *One pair in K².* For x = 1_ℓ and x′ = shift_(−1)(1_(ℓ′)), K contains the constants:
  - const_1 has the opposite const_(−1), and E(const_1, const_(−1)) = 𝔉(L), since M(z, const_1) + M(z, const_(−1)) = m(z) − m(z) = 0.
  - So K contains shift_1(x′) = x′ ∗ const_1 = 1_(ℓ′). The members of K have values in {0, ℓ, ℓ′, K²}, the measure algebra of two atoms of rank 1/2.
  - Accordingly ⟨1_ℓ, 1_ℓ ⊞ 1_(ℓ′)⟩ = m(1_ℓ) = 1/2 = 1/2 + 0, as flatness requires.
- *Incompatible pairs.* With a third line ℓ″, the pairs (1_ℓ, shift_(−1)(1_(ℓ′))) and (1_(ℓ″), shift_(−1)(1_ℓ)) are not compatible: D(ℓ″) = −1/2 for the first pair.

(AAC26, SS/FiniteMassSystems/ExistsTopComapBound.lean, SS/L2Filtrations/TopComapBoundConstData.lean.)

### Examples

X and −X in the measure algebra; the opposite pairs of a line in K² and their cancellation sets; the two-atom measure algebra inside the lattice of K².

### Dependencies

9.1 uses 7.2 and ContinuousRankLatticesAndFiltrations §§4.2–4.3 and 7.1. 9.2 uses 4.5, 7.2, 9.1 and ContinuousRankLatticesAndFiltrations §§1.3, 3.2, 4.2–4.3 and 8.1. 9.3 uses 4.6 and 9.2.

## Layer 10: Slope maximisers and the canonical filtration

Throughout, F_a(S) = deg(S) − a·val(S).

### 10.1 Slope maximisers of a filtration

For x ∈ 𝔉(L), a ∈ ℝ and S ∈ L:

⟨1_S, x⟩ − a·val(S) ≤ ⟨1_(x_a), x⟩ − a·val(x_a).

Equality holds exactly when ⨆_(b>a) x_b ≤ S ≤ x_a. If μ_x({a}) = 0, then x_a is the only maximiser.

Route:

- *Reduction to a = 0.* By base 4.4, ⟨1_S, shift_c(x)⟩ = ⟨1_S, x⟩ + c·val(S). So put y = shift_(−a)(x), with y_0 = x_a.
- *Comparison.* By base 8.1(b), ⟨1_S, y⟩ = ∫_(b>0) val(S ⊓ y_b) db − ∫_(b≤0) rel(S, y_b) db. Compare the integrands with those of S = y_0:
  - for b > 0, val(S ⊓ y_b) ≤ val(y_b);
  - for b ≤ 0, rel(S, y_b) ≥ 0 = rel(y_0, y_b).
- *Equality.* Equality holds exactly when y_b ≤ S for almost every b > 0 and S ≤ y_b for almost every b ≤ 0. By monotonicity and left-continuity this is ⨆_(b>0) y_b ≤ S ≤ y_0.
- *Uniqueness at non-atoms.* At a non-atom, val(⨆_(b>a) x_b) = val(x_a), and strict monotonicity gives equality.

*Needs:* 7.2; ContinuousRankLatticesAndFiltrations §§3.2, 4.4, 8.1.

**Checks.**

- *Two lines.* For x = 1_ℓ and a = 1/2, the values of ⟨1_S, x⟩ − val(S)/2 at S = 0, ℓ, ℓ′, K² are 0, 1/4, −1/4, 0. The maximum is at ℓ = x_(1/2).
- *An atom.* At a = 1, where μ_x({1}) = 1/2, the maximisers are 0 and ℓ, the interval [x_(1+), x_1], both with value 0.

(AAC26, SS/CAT0Geometry/MaxBound.lean, SS/FiniteMassSystems/ShiftIsCompl.lean, which have the inequality and the upper bound S ≤ x_a of the equality case; the lower bound and uniqueness at non-atoms follow by the route above.)

### 10.2 Maximisers of a closed supermodular degree

Let P ⊆ L be a sublattice containing ⊥ and ⊤, and deg : L → ℝ with the following properties:

- deg is supermodular on P;
- deg is bounded above on P;
- deg is closed: if S_n ∈ P tend to T in rank distance and lim inf deg(S_n) ≥ c, then T ∈ P and deg(T) ≥ c.

Put f(a) = sup_(S∈P) F_a(S).

- (a) f is finite, convex and decreasing. For every a, F_a attains f(a) on P.
- (b) The maximisers of F_a on P form a sublattice, closed in rank distance, with a greatest element h_a. At every point where f is differentiable, the maximiser is unique.
- (c) If a < b, S maximises F_a and T maximises F_b, then S ⊔ T maximises F_a and S ⊓ T maximises F_b. In particular h_b ≤ h_a.
- (d) h_a → ⊤ as a → −∞ and h_a → ⊥ as a → ∞, in rank distance. Also f(a) → deg(⊥) as a → ∞.

Route:

- (a) f is a supremum of affine functions, finite since deg is bounded above and val ≤ val(⊤). It is decreasing since val ≥ 0.
- (b), (c) *Lattice of maximisers.* F_a is supermodular on P, because val is modular. Two maximisers S, T give F_a(S ⊔ T) + F_a(S ⊓ T) ≥ 2f(a), so both are maximisers. For a < b the same inequality, with val(S ⊓ T) ≤ val(T), gives (c).
- (b) *Closed, greatest element.* Closedness of deg makes the maximisers closed in rank distance. A closed sublattice of L has a greatest element, the rd-limit of its directed joins (base 1.3).
- (a) *Existence where f is differentiable.* f is differentiable almost everywhere (`Monotone.ae_differentiableAt`, applied to −f). Let a be such a point, and S, T maximise F_a up to ε.
  - S ⊔ T and S ⊓ T maximise F_a up to 2ε.
  - Comparing F_(a∓η) at them gives rd(S, T) ≤ (f(a − η) + f(a + η) − 2f(a) + 4ε)/η for every η > 0.
  - Differentiability makes the right side small for suitable η and then ε. So near-maximisers form an rd-Cauchy family.
  - Their limit T lies in P with deg(T) ≥ f(a) + a·val(T), by closedness (base 1.3(c)). The same bound with ε = 0 gives uniqueness.
- (a) *Existence everywhere.* Let G be the set of differentiability points, which is dense. For any a put s_a = ⨅ {m_b : b ∈ G, b < a}, where m_b is the maximiser at b. As b increases to a in G, m_b → s_a in rd (base 1.3(b)) and F_b(m_b) = f(b) → f(a), since f is continuous. Closedness makes s_a a maximiser at a.
- (d) *Upper end.* For a > 0, f(a) ≥ F_a(⊥) = deg(⊥) gives val(h_a) ≤ (sup_P deg − deg(⊥))/a → 0. Since deg(h_a) ≥ f(a) and f decreases to a limit, closedness at ⊥ gives deg(⊥) ≥ lim f.
- (d) *Lower end.* F_a(h_a) ≥ F_a(⊤) gives val(⊤) − val(h_a) ≤ (sup_P deg − deg(⊤))/abs(a) for a < 0.

Lean: `IsClosedDegree` is the closedness condition, with the lim inf written as an eventual bound c − ε.

*Needs:* ContinuousRankLatticesAndFiltrations §1.3; Mathlib `Monotone.ae_differentiableAt`, `ConvexOn.continuousOn`.

**Checks.**

- *Zero degree.* deg = 0 on P = L gives f(a) = max(0, −a·val(⊤)), with h_a = ⊤ for a ≤ 0 and ⊥ for a > 0.
- *Closedness is needed.* On the chain [0, 1] with val the identity, let deg(u) = u on [0, 1) and deg(1) = 0. It is supermodular, as every function on a chain is, and bounded. But F_0 has supremum 1, which is not attained.
- *Non-uniqueness at a kink.* For deg = c·val, f(a) = max(0, (c − a)·val(⊤)) has a kink at a = c, where every S is a maximiser and h_c = ⊤.

(AAC26, P/CellFunctionalCalculus/SlopeMaximisers/IioBotMem.lean, SS/CAT0Geometry/FilterEqLim.lean.)

### 10.3 The canonical filtration

Let P and deg be as in 10.2 with deg(⊥) = 0, but with the upper bound replaced by the following: there is B ∈ ℝ with ID_deg(y) ≤ B·‖y‖ for every finite-step filtration y with all values in P. Then:

- (a) deg(S) ≤ B·val(S)^(1/2) for every S ∈ P, so deg is bounded above on P.
- (b) There is exactly one h ∈ 𝔉(L) such that:
  - deg(S) ≤ ⟨1_S, h⟩ for every S ∈ P;
  - every value h_a lies in P, with deg(h_a) = ⟨1_(h_a), h⟩;
  - deg(⊤) = m(h).

  The first two properties already determine h and imply the third. Its values are the greatest maximisers h_a of 10.2, and f(b) = ∫_b^∞ val(h_a) da for every b.
- (c) ‖h‖ ≤ max(B, 0). Conversely, if a filtration h satisfies deg(S) ≤ ⟨1_S, h⟩ for every S ∈ P and deg(⊤) = m(h), then the bound holds with B = ‖h‖; here P may be any subset of L, and only deg(⊥) = 0 is assumed of deg. So ‖h‖ is the least nonnegative admissible B. If val(⊤) > 0, every admissible B is nonnegative.

Route: take h_a from 10.2.

- (a) *Upper bound.* Put y = 1_S. Then ID_deg(1_S) = deg(S) and ‖1_S‖ = val(S)^(1/2).
- (b) *A filtration.* h is decreasing (10.2(c)), with ⨆ = ⊤ and ⨅ = ⊥ (10.2(d)). For left-continuity, s = ⨅_(b<a) h_b is a maximiser at a by closedness, as in 10.2, and s ≥ h_a. So s = h_a.
- (c) *Square integrability and the bound.* For δ > 0 and N ∈ ℕ, let y be the finite-step filtration with:
  - the value h_(jδ) on ((j − 1)δ, jδ] for 1 ≤ j ≤ N;
  - the value h_((j−1)δ) on ((j − 1)δ, jδ] for −N < j ≤ 0;
  - ⊤ below −Nδ and ⊥ above Nδ.
- (c) *Comparing ID_deg(y) with ‖y‖².* Compare F_(jδ) at h_(jδ) with the neighbouring values, and with ⊥ and ⊤ at the ends. Telescoping gives ID_deg(y) ≥ Σ_j δ²(2j − 1)·val(h_(jδ)) plus the mirror sum for j ≤ 0. This is ‖y‖². With the hypothesis, ‖y‖² ≤ B·‖y‖, so ‖y‖ ≤ max(B, 0).
- (c) *Passing to the limit.* Along δ = 2^(−k) and N = k·2^k, val(y_a) increases to val(h_a) at almost every a > 0, and val(⊤) − val(y_a) increases to val(⊤) − val(h_a) at every a ≤ 0. Monotone convergence (`MeasureTheory.lintegral_iSup`) gives conditions (5)–(6) of base 3.1 and ‖h‖ ≤ max(B, 0).
- (b) *The integral of f.* A maximiser S at a gives the subgradient −val(S) of f there. So on a partition of [b, c], f(a_k) − f(a_(k+1)) lies between the lower and upper Riemann sums of the decreasing function a ↦ val(h_a) (`AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`). Then f(b) − f(c) = ∫_b^c val(h_a) da, and f(c) → 0 by 10.2(d).
- (b) *Equality on values.* By base 8.1(b), ⟨1_(h_b), h⟩ = ∫_b^∞ val(h_a) da + b·val(h_b) = f(b) + b·val(h_b) = deg(h_b).
- (b) *The upper bound on P.* For S ∈ P and any a, supermodularity at S and h_a, with F_a(S ⊔ h_a) ≤ F_a(h_a), gives deg(S) ≤ deg(S ⊓ h_a) + a·(val(S) − val(S ⊓ h_a)).
  - Iterate along a partition a_0 < ⋯ < a_K, starting at a_0 < 0. The first step contributes a_0·(val(S) − val(S ⊓ h_(a_0))) = a_0·σ_(h,S)((−∞, a_0)), the term of the upper sum on (−∞, a_0); it lies between ∫_(t<a_0) t dσ_(h,S)(t) and 0.
  - The result is an upper Riemann–Stieltjes sum of ∫ t dσ_(h,S)(t) = ⟨1_S, h⟩ (base 8.1(b)), plus deg(S ⊓ h_(a_K)) ≤ max(B, 0)·val(h_(a_K))^(1/2).
  - Refine the partition and let a_0 → −∞ and a_K → ∞.
- (b) *The top, for any h with the first two properties.* deg(⊤) ≤ ⟨1_⊤, h⟩ = m(h). Conversely, h_b ∈ P tends to ⊤ in rank distance as b → −∞ (base 3.1), and deg(h_b) = ⟨1_(h_b), h⟩ → m(h) by the Hölder bound of base 8.1(c). Closedness gives deg(⊤) ≥ m(h).
- (b) *Uniqueness.* Let h, h′ both have the three properties. By base 8.1(b), ID_deg(h′) = ⟨h′, h′⟩, because deg agrees with ⟨1_·, h′⟩ on the values of h′ and at ⊤. Also ID_deg(h′) ≤ ⟨h′, h⟩, because deg ≤ ⟨1_·, h⟩ on P with equality at ⊤. So ‖h′‖² ≤ ⟨h′, h⟩, symmetrically ‖h‖² ≤ ⟨h, h′⟩, and d(h, h′)² ≤ 0.
- (b) *Values of any such h, by 10.1.* Let h have the first two properties. For S ∈ P, F_a(S) ≤ ⟨1_S, h⟩ − a·val(S) ≤ ⟨1_(h_a), h⟩ − a·val(h_a) = F_a(h_a), by 10.1 and because h_a ∈ P. A maximiser S of F_a on P makes both inequalities equalities, so S ≤ h_a by the equality case of 10.1. So h_a is the greatest maximiser of 10.2 at every a, which gives the uniqueness a second time, among filtrations with the first two properties.
- (c) *Converse.* ID_deg(y) ≤ ⟨y, h⟩ ≤ ‖y‖·‖h‖ for finite-step y with values in P, by the same comparison and 4.1(c). The comparison uses only deg ≤ ⟨1_·, h⟩ on P, equality at ⊤ and deg(⊥) = 0.
- (c) *Sign of B.* For val(⊤) > 0, the filtrations y = const_1 and y = const_(−1) give ±deg(⊤) ≤ B·val(⊤)^(1/2).

Lean: `oneStepFiltration` is 1_S, and `filtrationPairing` is the pairing of 7.2 written through distances to const_0. `existsUnique_canonicalFiltration` states (b) with the bound of (c), and `degreeIntegral_le_mul_of_canonical` states the converse of (c).

*Needs:* 4.1, 7.2, 10.1, 10.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 4.3, 8.1; Mathlib `MeasureTheory.lintegral_iSup`, `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`; in the Checks only, Tau Ceti `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries`.

**Checks.**

- *Zero degree.* deg = 0, P = L and B = 0 give h = const_0.
- *Modular degree.* deg = c·val on P = L.
  - F_a = (c − a)·val is maximised by ⊤ for a ≤ c and by ⊥ for a > c, so h = const_c.
  - ‖h‖ = abs(c)·val(⊤)^(1/2).
  - The bound is c·m(y) = ⟨y, const_c⟩ ≤ abs(c)·val(⊤)^(1/2)·‖y‖.
- *A rank-two example.* L is the subspaces of K² with val = dim/2, and ℓ₀ is a fixed line. deg(0) = 0, deg(ℓ₀) = 1, deg(ℓ) = −1 for every other line, and deg(K²) = 0. This deg is supermodular, and closed because rd takes values in (1/2)ℕ.
  - F_a takes the values 0, 1 − a/2, −1 − a/2 and −a. So h_a is K² for a ≤ −2, ℓ₀ for −2 < a ≤ 2, and 0 for a > 2.
  - m(h) = (1/2)(−2) + (1/2)(2) = 0 = deg(K²).
  - ⟨1_(ℓ₀), h⟩ = 1 = deg(ℓ₀), and ⟨1_ℓ, h⟩ = −1 = deg(ℓ) for ℓ ≠ ℓ₀.
  - ‖h‖ = 2, the least admissible B, and deg(ℓ₀) = 1 ≤ 2·(1/2)^(1/2).
  - The jumps ±2 are rank(⊤) = 2 times the Harder–Narasimhan slopes ±1 of the series 0 ⊂ ℓ₀ ⊂ K² for the rank dim. This is Tau Ceti `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries`.
- *The values must lie in P.* Keep the deg of the rank-two example but take P = {0, K²}, on which deg is still supermodular and closed. The finite-step filtrations with values in P are the const_c, with ID_deg(const_c) = c·deg(K²) = 0, so B = 0 is admissible, and (b) gives h = const_0 with ‖h‖ = 0.
  - The filtration h′ of the rank-two example also satisfies deg ≤ ⟨1_·, h′⟩ on P (both sides 0 at 0 and at K²), equality at its values 0, ℓ₀ and K² (⟨1_(ℓ₀), h′⟩ = 1 = deg(ℓ₀)), and deg(K²) = 0 = m(h′).
  - So without the clause h_a ∈ P of (b), h would not be unique and the least B would not be the norm: ‖h′‖ = 2. The clause excludes h′, whose value ℓ₀ is not in P.
- *The bound is needed.* On the chain [0, 1] with val the identity, deg(u) = u^(1/2) is supermodular (any function on a chain is), closed and bounded. F_a(u) = u^(1/2) − a·u is maximised at u = 1 for a ≤ 1/2 and at u = 1/(4a²) for a ≥ 1/2. So h_a = 1/(4a²) for a ≥ 1/2, and ∫ a·val(h_a) da diverges: h is not an L² filtration. Accordingly, ID_deg(y)/‖y‖ is unbounded over the discretisations y of h.

(AAC26, SS/CAT0Geometry/FilterEqLim.lean, SS/CAT0Geometry/MaxBound.lean, P/CellFunctionalCalculus/SlopeMaximisers/IioBotMem.lean, which have (a), the existence of h with the first two properties of (b) and ‖h‖ ≤ abs(B), and the integral of f; uniqueness, the third property and the converse of (c) follow by the route above.)

### 10.4 Degrees with values in [−∞, ∞)

Let deg : L → [−∞, ∞) satisfy the following:

- deg(⊥) = 0 and deg(⊤) > −∞;
- deg is supermodular on L, with −∞ absorbing;
- deg is upper semicontinuous for rank distance;
- there is B with ID_deg(y) ≤ B·‖y‖ for every finite-step y whose values have finite degree.

Put P = {S : deg(S) > −∞}. Then the filtration h of 10.3 for P exists and is unique, and:

- deg(S) ≤ ⟨1_S, h⟩ for every S ∈ L;
- deg(h_a) = ⟨1_(h_a), h⟩ is finite for every a;
- ‖h‖ ≤ max(B, 0) and deg(⊤) = m(h).

Route:

- *P is a sublattice.* For S, T ∈ P, deg(S ⊔ T) + deg(S ⊓ T) ≥ deg(S) + deg(T) > −∞. It contains ⊥ and ⊤.
- *Closedness.* If S_n ∈ P tend to T with lim inf deg(S_n) ≥ c, upper semicontinuity gives deg(T) ≥ c > −∞. So T ∈ P.
- *Conclusion.* Apply 10.3 to any real function that agrees with deg on P. Outside P the inequality is trivial.

*Needs:* 10.3.

**Checks.**

- *A degree that is −∞ off a chain.* On the subspaces of K² with val = dim/2, put deg = −∞ on every line except ℓ₀, and keep the values of 10.3 on 0, ℓ₀ and K². Then P = {0, ℓ₀, K²}, and h is the filtration of 10.3, Checks.
- *Upper semicontinuity is needed.* On the chain [0, 1], let deg(u) = u for u < 1/2, deg(u) = −∞ for 1/2 ≤ u < 1, and deg(1) = 0. It is supermodular, and not upper semicontinuous at 1/2. Then F_0 = deg has supremum 1/2 on P = [0, 1/2) ∪ {1}, which is not attained.

(AAC26, SS/CAT0Geometry/FilterEqLim.lean, SS/CAT0Geometry/PolynomialMvPolynomial.lean, which have the existence of h with its first two properties, the bound ‖h‖ ≤ abs(B) and deg(⊤) = m(h); uniqueness and the bound max(B, 0) follow from 10.3.)

### Examples

const_c as the canonical filtration of c·val; the rank-two example with slopes ±1; a degree on a chain without the bound; restricted degrees with value −∞.

### Dependencies

10.1 uses 7.2 and ContinuousRankLatticesAndFiltrations §§3.2, 4.4 and 8.1. 10.2 uses ContinuousRankLatticesAndFiltrations §1.3. 10.3 uses 4.1, 7.2, 10.1–10.2 and ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 4.3 and 8.1. 10.4 uses 10.3.

## Downstream consumers

- *Other roadmaps drawing on AAC26.*
  - LatticeSystemsWithRealScalingAndPlaces treats shift lattices and their L² points, with the L² filtrations of a continuous rank lattice as an instance. It uses nothing here: it states the Hadamard property of its L² points (its 2.2, 2.4) and squared Busemann limits (its 12.1) itself.
  - RealisationOfMatrixRankFunctionals realises matrix rank functionals by submodule systems. It rests on the base and uses nothing here.

  For the other topics of AAC26, the statements here that apply are the cone of Layer 7 and the canonical filtration of 10.3. These topics are entropy profiles and Gaussian models, arithmetic Gaussian geometries and their degrees, heights of filtered binary forms, and the comparison of ranks with dimensions of polynomial spaces.
- *A continuation of CATZeroSpaces.* Its README names the boundary at infinity and laws of large numbers among the topics it does not treat. The statements of 2.1–2.3, 3.1 and Layers 4–6 carry no lattice hypothesis and apply to such a continuation.
- *Comparisons.* These are finite-dimensional forms of 10.3, and they use nothing here.
  - SlopesOfHermitianVectorBundles §§3.1–3.3: Harder–Narasimhan steps, filtrations and polygons of Hermitian bundles.
  - DiophantineApproximationAndTranscendence §2.5: twisted heights and subspace weights.

## Scope and ownership

This roadmap owns:

- in CAT(0) spaces:
  - the characterisation of geodesic points by the strong convexity inequality, with its consequence for 1-Lipschitz maps;
  - the dense criterion for Hadamard spaces;
  - equivariance of projections, and their limits along monotone families of convex sets;
  - finite barycentres in convex sets and along isometric embeddings;
  - fixed sets, fixed points near an orbit, and orbit barycentres as projections;
- metric cone structures on CAT(0) spaces: their pairing, box sum, projections onto scaling-stable sets, flat sets, opposite pairs, cancellation sets, and flat sets through compatible opposite pairs;
- three inequalities: the cube inequality in spaces with the quadrilateral inequality, inductive means, and projections onto three sets;
- finite L² products, which extend the binary product of CATZeroSpaces §6.1 to finite families and identify their geodesic points, and the CAT(0) property of rescaled spaces; rescaled ultralimits of pointed pseudometric spaces along any ultrafilter, with their completeness for countably incomplete ultrafilters or complete factors; ultralimits of Hadamard spaces and of cones;
- in the space of L² filtrations of a continuous rank lattice:
  - the cone structure of the cone theorem, with its box sum and pairing (7.2(b)), and superadditivity of the mixed moment;
  - functional calculus and maps of lattices;
  - opposite filtrations and their cancellation sets;
  - slope maximisers and the canonical filtration of a closed supermodular degree.

Two statements here are made as well by LatticeSystemsWithRealScalingAndPlaces, which owns them and is the roadmap a consumer cites for them: squared Busemann limits of rays of any constant speed (3.1, all of which its 12.1 states) and the Hadamard property of 𝔉(L) (7.2(a), its 2.2 for the shift lattice of its 2.4). They are kept here because 4.1 uses 3.1 and the rest of the filtration strand rests on 7.2(a), and their routes are this roadmap's: 3.1 obtains inequality (c) from the geodesic points of 1.1, and 7.2(a) follows from the dense criterion 1.2 and the convolution midpoints of 7.1.

Stated elsewhere and used here, not restated:

- *Tau Ceti:*
  - the CAT(0) class and the strong convexity inequality along geodesic segments;
  - the uniqueness of geodesic segments in CAT(0) metric spaces;
  - the instance for real inner product spaces;
  - geodesic segments and geodesic spaces;
  - Busemann functions of isometric rays;
  - convexity of the squared distance along geodesics;
  - Reshetnyak's inequality and Busemann convexity, the statements of CATZeroSpaces §§1.3 and 2.1;
  - quadratic Fréchet barycentres of finite weighted families and their uniqueness in CAT(0) spaces.
- *CATZeroSpaces:*
  - the midpoint characterisation (1.1);
  - Reshetnyak's inequality and the quadrilateral inequality (1.3);
  - Busemann convexity (2.1);
  - convex sets (3.1);
  - minimisers and the variance inequality (3.2);
  - projections, Pythagoras and the 1-Lipschitz remark (3.3);
  - the Lipschitz bound for barycentres (3.4);
  - circumcentres and the fixed point theorem (4.1–4.2);
  - binary L² products and convex subsets (6.1).
- *LengthSpacesAndPointedLimitsDictionary:* rescaled spaces and their completeness (2.1).
- *ContinuousRankLatticesAndFiltrations:* everything about continuous rank lattices and their filtrations. In particular:
  - the joint rank measures of reparametrised filtrations (base 4.4);
  - dilation, truncation and discretisation as reparametrisations (base 3.3);
  - superadditivity of the mixed moment for finite-step filtrations (base 8.3);
  - ultraproducts of continuous rank lattices (base 11.4).

Neighbours that use nearby words own other objects.

- LengthSpacesAndPointedLimitsDictionary treats three things. A cone structure here is instead an abstract action on a given CAT(0) space, and the ultralimits here assume no properness.
  - The Euclidean cone over a metric space. The Euclidean plane with its dilations, which 4.1 checks, is such a cone.
  - Rescaled spaces as a separate type, with their completeness. 6.1(b) uses that carrier and adds only that rescaling preserves CAT(0) and geodesic points.
  - Asymptotic cones as Gromov–Hausdorff limits of proper pointed spaces.
- ArithmeticTensorPricesPartII treats Busemann-convex price pseudometrics on finite sets. The only roadmap both rest on is CATZeroSpaces.
- Tau Ceti `TauCeti.RankDegree` treats lattices with an ℕ-valued strictly monotone modular rank and their Harder–Narasimhan series. 10.3 compares with them in one example of its Checks, without importing them.
- Base 11.4 forms ultraproducts of continuous rank lattices, a lattice-specific construction. Its metric is an instance of 6.2 (6.2, Checks). No second general carrier is built. The ultralimits of filtrations that the base leaves to this roadmap are 6.3 for X_i = 𝔉(L_i), which are Hadamard spaces with cone structures by 7.2, and o_i = const_0: by 6.3(a) and (b), their rescaled ultralimit is a Hadamard space with a cone structure.
- The name "radial action" of the source is not used: the action variable of IntegrableSystems has that name.

Not in this roadmap:

- the boundary at infinity and Alexandrov angles;
- laws of large numbers for random samples, which Tau Ceti treats as the strong consistency of empirical Fréchet barycentres;
- a comparison of the ultralimit of the cones 𝔉(L_i) with the cone 𝔉 of the ultraproduct lattice of base 11.4, which neither this roadmap nor the base states;
- the objects of the other roadmaps drawing on AAC26: shift lattices and places, the realisation of matrix rank functionals, base change, partition paths and Gaussian models.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/UniformSpace/Cauchy.lean`: `cauchySeq_tendsto_of_complete`, used in 1.2.
- `Mathlib/Topology/MetricSpace/IsometricSMul.lean`: `IsIsometricSMul`, `isometry_smul`, used in 2.3 and 8.2.
- `Mathlib/Topology/MetricSpace/HausdorffDistance.lean`: `Metric.infDist`, the distance from a point to a set, used in 5.3.
- `Mathlib/Algebra/Group/Action/Defs.lean`: `MulAction`; `Mathlib/Basic/NNReal/Defs.lean`: `NNReal`, used in 4.1.
- `Mathlib/Geometry/Convex/Cone/Basic.lean`: `ConvexCone`, used in the Checks of 4.4.
- `Mathlib/Analysis/Normed/Lp/PiLp.lean`: `PiLp`, `PiLp.dist_eq_sum` (for `0 < p.toReal`), `PiLp.completeSpace`, used in 6.1.
- `Mathlib/Order/SymmDiff.lean`: `symmDiff`, in the formal statement of 5.1.
- `Mathlib/Order/Filter/Defs.lean`: `Filter.IsBoundedUnder`, in the formal definition of admissible families in 6.2.
- `Mathlib/Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`; `Mathlib/Order/Filter/CountableInter.lean`: `CountableInterFilter`; `Mathlib/Topology/Defs/Filter.lean`: `SeparationQuotient`; `Mathlib/Topology/MetricSpace/Basic.lean`: `SeparationQuotient.instMetricSpace`. Used in 6.2.
- `Mathlib/Topology/Compactness/Compact.lean`: `isCompact_iff_ultrafilter_le_nhds`; `Mathlib/Topology/Basic.lean`: `tendsto_nhds_limUnder`. Used in 6.2.
- `Mathlib/Topology/MetricSpace/Cauchy.lean`: `Metric.complete_of_convergent_controlled_sequences`, used in 6.2.
- `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.tendsto_integral_of_dominated_convergence`, used in 8.1.
- `Mathlib/Topology/Bases.lean`: `Dense.exists_countable_dense_subset`, used in 9.1.
- `Mathlib/MeasureTheory/Measure/Typeclasses/SFinite.lean`: `MeasureTheory.Measure.countable_meas_pos_of_disjoint_iUnion`, used in 9.2.
- `Mathlib/Analysis/Calculus/Monotone.lean`: `Monotone.ae_differentiableAt`; `Mathlib/Analysis/Convex/Continuous.lean`: `ConvexOn.continuousOn`. Used in 10.2.
- `Mathlib/Analysis/SumIntegralComparisons.lean`: `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`; `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`: `MeasureTheory.lintegral_iSup`. Used in 10.3.
- `Mathlib/Order/Sublattice.lean`: `Sublattice`, the sublattice P of 10.2 and 10.3 in the formal statement of 10.3.

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/CATZero.lean`: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` (for a geodesic segment from x to y, every z and t ∈ [0, 1], d(z, γ(t))² ≤ (1 − t)·d(z, x)² + t·d(z, y)² − t(1 − t)·d(x, y)²), `TauCeti.instIsCATZeroSpace`. Used throughout and in 6.1.
- `TauCeti/Topology/MetricSpace/CATZero.lean`: `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's inequality d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2·d(x₁, x₂)·d(x₃, x₄) on a CAT(0) space), the statement of CATZeroSpaces §1.3, used in 4.1.
- `TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`: `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (for geodesic segments γ from x to y and σ from x′ to y′ and t ∈ [0, 1], d(γ(t), σ(t)) ≤ (1 − t)·d(x, x′) + t·d(y, y′)), the statement of CATZeroSpaces §2.1, used in 4.2.
- `TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`: `TauCeti.IsFrechetBarycenter`; `TauCeti/MeasureTheory/Measure/FrechetMean/Selection.lean`: `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff` (the Fréchet barycentres of Σ_j w_j·δ_(y_j) at a finite exponent p are the minimisers of Σ_j w_j·d(·, y_j)^p); `TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.lean`: `TauCeti.subsingleton_frechetBarycenters_two` (on a CAT(0) metric space a nonzero measure has at most one quadratic Fréchet barycentre). Used in 2.2.
- `TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`: `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (two geodesic segments with the same ends in a CAT(0) metric space agree on [0, 1]), cited in 1.1(b).
- `TauCeti/Topology/MetricSpace/Length.lean`: `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`, used in the Conventions and 1.1.
- `TauCeti/Topology/MetricSpace/Busemann.lean`: `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (pseudometric spaces, isometric rays γ : Ici 0 → X), used in 3.1.
- `TauCeti/Analysis/GradientFlow/GeodesicConvex.lean`: `TauCeti.ConvexAlongGeodesics`, `TauCeti.convexAlongGeodesics_dist_sq`, used in the Conventions and 3.1.
- `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`: `TauCeti.FiniteMeasuredSets`, used in the Checks of 7.2.
- `TauCeti/Order/HarderNarasimhan/Basic.lean`: `TauCeti.RankDegree`, `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries`, used in the Checks of 10.3.

### From TauCetiRoadmap.CATZeroSpaces

- 1.1: on a complete pseudometric space, CAT(0) is equivalent to the existence of CN points for all pairs. Used in 1.2 and 6.3.
- 1.3: Reshetnyak's inequality d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2·d(x₁, x₂)·d(x₃, x₄) in CAT(0) pseudometric spaces. Also the quadrilateral inequality, which holds in CAT(0) spaces and, by the Checks there, in ultrametric spaces. Used in 4.1, 5.1 and 5.3.
- 2.1: Busemann convexity d(γ(t), σ(t)) ≤ (1 − t)·d(x, x′) + t·d(y, y′). Used in 2.1, 4.2, 4.3 and 6.3.
- 3.1: geodesically convex sets, used throughout.
- 3.2: the variance inequality for a minimiser of a midpoint strongly convex function on a geodesically convex subset of a geodesic space, with no completeness, and existence of minimisers of such functions that are lower semicontinuous on complete convex sets. Used in 2.2 and 5.2.
- 3.3: existence and uniqueness of nearest points, the Pythagoras inequality, and the remark that nearest points move by at most the distance of the points projected. Used in 2.1–2.3, 4.3 and 5.3.
- 3.4: the Lipschitz bound for weighted barycentres, used in 2.2.
- 4.1: existence and uniqueness of circumcentres of nonempty bounded sets in Hadamard spaces. Used in 2.3.
- 4.2: a group acting by isometries on a Hadamard space with a bounded orbit has a fixed point. Used in 2.3(b), as its existence half.
- 6.1: binary L² products and the remark on convex subsets, used in 6.1.

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- 2.1: for c > 0, the rescaled space of a metric space X, a copy of X with distance c·d whose identification with X is a dilation of ratio c, and which is complete exactly when X is. Used in 6.1(b).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.3 (b), (c): directed joins and codirected meets as rank-distance limits, and completeness of (L, rd). Used in 8.2, 9.2 and 10.2–10.3.
- 1.4(b): the measure algebra as a continuous rank lattice, used in the Checks of 7.2.
- 3.1, 3.2: L² filtrations, constants, one-step, shifted and finite-step filtrations. Used in Layers 7–10.
- 3.3: reparametrisations φ∘x, with dilation, truncation and discretisation among them. Used in 7.1, 7.2 and 8.1.
- 3.4: images under maps of controlled rank, used in 8.2.
- 4.2, 4.3: joint rank measures, marginals, rel and upper-set formulas, slice measures, and the moments m and M. Used in 8.1, Layer 9 and 10.3; 4.2 also in 8.2.
- 4.4: ν_(φ∘x, ψ∘y) as the image of ν_(x,y), used in 7.1, 7.2, 8.1 and 10.1.
- 5.1, 5.3: the distance d with d² = ∫ (s − t)² dν_(x,y) = M(x, x) + M(y, y) − 2M(x, y), and that d is a metric. Used in Layers 7–8.
- 6.2, 6.4: completeness, and density of finite-step filtrations. Used in 7.2; 6.4 also in the Checks of 8.1.
- 7.1, 7.2: the convolution, its rank measure, commutativity, x ∗ const_c = shift_c(x), and the moment identities of 7.2(c). Used in 7.1 and 9.1; x ∗ const_c = shift_c(x) in the Checks of 9.2 and 9.3.
- 8.1: supermodularity of S ↦ M(z, 1_S), the layer-cake identities M(1_S, x) = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) da and M(z, x) = ID_deg(z), and the Hölder bound. Used in Layers 9 and 10.
- 8.3: M(z, x) + M(z, y) ≤ M(z, x ∗ y) for finite-step x, y. Used in 7.1.
- 10.3, 12.1: the lattices Sub(ι) of a finite-mass system, and rank-preserving morphisms and actions. Used in 8.2.
- 11.4: ultraproducts of continuous rank lattices, used in the Checks of 6.2.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. Folders P/Framework/SubmoduleSystems (CAT0Geometry, L2Filtrations, FiniteMassSystems) and P/MetricUltralimits, and the file P/CellFunctionalCalculus/SlopeMaximisers/IioBotMem.lean. Locators only.
- [KL97] B. Kleiner and B. Leeb, *Rigidity of quasi-isometries for symmetric spaces and Euclidean buildings*, Publ. Math. IHÉS 86 (1997), 115–197. §2.4.2, Lemma 2.4.2 and Lemma 2.4.4 (p. 132); comparison for 6.2 and 6.3.
