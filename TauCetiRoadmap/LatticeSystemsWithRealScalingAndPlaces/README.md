# Roadmap: lattice systems with a real scaling, and places

**Summary.** A shift lattice is a real-valued lattice L (its rank val is modular, strictly monotone and passes to limits along bounded monotone sequences) with a real flow of order automorphisms shift_s raising val by s·rank, and a base point o ≤ shift_s(o) for s ≥ 0. Its L² points are the F ≤ shift_s(F), s ≥ 0, with rel(F, shift_r o) and rel(o, shift_r F) integrable in r > 0. A lattice system over a commutative ring R is a complete strict measured submodule system whose lattices carry such a flow; a closed system adds closed subspaces and a scaling flow scale_t whose truncations are lattices. The roadmap builds the geometry of L² points, these systems, and maps from filtrations into them.

The headline theorems:

- *Hadamard space.* With d(F, G)² = 2∫_0^∞ (rel(F, shift_r G) + rel(G, shift_r F)) dr, the L² points of a shift lattice form a complete CAT(0) space; the point at time τ of the geodesic from F to G is the least upper bound of shift_(τs)(F) ⊓ shift_(−(1−τ)s)(G), s ∈ ℝ.
- *Systems.* In a lattice system the log index ind(A) = rel(A, o^ι) − rel(o^ι, A) makes the lattices in ι coordinates a shift lattice of rank card ι. In a closed system the rate rel(S, scale_1 S) of a closed S is at most card ι, modular, and satisfies rate(S) = rate(gS) + rate(S ∩ ker g) for every matrix g over R; for S ⊆ o^ι it is the local rank of the saturation of S, the least pure subspace above S. If q·S = scale_(v(q)) S for every closed S and integer q ≠ 0, with v(qq′) = v(q) + v(q′), then rel(o^ι, p·o^ι) = v(det p) for every integer matrix p with det p ≠ 0. A lattice system whose lattices satisfy A ⊆ shift_s(A) for s ≥ 0 and rel(A, shift_φ o^ι) + rel(shift_(−φ) o^ι, A) → 0 as φ → ∞ is, up to order isomorphisms compatible with relative sizes, shifts and the matrix operations, the lattice system of a closed system.
- *Filtrations into the Hadamard space.* Let 𝔏 be a continuous rank lattice of total rank 1, realised in a closed system by a monotone map to pure subspaces with local ranks the ranks in 𝔏. Every square-integrable filtration y of 𝔏 has a least closed upper bound n(y) of its rescaled realised values; y ↦ n(y) is 1-Lipschitz into the space X of L² points of the one-coordinate lattices, with ind n(y) the first moment m(y) and d(n(y), o) = d(y, const_0). The squared Busemann limit b_y along ξ ↦ n(ξ·y°), y° the centred filtration, is geodesically concave and d(y°, const_0)-Lipschitz, and b_y(n(z°)) is at least the mixed moment M(y°, z°).
- *Finite length.* The real filtrations of a module of finite positive length form a closed system whose space X is the space of square-integrable filtrations of its submodule lattice, with n(y) the class of y.

ContinuousRankLatticesAndFiltrations supplies rank lattices, measured submodule systems and square-integrable filtrations, whose cone structure its Part II builds; CATZeroSpaces and Tau Ceti supply CAT(0) spaces, convex sets and Busemann functions.

Below, Layers 1–2 treat shift lattices; Layers 3–7 lattice and closed systems, the finite-length system and determinants; Layers 8–10 actions, the reduction to mass 1 and the closed system around a lattice system; Layers 11–13 the lattice of a filtration, places, the pairing and local heights.

## Conventions

- **Rings, index types and matrices.** R is a commutative ring. ι, κ, μ and J are finite types, and 1 is a one-element type ("one coordinate"). A κ × ι matrix t over R acts on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions). tA is the image of a submodule A, t⁻¹B the preimage of B, and ker t = t⁻¹(0). An integer matrix acts through ℤ → R.
- **Lattices.** ⊔ and ⊓ are join and meet; "increasing" and "decreasing" are weak. On a real-valued lattice (ContinuousRankLatticesAndFiltrations §1.1), rel(a, b) = val(a) − val(a ⊓ b) and rd(a, b) = rel(a, b) + rel(b, a).
- **Submodule systems.** Sub(ι) is the set of distinguished subspaces of W^ι of a submodule system (ContinuousRankLatticesAndFiltrations §9.1), with sum + and intersection ∩ as its lattice operations, A ⊕ B the direct sum in Sub(ι ⊕ κ) and U^ι the power (9.2). The relative size rel of a measured system (10.1) takes values in [0, ∞]. The log index ind, the local rank lr, the rate and the local height h are real.
- **Filtrations.** For a continuous rank lattice 𝔏, 𝔉(𝔏) is its set of L² filtrations (ContinuousRankLatticesAndFiltrations §3.1), with const_c, finite-step filtrations, shift_c(x)_a = x_(a−c) (3.2) and the dilation ξ·x for ξ ≥ 0 (3.3). m(x) and M(x, y) are the first and mixed moments and ν_(x,y) the joint rank measure (4.2–4.3), I(x, y, r) and d the integrated relative rank and the distance (5.1). We write ‖x‖ = d(x, const_0), so that ‖x‖² = M(x, x), and, at total rank 1, x° = shift_(−m(x))(x) for the centred filtration (7.2(d)).
- **Direction of the flows.** shift_s raises val; on the lattices of a lattice system scale_t = shift_(−t), so scale_t shrinks for t ≥ 0. Witness: in the system of Layer 6 with E = K a field, o is K on (−∞, 0] and 0 after, shift_1(o) is K on (−∞, 1], scale_1(o) is K on (−∞, −1], and rel(shift_1 o, o) = rel(o, scale_1 o) = 1.
- **CAT(0).** CAT(0) means Tau Ceti `TauCeti.IsCATZeroSpace`, which includes being geodesic and does not include completeness; a Hadamard space is a complete CAT(0) metric space. Geodesic segments are Tau Ceti `TauCeti.IsGeodesicSegment`, unique between two points of a CAT(0) metric space (`TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`). Geodesically convex sets are those of CATZeroSpaces §3.1. A function f on X is geodesically concave if t ↦ f(γ(t)) is concave on [0, 1] for every geodesic segment γ.
- **Busemann functions.** For an isometric ray ρ : [0, ∞) → X, Tau Ceti `TauCeti.busemann` gives at x the supremum over t of t − d(ρ(t), x), positive along the ray. Witness: on ℝ with ρ(t) = t it is x ↦ x.
- **Partial objects.** Least closed upper bounds (n(s), saturations), greatest closed lower bounds, the measure of a pair of L² points and the reduction of Layer 9 are given by existence and uniqueness statements. A formalisation may give junk values outside the hypotheses, and no statement depends on them.
- **Names.** "Lattice system" and "closed system" always mean the systems of Layers 3–4 of a measured submodule system, not the lattice systems of statistical mechanics or the closed systems of control theory. A "place" is a place for a continuous rank lattice in the sense of 12.2, not a place of a number field, and the local height of 13.1 is the local height of a pure subspace at a one-coordinate lattice, not a Weil local height of a point.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of ContinuousRankLatticesAndFiltrations and CATZeroSpaces, and earlier sections, except where a section names the step that carries the difficulty and outlines it: 2.1(b) (the grid estimate), 10.1 (the closedness of the image and the limits of decreasing towers), 13.3(a), (b) (the finiteness bookkeeping in the limit comparisons) and 13.5 (the local identity).
- **Sources.** AAC26 locates statements, in the folder projects/11-abc-roth-subspace-class-groups/src/ unless a locator names project 14, with these abbreviations: SS = P/Framework/SubmoduleSystems, CG = SS/CAT0Geometry, LSD = SS/LatticeSystemsAndDegrees, FMS = SS/FiniteMassSystems, SRI = P/Framework/GaussianModels/StepRankIntegrals, FH = P/Framework/ArakelovDegreeBounds/FiltrationHeights, TFR = P/Framework/GaussianModelRealization/TaggedFunctionalRealization, GBE = P/GaloisGaussianGeometry/BaseGeometryExistence. The terminology (shift lattices, L² points, lattice and closed systems, places) is the source's; none of its machine-made identifiers is used, no declaration name of the companion Lean file is one of its declaration names, and the statements here are self-contained.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. There:
  - the definitions of ContinuousRankLatticesAndFiltrations that the statements use are restated with the same bodies, since the Lean file imports no roadmap: real-valued and continuous rank lattices (`IsRealValuedLattice`, `IsContinuousRankLattice`), rel as `relRank`, L² filtrations (`IsSquareIntegrableFiltration`), joint rank measures (`IsJointRankMeasure`), the distance of filtrations (`filtrationDist`), the matrix action (`matrixAct`), submodule and measured systems (`IsSubmoduleSystem`, `IsMeasuredSystem`), and complete strict measured systems whose mass may be infinite (`IsStrictCompleteSystem`);
  - a shift lattice is a predicate on a lattice with val, a real rank, a family of maps shift_s and a base point (`IsShiftLattice`); each shift_s is an order automorphism because shift_0 is the identity, the flow law holds and every shift_s preserves and reflects the order. The L² points form a subtype cut out by `IsSquareIntegrablePoint`, d is `shiftDist`, and the metric statements take a metric on the L² points whose distance is d, which exists by 1.4(b);
  - submodule systems are indexed by all types in the lowest universe, with their axioms required for finite ones. The unit lattice is a submodule o of W, o^ι is `coordPower`, A ⊕ B is `coordSum`, and one-coordinate subspaces are submodules of the functions from a one-point type to W. Lattices, closed subspaces, shifts and the scaling flow are families of sets and of maps on all submodules, with their axioms required on lattices and closed subspaces (`IsLatticeSystem`, `IsClosedSystem`);
  - the space X is cut out by `IsSquareIntegrableLattice`, with distance `latticeDist`; least closed upper bounds and saturations are given by predicates (`IsFiltrationLattice`, and `IsPureSubspace` with a leastness clause), and squared Busemann limits by limits, never by a choice;
  - the closed system of a module of finite positive length (6.1) is written out with its data;
  - the closed system around a lattice system (10.1) is existentially quantified together with its module, its data and the comparison maps, and chain and tails are hypotheses written out.

  Every headline statement is in the Lean file, and so is the reduction to mass 1 (9.1), on which the downstream consumers rest. The other targets and their Checks are not restated there; they include the computation of the pairing by local heights (13.5), which serves later roadmaps and is not a headline. 12.1(a)–(c) are in the Lean file in the generality of 12.1 (a pseudometric space, CAT(0) for the concavity and inequality (c)), and the form of 12.1(b) on X is part of the statement for 12.3.

## Layer 1: Shift lattices and their L² points

### 1.1 Shift lattices

A shift lattice is a real-valued lattice L (ContinuousRankLatticesAndFiltrations §1.1; no least or greatest element and no completeness assumed) together with:

- a real number rank;
- for each real s an order automorphism shift_s of L, with shift_(s+t) = shift_s ∘ shift_t and val(shift_s a) = val(a) + s·rank for all a;
- an element base with val(base) = 0 and base ≤ shift_s(base) for every s ≥ 0.

Prove that shift_0 is the identity, that shift_(−s) is the inverse of shift_s, that every shift_s preserves ⊓, ⊔, rel and rd, and that rank ≥ 0. Route: shift_0 is an idempotent bijection; it preserves the lattice operations because it is an order automorphism, and rel and rd because val changes by the same constant on both arguments. Finally val(base) ≤ val(shift_1 base) = rank, by monotonicity of val (1.1 there).

Lean: `IsShiftLattice`, over `IsRealValuedLattice`, with rel as `relRank`.

*Needs:* ContinuousRankLatticesAndFiltrations §1.1; Mathlib `OrderIso`.

**Checks.**

- *Euclidean space.* ℝⁿ with the coordinatewise order, val the sum of the coordinates, rank n, shift_s(F) = F + s·(1, …, 1) and base 0 is a shift lattice.
- *A flow in one direction.* ℝ² with the coordinatewise order, val(a, b) = a + b, shift_s(a, b) = (a + s, b), rank 1 and base (0, 0) is a shift lattice. Its flow moves only the first coordinate.
- *The flow must be real.* ℤ with val the identity and the integer translations is a real-valued lattice with an action of ℤ, but no order automorphism of ℤ raises val by 1/2. This is why the ℓ-adic lattices of a vector space over ℚ_ℓ, with the shift by an integer s acting as multiplication by ℓ^(−s), are not a shift lattice.
- *Rank 0.* Every real-valued lattice with all shifts the identity, rank 0 and any base of val 0 is a shift lattice.

(AAC26, SS/MeasuredSystems/RealValuedLattice.lean for the definition, CG/L2Point.lean for the elementary consequences.)

### 1.2 L² points and shifted relative ranks

An L² point of a shift lattice L is an F ∈ L with F ≤ shift_s(F) for every s ≥ 0, such that r ↦ rel(F, shift_r base) and r ↦ rel(base, shift_r F) are integrable on (0, ∞). The base is an L² point, written o. For L² points F, G put ρ_FG(r) = rel(F, shift_r G).

- (a) Every shift_s maps L² points to L² points.
- (b) Let F, G, H be L² points. The function ρ_FG is nonnegative, decreasing, convex and continuous on ℝ. It is integrable on (0, ∞) and tends to 0 at +∞, and ρ_FG(r) + r·rank tends to val(F) − val(G) as r → −∞.
- (c) *Reflection and subadditivity.* ρ_FG(−r) = ρ_GF(r) + val(F) − val(G) + r·rank, and ρ_FH(r + r′) ≤ ρ_FG(r) + ρ_GH(r′).

Lean: `IsSquareIntegrablePoint`, for the L² points.

Route:

- (a) shift_s(F) ≤ shift_(s+t)(F) for t ≥ 0. The integrands for shift_s(F) are those of F moved by s (1.1), and a decreasing nonnegative function integrable on (0, ∞) stays integrable after a translation.
- (b) ρ_FG ≥ 0 and is decreasing because shift_r G increases with r and rel decreases in its second argument (ContinuousRankLatticesAndFiltrations §1.2(a)). *Convexity:* put F′ = shift_(−h)(F) ≤ F for h ≥ 0 and a = shift_r G ≤ b = shift_(r+h) G. Modularity gives val(F ⊓ b) − val(F ⊓ a) = val((F ⊓ b) ⊔ a) − val(a), which is at least the same expression for F′. Rewriting through 1.1 gives ρ_FG(r) + ρ_FG(r + 2h) ≥ 2ρ_FG(r + h); a monotone midpoint-convex function is convex, and a finite convex function on ℝ is continuous. *Integrability:* the triangle inequality for rel gives ρ_FG(r) ≤ rel(F, shift_(r/2) o) + rel(o, shift_(r/2) G), and a decreasing integrable nonnegative function tends to 0.
- (c) rel(F, shift_(−r) G) = rel(shift_r F, G) by 1.1, and val(shift_r F) = val(F) + r·rank; expand rel(shift_r F, G) through val(G ⊓ shift_r F) = val(G) − ρ_GF(r). Subadditivity is the triangle inequality for rel at shift_r G. The limit in (b) follows from the reflection and ρ_GF(r) → 0.

*Needs:* 1.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.2; Mathlib `MeasureTheory.IntegrableOn`, `ConvexOn`, `ConvexOn.continuousOn_interior`.

**Checks.**

- *Euclidean space.* Every point of ℝⁿ is an L² point, and ρ_FG(r) = Σ_i max(F_i − G_i − r, 0), a convex piecewise linear function.
- *The integrability conditions cut out a proper subset.* In the flow in one direction of 1.1, every point satisfies F ≤ shift_s(F), but rel((a, b), shift_r o) = max(a − r, 0) + max(b, 0) and rel(o, shift_r(a, b)) = max(−a − r, 0) + max(−b, 0). Both are integrable on (0, ∞) exactly when b = 0, so the L² points form the line b = 0.
- *Rank 0.* If rank = 0, the only L² point is the base: F ≤ shift_s(F) with equal val forces shift_s(F) = F, so rel(F, o) and rel(o, F) are constant in r, hence 0, and F = o.

(AAC26, CG/L2Point.lean, CG/AddBound.lean.)

### 1.3 The measure of a pair of L² points

For L² points F, G there is exactly one finite Borel measure μ_FG on ℝ, of total mass rank, with

- ρ_FG(r) = ∫ max(a − r, 0) dμ_FG(a) and ρ_GF(r) = ∫ max(−a − r, 0) dμ_FG(a) for every real r;
- ∫ a dμ_FG(a) = val(F) − val(G), with a integrable.

Route: the right derivative of the convex function ρ_FG (1.2(b)) is increasing and right-continuous, with limit −rank at −∞ (by the limit of 1.2(b)) and 0 at +∞. So r ↦ rank + (right derivative at r) is a Stieltjes function, whose measure μ_FG satisfies μ_FG((u, ∞)) = −(right derivative of ρ_FG at u). Integrating from r to ∞ gives the first formula; the reflection 1.2(c) gives the second and the first moment, by monotone convergence of ∫ max(a, s) dμ_FG as s → −∞. Uniqueness: ρ_FG determines μ_FG((u, ∞)) for every u.

*Needs:* 1.2; Mathlib `StieltjesFunction`, `StieltjesFunction.measure`, `ConvexOn.monotoneOn_rightDeriv`, `MeasureTheory.Measure.ext_of_Ioc`, `MeasureTheory.lintegral_iSup`.

**Checks.**

- *Euclidean space.* μ_FG is the sum of the point masses at the coordinates F_i − G_i.
- *A point and its shift.* ρ_FF(r) = rank·max(−r, 0), so μ_FF = rank·δ_0. Since ρ_(shift_s F, F)(r) = ρ_FF(r − s), μ_(shift_s F, F) = rank·δ_s, of first moment s·rank = val(shift_s F) − val(F).

(AAC26, CG/MeasureMassUnivIntegrableData.lean, CG/AddBound.lean. The source gives existence; uniqueness is the last sentence of the route above.)

### 1.4 The distance

For L² points F, G put d(F, G) = (2∫_0^∞ (ρ_FG(r) + ρ_GF(r)) dr)^(1/2).

- (a) d(F, G)² = ∫ a² dμ_FG(a).
- (b) d is a metric on the L² points, and d(shift_s F, shift_s G) = d(F, G).
- (c) *Shift formula.* d(shift_s F, G)² = d(F, G)² + 2s·(val(F) − val(G)) + s²·rank.
- (d) rd(F, G) ≤ rank^(1/2)·d(F, G). In particular val is continuous on the L² points.
- (e) If δ ≥ 0, F ≤ shift_δ(G) and G ≤ shift_δ(F), then μ_FG is carried by [−δ, δ], and d(F, G)² ≤ δ·rd(F, G) ≤ δ²·rank.

