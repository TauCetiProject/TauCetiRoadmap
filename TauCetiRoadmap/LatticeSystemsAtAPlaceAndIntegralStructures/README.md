# Roadmap: lattice systems at a place and integral structures

**Summary.** This roadmap develops the local theory at one place of DimensionModulesAndDefinableSubspaces: lattices are the primitive objects, and subspaces are recovered from them. A *lattice system at a place* over a commutative ring R is a strict calculus over R, complete in every arity, whose subspaces are lattices, with log volume val, a lattice o of arity one and an action s ↦ π^s of ℤ by exact maps such that π¹o ≤ o and val((π^s o)^ι) = −s·#ι in every arity. The model: for a discrete valuation ring O with fraction field K and uniformiser ϖ, a K-vector space V of dimension d ≥ 1 and a full lattice o ⊆ V, the full O-lattices of the V^ι, with the length index relative to o^ι divided by d as log volume, and π^s = ϖ^s. A *ray* is a sequence (A_n) of lattices in which each A_n is recovered from every deeper A_m by dividing by a power of π and reducing modulo π^n, like A_n = (W ∩ o^ι) + ϖ^n·o^ι for a subspace W.

The headline theorems:

- *The module of rays.* For a lattice system at a place over R, the rays of each arity form a dimension module over R: matrices act depth by depth, tA + A′ is the least ray above n ↦ tA_n + A′_n, A ∩ t⁻¹A′ the greatest ray below n ↦ A_n ∩ t⁻¹A′_n, and the dimension is val A_1 + #ι. Moreover (val(tA_m + π^m o^κ) − val(π^m o^κ))/m → dim tA.
- *The index.* Let S ↦ (lat(S, n))_n be an integral structure over O of a dimension module over K in a lattice system at a place over R: a reduction to its module of rays along O → R. For a matrix t over O, the truncated index i_n(t, S) = val lat(tS, n) − val(t·lat(S, n) + π^n o^κ) is nonnegative and increasing in n. If a lattice D contains π^n o^ρ, the number of conditions that u·y ∈ D imposes on lat(tS, n) exceeds the number that ut·x ∈ D imposes on lat(S, n) by between 0 and i_n(t, S).
- *Discrete valuation rings.* For every discrete valuation ring, complete or not, the model is a lattice system at a place, and a value-preserving exact bijection identifies its rays with the subspaces of the V̂^ι over the completion K̂, dimensions divided by d. Let R be a discrete valuation ring with fraction field F and uniformiser ϖ, K → F a map of fields, and O a commutative ring with maps to K and to R that agree in F. For the K-subspaces S of the (K^d)^ι, the saturated lattices (F·S ∩ R^(dι)) + ϖ^n·R^(dι) form an integral structure over O, in which every matrix t over O has finite index idx(F·tS ∩ R^(dκ), t·(F·S ∩ R^(dι)))/d.

DimensionModulesAndDefinableSubspaces supplies strict calculi, dimension modules, reductions and exact maps; ContinuousRankLatticesAndFiltrationsPartIII the convergence of monotone nets that gives limit rays; Tau Ceti the length index of full lattices and their descent across the completion. The lattice systems of LatticeSystemsWithRealScalingAndPlaces carry a real flow; at integer times they are lattice systems at a place.

## How to read the build

- Layer 1: the axioms, the lattice system of a discrete valuation ring, balls and symmetries.
- Layer 2: windows, which divide a lattice by a power of π and reduce it modulo another, and numbers of conditions.
- Layer 3: sequences of lattices, depth shifts, rays, limit rays and growth rates.
- Layer 4: the module of rays as a dimension module.
- Layer 5: integral structures, the truncated index and the index.
- Layer 6: rays and integral structures over a discrete valuation ring.

## Conventions

