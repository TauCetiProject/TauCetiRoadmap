# Roadmap: dimension modules and definable subspaces

**Summary.** This roadmap develops a linear algebra of subspaces that starts without elements. A *submodule calculus* over a commutative ring R has, for every finite arity ι, a type of objects of arity ι; for objects A of arity ι and B of arity κ, an R-submodule hom(A, B) of the κ × ι matrices, read as the matrices that map A into B; two operations, the relative image tA + B and the relative preimage A ∩ t⁻¹B, fixed by universal properties; and a monotone real value val with val(tA + B) + val(A ∩ t⁻¹B) = val A + val B. The subspaces of the powers of a vector space with their dimension are the model; the lattices over a discrete valuation ring with their log volume are another, with no zero subspace. A calculus is *strict* when an object contained in another of no smaller value equals it. A *dimension module* is a strict calculus with least and greatest subspaces, complete for the distance 2·val(A + A′) − val A − val A′, with dim ⊥ = 0 and dim ⊤ = #ι in every arity.

The headline theorems:

- *Representation.* For every strict calculus over R there are an R-module W and injective maps A ↦ points(A) from the objects of each arity ι to the submodules of W^ι, such that t ∈ hom(A, B) exactly when t maps points(A) into points(B), points(tA + B) = t·points(A) + points(B) and points(A ∩ t⁻¹B) = points(A) ∩ t⁻¹points(B).
- *Codimension count.* In a strict calculus, with rel(A, B) = val A − val(A ⊓ B), let X and Y be subspaces of arity ι and ≺ a well-founded relation on a finite set s. If, for x ∈ X, t_k x ∈ B_k for all k ≺ j forces t_j x ∈ C_j, and every x ∈ X with t_j x ∈ B_j for all j lies in Y, then rel(X, Y) ≤ Σ_j rel(C_j, B_j).
- *Dimension modules.* The points of a dimension module over R form a finite-mass system of mass one of ContinuousRankLatticesAndFiltrations, whose rank is the dimension. Conversely, a finite-mass system of positive mass m, with the value rank/m, is a dimension module, and every finite-mass system is, by a rank-preserving isomorphism, the system of points of the strict calculus it defines with the value rank. So the dimension modules are exactly the finite-mass systems of mass one, up to this isomorphism.
- *Clearing denominators.* Let R be a localisation of O at a submonoid, N a strict calculus over R with least and greatest subspaces, and (U_a) subspaces of arity one of N among which are ⊥, ⊤ and every member of a set 𝒰. Every subspace that the two operations build from 𝒰, ⊥ and ⊤ is p((∏_v U_(λ(v))) ∩ ker k) for a labelling λ and matrices k, p over O with [k; p] surjective.

ContinuousRankLatticesAndFiltrations supplies submodule systems, measured and finite-mass systems and continuous rank lattices; through the bridge below its theorems apply to dimension modules, and its rank-preserving and lax morphisms are the exact maps and reductions here. ContinuousRankLatticesAndFiltrationsPartIII supplies relative ranks, the rank metric and completeness for positive valuations on lattices, which apply to the subspace lattices of every strict calculus. RealisationOfMatrixRankFunctionals supplies the normal forms of lattice words, which are labelled formulas over a single ring. The lattices of a lattice system of LatticeSystemsWithRealScalingAndPlaces form a strict calculus without least or greatest subspaces of arity one.

## How to read the build

- Layer 1: submodule calculi, their preorder and pseudometric, the contraction of the two operations, and products.
- Layer 2: strict calculi, covers, chains of covers, compatible families, the module of points and the representation theorem.
- Layer 3: subspaces, their lattice and products, the rules of calculation, and least and greatest subspaces with images, kernels and preimages.
- Layer 4: relative values, the metric lattice of subspaces, codimension counts, and the mass and dimension formulas.
- Layer 5: strict calculi with least and greatest subspaces as measured submodule systems, and back.
- Layer 6: dimension modules and their identification with finite-mass systems of mass one.
- Layer 7: lax maps, reductions and exact maps along a ring map.
- Layer 8: labelled formulas, their values, definable subspaces and clearing denominators.

## Conventions

- **Rings and arities.** R, O and S are commutative rings. An arity is a finite type of the lowest universe (ι, κ, μ, ν and primes), possibly empty; #ι is its number of elements, and "arity one" is a fixed one-element type. The objects of each arity form a type of a fixed universe. Chains (2.2) range over all arities, objects and matrices over R, so the module of points lies in the largest of the universe of R, the universe of the objects and the universe above the arities. ContinuousRankLatticesAndFiltrations indexes its systems by the same arities and allows the module in any universe, so the bridge of Layer 5 needs no change of universe.
- **Matrices.** A κ × ι matrix t has rows indexed by κ and columns by ι. It acts on W^ι, for an R-module W, by (tx)_k = Σ_i t_ki·x_i, the action of the Conventions of ContinuousRankLatticesAndFiltrations (Lean: `matrixAct`, restated from there with its body); for W = R this is Mathlib `Matrix.mulVec`, and for square matrices the scoped instance `Matrix.Module.matrixModule`. For submodules, tA is the image and t⁻¹B the preimage. 1 is the identity matrix, 0 the zero matrix, and a matrix with an empty index type is zero.
  - [k; p] stacks k on p (`Matrix.fromRows`), (s | s′) places the columns of s′ after those of s (`Matrix.fromCols`), and diag(k, k′) is block-diagonal (`Matrix.fromBlocks` with zero off-diagonal blocks).
  - For a ring map σ : O → S, σ(t) applies σ to the entries (`Matrix.map`). A matrix over O acts over an O-algebra R through `algebraMap`.
  - A matrix t over R is surjective if x ↦ tx maps R^ι onto R^κ. Equivalently ts = 1 for some s (Mathlib `Matrix.mulVec_surjective_iff_exists_right_inverse`).
- **Blocks.** A splitting of an arity ι into blocks is a finite set J, arities μ_j for j ∈ J, and a bijection e from the disjoint union of the μ_j onto ι. The inclusion of block j is the ι × μ_j matrix i_j with entry 1 at (e(j, m), m) and 0 elsewhere. The projection to block j is its transpose p_j, which sends x to x∘e(j, ·). So p_k·i_j is 1 if k = j and 0 otherwise. Two blocks give direct sums, blocks of one element boxes, and boxes with equal sides powers.
- **Calculus notation.** For objects A, A′ of one arity: A ≤ A′ when 1 ∈ hom(A, A′), A + A′ = 1A + A′, and d(A, A′) = 2·val(A + A′) − val A − val A′. The symbols tA + B and A ∩ t⁻¹B name the two operations; nothing is a set until Layer 2.
- **Subspace notation.** For subspaces of one arity of a strict calculus, rel(A, B) = val A − val(A ⊓ B), the relative rank of ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartIII read with val (Lean: `CalculusData.relValue`, with A ⊓ B = A ∩ 1⁻¹B). When least and greatest subspaces exist, val₀ A = val A − val ⊥_ι is the value relative to the least subspace, and the mass is m = val ⊤ − val ⊥ in arity one.
- **Witness for the two operations.** In the field calculus of K below (n = 1), in every characteristic, take ι = {1, 2}, κ = {1}, A = K·(1, 1) and B = 0. For t = (1 −1), tA + B = 0 and A ∩ t⁻¹B = A; for t = (1 0), tA + B = K and A ∩ t⁻¹B = 0. The modular law reads 0 + 1 = 1 + 0 and 1 + 0 = 1 + 0.
- **Test calculi.** The Checks use six calculi.
  - The *trivial calculus*: one object in every arity, hom(A, B) all matrices, the operations forced, and val = 0. It exists over every R, the zero ring included.
  - The *two-object calculus*: two objects a and b in every arity, hom(A, B) all matrices, every relative image and relative preimage equal to a, and val = 0.
  - The *field calculus of K^n*, for a field K and n ≥ 1: the K-subspaces of (K^n)^ι, matrices over K acting on the index ι, hom(A, B) = {t : tA ⊆ B}, the operations tA + B and {x ∈ A : tx ∈ B}, and val = dim_K. With val = dim_K / n it is *normalised*.
  - The *ℤ/4 calculus* over ℤ: the subgroups of (ℤ/4)^ι with the same hom and operations, and val half the length, so val(2·(ℤ/4)) = 1/2.
  - The *lattice calculus* of a discrete valuation ring O with uniformiser π and fraction field K: the O-lattices of K^ι (finitely generated O-submodules spanning K^ι), matrices over O, the same hom and operations, and val A = length(A/(A ∩ O^ι)) − length(O^ι/(A ∩ O^ι)), so val(π^a·O) = −a.
  - The *dyadic calculus* of a field K: the direct limit of the normalised field calculi of K^(2^N) along A ↦ A × A, the map that doubles W = K^(2^N) to K^(2^(N+1)).
- **Values.** val, rel and d are real. The relative sizes of ContinuousRankLatticesAndFiltrations take values in [0, ∞].
- **Routes.** Every route below is complete from Mathlib, the cited sections of ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartIII, and earlier sections.
- **Sources.** LSABC26 locates the statements, by file under its folder src/ at commit 6b1a33c and by declaration, with RM = New/Foundations/RankModule. Its structure names are not used. Its premodules are submodule calculi here, its valued modules strict calculi, its rank modules dimension modules, its positive primitive formulas labelled formulas, its maps of valued modules exact maps, and its carrier the module of points. Its reductions are "reductions along σ", since a bare "reduction" names another object in LatticeSystemsWithRealScalingAndPlaces. With full names, no declaration name of the companion Lean file is a declaration name of LSABC26; two field names of `LabelledFormula`, those of its type of variables and of the finiteness of that type, are also field names of the formula structure of LSABC26. Li21 is a classical comparison. The statements here are self-contained.
- **Formal statements.** The companion Lean file states the headline theorems, and each of its declarations is named at its section below.
  - The data of a calculus (`CalculusData`: the objects, hom, the two operations and val) and its axioms (`CalculusData.IsSubmoduleCalculus`) are separate, so that the calculus of a submodule system (5.3) is a definition, `systemCalculus`, whose axioms are a theorem. hom(A, B) is a set of matrices, which the axioms make a submodule. Objects are indexed by every type, and the axioms speak of finite arities only, as the submodule systems of ContinuousRankLatticesAndFiltrations do. Arity one is the one-element type.
  - The module of points (2.3) is a construction, not a definition of the Lean file. The representation theorem is stated in existence form, a module and maps with the properties (b)–(e) of 2.4 (`CalculusData.IsRepresentation`); 6.2(a) in the same form; and the codimension count for the points of every representation, as 4.3 allows.
  - The codimension count is stated with a well-founded relation.
  - Parts (a) and (b) of the bridge 6.2 are stated against the finite-mass systems of ContinuousRankLatticesAndFiltrations, whose definitions `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem` are restated with identical bodies. Part (c) speaks of the module of points itself and is not stated.
  - Clearing denominators is stated over a localisation.
  - The other sections are the rules and API on which these theorems rest; the README alone states them, with their Checks.

## Layer 1: Submodule calculi

### 1.1 Submodule calculi and their preorder

A submodule calculus C over R consists of:

- for every arity ι, a type Obj(ι) of objects of arity ι;
- for A ∈ Obj(ι) and B ∈ Obj(κ), an R-submodule hom(A, B) of the κ × ι matrices over R;
- for A ∈ Obj(ι), a κ × ι matrix t and B ∈ Obj(κ), an object tA + B ∈ Obj(κ), the relative image, and an object A ∩ t⁻¹B ∈ Obj(ι), the relative preimage;
- a real number val A for every object A, its value.

The axioms hold for all arities, objects and matrices of matching sizes:

- (P0) every Obj(ι) is nonempty;
- (P1) 1 ∈ hom(A, A);
- (P2) s ∈ hom(B, D) and t ∈ hom(A, B) imply st ∈ hom(A, D);
- (P3) for every object Y of an arity μ and every μ × κ matrix s: s ∈ hom(tA + B, Y) if and only if st ∈ hom(A, Y) and s ∈ hom(B, Y);
- (P4) for every object X of an arity μ and every ι × μ matrix s: s ∈ hom(X, A ∩ t⁻¹B) if and only if s ∈ hom(X, A) and ts ∈ hom(X, B);
- (P5) 1 ∈ hom(A, A′) implies val A ≤ val A′;
- (P6) val(tA + B) + val(A ∩ t⁻¹B) = val A + val B.

Lean: `CalculusData` for the data and `CalculusData.IsSubmoduleCalculus` for the axioms, with hom(A, B) a set of matrices that the axioms make a submodule.

Prove the first rules of calculation:

- (a) ≤ is a preorder on each Obj(ι). Moreover t ∈ hom(A, tA + B), B ≤ tA + B, A ∩ t⁻¹B ≤ A and t ∈ hom(A ∩ t⁻¹B, B).
- (b) Both operations are monotone: A ≤ A′ and B ≤ B′ give tA + B ≤ tA′ + B′ and A ∩ t⁻¹B ≤ A′ ∩ t⁻¹B′. If A ≤ D and A′ ≤ D, then val(A + A′) ≤ val D.
- (c) hom(A, B) ⊆ hom(A′, B′) when A′ ≤ A and B ≤ B′. tA + B ≤ B′ if and only if t ∈ hom(A, B′) and B ≤ B′. A′ ≤ A ∩ t⁻¹B if and only if A′ ≤ A and t ∈ hom(A′, B).
- (d) (P3) determines tA + B, and (P4) determines A ∩ t⁻¹B, up to equivalence (each below the other). In particular, if t − t′ ∈ hom(A, B), then tA + B and t′A + B are equivalent, and so are A ∩ t⁻¹B and A ∩ t′⁻¹B. For a unit c of R the same holds for t and ct.

Route:

- (a) (P1) and (P2) give the preorder. (P3) with s = 1 and Y = tA + B, which (P1) allows, gives the first two claims; (P4) with s = 1 and X = A ∩ t⁻¹B the next two.
- (b) t = t·1 maps A into tA′ + B′ by (P2), and B ≤ tA′ + B′, so tA + B ≤ tA′ + B′ by (P3) with s = 1; preimages likewise by (P4). The value bound is (P3) with t = s = 1, then (P5).
- (c) (P2) twice for the first claim, then (P3) and (P4) with s = 1.
- (d) Two objects with the universal property of (P3) for the same A, t and B each lie below the other: take s = 1 and Y the other object. Dually for (P4). If t − t′ ∈ hom(A, B), then by (c) t − t′ ∈ hom(A, t′A + B), and t′ ∈ hom(A, t′A + B), so t ∈ hom(A, t′A + B) as hom is a submodule; so tA + B ≤ t′A + B, and symmetrically. For preimages, an object X ≤ A has t − t′ ∈ hom(X, B) by (c), so t ∈ hom(X, B) exactly when t′ ∈ hom(X, B). For the unit c, ct ∈ hom(X, Y) exactly when t ∈ hom(X, Y).