Lean: `shiftDist` for d, defined by the formula above, and `IsShiftLattice.exists_metricSpace` for the metric of (b).

Route:

- (a) ∫_0^∞ max(a − r, 0) dr = max(a, 0)²/2, by Tonelli and 1.3.
- (b) *Triangle inequality.* Integrate the subadditivity 1.2(c) as in ContinuousRankLatticesAndFiltrations §5.3: for s, t > 0 with s + t = 1, d(F, H)² ≤ d(F, G)²/s + d(G, H)²/t, then optimise s. *Separation:* if d(F, G) = 0 then μ_FG is carried by 0 by (a), so ρ_FG(0) = ρ_GF(0) = 0, that is F ≤ G and G ≤ F. Shift invariance is 1.1.
- (c) ρ_(shift_s F, G)(r) = ρ_FG(r − s), so μ_(shift_s F, G) is μ_FG moved by s; expand ∫ (a + s)² with 1.3.
- (d) rd(F, G) = ρ_FG(0) + ρ_GF(0) = ∫ abs(a) dμ_FG, and the Cauchy–Schwarz inequality for a measure of mass rank. val is 1-Lipschitz for rd (ContinuousRankLatticesAndFiltrations §1.2(b)).
- (e) ρ_FG(δ) = 0 and ρ_GF(δ) = 0 say that μ_FG has no mass on (δ, ∞) and none on (−∞, −δ). Then a² ≤ δ·abs(a) on the support, and abs(a) ≤ δ.

*Needs:* 1.1–1.3; ContinuousRankLatticesAndFiltrations §§1.2, 5.3; Mathlib `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `MetricSpace`.

**Checks.**

- *Euclidean space.* d is the Euclidean distance, and (c) is ‖F + s(1, …, 1) − G‖² expanded.
- *Equality in (d).* In ℝⁿ with F − G = c·(1, …, 1), rd(F, G) = n·abs(c) = n^(1/2)·(n^(1/2)·abs(c)) = rank^(1/2)·d(F, G).
- *Equality in (e).* For F = shift_(−φ)(o) and G = shift_φ(o) in a shift lattice of rank 1, μ_FG = δ_(−2φ), so with δ = 2φ, d(F, G)² = 4φ² = δ·rd(F, G).
- *The flow in one direction.* On its L² points (a, 0), d((a, 0), (a′, 0)) = abs(a − a′).

(AAC26, CG/L2Point.lean, CG/Isometry.lean, CG/AddBound.lean, CG/SubmoduleEqTop.lean. In (e) the source has d(F, G) ≤ δ·rank^(1/2); the support of μ_FG and the bound d(F, G)² ≤ δ·rd(F, G) are this roadmap's, by the route above.)

### 1.5 Meets, joins and morphisms

- (a) For L² points F, G, the meet F ⊓ G and the join F ⊔ G are L² points, and for every L² point H, d(H, F ⊔ G)² + d(H, F ⊓ G)² ≤ d(H, F)² + d(H, G)².
- (b) Let L, L′ be shift lattices and f : L → L′ a map that preserves ⊓, val, every shift_s and the base. Then f maps L² points to L² points and preserves d.

Route:

- (a) shift_s preserves ⊓ and ⊔, which gives the chain condition. The integrands are bounded by sums of those of F and G, by rel(a, b ⊓ c) ≤ rel(a, b) + rel(a, c), a consequence of modularity, and its dual. For the inequality, modularity gives val(u ⊓ a) + val(u ⊓ b) ≤ val(u ⊓ (a ⊔ b)) + val(u ⊓ a ⊓ b) for all u, a, b. Apply it with u = H, a = shift_r F, b = shift_r G, and with u = shift_r H, a = F, b = G, and integrate over r > 0.
- (b) f preserves the order (through ⊓) and rel, so it preserves the chain condition, the integrands and the integrals.

*Needs:* 1.1–1.4.

**Checks.**

- *Euclidean space.* (a) is an equality: (max(f, g) − h)² + (min(f, g) − h)² = (f − h)² + (g − h)² in each coordinate.
- *The shifts must be preserved.* On the flow in one direction of 1.1, the swap (a, b) ↦ (b, a) preserves ⊓, val and the base, but not the shifts; it sends the L² point (1, 0) to (0, 1), which is not an L² point.
- *The base must be preserved.* On the same lattice, f(a, b) = (a + 1, b − 1) preserves ⊓, val and every shift, but moves the base to (1, −1); it sends the L² point (0, 0) to (1, −1), which is not an L² point.
- *A morphism.* a ↦ (a, 0) from ℝ, with val the identity, rank 1 and shift_s(a) = a + s, to the flow in one direction preserves all four structures, and it is an isometry onto the L² points.

(AAC26, CG/L2Point.lean and CG/Isometry.lean for (b), CG/SubmoduleEqTop.lean for (a).)

### Examples

Euclidean space ℝⁿ, where every point is an L² point and d is Euclidean; the flow in one direction on ℝ², whose L² points form a line; lattices of rank 0, whose only L² point is the base; the filtrations of a continuous rank lattice (2.4).

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §1.1. 1.2 uses 1.1 and the rank distance of ContinuousRankLatticesAndFiltrations §1.2. 1.3 uses 1.2 and Mathlib's Stieltjes measures. 1.4 uses 1.1–1.3 and the route of ContinuousRankLatticesAndFiltrations §5.3. 1.5 uses 1.1–1.4.

## Layer 2: The Hadamard space of L² points

Throughout, L is a shift lattice and F, G are L² points.

### 2.1 Least upper bounds of shifted meets

Let τ ∈ [0, 1] and put P_s = shift_(τs)(F) ⊓ shift_(−(1−τ)s)(G) for real s.

- (a) The set {P_s : s ∈ ℝ} has a least upper bound M_τ in L. It lies between F ⊓ G and F ⊔ G, it is an L² point, M_0 = F and M_1 = G.
- (b) *Comparison inequality.* For every L² point H, d(H, M_τ)² ≤ (1 − τ)·d(H, F)² + τ·d(H, G)² − τ(1 − τ)·d(F, G)².

Route:

- (a) For s ≤ 0, P_s ≤ shift_(τs)(F) ≤ F, and for s ≥ 0, P_s ≤ shift_(−(1−τ)s)(G) ≤ G. So F ⊔ G bounds the directed set of finite joins of the P_s, and ContinuousRankLatticesAndFiltrations §1.3(b) gives M_τ. Since P_0 = F ⊓ G ≤ M_τ ≤ F ⊔ G, the two integrands of M_τ are squeezed by those of F ⊔ G and F ⊓ G (1.5(a)). Each P_s satisfies P_s ≤ shift_r(P_s) ≤ shift_r(M_τ) for r ≥ 0, so M_τ ≤ shift_r(M_τ). At τ = 0 the terms F ⊓ shift_(−s)(G) increase to F as s → −∞, since rel(F, shift_r G) = ρ_FG(r) → 0 (1.2(b)), and 1.1 of ContinuousRankLatticesAndFiltrations gives M_0 = F; τ = 1 is symmetric.
- (b) Outlined, in three steps.
  - *Grid joins.* For a grid a, a + δ, …, a + kδ, let J be the join of the P_s at the grid points. J ≤ M_τ, and as the mesh tends to 0 and the grid covers more of ℝ, rel(P_s, J) → 0 for each s, because rel(P_s, P_(s′)) ≤ rank·abs(s − s′). Since the finite joins of the P_s are directed with join M_τ, this gives rd(J, M_τ) → 0.
  - *The grid estimate.* d(H, J)² is at most the right side of (b) plus an error that tends to 0 with the mesh and the grid. Build J one grid point at a time and apply the join inequality 1.5(a) at each step. Expand each new distance through the shift formula 1.4(c), and pass to the limit in the resulting sums by a telescoping mean-value lemma for the continuous functions s ↦ d(H, shift_s F)² and s ↦ d(H, shift_s G)² (Mathlib `exists_hasDerivAt_eq_slope`). This step carries the difficulty.
  - *Lower semicontinuity.* If rd(J_n, M) → 0 for L² points J_n, M, then d(H, M)² ≤ liminf d(H, J_n)². Indeed ρ_(H, J_n)(r) → ρ_(H, M)(r) and ρ_(J_n, H)(r) → ρ_(M, H)(r) for every r, since rel changes by at most rd when an argument moves, and Fatou's lemma applies to the integral defining d.

*Needs:* 1.1–1.5; ContinuousRankLatticesAndFiltrations §§1.1–1.3; Mathlib `MeasureTheory.lintegral_liminf_le`, `exists_hasDerivAt_eq_slope`.

**Checks.**

- *Euclidean space.* In ℝⁿ, P_s = min(F + τs, G − (1 − τ)s) coordinatewise, maximal at s = G_i − F_i in coordinate i. So M_τ = (1 − τ)F + τG, and (b) is the parallelogram identity, with equality.
- *Comparable points.* If F ≤ G in the flow in one direction of 1.1, say F = (a, 0) and G = (a′, 0) with a ≤ a′, then M_τ = ((1 − τ)a + τa′, 0).

(AAC26, CG/IsLUBLeDist.lean for (a) and the assembly of (b), CG/OfApply.lean for grid joins and the stepwise bound of the grid estimate, CG/AddBound2.lean for the telescoping mean-value lemma that completes it.)

### 2.2 The L² points form a Hadamard space

- (a) The L² points of L with d form a complete metric space, and it is CAT(0).
- (b) For τ ∈ [0, 1], M_τ of 2.1 is the point at time τ of the geodesic segment from F to G: the curve τ ↦ M_τ, extended constantly outside [0, 1], is a geodesic segment from F to G, and every geodesic segment γ from F to G has γ(τ) = M_τ for τ ∈ [0, 1].

Lean: `IsShiftLattice.completeSpace_and_isCATZeroSpace` for (a), for a metric on the L² points whose distance is d, and `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` for the last clause of (b) together with 2.1(a): for every geodesic segment γ from F to G and τ ∈ [0, 1], γ(τ) is the least upper bound in L of the P_s.

Route:

- (a) *Completeness.* A d-Cauchy sequence (F_n) is rd-Cauchy by 1.4(d), so it has an rd-limit F in L (ContinuousRankLatticesAndFiltrations §1.3(c)). The set of pairs a ≤ b is rd-closed (1.2(c) there), and each shift is an rd-isometry, so F ≤ shift_s(F) for s ≥ 0. The integrands of F_n converge pointwise to those of F, and Fatou's lemma with the bound on d(F_n, o) gives integrability, so F is an L² point; Fatou again gives d(F_n, F)² ≤ liminf_m d(F_n, F_m)², which tends to 0. *CAT(0).* At τ = 1/2, 2.1(b) is the CN inequality at M_(1/2) for every H, and CATZeroSpaces §1.1, (ii) ⇒ (i), on the complete space gives the Tau Ceti class `TauCeti.IsCATZeroSpace`.
- (b) Put D = d(F, G). 2.1(b) at H = F and H = G gives d(F, M_τ) ≤ τD and d(M_τ, G) ≤ (1 − τ)D. At H = γ(τ), for a geodesic segment γ from F to G, its right side is (1 − τ)τ²D² + τ(1 − τ)²D² − τ(1 − τ)D² = 0. So γ(τ) = M_τ, and τ ↦ M_τ is that segment, by `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`.

*Needs:* 1.4, 2.1; ContinuousRankLatticesAndFiltrations §§1.2, 1.3; CATZeroSpaces §1.1; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`; Mathlib `MeasureTheory.lintegral_liminf_le`, `CompleteSpace`.

**Checks.**

- *Euclidean space.* The L² points of ℝⁿ form Euclidean space, a Hadamard space whose geodesics are affine segments.
- *Shift lines.* For an L² point F, s ↦ shift_s(F) satisfies d(shift_s F, shift_t F) = rank^(1/2)·abs(s − t) by 1.4(c). So it has speed rank^(1/2): when rank > 0, s ↦ shift_(s·rank^(−1/2))(F) is a geodesic line, an isometry from ℝ to the L² points, and its range is a convex set (CATZeroSpaces §3.1, Checks).
- *The space is not flat.* In the L² filtrations of K² with normalised dimension (2.4), take three distinct lines, F = 1_(ℓ₁), G = 1_(ℓ₂) and H = 1_(ℓ₃). Then M_(1/2) = const_(1/2) (2.4, Checks), d(H, M_(1/2))² = 1/4, and the right side of 2.1(b) is 1/2 + 1/2 − 1/4 = 3/4. In Euclidean space the two sides are equal.

(AAC26, CG/IntegralIdentityIdentity.lean for the CAT(0) property and for M_τ as the geodesic point, CG/InstCompleteSpaceSub.lean for completeness, CG/IsLUBLeDist.lean, CG/SubmoduleEqTop.lean.)

### 2.3 The rank along geodesics and its level sets

- (a) val(M_τ) = (1 − τ)·val(F) + τ·val(G) for τ ∈ [0, 1]. Equivalently, val is affine along every geodesic segment of L² points.
- (b) For every real c, the sets {F : val(F) = c}, {F : val(F) ≤ c} and {F : val(F) ≥ c} of L² points are closed and geodesically convex (CATZeroSpaces §3.1). The first is nonempty when rank > 0.

Route:

- (a) Apply 2.1(b) at H = shift_s(F) and expand both sides with the shift formula 1.4(c). The terms in s² cancel, leaving d(F, M_τ)² + 2s·(val F − val M_τ) ≤ τ²·d(F, G)² + 2sτ·(val F − val G) for every real s. A linear function of s bounded above by another for all s has the same slope.
- (b) val is continuous by 1.4(d). Geodesic segments are unique (2.2(b)), and val is affine along them by (a). If rank > 0, the point shift_s(o) with s = c/rank has val c.

*Needs:* 1.4, 2.1, 2.2; CATZeroSpaces §3.1.

**Checks.**

- *Euclidean space.* The level sets are the affine hyperplanes of constant coordinate sum.
- *Rank 0.* The space of L² points is the single point o, with val 0, and the level set at c ≠ 0 is empty.

(AAC26, CG/IntegralIdentityIdentity.lean for (a) and for the level sets, which it assumes nonempty; the sublevel sets and the nonemptiness for rank > 0 are added here by the route above.)

### 2.4 Example: the filtrations of a continuous rank lattice

Let 𝔏 be a continuous rank lattice of total rank c. Let L_𝔏 be the set of maps y : ℝ → 𝔏 that are decreasing and left-continuous, y_a = ⨅_(b<a) y_b, with a ↦ val(y_a) − c·1_(a<0) integrable. Give it the pointwise order, val(y) = ∫ (val(y_a) − c·1_(a<0)) da, rank c, shift_s(y)_a = y_(a−s) and base const_0.

- (a) L_𝔏 is a shift lattice.
- (b) Its L² points are exactly the L² filtrations of 𝔏 (ContinuousRankLatticesAndFiltrations §3.1). For them, ρ_xy(r) = I(x, y, r), the distance of 1.4 is the distance d of ContinuousRankLatticesAndFiltrations §5.1, and val(x) = m(x).

Route:

- (a) Pointwise meets are decreasing and left-continuous. Pointwise joins are too: ⨅_(b<a) (x_b ⊔ y_b) ≥ x_a ⊔ y_a, and the two sides have the same val by modularity and the continuity of val along monotone families (ContinuousRankLatticesAndFiltrations §1.3). Modularity of val is pointwise. Strict monotonicity: if x_a < y_a, left-continuity keeps val(y_b) − val(x_b) positive on an interval (a − ε, a]. For monotone sequences take pointwise meets, and pointwise joins regularised on the left; these differ from the pointwise join at countably many a, and monotone convergence gives the limit of val. Integrability forces val(y_a) → c at −∞ and → 0 at +∞, so ⨆ y_a = ⊤ and ⨅ y_a = ⊥ by 1.3(b) there.
- (b) Every decreasing y satisfies y ≤ shift_s(y) for s ≥ 0. rel(y, shift_r(const_0)) = ∫_(a>r) val(y_a) da and rel(const_0, shift_r y) = ∫_(b≤−r) (c − val(y_b)) db, whose integrals over r > 0 are ∫_0^∞ a·val(y_a) da and ∫_(−∞)^0 abs(b)·(c − val(y_b)) db: conditions (5) and (6) of ContinuousRankLatticesAndFiltrations §3.1, with (1)–(4) shown in (a). rel(x, shift_r y) = ∫ rel(x_a, y_(a−r)) da is I(x, y, r) by definition, and val(x) = ∫ a dμ_x by the layer-cake formula.

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 4.2, 4.3, 5.1; Mathlib `MeasureTheory.lintegral_iSup`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`.

**Checks.**

- *Consequence.* By 2.2 the L² filtrations of 𝔏 form a Hadamard space, and the point at time τ of the geodesic from x to y is the least upper bound of the filtrations shift_(τs)(x) ⊓ shift_(−(1−τ)s)(y), s ∈ ℝ.
- *Constants.* const_e is an L² point with val(const_e) = c·e = m(const_e), and shift_s(const_e) = const_(e+s).
- *Two lines.* In K² with normalised dimension, d(1_(ℓ₁), 1_(ℓ₂))² = 1, and the midpoint of 1_(ℓ₁) and 1_(ℓ₂) is the least upper bound of the shifted meets. For s > 0 the meet is ⊤ up to −s/2, ℓ₂ on (−s/2, min(s/2, 1 − s/2)] and 0 after, and symmetrically with ℓ₁ for s < 0. So the join over s is ⊤ on (−∞, 1/2] and 0 after, which is const_(1/2). Its squared distance to each end is (1/2)·(1/2)² + (1/2)·(1/2)² = 1/4, so the distance is 1/2, half of d(1_(ℓ₁), 1_(ℓ₂)) = 1.
- *Non-L² elements.* Take 𝔏 = [0, 1] with val the identity and y_a = 1 − F(a) for a distribution function F with density proportional to abs(a)^(−3) for abs(a) ≥ 1, made left-continuous. Then y ∈ L_𝔏, since the first moment is finite, but y is not an L² point, since the second moment is infinite.

(No source: the source treats abstract shift lattices only. The identification with L² filtrations is checked against ContinuousRankLatticesAndFiltrations §§3.1 and 5.1.)

### Examples

Euclidean space, with affine geodesics; shift lines s ↦ shift_s(F); the Hadamard space of L² filtrations of a continuous rank lattice (2.4), where the midpoint of two one-step filtrations at distinct lines of K² is const_(1/2).

### Dependencies

2.1 uses 1.1–1.5 and ContinuousRankLatticesAndFiltrations §1.3. 2.2 uses 1.4, 2.1, CATZeroSpaces §1.1 and the Tau Ceti CAT(0) class and geodesic segments. 2.3 uses 1.4, 2.1, 2.2 and CATZeroSpaces §3.1. 2.4 uses 1.1, 1.2 and ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 4.2, 4.3, 5.1; its Checks use 2.1 and 2.2.

## Layer 3: Lattice systems

### 3.1 Lattice systems, chain and tails

A lattice system over R is a complete strict measured submodule system over R (ContinuousRankLatticesAndFiltrations §10.1; the mass may be infinite) with the following data and axioms, for all finite ι, κ:

- (L1) a one-coordinate distinguished subspace o, the unit lattice;
- (L2) a sublattice L(ι) of Sub(ι), the lattices, containing o^ι, with rel(A, o^ι) and rel(o^ι, A) finite for every A ∈ L(ι);
- (L3) for A ∈ L(ι), B ∈ L(κ) and every κ × ι matrix t, the subspaces A ∩ t⁻¹B, tA + B and A ⊕ B are lattices; if moreover ts = 1 for an ι × κ matrix s, then tA and s⁻¹A are lattices;
- (L4) a B ∈ Sub(ι) with rel(A_n, B) + rel(B, A_n) → 0 for some lattices A_n is a lattice;
- (L5) for real s, order automorphisms shift_s of L(ι) with shift_(s+t) = shift_s ∘ shift_t that preserve rel;
- (L6) for s ≥ 0, o^ι ⊆ shift_s(o^ι) and rel(shift_s(o^ι), o^ι) = s·card ι;
- (L7) every shift_u commutes with (A, B) ↦ tA + B, with (A, B) ↦ A ∩ t⁻¹B, with A ↦ tA and A ↦ s⁻¹A when ts = 1, and with ⊕.

The log index of A ∈ Sub(ι) with rel(A, o^ι) and rel(o^ι, A) finite is ind(A) = rel(A, o^ι) − rel(o^ι, A). A lattice system has the condition

- *chain* if A ⊆ shift_s(A) for every lattice A and every s ≥ 0;
- *tails* if rel(A, shift_φ(o^ι)) + rel(shift_(−φ)(o^ι), A) → 0 as φ → +∞, for every lattice A.

Neither is an axiom; both hold in the lattice system of every closed system (4.4).

Lean: `IsLatticeSystem`, over `IsStrictCompleteSystem`, with o^ι as `coordPower`, A ⊕ B as `coordSum` and ind as `latticeLogIndex`. The order automorphisms of (L5) are stated through shift_0 = id, the flow law, and the condition that each shift_s preserves and reflects inclusion of lattices.

*Needs:* ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 10.1; Mathlib `Sublattice`, `OrderIso`, `Matrix`.

**Checks.**

- *A real flow is needed.* For W = 0 every Sub(ι) is {0}, and (L6) would give 0 = rel(shift_1(o), o) = 1. For the ℤ_ℓ-lattices of ℚ_ℓ^ι with the relative size given by the ℓ-adic index, multiplication by ℓ^(−s) is defined only for integers s, so (L5) fails; this is why the lattices of a Bruhat–Tits building are not a lattice system.
- *A lattice system.* The real filtrations of a module of finite positive length (6.1) form one, with chain and tails. For E = K and the lattice A = [V] with V = K on (−∞, a] and 0 after, rel(A, shift_φ o) = max(a − φ, 0) and rel(shift_(−φ) o, A) = max(−φ − a, 0), both 0 once φ ≥ abs(a).

(AAC26, LSD/LatticeSystem.lean for the axioms; TFR/ShiftPreorder.lean for chain and tails, as conditions on a lattice system.)

### 3.2 The log index and the shift lattice of lattices

Let A, B ∈ L(ι).

- (a) rel(A, B) < ∞, ind(A) − ind(B) = rel(A, B) − rel(B, A), and rel(A, B) = ind(A) − ind(A ∩ B).
- (b) ind is modular and strictly increasing on L(ι), ind(o^ι) = 0 and ind(shift_s A) = ind(A) + s·card ι. Every increasing sequence in L(ι) with ind bounded above has an upper bound in L(ι) at which ind is the limit, and dually for decreasing sequences bounded below.
- (c) Hence L(ι), with val = ind, rank = card ι, the shifts and base o^ι, is a shift lattice (1.1), and its rel is the relative size of the system.

Lean: `IsLatticeSystem.isShiftLattice`, for (c) together with the last formula of (a), on the sublattice `latticesSublattice` of lattices.

Route:

- (a) Finiteness is the triangle inequality through o^ι (ContinuousRankLatticesAndFiltrations §10.1). For lattices D ⊆ A ∩ B, axiom (iii) for D ⊆ A ∩ B ⊆ A and for D ⊆ A ∩ B ⊆ B, with (ii), gives rel(A, B) − rel(B, A) = rel(A, D) − rel(B, D). Apply it with D = A ∩ B ∩ o^ι to the pairs (A, o^ι), (B, o^ι) and (A, B).
- (b) Modularity is rel(A + B, B) = rel(A, A ∩ B), which is (iv) with t the identity, and (ii). Strict monotonicity: for A ⊊ B, ind(B) − ind(A) = rel(B, A) > 0 by strictness. By (L5), ind(shift_s A) − ind(shift_s o^ι) = ind(A), and ind(shift_s o^ι) = s·card ι by (L6) for s ≥ 0 and by inversion for s < 0. For an increasing sequence, rel(A_n, A_0) = ind(A_n) − ind(A_0) is bounded, completeness gives B with A_n ⊆ B and rel(B, A_n) → 0, and B is a lattice by (L4).
- (c) (L5) and (L6) are the remaining axioms of 1.1, and rel = ind − ind(· ∩ ·) by (a).

*Needs:* 1.1, 3.1; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *The unit lattice and its shifts.* ind(shift_s o) = s for every real s, so ind(scale_t o) = −t in a closed system (4.1).
- *Modularity.* In the system of 6.1 with E = K and ι = 2, let A and B be K² on (−∞, 0], the distinct lines ℓ and ℓ′ on (0, 1], and 0 after. Then ind(A) = ind(B) = 1, A ∩ B = o² with ind 0, A + B = shift_1(o²) with ind 2, and rel(A, B) = 1 = ind(A) − ind(A ∩ B).

(AAC26, LSD/LatticeSystem.lean.)

### 3.3 Split exact sequences, products and powers

- (a) *Rank–nullity for nested subspaces.* For distinguished D ⊆ Y in ι coordinates and a κ × ι matrix p, rel(Y, D) = rel(pY, pD) + rel(Y ∩ ker p, D ∩ ker p), in [0, ∞].
- (b) *Split exact sequences.* Let j (ι × μ), p (κ × ι), r (μ × ι) and s (ι × κ) be matrices with rj = 1, ps = 1, jr + sp = 1 and pj = 0. Then ind(A) = ind(j⁻¹A) + ind(pA) for every A ∈ L(ι).
- (c) *Products and powers.* If A_j ∈ L(ι) for all j ∈ J, then ∏_j A_j ∈ L(ι × J). If A ∈ L(1), then A^ι ∈ L(ι) and shift_s(A^ι) = (shift_s A)^ι.

Route:

- (a) Since D ⊆ Y, Y ∩ p⁻¹(pD) = D + (Y ∩ ker p). Axiom (iv) and (ii) give rel(pY, pD) = rel(Y, D + (Y ∩ ker p)), and (iii) for D ⊆ D + (Y ∩ ker p) ⊆ Y adds rel(D + (Y ∩ ker p), D) = rel(Y ∩ ker p, D ∩ ker p).
- (b) Every matrix maps o^ι into o^κ, so p·o^ι = o^κ (using s) and j⁻¹(o^ι) = o^μ (using r). pA and j⁻¹A are lattices by (L3). The kernel of p is the image of j, and j maps j⁻¹X onto X ∩ ker p preserving rel (ContinuousRankLatticesAndFiltrations §10.1, contractions). Apply (a) to D = A ∩ o^ι inside A and inside o^ι and subtract, using ind(X) = rel(X, D′) − rel(o, D′) for lattices D′ ⊆ X ∩ o (3.2(a)).
- (c) ∏_j A_j is an iterated direct sum up to a permutation of coordinates, which is an invertible matrix; (L3) and (L7) give the claims, and A^ι is the case of constant A_j.

*Needs:* 3.1, 3.2; ContinuousRankLatticesAndFiltrations §§9.2, 10.1.

**Checks.**

- *Coordinate splitting.* For ι = μ ⊕ κ with j and s the inclusions and r and p the projections, (b) reads ind(A ⊕ B) = ind(A) + ind(B).
- *Rank–nullity needs D ⊆ Y.* In the field system of ContinuousRankLatticesAndFiltrations §10.1 on K², let ℓ₁, ℓ₂, ℓ₃ be distinct lines and p : K² → K a map with kernel ℓ₃. For Y = ℓ₁ and D = ℓ₂, rel(Y, D) = 1, while pY = pD = K and Y ∩ ker p = D ∩ ker p = 0, so the right side of (a) is 0. For D = 0 ⊆ Y = ℓ₁ both sides are 1.

(AAC26, LSD/LatticeSystem.lean.)

### 3.4 The space X

X is the space of L² points of the shift lattice L(1) (3.2(c)): the one-coordinate lattices F with F ⊆ shift_s(F) for s ≥ 0 such that r ↦ rel(F, shift_r o) and r ↦ rel(o, shift_r F) are integrable on (0, ∞). With the distance d of 1.4 it is a Hadamard space (2.2) containing o. Every shift_s is an isometry of X, ind is 1-Lipschitz on X and affine along geodesics (1.4(d), 2.3), and d(shift_s F, F) = abs(s). If the system has chain, X is the set of lattices that satisfy the two integrability conditions.

Lean: `IsSquareIntegrableLattice` for the points of X, and `latticeDist` for d.

*Needs:* 1.4, 2.2, 2.3, 3.2.

**Checks.**

- *The unit lattice.* o ∈ X, and shift_s(o) ∈ X with ind s and d(shift_s o, o) = abs(s).
- In the system of 6.1, X consists of the square-integrable filtrations of the submodule lattice of E (6.2).

(AAC26, LSD/LatticeSystem.lean.)

### Examples

The real filtrations of a module of finite positive length (Layer 6); the coordinate splitting ind(A ⊕ B) = ind(A) + ind(B); the shifted unit lattices shift_s(o) ∈ X. The ℓ-adic lattices of ℚ_ℓ^ι are not a lattice system: their flow is integral.

### Dependencies

3.1 uses ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 10.1. 3.2 uses 1.1 and 3.1. 3.3 uses 3.1, 3.2 and ContinuousRankLatticesAndFiltrations §§9.2, 10.1. 3.4 uses 1.4, 2.2, 2.3 and 3.2.

## Layer 4: Closed systems: axioms, truncation and the scaling flow

### 4.1 Closed systems

A closed system over R is a lattice system over R with the following data and axioms, for all finite ι, κ:

- (C1) a sublattice C(ι) of Sub(ι), the closed subspaces, containing L(ι) and 0, and closed under S ↦ tS, under (S, B) ↦ S ∩ t⁻¹B for B ∈ C(κ), and under ⊕, for every matrix t over R;
- (C2) for real t, a map scale_t of Sub(ι) with scale_t(C(ι)) ⊆ C(ι), scale_t(A) = shift_(−t)(A) on lattices, and scale_t(S) ⊆ S for t ≥ 0 and S closed;
- (C3) scale_t(S) + scale_φ(o^ι) = scale_t(S + scale_(φ−t)(o^ι)) for closed S and real t, φ;
- (C4) the truncation trunc_φ(S) = S + scale_φ(o^ι) is a lattice for closed S and real φ;
- (C5) rel(S, S′) = sup over φ ∈ ℕ of rel(S + S′ + scale_φ(o^ι), S′ + scale_φ(o^ι)), for closed S, S′;
- (C6) for lattices S_n (n ∈ ℕ) with S_n = S_(n+1) + scale_n(o^ι), there is a closed S with trunc_n(S) = S_n for all n;
- (C7) for lattices A, rel(A, scale_(−φ)(o^ι)) + rel(scale_φ(o^ι), A) → 0 as φ → +∞.

Only the values of scale on closed subspaces enter the statements below.

Lean: `IsClosedSystem`.

*Needs:* 3.1; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *The finite-length system.* The real filtrations of a module of finite positive length (6.1) form a closed system.
- *Truncation in one picture.* In the system of 6.1 with E = K and ι = 2, the closed subspace S equal to a line ℓ on (−∞, 0] and 0 after is not a lattice, and trunc_φ(S) is K² on (−∞, −φ], ℓ on (−φ, 0] and 0 after, a lattice.
- *(C5) with infinite values.* For two such subspaces S, S′ with distinct lines ℓ, ℓ′, rel(trunc_φ S, trunc_φ S′) = φ, which increases to rel(S, S′) = ∞.

(AAC26, LSD/ClosedSubmoduleSystem.lean. The source states closed systems over ℤ; nothing in Layers 4–8 and 11–13 uses a property of ℤ.)

### 4.2 Pure subspaces, local rank, rate, saturation and scalar conditions

Let S be closed in ι coordinates.

- S is *pure* if S ⊆ o^ι and S ∩ scale_t(o^ι) = scale_t(S) for all t ≥ 0. For every closed S ⊆ o^ι, the *local rank* is lr(S) = rel(S, scale_1(o^ι)); it is mostly used for pure S.
- For S ⊆ o^ι: N_S(φ) = rel(S, scale_φ(o^ι)) for φ ≥ 0; the *rate* rate(S) = rel(S, scale_1(S)), a formula that defines the rate of every closed S; and the *saturation* sat(S), the least closed upper bound of the family o^ι ∩ scale_(−t)(S), t ≥ 0 (it exists by 5.4).
- *Scalar conditions.* Let v be a function from the nonzero integers to ℝ with v(qq′) = v(q) + v(q′). A closed system satisfies the *v-scalar condition* if q·S = scale_(v(q))(S) for every closed S and every integer q ≠ 0, where q acts through ℤ → R. The *scalar condition at a prime ℓ* is the case v = v_ℓ, the ℓ-adic valuation (Mathlib `padicValInt`), and the *trivial scalar condition* is the case v = 0.

Lean: `IsPureSubspace`, `closedLocalRank` for lr, `scalingRate` for the rate, and `IsScalarCondition` for the v-scalar condition, whose first clause is the additivity of v on nonzero integers.

Statement: if a closed system satisfies the v-scalar condition, then v(1) = v(−1) = 0 and v(q) ≥ 0 for every q ≠ 0.

Route: v(1) = 2v(1) and 2v(−1) = v(1). Since q·o ⊆ o (o is an R-submodule), scale_(v(q))(o) ⊆ o, so −v(q) = ind(scale_(v(q)) o) ≤ ind(o) = 0 by 3.2(b) and (C2).

*Needs:* 3.2, 4.1; Mathlib `padicValInt`, `padicValInt.mul`.

**Checks.**

- *Primality is needed.* The source's form of the condition at ℓ, with q·S = scale_(v(q))(S) for q ↦ the multiplicity of ℓ in q, makes sense for every ℓ ≥ 2. For ℓ = 4 it gives 2·S = S and 4·S = scale_1(S), so scale_1(o) = 4·o = 2·(2·o) = o, against ind(scale_1 o) = −1. No closed system satisfies it, and indeed the multiplicity of 4 is not additive: 4 = 2·2 has multiplicity 1, while 2 has multiplicity 0.
- *Pure subspaces of the finite-length system.* In 6.1 with E = K and ι = 2, the subspace equal to a line ℓ on (−∞, 0] and 0 after is pure with lr = 1.

(AAC26, LSD/ClosedSubmoduleSystem.lean for the definitions and the conditions at ℓ and the trivial condition; the v-scalar condition unifies the two.)

### 4.3 Truncation

Let S, S′ be closed in ι coordinates.

- (a) φ ↦ rel(trunc_φ S, trunc_φ S′) is increasing on ℝ, with supremum rel(S, S′).
- (b) S ⊆ S′ exactly when S ⊆ trunc_n(S′) for every n ∈ ℕ. Closed subspaces with the same truncations are equal.
- (c) rel(S, o^ι) < ∞, and S is a lattice exactly when rel(o^ι, S) < ∞. For lattices A, rel(scale_φ(o^ι), A) → 0 and ind(trunc_φ A) → ind(A) as φ → +∞.

Route:

- (a) rel(S + C, S′ + C) = rel(S, S′ + C) (ContinuousRankLatticesAndFiltrations §10.1), which increases as C = scale_φ(o^ι) decreases; (C5) gives the supremum.
- (b) If S ⊆ trunc_n(S′) for all n, (a) and (C5) give rel(S, S′) = 0, and strictness gives S ⊆ S′.
- (c) rel(S, o^ι) = rel(trunc_0 S, o^ι), finite by (C4) and (L2). If rel(o^ι, S) < ∞, apply (C5) to the closed pair (o^ι, S ∩ o^ι): rel(o^ι, (S ∩ o^ι) + scale_n(o^ι)) increases to rel(o^ι, S ∩ o^ι). Axiom (iii) for S ∩ o^ι ⊆ (S ∩ o^ι) + scale_n(o^ι) ⊆ o^ι then gives rel(scale_n(o^ι), S) → 0. So rel(trunc_n S, S) → 0, and S is a lattice by (L4). Finally ind(trunc_φ A) − ind(A) = rel(scale_φ(o^ι), A) by 3.2(a).

*Needs:* 3.2, 4.1; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *A closed subspace that is not a lattice.* For S of 4.1, Checks, rel(o², S) = ∞ while rel(o², trunc_φ S) = φ.
- *Truncations of a lattice.* For A = shift_1(o) in one coordinate, trunc_φ(A) = A for φ ≥ −1.

(AAC26, LSD/ClosedSubmoduleSystem.lean, LSD/SIdentity2.lean, LSD/SMembership.lean.)

### 4.4 The scaling flow

Let S, S′ be closed in ι coordinates, B ∈ C(κ), g a κ × ι matrix over R, and s, t real.

- (a) scale_(s+t) = scale_s ∘ scale_t and scale_0 is the identity on C(ι). So scale_t is an order automorphism of C(ι) with inverse scale_(−t), and scale_t(S) ⊆ scale_s(S) for s ≤ t.
- (b) scale_t fixes 0 and commutes with +, ∩, S ↦ gS, (S, B) ↦ S ∩ g⁻¹B and ⊕. For closed n ∈ C(1), n^ι is closed and scale_t(n^ι) = (scale_t n)^ι.
- (c) scale_t preserves rel on closed subspaces, and ind(scale_t A) = ind(A) − t·card ι for lattices.
- (d) The lattice system of a closed system has chain and tails (3.1).

Route:

- (a) For lattices the flow law is (L5). For closed S, (C3) twice and (C4) give trunc_φ(scale_s scale_t S) = shift_(−s) shift_(−t)(trunc_(φ−s−t) S) = trunc_φ(scale_(s+t) S), and 4.3(b) concludes. Monotonicity also follows by comparing truncations, and scale_t(S) = scale_s(scale_(t−s) S) ⊆ scale_s(S) by (C2).
- (b) 0 is least in C(ι), and + and ∩ are the lattice operations of C(ι), so an order automorphism preserves them. For images: g·scale_φ(o^ι) ⊆ scale_φ(o^κ) by (L7) applied to g·o^ι + o^κ = o^κ, and (C3) with (L7) gives trunc_φ(g·scale_t S) = trunc_φ(scale_t(gS)). For S ∩ g⁻¹B and S ⊕ B use that, among closed X, X ⊆ S ∩ g⁻¹B exactly when X ⊆ S and gX ⊆ B, and X ⊆ S ⊕ B exactly when both coordinate projections of X lie in S and B; scale_t is an order automorphism commuting with images. n^ι is an iterated direct sum of copies of n, up to a permutation of coordinates.
- (c) By 4.3(a), rel(scale_t S, scale_t S′) is the supremum over φ of rel(shift_(−t) trunc_(φ−t) S, shift_(−t) trunc_(φ−t) S′), and (L5) removes the shift. The formula for ind is 3.2(b).
- (d) For a lattice A and s ≥ 0, scale_s(A) ⊆ A by (C2), that is A ⊆ shift_s(A). Tails is (C7).

*Needs:* 3.1, 3.2, 4.1, 4.3.

**Checks.**

- *The direction of the flow.* In the system of 6.1, scale_t[V] = [V_(·+t)]: for E = K, scale_1(o) is K on (−∞, −1] and ind(scale_1 o) = −1.
- *Inverse flow.* For the pure S of 4.2, Checks, scale_t(S) is ℓ on (−∞, −t] and scale_(−t)(scale_t S) = S.

(AAC26, SRI/RangeGtRel.lean for (a)–(c), LSD/ClosedSubmoduleSystem.lean for (d).)

### 4.5 Restriction of scalars

Let R′ → R be a map of commutative rings. A submodule system, lattice system or closed system over R is one over R′, with the same W, Sub(ι), rel, o, L(ι), shifts, C(ι) and scale, an R′-matrix acting through its image in R. A closed system over R that satisfies the v-scalar condition satisfies it over R′.

Route: every R-submodule is an R′-submodule, every axiom quantifies over matrices only through their action, and an R′-matrix acts as its image in R. The integers act through ℤ → R′ → R, which is the map ℤ → R.

*Needs:* 3.1, 4.1, 4.2; ContinuousRankLatticesAndFiltrations §9.1.

**Checks.**

- *ℚ read over ℤ.* The system of 6.1 with R = E = ℚ is a closed system over ℤ, and it satisfies the trivial scalar condition there.
- *The distinguished subspaces do not change.* Along ℤ → ℚ, the distinguished subspaces of the field system of ContinuousRankLatticesAndFiltrations §10.1 over ℚ stay the ℚ-subspaces of ℚ^ι, although ℚ² has ℤ-submodules, such as ℤ·(1, 0), that are not distinguished.

(No source: the source has closed systems over ℤ only.)

### Examples

The real filtrations of a module of finite positive length (Layer 6), with the pure subspaces "a submodule on (−∞, 0], 0 after"; the scalar condition at ℓ and the trivial one; the system of 6.1 over ℚ read over ℤ.

### Dependencies

4.1 uses 3.1. 4.2 uses 3.2, 4.1 and Mathlib's p-adic valuation on ℤ. 4.3 uses 3.2 and 4.1. 4.4 uses 3.1, 3.2, 4.1 and 4.3. 4.5 uses 3.1, 4.1 and 4.2.

## Layer 5: Monotone families, rate, purity and saturation

Throughout, the system is a closed system over R, S and S′ are closed in ι coordinates, and g is a κ × ι matrix over R.

### 5.1 Monotone families of closed subspaces

- (a) A decreasing family (A_t)_(t∈ℝ) of closed subspaces has a greatest closed lower bound A_∞, and rel(A_t, trunc_φ A_∞) → 0 as t → ∞, for every real φ.
- (b) An increasing family (A_t)_(t≥0) of closed subspaces with a closed upper bound U has a least closed upper bound A^∞, and rel(A^∞, trunc_φ A_t) → 0 as t → ∞, for every real φ.
- (c) In both cases trunc_n of the bound is the greatest lower, respectively least upper, bound in L(ι) of the truncations trunc_n A_t.

Route: for each n ∈ ℕ the truncations trunc_n A_t are lattices, monotone in t, with ind bounded by ind(scale_n o^ι) below in (a) and by ind(trunc_n U) above in (b). So 3.2(b) gives their limit B_n ∈ L(ι), which is also their bound among all distinguished subspaces, by strictness and the triangle inequality for rel. The B_n satisfy B_n = B_(n+1) + scale_n(o^ι): one inclusion is order, and the other follows from rel(trunc_n X, trunc_n Y) ≤ rel(X, Y). Then (C6) gives a closed subspace with truncations B_n, and 4.3(b) turns the bounds on truncations into the bounds of (a) and (b). For real φ ≤ n, trunc_φ contains trunc_n.

*Needs:* 3.2, 4.1, 4.3; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *Scaled unit lattices.* The family scale_t(o), t ∈ ℝ, is decreasing with greatest closed lower bound 0: a closed T below every scale_t(o) has trunc_n(T) = scale_n(o) = trunc_n(0).
- *An increasing family.* In 6.1 with E = K and ι = 2, the family o² ∩ scale_(−t)(S) for S equal to ℓ on (−∞, −1] and 0 after is ℓ on (−∞, t − 1] ∩ (−∞, 0]; its least closed upper bound is ℓ on (−∞, 0].

(AAC26, SRI/RangeGtRel.lean.)

### 5.2 The rate

- (a) For S ⊆ o^ι, N_S is finite, increasing, continuous and convex on [0, ∞), with N_S(φ) ≤ φ·card ι.
- (b) rel(S, scale_t S) = t·rate(S) for t ≥ 0, and 0 ≤ rate(S) ≤ card ι. For S ⊆ o^ι, N_S(φ + t) − N_S(φ) increases to t·rate(S) as φ → ∞; in particular N_S(φ)/φ → rate(S) and N_S(φ) ≤ φ·rate(S).
- (c) rate is increasing, rate(S + S′) + rate(S ∩ S′) = rate(S) + rate(S′), and rate(S) = rate(gS) + rate(S ∩ ker g).
- (d) rate(scale_t S) = rate(S) for every real t.

None of (b)–(d) needs S ⊆ o^ι.

Lean: `IsClosedSystem.rel_scale_eq_mul_scalingRate` for the first sentence of (b), and `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` and `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` for the two identities of (c).

Route:

- *Truncations of the rate.* For real φ and t ≥ 0, (C3) gives trunc_φ(scale_t S) = scale_t(trunc_(φ−t) S) = shift_(−t)(trunc_(φ−t) S), a lattice contained in trunc_φ(S). By 3.2(a), (b) and rel(A + E, E) = rel(A, E) (ContinuousRankLatticesAndFiltrations §10.1), rel(trunc_φ S, trunc_φ scale_t S) = t·card ι − rel(scale_(φ−t)(o^ι), trunc_φ S). By 4.3(a) the left side increases to rel(S, scale_t S) as φ → ∞, so rel(S, scale_t S) ≤ t·card ι, and rel(S, scale_t S) increases with S because the right side does.
- *A splitting.* For S ⊆ o^ι and closed B ⊆ S, rel(S, scale_φ o^ι) = rel(S, trunc_φ B) + rel(B, scale_φ o^ι), by axiom (iii) for scale_φ(o^ι) ⊆ trunc_φ(B) ⊆ trunc_φ(S). With B = scale_t(S) and 4.4(c), this reads N_S(φ + t) − N_S(φ) = rel(trunc_(φ+t) S, trunc_(φ+t) scale_t S), which increases to rel(S, scale_t S) by 4.3(a). The same increment equals rel(S ∩ scale_φ o^ι, scale_(φ+t) o^ι), which lies between 0 and t·card ι by (L6).
- (a) Increasing increments of size at most t·card ι give continuity and convexity.
- (b) Additivity in t comes from (iii) for scale_(a+b)(S) ⊆ scale_a(S) ⊆ S and 4.4(c), and an additive increasing function on [0, ∞) that is finite, by the first step, is linear. Increments converging to t·rate(S) give the limit of N_S(φ)/φ, and increasing increments give the bound.
- (c) Monotonicity is the first step at t = 1. Modularity: for distinguished B ⊆ A and B′ ⊆ A′, rel(A + A′, B + B′) + rel(A ∩ A′, B ∩ B′) = rel(A, B) + rel(A′, B′) in [0, ∞], by axiom (iii) along B + B′ ⊆ A + B′ ⊆ A + A′ and the modular law for submodules. Apply it to scale_1(S) ⊆ S and scale_1(S′) ⊆ S′ with 4.4(b); the four rates are finite by (b). Rank–nullity: 3.3(a) for scale_1(S) ⊆ S, with g·scale_1(S) = scale_1(gS) and scale_1(S) ∩ ker g = scale_1(S ∩ ker g) by 4.4(b); gS and S ∩ ker g are closed by (C1).
- (d) scale_t commutes with scale_1 and preserves rel on closed subspaces (4.4(a), (c)), so rel(scale_t S, scale_1(scale_t S)) = rel(S, scale_1 S).

*Needs:* 3.2, 3.3, 4.1–4.4; ContinuousRankLatticesAndFiltrations §10.1; Mathlib `ConvexOn`.

**Checks.**

- *A non-pure subspace.* In 6.1 with E = K and ι = 2, let S be K² on (−∞, −1], ℓ on (−1, 0] and 0 after. Then N_S(φ) = φ for φ ≤ 1 and 2φ − 1 for φ ≥ 1, convex and not linear, rate(S) = 2 and rel(S, scale_(1/2) S) = 1.
- *Modularity.* For S, S′ equal to distinct lines ℓ, ℓ′ on (−∞, −1] and 0 after: rate(S + S′) = 2, rate(S ∩ S′) = 0 and rate(S) = rate(S′) = 1.
- *Rank–nullity.* For S of the first Check and g : K² → K with kernel ℓ, gS = scale_1(o) has rate 1 and S ∩ ker g, equal to ℓ on (−∞, 0], has rate 1, which add up to 2.
- *Outside o^ι.* In 6.1 with E = K and one coordinate, shift_1(o) = scale_(−1)(o) is not contained in o, and its rate is rel(shift_1 o, o) = 1 = card ι, as for o (4.4(c), (L6)).

(AAC26, SRI/MatrixZMod.lean, which assumes S ⊆ o^ι for (b)–(d); the routes above do not use it.)

### 5.3 Purity

- (a) A closed S ⊆ o^ι is pure exactly when N_S(φ) = φ·lr(S) for all φ ≥ 0.
- (b) For pure S, lr(S) = rate(S), and rel(S, scale_t o^ι) = rel(S, scale_t S) = t·lr(S) for t ≥ 0.
- (c) o^ι is pure with lr = card ι, and 0 is pure with lr = 0.
- (d) For S, S′ pure in ι coordinates and B pure in κ coordinates, S ∩ S′, S ∩ g⁻¹B and S ⊕ B are pure, and lr(S ⊕ B) = lr(S) + lr(B).
- (e) For pure S ⊆ S′, lr(S′) ≤ lr(S) forces S = S′.

Route:

- (a), (b) Axiom (iii) for scale_t(S) ⊆ S ∩ scale_t(o^ι) ⊆ S gives t·rate(S) = N_S(t) + rel(S ∩ scale_t o^ι, scale_t S). If S is pure the last term is 0, and t = 1 gives lr(S) = rate(S). If N_S is linear, its slope is rate(S) by 5.2(b), so the last term vanishes and strictness gives purity.
- (c) o^ι ∩ scale_t(o^ι) = scale_t(o^ι), and lr(o^ι) = card ι by (L6).
- (d) S ∩ g⁻¹B ∩ scale_t(o^ι) = scale_t(S) ∩ g⁻¹B, and this is scale_t(S) ∩ g⁻¹(scale_t B) = scale_t(S ∩ g⁻¹B), because B ∩ scale_t(o^κ) = scale_t(B) and g maps scale_t(o^ι) into scale_t(o^κ) (4.4(b)). S ∩ S′ is the case g = 1. For S ⊕ B intersect coordinatewise, and add local ranks by 3.3(a) for the projection onto the κ coordinates.
- (e) The splitting of 5.2 with B = S gives rel(S′, trunc_φ S) = φ·(lr S′ − lr S) ≤ 0, so S′ ⊆ trunc_φ(S) for every φ, and S′ ⊆ S by 4.3(b).

*Needs:* 3.3, 4.2–4.4, 5.2.

**Checks.**

- *Pure subspaces of the finite-length system.* In 6.1, the closed [V] that are constant on (−∞, 0] and 0 on (0, ∞) are pure, with lr = length(V_0)/length(E) (6.1(c)).
- *Linearity is the test.* The subspace S of 5.2, Checks, has N_S(2) = 3 ≠ 2·N_S(1) = 2, so it is not pure.

(AAC26, SRI/MatrixZMod.lean, SRI/DirectSumSubmodules.lean.)

### 5.4 Saturation

Let S, S′ ⊆ o^ι.

- (a) sat(S) exists, is pure, contains S, lies in every pure subspace containing S, and lr(sat S) = rate(S).
- (b) sat(S ∩ S′) = sat(S) ∩ sat(S′) and sat(g·sat S) = sat(gS).
- (c) lr ∘ sat is modular, and lr(sat S) = lr(sat gS) + lr(sat(S ∩ ker g)).

Lean: `IsClosedSystem.exists_saturation`, for (a).

Route:

- (a) Existence is 5.1(b) for the increasing family D_t = o^ι ∩ scale_(−t)(S), bounded by o^ι, and D_0 = S. For pure P ⊇ S, D_t ⊆ o^ι ∩ scale_(−t)(P) = P. *Purity.* For n ≥ 0 the modular law gives trunc_n(o^ι ∩ X) = o^ι ∩ trunc_n(X). By 5.1(c) and the distributivity of meets over directed least upper bounds in L(ι) (the route of ContinuousRankLatticesAndFiltrations §1.3(d), which uses only 1.2(c) and 1.3(b) there), trunc_n(o^ι ∩ scale_(−t) sat S) is the least upper bound of the trunc_n(D_(t+u)), u ≥ 0, which is trunc_n(sat S). So o^ι ∩ scale_(−t)(sat S) = sat(S), which is purity after applying scale_t. *Local rank.* rate(D_t) = rate(S): by modularity (5.2(c)), rate(o^ι ∩ X) + rate(o^ι + X) = rate(o^ι) + rate(X) for X = scale_(−t)(S), where rate(X) = rate(S) by 5.2(d), and rate(o^ι + X) = card ι because o^ι ⊆ o^ι + X ⊆ scale_(−t)(o^ι). So lr(sat S) = rate(sat S) ≥ rate(S). Conversely N_(sat S)(φ) ≤ rel(sat S, trunc_φ D_t) + N_(D_t)(φ), whose first term tends to 0 by 5.1(b) and whose second is at most φ·rate(S) by 5.2(b).
- (b) sat(S) ∩ sat(S′) is pure and contains S ∩ S′, and its local rank is rate(S) + rate(S′) − rate(sat S + sat S′) ≤ rate(S ∩ S′) by modularity and monotonicity of rate; 5.3(e) gives equality. For the second identity, gS ⊆ g·sat(S) gives one inclusion, and sat(S) ⊆ o^ι ∩ g⁻¹(sat gS), a pure subspace containing S (5.3(d)), gives the other.
- (c) lr ∘ sat = rate by (a), and 5.2(c).

*Needs:* 4.3, 4.4, 5.1–5.3; ContinuousRankLatticesAndFiltrations §§1.2, 1.3.

**Checks.**

- In 6.1 with E = K and ι = 2, the subspace S of 5.2, Checks, has sat(S) = o², with lr 2 = rate(S). The subspace ℓ on (−∞, −1] has saturation ℓ on (−∞, 0], with lr 1 = rate.
- *Images.* For g : K² → K with kernel ℓ and S equal to a line ℓ′ ≠ ℓ on (−∞, −1], gS = scale_1(o) has saturation o, and g·sat(S), the image of ℓ′ on (−∞, 0], is o, so sat(g·sat S) = o = sat(gS).

(AAC26, SRI/DirectSumSubmodules.lean.)

### Examples

In the finite-length system with E = K and ι = 2: the subspace K² on (−∞, −1], ℓ on (−1, 0] has convex, non-linear N_S, rate 2 and saturation o²; the subspace ℓ on (−∞, −1] has rate 1 and saturation ℓ on (−∞, 0].

### Dependencies

5.1 uses 3.2, 4.1 and 4.3. 5.2 uses 3.2, 3.3 and 4.1–4.4. 5.3 uses 3.3, 4.2–4.4 and 5.2. 5.4 uses 4.3, 4.4 and 5.1–5.3.

## Layer 6: Real filtrations of a module of finite length

Throughout, E is an R-module of finite positive length, written len.

### 6.1 The closed system of a module of finite length

The data, for finite ι:

- W is the R-module of all functions ℝ → E, so that W^ι is the module of functions ℝ → E^ι.
- V = (V_ω)_(ω∈ℝ) ranges over the families of submodules of E^ι that are decreasing and left-continuous, V_ω = ⋂_(ω′<ω) V_(ω′), and [V] = {f : f(ω) ∈ V_ω for all ω}.
- Sub(ι) = {[V]}, with rel([V], [V′]) = (1/len E)·∫ len(V_ω/(V_ω ∩ V′_ω)) dω.
- o = [V^o] with V^o = E on (−∞, 0] and 0 after.
- L(ι) consists of the [V] equal to E^ι for small ω and to 0 for large ω, and C(ι) of the [V] equal to 0 for large ω.
- shift_s[V] = [V_(·−s)] and scale_t[V] = [V_(·+t)].

Statements:

- (a) This is a closed system over R, with chain and tails.
- (b) It satisfies the trivial scalar condition exactly when every nonzero integer acts bijectively on E. It satisfies the v-scalar condition for no v ≠ 0, in particular no scalar condition at a prime.
- (c) Its pure subspaces are the closed [V] with V constant on (−∞, 0] and 0 on (0, ∞), with lr([V]) = len(V_0)/len E. For closed [V] ⊆ o^ι, V_ω is constant for ω below some ω₀, with value V_(−∞); then rate([V]) = len(V_(−∞))/len E and sat([V]) is V_(−∞) on (−∞, 0] and 0 after.

Lean: `isClosedSystem_finiteLength`, for the closed system of (a), with `levelEval` and `levelBracket` for the levels and for [V], and `finiteLengthDist`, `finiteLengthRel`, `finiteLengthUnit`, `finiteLengthLattices`, `finiteLengthClosed` and `finiteLengthShift` for the data.

Route:

- (a) Length plays the part of dimension throughout. Decreasing chains of submodules of E^ι stabilise, so a left-continuous decreasing family is locally constant from the left, and pointwise images tV_ω and preimages t⁻¹V′_ω are again left-continuous. Axiom (iv) is len((tV + D)/D) = len(V/(V ∩ t⁻¹D)) at each ω, integrated. Strictness: rel([V], [V′]) = 0 gives V_ω ⊆ V′_ω for almost every ω, hence for all ω by local constancy from the left. Completeness: take pointwise unions or intersections, which are eventually constant at each ω, regularise on the left, and use monotone convergence. (L4) holds because lengths are integers: an integrable decreasing integer-valued function vanishes eventually. (C3) is the identity E^ι·1_(ω+t ≤ t−φ) = E^ι·1_(ω ≤ −φ). (C5) is monotone convergence, (C6) glues the S_n on (−n, ∞), and (C7) holds because every lattice is squeezed between two shifts of o^ι.
- (b) q·[V] = [qV_ω] by pointwise choice. If q is bijective on E it is bijective on every submodule of E^ι, an injective endomorphism of a module of finite length being bijective. Conversely q·o = o forces qE = E. If v(q) > 0, then q·o = scale_(v(q))(o) would need qE = E on (−∞, −v(q)] and qE = 0 on (−v(q), 0], so E = 0.
- (c) S ∩ scale_t(o^ι) = scale_t(S) for all t ≥ 0 says V_ω = V_(ω+t) for ω ≤ −t, that is, V is constant on (−∞, 0]. lr is the integral over (−1, 0]. For the rate, rel([V], scale_1[V]) = (1/len E)·∫ (len V_ω − len V_(ω+1)) dω, which telescopes to len(V_(−∞))/len E. The family o^ι ∩ scale_(−t)[V] is V_(ω−t) on (−∞, 0], which equals V_(−∞) there once t ≥ −ω₀.

*Needs:* 3.1, 4.1, 4.2; ContinuousRankLatticesAndFiltrations §§1.4(a), 9.1, 10.1; Mathlib `Module.length`, `Module.length_eq_add_of_exact`, `IsArtinian`, `IsNoetherian`, `MeasureTheory.lintegral_iSup`.

**Checks.**

- *Vector spaces.* For R = K a field and E = K^N, len is the dimension, and the trivial scalar condition holds exactly when K has characteristic 0.
- *ℚ over ℤ.* For R = E = ℚ the system satisfies the trivial scalar condition, and by 4.5 it is a closed system over ℤ with the same data that satisfies it there as well.
- *Torsion.* For R = ℤ and E = ℤ/4, of length 2, multiplication by 2 is neither injective nor surjective, so the trivial scalar condition fails, and by (b) so does every other scalar condition. The submodule lattice is the chain 0 ⊂ 2ℤ/4 ⊂ ℤ/4 with val 0, 1/2, 1.
- *The scalar condition at a prime fails in characteristic 0.* For E = ℚ and ℓ prime, ℓ·o = o ≠ scale_1(o).

(No source: the source has no explicit closed system, and the verification is the route.)

### 6.2 Its space X

Let 𝔏_E be the submodule lattice of E with val = len/len E, a continuous rank lattice of total rank 1 (ContinuousRankLatticesAndFiltrations §1.4(a), rescaled by 1/len E).

- (a) X = L(1): every one-coordinate lattice is an L² point.
- (b) y ↦ [y] is a bijection from the L² filtrations of 𝔏_E onto X, with rel([y], shift_r[y′]) = I(y, y′, r). So the distance of X is the distance d of ContinuousRankLatticesAndFiltrations §5.1, and ind([y]) = m(y).
- (c) More precisely, y ↦ [y] is an isomorphism of shift lattices from the shift lattice of 2.4 for 𝔏_E onto L(1).

Lean: `isRealisation_unitStep_and_unitBracket` states the bijection and the distance of (b) together with 12.5, with `unitBracket` for [y] and `lengthRatio` for len/len E: [y] is the least closed upper bound n(y) and a point of X, every point of X is some [y], and y ↦ [y] preserves d.

Route: an L² filtration of 𝔏_E is a decreasing left-continuous family of submodules equal to E for small a and to 0 for large a, by finite length; this is the description of L(1). The map preserves the order, sends val of 2.4 to ind (both are ∫ (val y_a − 1_(a<0)) da), and commutes with the shifts and the base, which is (c). Then 2.4(b) and 1.5(b) give (a) and (b).

*Needs:* 1.5, 2.4, 3.4, 6.1; ContinuousRankLatticesAndFiltrations §§1.4, 3.1, 4.3, 5.1.

**Checks.**

- *Two lines.* For E = K², d([1_(ℓ₁)], [1_(ℓ₂)]) = 1 and ind([1_ℓ]) = 1/2 = m(1_ℓ).
- *E = K.* 𝔏_K = {0, K}, the L² filtrations are the const_c, X is a line, and d([const_c], [const_e]) = abs(c − e).

(No source.)

### Examples

E = K² over a field: pure subspaces are a subspace on (−∞, 0]; X is the space of L² filtrations of the subspaces of K², with two one-step filtrations at distinct lines at distance 1. E = ℚ read over ℤ. E = ℤ/4, where no scalar condition holds.

### Dependencies

6.1 uses 3.1, 4.1, 4.2 and ContinuousRankLatticesAndFiltrations §§1.4, 9.1, 10.1. 6.2 uses 1.5, 2.4, 3.4, 6.1 and ContinuousRankLatticesAndFiltrations §§1.4, 3.1, 4.3, 5.1.

## Layer 7: Scalar conditions and determinants

Throughout, the closed system satisfies the v-scalar condition (4.2), and integer matrices act through ℤ → R. The statements are conditional. The trivial scalar condition (v = 0) holds in the finite-length system for E = ℚ, read over ℤ (6.1, Checks, and 4.5), so they are not vacuous; no closed system constructed here satisfies a scalar condition at a prime (6.1(b)), and the local systems at primes, which do, lie outside this roadmap (Scope and ownership).

### 7.1 Integer matrices that are injective on ℤ^ι

Let t be an integer κ × ι matrix that is injective on ℤ^ι. Then S ∩ ker t = 0 for every closed S ∈ C(ι), and rel(tS, tS′) = rel(S, S′) for closed S, S′ ∈ C(ι).

Route: t has a rational left inverse; clearing denominators gives an integer ι × κ matrix s and an integer q ≠ 0 with st = q·1. The subspace K = S ∩ ker t is closed (C1), and scale_(v(q))(K) = q·K = s(tK) = 0, so K = 0 because scale_(v(q)) is an order automorphism of C(ι) fixing 0 (4.4). For the second claim, rel(tS, tS′) ≤ rel(S, S′) = rel(qS, qS′) = rel(s tS, s tS′) ≤ rel(tS, tS′), using 4.4(c) and ContinuousRankLatticesAndFiltrations §10.1.

*Needs:* 4.1, 4.2, 4.4; ContinuousRankLatticesAndFiltrations §10.1; Mathlib `Matrix.det`, `Matrix.adjugate`, `Matrix.adjugate_mul`.

**Checks.**

- *A column.* t = (1, 2)ᵀ from ℤ to ℤ² is injective, with s = (1, 0) and st = 1. In general s = adj(tᵀt)·tᵀ and q = det(tᵀt) work.
- *Injectivity is needed.* For t = (1, −1), o² ∩ ker t is the diagonal copy of o, which is not 0.
- *The scalar condition is needed.* In the system of 6.1 with E = F₂ over ℤ, which satisfies no scalar condition (6.1(b)), t = 2 is injective on ℤ but o ∩ ker t = o.

(AAC26, GBE/RelEqPadicValInt.lean, which has the statement for the closed system at a prime ℓ of an arithmetic Gaussian geometry. The statement for every closed system with the v-scalar condition, and its route, are this roadmap's.)

### 7.2 Determinants

Let p be an integer ι × ι matrix with det p ≠ 0. Then rel(o^ι, p·o^ι) = v(det p), and rel(o^ι, pY) = v(det p) + rel(o^ι, Y) for every closed Y ⊆ o^ι.

Lean: `IsClosedSystem.rel_coordPower_map_eq`.

Route: Smith normal form of the full-rank submodule pℤ^ι of ℤ^ι (Mathlib `Submodule.exists_smith_normal_form_of_rank_eq`) gives p = uDw with u, w invertible over ℤ and D diagonal with nonzero entries d_i, so abs(det p) = abs(∏ d_i). No divisibility between the d_i is used. Invertible integer matrices fix o^ι and preserve rel (7.1). D·o^ι is the direct sum of the d_i·o = scale_(v(d_i))(o), and rel is additive over direct sums (3.3(a) for a coordinate projection). So rel(o^ι, p·o^ι) = Σ_i rel(o, scale_(v(d_i)) o) = Σ_i v(d_i) by (L6), using v ≥ 0 (4.2), and this is v(∏ d_i) = v(det p) because v(−1) = 0. For Y, axiom (iii) along pY ⊆ p·o^ι ⊆ o^ι and 7.1 give the second identity.

*Needs:* 3.3, 4.2, 4.4, 7.1; Mathlib `Submodule.exists_smith_normal_form_of_rank_eq`, `Matrix.det_mul`, `Matrix.det_diagonal`.

**Checks.**

- *One coordinate.* For p = ℓ under the scalar condition at ℓ, rel(o, ℓ·o) = 1.
- *A diagonal matrix.* For p = diag(2, 3) under the condition at 2, rel(o², p·o²) = 1 + 0 = v₂(6).
- *A non-diagonal matrix.* For p = [[1, 1], [1, −1]], with det −2, rel(o², p·o²) = v₂(2) = 1 under the condition at 2, and 0 under the condition at 3.
- *The trivial condition.* For v = 0, rel(o^ι, p·o^ι) = 0, so p·o^ι = o^ι by strictness, since p·o^ι ⊆ o^ι.

(AAC26, GBE/RelEqPadicValInt.lean and GBE/HdiagDiagonal.lean, which have the statement for the closed system at a prime ℓ of an arithmetic Gaussian geometry, by an induction over products of elementary matrices. The statement for every closed system with the v-scalar condition, and the route through Smith normal form, are this roadmap's.)

### Examples

Scalar condition at 2: rel(o, 2·o) = 1, rel(o², diag(2, 3)·o²) = 1. Trivial condition: every integer matrix of nonzero determinant fixes o^ι.

### Dependencies

7.1 uses 4.1, 4.2, 4.4 and ContinuousRankLatticesAndFiltrations §10.1. 7.2 uses 3.3, 4.2, 4.4, 7.1 and Mathlib's Smith normal form.

## Layer 8: Group actions on closed systems

### 8.1 Actions

An action of a group Γ on a closed system over R is a family of maps a_g of each Sub(ι), g ∈ Γ, such that on closed subspaces: a_g maps C(ι) into C(ι); a_1 is the identity and a_(gh) = a_g ∘ a_h; a_g preserves rel and fixes o^ι; and a_g commutes with +, with S ↦ tS, with (S, B) ↦ S ∩ t⁻¹B for matrices t over R, with ⊕ and with every scale_t.

Statement: on C(ι), each a_g is an order automorphism with inverse a_(g⁻¹). It commutes with ∩ and fixes 0 and every scale_t(o^ι). It preserves rel(o^ι, ·) and rel(·, o^ι), the lattices L(ι), ind, purity, local rank, saturation, and least and greatest closed bounds.

Route: a_g preserves inclusion because S ⊆ S′ exactly when S + S′ = S′, and a_(g⁻¹) is its inverse. An order automorphism of C(ι) preserves ∩, 0 and all closed bounds. Then a_g(scale_t o^ι) = scale_t(a_g o^ι) = scale_t(o^ι). Lattices are the closed S with rel(o^ι, S) < ∞ (4.3(c)). Purity and lr are defined from ∩, scale and rel, and sat from closed bounds.

*Needs:* 4.1–4.4, 5.4.

**Checks.**

- *Automorphisms of E.* In the system of 6.1, every R-linear automorphism h of E acts by a_h[V] = [hV_ω], with h applied in each of the ι coordinates. It preserves lengths, fixes o^ι, and commutes with R-matrices and with scale.
- *Shifts are not actions.* shift_1 preserves rel and commutes with the operations on lattices, but does not fix o.

(AAC26, SRI/ClosedSubmoduleSystemAction.lean. The source states actions with integer matrices; R-matrices are used here.)

### 8.2 The induced action on X

On L(1), each a_g preserves ∩, ind, the shifts and o. So Γ acts on X by isometries fixing o.

Route: on lattices shift_s = scale_(−s) (C2). So a_g is a map of the shift lattice L(1) to itself that preserves ⊓, val, every shift and the base, and 1.5(b) applies to a_g and to a_(g⁻¹).

*Needs:* 1.5, 3.4, 8.1.

**Checks.**

- In the system of 6.1, a_h acts on X by [y] ↦ [h·y], the filtration with values h(y_a), and d([h·y], [h·y′]) = d([y], [y′]).

(AAC26, SRI/ClosedSubmoduleSystemAction.lean.)

### Examples

The automorphisms of E acting on the finite-length system and on its space X of filtrations.

### Dependencies

8.1 uses 4.1–4.4 and 5.4. 8.2 uses 1.5, 3.4 and 8.1.

## Layer 9: Reduction to a finite-mass system of mass 1

Throughout, T is a closed system over R.

### 9.1 The reduction

There are a finite-mass system M over R of mass 1 (ContinuousRankLatticesAndFiltrations §10.1) and order embeddings e : Sub_M(ι) → Sub_T(ι), for every finite ι, with:

- the image of e is the set of closed S with scale_1(o^ι) ⊆ S ⊆ o^ι;
- rank(X′) = lr(e X′) for X′ ∈ Sub_M(ι);
- e(tX′) = t·e(X′) + scale_1(o^κ) and e(t⁻¹Y) = t⁻¹e(Y) ∩ o^ι for κ × ι matrices t over R;
- e preserves ∩, + and ⊕, e(⊤) = o^ι and e(0) = scale_1(o^ι).

Lean: `IsClosedSystem.exists_reduction`, with M, its module and the maps e existentially quantified, and mass 1 written as rel(W′, 0) = 1 in one coordinate.

Route: take the sub-quotient o/scale_1(o) of T (ContinuousRankLatticesAndFiltrations §12.3), which is a finite-mass system of mass rel(o, scale_1 o) = 1, by (L6) and 4.4(c). Its distinguished subspaces in ι coordinates correspond to the distinguished subspaces of T between scale_1(o)^ι = scale_1(o^ι) (4.4(b)) and o^ι. Keep those that correspond to closed subspaces, and let e send a subspace to its preimage. These form a submodule system: scale_1(o^ι) is closed, and closed subspaces are stable under +, ∩, S ↦ tS + scale_1(o^κ) and S′ ↦ t⁻¹S′ ∩ o^ι by (C1). They form a measured, strict system with the same rel. They are complete by 5.1: for a monotone sequence of closed subspaces between scale_1(o^ι) and o^ι, the closed bound of 5.1 lies between them as well, and trunc_1 is the identity there. rank(X′) = rel(eX′, scale_1 o^ι) = lr(eX′).

*Needs:* 4.1–4.4, 5.1; ContinuousRankLatticesAndFiltrations §§10.1, 10.2, 12.3.

**Checks.**

- *The finite-length system.* For 6.1 with E = K, the closed subspaces between scale_1(o) and o are the subspaces K on (−∞, a] with −1 ≤ a ≤ 0, and the corresponding element of Sub_M(1) has rank a + 1. So Sub_M(1) is the chain [0, 1] with val the identity.
- *Mass 1 in every number of coordinates.* rank(⊤) = lr(o^ι) = card ι, so M has mass 1 and rank(W^ι) = card ι, as in ContinuousRankLatticesAndFiltrations §10.2.

(AAC26, FMS/Lift.lean for the reduction over ℤ, which the source states only for R = ℤ.)

### 9.2 The reduction map

For closed S ⊆ o^ι let ρ(S) be the X′ ∈ Sub_M(ι) with e(X′) = trunc_1(S). Then:

- ρ is increasing and onto Sub_M(ι), rank ρ(S) = lr(S), and ρ(trunc_1 S) = ρ(S);
- ρ commutes with +, with images, with ⊕, and with preimages in the form ρ(trunc_1 S ∩ t⁻¹ trunc_1 B) = ρ(S) ∩ t⁻¹ρ(B);
- ρ(o^ι) = ⊤, and rel_M(ρS, ρS′) = rel(S, S′ + scale_1(o^ι)).

Route: trunc_1(S) is closed and lies between scale_1(o^ι) and o^ι. Images: g·scale_1(o^ι) ⊆ scale_1(o^κ) (4.4(b)), so trunc_1(gS) = g·trunc_1(S) + scale_1(o^κ). Preimages: e(ρS ∩ t⁻¹ρB) = trunc_1(S) ∩ t⁻¹trunc_1(B) ∩ o^ι, and trunc_1(S) ⊆ o^ι. rank ρ(S) = rel(S + scale_1 o^ι, scale_1 o^ι) = rel(S, scale_1 o^ι), and rel(S + C, S′ + C) = rel(S, S′ + C).

*Needs:* 4.4, 9.1; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *Local ranks.* In 6.1 with E = K², ρ of the pure subspace ℓ on (−∞, 0] has rank lr = 1/2, and ρ of ℓ on (−∞, −1/2], which is not pure, has rank lr = 1/4.
- *ρ is not injective.* ρ(S) = ρ(trunc_1 S), and trunc_1(0) = scale_1(o^ι) ≠ 0.

(AAC26, SRI/DepSubalgebraEndDegreeDepData.lean.)

### 9.3 Changes of coefficient ring

Let R = ℤ.

- (a) Under the scalar condition at a prime P, the module o/scale_1(o) of M is killed by P, and M is a finite-mass system over F_P = ℤ/P, with integer matrices acting through ℤ → F_P.
- (b) Under the trivial scalar condition, every nonzero integer acts bijectively on o/scale_1(o), and M is a finite-mass system over ℚ, with integer matrices acting through ℤ → ℚ.

In both cases e, ρ and the statements of 9.1–9.2 are unchanged.

Route:

- (a) P·o = scale_1(o). So the ℤ-submodules of (o/scale_1 o)^ι are the F_P-subspaces, and an F_P-matrix acts as any integer lift.
- (b) q·o = o gives surjectivity. For injectivity, if qx ∈ scale_1(o) with x ∈ o, write qx = qy with y ∈ scale_1(o), using q·scale_1(o) = scale_1(o); then x − y ∈ o ∩ ker q = 0 by 7.1. Distinguished subspaces X′ satisfy qX′ = X′, hence q⁻¹X′ = X′, so they are ℚ-subspaces. A rational matrix (1/q)·t′, with t′ integral, acts as (q·1)⁻¹ ∘ t′ on subspaces, and both steps keep distinguished subspaces distinguished.

*Needs:* 4.2, 7.1, 9.1.

**Checks.**

- *ℚ over ℤ.* For 6.1 with E = ℚ, read over ℤ, the trivial scalar condition holds, and M is the system of 9.1 for E = ℚ over ℚ.
- *Neither condition.* For 6.1 with E = ℤ/4 over ℤ, the module of M is not killed by a prime and 2 is not bijective on it, so neither (a) nor (b) applies.

(AAC26, FMS/Lift.lean, SRI/DepSubalgebraEndDegreeDepData.lean. The source changes coefficients by a lifting lemma, which this route does not need.)

### 9.4 Induced actions

An action of a group Γ on T (8.1) induces an action of Γ on M by rank-preserving morphisms (ContinuousRankLatticesAndFiltrations §12.1), with b_g(ρS) = ρ(a_g S). In the situations of 9.3 this holds over F_P and over ℚ.

Route: a_g fixes scale_1(o^ι) and o^ι and preserves inclusion, so it preserves the image of e; put b_g = e⁻¹ ∘ a_g ∘ e. It commutes with the operations of 9.1 because a_g commutes with images, with S ∩ t⁻¹B and with +, and it preserves rank = lr ∘ e (8.1). Over F_P, matrices act through integer lifts; over ℚ, a rational matrix acts through an integer matrix and a preimage under q·1, both of which commute with b_g. Finally e(b_g ρS) = a_g(trunc_1 S) = trunc_1(a_g S).

*Needs:* 8.1, 9.1–9.3; ContinuousRankLatticesAndFiltrations §§9.3, 12.1.

**Checks.**

- In 6.1 with E = K², an automorphism h of K² acts on M by moving the subspace on (−1, 0]; it sends a rank-1/2 subspace to a rank-1/2 subspace.

(AAC26, SRI/DepSubalgebraEndDegreeDepData.lean, which states the action over F_P; over ℚ it is new here.)

### Examples

For the finite-length system with E = K, M is the system of closed subspaces between K on (−∞, −1] and K on (−∞, 0]. For E = ℚ over ℤ the trivial condition puts M over ℚ.

### Dependencies

9.1 uses 4.1–4.4, 5.1 and ContinuousRankLatticesAndFiltrations §§10.1, 10.2, 12.3. 9.2 uses 4.4 and 9.1. 9.3 uses 4.2, 7.1 and 9.1. 9.4 uses 8.1, 9.1–9.3 and ContinuousRankLatticesAndFiltrations §§9.3, 12.1.

## Layer 10: The closed system around a lattice system

### 10.1 Closed systems containing a given lattice system

Let N be a lattice system over R with chain and tails (3.1). Then there are a closed system T over R and, for every finite ι, an order isomorphism e_ι from L_N(ι) onto L_T(ι) with these properties:

- e_ι preserves relative sizes and maps o^ι to o^ι;
- it commutes with the shifts, with A ↦ tA for matrices t with a right inverse, with (A, B) ↦ A ∩ t⁻¹B, and with ⊕.

Both hypotheses are necessary: they hold in the lattice system of every closed system (4.4(d)), and e transports them.

Lean: `IsLatticeSystem.exists_isClosedSystem`, with the closed system, its module and the maps e_ι existentially quantified, and with e_ι preserving and reflecting inclusion of lattices.

Route, outlined in five steps.

- *Towers.* Put P_q = shift_(−q)(o^ι) for q ∈ ℕ. A tower is a compatible sequence of submodules of the quotients W^ι/P_q; the towers of lattices modulo P_q form the candidate closed subspaces.
- *A measured system.* Measure a tower by the limit of the relative sizes of its levels against P_q (the length of the tower), which satisfies axioms (i)–(iv) of ContinuousRankLatticesAndFiltrations §10.1.
- *Completion.* Complete it to a strict complete measured system (ContinuousRankLatticesAndFiltrations §11.6).
- *The embedding.* Send a lattice A of N to the class of the constant tower (A, A, …), and define scale_t on towers by shifting each level. Chain makes the constant tower compatible with the scaling, and tails makes its truncations converge.
- *Closed subspaces.* Define C(ι) as the limits of decreasing towers of lattices, and check (C1)–(C7).

The two steps that carry the difficulty are the closedness of the image of e under limits, which gives (L4) in T and the surjectivity onto L_T(ι), and the lemma that limits of decreasing towers of lattices are stable under images, preimages and ⊕, which gives (C1).

*Needs:* 3.1–3.3, 4.1, 4.4; ContinuousRankLatticesAndFiltrations §§10.1, 11.6.

**Checks.**

- *A closed system to start with.* For the lattice system of the system of 6.1, the system of 6.1 itself, with e the identity, has the stated properties.
- *Tails is needed.* If tails failed for some lattice A of N, then e(A) would be a lattice of T for which (C7) fails.

(AAC26, TFR/SubEqApp.lean for the statement, TFR/ShiftPreorder.lean, TFR/ComapSubmodule2.lean, TFR/AntitoneLim.lean, TFR/AntitoneConstImC.lean, TFR/Shift2.lean and LSD/ComapSubmodule.lean for the towers. The source states the result over ℤ. Its tower lemmas are over any commutative ring, except those of TFR/AntitoneConstImC.lean, which are stated for ℤ with proofs that use no property of ℤ; no step of the route uses a property of ℤ.)

### Examples

The lattice system of any closed system, such as the finite-length system of Layer 6, recovers a closed system containing it.

### Dependencies

10.1 uses 3.1–3.3, 4.1, 4.4 and ContinuousRankLatticesAndFiltrations §§10.1, 11.6.

## Layer 11: The lattice of a filtration

Throughout, T is a closed system over R and 𝔏 is a continuous rank lattice of total rank 1.

### 11.1 Realisations

A realisation of 𝔏 in T is an increasing map r : 𝔏 → Sub(1) such that every r(S) is pure with lr(r(S)) = val(S). For a map s : ℝ → 𝔏 put F_s = {scale_(−β)(r(s(β))) : β ∈ ℝ}.

Lean: `IsRealisation`.

Statement: r(⊤) = o and r(⊥) = 0.

Route: r(⊤) ⊆ o are both pure with lr(r(⊤)) = 1 = lr(o), and 0 ⊆ r(⊥) are both pure with lr(r(⊥)) = 0 = lr(0); apply 5.3(e).

*Needs:* 4.2, 5.3.

**Checks.**

- *The finite-length realisation.* In the system of 6.1, r(S) = [S on (−∞, 0], 0 after] is a realisation of 𝔏_E (12.5).
- *A realisation that is not exact.* For E = K² and a fixed line ℓ₀, the map sending ⊤ to o, 0 to 0 and every line to [ℓ₀ on (−∞, 0], 0 after] is a realisation of 𝔏_(K²), but r(ℓ₁ + ℓ₂) = o ≠ r(ℓ₁) + r(ℓ₂) for distinct lines.

(AAC26, FH/CmpPure.lean, SRI/ClosedSubPurePureData.lean.)

### 11.2 The lattice of a decreasing family

Let s : ℝ → 𝔏 be decreasing with β ↦ val(s(β)) − 1_(β<0) integrable.

- (a) F_s has exactly one least closed upper bound n(s). It is a lattice, with ind n(s) = ∫ (val(s(β)) − 1_(β<0)) dβ.
- (b) For an L² filtration y of 𝔏, the function β ↦ val(y_β) − 1_(β<0) is integrable and its integral is m(y). So n(y) exists, with ind n(y) = m(y).
- (c) If s takes the value ⊤, then n(s) is the least upper bound of F_s among all one-coordinate distinguished subspaces.

Lean: `IsFiltrationLattice` for "n is the least closed upper bound of F_s", and `IsClosedSystem.exists_isFiltrationLattice` for (b), with m(y) the first moment of the joint rank measure of y with itself.

Route:

- *Finite steps.* Let s take the value S_i on (β_(i−1), β_i] for i = 1, …, p, with β₀ = −∞ and S₁ = ⊤, and the value ⊥ after β_p. Then n(s) is the finite sum G = Σ_i scale_(−β_i)(r(S_i)), a lattice, whose first term is scale_(−β₁)(o) = shift_(β₁)(o), of log index β₁ (11.1, 3.2(b)). Let G_i be the sum of the first i terms. Adding one step at a time, purity gives G_(i−1) ∩ scale_(−β_i) r(S_i) = scale_(−β_(i−1)) r(S_i) for i ≥ 2, so ind rises by rel(scale_(−β_i) r(S_i), scale_(−β_(i−1)) r(S_i)) = (β_i − β_(i−1))·val(S_i) (5.3(b)). Summing gives β₁ + Σ_(i≥2) (β_i − β_(i−1))·val(S_i), which is the integral.
- *Bounded families.* Let s be ⊤ below a and ⊥ above c. Every upper bound of F_s contains shift_a(o), and its meet with shift_c(o) is again an upper bound. The distinguished subspaces between shift_a(o) and shift_c(o) form the one-coordinate lattice of the sub-quotient shift_c(o)/shift_a(o), a complete lattice (ContinuousRankLatticesAndFiltrations §§12.3, 10.3, 1.3(d)); a closed subspace between two lattices is a lattice (4.3(c)). On a grid of mesh δ, the step families s⁻ ≤ s ≤ s⁺ with the values of s at the right and left ends of each grid interval have n(s⁻) and n(s⁺) squeezing both the least upper bound of F_s and its least closed upper bound, with ind n(s⁺) − ind n(s⁻) ≤ δ. So the two bounds coincide, which gives (a) and (c) for such s.
- *Two monotone limits.* Cut s to ⊥ above c and let c → ∞: the bounds increase with log index bounded by integrability, and 3.2(b) gives their limit. Then cut s to ⊤ below a and let a → −∞: the bounds decrease, and their limit M is a closed upper bound of F_s. For a closed upper bound U of F_s, U + shift_a(o) bounds the family cut at a, so M ⊆ trunc_n(U) for every n and M ⊆ U (4.3(b)).
- (b) The rank measure of y has a finite second moment (ContinuousRankLatticesAndFiltrations §§3.1, 5.1(c)), hence a finite first moment, and ∫ (val(y_β) − 1_(β<0)) dβ = ∫ a dμ_y by the layer-cake formula.

*Needs:* 3.2, 4.3, 4.4, 5.3, 11.1; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 4.3, 5.1, 10.3, 12.3; Mathlib `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`.

**Checks.**

- *Constants.* n(const_c) = shift_c(o), with ind c = m(const_c).
- *One step.* For the realisation of 6.1 with E = K² and y = 1_ℓ, n(y) is K² on (−∞, 0], ℓ on (0, 1] and 0 after, with ind 1/2 = m(1_ℓ).
- *Integrability is needed.* For s ≡ ⊤, the set F_s contains every shift_β(o), which has no closed upper bound, and ∫ (1 − 1_(β<0)) dβ diverges.

(AAC26, FH/CmpPure.lean, SRI/ExistsIsLUB.lean, SRI/InfMemTerm.lean, SRI/SubmoduleSystemIdentity.lean; ArakelovDegreeBounds/BoundedStepFiltrations/OfApply.lean for families with the values ⊤ and ⊥, which the source assumes.)

### 11.3 Monotonicity, translation and joins

Let s, s′ be as in 11.2.

- (a) s ≤ s′ pointwise implies n(s) ⊆ n(s′).
- (b) n(s(· − c)) = scale_(−c)(n(s)) = shift_c(n(s)).
- (c) If s(β) and s′(β) are comparable for every β, then n(s ⊔ s′) = n(s) + n(s′).

Route: (a) r is increasing. (b) F_(s(·−c)) = scale_(−c)(F_s), and scale_(−c) is an order automorphism of C(1). (c) Each scale_(−β) r((s ⊔ s′)(β)) is one of scale_(−β) r(s(β)) and scale_(−β) r(s′(β)), so the lattice n(s) + n(s′) is a closed upper bound of F_(s⊔s′); (a) gives the other inclusion.

*Needs:* 4.4, 11.1, 11.2.

**Checks.**

- *Comparability is needed in (c).* For the non-exact realisation of 11.1, Checks, n(1_(ℓ₁)) = n(1_(ℓ₂)) is K² on (−∞, 0], ℓ₀ on (0, 1], 0 after. Then n(1_(ℓ₁) ⊔ 1_(ℓ₂)) = n(const_1) = shift_1(o) is not n(1_(ℓ₁)) + n(1_(ℓ₂)).
- n(const_c ⊔ const_e) = shift_(max(c, e))(o).

(AAC26, FH/CmpPure.lean, SRI/DirectSumSubmodules.lean, SRI/AlgebraMapIff.lean. The source assumes that both families take the value ⊤ in (c); the route above does not use it.)

### 11.4 Comparison with filtrations, and the map Λ

Let y, y′ be L² filtrations of 𝔏, and put F = n(y), G = n(y′).

- (a) F, G ∈ X, and rel(F, shift_u G) ≤ I(y, y′, u) for every real u. Hence d(F, G) ≤ d(y, y′) and d(F, o) = ‖y‖.
- (b) If r(y_a ⊔ y′_b) = r(y_a) + r(y′_b) for all a, b, for instance when all values of y and y′ are comparable, then both inequalities of (a) are equalities, and n(y ⊔ y′) = F + G.
- (c) There is exactly one continuous Λ from the L² filtrations of 𝔏 to X with Λ(y) = n(y) for finite-step y, and Λ(y) = n(y) for every L² filtration y. Λ is 1-Lipschitz, Λ(const_0) = o, Λ(shift_c y) = shift_c Λ(y), ind Λ(y) = m(y) and d(Λ(y), o) = ‖y‖.

Lean: `IsClosedSystem.latticeDist_le_filtrationDist`, for (a), with ‖y‖ written as the distance of y to `constFiltration` at 0 under `filtrationDist`.

Route:

- (a) By 11.3, n(β ↦ y_β ⊓ y′_(β−u)) ⊆ F ∩ shift_u(G). So rel(F, shift_u G) = ind F − ind(F ∩ shift_u G) ≤ ∫ (val(y_β) − val(y_β ⊓ y′_(β−u))) dβ = I(y, y′, u), by 11.2(a) and 3.2(a). With y′ = const_0, for which G = o, this bounds both integrands of F, so F ∈ X (with chain, 4.4(d)), and integrating gives d(F, G) ≤ d(y, y′). For y′ = const_0 the hypothesis of (b) holds, since r(⊤) = o contains every r(y_a).
- (b) Under the hypothesis, n(β ↦ y_β ⊔ y′_(β−u)) = F + shift_u(G), as in 11.3(c). Modularity of ind then gives rel(F, shift_u G) = ind(F + shift_u G) − ind(shift_u G) = I(y, y′, u).
- (c) n is 1-Lipschitz by (a), and the finite-step filtrations are dense (ContinuousRankLatticesAndFiltrations §6.4(a)), so Λ = n is the unique continuous extension. The remaining identities are 11.2(b), 11.3(b) and (a).

*Needs:* 3.2, 3.4, 4.4, 11.1–11.3; ContinuousRankLatticesAndFiltrations §§3.2, 4.3, 5.1, 6.4.

**Checks.**

- *Equality for the finite-length realisation.* For the realisation of 6.1 with E = K², d(n(1_(ℓ₁)), n(1_(ℓ₂))) = 1 = d(1_(ℓ₁), 1_(ℓ₂)).
- *Strict inequality without exactness.* For the non-exact realisation of 11.1, Checks, n(1_(ℓ₁)) = n(1_(ℓ₂)), so d(n(1_(ℓ₁)), n(1_(ℓ₂))) = 0 < 1 = d(1_(ℓ₁), 1_(ℓ₂)).
- d(Λ(const_c), o) = abs(c) = ‖const_c‖.

(AAC26, FH/CmpPure.lean, SRI/DirectSumSubmodules.lean; projects/14-l-function-zeros/src/P/RationalPointApproximation/StepIntegrals/DistIdentity.lean for the exact case. The source shows Λ(y) = n(y) only for filtrations taking the values ⊤ and ⊥; the route above has no such restriction.)

### Examples

The realisation of 𝔏_E in the finite-length system, where n(y) = [y] and Λ is an isometry; the non-exact realisation of 𝔏_(K²) through a fixed line, where Λ collapses all one-step filtrations at lines.

### Dependencies

11.1 uses 4.2 and 5.3. 11.2 uses 3.2, 4.3, 4.4, 5.3, 11.1 and ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 4.3, 5.1, 10.3, 12.3. 11.3 uses 4.4, 11.1 and 11.2. 11.4 uses 3.2, 3.4, 4.4, 11.1–11.3 and ContinuousRankLatticesAndFiltrations §§3.2, 4.3, 5.1, 6.4.

## Layer 12: Places, the point ev(y) and the pairing b

### 12.1 Squared Busemann limits of constant-speed rays

Let X be a pseudometric space, c ≥ 0, and γ : [0, ∞) → X a ray of speed c: d(γ(s), γ(t)) = c·abs(s − t). For n ∈ X and t > 0 put f_t(n) = (d(γ(0), γ(t))² − d(n, γ(t))²)/(2t).

- (a) f_t(n) converges as t → ∞; call the limit b_γ(n). If c > 0, then b_γ = c·busemann(ρ) for the isometric ray ρ(t) = γ(t/c), with Tau Ceti `TauCeti.busemann`; if c = 0, then b_γ = 0.
- (b) b_γ(γ(0)) = 0 and b_γ is c-Lipschitz. If X is CAT(0), b_γ is geodesically concave.
- (c) If X is CAT(0), then d(n, γ(1))² ≤ d(n, γ(0))² + c² − 2·b_γ(n) for every n.
- (d) For λ ≥ 0, the ray t ↦ γ(λt) of speed λc has squared Busemann limit λ·b_γ.

Lean: `exists_tendsto_sqBusemann`, for (a)–(c).

Route:

- (a) For c > 0, f_t(n) = (ct − d(n, γ t))·(ct + d(n, γ t))/(2t). The first factor is the approximant of the Busemann function of ρ at time ct, which converges to busemann(ρ)(n) (`TauCeti.tendsto_busemannApprox`), and the second divided by 2t tends to c, since d(n, γ t)/t → c. For c = 0, d(n, γ(t)) = d(n, γ(0)), so f_t(n) = −d(n, γ(0))²/(2t) → 0. No curvature is used here.
- (b) busemann(ρ)(ρ(0)) = 0 and `TauCeti.lipschitzWith_busemann`, in any pseudometric space. If X is CAT(0), each f_t is concave along geodesic segments, since z ↦ d(z, γ(t))² is convex along them (`TauCeti.convexAlongGeodesics_dist_sq`), and a pointwise limit of concave functions is concave.
- (c) Let X be CAT(0). For t ≥ 1, σ(s) = γ(st) is a geodesic segment from γ(0) to γ(t). `TauCeti.IsGeodesicSegment.dist_sq_le` at s = 1/t gives d(n, γ(1))² ≤ (1 − 1/t)·d(n, γ(0))² + c² − 2f_t(n), and t → ∞ gives (c).
- (d) Substitute in f_t.

*Needs:* Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.convexAlongGeodesics_dist_sq`, `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`.