- **Rings, arities and matrices.** R, O and K are commutative rings. An arity is a finite type of the lowest universe, possibly empty, as in DimensionModulesAndDefinableSubspaces; #ι is its number of elements, and arity one is a fixed one-element type. A κ × ι matrix acts as in the Conventions of DimensionModulesAndDefinableSubspaces; [k; p] stacks k on p (Mathlib `Matrix.fromRows`). For a ring map O → R, a matrix over O acts on a calculus over R through `algebraMap` (Mathlib `Matrix.map`).
- **Calculus notation.** The following are those of DimensionModulesAndDefinableSubspaces Layers 1–4, 6 and 7: hom(A, B), the relative image tA + B and the relative preimage A ∩ t⁻¹B; strict calculi; the distance d, a metric on the subspaces of each arity, and completeness in every arity; subspaces, ≤, ⊔ and ⊓; products, A ⊕ B, boxes ∏_i U_i and powers U^ι; where least and greatest subspaces exist, the image tA, the kernel A ∩ ker t and the preimage t⁻¹B; relative values rel; dimension modules; lax maps, reductions along a ring map and exact maps. Each is cited at its section where it is used.
- **Lattice systems at a place.** For a lattice system at a place P: its subspaces are lattices and its value is the log volume val. The ball of depth φ ∈ ℤ is B_φ(ι) = (π^φ o)^ι, written B_φ when the arity is clear; `CalculusData.IsBallFamily` says that a family of objects is the family of balls. The window win_(s,n)(X) (2.1) is what the source calls a layer; it is unrelated to the layer headings of this README.
- **Sequences.** A sequence of arity ι is X = (X_n)_(n∈ℕ) of lattices of arity ι. ℕ² carries the componentwise order, and nets converge along the filter of tails (Mathlib `Filter.atTop`).
- **Direction of π.** π lowers log volumes: val(π^s X) = val X − s·#ι, and deeper balls are smaller. Witness: in the lattice system of a discrete valuation ring with d = 1, V = K and o = O (1.2), π¹o = ϖO ≤ O, val(ϖO) = −1 and val(ϖ⁻¹O) = 1.
- **Values.** val, rank, dim, the number of conditions cond and the truncated index i_n are real. The index i is in [0, ∞] (Mathlib `ENNReal`); it is never a real supremum with a junk value.
- **Discrete valuation rings.** O is a discrete valuation ring with fraction field K, uniformiser ϖ and normalised valuation v (v(ϖ) = 1, Mathlib `Ring.ordFrac_irreducible`). V is a K-vector space of finite dimension d ≥ 1 and o ⊆ V a full O-lattice (Mathlib `Submodule.IsFullLattice`). idx(A, B) is the length index of two full lattices, Tau Ceti `Submodule.lengthIndex`: length(A/(A ∩ B)) − length(B/(A ∩ B)). For 6.3 and 6.4, K carries the valuation of O and its topology (formally, K is a field with a valuative relation whose valuation ring is the discrete valuation ring O, the setting of the Tau Ceti lemmas cited there), and K̂, Ô are the completion of K (Mathlib `UniformSpace.Completion`) and its valuation ring, with the lemmas Tau Ceti states for them in `TauCeti/Topology/Algebra/ValuativeRel/Completion.lean`. V̂ is then a K̂-vector space W with a K-linear map V → W that is a base change (Mathlib `IsBaseChange`), the form in which Tau Ceti states the descent of full lattices.
- **Words.** "Lattice system at a place" is always written in full: a "lattice system" of LatticeSystemsWithRealScalingAndPlaces carries a real flow. A ray is a sequence of lattices, not a geodesic ray. A growth rate is a limit of val(X_m)/m. An integral structure is a reduction along O → R in the sense of DimensionModulesAndDefinableSubspaces §7.2, not the reduction of LatticeSystemsWithRealScalingAndPlaces.
- **Sources.** LSABC26 locates the statements, by file under its folder src/New/Foundations/Place at commit 6b1a33c and by declaration: Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean. Its names place module, twist, layer and generic fibre are not used here, and no declaration name of the companion Lean file is one of its declaration names. The statements here are self-contained. Where no source states a result, the section says so.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of DimensionModulesAndDefinableSubspaces and ContinuousRankLatticesAndFiltrationsPartIII, and earlier sections.
- **Formal statements.** The companion Lean file states the headline theorems: the lattice system of a discrete valuation ring (1.2), limit rays and their universal property (3.3), the module of rays as a dimension module with dimension as a growth rate (4.1, 4.2), the truncated index (5.2), conditions on images and on kernels (5.3), the rays of a discrete valuation ring (6.4) and the integral structure of saturated lattices (6.5). Each declaration is named at its section below.
  - The definitions of DimensionModulesAndDefinableSubspaces that the statements use are restated with the bodies its companion Lean file gives them: `matrixAct`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject`, `CalculusData.IsDimensionModule` and `CalculusData.IsBox`. The predicate `CalculusData.IsExactMap` states the two conditions of the exact maps of DimensionModulesAndDefinableSubspaces §7.3: equal differences of values and commuting with every relative preimage.
  - The balls are passed to the statements as a family with the box property (`CalculusData.IsBallFamily`). Boxes exist and are unique in a strict calculus (DimensionModulesAndDefinableSubspaces §§1.3 and 3.2), so this hypothesis fixes the family.
  - Rays and limit rays are stated through their characterising properties, never through a choice of limit. The module of rays is stated in existence form: a calculus with a bijection from its objects onto the rays of each arity, carrying the hom-sets, operations and values of 4.1.
  - An integral structure is stated through its lattices lat(S, n), and the image tS in M through a least subspace of M. The index lives in [0, ∞]; the statements use the truncated indices, which are real.

## Layer 1: Lattice systems at a place

### 1.1 Lattice systems at a place

A lattice system at a place over R is a strict calculus P over R (DimensionModulesAndDefinableSubspaces §2.1), whose subspaces are called lattices and whose value is called the log volume, with:

- (A1) P is complete in every arity (DimensionModulesAndDefinableSubspaces §1.2);
- (A2) a lattice o of arity one, the base lattice;
- (A3) exact maps π^s : P → P for s ∈ ℤ (DimensionModulesAndDefinableSubspaces §7.3), with π⁰ the identity and π^(s+s′) = π^s∘π^(s′);
- (A4) π¹o ≤ o;
- (A5) val((π^s o)^ι) = −s·#ι for every s ∈ ℤ and every arity ι.

Lean: `CalculusData.IsLatticeSystemAtPlace`, with (A5) asked of every box of copies of π^s o, which is the power (π^s o)^ι (DimensionModulesAndDefinableSubspaces §§1.3 and 3.2).

Prove, for a lattice system at a place:

- (a) Each π^s is injective, an isometry for d, and commutes with relative images and preimages, with ⊔ and ⊓, and with products, boxes and powers; in particular π^s(U^ι) = (π^s U)^ι. For every lattice X of arity ι, val(π^s X) = val X − s·#ι.
- (b) No nonempty arity has a least or a greatest lattice.

Route:

- (a) Exact maps are injective isometries commuting with the two operations, ⊔ and ⊓ (DimensionModulesAndDefinableSubspaces §7.3(b)); they are lax along the identity (DimensionModulesAndDefinableSubspaces §7.3(a)), hence commute with products (DimensionModulesAndDefinableSubspaces §7.1(b)). Exactness gives val(π^s X) − val(π^s(o^ι)) = val X − val(o^ι), and (A5) at s and at 0 gives val(π^s(o^ι)) = −s·#ι and val(o^ι) = 0.
- (b) A least lattice ⊥ of arity ι ≠ ∅ would lie below π^s(o^ι) for every s, so val ⊥ ≤ −s·#ι for every s, which is impossible. A greatest lattice is excluded with s → −∞.

*Needs:* DimensionModulesAndDefinableSubspaces §§1.2, 1.3, 2.1, 3.2, 7.1 and 7.3.

**Checks.**

- *The direction of π.* In the lattice system of 1.2 with d = 1, V = K and o = O, π¹o = ϖO ≤ O and val(ϖO) = −1. The opposite convention, π^s = multiplication by ϖ^(−s), breaks (A4): ϖ⁻¹O is not contained in O.
- *The unit of the log volume.* Replacing val by 2·val in that system keeps a strict calculus with exact π^s, but val(ϖO) becomes −2 and (A5) fails. (A5) fixes the unit: val o − val π¹o = 1.
- *(A5) is asked in every arity.* Adding to val a constant c_ι in each arity keeps (P0)–(P6) and strictness, since both sides of (P6) gain c_ι + c_κ, and keeps every π^s exact. With c_ι = 0 for #ι ≤ 1 and c_ι = 1 otherwise, (A5) holds in arity one and fails in arity two at s = 0: val(o²) = 1.
- *The zero ring.* There is no lattice system at a place over the zero ring: a strict calculus over it has one object in each arity (DimensionModulesAndDefinableSubspaces §2.4, Checks), so π¹o = o, against val(π¹o) = −1 ≠ 0 = val o.
- *Real flows.* Take a lattice system of LatticeSystemsWithRealScalingAndPlaces §3.1, with val its log index ind (LatticeSystemsWithRealScalingAndPlaces §3.2), its lattices as a strict calculus (DimensionModulesAndDefinableSubspaces §2.1, Checks), o its unit lattice and π^s = shift_(−s) for s ∈ ℤ. This is a lattice system at a place over R. (A1): increasing sequences with ind bounded above have an upper bound at which ind is the limit, and dually (LatticeSystemsWithRealScalingAndPlaces §3.2(b)), so the lattices of each arity form a real-valued lattice (ContinuousRankLatticesAndFiltrations §1.1), which is completeness (DimensionModulesAndDefinableSubspaces §4.1(e)). (A3): each shift preserves rel, hence differences of ind (LatticeSystemsWithRealScalingAndPlaces §3.2(a)), and commutes with relative preimages (LatticeSystemsWithRealScalingAndPlaces §3.1). (A4): shift_(−1)(o) ⊆ o, from o ⊆ shift_1(o) (LatticeSystemsWithRealScalingAndPlaces §3.1). (A5): ind(shift_(−s)(o^ι)) = −s·#ι (LatticeSystemsWithRealScalingAndPlaces §§3.2(b) and 3.3(c)). The converse fails: such a system has in arity one the lattices shift_r(o), of log volume r, for every real r (LatticeSystemsWithRealScalingAndPlaces §3.2, Checks), while the lattice system of ℤ₂ with d = 1 has log volumes in ℤ.

(LSABC26, Basic.lean: the structure PlaceModule, twist_add, val_twist. Part (b) is this roadmap's.)

### 1.2 The lattice system of a discrete valuation ring

With the conventions on discrete valuation rings, let P(V, o) be the following calculus over O. Its objects of arity ι are the full O-lattices of V^ι. hom(A, B) is the set of matrices t over O with tA ⊆ B, the two operations are tA + B and A ∩ t⁻¹B of submodules, and val A = idx(A, o^ι)/d. The base lattice is o, and π^s A = ϖ^s·A. Lean: `fullLatticeCalculus`, defined over every Noetherian domain O with fraction field K, with the maps `fullLatticeShift` and the balls `fullLatticeBall`; the definition carries the proof, by the first step of the route of (a), that the two operations stay among full lattices. Prove:

- (a) tA + B and A ∩ t⁻¹B are full lattices, and P(V, o) is a lattice system at a place over O, whose log volumes lie in (1/d)ℤ. Its balls are B_φ(ι) = ϖ^φ·o^ι. Lean: `isLatticeSystemAtPlace_fullLatticeCalculus`, for V ≠ 0.
- (b) For d = 1, V = K and o = O, its calculus is the lattice calculus of the Conventions of DimensionModulesAndDefinableSubspaces.

Route:

- (a) tA + B is finitely generated and contains the full lattice B, so it is a full lattice (Mathlib `Submodule.IsFullLattice.of_le_of_fg`). Some c ≠ 0 in O has c·tA ⊆ B (Tau Ceti `Submodule.IsLattice.exists_ne_zero_forall_smul_mem`). So A ∩ t⁻¹B lies between the full lattice c·A (Mathlib `Submodule.IsFullLattice.smul`) and A, and it is finitely generated as O is Noetherian; hence it is full.
  - (P0) holds with o^ι; (P1)–(P4) hold for submodules; (P5) is Tau Ceti `Submodule.lengthIndex_mono_left`.
  - (P6): x ↦ tx induces A/(A ∩ t⁻¹B) ≅ (tA + B)/B (Mathlib `LinearMap.quotKerEquivRange`). So idx(A, A ∩ t⁻¹B) = idx(tA + B, B) (Tau Ceti `Submodule.lengthIndex_of_le`), and additivity through o^ι (Tau Ceti `Submodule.lengthIndex_add_lengthIndex`) gives (P6).
  - Strictness: A ⊆ A′ with val A′ ≤ val A gives length(A′/A) = idx(A′, A) ≤ 0, so A = A′.
  - (A1): the distance between two lattices lies in (1/d)ℤ, and the distance is a metric (DimensionModulesAndDefinableSubspaces §4.1(c)), so a Cauchy sequence is eventually constant and converges.
  - (A3): ϖ^s is a K-linear automorphism of V^ι commuting with every matrix. It keeps full lattices and relative preimages, and idx(ϖ^s A, ϖ^s B) = idx(A, B) (Tau Ceti `Submodule.lengthIndex_map`), so it is exact.
  - (A4) is ϖ·o ⊆ o. (A5): idx(o^ι, ϖ^s·o^ι) = s·d·#ι (Tau Ceti `Submodule.lengthIndex_smul_right_self`, with v(ϖ^s) = s) and `Submodule.neg_lengthIndex`.
- (b) For full lattices of K^ι, idx(A, O^ι) = length(A/(A ∩ O^ι)) − length(O^ι/(A ∩ O^ι)), the value of the lattice calculus of DimensionModulesAndDefinableSubspaces, and the hom-sets and operations agree.

*Needs:* §1.1; DimensionModulesAndDefinableSubspaces §§2.1 and 4.1; Mathlib `Submodule.IsFullLattice`, `Submodule.IsFullLattice.of_le_of_fg`, `Submodule.IsFullLattice.smul`, `LinearMap.quotKerEquivRange`, `Ring.ordFrac_irreducible`; Tau Ceti `Submodule.lengthIndex`, `Submodule.lengthIndex_of_le`, `Submodule.lengthIndex_add_lengthIndex`, `Submodule.lengthIndex_mono_left`, `Submodule.lengthIndex_map`, `Submodule.lengthIndex_smul_right_self`, `Submodule.neg_lengthIndex`, `Submodule.IsLattice.exists_ne_zero_forall_smul_mem`.

**Checks.**

- *Values.* For d = 1, val(ϖ^a·O) = −a. In arity two, X = O·(ϖ, ϖ) + ϖ³·O² has val −4: in the basis (1, 1), (0, 1) of O² it is ϖO ⊕ ϖ³O. For d = 2, V = K² and o = O², val(O ⊕ ϖO) = −1/2.
- *The factor 1/d is needed.* With val = idx(·, o^ι) and d = 2, val(ϖ·O²) = −2, and (A5) fails.
- *Length, not cardinality.* For O = k[[x]] with k an infinite field, the lattices of arity two between B_1 and B_0 are B_1, one lattice for each line of k², infinitely many, and B_0, with log volumes −2, −1 and 0. A log volume defined through the cardinality of a quotient would not exist here.
- *2-adic counts.* For O = ℤ₂ and d = 1, the lattices X with B_4 ≤ X ≤ B_0 are the subgroups of (ℤ/16)^ι: 5 in arity one and 83 in arity two. In arity two there are 37 between B_3 and B_0.
- *The axioms do not force locality.* The full ℤ-lattices of ℚ^ι, with val = idx(·, ℤ^ι) over ℤ and π^s multiplication by p^s, satisfy (A1)–(A5) over ℤ by the same route, ℤ being a Noetherian domain of dimension one, the setting of `Submodule.lengthIndex`. A lattice between p^n·ℤ^ι and ℤ^ι has index a power of p, so the lattices between B_n and B_0 are those of ℤ_(p), and so are the rays (3.1). "At a place" names the intended reading, not an axiom.

(No source states (a). LSABC26, Basic.lean, module docstring, pictures the lattices of ℚ_p^ι with val = log_p [S : o^ι].)

### 1.3 Balls

Prove, for lattices X, Y, S, T, a κ × ι matrix g over R and integers φ, s:

- (a) val B_φ(ι) = −φ·#ι. π^s B_φ = B_(s+φ), and φ ↦ B_φ is antitone. B_φ(ι) is the box of copies of B_φ(1); B_φ(ι ⊔ κ) = B_φ(ι) ⊕ B_φ(κ); and B_n(ι) ≤ ∏_i B_(φ_i)(1) when every φ_i ≤ n.
- (b) g maps every X ≤ B_φ(ι) into every Y ≥ B_φ(κ).
- (c) If B_φ(κ) ≤ T, then g(S ⊔ B_φ(ι)) + T = gS + T.
- (d) (B_φ ⊓ X) ∩ g⁻¹(B_φ ⊓ Y) = B_φ ⊓ (X ∩ g⁻¹Y). If B_φ ≤ X and B_φ ≤ Y, then B_φ ≤ X ∩ g⁻¹Y.
- (e) B_0 ⊓ π^(−s)X = π^(−s)(X ⊓ B_s), and val(B_0 ⊓ π^(−s)X) = val X − val(X ⊔ B_s).

Route:

- (a) 1.1(a) and (A5). Antitone: apply π^φ to π¹o ≤ o, and boxes are monotone (DimensionModulesAndDefinableSubspaces §3.2(d)); a box over ι ⊔ κ is a direct sum (DimensionModulesAndDefinableSubspaces §3.2(d)).
- (b) Every matrix lies in hom(U^ι, U^κ) (DimensionModulesAndDefinableSubspaces §3.2(d)), and hom grows as its source shrinks and its target grows (DimensionModulesAndDefinableSubspaces §1.1(c)).
- (c) and (d) By points (DimensionModulesAndDefinableSubspaces §2.4): g maps B_φ(ι) into B_φ(κ) by (b), so g(S + B_φ) + T = gS + gB_φ + T = gS + T, and a point x of B_φ has gx in B_φ.
- (e) π^(−s) commutes with ⊓ and π^(−s)B_s = B_0 (1.1(a), (a)). Then val π^(−s)(X ⊓ B_s) = val(X ⊓ B_s) + s·#ι, and val is modular on the lattices of one arity (DimensionModulesAndDefinableSubspaces §4.1(a)), with val B_s = −s·#ι.

*Needs:* §1.1; DimensionModulesAndDefinableSubspaces §§1.1, 2.4, 3.2 and 4.1.

**Checks.**

- *(e) in P(K, O).* For X = ϖ²O in arity one: s = 1 gives ϖO, of val −1 = −2 − (−1); s = 3 gives O, of val 0 = −2 − (−2).
- *The hypothesis of (c) is needed.* For S = ϖ²O, φ = 0, T = ϖO and g = (1) in arity one, the left side is O and the right side ϖO.
- *Balls for d = 2.* In P(K², O²), B_φ(1) = ϖ^φ·O², of val −φ and not −2φ.

(LSABC26, Basic.lean: ball, val_ball, twist_ball, ball_antitone, ball_eq_box, ball_le_box, mem_hom_of_le_ball, sup_ball_mapSup, ball_inf_infComap, ball_le_infComap, val_ball_inf_twist.)

### 1.4 Symmetries

A symmetry of P is an exact map g : P → P with g(o) = o and g∘π^s = π^s∘g for every s ∈ ℤ. Prove:

- (a) The symmetries form a submonoid of the monoid of exact maps P → P (DimensionModulesAndDefinableSubspaces §7.3(c)).
- (b) A symmetry fixes every ball and keeps the log volume: g(B_φ(ι)) = B_φ(ι) and val(gX) = val X.

Route:

- (a) The identity is a symmetry, and both conditions pass to composites.
- (b) Exact maps commute with powers (DimensionModulesAndDefinableSubspaces §§7.1(b) and 7.3(a)), so g(B_φ) = (g(π^φ o))^ι = (π^φ g(o))^ι = B_φ. Exactness against B_0 gives val(gX) − val B_0 = val X − val B_0.

*Needs:* §§1.1 and 1.3; DimensionModulesAndDefinableSubspaces §§7.1 and 7.3.

**Checks.**

- *Automorphisms of V.* In P(V, o), a K-linear automorphism h of V with h(o) = o, acting on each coordinate of V^ι, is a symmetry: it keeps full lattices and idx (Tau Ceti `Submodule.lengthIndex_map`) and commutes with matrices over O and with ϖ^s.
- *g(o) = o is needed.* For V = K² and o = O², h = diag(ϖ, 1) is exact and commutes with every π^s, but h(o) = ϖO ⊕ O has val −1/2 ≠ 0: it is not a symmetry and does not keep val. Nor is π¹ a symmetry.

(LSABC26, Basic.lean: symmetries, app_twist, app_ball, val_app.)

### Examples

The lattice systems P(V, o) of discrete valuation rings, for ℤ₂, ℤ_(p) and k[[x]] with k infinite; the system of full ℤ-lattices; the lattice systems of LatticeSystemsWithRealScalingAndPlaces at integer times; automorphisms of V fixing o as symmetries.

### Dependencies

1.1 uses DimensionModulesAndDefinableSubspaces §§1.2, 1.3, 2.1, 3.2, 7.1 and 7.3. 1.2 uses 1.1 and DimensionModulesAndDefinableSubspaces §§2.1 and 4.1. 1.3 uses 1.1 and DimensionModulesAndDefinableSubspaces §§1.1, 2.4, 3.2 and 4.1. 1.4 uses 1.1, 1.3 and DimensionModulesAndDefinableSubspaces §§7.1 and 7.3. The Check "The zero ring" of 1.1 uses DimensionModulesAndDefinableSubspaces §2.4. The last Check of 1.1 also uses LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.2 and 3.3, ContinuousRankLatticesAndFiltrations §1.1 and DimensionModulesAndDefinableSubspaces §4.1. The Checks of 1.1, 1.3 and 1.4 use 1.2.

## Layer 2: Windows and numbers of conditions

### 2.1 Windows

Let P be a lattice system at a place. For s, n ∈ ℕ and a lattice X of arity ι, the window of X at depth s and width n is win_(s,n)(X) = (B_0 ⊓ π^(−s)X) ⊔ B_n. As π^(−s) commutes with ⊓ and ⊔ and carries the balls B_s and B_(s+n) to B_0 and B_n, this is π^(−s)((X ⊓ B_s) ⊔ B_(s+n)): the part of X inside the ball B_s, modulo the deeper ball B_(s+n), moved back to depth 0. Lean: `CalculusData.window`, with ⊓ and ⊔ written as A ∩ 1⁻¹A′ and 1A + A′. Prove:

- (a) win_(s,n)(X) = B_0 ⊓ π^(−s)(X ⊔ B_(s+n)), and B_n ≤ win_(s,n)(X) ≤ B_0.
- (b) win_(s,n)(B_φ) = B_(min(max(0, φ − s), n)) for every φ ∈ ℤ.
- (c) X ↦ win_(s,n)(X) is lax along the identity of R (DimensionModulesAndDefinableSubspaces §7.1), hence monotone; t·win_(s,n)(X) + win_(s,n)(Y) ≤ win_(s,n)(tX + Y) and win_(s,n)(X ∩ t⁻¹Y) ≤ win_(s,n)(X) ∩ t⁻¹win_(s,n)(Y). It is continuous for d.
- (d) val win_(s,n)(X) = val(X ⊔ B_(s+n)) − val(X ⊔ B_s).
- (e) If B_n ≤ X ≤ B_0, then Σ_(j<n) val win_(j,1)(X) = val X.
- (f) win_(s,n)(win_(k,m)(X)) = win_(k+s,n)(X) whenever s + n ≤ m.
- (g) Every symmetry g commutes with windows: g(win_(s,n)(X)) = win_(s,n)(gX).

Route:

- (a) π^(−s) commutes with ⊔ and π^(−s)B_(s+n) = B_n (1.1(a), 1.3(a)); then the modular law (DimensionModulesAndDefinableSubspaces §3.1(a)) with B_n ≤ B_0. The bounds are read off the two forms.
- (b) The balls form a chain (1.3(a)): B_0 ⊓ B_(φ−s) = B_(max(0, φ−s)), and its join with B_n is B_(min(max(0, φ−s), n)).
- (c) By the criterion of DimensionModulesAndDefinableSubspaces §7.1(c): π^(−s) commutes with relative preimages (1.1(a)); cutting by B_0 commutes with them (1.3(d)); and (A ∩ t⁻¹B) ⊔ B_n ≤ (A ⊔ B_n) ∩ t⁻¹(B ⊔ B_n) by monotonicity and the second claim of 1.3(d). The two inclusions are DimensionModulesAndDefinableSubspaces §7.1(a). Continuity: π^(−s) is an isometry, and ⊔ and ⊓ are continuous (DimensionModulesAndDefinableSubspaces §1.2(c)).
- (d) The first form of (a) and 1.3(e), with (X ⊔ B_(s+n)) ⊔ B_s = X ⊔ B_s.
- (e) By (d) the sum telescopes to val(X ⊔ B_n) − val(X ⊔ B_0) = val X − val B_0, and val B_0 = 0.
- (f) As B_m ≤ B_(s+n), win_(k,m)(X) ⊔ B_(s+n) = win_(k,s+n)(X) = B_0 ⊓ π^(−k)(X ⊔ B_(k+s+n)) by (a). Apply B_0 ⊓ π^(−s) and use B_0 ⊓ B_(−s) = B_0.
- (g) Symmetries commute with ⊔, ⊓ (DimensionModulesAndDefinableSubspaces §7.3(b)) and with π^s, and fix balls (1.4(b)).

*Needs:* §§1.1, 1.3 and 1.4; DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 7.1 and 7.3.

**Checks.**

- *A window saturates.* In arity two of P(K, O), X = O·(ϖ, ϖ) + ϖ³·O² meets the line K·(1, 1) only in ϖ·O·(1, 1), its generator ϖ·(1, 1) not being primitive. The window at depth 1 cancels that factor: win_(1,2)(X) = O·(1, 1) + ϖ²·O², of val −2 = val(X ⊔ B_3) − val(X ⊔ B_1) = −4 − (−2).
- *(b) with numbers.* For s = 2 and n = 3: φ = 4 gives B_2, φ = 1 gives B_0, and φ = 9 gives B_3.
- *The hypothesis s + n ≤ m is needed in (f).* For k = 0, m = 1, s = n = 1 and X = B_2: win_(1,1)(win_(0,1)(B_2)) = win_(1,1)(B_1) = B_0, while win_(1,1)(B_2) = B_1.
- *The bounds are needed in (e).* For X = ϖ⁻¹O in arity one and n = 1, win_(0,1)(X) = O has val 0, while val X = 1.
- *2-adic.* For O = ℤ₂, d = 1 and each of the 83 lattices of arity two between B_4 and B_0, the sum in (e) equals val X.

(LSABC26, Basic.lean: layer, layer_eq, layer_ball, layer_mem_Icc, isLax_layer, continuous_layer, val_layer, sum_val_layer, layer_layer, app_layer. The Check "A window saturates" works the example of the docstring of layer, with its parameters.)

### 2.2 Numbers of conditions in a strict calculus

Let C be a strict calculus over R. For a subspace X of arity ι, a ρ × ι matrix u and D of arity ρ, the number of conditions that u·x ∈ D imposes on X is cond(X; u, D) = val(uX + D) − val D (Lean: `CalculusData.condCount`). Prove:

- (a) cond(X; u, D) = val X − val(X ∩ u⁻¹D) = rel(X, X ∩ u⁻¹D) ≥ 0. The first equality holds in every submodule calculus.
- (b) If u ∈ hom(Y′, D), then u(tY + Y′) + D = (ut)Y + D for every matrix t and every Y.
- (c) *Chain rule.* For a κ × ι matrix p and E of arity κ: X ∩ [p; u]⁻¹(E ⊕ D) = (X ∩ p⁻¹E) ∩ u⁻¹D, and so cond(X; [p; u], E ⊕ D) = cond(X; p, E) + cond(X ∩ p⁻¹E; u, D).
- (d) If X ≤ X′, then 0 ≤ cond(X′; u, D) − cond(X; u, D) ≤ val X′ − val X.

Route:

- (a) (P6), and rel of comparable subspaces (DimensionModulesAndDefinableSubspaces §4.1(b)).
- (b) A matrix s maps either side into Z exactly when sut ∈ hom(Y, Z) and s ∈ hom(D, Z), by (P2) and (P3), since su ∈ hom(Y′, Z) follows from s ∈ hom(D, Z). So the two sides are equivalent (DimensionModulesAndDefinableSubspaces §1.1(d)) and equal by strictness.
- (c) By points (DimensionModulesAndDefinableSubspaces §§2.4 and 3.2): both sides are the x ∈ X with px ∈ E and ux ∈ D. Then (a) telescopes.
- (d) The first inequality: uX + D ≤ uX′ + D (DimensionModulesAndDefinableSubspaces §1.1(b)) and (P5). The second: (a), with X ∩ u⁻¹D ≤ X′ ∩ u⁻¹D.

*Needs:* DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.2 and 4.1.

**Checks.**

- *A congruence on the line.* In arity one of P(K, O), cond(O; (a), ϖ^e·O) = e − min(v(a), e) for a ≠ 0, and 0 for a = 0. By (a), it is minus the log volume of the solutions of a·x ∈ ϖ^e·O in O, which form ϖ^(max(e − v(a), 0))·O for a ≠ 0 and O for a = 0.
- *The chain rule.* In arity two of P(K, O), with X = O², p = (1 0), E = ϖO, u = (0 1) and D = ϖ²O: [p; u] is the identity, cond(X; [p; u], E ⊕ D) = 0 − (−3) = 3, cond(X; p, E) = 1, X ∩ p⁻¹E = ϖO ⊕ O and cond(ϖO ⊕ O; u, D) = 2.

(LSABC26, Basic.lean: Sub.conditions, conditions_eq, infComap_fromRows, conditions_fromRows, mapSup_mapSup, conditions_sub_mem_Icc, in the namespace ValuedModule.Sub, whose valued modules are strict calculi. That (a) holds in every submodule calculus is this roadmap's.)

### Examples

Windows of balls and of the lattice O·(ϖ, ϖ) + ϖ³·O²; the telescoping sum over the lattices between B_4 and B_0 for ℤ₂; congruences a·x ≡ 0 modulo ϖ^e as numbers of conditions; the chain rule for two coordinate conditions.

### Dependencies

2.1 uses 1.1, 1.3, 1.4 and DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 7.1 and 7.3. 2.2 uses DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.2 and 4.1. The Checks use 1.2.

## Layer 3: Depth shifts and rays

Throughout, P is a lattice system at a place. Sequences are ordered depth by depth (X ≤ X′ when X_n ≤ X′_n for every n) and carry the product of the metric topologies of the lattices of their arity (Mathlib `tendsto_pi_nhds`). A matrix t maps X into X′ if t ∈ hom(X_n, X′_n) for every n.

### 3.1 Depth shifts and rays

The depth shift by q = (k, l) ∈ ℕ² of a sequence X is (D_q X)_n = win_(k,n)(X_(k+n+l)). As after the definition of windows in 2.1, this is π^(−k)((X_(k+n+l) ⊓ B_k) ⊔ B_(k+n)): the slice of the deeper member X_(k+n+l) between the balls B_k and B_(k+n), moved back to depth 0. A ray is a sequence fixed by every depth shift. Lean: `CalculusData.shiftDepth` and `CalculusData.IsDepthRay`. Prove:

- (a) D_q∘D_(q′) = D_(q+q′). Each D_q is monotone and continuous, and if t maps X into X′, then t maps D_q X into D_q X′.
- (b) The sequence of balls (B_n)_n and the constant sequence (B_0)_n are rays.
- (c) For a ray A and n, m, s ∈ ℕ: win_(s,n)(A_m) = A_n when s + n ≤ m; B_n ≤ A_n ≤ B_0, so A_0 = B_0; A_m ⊔ B_n = A_n when n ≤ m; B_0 ⊓ π^(−s)A_(s+n) = A_n; and val A_n = n·val A_1.
- (d) If sequences u_i converge to X along a filter that is not trivial, and D_q u_i converges to X along it for every q, then X is a ray.
- (e) For a symmetry g and a ray A, (gA_n)_n is a ray.

Route:

- (a) 2.1(f) with m = k + n + l. Monotonicity, the matrix claim and continuity hold depth by depth by 2.1(c) (Mathlib `continuous_pi`).
- (b) 2.1(b).
- (c) The first claim is D_q A = A with q = (s, m − s − n). The bounds are 2.1(a) for q = 0. The third claim is the window with s = 0, as A_m ≤ B_0, and the fourth is 2.1(a) with the third. For the last, win_(j,1)(A_n) = A_1 for j < n, and 2.1(e) applies to A_n.
- (d) Continuity of D_q (a) and uniqueness of limits, d being a metric (DimensionModulesAndDefinableSubspaces §4.1(c)).
- (e) 2.1(g).

*Needs:* §§1.3, 1.4 and 2.1; DimensionModulesAndDefinableSubspaces §4.1; Mathlib `tendsto_pi_nhds`, `continuous_pi`, `tendsto_nhds_unique`.

**Checks.**

- *Rays of lines.* In arity two of P(K, O), for v ∈ O² not in ϖ·O², the sequence (O·v + ϖ^n·O²)_n is a ray, with val −n at depth n; it stands for the line K·v. For v = (ϖ, ϖ) it is not: D_(1,0) gives O·(1, 1) + ϖ·O² at depth 1, not ϖ·O².
- *Images and solutions of ϖ^a.* Let t = (ϖ^a) in arity one. For the images t·O + ϖ^n·O = ϖ^(min(a, n))·O, D_(k,l) gives the constant ray O once k ≥ a (2.1(b)): the window at depth k cancels the factor ϖ^a, and O represents the image of t, all of K. For the solutions {x ∈ O : ϖ^a·x ∈ ϖ^n·O} = ϖ^(max(n − a, 0))·O, D_(k,l) gives the ray of balls once l ≥ a: at depth k + n + l the solutions form ϖ^(k+n+l−a)·O, which the window at depth k and width n sends to B_n; the ray of balls represents the kernel of t, which is 0.
- *val is not linear off rays.* For those images with a = 2, val X_n is 0, −1, −2, −2, −2 for n = 0, …, 4.

(LSABC26, Ray.lean: depthShift, depthShift_depthShift, depthShift_mono, continuous_depthShift, IsRay, isRay_of_tendsto, isRay_ball, isRay_const, IsRay.layer_eq, IsRay.mem_Icc, IsRay.sup_ball, IsRay.ball_inf_twist, IsRay.val_eq; GenericFibre.lean, rayAction, for (e). The Check "Images and solutions of ϖ^a" works the example of the docstring of depthShift, with its parameters.)

### 3.2 Monotone nets of sequences

Let (X^(i))_(i∈I) be a family of sequences of arity ι indexed by a nonempty directed preorder I, increasing or decreasing in i, with B_n ≤ X^(i)_n ≤ B_0 for every i and n. Prove that it converges along the filter of tails of I to a sequence Y, and that, when it is increasing, each Y_n is the least upper bound of the X^(i)_n, and dually.

Route: fix n. The lattices of arity ι with val form a metric lattice (DimensionModulesAndDefinableSubspaces §4.1(c)) whose metric is complete by (A1). The X^(i)_n have val between −n·#ι and 0 (1.3(a)), so ContinuousRankLatticesAndFiltrationsPartIII §4.2(a), and its dual form, gives convergence to the least upper bound, or the greatest lower bound. Then `tendsto_pi_nhds`.

*Needs:* §§1.1 and 1.3; DimensionModulesAndDefinableSubspaces §4.1; ContinuousRankLatticesAndFiltrationsPartIII §4.2; Mathlib `tendsto_pi_nhds`, `IsDirected`.

**Checks.**

- *The lower bound is needed.* The constant sequences X^(j) = (ϖ^j·O)_n of arity one in P(K, O), decreasing in j ∈ ℕ, have val −j at every depth and no limit.
- *Directed, not linearly ordered.* The nets of depth shifts of 3.3 are indexed by ℕ² with the componentwise order, a directed preorder that is not linear.

(LSABC26, Ray.lean, exists_tendsto_of_mem_Icc, over a join-semilattice. Nets over a directed preorder are this roadmap's.)

### 3.3 Limit rays

Say that every depth shift enlarges a sequence X if X ≤ D_q X for every q, and that every depth shift shrinks X if D_q X ≤ X for every q. Prove:

- (a) If every depth shift enlarges X, the net q ↦ D_q X over ℕ² is increasing, and it converges; if every depth shift shrinks X, it is decreasing and converges. In both cases the limit lim X is a ray, the limit ray of X. A ray is its own limit ray. Lean: `CalculusData.IsLimitRayOf` says that a sequence is the limit of the net, depth by depth; `CalculusData.IsLatticeSystemAtPlace.exists_isLimitRayOf` states the existence and that the limit is a ray.
- (b) *Universal property.* Let every depth shift enlarge X, of arity ι, and shrink X′, of arity κ. A κ × ι matrix t maps lim X into lim X′ if and only if it maps X into X′. Lean: `CalculusData.IsLatticeSystemAtPlace.forall_mem_homSet_iff_of_isLimitRayOf`.
- (c) If every depth shift enlarges X, then lim X is the least ray above X: X ≤ lim X, and X ≤ A for a ray A forces lim X ≤ A. Dually, if every depth shift shrinks X′, then lim X′ is the greatest ray below X′.

Route:

- (a) For q ≤ q′, D_(q′)X = D_q(D_(q′−q)X), which is above D_q X when the shifts enlarge X, by 3.1(a). The members lie between B_n and B_0 (2.1(a)), so 3.2 gives the limit. D_q(lim X) = lim_(q′) D_(q+q′)X = lim X, by continuity and since q′ ↦ q + q′ tends to the tails; so lim X is a ray (3.1(d)). The net of a ray is constant.
- (b) If t maps lim X into lim X′, it maps X into X′: X ≤ D_(0,0)X ≤ lim X and lim X′ ≤ X′ (3.2), and hom grows as its source shrinks and its target grows (DimensionModulesAndDefinableSubspaces §1.1(c)). Conversely, t maps D_q X into D_q X′ for every q (3.1(a)). The set of pairs (S, T) with t ∈ hom(S, T) is closed: t ∈ hom(S, T) exactly when d(tS + T, T) = 0 (DimensionModulesAndDefinableSubspaces §§1.1(c), 2.1 and 4.1(c)), and (S, T) ↦ tS + T is continuous (DimensionModulesAndDefinableSubspaces §1.2(c)). Pass to the limit (Mathlib `IsClosed.mem_of_tendsto`).
- (c) (b) with t = 1 and X′ = A, a ray, whose limit ray is A.

*Needs:* §§2.1, 3.1 and 3.2; DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1 and 4.1; Mathlib `IsClosed.mem_of_tendsto`, `Filter.atTop`.

**Checks.**

- *Image and kernel of ϖ^a.* For t = (ϖ^a) in arity one, every depth shift enlarges the images (t·O + ϖ^n·O)_n, and their limit ray is the constant ray O: the image of t is the whole line. Every depth shift shrinks the solutions (O ∩ t⁻¹(ϖ^n·O))_n, and their limit ray is (ϖ^n·O)_n: the kernel of t is 0.
- *The least ray above.* In arity two of P(K, O), every depth shift enlarges X = (O·(ϖ, ϖ) + ϖ^n·O²)_n, and lim X = (O·(1, 1) + ϖ^n·O²)_n, the ray of the line K·(1, 1).

(LSABC26, Ray.lean: limitRay, tendsto_limitRay, isRay_limitRay, IsRay.limitRay_eq, mem_hom_limitRay_iff. That lim X is the least ray above X and lim X′ the greatest ray below X′ is said there in a docstring only; (c) is this roadmap's. The two Checks take their limits on the examples of the docstrings of depthShift and of layer.)

### 3.4 Growth rates

Prove:

- (a) Let every depth shift enlarge X, or every one shrink X, and let val(D_(k,k)X)_1 = val X_(k+1) − val X_k for every k ∈ ℕ. Then val X_m/m → val(lim X)_1 as m → ∞.
- (b) Let A and A′ be rays of arities ι and κ and t a κ × ι matrix, and put I_n = tA_n + A′_n and P_n = A_n ∩ t⁻¹A′_n. Every depth shift enlarges I and shrinks P. I_m ⊔ B_n = I_n for n ≤ m. B_0 ⊓ π^(−s)P_(s+m) = P_m, and val(P_r ⊔ B_s) = val P_r − val P_m when s + m = r.
- (c) Hence val I_m/m → val(lim I)_1 and val P_m/m → val(lim P)_1.

Route:

- (a) (D_(k,k)X)_1 → (lim X)_1 as k → ∞, since k ↦ (k, k) tends to the tails of ℕ² (Mathlib `Filter.tendsto_atTop_diagonal`), and val is continuous (DimensionModulesAndDefinableSubspaces §1.2(c)). So the increments val X_(k+1) − val X_k converge to val(lim X)_1, hence so do their Cesàro means (Mathlib `Filter.Tendsto.cesaro`), and val X_m = val X_0 + Σ_(k<m) (val X_(k+1) − val X_k).
- (b) D_q A = A and D_q A′ = A′, so 2.1(c) gives I ≤ D_q I and D_q P ≤ P. The join: A_m ⊔ B_n = A_n and A′_m ⊔ B_n = A′_n (3.1(c)), and 1.3(c) removes the balls under t. The preimages: 1.3(d) and the fourth claim of 3.1(c) give B_0 ⊓ π^(−s)P_(s+m) = P_m, and 1.3(e) gives the value.
- (c) By 2.1(d), val(D_(k,k)I)_1 = val(I_(2k+1) ⊔ B_(k+1)) − val(I_(2k+1) ⊔ B_k) = val I_(k+1) − val I_k, by (b); likewise for P with the value formula of (b). Then (a).

*Needs:* §§1.3, 2.1, 3.1 and 3.3; DimensionModulesAndDefinableSubspaces §1.2; Mathlib `Filter.Tendsto.cesaro`, `Filter.tendsto_atTop_diagonal`.

**Checks.**

- *The hypothesis of (a) is needed.* For X_n = B_(2n), every depth shift gives the ray of balls, so every depth shift enlarges X and lim X = (B_n)_n, with val(lim X)_1 = −#ι. But val X_m/m = −2·#ι. Here val(D_(1,1)X)_1 = −#ι, while val X_2 − val X_1 = −2·#ι.
- *Growth of the images.* In arity one, for t = (ϖ^a), A the constant ray O and A′ the ray of balls, I_m = ϖ^(min(a, m))·O and val I_m/m = −min(a, m)/m → 0 = val(lim I)_1, the log volume of O.

(LSABC26, Ray.lean: tendsto_val_div_val_limitRay, IsRay.mapSup_le_depthShift, IsRay.depthShift_le_infComap, IsRay.mapSup_sup_ball, IsRay.val_infComap_sup_ball, IsRay.tendsto_val_mapSup_div, IsRay.tendsto_val_infComap_div.)

### Examples

Rays of lines; the images and solutions of ϖ^a on the line and their limit rays; O·(ϖ, ϖ) + ϖ^n·O² and the least ray above it; the balls B_(2n), whose growth rate is not that of their limit ray.

### Dependencies

3.1 uses 1.3, 1.4, 2.1 and DimensionModulesAndDefinableSubspaces §4.1. 3.2 uses 1.1, 1.3, DimensionModulesAndDefinableSubspaces §4.1 and ContinuousRankLatticesAndFiltrationsPartIII §4.2. 3.3 uses 2.1, 3.1, 3.2 and DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1 and 4.1. 3.4 uses 1.3, 2.1, 3.1, 3.3 and DimensionModulesAndDefinableSubspaces §1.2. The Checks use 1.2.

## Layer 4: The module of rays

### 4.1 The module of rays is a dimension module

Let P be a lattice system at a place over R. Its module of rays Rays(P) is the calculus over R whose objects of arity ι are the rays of arity ι, with hom(A, A′) = ⋂_n hom(A_n, A′_n), relative image tA + A′ = lim(n ↦ tA_n + A′_n), relative preimage A ∩ t⁻¹A′ = lim(n ↦ A_n ∩ t⁻¹A′_n) (3.3, 3.4(b)), and value rank A = val A_1 + #ι. Prove:

- (a) Rays(P) is a dimension module over R (DimensionModulesAndDefinableSubspaces §6.1), with least subspace (B_n)_n and greatest subspace (B_0)_n in every arity; its dimension is the rank. Lean, in existence form with the hom-sets, operations and values above: `CalculusData.IsLatticeSystemAtPlace.exists_isDimensionModule_rays`.
- (b) A ≤ A′ if and only if A_n ≤ A′_n for every n. val A_n = n·(rank A − #ι), and 0 ≤ rank A ≤ #ι. A ↦ A_n is lax along the identity of R.
- (c) tA + A′ is the least ray above n ↦ tA_n + A′_n, and A ∩ t⁻¹A′ the greatest ray below n ↦ A_n ∩ t⁻¹A′_n. In particular the image tA is lim(n ↦ tA_n + B_n) and the kernel A ∩ ker t is lim(n ↦ A_n ∩ t⁻¹B_n) (DimensionModulesAndDefinableSubspaces §3.4).

Route:

- hom(A, A′) is a submodule. (P0) holds with the ray of balls; (P1), (P2) and (P5) hold depth by depth.
- (P3) and (P4): 3.3(b), with a ray as the other sequence (a ray is its own limit ray), and (P3), (P4) of P at each depth.
- (P6): divide (P6) of P at depth m by m and let m → ∞, by 3.4(c) and 3.1(c).
- Strictness: if A ≤ A′ and rank A′ ≤ rank A, then val A′_n = n·val A′_1 ≤ val A_n at every depth (3.1(c)), so A_n = A′_n by strictness of P.
- (R1): B_n ≤ A_n ≤ B_0 (3.1(c)). (R3) and (R4): the rank of the ray of balls is −#ι + #ι = 0, and that of the constant ray is #ι.
- (R2): the subspaces of each arity form a metric lattice (DimensionModulesAndDefinableSubspaces §4.1(c)), whose rank distance satisfies the sorting inequality (ContinuousRankLatticesAndFiltrationsPartIII §2.2(e)). By ContinuousRankLatticesAndFiltrationsPartIII §1.2 it suffices that monotone Cauchy sequences converge. A monotone sequence of rays converges depth by depth (3.2) to a ray (3.1(d)) comparable with each term, and its rank is the limit of the ranks, val being continuous at depth 1. So it converges for d (ContinuousRankLatticesAndFiltrationsPartIII §2.2(g)).
- (b) and (c): the definitions, 3.1(c) and 3.3(c).

*Needs:* §§1.3, 3.1, 3.2, 3.3 and 3.4; DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 3.4, 4.1, 6.1 and 7.1; ContinuousRankLatticesAndFiltrationsPartIII §§1.2 and 2.2.

**Checks.**

- *A line.* In arity two of P(K, O), the ray of the line K·(1, 1), (O·(1, 1) + ϖ^n·O²)_n, has val −n at depth n and rank 1.
- *Joins are not taken depth by depth.* For the rays A of K·(1, 0) and A′ of K·(1, ϖ), A_1 + A′_1 = O·(1, 0) + ϖ·O² has val −1. But A ⊔ A′ is the greatest ray, whose member at depth 1 is O², of val 0.
- *Meets are not taken depth by depth.* For the rays of K·(1, 0) and K·(1, ϖ⁵), A_n = A′_n for n ≤ 5, so A_n ∩ A′_n has val −n there, and at depth 7 it has val −9. Their meet is the ray of balls, of val −2n at depth n.
- *The empty arity.* There is one ray of arity ∅, of rank 0.

(LSABC26, GenericFibre.lean: rayModule, genericFibre, mem_hom_ray_iff, ray_le_iff, isLax_ray, val_ray, and the complete-space instance on rays. The Check "A line" computes on the line K·(1, 1) of its module docstring.)

### 4.2 Dimension as a growth rate

Prove that for a ray A of arity ι and a κ × ι matrix t, cond(A_m; t, B_m(κ))/m → dim tA as m → ∞, where tA is the image in Rays(P). Lean: `CalculusData.IsLatticeSystemAtPlace.tendsto_condCount_div`, with dim tA written as the rank of the limit ray of n ↦ tA_n + B_n (4.1(c)).

Route: cond(A_m; t, B_m) = val(tA_m + B_m) + m·#κ (1.3(a)). By 3.4(c) with A′ the ray of balls and 4.1(c), val(tA_m + B_m)/m → val(tA)_1 = dim tA − #κ.

*Needs:* §§1.3, 2.2, 3.4 and 4.1.

**Checks.**

- *On a line.* For the ray A of K·(1, 1) in arity two of P(K, O): with t = (1 −1), cond(A_m; t, ϖ^m·O) = 0 for every m, and dim tA = 0; with t = (1 0), it is m, and dim tA = 1.

(LSABC26, GenericFibre.lean, tendsto_conditions_div.)

### 4.3 Symmetries act on rays

Prove that for a symmetry g of P, A ↦ gA = (gA_n)_n (3.1(e)) is an exact map of Rays(P) to itself that fixes the least and the greatest subspaces, and that g ↦ (A ↦ gA) is a monoid homomorphism from the symmetries of P (1.4) to the exact maps of Rays(P) (DimensionModulesAndDefinableSubspaces §7.3(c)).

Route: g keeps val (1.4(b)), hence differences of ranks. It commutes with A_n ∩ t⁻¹A′_n (DimensionModulesAndDefinableSubspaces §7.3) and with depth shifts (2.1(g)), and it is continuous (DimensionModulesAndDefinableSubspaces §7.3(b)), so it carries the net of depth shifts of n ↦ A_n ∩ t⁻¹A′_n to that of n ↦ gA_n ∩ t⁻¹gA′_n, and the limit ray to the limit ray (3.3(a)). It fixes balls (1.4(b)). The homomorphism property holds depth by depth.

*Needs:* §§1.4, 2.1, 3.1, 3.3 and 4.1; DimensionModulesAndDefinableSubspaces §7.3.

**Checks.**

- *π¹ does not act on rays.* For a ray A of a nonempty arity, A_0 = B_0, while (π¹A)_0 = π¹B_0 = B_1 ≠ B_0. So (π¹A_n)_n is never a ray, and π¹ is not a symmetry.

(LSABC26, GenericFibre.lean, rayAction.)

### Examples

The rays of lines in P(K, O) and their ranks; joins and meets of rays of two lines, which are not taken depth by depth; dimensions of images as growth rates on a line; the symmetries of P(V, o) acting on rays.

### Dependencies

4.1 uses 1.3, 3.1–3.4 and DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 3.4, 4.1, 6.1 and 7.1, and ContinuousRankLatticesAndFiltrationsPartIII §§1.2 and 2.2. 4.2 uses 1.3, 2.2, 3.4 and 4.1. 4.3 uses 1.4, 2.1, 3.1, 3.3, 4.1 and DimensionModulesAndDefinableSubspaces §7.3. The Checks use 1.2.

## Layer 5: Integral structures and the index

Throughout, O is a commutative ring, K and R are commutative O-algebras, M is a dimension module over K and P a lattice system at a place over R. A matrix over O acts on M through O → K and on P through O → R, and B_n is the ball of depth n of the arity at hand.

### 5.1 Integral structures

An integral structure of M in P over O is a reduction L of M to Rays(P) along O → R (DimensionModulesAndDefinableSubspaces §7.2). It assigns to each subspace S of M of arity ι a ray L(S) = (lat(S, n))_n of arity ι, such that:

- (I1) a matrix t over O with t ∈ hom(S, T) in M maps lat(S, n) into lat(T, n) for every n;
- (I2) rank L(S) − rank L(S′) = dim S − dim S′ for subspaces S, S′ of one arity.

Lean: `CalculusData.IsIntegralStructure`, which asks that each n ↦ lat(S, n) be a ray, (I1), and (I2) as val lat(S, 1) − val lat(S′, 1) = dim S − dim S′.

L is equivariant for an exact map φ of M and a symmetry g of P if L(φS) = g·L(S) for every S, that is lat(φS, n) = g·lat(S, n) for every n (DimensionModulesAndDefinableSubspaces §7.3, with the action of 4.3). Prove:

- (a) L(⊥) is the ray of balls and L(⊤) the constant ray B_0: lat(⊥, n) = B_n and lat(⊤, n) = B_0. rank L(S) = dim S, so val lat(S, n) = n·(dim S − #ι).
- (b) S ↦ lat(S, n) is lax along O → R. t·lat(S, n) + B_n ≤ lat(tS, n), and lat(S ∩ ker t, n) ≤ lat(S, n) ∩ t⁻¹B_n.
- (c) d(L(S), L(S′)) ≤ d(S, S′) for subspaces of one arity.

Route:

- (a) M and Rays(P) are dimension modules (4.1), of mass 1, so L(⊥) = ⊥ and L(⊤) = ⊤ (DimensionModulesAndDefinableSubspaces §7.4(a)). Then rank L(S) = rank L(S) − rank L(⊥) = dim S − dim ⊥ = dim S, and 4.1(b).
- (b) L followed by A ↦ A_n (4.1(b)). The inclusions are DimensionModulesAndDefinableSubspaces §7.1(a) with ⊥ as second argument, read at depth n through 4.1(c), with lat(⊥, n) = B_n.
- (c) DimensionModulesAndDefinableSubspaces §7.2(a).

*Needs:* §§1.4, 4.1 and 4.3; DimensionModulesAndDefinableSubspaces §§3.4, 6.1, 7.1, 7.2, 7.3 and 7.4.

**Checks.**

- *The tautological integral structure.* Take for the rings O and K of this layer the ring R itself, and M = Rays(P). The identity is an integral structure of Rays(P) in P over R, with lat(A, n) = A_n. For P = P(K, O) of 1.2, where O and K now denote a discrete valuation ring and its fraction field, and R = O, t = (ϖ^a) and the constant ray ⊤ of arity one, t⊤ = ⊤ (3.3, Checks) while t·B_0 + B_n = ϖ^(min(a, n))·O, so the truncated index (5.2) of t on ⊤ is min(a, n).

(LSABC26, IntegralStructure.lean: IntegralStructure, lattice, isRay, val_lattice, isLax_lattice, lattice_app, lattice_bot, mapSup_lattice_le, lattice_infKer_le.)

### 5.2 The truncated index and the index

For a κ × ι matrix t over O, a subspace S of M of arity ι and n ∈ ℕ, the truncated index is i_n(t, S) = val lat(tS, n) − val(t·lat(S, n) + B_n(κ)), and the index is i(t, S) = sup_n i_n(t, S) ∈ [0, ∞]. t has finite index on S if i(t, S) < ∞. Lean: `CalculusData.truncIndex`, with tS = tS + Z for a least subspace Z of M; `CalculusData.IsIntegralStructure.truncIndex_nonneg_monotone` states that n ↦ i_n(t, S) is nonnegative, vanishes at 0 and is increasing. Prove:

- (a) i_n(t, S) ≥ 0, i_0(t, S) = 0, i_n(1, S) = 0 and i_n(0, S) = 0.
- (b) cond(lat(S, n); t, B_n) = n·dim tS − i_n(t, S).
- (c) *Kernel form.* i_n(t, S) = val(lat(S, n) ∩ t⁻¹B_n) − val lat(S ∩ ker t, n).
- (d) i_(n+k)(t, S) − i_k(t, S) = val((lat(S, n + k) ∩ t⁻¹B_(n+k)) ⊔ B_n) − val lat(S ∩ ker t, n) ≥ 0. So n ↦ i_n(t, S) is increasing, and i(t, S) = lim_n i_n(t, S) in [0, ∞].

Route:

- (a) 5.1(b) and (P5). lat(S, 0) = B_0 (3.1(c)) and t·B_0 + B_0 = B_0 (1.3(b)). 1S = S and 0S = ⊥ in M (DimensionModulesAndDefinableSubspaces §3.4(c)), and lat(S, n) contains B_n.
- (b) The definition of cond, 5.1(a), and val B_n(κ) = −n·#κ.
- (c) 2.2(a) applied to (b), 5.1(a) for S ∩ ker t, and rank–nullity dim tS + dim(S ∩ ker t) = dim S in M (DimensionModulesAndDefinableSubspaces §6.1(b)).
- (d) 3.4(b) for the ray L(S) and the ray of balls gives val((lat(S, n + k) ∩ t⁻¹B_(n+k)) ⊔ B_n) = val(lat(S, n + k) ∩ t⁻¹B_(n+k)) − val(lat(S, k) ∩ t⁻¹B_k). With (c) and val lat(S ∩ ker t, m) = m·val lat(S ∩ ker t, 1) (5.1(a)) this is the identity. Nonnegativity: lat(S ∩ ker t, n) = lat(S ∩ ker t, n + k) ⊔ B_n (3.1(c)) ≤ (lat(S, n + k) ∩ t⁻¹B_(n+k)) ⊔ B_n (5.1(b)). The limit is monotone convergence in [0, ∞] (Mathlib `tendsto_atTop_iSup`).

*Needs:* §§1.3, 2.2, 3.1, 3.4 and 5.1; DimensionModulesAndDefinableSubspaces §§3.4 and 6.1; Mathlib `ENNReal`, `tendsto_atTop_iSup`.

**Checks.**

- *A uniformiser and a unit.* For the tautological integral structure of 5.1, Checks, in P(K, O): i_n((ϖ^a), ⊤) = min(a, n), increasing, with index a; for a unit c of O, i_n((c), ⊤) = 0.
- *No junk value.* Mathlib's real supremum of an unbounded family is 0 (`Real.iSup_of_not_bddAbove`). The index is taken in [0, ∞], so a family of truncated indices without bound has index ∞, and finite index is a condition, not a default.
- *Diagonal and triangular matrices.* For the tautological structure in arity two of P(K, O) and S = ⊤: t = diag(ϖ, ϖ²) has i_n = min(1, n) + min(2, n), that is 0, 2, 3, 3, …, and index 3 = v(det t); t with rows (ϖ, ϖ) and (0, ϖ) has i_n = 2·min(1, n) and index 2 = v(det t).

(LSABC26, IntegralStructure.lean: truncatedIndex, index, HasFiniteIndex, truncatedIndex_nonneg, conditions_lattice, truncatedIndex_eq_val_infComap_sub, lattice_infKer_le_sup_ball, truncatedIndex_add_sub, truncatedIndex_mono. The source's index is a real supremum with the junk value 0 for unbounded families; the index in [0, ∞], the values at n = 0, t = 1 and t = 0 in (a), and the limit are this roadmap's. The Check "A uniformiser and a unit" works, for ϖ^a, the example of the docstrings of truncatedIndex and index.)

### 5.3 Conditions on images and on kernels

Prove, for a κ × ι matrix t over O and a subspace S of M of arity ι:

- (a) *Images.* For a ρ × κ matrix u over O and a lattice D of arity ρ with B_n(ρ) ≤ D: 0 ≤ cond(lat(tS, n); u, D) − cond(lat(S, n); ut, D) ≤ i_n(t, S) ≤ i(t, S), with i_n read in [0, ∞]. Lean, for the bounds 0 and i_n(t, S): `CalculusData.IsIntegralStructure.condCount_sub_le_truncIndex`.
- (b) *Kernels.* For n, k ∈ ℕ, a ρ × ι matrix u over O, integers 0 ≤ φ_j ≤ n for j ∈ ρ, and D = ∏_j B_(φ_j)(1): i_k(t, S) ≤ (n + k)·dim tS + cond(lat(S ∩ ker t, n); u, D) − cond(lat(S, n + k); [t; u], B_(n+k)(κ) ⊕ D) ≤ i_(n+k)(t, S). Lean: `CalculusData.IsIntegralStructure.truncIndex_le_condCount_kernel`, with S ∩ ker t = S ∩ t⁻¹Z for a least subspace Z.

Route:

- (a) u maps B_n(κ) into B_n(ρ) ≤ D (1.3(b)), so 2.2(b) gives cond(lat(S, n); ut, D) = cond(t·lat(S, n) + B_n; u, D). Then 2.2(d) with t·lat(S, n) + B_n ≤ lat(tS, n) (5.1(b)).
- (b) Write c = cond(·; u, D), Y_m = lat(S, m) ∩ t⁻¹B_m and Z_m = lat(S ∩ ker t, m). The chain rule (2.2(c)) and 5.2(b) make the middle term i_(n+k) − (c(Y_(n+k)) − c(Z_n)). u maps B_n(ι) into D (1.3(a), (b)), so c(Y_(n+k) ⊔ B_n) = c(Y_(n+k)) (1.3(c)). Z_n ≤ Y_(n+k) ⊔ B_n (5.2(d)), so 2.2(d) and 5.2(d) give 0 ≤ c(Y_(n+k)) − c(Z_n) ≤ i_(n+k) − i_k. B_(n+k)(κ) ⊕ D is the box of B_(n+k)(1) on κ beside D (DimensionModulesAndDefinableSubspaces §3.2(d)).

*Needs:* §§1.3, 2.2, 5.1 and 5.2; DimensionModulesAndDefinableSubspaces §3.2.

**Checks.**

- *(b) on a line.* Take the tautological structure in arity one of P(K, O), S = ⊤, t = (c) with v(c) = m, u = (1) and D = B_n. Then S ∩ ker t = ⊥ and lat(⊥, n) = B_n, so the second summand vanishes and the first two give n + k. The x ∈ O with c·x ∈ ϖ^(n+k)·O and x ∈ ϖ^n·O form ϖ^(max(n + k − m, n))·O, so the last term is max(n + k − m, n). The middle term is therefore min(m, k): equal to i_k = min(m, k) and at most i_(n+k) = min(m, n + k).
- *The hypothesis B_n ≤ D is needed in (a).* For the same structure, t = (ϖ²), u = (1), n = 1 and D = ϖ³·O: the difference is 3 − 1 = 2, while i_1 = 1.

(LSABC26, IntegralStructure.lean: conditions_map_sub_mem_Icc, conditions_infKer_sub_mem_Icc, with the example of its docstring.)

### 5.4 The index of composites

Prove, for a κ × ι matrix t and a subspace S of arity ι:

- (a) For a ρ × κ matrix u over O: i_n(u, tS) ≤ i_n(ut, S) ≤ i_n(u, tS) + i_n(t, S), and the same holds for i in [0, ∞].
- (b) For a ρ × ι matrix u over O: i_n(u, S ∩ ker t) ≤ i_n([t; u], S), and the same holds for i.

Route:

- (a) 5.3(a) with D = B_n(ρ), read through 5.2(b) and u(tS) = (ut)S (DimensionModulesAndDefinableSubspaces §3.4(c)): the difference there is i_n(ut, S) − i_n(u, tS). Take suprema over n.
- (b) The kernel form 5.2(c). S ∩ ker [t; u] = (S ∩ ker t) ∩ ker u (DimensionModulesAndDefinableSubspaces §3.4(c)), and lat(S, n) ∩ [t; u]⁻¹(B_n(κ) ⊕ B_n(ρ)) = (lat(S, n) ∩ t⁻¹B_n) ∩ u⁻¹B_n (2.2(c)), which contains lat(S ∩ ker t, n) ∩ u⁻¹B_n (5.1(b)). B_n(κ ⊔ ρ) = B_n(κ) ⊕ B_n(ρ) (1.3(a)).

*Needs:* §§1.3, 2.2, 5.1, 5.2 and 5.3; DimensionModulesAndDefinableSubspaces §3.4.

**Checks.**

- *Both bounds of (a) on a line.* For the tautological structure in arity one of P(K, O), S = ⊤, t = (ϖ^a) and u = (ϖ^b): i_n(ut, ⊤) = min(a + b, n), i_n(u, t⊤) = min(b, n) and i_n(t, ⊤) = min(a, n). For a = b = 1 and n = 1 this reads 1 ≤ 1 ≤ 2; for n ≥ a + b it reads b ≤ a + b = a + b.

(LSABC26, IntegralStructure.lean: truncatedIndex_map_le, truncatedIndex_infKer_le. The upper bound in (a) and the forms for i are this roadmap's.)

### Examples

The tautological integral structure of a module of rays; the truncated indices of ϖ^a and of diagonal matrices; the counts of conditions on the line that attain the lower bound of 5.3(b).

### Dependencies

5.1 uses 1.4, 4.1, 4.3 and DimensionModulesAndDefinableSubspaces §§3.4, 6.1, 7.1, 7.2, 7.3 and 7.4. 5.2 uses 1.3, 2.2, 3.1, 3.4, 5.1 and DimensionModulesAndDefinableSubspaces §§3.4 and 6.1. 5.3 uses 1.3, 2.2, 5.1, 5.2 and DimensionModulesAndDefinableSubspaces §3.2. 5.4 uses 1.3, 2.2, 5.1–5.3 and DimensionModulesAndDefinableSubspaces §3.4. The Checks use 1.2, and the Check of 5.1 also uses 5.2.

## Layer 6: Rays and integral structures over a discrete valuation ring

Throughout, O, K, ϖ, v, V, d and o are as in the Conventions, and P(V, o) is the lattice system at a place of 1.2.

### 6.1 The ray of a subspace

For a K-subspace W of V^ι, put Ψ(W)_n = (W ∩ o^ι) + ϖ^n·o^ι. Prove:

- (a) Ψ(W) is a ray of P(V, o), of rank dim_K W/d. Ψ(0) is the ray of balls and Ψ(V^ι) the constant ray o^ι.
- (b) W ↦ Ψ(W) is injective, and a matrix t over O maps Ψ(W) into Ψ(W′) if and only if tW ⊆ W′.
- (c) A K-linear automorphism h of V with h(o) = o, acting on each coordinate of V^ι, is a symmetry of P(V, o) (1.4), and h·Ψ(W) = Ψ(hW).

Route:

- (a) W ∩ o^ι is saturated in o^ι: if ϖx ∈ W with x ∈ o^ι, then x ∈ W. Hence, for s ≤ m, the x ∈ o^ι with ϖ^s x ∈ (W ∩ o^ι) + ϖ^m·o^ι are (W ∩ o^ι) + ϖ^(m−s)·o^ι, which gives every window identity of a ray. o^ι/(W ∩ o^ι) is finitely generated and torsion-free, hence free (Mathlib `Module.free_of_finite_type_torsion_free`), so W ∩ o^ι is a direct summand of rank dim_K W. Then length(o^ι/Ψ(W)_1) = d·#ι − dim_K W, and val Ψ(W)_1 = dim_K W/d − #ι.
- (b) ⋂_n Ψ(W)_n = W ∩ o^ι, by Krull's intersection theorem for the finitely generated O-module o^ι/(W ∩ o^ι) (Mathlib `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`), and W = K·(W ∩ o^ι). If tW ⊆ W′, then t maps W ∩ o^ι into W′ ∩ o^κ and ϖ^n·o^ι into ϖ^n·o^κ. Conversely, t maps the intersections into one another, hence their K-spans.
- (c) h maps full lattices onto full lattices and commutes with matrices over O and with ϖ^s, so it commutes with tA + B and A ∩ t⁻¹B. As h(o^ι) = o^ι, val(hA) = idx(hA, h(o^ι))/d = val A (Tau Ceti `Submodule.lengthIndex_map`). So h is exact (DimensionModulesAndDefinableSubspaces §7.3), fixes o and commutes with every π^s: a symmetry. It keeps o^ι and commutes with ϖ, which gives h·Ψ(W) = Ψ(hW).

*Needs:* §§1.2, 1.4, 3.1 and 4.1; DimensionModulesAndDefinableSubspaces §7.3; Mathlib `Module.free_of_finite_type_torsion_free`, `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`; Tau Ceti `Submodule.lengthIndex_map`.

**Checks.**

- *A line.* Ψ(K·(1, 1)) in arity two of P(K, O) is (O·(1, 1) + ϖ^n·O²)_n, of rank 1.
- *Rays from no subspace.* For O = ℤ_(p), let α ∈ ℤ_p not lie in ℚ and α_n ∈ ℤ be congruent to α modulo p^n. Then A_n = ℤ_(p)·(1, α_n) + p^n·ℤ_(p)² is a ray of rank 1 of P(ℚ, ℤ_(p)), and A = Ψ(W) for no subspace W of ℚ²: a line ℚ·(1, β) would need β ≡ α modulo p^n for every n, and the other lines and the subspaces of rank 0 and 2 have other members at depth 1 or other ranks. So Ψ is not onto in arity two here. In general, by 6.4, Ψ is onto in arity ι exactly when every K̂-subspace of V̂^ι is defined over K, which fails for O not complete as soon as d·#ι ≥ 2; for d = 1 and arity one the only rays are the ray of balls and the constant ray, and Ψ is onto.

(No source states (a)–(c). LSABC26, Ray.lean and IntegralStructure.lean, module docstrings, describe the ray (V ∩ o^ι) + π^n·o^ι of a subspace, and the docstring of IsRay in Ray.lean the ray of the line K·(1, 1) of the Check "A line".)

### 6.2 The rays of a complete discrete valuation ring

Suppose that O is complete (Mathlib `IsAdicComplete` for its maximal ideal). Prove that, for every arity ι, Ψ is a bijection from the K-subspaces of V^ι onto the rays of P(V, o) of arity ι, with inverse A ↦ K·⋂_n A_n. Hence Ψ is an isomorphism of calculi over O from the normalised field calculus of V read over O onto Rays(P(V, o)): the calculus whose objects of arity ι are the K-subspaces of V^ι, with hom(W, W′) the matrices t over O with tW ⊆ W′, the operations of subspaces and the value dim_K/d. It keeps hom and the value and commutes with both operations. Through Ψ this calculus satisfies the axioms of Rays(P(V, o)), a dimension module over O (4.1).

Route: for a ray A, put Ã = ⋂_n A_n.

- Ã + ϖ^n·o^ι = A_n. Given y ∈ A_n, choose y_m ∈ A_m for m ≥ n with y_n = y and y_(m+1) − y_m ∈ ϖ^m·o^ι, using A_(m+1) ⊔ B_m = A_m (3.1(c)). The y_m converge in o^ι, coordinatewise in a basis of this free O-module of rank d·#ι, as O is complete; the limit lies in every A_m, as B_m ≤ A_m.
- Ã is saturated: if ϖx ∈ Ã, then x ∈ B_0 ⊓ π^(−1)A_(1+n) = A_n for every n (3.1(c)). So Ã = K·Ã ∩ o^ι and A = Ψ(K·Ã).
- With 6.1, Ψ is a bijection that keeps hom, and its values are dim_K/d (6.1(a)). A bijection between strict calculi that keeps and reflects hom commutes with both operations, which (P3) and (P4) fix (DimensionModulesAndDefinableSubspaces §1.1(d), with strictness).

*Needs:* §§3.1, 4.1 and 6.1; DimensionModulesAndDefinableSubspaces §§1.1 and 2.1; Mathlib `IsAdicComplete`.

**Checks.**

- *ℤ_p.* For O = ℤ_p, the ray with the generators of the ray of 6.1, Checks, A_n = ℤ_p·(1, α_n) + p^n·ℤ_p², is Ψ(ℚ_p·(1, α)), as α ≡ α_n modulo p^n.
- *Only matrices over O act.* The 1 × 1 matrix (ϖ⁻¹) maps the subspace K of arity one into itself, but it maps no member of the constant ray Ψ(K) = (O)_n into the same member: it sends O to ϖ⁻¹O.

(No source. LSABC26, GenericFibre.lean, the docstring of genericFibre, asserts without proof that over a discrete valuation the rays correspond to subspaces over the completion.)

### 6.3 Comparison along the completion

Let K̂ be the completion of K and Ô its valuation ring, a complete discrete valuation ring with uniformiser ϖ (Tau Ceti `UniformSpace.Completion.isDiscreteValuationRing_integer`, `UniformSpace.Completion.isAdicComplete_maximalIdeal_integer`, `UniformSpace.Completion.irreducible_algebraMap_integer_iff`). Let V̂ = K̂ ⊗_K V and ô the Ô-span of o. Prove that for every arity ι, X ↦ Ô·X is a bijection from the full O-lattices of V^ι onto the full Ô-lattices of V̂^ι, with inverse Y ↦ Y ∩ V^ι, and that it:

- keeps inclusions, and a matrix t over O maps X into X′ if and only if it maps Ô·X into Ô·X′;
- keeps log volumes: idx(Ô·X, ô^ι) = idx(X, o^ι);
- commutes with ϖ^s, with ⊔ and ⊓, and with windows.

Hence it carries rays to rays bijectively, and gives an isomorphism of calculi over O from Rays(P(V, o)) onto Rays(P(V̂, ô)) with the matrices over O acting.

Route:

- The bijection is Tau Ceti `Submodule.IsFullLattice.comap_span_image_completion`, `Submodule.IsFullLattice.span_image_comap_completion`, `Submodule.IsFullLattice.isFullLattice_comap_completion` and `IsBaseChange.isFullLattice_span_image`, applied to the coordinatewise map V^ι → V̂^ι, which is again a base change since ι is finite (Mathlib `IsBaseChange.finitePow`).
- Inclusions and hom: one direction is clear, and the other follows on intersecting with V^ι.
- Log volumes: Ô is a domain into which O injects, so it is a torsion-free module over the Dedekind domain O, hence flat (Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot`). O → Ô is a local map with 𝔪_O·Ô = 𝔪_Ô (Tau Ceti `UniformSpace.Completion.map_maximalIdeal_integer`), so the residue length of Ô/𝔪_O·Ô is 1 and scalar extension keeps the length index (Tau Ceti `Submodule.lengthIndex_baseChange`), through the identifications Ô ⊗_O V^ι = V̂^ι (as Ô ⊗_O K = K̂) and, by flatness, Ô ⊗_O X = Ô·X.
- ϖ^s, ⊔ and ⊓ are carried along, and windows are built from them and from balls (2.1). A sequence is a ray exactly when its image is.
- Values and hom are kept, so the two calculi of rays are isomorphic (4.1, DimensionModulesAndDefinableSubspaces §1.1(d)).

