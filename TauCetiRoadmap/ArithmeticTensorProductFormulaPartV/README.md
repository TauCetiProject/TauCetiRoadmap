# Roadmap: arithmetic tensor product formula, part V

**Summary.** The family of ten roadmaps to which this part belongs serves three end goals, each stated given named inputs: for an elliptic curve over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It reaches them through ArithmeticTensorProductFormulaPartIX, which closes the family's induction giving flats over ℚ in every dimension with three statements that earlier parts of the family state as hypotheses and this part proves: the barrier class of ArithmeticTensorProductFormulaPartIV, the mesh hypothesis of ArithmeticTensorProductFormulaPartVI where some ℝ^k with k ≥ 1 carries no flat over ℚ, and the orientation class of ArithmeticTensorProductFormulaPartVIII. The collection's formal proofs of the three end goals take the family's modular prices as a hypothesis, and its arithmetic statements, derived from flats over ℚ, enter the proof that the order of vanishing is at most the rank.

Layers 1–7 involve no tensor. A *class* 𝒞 of pseudometrics (ArithmeticTensorPricesPartII) gives on every nonempty finite set a closed set of Busemann convex pseudometrics with the crossing inequality, stable under pull-backs and positive multiples and admitting a point at every fraction of a segment. A member on an arbitrary set is a function whose finite pull-backs are all members. 𝒞 *excludes the k-cube* when the distance |s Δ t|^(1/2) on the subsets of {1, …, k} is not a member. The wire pseudometrics of dual-test prices over a field K form a class 𝒞_K, and ℝ^k lies in 𝒞_K exactly when ℝ^k carries a flat over K.

Headline theorems, for every class 𝒞:
- *A cube forces a flat.* If the distance of the k-cube is a member of 𝒞, every finite subset of ℝ^k with its Euclidean distance is a member. If 𝒞 excludes the k-cube, there is η > 0 such that every member d on the cube has |d(s, t)² − |s Δ t|| > η for some vertices s, t.
- *Gain and meshes.* Let k ≥ 1 and let 𝒞 exclude the k-cube. There are ρ < 1 and τ > 0 such that, whenever w > 0, d is a member on a finite group of exponent 2 that is concentrated at τ·w (for every a, the function x ↦ d(x, x + a)² has mean absolute deviation at most τ·w), and a_1, …, a_k have translation energy 𝔼_x d(x, x + a_i)² at most w, the translation energy of a_1 + ⋯ + a_k is at most ρ·k·w. And for every r there are 𝒞-meshes with arbitrarily many ports 2^e and at most 2^(e/r) involutive routes, in which some port lies at mean distance at most 3 from the ports whenever every route has length at most 1.
- *Frames.* Let k ≥ 1 and let 𝒞 exclude the (k + 1)-cube. For every η > 0 some finite frame of dimension k is η-valid for 𝒞.
- *The barrier.* Given a flat over ℚ on ℝ^k, there is no trip at any scale of dimension k. On the way, paid certificates are sound for every exact price over ℚ, and a thermal family read at the infinite place and at 2 forbids a cheap approximation of the return rail.

For 𝒞_ℚ the statements under cube exclusion assume something false wherever the flat exists, and the family uses them inside a proof by contradiction. They are not vacuous: the pull-backs of the distance of the real line form a class that excludes the k-cube for every k ≥ 2.

ArithmeticTensorPricesPartII supplies classes, their extension theorem and dual-test prices; CATZeroSpaces the CN, quadrilateral and Busemann inequalities, the quadrilateral inequality averaged over a finite abelian group and the flat strip for two flats; ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIII widths, prices, views, flats, anchors and thermal families; and ArithmeticTensorProductFormulaPartIV, which specifies the family's induction, scales, paid certificates, the return rail and trips.

## How to read the build

Below, Layer 1 holds classes and their tools, Layer 2 the passage from a cube to a flat, Layer 3 parallel flats, Layer 4 translation energies and the gain, Layer 5 concentration on words, Layer 6 the existence of meshes and Layer 7 valid orientation frames. Layer 8 proves the soundness of paid certificates, whose notation its last section fixes, Layer 9 the two-place obstruction, with the deck and the notation for the rail view and the return rail in its last section, and Layer 10 the barrier, with the notation for scales and trips, and the bounds every scale satisfies, in its last two sections.

## Conventions

- **Sources and status.**
  - OAI26lib is the collection's Lean library, read as text at commit 25d68c0; locators are paths under lean/OAI/NumberTheory with declaration names. OAI26 is the manuscript on Euclidean geometry in the asymptotic spectrum of tensors and ATG the manuscript on arithmetic tensor geometry, cited by printed numbers and pages.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections. A cited section keeps the status its own roadmap gives it; "T1 given X" names the cited sections of status T2 on the route.
  - *T2*: the statement is exact and the route names the library's steps in order, the detailed proof being the library's, at the files named. No section here has this status; some cited sections do.
  - "Proved in the collection's Lean development" marks a statement with a library declaration and a closed term. For Layers 1–7 the library's declarations are the case 𝒞 = 𝒞_ℚ: they take as a hypothesis the library's class of laws of dual-test prices (Transcendence/Schanuel/TensorPrice/Basic.lean, Laws), and use only its three fields wire laws, compactness and insertion (Transcendence/Schanuel/Cube/Geodesic.lean, Geometry), which are ArithmeticTensorPricesPartII §8.4(a) and (c). The library uses a price only through its wire pseudometric, pull-backs, positive multiples and the tools of 1.2. So its routes, read for a class, are the routes written here.
  - "The manuscript states" introduces a statement only a manuscript makes. The library and the manuscripts are machine-written and unrefereed. The library is cited as text, not as a build, and no statement here rests on it being free of sorry.
- **Units.**
  - Prices at a tariff are in nats (ArithmeticTensorProductFormula, Conventions). Dual-test prices and their wire pseudometrics are in bits (ArithmeticTensorPricesPartII §8.4). Classes are stable under positive multiples, so the unit of a member never matters.
  - Costs of paid certificates are in bits. A cost a corresponds to the price a·ln 2.
  - ⌈log₂ m⌉ is Mathlib `Nat.clog` 2 m, which is 0 for m ≤ 1. Quotients of natural numbers in the parameters of a scale (10.2) are floors, written ⌊·⌋.
- **Spaces and averages.** ℝ^k is Mathlib `EuclideanSpace` ℝ (Fin k), with unit vectors e_1, …, e_k. E is a real inner product space; its dimension is stated where it matters. 𝔼_x is the average over a finite nonempty set (Mathlib `Finset.expect`).
- **The cube.** Q_k is the set of subsets of {1, …, k} with the distance |s Δ t|^(1/2). corner(s) ∈ ℝ^k has coordinate 1/2 at i ∈ s and −1/2 elsewhere. Then ‖corner(s) − corner(t)‖² = |s Δ t|, so s ↦ corner(s) is an isometry of Q_k onto the corners of the cube [−1/2, 1/2]^k; the complement of s has corner −corner(s), and ‖corner(s)‖ = √k/2.
- **Axes, poles and lamps.** An axis of dimension k is a pair a = (σ, i) with σ ∈ {1, −1} and 1 ≤ i ≤ k, so there are 2k axes. Put pole(σ, i) = σ·e_i and lamp_l(σ, i) = σ·l·e_i for l ∈ ℝ. An axis placed at its pole is a tip (9.4). The library encodes σ by a Boolean, read oppositely by its two maps: the pole at true is +e_i, the lamp at true is −l·e_i. In `Suggested.lean` an axis is a pair of a Boolean, true standing for σ = 1, and an index in Fin k, numbered from 0, and lamp_l(a) is `lamp` l a.
- **Three words "flat".** A *flat over K* on a metric space of sites is a dual-test price over K whose wire pseudometric is the distance (ArithmeticTensorProductFormulaPartIII §2.1), and (F_k) says that ℝ^k carries a flat over ℚ. "ℝ^k lies in 𝒞" is the class notion of 1.1. The E-flats of GaussianModelsFromPlanarPrices are tensor valuations, a third object, not used here.
- **Statements under exclusion.** 2.3(f), 3.2(c), 4.3(e), 6.2(b), 6.4(e), 7.1(ii) and 7.3(iii) assume that 𝒞 excludes a cube. For 𝒞 = 𝒞_ℚ, exclusion of the k-cube is the failure of (F_k) (2.3(e) with 1.3(vi)). A later part of the family proves (F_k) for every k, and uses these statements for 𝒞_ℚ as steps of that proof by contradiction. The line class of 1.4(ix) excludes the k-cube for every k ≥ 2 and has nonzero members, and the Checks use it to show that the statements are not vacuous.
- **Clause labels.** Layer k holds the k-th group of statements, under the labels by which the later parts of the family cite them ("§k(x)" there is clause (x) of Layer k here). Each label occurs once in its layer. Clauses this roadmap adds to the labelled ones carry labels not otherwise used in their layer: 1.3(c) and (vii), 1.4(viii)–(x), 2.3(g) and 9.2(vi). The bound H(L, f) ≤ a·ln 2 on a layout, which the family's numbering places as the last sentence of clause 8(b), is the last sentence of 8.3(a) here. 8.4, 9.4, 10.2 and 10.3 fix the notation for definitions of ArithmeticTensorProductFormulaPartIV and carry no clause label.
- **Types.** Types live in the lowest universe, as in the library.
- **Formal statements.** `Suggested.lean` states 2.3(e) and (f), 4.3(e), 6.4(e) and 7.3(iii), with the definitions they need: the two laws and the classes of ArithmeticTensorPricesPartII §§6.1 and 6.2, restated as `IsBusemannConvex`, `SatisfiesCrossingInequality` and `IsWireMetricClass`; members on any set (`IsMember`); the cube (`cubeDist`, `ExcludesCube`); shifts, scatter, concentration and the gain (`shift`, `scatter`, `IsConcentrated`, `HasGain`); meshes (`IsMesh`); lamps (`lamp`); and frames (`Frame`). There a class is a family of sets indexed by all types, of which only the nonempty finite ones matter. Layers 8–10 are not stated there: the exact prices and views of ArithmeticTensorProductFormula, the paid functions, scales and trips of ArithmeticTensorProductFormulaPartIV, the thermal families of ArithmeticTensorProductFormulaPartIII and the dual-test prices of ArithmeticTensorPricesPartII, on which their statements rest, have no declaration in the pinned Mathlib or Tau Ceti.

## Layer 1: classes of pseudometrics and their tools

This layer fixes classes of pseudometrics and their members on sets of any size, proves the tools every later layer uses, identifies the members of 𝒞_K on any set, and gives the instances that show the statements under exclusion are not vacuous.

### 1.1 Classes, members on any set and cube exclusion

(a) A *class* 𝒞 is a class of pseudometrics as in ArithmeticTensorPricesPartII §6.2. For every nonempty finite set I it gives a set 𝒞(I) of real functions on I × I such that:
- 𝒞(I) is closed in ℝ^(I×I);
- for every map g : I → J of nonempty finite sets and d ∈ 𝒞(J), the pull-back (x, y) ↦ d(g x, g y) lies in 𝒞(I); and c·d ∈ 𝒞(J) for every real c > 0;
- (insertion) for d ∈ 𝒞(I), a, b ∈ I and t ∈ [0, 1], some d′ ∈ 𝒞(I ⊔ {∗}) restricts to d on I and puts ∗ at fraction t between a and b;
- every member is a pseudometric with the two laws of ArithmeticTensorPricesPartII §6.1, Busemann convexity and the crossing inequality.

A point z is *at fraction t ∈ [0, 1]* between a and b for d if d(a, z) = t·d(a, b) and d(z, b) = (1 − t)·d(a, b). For a nonempty set S of any size, a *member of 𝒞 on S* is a function d on S × S whose pull-back along every map of a nonempty finite set into S lies in 𝒞, and 𝒞(S) is the set of these. A metric space X *lies in* 𝒞 if its distance is a member on X; for X = ℝ² this is "the plane lies in 𝒞" of ArithmeticTensorPricesPartII §6.2. 𝒞 *excludes the k-cube* if the distance of Q_k is not a member.

- For finite S, the members on S are exactly the elements of 𝒞(S): pull back along the identity in one direction, and use stability under pull-backs in the other.
- Members on S pull back to members along every map T → S of nonempty sets, since pull-backs compose, and positive multiples of members are members.
- If 𝒞 excludes the k-cube, it excludes the j-cube for every j ≥ k: s ↦ s embeds Q_k isometrically in Q_j, so a member with the distance of Q_j would pull back to one with the distance of Q_k.

Lean: `IsBusemannConvex` and `SatisfiesCrossingInequality` (the two laws), `IsWireMetricClass` (a class), `IsMember` (a member on a set of any size), `cubeDist` (the distance of Q_k on the subsets of Fin k) and `ExcludesCube`.

*Needs:* ArithmeticTensorPricesPartII §§6.1 and 6.2.

Locators: OAI26lib Transcendence/Tensor/WireGeometry/Defs.lean (Between, WireLaws, Family: the class of (a)).

*Status:* definitions.

**Checks.**

- *The empty class and the zero class.* 𝒞(I) = ∅ for every I satisfies the definition and excludes every cube, Q_0 included. Every other class contains the zero function on every I, the pull-back of a member along a constant map, and so does not exclude the 0-cube, whose distance is 0. The class with 𝒞(I) = {0} for every I excludes the k-cube for every k ≥ 1.
- *ℓ¹ lies in no class.* On the unit square with the ℓ¹ distance, the crossing inequality fails (ArithmeticTensorPricesPartII §6.1, first Check: left side 6, both bounds 1 + 2 + √5 ≈ 5.236).
- *Corners.* For k = 3, ‖corner({1}) − corner({2, 3})‖² = 3 = |{1} Δ {2, 3}|, and ‖corner({1})‖ = √3/2 ≈ 0.866025.

### 1.2 Tools of a class

Let 𝒞 be a class and S a nonempty set.

(i) Pull-backs of members along maps of sets, and positive multiples of members, are members. Every member d on S is a pseudometric and is Busemann convex: if z is at fraction t between a and b and z′ at fraction t between a′ and b′, then d(z, z′) ≤ (1 − t)·d(a, a′) + t·d(b, b′).

(ii) *CN.* If z is at fraction t between a and b, then for every y ∈ S

    d(z, y)² ≤ (1 − t)·d(a, y)² + t·d(b, y)² − t(1 − t)·d(a, b)².

(iii) *Quadrilateral inequality.* For all a, b, c, e ∈ S, d(a, b)² + d(c, e)² ≤ d(a, c)² + d(b, c)² + d(b, e)² + d(a, e)².

(iv) *Extension.* Let I be nonempty and finite, J finite, i : I → J injective, φ a map of J into a finite-dimensional real inner product space and d ∈ 𝒞(I) with d(a, b) ≤ ‖φ(i a) − φ(i b)‖ for all a, b. Then some d′ ∈ 𝒞(J) has d′(i a, i b) = d(a, b) and d′(x, y) ≤ ‖φ(x) − φ(y)‖ for all a, b ∈ I and x, y ∈ J.

(v) *Limits.* Let d_j ∈ 𝒞(S) for j in a set with an ultrafilter u, and suppose that for all a, b some C has d_j(a, b) ≤ C for u-almost all j. Then d_j(a, b) converges along u for all a, b, and the limit is a member on S.

Route.
- (i) Pull-backs compose and positive multiples pull back. The laws are conditions on finitely many points, read on a finite pull-back.
- (ii) Read the CN inequality for classes, ArithmeticTensorProductFormulaPartII §4.5(f), on the pull-back to {a, b, z, y}.
- (iii) On the pull-back to {a, b, c, e}, insert m at fraction 1/2 between a and b. Then (ii) from c gives 4d(m, c)² + d(a, b)² ≤ 2d(a, c)² + 2d(b, c)², and likewise from e. Also d(c, e)² ≤ (d(c, m) + d(m, e))² ≤ 2d(c, m)² + 2d(m, e)². Adding gives (iii).
- (iv) This is ArithmeticTensorPricesPartII §6.2(b) with no marks, s = 1 and the marked condition "d is a member". That condition is closed, stable under pull-back, implies membership, and allows insertion by (a).
- (v) Values in a compact interval converge along u (Mathlib `isCompact_Icc`). The limit pulled back to a finite set is the limit of the pull-backs, a member because 𝒞 is closed there.