**Checks.**

- *The real line.* For X = ℝ and γ(t) = ct with c > 0, f_t(n) = (c²t² − (ct − n)²)/(2t) = cn − n²/(2t) → cn, and (c) reads (n − c)² ≤ n² + c² − 2cn, an equality.
- *Affine in the plane, not in a tree.* In ℝ² with γ(t) = (t, 0), f_t(x, y) = x − (x² + y²)/(2t) → x. In the tripod of three half-lines glued at a point O, a CAT(0) space, with γ the unit-speed ray along the first leg from O, b_γ is the distance to O on the first leg and minus the distance to O on the other two. Along the geodesic between points of the second and third legs it is concave with a kink at O.
- *Not CAT(0).* In ℝ² with the max norm, which is not uniquely geodesic and so not CAT(0), let γ(t) = (t, 0), of speed 1. For t > abs(x) + abs(y), d((x, y), γ(t)) = t − x, so f_t(x, y) = x − x²/(2t) → x: (a), (d) and the first sentence of (b) hold, with b_γ(x, y) = x. The conclusions that assume CAT(0) fail. Along the geodesic segment s ↦ (−min(s, 1 − s), s) from (0, 0) to (0, 1), b_γ takes the values 0, −1/2, 0 at s = 0, 1/2, 1, so it is not concave. Inequality (c) fails at n = (1, 1): d(n, γ(1)) = d(n, γ(0)) = 1, and 1 ≤ 1 + 1 − 2 is false.