*Needs:* Mathlib `Submodule`, `Matrix`.

**Checks.**

- The trivial calculus satisfies (P0)–(P6) over every R, the zero ring included.
- *The model.* The field calculus of K^n satisfies (P0)–(P6). (P6) is the isomorphism A/(A ∩ t⁻¹B) ≅ (tA + B)/B, x ↦ tx. In characteristic 2, with A = K·(1, 1), t = (1 1) and B = 0, tA + B = 0 and A ∩ t⁻¹B = A, and (P6) reads 0 + 1 = 1 + 0.
- *Values of both signs.* The lattice calculus satisfies (P0)–(P6), by the same isomorphism read through lengths; val(π⁻¹·O) = 1 and val(π·O) = −1. For A = π⁻¹·O, t = (π) and B = π·O in arity one, tA + B = O and A ∩ t⁻¹B = O, and (P6) reads 0 + 0 = 1 + (−1).
- *A monotone value that is not modular.* In the field calculus of K, val = dim² satisfies (P5) but not (P6): for A = K², t = (1 0) and B = 0, the left side is 1 + 1 and the right side 4 + 0.
- *(P3) pins down the relative image.* Replacing tA + B by B in the field calculus of K breaks (P3) at A = K, t = (1), B = 0, s = 1 and Y = 0: s ∈ hom(0, 0) holds, while st ∈ hom(K, 0) fails.
- *(P5) forbids too many matrices.* If hom(A, B) is all matrices, (P5) makes val constant on each arity, as in the two-object calculus, which satisfies (P0)–(P6).