*Needs:* §1.1; ArithmeticTensorProductFormulaPartII §4.5; ArithmeticTensorPricesPartII §6.2; Mathlib `Ultrafilter`, `isCompact_Icc`.

Locators: OAI26lib HeckeWeil/Flats/Euc/Tools.lean (wl, d_tri, d_cmp, d_mid, d_quad, kirsz, ultralimit), Transcendence/Tensor/WireGeometry/Comparison.lean (Family.cat), Transcendence/Tensor/WireGeometry/Kirsz.lean (extend). OAI26 states (iii) for its spectral spaces as inequality (4.5) (p. 22), from the midpoint of a diagonal in the same way.

*Status:* (i)–(v) T1. On the route of (ii), ArithmeticTensorProductFormulaPartII §4.5(f) cites ArithmeticTensorProductFormulaPartIII §6.1(a), which has status T2 there.

**Checks.**

- *Euclidean equality.* In ℝ^n the right side of (iii) minus its left side is ‖a + b − c − e‖². At the corners a = (0, 0), b = (1, 1), c = (1, 0), e = (0, 1) of the unit square both sides equal 4.
- *ℓ¹ fails (iii).* On the same corners with the ℓ¹ distance, the diagonals give 4 + 4 = 8 > 4 = 1 + 1 + 1 + 1, as a member of no class may.
- *(v) needs the bound.* The multiples j·d₀ of a nonzero member diverge along every free ultrafilter on ℕ. The hypothesis excludes them.

### 1.3 Wire pseudometrics of dual-test prices

(b) 𝒞_ℚ assigns to a nonempty finite set I the wire pseudometrics d_p of the dual-test prices p over ℚ on I (ArithmeticTensorPricesPartII §8.4).

(c) For a field K, 𝒞_K assigns to I the wire pseudometrics of the dual-test prices over K on I. Then 𝒞_K is a class, and 𝒞_ℚ is its case K = ℚ.

(vi) For every nonempty set S, 𝒞_ℚ(S) is the set of wire pseudometrics of dual-test prices over ℚ on S. So ℝ^k lies in 𝒞_ℚ exactly when (F_k) holds.

(vii) For every field K and every nonempty set S, 𝒞_K(S) is the set of wire pseudometrics of dual-test prices over K on S. So a metric space X lies in 𝒞_K exactly when some dual-test price over K on X has the distance of X as wire pseudometric, and ℝ^k lies in 𝒞_K exactly when there is a flat over K on ℝ^k. (vi) is the case K = ℚ.

Route.
- (c) This is step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2.
  - Closed: a convergent sequence of wire pseudometrics is bounded, its prices lie in a compact set (ArithmeticTensorPricesPartII §8.4(c)), and a limit point has the limit as wire pseudometric, evaluations being continuous.
  - Pull-backs and positive multiples: PlanarPricesInPositiveCharacteristic §1.2 (API "Pull-backs and multiples").
  - Insertion: apply the insertion clause of ArithmeticTensorPricesPartII §8.4(c) to the inclusion of I in I ⊔ {∗}, with its two left inverses sending ∗ to a and to b. This gives d(a, ∗) ≤ t·d(a, b) and d(∗, b) ≤ (1 − t)·d(a, b), and the triangle inequality makes both equalities.
  - The laws: ArithmeticTensorPricesPartII §8.4(a).
- (vii), ⊇: pulling a dual-test price p on S back along φ : I → S gives a dual-test price on I with wire pseudometric d_p(φ x, φ y) (PlanarPricesInPositiveCharacteristic §1.2).
- (vii), ⊆: let d ∈ 𝒞_K(S), a pseudometric by 1.2(i), fix a ∈ S and put D(x, y) = d(x, a) + d(x, y) + d(y, a).
  - For a finite t ⊆ S containing a, d restricted to t is the wire pseudometric of a dual-test price q_t on t. Let ρ_t : S → t send each point to a nearest point of t, fixing t, so that d(x, ρ_t x) ≤ d(x, a). The pull-back of q_t along ρ_t is a dual-test price on S with wire pseudometric d(ρ_t x, ρ_t y) ≤ D(x, y), equal to d on t.
  - The sets 𝒫_t of dual-test prices on S over K with d_p ≤ D and d_p = d on t are therefore nonempty. They are closed, they lie in the compact set of dual-test prices with d_p ≤ D (ArithmeticTensorPricesPartII §8.4(c)), and they are directed, since 𝒫_(t ∪ t′) ⊆ 𝒫_t ∩ 𝒫_t′. Their intersection is nonempty (Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`), and each of its members has wire pseudometric d.
  - This is step 3 of the route of PlanarPricesInPositiveCharacteristic §4.2, read for an arbitrary set of sites.
- The last sentences of (vi) and (vii) restate the definitions of "lies in" and of flats (ArithmeticTensorProductFormulaPartIII §2.1).

*Needs:* §§1.1, 1.2; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §§1.2 and 4.2; ArithmeticTensorProductFormulaPartIII §2.1; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`.

Locators: OAI26lib Transcendence/Schanuel/Cube/Geodesic.lean (Geometry; geometry, obtained from the law class; proper; stretch; addSite; family, which is 𝒞_ℚ as a class), HeckeWeil/Flats/Euc/Tools.lean (the local instance over ℚ). No single library declaration states (vi). The library's prices live on the set S itself, and it passes to finite subsets through the closed range of p ↦ d_p (proper) and pull-backs, as Cube/Geodesic.lean does for the plane.

*Status:* definitions; (c) T1; (vi), (vii) T1, statements of this roadmap with no library declaration.

**Checks.**

- *Constant maps.* Pulling a dual-test price back along a constant map gives the dual-test price that vanishes on every object (PlanarPricesInPositiveCharacteristic §1.2, Checks), whose wire pseudometric is 0: so 𝒞_K contains the zero function on every nonempty finite set.
- *The plane.* For every field K of characteristic 0, ArithmeticTensorPricesPartII §8.4(d) gives a flat over K on ℝ², so by (vii) ℝ² lies in 𝒞_K, with the status of that section.
- *The retraction bound.* On S = ℝ with d = |x − y|, a = 0 and t = {0, 1}, the nearest points are ρ_t(2) = 1 and ρ_t(−1) = 0, and d(ρ_t 2, ρ_t(−1)) = 1 ≤ D(2, −1) = 2 + 3 + 1 = 6.

### 1.4 Instances of classes

(viii) Let 𝒞 be a class. Then 𝒞 excludes the 1-cube exactly when all its members vanish. And 𝒞 excludes the 2-cube exactly when all its members satisfy the four-point condition d(x, y) + d(z, w) ≤ max(d(x, z) + d(y, w), d(x, w) + d(y, z)).

(ix) *The line class.* For a nonempty finite set I, let 𝒞_line(I) be the set of pull-backs (x, y) ↦ |φ(x) − φ(y)| of the distance of ℝ along maps φ : I → ℝ. Then 𝒞_line is a class, and it excludes the k-cube exactly when k ≥ 2.

(x) *Euclidean classes given a flat.* Let K be a field and j ≥ 0, and suppose there is a flat over K on ℝ^j. Then the pull-backs of the Euclidean distance of ℝ^j along maps of nonempty finite sets form a class contained in 𝒞_K, and it excludes the k-cube exactly when k > j.

Route.
- (viii), the 1-cube: a member with d(a, b) > 0, pulled back to Q_1 by ∅ ↦ a and {1} ↦ b and divided by d(a, b), is the distance of Q_1; conversely that distance is nonzero.
- (viii), the 2-cube: if a member violates the four-point condition, ArithmeticTensorPricesPartII §6.2(a) puts every finite subset of ℝ² in 𝒞, among them the corners of a unit square, which carry the distance of Q_2. Conversely the distance of Q_2 violates the condition: its diagonals give √2 + √2 ≈ 2.828 > 2 = 1 + 1.
- (ix), closedness: let |φ_n(x) − φ_n(y)| converge, and translate so that φ_n(x₀) = 0 for a fixed x₀. The values φ_n(x) are then bounded, and a subsequence converges to some φ that realises the limit.
- (ix), the other axioms: pull-backs compose, c·φ gives multiples, and φ(∗) = (1 − t)·φ(a) + t·φ(b) gives insertion.
- (ix), Busemann convexity: a point at fraction s between a and b has φ(z) = (1 − s)·φ(a) + s·φ(b), since on the line only that point has these two distances. Then |φ(z) − φ(z′)| ≤ (1 − s)·|φ(a) − φ(a′)| + s·|φ(b) − φ(b′)|.
- (ix), the crossing inequality: it holds for every pseudometric with the four-point condition. Line pseudometrics have that condition: for four reals, the two largest of the three sums d(x, y) + d(z, w), d(x, z) + d(y, w) and d(x, w) + d(y, z) are equal. In the notation of ArithmeticTensorPricesPartII §6.1:
  - If |δ| ≥ 2tu, one of the two square roots is at least t + u, and the triangle inequality makes its bound at least t·d(x, y) + u·d(z, w).
  - Otherwise both roots are at least |t − u|. For t ≥ u, the triangle inequality makes the first bound at least (t − u)·d(x, y) + u·(d(x, z) + d(y, w)), and the second at least (t − u)·d(x, y) + u·(d(x, w) + d(y, z)). For u ≥ t, the same holds with (u − t)·d(z, w) in front and t in place of u. By the four-point condition one of the two sums in brackets is at least d(x, y) + d(z, w).
- (ix), exclusion: Q_1 is the line metric on {0, 1}, and Q_2 violates the four-point condition. A member with the distance of Q_k for some k ≥ 2 would pull back to one with the distance of Q_2 (1.1).
- (x) Closedness and insertion are as in (ix), with (1 − t)·x + t·y for insertion. Each member is the wire pseudometric of the pull-back of the flat (PlanarPricesInPositiveCharacteristic §1.2), so the class lies in 𝒞_K and has the laws (ArithmeticTensorPricesPartII §8.4(a)).
- (x), exclusion: the corners embed Q_k isometrically in ℝ^k ⊆ ℝ^j when k ≤ j. Conversely, under an isometric embedding of Q_k into a Euclidean space, the vectors from the image of ∅ to the images of the singletons have Gram matrix the identity (lengths 1, and pairwise distances √2), so the image spans an affine space of dimension k.

For every field K and j ≤ 2 the hypothesis of (x) holds: pull a flat over K on ℝ² back along an isometric embedding of ℝ^j into ℝ² (PlanarPricesInPositiveCharacteristic §1.2). That flat is given for K of characteristic 0 by ArithmeticTensorPricesPartII §8.4(d), and for K of characteristic p by PlanarPricesInPositiveCharacteristic §4.3, each with the status of its section. No other instance is stated here.

*Needs:* §§1.1, 1.3; ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4; PlanarPricesInPositiveCharacteristic §1.2; PlanarPricesInPositiveCharacteristic §4.3 (for the paragraph after the route only); ArithmeticTensorProductFormulaPartIII §2.1.

Locators: none in the library, which treats 𝒞_ℚ only.

*Status:* (viii), (ix) T1; (x) T1, and for j ≤ 2 its hypothesis has the status of ArithmeticTensorPricesPartII §8.4(d) in characteristic 0 and that of PlanarPricesInPositiveCharacteristic §4.3 in characteristic p.

**Checks.**

- *Four reals.* For 0, 1, 3, 7 the three sums are 1 + 4 = 5, 3 + 6 = 9 and 7 + 2 = 9: the two largest are equal.
- *Q_2 is not on a line.* Four points of Q_2 have the pair sums 1 + 1 = 2, 1 + 1 = 2 and √2 + √2 ≈ 2.828, so the largest sum is attained once, while for four reals the two largest are equal.

### Examples

The empty, zero and line classes (1.1, 1.4); ℓ¹ on a square (1.1, 1.2); the plane in 𝒞_K for characteristic 0 (1.3).

### Dependencies

1.1 needs ArithmeticTensorPricesPartII §§6.1 and 6.2. 1.2 needs 1.1, ArithmeticTensorProductFormulaPartII §4.5 and ArithmeticTensorPricesPartII §6.2. 1.3 needs 1.1, 1.2, ArithmeticTensorPricesPartII §8.4, PlanarPricesInPositiveCharacteristic §§1.2 and 4.2, and ArithmeticTensorProductFormulaPartIII §2.1. 1.4 needs 1.1, 1.3, ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4, PlanarPricesInPositiveCharacteristic §1.2 and ArithmeticTensorProductFormulaPartIII §2.1, and the paragraph after its route PlanarPricesInPositiveCharacteristic §4.3.

## Layer 2: a cube forces a flat

This layer proves that a member with the distances of a cube fills a whole Euclidean space, and that exclusion of the cube is uniform.

### 2.1 Dominated members, exact and hit vectors

Let E be a real inner product space and q a member of 𝒞 on E.
- q is *dominated* if q(x, y) ≤ ‖x − y‖ for all x, y.
- A vector v is *exact* for q if q(x, x + t·v) = ‖t·v‖ for all x ∈ E and t ∈ ℝ.
- v is *hit* if 2t‖v‖ ≤ q(−t·v, t·v) for all t ≥ 0.

(a) Let q be dominated. Then 0 is exact, real multiples and sums of exact vectors are exact, and every hit vector is exact.

(b) Let q_j be members on E, for j in a set with a filter ≠ ⊥, converging pointwise to q, with M_j → ∞ and ε_j → 0. Let v ∈ E satisfy, eventually, 2M_j‖v‖ ≤ q_j(−M_j·v, M_j·v) + ε_j, and, for each x eventually, q_j(±M_j·v, x) ≤ ‖±M_j·v − x‖ + ε_j for both signs. Then v is hit for q.

(c) A dominated member on ℝ^k for which every e_i is exact is the Euclidean distance.

- By (a), the exact vectors of a dominated member form a linear subspace, and q(x, y) = ‖x − y‖ whenever y − x lies in it.
- Every exact vector is hit, since t·v and −t·v differ by 2t·v. So for a dominated member, by (a), the hit vectors are exactly the exact vectors.

Route.
- (a), multiples: by definition.
- (a), sums: let u, v be exact, x ∈ E and t ∈ ℝ. By exactness of v, the point x + tu is at fraction 1/2 between x + tu − tv and x + tu + tv. By 1.2(ii) from x, with q(x, x + tu) = ‖tu‖ and q(x, x + tu − tv) ≤ ‖tu − tv‖, q(x, x + t(u + v))² ≥ 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u + v)‖² (parallelogram law). Domination gives the reverse inequality.
- (a), hit vectors are exact (v ≠ 0): let t ≥ 0, and suppose q(x, x + tv) = t‖v‖ − e with e > 0. Take M ≥ 0 with ‖x‖² < M‖v‖e.
  - The triangle inequality along −(M + t)v, x, x + tv, (M + t)v, together with domination, gives 2(M + t)‖v‖ ≤ (t‖v‖ + ‖x + Mv‖) + (t‖v‖ − e) + ‖x − Mv‖, that is 2M‖v‖ + e ≤ ‖x + Mv‖ + ‖x − Mv‖.
  - Squaring, (2M‖v‖ + e)² ≤ 2‖x + Mv‖² + 2‖x − Mv‖² = 4‖x‖² + 4M²‖v‖². Hence 4M‖v‖e < 4‖x‖², against the choice of M.
  - So q(x, x + tv) ≥ t‖v‖, with equality by domination; negative t follows by symmetry of q.
- (b) For t ≥ 0 and M_j ≥ t, the triangle inequality along −M_j·v, −t·v, t·v, M_j·v and the hypotheses give 2M_j‖v‖ ≤ 2(M_j − t)‖v‖ + q_j(−tv, tv) + 3ε_j. Pass to the limit.
- (c) By (a) the exact vectors form a subspace containing a basis. So q(x, y) = q(x, x + 1·(y − x)) = ‖y − x‖.

*Needs:* §§1.1, 1.2; 1.4 (for the second Check only); ArithmeticTensorProductFormulaPartII §4.5 (for the third Check only).

Locators: OAI26lib HeckeWeil/Flats/Euc/Fill.lean (Contract, Exact, AxisHit, exact_zero, Exact.smul, Contract.add, Contract.diag, Contract.exact, axis_limit, Contract.fill).

*Status:* T1.

**Checks.**

