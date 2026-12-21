# Roadmap: log volumes of labelled matrices and their models, part II

**Summary.** LogVolumesOfLabelledMatricesAndTheirModels ends by realising a convex log volume f over a commutative ring O: a lattice U(p) for each label p = (x, β) of a coefficient path x and a real shift β, in a strict calculus complete in every arity, on which real shifts and symmetries of paths act by exact maps. This part starts there. Any such triple (C, U, Φ) is a *realisation* of f, and every statement below holds for every realisation. The lattice o = U(zero, 0) and the maps π^s = Φ(−s, 1), which lower shifts by s, make C a lattice system at a place over O. The *windows* (o ⊓ U(t·p)) ⊔ π^n·o of the dilated labels t·p shrink as t grows and converge, depth by depth, to the *step lattices* of p, which form a ray, the *step* of p. In the Gaussian models built from them, the step of (x, β) stands for the event {X + β ≥ 0} of a Gaussian variable X attached to x, and its dimension for the probability of that event.

The headline theorems:

- *Orders as inclusions.* For a ∈ O and a real number e, a has order at least e for f exactly when multiplication by a maps o into U(zero, −e), which is π^e·o for an integer e. The elements of order at least e form ideals I_e of O with I_e·I_(e′) ⊆ I_(e+e′).
- *Inclusions from convex values.* Let L be a lattice with a modular, strictly increasing real function val, E a real vector space and u : E → L with val∘u affine. If the value of the join of four of the u(a_i) is a convex function of (a_0, a_1, a_2, a_3) ∈ E⁴, then (u(b) ⊔ u(p)) ⊓ (u(b) ⊔ u(q)) ≤ u(b) ⊔ u(r) for every b ∈ E and every r on the segment from p to q. Applied to the lattices of the labels of one frame, this gives inclusions along segments.
- *Steps.* For every label the windows converge, each step lattice being the greatest lower bound of the windows of its depth, and the step lattices form a ray. For labels a and b of one frame and reals s, s′ ≥ 0 not both zero, the step lattices of s·a + s′·b lie, at every depth, between the meet and the join of those of a and b, and 1 ≤ dim step(a) + dim step(−a), dimensions being taken in the module of rays. With pair_f(p, r) the value of f on the row (1 1) labelled by p and (zero, r), dim step(p) = 1 + lim_(t→∞) (pair_f(t·p, −1) − pair_f(t·p, 0)), independent of the realisation.
- *Counts on products of steps.* Let A be the product of the steps of labels p_i and A_n its lattice at depth n. For a matrix v over O and a product D of lattices of labels containing π^n·o in each coordinate, the number of conditions that v·x ∈ D imposes on A_n is a limit, as t → ∞, of differences of values of f at the labels t·p_i, hence independent of the realisation. If moreover f(v, c·p) = c·f(v, p) for every surjective v and real c > 0, the congruences v·x ≡ 0 modulo π^n impose exactly n·dim(v·A) conditions on A_n.

LogVolumesOfLabelledMatricesAndTheirModels supplies convex log volumes, labels, frames, pair values, orders and the realisation; LatticeSystemsAtAPlaceAndIntegralStructures lattice systems at a place, windows, numbers of conditions, rays and the module of rays with its dimension; DimensionModulesAndDefinableSubspaces the calculus of subspaces and exact maps; ContinuousRankLatticesAndFiltrationsPartIII metric lattices and their closed order.

## How to read the build

The layers below are built in this order:

- Layer 9 is lattice theory alone: in a lattice with a positive valuation, convexity of the values of joins and meets forces inclusions along segments.
- Layer 10 defines realisations, makes each one a lattice system at a place, writes numbers of conditions on products of lattices as values of f, and reads orders of scalars as inclusions.
- Layer 11 applies Layer 9 to the lattices of one frame and introduces the windows of labels.
- Layer 12 takes limits of windows: the step lattices, their inclusions in one frame, and the ray they form.
- Layer 13 reads step lattices as steps in the module of rays, with their dimensions and the numbers of conditions on products of steps.

Layer 9 needs nothing from Layer 10, and Layer 11 needs both.

## Conventions

- **Standing data.** O is a commutative ring and f a convex log volume over O (LogVolumesOfLabelledMatricesAndTheirModels §6.1). The coordinate alphabet, the renaming group 𝒢 and the zero path zero (its Conventions, from EntropyProfilesAndGaussianModels), the splitting of the alphabet (its §1.3), coefficient paths and their dilations (its §3.1) and the monoid S of symmetries (its §3.4) are those of that roadmap. Labels p = (x, β), their partial order ((x, β) ≤ (x′, β′) when x = x′ and β ≤ β′), the actions ψ·(x, β) = (ψ(x), β) of ψ ∈ S and t·(x, β) = (t·x, tβ) of reals t ≥ 0, with 0·p = (zero, 0), are those of its §4.1. The label (zero, 0) is also written 0. V = (N →₀ ℝ) × ℝ and the frame maps frame_g : V → Lab for g ∈ 𝒢 are those of its §4.2; for a fixed g, U[a] = U(frame_g(a)) for a ∈ V. pair_f(p, r) = f((1 1), (p, (zero, r))) and "a has order ≥ e" are those of its §6.3, (H) is homogeneity of its §6.4, and families of log volumes with local coefficients are those of its §7.1.
- **Calculus notation.** Arities, matrices, [v | w] (`Matrix.fromCols`), [k; p] (`Matrix.fromRows`), hom(A, B), the relative image tA + B, the relative preimage A ∩ t⁻¹B, ⊔ and ⊓ of subspaces, boxes ∏_i U_i, powers U^ι, direct sums A ⊕ B, the distance d, completeness, images tA and exact maps are those of DimensionModulesAndDefinableSubspaces (its Conventions and §§1.1–4.1 and 7.3). A matrix over O acts on a calculus over O directly.
- **Lattice systems at a place.** The axioms (A1)–(A5), the balls B_φ(ι) = (π^φ·o)^ι (written B_φ when the arity is clear), windows win_(s,n)(X) = (B_0 ⊓ π^(−s)X) ⊔ B_n, the number of conditions cond(X; u, D) = val(uX + D) − val D, sequences of lattices ordered and topologised depth by depth, depth shifts D_q, rays, limit rays, the module of rays Rays(P) and its dimension dim A = val A_1 + #ι are those of LatticeSystemsAtAPlaceAndIntegralStructures (its Conventions and §§1.1, 1.3, 2.1, 2.2, 3.1, 3.3 and 4.1).
- **Direction of π.** π^s = Φ(−s, 1) lowers shifts: π¹U(x, β) = U(x, β − 1), and π lowers values. Witness: val o = 0 and val π¹o = val U(zero, −1) = −1. The opposite choice π^s = Φ(s, 1) gives π¹o = U(zero, 1), of value 1, which does not lie in o, against (A4).
- **Limits in the dilation.** t runs through the nonnegative reals (Mathlib `NNReal`) and t → ∞ is Mathlib's `Filter.atTop`. Sequences converge depth by depth.
- **Step lattices.** The step lattices of a label p are written Λ(p) = (Λ_n(p))_n; the letter Σ is kept for sums.
- **Words.** The words below keep the meaning fixed here.
  - A *lattice* is a subspace of the calculus C of a realisation, as in LogVolumesOfLabelledMatricesAndTheirModels Layer 8 and LatticeSystemsAtAPlaceAndIntegralStructures; it is not a lattice in a vector space or a lattice chain. In Layer 9, and in the phrase "the lattice of subspaces", a lattice is an ordered set with binary joins and meets (Mathlib `Lattice`).
  - A *window* is that of LatticeSystemsAtAPlaceAndIntegralStructures (§2.1 there); it is unrelated to the layers of this README.
  - A *ray* is a sequence of lattices fixed by every depth shift (§3.1 there), not a geodesic ray and not the rays γ : [0, ∞) → C of GaussianModelsFromPlanarPricesPartII.
  - A *step* (13.1) is a ray attached to a label. The steps St(γ, c, b) of rays of GaussianModelsFromPlanarPricesPartII and the steps (F x)_a of L² filtrations in EntropyProfilesAndGaussianModelsPartII are other objects. The *step lattices* of 12.1 are not the step lattices of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (§8.19 there), which are lattices of integral cusp forms on unitary Shimura varieties.
  - A *realisation* (10.1) is a triple (C, U, Φ) for a convex log volume. The realisations of tag functionals used by GaussianModelsFromPlanarPricesPartII are other objects.
  - A *number of conditions* is that of LatticeSystemsAtAPlaceAndIntegralStructures §2.2. A *frame* is that of LogVolumesOfLabelledMatricesAndTheirModels §4.2, not Mathlib's `Order.Frame`. "Order ≥ e" is a property of a scalar, not an order relation.