(AAC26, CG/HstTendstoCoeAtTop.lean, and CG/LeOfTendstoOfTendstoConstMul.lean for the concavity, both for a complete CAT(0) space. The statement in a pseudometric space without completeness, the comparison with `TauCeti.busemann` and the route through the Tau Ceti Busemann approximants are this roadmap's.)

### 12.2 Places and the point ev(y)

Let 𝔏 be a continuous rank lattice of total rank 1. A place for 𝔏 consists of a closed system T over R, a realisation r of 𝔏 in T (11.1), a closed, geodesically convex, nonempty B ⊆ X (CATZeroSpaces §3.1), and a continuous Λ from the L² filtrations of 𝔏 into B such that, for every finite-step y, Λ(y) is the least upper bound of {scale_(−β)(r(y_β)) : β ∈ ℝ} among all one-coordinate distinguished subspaces. Put ev(y) = Λ(y°), with y° the centred filtration.

- (a) Λ is the map of 11.4(c). Every closed system with a realisation is a place with B = X.
- (b) Λ is 1-Lipschitz, ind Λ(y) = m(y), Λ(shift_c y) = shift_c Λ(y) and d(Λ(y), o) = ‖y‖. Moreover ev(y) = scale_(m(y))(Λ(y)), Λ(const_0) = ev(const_0) = o, ev(y) ∈ B, ind ev(y) = 0 and d(ev(y), o) = ‖y°‖.
- (c) {n ∈ B : ind n = 0} is closed, geodesically convex and nonempty.
- (d) d(ev(ξ·y), ev(ξ′·y)) = abs(ξ − ξ′)·‖y°‖ for ξ, ξ′ ≥ 0, and d(ev y, ev y′) ≤ d(y°, y′°).

Route:

- (a) By 11.2(c), Λ(y) = n(y) for finite-step y, which take the value ⊤; continuity and 11.4(c) give Λ = n. With B = X the conditions hold by 11.4.
- (b) 11.4(c), with ev(y) = Λ(shift_(−m(y)) y) = shift_(−m(y)) Λ(y) and m(y°) = 0 (ContinuousRankLatticesAndFiltrations §7.2(d)).
- (c) The level set of ind is closed and convex in X (2.3(b)), and o ∈ B.
- (d) (ξ·y)° = ξ·y°, because m(ξ·y) = ξ·m(y) and dilations commute with shifts up to scaling (ContinuousRankLatticesAndFiltrations §§3.3, 4.4). The upper bound is d(ξ·y°, ξ′·y°) = abs(ξ − ξ′)·‖y°‖ (ContinuousRankLatticesAndFiltrations §§4.4, 5.1(b)) with Λ 1-Lipschitz. The lower bound is abs(d(ev(ξ y), o) − d(ev(ξ′ y), o)) = abs(ξ − ξ′)·‖y°‖.

*Needs:* 2.3, 3.4, 11.2, 11.4; CATZeroSpaces §3.1; ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.2.

**Checks.**

- *Constants.* ev(const_c) = o for every c, since const_c° = const_0.
- *One step.* For the place of 12.5 with E = K², ev(1_ℓ) is K² on (−∞, −1/2], ℓ on (−1/2, 1/2] and 0 after, at distance ‖1_ℓ°‖ = 1/2 from o.

(AAC26, SRI/GeometryPlace.lean, CG/IsClosedConvexNonempty.lean.)

### 12.3 The pairing b

For a place and an L² filtration y, the curve ξ ↦ ev(ξ·y), ξ ≥ 0, is a ray of speed ‖y°‖ in X starting at o (12.2(d)). Let b_y be its squared Busemann limit (12.1).

- (a) b_y(n) exists for every n ∈ X, b_y(o) = 0, and b_(shift_c(ξ·y)) = ξ·b_y for ξ ≥ 0 and real c.
- (b) b_y is geodesically concave and ‖y°‖-Lipschitz.
- (c) abs((b_y(n) − b_(y′)(n)) − (b_y(n′) − b_(y′)(n′))) ≤ d(y°, y′°)·d(n, n′) for all n, n′ ∈ X.
- (d) M(y°, z°) ≤ b_y(ev z) for every L² filtration z.
- (e) d(n, ev y)² ≤ d(n, o)² + ‖y°‖² − 2·b_y(n) for every n ∈ X.

Lean: `IsClosedSystem.integral_centred_mul_le_sqBusemann`, for the speed of the ray (12.2(d)), for (a) without the scaling identity, and for (b) and (d), with a metric on X whose distance is d. It takes the place with B = X, which loses nothing: Λ is the map n of 11.4 for every place (12.2(a)), so ev and b_y do not depend on B.

Route:

- (a), (b), (e) 12.1 with γ(0) = o and γ(1) = ev(y). For shift_c(ξ·y) the centred filtration is ξ·y°, so its ray is ξ′ ↦ γ(ξξ′), and 12.1(d) applies.
- (c) For the rays γ, γ′ of y and y′, both starting at o, the combination of the four values of f_t is [d(n′, γ t)² + d(n, γ′ t)² − d(n, γ t)² − d(n′, γ′ t)²]/(2t). Reshetnyak's inequality (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) bounds it by d(n, n′)·d(γ t, γ′ t)/t ≤ d(n, n′)·d(y°, y′°), by 12.2(d) at the parameter t. Exchange n and n′, and let t → ∞.
- (d) d(o, ev(t·y))² = t²‖y°‖², and d(ev z, ev(t·y))² ≤ d(z°, t·y°)² = ‖z°‖² + t²‖y°‖² − 2t·M(z°, y°) (ContinuousRankLatticesAndFiltrations §§4.3(b), 4.4, 5.1(c)). So f_t(ev z) ≥ M(y°, z°) − ‖z°‖²/(2t).

*Needs:* 12.1, 12.2; Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`; ContinuousRankLatticesAndFiltrations §§4.3, 4.4, 5.1.

**Checks.**

- *The point of y itself.* (d) with z = y and (e) with n = ev(y) give ‖y°‖² ≤ b_y(ev y) ≤ ‖y°‖², so b_y(ev y) = ‖y°‖²; for y = 1_ℓ in 𝔏_(K²) this is 1/4.
- *Two lines.* For the place of 12.5 with E = K², y = 1_ℓ and z = 1_(ℓ′) with ℓ′ ≠ ℓ, equality holds in (d) because Λ is an isometry there, and b_y(ev z) = M(y°, z°) = −1/4.
- *Constants.* b_(const_c) = 0, the ray of const_c being constant at o.

(AAC26, SRI/GeometryPlace.lean. The source has (c) and (e) for points of log index 0; the routes above need no restriction.)

### 12.4 Equivariance

Let g be an isometry of X and σ a continuous self-map of the L² filtrations of 𝔏 with σ(ξ·y) = ξ·σ(y) for ξ ≥ 0, σ(y°) = σ(y)°, and Λ(σ(y)) = g(Λ(y)) for finite-step y. Then ev(σ(y)) = g(ev y) and b_(σ(y))(g(n)) = b_y(n) for every y and every n ∈ X.

Route: Λ ∘ σ and g ∘ Λ are continuous and agree on the dense finite-step filtrations (ContinuousRankLatticesAndFiltrations §6.4(a)). So ev(σ y) = Λ(σ(y°)) = g(ev y), the ray of σ(y) is g applied to the ray of y, and f_t is invariant under the isometry g.

*Needs:* 12.2, 12.3; ContinuousRankLatticesAndFiltrations §6.4.

**Checks.**

- *Automorphisms of E.* For the place of 12.5 and an automorphism h of E, g = a_h on X (8.2) and σ(y) = h·y satisfy the hypotheses, so b_(h·y)(a_h n) = b_y(n).
- *Λ-equivariance alone is not enough.* σ = shift_c and g = shift_c with c ≠ 0 satisfy Λ(σ(y)) = g(Λ(y)) (11.4(c)), but satisfy neither σ(y°) = σ(y)° nor the dilation law. The conclusion fails: ev(shift_c y) = ev(y) has log index 0, while g(ev y) = shift_c(ev y) has log index c.

(AAC26, SRI/GeometryPlace.lean.)

### 12.5 The place of real filtrations

In the system of 6.1, r(S) = [S on (−∞, 0], 0 after] is a realisation of 𝔏_E, and (T, r, X, Λ) is a place with Λ(y) = [y], a bijective isometry onto X.

Lean: `isRealisation_unitStep_and_unitBracket`, with `unitStep` for r (see 6.2).

Route: r(S) is pure with lr = len(S)/len E = val(S) (6.1(c)), and r is increasing. The least closed upper bound of the scale_(−β) r(y_β) = [y_β on (−∞, β]] is [ω ↦ y_ω], since y is decreasing, so Λ(y) = n(y) = [y], and 6.2 gives the rest.

*Needs:* 6.1, 6.2, 11.4, 12.2.

**Checks.**

- *E = K.* Λ(const_c) = shift_c(o), and X is a line.
- *Exactness holds here.* r(S + S′) = r(S) + r(S′), so 11.4(b) applies and Λ is an isometry, unlike for the realisation of 11.1, Checks.

(No source.)

### Examples

The place of real filtrations of K², where ev(1_ℓ) is a centred one-step filtration, b_(1_ℓ)(ev 1_ℓ) = 1/4 and b_(1_ℓ)(ev 1_(ℓ′)) = −1/4; squared Busemann limits on ℝ and ℝ².

### Dependencies

12.1 uses Tau Ceti CAT(0) spaces, geodesic segments and Busemann functions. 12.2 uses 2.3, 3.4, 11.2, 11.4, CATZeroSpaces §3.1 and ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.2. 12.3 uses 12.1, 12.2, Reshetnyak's inequality from Tau Ceti and ContinuousRankLatticesAndFiltrations §§4.3, 4.4, 5.1. 12.4 uses 12.2, 12.3 and ContinuousRankLatticesAndFiltrations §6.4. 12.5 uses 6.1, 6.2, 11.4 and 12.2.

## Layer 13: Local heights of pure subspaces

Throughout, T is a closed system over R, S is pure in ι coordinates and n ∈ L(1). For φ ≥ 0 write B_φ(S, n) = rel(n^ι ∩ scale_(−φ) S, S) − rel(S, n^ι ∩ scale_(−φ) S), the bracket.

### 13.1 The bracket and the local height

- (a) B_φ(S, n) = ind(n^ι) − ind(n^ι + scale_(−φ) S) + φ·lr(S) = φ·lr(S) − rel(scale_(−φ) S, n^ι). It is increasing in φ and bounded above, so the local height h(S, n) = lim_(φ→∞) B_φ(S, n) exists.
- (b) If n ⊆ scale_(−φ)(o), then B_φ(S, n) = h(S, n).
- (c) Every distinguished X′ ⊆ n^ι ∩ scale_(−φ) S with rel(S, X′) < ∞ satisfies rel(X′, S) − rel(S, X′) ≤ h(S, n).

Route:

- (a) Put A = n^ι and P = scale_(−φ)(S) ⊇ S; A + P is a lattice by 4.3(c). Axiom (iii) along A ∩ S ⊆ A ∩ P ⊆ P and along A ∩ S ⊆ S ⊆ P, with rel(P, S) = φ·lr(S) (5.3(b), 4.4(c)), gives B_φ = rel(P, S) − rel(P, A ∩ P) = φ·lr(S) − rel(P, A), and rel(P, A) = rel(A + P, A) = ind(A + P) − ind(A). For φ′ ≥ φ, rel(scale_(−φ′) S, A) ≤ (φ′ − φ)·lr(S) + rel(scale_(−φ) S, A), so B is increasing. For the bound, purity gives A ∩ o^ι ∩ P ⊆ o^ι ∩ scale_(−φ)(S) = S, so B_φ ≤ rel(A ∩ P, S) ≤ rel(A ∩ P, o^ι) ≤ rel(n^ι, o^ι) = card ι·rel(n, o).
- (b) For φ′ ≥ φ, purity gives A ∩ scale_(−φ′)(S) = A ∩ scale_(−φ)(S), so the bracket is constant from φ on.
- (c) X′ ⊆ n^ι ∩ scale_(−φ) S increases the first term and decreases the second of the bracket at φ.

*Needs:* 3.2, 3.3, 4.3, 4.4, 5.3.

**Checks.**

- *A computed value.* In 6.1 with E = K², S = r(ℓ) and n = [z] for z equal to K² on (−∞, −1/2], a line ℓ′ on (−1/2, 1/2] and 0 after: n ⊆ scale_(−1/2)(o), and B_(1/2) = 1/4 − rel([ℓ on (−∞, 1/2]], n), which is 1/4 − 0 = 1/4 if ℓ′ = ℓ and 1/4 − 1/2 = −1/4 if ℓ′ ≠ ℓ.
- *The unit lattice.* h(S, o) = B_0(S, o) = 0, since S ⊆ o^ι.

(AAC26, FH/BoundedDegree.lean.)

### 13.2 Normalisations

- (a) h(S, o) = 0, h(0, n) = 0 and h(o^ι, n) = card ι·ind(n).
- (b) h(S, scale_(−ϑ) n) = h(S, n) + ϑ·lr(S) for real ϑ.
- (c) h(S ⊕ S′, n) = h(S, n) + h(S′, n) for S′ pure in κ coordinates.
- (d) h(S, n) − h(S, n′) ≤ card ι·rel(n, n′).
- (e) If S ⊆ S′ are pure and scale_φ(o) ⊆ n ⊆ scale_(−φ)(o), then abs(h(S′, n) − h(S, n)) ≤ φ·(lr S′ − lr S).

Route:

- (a) The first two are brackets at φ = 0. For o^ι, the bracket is ind(n^ι) − rel(n^ι, shift_φ o^ι), and tails (4.4(d)) and 3.3(b) give the limit card ι·ind(n).
- (b) n′^ι ∩ scale_(−φ) S = scale_(−ϑ)(n^ι ∩ scale_(ϑ−φ) S), and the differences rel(X, Y) − rel(Y, X) add along X, S, scale_ϑ(S) when finite, as in 3.2(a). So B_φ(S, n′) = B_(φ−ϑ)(S, n) + ϑ·lr(S).
- (c) Intersections and relative sizes split over ⊕ (3.3(a)).
- (d) By 13.1(a), B_φ(S, n) − B_φ(S, n′) = rel(P, n′^ι) − rel(P, n^ι) ≤ rel(n^ι, n′^ι) = card ι·rel(n, n′).
- (e) By 13.1(b), h(S′, n) − h(S, n) = φ·(lr S′ − lr S) − rel(P′, P + n^ι) with P = scale_(−φ) S and P′ = scale_(−φ) S′. Since scale_φ(o^ι) ⊆ n^ι, P + n^ι contains scale_(−φ)(trunc_(2φ) S), and the splitting of 5.2 bounds rel(P′, P + n^ι) by rel(S′, trunc_(2φ) S) = 2φ·(lr S′ − lr S).

*Needs:* 3.2, 3.3, 4.4, 5.2, 5.3, 13.1.

**Checks.**

- *The unit lattice in one coordinate.* h(o, n) = ind(n); for n = shift_c(o), (b) with S = o gives h(o, shift_c o) = c.
- *Pure subspaces of the finite-length system.* For S = r(ℓ) in 6.1 with E = K², h(S, o) = 0 and h(S, shift_c o) = c·lr(S) = c/2.
- *The constant in (e).* For S = 0, S′ = o and n = scale_(−φ)(o), h(o, n) − h(0, n) = φ = φ·(lr o − lr 0), so (e) is sharp.

(AAC26, FH/BoundedDegree.lean.)

### 13.3 Inequalities for sums, maps and sections

- (a) Let S, S′, S″ be pure in ι coordinates with S + S′ ⊆ S″ and rel(S″, S + S′) < ∞. Then h(S, n) + h(S′, n) − rel(S″, S + S′) ≤ h(S″, n) + h(S ∩ S′, n).
- (b) Let t be a κ × ι matrix over R and S′ pure in κ coordinates, with tS ⊆ S′ and rel(S′, tS) < ∞. Then S ∩ ker t is pure (5.3(c), (d), with the pure subspace 0 in κ coordinates), and h(S, n) ≤ h(S ∩ ker t, n) + h(S′, n) + rel(S′, tS).
- (c) If st = 1 for a matrix s, then tS is pure, lr(tS) = lr(S) and h(tS, n) = h(S, n).

Route:

- (a) Outlined. With Y = n^ι ∩ scale_(−φ) S and Y′ the same for S′, the subspace X′ = Y + Y′ lies in n^ι ∩ scale_(−φ) S″, and Y ∩ Y′ is the corresponding subspace for S ∩ S′. The modular law for the differences rel(X, Z) − rel(Z, X) gives rel(X′, S″) − rel(S″, X′) = B_φ(S, n) + B_φ(S′, n) − B_φ(S ∩ S′, n) − rel(S″, S + S′). Then 13.1(c) bounds the left side by h(S″, n), and 13.1(a) bounds B_φ(S ∩ S′, n) by h(S ∩ S′, n). The difficulty is the bookkeeping that keeps every relative size in these identities finite, so that the differences may be formed.
- (b) Outlined, in the same way: rank–nullity (3.3(a)) for the differences splits B_φ(S, n) into a term for tY ⊆ n^κ ∩ scale_(−φ) S′, bounded by h(S′, n) + rel(S′, tS) through 13.1(c), and the bracket of S ∩ ker t, bounded by h(S ∩ ker t, n). The difficulty is the same.
- (c) For x = ty with x ∈ scale_u(o^κ), y = sx ∈ scale_u(o^ι), so tS ∩ scale_u(o^κ) = t(S ∩ scale_u o^ι) = scale_u(tS), and likewise n^κ ∩ scale_(−φ)(tS) = t(n^ι ∩ scale_(−φ) S). Since t has a left inverse, rel(tX, tY) = rel(X, Y). So the brackets agree.

*Needs:* 3.3, 4.4, 5.3, 13.1.

**Checks.**

- *Three lines.* In 6.1 with E = K², take distinct lines ℓ₁, ℓ₂, S = r(ℓ₁), S′ = r(ℓ₂), S″ = o, and n = ev(1_(ℓ′)) for the place of 12.5, of log index 0. Then S + S′ = o and S ∩ S′ = 0, so rel(S″, S + S′) = 0. By 13.1, Checks, the left side of (a) is 1/4 − 1/4 = 0 if ℓ′ is ℓ₁ or ℓ₂, and −1/4 − 1/4 = −1/2 otherwise; the right side is h(o, n) + h(0, n) = ind(n) = 0. A bracket of the opposite sign would give 1/2 on the left, and (a) would fail.
- *(b) for a projection.* For S = o² in two coordinates and t the first coordinate projection, S ∩ ker t = 0 ⊕ o and tS = o, and (b) reads 2·ind(n) ≤ ind(n) + ind(n), by 13.2(a).
- *(c) for the diagonal.* For t = (1, 1)ᵀ from one coordinate to two, with s = (1, 0), t·o is the diagonal copy of o in o², pure with lr 1, and h(t·o, shift_c o) = h(o, shift_c o) = c, while h(o², shift_c o) = 2c (13.2(a)). A height that counted the coordinates of the target would give 2c for t·o.

(AAC26, FH/BoundedDegree.lean, which states (b) and (c) for integer matrices; the routes above use matrices over R and no property of ℤ. In (c) the source has h(tS, n) = h(S, n); the purity of tS and lr(tS) = lr(S) are this roadmap's, by the route above.)

### 13.4 Squeezed lattices and approximation

- (a) A lattice n with scale_φ(o) ⊆ n ⊆ scale_(−φ)(o) for some φ ≥ 0 (a squeezed lattice) is a point of X.
- (b) For x ∈ X, the squeezed lattices x_k = (x ∩ scale_(−k) o) + scale_k(o), k ∈ ℕ, converge to x in X and in relative size.
- (c) rel(x, x′) ≤ d(x, x′) for x, x′ ∈ X.
- (d) For x, x′ squeezed with the same φ, d(x, x′)² ≤ 2φ·(rel(x, x′) + rel(x′, x)), with equality for x = scale_φ(o) and x′ = scale_(−φ)(o).

Route:

- (a) Chain holds (4.4(d)), and both integrands of 1.2 vanish for r ≥ φ.
- (b) x_k is squeezed by k. rel(x, x_k) ≤ rel(x, shift_k o) and rel(x_k, x) ≤ rel(shift_(−k) o, x), which tend to 0 by tails. For the distance, ρ_(x_k, x)(r) ≤ ρ_(o, x)(r + k) and ρ_(x, x_k)(r) ≤ ρ_(x, o)(r + k), and the tails of the integrals defining d(x, o) tend to 0.
- (c) rel(x, x′) = ρ_(x, x′)(0) = ∫ max(a, 0) dμ_(x, x′) ≤ d(x, x′), by the Cauchy–Schwarz inequality for a measure of mass 1 (1.3, 1.4(a)).
- (d) x ⊆ shift_φ(o) ⊆ shift_(2φ)(x′) and symmetrically, so 1.4(e) applies with δ = 2φ. For the two given points, d² = 4φ² and rel(x′, x) = 2φ, rel(x, x′) = 0.

*Needs:* 1.2–1.4, 3.4, 4.4.

**Checks.**

- *Sharpness of (d).* 4φ² = 2φ·2φ for x = scale_φ(o), x′ = scale_(−φ)(o).
- *Equality in (c).* For x = shift_c(o) and x′ = o with c ≥ 0, rel(x, x′) = c = d(x, x′).
- *The constant of the source.* The source has 4φ in place of 2φ in (d); that bound holds but is not sharp.

(AAC26, FH/BoundedDegree.lean.)

### 13.5 Local heights compute the pairing

For a place, a finite-step L² filtration y and n ∈ X with ind n = 0, b_y(n) = ∫ h(r(y_β), n) dβ. The integrand vanishes outside a bounded interval.

The integrand vanishes where y_β = ⊤ or ⊥, since h(o, n) = ind n = 0 and h(0, n) = 0 (13.2(a)). It is bounded: abs(h(S, n)) ≤ card ι·max(rel(n, o), rel(o, n)) for S pure in ι coordinates by 13.2(a), (d), and here S = r(y_β) has one coordinate.

Route, outlined in five steps.

- *A layer formula.* For F, H ∈ X with ind H = 0 and ξ > 0, (d(o, F)² − d(H, F)²)/(2ξ) = ∫ (ind(H ∩ shift_(ξa) F) − ind(o ∩ shift_(ξa) F)) da. Indeed ind(H ∩ shift_u F) − ind(o ∩ shift_u F) = ρ_(o, F)(u) − ρ_(H, F)(u), and the reflection 1.2(c) turns the integral over u < 0 into ∫_0^∞ (ρ_(F, o) − ρ_(F, H)).
- *The local identity.* If n is squeezed by φ and G is a lattice with scale_(−φ)(S) ⊆ G ⊆ scale_(−M)(S) + scale_φ(o) for some M ≥ φ, then ind(n ∩ G) − ind(o ∩ G) = h(S, n). This step carries the difficulty; it compares both sides with brackets through purity and 13.1(b).
- *Levels.* Apply the layer formula to F = ev(ξ·y) = n(ξ·y°) and H = n. Then shift_(ξa)(F) = n(β ↦ y°_(β/ξ−a)). At levels a such that y° is constant on the interval of length 2φ/ξ around −a, this lattice satisfies the hypothesis of the local identity for S = r(y°_(−a)), so the integrand there is h(r(y°_(−a)), n).
- *Integrability.* The remaining levels form a set of measure at most a constant times φ/ξ, on which the integrand is bounded; and ∫ h(r(y°_(−a)), n) da = ∫ h(r(y_β), n) dβ by the substitution β = m(y) − a.
- *The limit.* Let ξ → ∞ (12.1(a)), first for squeezed n, then for all n ∈ X by 13.4(b), shifting the approximants to log index 0. Both sides are continuous in n: b_y by 12.3(b), and the integral by 13.2(b), (d) and 13.4(c).

*Needs:* 1.2, 5.3, 11.2, 11.3, 12.1–12.3, 13.1, 13.2, 13.4.

**Checks.**

- *Two lines.* For the place of 12.5 with E = K², y = 1_ℓ and n = ev(1_(ℓ′)): b_y(n) = M(y°, (1_(ℓ′))°), which is 1/4 if ℓ′ = ℓ and −1/4 if not (12.3, Checks), and ∫ h(r(y_β), n) dβ = h(r(ℓ), n) is the same value (13.1, Checks).
- *Constants.* For y = const_c, both sides are 0.
- *The bound on the integrand.* For S = o² and n = scale_c(o) with c > 0, h(S, n) = 2·ind(n) = −2c (13.2(a)), while rel(n, o) = 0 and rel(o, n) = c; for n = shift_c(o), h(S, n) = 2c, rel(n, o) = c and rel(o, n) = 0. So the factor card ι is needed on both terms, and for S = o in one coordinate the bound c is attained.

(AAC26, SRI/GeometryPlace.lean, SRI/GrpOverStep.lean.)

### Examples

In the place of real filtrations of K²: h(r(ℓ), ev 1_(ℓ′)) = ±1/4 according as ℓ′ = ℓ or not, equal to the pairing b_(1_ℓ) at ev(1_(ℓ′)); h(o, n) = ind(n); h(S, shift_c o) = c·lr(S).

### Dependencies

13.1 uses 3.2, 3.3, 4.3, 4.4 and 5.3. 13.2 uses 3.2, 3.3, 4.4, 5.2, 5.3 and 13.1. 13.3 uses 3.3, 4.4, 5.3 and 13.1. 13.4 uses 1.2–1.4, 3.4 and 4.4. 13.5 uses 1.2, 5.3, 11.2, 11.3, 12.1–12.3, 13.1, 13.2 and 13.4.

## Downstream consumers

The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them.

- **RealisationOfMatrixRankFunctionalsPartII** would build closed systems that realise shift-preorder functionals. It would use lattice systems with chain and tails, the log index and the shift lattice of lattices (3.1–3.3), closed systems with truncation, the scaling flow, rate, purity and saturation (4.1–4.4, 5.1–5.4), both named scalar conditions (4.2), actions (8.1–8.2), the closed system around a lattice system (10.1), and, for its Checks, the finite-length system over ℤ by restriction of scalars (4.5, 6.1).
- **EntropyProfilesAndGaussianModelsPartII** would use lattice and closed systems (Layers 3–5), the reduction to a finite-mass system of mass 1 under the trivial scalar condition (9.1–9.3) for its representation theorem, and the closed system around a lattice system (10.1).
- Later roadmaps of the same family would use places, the pairing b and local heights (Layers 11–13), determinants under scalar conditions (Layer 7) and the reduction over F_P (9.3–9.4).

## Scope and ownership

**Owned here.** Shift lattices, their L² points and the Hadamard space they form (Layers 1–2); lattice systems, closed systems, scalar conditions, actions, the reduction to mass 1 and the closed system around a lattice system (Layers 3–5 and 7–10); the closed system of real filtrations of a module of finite length (Layer 6); the lattice of a filtration, places, the pairing b and local heights of pure subspaces (Layers 11–13). Squared Busemann limits of constant-speed rays in a pseudometric space, with their concavity and inequality (c) in a CAT(0) space (12.1), are owned here as well, although they belong to the metric theory of CAT(0) spaces: CATZeroSpaces leaves the boundary at infinity out of its scope, Tau Ceti has the Busemann function of an isometric ray only, and 12.1 is the form the pairing of 12.3 needs (any speed c ≥ 0, c = 0 included, the squared normalisation and inequality (c)).

**Imported, not restated.** From ContinuousRankLatticesAndFiltrations: real-valued and continuous rank lattices (1.1–1.4), L² filtrations, their reparametrisations, moments, distance and density (3.1–3.3, 4.2–4.4, 5.1, 5.3, 6.4, 7.2), submodule systems and their morphisms (9.1–9.3), measured and finite-mass systems (10.1–10.3), completion (11.6), rank-preserving actions (12.1) and sub-quotients (12.3). From CATZeroSpaces: the midpoint criterion (1.1) and geodesically convex sets (3.1). From Tau Ceti: the CAT(0) class, geodesic segments and their uniqueness, the CAT(0) comparison inequality, Reshetnyak's inequality and Busemann functions. From Mathlib: Stieltjes measures, convex functions of a real variable, Lebesgue integration and Fatou's lemma, module length, Smith normal form over ℤ and the p-adic valuation on ℤ.

**Not here.**

- RealisationOfMatrixRankFunctionals owns the realisation theorems for matrix rank functionals in measured systems; it neither uses nor is used by this roadmap.
- The realisation of shift-preorder functionals by closed systems is outside this roadmap; it is planned for RealisationOfMatrixRankFunctionalsPartII.
- Saturated realisations of finite-mass systems, local systems at primes, arithmetic Gaussian geometries with a place at every prime, the asymptotic place of a degree and Arakelov degrees on them belong to later roadmaps of the family. Exactness r(S + S′) = r(S) + r(S′) of a realisation is a hypothesis here (11.4(b)), never a theorem.
- No statement concerns tensors, Gaussian laws or arithmetic applications.

**Boundaries with neighbours.** Apart from the two statements named in the first item, none of these is a second owner.

- *ContinuousRankLatticesAndFiltrationsPartII* owns the cone structure on the L² filtrations of a continuous rank lattice, with its geodesic points, cone norms and pairings, and the cone theorem. Layer 2 is the general theorem for shift lattices; the filtrations are an instance (2.4), and no statement here plans the cone structure. Two statements it also makes are owned here, and this roadmap is the one to cite for them: that the L² filtrations form a Hadamard space, which is 2.2 for the shift lattice of 2.4, and the squared Busemann limits of constant-speed rays, which is 12.1 (both state the convergence, the Lipschitz bound and the scaling for rays in any pseudometric space, and the concavity and inequality (c) in a CAT(0) space). Nothing here depends on that roadmap: the routes use the distance and the moments of ContinuousRankLatticesAndFiltrations.
- *ReductiveGroupsPartII* owns the Bruhat–Tits building. Its ℓ-adic lattices have an integral flow only, so they are not a shift lattice (1.1, Checks), and there is no edge.
- *Local heights elsewhere.* ArithmeticDynamics, AnabelianGeometryAndNonabelianChabauty and TropicalAndBerkovichArithmetic own Weil and canonical local heights of points, and SlopesOfHermitianVectorBundles owns Arakelov slopes. The local height of 13.1 is an index of a pure subspace of a closed system against a one-coordinate lattice.
- *ClassicalArithmeticCompletion* 3.3 and 3.40 give the Smith decomposition of an integer matrix; 7.2 uses Mathlib's full-rank Smith normal form, and the comparison carries no edge.
- *Names.* GibbsMeasuresAndTheIsingModel and MetzlerMatricesAndPositiveSystems use "lattice system" and "closed system" in other senses, and Mathlib's infinite places of number fields are another kind of place.

## Exact supplier contracts

### From Mathlib

- Measures and integrals: `StieltjesFunction`, `StieltjesFunction.measure`, `MeasureTheory.Measure.ext_of_Ioc`, `MeasureTheory.IntegrableOn`, `MeasureTheory.lintegral_iSup`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.lintegral_prod`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.
- Real analysis: `ConvexOn`, `ConvexOn.continuousOn_interior`, `ConvexOn.monotoneOn_rightDeriv`, `exists_hasDerivAt_eq_slope`.
- Order and metric structure: `OrderIso`, `Sublattice`, `MetricSpace`, `CompleteSpace`.
- Algebra: `Module.length`, `Module.length_eq_add_of_exact`, `IsFiniteLength`, `IsArtinian`, `IsNoetherian`, `Matrix`, `Matrix.det`, `Matrix.det_mul`, `Matrix.det_diagonal`, `Matrix.adjugate`, `Matrix.adjugate_mul`, `Submodule.exists_smith_normal_form_of_rank_eq`, `padicValInt`, `padicValInt.mul`.
- Used by the formal statements: `Submodule.pi`, `Submodule.map`, `Submodule.comap`, `LinearMap.pi`, `LinearMap.proj`, `LinearMap.funLeft`, `LinearMap.ker`, `Int.castRingHom`, `Set.BijOn`, `IsLUB`, `IsLeast`, `LipschitzWith`, `ConcaveOn`, `Filter.Tendsto` and `MeasureTheory.IsFiniteMeasure`.

### From Tau Ceti

- `TauCeti.IsCATZeroSpace` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's inequality).
- `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` and `TauCeti.convexAlongGeodesics_dist_sq`.
- `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox` and `TauCeti.lipschitzWith_busemann`, for an isometric ray in a pseudometric space.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.1–1.4: real-valued lattices, rel and rd, directed joins, completeness and the distributive law, modules of finite length.
- 3.1–3.3: L² filtrations, const_c, one-step and finite-step filtrations, shifts and dilations.
- 4.2–4.4: the joint rank measure, the moments m and M, and joint measures of reparametrised filtrations.
- 5.1, 5.3: I(x, y, r), the distance d and its expression through moments, and the metric axioms.
- 6.4: density of finite-step filtrations.
- 7.2: centring.
- 9.1–9.3: submodule systems, direct sums, products and powers, morphisms and actions.
- 10.1–10.3: measured, strict, complete and finite-mass systems, rank–nullity, and distinguished subspaces as continuous rank lattices.
- 11.6: completion.
- 12.1: rank-preserving morphisms and actions.
- 12.3: sub-quotients.

### From TauCetiRoadmap.CATZeroSpaces

- 1.1: the midpoint characterisation of CAT(0) spaces on a complete space, (ii) ⇒ (i).
- 3.1: geodesically convex sets.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, projects 11-abc-roth-subspace-class-groups and 14-l-function-zeros, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. Folders and files as listed under Sources in the Conventions, with the files named in each section. Locators for definitions and for the routes outlined in 2.1(b), 10.1, 13.3 and 13.5.