- *The zero member.* It is dominated, and only 0 is exact or hit.
- *A line on the plane.* q(x, y) = |x₁ − y₁| on ℝ², a member of the line class, is dominated. Its exact vectors are exactly the multiples of e₁. e₂ is not hit, since q(−t·e₂, t·e₂) = 0 < 2t; so (c) does not apply, and q is not the Euclidean distance.
- *The CN inequality is needed in (a).* The ℓ∞ distance on ℝ² is dominated, and e₁ and e₂ are exact for it, but e₁ + e₂ is not: ‖t·(1, 1)‖∞ = |t| < √2·|t|. This does not contradict (a), because ℓ∞ on ℝ² lies in no class: it fails the CN inequality (ArithmeticTensorProductFormulaPartII §4.5, Checks).

### 2.2 Dominated extensions to a Euclidean space

(d) Let S be nonempty and finite, d ∈ 𝒞(S) and f : S → ℝ^k injective with d(a, b) ≤ ‖f(a) − f(b)‖ for all a, b. Then some dominated member q on ℝ^k has q(f(a), f(b)) = d(a, b) for all a, b.

Route.
- For each finite t ⊂ ℝ^k, 1.2(iv) extends d along f to a member on t ∪ f(S), dominated there. Pull it back to ℝ^k along a map of ℝ^k onto t ∪ f(S) that fixes this set.
- Take an ultrafilter finer than the filter of large finite subsets (Mathlib `Ultrafilter.of`). Along it these members agree with d on f(S) and are eventually dominated at each pair, so 1.2(v) gives a limit q, dominated, which agrees with d on f(S).

*Needs:* §§1.2, 2.1; 1.4 (for the Check only); Mathlib `Ultrafilter`, `Ultrafilter.of`.

Locators: OAI26lib HeckeWeil/Flats/Euc/Cube.lean (complete).

*Status:* T1.

**Checks.**

- *Two points on the line.* For S = {a, b} with d(a, b) = 1, f(a) = 0 and f(b) = 2 in ℝ¹, one such q is |c(x) − c(y)| with c the clamp of ℝ onto [0, 1]. It is dominated, since the clamp is 1-Lipschitz, and q(0, 2) = 1. It is a member of every class that contains the line class.

### 2.3 A cube forces a flat

(e) If the distance of Q_k is a member of 𝒞, then ℝ^k lies in 𝒞. So 𝒞 excludes the k-cube exactly when ℝ^k does not lie in 𝒞. In particular 𝒞_K excludes the k-cube exactly when there is no flat over K on ℝ^k (1.3(vii)), and 𝒞_ℚ exactly when (F_k) fails. Equivalently, after a positive multiple: if some member on 2^k points has the distances of the corners of a cube of positive side in ℝ^k, then every finite subset of ℝ^k with the Euclidean distance is a member. This is the k-dimensional form of ArithmeticTensorPricesPartII §6.2(a) (Scope and ownership).

(f) If 𝒞 excludes the k-cube, some η > 0 has the following property: no member d on Q_k satisfies |d(s, t)² − |s Δ t|| ≤ η for all s, t.

(g) Every class with a nonzero member contains the line class 1.4(ix): every finite subset of ℝ with the distance of ℝ is a member.

Route.
- (e) For M = 1, 2, …, apply (d) to M·d at the points M·corner(s). This gives a dominated q_M with q_M(−M·corner(s), M·corner(s)) = M·d(s, complement of s) = 2M‖corner(s)‖, since the corner of the complement is −corner(s) and their distance in Q_k is √k.
- Along a free ultrafilter on ℕ, 1.2(v) gives a dominated limit q. Then (b), with ε = 0 and the caps given by domination, makes every corner(s) hit, hence exact by (a).
- e_i = corner({i}) + corner({1, …, k}) is exact by (a), and (c) gives q = the distance. Conversely, pull the distance of ℝ^k back along corner.
- The case of a cube of side c > 0 reduces to Q_k after division by c.
- (f) Otherwise there are members d_n on Q_k with |d_n(s, t)² − |s Δ t|| ≤ 1/(n + 1). They are bounded, and 1.2(v) gives a member with d² = |s Δ t|, the distance of Q_k, which 𝒞 excludes.
- (g) By 1.4(viii) the class does not exclude the 1-cube, so ℝ lies in 𝒞 by (e). A member of the line class on I is the pull-back of the distance of ℝ along a map I → ℝ (1.2(i)).

Lean: `isMember_cubeDist_iff` states (e) as an equivalence, and `exists_pos_forall_isMember_cube` states (f).

*Needs:* §§1.2, 1.3, 1.4, 2.1, 2.2; ArithmeticTensorPricesPartII §6.2 (for the third Check only).

Locators: OAI26lib HeckeWeil/Flats/Euc/Cube.lean (corner, corner_neg, corner_sq, cube), HeckeWeil/Flats/Euc/Gain.lean (exclusion). OAI26 Section 4.4 (pp. 22–23) fills cubes inside a complete geodesic spectral space by successive flat rectangles. ATG Lemma 5.6 and Proposition 5.7 (p. 15) use the filling with pointed ultralimits, and the last sentence of Proposition 5.7 is the counterpart of (f) for modular spectral spaces. The library fills no cube; it extends to all of ℝ^k and takes limits.

*Status:* T1.

**Checks.**

- *k = 0.* Q_0 and ℝ^0 are one point each, and (e) holds trivially.
- *k = 1.* With 1.4(viii), (e) says that if some member has a positive distance, then the line lies in 𝒞, which is (g).
- *k = 2.* ArithmeticTensorPricesPartII §6.2(a) is stronger here: any violation of the four-point condition suffices, while (e) asks for the square.
- *(f) needs exclusion.* At k = 1 in the line class, which does not exclude the 1-cube (1.4(ix)), the pull-back of the distance of ℝ along ∅ ↦ 0, {1} ↦ 1 realises d² = |s Δ t| exactly, so no η > 0 separates the members on Q_1 from it. The same happens for every k in a class in which ℝ^k lies, such as the Euclidean class of ℝ^k given a flat on ℝ^k (1.4(x)).
- *(g) needs a nonzero member.* The zero class, with 𝒞(I) = {0} for every I, has no nonzero member and does not contain the line class: the distance of ℝ at the two points 0 and 1 is not 0.

### Examples

The lines and clamps of 2.1 and 2.2; the three small dimensions of 2.3.

### Dependencies

2.1 needs 1.1 and 1.2, and its Checks 1.4 and ArithmeticTensorProductFormulaPartII §4.5. 2.2 needs 1.2 and 2.1, and its Check 1.4. 2.3 needs 1.2, 1.3, 1.4, 2.1 and 2.2, and its third Check ArithmeticTensorPricesPartII §6.2.

## Layer 3: parallel flats

### 3.1 Strips of a member

A *strip* of a member d of 𝒞 on S is a pair of maps f, g : ℝ^k → S with d(f x, f y) = d(g x, g y) = ‖x − y‖ and d(f x, g x) ≤ 1 for all x, y.

Let (f, g) be a strip of a member d of 𝒞 on S.

(a) d(f(x + z), g(y + z)) = d(f x, g y) for all x, y, z.

(b) Some o ∈ ℝ^k minimises y ↦ d(f 0, g y). For every such o, with D = d(f 0, g o), d(f x, g(o + y))² = D² + ‖x − y‖² for all x, y.

Route. Isometric charts preserve fractions: f((1 − t)x + t·y) is at fraction t between f x and f y, and likewise for g. So 1.2(i)–(iii) give, at the points of f(ℝ^k) ∪ g(ℝ^k), the three hypotheses of the flat strip for two flats: convexity along the charts, the CN inequality along g seen from f, and the quadrilateral inequality. That section is CATZeroSpaces §5.3; its conclusion with E = ℝ^k is (a) and (b). Its route, read here:
- (a) For t ∈ (0, 1] put v = z/t. Busemann convexity at the pairs (f x, f(x + v)) and (g y, g(y + v)) gives d(f(x + z), g(y + z)) ≤ (1 − t)·d(f x, g y) + t·(1 + ‖x − y‖), bounding the last term through g(x + v). Let t → 0, and apply the result to −z.
- (b), the minimum: y ↦ d(f 0, g y) is 1-Lipschitz. It has a minimum o on the closed ball of radius 2 (Mathlib `ProperSpace`), and outside that ball d(f 0, g y) ≥ ‖y‖ − 1 > 1 ≥ d(f 0, g 0).
- (b), the lower bound: by (a) it suffices to show D² + ‖o − a‖² ≤ d(f 0, g a)². g((1 − t)o + t·a) is at fraction t between g o and g a, so 1.2(ii) from f 0 and minimality give D² ≤ (1 − t)D² + t·d(f 0, g a)² − t(1 − t)‖o − a‖². Divide by t and let t → 0.
- (b), equality: d(f z, g(o + z)) = D by (a). So the quadrilateral inequality 1.2(iii) for f x, g(o + y), f y, g(o + x) bounds the sum of the two squared cross distances by 2D² + 2‖x − y‖², and each of them is at least D² + ‖x − y‖².

*Needs:* §§1.1, 1.2; CATZeroSpaces §5.3; Mathlib `ProperSpace`.

Locators: OAI26lib HeckeWeil/Flats/Euc/Parallel.lean (Strip, priced_between, drift, drift_eq, closest, separation, cross).

*Status:* T1.

**Checks.**

- *Two parallel lines in the plane.* In ℝ² with the Euclidean distance, f(x) = (x, 0) and g(y) = (y + 0.3, 0.8) form a strip, since √(0.09 + 0.64) ≈ 0.854 ≤ 1. Then o = −0.3, D = 0.8 and d(f x, g(o + y))² = 0.64 + (x − y)².
- *The width bound is needed for (a).* For f(x) = (x, 0) and g(x) = (0, x) the cross distance √2·|x| is unbounded, and d(f(0 + z), g(0 + z)) = √2·|z| ≠ 0 = d(f 0, g 0).

### 3.2 Strips under cube exclusion

(c) Let (f, g) be a strip of a member of 𝒞, and suppose 𝒞 excludes the (k + 1)-cube. Then D = 0, so some o has d(f 0, g y) = ‖o − y‖ for all y. If moreover k ≥ 1, then for every real l some axis a has d(f 0, g 0) + k·l ≤ k·d(f 0, g(lamp_l a)).

Route.
- *D = 0.* Suppose D > 0. For s ⊆ {1, …, k + 1}, let w(s) ∈ ℝ^k be the last k coordinates of corner(s), and take the point f(D·w(s)) if 1 ∈ s and g(o + D·w(s)) otherwise. By (b) these 2^(k+1) points have the distances D·|s Δ s′|^(1/2). So the pull-back of d, divided by D, is the distance of Q_(k+1), a member by 1.2(i), which 𝒞 excludes.
- *Then* the triangle inequality through g o gives d(f 0, g y) = d(g o, g y) = ‖o − y‖.
- *The axis.* Take i with |o_i| largest, so ‖o‖ ≤ k·|o_i| (k ≥ 1). Take σ = −1 if o_i ≥ 0 and σ = 1 otherwise. Then ‖o − σ·l·e_i‖ ≥ |o_i − σ·l| ≥ |o_i| + l, so d(f 0, g 0) + k·l = ‖o‖ + k·l ≤ k·‖o − lamp_l(σ, i)‖.

*Needs:* §§1.2, 3.1; 1.4 (for the Checks only).

Locators: OAI26lib HeckeWeil/Flats/Euc/Parallel.lean (meet, displacement, lamp, Strip.lit).

*Status:* T1.

**Checks.**

- *Equality in dimension 1.* For k = 1 and o = 1/2, the axis (−1, 1) gives ‖o + l‖ = 1/2 + l for l ≥ −1/2, so the bound d(f 0, g 0) + l ≤ ‖o − lamp_l(−1, 1)‖ is an equality.
- *Exclusion is needed.* The two lines of 3.1's Check have D = 0.8 > 0, in the Euclidean class of the plane over a field of characteristic 0 (1.4(x), with the status 1.4 gives it), which does not exclude the 2-cube.
- *The line class.* Two isometric charts of ℝ into a member of the line class at bounded distance compose with φ to translations of the same orientation, so D = 0, as (c) predicts at k = 1.

### Examples

Parallel lines in the plane (3.1, 3.2); charts in the line class (3.2).

### Dependencies

3.1 needs 1.1, 1.2 and CATZeroSpaces §5.3. 3.2 needs 1.2 and 3.1, and its Checks 1.4.

## Layer 4: translation energies and the gain

Throughout, G is a finite abelian group, and from 4.1(a) on, as in the library, x + x = 0 for every x ∈ G (exponent 2). The averaging step, for every finite abelian group, is CATZeroSpaces §1.4.

### 4.1 Square functions, shifts and scatter

For a real function D on G × G, shift_D(a) = 𝔼_x D(x, x + a). D is a *square function* if D(x, x) = 0, D(x, y) = D(y, x) and D(a, b) + D(c, e) ≤ D(a, c) + D(b, c) + D(b, e) + D(a, e) for all points. For a real function f on a finite set, scatter(f) = 𝔼_x |f(x) − 𝔼_y f(y)|.

(a) For a square function D on G, shift_D(a + b) ≤ shift_D(a) + shift_D(b), hence shift_D(Σ_(i∈s) a_i) ≤ Σ_(i∈s) shift_D(a_i) for every finite family. For a real function g, (g(x) − g(y))² is a square function, and so is d² for every member d of 𝒞 on G (1.2(iii)).

(b) If 𝔼_x |f(x) − f(x + a)| ≤ e for every a ∈ G, then scatter(f) ≤ e. If f_1, …, f_N are real functions on a finite nonempty set, each of scatter at most e, some x has |f_i(x) − 𝔼 f_i| ≤ N·e for all i. And scatter(x ↦ f(x + a)) = scatter(f).

Route.
- (a) The averaged quadrilateral inequality, CATZeroSpaces §1.4, gives shift_D(a + b) + shift_D(b − a) ≤ 2·shift_D(a) + 2·shift_D(b). At exponent 2, b − a = a + b. Its route is the quadrilateral inequality at x, x + a, x + a + b, x + b, whose two diagonals have displacements a + b and b − a, averaged over x (the average is translation invariant). Induction gives the finite families.
- (a), for g: the right side of the quadrilateral inequality minus its left side is (g(a) + g(b) − g(c) − g(e))² ≥ 0.
- (b) scatter(f) ≤ 𝔼_x 𝔼_y |f(x) − f(y)| = 𝔼_a 𝔼_x |f(x) − f(x + a)|. For the family, Σ_i |f_i(x) − 𝔼 f_i| has mean at most N·e; take x where it is at most its mean (Mathlib `Finset.exists_le_of_expect_le`).

Lean: `shift` and `scatter`.

For D = d² with d a pseudometric that satisfies the quadrilateral inequality of 1.2(iii) (so that D is a square function), the family form of (a) also follows from the cube inequality of ContinuousRankLatticesAndFiltrationsPartII §5.1 (Enflo type 2 with constant 1). Apply it for each x to the cube s ↦ x + Σ_(i∈s) a_i, whose complementary vertices differ by Σ_i a_i at exponent 2 and whose edges are translations by the a_i, and average over x. With G = (ℤ/2)^k and the unit vectors, (a) is that inequality. The averaged form for every finite abelian group, which CATZeroSpaces §1.4 states, is not a cube statement.

*Needs:* §1.2; CATZeroSpaces §1.4; Mathlib `Finset.expect`, `Finset.exists_le_of_expect_le`.

Locators: OAI26lib HeckeWeil/Flats/Euc/Translation.lean (around, pairs, Square, shift, Square.subadd, Square.grid, jump, square_jump, hop, square_hop, scatter, scatter_le, find_near, scatter_shift).

*Status:* T1.

**Checks.**

- *Exponent 2 is needed for subadditivity.* On ℤ/8 with D the squared distance of x ↦ e^(2πix/8) in ℂ, shift_D(a) = 4·sin²(πa/8). Subadditivity fails at a = b = 1: shift_D(2) = 2 > 2·0.585786 = 1.171573. The averaged form holds: shift_D(2) + shift_D(0) = 2 ≤ 4·0.585786 = 2.343146.
- *Equality on the square.* On (ℤ/2)² with D the squared distance of the corners of the unit square, shift_D((1, 0)) = shift_D((0, 1)) = 1 and shift_D((1, 1)) = 2 = 1 + 1.
- *Scatter.* A constant has scatter 0. The indicator of half of G has scatter 1/2.