*Needs:* §§1.2, 2.1, 3.1 and 4.1; DimensionModulesAndDefinableSubspaces §1.1; Mathlib `IsBaseChange`, `IsBaseChange.finitePow`, `Module.Flat`, `IsDedekindDomain.flat_iff_torsion_eq_bot`; Tau Ceti `UniformSpace.Completion.isDiscreteValuationRing_integer`, `UniformSpace.Completion.isAdicComplete_maximalIdeal_integer`, `UniformSpace.Completion.irreducible_algebraMap_integer_iff`, `UniformSpace.Completion.map_maximalIdeal_integer`, `Submodule.IsFullLattice.comap_span_image_completion`, `Submodule.IsFullLattice.span_image_comap_completion`, `Submodule.IsFullLattice.isFullLattice_comap_completion`, `IsBaseChange.isFullLattice_span_image`, `Submodule.lengthIndex_baseChange`.

**Checks.**

- *Lattices between balls do not see the completion.* For B_n ≤ X ≤ B_0, the quotient X/B_n is a module over O/ϖ^n = Ô/ϖ^n, and Ô·X/Ô·B_n ≅ X/B_n. So the 83 lattices of arity two between B_4 and B_0 are the same for ℤ_(2) and ℤ₂.

(No source states the comparison. The descent of full lattices is Tau Ceti's, TauCeti/Algebra/Module/Lattice/Completion.lean.)

### 6.4 The rays of a discrete valuation ring are the subspaces over its completion

Prove that, for every discrete valuation ring O as above, complete or not and with any residue field, Φ : A ↦ K̂·⋂_n Ô·A_n is a bijection from the rays of P(V, o) of arity ι onto the K̂-subspaces of V̂^ι, and that for matrices t over O and rays A, A′:

- t maps A into A′ if and only if t·Φ(A) ⊆ Φ(A′);
- Φ(tA + A′) = t·Φ(A) + Φ(A′) and Φ(A ∩ t⁻¹A′) = Φ(A) ∩ t⁻¹Φ(A′);
- rank A = dim_K̂ Φ(A)/d.

So Rays(P(V, o)) is isomorphic, by an exact bijection that keeps the value, to the normalised field calculus of V̂ read over O. Moreover Φ(Ψ(W)) = K̂ ⊗_K W for every K-subspace W of V^ι, so the rays of the form Ψ(W) are those whose subspace is defined over K. Lean: `completionSubspace` for Φ, read on sequences of submodules; `bijOn_completionSubspace` for the bijection, the criterion on matrices, the rank and Φ∘Ψ, with V ≠ 0.

Route: 6.3, then 6.2 for Ô. For Φ∘Ψ: W ∩ o^ι is a direct summand of o^ι (6.1(a)), so Ô·(W ∩ o^ι) is a direct summand of ô^ι with K̂-span K̂ ⊗_K W, hence equal to (K̂ ⊗_K W) ∩ ô^ι.

*Needs:* §§6.1, 6.2 and 6.3; DimensionModulesAndDefinableSubspaces §7.3.

**Checks.**

- *ℤ_(p).* The ray of 6.1, Checks, is Φ⁻¹(ℚ_p·(1, α)), whose line is not defined over ℚ.
- *Ranks in (1/d)ℤ.* For d = 2, V = K² and o = O², the line K̂·(1, 0) of V̂ in arity one is Φ of a ray of rank 1/2, and the ranks of rays of arity ι are the multiples of 1/2 in [0, #ι].

(No source. LSABC26, GenericFibre.lean, the docstring of genericFibre.)

### 6.5 Integral structures from saturated lattices

Let R be a discrete valuation ring with fraction field F, uniformiser ϖ and normalised valuation v, K a field with a ring map K → F, and O a commutative ring with ring maps O → K and O → R whose composites to F agree. Let M be the normalised field calculus of K^d over K (the Conventions of DimensionModulesAndDefinableSubspaces), a dimension module over K (DimensionModulesAndDefinableSubspaces §6.1, Checks), and P = P(F^d, R^d) over R (1.2). For a K-subspace S of (K^d)^ι, write F·S for its F-span in (F^d)^ι, Λ(S) = F·S ∩ R^(dι), and lat(S, n) = Λ(S) + ϖ^n·R^(dι). Lean: `normalisedFieldCalculus` for M, `saturatedLattice` for Λ, and `exists_isIntegralStructure_saturatedLattice` for (a) and (b), with the truncated index equal to idx(Λ(tS), t·Λ(S))/d for n large. Prove:

- (a) L(S) = (lat(S, n))_n = Ψ(F·S) (6.1) is an integral structure of M in P over O.
- (b) i_n(t, S) = length_R(Λ(tS)/(t·Λ(S) + ϖ^n·Λ(tS)))/d. Every matrix t over O has finite index on every S: i(t, S) = idx(Λ(tS), t·Λ(S))/d, attained for n large.
- (c) For d = 1, ι = κ = 1, S = K and t = (a) with a of nonzero image in K: i_n = min(v(a), n) and i = v(a). For a square t whose determinant has nonzero image in K, and S = ⊤: i(t, ⊤) = v(det t). Here v is read on the images of a and det t in F.
- (d) For g ∈ GL_d(K) whose image in GL_d(F) lies in GL_d(R), acting on each coordinate, L is equivariant for the exact map S ↦ g·S of M and the symmetry of P given by g.

Route:

- (a) Each L(S) is a ray by 6.1(a). If tS ⊆ T, then t·(F·S) ⊆ F·T, and t maps R^(dι) into R^(dκ). Ranks: rank Ψ(F·S) = dim_F(F·S)/d (6.1(a)) = dim_K S/d, since F ⊗_K S → F·S is injective.
- (b) Λ(tS) is saturated and contains t·Λ(S), which spans F·tS. By the modular law and saturation, Λ(tS) ∩ (t·Λ(S) + ϖ^n·R^(dκ)) = t·Λ(S) + ϖ^n·Λ(tS); then the definition and the values of 1.2. Some ϖ^N·Λ(tS) lies in t·Λ(S) (Tau Ceti `Submodule.IsFullLattice.exists_maximalIdeal_pow_smul_le`), and the length of Λ(tS)/t·Λ(S) is the length index.
- (c) The image of a in K is a unit, so tS = S and Λ(tS) = R, while t·Λ(S) = aR with a read in R; its image in F is nonzero, as K → F is injective. For the second, t is invertible over K, so t⊤ = ⊤, Λ(⊤) = R^(dι), and t acts on (F^d)^ι with determinant (det t)^d (Tau Ceti `Submodule.lengthIndex_map_right_self_eq_log_ordFrac_det`).
- (d) The action h of g on F^d is an F-linear automorphism with h(R^d) = R^d, hence a symmetry of P (6.1(c), for the discrete valuation ring R), and h·Ψ(F·S) = Ψ(h(F·S)) = Ψ(F·gS).

*Needs:* §§1.2, 1.4, 5.1, 5.2 and 6.1; DimensionModulesAndDefinableSubspaces §§6.1 and 7.3; Tau Ceti `Submodule.IsFullLattice.exists_maximalIdeal_pow_smul_le`, `Submodule.lengthIndex_map_right_self_eq_log_ordFrac_det`.

**Checks.**

- *ℚ and ℤ₂.* For O = ℤ, K = ℚ, R = ℤ₂ and d = 1: i_n((a), ℚ) = min(v_2(a), n) for a ≠ 0.
- *The hypothesis of (c) is read in K.* For O = ℤ[x] with x ↦ 0 in K = F = ℚ and in R = ℤ_(p), d = 1, S = ℚ and t = (x): x ≠ 0 in O, but t acts as 0 on both sides, so tS = 0, lat(tS, n) = p^n·ℤ_(p) = t·lat(S, n) + B_n and every i_n is 0, not min(v(0), n) = n.
- *Matrices of arity two.* For O = ℤ, K = ℚ, R = ℤ₂, d = 1 and S = ℚ²: t = diag(2, 4) has i_n = min(1, n) + min(2, n) and index 3 = v_2(det t); t with rows (2, 2) and (0, 2) has i_n = 2·min(1, n) and index 2.
- *ℤ_(p) and ℤ_p.* O = ℤ with R = ℤ_(p) (F = ℚ) and with R = ℤ_p (F = ℚ_p) give the same lattices between balls (6.3, Checks), hence the same truncated indices.

(No source states (a)–(d). LSABC26, IntegralStructure.lean, the module docstring and the docstrings of truncatedIndex and index, for the model ℚ → ℤ_p and the value min(n, ord a).)

### Examples

Rays of lines over ℤ_(p) and ℤ_p, and a ray of ℤ_(p) that comes from no rational subspace; the comparison of the systems of ℤ_(p) and ℤ_p; the integral structure ℚ → ℤ₂ and the indices of ϖ^a, diagonal and triangular matrices.

### Dependencies

6.1 uses 1.2, 1.4, 3.1, 4.1 and DimensionModulesAndDefinableSubspaces §7.3. 6.2 uses 3.1, 4.1, 6.1 and DimensionModulesAndDefinableSubspaces §§1.1 and 2.1. 6.3 uses 1.2, 2.1, 3.1, 4.1 and DimensionModulesAndDefinableSubspaces §1.1. 6.4 uses 6.1–6.3 and DimensionModulesAndDefinableSubspaces §7.3. 6.5 uses 1.2, 1.4, 5.1, 5.2, 6.1 and DimensionModulesAndDefinableSubspaces §§6.1 and 7.3. The Check "ℤ_(p) and ℤ_p" of 6.5 also uses the Check of 6.3.

## Downstream consumers

- The lattice system at a place of a convex log volume of LogVolumesOfLabelledMatricesAndTheirModels, with base lattice U(0, 0) and π^s lowering shifts by s, and the steps of its labels as subspaces of arity one of the module of rays, are outside this roadmap: they are stated in LogVolumesOfLabelledMatricesAndTheirModelsPartII, which uses §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1–3.3 and 4.1–4.3 here, and the lattice system of 1.2 in a Check.

## Scope and ownership

This roadmap owns:

- lattice systems at a place, their balls and symmetries, and the lattice systems of discrete valuation rings;
- windows of lattices, and numbers of conditions with the chain rule. The numbers of conditions are stated for every strict calculus: they are relative values of DimensionModulesAndDefinableSubspaces §4.1 of a lattice over its solutions, and are owned here;
- sequences of lattices, depth shifts, rays, monotone nets of sequences, limit rays with their universal property, and growth rates of log volumes;
- the module of rays as a dimension module, dimension as a growth rate of numbers of conditions, and the action of symmetries;
- integral structures, the truncated index and the index in [0, ∞], and the bounds on numbers of conditions on images, kernels and composites;
- the rays of a discrete valuation ring as the subspaces over its completion, the comparison of lattice systems along the completion, and the integral structures of saturated lattices.

Stated elsewhere and used here, not restated:

- DimensionModulesAndDefinableSubspaces: submodule and strict calculi, completeness and the distance (§§1.1, 1.2 and 2.1); the representation by points (§2.4); subspaces, products, boxes and powers, images, kernels and preimages (§§3.1–3.4); the metric lattice of the subspaces of one arity (§4.1); dimension modules, the normalised field calculi among them (§6.1 and its Checks); lax maps, reductions along a ring map and exact maps (§§7.1–7.4).
- ContinuousRankLatticesAndFiltrationsPartIII: completeness from monotone Cauchy sequences (§1.2), the rank pseudometric with the sorting inequality and convergence of comparable families (§2.2), and convergence of monotone nets in a metric lattice with complete metric (§4.2).
- Tau Ceti: the length index of full lattices over a Noetherian domain of dimension at most one, with its additivity, monotonicity and values on homotheties and translates; the commensurability of full lattices; the descent of full lattices across the completion of a discretely valued field; the completion's valuation ring as a complete discrete valuation ring.
- Mathlib: full lattices, matrices, the product topology, monotone convergence, Cesàro means, Krull's intersection theorem, adic completeness and flat base change.

Outside this roadmap:

- The lattices between B_n and B_0 as a dimension module "o/π^n o", reduction modulo π^n commuting with images up to i_n/n, and the local height pairing through Rees lattices (LSABC26, Place/Reduction.lean and Place/Pairing.lean) are outside this roadmap, and no roadmap states them. They are the subject of a Part II of this roadmap, which rests on two notions that Place/Reduction.lean imports and this roadmap does not use: the subquotients of a strict calculus (DimensionModulesAndDefinableSubspacesPartII Layer 12), of which the lattices between B_n and B_0 form one, of length n; and the division of the dimension of a complete metric lattice by a positive integer, with its action on real filtrations, which no roadmap states.
- The lattice system of a convex log volume is stated in LogVolumesOfLabelledMatricesAndTheirModelsPartII. The adelic model, with one lattice system at a place for each prime and an equivariant integral structure over a ring of integers, is outside this roadmap, and no roadmap states it.

Roadmaps and libraries that use nearby words own other objects:

- LatticeSystemsWithRealScalingAndPlaces: its lattice systems (§3.1) carry a real flow and an ambient module; its places (Layer 12) are places of a continuous rank lattice, its reduction (Layer 9) is the special fibre of a closed system, and its rays (§12.1) are constant-speed rays in a Hadamard space. Its lattice systems at integer times are lattice systems at a place (1.1, Checks).
- RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices, §4.0b, treats the index of two lattices of one vector space over a discrete valuation ring; the index it defines is the one Tau Ceti states as `Submodule.lengthIndex`, from which 1.2 takes its log volume.
- ReductiveGroupsPartII, RG2.2.4, treats periodic lattice chains of one vector space over a local field as points of the building of GL(V); it has no calculus in all arities.
- EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems use "truncated index" for divisibility indices of Kolyvagin classes, another object.
- ArithmeticGaussianGeometriesPartII calls the saturated realisation of a Gaussian model in a closed system at each prime its integral structure, and ArakelovDegreesOnArithmeticGaussianGeometriesPartII, §3.3, defines a change of integral structure as a choice of points n_ℓ of index 0 in its spaces X_ℓ. Both concern the closed systems T_ℓ of an arithmetic Gaussian geometry, not integral structures in the sense of 5.1. ArithmeticGaussianGeometriesPartII, Layer 3, owns the image defect ldef_r(t, S) = rel_T(r(tS), t·r(S)) of a saturated realisation in a closed system; it plays there the part that the index of 5.2 plays here, on another carrier.

## Exact supplier contracts

### From Mathlib

- `Algebra/Module/Lattice/Full.lean`: `Submodule.IsFullLattice`, `Submodule.IsFullLattice.of_le_of_fg`, the instances `Submodule.IsFullLattice.smul`, `Submodule.IsFullLattice.sup` and `Submodule.IsFullLattice.inf`; used in 1.2, 6.1 and 6.3.
- `LinearAlgebra/Isomorphisms.lean` and the quotient API: `LinearMap.quotKerEquivRange`, used in 1.2.
- `RingTheory/OrderOfVanishing/Noetherian.lean`: `Ring.ordFrac_irreducible`, the normalised valuation of a uniformiser, used in 1.2 and 6.5.
- `RingTheory/DiscreteValuationRing/Basic.lean`: `IsDiscreteValuationRing`; `RingTheory/AdicCompletion/Basic.lean`: `IsAdicComplete`; used in 1.2, 6.2 and 6.3.
- `RingTheory/Filtration.lean`: `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, Krull's intersection theorem for finitely generated modules over a Noetherian local ring, used in 6.1.
- `LinearAlgebra/FreeModule/PID.lean`: `Module.free_of_finite_type_torsion_free`, used in 6.1.
- `RingTheory/IsTensorProduct.lean`: `IsBaseChange`; `RingTheory/Flat/Basic.lean`: `Module.Flat`; `RingTheory/Flat/TorsionFree.lean`: `IsDedekindDomain.flat_iff_torsion_eq_bot`, a module over a Dedekind domain is flat exactly when it is torsion-free; used in 6.3.
- `Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromRows`; `Matrix.map`; used throughout.
- `RingTheory/Noetherian/Basic.lean`: `Submodule.FG.of_le`, a submodule of a finitely generated module over a Noetherian ring is finitely generated, used for the relative preimage in 1.2.
- `LinearAlgebra/Pi.lean`: `LinearMap.compLeft`, a linear map applied coordinatewise, used for V^ι → V̂^ι in 6.4; `RingTheory/TensorProduct/IsBaseChangePi.lean`: `IsBaseChange.finitePow`, that this coordinatewise map of a base change is a base change for a finite arity, used in 6.3; `LinearAlgebra/StdBasis.lean`: `Pi.basisFun`, the standard basis, whose R-span is R^d in 6.5.
- `Topology/Constructions.lean`: `tendsto_pi_nhds`, `continuous_pi`; `Topology/Separation/Hausdorff.lean`: `tendsto_nhds_unique`; `Topology/Neighborhoods.lean`: `IsClosed.mem_of_tendsto`; used in Layer 3.
- `Order/Filter/AtTopBot/Prod.lean`: `Filter.tendsto_atTop_diagonal`; `Analysis/Asymptotics/SpecificAsymptotics.lean`: `Filter.Tendsto.cesaro`; used in 3.4.
- `Topology/Order/MonotoneConvergence.lean`: `tendsto_atTop_iSup`, used in 5.2; `ENNReal`, for the index.
- `Algebra/Order/Archimedean/Real/Basic.lean`: `Real.iSup_of_not_bddAbove`, named in a Check of 5.2 as the junk value that the index avoids.

### From Tau Ceti

- `TauCeti/Algebra/Module/Lattice/LengthIndex.lean`: `Submodule.lengthIndex`, `Submodule.neg_lengthIndex`, `Submodule.lengthIndex_of_le`, `Submodule.lengthIndex_add_lengthIndex`, `Submodule.lengthIndex_mono_left`, `Submodule.lengthIndex_map`, `Submodule.lengthIndex_smul_right_self` and `Submodule.lengthIndex_map_right_self_eq_log_ordFrac_det`, for full lattices over a Noetherian domain of dimension at most one; used in 1.2, 1.4, 6.1 and 6.5.
- `TauCeti/Algebra/Module/Lattice.lean`: `Submodule.IsLattice.exists_ne_zero_forall_smul_mem` and `Submodule.IsFullLattice.exists_maximalIdeal_pow_smul_le`; used in 1.2 and 6.5. The instances `Submodule.IsFullLattice.pi`, that o^ι is a full lattice, and `Module.Basis.isFullLattice_span_range`, that R^d is a full lattice of F^d; used in 1.2 and 6.5.
- `TauCeti/Algebra/Module/Lattice/Completion.lean`: `Submodule.IsFullLattice.comap_span_image_completion`, `Submodule.IsFullLattice.span_image_comap_completion`, `Submodule.IsFullLattice.isFullLattice_comap_completion`; `TauCeti/Algebra/Module/Lattice/BaseChange.lean`: `IsBaseChange.isFullLattice_span_image`; `TauCeti/Algebra/Module/Lattice/IndexBaseChange.lean`: `Submodule.lengthIndex_baseChange`; used in 6.3. They assume a field K with a valuative relation whose valuation ring is a discrete valuation ring, with its valuation topology.
- `TauCeti/Topology/Algebra/ValuativeRel/Completion.lean`: `UniformSpace.Completion.isDiscreteValuationRing_integer`, `UniformSpace.Completion.isAdicComplete_maximalIdeal_integer`, `UniformSpace.Completion.irreducible_algebraMap_integer_iff`, `UniformSpace.Completion.map_maximalIdeal_integer`; used in 6.3.

### From TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

- §1.1: submodule calculi, (P0)–(P6) and the rules (a)–(d), used throughout.
- §1.2: the distance d, continuity of the two operations and of val, completeness in every arity, used in 1.1, 2.1, 3.3, 3.4 and 4.1.
- §1.3: the existence of products in every submodule calculus, which with §3.2 gives the powers of (A5) and the balls, used in 1.1.
- §2.1: strict calculi, used in 1.1, 1.2, 2.2, 3.3, 4.1 and 6.2; its Check on the lattices of a lattice system, used in a Check of 1.1.
- §2.4: the representation by points, used for identities proved by points in 1.3 and 2.2; its Check on the zero ring, used in a Check of 1.1.
- §3.1: the modular lattice of subspaces, used in 2.1.
- §3.2: products, direct sums, boxes and powers, their uniqueness and monotonicity, and every matrix lies in hom(U^ι, U^κ), used in 1.1, 1.3, 2.2 and 5.3.
- §3.4: images, kernels and preimages with least and greatest subspaces, s(tA) = (st)A and A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p, used in 4.1, 5.1, 5.2 and 5.4.
- §4.1: val modular and strictly increasing on subspaces of one arity, rel, d a metric, completeness and real-valued lattices, used in 1.2, 1.3, 2.2, 3.1–3.3 and 4.1.
- §6.1: dimension modules and rank–nullity, used in 4.1, 5.1 and 5.2; its Check that the normalised field calculi of the Conventions there are dimension modules, used in 6.5.
- §§7.1–7.4: lax maps and their criterion, reductions along a ring map, exact maps with the monoid they form and equivariance, and the equal-mass clauses, used in 1.1, 1.4, 2.1, 4.1, 4.3, 5.1, 6.1, 6.4 and 6.5.
- The companion Lean file restates the definitions of the action of matrices, submodule calculi, the distance, completeness, strict calculi, least and greatest subspaces, dimension modules and boxes with the bodies of the companion Lean file of DimensionModulesAndDefinableSubspaces, and states exact maps by the two conditions of §7.3.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- §1.2: a lattice with a metric satisfying the sorting inequality is complete when its monotone Cauchy sequences converge, used in 4.1.
- §2.2: parts (a), (e) and (g): the rank pseudometric, the sorting inequality of exponent 1 and convergence of comparable families, used in 4.1.
- §4.2: part (a): increasing nets with val bounded above converge to their least upper bound in a metric lattice with complete metric, and dually, used in 3.2.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- §§3.1, 3.2 and 3.3: lattice systems, the log index and its formulas, products and powers, used in the last Check of 1.1 only.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §1.1: real-valued lattices, used in the last Check of 1.1 only.

## References

- [LSABC26] L. Sernau (repository owner), with Claude; proof credited to L. Alpöge et al., with Claude. *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, a rewriting of the Lean proofs of the release of Alpöge et al., GitHub repository lsernau/abc-lean, commit 6b1a33c, 2026; machine-written and unrefereed. Files src/New/Foundations/Place/Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean; Place/Reduction.lean and Place/Pairing.lean are named in the scope. Locators only.