(LSABC26, RM/Premodule.lean: the structure of premodules and the theorems mem_mapSup_self, mem_infComap_self, mapSup_mono, infComap_mono and val_mapSup_le. Part (d) is this roadmap's; its strict form is RM/Operations.lean, mapSup_eq_of_sub_mem_hom, infComap_eq_of_sub_mem_hom, mapSup_smul_of_isUnit and infComap_smul_of_isUnit.)

### 1.2 The pseudometric and the contraction of the operations

Prove, for objects of a submodule calculus:

- (a) d is a pseudometric on each Obj(ι), d(A, A′) = val(A + A′) − val(A ∩ 1⁻¹A′), and abs(val A − val A′) ≤ d(A, A′). Equivalent objects are at distance 0.
- (b) *Contraction.* For objects A, A′ of arity ι, B, B′ of arity κ and every κ × ι matrix t: d(tA + B, tA′ + B′) + d(A ∩ t⁻¹B, A′ ∩ t⁻¹B′) ≤ d(A, A′) + d(B, B′).
- (c) Hence (A, B) ↦ tA + B and (A, B) ↦ A ∩ t⁻¹B are uniformly continuous on Obj(ι) × Obj(κ), and val is 1-Lipschitz.

A calculus is *complete in arity ι* if Obj(ι) is complete for d, and *complete* if it is complete in every arity. Lean: `CalculusData.objDist` for d, and `CalculusData.IsComplete` for completeness, stated as the convergence for d of every Cauchy sequence for d.

Route:

- (a) A ≤ A + A ≤ A by 1.1, so val(A + A) = val A by (P5) and d(A, A) = 0. A + A′ and A′ + A are equivalent by 1.1, so d is symmetric. For d(A, D) ≤ d(A, B) + d(B, D): by 1.1, B ≤ (A + B) ∩ 1⁻¹(B + D) and A + D ≤ (A + B) + (B + D). (P6) for A + B, 1 and B + D, with (P5), gives val(A + D) ≤ val(A + B) + val(B + D) − val B, which is the claim after doubling. The second formula is (P6) with t = 1. Finally d(A, A′) − (val A − val A′) = 2·(val(A + A′) − val A) ≥ 0, and symmetrically.
- (b) Put A⁺ = A + A′ and B⁺ = B + B′. By 1.1(b), (tA + B) + (tA′ + B′) ≤ tA⁺ + B⁺ and (A ∩ t⁻¹B) + (A′ ∩ t⁻¹B′) ≤ A⁺ ∩ t⁻¹B⁺. So by (P5) the left side is at most 2·(val(tA⁺ + B⁺) + val(A⁺ ∩ t⁻¹B⁺)) − (val(tA + B) + val(A ∩ t⁻¹B)) − (val(tA′ + B′) + val(A′ ∩ t⁻¹B′)), and (P6), three times, makes this the right side.
- (c) A map f of two variables with d(f(a, b), f(a′, b′)) ≤ d(a, a′) + d(b, b′) is 1-Lipschitz in each variable, hence uniformly continuous by Mathlib `LipschitzWith.uncurry`. The bound on val is (a).

*Needs:* §1.1; Mathlib `PseudoMetricSpace`, `CompleteSpace`, `LipschitzWith.uncurry`, `LipschitzWith.uniformContinuous`.

**Checks.**

- In the field calculus of K, two distinct lines of K² are at distance 2·2 − 1 − 1 = 2, and a line is at distance 1 from 0 and from K².
- In the lattice calculus, d(π^a·O, π^b·O) = 2·(−min(a, b)) + a + b = abs(a − b). All distances are integers, so Cauchy sequences are eventually constant and the lattice calculus is complete.
- *A pseudometric only.* The field calculus of K with val = 0 in place of the dimension satisfies (P0)–(P6), and d vanishes between distinct objects.
- *Sharpness of (b).* In arity one of the field calculus of K, take t = 1, A = K and A′ = B = B′ = 0: both sides equal 1. In K², take t = 1 and distinct lines A = B′ = ℓ₁ and A′ = B = ℓ₂: the left side is 0 + 0 and the right side 2 + 2.

(LSABC26, RM/Premodule.lean: the pseudometric, dist_def, dist_mapSup_add_dist_infComap_le, uniformContinuous_mapSup, uniformContinuous_infComap and uniformContinuous_val; Lib/ValuedLattice/Basic.lean, uniformContinuous_uncurry_of_dist_le; RM/Continuity.lean, continuous_mapSup and continuous_infComap.)

### 1.3 Products

For a splitting e of an arity ι into blocks μ_j (j ∈ J) and objects A_j of arity μ_j, prove that some object S of arity ι has i_j ∈ hom(A_j, S) and p_j ∈ hom(S, A_j) for every j.

Route: p_k·i_j is 1 or 0, so it lies in hom(A_j, A_k) by (P1), hom being a submodule. Start from any object of arity ι (P0) and add the A_j one block at a time, S ↦ i_j A_j + S; by (P3) and (P2) each inclusion maps A_j into the result. Then cut down one block at a time, S ↦ S ∩ p_j⁻¹A_j. By (P4) the inclusions still map in, as p_j·i_k ∈ hom(A_k, A_j), and p_j maps out.

*Needs:* §1.1.

**Checks.**

- In the field calculus of K^n, the only such S is ∏_j A_j, the x with x∘e(j, ·) ∈ A_j for every j.
- *Products need not be unique.* In the two-object calculus, both a and b serve as S for every family. Strictness (2.1) is what makes products unique (3.2); this Check looks ahead, and 1.3 itself uses neither section.

(LSABC26, RM/Premodule.lean, exists_pi.)

### Examples

The field calculi of K^n, the ℤ/4 calculus and the lattice calculus; the trivial and two-object calculi; the field calculus with val = 0, a calculus whose pseudometric is not a metric.

### Dependencies

1.2 and 1.3 use 1.1.

## Layer 2: Strict calculi and the module of points

### 2.1 Strict calculi and covers

A *strict calculus* is a submodule calculus in which 1 ∈ hom(A, A′) and val A′ ≤ val A imply A = A′, for objects of one arity. In a strict calculus, ≤ is a partial order on each Obj(ι). Lean: `CalculusData.IsStrict`.

A *cover* of an object X of arity μ is an object Y of some arity ν with a μ × ν matrix p such that, for every arity ι, every ι × μ matrix u and every object D of arity ι: up ∈ hom(Y, D) if and only if u ∈ hom(X, D). Prove:

- (a) In every calculus, for objects X of arity μ and A of arity ι, let S be an object of 1.3 for the blocks μ and ι, with projections p to X and a to A and inclusion j of A. Then (S, p) is a cover of X, a ∈ hom(S, A), j ∈ hom(A, S), a·j = 1 and p·j = 0.
- (b) *Sums split on a cover.* In a strict calculus, if s ∈ hom(X, tA + B) for a κ × μ matrix s and a κ × ι matrix t, then there are a cover (Y, p) of X and a ∈ hom(Y, A) with s·p − t·a ∈ hom(Y, B).

Route:

- (a) If up ∈ hom(S, D), then u = u·p·i ∈ hom(X, D) by (P2), where i is the inclusion of X; conversely p ∈ hom(S, X). The other claims are 1.3 and the block identities of the Conventions.
- (b) Take S, p, a and j of (a), put e = s·p − t·a and Y = S ∩ e⁻¹B. Then e ∈ hom(S, tA + B): s·p by the cover property, t·a by 1.1(a) and (P2). So eS + B ≤ tA + B by 1.1(c). Also e·j = −t, so A ∩ j⁻¹Y ≤ A ∩ t⁻¹B by (P4) and (P2). (P6) for (A, j, Y), (S, e, B) and (A, t, B), with (P5), gives val(jA + Y) ≥ val S. As jA + Y ≤ S by (P3), strictness gives jA + Y = S. So (Y, p) is a cover: u ∈ hom(X, D) if and only if up ∈ hom(S, D) = hom(jA + Y, D), if and only if up ∈ hom(Y, D), by (P3) and u·p·j = 0. Finally a ∈ hom(Y, A) and s·p − t·a = e ∈ hom(Y, B).

*Needs:* §§1.1 and 1.3.

**Checks.**

- *Strictness is a condition.* The two-object calculus is not strict: a ≤ b and val b ≤ val a, but a ≠ b. The field calculus of K^n, the ℤ/4 calculus and the lattice calculus are strict.
- *Covers in the model.* In the field calculus of K^n, (Y, p) is a cover of X exactly when pY = X. If pY = X, the cover property is clear. Conversely, u = 1 with D = X and with D = pY gives pY ⊆ X ⊆ pY.
- *Lattice systems.* For a lattice system of LatticeSystemsWithRealScalingAndPlaces §3.1, its lattices L(ι), with hom(A, B) = {t : tA ⊆ B}, the two operations of submodules and val = ind of LatticeSystemsWithRealScalingAndPlaces §3.2, form a strict calculus over R. The operations stay in L(ι) by axiom (L3) of LatticeSystemsWithRealScalingAndPlaces §3.1. (P6) is axiom (iv) of a measured system (ContinuousRankLatticesAndFiltrations §10.1), rewritten with the formula of LatticeSystemsWithRealScalingAndPlaces §3.2(a). Strictness is the strict increase of ind in LatticeSystemsWithRealScalingAndPlaces §3.2(b). As in the lattice calculus, arity one has no least or greatest subspace: by LatticeSystemsWithRealScalingAndPlaces §3.2(b), the shifts of the unit lattice o take every real value of ind.

(LSABC26, RM/Premodule.lean, the structure of valued modules; RM/Points.lean: Cover, exists_cover_directSum and exists_cover_sub_mem.)

### 2.2 Chains of covers and almost all chains

Let C be a submodule calculus. A *chain* σ is a finite sequence Y₀, (Y₁, p₁), …, (Y_n, p_n) with n ≥ 0, Y₀ any object and each (Y_m, p_m) a cover of Y_(m−1). Its last object Y_σ = Y_n has arity ν_σ. A chain τ *extends* σ if τ is σ followed by m ≥ 0 further covers. A set 𝒮 of chains contains *almost all chains* if every chain σ has an extension τ all of whose extensions lie in 𝒮. Prove:

- (a) Extension is a preorder on the chains, and the sets that contain almost all chains form a filter on the chains that does not contain the empty set.
- (b) *Almost-all induction.* Let P be a property of chains. Suppose that, for almost all σ, P passes from σ to every extension of σ by one cover and holds at some extension of σ by one cover. Then P holds for almost all chains.

Route:

- (a) Extension is the reflexive and transitive closure of extension by one cover. For two sets, extend a given σ beyond which the first holds, and from there beyond which the second holds. The filter contains no empty set because there are chains: a chain of length 0 on an object of arity one, which exists by (P0).
- (b) Extend a given σ to τ beyond which the hypothesis holds, then by one cover to a chain where P holds. From there P passes to every further extension, one cover at a time.

*Needs:* §§1.1 and 2.1; Mathlib `Filter`, `Filter.NeBot`.

**Checks.**

- *Agreement with Mathlib on directed sets.* On a nonempty directed preorder, the same definition gives Mathlib's filter of tails `Filter.atTop`.
- *Why not the filter of tails.* On two incomparable points, `Filter.atTop` is the meet of the principal filters of the two points, which contains the empty set. The definition here gives the filter whose only member is the whole set. Two chains that start from different objects have no common extension, so the chains are not directed, and the definition of (a) is the one that keeps the filter proper.

(LSABC26, RM/Points.lean: Filter.generic and its NeBot instance, ChainTo, Chain, the preorder on chains, and eventually_of_extend.)

### 2.3 Compatible families and the module of points

Let C be a submodule calculus. A *compatible family* w assigns to each chain σ a row w(σ) ∈ R^(ν_σ) such that, for almost all σ and every cover (Y, p) of Y_σ, the extension of σ by (Y, p) gets the row w(σ)·p.

- For a tuple x ∈ F^ι of compatible families, x(σ) is the ι × ν_σ matrix with rows x_i(σ).
- x *lies in* an object A of arity ι if x(σ) ∈ hom(Y_σ, A) for almost all σ.
- A family w is *null* if the one-entry tuple (w) lies in every object of arity one.
- The *module of points* is W = F/N, where F is the module of compatible families and N the submodule of null families.
- For an object A of arity ι, points(A) ⊆ W^ι is the image of the tuples that lie in A.

Prove:

- (a) The compatible families form an R-submodule F of the product over all chains σ of R^(ν_σ). For x ∈ F^ι and a κ × ι matrix t, (tx)(σ) = t·x(σ). The tuples that lie in A form a submodule of F^ι.
- (b) *Compatible choice.* Let Q(σ, ·) be a property of the ι × ν_σ matrices over R, for every chain σ. Suppose that, for almost all σ, every solution a at σ gives the solution a·p at the extension of σ by any cover (Y, p), and some extension of σ by one cover has a solution. Then some x ∈ F^ι has Q(σ, x(σ)) for almost all σ.
- (c) t ∈ hom(A, B) if and only if tx lies in B for every x ∈ F^ι that lies in A.
- (d) The null families form a submodule N, and every tuple of null families lies in every object. So whether x lies in A depends only on the class of x in W^ι, and points(A) is a submodule of W^ι whose preimage in F^ι is the set of tuples that lie in A.

Route:

- (b) Define a(σ) by recursion on the length of σ: a = 0 at chains of length 0. At the extension of σ by (Y, p), take a(σ)·p if a(σ) solves Q at σ, and otherwise a solution there if one exists (any matrix if none). A chain of positive length is the extension of exactly one chain by one cover, so this is a definition. Almost-all induction (2.2(b)) applies to the property that a(σ) solves Q at σ. Where the hypothesis holds at σ, it passes to every extension by one cover, which gets a(σ)·p, and it holds at the extension that has a solution, whether a(σ) solves Q at σ or not. So a(σ) solves Q for almost all σ. At these σ the extension by any cover (Y, p) gets a(σ)·p, so the rows of a are compatible families, and x is the tuple of these rows.
- (c) The direct implication is (P2) at each σ. For the converse, suppose t ∉ hom(A, B), and let Q(σ, a) say that a ∈ hom(Y_σ, A) and t·a ∉ hom(Y_σ, B). Q passes to covers by the cover property. On the cover of 2.1(a) for Y_σ and A, the projection a solves Q, since t·a ∈ hom(S, B) would give t = t·a·j ∈ hom(A, B). Compatible choice gives x lying in A with t·x(σ) ∉ hom(Y_σ, B) for almost all σ. So tx does not lie in B, as the filter contains no empty set.
- (d) For the i-th column e_i of the identity, an ι × 1 matrix, and any object U of arity one, a null family z_i gives a tuple (z_i) lying in U ∩ e_i⁻¹A, which e_i maps into A. So e_i(z_i) lies in A by (c), and z = Σ_i e_i(z_i) lies in A, the tuples lying in A forming a submodule.

*Needs:* §§1.1, 2.1 and 2.2; Mathlib `Submodule.mkQ`, `Submodule.mkQ_surjective`, `Filter.Eventually`.

**Checks.**

- In the trivial calculus every family is null, as hom(Y, U) holds all matrices, so W = 0. The same holds in the two-object calculus.

(LSABC26, RM/Points.lean: CompatibleRows, Chain.eval, Chain.eval_onTuples, exists_eventually_eval, tuplesInto, mem_hom_iff_mapsTo, Carrier, toCarrier, toCarrier_eq_zero_iff, points and comap_points.)

### 2.4 The representation theorem

Let M be a strict calculus over R with module of points W. For objects A of arity ι and B of arity κ and every κ × ι matrix t over R, prove:

- (a) x ∈ F^ι lies in A if and only if its class lies in points(A);
- (b) t ∈ hom(A, B) if and only if t·points(A) ⊆ points(B); in particular A ≤ A′ if and only if points(A) ⊆ points(A′);
- (c) points is injective on each Obj(ι);
- (d) points(A ∩ t⁻¹B) = points(A) ∩ t⁻¹points(B);
- (e) points(tA + B) = t·points(A) + points(B).

In existence form: there are an R-module W and, for every arity ι, an injective map from Obj(ι) to the submodules of W^ι with (b), (d) and (e). Such a module with such maps is a *representation* of M, and the module of points is one. Lean: `CalculusData.IsRepresentation` for a representation, and `CalculusData.IsStrict.exists_isRepresentation` for the theorem in existence form.

Route:

- (a) is 2.3(d), and (b) is 2.3(c) with (a).
- (c) By (b), equal points give 1 ∈ hom(A, A′) and 1 ∈ hom(A′, A), so A = A′ by (P5) and strictness.
- (d) is (P4) at each σ.
- (e) ⊇ holds by (b) and 1.1(a). For ⊆, let y represent a point of tA + B and apply compatible choice (2.3(b)) to Q(σ, a): a ∈ hom(Y_σ, A) and y(σ) − t·a ∈ hom(Y_σ, B). For almost all σ, Q passes to covers, as y(σ)·p is the matrix of y at the extension. And 2.1(b) solves Q on a cover, as y(σ) ∈ hom(Y_σ, tA + B).

*Needs:* §§1.1 and 2.1–2.3; Mathlib `Submodule.map`, `Submodule.comap`, `Submodule.mem_sup`.

**Checks.**

- In the trivial calculus, W = 0 and every object has the points 0.
- *Strictness is needed for (c).* In the two-object calculus, W = 0 and points(a) = points(b) = 0. Here (b), (d) and (e) hold and (c) fails.
- *The module is not unique.* The field calculus of K is also represented by W = K with points(A) = A.
- *The zero ring.* Over the zero ring every module is 0, so by (c) a strict calculus over the zero ring has exactly one object in each arity.

(LSABC26, RM/Points.lean: points_injective, Sub.toCarrier_comp_mem, Sub.mem_hom, Sub.mem_infComap and Sub.mem_mapSup.) The construction imitates the Freyd–Mitchell embedding, which it does not use: a strict calculus is not given as an abelian category.

### Examples

Covers in the field calculi; the lattice systems of LatticeSystemsWithRealScalingAndPlaces as strict calculi; the filter of almost all chains against the filter of tails; the trivial and two-object calculi, whose modules of points are 0.

### Dependencies

2.1 uses 1.1 and 1.3. 2.2 uses 1.1 and 2.1. 2.3 uses 1.1, 2.1 and 2.2. 2.4 uses 1.1 and 2.1–2.3. The third Check of 2.1 also uses LatticeSystemsWithRealScalingAndPlaces §§3.1 and 3.2 and ContinuousRankLatticesAndFiltrations §10.1.

## Layer 3: Subspaces and the rules of calculation

Throughout, M is a strict calculus over R with module of points W. A *subspace* of arity ι is an object of arity ι read as its points; x ∈ A means x ∈ points(A).

### 3.1 The lattice of subspaces

Prove:

- (a) The subspaces of arity ι, ordered by inclusion of points, form a lattice. A ≤ A′ if and only if 1 ∈ hom(A, A′). A ⊔ A′ = A + A′ has as points the sum, and A ⊓ A′ = A ∩ 1⁻¹A′ the intersection, of the points of A and A′. Through points it is a sublattice of the submodules of W^ι, hence modular.
- (b) In the empty arity there is exactly one subspace.
- (c) A subspace U of arity one is read as the submodule {w ∈ W : (w) ∈ U} of W. This reading is injective and keeps order, ⊔ and ⊓.

Route: by 2.4(b) for the order, and 2.4(d) and (e) with t = 1 for ⊓ and ⊔. Modularity comes from Mathlib's `IsModularLattice` instance on submodules. W^∅ has one element.

*Needs:* §2.4; Mathlib `Submodule.mem_sup`, `IsModularLattice`.

**Checks.**

- In the field calculus of K^n every K-subspace of (K^n)^ι is a subspace. For n = 1 and K = 𝔽₂ there are five in arity two.
- In the lattice calculus the subspaces of arity one are the π^a·O, a chain with neither least nor greatest member.

(LSABC26, RM/Defs.lean: the Lattice instance and toSubmodule; RM/Operations.lean: from ext to toSubmodule_inf, and the instance for empty arities.)

### 3.2 Products of subspaces

For a splitting e of ι into blocks μ_j and subspaces A_j of arity μ_j, prove:

- (a) The object of 1.3 is unique: the product ∏_j A_j, whose points are the x with x∘e(j, ·) ∈ A_j for every j.
- (b) t ∈ hom(∏_j A_j, B) if and only if t·i_j ∈ hom(A_j, B) for every j. P = ∏_j A_j if and only if i_j ∈ hom(A_j, P) and p_j ∈ hom(P, A_j) for every j.
- (c) Cases: the direct sum A ⊕ B of arity ι ⊔ κ (two blocks); the box ∏_i U_i of subspaces U_i of arity one (blocks of one element); the power U^ι.
- (d) Products are monotone in each factor, and ∏_j A_j ⊓ ∏_j A′_j = ∏_j (A_j ⊓ A′_j). A box over ι ⊔ κ is the direct sum of the boxes over ι and κ. Every κ × ι matrix lies in hom(U^ι, U^κ).

Lean: `CalculusData.IsBox`, the criterion of (b) for a box of subspaces of arity one.

Route: let S be as in 1.3. Then p_j maps the points of S into A_j, and each x is Σ_j i_j(x∘e(j, ·)), which the i_j map into S (2.4(b)). This gives the points, hence uniqueness by 2.4(c). For the hom criterion, t·x = Σ_j (t·i_j)(x∘e(j, ·)) for x ∈ ∏_j A_j; conversely t·i_j ∈ hom(A_j, B) by (P2). The rest by points; for powers, (tx)_k = Σ_i t_ki·x_i lies in U when all x_i do.

*Needs:* §§1.1, 1.3, 2.4 and 3.1.

**Checks.**

- *Not every subspace is a box.* Of the five subspaces of 𝔽₂² in the field calculus of 𝔽₂, four are boxes; the diagonal is not.
- In the lattice calculus, π·O × O is a box, while {(x, y) ∈ O² : x ≡ y mod π} is not: it contains (1, 1) but not (1, 0).

(LSABC26, RM/Defs.lean: pi, directSum, box and pow; RM/Operations.lean: mem_pi, mem_directSum and mem_box; RM/Products.lean: pi_mono, pi_inf_pi, mem_pi_hom, eq_pi_iff, box_mono, box_sum, box_unit, mem_box_hom and mem_pow_hom_pow.)

### 3.3 Rules of calculation

Prove, for subspaces A, A′ of arity ι, B, B′ of arity κ and κ × ι matrices t, t′:

- (a) tA + B ≤ B′ if and only if t ∈ hom(A, B′) and B ≤ B′. A′ ≤ A ∩ t⁻¹B if and only if A′ ≤ A and t ∈ hom(A′, B).
- (b) If t ∈ hom(A, B), then A ∩ t⁻¹B = A and tA + B = B. In particular A ∩ 0⁻¹B = A and 0A + B = B.
- (c) If t − t′ ∈ hom(A, B), then tA + B = t′A + B and A ∩ t⁻¹B = A ∩ t′⁻¹B. For a unit c of R, (ct)A + B = tA + B and A ∩ (ct)⁻¹B = A ∩ t⁻¹B.

Route: 1.1(c) and (d), with antisymmetry of ≤ in a strict calculus.

*Needs:* §§1.1 and 3.1.

**Checks.**

- *The unit is needed in (c).* In the ℤ/4 calculus, with A = ℤ/4 and B = 0 in arity one, 1A + B = ℤ/4 while 2A + B = 2·(ℤ/4).

(LSABC26, RM/Operations.lean: one_mem_hom_iff_le, hom_mono, mapSup_le_iff, le_infComap_iff, mem_hom_mapSup, right_le_mapSup, infComap_le_left, mem_hom_infComap, infComap_eq_left, mapSup_eq_of_sub_mem_hom, mapSup_smul_of_isUnit, infComap_smul_of_isUnit, infComap_eq_of_sub_mem_hom, mapSup_one, infComap_one and infComap_zero.)

### 3.4 Least and greatest subspaces: images, kernels and preimages

Prove:

- (a) If arity one has a least subspace ⊥₁, then points(⊥₁) = 0, and in every arity ι the box ⊥_ι = ∏_i ⊥₁ is the least subspace, with points 0. If arity one has a greatest subspace ⊤₁, then points(⊤₁) = W, and ⊤_ι = ∏_i ⊤₁ is the greatest subspace, with points W^ι.
- (b) With ⊥, put tA = tA + ⊥ (the image) and A ∩ ker t = A ∩ t⁻¹⊥ (the kernel); their points are {tx : x ∈ A} and {x ∈ A : tx = 0}. With ⊤, put t⁻¹B = ⊤ ∩ t⁻¹B (the preimage), whose points are {x : tx ∈ B}.
- (c) With ⊥: tA + B = tA ⊔ B; tA ≤ B if and only if t ∈ hom(A, B); s(tA) = (st)A; tA ∩ s⁻¹C = t(A ∩ (st)⁻¹C); 1A = A and 0A = ⊥; A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p; finite joins have the sum of the points as points, the empty join being ⊥; ∏_j ⊥ = ⊥.
- (d) With ⊥ and ⊤: tA ≤ B if and only if A ≤ t⁻¹B, a Galois connection (Mathlib `GaloisConnection`); t⁻¹(B ⊓ B′) = t⁻¹B ⊓ t⁻¹B′, t⁻¹⊤ = ⊤ and 1⁻¹B = B; if ts = 1 for some matrix s, then t⊤ = ⊤; finite meets have the intersection of the points as points, the empty meet being ⊤; ∏_j ⊤ = ⊤.

Lean: `CalculusData.IsLeastObject` and `CalculusData.IsGreatestObject`, for least and greatest subspaces.

Route:

- (a) ⊥₁ lies below every subspace of arity one, so a point of ⊥₁ is the class of a family that lies in every subspace of arity one, which is null; hence points(⊥₁) = 0. The box has points 0 by 3.2, and 0 lies in every subspace. For ⊤₁: for every w ∈ F and every chain σ, w(σ) maps Y_σ into w(σ)Y_σ + ⊤₁ ≤ ⊤₁ by 1.1(a), so (w) lies in ⊤₁.
- (b)–(d) Every identity of subspaces is proved by computing the points of both sides with 2.4 and concluding by 2.4(c); every inclusion by inclusion of points. For ts = 1, y = t(sy). The identities of submodules are Mathlib's `Submodule.gc_map_comap`, `Submodule.map_comp` and `Submodule.comap_inf`.

*Needs:* §§1.1, 2.3, 2.4 and 3.1–3.3; Mathlib `GaloisConnection`, `Submodule.gc_map_comap`, `Submodule.map_comp`, `Submodule.comap_inf`.

**Checks.**

- In the field calculus of K^n, ⊥ = 0 and ⊤ = (K^n)^ι. In the trivial calculus, the unique object is both ⊥ and ⊤, and W = 0.
- In the lattice calculus there is neither ⊥ nor ⊤, and the images, kernels and preimages of (b) are not defined: the kernel of (π) on O would be 0, which is not a lattice.

(LSABC26, RM/Defs.lean: map, infKer and comap; RM/Operations.lean: mem_bot, mem_top, mem_map, mem_infKer, mem_comap, mem_finset_inf, mapSup_eq, map_le_iff_mem_hom, map_le_iff_le_comap, gc_map_comap, map_map, infComap_map, map_one, map_zero, map_top_of_mul_eq_one, infKer_fromRows, comap_inf, comap_top and comap_one; RM/Products.lean, pi_bot and pi_top, stated there for dimension modules; RM/Dimension.lean, toSubmodule_iSup.) The source assumes ⊥ and ⊤ in every arity. That ⊥₁ and ⊤₁ suffice is this roadmap's.

### 3.5 Three block identities

Suppose arity one has a least subspace. For subspaces X of arity μ and Y of arity ν, and matrices p (ι × μ), t (κ × ι) and q (κ × ν), prove:

- (a) (tp | q)(X ⊕ Y) = t(pX) + qY;
- (b) (p | 0)((X ⊕ Y) ∩ ker (tp | q)) = pX ∩ t⁻¹(qY), the relative preimage of pX and qY;
- (c) (X ⊕ Y) ∩ ker diag(p′, q′) = (X ∩ ker p′) ⊕ (Y ∩ ker q′), for matrices p′ with columns indexed by μ and q′ with columns indexed by ν.

Route: by points (3.2, 3.4). In (b) the points are the px with x ∈ X and tpx ∈ −qY = qY, Y being a submodule.

*Needs:* §§3.2 and 3.4.

**Checks.**

- *The sign in (b) is free.* (b) holds with (tp | −q) in place of (tp | q), since qY = (−q)Y.
- In the ℤ/4 calculus with X = Y = ℤ/4, p = (2) and t = q = (1), both sides of (a) are ℤ/4 and both sides of (b) are 2·(ℤ/4).

(LSABC26, RM/Products.lean: map_directSum_mul_fromCols, map_infKer_directSum and infKer_directSum_fromBlocks, stated there for dimension modules.)

### Examples

All subspaces of the field calculi; boxes and the diagonal in 𝔽₂²; π·O × O and the lattice of pairs congruent mod π; images, kernels and preimages in the field calculi and in the ℤ/4 calculus.

### Dependencies

3.1 uses 2.4. 3.2 uses 1.1, 1.3, 2.4 and 3.1. 3.3 uses 1.1 and 3.1. 3.4 uses 1.1, 2.3, 2.4 and 3.1–3.3. 3.5 uses 3.2 and 3.4.

## Layer 4: Relative values: the metric lattice of subspaces, codimension counts and dimension formulas

Throughout, M is a strict calculus over R, and rel(A, B) = val A − val(A ⊓ B) for subspaces of one arity.

### 4.1 Relative values and the metric

Prove, for the subspaces of each arity ι:

- (a) val is modular on the subspaces of each arity, val(A ⊔ B) + val(A ⊓ B) = val A + val B, and strictly increasing. So val is a positive valuation on the lattice of subspaces of arity ι, in the sense of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, and rel is its relative rank.
- (b) Hence the rules of relative rank of ContinuousRankLatticesAndFiltrationsPartIII §2.1 hold for rel, and rel(A, B) = 0 exactly when A ≤ B (ContinuousRankLatticesAndFiltrationsPartIII §3.1(b)).
- (c) d(A, B) = val(A ⊔ B) − val(A ⊓ B): d is the rank distance of val. Hence d is a metric on the subspaces of each arity, the metric of a metric lattice, and d = rel + rel (ContinuousRankLatticesAndFiltrationsPartIII §§2.2(a) and 3.1).
- (d) Let N be a strict calculus. By (a) and (c) in M and in N, a monotone map f from the subspaces of arity ι of M to those of arity κ of N with val f(A ⊔ B) − val f(A ⊓ B) ≤ d(A, B) does not increase d (ContinuousRankLatticesAndFiltrationsPartIII §2.2(h)).
- (e) The subspaces of arity ι with val form a real-valued lattice (ContinuousRankLatticesAndFiltrations §1.1) if and only if M is complete in arity ι. In that case ContinuousRankLatticesAndFiltrations §1.3 applies: for instance, every nonempty directed set of subspaces of arity ι with val bounded above has a least upper bound, whose value is the supremum of the values.

Route:

- (a) Modularity is (P6) with t = 1 and 3.1. Strict increase is (P5) with strictness.
- (b) (a), and the cited sections.
- (c) A ⊔ B = A + B (3.1), so d(A, B) = 2·val(A ⊔ B) − val A − val B, which is val(A ⊔ B) − val(A ⊓ B) by (a). The rest is cited.
- (d) (a) and (c) make the subspace lattices of M and N lattices with positive valuations whose rank distances are d, and the cited section applies.
- (e) Obj(ι) is the set of subspaces of arity ι, and by (c) its distance d is the metric of the metric lattice of (a). So M is complete in arity ι exactly when that metric is complete, which is the condition of ContinuousRankLatticesAndFiltrationsPartIII §4.1 for a real-valued lattice.

*Needs:* §§1.1, 1.2, 2.1 and 3.1; ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1 and 4.1; ContinuousRankLatticesAndFiltrations §§1.1 and 1.3.

**Checks.**

- *Direction of rel.* In the field calculus of K, with distinct lines ℓ₁, ℓ₂ of K², rel(ℓ₁, ℓ₂) = 1 − 0 = 1, rel(K², ℓ₁) = 2 − 1 = 1 and rel(ℓ₁, K²) = 0. In the lattice calculus, rel(O, π·O) = 0 − (−1) = 1 and rel(π·O, O) = 0.
- *Completeness is needed in (e).* The dyadic calculus is strict, and its values are dyadic rationals. An increasing sequence A_n of subspaces of arity one with values ⌊4^n/3⌋/4^n, built level by level, has values tending to 1/3. No subspace has value 1/3, so condition (iii) of ContinuousRankLatticesAndFiltrations §1.1 fails.
- *A real-valued lattice without ⊤.* The lattice calculus is complete (1.2, Checks), so its subspaces of arity one form a real-valued lattice, the chain of the π^a·O with values in ℤ, with neither ⊥ nor ⊤.

(LSABC26, RM/Defs.lean, the metric-lattice instance and val_mapSup_add_val_infComap, for (a) and (c). That (e) holds for every strict calculus is this roadmap's.)

### 4.2 The relative codimension bound and the exchange inequality

Prove:

- (a) If t ∈ hom(X, C), for X of arity ι and B, C of arity κ, then rel(X, X ∩ t⁻¹B) ≤ rel(C, B).
- (b) If t ∈ hom(S ⊓ U, V), for subspaces S, U of arity ι and V of arity κ, then for every subspace T of arity κ: val(S ⊓ U) + val(T ⊓ V) ≤ val((S ∩ t⁻¹T) ⊓ U) + val((tS + T) ⊓ V).

Route:

- (a) tX + B ≤ C ⊔ B by 3.3(a), and X ∩ t⁻¹B ≤ X. So by 4.1(b), (P6) and (P5): rel(X, X ∩ t⁻¹B) = val X − val(X ∩ t⁻¹B) = val(tX + B) − val B ≤ val(C ⊔ B) − val B = rel(C, B).
- (b) (S ⊓ U) ∩ t⁻¹(T ⊓ V) ≤ (S ∩ t⁻¹T) ⊓ U by 1.1(b), and t(S ⊓ U) + (T ⊓ V) ≤ (tS + T) ⊓ V by 3.3(a) and the hypothesis. Then (P6) for S ⊓ U, t and T ⊓ V, and (P5).

Both sides of (b) contain one value of arity ι and one of arity κ, so (b) does not change when a constant per arity is added to val (5.2(c)); this remark looks ahead, and 4.2 itself does not use 5.2.

*Needs:* §§1.1, 3.1, 3.3 and 4.1; ContinuousRankLatticesAndFiltrationsPartIII §2.1.

**Checks.**

- *Equality in (a).* In the field calculus of K, take X = K², t = (1 0), C = K and B = 0: both sides equal 1.
- *The hypothesis of (a) is needed.* For X = K, t = (1), C = 0 and B = 0 in arity one, rel(K, 0) = 1 > 0 = rel(0, 0).
- *The hypothesis of (b) is needed.* In arity one of the field calculus of K, with S = U = K, T = V = 0 and t = (1), the left side is 1 + 0 and the right side 0 + 0; here t ∉ hom(K, 0).

(LSABC26, RM/Continuity.lean, relVal_infComap_le; RM/Dimension.lean, dim_inf_add_dim_inf_le, stated there for dimension modules. That (b) holds in every strict calculus is this roadmap's.)

### 4.3 The codimension count

Let X and Y be subspaces of arity ι, s a finite set with a well-founded relation ≺, and for j ∈ s let t_j be a μ_j × ι matrix and B_j, C_j subspaces of arity μ_j. Assume:

- (i) for every x ∈ X and j ∈ s, if t_k x ∈ B_k for every k ∈ s with k ≺ j, then t_j x ∈ C_j;
- (ii) every x ∈ X with t_j x ∈ B_j for all j ∈ s lies in Y.

Prove rel(X, Y) ≤ Σ_(j∈s) rel(C_j, B_j).

The hypotheses, the conclusion and the route below use only (b) and (d) of 2.4, so the same bound holds with the points of every representation of M (2.4) in place of the module of points. Lean: `CalculusData.IsStrict.relValue_le_sum_of_wellFounded`, for every representation.

Route: induction on #s. If s is empty, (ii) says X ≤ Y, and rel(X, Y) = 0 (4.1(b)). Otherwise take j ∈ s minimal for ≺ (Mathlib `WellFounded.has_min`). By (i), with no k ≺ j, t_j maps X into C_j, so X′ = X ∩ t_j⁻¹B_j has rel(X, X′) ≤ rel(C_j, B_j) by 4.2(a). X′ and s ∖ {j} satisfy (i) and (ii), as t_j x ∈ B_j on X′. So rel(X′, Y) ≤ Σ_(k∈s∖{j}) rel(C_k, B_k), and rel(X, Y) ≤ rel(X, X′) + rel(X′, Y) by 4.1(b).

*Needs:* §§2.4, 4.1 and 4.2; ContinuousRankLatticesAndFiltrationsPartIII §2.1; Mathlib `WellFounded.has_min`.

**Checks.**

- *The order matters.* In the field calculus of K² with val = dim, let ℓ be a line of K² and X = {(x₁, x₂) : x₁ − x₂ ∈ ℓ}, of dimension 3. Take t₁ = (1 0), t₂ = (0 1), B₁ = B₂ = 0 and Y = 0. With 2 ≺ 1, (i) holds for C₂ = K² and C₁ = ℓ, and the bound reads 3 ≤ 2 + 1. With the empty relation, C₁ must contain every x₁, so C₁ = K² and the bound is 4.
- *Well-foundedness is needed.* Take s = {1, 2} with 1 ≺ 2 ≺ 1, X = K in arity one of the field calculus of K, t₁ = t₂ = (1) and B_j = C_j = Y = 0. Then (i) and (ii) hold, but rel(K, 0) = 1 > 0.
- *Empty s.* Both sides are 0.

(LSABC26, RM/Continuity.lean, relVal_le_sum, for a map g into a linear order, with k ≺ j meaning g(k) < g(j). The well-founded form is this roadmap's.)

### 4.4 Products

For a splitting of ι into blocks μ_j (j ∈ J) and subspaces A_j, B_j of arity μ_j, prove:

- (a) rel(∏_j A_j, ∏_j B_j) ≤ Σ_j rel(A_j, B_j) and d(∏_j A_j, ∏_j B_j) ≤ Σ_j d(A_j, B_j);
- (b) the product is #J-Lipschitz for the maximum distance on the factors, and boxes depend continuously on their sides.

Route: 4.3 with the empty relation, t_j = p_j, C_j = A_j, X = ∏_j A_j and Y = ∏_j B_j, by 3.2. Then d = rel + rel (4.1(c)) in both orders, and Mathlib `dist_le_pi_dist`.

*Needs:* §§3.2, 4.1 and 4.3; Mathlib `dist_le_pi_dist`.

**Checks.**

- In the field calculus of K, rel(K × K, 0 × 0) = 2 = 1 + 1. Equality holds whenever least and greatest subspaces exist, by 4.6(c); this Check looks ahead, and 4.4 itself does not use 4.6.

(LSABC26, RM/Continuity.lean: relVal_pi_le, continuous_pi and continuous_box.)

### 4.5 Meets of preimages

Suppose arity one has a least and a greatest subspace. For a subspace A of arity ι, a finite set J, μ_j × ι matrices t_j and subspaces B_j, C_j of arity μ_j with t_jA ≤ C_j, prove rel(A, ⨅_j t_j⁻¹B_j) ≤ Σ_j rel(C_j, B_j).

Route: 4.3 with the empty relation, X = A and Y the meet, whose points are the intersection (3.4(d)).

*Needs:* §§3.4 and 4.3.

**Checks.**

- For J empty the meet is ⊤, and both sides are 0.

(LSABC26, RM/Dimension.lean, relVal_iInf_comap_le, stated there for dimension modules.)

### 4.6 The mass and the dimension formulas

Suppose arity one has a least and a greatest subspace, so every arity has them (3.4). Recall val₀ A = val A − val ⊥_ι and m = val ⊤₁ − val ⊥₁. Prove:

- (a) *Mass.* val ⊤_ι − val ⊥_ι = #ι·m. Also m ≥ 0, and m = 0 exactly when W = 0, exactly when every arity has one subspace. So 0 ≤ val₀ A ≤ #ι·m, with val₀ A = 0 only for A = ⊥ and val₀ A = #ι·m only for A = ⊤.
- (b) *Rank–nullity.* val₀(tA) + val₀(A ∩ ker t) = val₀ A, and d(tA, tB) ≤ d(A, B).
- (c) *Products.* val₀(∏_j A_j) = Σ_j val₀(A_j). So val₀(∏_i U_i) = Σ_i val₀(U_i), and val₀(U^ι) = #ι·val₀(U).
- (d) For a μ × ι matrix k and a κ × ι matrix p: val₀ p(A ∩ ker k) = val₀ [k; p]A − val₀ kA.
- (e) If ts = 1 for a κ × ι matrix t, then val₀(t⁻¹B) = (#ι − #κ)·m + val₀ B.

Parts (b) and (d) need only the least subspace.

Route:

- (a) For arities ι and κ, apply (P6) to ⊤_(ι⊔κ), the projection π to ι and ⊥_ι. As π has a right inverse, π⊤ = ⊤ (3.4(d)), and ⊤ ∩ π⁻¹⊥ = ⊥_ι ⊕ ⊤_κ by points. This gives val ⊤_ι + val(⊥_ι ⊕ ⊤_κ) = val ⊤_(ι⊔κ) + val ⊥_ι. Apply (P6) to ⊤_κ, the inclusion j of κ and ⊥_(ι⊔κ). This gives val(⊥_ι ⊕ ⊤_κ) + val ⊥_κ = val ⊤_κ + val ⊥_(ι⊔κ). Subtracting, val ⊤ − val ⊥ is additive on disjoint unions. It is 0 on the empty arity. It is the same on arities in bijection, by (P6) for ⊤, a permutation matrix and ⊥. Induction on #ι. m ≥ 0 by (P5). m = 0 forces ⊥₁ = ⊤₁ by strictness, so W = points(⊤₁) = points(⊥₁) = 0 by 3.4(a), and conversely W = 0 leaves one subspace in each arity by 2.4(c). The bounds come from (P5) and strictness.
- (b) (P6) with B = ⊥; then 1.2(b) with B = B′ = ⊥.
- (c) 4.4(a) with B_j = ⊥ gives ≤, since ∏_j ⊥ = ⊥ (3.4(c)). 4.4(a) with ⊤ in place of A_j and A_j in place of B_j gives #ι·m − val₀(∏_j A_j) ≤ Σ_j (#μ_j·m − val₀(A_j)), using ∏_j ⊤ = ⊤ and (a); and #ι = Σ_j #μ_j.
- (d) A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p (3.4(c)). Apply (b) to ([k; p], A), to (k, A) and to (p, A ∩ ker k), and subtract.
- (e) t⊤ = ⊤ (3.4(d)), so t⊤ + B = ⊤_κ, and (P6) for ⊤_ι, t and B gives val ⊤_κ + val(t⁻¹B) = val ⊤_ι + val B. Then (a).

*Needs:* §§1.1, 1.2, 2.4, 3.2, 3.4, 4.1 and 4.4.

**Checks.**

- *Mass.* The field calculus of K^n has m = n, and m = 1 when normalised. The ℤ/4 calculus has m = 1, with values 0, 1/2 and 1 in arity one. The trivial calculus has m = 0.
- *Constants per arity.* The field calculus of K with val = dim + 5·#ι is a strict calculus: both sides of (P6) gain 5·#ι + 5·#κ. It has the same val₀ and m, and val ⊥_ι = 5·#ι.
- *Rank–nullity and the characteristic.* For A = K·(1, 1) and t = (1 1), (b) reads 1 = 1 + 0 if char K ≠ 2 and 1 = 0 + 1 if char K = 2.
- *(d) in the model.* For A = K², k = (1 −1) and p = (1 0), A ∩ ker k is the diagonal, whose image under p is K, of dimension 1. [k; p] is invertible and kA = K, so the right side is 2 − 1.
- *The right inverse is needed in (e).* For t = (0) and B = 0 in arity one of the field calculus of K, val₀(t⁻¹B) = 1, while (1 − 1)·1 + 0 = 0. In the ℤ/4 calculus, t = (2) has no right inverse over ℤ, and val₀(t⁻¹0) = 1/2.

(LSABC26, RM/Dimension.lean: dim_bot, dim_top, val_top_unit, dim_pi, dim_box, dim_pow, dim_of_isEmpty, dim_map_add_dim_infKer, dist_map_le, dim_map_infKer and dim_comap_of_right_inverse, stated there for dimension modules, where val₀ = val and m = 1. The mass formula and the forms relative to ⊥ are this roadmap's.)

### Examples

Relative values in the field calculi and the lattice calculus; the dyadic calculus, whose subspace lattices are not real-valued lattices; the codimension count with an order; masses of the field calculi and the ℤ/4 calculus.

### Dependencies

4.1 uses 1.1, 1.2, 2.1, 3.1, ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1 and 4.1, and ContinuousRankLatticesAndFiltrations §§1.1 and 1.3. 4.2 uses 1.1, 3.1, 3.3, 4.1 and ContinuousRankLatticesAndFiltrationsPartIII §2.1. 4.3 uses 2.4, 4.1, 4.2 and ContinuousRankLatticesAndFiltrationsPartIII §2.1. 4.4 uses 3.2, 4.1 and 4.3. 4.5 uses 3.4 and 4.3. 4.6 uses 1.1, 1.2, 2.4, 3.2, 3.4, 4.1 and 4.4.

## Layer 5: Strict calculi with least and greatest subspaces as measured systems

Throughout, M is a strict calculus over R whose arity one has a least and a greatest subspace, W is its module of points, and m its mass (4.6).

### 5.1 The submodule system of points

Prove that the family D(ι) = {points(A) : A a subspace of arity ι}, for all arities ι, is a submodule system on W (ContinuousRankLatticesAndFiltrations §9.1). Through points:

- the subspaces of arity ι, as a lattice, are the distinguished lattice D(ι), with ⊥ and ⊤ going to 0 and W^ι;
- the images, kernels and preimages of 3.4 are the images, kernels and preimages of submodules under matrices;
- the direct sums and powers of 3.2, and its products whose blocks all have one arity, are those of ContinuousRankLatticesAndFiltrations §9.2; a product of 3.2 with blocks of different arities is the intersection of the preimages of its factors under the block projections p_j.

Route: 0 = points(⊥) and W^ι = points(⊤) (3.4(a)). Closure under ∩ and + is 3.1(a), under images and preimages 3.4(b). The products agree by their points (3.2(a)).

*Needs:* §§2.4, 3.1, 3.2 and 3.4; ContinuousRankLatticesAndFiltrations §§9.1 and 9.2.

**Checks.**

- The trivial calculus gives the system on W = 0, with D(ι) = {0}.
- *Without ⊥ there is no system.* The lattice calculus, or the calculus of a lattice system (2.1, Checks), has no least subspace of arity one, and the family of its points contains no 0 in arity one.

(The statement is this roadmap's. LSABC26 describes its rank modules as modules with chosen submodules of the powers, RM/Defs.lean, module docstring.)

### 5.2 The measured system of a strict calculus

On D(ι) put rel(A, B) = val A − val(A ⊓ B), a value in [0, ∞). A formalisation extends it to all pairs of submodules by any value, as the relative sizes of ContinuousRankLatticesAndFiltrations are constrained on distinguished subspaces only. Prove:

- (a) (D, rel) is a strict measured system (ContinuousRankLatticesAndFiltrations §10.1) with rel(W^ι, 0) = #ι·m. Its rank rel(A, 0) is val₀ A, and its distance δ = rel + rel is d.
- (b) It is complete in the sense of ContinuousRankLatticesAndFiltrations §10.1 if and only if M is complete. Then it is a finite-mass system of mass m.
- (c) It depends on val only through differences within each arity. For real numbers c_ι, one for each arity, val + c_ι on arity ι again makes M a strict calculus, with the same rel.

Route:

- (a) Axiom (i) is 4.1(b), (ii) is A ⊓ (A ⊓ B) = A ⊓ B, and (iii) is a telescoping sum. For (iv), rel(tA + D, D) = val(tA ⊔ D) − val D = val(tA + D) − val D by 3.4(c), and rel(A, t⁻¹D) = val A − val(A ∩ t⁻¹D), as A ⊓ t⁻¹D = A ∩ t⁻¹D by points; the two agree by (P6). Strictness is 4.1(b), and the values come from 4.6(a) and 4.1(c).
- (b) If M is complete, CRLF-completeness follows from the triangle inequality of rel. An increasing sequence (A_n) with rel(A_n, A_0) bounded is d-Cauchy (4.1(c)) and converges to some B. Then rel(A_n, B) ≤ rel(A_n, A_k) + rel(A_k, B) = rel(A_k, B) ≤ d(A_k, B) for k ≥ n, which tends to 0. So rel(A_n, B) = 0 and rel(B, A_n) ≤ d(B, A_n) → 0. Decreasing sequences are dual. Conversely, ContinuousRankLatticesAndFiltrations §10.1 shows that δ = d is complete for a strict complete measured system. The mass is rel(W, 0) = m.
- (c) Both sides of (P6) gain c_ι + c_κ. (P5), strictness and rel are unchanged.

*Needs:* §§1.1, 1.2, 3.4, 4.1, 4.6 and 5.1; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- The field calculus of K gives, on its module of points, a finite-mass system of mass 1 with the lattices and relative sizes of the field system of ContinuousRankLatticesAndFiltrations §10.1, Checks; the field calculus of K^n gives mass n.
- The dyadic calculus gives a strict measured system of mass 1 that is not complete (4.1, Checks).
- The field calculus with val = dim + 5·#ι gives the same system as with val = dim.

(The statement is this roadmap's.)

### 5.3 The strict calculus of a measured system of finite mass

Let (D, rel) be a strict measured system over R on a module W with rel(W, 0) < ∞ in arity one (ContinuousRankLatticesAndFiltrations §10.1), with rank(A) = rel(A, 0). Take Obj(ι) = D(ι), hom(A, B) = {t : tA ⊆ B}, the operations tA + B and A ∩ t⁻¹B of submodules, and val = rank. Prove:

- (a) rank(W^ι) = #ι·rank(W), so rank is finite on every D(ι).
- (b) This is a strict calculus with ⊥ = 0, ⊤ = W^ι, val ⊥ = 0 and mass rank(W). Its subspace lattices are the D(ι), ordered by inclusion, with ⊔ = + and ⊓ = ∩. Its relative value is the given relative size: rank A − rank(A ∩ B) = rel(A, B).
- (c) It is complete if and only if (D, rel) is complete.
- (d) For a strict calculus M as in 5.2, the calculus built here from the system of 5.2 has the subspace lattices of M and the value val₀.

Lean: `systemCalculus`, the calculus of a submodule system with a given value function; 6.2(b) is stated for it.

Route:

- (a) Rank–nullity holds in every measured system (ContinuousRankLatticesAndFiltrations §10.2). Apply it to the projection W^(ι⊔{∗}) → W^ι, whose kernel is 0 ⊕ W. Axiom (iv) for the inclusion of the last coordinate and D = 0 gives rank(0 ⊕ W) = rank(W). Then induct on #ι.
- (b) (P0)–(P4) hold for submodules. (P5) is monotonicity of rel (ContinuousRankLatticesAndFiltrations §10.1). For (P6), axiom (iii) along 0 ⊆ B ⊆ tA + B gives rank(tA + B) = rel(tA + B, B) + rank B. Axioms (iv) and (ii) give rel(tA + B, B) = rel(A, A ∩ t⁻¹B), and (iii) along 0 ⊆ A ∩ t⁻¹B ⊆ A gives rank A = rel(A, A ∩ t⁻¹B) + rank(A ∩ t⁻¹B). All terms are finite by (a). Strictness: A ⊆ A′ and rank A′ ≤ rank A give rel(A′, A) = 0 by (iii), so A′ ⊆ A. The relative value comes from (ii) and (iii) along 0 ⊆ A ∩ B ⊆ A.
- (c) δ is d, and the argument of 5.2(b) uses only the triangle inequality of rel (ContinuousRankLatticesAndFiltrations §10.1).
- (d) By 5.1 and 5.2(a).

*Needs:* §§1.1, 1.2, 5.1 and 5.2; ContinuousRankLatticesAndFiltrations §§9.1, 10.1 and 10.2.

**Checks.**

- *Finite mass is needed.* The measured system on K[x] with all subspaces (ContinuousRankLatticesAndFiltrations §10.1, Checks) has rel(W, 0) = ∞, and gives no real value.
- *Strictness is needed.* rel ≡ 0 satisfies the axioms of a measured system, but the calculus built from it is not strict unless W = 0.
- The field system of K gives back the field calculus of K.

(The statement is this roadmap's.)

### Examples

The field systems as the systems of the field calculi; the dyadic calculus as an incomplete system of mass 1; K[x], of infinite mass, and the relative size 0, which is not strict, as excluded cases.

### Dependencies

5.1 uses 2.4, 3.1, 3.2, 3.4 and ContinuousRankLatticesAndFiltrations §§9.1 and 9.2. 5.2 uses 1.1, 1.2, 3.4, 4.1, 4.6, 5.1 and ContinuousRankLatticesAndFiltrations §10.1. 5.3 uses 1.1, 1.2, 5.1, 5.2 and ContinuousRankLatticesAndFiltrations §§9.1, 10.1 and 10.2.

## Layer 6: Dimension modules

### 6.1 Dimension modules

A *dimension module* over R is a strict calculus such that:

- (R1) every arity ι has a least subspace ⊥ and a greatest subspace ⊤;
- (R2) it is complete (1.2);
- (R3) val ⊥ = 0 in every arity;
- (R4) val ⊤ = #ι in every arity.

The value is then called the dimension, dim. Lean: `CalculusData.IsDimensionModule`, with (R1) asked in every arity and completeness for Cauchy sequences. Prove:

- (a) (R1) holds as soon as arity one has a least and a greatest subspace (3.4(a)). Given (R1) and (R3), (R4) holds as soon as it holds in arity one (4.6(a)).
- (b) dim = val₀ and the mass is 1. So dim W = 1 in arity one, 0 ≤ dim A ≤ #ι, and ⊥ and ⊤ are the only subspaces of dimension 0 and #ι. The formulas of 4.2(b) and 4.6(b)–(e) hold with dim in place of val₀ and m = 1: dim tA + dim(A ∩ ker t) = dim A; dim ∏_j A_j = Σ_j dim A_j; dim p(A ∩ ker k) = dim [k; p]A − dim kA; dim t⁻¹B = #ι − #κ + dim B when t has a right inverse; and the exchange inequality of 4.2(b) for dim.
- (c) There is no dimension module over the zero ring.

Route:

- (a) 3.4(a) and 4.6(a).
- (b) (R3) and (R4) give val₀ = val and m = 1; then 4.6 and 4.2(b).
- (c) Over the zero ring every module is 0, so W = 0 and m = 0 by 4.6(a), against m = 1. Directly: the 1 × 1 matrix 1 equals 0, which lies in hom(⊤, ⊥) in arity one, so 1 = dim ⊤ ≤ dim ⊥ = 0.

*Needs:* §§1.1, 1.2, 3.4, 4.2 and 4.6.

**Checks.**

- The normalised field calculi of K^n and the ℤ/4 calculus are dimension modules; in the ℤ/4 calculus the dimensions in arity one are 0, 1/2 and 1.
- *Each axiom is needed.* The field calculus of K^n with val = dim fails (R4) for n ≥ 2, since dim W = n. The trivial calculus fails (R4) in arity one. The dyadic calculus satisfies (R1), (R3) and (R4) and fails only (R2). The lattice calculus fails (R1).
- *(R3) cannot be asked in arity one only.* The normalised field calculus of K with val + c_ι, where c_ι = 0 when #ι ≤ 1 and c_ι = 1 otherwise, satisfies (R1), (R2), and (R3) and (R4) in arity one, but neither (R3) nor (R4) in arity two.
- *Sylvester rank functions.* In a dimension module, rk(t) = dim(t⊤) is a Sylvester matrix rank function in the sense of Li21, Definition 2.2. rk(0) = dim ⊥ = 0 and rk(1) = dim W = 1. rk(st) ≤ min(rk s, rk t) by monotonicity and rank–nullity. rk is additive on block-diagonal matrices by (b). It is superadditive on block-triangular matrices, by rank–nullity for the projection to one block. In the ℤ/4 calculus, rk((2)) = 1/2. In the normalised field calculus of K^n, rk(t) is the matrix rank of t. Through the measured system of 5.2 on the module of points, of mass 1, this is the one-label case of RealisationOfMatrixRankFunctionals §§6.3 and 6.4(a), with every label sent to W.

(LSABC26, RM/Defs.lean, the structure of rank modules and the complete-metric-lattice instance; RM/Dimension.lean, from dim_bot to dim_inf_add_dim_inf_le. Parts (a) and (c) are this roadmap's.)

### 6.2 Dimension modules are the finite-mass systems of mass one

Prove:

- (a) If M is a dimension module over R, the measured system of 5.2 on its module of points is a finite-mass system of mass 1 (ContinuousRankLatticesAndFiltrations §10.1), and its rank is dim.
- (b) Conversely, let (D, rel) be a finite-mass system over R of positive mass m. The strict calculus of 5.3, with val = rank/m, is a dimension module. Its subspace lattices are the D(ι), and its dimension is rank/m.
- (c) *Back to the system.* Let (D, rel) be a finite-mass system over R on a module W, M its strict calculus of 5.3 (with val = rank), and W′ the module of points of M. Then A ↦ points(A) is a rank-preserving isomorphism (ContinuousRankLatticesAndFiltrations §§9.3 and 12.1) from (D, rel) onto the system of 5.2 of M. With (a) and (b): up to this isomorphism, the dimension modules are exactly the finite-mass systems of mass one.

Lean: `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` for (a), in existence form (a representation whose families of points form a finite-mass system of mass one, with rank the dimension), and `IsFiniteMassSystem.isDimensionModule_systemCalculus` for (b).

Consequently, through ContinuousRankLatticesAndFiltrations, for every dimension module:

- the subspaces of arity ι with dim form a continuous rank lattice of total rank #ι (ContinuousRankLatticesAndFiltrations §10.3);
- this lattice is a complete lattice, in which images commute with all joins and preimages with all meets (ContinuousRankLatticesAndFiltrations §§1.3 and 10.3);
- rel(tA, tB) ≤ rel(A, B) and rel(t⁻¹A′, t⁻¹B′) ≤ rel(A′, B′) for all subspaces (ContinuousRankLatticesAndFiltrations §10.1).

Route:

- (a) 5.2(a) and (b), with val₀ = dim and m = 1 by 6.1(b).
- (b) Scaling val by 1/m keeps (P0)–(P6) and strictness, and it scales d by 1/m, which keeps completeness. (R1) holds with 0 and W^ι, (R2) is 5.3(c), (R3) is rank 0 = 0, and (R4) is 5.3(a).
- (c) M is complete, with ⊥ = 0 and ⊤ = W^ι (5.3(b) and (c)), so 5.1 and 5.2 apply to it: the points of its subspaces form a finite-mass system, and points commutes with ⊓, ⊔, images and preimages and sends 0 and W^ι to 0 and W′^ι (5.1). So A ↦ points(A) is a morphism (ContinuousRankLatticesAndFiltrations §9.3), injective by 2.4(c) and onto by the definition of the system of 5.2. Its rank is val₀(A) = rank(A) − rank(0) = rank(A) (5.2(a)), so it is rank-preserving, and its inverse is again a morphism.

*Needs:* §§1.1, 2.4, 5.1, 5.2, 5.3 and 6.1; ContinuousRankLatticesAndFiltrations §§1.3, 9.3, 10.1, 10.2, 10.3 and 12.1.

**Checks.**

- *General linear groups.* For a nonzero finite-dimensional space V over K, the system of all subspaces of the V^ι with rank dim/dim V (ContinuousRankLatticesAndFiltrations §12.1, Checks) is, by (b), the normalised field calculus of V = K^n.
- *Modules of finite length.* For a module E of finite positive length over R, with all submodules of all E^ι and rel(A, B) the length of A/(A ∩ B) (ContinuousRankLatticesAndFiltrations §10.3, Checks), (b) gives a dimension module with dimension length/length(E). For E = ℤ/4 over ℤ it is the ℤ/4 calculus.
- *Positive mass is needed in (b).* The system on W = 0 has mass 0, and no dimension module has it as its system.

(The bridge is this roadmap's. LSABC26 states the corresponding facts on rank modules directly: RM/Defs.lean, the complete-metric-lattice instance; Lib/ValuedLattice/Basic.lean, exists_isLUB.)

### Examples

The normalised field calculi and the ℤ/4 calculus as dimension modules; modules of finite length; the dyadic calculus, which fails only completeness; Sylvester rank functions of dimension modules.

### Dependencies

6.1 uses 1.1, 1.2, 3.4, 4.2 and 4.6. The fourth Check of 6.1 also uses 5.2 and RealisationOfMatrixRankFunctionals §§6.3 and 6.4. 6.2 uses 1.1, 2.4, 5.1–5.3, 6.1 and ContinuousRankLatticesAndFiltrations §§1.3, 9.3, 10.1–10.3 and 12.1. The first Check of 6.2 rests on a Check of ContinuousRankLatticesAndFiltrations §12.1.

## Layer 7: Maps along a ring map

Throughout, O is a commutative ring, M a strict calculus over an O-algebra R, N a strict calculus over S, and σ : O → S a ring map. f is a family of maps, one for each arity ι, from the subspaces of M of arity ι to those of N of arity ι. A matrix t over O acts on M through R and on N as σ(t).

### 7.1 Lax maps

f is *lax along σ* if, for every κ × ι matrix t over O and all subspaces A of arity ι and B of arity κ of M, t ∈ hom(A, B) implies σ(t) ∈ hom(fA, fB). Prove:

- (a) A lax f is monotone. For every matrix t over O, σ(t)fA + fB ≤ f(tA + B) and f(A ∩ t⁻¹B) ≤ fA ∩ σ(t)⁻¹fB.
- (b) A lax f commutes with products: f(∏_j A_j) = ∏_j fA_j for every splitting into blocks, in particular for direct sums, boxes and powers.
- (c) Conversely, a family f with f(A ∩ t⁻¹B) ≤ fA ∩ σ(t)⁻¹fB for all subspaces A, B of M and every matrix t over O is lax along σ.

Route:

- (a) Laxness for t = 1 gives monotonicity. By 1.1(a), t ∈ hom(A, tA + B) and B ≤ tA + B, so σ(t) ∈ hom(fA, f(tA + B)) and fB ≤ f(tA + B), and 3.3(a) gives the first inclusion. The second follows likewise from A ∩ t⁻¹B ≤ A and t ∈ hom(A ∩ t⁻¹B, B).
- (b) The inclusions i_j and projections p_j have entries 0 and 1, so they are matrices over O, fixed by σ. Laxness carries i_j ∈ hom(A_j, ∏_j A_j) and p_j ∈ hom(∏_j A_j, A_j) to f, and the criterion of 3.2(b) gives f(∏_j A_j) = ∏_j fA_j.
- (c) If t, read over R, lies in hom(A, B), then A = A ∩ t⁻¹B (3.3(b)). So fA ≤ fA ∩ σ(t)⁻¹fB, and σ(t) ∈ hom(fA, fB) by 3.3(a).

*Needs:* §§1.1, 3.2 and 3.3.

**Checks.**

- *Reduction modulo π.* Let O be a discrete valuation ring with uniformiser π, fraction field K and residue field k, M the field calculus of K over the O-algebra K, and N the field calculus of k. Then r(A) = (A ∩ O^ι) mod π is lax along O → k: if t over O maps A into B, it maps A ∩ O^ι into B ∩ O^κ.
- *An antitone map is not lax.* In the field calculus of K over K, the map sending a subspace to its orthogonal complement for the standard bilinear form is not lax: t = 1 maps 0 into K, but not K into 0.

(LSABC26, RM/Hom.lean: IsLax, IsLax.of_le_infComap, IsLax.monotone, IsLax.mapSup_le, IsLax.le_infComap, IsLax.map_pi, IsLax.map_directSum and IsLax.map_box.)

### 7.2 Reductions along a ring map

A *reduction of M to N along σ* is a family r, lax along σ, with val(rA) − val(rB) = val A − val B for all subspaces A, B of one arity. Prove:

- (a) r is 1-Lipschitz: d(rA, rB) ≤ d(A, B).
- (b) For every matrix t over O: d(r(A ∩ t⁻¹B), rA ∩ σ(t)⁻¹rB) = d(r(tA + B), σ(t)rA + rB).

Route:

- (a) r is monotone and keeps differences of values, so 4.1(d) applies.
- (b) Both pairs are comparable by 7.1(a), so each distance is a difference of values (4.1(c)). (P6) in M for (A, t, B), (P6) in N for (rA, σ(t), rB), and the equal differences val rA − val r(A ∩ t⁻¹B) and val r(tA + B) − val rB make the two differences equal.

*Needs:* §§1.1, 4.1 and 7.1.

**Checks.**

- *Reduction modulo π is a reduction.* In the Check of 7.1, A ∩ O^ι is a direct summand of O^ι of rank dim A, so dim_k r(A) = dim_K A. For A = K, t = (π) and B = 0, both distances in (b) are 1: A ∩ t⁻¹B = 0 while rA ∩ σ(t)⁻¹rB = k, and r(tA + B) = k while σ(t)rA + rB = 0. So r commutes with neither operation.

(LSABC26, RM/Hom.lean: Reduction, dist_app_le, continuous_app, dist_app_infComap and app_pow.)

### 7.3 Exact maps

Let M and N be strict calculi over the same ring R. An *exact map* φ : M → N is a family with val(φA) − val(φB) = val A − val B for subspaces of one arity and φ(A ∩ t⁻¹B) = φA ∩ t⁻¹φB for every matrix t over R. Prove:

- (a) An exact map is lax along the identity of R, hence a reduction along it.
- (b) An exact map commutes with tA + B, with ⊔ and with ⊓. It is injective and an isometry for d.
- (c) Composites of exact maps are exact. The exact maps M → M form a monoid under composition, with the identity as unit.

A reduction r of M to N along σ is *equivariant* for exact maps φ of M and ψ of N to themselves if r(φA) = ψ(rA) for every subspace A of every arity.

Route:

- (a) If t ∈ hom(A, B), then A = A ∩ t⁻¹B (3.3(b)), so φA = φA ∩ t⁻¹φB, whence t ∈ hom(φA, φB) by 3.3(a).
- (b) By 7.2(b) with σ the identity, the left distance there is 0, hence the right one, and d is a metric (4.1(c)). ⊔ and ⊓ are the case t = 1. If φA = φB, then φ(A ⊓ B) = φA, so val(A ⊓ B) = val A = val B, and A = A ⊓ B = B by strictness. Finally d(φA, φB) = val φ(A ⊔ B) − val φ(A ⊓ B) = d(A, B).
- (c) Both conditions compose.

*Needs:* §§3.3, 4.1, 7.1 and 7.2.

**Checks.**

- *Doubling.* A ↦ A × A, from the normalised field calculus of K^n to that of K^(2n), is exact. For K = 𝔽₂ and n = 1, it is not onto: of the five subspaces of 𝔽₂² in arity one, the three lines are not of the form A × A.
- *Scaling of lattices.* A ↦ π·A is an exact map of the lattice calculus to itself, which lowers all values of arity ι by #ι.
- *An exact map that moves ⊥.* A ↦ A × K^ι, from the field calculus of K to the field calculus of K² with val = dim, is exact, since values of arity ι rise by #ι. It sends ⊥ = 0 to 0 × K.
- *Reduction modulo π is not exact.* Read the field calculi of K and of k of 7.1, Checks, as strict calculi over O: hom(A, B) is the set of matrices over O that map A into B, and the two operations are taken for matrices over O; (P0)–(P6) and strictness carry over, since matrices over O act through ring maps, which respect sums, products and identity matrices. Reduction modulo π (7.2, Checks) then keeps differences of values but is not exact: for A = K, t = (π) and B = 0 it sends A ∩ t⁻¹B = 0 to 0, while rA ∩ t⁻¹rB = k ∩ k = k.

(LSABC26, RM/Hom.lean: Hom, Hom.ext, the Monoid instance, one_app, mul_app, app_mapSup, app_inf, app_sup and Reduction.IsEquivariant. Injectivity and isometry are this roadmap's.)

### 7.4 Maps between calculi with least and greatest subspaces

Suppose M and N have least and greatest subspaces in arity one, with masses m_M and m_N (4.6). Prove:

- (a) For a reduction r of M to N along σ, m_M ≤ m_N, and for t over O: r(t⁻¹B) ≤ σ(t)⁻¹rB and σ(t)(rA) ≤ r(tA). If m_M = m_N, then r⊥ = ⊥, r⊤ = ⊤, val₀(rA) = val₀(A) and r(A ∩ ker t) ≤ rA ∩ ker σ(t).
- (b) An exact map φ with φ⊥ = ⊥ commutes with images and kernels; if also φ⊤ = ⊤, it commutes with preimages. By (a), both hold when m_M = m_N.
- (c) Let M and N be dimension modules over R, with the finite-mass systems of 6.2. Then the reductions of M to N along the identity of R are exactly the lax morphisms of these systems (ContinuousRankLatticesAndFiltrations §12.4(a)). The exact maps M → N are exactly the rank-preserving morphisms (ContinuousRankLatticesAndFiltrations §§9.3 and 12.1).

Route:

- (a) val r⊤ − val r⊥ = val ⊤ − val ⊥ = #ι·m_M, and the left side is at most #ι·m_N, as r⊤ ≤ ⊤ and ⊥ ≤ r⊥ in N. If m_M = m_N, then (val ⊤ − val r⊤) + (val r⊥ − val ⊥) = 0 with both terms nonnegative. So r⊤ = ⊤ and r⊥ = ⊥ by strictness, and val₀(rA) = val rA − val r⊥ = val A − val ⊥. The inclusions come from 7.1(a): with A = ⊤, r(t⁻¹B) ≤ r⊤ ∩ σ(t)⁻¹rB; with B = ⊥, σ(t)(rA) ≤ σ(t)rA + r⊥ ≤ r(tA) and r(A ∩ ker t) ≤ rA ∩ σ(t)⁻¹r⊥, which is rA ∩ ker σ(t) once r⊥ = ⊥.
- (b) The definition and 7.3(b), with φ⊥ = ⊥ and φ⊤ = ⊤.
- (c) A reduction along the identity keeps dim by (a), sends ⊤ to ⊤, satisfies the inclusions for images and preimages by (a), and commutes with direct sums (7.1(b)). Conversely, a lax morphism φ is lax: if tA ⊆ B, then t(φA) ⊆ φ(tA) ⊆ φB; and it keeps differences of ranks. An exact map commutes with ⊓, ⊔, images and preimages and fixes ⊥ and ⊤, by (a), (b) and 7.3(b), and keeps dim. Conversely, a rank-preserving morphism has φ(A ∩ t⁻¹B) = φ(A ⊓ t⁻¹B) = φA ⊓ t⁻¹φB.

*Needs:* §§3.4, 4.6, 6.2 and 7.1–7.3; ContinuousRankLatticesAndFiltrations §§9.3, 12.1 and 12.4.

**Checks.**

- *Equal masses are needed in (a) and (b).* A ↦ A × K^ι (7.3, Checks) goes from mass 1 to mass 2. It sends ⊥ to 0 × K and does not commute with images: for t = 0, φ(0A) = φ(⊥) = 0 × K, while 0·φA = 0. The kernel inclusion fails too: for A = K and t = (1), φ(A ∩ ker t) = 0 × K, while φA ∩ ker t = 0.
- Reduction modulo π goes from mass 1 to mass 1. It fixes ⊥ and ⊤, and σ(t)(rA) ≤ r(tA) is strict for t = (π) and A = K: 0 against k.

(LSABC26, RM/Dimension.lean: Reduction.dim_app, Reduction.app_bot, Reduction.app_top, Reduction.app_comap_le, Reduction.map_app_le, Reduction.app_infKer_le, Hom.app_map and Hom.app_infKer, stated there for dimension modules. The mass condition, the clause on preimages and (c) are this roadmap's.)

### Examples

Reduction modulo a uniformiser; doubling A ↦ A × A; scaling of lattices; A ↦ A × K^ι, which moves ⊥; lax and rank-preserving morphisms of finite-mass systems.

### Dependencies

7.1 uses 1.1, 3.2 and 3.3. 7.2 uses 1.1, 4.1 and 7.1. 7.3 uses 3.3, 4.1, 7.1 and 7.2. 7.4 uses 3.4, 4.6, 6.2, 7.1–7.3 and ContinuousRankLatticesAndFiltrations §§9.3, 12.1 and 12.4.

## Layer 8: Labelled formulas and definable subspaces

### 8.1 Labelled formulas

Let T be a set, whose members are called labels. A *labelled formula* w over R with labels in T and free variables ι consists of:

- finite sets V (variables) and E (equations);
- a label λ(v) ∈ T for each v ∈ V;
- an E × V matrix k and an ι × V matrix p over R, such that [k; p] is surjective.

Then k is surjective. The box formula of a : ι → T has V = ι, λ = a, no equations and p = 1. Relabelling by f : T → T′ replaces λ by f∘λ. For formulas w = (k, p) with free variables ι and w′ = (k′, p′) with free variables κ, both with labels in T, and a κ × ι matrix t over R:

- w ∩ t⁻¹w′ has the variables V ⊔ V′ with their labels, the equations [diag(k, k′); (tp | p′)] and the output (p | 0);
- tw + w′ has the variables V ⊔ V′ with their labels, the equations diag(k, k′) and the output (tp | p′).

Prove that both are labelled formulas, and that a ring map σ : O → R carries labelled formulas over O to labelled formulas over R, entrywise. Lean: `LabelledFormula`, with finite types of variables and equations.

Route: given targets (e, e′, z, y) for the rows of w ∩ t⁻¹w′, choose x with [k; p]x = (e, y), then x′ with [k′; p′]x′ = (e′, z − tpx). The stacked matrix of tw + w′ is the equation matrix of w ∩ t⁻¹w′, a part of a surjective map. σ carries a right inverse of [k; p] to a right inverse of σ([k; p]).

*Needs:* Mathlib `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.fromBlocks`, `Matrix.map`, `Matrix.mulVec_surjective_iff_exists_right_inverse`.

**Checks.**

- *An example.* V = {1, 2} with labels a and b, k = (1 1) and p = (1 0): [k; p] has determinant −1, so it is a formula over every R.
- *Surjectivity excludes a zero row.* Over a ring R ≠ 0, k = 0 with one equation is not part of any formula. Over the zero ring every pair (k, p) is one.

(LSABC26, RM/Definable.lean: PPFormula, box, relabel, rows, surjective_eqn, infComap and mapSup.)

### 8.2 Values of labelled formulas

Let σ : R → S be a ring map, N a strict calculus over S whose arity one has a least subspace, and U = (U_a), a ∈ T, subspaces of arity one of N. The value of a labelled formula w over R is w(U) = σ(p)((∏_(v∈V) U_λ(v)) ∩ ker σ(k)), a subspace of arity ι (3.4(b)). Prove:

- (a) The box formula of a has the value ∏_i U_a(i). Moreover (tw + w′)(U) = σ(t)w(U) + w′(U) and (w ∩ t⁻¹w′)(U) = w(U) ∩ σ(t)⁻¹w′(U). The relabelling of w by f : T → T′ has at a family U′ indexed by T′ the value of w at U′∘f. A formula over O, carried to R along O → R, has along τ : R → S the value of w along τ∘(O → R).
- (b) With X = ∏_(v∈V) U_λ(v): val₀ w(U) = val₀ σ([k; p])X − val₀ σ(k)X.
- (c) The formula of 8.1, Checks, has the value U_a ∩ U_b.

Lean: `CalculusData.IsFormulaValue`, the statement that an object is the value w(U), with the box and the least subspaces given by their properties (3.2(b) and 3.4).

Route:

- (a) Without equations the kernel condition is void. Let X and X′ be the boxes of the labels of w and w′. The box of V ⊔ V′ is X ⊕ X′ (3.2(d)), and σ acts blockwise. By 3.5(c), (X ⊕ X′) ∩ ker diag(σk, σk′) = (X ∩ ker σk) ⊕ (X′ ∩ ker σk′), and 3.5(a) gives (tw + w′)(U). For w ∩ t⁻¹w′, the kernel of the stacked equations is that of diag(σk, σk′) intersected with that of σ(tp | p′) (3.4(c)), and 3.5(b) gives the value.
- (b) 4.6(d).
- (c) [k; p] is invertible, and the value is the set of the x₁ ∈ U_a with −x₁ ∈ U_b, which is U_a ∩ U_b.

*Needs:* §§3.2, 3.4, 3.5, 4.6 and 8.1.

**Checks.**

- In the normalised field calculus of 𝔽₂², with U_a = 𝔽₂·(1, 0) and U_b = 𝔽₂·(1, 1), the formula of (c) has the value 0 = U_a ∩ U_b.
- *Normal forms of lattice words.* For a lattice word e over generators Λ, with normal-form data (g; k; p) (RealisationOfMatrixRankFunctionals §§2.1 and 2.3), (V, E, g, k, p) is a labelled formula over R with labels in Λ. In the dimension module of a finite-mass system of positive mass (6.2(b)), its value along the identity at U is e(U), by RealisationOfMatrixRankFunctionals §2.3.
- *Free variables ∅.* A formula with free variables ∅ has as value the one subspace of arity ∅.

(LSABC26, RM/Definable.lean: eval, eval_box, eval_mapSup and eval_infComap; the value of the example is given there in the docstring of PPFormula. Part (b) is RM/Dimension.lean, dim_map_infKer, read through formulas.)

### 8.3 Definable subspaces

Let M be a strict calculus over R whose arity one has a least and a greatest subspace, and 𝒰 a set of subspaces of arity one. The subspaces *definable from 𝒰* form the least family of subspaces of all arities that contains 𝒰 and ⊥, ⊤ of every arity, and contains tA + B and A ∩ t⁻¹B with A and B, for every matrix t over R. Lean: `CalculusData.IsDefinableSubspace`. Prove:

- (a) The definable subspaces contain the images, kernels and preimages of their members, their finite joins and finite meets (the empty join ⊥, the empty meet ⊤), and their products, direct sums, boxes and powers.
- (b) Through 5.1, the subspaces definable from 𝒰 are exactly the members of the family generated by 𝒰 in the submodule system of points (ContinuousRankLatticesAndFiltrations §9.4). Hence they form a submodule system on W, and have the normal form p(∏_(j) U_j ∩ ker k) of ContinuousRankLatticesAndFiltrations §9.4(a), with U_j ∈ 𝒰 ∪ {W}.

Route:

- (a) tA = tA + ⊥, A ∩ ker t = A ∩ t⁻¹⊥, t⁻¹B = ⊤ ∩ t⁻¹B, A ⊔ B = 1A + B and A ⊓ B = A ∩ 1⁻¹B. Finite meets follow by induction from ⊤. A product is the finite meet of the preimages p_j⁻¹A_j (3.2, 3.4).
- (b) The generated family contains 𝒰, 0 = points(⊥) and W^ι = points(⊤), and it is closed under both operations (an image plus a sum; a preimage meeting a member). Conversely the definable family contains 𝒰 and 0 and is closed under ∩, +, images and preimages, by (a). Both are least.

*Needs:* §§3.2, 3.4 and 5.1; ContinuousRankLatticesAndFiltrations §9.4.

**Checks.**

- In the field calculus of K^n with n = 1, every subspace is definable from ∅, as an image t⊤.
- *Not every subspace is definable.* In the normalised field calculus of 𝔽₂², the subspaces definable from ∅ are exactly the A × A. They contain ⊥ and ⊤, are closed under both operations because t acts on the two copies separately, and A × A = t⊤ for t with image A. So in arity one only 0 and 𝔽₂² are definable from ∅.
- In the ℤ/4 calculus, the subspaces of arity one definable from ∅ are 0, 2·(ℤ/4) and ℤ/4, the least system of ContinuousRankLatticesAndFiltrations §9.4, Checks.

(LSABC26, RM/Definable.lean: IsDefinableFrom and its lemmas map, infKer, comap, sup, inf, iInf, pi, directSum and box. Part (b) is this roadmap's.)

### 8.4 Exact maps, values and definability

Let M and N be strict calculi over R whose arity one has a least subspace. Prove:

- (a) For every exact map φ : M → N, every ring map σ : O → R and every labelled formula w over O: φ(w(U)) = w(φU), where φU is the family of the φU_a. No condition on φ⊥ is needed.
- (b) Suppose M and N also have greatest subspaces, and let φ : M → N be exact with φ⊥ = ⊥ and φ⊤ = ⊤. If φ(𝒰) ⊆ 𝒱, then φ maps the subspaces definable from 𝒰 to subspaces definable from 𝒱. If every member of 𝒱 is φU for some U ∈ 𝒰, then every subspace definable from 𝒱 is φA for some A definable from 𝒰.

Route:

- (a) φ commutes with tA + B and A ∩ t⁻¹B (7.3(b)) and with products (7.1(b)). Put Z = φ(⊥₁). Then φ(⊥_ι) = Z^ι, and Z lies in every φU_a by monotonicity. So φ(w(U)) = σ(p)(φX ∩ σ(k)⁻¹Z^E) + Z^ι, where X is the box of the labels. Let s be a right inverse of [k; p] over O (8.1), and take x ∈ φX with σ(k)x ∈ Z^E and z ∈ Z^ι. Then u = σ(s)(−σ(k)x, z) lies in Z^V ⊆ φX, with σ(k)u = −σ(k)x and σ(p)u = z. So x + u lies in φX ∩ ker σ(k) and has image σ(p)x + z. The value is therefore σ(p)(φX ∩ ker σ(k)) = w(φU).
- (b) Induction on definability, using φ⊥ = ⊥, φ⊤ = ⊤ and 7.3(b). For the second claim, run the same induction on the side of 𝒱.

*Needs:* §§3.2, 3.4, 7.1, 7.3, 8.1, 8.2 and 8.3.

**Checks.**

- *(a) for a map that moves ⊥.* For φ : A ↦ A × 𝔽₂^ι of 7.3, Checks, with K = 𝔽₂, the formula of 8.1, Checks, and U_a = U_b = 0: both sides of (a) are 0 × 𝔽₂.
- *(b) needs φ⊥ = ⊥.* For the same φ, ⊥ is definable from ∅ in the field calculus of 𝔽₂. Its image 0 × 𝔽₂ is not of the form A × A, so it is not definable from ∅ in the field calculus of 𝔽₂² (8.3, Checks), although φ(∅) = ∅.

(LSABC26, RM/Dimension.lean: Hom.app_eval, IsDefinableFrom.app and IsDefinableFrom.exists_app_eq, stated there for maps of rank modules. That (a) holds for every exact map is this roadmap's.)

### 8.5 Clearing denominators

Let R be the localisation of O at a submonoid (Mathlib `IsLocalization`), N a strict calculus over R whose arity one has a least and a greatest subspace, and U = (U_a), a ∈ T, subspaces of arity one of N. Let 𝒰 be a set of subspaces of arity one such that every member of 𝒰, and ⊥ and ⊤ of arity one, are among the U_a. Prove that every subspace of N definable from 𝒰 is the value w(U) of a labelled formula w over O, along the structure map O → R. Lean: `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace`.

Route: induction on definability (8.3).

- A member of 𝒰 is some U_a, the value of the box formula of one variable labelled a.
- ⊥ of arity ι is ∏_i ⊥ (3.4(a)), with ⊥ = U_z for some z: the value of the box formula of the constant label z. ⊤ likewise.
- For tA + B with A = w(U), B = w′(U) and t over R, take a common denominator: some c in the submonoid and a matrix t′ over O have t′ = c·t over R (Mathlib `IsLocalization.exist_integer_multiples_of_finite`). The image of c is a unit of R (`IsLocalization.map_units`). So (t′w + w′)(U) = (ct)A + B = tA + B, by 8.2(a) and 3.3(c). A ∩ t⁻¹B likewise.

*Needs:* §§3.3, 3.4, 8.2 and 8.3; Mathlib `IsLocalization`, `IsLocalization.exist_integer_multiples_of_finite`, `IsLocalization.map_units`.

**Checks.**

- *The fraction field of a domain.* For O a domain and R = Frac(O) (Mathlib `IsFractionRing`), this is the statement for the field of fractions. In the field calculus of ℚ, the line ℚ·(1, 1/2) of ℚ² is the value of a formula over ℤ with one variable labelled by ⊤ and output column (2, 1)ᵀ, to which two variables labelled by ⊥ with the identity columns are added so that [k; p] is surjective.
- *The localisation is needed.* ℚ(√2) is not a localisation of ℤ. In the field calculus of ℚ(√2), the line spanned by (1, √2) is definable from ∅, as the image of ⊤ under that column. The value of any formula over ℤ with labels ⊥ and ⊤ is spanned by rational vectors: it is the image under a rational matrix of a coordinate subspace cut by rational equations. The line through (1, √2) is not, since √2 ∉ ℚ.
- *Degenerate localisations.* For R = O, the localisation at {1}, the formulas are over R itself. Localising at a submonoid that contains 0 gives the zero ring, where each arity has one subspace (2.4, Checks).

(LSABC26, RM/Definable.lean, PPFormula.exists_eval_eq, for the field of fractions of a domain and a rank module; Lib/LinearAlgebra/Denominator/FractionField.lean, Matrix.exists_mapAlgebraMap_eq_smul; RM/Operations.lean, mapSup_smul_of_isUnit and infComap_smul_of_isUnit. The generality over a localisation and over a strict calculus with ⊥ and ⊤ is this roadmap's.)

### Examples

The formula k = (1 1), p = (1 0) and its value U_a ∩ U_b; the normal forms of lattice words; definable subspaces of the field calculi and the ℤ/4 calculus; A ↦ A × 𝔽₂^ι and definability; clearing denominators from ℚ to ℤ, and its failure for ℚ(√2).

### Dependencies

8.1 uses Mathlib's matrices only. 8.2 uses 3.2, 3.4, 3.5, 4.6 and 8.1. 8.3 uses 3.2, 3.4, 5.1 and ContinuousRankLatticesAndFiltrations §9.4. 8.4 uses 3.2, 3.4, 7.1, 7.3 and 8.1–8.3. 8.5 uses 3.3, 3.4, 8.2 and 8.3. The second Check of 8.2 also uses 6.2 and RealisationOfMatrixRankFunctionals §§2.1 and 2.3.

## Downstream consumers

- DimensionModulesAndDefinableSubspacesPartII continues this roadmap, with numbering that continues it: the extension of formula values with dense range to a reduction, the completion of a submodule calculus, reductions from values on generators, subquotients and change of scalars, and log-volume functions of labelled formulas with their realisation. It builds on 1.1–1.3, 2.1, Layers 3–6, 7.1–7.3 and Layer 8; its log volumes use labelled formulas and their values (8.1–8.2), subspaces and distances (Layer 3, 4.1) and exact maps (7.3).

## Scope and ownership

This roadmap owns:

- submodule calculi, their preorder, pseudometric and products, and the contraction of the two operations;
- strict calculi, covers, chains of covers and the filter of almost all chains, compatible families, the module of points and the representation theorem;
- subspaces of a strict calculus, their lattice and products, the rules of calculation, least and greatest subspaces from arity one, and the three block identities;
- the relative values of the subspace lattices of a strict calculus as relative ranks of a positive valuation, the identification of d with the rank distance, the characterisation of these lattices as real-valued lattices by completeness of the calculus, the relative codimension bound, the exchange inequality, the codimension count with a well-founded relation, the product bounds, the mass formula and the dimension formulas relative to the least subspace;
- the passage between strict calculi with least and greatest subspaces and strict measured systems of finite mass, in both directions;
- dimension modules and their identification with finite-mass systems of mass one, in both directions and up to a rank-preserving isomorphism;
- lax maps, reductions and exact maps along a ring map, and their comparison with the lax and rank-preserving morphisms of finite-mass systems;
- labelled formulas, their operations and values, definable subspaces, transport by exact maps, and clearing denominators over a localisation.

Stated elsewhere and used here, not restated:

- ContinuousRankLatticesAndFiltrations: real-valued and continuous rank lattices and their completeness and complete-lattice structure (§§1.1 and 1.3); submodule systems, their constructions, morphisms and generated families (§§9.1–9.4); measured and finite-mass systems with their rules, rank–nullity, rank formulas and distinguished lattices (§§10.1–10.3); rank-preserving morphisms (§12.1) and lax morphisms (§12.4(a)). Above, 4.1(e) shows that complete strict calculi give real-valued lattices. 4.6 states for every strict calculus with ⊥ and ⊤ the rank formulas that its §10.2 states for finite-mass systems; completeness is not used there, and 6.2 identifies the two for dimension modules.
- ContinuousRankLatticesAndFiltrationsPartIII: isotone and positive valuations on lattices (its Conventions), the rules of relative rank (§2.1), the rank pseudometric with the contraction of monotone maps (§2.2), metric lattices (§3.1), and the equivalence of real-valued lattices with metric lattices whose metric is complete (§4.1). Above, 4.1 shows that val is a positive valuation on the subspaces of each arity whose rank distance is d, and applies these sections; the rules of rel, the metric, the contraction of monotone maps and the completeness criterion are stated there and not here.
- RealisationOfMatrixRankFunctionals: lattice words and their normal forms (§§2.1 and 2.3), compared with labelled formulas in a Check of 8.2; ranks of column spans and Sylvester matrix rank functions (§§6.3 and 6.4(a)), compared with the dimension of images in a Check of 6.1. Its normal forms are labelled formulas over a single ring, valued in a submodule system; 8.2 values formulas along a ring map in any strict calculus with ⊥.
- LatticeSystemsWithRealScalingAndPlaces: lattice systems (§§3.1 and 3.2), whose lattices form a strict calculus (2.1, Checks).
- Mathlib: submodules, their images, preimages and quotients, matrices and their block forms, filters, pseudometric spaces and completeness, Lipschitz maps, Galois connections, well-founded relations and localisations.

Outside this roadmap:

- the completion of a calculus, extension from formula values, reductions from generators, subquotients and log-volume functions, which belong to DimensionModulesAndDefinableSubspacesPartII. ContinuousRankLatticesAndFiltrations §§11.6 and 12.3 own the completion and the sub-quotients of measured systems with an ambient module;
- places of lattice systems, which belong to LatticeSystemsWithRealScalingAndPlaces (Layer 12); here its lattices are only an example of a strict calculus (2.1, Checks).

Roadmaps and libraries that use nearby words own other objects:

- VonNeumannAlgebras, Layer 7, defines a dimension of the normal Hilbert modules of a finite factor. It has no matrices over a commutative ring and no relative images or preimages.
- Equipments, §§3.4 and 4.1, treats relations between types, restricted and extended along maps. The points of a subspace of arity ι ⊔ κ form such a relation between W^ι and W^κ, but a calculus keeps only some submodules and gives each a value.
- LogicAndDefinabilityInNumberTheory and Mathlib `FirstOrder.Language` and `Set.Definable` treat first-order definability. The labelled formulas here are positive primitive formulas written as data, and definable subspaces are not instances of those declarations.
- The completed roadmap AlgebraicCodingTheory takes a linear code on ι over a finite field F to be a subspace of F^ι; the field calculus of F is the family of all of them.
- ContinuousRankLatticesAndFiltrationsPartIII, §6.1, owns the val-preserving maps between continuous rank lattices. For dimension modules, a reduction along the identity is such a map in each arity, by 6.2 and 7.4(a); 7.4(a) asks neither completeness nor values in [0, #ι].

## Exact supplier contracts

### From Mathlib

- `Algebra/Module/Submodule/Map.lean`: `Submodule.map`, `Submodule.comap`, `Submodule.gc_map_comap`, `Submodule.map_comp`, `Submodule.comap_inf`, used in 2.4 and 3.4.
- `LinearAlgebra/Span/Defs.lean`: `Submodule.mem_sup`, used in 2.4 and 3.1; `LinearAlgebra/Span/Basic.lean`: the `IsModularLattice` instance on submodules, used in 3.1.
- `LinearAlgebra/Quotient/Defs.lean`: `Submodule.mkQ`, `Submodule.mkQ_surjective`, used in 2.3.
- `Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromRows`, `Matrix.fromCols`; `Data/Matrix/Block.lean`: `Matrix.fromBlocks`; used in the Conventions and in 3.5 and 8.1.
- `LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mulVec_surjective_iff_exists_right_inverse`, for a matrix over a commutative ring with finite index types, used in the Conventions and in 8.1 and 8.4.
- `LinearAlgebra/Matrix/Module.lean`: the scoped instance `Matrix.Module.matrixModule` of square matrices on ι → W, which the action of the Conventions extends to rectangular matrices.
- `Matrix`, `Matrix.mulVec`, `Matrix.map`, used throughout; `LinearAlgebra/Matrix/Defs.lean`: `Matrix.of`, for the coordinate inclusions and projections of the companion Lean file.
- `Algebra/Module/Pi.lean`: `LinearMap.pi`, `LinearMap.proj`, the matrix action `matrixAct` of the companion Lean file.
- `ENNReal`, `ENNReal.ofReal`, `ENNReal.toReal`: the relative sizes of 6.2 in the companion Lean file.
- `Order/Filter/Defs.lean`: `Filter`, `Filter.NeBot`, `Filter.Eventually`; `Order/Filter/AtTopBot/Defs.lean`: `Filter.atTop`; used in 2.2 and 2.3.
- `Topology/MetricSpace/Pseudo/Defs.lean`: `PseudoMetricSpace`; `Topology/UniformSpace/Cauchy.lean`: `CompleteSpace`; `Topology/EMetricSpace/Lipschitz.lean`: `LipschitzWith.uncurry`, `LipschitzWith.uniformContinuous`; `Topology/MetricSpace/Pseudo/Pi.lean`: `dist_le_pi_dist`; used in 1.2 and 4.4.
- `Order/GaloisConnection/Defs.lean`: `GaloisConnection`, used in 3.4.
- `Order/WellFounded.lean`: `WellFounded.has_min`, used in 4.3.
- `RingTheory/Localization/Defs.lean`: `IsLocalization`, `IsLocalization.map_units`; `RingTheory/Localization/Integer.lean`: `IsLocalization.exist_integer_multiples_of_finite`; `RingTheory/Localization/FractionRing.lean`: `IsFractionRing`; used in 8.5.
- `ModelTheory/Definability.lean`: `Set.Definable`, named in the Scope only.

### From Tau Ceti

Nothing. The pinned Tau Ceti has no submodule calculus, submodule system, rank function on modules or positive primitive formula; its rank functions are those of matroids, the ranks of projective modules, and the strictly monotone modular rank with values in ℕ on a lattice of `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`), which carries no matrices and no relative images or preimages.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §1.1: real-valued lattices with conditions (i)–(iv), and continuous rank lattices, used in 4.1(e) and 6.2.
- §1.3: part (b), least upper bounds of directed sets with val bounded above and their values, used in 4.1(e); part (d), the complete-lattice structure of a continuous rank lattice, used in 6.2.
- §9.1: submodule systems, used in 5.1, 5.3 and 6.2. Assumed: Sub(ι) contains 0 and is closed under ∩, +, images and preimages under matrices over R, for all arities.
- §9.2: direct sums, products of factors of one arity, and powers of distinguished subspaces, used in 5.1.
- §9.3: morphisms of submodule systems, used in 6.2(c) and 7.4(c).
- §9.4: the family generated by a set of one-coordinate distinguished subspaces, which is a submodule system, and its normal form, used in 8.3.
- §10.1: measured systems with axioms (i)–(iv), completeness, strictness, finite-mass systems, the triangle inequality of rel, rel(tA, tB) ≤ rel(A, B), rel(t⁻¹A′, t⁻¹B′) ≤ rel(A′, B′), and completeness of δ in a strict complete measured system; used in 5.2, 5.3 and 6.2, and in the third Check of 2.1.
- §10.2: rank–nullity in every measured system, and the rank formulas of finite-mass systems, used in 5.3 and 6.2.
- §10.3: the distinguished lattices of a finite-mass system as continuous rank lattices, with images commuting with joins and preimages with meets, used in 6.2.
- §12.1: rank-preserving morphisms, used in 6.2(c) and 7.4(c), and in a Check of 6.2.
- §12.4: part (a), lax morphisms of finite-mass systems, used in 7.4(c).
- The companion Lean file restates the definitions of the matrix action, of §9.1 and of §10.1 with identical bodies, as `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem`.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- Conventions: isotone and positive valuations, and metric lattices, used in 4.1.
- §2.1: the rules of relative rank for an isotone valuation (nonnegativity, rel(a, b) = val(a ⊔ b) − val(b), the triangle inequality, monotonicity in each argument), used in 4.1, 4.2 and 4.3.
- §2.2: parts (a), d = rel + rel, and (h), the contraction of the rank distance by a monotone map that does not increase val(a ⊔ b) − val(a ⊓ b), used in 4.1 and, through 4.1(d), in 7.2.
- §3.1: a modular val is strictly increasing exactly when its rank distance is a metric; part (b), rel(a, b) = 0 exactly when a ≤ b; used in 4.1.
- §4.1: a metric lattice is a real-valued lattice exactly when its metric is complete, used in 4.1(e).

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- §§2.1 and 2.3: lattice words, their values and their normal-form data (g; k; p) with [k; p] right-invertible, used in a Check of 8.2.
- §§6.3 and 6.4(a): in a measured system with rel(W, 0) < ∞, the ranks of column spans form a one-sided labelled functional, which with one label and value 1 at (1) is a Sylvester matrix rank function; used in a Check of 6.1.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- §§3.1 and 3.2: lattice systems, their axioms (L1)–(L7), the log index ind, its strict increase, its values ind(shift_s A) = ind(A) + s·#ι on shifts with ind(o^ι) = 0, and the formula ind(A) − ind(B) = rel(A, B) − rel(B, A), used in a Check of 2.1.

## References

- [LSABC26] L. Sernau (repository owner), with Claude; proof credited to L. Alpöge et al., with Claude. *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, a rewriting of the Lean proofs of the release of Alpöge et al., GitHub repository lsernau/abc-lean, commit 6b1a33c, 2026; machine-written and unrefereed. Files src/New/Foundations/RankModule/Premodule.lean, Points.lean, Defs.lean, Operations.lean, Products.lean, Continuity.lean, Dimension.lean, Hom.lean and Definable.lean; src/Lib/LinearAlgebra/Denominator/FractionField.lean; src/Lib/ValuedLattice/Basic.lean. Locators only.
- [Li21] H. Li, *Bivariant and extended Sylvester rank functions*, J. Lond. Math. Soc. (2) 103 (2021), 222–249; arXiv 1901.07158v2, whose numbering is used. Definition 2.2, p. 4; classical comparison for 6.1.