### 4.2 Concentrated members and sampled cubes

A member d of 𝒞 on G is *concentrated at e* if scatter(x ↦ d(x, x + a)²) ≤ e for every a ∈ G.

(c) Let d be a member on G concentrated at e, and a_1, …, a_k ∈ G. For some x ∈ G, the pull-back d′ of d along s ↦ x + Σ_(i∈s) a_i (s ⊆ {1, …, k}) has |d′(s, t)² − shift_(d²)(Σ_(i∈s Δ t) a_i)| ≤ 4^k·e for all s, t.

(d) Let d be a member on G, w ∈ ℝ, δ ≥ 0 and a_1, …, a_k ∈ G with shift_(d²)(a_i) ≤ w for all i and k·w − δ ≤ shift_(d²)(a_1 + ⋯ + a_k). Then |shift_(d²)(Σ_(i∈s) a_i) − |s|·w| ≤ δ for every s ⊆ {1, …, k}.

Route.
- (c) Apply (b) to the 4^k functions x ↦ d(y, y + Σ_(i∈s Δ t) a_i)², one for each pair (s, t), with y = x + Σ_(i∈s) a_i. These are translates of functions of scatter at most e, with mean shift_(d²)(Σ_(i∈s Δ t) a_i). Then use x + Σ_(i∈t) a_i = y + Σ_(i∈s Δ t) a_i.
- (d) (a) gives shift(Σ_(i∈s) a_i) ≤ |s|·w and the same for the complement, and shift(Σ_i a_i) ≤ shift(Σ_(i∈s) a_i) + shift(Σ_(i∉s) a_i). So shift(Σ_(i∈s) a_i) ≥ k·w − δ − (k − |s|)·w.

Lean: `IsConcentrated`.

*Needs:* §§1.2, 4.1.

Locators: OAI26lib HeckeWeil/Flats/Euc/Gain.lean (Concentrated, sample_cube, near_max).

*Status:* T1.

**Checks.**

- *Translation-invariant members are concentrated at 0.* If d(x + c, y + c) = d(x, y), then d(x, x + a)² does not depend on x.
- *s = ∅ in (d).* shift(0) = 0 = 0·w, so (d) holds there for every δ ≥ 0.

### 4.3 The gain of a class that excludes a cube

Gain_𝒞(k, ρ, τ) says: for every such group G, every member d on G, every w > 0 such that d is concentrated at τ·w, and all a_1, …, a_k ∈ G with shift_(d²)(a_i) ≤ w for all i, shift_(d²)(a_1 + ⋯ + a_k) ≤ ρ·k·w.

(e) If k ≥ 1 and 𝒞 excludes the k-cube, there are ρ ∈ (0, 1) and τ > 0 with Gain_𝒞(k, ρ, τ). Explicitly: with η as in 2.3(f) and 0 < θ < min(η, k), take ρ = 1 − θ/(2k) and τ = θ/(2·4^k).

Route. Suppose shift(Σ a_i) > ρ·k·w = k·w − θ·w/2. Then (c) at e = τ·w and (d) at δ = θ·w/2 give |d′(s, t)² − |s Δ t|·w| ≤ θ·w < η·w for all s, t. The member d′/w^(1/2) on Q_k contradicts 2.3(f).

Lean: `HasGain` is Gain_𝒞(k, ρ, τ), and `exists_hasGain` states the first sentence of (e).

*Needs:* §§1.2, 2.3, 4.1, 4.2; 1.4 (for the Checks only).

Locators: OAI26lib HeckeWeil/Flats/Euc/Gain.lean (Gain, gain). OAI26 Lemma 11.3 (p. 55) states the analogue for the subspaces of a vector space over the field of two elements: it averages its inequality (4.5) to get B_(r+s) ≤ B_r + B_s, and obtains a uniform gain η > 0 from cube exclusion by a limit. The library works on a group of exponent 2 and has the gain of (e).

*Status:* T1.

**Checks.**

- *k = 1 and a nonzero member.* On G = ℤ/2 let d(0, 1) = 1 (a multiple of the distance of Q_1, so a member of every class with a nonzero member). It is concentrated at 0, and shift_(d²)(1) = 1. At w = 1, Gain_𝒞(1, ρ, τ) would need 1 ≤ ρ, so it fails for every ρ < 1 and τ ≥ 0, as it must: such a class does not exclude the 1-cube.
- *The zero class.* Every shift is 0, so Gain holds for every ρ ≥ 0 and every τ. For k ≥ 1 it fails for ρ < 0 and τ ≥ 0: at k = 1, G = ℤ/2, d = 0 and w = 1 the conclusion reads 0 ≤ ρ. For τ < 0 no member is concentrated at τ·w, since a scatter is at least 0, so Gain_𝒞(k, ρ, τ) holds for every class and every ρ.
- *Concentration is needed.* In the line class, which excludes the 2-cube (1.4(ix)), take k = 2, G = (ℤ/2)², wt(x) the number of coordinates equal to 1, and d(x, y) = |wt(x) − wt(y)|. Then shift_(d²)((1, 0)) = shift_(d²)((0, 1)) = 1, while shift_(d²)((1, 1)) is the mean of 4, 0, 0, 4, which is 2 = k·w at w = 1. So without the concentration hypothesis no ρ < 1 works. This member is concentrated at e only for e ≥ 2: x ↦ d(x, x + (1, 1))² takes the values 4, 0, 0, 4 and has scatter 2, so it is not concentrated at τ·w for τ < 2, and the τ of (e) is less than 1.
- *The constants.* For k = 2 and θ = η/2 with η = 1/2, ρ = 1 − 1/16 = 0.9375 and τ = 1/128 = 0.0078125.

### Examples

Cyclic and binary groups (4.1); translation-invariant members (4.2); ℤ/2 (4.3).

### Dependencies

4.1 needs 1.2 and CATZeroSpaces §1.4. 4.2 needs 1.2 and 4.1. 4.3 needs 1.2, 2.3, 4.1 and 4.2, and its Checks 1.4.

## Layer 5: concentration on words

### 5.1 Words, weights and ports

W(n, b) is the group of words of n symbols, each symbol an element of (ℤ/2)^b (Mathlib `ZMod` 2). It has 2^(bn) elements and exponent 2. wt(a) is the number of nonzero symbols of a, and H(x, y) = wt(x − y) is the Hamming distance of symbols (Mathlib `hammingDist`). The *ports of weight m* are P(n, b, m) = {a : wt(a) ≤ m}. For A ∈ ℝ, a member d of 𝒞 on W(n, b) is *A-smooth* if d(x, y)² ≤ (A²/n)·H(x, y) for all x, y.

(a) H(x + z, y + z) = H(x, y) and H(x, x + y) = wt(y). If wt(x) ≤ p + q, then x = a + c with wt(a) ≤ p and wt(c) ≤ q. If wt(x) ≤ k·m, then x is a sum of k words of weight at most m. And |P(n, b, m)| ≤ 2^(n + bm).

Route. Translation invariance of the Hamming distance; keep min(p, wt x) of the nonzero symbols in a and the rest in c; induction on k. For the ports: there are at most 2^n supports, and each carries at most 2^(bm) words.

*Needs:* Mathlib `hammingDist`, `ZMod`.

Locators: OAI26lib HeckeWeil/Flats/Euc/Word.lean (Symbol, Word, card, bit, wt, H, H_offset, H_step, cut, partition, Ports, degree).

*Status:* T1.

**Checks.**

- *A small count.* |P(3, 1, 1)| = 1 + 3 = 4 ≤ 2^(3 + 1) = 16, and |W(3, 1)| = 8.
- *Symbols, not bits.* In W(2, 2), the word ((1, 1), (0, 0)) has weight 1, while it has two nonzero bits.

### 5.2 Lipschitz functions on words

(b) If c ≥ 0 and g : W(n, b) → ℝ has g(x) − g(y) ≤ c·H(x, y) for all x, y, then 𝔼_x (g(x) − g(x + a))² ≤ n·c² for every a.

(c) If e > 0, c ≥ 0, n·c² ≤ e²/2 and f(x) − f(y) ≤ c·H(x, y) + e/8 for all x, y, then scatter(f) ≤ e.

Route.
- (b) Write a as a sum of n words a_i of weight at most 1, by (a). Each has 𝔼_x (g(x) − g(x + a_i))² ≤ c², and 4.1(a) for the square function (g(x) − g(y))² adds them.
- (c) g(x) = min_y (f(y) + c·H(x, y)) is c-Lipschitz for H, with g ≤ f ≤ g + e/8.
  - Then e·|f(x) − f(z)| ≤ e·|g(x) − g(z)| + e²/8 ≤ (g(x) − g(z))² + e²/2.
  - Averaging at displacement a with (b) gives e·𝔼_x |f(x) − f(x + a)| ≤ n·c² + e²/2 ≤ e². Conclude by 4.1(b).

(b) is 4.1(a) for the square function (g(x) − g(y))², the squared distance of the real line pulled back along g. (c) also follows from a variance bound for g. A function that is c-Lipschitz for H has variance at most n·c², by the Efron–Stein inequality (RandomMatrices §2.1). For symbols of one bit, the Poincaré inequality of BooleanFunctionAnalysis §2.3 gives n·c²/4. Then scatter(f) ≤ scatter(g) + e/8 ≤ (n·c²)^(1/2) + e/8 ≤ e. The library's route uses neither: it bounds each translation separately by (b), for every b.

*Needs:* §§4.1, 5.1.

Locators: OAI26lib HeckeWeil/Flats/Euc/Scatter.lean (lip_step, concentration).

*Status:* T1.

**Checks.**

- *(b) is attained.* For n = b = 1 and g(x) = c·x on W(1, 1) = {0, 1}, 𝔼_x (g(x) − g(x + 1))² = c² = n·c².
- *The variance route.* At n·c² = e²/2 it gives scatter(f) ≤ e/√2 + e/8 ≈ 0.832·e ≤ e.

### 5.3 Smooth members are concentrated

(d) Let A > 0, n > 0 and d an A-smooth member. Then d ≤ A, and for every e > 0 and every a, d(x, x + a)² − d(y, y + a)² ≤ (32A⁴/(e·n))·H(x, y) + e/8.

(e) Let A, e > 0. For all n > 0 with n·e⁴ ≥ 2·(32A⁴)², every b and every A-smooth member d on W(n, b), d is concentrated at e.

Route.
- (d) First, d(x, y)² ≤ (A²/n)·n = A². The triangle inequality bounds d(x, x + a) − d(y, y + a) by d(x, y) + d(x + a, y + a), and the sum d(x, x + a) + d(y, y + a) by 2A. Moreover 2A·d(u, v) ≤ (16A⁴/(e·n))·H(u, v) + e/16, by smoothness and 2αβ ≤ α² + β². Finally H(x + a, y + a) = H(x, y).
- (e) Apply (c) with c = 32A⁴/(e·n) and f(x) = d(x, x + a)²: n·c² = (32A⁴)²/(e²·n) ≤ e²/2 exactly when n·e⁴ ≥ 2·(32A⁴)².

*Needs:* §§1.2, 4.2, 5.1, 5.2.

Locators: OAI26lib HeckeWeil/Flats/Euc/Scatter.lean (Smooth, diameter, modulus, calm).

*Status:* T1.

**Checks.**

- *The threshold.* For A = e = 1, (e) applies from n = 2·32² = 2048 on.
- *Smoothness bounds the diameter.* A 1-smooth member on W(4, 1) has d ≤ 1, while the Hamming distance reaches 4.

### Examples

Small port counts (5.1); the linear function on one bit (5.2); the threshold 2048 (5.3).

### Dependencies

5.1 needs Mathlib only. 5.2 needs 4.1 and 5.1. 5.3 needs 1.2, 4.2, 5.1 and 5.2.

## Layer 6: meshes

### 6.1 Meshes

𝒞-meshes are those of ArithmeticTensorProductFormulaPartVI §6.1(a), which defines them for every pseudometric family, so for every class of 1.1. A *𝒞-mesh with N ports and d routes* is a 𝒞-mesh there on the set of ports {1, …, N} with d directions; its steps σ_1, …, σ_d are called *routes* here. So the routes are connected involutions, and every member p of 𝒞 on the ports whose routes all have length at most 1 has a port y with 𝔼_x p(y, x) ≤ 3.

Lean: `IsMesh`, on the ports Fin N.

*Needs:* §1.1; 1.4 (for the second Check only); ArithmeticTensorProductFormulaPartVI §6.1.

Locators: OAI26lib HeckeWeil/Flats/Euc/Mesh.lean (Mesh).

*Status:* notation for ArithmeticTensorProductFormulaPartVI §6.1(a).

**Checks.**

- *One port.* With N = 1 and d = 0 every class has a mesh, since every member on a point vanishes. So a statement that meshes exist says something only when it asks for many ports.
- *The hypercube is not a mesh for the line class.* Take N = 2^e ports {0, 1}^e, the e coordinate flips as routes, and the member p(x, y) = |wt(x) − wt(y)| of the line class, in which every route has length 1. The smallest mean distance min_y 𝔼_x |wt(x) − wt(y)| is about 1.5710 for e = 16, 2.2392 for e = 32, 3.1791 for e = 64 and 4.5047 for e = 128. So from e = 64 on, no port is within mean distance 3, although the degree e satisfies e^r ≤ 2^e for every r ≤ 10 at e = 64.

### 6.2 Iterating the gain

Let k ≥ 1 and A > 0.

(a) Let ρ, τ > 0 with Gain_𝒞(k, ρ, τ). Then for all j ≥ 0 and r ≥ 1, for all large n, the following holds for every b, every A-smooth member d on W(n, b), every m with n = r·k^j·m and every x with wt(x) ≤ k^j·m: shift_(d²)(x) ≤ ρ^j·A²/r.

(b) If 𝒞 excludes the k-cube, there is q ≥ 1 such that for all large n divisible by q, every b and every A-smooth member d on W(n, b), some x has 𝔼_y d(x, y) ≤ 1.

Route.
- (a) Induction on j, for all r at once. For j = 0, d(y, y + x)² ≤ (A²/n)·wt(x) ≤ A²/r.
- (a), the step: put w = ρ^j·A²/(r·k). For large n, 5.3(e) makes d concentrated at τ·w. Split x into k words of weight at most k^j·m (5.1(a)). The induction at r·k bounds each of their shifts by w, and Gain gives ρ·k·w = ρ^(j+1)·A²/r.
- (b) With ρ, τ from 4.3(e), take j with ρ^j < 1/A² and put q = k^j.
  - (a) at r = 1 gives shift(a) ≤ 1 for every a, since wt(a) ≤ n = k^j·m.
  - Averaging over a gives 𝔼_x 𝔼_y d(x, y)² ≤ 1. Pick x accordingly, and use 2d ≤ 1 + d².

*Needs:* §§4.1, 4.3, 5.1, 5.3.

Locators: OAI26lib HeckeWeil/Flats/Euc/Iterate.lean (stage, small_mean).

*Status:* T1.

**Checks.**

- *The base case.* For j = 0, r = 2, n = 8 and m = 4, a 1-smooth member has shift_(d²)(x) ≤ 4/8 = 1/2 = ρ⁰·1/2 for every x of weight at most 4.

### 6.3 Polishing and walks

Let n ≥ 1 and A > 0.

(c) If d is a member on W(n, b) with d(x, y)² ≤ (A²/n)·H(x, y) + 1 for all x, y, then some A-smooth member d′ has d ≤ d′ + 2.

(d) Let r ≥ 1, n ≤ r·m, and let d be a member on W(n, b) with d(x, x + a) ≤ 1 for all x and a ∈ P(n, b, m). Then every word is a sum of r ports, and d(x, y)² ≤ (r⁴/n)·H(x, y) + 1 for all x, y.

Route.
- (c) Let φ_t(x) be the point of the Euclidean space on the disjoint union of the pairs (i, symbol) and the words W(n, b) whose coordinates are (A²/(2n))^(1/2) at (i, x_i), t at x, and 0 elsewhere.
  - Then ‖φ_t(x) − φ_t(y)‖² = (A²/n)·H(x, y) + 2t² for x ≠ y, and ‖φ_1(x) − φ_0(x)‖ = 1.
  - φ_1 dominates d, so 1.2(iv) extends d to the union of two copies of W(n, b), dominated by φ_1 on the first copy and by φ_0 on the second.
  - Let d′ be its restriction to the second copy. The triangle inequality through the two links gives d ≤ d′ + 2.