- **Sources.** LSABC26 locates the statements, by file under its folder src/ at commit 6b1a33c and by declaration. Its convex log volume is that of LogVolumesOfLabelledMatricesAndTheirModels, its system of lattices of a log volume is the realisation of the base with its action, and its layers are the windows here. The terms step lattice and step are kept; the declaration names of the companion Lean file differ from those of LSABC26, which are not used for declarations here (nor its names place module, layer and Gaussian log volume). The statements here are self-contained. Where no source states a result, the section says so.
- **Routes.** Every route below is complete from Mathlib, the cited sections of LogVolumesOfLabelledMatricesAndTheirModels, LatticeSystemsAtAPlaceAndIntegralStructures, DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII and ContinuousRankLatticesAndFiltrationsPartIII, and earlier sections.
- **Formal statements.** The companion Lean file states the headline theorems, and each of its declarations is named at its section below: the inclusions 9.2, the lattice system at a place of a realisation 10.2, orders as inclusions 10.4(a) and their ideals 10.4(b), the inclusions along segments 11.1, the existence of the step lattices 12.1(a), their inclusions on cones 12.2, the ray 12.3, the dimensions of steps 13.2(a) and (b), the counts on products of step lattices 13.3(c), and the counts for homogeneous log volumes 13.4(b). The other sections are the rules on which these rest; the README alone states them, with their Checks.
  - A realisation is a structure, `ConvexLogVolumeFunction.Realisation`, that bundles the calculus, the lattices of the labels and the action of ℝ × S with the clauses of the existence statement of the realisation in the companion Lean file of LogVolumesOfLabelledMatricesAndTheirModels (its §§8.1 and 8.3), so that every statement is made for every realisation. ℝ under addition is Mathlib `Multiplicative` ℝ there.
  - The label (zero, β) is the frame value of the identity renaming at (0, β) (`Alphabet.zeroLabel`), as every frame sends (0, β) to (zero, β) (LogVolumesOfLabelledMatricesAndTheirModels §4.2(a)). Every label is a frame value (same section), and t·frame_g(a) = frame_g(t·a), so the statements on dilated labels are made for the labels frame_g(a), for every renaming g and every a ∈ V.
  - LatticeSystemsAtAPlaceAndIntegralStructures has companion definitions of lattice systems at a place (§1.1), of families of balls, of windows (§2.1), of depth shifts and rays (§3.1) and of limit rays (§3.3), for any maps π^s, s ∈ ℤ, and any family of balls in every arity and at every integer depth. Its predicate of lattice systems at a place is restated with identical body (`CalculusData.IsLatticeSystemAtPlace`), and 10.2 is stated with it for every realisation (`ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace`). Its balls, windows, rays and limit rays are written for the lattice system at a place of a realisation (`ConvexLogVolumeFunction.Realisation.depthBall`, `ConvexLogVolumeFunction.Realisation.windowOf`, `ConvexLogVolumeFunction.Realisation.IsRayOf` and `ConvexLogVolumeFunction.Realisation.IsLimitRayOf`): these are its windows, rays and limit rays at π^(−s) = Φ(s, 1) and at the balls of one arity at the depths n ∈ ℕ. The windows equal its windows after unfolding and the identity of casts −((−s : ℤ) : ℝ) = s for s ∈ ℕ, as its window applies π at the integer −s; the limit rays are then its limit rays, and the rays its rays with the equation of sequences read depth by depth. In an arity other than one, the balls are given as boxes of the balls of arity one.
  - Step lattices are given by their convergence (`ConvexLogVolumeFunction.Realisation.IsWindowLimit`), never by a chosen limit, and the image v·A in the module of rays by the convergence of depth shifts that defines it as a limit ray (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c)). The steps as subspaces of Rays(P), with its meet and join, are not formalised: 13.1(d) follows from the depthwise inclusions of 12.2, which the file states.
  - The definitions of the supplier roadmaps that the statements use are restated there with identical bodies: those that LogVolumesOfLabelledMatricesAndTheirModels restates from EntropyProfilesAndGaussianModels (`Alphabet`, `Alphabet.Space`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation` and `Alphabet.pathSum`), those of LogVolumesOfLabelledMatricesAndTheirModels (`Alphabet.pathTransport` and `Alphabet.copyPath`, which write out the transport and the copies of paths of EntropyProfilesAndGaussianModels, `Alphabet.Splitting`, `Alphabet.coeffPath`, `Alphabet.IsCoeffPath`, `Alphabet.pathScale`, `IsUnitPair`, `Alphabet.Splitting.rotatePath`, `Alphabet.Splitting.symmetries`, `Alphabet.PathLabel` with its partial order, `Alphabet.frameLabel` and `ConvexLogVolumeFunction`), those it restates from DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII and RealisationOfMatrixRankFunctionals (`CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsBox`, `CalculusData.IsExactMap`, `LogVolumeFunction` and `IsLabelIncreasing`), `IsPositiveValuation` of ContinuousRankLatticesAndFiltrationsPartIII, and `CalculusData.IsLatticeSystemAtPlace` of LatticeSystemsAtAPlaceAndIntegralStructures. The notions of LogVolumesOfLabelledMatricesAndTheirModels §§6.3 and 6.4 that it has in its README alone are written out: pair values (`ConvexLogVolumeFunction.pairVol`), orders (`ConvexLogVolumeFunction.HasOrderAtLeast`) and (H) (`ConvexLogVolumeFunction.IsHomogeneous`), the last with dilations moving labels by a relation, as (C2) does there.

## Layer 9: Inclusions from convexity of values in a metric lattice

Throughout this layer, L is a lattice and val : L → ℝ a positive valuation (ContinuousRankLatticesAndFiltrationsPartIII, Conventions and §3.1): val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b), and val is strictly increasing. So L with the rank distance is a metric lattice. No least or greatest element and no completeness are assumed, and val may take negative values. E is a real vector space, u : E → L is any map, and the segment from p to q is Mathlib's `segment`, the set of θ·p + θ′·q with θ, θ′ ≥ 0 and θ + θ′ = 1.

### 9.1 Segments and joins of two

Prove: let val∘u be concave on E, and let (a, a′) ↦ val(u(a) ⊔ u(a′)) be convex on E × E. Then for all p, q ∈ E and every r on the segment from p to q,

    (u(p) ⊔ u(r)) ⊓ (u(r) ⊔ u(q)) = u(r).

Route: write r = θ·p + θ′·q. As (p, r) = θ·(p, p) + θ′·(p, q) and (r, q) = θ·(p, q) + θ′·(q, q), convexity gives val(u(p) ⊔ u(r)) ≤ θ·val u(p) + θ′·val(u(p) ⊔ u(q)) and val(u(r) ⊔ u(q)) ≤ θ·val(u(p) ⊔ u(q)) + θ′·val u(q). Concavity gives θ·val u(p) + θ′·val u(q) ≤ val u(r). The join of X = u(p) ⊔ u(r) and Y = u(r) ⊔ u(q) lies above u(p) ⊔ u(q), so the modular law gives val(X ⊓ Y) = val X + val Y − val(X ⊔ Y) ≤ val u(r). As u(r) ≤ X ⊓ Y, ContinuousRankLatticesAndFiltrationsPartIII §3.1(a) gives equality. (LSABC26, New/Model/Gaussian/LogVolume/Convexity.lean, sup_inf_sup_le_of_concaveOn_of_convexOn, stated there as an inclusion.)

*Needs:* ContinuousRankLatticesAndFiltrationsPartIII §3.1; Mathlib `ConvexOn`, `ConcaveOn`, `segment`.

**Checks.**

- *Concavity is needed.* Take L = ℝ with val the identity, E = ℝ and u(a) = abs(a): val∘u is convex and not concave, and val(u(a) ⊔ u(a′)) = max(abs(a), abs(a′)) is convex. For p = −1, q = 1 and r = 0 the left side is 1 ⊓ 1 = 1, not u(0) = 0.
- *Equality in a diagonal model.* Let L = ℝ² with the coordinatewise order and val the sum of the coordinates, a positive valuation as max(s, t) + min(s, t) = s + t, and let E = ℝ and u(a) = (a, −a). Then val∘u = 0 is concave and val(u(a) ⊔ u(a′)) = max(a, a′) − min(a, a′) = abs(a − a′) is convex. For p = −1, q = 1 and r = 0: (u(−1) ⊔ u(0)) ⊓ (u(0) ⊔ u(1)) = (0, 1) ⊓ (1, 0) = (0, 0) = u(0).

### 9.2 Joins and meets of four

Prove, for p, q ∈ E, every r on the segment from p to q and every b ∈ E:

- (a) If val∘u is affine and (a_0, a_1, a_2, a_3) ↦ val(u(a_0) ⊔ u(a_1) ⊔ u(a_2) ⊔ u(a_3)) is convex on E⁴, then (u(b) ⊔ u(p)) ⊓ (u(b) ⊔ u(q)) ≤ u(b) ⊔ u(r).
- (b) If val∘u is affine and (a_0, a_1, a_2, a_3) ↦ val(u(a_0) ⊓ u(a_1) ⊓ u(a_2) ⊓ u(a_3)) is concave on E⁴, then u(b) ⊓ u(r) ≤ (u(b) ⊓ u(p)) ⊔ (u(b) ⊓ u(q)).

Lean: `IsPositiveValuation.join_inclusion_of_convexOn` for (a) and `IsPositiveValuation.meet_inclusion_of_concaveOn` for (b), with val∘u equal to a Mathlib affine map E →ᵃ[ℝ] ℝ and E⁴ written as `Fin 4 → E`.

Route:

- (a) Subtracting a constant from val keeps a positive valuation and keeps the convexity, so let val∘u = h be linear. Let F be the value of the join of four, and put w(a) = u(b − r + a) ⊔ u(a), so that w(r) = u(b) ⊔ u(r). F(t·(a, a, a, a)) = val u(t·a) = t·h(a) for every real t, so LogVolumesOfLabelledMatricesAndTheirModels §6.2(a), at the point (b − r, 0, b − r, 0), gives val w(a) = val w(0) + h(a): val∘w is affine, hence concave. The map (z, z′) ↦ val(w(z) ⊔ w(z′)) is F at (b − r + z, z, b − r + z′, z′), convex as F composed with an affine map (Mathlib `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`). So 9.1 gives (w(p) ⊔ w(r)) ⊓ (w(r) ⊔ w(q)) = w(r), and the left side lies above (u(b) ⊔ u(p)) ⊓ (u(b) ⊔ u(q)).
- (b) Apply (a) to the order dual of L with −val, a positive valuation there (ContinuousRankLatticesAndFiltrationsPartIII §3.1(c)). Its join of four is the meet of four, whose value under −val is convex (Mathlib `neg_convexOn_iff`).

(LSABC26, New/Model/Gaussian/LogVolume/Convexity.lean: sup_inf_sup_le_of_convexOn and inf_le_inf_sup_inf_of_concaveOn, for val∘u linear. Affine val∘u is this roadmap's.)

*Needs:* §9.1; LogVolumesOfLabelledMatricesAndTheirModels 6.2; ContinuousRankLatticesAndFiltrationsPartIII §3.1; Mathlib `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `neg_convexOn_iff`, `OrderDual`.

**Checks.**

- *A diagonal model.* Let L = ℝ^m with the coordinatewise order and val the sum of the coordinates, a positive valuation since max(s, t) + min(s, t) = s + t. For linear forms ℓ_1, …, ℓ_m on E put u(a) = (ℓ_1(a), …, ℓ_m(a)). Then val∘u is linear, the value of a join of four is Σ_k max_i ℓ_k(a_i), which is convex, and that of a meet of four is Σ_k min_i ℓ_k(a_i), which is concave. In coordinate k, (a) reads min(max(ℓ_k(b), ℓ_k(p)), max(ℓ_k(b), ℓ_k(q))) ≤ max(ℓ_k(b), ℓ_k(r)), which holds as ℓ_k(r) lies between ℓ_k(p) and ℓ_k(q).
- *Inclusion, not equality.* In that model with E = ℝ, m = 2, ℓ_1(a) = a and ℓ_2(a) = −a, take p = −1, q = 1, r = 0 and b = 2. Then (u(b) ⊔ u(p)) ⊓ (u(b) ⊔ u(q)) = (2, 1) ⊓ (2, −1) = (2, −1), strictly below u(b) ⊔ u(r) = (2, 0). Dually u(b) ⊓ u(r) = (0, −2) lies strictly below (u(b) ⊓ u(p)) ⊔ (u(b) ⊓ u(q)) = (−1, −2) ⊔ (1, −2) = (1, −2).
- *Affinity is needed.* On L = ℝ with u(a) = abs(a), the value of a join of four, max_i abs(a_i), is convex, but val∘u is not affine. At p = −1, q = 1, r = 0 and b = 0 the left side of (a) is 1 and the right side 0.

### Examples

The diagonal models ℝ^m with u given by linear forms, where every inclusion is a coordinatewise inequality between maxima and minima; the chain ℝ with u = abs, where convexity holds and the inclusions fail.

### Dependencies

9.1 uses ContinuousRankLatticesAndFiltrationsPartIII §3.1. 9.2 uses 9.1, LogVolumesOfLabelledMatricesAndTheirModels 6.2 and ContinuousRankLatticesAndFiltrationsPartIII §3.1.

## Layer 10: Realisations and their lattice systems at a place

Throughout, f is a convex log volume over the commutative ring O.

### 10.1 Realisations

A *realisation* of f is a triple (C, U, Φ) of:

- a strict calculus C over O (DimensionModulesAndDefinableSubspaces §2.1), complete in every arity (DimensionModulesAndDefinableSubspaces §1.2);
- a lattice U(p) of arity one for every label p, with U(p) ≤ U(p′) whenever p ≤ p′, such that for every ρ × κ matrix v over O and all labels p_i (i ∈ κ) and q_j (j ∈ ρ), the *value formula* holds:

      val(v(∏_i U(p_i)) + ∏_j U(q_j)) = f([v | 1], (p, q));

- a monoid homomorphism Φ from ℝ × S, with ℝ under addition, to the monoid of exact maps C → C (DimensionModulesAndDefinableSubspaces §7.3), with Φ(c, φ)U(x, β) = U(φ(x), β + c) for every label, and val Φ(c, φ)X = val X + #ι·c for every lattice X of arity ι.

The completed calculus of f with its lattices and the action of shifts and symmetries is a realisation (LogVolumesOfLabelledMatricesAndTheirModels §§8.1 and 8.3). The clause on the values of Φ follows from the others ((a) below); it is part of the definition so that this realisation, which the base states with it, is a realisation clause for clause, and an implementer may derive it instead of checking it.

Lean: `ConvexLogVolumeFunction.Realisation`, a structure with fields C, U and Φ and the clauses above, the value formula being asked for every box of the U(p_i) and every box of the U(q_j) (`CalculusData.IsBox`), and Φ a family of exact maps (`CalculusData.IsExactMap`) indexed by `Multiplicative` ℝ × S with the laws of a monoid action.

Prove, for every realisation:

- (a) val ∏_j U(q_j) = Σ_j γ_j for labels q_j = (y_j, γ_j); in particular val U(x, β) = β. The clause on values of Φ follows from the other clauses.
- (b) val(U(p) ⊔ U(q)) = f((1 1), (p, q)), so val(U(p) ⊔ U(zero, r)) = pair_f(p, r) for every real r. For labels p = (x, β) and q = (y, γ), d(U(p), U(q)) = 2·f((1 1), (p, q)) − β − γ. Hence d(U(x, β), U(x, γ)) = abs(β − γ), so β ↦ U(x, β) is an isometric embedding of ℝ, and d(U(x, β), U(zero, β)) = 2·(pair_f((x, β), β) − β).
- (c) For a ρ × κ matrix v over O and families (g_i)_(i∈κ) and (h_j)_(j∈ρ) in 𝒢, (a, b) ↦ val(v(∏_i U(frame_(g_i)(a_i))) + ∏_j U(frame_(h_j)(b_j))) is convex on V^κ × V^ρ.
- (d) The lattices U(zero, β), β ∈ ℝ, form a chain: U(zero, β) ⊔ U(zero, γ) = U(zero, max(β, γ)) and U(zero, β) ⊓ U(zero, γ) = U(zero, min(β, γ)), and Φ(c, φ)U(zero, β) = U(zero, β + c).
- (e) If pair_f((y, γ), γ) = γ for every label (y, γ), in particular if f(v, p) does not depend on the paths of the labels p, then U(y, γ) = U(zero, γ) for every label.

Route:

- (a) The value formula with κ empty: the box over the empty arity is its only lattice (DimensionModulesAndDefinableSubspaces §3.1(b)), and the zero matrix v gives vX + Y = Y (DimensionModulesAndDefinableSubspaces §3.3(b)). [v | 1] is the identity of ρ with its columns renumbered, and a log-volume function does not change when columns and their labels are renumbered by a bijection ((V1) of DimensionModulesAndDefinableSubspacesPartII §13.1, applied in both directions with the permutation matrix as θ). Then (C1). For the clause on Φ: exact maps are lax and keep boxes (DimensionModulesAndDefinableSubspaces §§7.1(b) and 7.3(a)), so Φ(c, φ)(o^ι) = U(zero, c)^ι, of value #ι·c, as symmetries fix zero (LogVolumesOfLabelledMatricesAndTheirModels §3.4(a)); exactness against o^ι, of value 0, gives the clause.
- (b) The value formula with v = (1), as (1)U(p) + U(q) = U(p) ⊔ U(q) (DimensionModulesAndDefinableSubspaces §3.1(a)), and d(A, B) = 2·val(A ⊔ B) − val A − val B (DimensionModulesAndDefinableSubspaces §4.1(c)). For β ≤ γ the lattices U(x, β) ≤ U(x, γ) are comparable.
- (c) By the value formula the map is f([v | 1], ·) at the frames of the families, and [v | 1] is surjective; (C3) of LogVolumesOfLabelledMatricesAndTheirModels §6.1 with its §4.2. This is the statement of its §8.2, by the same route, for every realisation.
- (d) Monotonicity of U, as (zero, β) ≤ (zero, γ) for β ≤ γ; symmetries fix zero.
- (e) By (b) and pair_f((y, γ), γ) = γ, d(U(y, γ), U(zero, γ)) = 0, and d is a metric (DimensionModulesAndDefinableSubspaces §4.1(c)).

(LSABC26, New/Model/Gaussian/LogVolume/Realization.lean: val_box, val_bordered, lattice_mono, val_lattice, continuous_lattice and convexOn_val_mapSup, for the system of lattices built there, the last for one renaming g and for points chosen among four; realisations as triples, the distance formula, (e), and in (c) the families of renamings and the independent points are this roadmap's.)

*Needs:* LogVolumesOfLabelledMatricesAndTheirModels 3.4; LogVolumesOfLabelledMatricesAndTheirModels 4.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; LogVolumesOfLabelledMatricesAndTheirModels 6.1; LogVolumesOfLabelledMatricesAndTheirModels 6.3; LogVolumesOfLabelledMatricesAndTheirModels 8.1; LogVolumesOfLabelledMatricesAndTheirModels 8.3; DimensionModulesAndDefinableSubspaces §1.2; DimensionModulesAndDefinableSubspaces §2.1; DimensionModulesAndDefinableSubspaces §3.1; DimensionModulesAndDefinableSubspaces §3.2; DimensionModulesAndDefinableSubspaces §3.3; DimensionModulesAndDefinableSubspaces §4.1; DimensionModulesAndDefinableSubspaces §7.1; DimensionModulesAndDefinableSubspaces §7.3; DimensionModulesAndDefinableSubspacesPartII §13.1.

**Checks.**

- *J₀ over a field.* For the convex log volume J₀ of LogVolumesOfLabelledMatricesAndTheirModels §6.1, Checks, pair_(J₀)((x, β), r) = max(β, r) (its §6.3, Checks). So (e) applies: in every realisation of J₀, U(x, β) = U(zero, β), and val(U(zero, β) ⊔ U(zero, γ)) = max(β, γ).
- *Δ_ℓ over ℤ.* For Δ_ℓ (same Checks) both 1 × 1 minors of (1 1) are 1, so pair_(Δ_ℓ)((x, β), r) = max(β, r) and (e) applies again. For a ≠ 0, val((a)·o + U(zero, −e)) = Δ_ℓ((a 1), ((zero, 0), (zero, −e))) = max(−ord_ℓ(a), −e).
- *The direction of Φ.* val Φ(1, 1)o = val U(zero, 1) = 1 = val o + 1, as the clause on values asks. With Φ(c, φ)U(x, β) = U(φ(x), β − c) in its place, the value would be −1 and the clause would fail.
- *The zero ring.* There is no realisation over the zero ring, as there is no convex log volume there (LogVolumesOfLabelledMatricesAndTheirModels §6.1(b)).

### 10.2 The lattice system at a place of a realisation

Let (C, U, Φ) be a realisation, o = U(0) and π^s = Φ(−s, 1) for s ∈ ℤ. Prove that P = (C, o, (π^s)_s) is a lattice system at a place over O (LatticeSystemsAtAPlaceAndIntegralStructures §1.1), and that for all labels (x, β), integers s and φ, reals c, symmetries ψ ∈ S and arities ι:

- (a) π^s U(x, β) = U(x, β − s), and more generally Φ(c, 1)U(x, β) = U(x, β + c); so U(zero, β) = Φ(β, 1)o for every real β.
- (b) B_φ(ι) = ∏_(i∈ι) U(zero, −φ), and val(U(p) ⊔ B_φ(1)) = pair_f(p, −φ).
- (c) ψ ↦ Φ(0, ψ) is a monoid homomorphism from S to the symmetries of P (LatticeSystemsAtAPlaceAndIntegralStructures §1.4), and Φ(0, ψ)U(p) = U(ψ·p).

Lean: `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace` for the first claim, with the axioms (A1)–(A5) as `CalculusData.IsLatticeSystemAtPlace`, whose (A5) is asked of every box of copies of π^s o. By (b), the balls of arity one at the depths n ∈ ℕ are the lattices U(zero, −n), written `ConvexLogVolumeFunction.Realisation.depthBall`; B_0 is o.

Route:

- (A1) and strictness are part of a realisation, (A2) is o. (A3): Φ is a monoid homomorphism and (−s, 1)·(−s′, 1) = (−s − s′, 1). (A4): π¹o = U(zero, −1) ≤ U(zero, 0). (A5): (π^s o)^ι = U(zero, −s)^ι is the box of #ι copies (DimensionModulesAndDefinableSubspaces §3.2(c)), of value −s·#ι by 10.1(a).
- (a) The clause of 10.1 on Φ at the symmetry 1: Φ(c, 1)U(x, β) = U(x, β + c). (b) 10.1(b) with r = −φ, and (a) with LatticeSystemsAtAPlaceAndIntegralStructures §1.3(a).
- (c) Φ(0, ψ) is exact, fixes o because ψ(zero) = zero (LogVolumesOfLabelledMatricesAndTheirModels §3.4(a)), and commutes with π^s because (0, ψ) and (−s, 1) commute in ℝ × S. The homomorphism property is that of Φ, and Φ(0, ψ)U(x, β) = U(ψ(x), β) = U(ψ·(x, β)) (LogVolumesOfLabelledMatricesAndTheirModels §4.1).

(LSABC26, New/Model/Gaussian/LogVolume/Realization.lean: placeModule, twist_lattice, ball_eq_lattice, action, action_lattice and val_lattice_sup_ball, the last for integers φ.)

*Needs:* §10.1; LatticeSystemsAtAPlaceAndIntegralStructures 1.1; LatticeSystemsAtAPlaceAndIntegralStructures 1.3; LatticeSystemsAtAPlaceAndIntegralStructures 1.4; LogVolumesOfLabelledMatricesAndTheirModels 3.4; LogVolumesOfLabelledMatricesAndTheirModels 4.1; DimensionModulesAndDefinableSubspaces §3.2; DimensionModulesAndDefinableSubspaces §7.3.

**Checks.**

- *The direction of π* (Conventions): π¹o = U(zero, −1) has value −1. The choice π^s = Φ(s, 1) gives π¹o = U(zero, 1), and U(zero, 1) ≤ o would force U(zero, 1) = o by strictness, against the values 1 and 0.
- *Only shifts by zero give symmetries.* Φ(c, ψ) with c ≠ 0 sends o to U(zero, c), of value c ≠ 0, so it is not a symmetry of P; in particular π¹ is not.
- *Lattices of every real value.* In arity one, P has the lattice U(zero, β) of value β for every real β, between B_1 and B_0 for −1 ≤ β ≤ 0. The lattice system of a discrete valuation ring (LatticeSystemsAtAPlaceAndIntegralStructures §1.2) has values in (1/d)ℤ, so P is not of that form.

### 10.3 Numbers of conditions as values of f

Let v be a ρ × κ matrix over O, and p_i (i ∈ κ) and q_j = (y_j, γ_j) (j ∈ ρ) labels. Prove:

- (a) cond(B_0(κ); v, ∏_j U(q_j)) = f([v | 1], (0, q)) − Σ_j γ_j, where every column of v carries the label 0.
- (b) *Chain rule.* For every lattice X of arity κ, cond(X ⊓ ∏_i U(p_i); v, ∏_j U(q_j)) = cond(X; [1; v], ∏_i U(p_i) ⊕ ∏_j U(q_j)) − cond(X; 1, ∏_i U(p_i)).
- (c) Hence cond(B_0(κ) ⊓ ∏_i U(p_i); v, ∏_j U(q_j)) = f([[1; v] | 1], (0, (p, q))) − f([1 | 1], (0, p)) − Σ_j γ_j, which does not depend on the realisation.
- (d) For q_j = (zero, −d_j) with d_j ∈ ℕ, ∏_j U(q_j) = ∏_j B_(d_j)(1), and (a) is the number of conditions that the congruences v_j·x ≡ 0 modulo π^(d_j) impose on o^κ: f([v | 1], (0, (zero, −d))) + Σ_j d_j.

Route: (a) B_0(κ) = ∏_i U(0) (10.2(b)), the value formula and 10.1(a). (b) LatticeSystemsAtAPlaceAndIntegralStructures §2.2(c) with the identity of κ, E = ∏_i U(p_i), u = v and D = ∏_j U(q_j); X ∩ 1⁻¹E = X ⊓ E (DimensionModulesAndDefinableSubspaces §3.1(a)), and E ⊕ D is the box over κ ⊔ ρ (DimensionModulesAndDefinableSubspaces §3.2(d)). (c) (a) applied to [1; v] and to 1 in (b). (d) 10.2(b).

(LSABC26, New/Model/Gaussian/LogVolume/Realization.lean: conditions_ball and conditions_inf_box. The form (c) is this roadmap's.)

*Needs:* §§10.1 and 10.2; LatticeSystemsAtAPlaceAndIntegralStructures 2.2; DimensionModulesAndDefinableSubspaces §3.1; DimensionModulesAndDefinableSubspaces §3.2.

**Checks.**

- *J₀.* cond(B_0(κ); v, B_n(ρ)) = J₀([v | 1], (0, (zero, −n))) + n·#ρ = n·rank v, as a basis of greatest label sum takes rank v columns of v and #ρ − rank v unit columns.
- *Δ_ℓ and the image of ℤ^κ.* For a prime ℓ, an integer ρ × κ matrix v and d_j ∈ ℕ, Δ_ℓ([v | 1], (0, (zero, −d))) + Σ_j d_j = log_ℓ #(image of ℤ^κ in ∏_j ℤ/ℓ^(d_j) under x ↦ (v_j·x)_j). Both sides equal the largest Σ_(j∈R′) d_j − ord_ℓ det v_(R′,S) over the square submatrices v_(R′,S) with nonzero determinant, the empty one included. On the left, a maximal minor of [v | 1] with the unit columns of the rows off R′ is ± det v_(R′,S). On the right, the index of v·ℤ^κ + diag(ℓ^(d_j))·ℤ^ρ in ℤ^ρ is the greatest common divisor of the maximal minors of [v | diag(ℓ^(d_j))], a power of ℓ.
- *The chain rule with numbers.* For Δ_ℓ, κ = ρ = 1, X = o, p_1 = (zero, −1), v = (1) and q_1 = (zero, −3): the left side of (b) is cond(B_1; (1), B_3) = −1 − (−3) = 2. On the right, Δ_ℓ applied to the rows (1 1 0) and (1 0 1) with the labels 0, −1, −3 is −1, from the columns 1 and 2, and Δ_ℓ((1 1), (0, −1)) = 0, so the right side is (−1 + 4) − (0 + 1) = 2.

### 10.4 Orders of scalars as inclusions

Prove:

- (a) For a ∈ O and a real e, a has order ≥ e for f if and only if (a) ∈ hom(o, U(zero, −e)). For e ∈ ℤ, U(zero, −e) = π^e o.
- (b) For each real e, the set I_e of the a ∈ O of order ≥ e for f is an ideal of O. I_e = O for e ≤ 0, I_(e′) ⊆ I_e for e ≤ e′, and I_e·I_(e′) ⊆ I_(e+e′) for all reals e and e′.
- (c) Let (J, Δ_𝔭) be a family of log volumes at all primes of a number field K with local coefficients (A_𝔭) (LogVolumesOfLabelledMatricesAndTheirModels §7.1). For every nonzero prime 𝔭 of 𝓞_K, every e ∈ ℕ, every a ∈ 𝔭^e and every realisation of Δ_𝔭, the image of a in A_𝔭 maps o into π^e o.

Lean: `ConvexLogVolumeFunction.Realisation.hasOrderAtLeast_iff_mem_homSet` for (a), with o = U(zero, 0); `ConvexLogVolumeFunction.exists_ideal_hasOrderAtLeast` for the ideals and their products in (b).

Route:

- (a) By the value formula with v = (a), val((a)o + U(zero, −e)) = f((a 1), ((zero, 0), (zero, −e))). As U(zero, −e) ≤ (a)o + U(zero, −e) (DimensionModulesAndDefinableSubspaces §1.1(a)), strictness (DimensionModulesAndDefinableSubspaces §2.1) and 10.1(a) make the two equal exactly when this value is at most −e, which is f((1), (zero, −e)) (LogVolumesOfLabelledMatricesAndTheirModels §6.3(b)), that is exactly when a has order ≥ e. And (a)o + U(zero, −e) ≤ U(zero, −e) holds exactly when (a) ∈ hom(o, U(zero, −e)) (DimensionModulesAndDefinableSubspaces §3.3(a)). For integers, 10.2(a).
- (b) Some realisation exists (LogVolumesOfLabelledMatricesAndTheirModels §§8.1 and 8.3). In it, hom(o, U(zero, −e)) is an O-submodule of the 1 × 1 matrices (DimensionModulesAndDefinableSubspaces §1.1), so I_e is an ideal by (a). The first two claims are LogVolumesOfLabelledMatricesAndTheirModels §6.3(b). For the product: Φ(−e, 1) is exact, hence lax (DimensionModulesAndDefinableSubspaces §7.3(a)), and sends o to U(zero, −e) and U(zero, −e′) to U(zero, −e − e′) (10.2(a)). So (b′) ∈ hom(o, U(zero, −e′)) gives (b′) ∈ hom(U(zero, −e), U(zero, −e − e′)), and composing with (a′) ∈ hom(o, U(zero, −e)) ((P2) of DimensionModulesAndDefinableSubspaces §1.1) gives (b′a′) ∈ hom(o, U(zero, −e − e′)).
- (c) (O) of LogVolumesOfLabelledMatricesAndTheirModels §7.1 makes the image of a of order ≥ e for Δ_𝔭, and (a) applies to Δ_𝔭 over A_𝔭.

(LSABC26, New/Model/Gaussian/LogVolume/Realization.lean, smul_mem_hom, the "only if" direction (order ≥ e gives the inclusion) for e ∈ ℕ. The converse, real e, (b) and local coefficients in (c) are this roadmap's.)

*Needs:* §§10.1 and 10.2; LogVolumesOfLabelledMatricesAndTheirModels 6.3; LogVolumesOfLabelledMatricesAndTheirModels 7.1; LogVolumesOfLabelledMatricesAndTheirModels 8.1; LogVolumesOfLabelledMatricesAndTheirModels 8.3; DimensionModulesAndDefinableSubspaces §1.1; DimensionModulesAndDefinableSubspaces §2.1; DimensionModulesAndDefinableSubspaces §3.3; DimensionModulesAndDefinableSubspaces §7.3.

**Checks.**

- *Δ_ℓ.* For a ≠ 0, Δ_ℓ((a 1), ((zero, 0), (zero, −e))) = max(−ord_ℓ(a), −e). So (a) ∈ hom(o, U(zero, −e)) exactly when a = 0 or ord_ℓ(a) ≥ e, and I_e = ℓ^⌈e⌉·ℤ for e > 0. For ℓ = 2, 12 lies in I_2 and not in I_3, and I_(3/2) = I_2 = 4ℤ.
- *The inclusion of (b) can be strict.* For Δ_2, I_(1/2)·I_(1/2) = 4ℤ, strictly inside I_1 = 2ℤ.
- *J₀.* Over a field F, I_e = F for e ≤ 0 and I_e = 0 for e > 0: only 0 maps o into π^e o when e > 0.
- *Units.* A unit u of O has no order ≥ e for e > 0 (LogVolumesOfLabelledMatricesAndTheirModels §6.3(b)), so (u) ∉ hom(o, π^e o): o, of value 0, does not lie in π^e o, of value −e.

### Examples

J₀ over a field, whose lattices are the chain U(zero, β) and whose numbers of conditions are n·rank v; Δ_ℓ over ℤ, whose numbers of conditions count the images of ℤ^κ modulo powers of ℓ and whose orders are the ℓ-adic orders.

### Dependencies

10.1 uses LogVolumesOfLabelledMatricesAndTheirModels 3.4, LogVolumesOfLabelledMatricesAndTheirModels 4.1, LogVolumesOfLabelledMatricesAndTheirModels 4.2, LogVolumesOfLabelledMatricesAndTheirModels 6.1, LogVolumesOfLabelledMatricesAndTheirModels 6.3, LogVolumesOfLabelledMatricesAndTheirModels 8.1 and LogVolumesOfLabelledMatricesAndTheirModels 8.3, DimensionModulesAndDefinableSubspaces §1.2, DimensionModulesAndDefinableSubspaces §2.1, DimensionModulesAndDefinableSubspaces §3.1, DimensionModulesAndDefinableSubspaces §3.2, DimensionModulesAndDefinableSubspaces §3.3, DimensionModulesAndDefinableSubspaces §4.1, DimensionModulesAndDefinableSubspaces §7.1 and DimensionModulesAndDefinableSubspaces §7.3, and DimensionModulesAndDefinableSubspacesPartII §13.1. 10.2 uses 10.1, LatticeSystemsAtAPlaceAndIntegralStructures 1.1, LatticeSystemsAtAPlaceAndIntegralStructures 1.3 and LatticeSystemsAtAPlaceAndIntegralStructures 1.4, LogVolumesOfLabelledMatricesAndTheirModels 3.4 and LogVolumesOfLabelledMatricesAndTheirModels 4.1, and DimensionModulesAndDefinableSubspaces §3.2 and DimensionModulesAndDefinableSubspaces §7.3. 10.3 uses 10.1, 10.2, LatticeSystemsAtAPlaceAndIntegralStructures 2.2, DimensionModulesAndDefinableSubspaces §3.1 and DimensionModulesAndDefinableSubspaces §3.2. 10.4 uses 10.1, 10.2, LogVolumesOfLabelledMatricesAndTheirModels 6.3, LogVolumesOfLabelledMatricesAndTheirModels 7.1, LogVolumesOfLabelledMatricesAndTheirModels 8.1 and LogVolumesOfLabelledMatricesAndTheirModels 8.3, and DimensionModulesAndDefinableSubspaces §1.1, DimensionModulesAndDefinableSubspaces §2.1, DimensionModulesAndDefinableSubspaces §3.3 and DimensionModulesAndDefinableSubspaces §7.3. The Checks also use LogVolumesOfLabelledMatricesAndTheirModels 6.1 (the examples J₀ and Δ_ℓ) and LatticeSystemsAtAPlaceAndIntegralStructures 1.2 (the lattice system of a discrete valuation ring, in the Checks of 10.2).

## Layer 11: Segments in one frame and windows of labels

Throughout, (C, U, Φ) is a realisation of f and P its lattice system at a place (10.2). A renaming g ∈ 𝒢 is fixed, and U[a] = U(frame_g(a)) for a ∈ V.

### 11.1 Inclusions along a segment in one frame

Prove, for b, p, q ∈ V and every r on the segment from p to q:

- (a) (U[b] ⊔ U[p]) ⊓ (U[b] ⊔ U[q]) ≤ U[b] ⊔ U[r];
- (b) U[b] ⊓ U[r] ≤ (U[b] ⊓ U[p]) ⊔ (U[b] ⊓ U[q]).

At b = r, (a) gives (U[r] ⊔ U[p]) ⊓ (U[r] ⊔ U[q]) = U[r].

Lean: `ConvexLogVolumeFunction.Realisation.frame_inclusions_of_mem_segment`, for every realisation and every renaming g, with X ⊔ Y = 1X + Y and X ⊓ Y = X ∩ 1⁻¹Y.

Route:

- The lattices of arity one with val form a lattice with a positive valuation (DimensionModulesAndDefinableSubspaces §4.1(a)), and val U[a] is the shift of a (10.1(a) and LogVolumesOfLabelledMatricesAndTheirModels §4.2), a linear function on V.
- (a) U[a_0] ⊔ U[a_1] ⊔ U[a_2] ⊔ U[a_3] = (1 1 1)(U[a_1] × U[a_2] × U[a_3]) + U[a_0], by comparing points (DimensionModulesAndDefinableSubspaces §§2.4 and 3.2). Its value is convex in (a_0, …, a_3) by 10.1(c) with κ = 3 and ρ = 1, and 9.2(a) applies.
- (b) U[a_0] ⊓ U[a_1] ⊓ U[a_2] ⊓ U[a_3] = U[a_0] ∩ c⁻¹(U[a_1] × U[a_2] × U[a_3]) for the column c = (1, 1, 1)ᵀ, by points. Write β_i for the shift of a_i. By (P6) of DimensionModulesAndDefinableSubspaces §1.1, val of this meet equals β_0 + β_1 + β_2 + β_3 − val(c·U[a_0] + U[a_1] × U[a_2] × U[a_3]). The subtracted term is convex by 10.1(c) with κ = 1 and ρ = 3, and β_0 + β_1 + β_2 + β_3 is linear in (a_0, …, a_3), so the difference is concave (Mathlib `LinearMap.concaveOn`, `ConcaveOn.sub`), and 9.2(b) applies.

(LSABC26, New/Model/Gaussian/LogVolume/Realization.lean: sup_inf_sup_le_of_mem_segment and inf_le_inf_sup_inf_of_mem_segment.)

*Needs:* §§9.2 and 10.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; DimensionModulesAndDefinableSubspaces §1.1; DimensionModulesAndDefinableSubspaces §2.4; DimensionModulesAndDefinableSubspaces §3.2; DimensionModulesAndDefinableSubspaces §4.1; Mathlib `LinearMap.concaveOn`, `ConcaveOn.sub`.

**Checks.**

- *J₀.* U[a] = U(zero, β_a) for the shift β_a of a (10.1, Checks), so (a) reads min(max(β_b, β_p), max(β_b, β_q)) ≤ max(β_b, β_r) in the chain of the U(zero, β): the case m = 1 of the diagonal model of 9.2, Checks.

### 11.2 Windows of labels

For a label p and n ∈ ℕ, the *window of p at depth n* is win_n(p) = win_(0,n)(U(p)) = (o ⊓ U(p)) ⊔ B_n (LatticeSystemsAtAPlaceAndIntegralStructures §2.1), and win(p) = (win_n(p))_n is a sequence of arity one. Prove:

- (a) B_n ≤ win_n(p) ≤ o, win_n(p) = o ⊓ (U(p) ⊔ B_n), and val win_n(p) = pair_f(p, −n) − pair_f(p, 0).
- (b) win(0) is the constant sequence o, and β ↦ win(x, β) is increasing. For fixed x, t and n, β ↦ win_n(t·(x, β)) is continuous.
- (c) *In one frame.* For c on the segment from a to a′ and every n, win_n(frame_g(a)) ⊓ win_n(frame_g(a′)) ≤ win_n(frame_g(c)) ≤ win_n(frame_g(a)) ⊔ win_n(frame_g(a′)).
- (d) t ↦ win(t·p) is decreasing on t ≥ 0.

Lean: `ConvexLogVolumeFunction.Realisation.labelWindow` for win_n(p), and `ConvexLogVolumeFunction.Realisation.windowOf` for the windows win_(s,n) of LatticeSystemsAtAPlaceAndIntegralStructures §2.1 in the lattice system at a place of a realisation, with π^(−s) = Φ(s, 1).

Route:

- (a) LatticeSystemsAtAPlaceAndIntegralStructures §2.1(a) and (d) with s = 0, and 10.2(b).
- (b) LatticeSystemsAtAPlaceAndIntegralStructures §2.1(b) gives win_(0,n)(B_0) = B_0. Windows are monotone and continuous (LatticeSystemsAtAPlaceAndIntegralStructures §2.1(c)), U is monotone, and β ↦ U(t·x, tβ) is continuous (10.1(b)).
- (c) frame_g(0, −n) = (zero, −n) (LogVolumesOfLabelledMatricesAndTheirModels §4.2(a)) and U(zero, −n) = B_n (10.2(b)). So 11.1(a), with its point b taken to be (0, −n) and its segment from p to q the segment from a to a′, gives (U[a] ⊔ B_n) ⊓ (U[a′] ⊔ B_n) ≤ U[c] ⊔ B_n; cut by o and use the second form of (a). 11.1(b), with its point b taken to be (0, 0), where U[(0, 0)] = o, gives o ⊓ U[c] ≤ (o ⊓ U[a]) ⊔ (o ⊓ U[a′]); join with B_n.
- (d) Write p = frame_g(a) (LogVolumesOfLabelledMatricesAndTheirModels §4.2(a)), so t·p = frame_g(t·a). For 0 ≤ s ≤ t, s·a lies on the segment from 0 to t·a, and win(frame_g(0)) = win(0) = o lies above win(t·p) by (a). So (c) gives win_n(t·p) = o ⊓ win_n(t·p) ≤ win_n(s·p).

(LSABC26, New/Model/Gaussian/Model/Steps.lean: layers, layer_mem_uIcc, layers_zero, monotone_layers and antitone_layers.)

*Needs:* §§10.1, 10.2 and 11.1; LatticeSystemsAtAPlaceAndIntegralStructures 2.1; LogVolumesOfLabelledMatricesAndTheirModels 4.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2.

**Checks.**

- *Windows of path-free labels.* For J₀ and Δ_ℓ, win_n(x, β) = U(zero, max(min(β, 0), −n)), of value max(min(β, 0), −n) = max(β, −n) − max(β, 0), as (a) says.
- *The segment is needed in (c).* For J₀, a = (0, 0), a′ = (0, −1), c = (0, −2) = 2a′ − a, which is not on the segment, and n = 2: the windows are o, B_1 and B_2, and B_2 does not lie above o ⊓ B_1 = B_1.
- *(d) for J₀.* For β < 0, win_n(t·(x, β)) = U(zero, max(tβ, −n)), which decreases with t and is B_n once t ≥ n/(−β).

### Examples

The windows of the labels (zero, β) and their values max(β, −n) − max(β, 0); the lattices of one frame of J₀, a chain on which the inclusions are inequalities between maxima and minima.

### Dependencies

11.1 uses 9.2, 10.1, LogVolumesOfLabelledMatricesAndTheirModels 4.2, DimensionModulesAndDefinableSubspaces §1.1, DimensionModulesAndDefinableSubspaces §2.4, DimensionModulesAndDefinableSubspaces §3.2 and DimensionModulesAndDefinableSubspaces §4.1. 11.2 uses 10.1, 10.2, 11.1, LatticeSystemsAtAPlaceAndIntegralStructures 2.1, LogVolumesOfLabelledMatricesAndTheirModels 4.1 and LogVolumesOfLabelledMatricesAndTheirModels 4.2. The Checks of 11.1 also use the diagonal model of 9.2.

## Layer 12: Step lattices

Throughout, (C, U, Φ) is a realisation of f, P its lattice system at a place, and windows are those of 11.2.

### 12.1 Step lattices as limits of windows

Prove, for every label p = (x, α):

- (a) The net t ↦ win(t·p), t ∈ ℝ≥0, t → ∞, converges depth by depth. Its limit Λ(p) = (Λ_n(p))_n, the sequence of *step lattices* of p, has as Λ_n(p) the greatest lower bound of the win_n(t·p), t ≥ 0. So B_n ≤ Λ_n(p) ≤ win_n(t·p) for every t ≥ 0.
- (b) Λ(c·p) = Λ(p) for every real c > 0.
- (c) β ↦ Λ(x, β) is increasing, and it is continuous from the right: if a sequence Y of arity one has Y ≤ Λ(x, β) for every β > α, then Y ≤ Λ(x, α).
- (d) val Λ_n(p) is the limit as t → ∞, and the infimum over t ≥ 0, of pair_f(t·p, −n) − pair_f(t·p, 0). So val Λ_n(p) does not depend on the realisation.

Lean: `ConvexLogVolumeFunction.Realisation.IsWindowLimit`, which says that a sequence is the limit of the windows of the labels frame_g(t·a), and `ConvexLogVolumeFunction.Realisation.exists_isWindowLimit` for (a): the limit exists and is, at each depth, the greatest lower bound of the windows.

Route:

- (a) t ↦ win(t·p) is decreasing (11.2(d)) over the directed set ℝ≥0, between the balls and o (11.2(a)). LatticeSystemsAtAPlaceAndIntegralStructures §3.2 gives the limit and the greatest lower bound.
- (b) t·(c·p) = (tc)·p (LogVolumesOfLabelledMatricesAndTheirModels §4.1(a)) and {tc : t ≥ 0} is ℝ≥0, so both greatest lower bounds are taken over the same windows.
- (c) Monotone by 11.2(b) and (a). For right continuity fix t and n. For β > α, Y_n ≤ Λ_n(x, β) ≤ win_n(t·(x, β)) by (a). β ↦ win_n(t·(x, β)) is continuous (11.2(b)), and the order of the lattices of arity one is closed (ContinuousRankLatticesAndFiltrationsPartIII §§1.1(c) and 2.2(e), with DimensionModulesAndDefinableSubspaces §4.1(c)). So Y_n ≤ win_n(t·(x, α)) for every t, and (a) gives Y_n ≤ Λ_n(x, α).
- (d) val is continuous (DimensionModulesAndDefinableSubspaces §1.2(c)) and decreasing along the decreasing net; 11.2(a).

(LSABC26, New/Model/Gaussian/Model/Steps.lean: stepLattice, tendsto_layers, stepLattice_smul, stepLattice_le and le_stepLattice. The greatest lower bound in (a) and (d) are this roadmap's.)

*Needs:* §§10.1 and 11.2; LogVolumesOfLabelledMatricesAndTheirModels 4.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; LatticeSystemsAtAPlaceAndIntegralStructures 3.2; DimensionModulesAndDefinableSubspaces §1.2; DimensionModulesAndDefinableSubspaces §4.1; ContinuousRankLatticesAndFiltrationsPartIII §1.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2; Mathlib `NNReal`, `Filter.atTop`, `le_of_tendsto_of_tendsto'`.

**Checks.**

- *Path-free step lattices.* For J₀ and Δ_ℓ, Λ(x, β) is the constant sequence o for β ≥ 0 and the sequence of balls (B_n)_n for β < 0 (11.2, Checks).
- *The limit is needed.* For p = (zero, −1/2) and n = 1, win_1(p) = U(zero, −1/2) has value −1/2, while Λ_1(p) = B_1 has value −1.
- *Right, not left, continuity.* β ↦ Λ(zero, β) is the sequence of balls for β < 0 and the constant sequence o for β ≥ 0: continuous from the right at 0 and not from the left.
- *(d) for J₀.* pair(t·(x, β), −n) − pair(t·(x, β), 0) = max(tβ, −n) − max(tβ, 0) tends to 0 for β ≥ 0 and to −n for β < 0, the values of o and B_n. At β = −1/4 and n = 1 the difference is −t/4 for t ≤ 4, already −1/2 at t = 2, and −1 from t = 4 on.

### 12.2 Step lattices in one frame

Prove: for a, b ∈ V and c = s·a + s′·b with reals s, s′ ≥ 0 and s + s′ > 0, and every n,

    Λ_n(frame_g(a)) ⊓ Λ_n(frame_g(b)) ≤ Λ_n(frame_g(c)) ≤ Λ_n(frame_g(a)) ⊔ Λ_n(frame_g(b)).

Lean: `ConvexLogVolumeFunction.Realisation.IsWindowLimit.cone_inclusions`.

Route: put λ = s + s′. Then c/λ lies on the segment from a to b, and Λ(frame_g(c)) = Λ(λ·frame_g(c/λ)) = Λ(frame_g(c/λ)) (12.1(b) and LogVolumesOfLabelledMatricesAndTheirModels §4.2(a)). For each t ≥ 0, t·c/λ lies on the segment from t·a to t·b, so 11.2(c) bounds win_n(t·frame_g(c/λ)) by the meet and the join of win_n(t·frame_g(a)) and win_n(t·frame_g(b)). Let t → ∞: ⊔ and ⊓ are continuous (DimensionModulesAndDefinableSubspaces §1.2(c)), and the order is closed (ContinuousRankLatticesAndFiltrationsPartIII §§1.1 and 2.2).

(LSABC26, New/Model/Gaussian/Model/Steps.lean, stepLattice_add_mem_uIcc, for c = a + b. The cone is this roadmap's.)

*Needs:* §§11.2 and 12.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; DimensionModulesAndDefinableSubspaces §1.2; ContinuousRankLatticesAndFiltrationsPartIII §1.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2; Mathlib `le_of_tendsto_of_tendsto'`.

**Checks.**

- *s = s′ = 0 is excluded.* For a = b = (0, −1), Λ(frame_g(a)) = Λ(frame_g(b)) is the sequence of balls, while c = 0 gives Λ(0), the constant sequence o, which does not lie below B_1 at depth 1.
- *A sum of opposite shifts.* For a = (0, 1), b = (0, −1) and J₀, Λ(frame_g(a)) is o, Λ(frame_g(b)) the balls, and Λ(frame_g(s·a + s′·b)) is o for s ≥ s′ and the balls for s < s′: between the two in every case.

### 12.3 Step lattices are rays

Prove that Λ(p) is a ray of P (LatticeSystemsAtAPlaceAndIntegralStructures §3.1) for every label p: win_(s,n)(Λ_(s+n+l)(p)) = Λ_n(p) for all s, l, n ∈ ℕ.

Lean: `ConvexLogVolumeFunction.Realisation.IsWindowLimit.isRayOf`, with rays of the lattice system at a place of a realisation written `ConvexLogVolumeFunction.Realisation.IsRayOf`.

Route:

- For q = (s, l) ∈ ℕ² and every label (y, γ), D_q win(y, γ) = win(y, γ + s). Indeed (D_q win(y, γ))_n = win_(s,n)(win_(0,s+n+l)(U(y, γ))) = win_(s,n)(U(y, γ)) (LatticeSystemsAtAPlaceAndIntegralStructures §2.1(f)), and win_(s,n)(U(y, γ)) = (o ⊓ π^(−s)U(y, γ)) ⊔ B_n = win_n(y, γ + s) by 10.2(a).
- Let p = (x, α). D_q is continuous (LatticeSystemsAtAPlaceAndIntegralStructures §3.1(a)), so D_q Λ(p) is the limit of win(t·x, tα + s) as t → ∞. As win(t·x, tα) ≤ win(t·x, tα + s) (11.2(b)), Λ(p) ≤ D_q Λ(p).
- For β > α, tα + s ≤ tβ once t ≥ s/(β − α), so D_q Λ(p) ≤ Λ(x, β) by 11.2(b) and the closed order (ContinuousRankLatticesAndFiltrationsPartIII §§1.1 and 2.2). By 12.1(c), D_q Λ(p) ≤ Λ(p).

(LSABC26, New/Model/Gaussian/Model/Steps.lean, isRay_stepLattice.)

*Needs:* §§10.2, 11.2 and 12.1; LatticeSystemsAtAPlaceAndIntegralStructures 2.1; LatticeSystemsAtAPlaceAndIntegralStructures 3.1; ContinuousRankLatticesAndFiltrationsPartIII §1.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2; Mathlib `le_of_tendsto_of_tendsto`, `le_of_tendsto_of_tendsto'`, `Filter.Tendsto.eventually_ge_atTop`.

**Checks.**

- *Path-free labels.* The constant sequence o and the sequence of balls are rays (LatticeSystemsAtAPlaceAndIntegralStructures §3.1(b)).
- *Windows are not rays.* win(zero, −1/2) has value −1/2 at every depth n ≥ 1, while a ray A has val A_n = n·val A_1 (LatticeSystemsAtAPlaceAndIntegralStructures §3.1(c)).

### Examples

The step lattices of the labels (zero, β): o for β ≥ 0 and the balls for β < 0, with the jump at 0 from the left; the step lattices in one frame of J₀ along the cone of (0, 1) and (0, −1).

### Dependencies

12.1 uses 10.1, 11.2, LogVolumesOfLabelledMatricesAndTheirModels 4.1 and LogVolumesOfLabelledMatricesAndTheirModels 4.2, LatticeSystemsAtAPlaceAndIntegralStructures 3.2, DimensionModulesAndDefinableSubspaces §1.2 and DimensionModulesAndDefinableSubspaces §4.1, and ContinuousRankLatticesAndFiltrationsPartIII §1.1 and ContinuousRankLatticesAndFiltrationsPartIII §2.2. 12.2 uses 11.2, 12.1, LogVolumesOfLabelledMatricesAndTheirModels 4.2, DimensionModulesAndDefinableSubspaces §1.2, ContinuousRankLatticesAndFiltrationsPartIII §1.1 and ContinuousRankLatticesAndFiltrationsPartIII §2.2. 12.3 uses 10.2, 11.2, 12.1, LatticeSystemsAtAPlaceAndIntegralStructures 2.1 and LatticeSystemsAtAPlaceAndIntegralStructures 3.1, and ContinuousRankLatticesAndFiltrationsPartIII §1.1 and ContinuousRankLatticesAndFiltrationsPartIII §2.2.

## Layer 13: Steps of labels

Throughout, (C, U, Φ) is a realisation of f and P its lattice system at a place. Rays(P) is the module of rays of P (LatticeSystemsAtAPlaceAndIntegralStructures §4.1), a dimension module over O, with ⊥ the sequence of balls, ⊤ the constant sequence o, and dim A = val A_1 + #ι.

### 13.1 Steps

The *step* of a label p is step(p) = Λ(p), a subspace of arity one of Rays(P) (12.3). Prove:

- (a) β ↦ step(x, β) is increasing. If a subspace Z of arity one of Rays(P) lies below step(x, β) for every β > α, then Z ≤ step(x, α). step(c·p) = step(p) for every real c > 0.
- (b) step(0) = ⊤. For every real β, step(zero, β) = ⊤ if β ≥ 0 and step(zero, β) = ⊥ if β < 0. If pair_f((y, γ), γ) = γ for every label (y, γ), then step(y, γ) = step(zero, γ) for every label.
- (c) step(ψ·p) = ψ·step(p) for every ψ ∈ S, where ψ acts on Rays(P) through the symmetry Φ(0, ψ) of P (10.2(c) and LatticeSystemsAtAPlaceAndIntegralStructures §4.3).
- (d) *In one frame.* For c = s·a + s′·b as in 12.2, step(frame_g(a)) ⊓ step(frame_g(b)) ≤ step(frame_g(c)) ≤ step(frame_g(a)) ⊔ step(frame_g(b)), with the meet and the join of Rays(P).

Route:

- (a) Rays are ordered depth by depth (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(b)); 12.1(b) and (c).
- (b) All windows of 0 are o (11.2(b)). For β ≥ 0, U(zero, tβ) lies above o (10.1(d)), so every window of t·(zero, β) is o. For β < 0 and t ≥ n/(−β), U(zero, tβ) lies below B_n, so win_n(t·(zero, β)) = B_n. The last claim is 10.1(e).
- (c) Φ(0, ψ) is a symmetry of P (10.2(c)). It commutes with windows (LatticeSystemsAtAPlaceAndIntegralStructures §2.1(g)), sends U(t·p) to U(ψ·(t·p)) = U(t·(ψ·p)) (10.2(c) and LogVolumesOfLabelledMatricesAndTheirModels §4.1(a)), and is continuous (DimensionModulesAndDefinableSubspaces §7.3(b)). So it sends the limit Λ(p) to Λ(ψ·p).
- (d) The meet of two rays lies below their meet depth by depth, and their join above their join depth by depth (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c)); then 12.2.

(LSABC26, New/Model/Gaussian/Model/Steps.lean: step, monotone_step, le_step, step_smul and step_add_mem_uIcc; step(0) = ⊤ appears inside one_le_dim_step_add_dim_step. (b) for β ≠ 0 and the cone in (d) are this roadmap's.)

*Needs:* §§10.1, 10.2, 11.2, 12.1, 12.2 and 12.3; LatticeSystemsAtAPlaceAndIntegralStructures 2.1; LatticeSystemsAtAPlaceAndIntegralStructures 4.1; LatticeSystemsAtAPlaceAndIntegralStructures 4.3; LogVolumesOfLabelledMatricesAndTheirModels 4.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; DimensionModulesAndDefinableSubspaces §7.3.

**Checks.**

- *Path-free steps.* For J₀ and Δ_ℓ, step(x, β) is ⊤, of dimension 1, for β ≥ 0, and ⊥, of dimension 0, for β < 0: dim ⊤ = val B_0 + 1 = 1 and dim ⊥ = val B_1 + 1 = 0.
- *(d) is weaker than 12.2.* The meet of two rays in Rays(P) lies below their meet depth by depth, and their join above their join depth by depth (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c)). So the depthwise inclusions of 12.2 give (d), and (d) does not give them back where the two differ. They do differ: in arity two of the lattice system of a discrete valuation ring 𝒪 with fraction field F, uniformiser ϖ, V = F and o = 𝒪, the rays of the lines F·(1, 0) and F·(1, ϖ) have at depth 1 the depthwise join 𝒪·(1, 0) + ϖ·𝒪², of value −1, while their join in the module of rays is the greatest ray, whose member at depth 1 is 𝒪², of value 0 (LatticeSystemsAtAPlaceAndIntegralStructures §4.1, Checks).

### 13.2 The dimension formula and bounds for steps

Prove, for labels p and (x, β), a ∈ V and n ∈ ℕ:

- (a) val Λ_n(p) = n·(dim step(p) − 1), and dim step(p) = 1 + lim_(t→∞) (pair_f(t·p, −1) − pair_f(t·p, 0)). So the dimension of a step does not depend on the realisation.
- (b) 1 ≤ dim step(frame_g(a)) + dim step(frame_g(−a)).
- (c) pair_f(c·p, 0) − pair_f(c·p, −n) ≤ n·(1 − dim step(p)) for every real c > 0, in particular for c = 1.
- (d) dim step(x, β) ≤ pair_f((x, β + 1), 0).

Lean: `ConvexLogVolumeFunction.Realisation.IsWindowLimit.value_eq_mul_and_tendsto_pairVol` for (a), with dim step(p) − 1 = val Λ_1(p), and `ConvexLogVolumeFunction.Realisation.IsWindowLimit.one_le_add_of_neg` for (b).

Route:

- (a) val A_n = n·(dim A − #ι) for a ray A (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(b)), and 12.1(d) at n = 1.
- (b) 0 = a + (−a), so 13.1(d) with s = s′ = 1 gives ⊤ = step(0) ≤ step(frame_g(a)) ⊔ step(frame_g(−a)) (13.1(b)). dim ⊤ = 1, and dim is modular, increasing and 0 at ⊥ on the subspaces of arity one of the dimension module Rays(P) (DimensionModulesAndDefinableSubspaces §4.1(a)), so dim(A ⊔ B) ≤ dim A + dim B (ContinuousRankLatticesAndFiltrationsPartIII §2.3(b)).
- (c) val Λ_n(p) ≤ val win_n(c·p) (12.1(a) at t = c), and 11.2(a) with (a).
- (d) (c) at n = 1 and c = 1, with pair_f(p, 0) ≥ 0 and pair_f((x, β), −1) + 1 = pair_f((x, β + 1), 0) (LogVolumesOfLabelledMatricesAndTheirModels §6.3(a)).

(LSABC26, New/Model/Gaussian/Model/Steps.lean: one_le_dim_step_add_dim_step, dim_step_le and pairLogVolume_sub_le. The formula (a) and the dilations in (c) are this roadmap's.)

*Needs:* §§11.2, 12.1 and 13.1; LatticeSystemsAtAPlaceAndIntegralStructures 4.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; LogVolumesOfLabelledMatricesAndTheirModels 6.3; DimensionModulesAndDefinableSubspaces §4.1; ContinuousRankLatticesAndFiltrationsPartIII §2.3.

**Checks.**

- *J₀.* With pair_(J₀)((x, β), r) = max(β, r) and the steps of 13.1, Checks: (b) reads 1 ≤ [β ≥ 0] + [β ≤ 0]; (d) reads [β ≥ 0] ≤ max(β + 1, 0); (c) at c = 1 reads max(β, 0) − max(β, −n) ≤ n·[β < 0], with equality for β ≥ 0 and for β ≤ −n. (a) gives 1 + lim (max(tβ, −1) − max(tβ, 0)), which is 1 for β ≥ 0 and 0 for β < 0.
- *The shift by one in (d) is needed.* For J₀ and β = 0, dim step(x, 0) = 1 while pair_(J₀)((x, 0), 0) = 0; with the shift, max(1, 0) = 1.

### 13.3 Numbers of conditions on products of step lattices

Let v be a ρ × κ matrix over O, p_i (i ∈ κ) labels, n ∈ ℕ and D a lattice of arity ρ with B_n(ρ) ≤ D. Let A = ∏_i step(p_i), a subspace of arity κ of Rays(P), and A_n its lattice at depth n. Prove:

- (a) A_n = ∏_i Λ_n(p_i).
- (b) cond(o^κ ⊓ ∏_i U(t·p_i); v, D) → cond(A_n; v, D) as t → ∞.
- (c) For D = ∏_j U(q_j) with labels q_j = (y_j, γ_j), the numbers on the left of (b) are the differences of values of f of 10.3(c):

      cond(A_n; v, ∏_j U(q_j)) = lim_(t→∞) (f([[1; v] | 1], (0, (t·p, q))) − f([1 | 1], (0, t·p))) − Σ_j γ_j.

  So cond(A_n; v, ∏_j U(q_j)) does not depend on the realisation.

Lean: `ConvexLogVolumeFunction.Realisation.tendsto_vol_sub_vol_of_isWindowLimit` for (c), with the labels p_i = frame_(g_i)(a_i), each in its own frame, and the hypothesis B_n(ρ) ≤ D read coordinatewise, B_n ≤ U(q_j) for every j.

Route:

- (a) A ↦ A_n is lax (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(b)), and lax maps keep boxes (DimensionModulesAndDefinableSubspaces §7.1(b)).
- (b) win_(0,n) is lax (LatticeSystemsAtAPlaceAndIntegralStructures §2.1(c)), so win_(0,n)(∏_i U(t·p_i)) = ∏_i win_n(t·p_i), which tends to ∏_i Λ_n(p_i) as boxes depend continuously on their sides (DimensionModulesAndDefinableSubspaces §4.4(b); Mathlib `tendsto_pi_nhds`). cond(·; v, D) is continuous (DimensionModulesAndDefinableSubspaces §1.2(c)). Finally cond(win_(0,n)(X); v, D) = cond(o^κ ⊓ X; v, D), as v((o^κ ⊓ X) ⊔ B_n(κ)) + D = v(o^κ ⊓ X) + D when B_n(ρ) ≤ D (LatticeSystemsAtAPlaceAndIntegralStructures §1.3(c)).
- (c) 10.3(c), and (b).

(LSABC26, New/Model/Gaussian/Model/Steps.lean, tendsto_conditions. (c) is this roadmap's.)

*Needs:* §§10.3, 11.2, 12.1 and 13.1; LogVolumesOfLabelledMatricesAndTheirModels 4.2; LatticeSystemsAtAPlaceAndIntegralStructures 1.3; LatticeSystemsAtAPlaceAndIntegralStructures 2.1; LatticeSystemsAtAPlaceAndIntegralStructures 2.2; LatticeSystemsAtAPlaceAndIntegralStructures 4.1; DimensionModulesAndDefinableSubspaces §1.2; DimensionModulesAndDefinableSubspaces §4.4; DimensionModulesAndDefinableSubspaces §7.1; Mathlib `tendsto_pi_nhds`.

**Checks.**

- *B_n(ρ) ≤ D is needed.* For J₀, κ = ρ = 1, v = (1), p = (zero, −1), n = 1 and D = B_2: for t ≥ 0, o ⊓ U(zero, −t) = U(zero, −t), and its count max(−t, −2) + 2 is 0 for t ≥ 2. But A_1 = B_1 and cond(B_1; (1), B_2) = −1 + 2 = 1.
- *Path-free labels.* For J₀ and Δ_ℓ, with T the set of the i whose label has a shift ≥ 0, A_n is o in the coordinates of T and B_n off T, and cond(A_n; v, B_n(ρ)) = cond(o^T; v_T, B_n(ρ)): n·rank v_T for J₀, and log_ℓ #(image of ℤ^T in (ℤ/ℓ^n)^ρ under v_T) for Δ_ℓ (10.3, Checks).

### 13.4 Homogeneous convex log volumes

Let f satisfy (H) (LogVolumesOfLabelledMatricesAndTheirModels §6.4), and let v, p_i and A be as in 13.3. Prove:

- (a) cond(o^κ; v, ∏_j U(c·q_j)) = c·cond(o^κ; v, ∏_j U(q_j)) for every real c > 0 and all labels q_j.
- (b) cond(A_n; v, B_n(ρ)) = n·dim(v·A) for every n ∈ ℕ, where v·A is the image of A in Rays(P) (DimensionModulesAndDefinableSubspaces §3.4(b)), the limit ray of the sequence n ↦ vA_n + B_n(ρ) (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c)).

Lean: `ConvexLogVolumeFunction.Realisation.cond_eq_mul_dim_of_isHomogeneous` for (b), with (H) written `ConvexLogVolumeFunction.IsHomogeneous`, the balls B_n(ρ) given as boxes of the B_n, and v·A given by the convergence of the depth shifts of n ↦ vA_n + B_n(ρ) (`ConvexLogVolumeFunction.Realisation.IsLimitRayOf`).

Route:

- (a) By 10.3(a). The labels (0, c·q) are c·(0, q), as c·0 = 0 (LogVolumesOfLabelledMatricesAndTheirModels §§3.1(c) and 4.1); [v | 1] is surjective, and (H) applies.
- (b) Put N(n) = cond(A_n; v, B_n(ρ)). By 13.3(b) and 10.3(b), N(n) is the limit as t → ∞ of a difference of two numbers of conditions on o^κ, with the labels (t·p, (zero, −n)) and t·p. At (m·t, m·n) these labels are m times those at (t, n). So (a) multiplies the difference by m, and in the limit N(m·n) = m·N(n) for every integer m ≥ 1 (Mathlib `Filter.Tendsto.const_mul_atTop`, `tendsto_nhds_unique`). Hence N(m)/m = N(1) for m ≥ 1, and N(m)/m → dim(v·A) (LatticeSystemsAtAPlaceAndIntegralStructures §4.2) gives N(1) = dim(v·A). N(0) = 0, as v maps o^κ into o^ρ (LatticeSystemsAtAPlaceAndIntegralStructures §1.3(b)).

Only (H) is used; the tail bounds of LogVolumesOfLabelledMatricesAndTheirModels §6.4 are not.

(LSABC26, New/Model/Gaussian/Model/Steps.lean: GaussianLogVolume.conditions_ball_smul, GaussianLogVolume.conditions_mul_depth and GaussianLogVolume.conditions_eq_mul, stated there for a homogeneous convex log volume with tail bounds.)

*Needs:* §§10.3 and 13.3; LatticeSystemsAtAPlaceAndIntegralStructures 1.3; LatticeSystemsAtAPlaceAndIntegralStructures 3.3; LatticeSystemsAtAPlaceAndIntegralStructures 4.1; LatticeSystemsAtAPlaceAndIntegralStructures 4.2; LogVolumesOfLabelledMatricesAndTheirModels 3.1; LogVolumesOfLabelledMatricesAndTheirModels 4.1; LogVolumesOfLabelledMatricesAndTheirModels 6.4; DimensionModulesAndDefinableSubspaces §3.4; Mathlib `Filter.Tendsto.const_mul_atTop`, `tendsto_nhds_unique`.

**Checks.**

- *J₀.* J₀ satisfies (H) (LogVolumesOfLabelledMatricesAndTheirModels §6.4, Checks). With T as in 13.3, Checks, N(n) = J₀([v_T | 1], (0, (zero, −n))) + n·#ρ = n·rank v_T, linear in n, so dim(v·A) = rank v_T. For v = (1 1) and both shifts ≥ 0, N(n) = n and dim(v·A) = 1, not the 2 of the two columns.
- *(H) is needed.* Δ_ℓ is not homogeneous (same Checks). For κ = ρ = 1, v = (ℓ) and p = (zero, 0), A = ⊤ and A_n = o, and N(n) = Δ_ℓ((ℓ 1), ((zero, 0), (zero, −n))) + n = max(−1, −n) + n = n − 1 for n ≥ 1. This is not n·dim(v·A) = n, although N(n)/n → 1 = dim(v·A), as LatticeSystemsAtAPlaceAndIntegralStructures §4.2 says. (a) fails too: cond(o; (ℓ), U(zero, −2)) = 1, while 2·cond(o; (ℓ), U(zero, −1)) = 0.

### Examples

The steps ⊤ and ⊥ of path-free labels and their dimensions 1 and 0; the counts n·rank v_T of J₀ on products of steps; the counts n − 1 of Δ_ℓ for v = (ℓ), which are not linear in n.

### Dependencies

13.1 uses 10.1, 10.2, 11.2, 12.1, 12.2, 12.3, LatticeSystemsAtAPlaceAndIntegralStructures 2.1, LatticeSystemsAtAPlaceAndIntegralStructures 4.1 and LatticeSystemsAtAPlaceAndIntegralStructures 4.3, LogVolumesOfLabelledMatricesAndTheirModels 4.1 and LogVolumesOfLabelledMatricesAndTheirModels 4.2, and DimensionModulesAndDefinableSubspaces §7.3. 13.2 uses 11.2, 12.1, 13.1, LatticeSystemsAtAPlaceAndIntegralStructures 4.1, LogVolumesOfLabelledMatricesAndTheirModels 4.2 and LogVolumesOfLabelledMatricesAndTheirModels 6.3, DimensionModulesAndDefinableSubspaces §4.1 and ContinuousRankLatticesAndFiltrationsPartIII §2.3. 13.3 uses 10.3, 11.2, 12.1, 13.1, LogVolumesOfLabelledMatricesAndTheirModels 4.2, LatticeSystemsAtAPlaceAndIntegralStructures 1.3, LatticeSystemsAtAPlaceAndIntegralStructures 2.1, LatticeSystemsAtAPlaceAndIntegralStructures 2.2 and LatticeSystemsAtAPlaceAndIntegralStructures 4.1, and DimensionModulesAndDefinableSubspaces §1.2, DimensionModulesAndDefinableSubspaces §4.4 and DimensionModulesAndDefinableSubspaces §7.1. 13.4 uses 10.3, 13.3, LatticeSystemsAtAPlaceAndIntegralStructures 1.3, LatticeSystemsAtAPlaceAndIntegralStructures 3.3, LatticeSystemsAtAPlaceAndIntegralStructures 4.1 and LatticeSystemsAtAPlaceAndIntegralStructures 4.2, LogVolumesOfLabelledMatricesAndTheirModels 3.1, LogVolumesOfLabelledMatricesAndTheirModels 4.1 and LogVolumesOfLabelledMatricesAndTheirModels 6.4, and DimensionModulesAndDefinableSubspaces §3.4. The Checks of Layer 13 also use LogVolumesOfLabelledMatricesAndTheirModels 6.1 and LogVolumesOfLabelledMatricesAndTheirModels 6.4 (J₀ and Δ_ℓ) and LatticeSystemsAtAPlaceAndIntegralStructures 4.1 (its Checks on joins of rays).

## Downstream consumers

- The Gaussian model of a homogeneous convex log volume with tail bounds over a field, whose subspaces are generated by the steps of labels, lies outside this roadmap. Its construction uses the steps (13.1), their dimensions (13.2) and the counts for homogeneous log volumes (13.4) (LSABC26, New/Model/Gaussian/Model/OfLogVolume.lean).
- The lattices at a prime of the adelic model, built from a family of log volumes at all primes, lie outside this roadmap. Their construction uses orders as inclusions with local coefficients (10.4(c)), the steps (13.1) and the counts on products of step lattices (13.3), with the integral structures of LatticeSystemsAtAPlaceAndIntegralStructures Layer 5 (LSABC26, New/Model/Adelic/Lattices/StepLattice.lean).

## Scope and ownership

This roadmap owns:

- realisations of a convex log volume, as triples of a calculus, lattices of labels and an action of shifts and symmetries, with the consequences of the value formula in every realisation (10.1);
- the lattice system at a place of a realisation, numbers of conditions on products of lattices as values of f, orders of scalars as inclusions, and the ideals of elements of order at least e (10.2–10.4);
- the inclusions forced by convex values of joins and meets in a lattice with a positive valuation (Layer 9);
- inclusions between lattices of one frame along segments, and windows of labels (Layer 11);
- step lattices of labels, their inclusions on cones in one frame, and the rays they form (Layer 12);
- steps of labels in the module of rays, their dimensions, and the numbers of conditions on products of steps, with their linearity for homogeneous convex log volumes (Layer 13).

Stated elsewhere and used here, not restated:

- LogVolumesOfLabelledMatricesAndTheirModels: coefficient paths and their dilations (§3.1), symmetries (§3.4), labels and their actions (§4.1), frames and convexity in the labels (§4.2), convex log volumes (§6.1), the line lemma (§6.2(a)), pair values and orders of scalars (§6.3), homogeneity (§6.4), families with local coefficients (§7.1), and the realisation in the completed calculus with the action of shifts and symmetries (§§8.1 and 8.3). 10.1(b) and (c) are the statements of §§8.1(b), 8.1(c) and 8.2 there, made for every realisation by the same routes.
- LatticeSystemsAtAPlaceAndIntegralStructures: lattice systems at a place (§1.1), the lattice system of a discrete valuation ring (§1.2, in the Checks of 10.2), balls (§1.3), symmetries (§1.4), windows (§2.1), numbers of conditions and the chain rule (§2.2), depth shifts and rays (§3.1), monotone nets of sequences (§3.2), limit rays (§3.3), the module of rays with its images as limit rays (§4.1), dimension as a growth rate (§4.2) and the action of symmetries on rays (§4.3).
- DimensionModulesAndDefinableSubspaces: submodule calculi and the rules (§1.1), the distance and continuity (§1.2), strict calculi (§2.1), points (§2.4), the lattice of subspaces (§3.1), products and boxes (§3.2), rules of calculation (§3.3), images (§3.4), the metric lattice of one arity (§4.1), continuity of boxes (§4.4), lax maps (§7.1) and exact maps (§7.3).
- DimensionModulesAndDefinableSubspacesPartII: log-volume functions and (V1) (§13.1).
- ContinuousRankLatticesAndFiltrationsPartIII: the closed order and continuity of ⊔ and ⊓ (§§1.1 and 2.2), subadditivity of an isotone valuation vanishing at the bottom (§2.3), and metric lattices with their order duals (§3.1).
- Mathlib: convex and concave functions, affine maps and segments, the nonnegative reals and limits along `Filter.atTop`, the product topology and the closed-order limit lemmas, ideals and their products. The pinned Tau Ceti has none of the objects of this roadmap (supplier contracts below).

Neighbours, with no statement taken from them:

- GaussianModelsFromPlanarPricesPartII (§§1.1–1.3 there) defines the steps St(γ, c, b) of rays γ in a realisation of a tag functional, as greatest lower bounds in a complete strict measured system, with tail and two-step laws. Its realisations, tag functionals and steps are other objects, and no comparison is stated.
- EntropyProfilesAndGaussianModelsPartII (Conventions there) uses the steps (F x)_a of L² filtrations in Gaussian models, another object.
- ReductiveGroupsPartII treats periodic lattice chains of a vector space over a local field; the lattices here are subspaces of a calculus with no ambient vector space, and no comparison is stated.

Outside this roadmap:

- The Gaussian model of a homogeneous convex log volume with tail bounds, and the lattices at the primes of the adelic model, lie outside this roadmap (Downstream consumers above); no roadmap states them.
- Reduction modulo π^n and the local pairing of lattice systems at a place are outside this roadmap and outside LatticeSystemsAtAPlaceAndIntegralStructures, whose scope names them as the subject of a second part of it.
- The existence of families of log volumes at all primes, and of convex log volumes whose values depend on the paths of the labels, are not stated here. Every explicit convex log volume of LogVolumesOfLabelledMatricesAndTheirModels ignores paths, so its steps are ⊤ and ⊥ (13.1(b)); no headline here depends on a path-dependent example.

## Exact supplier contracts

### From Mathlib

- `Analysis/Convex/Function.lean`: `ConvexOn`, `ConcaveOn`, `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `LinearMap.concaveOn`, `ConcaveOn.sub` and `neg_convexOn_iff`; `Analysis/Convex/Segment.lean`: `segment`; `Order/OrderDual.lean`: `OrderDual`; used in Layer 9 and 11.1.
- `Basic/NNReal/Defs.lean`: `NNReal`; `Order/Filter/AtTopBot/Defs.lean`: `Filter.atTop`; `Order/Filter/AtTopBot/Tendsto.lean`: `Filter.Tendsto.eventually_ge_atTop`; `Order/Filter/AtTopBot/Field.lean`: `Filter.Tendsto.const_mul_atTop`; used in Layers 12 and 13.
- `Topology/Order/OrderClosed.lean`: `le_of_tendsto_of_tendsto` and `le_of_tendsto_of_tendsto'`, for an order-closed topology; `Topology/Separation/Hausdorff.lean`: `tendsto_nhds_unique`; `Topology/Constructions.lean`: `tendsto_pi_nhds`; used in Layers 12 and 13.
- `Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromCols` and `Matrix.fromRows`, for [v | w] and [k; p]; used in Layer 10 and 13.3.
- `LinearAlgebra/AffineSpace/AffineMap.lean`: `AffineMap`, for val∘u affine in 9.2; `Algebra/Group/TypeTags/Basic.lean`: `Multiplicative`, for ℝ under addition in the action of 10.1; `RingTheory/Ideal/Defs.lean`: `Ideal`, with the product of ideals of `Algebra/Algebra/Operations.lean`, in 10.4(b). These serve the statements of the companion Lean file.

### From Tau Ceti

Nothing. The pinned Tau Ceti has no metric lattices in the sense of Layer 9, no calculi of subspaces, no lattice systems and no log volumes.

### From TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModels

- §3.1(c): dilations of coefficient paths, with c·zero = zero; used in 13.4.
- §3.4(a): symmetries fix zero and commute with dilations; used in 10.1 and 10.2.
- §4.1: labels, their partial order, the actions of S, of dilations and of raising, and their commutation; used in 10.1, 10.2, 11.2, 12.1, 13.1 and 13.4.
- §4.2: frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β), every label a frame value, and convexity in the labels; used in 10.1, 11.1, 11.2, 12.1, 12.2, 13.1, 13.2 and 13.3.
- §6.1: convex log volumes with (C1)–(C3), and (b), no convex log volume over the zero ring; used in 10.1. Its Checks (J₀ and Δ_ℓ) in the Checks of Layers 10–13.
- §6.2(a): a convex function F with F(t·w) ≤ t·γ for every real t is additive along w; used in 9.2.
- §6.3: pair values with (a), and orders of scalars with (b); used in 10.1, 10.4 and 13.2.
- §6.4: homogeneity (H); used in 13.4. Its Checks (J₀ homogeneous, Δ_ℓ not) in the Checks of 13.4.
- §7.1: families of log volumes at all primes with local coefficients, and (O); used in 10.4.
- §§8.1 and 8.3: the realisation in the completed calculus and the action of ℝ × S by exact maps, which make a realisation in the sense of 10.1; used in 10.1 and 10.4.
- The companion Lean file restates the definitions of its companion Lean file that the statements use with identical bodies (Conventions, Formal statements); six of them, `Alphabet`, `Alphabet.Space`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation` and `Alphabet.pathSum`, are definitions of EntropyProfilesAndGaussianModels (its §§1.1, 2.1 and 4.2) that it restates in turn. The clauses of `ConvexLogVolumeFunction.Realisation` are those of its existence statement of the realisation. Pair values, orders and (H) (§§6.3 and 6.4 of LogVolumesOfLabelledMatricesAndTheirModels), which it has in its README only, are written out as `ConvexLogVolumeFunction.pairVol`, `ConvexLogVolumeFunction.HasOrderAtLeast` and `ConvexLogVolumeFunction.IsHomogeneous`.

### From TauCetiRoadmap.LatticeSystemsAtAPlaceAndIntegralStructures

- §1.1: lattice systems at a place, the axioms (A1)–(A5); used in 10.2.
- §1.2: the lattice system of a discrete valuation ring, whose values lie in (1/d)ℤ; used in the Checks of 10.2.
- §1.3: balls, (a) values and π^s B_φ = B_(s+φ), (b) every matrix maps B_φ into B_φ, (c) balls are absorbed under a matrix; used in 10.2, 13.3 and 13.4.
- §1.4: symmetries of a lattice system at a place; used in 10.2.
- §2.1: windows, (a) the two forms and bounds, (b) windows of balls, (c) laxness, monotonicity and continuity, (d) values, (f) windows of windows, (g) symmetries commute with windows; used in 11.2, 12.3, 13.1 and 13.3.
- §2.2: numbers of conditions in a strict calculus and the chain rule (c); used in 10.3 and 13.3.
- §3.1: depth shifts, (a) their composition and continuity, rays, (b) the balls and o, (c) the identities of rays; used in 12.3.
- §3.2: monotone nets of sequences between the balls and o converge to their least upper or greatest lower bound; used in 12.1.
- §3.3: limit rays, (a) the limit ray of a sequence that every depth shift enlarges, or every depth shift shrinks, is the limit of its depth shifts; used in 13.4, where v·A is such a limit ray.
- §4.1: the module of rays, a dimension module, (a) ⊥ and ⊤, (b) the order depth by depth, val A_n = n·(dim A − #ι) and laxness of A ↦ A_n, (c) joins and meets of rays, and the image tA as the limit ray of n ↦ tA_n + B_n; used in 13.1, 13.2, 13.3 and 13.4.
- §4.2: dimension as the growth rate of numbers of conditions; used in 13.4.
- §4.3: symmetries act on rays by exact maps; used in 13.1.
- The companion Lean file restates its predicate of lattice systems at a place (§1.1) with identical body as `CalculusData.IsLatticeSystemAtPlace`, used in 10.2. Its companion definitions of balls, windows (§2.1), rays (§3.1) and limit rays (§3.3) are written for the lattice system at a place of a realisation, at π^(−s) = Φ(s, 1) and at the balls of one arity at the depths n ∈ ℕ, as `ConvexLogVolumeFunction.Realisation.depthBall`, `ConvexLogVolumeFunction.Realisation.windowOf`, `ConvexLogVolumeFunction.Realisation.IsRayOf` and `ConvexLogVolumeFunction.Realisation.IsLimitRayOf`. The windows equal its windows after unfolding and the identity of casts −((−s : ℤ) : ℝ) = s for s ∈ ℕ, as its window applies π at the integer −s; the limit rays are then its limit rays, and the rays its rays with the equation of sequences read depth by depth.

### From TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

- §1.1: submodule calculi, (P2), (P6), hom is a submodule, and the rules (a); used in 10.4 and 11.1.
- §1.2: the distance, (c) continuity of the two operations and of val, and completeness in every arity; used in 10.1, 12.1, 12.2 and 13.3.
- §2.1: strict calculi; used in 10.1 and 10.4.
- §2.4: the representation by points, for identities of subspaces proved by points; used in 11.1.
- §3.1: (a) the lattice of subspaces with A ⊔ B = 1A + B and A ⊓ B = A ∩ 1⁻¹B, (b) the empty arity; used in 10.1 and 10.3.
- §3.2: products, boxes, powers and direct sums; used in 10.1, 10.2, 10.3 and 11.1.
- §3.3: (a) and (b), rules of calculation; used in 10.1 and 10.4.
- §3.4(b): images, with least subspaces; used in 13.4.
- §4.1: (a) val modular and strictly increasing on the subspaces of one arity, (c) d a metric; used in 10.1, 11.1, 12.1 and 13.2.
- §4.4(b): boxes depend continuously on their sides; used in 13.3.
- §7.1: lax maps, (b) they keep boxes; used in 10.1 and 13.3.
- §7.3: exact maps, (a) lax, (b) isometries commuting with the operations, (c) their monoid; used in 10.1, 10.2, 10.4 and 13.1.
- The companion Lean file restates its definitions `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict` and `CalculusData.IsBox` with identical bodies.

### From TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII

- §13.1: log-volume functions and (V1), used in 10.1 to renumber the columns of a matrix with their labels.
- The companion Lean file restates its definitions `LogVolumeFunction` and `CalculusData.IsExactMap` with identical bodies, and `IsLabelIncreasing` of RealisationOfMatrixRankFunctionals, which (V1) uses.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- §1.1: (b) continuity of ⊔ and ⊓ and (c) the closed order, for a metric satisfying the sorting inequality; used in 12.1, 12.2 and 12.3.
- §2.2(e): the rank distance satisfies the sorting inequality of exponent 1; used in 12.1, 12.2 and 12.3.
- §2.3(b): val(a ⊔ b) ≤ val(a) + val(b) for an isotone valuation vanishing at the bottom; used in 13.2.
- §3.1: positive valuations and metric lattices, (a) comparable elements of equal value are equal, (c) the order dual with −val; used in Layer 9. The companion Lean file restates its definition `IsPositiveValuation` with identical body.

## References

- [LSABC26] L. Sernau (repository owner), with Claude; proof credited to L. Alpöge et al., with Claude. *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, a rewriting of the Lean proofs of the release of Alpöge et al., GitHub repository lsernau/abc-lean, commit 6b1a33c, 2026; machine-written and unrefereed. Files src/New/Model/Gaussian/LogVolume/Convexity.lean and Realization.lean, and src/New/Model/Gaussian/Model/Steps.lean; src/New/Model/Gaussian/Model/OfLogVolume.lean and src/New/Model/Adelic/Lattices/StepLattice.lean are named among the consumers. Locators only.