- (d) Split y − x into r ports (5.1(a)). If H(x, y) ≤ m, then d(x, y) ≤ 1. Otherwise d(x, y) ≤ r along the walk, and n ≤ r·m < r·H(x, y) gives r² ≤ (r⁴/n)·H(x, y).

*Needs:* §§1.2, 5.1.

Locators: OAI26lib HeckeWeil/Flats/Euc/Polish.lean (two_cells, Pins, Wheel, loc, loc_sq, loc_one, polish, walk, prepay).

*Status:* T1.

**Checks.**

- *The placement.* For n = 2, b = 1 and A² = 2, the words 00 and 11 have H = 2, and ‖φ_1(00) − φ_1(11)‖² = (2/2)·2 + 2 = 4; a member with d(00, 11)² ≤ 2 + 1 = 3 is dominated there.

### 6.4 Meshes exist

(e) If k ≥ 1 and 𝒞 excludes the k-cube, then for all r ≥ 1 and s₀ ∈ ℕ there are e ≥ s₀ and d with d^r ≤ 2^e, and a 𝒞-mesh with 2^e ports and d routes. In particular, for k ≥ 1, if there is no flat over ℚ on ℝ^k, such meshes exist for 𝒞_ℚ: their last condition is asked of the wire pseudometrics of all dual-test prices over ℚ on the ports (1.3(vi), 2.3(e)).

Route.
- Put l = 2r, take q and a threshold n₀ ≥ 1 of 6.2(b) at A = l² (a threshold may always be raised), and put m = q·(n₀ + s₀), n = l·m, e = l·n and d = |P(n, l, m)|. Then n ≥ 1, so 6.3 and smoothness apply. By 5.1(a), d^r ≤ 2^((n + l·m)·r) = 2^e.
- Number W(n, l) by {1, …, 2^e}. The routes are the translations by ports: involutions, since the group has exponent 2, and connected by 6.3(d).
- Let p be a member whose routes have length at most 1. 6.3(d), with l in place of r, gives p(x, y)² ≤ ((l²)²/n)·H(x, y) + 1. Then 6.3(c) gives an l²-smooth d′ with p ≤ d′ + 2, and 6.2(b) a point of mean d′-distance at most 1, hence of mean p-distance at most 3.

Lean: `exists_isMesh` states the first sentence of (e).

OAI26 Definition 11.1 (p. 54) asks of its ports a Poincaré bound V(x) ≤ γ·E_G(x), for graphs of bounded degree and every assignment into a spectral space. Its Proposition 11.2 (p. 55) builds them by a graph product from its Lemma 11.3. A mesh here asks instead for one port at mean distance at most 3 whenever every route has length at most 1, with degree d ≤ N^(1/r). It lives on the Cayley graph of the group of words with the ports as generators, and uses no product.

*Needs:* §§1.3, 2.3, 5.1, 6.1, 6.2, 6.3; ArithmeticTensorProductFormulaPartVI §6.1.

Locators: OAI26lib HeckeWeil/Flats/Euc/Mesh.lean (MeshAPI, which is (e) for 𝒞_ℚ), HeckeWeil/Flats/Euc/MeshProof.lean (transport; the instance of MeshAPI, under the law class).

*Status:* T1.

**Checks.**

- *The exponent count.* For r = 3, l = 6 and n = 6m, d ≤ 2^(n + 6m) = 2^(2n), so d³ ≤ 2^(6n) = 2^e with e = 6n.
- *Large meshes are needed.* By the Check of 6.1, a mesh with few ports always exists; (e) gives meshes with at least 2^(s₀) ports for every s₀.

### Examples

One port and the hypercube (6.1); the base case (6.2); the placement (6.3); the exponent count (6.4).

### Dependencies

6.1 needs 1.1 and ArithmeticTensorProductFormulaPartVI §6.1. Its second Check uses 1.4. 6.2 needs 4.1, 4.3, 5.1 and 5.3. 6.3 needs 1.2 and 5.1. 6.4 needs 1.3, 2.3, 5.1, 6.1, 6.2, 6.3 and ArithmeticTensorProductFormulaPartVI §6.1.

## Layer 7: the orientation frame

### 7.1 Palettes and beacons

(a) Let L ∈ ℕ. A *palette* consists of a natural M ≥ L, a real ε > 0 and a finite set t ⊂ ℝ^k containing 0, lamp_L(a) for every axis a, and ±M·e_i for every i. A member d of 𝒞 on {1, 2} × ℝ^k (two copies of ℝ^k) *holds for* the palette if:
- d((c, x), (c, y)) ≤ ‖x − y‖ + ε for c = 1, 2 and x, y ∈ t;
- d((1, x), (2, x)) ≤ 1 for x ∈ t;
- 2M ≤ d((c, −M·e_i), (c, M·e_i)) + ε for c = 1, 2 and every i.

The palette is an *η-beacon* for 𝒞 if every member on {1, 2} × ℝ^k that holds for it has an axis a with d((1, 0), (2, 0)) + k·L ≤ k·d((1, 0), (2, lamp_L a)) + η.

(ii) Let k ≥ 1, and let 𝒞 exclude the (k + 1)-cube. Let palettes p_j, for j in a set with an ultrafilter u, have M_j → ∞ and ε_j → 0 along u, and let every x ∈ ℝ^k lie in t_j for u-almost all j. Then for every η > 0 some p_j is an η-beacon. Hence, for every L and every η > 0, some palette is an η-beacon.

Route.
- Otherwise pick for each j a member d_j that holds for p_j and fails the beacon inequality. The caps and the links bound its values eventually, so 1.2(v) gives a limit member q on {1, 2} × ℝ^k.
- On each copy, q is dominated, the caps holding with ε_j → 0. Every e_i is hit by 2.1(b), from saturation and the caps, hence exact by 2.1(a), and each copy is an isometric chart by 2.1(c).
- The links make the two copies a strip, and 3.2(c) gives an axis with q((1, 0), (2, 0)) + k·L ≤ k·q((1, 0), (2, lamp_L a)). The failures give, in the limit, q((1, 0), (2, 0)) + k·L ≥ k·q((1, 0), (2, lamp_L a)) + η for every axis, a contradiction since η > 0.
- For the second sentence, take the palettes with M = n + L, ε = 1/(n + 1) and t = {0} ∪ {lamps} ∪ {±M·e_i} ∪ F. Index them by the pairs (n, F) with F ⊂ ℝ^k finite, along an ultrafilter finer than the product of the filters of large n and of large F.

*Needs:* §§1.2, 2.1, 3.2; 1.4 (for the Check only); Mathlib `Ultrafilter`.

Locators: OAI26lib HeckeWeil/Flats/Euc/Beacon.lean (Palette, Palette.Holds, Beacon, beacon_limit, paint, beacon).

*Status:* T1.

**Checks.**

- *Euclidean copies.* Let 𝒞 be a class in which ℝ^(k+1) lies, for instance, for k = 1, the Euclidean class of the plane over a field of characteristic 0 (1.4(x)). Such a class does not exclude the (k + 1)-cube. Pull the distance of ℝ^(k+1) back to {1, 2} × ℝ^k, placing copy c at height c − 1. This member holds for every palette. For it, the axis inequality would read 1 + k·L ≤ k·(1 + L²)^(1/2) + η, and k·(1 + L²)^(1/2) ≤ k·L + k/(2L). So when L ≥ k and η < 1/2, the inequality fails for every axis, and no such palette is an η-beacon for 𝒞: the hypothesis of (ii) is needed. At k = 1, L = 10: 11 against √101 + η ≈ 10.0499 + η.

### 7.2 Frames, chains and the chain bound

(b) Frames of dimension k are those of ArithmeticTensorProductFormulaPartVIII §0.7, with their naturals M ≥ L ≥ 1, h and m, their set Σ of sites with the centre o, the diodes δ_a and the antipodes π_i^±, their marks μ, their caps c and their splice ς; the diodes there are indexed by tips, which are the axes a here. So are the rows r, s : Σ → S, fitting rows, pairs and chains, catalyst(r), credit = 2k·M and probe(r, s, a) = d(r o, s δ_a). That section reads fitting, pairs, chains, catalyst and probe for the wire pseudometric d of a dual-test price over ℚ on S. Here they are read, by the same formulas, for a member d of a class 𝒞 on a set S (1.1). The frame is *η-valid* for 𝒞 if for every set S and every member d of 𝒞 on S:
- (edge) every pair (r, s) has an axis a with d(r o, s o) + h·(catalyst(r) + catalyst(s)) ≤ 2h·credit − k·L + k·probe(r, s, a) + η;
- (chain) every chain and every axis a have (k/m)·Σ_i probe(r_i, s_i, a) + h·Σ_i (catalyst(r_i) + catalyst(s_i)) ≤ 2h·m·credit + k·L + η.

Lean: `Frame`, with `Frame.Fits`, `Frame.IsPair`, `Frame.IsChain`, `Frame.catalyst`, `Frame.credit`, `Frame.probe` and `Frame.IsValid`; a chain there is a pair of sequences of rows, of which the first m pairs count.

(i) For every class, frame with c(o, δ_a) ≤ L for every axis a, m·ς ≤ 1 and 4m³ ≤ L, every member and every chain: Σ_i probe(r_i, s_i, a) ≤ m·L + 3 for every axis a.

Route of (i).
- Put ref = r_0 δ_a, X_i = s_i o, Y_i = s_i δ_a, V_i = d(X_i, ref)², i⁻ the cyclic predecessor of i, and t_i = d(X_(i⁻), Y_i).
- The distances: d(X_(i⁻), X_i) ≤ 2, through the splice or the closing link and then the link of the pair; d(Y_i, X_i) ≤ c(o, δ_a) ≤ L, since s_i fits; and d(Y_i, ref) ≤ 2m, since d(r_0 x, s_i x) ≤ 2i + 1 for every site x along the chain.
- The quadrilateral inequality 1.2(iii) for X_(i⁻), Y_i, X_i, ref gives t_i² + V_i ≤ 4 + L² + 4m² + V_(i⁻). With (t_i − L)² ≥ 0 this gives 2L(t_i − L) ≤ V_(i⁻) − V_i + 8m².
- The V_i telescope around the cycle, so Σ_i t_i ≤ m·L + 4m³/L ≤ m·L + 1.
- Finally probe(r_i, s_i, a) ≤ d(r_i o, X_(i⁻)) + t_i ≤ ς·[i > 0] + [i = 0] + t_i, which sums to at most m·ς + 1 + m·L + 1 ≤ m·L + 3.

*Needs:* §§1.1, 1.2; ArithmeticTensorProductFormulaPartVIII §0.7.

Locators: OAI26lib HeckeWeil/Flats/Euc/Frame.lean (Frame, Frame.Fits, Frame.Joins, Frame.Pair, Frame.Chain, Frame.catalyst, Frame.credit, Frame.probe, Frame.Valid), HeckeWeil/Flats/Euc/Cycle.lean (Fits.loss, Fits.credit, Fits.defect, Pair.credit, Costs, Chain.short, Chain.prev_link, Chain.probes, Costs.valid).

*Status:* frames, their rows, pairs and chains: notation for ArithmeticTensorProductFormulaPartVIII §0.7; validity for a class: definition; (i) T1.

**Checks.**

- *One pair.* For m = 1, L ≥ 4 and ς ≤ 1, a chain is one pair (r_0, s_0) with d(r_0 x, s_0 x) ≤ 1 for every site x, and probe(r_0, s_0, a) ≤ d(r_0 o, s_0 o) + d(s_0 o, s_0 δ_a) ≤ 1 + L ≤ m·L + 3.
- *Fitting rows cost at most the credit.* If r fits, d(r π_i^+, r π_i^−) ≤ c(π_i^+, π_i^−) = 2M, so catalyst(r) ≤ 2k·M = credit.

### 7.3 Valid frames

(iii) Let k ≥ 1 and let 𝒞 exclude the (k + 1)-cube. For every η > 0 some frame of dimension k is η-valid for 𝒞. In particular, for k ≥ 1, if there is no flat over ℚ on ℝ^(k+1), then for every η > 0 some frame of dimension k is η-valid in the sense of ArithmeticTensorProductFormulaPartVIII §0.7: it satisfies (edge) and (chain) for the wire pseudometric of every dual-test price over ℚ on every set S (1.3(vi), 2.3(e)).

The last sentence of (iii) is the orientation class that ArithmeticTensorProductFormulaPartVIII §0.7 states and takes as a hypothesis.

Route.
- *The frame.* Take m > 3k/η, L = 4m³ and an η-beacon palette by (ii). Put Σ = t, with μ the inclusion, o = 0, δ_a = lamp_L a and π_i^± = ±M·e_i. Take the caps to be positive rationals in [‖x − y‖, ‖x − y‖ + ε], equal to ‖x − y‖ when that is a positive integer, so that c(o, δ_a) = L and c(π_i^+, π_i^−) = 2M. Take h > (1 + k·L)/ε and ς = 1/m.
- *(chain).* By (i), (k/m)·Σ probe ≤ k·L + 3k/m ≤ k·L + η, and fitting rows have catalyst at most credit.
- *(edge), large deficit.* If 2·credit − catalyst(r) − catalyst(s) > ε, any axis works: d(r o, s o) ≤ 1, and h times the excess exceeds 1 + k·L.
- *(edge), small deficit.* Otherwise credit − catalyst ≤ ε for both rows, so 2M ≤ d(row π_i^+, row π_i^−) + ε. Pull d back along (c, x) ↦ (r if c = 1, s if c = 2) at x for x ∈ Σ, and at o otherwise; the pull-back holds for the palette. The beacon gives d(r o, s o) + k·L ≤ k·probe(r, s, a) + η. Add h·(catalyst(r) + catalyst(s)) ≤ 2h·credit.

Lean: `exists_frame_isValid` states the first sentence of (iii).

*Needs:* §§1.3, 2.3, 7.1, 7.2; ArithmeticTensorProductFormulaPartVIII §0.7.

Locators: OAI26lib HeckeWeil/Flats/Euc/Frame.lean (FrameAPI, which is (iii) for 𝒞_ℚ), HeckeWeil/Flats/Euc/Orientation.lean (cover, axisDist, the instance of FrameAPI, under the law class).

*Status:* T1.

**Checks.**

- *The parameters.* For k = 1 and η = 1/2, m = 7 > 6 and L = 4·343 = 1372, and the chain bound gives (1/7)·(7·1372 + 3) = 1372 + 3/7 ≤ L + η.

### Examples

Euclidean copies (7.1); one pair (7.2); the parameters at k = 1 (7.3).

### Dependencies

7.1 needs 1.2, 2.1 and 3.2, and its Check 1.4. 7.2 needs 1.1, 1.2 and ArithmeticTensorProductFormulaPartVIII §0.7. 7.3 needs 1.3, 2.3, 7.1, 7.2 and ArithmeticTensorProductFormulaPartVIII §0.7.

## Layer 8: soundness of paid certificates

Here H is an exact price on ℝ^k over a field K (ArithmeticTensorProductFormula §2.3), V is a view of a finite set X on ℝ^k (ArithmeticTensorProductFormula §3.1), and the price H(V, T) of a view is the price of the expansion of T on the dense layout of the classes (ArithmeticTensorProductFormula §3.2). Paid certificates are the derivations of paid functions, with values in ℚ, by the eight rules of ArithmeticTensorProductFormulaPartIV §5.1, whose notation 8.4 fixes: raising the cost, the zero function, functions seen at one point, products, pull-backs, sums over wires, sums of N functions near one point, and moving the points.

### 8.1 The width of a ball and the price of a wire

(c) Let s ⊂ ℝ^k be nonempty and finite, with every point within distance R ≥ 0 of one point. Then w(s) ≤ 2k·R. And for every price P on ℝ^k at a tariff C over a field, and every nonempty finite Y, the all-ones tensor on Y, in the view in which exactly the points p and q see Y, has P-price (‖p − q‖ + c_C)·ln|Y|.

Route.
- The width bound: translate to the centre, since w is invariant (ArithmeticTensorProductFormula §1.3). Then max_(x∈s)⟨g, x⟩ ≤ R·Σ_i |g_i|, and √(2π)·∫ |g_i| dγ = 2.
- The wire: the expansion of the all-ones tensor is the sum of the |Y| unit entries on the classes at {p, q}, a block family there. Each costs 0, being the image of 1 on a one-element layout under a local matrix of operator norm 1, and back. Law (5) of ArithmeticTensorProductFormula §2.3 gives soft at the width w({p, q}) + c_C = ‖p − q‖ + c_C of |Y| zeros. When p = q this is the all-ones vector at one point, of price c_C·ln|Y|.

*Needs:* ArithmeticTensorProductFormula §§1.3, 2.1, 2.2, 2.3, 3.1 and 3.2.

Locators: OAI26lib HeckeWeil/Flats/Barrier/Bit.lean (bit, wire, wire_le, pi_one, width_ball), HeckeWeil/T/Width/Basic.lean (ball).

*Status:* T1.

**Checks.**

- *Equality in the width bound.* For s = {0, 1} ⊂ ℝ¹, within 1/2 of 1/2, w(s) = 1 = 2·1·(1/2).
- *One point, flag on.* For p = q at a tariff with the flag on, the formula gives (λ/2)·ln|Y| = λ·ln ‖(1, …, 1)‖₂, the charge of the ℓ² norm of the all-ones vector.
- *Two points at the cold tariff.* For ‖p − q‖ = 2 and |Y| = 2^n the price is 2n·ln 2.

### 8.2 Traces and their extension to layouts

A function F on a finite set with a view is *pure* if it is a constant times a product, over finitely many points p, of functions seen at p. For f : X → K, an *H-trace of cost a* on V is a finite set Z, a view U of Z, a tensor T : Z → K with H(U, T) ≤ a·ln 2, and a function F on X × Z that is pure for the product view V × U, with f(x) = Σ_z T(z)·F(x, z) for all x.

(b) Let f have an H-trace of cost a on V, and let L be a layout of a finite set Y with s : X → Y such that V sees at most what the view of L sees through s. Then some g : Y → K has H(L, g) ≤ a·ln 2 and g∘s = f. In particular this holds over K = ℚ.

Route. Extend each local factor of F, pulled back through s, to a function seen at its point on the layout of L. The matrix (y, z) ↦ G(y, z) so obtained is a local matrix at the cold tariff, and its operator norm for the trivial absolute value is at most 1. So law (4) of ArithmeticTensorProductFormula §2.3 gives H(L, G·T) ≤ H(U, T), and g = G·T has g∘s = f.

*Needs:* ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1 and 3.2.

Locators: OAI26lib HeckeWeil/Flats/Barrier/Sound.lean (Trace, Trace.mono, Trace.zero, Trace.pure, Trace.mul, Trace.pull, Trace.place, Trace.extend, Trace.realize).

*Status:* definitions; (b) T1.

**Checks.**

- *A pure function costs nothing.* A pure f has the trace with Z a point, U trivial, T = 1 and F = f, of cost 0, since H(U, 1) = 0.
- *Cold tariff.* For the trivial absolute value every nonzero local matrix has operator norm 1 (ArithmeticTensorProductFormula §2.1, Checks), so the extension step of (b) costs nothing over every field.

### 8.3 Soundness

(a) If f : X → ℚ is paid at a on V (ArithmeticTensorProductFormulaPartIV §5.1), then f has an H-trace of cost a on V, for every exact price H on ℝ^k over ℚ. With (b): H(L, f) ≤ a·ln 2 whenever f is paid at a on the view of a layout L.

The last sentence of (a) is the soundness statement ArithmeticTensorProductFormulaPartIV §5.2(ii), which that roadmap states and this section proves.

Route. Induction on the certificate.
- Raising the cost keeps the same trace. The zero function has the trace with T = 0. A function seen at one point has the trace with Z a point, T = 1 and F = f, of price 0 by laws (2) and (3).
- Products: Z × Z′, T ⊗ T′ and F·F′, by law (2). Pull-back: pure functions pull back.
- Moving: the moved U has H-price r·H(U, T), by exactness (dilation and translation).
- Summed indices: let U be the view in which p_i and q_i see y_i. Summing a trace on V × U over the indices of U gives a trace on V with tensor 1 ⊗ T on (indices of U) × Z, of cost a + H(U, 1)/ln 2. Here H(U, 1) = Σ_i ‖p_i − q_i‖·ln|Y_i| by (c) at c_C = 0 and law (2), which is at most the stated cost times ln 2. If some Y_i is empty the tensor is 0, of price −∞.
- Sums of N (for N = 0 the sum is the zero function, with the trace T = 0):
  - By (b), each summand extends to the layout of the expansion of V, with price at most a·ln 2.
  - Let s = {p} ∪ (support of V). The Fold of ArithmeticTensorProductFormulaPartIII §3.3(ii), at the width w(s) + (|s| + 1)·c_C with c_C = 0, bounds the sum by a·ln 2 + w(s)·⌈log₂ N⌉·ln 2.
  - w(s) ≤ 2k·r ≤ 8k·r by (c), and the sum is a trace through the layout itself.

*Needs:* §§8.1, 8.2, 8.4; ArithmeticTensorProductFormula §§1.3, 2.2, 2.3, 3.1 and 3.2; ArithmeticTensorProductFormulaPartIII §3.3; ArithmeticTensorProductFormulaPartIV §§5.1 and 5.2.

Locators: OAI26lib HeckeWeil/Flats/Paid.lean (Paid, the eight rules), HeckeWeil/Flats/Barrier/Sound.lean (Trace.mix, Trace.erase, Trace.sound, Trace.bound), HeckeWeil/T/Core/Direct.lean (pad, the Fold width).

*Status:* T1 given ArithmeticTensorProductFormulaPartIII §3.3(ii) (T2 there).

**Checks.**

- *A wire.* The wire indicator [y = y′] on Y × Y, y seen at p and y′ at q, is paid at ‖p − q‖·⌈log₂|Y|⌉ (8.4, Checks; ArithmeticTensorProductFormulaPartIV §5.1, Checks). For |Y| = 3 and ‖p − q‖ = 1 that cost gives the bound 2·ln 2 ≈ 1.386294, above its price ln 3 ≈ 1.098612 from (c).
- *Negative costs.* Only the zero function is paid at a negative cost (8.4, Checks), consistent with H(L, 0) = −∞.

### 8.4 Paid certificates

Paid functions are those of ArithmeticTensorProductFormulaPartIV §5.1. For k ∈ ℕ, a finite set X, a view V of X on the points of ℝ^k (ArithmeticTensorProductFormula §3.1), f : X → ℚ and a ∈ ℝ, *f is paid at a on V* when Paid(V, f, a) holds there: f is obtained by finitely many applications of its eight rules (mono), (zero), (here), (mul), (pull), (wires), (mix) and (place). A *paid certificate* is such a derivation. As there, a function on X is *seen at* a point p under V if it is constant on the classes of ~_p; and for s : Y → X, a view W of Y *sees at least what V sees through s* if y ~_q y′ under W implies s(y) ~_q s(y′) under V, at every point q.

*Needs:* 8.1 (for the third Check only); ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1; Mathlib `Nat.clog`.

Locators: OAI26lib HeckeWeil/Flats/Paid.lean (joint; Paid and its eight constructors mono, zero, here, mul, pull, wires, mix, place; const, mul_left, weaker, prod).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §5.1.

**Checks.**

- *Negative costs.* Only the zero function is paid at a negative cost. By induction on the rules: (zero) concludes with the zero function, (here) concludes at cost 0, and (mix) over an empty index set has no premise and concludes with the empty sum, the zero function. Every other rule that concludes at a negative cost has a premise at a negative cost, the zero function by induction, and then concludes with the zero function: (mono) and (pull) do not lower the cost of their one premise, (wires) adds a cost at least 0 to it and (place) multiplies it by r > 0, and these four carry the zero function to the zero function; (mul) adds two costs, so one factor is the zero function, and so is the product; (mix) over a nonempty index set adds a cost at least 0 to the cost a that all its premises share, so every f_i is the zero function, and so is their sum. For instance (mix) with I empty and a = −5 pays the empty sum at −5 + 8k·r·⌈log₂ 0⌉ = −5, as ⌈log₂ 0⌉ = 0, and that sum is the zero function.
- *A wire.* For a finite Y and points p, q, the wire indicator [y = y′] on Y × Y, under the view in which p sees y and q sees y′, is paid at ‖p − q‖·⌈log₂|Y|⌉. Add z ∈ Y, seen at p and at q: then [y = z] is seen at p and [z = y′] at q, their product is paid at 0 (here, mul), and (wires) sums out z, since Σ_z [y = z]·[z = y′] = [y = y′]. For |Y| = 3 and ‖p − q‖ = 1 the cost is ⌈log₂ 3⌉ = 2.
- *Moving multiplies the cost.* Take |Y| = 2 and the wire between p = e_1/2 and q = −e_1/2 in ℝ¹, paid at 1 by the previous Check. (place) with x ↦ 2x carries it to the wire between the poles e_1 and −e_1, paid at 2, the cost the previous Check gives there directly. At a tariff with c_C = 0 that wire has price (2 + 0)·ln 2, that is 2 bits (8.1(c)); a rule that divided the cost by r would pay it at 1/2, below its price, which no sound rule may do.

### Examples

Balls and wires (8.1); pure functions (8.2); the wire certificate (8.3, 8.4).

### Dependencies

8.1 needs ArithmeticTensorProductFormula §§1.3, 2.1, 2.2, 2.3, 3.1 and 3.2. 8.2 needs ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1 and 3.2. 8.3 needs 8.1, 8.2 and 8.4, ArithmeticTensorProductFormula §§1.3, 2.2, 2.3, 3.1 and 3.2, ArithmeticTensorProductFormulaPartIII §3.3, and ArithmeticTensorProductFormulaPartIV §§5.1 and 5.2. 8.4 needs ArithmeticTensorProductFormulaPartIV §5.1 and ArithmeticTensorProductFormula §3.1. Its third Check uses 8.1.

## Layer 9: the two-place obstruction

Tips, closeness Near_z, the rail view of the words x : {tips} → A and the return rail ret are those of ArithmeticTensorProductFormulaPartIV, in the notation of 9.4, and the deck is defined in 9.4. When |A| = 2^n there are 2^(2k·n) words.

### 9.1 Prices on the deck

Let P be a price on ℝ^k at a tariff C over a field K, and let |A| = 2^n. For tensors on the deck:

(i) If c_C ≤ 1, a sum of two tensors of P-price at most b·ln 2 has P-price at most (b + 4k + 2)·ln 2.

(ii) Every T has P(T) ≤ charge‖T‖_C + 2k·n·ln 2.

(iii) If c_C = 0 and ι : ℚ → K is a ring map, then P(ι∘ret) = 2k·n·ln 2.

Route.
- (i) Apply ArithmeticTensorProductFormulaPartIII §3.3(ii) on s = {0} ∪ {poles}, 2k + 1 points within distance 1 of 0. The Fold width is w(s) + (|s| + 1)·c_C ≤ 2k + (2k + 2) = 4k + 2 by 8.1(c), and soft_w of two values is at most their maximum plus w·ln 2.
- (ii) On the atom at 0, T costs at most charge‖T‖_C: apply law (4) of ArithmeticTensorProductFormula §2.3 to T as a local matrix from a one-point layout, whose unit costs 0. Moving the 2k tips from 0 to their poles, at distance 1 with 2^n letters each, adds 2k·n·ln 2 (law (6)).
- (iii) ret is the push-forward of the all-ones tensor on the words y : {1, …, k} → A, along the map y ↦ the word with letter y(i) at both tips of axis i, in the view where both poles of axis i see y(i).
  - The two prices agree by ArithmeticTensorProductFormula §4.1(b) and (c) at score 0. A tariff with c_C = 0 is nonarchimedean, hence full, as that layer asks.
  - By law (2) and 8.1(c), the second price is Σ_i (2 + 0)·n·ln 2.

*Needs:* §§8.1, 9.4; 8.3 and 8.4 (for the first Check only); ArithmeticTensorProductFormula §§2.1, 2.2, 2.3 and 4.1; ArithmeticTensorProductFormulaPartIII §3.3; ArithmeticTensorProductFormulaPartIV §7.2.

Locators: OAI26lib HeckeWeil/Flats/TripSpec.lean (pole, railView, returnRail), HeckeWeil/Flats/Barrier/Rail.lean (tip_card, grid_card, deck, arena, pad, join, upper, rail).

*Status:* T1 given ArithmeticTensorProductFormula §4.1 (T2 there) and ArithmeticTensorProductFormulaPartIII §3.3(ii) (T2 there).

**Checks.**

- *The return rail is paid at its price.* ret is the product over the axes of the wire indicators [x(1, i) = x(−1, i)], seen at poles at distance 2, each paid at 2·⌈log₂ 2^n⌉ = 2n. So ret is paid at 2k·n (ArithmeticTensorProductFormulaPartIV §7.2), and 8.3 gives H(ret) ≤ 2k·n·ln 2, which (iii) makes an equality.
- *k = 0.* There are no tips, the deck has one word, ret = 1, and (iii) gives price 0 = charge|1|.

### 9.2 Compatible prices and integral tensors

For a place v of ℚ, a coefficient field (F_v, ι_v) at v (ArithmeticTensorProductFormulaPartIII §1.1(a)), t > 0 and an exact price H on ℝ^k over ℚ, let P be compatible with H at v (ArithmeticTensorProductFormulaPartIII §1.2(c)), and let T be a tensor on a layout of a finite X with |T_x|_v ≤ 2^w for all x.

(iv) P(ι_v∘T) ≤ H(T) + t·w·ln 2 if v is finite; P(ι_v∘T) ≤ H(T) + t·(w + d)·ln 2 if v is infinite and |X| = 2^(2d); and P(ι_v∘T) ≤ H(T) if v is finite and T has integer entries.

(v) Let φ be a family of coefficient fields at the places of ℚ and D a thermal family for (H, φ, t) (ArithmeticTensorProductFormulaPartIII §1.3(d)). If T has integer entries and every price compatible with H at the infinite place has P(ι∘T) ≤ b·ln 2, then H(T) ≤ b·ln 2. And at every place some price is compatible.

(vi) Let K be a number field, H an exact price on ℝ^k over K, φ a family of coefficient fields at the places of K, t > 0 and D a thermal family for (H, φ, t). Then (iv) holds at every place v of K, with ‖T‖_v as in ArithmeticTensorProductFormulaPartIII (Conventions) and "integer entries" read as algebraic integers. And (v) holds with "every infinite place" in place of "the infinite place". (iv) and (v) are its case K = ℚ.

Route.
- (iv) Compatibility gives P(ι∘T) ≤ H(T) + t·ln‖T‖_v. At a finite v, ‖T‖_v ≤ 2^w. At an infinite v, ‖T‖_v ≤ 2^w·|X|^(1/2), the Euclidean norm. At a finite v, integers have |·|_v ≤ 1.
- (v) A regular measure is carried by its support (Mathlib `MeasureTheory.Measure.support_mem_ae_of_regular`). So the support of μ_v has full measure, and is nonempty for a probability; and almost every price is compatible.
- (v), the bound: suppose H(T) > b·ln 2, so T ≠ 0. In the product inequality of D (ArithmeticTensorProductFormulaPartIII §1.3(d), clause 6), the term at the infinite place is negative, since the mean of P(ι∘T) is at most b·ln 2, and the terms at the finite places are at most 0 by (iv). So the sum is negative, a contradiction.
- (vi) The same route. Over K the weights n_v are positive, and the infinite places all have negative terms.

*Needs:* ArithmeticTensorProductFormula §§2.2 and 2.3; ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 and 1.3; Mathlib `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`, `HasSum`.

Locators: OAI26lib HeckeWeil/Flats/Barrier/Adeled.lean (cost, mass, mass_fin, mass_inf, integral_fin, exists_good, integral_inf), HeckeWeil/T/Cloud/Support.lean (support_ae).

*Status:* T1.

**Checks.**

- *An integral tensor at the place 2.* For T = (3, 4), |3|₂ = 1 and |4|₂ = 1/4, so ‖T‖₂ = 1 and (iv) gives P(ι₂∘T) ≤ H(T), with no correction term.
- *The infinite place.* For |X| = 4 = 2^(2·1) and entries of absolute value at most 1 = 2^0, (iv) gives the correction t·(0 + 1)·ln 2, which matches ‖T‖_∞ ≤ 2 for the all-ones tensor.

### 9.3 The obstruction

Let k, n, z, m ∈ ℕ, a ∈ ℝ and 0 < t ≤ 1. Let A be a set with 2^n elements, H an exact price on ℝ^k over ℚ, φ a family of coefficient fields at the places of ℚ (ArithmeticTensorProductFormulaPartIII §1.1(a)) and D a thermal family for (H, φ, t) (ArithmeticTensorProductFormulaPartIII §1.3(d)). Suppose that

    a + t·(m + k·n) ≤ 2k·n − 3(4k + 2)   and   3(4k + 2) ≤ t·(z − k·n).

Then there is no rational function f on the words x : {tips} → A such that Near_z(ret(x), f(x)) and |f(x)| ≤ 2^m for every x, and f is paid at a on the rail view.

Route. Write ret = u + g with g = 2^z·j(x) for the integers j of Near_z. Then u has integer values and |u − f| ≤ 2^(−z). Put b = 2k·n − 3(4k + 2). The words number 2^(2k·n).
- *The infinite place* (c = t/2 ≤ 1). For every compatible P:
  - P(f) ≤ H(f) + t·(m + k·n)·ln 2 ≤ (a + t·(m + k·n))·ln 2 ≤ b·ln 2, by (iv) and 8.3;
  - P(u − f) ≤ (t·(k·n − z) + 2k·n)·ln 2 ≤ b·ln 2, by (ii) and the second hypothesis;
  - so P(u) ≤ (b + 4k + 2)·ln 2 by (i), and (v) gives H(u) ≤ (b + 4k + 2)·ln 2.
- *The place 2* (c = 0). Take a compatible P:
  - P(u) ≤ H(u) by (iv);
  - P(g) ≤ (2k·n − t·z)·ln 2 ≤ (b + 4k + 2)·ln 2 by (ii), since |g|₂ ≤ 2^(−z) and t·z ≥ 3(4k + 2);
  - by (iii) and (i), 2k·n ≤ b + 2(4k + 2) = 2k·n − (4k + 2), a contradiction.

In place of this, ATG states, given a modular k-flat:
- a lower bound at high precision (Theorem 6.1, p. 18);
- a boundary flux bound (Lemma 7.1, p. 23);
- a modular approximation bound for shared labels (Theorem 8.1, p. 27), with Corollary 8.5 (p. 33) for opposite coordinate terminals: P_k(Z) ≥ 2E − O_k(1 + log₂(1 + B/E)) for denominators dividing 2^B.

ATG takes a supremum over real systems on the flat. The library uses instead one thermal family of one exact price, the product inequality at the infinite place and at the place 2, a bound 2^m on the magnitudes with no denominator bound, and paid certificates sound for that price.

*Needs:* §§8.3, 9.1, 9.2, 9.4; 8.4 (for the last Check only); ArithmeticTensorProductFormulaPartIII §§1.1 and 1.3; ArithmeticTensorProductFormulaPartIV §§2.1, 5.1 and 7.2.

Locators: OAI26lib HeckeWeil/Flats/Barrier/Obstruction.lean (obstruction).

*Status:* T1 given 8.3, ArithmeticTensorProductFormula §4.1 (T2 there) and ArithmeticTensorProductFormulaPartIII §3.3(ii) (T2 there); ArithmeticTensorProductFormulaPartIII Layer 1 is used for its definitions.

**Checks.**

- *The hypotheses are satisfiable.* For k = 1, n = 100 and t = 1, b = 200 − 18 = 182. The hypotheses hold for z = 118, m = 0 and every a ≤ 82.
- *The return rail itself is excluded.* f = ret has Near_z(ret, ret), |ret| ≤ 2^0 and is paid at a = 2k·n (9.1, Checks), but the first hypothesis would need 2k·n + t·k·n ≤ 2k·n − 3(4k + 2), which fails for every t > 0.
- *k = 0.* The hypotheses read a + t·m ≤ −6 and 6 ≤ t·z, so z ≥ 6 and a < 0. The deck has one word, with ret = 1. Near_z(1, f) excludes f = 0, since |1 − 2^z·j| > 2^(−z) for every integer j; and only the zero function is paid at a negative cost (8.4, Checks). So no f exists, as the statement says.

### 9.4 Tips, closeness, the rail view and the return rail

Tips and their poles are those of ArithmeticTensorProductFormulaPartIV (Conventions), closeness of rationals is that of its §2.1(a), and the rail view and the return rail are those of its §7.2(b). This section fixes their notation here and defines the deck.

- A *tip* of dimension k is an axis t = (σ, i) of dimension k (Conventions), at pole(t) = σ·e_i; ArithmeticTensorProductFormulaPartIV writes the sign as − or + and numbers the axes from 0. There are 2k tips, at 2k distinct points.
- *Closeness.* For z ∈ ℕ and rationals x and y, Near_z(x, y) is x ≈_z y of ArithmeticTensorProductFormulaPartIV §2.1(a): some integer j has |x − y − 2^z·j| ≤ 2^(−z). It is z-closeness in the sense of ArithmeticTensorPrices §3.1, read for rationals.
- *The rail view and the return rail.* For a finite set A, the rail view of the words x : {tips} → A and the return rail ret are those of ArithmeticTensorProductFormulaPartIV §7.2(b). The rail view is the product over the tips t of atom_(pole t)(A) (ArithmeticTensorProductFormula §3.1), and ret(x) = 1 exactly when x(1, i) = x(−1, i) for every i. For k ≥ 1, ret is the product over i of the wire indicators [x(1, i) = x(−1, i)], the i-th seen at the poles e_i and −e_i, at distance 2.
- *The deck* is the dense layout of the words (ArithmeticTensorProductFormula §2.2), with the letter of each tip t at pole(t). Its view is the rail view. When |A| = 2^n there are 2^(2k·n) words.

*Needs:* ArithmeticTensorProductFormula §§2.2 and 3.1; ArithmeticTensorPrices §3.1; ArithmeticTensorProductFormulaPartIV §§2.1 and 7.2.

Locators: OAI26lib HeckeWeil/Flats/TripSpec.lean (pole, railView, returnRail), HeckeWeil/Flats/Near.lean (Near), HeckeWeil/Flats/Barrier/Rail.lean (deck).

*Status:* tips, closeness, the rail view and the return rail: notation for ArithmeticTensorProductFormulaPartIV (Conventions) and its §§2.1 and 7.2; the deck: definition.

**Checks.**

- *Closeness allows two errors.* Near_3(8, 0) holds with j = 1, although |8 − 0| > 2^(−3), and Near_3(1/16, 0) holds with j = 0. Near_3(1, 0) fails: 1 − 8j is odd, so |1 − 8j| ≥ 1 > 1/8. A definition asking only |x − y| ≤ 2^(−z) would reject the first pair.
- *k = 0.* There are no tips and one word; the rail view sees nothing, and ret = 1, its condition being empty.
- *k = 1.* The pole e_1 sees x(1, 1) and the pole −e_1 sees x(−1, 1), and ret(x) = [x(1, 1) = x(−1, 1)] is one wire between them.

### Examples

The return rail and its certificate (9.1, 9.3); the entries (3, 4) at the place 2 (9.2); closeness and the return rail in dimensions 0 and 1 (9.4).

### Dependencies

9.1 needs 8.1, 9.4, ArithmeticTensorProductFormula §§2.1, 2.2, 2.3 and 4.1, ArithmeticTensorProductFormulaPartIII §3.3, and ArithmeticTensorProductFormulaPartIV §7.2. Its first Check uses 8.3 and 8.4. 9.2 needs ArithmeticTensorProductFormula §§2.2 and 2.3 and ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 and 1.3. 9.3 needs 8.3, 9.1, 9.2, 9.4, ArithmeticTensorProductFormulaPartIII §§1.1 and 1.3, and ArithmeticTensorProductFormulaPartIV §§2.1, 5.1 and 7.2. Its last Check uses 8.4. 9.4 needs ArithmeticTensorProductFormula §§2.2 and 3.1, ArithmeticTensorPrices §3.1, and ArithmeticTensorProductFormulaPartIV §§2.1 and 7.2.

## Layer 10: the barrier

### 10.1 No trip at any scale given a flat

For every scale c of dimension k = k_c (ArithmeticTensorProductFormulaPartIV §1.1, notation of 10.2), given a flat over ℚ on ℝ^k ((F_k), ArithmeticTensorProductFormulaPartIII §2.1), there is no trip at c (ArithmeticTensorProductFormulaPartIV §7.4, notation of 10.3). Hence, for every k, given (F_k), "no trip" holds at every scale of dimension k, so at all large scales of dimension k (ArithmeticTensorProductFormulaPartIV §1.2; 10.2). For k ≥ 2 this is the instance of the barrier class (B) of ArithmeticTensorProductFormulaPartIV §8.1, which that roadmap states and this section proves; its hypothesis k ≥ 2 is not used.

Route.
- *Inputs.* The dimension k ≥ 1 is a field of the scale. ArithmeticTensorProductFormulaPartIII §7.2(b) gives an exact anchor H on ℝ^k over ℚ. ArithmeticTensorProductFormulaPartIII §14.1, with the completions of ℚ (dense at the infinite place) and t = 1/E, gives a thermal family D.
- *A trip* gives n ≤ E with E ≤ n + ⌊E/r^900⌋, a set A with 2^n elements, and f with Near_(r·E)(ret, f), |f| ≤ 2^(E·s^500), and f paid at 2k·E − ⌊E/r^500⌋. The quotients are the floors of 10.2.
- *Apply 9.3* with z = r·E, m = E·s^500, a = 2k·E − ⌊E/r^500⌋ and t = 1/E ≤ 1. Since 2k·E ≤ 2k·(n + ⌊E/r^900⌋) and n ≤ E, its two hypotheses follow from

      E·(2k·⌊E/r^900⌋ + 3(4k + 2)) + E·s^500 + k·n ≤ E·⌊E/r^500⌋   and   3(4k + 2)·E + k·n ≤ r·E,

  hence from r ≥ 13k + 6, r^400 ≥ 4k and E/r^500 ≥ 2·(13k + 7 + s^500).
- *The scale gives these*, by the bounds of 10.2.
  - 10^36·k ≤ R ≤ S, so r = 2^R ≥ 13k + 7 and r^400 ≥ 4k.
  - E = T·P ≥ T = 2^(S^4), as P ≥ 1: h ≥ S^4 ≥ 4S gives 2^h·h ≥ s^4.
  - 2·(13k + 7 + s^500)·r^500 ≤ 2^(500S + 2)·2^(500R) ≤ 2^(1000S + 2) ≤ 2^(S^4), as 13k + 7 ≤ r ≤ s^500 and S ≥ 11.

The library's anchor term (ArithmeticTensorProductFormulaPartIII §7.2) installs its class of laws by a term that includes the planar statement. The barrier calls no field of that class itself. Of D it uses clauses 1–3, 5 and 6 of ArithmeticTensorProductFormulaPartIII §1.3(d), not stationarity.

*Needs:* §§9.3, 10.2, 10.3; ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2 and 14.1; ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4 and 8.1.

Locators: OAI26lib HeckeWeil/Flats/Barrier.lean (loc, the completions of ℚ; save; acc; no_trip; the instance of BarrierAPI), HeckeWeil/Flats/Goal.lean (BarrierAPI), HeckeWeil/Flats/TripSpec.lean (Trip), HeckeWeil/T/Exact/Exists.lean (anchor_exists), HeckeWeil/T/Parity/Correction.lean (Anchor.thermal).

*Status:* T1 given 9.3 and ArithmeticTensorProductFormulaPartIII §§7.2(b) and 14.1. Those are T1 there given sections of that roadmap that are partly T2: its §§5.3 and 6.3 beneath its §7.2(b); for its §14.1, its §13.2(i), and its §§9.2(iii) and 10.1 beneath its §11.3. Proved in the collection's Lean development (no_trip and the instance of BarrierAPI).

**Checks.**

- *The last inequality at its threshold.* At S = 11, 1000·S + 2 = 11002 ≤ 11^4 = 14641.
- *The first condition.* r = 2^R ≥ R ≥ 10^36·k ≥ 13k + 7 for every k ≥ 1.
- *Dimension 0.* No scale has dimension 0, so the statement says nothing there, and largeness in dimension 0 is vacuous (10.2, Checks; ArithmeticTensorProductFormulaPartIV §1.2, Checks).

### 10.2 Scales and largeness

Scales are those of ArithmeticTensorProductFormulaPartIV §1.1(a), and largeness is that of its §1.2(b). A *scale* c has the natural values k, M, R0, R, dS, S, dp, dJ, dH, dT, r0, r, s, p, J, H, T, h, P, E and q of that section, with g = 10^18; its quotients P = ⌊2^h·h/s⁴⌋ and q = ⌊H/p^20⌋ are floors there, and exact. k is the *dimension* of c, and k, M, R0, R and dS determine the other values. The values H and P of a scale are numbers, not the prices H and P of Layers 8 and 9; 10.1 uses only k, R, S, r, s, h, P, T and E. For k ∈ ℕ and a property Q of scales, Large_k(Q), "Q holds at all large scales of dimension k", is the largeness of ArithmeticTensorProductFormulaPartIV §1.2(b): four nested eventualities along ℕ (Mathlib `Filter.atTop`, `Filter.Eventually`), in M, then R0, then R, then dS.

- Every scale has R ≥ 10^36·k, S ≥ R, S ≥ 11, r ≤ s, r ≥ R ≥ 13k + 7, r^400 ≥ 4k, h ≥ S⁴ ≥ 4S, P ≥ 1 and E ≥ T = 2^(S⁴). Indeed R ≥ g·R0 ≥ g²·M ≥ g²·k; S = 2^dS ≥ dS ≥ g·R ≥ R and S ≥ g·dS ≥ g; r = 2^R ≤ 2^S = s and 2^R ≥ R; h ≥ g·dT = g·S⁴; 2^h·h ≥ 2^(4S) = s⁴ gives P ≥ 1; and E = T·P.
- If Q holds at every scale of dimension k, then Large_k(Q).

*Needs:* ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2; Mathlib `Filter.atTop`, `Filter.Eventually`.

Locators: OAI26lib HeckeWeil/Flats/Scale.lean (Scale, Large; Large.exists_scale, whose construction the first Check follows).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2; the two facts T1.

**Checks.**

- *Scales exist in every dimension k ≥ 1.* Take any M ≥ max(k, g), R0 = g·M, R = g·R0 and dS = g·R, and define the other values by their equations. The last five inequalities hold: S = 2^dS ≥ g·dS, as dS ≥ g⁴ ≥ 67 and 2^x ≥ 10^18·x for x ≥ 67; dp = M·S ≥ g·S; dJ = S² ≥ g·M·S = g·dp, as S ≥ g·dS ≥ g·M; dT = S⁴ ≥ g·S² = g·dJ, as S² ≥ g; and h = p^10000 ≥ 2^S ≥ g·S⁴ = g·dT, as S ≥ 200. So the definition is not vacuous.
- *Dimension 0.* No scale has dimension 0, since k ≥ 1. So Large_0(Q) holds for every Q, false ones included.
- *The order of the quantifiers matters.* Let Q(c) say R ≥ 2^M. Then Large_k(Q) holds, since once M is fixed every R ≥ 2^M will do. But no single N makes every scale with M, R0, R and dS at least N have Q: for M ≥ max(N, k, g), the scale the first Check builds from M has R0, R and dS at least M and R = g²·M < 2^M.

### 10.3 Trips

Trips are those of ArithmeticTensorProductFormulaPartIV §7.4(d). In the notation of 8.4, 9.4 and 10.2, for a scale c of dimension k, Trip(c) says that there are n ∈ ℕ with n ≤ E and E ≤ n + ⌊E/r^900⌋, a finite set A with 2^n elements, and a function f from the words x : {tips} → A to ℚ with Near_(r·E)(ret(x), f(x)) and |f(x)| ≤ 2^(E·s^500) for every x, paid at 2k·E − ⌊E/r^500⌋ on the rail view; such data form a *trip at c*. ArithmeticTensorProductFormulaPartIV writes the quotients without brackets, as floors, and truncates differences of naturals at 0. Here the cost is a real number, and the two readings of it agree, since ⌊E/r^500⌋ ≤ E ≤ 2k·E for k ≥ 1.

*Needs:* §§8.4, 9.4, 10.2; 9.1 (for the Check only); ArithmeticTensorProductFormulaPartIV §7.4.

Locators: OAI26lib HeckeWeil/Flats/TripSpec.lean (Scale.fullPrice, Scale.tripSave, Scale.Trip).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §7.4.

**Checks.**

- *The return rail with its own certificate is no trip.* f = ret satisfies Near_(r·E)(ret, ret) and |ret| ≤ 1, and is paid at 2k·n (9.1, Checks). But 2k·n ≥ 2k·E − 2k·⌊E/r^900⌋ ≥ 2k·E − ⌊E/r^500⌋ + 2k·⌊E/r^900⌋. Indeed ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋, and ⌊E/r^900⌋ ≥ 1, since E ≥ 2^(S⁴) ≥ 2^(900S) ≥ r^900 (10.2). So a trip asks for a certificate cheaper than this one by at least 2k·⌊E/r^900⌋ ≥ 2 bits.

### Examples

The parameter inequalities at S = 11 (10.1); scales in every dimension k ≥ 1 and the order of the quantifiers of largeness (10.2); the return rail with its own certificate (10.3).

### Dependencies

10.1 needs 9.3, 10.2, 10.3, ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2 and 14.1, and ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4 and 8.1. 10.2 needs ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2 and Mathlib. 10.3 needs 8.4, 9.4, 10.2 and ArithmeticTensorProductFormulaPartIV §7.4. Its Check uses 9.1.

## Worked examples

- *The line class.* Pull-backs of the distance of ℝ form a class that contains the 1-cube and excludes every larger cube (1.4). Every class with a nonzero member contains it (2.3). In it, two isometric charts of ℝ at bounded distance coincide up to translation (3.2). The hypercube with coordinate flips is not a mesh for it once there are 2^64 ports (6.1).
- *Two parallel lines in the plane* at height 0.8: the nearest offset is −0.3 and the squared cross distances are 0.64 + (x − y)², as 3.1 says. The configuration contains a square, so it lies in no class that excludes the 2-cube (3.2).
- *The return rail* on k axes with 2^n letters is paid at 2k·n, and every price at a tariff with c_C = 0 gives it exactly 2k·n·ln 2 (9.1). So, given an exact price H on ℝ^k over ℚ, a family φ of coefficient fields at the places of ℚ and a thermal family for (H, φ, t) with 0 < t ≤ 1, the obstruction 9.3 forbids any cost below 2k·n − 3(4k + 2) − t·(m + k·n) on the rail view for a rational approximation f of it with Near_z(ret, f) and |f| ≤ 2^m, for every m ∈ ℕ and every precision z ∈ ℕ with 3(4k + 2) ≤ t·(z − k·n).

## Downstream consumers

The later parts of the family use this roadmap as follows:
- ArithmeticTensorProductFormulaPartVI defines 𝒞-meshes (its §6.1) and takes as its hypothesis (M) (its §7.1) that for every r ≥ 1 some 𝒞_ℚ-mesh has at least max(2, d)^r points, d its number of directions. Its remark on (M) names this roadmap for cube exclusion (1.1), for meshes for every class that excludes a cube (6.4(e)), and for the exclusion of the k-cube by 𝒞_ℚ exactly when there is no flat over ℚ on ℝ^k (2.3(e) with 1.3(vi)). Indeed 6.4(e) with s₀ = r gives e ≥ r and d^r ≤ 2^e, so its mesh has 2^e ≥ max(2, d)^r ports; where there is no flat over ℚ on ℝ^k for some k ≥ 1, this is (M).
- ArithmeticTensorProductFormulaPartVII uses Layer 1 with 1.3(vi), Layer 2 with 2.3(e), and 6.1 and 6.4(e).
- ArithmeticTensorProductFormulaPartVIII states frames, their validity for prices and the orientation class (its §0.7), and takes the orientation class as a hypothesis. 7.2 reads its frames for a member of any class, and 7.3(iii), with 1.3(vi) and 2.3(e), proves the orientation class.
- ArithmeticTensorProductFormulaPartIX uses 6.4(e), 7.3(iii) and 10.1 as the routes of the classes its induction closes.

Other roadmaps could cite this one. Roadmaps on metric embeddings, nonlinear spectral gaps or expanders for classes of metric spaces could use Layers 4–6. A roadmap on CAT(0) extensions of price systems could use Layers 1–3.

## Scope and ownership

Owned here:
- classes of pseudometrics on sets of any size and their tools; the classes 𝒞_K of wire pseudometrics of dual-test prices over every field, with their members on every set; the zero, line and Euclidean instances (Layer 1);
- dominated members, exact and hit vectors, dominated extensions, the passage from a cube to a flat and the uniform separation from the cube (Layer 2);
- strips of a member and their behaviour under cube exclusion (Layer 3);
- square functions, shifts, scatter, concentrated members, sampled cubes and the gain of a class that excludes a cube (Layer 4);
- words with symbols in (ℤ/2)^b, ports, smooth members and their concentration (Layer 5);
- the existence of meshes for every class that excludes a cube (Layer 6);
- palettes, beacons, the validity of frames for a class, the chain bound and valid frames for every class that excludes a cube (Layer 7);
- traces, their extension to layouts and the soundness of paid certificates (Layer 8);
- the deck, prices on the deck, compatible prices on integral tensors and the two-place obstruction (Layer 9);
- the bounds every scale satisfies, and the barrier (Layer 10).

Sections owned here that belong beside a section of another roadmap:
- 2.3(e), the k-dimensional form of ArithmeticTensorPricesPartII §6.2(a), belongs beside that section; it is stated here in that section's generality, for every class.
- The last sentence of 8.3(a) is the soundness statement ArithmeticTensorProductFormulaPartIV §5.2(ii), and the case k ≥ 2 of 10.1 is the barrier class (B) of ArithmeticTensorProductFormulaPartIV §8.1. That roadmap states both and names this one as the place of their proofs; they are proved here.
- The last sentence of 7.3(iii) is the orientation class that ArithmeticTensorProductFormulaPartVIII §0.7 states and takes as a hypothesis; it is proved here.

Owned elsewhere and not restated:
- ArithmeticTensorProductFormula: the Gaussian width (§§1.1, 1.3), tariffs (§2.1), layouts and local matrices (§2.2), prices at a tariff and exact prices (§2.3), views (§3.1), expansions (§3.2), constant scores, atoms and reindexing (§4.1);
- ArithmeticTensorProductFormulaPartII §4.5(f), the CN inequality for classes. ArithmeticTensorProductFormulaPartIII §6.1(a) states the same clause, and this roadmap cites the first;
- ArithmeticTensorProductFormulaPartIII: coefficient fields (§1.1), compatible prices (§1.2), thermal families (§1.3), flats and (F_k) (§2.1), Fold (§3.3), anchors from flats (§7.2) and thermal families from an anchor (§14.1);
- ArithmeticTensorProductFormulaPartIV: tips and their poles (its Conventions), scales (§1.1), largeness (§1.2), closeness of rationals (§2.1), paid functions (§5.1), the rail view and the return rail (§7.2) and trips (§7.4), with the statements of soundness (§5.2) and of the barrier class (§8.1); 8.4, 9.4, 10.2 and 10.3 fix the notation for them here;
- ArithmeticTensorProductFormulaPartVI: 𝒞-meshes for every pseudometric family (§6.1), whose notation 6.1 fixes;
- ArithmeticTensorProductFormulaPartVIII: frames with their rows, pairs, chains, catalyst, credit and probe, their validity for prices, and the statement of the orientation class (§0.7); 7.2 reads the frames for a member of any class and defines their validity for a class;
- ArithmeticTensorPrices: P-closeness (§3.1), of which Near_z is the case of rationals;
- ArithmeticTensorPricesPartII: the wire laws (§6.1), classes and their extension theorem (§6.2), and dual-test prices with their laws, compactness, insertion and the plane (§8.4);
- PlanarPricesInPositiveCharacteristic: pull-backs and multiples of dual-test prices (§1.2), the passage from four sites to the plane (§4.2), and the plane in characteristic p (§4.3);
- CATZeroSpaces: the CN inequality (§1.1), the quadrilateral inequality (§1.3), its average over a finite abelian group (§1.4), Busemann convexity (§2.1), flat rectangles (§5.1), the flat strip of two lines (§5.2) and the flat strip for two flats (§5.3).

Left to the later parts of the family, outside this roadmap: the proof of (F_k) in every dimension (ArithmeticTensorProductFormulaPartIX), the press and its use of meshes (ArithmeticTensorProductFormulaPartVI and ArithmeticTensorProductFormulaPartVII), and the speed theorem and its use of frames (ArithmeticTensorProductFormulaPartVIII).

Comparisons, not dependencies: 4.1(a) at exponent 2 with the cube inequality of ContinuousRankLatticesAndFiltrationsPartII §5.1; 5.2 with the Efron–Stein inequality (RandomMatrices §2.1) and the Poincaré inequality on the cube (BooleanFunctionAnalysis §2.3).

## Exact supplier contracts

### From Mathlib

- `EuclideanSpace`, `ProperSpace`: the spaces ℝ^k and their compact balls (3.1).
- `Ultrafilter`, `Ultrafilter.of`, `isCompact_Icc`: limits of members (1.2, 2.2, 7.1).
- `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`: members of 𝒞_K on every set (1.3).
- `Finset.expect`, `Finset.exists_le_of_expect_le`: averages over finite groups (4.1, 4.2).
- `EuclideanSpace.single`: the vectors σ·l·e_i of the lamps (Conventions, 7.1).
- `hammingDist`, `ZMod`: words and their Hamming distance (5.1).
- `Nat.clog`: ⌈log₂ m⌉ in the costs of paid certificates (8.4).
- `Filter.atTop`, `Filter.Eventually`: largeness (10.2).
- `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`, `HasSum`: supports of thermal families and their product inequality (9.2).

### From Tau Ceti

- `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` (the CN inequality along a geodesic segment), `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's inequality), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Busemann convexity), `TauCeti.isGeodesicSegment_lineMap` and `TauCeti.IsGeodesicSegment.comp_isometry`: the CAT(0) form of CATZeroSpaces §5.3. Images of segments under isometric charts are geodesic segments, so these give the three inequalities that section asks for. `Suggested.lean` imports no Tau Ceti module.

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §§1.1, 1.3: the Gaussian width, its translation invariance and w({p, q}) = ‖p − q‖ (8.1).
- §§2.1, 2.2, 2.3: tariffs, the cold tariff, layouts, local matrices, prices at a tariff with laws (1)–(6), and exact prices (Layers 8 and 9).
- §§3.1, 3.2: views with their atoms, products, joins, pull-backs and push-forwards, and the unscored price of a view through its expansion (Layer 8, 9.4).
- §4.1(b), (c): constant scores and reindexing at full tariffs, used at c_C = 0 (9.1(iii)).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §4.5(f): the CN inequality for the classes of ArithmeticTensorPricesPartII §6.2 (1.2(ii)).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- §§1.1(a), 1.2(c), 1.3(d): coefficient fields, compatible prices and thermal families with their product inequality (Layer 9).
- §2.1: flats over a field, (F_k) and pull-backs of flats (1.3, 1.4, 10.1).
- §3.3(ii): every price folds at the width w(s) + (|s| + 1)·c_C (8.3, 9.1).
- §7.2(b): an exact anchor over a number field from a flat (10.1).
- §14.1: thermal families from an anchor, for every family dense at infinity (10.1).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV

- Conventions: tips of dimension k and their poles σ·e_i (9.4).
- §1.1(a): scales, their values and their dimension, the derived values being powers of two; §1.2(b): largeness Large_k as four nested eventualities in M, R0, R and dS (10.2, 10.1).
- §2.1(a): z-closeness of rationals, written Near_z here (9.4, 9.3).
- §5.1: paid functions, by the eight rules (mono), (zero), (here), (mul), (pull), (wires), (mix) and (place) (8.4, 8.3, 9.3).
- §5.2(ii): the soundness statement, which 8.3(a) proves.
- §7.2(b): the rail view and the return rail, with the payment of the return rail at 2k·n (9.4, 9.1, 9.3).
- §7.4(d): trips and Trip(c) (10.3, 10.1).
- §8.1: the barrier class (B), which 10.1 proves for every k.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartVI

- §6.1(a): 𝒞-meshes for every pseudometric family, connected involutions with the centre property (6.1, 6.4).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartVIII

- §0.7: frames of dimension k with their rows, fitting rows, pairs, chains, catalyst, credit and probe, η-validity for the wire pseudometrics of dual-test prices over ℚ, and the statement of the orientation class (7.2, 7.3).

### From TauCetiRoadmap.ArithmeticTensorPrices

- §3.1: P-closeness of complex numbers, with its clause that for real numbers the Gaussian integer may be taken in ℤ; Near_z is z-closeness of rationals (9.4).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §6.1: Busemann convexity and the crossing inequality (1.1, 1.4).
- §6.2: classes of pseudometrics, the tensor-free metric theorem (a) and the Kirszbraun-type extension (b) (1.1, 1.2, 1.4).
- §8.4(a), (c), (d): the laws of dual-test prices, their compactness and insertion, and the plane (1.3, 1.4).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §1.2: pull-backs and positive multiples of dual-test prices, with the pulled-back wire pseudometric (1.3, 1.4).
- §4.2: the class 𝒞_K (step 1 of its route) and the passage from finite sets of sites to the plane (step 3), which 1.3 reads for every set of sites.
- §4.3: a flat on ℝ² over every field of characteristic p, which with ArithmeticTensorPricesPartII §8.4(d) gives the hypothesis of 1.4(x) for j ≤ 2 over every field (1.4).

### From TauCetiRoadmap.CATZeroSpaces

- §§1.1, 1.3, 2.1: the CN inequality, Reshetnyak's and the quadrilateral inequality, and Busemann convexity, of which 1.2 is the form for classes.
- §§5.1, 5.2: flat rectangles and the flat strip of two lines, generalised by §5.3.
- §1.4, the averaged quadrilateral inequality, at the end of Layer 1 of CATZeroSpaces: for a finite abelian group G and a symmetric real function D on G × G satisfying the quadrilateral inequality, the averages E(a) = 𝔼_x D(x, x + a) satisfy E(a + b) + E(b − a) ≤ 2E(a) + 2E(b), and so E(a + b) ≤ E(a) + E(b) when x + x = 0 for every x (4.1).
- §5.3, the flat strip for two flats, at the end of Layer 5 of CATZeroSpaces: two isometric embeddings f, g of a finite-dimensional real inner product space E at bounded distance into a CAT(0) pseudometric space satisfy d(f(x + z), g(y + z)) = d(f x, g y), some o minimises y ↦ d(f 0, g y), and for every such o, d(f x, g(o + y))² = d(f 0, g o)² + ‖x − y‖². The same holds for isometric embeddings at bounded distance into any pseudometric space in which Busemann convexity along the two charts, the CN inequality along g seen from points of f, and the quadrilateral inequality hold at the points of the two flats; 3.1 uses this form, which 1.2 supplies for a member of a class.

## References

- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, OpenAI Math Release preprint, November 24, 2026 edition, in the authors' repository openai/math (preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026). Not peer reviewed. Cited: inequality (4.5) (p. 22) and Section 4.4 (pp. 22–23) for 1.2 and 2.3; Definition 11.1 (p. 54), Proposition 11.2 and Lemma 11.3 (p. 55) for 4.3 and 6.4.
- [ATG] OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition, same repository (preprints/Arithmetic-tensor-geometry-December-11-2026). Not peer reviewed. Cited: Lemma 5.6 and Proposition 5.7 (p. 15) for 2.3; Theorem 6.1 (p. 18), Lemma 7.1 (p. 23), Theorem 8.1 (p. 27) and Corollary 8.5 (p. 33) for 9.3.
- [OAI26lib] OpenAI, the Lean 4 library accompanying the preprints, same repository, folder lean/OAI/NumberTheory, at commit 25d68c0. Machine-written and not refereed, read as text. Modules: HeckeWeil/Flats/Euc (Layers 1–7), HeckeWeil/Flats/Barrier and Barrier.lean, Paid.lean, TripSpec.lean, Scale.lean, Near.lean, Goal.lean (Layers 8–10), Transcendence/Schanuel/Cube/Geodesic.lean, Transcendence/Schanuel/TensorPrice/Basic.lean and Transcendence/Tensor/WireGeometry (Layer 1), and HeckeWeil/T (Width/Basic, Core/Direct, Cloud/Support, Exact/Exists, Parity/Correction) (Layers 8–10).
