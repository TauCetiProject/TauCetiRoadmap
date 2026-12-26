# Roadmap: rank tests and block approximation

**Summary.** A tuple over a field k is a finite-dimensional space with an endomorphism for each letter of an alphabet. Over a repertoire of small templates, a tuple is approximable with error e, the block approximation of the title, if it is built from the templates by direct sums, by passing from finitely many copies of a tuple to the tuple, by agreement on a subspace of codimension at most e times the dimension, and by degenerating extensions to the direct sums of their ends. Approximable letters cannot drive rank tests: matrices built from them, reading each cell of an integer array once, cannot tell arrays with zero row sums from charged arrays by their rank. The obstruction is geometric: under a price system on the Euclidean plane, products of operators in approximable letters are cheap to carry along a thin strip, and the shear of a finite abelian group, adding one register to another, is not.

The headline theorems:

- *Normal form.* Some direct sum of finitely many copies of a tuple approximable with error e lies, at finite depth, in the closure under punctured lines of the tuples e-near direct sums of templates. Hence a property of letters that holds for small-rank perturbations of retracts of copies of one tuple of dimension at most three times the repertoire size, and passes from punctured lines to their centres, holds for some direct sum of copies of any approximable letters.
- *Recipe exclusion.* Let k be an infinite field carrying a price system on the Euclidean plane, G a finite abelian group with log₂|G| ≥ 1000 and S a nonempty finite set. Take a product of ℓ stages Σ_j M(i, j) ⊗ T(i, j), with M(i, j) on S × G and T(i, j) on G, the letters M approximable with error δ over a repertoire of size at most w, where w ≥ 1, 3w ≤ |G|^(1/1000) and ℓδ ≤ 2^(−2000). Composed with any R ⊗ 1, it differs from the shear of G, extended by the identity on S, by a matrix of rank more than 2^(−2000)·|S|·|G|². This holds over every field of characteristic 0.
- *Testers.* Over a field with the recipe exclusion, fix 0 ≤ α < 1, D, K₀ and r. For large primes n, no program reading each cell of r rows of n² integers once, with at most n^D workspace states and letters light at (K₀, n), has rank fraction at least 1 − n^(−10) on arrays with zero row sums and at most α on arrays whose rows sum to fixed multiples of one integer d with 0 < |d| < 2^n.
- *Detectors.* If the recipe exclusion holds over an algebraic closure of k, then for every detector test over a finite-dimensional commutative k-algebra, every gap δ > 0, every exponent K₀ bounding the vault and the lightness of the letters, and every n₀, some n ≥ n₀ admits no working detector whose letters act on a nonempty set.

SpectralPointsOfPlacedTensors supplies price systems, through which a matrix whose rows and columns sit at points of the plane receives a cost; ArithmeticTensorPricesPartII, a price system on the Euclidean plane over every field of characteristic 0; Tau Ceti, the arrow extensions of quiver representations with their classification, from which the line degenerations below are built, together with Kronecker products of finite families and rank lemmas; Mathlib, ranks, multilinear maps and tensor powers. Euclidean price systems in prime characteristic are the subject of PlanarPricesInPositiveCharacteristic, which this roadmap does not use: in prime characteristic its exclusions keep the recipe exclusion as a hypothesis. RankTestsAndBlockApproximationPartII, on extracting approximable tuples from codes, would build on the tuples and approximability of the first layer.

## How to read the build

Layer 1 below sets up tuples, nearness, approximability, linear contexts, base change, lightness and the ranks of Kronecker products and block sums. Layer 2 treats programs that read each cell once, and Layer 3 the line closure, packing and propagation. Layers 4 and 5 give costs of matrices under a price system, strips and the shear. Layer 6 proves the recipe exclusion and the impossibility of reading messages by rank. Layer 7 builds the book of an affine plane and excludes testers. Layer 8 defines detectors and compresses a working detector into a tester. The price input enters only in Layers 4–5, 6.1(d) and 6.2(a); every later statement takes the recipe exclusion, a statement about matrices alone, as its hypothesis.

## Conventions

- **Fields.** k is a field, arbitrary unless a statement says otherwise. Statements that need k infinite or algebraically closed say so. k(X) is the rational function field (Mathlib `RatFunc`) and k̄ an algebraic closure (Mathlib `AlgebraicClosure`).
- **Finite sets and bits.** For a finite set X, #X is its number of elements and bits X = log₂ #X, with bits X = 0 for X empty (the value of Mathlib's `Real.logb` at 0). Then bits(X × Y) = bits X + bits Y for X and Y nonempty; for X empty and #Y = 4 the left side is 0 and the right side 2. [n] = {0, …, n − 1}. Lean: `bits`.
- **Matrices.** A matrix on a finite set M is an M × M matrix over k. The rank fraction of m is ρ(m) = rank m / #M, with ρ = 0 when M is empty (Lean: `rankFrac`). ⊗ is the Kronecker product, indexed by pairs: (A ⊗ B)((x, x′), (y, y′)) = A(x, y)·B(x′, y′). 1_X is the identity on X. The matrix of a map f of finite sets sends the basis vector e_x to e_f(x), so its entry at (y, x) is 1 exactly when y = f(x), and the matrix of f ∘ g is the product of the matrices of f and of g. A ring homomorphism acts on matrices entrywise, and ranks over a field do not change under a homomorphism to another field (Tau Ceti `Matrix.rank_map`).
- **Letters with the identity.** For an alphabet Λ, Λ* is Λ with one more letter ∗. Letters L : Λ → matrices are extended to Λ* by L(∗) = 1.
- **The tolerance.** τ = 2^(−2000). Lean: `tolerance`.
- **The plane.** ℝ² is `EuclideanSpace ℝ (Fin 2)` with the Euclidean distance; (x, y) is the point with coordinates x and y.
- **Prices.** Placed tensors, restriction, labels Δ_S(q), wires E_ab(q), prices, price systems, their shared-bit price δ and the value of a price system at a placed tensor are those of SpectralPointsOfPlacedTensors (its Conventions and §§1.2, 1.3, 4.1 and 5.1). A price system on ℝ² has the Euclidean distance as its wire pseudometric, by its definition. Prices are in bits.
- **Universes.** Tuples, repertoires and alphabets live in `Type`, as in the library.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests unless they say otherwise. Its Price K S is the dual-test price of ArithmeticTensorPricesPartII §8.4. Its class Prices.Existence (SpectralPrices/Spec.lean) asserts a dual-test price on the plane with Euclidean wires over every field of prime characteristic, and its exclusions assume that class and prime characteristic. Here the hypothesis is a price system (4.1), and no statement uses the characteristic. Its Catalog is a repertoire (1.1), its LowRank r M means rank M ≤ r, its frac is ρ, its back is bk of 5.3, and its class Coding.Theorem asserts, for every algebraically closed field of prime characteristic, the conclusion of 8.7(b) for a nonempty I and with n chosen after C and the test D; 8.7(b) gives that assertion over each such field that has the recipe exclusion.
- **Sources and routes.** Every route below is written out from cited statements and earlier sections. The library is machine-written and unrefereed. It proves each statement at its locator in the library's form, and no statement rests on it. 1.6, 3.1 beyond tuples, the symmetry of nearness in 1.2, the base change of lightness in 1.7, 5.3 beyond groups of exponent 2, 6.2(b)–(c) and 8.3 have no counterpart in the library: their statements and routes are given here in full. The manuscript OAI26TCD is compared with this roadmap in Scope and ownership, and no statement rests on it.
- **Formal statements.** The companion Lean file states the headline theorems against the pinned Mathlib and Tau Ceti, in the namespace of this roadmap: 3.3, 3.5, 6.2(a)–(c), 6.3, 7.3, 8.7(a) and 8.7(b), with the definitions they need; each declaration is named at its section. There a tuple bundles a finite-dimensional vector space with its operators (`Tuple`), a repertoire is a family of tuples indexed by {0, …, m − 1} (`Repertoire`), the letter ∗ of Λ* is `none` in `Option Λ`, and the recipe exclusion of 6.2 is a proposition about k (`RecipeExclusion`). Price systems are SpectralPointsOfPlacedTensors' `PriceSystem` on `EuclideanSpace ℝ (Fin 2)`, restated in the Lean file under its name there, with `IsNonzero`, `label`, `pad` and `IsPrice`; a roadmap file imports no other. The other targets are not restated there: 1.4–1.6, 2.2, 2.3, 3.1, 7.1 and 8.3–8.6 are steps towards the headline theorems, and so are the costs of Layers 4 and 5 and the excess bound of 6.1(d); 8.7(c) is 8.7(b) with 6.2(a) and 6.2(c). A general layout of 4.2 may put several registers of a matrix at one site of the plane, which needs the grouping of legs of SpectralPointsOfPlacedTensors (its §1.1), which neither library has. The excess of 5.1, on which 5.4 and 6.1(d) rest, needs no grouping: its four registers sit one at each of four distinct points. The consequence of these costs, 6.2(a), is stated.

## Layer 1: Tuples and approximation over a repertoire

This layer sets up the objects that every later layer handles: tuples, nearness, approximability over a repertoire, and the operations under which approximability is stable.

### 1.1 Tuples, maps and short exact sequences

Define, for an alphabet Λ (any type): a *tuple* t on Λ over k is a finite-dimensional k-vector space V_t with an endomorphism op_t(a) for each letter a. A map of tuples t → u is a k-linear map f : V_t → V_u with f ∘ op_t(a) = op_u(a) ∘ f for every letter a. An isomorphism t ≅ u is a bijective map. A short exact sequence t → u → v is a pair of maps f : t → u and g : u → v with f injective, g surjective and ker g = im f. The product Π_i t_i of a finite family has space Π_i V_(t_i) and the operators acting coordinatewise; t × u is the product of two, and t^I the product of copies of t over a finite set I. The tuple of letters L : Λ → matrices on a finite M has space k^M and operators L(a). A *repertoire* C on Λ is a finite family of tuples on Λ, its templates; its size is the sum of their dimensions. Lean: `Tuple`, with `Tuple.ofMatrices`, `Tuple.pi`, `Tuple.prod`, `Tuple.copies` and `Tuple.ShortExact`; `Repertoire` and `Repertoire.size`.

Prove:

- ≅ is an equivalence relation. Products of termwise isomorphic families are isomorphic, and copies of a short exact sequence form a short exact sequence.
- *Reindexing.* If L(a)(x, y) = L′(a)(e(x), e(y)) for a bijection e : M → N and every letter a, the tuples of L and L′ are isomorphic. Every tuple is isomorphic to the tuple of the matrices of its operators in a basis of V_t.
- *Copies.* (t^J)^I ≅ t^K for every bijection I × J → K, and the tuple of the letters 1_R ⊗ L(a) is isomorphic to (tuple of L)^R.
- *Modules.* Tuples on Λ are the finite-dimensional modules over the free algebra on Λ (Mathlib `FreeAlgebra`), the operators being the actions of the generators, and maps of tuples are module maps. A tuple is a representation of the quiver with one vertex and one loop for each letter; for Λ finite, these are the representations of QuiverRepresentations §1.1, through its equivalence of representations with modules over the path algebra, which for this quiver is the free algebra on Λ.

Locator: OAI26lib, Approx.lean (Tuple, ofMatrices, Catalog, Catalog.size, Tuple.pi, Tuple.copies, Tuple.Iso, Tuple.SES), MatrixTuples/Base.lean (Iso.symm, Iso.trans, Iso.pi, SES.copies, iso_reindex, Tuple.reg, Tuple.iso_reg), MatrixTuples/Border.lean (Tuple.flatten) and MatrixTuples/Pack.lean (iso_repeat).

*Needs:* Mathlib `Module.Finite`, `Module.finBasis`, `FreeAlgebra.lift`, `Matrix.mulVecLin`, `Matrix.kronecker`.

**Checks.**

- *Empty alphabet.* For Λ empty a tuple is a finite-dimensional space, and two tuples are isomorphic exactly when their dimensions agree.
- With M = {0, 1} and one letter, the tuples of the matrices with a single entry 1 at (0, 1) and at (1, 0) are isomorphic by the swap of indices. The zero matrix gives a tuple isomorphic to neither, since its operator has rank 0 and theirs rank 1.

### 1.2 Nearness

Define: for a real δ, t is δ-near u if there are a linear isomorphism f : V_t → V_u and a subspace S ⊆ V_t such that f(op_t(a)v) = op_u(a)f(v) for every letter a and every v ∈ S, and dim V_t ≤ dim S + δ·dim V_t. S need not be invariant under the operators. Lean: `Tuple.Near`.

Prove:

- Isomorphic tuples are 0-near, and δ-near implies ε-near for ε ≥ δ.
- *Composition.* If t is δ-near u through (f, S) and u is ε-near v through (f′, S′), then t is (δ + ε)-near v through f′ ∘ f and S ∩ f⁻¹(S′), since dim(S ∩ f⁻¹(S′)) ≥ dim S + dim S′ − dim V_t.
- *Products.* Termwise δ-near finite families have δ-near products, through the product of the maps and of the subspaces.
- *Symmetry.* If t is δ-near u through (f, S), then u is δ-near t through f⁻¹ and f(S).
- Near tuples have equal dimensions, and if dim V_t > 0 then δ ≥ 0.

Locator: OAI26lib, Approx.lean (Tuple.Near, Tuple.Near.of_iso) and MatrixTuples/Base.lean (Near.mono, Near.trans, pi_bound, Near.pi). Symmetry is not in the library.

*Needs:* 1.1; Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`.

**Checks.**

- *Negative error.* A tuple of positive dimension is δ-near another only for δ ≥ 0, since dim S ≤ dim V_t.
- *Large error.* For δ ≥ 1 any two tuples of equal dimension are δ-near, with S = 0. So nearness says something only for δ < 1.
- *A non-invariant subspace.* On one letter, let J_m (m ≥ 2) be the nilpotent Jordan block with J_m e_i = e_(i+1) for i < m and J_m e_m = 0. J_m is (1/m)-near J_(m−1) ⊕ J_1, through the identity and the span of all basis vectors except e_(m−1). The two operators agree on that span, which has dimension m − 1, and m ≤ (m − 1) + m·(1/m). For m ≥ 3, J_m does not preserve the span: it sends e_(m−2) to e_(m−1). For m = 2 the span is the line through e_2, which J_2 sends to 0, so there it is invariant.

### 1.3 Approximability over a repertoire

Define: for a repertoire C on Λ, "t is approximable over C with error e", for real e, is the least family of relations such that:

- every template is approximable with error 0;
- the product of a finite family of tuples, each approximable with error e, is approximable with error e;
- if t^I is approximable with error e for a finite nonempty I, so is t;
- if t is approximable with error e and t is δ-near u, then u is approximable with every error e′ ≥ e + δ;
- if u is approximable with error e and t → u → v is a short exact sequence, then t × v is approximable with error e.

Lean: `Approx`.

Prove: approximability passes to isomorphic tuples, to larger errors and to copies. If t is approximable with error e and dim V_t > 0, then e ≥ 0: by induction over the rules, using 1.2.

Locator: OAI26lib, Approx.lean (App, App.iso, App.mono, App.copies).

*Needs:* 1.1, 1.2.

**Checks.**

- *Empty product.* The zero tuple is the product of the empty family. So it is approximable over every repertoire with every error, negative errors included.
- *Degeneration to the ends.* Over the repertoire whose only template is J_2 on one letter (1.2), the zero operator on k² is approximable with error 0. Indeed the zero tuples on k, with J_2, form a short exact sequence k → J_2 → k, and the last rule gives the product of its ends. Without the last rule it is not approximable with error 0. Along the other four rules the errors of positive-dimensional tuples never decrease, so every positive-dimensional tuple they give with error 0 has some product of copies t^I isomorphic to a product of copies (J_2)^m (1.1). No product of copies of the zero operator on k² is, since its operator has rank 0 and that of (J_2)^m has rank m.

### 1.4 Linear contexts

Define, for a finite alphabet Λ, a finite set I (an auxiliary register), an alphabet Ξ and coefficients c : Ξ × I × I × Λ* → k: the *context* c[t] of a tuple t on Λ is the tuple on Ξ with space V_t^I and op(ξ)(x)_i = Σ_(j ∈ I) Σ_(β ∈ Λ*) c(ξ, i, j, β)·op_t(β)(x_j), where op_t(∗) is the identity.

Prove:

- c[·] carries isomorphisms to isomorphisms, δ-near pairs to δ-near pairs (through the maps and subspaces taken coordinatewise) and short exact sequences to short exact sequences. It commutes with finite products and copies up to isomorphism.
- *Propagation.* Let D be a repertoire on Ξ and b a real with c[τ′] approximable over D with error b for every template τ′ of C. Then c[t] is approximable over D with error b + e whenever t is approximable over C with error e. The route is induction over the five rules of 1.3.
- *Matrices.* For letters L on a finite M, the tuple of the matrices T(ξ) on I × M with T(ξ)((i, x), (j, y)) = Σ_β c(ξ, i, j, β)·L(β)(x, y) is isomorphic to c[tuple of L].

Locator: OAI26lib, MatrixTuples/Lift.lean (liftTuple, Lift.iso, Lift.near, Lift.ses, Lift.pi, Lift.prod, Lift.app, Lift.matrix).

*Needs:* 1.1–1.3.

**Checks.**

- With I a single point i₀, Ξ = Λ and c(ξ, i₀, i₀, β) equal to 1 for β = ξ and 0 otherwise, c[t] = t.
- With c(ξ, i, j, β) = E(i, j) for β = ∗ and 0 otherwise, for a fixed matrix E on I, every operator of c[t] is E acting on V_t^I. So c[t] depends on t only through its dimension m, and it is isomorphic to the tuple with every letter equal to E ⊗ 1_m.

### 1.5 Ranks of Kronecker products and block sums of finite families

Prove, over a field, for a finite family (A_s)_(s ∈ S) of matrices with finite index sets, the empty family included:

- rank of the Kronecker product Π_s A_s (Tau Ceti `Matrix.kroneckerPi`) = Π_s rank A_s;
- for matrices A_s of one format, rank of the block-diagonal matrix of the A_s (Mathlib `Matrix.blockDiagonal`) = Σ_s rank A_s.

In particular rank(A ⊗ B) = rank A·rank B, and rank(A ⊗ B) ≤ rank A·#Y when B has Y as its column set. It is stated here because no roadmap and neither library states it for families: AsymptoticSpectra proves only the two-matrix cases, as lemmas inside the route of its §3.2 on flattening ranks of tensors, while 2.3 and 6.3 need the Kronecker products and block sums of finite families.

Route: write A_s = L_s·R_s through [rank A_s] (Tau Ceti `Matrix.exists_eq_mul_fin_rank`). L_s has a left inverse and R_s a right inverse, as their ranks equal their inner dimension. By Tau Ceti `Matrix.kroneckerPi_mul` the Kronecker product of the A_s factors through the product of the [rank A_s], which bounds its rank by Π_s rank A_s. The products of the one-sided inverses sandwich it to the identity of that size (Tau Ceti `Matrix.kroneckerPi_one`), which bounds the rank from below (Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq`). The range of a block-diagonal matrix is the product of the ranges of its blocks, as in Tau Ceti `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` for two blocks.

Locator: OAI26lib uses both statements, in Decoding/Gang.lean (frac_parallel, through rank_piKronecker) and Decoding/Letters.lean (no_letters, through LowRank.blockDiagonal and LowRank.kronecker).

*Needs:* Tau Ceti `Matrix.kroneckerPi`, `Matrix.kroneckerPi_mul`, `Matrix.kroneckerPi_one`, `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_le_iff_exists_mul_mul_eq`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`; Mathlib `Matrix.blockDiagonal`, `Matrix.rank_submatrix`.

**Checks.**

- *Empty family.* The Kronecker product over the empty family is the 1 × 1 matrix (1), of rank 1, the empty product. The block-diagonal matrix of the empty family has no rows, rank 0, the empty sum.
- The 4 × 4 matrix with four identity blocks of size 2 is the Kronecker product of the all-ones 2 × 2 matrix, of rank 1, with 1_2, of rank 2. Its rank is 2 = 1·2: its last two rows repeat its first two.
- *Non-example.* The rank of an ordinary sum is not the sum of the ranks: diag(1, 0) and diag(−1, 0) have rank 1 each and sum to 0. Placed as the blocks of a block-diagonal matrix they give diag(1, 0, −1, 0), of rank 2.

### 1.6 Base change

Define, for a field extension K/k: the base change t_K of a tuple has space K ⊗_k V_t and operators the base changes of op_t(a) (Mathlib `LinearMap.baseChange`). The base change C_K of a repertoire has the base changed templates; it has the same size, by Mathlib `Module.finrank_baseChange`.

Prove: base change carries isomorphisms to isomorphisms, δ-near pairs to δ-near pairs and short exact sequences to short exact sequences, and commutes with finite products and copies up to isomorphism. Hence, if t is approximable over C with error e, then t_K is approximable over C_K with error e. For letters L on a finite M, the base change of the tuple of L is isomorphic to the tuple of L read over K.

Route: for nearness, the base change of f with the subspace K ⊗ S (Mathlib `Submodule.baseChange`), which has the dimension of S over k. The two K-linear maps f_K ∘ op_t(a)_K and op_u(a)_K ∘ f_K agree on K ⊗ S because their restrictions to S agree. Base change along a field extension preserves injectivity, surjectivity and kernels, since every module over a field is flat. Then induction over the five rules of 1.3.

Locator: no counterpart in OAI26lib; the induction runs over the rules of App (Approx.lean).

*Needs:* 1.1–1.3; Mathlib `LinearMap.baseChange`, `Submodule.baseChange`, `Module.finrank_baseChange`, `Module.Flat.lTensor_preserves_injective_linearMap`.

**Checks.**

- *Degenerate.* For K = k, t_K is isomorphic to t, and the statement is the identity.
- The dimension count is what keeps the error. The base changed subspace has K-dimension dim S, so the inequality dim V_t ≤ dim S + δ·dim V_t is the same inequality over K.

### 1.7 Lightness

Define, for natural numbers K₀ and n and letters L : ℤ × Λ → matrices on a finite M: L is *light at (K₀, n)* if there are one repertoire C of size at most n^(K₀) and one ring automorphism σ of k such that, for every z ∈ ℤ, the tuple a ↦ σ(L(z, a)) is approximable over C with error n^(−30). The repertoire and σ are common to all z, and the approximation is chosen for each z. Lean: `IsLight`, with the junk value 0 of n^(−30) at n = 0.

Prove: if L is light at (K₀, n) over k, then L read over k(X), and L read over an algebraic closure k̄, is light at (K₀, n) there. σ extends to k(X) by acting on coefficients, and to k̄ by Mathlib `IsAlgClosure.equivOfEquiv`, which commutes with the inclusion of k (`IsAlgClosure.equivOfEquiv_algebraMap`). The extension σ′ satisfies σ′(L(z, a)) = σ(L(z, a)) read over the larger field, so 1.6 carries each approximation over.

Locator: OAI26lib, Theorem.lean (Light). The base change is not in the library.

*Needs:* 1.3, 1.6; Mathlib `RatFunc`, `IsAlgClosure.equivOfEquiv`, `IsAlgClosure.equivOfEquiv_algebraMap`.

**Checks.**

- *Constant letters.* If L(z, a) does not depend on z and #M ≤ n^(K₀), then L is light at (K₀, n): take σ the identity and C the single template given by the tuple of L(0, ·), approximable with error 0.
- *Large spectators.* Letters 1_r ⊗ G(a), with G on [b] and b ≤ n^(K₀), are light at (K₀, n) for every r, however large r·b is. Their tuple is isomorphic to the product of r copies of the tuple of G (1.1), which is approximable over the repertoire made of the tuple of G.

### Examples

Jordan blocks and their degenerations; the zero tuple at negative errors; constant letters and letters with spectator identities; the all-ones matrix tensored with an identity.

### Dependencies

1.1 uses Mathlib's finite-dimensional spaces, bases, free algebras and Kronecker products. 1.2 uses 1.1. 1.3 uses 1.1 and 1.2. 1.4 uses 1.1–1.3. 1.5 uses the Tau Ceti Kronecker product of families and rank lemmas and Mathlib's block-diagonal matrices. 1.6 uses 1.1–1.3 and Mathlib's base change and flatness. 1.7 uses 1.3, 1.6 and Mathlib's rational functions and algebraic closures.

## Layer 2: Programs that read each cell once

A program assembles one matrix from letters placed at the cells of an array, using each cell's entries linearly and once. This layer shows that programs carry approximability from the letters to the assembled matrices, and that they can be run in parallel and twisted by field automorphisms without changing rank fractions.

### 2.1 Gates, programs and runs

Define, for finite sets C (the cells) and W (the workspace) and a finite alphabet Λ: a *gate* is a k-multilinear form on the family (k^(Λ*))_(i ∈ C), taking one vector indexed by Λ* at each cell. A *program* is a W × W array g of gates. For letters L_i : Λ → matrices on a finite M_i at each cell i, the *signal* at cell i for indices x, y ∈ M_i is the vector (L_i(β)(x, y))_(β ∈ Λ*), with L_i(∗) = 1. The *run* run(g; L) is the matrix on W × Π_i M_i whose entry at ((w, x), (w′, y)) is the value of g(w, w′) at the family of signals at (x_i, y_i), i ∈ C. For a family of programs g_ξ (ξ ∈ Ξ) and a repertoire Γ on Λ, the *family repertoire* Γ^g on Ξ has one template for each choice f : C → (templates of Γ) of a template at every cell: the tuple ξ ↦ run(g_ξ; i ↦ matrices of Γ_(f(i)) in a basis). Lean: `Gate`, `signal` and `run`, with ∗ the letter `none` of `Option Λ` and one set M at all cells, as the testers of Layer 7 have.

Prove:

- *Expansion.* run(g; L) = Σ_α D_α ⊗ (Kronecker product over i of L_i(α_i)), the sum over the maps α : C → Λ*, where D_α(w, w′) is the value of g(w, w′) at the family of basis vectors (e_(α_i))_i.
- *Size.* The family repertoire has size #W·(size Γ)^(#C): the template for f has dimension #W·Π_i dim Γ_(f(i)), and summing over f gives #W·(Σ_j dim Γ_j)^(#C).
- Up to isomorphism the template for f does not depend on the bases chosen (1.1).

Locator: OAI26lib, MatrixTuples/Gate.lean (Gate, run, Circuit.out, Circuit.catalog, Circuit.out_dim, Circuit.size) and Decoding/Gang.lean (Program).

*Needs:* 1.1; Mathlib `MultilinearMap`, `Matrix.kronecker`; Tau Ceti `Matrix.kroneckerPi`.

**Checks.**

- *One cell.* With one cell, W a point and the gate v ↦ v_a for a letter a, the run is L(a).
- *The identity program.* The gate that multiplies the ∗-coordinates of all cells is multilinear. With W a point its run is the identity on Π_i M_i, of rank fraction 1 when every M_i is nonempty.
- *Size.* With two cells, #W = 3 and a repertoire of templates of dimensions 1 and 2, the family repertoire has 4 templates, of dimensions 3·1, 3·2, 3·2 and 3·4, and size 27 = 3·3².

### 2.2 Runs of approximable letters

Prove: let C, W and Λ be finite, Ξ any set, g_ξ (ξ ∈ Ξ) programs on the cells C with workspace W, Γ a repertoire on Λ and e a real. Suppose that the letters L_i on M_i at every cell i form a tuple approximable over Γ with error e. Then the tuple ξ ↦ run(g_ξ; L) on W × Π_i M_i is approximable over the family repertoire Γ^g with error #C·e.

Route: induction over the set s of cells whose letters are general, the other cells carrying templates in bases. For s empty the run is a template of Γ^g. To add a cell i, fix the letters at the other cells. The run is then the context c[tuple of L_i] (1.4) of the letters at i, with auxiliary register W × Π_(j ≠ i) M_j and coefficients read from g by multilinearity in the signal at i. Each context of a template of Γ is approximable over Γ^g with error #s·e by the induction hypothesis, and 1.4 adds e.

Locator: OAI26lib, MatrixTuples/Gate.lean (Circuit.hole, Circuit.coeff, Circuit.eval, Circuit.iso, Circuit.app).

*Needs:* 1.3, 1.4, 2.1.

**Checks.**

- With one cell, W a point and g_a the gate v ↦ v_a for every letter a (Ξ = Λ), the run is the tuple of L itself. The family repertoire is Γ, up to choosing bases, and the error is 1·e.
- *Zero cells.* With C empty a gate is a scalar, the run of g_ξ is the W × W matrix of the scalars g_ξ(w, w′), and the tuple ξ ↦ run(g_ξ) is the template of Γ^g for the unique (empty) choice. It is approximable with error 0 = 0·e.

### 2.3 Parallel products and twists

Prove:

- (a) *Parallel products.* Let A, P and C be finite, ι : A × P → C injective and g a program on the cells P with workspace W. Then there is a program G on the cells C with workspace W^A such that, for all letters L_c : Λ → matrices on one finite nonempty M at the cells c ∈ C, ρ(run(G; L)) = Π_(a ∈ A) ρ(run(g; p ↦ L_(ι(a, p)))).
- (b) *Twists.* For a ring automorphism σ of k and a program g, there is a program G with ρ(run(G; σ ∘ L)) = ρ(run(g; L)) for all letters L, where σ acts on the letters entrywise.

Route: (a) for x, y ∈ W^A let G(x, y) be the product over a ∈ A of g(x_a, y_a) at the cells ι(a, ·), times the ∗-coordinates of the cells outside the image of ι. It is multilinear because ι is injective. After one bijection of rows and one of columns, run(G; L) is the Kronecker product of the runs of g at the blocks ι(a, ·) with the identity on the product of the M at the remaining cells (Mathlib `Matrix.rank_submatrix`). 1.5 multiplies the ranks, and the sizes multiply. (b) let G(w, w′) send v to σ(g(w, w′)(σ⁻¹ ∘ v)), which is k-multilinear. Then run(G; σ ∘ L) is σ applied to run(g; L) entrywise, and Tau Ceti `Matrix.rank_map` keeps the rank.

Locator: OAI26lib, Decoding/Gang.lean (parallel, frac, frac_parallel, gang, twist).

*Needs:* 1.5, 2.1; Mathlib `Matrix.rank_submatrix`, `Matrix.rank_one`; Tau Ceti `Matrix.rank_map`.

**Checks.**

- *A empty.* The workspace W^∅ is a point, G is the identity program on C, and both sides equal 1, the empty product.
- *Empty M.* Every matrix on an empty set has rank fraction 0 by convention, while the empty product is 1, so (a) needs M nonempty.
- *Twist by Frobenius.* Over 𝔽₄ with σ the Frobenius x ↦ x², the run of g at σ ∘ L is generally not σ(run(g; L)), since g has coefficients outside 𝔽₂. The twisted program G undoes this by conjugating the coefficients.

### Examples

The identity program; single-letter gates; parallel copies of one program on disjoint blocks of cells.

### Dependencies

2.1 uses 1.1 and Mathlib's multilinear maps and Kronecker products. 2.2 uses 1.3, 1.4 and 2.1. 2.3 uses 1.5, 2.1 and the rank lemmas of Mathlib and Tau Ceti.

## Layer 3: Line closure and packing

Approximability is defined by rules that are hard to use directly against a closed condition. This layer replaces it by a normal form: after replication, a finite tower of punctured lines ending in tuples near direct sums of templates. Then it packs the direct sums into many copies of one small tuple.

### 3.1 Line degenerations of extensions

For a quiver Q (a set of vertices, and a set of arrows each with a source and a target), a representation of Q over k is a vector space at each vertex and a linear map along each arrow (Tau Ceti `TauCeti.QuiverRep`, with no finiteness); for finite Q these are the representations of QuiverRepresentations §1.1. For representations U and V and a family c of linear maps c_α : V_(s(α)) → U_(t(α)), one for each arrow α : s(α) → t(α), the *arrow extension* E_c is the representation with spaces U_i × V_i and arrow maps (u, v) ↦ (U_α(u) + c_α(v), V_α(v)) (Tau Ceti `TauCeti.QuiverRep.arrowExtension`, whose first argument is the quotient V and second the subrepresentation U). Its inclusion of U and projection onto V form a short exact sequence (Tau Ceti `TauCeti.QuiverRep.arrowExtensionComplex_shortExact`), and every short exact sequence 0 → U → E → V → 0 of representations is isomorphic to some E_c by an isomorphism that is the identity on U and induces the identity on V (Tau Ceti `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends`).

Prove:

- (a) for every nonzero x ∈ k, the map φ(u, v) = (x·u, v) is an isomorphism E_c → E_(x·c), so E_(x·c) ≅ E_c;
- (b) E_0 = U × V;
- (c) *For tuples.* For tuples on Λ, the representations of the quiver with one vertex and one loop per letter (1.1): for every short exact sequence t → u → v there are endomorphisms d(a) of V_t × V_v such that the tuple t × v with operators op(a) + x·d(a) is isomorphic to u for every x ≠ 0.

The isomorphism of (a) does not fix U, so it is not an instance of the classification above. Together, (a)–(c) put u on a punctured line whose centre is t × v, which the line closure of 3.2 uses.

Route: (a) both E_(x·c)(α) ∘ φ and φ ∘ E_c(α), for φ(u, v) = (x·u, v), send (u, v) to (x·U_α(u) + x·c_α(v), V_α(v)), so φ is a map of representations from E_c to E_(x·c), and φ is invertible as x ≠ 0. (b) with c = 0 the arrow maps are U_α × V_α; the pinned section `TauCeti.QuiverRep.arrowExtensionSection` splits the sequence of E_0. (c) a short exact sequence of tuples is one of representations of the one-vertex quiver, exactness being checked at the vertex. The classification gives c with u ≅ E_c; put d(a)(w, z) = (c_a(z), 0), so that op(a) + x·d(a) is E_(x·c)(a), and apply (a).

Locator: OAI26lib, MatrixTuples/Border.lean (Border.split), for tuples.

*Needs:* 1.1; Tau Ceti `TauCeti.QuiverRep`, `TauCeti.QuiverRep.arrowExtension`, `TauCeti.QuiverRep.arrowExtensionComplex_shortExact`, `TauCeti.QuiverRep.arrowExtensionSection`, `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends`.

**Checks.**

- On one loop, with U = V = k with the zero operator and c = 1, E_c is J_2 (1.2) in the basis (0, 1), (1, 0), E_0 is the zero operator on k², and E_x ≅ J_2 for every x ≠ 0.
- *Non-example.* The line does not stay in one isomorphism class at x = 0. J_2 has rank 1 and E_0 rank 0, so (a) cannot be extended to x = 0.
- *Direction of φ.* Over k = ℚ, on one loop with U = V = k, zero operators, c = 1 and x = 2, so that φ(u, v) = (2u, v): φ(E_1(0, 1)) = φ(1, 0) = (2, 0) = E_2(φ(0, 1)), while φ(E_2(0, 1)) = (4, 0) and E_1(φ(0, 1)) = (1, 0). So φ intertwines E_c with E_(x·c), and it is not a map E_(x·c) → E_c; that direction is carried by (u, v) ↦ (x⁻¹·u, v). Over any field, φ is also a map E_(x·c) → E_c exactly when (x² − 1)·c_α = 0 for every arrow α. Over 𝔽₂ and 𝔽₃ every nonzero x has x² = 1, so there no choice of x tells the two directions apart.

### 3.2 Depth and stability

Define, for a repertoire C and a real e, by induction on m: a tuple t is at depth 0 if some finite product of templates is e-near t. It is at depth m + 1 if there are endomorphisms d(a) of V_t such that, for every nonzero x ∈ k, the tuple with operators op_t(a) + x·d(a) is at depth m. t is *stable* (over C with error e) if t^I is at some depth for some finite nonempty I. Lean: `AtDepth` and `Stable`; the tuple with the space of t and other operators is `Tuple.withOps`.

Prove:

- Depth m implies depth m′ for m′ ≥ m, by taking d = 0.
- *Nearness.* If t is at depth m with error e and t is δ-near u, then u is at depth m with every error e′ ≥ e + δ. At the inductive step, conjugate the directions d(a) by the isomorphism of the nearness, which keeps the subspace.
- *Products.* A finite product of tuples at depth m is at depth m, with the product of the directions; a finite product of stable tuples is stable, after passing to a common index set of copies and a common depth.
- *Extensions.* If u is at depth m and t → u → v is short exact, then t × v is at depth m + 1, along the directions of 3.1.

Locator: OAI26lib, MatrixTuples/Border.lean (Tuple.step, Border, Stable, Border.near, Border.iso, Border.mono, Border.pi, Border.split, Stable.pi).

*Needs:* 1.1–1.3, 3.1.

**Checks.**

- Over the repertoire whose only template is J_2, the zero operator on k² is at depth 1 with error 0. In the direction d = the nilpotent matrix with entry 1 at (0, 1), the operator x·d is isomorphic to J_2 for x ≠ 0, so it is at depth 0.
- *Degenerate.* A tuple of dimension 0 is at depth 0 for every repertoire and every error, negative errors included: the empty product is the zero tuple, which is e-near every tuple of dimension 0, since 0 ≤ 0 + e·0.

### 3.3 Approximable tuples are stable

Prove: every tuple approximable over C with error e is stable over C with error e. Lean: `Approx.stable`.

Route: induction over the five rules of 1.3. A template is at depth 0 through itself. Products use 3.2. Copies of copies are copies (1.1). Nearness uses 3.2, through the copies of the near pair (1.2). The last rule uses the extension statement of 3.2, applied to copies of the short exact sequence (1.1).

Locator: OAI26lib, MatrixTuples/Border.lean (App.stable).

*Needs:* 1.1–1.3, 3.2.

**Checks.**

- The zero operator on k² over the repertoire {J_2} (1.3, Checks) is stable at depth 1 with one copy (3.2, Checks), as the theorem requires.

### 3.4 Packing

Define, for a natural number s and a real δ: letters L : Λ → matrices on a finite A are *packed at (s, δ)* if there are natural numbers r, b and p, letters G : Λ → matrices on [b], and matrices F (A × ([r] × [b])), T (([r] × [b]) × A) and P ([p] × ([r] × [b])) such that b ≤ 3s, r·b ≤ 2·#A, p ≤ δ·#A, F·T = 1 and, for every letter a, L(a)·F − F·(1_r ⊗ G(a)) = E_a·P for some matrix E_a. In words: up to an error that factors through p ≤ δ·#A coordinates, F maps r copies of the small tuple of G onto the tuple of L, with a right inverse. Lean: `Packed`.

Prove: if s ≥ 1, size C ≤ s and the tuple of L is at depth 0 over C with error δ, then L is packed at (s, δ).

Route:

1. Let the product of the templates C_(f(i)), i ∈ I, be δ-near the tuple of L through (h, S), and d = #A its dimension. If d ≤ 3s, take r = 1 and the product itself.
2. Otherwise let r = ⌊d/s⌋ ≥ 1, let N_j be the number of i with f(i) = j, and let t be the product over the templates j of ⌊N_j/r⌋ + 1 copies of C_j. Then r·dim t ≤ Σ_j (N_j + r)·dim C_j = d + r·size C ≤ d + r·s ≤ 2d, and dim t ≤ d/r + s < (r + 1)s/r + s ≤ 3s.
3. r copies of t map onto the product by projections, since r·(⌊N_j/r⌋ + 1) ≥ N_j (1.1).
4. In bases, with G the matrices of t, the composite of this surjection with h is F. T is a right inverse of F, and P is the quotient of k^([r]×[b]) by the preimage of S, of dimension dim V − dim S ≤ δ·d. L(a)·F − F·(1_r ⊗ G(a)) vanishes on that preimage, so it factors through P.

Locator: OAI26lib, MatrixTuples/Pack.lean (repeatMat, iso_repeat, Packed, Tuple.Onto, Tuple.group, Tuple.fewer, Tuple.less, pack, Packed.of_onto, Packed.of_border).

*Needs:* 1.1, 1.2, 3.2; Mathlib `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- *Rounding.* With s = 1, one template of dimension 1 and the product of ten copies (d = 10 > 3): r = 10, t has ⌊10/10⌋ + 1 = 2 copies, dim t = 2 ≤ 3, and r·dim t = 20 ≤ 2d = 20, with equality.
- *Exact case.* With δ = 0 and the tuple of L a product of templates, p = 0 and L(a)·F = F·(1_r ⊗ G(a)) exactly.

### 3.5 Propagation

Prove: let s ≥ 1, size C ≤ s, A a finite set and Π a property of letters L : Λ → matrices on A. Suppose that Π(L) holds whenever L is packed at (s, δ), and that Π(L) holds whenever there are letters D with Π(L + x·D) for every nonzero x ∈ k. Then Π(L) holds for every L whose tuple is at some depth over C with error δ. Lean: `AtDepth.propagate`.

Route: induction on the depth. At depth 0 use 3.4. At depth m + 1, the directions of 3.2 are matrices D(a) in the basis of k^A, and the tuples of L + x·D are at depth m.

Locator: OAI26lib, MatrixTuples/Pack.lean (Border.propagate).

*Needs:* 3.2, 3.4.

**Checks.**

- *Closed properties.* Let Π(L) be "rank L(a) ≤ 1 for a fixed letter a". It passes from punctured lines to their centres, since the minors of L + x·D are polynomials in x that vanish at infinitely many x when k is infinite. So, over an infinite field, it holds for all letters at some depth once it holds for packed letters. Over 𝔽₂, a line has only one nonzero point, and the second hypothesis can fail for this Π.

### Examples

The Jordan block J_2 and the zero operator on k²; rounding multiplicities of one template; rank conditions as properties closed under lines.

### Dependencies

3.1 uses 1.1 and Tau Ceti's arrow extensions of quiver representations with their classification. 3.2 uses 1.1–1.3 and 3.1. 3.3 uses 1.1–1.3 and 3.2. 3.4 uses 1.1, 1.2, 3.2 and Mathlib's rank–nullity. 3.5 uses 3.2 and 3.4.

## Layer 4: Costs of matrices under a price system

A matrix whose row index and column index are spread over points of a pseudometric space is a placed tensor, and a price system gives it a cost. This layer sets up costs and the calculus of the next two layers. Every law comes from SpectralPointsOfPlacedTensors, and none uses a dual-test price.

### 4.1 Euclidean planar price systems

Define: k satisfies Euc(k) if there is a price system on the Euclidean plane ℝ² over k (SpectralPointsOfPlacedTensors §5.1). The wire pseudometric of such a system H is the Euclidean distance: H(E_ab(2)) = ‖a − b‖ for a ≠ b. Lean: `HasEuclideanPriceSystem`, on the restated `PriceSystem`.

Prove, for a price system H on ℝ² over k, a finite S ⊂ ℝ² and q ≥ 1, by SpectralPointsOfPlacedTensors §§4.3 and 5.1: H(E_ab(q)) = ‖a − b‖·log₂ q; diam S ≤ δ(S); δ(S) is at most the total length of every finite tree in ℝ² whose vertices include S; and a nonzero placed tensor with all its legs at one point has price 0.

Locator: OAI26lib, SpectralPrices/Spec.lean (the class Existence) has instead a dual-test price on the plane with Euclidean wires, over every field of prime characteristic.

*Needs:* SpectralPointsOfPlacedTensors §§4.3 and 5.1; Mathlib `EuclideanSpace`.

**Checks.**

- *The unit square.* For its four corners S, diam S = √2 ≈ 1.414 ≤ δ(S) ≤ 3, the length of the path along three sides.
- *Two points.* For points a ≠ b at distance ℓ, the restriction of H to {a, b} is the system T ↦ ℓ·log₂ rank T on nonzero tensors (SpectralPointsOfPlacedTensors §§5.1 and 5.3, Checks). A wire E_ab(4) between points at distance 3 costs 3·log₂ 4 = 6.

### 4.2 Layouts and the cost of a matrix

Define, for a pseudometric space P: a *layout* L of a finite set X in P is a finite set of legs, a site x_ℓ ∈ P and a finite set X_ℓ for each leg ℓ, and a bijection of X with Π_ℓ X_ℓ. leg_s is the layout with one leg at s carrying X. pair(s, t) is the layout of X × Y with a leg at s carrying X and a leg at t carrying Y. L × L′ is the layout of X × X′ with the legs of both. Bijections e : X → X′ *match* layouts L of X and L′ of X′ at sites if, for each site s, the coordinates of e(x) on the legs of L′ at s depend only on the coordinates of x on the legs of L at s. For a price system H on P, layouts L of X and M of Y and a matrix A on X × Y, the *cost* cost(A; L → M) is the price under H (SpectralPointsOfPlacedTensors §5.1) of the placed tensor T_A (SpectralPointsOfPlacedTensors §1.3). The legs of T_A are the legs of L and of M, with index sets X_ℓ, coordinates A(x, y) read through the two bijections, and the sites of the legs as placement. Relabelling indices changes T_A only up to ≈, which leaves prices unchanged (SpectralPointsOfPlacedTensors §4.1).

Prove: cost(A; L → M) ≥ 0, with equality when A = 0, since price systems vanish at zero tensors and prices are nonnegative on nonzero tensors.

Locator: OAI26lib, Rectangles/Market.lean (price, mat, cost, leg, pair) with the library's Layout (lean/OAI/NumberTheory/Transcendence/Tensor/Layout.lean), which records which coordinates sit at each site.

*Needs:* SpectralPointsOfPlacedTensors §§1.3, 4.1 and 5.1.

**Checks.**

- *Rows at one point, columns at another.* With L = leg_s and M = leg_t for s ≠ t, T_A grouped on {s, t} is A as a tensor on two parties. By the second Check of 4.1, cost(A; leg_s → leg_t) = d(s, t)·log₂ rank A for A ≠ 0. A plausible wrong model, log₂ of the number of nonzero entries, gives log₂ 4 = 2 instead of log₂ 1 = 0 at the all-ones 2 × 2 matrix when d(s, t) = 1.
- *Two legs at one site.* pair(s, s) and leg_s for X × Y differ only in how the coordinates at s are grouped. The identity of X × Y matches them at sites, so they give the same costs (4.3(e)).

### 4.3 The calculus of costs

Prove, for a price system H on P, finite sets X, X′, Y, Y′ and Z with layouts L, L′ of X and X′, M, M′ of Y and Y′ and N of Z, matrices A, B of the formats written, and a finite set g of sites containing the sites of the legs of L and M:

- (a) cost(0; L → M) = 0;
- (b) *sums:* cost(A + B; L → M) ≤ max(cost(A; L → M), cost(B; L → M)) + δ(g);
- (c) *products:* cost(A·B; L → M) ≤ cost(A; L → N) + cost(B; N → M) for A on X × Z and B on Z × Y;
- (d) *Kronecker products:* cost(A ⊗ B; L × L′ → M × M′) ≤ cost(A; L → M) + cost(B; L′ → M′), with equality when A ≠ 0 and B ≠ 0;
- (e) *matching:* if bijections e : X → X′ and f : Y → Y′ match L with L′ and M with M′ at sites, and A(x, y) = A′(e(x), f(y)), then cost(A; L → M) = cost(A′; L′ → M′);
- (f) *one site:* cost(A; leg_s → leg_s) = 0;
- (g) *wires:* cost(1_X; leg_s → leg_t) = d(s, t)·bits X; for X and Y nonempty, cost(1_(X×Y); pair(s, t) → pair(u, v)) = d(s, u)·bits X + d(t, v)·bits Y;
- (h) *transport:* cost(A; L → M) ≤ cost(1_X; L → L′) + cost(A; L′ → M′) + cost(1_Y; M′ → M), for layouts L, L′ of X and M, M′ of Y.

Routes: (b) the sum bound of SpectralPointsOfPlacedTensors §4.4 with two terms, through §5.1. A zero term or a zero sum is immediate, since costs are nonnegative. (c) T_(AB) is a restriction of T_A ⊗ T_B. Contract the column legs of A with the row legs of B, which sit at the same sites by N (SpectralPointsOfPlacedTensors §1.4(a)). Then monotonicity and additivity on nonzero tensors (SpectralPointsOfPlacedTensors §4.1). (d) T_(A⊗B) is the product of placed tensors T_A·T_B (SpectralPointsOfPlacedTensors §1.3). (e) matched bijections relabel the indices at each site, giving ≈. (f) all legs at one site (4.1). (g) T_(1_X) is the wire E_st(#X) (SpectralPointsOfPlacedTensors §1.3, Checks), of price d(s, t)·log₂ #X (4.1). For s = t, or X empty, both sides are 0. The second formula is (d) with the first. (h) two applications of (c).

Locator: OAI26lib, Rectangles/Market.lean (cost_zero, cost_add, cost_mul, mat_kron, cost_kron_le, cost_kron, cost_reindex, cost_single, cost_one, cost_pair_one, cost_move).

*Needs:* 4.1, 4.2; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.4 and 5.1.

**Checks.**

- *Degenerate.* With L = M = leg_s every matrix costs 0, by (f). With #X = 2, cost(1_X; leg_s → leg_t) = d(s, t), the binary wire.
- *The pair formula needs nonempty registers.* For X empty, 1_(X×Y) is the empty matrix, of cost 0, while d(t, v)·bits Y is positive for t ≠ v and #Y ≥ 2.
- For the zone layouts of 5.1, cost(1_(A×B); zone(r) → zone(l)) = 3·bits A + 3·bits B by (g), for A and B nonempty.

### 4.4 Closure of cost bounds

Prove: let H be a price system on P, L and M layouts of X and Y, and 𝒜 a set of matrices on X × Y each of cost at most b. Then every matrix in the Zariski closure of 𝒜 in k^(X×Y) has cost at most b. *Curve form:* if k is infinite, A(x) is a matrix on X × Y whose entries are polynomials in x ∈ k, and cost(A(x); L → M) ≤ b for every x ≠ 0, then cost(A(0); L → M) ≤ b.

Route: on a finite set S of at least two sites containing the sites of the legs, H_S is a price on S (SpectralPointsOfPlacedTensors §5.1). Closure at a fixed placement is SpectralPointsOfPlacedTensors §4.5, and the zero matrix costs 0 ≤ b when 𝒜 is nonempty. With fewer than two sites every cost is 0. The curve form: A(0) lies in the Zariski closure of {A(x) : x ≠ 0} by the curve lemma, SpectralPointsOfPlacedTensors §3.1(d).

Locator: OAI26lib, Rectangles/Market.lean (price_closed, cost_closed).

*Needs:* 4.2; SpectralPointsOfPlacedTensors §§3.1, 4.5 and 5.1.

**Checks.**

- *Finite fields.* The curve form needs k infinite. Over 𝔽₂ the curve x ↦ (x, 1) has (1, 1) as its only value at a nonzero x, and (0, 1) is not in the Zariski closure of {(1, 1)}, which is closed (SpectralPointsOfPlacedTensors §3.1, Checks).

### Examples

Wires between two points; the zone layouts of a strip; the rank formula on two points.

### Dependencies

4.1 uses SpectralPointsOfPlacedTensors §§4.3 and 5.1. 4.2 uses SpectralPointsOfPlacedTensors §§1.3, 4.1 and 5.1. 4.3 uses 4.1, 4.2 and SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.4 and 5.1. 4.4 uses 4.2 and SpectralPointsOfPlacedTensors §§3.1, 4.5 and 5.1.

## Layer 5: Strips and the shear

A strip is a long thin rectangle in the plane: one register of a matrix sits on its upper side, the other on its lower side, and the matrix is carried from the right end to the left end. The excess of a matrix is what it costs beyond carrying both registers straight across. This layer bounds the excess of products of small, low-rank and local pieces, and proves that the shear has large excess on some strip.

### 5.1 Strips and excess

Define, for a finite set B (the second register): a *strip* consists of a price system H on ℝ² over k and reals l, r, a and b with r − l = 3, (a − b)² ≤ 1 and (a − b)²·bits B = 1000. For a finite set A (the first register) and x ∈ ℝ, zone(x) is the layout pair((x, a), (x, b)) of A × B. The *excess* of a matrix M on A × B is excess_A(M) = cost(M; zone(r) → zone(l)) − 3·(bits A + bits B).

Prove: the four points (r, a), (r, b), (l, a) and (l, b) are distinct, and bits B ≥ 1000.

Locator: OAI26lib, Rectangles/Strip.lean (toll, pt, Strip, Strip.coords, Strip.straight, Strip.zone, Strip.excess).

*Needs:* 4.1, 4.2.

**Checks.**

- *The identity.* excess_A(1_(A×B)) = 0 for A and B nonempty, by 4.3(g): each register crosses distance 3.
- *Height.* For bits B = 4000, (a − b)² = 1/4, and the two sides are 1/2 apart.

### 5.2 Excess bounds

Prove, for a strip with second register B, nonempty finite sets A and X, and matrices of the formats written:

- (i) *Sums:* excess(M + N) ≤ max(excess M, excess N) + 10.
- (ii) *Factorisation:* for U on (A × B) × X, V on X × (A × B) and a real c, excess(U·V) ≤ bits X − (bits A + bits B) + (a − c)²·bits A + (b − c)²·bits B.
- (iii) *Small first register:* if bits A ≤ bits B/1000, then excess(M) ≤ 1 for every M on A × B.
- (iv) *Low rank:* if rank M ≤ τ·#A·#B, then excess(M) ≤ 0.
- (v) *Repair:* if b₀ ≥ 0, excess(N) ≤ b₀ and rank(M − N) ≤ τ·#A·#B, then excess(M) ≤ b₀ + 10.
- (vi) *Spectators:* with the register X × A at (x, a) in place of A, excess(1_X ⊗ M) ≤ b₀ if and only if excess(M) ≤ b₀, for every b₀ ≥ 0; for M ≠ 0 the two excesses are equal.
- (vii) *Local factors:* excess(M·(R ⊗ 1_B)) ≤ excess(M) for every matrix R on A. For F on A × A′ and R on A′ × A, excess_A((F ⊗ 1_B)·M·(R ⊗ 1_B)) ≤ excess_(A′)(M) + 3·(bits A′ − bits A).

Routes:

- (i) 4.3(b) with g the four corners. By the tree bound of 4.1, with the star at (r, a), δ(g) ≤ |a − b| + 3 + √(9 + (a − b)²) ≤ 1 + 3 + √10 < 10.
- (ii) Let p = (r − 1, c) and q = (l + 1, c), at distance 1. By 4.3(c), (f) and (g), cost(U·V; leg_p → leg_q) ≤ cost(U; leg_p → leg_p) + cost(1_X; leg_p → leg_q) + cost(V; leg_q → leg_q) = bits X. Transport (4.3(h)) from zone(r) to leg_p and from leg_q to zone(l) adds 2·√(1 + (a − c)²)·bits A + 2·√(1 + (b − c)²)·bits B, and √(1 + y²) ≤ 1 + y²/2.
- (iii) (ii) with X = A × B, U = M, V = 1 and c = b gives excess(M) ≤ (a − b)²·bits A ≤ (a − b)²·bits B/1000 = 1.
- (iv) Write M = U·V through [rank M] (Tau Ceti `Matrix.exists_eq_mul_fin_rank`). If rank M = 0 then M = 0 and excess(M) = −3·(bits A + bits B) ≤ 0. Otherwise bits [rank M] ≤ −2000 + bits A + bits B, and (ii) with c = a gives excess(M) ≤ −2000 + (a − b)²·bits B = −1000.
- (v) M = (M − N) + N, with (i) and (iv).
- (vi) Up to matching at sites (4.3(e)), 1_X ⊗ M is the Kronecker product of the wire 1_X from (r, a) to (l, a) with M. So cost(1_X ⊗ M) = 3·bits X + cost(M) for M ≠ 0, by 4.3(d) and (g). For M = 0 both excesses are at most 0 ≤ b₀.
- (vii) R ⊗ 1_B from zone(l) to zone(l) costs 0, by 4.3(d) and (f), and 4.3(c) composes. The same holds for F ⊗ 1_B at zone(r).

Locator: OAI26lib, Rectangles/Strip.lean (Strip.zero, Strip.add, Strip.route, Strip.small, Strip.low, Strip.repair, amplify, alice, Strip.amplify_iff, Strip.alice_free, Strip.pre, Strip.squeeze).

*Needs:* 4.1, 4.3, 5.1; Tau Ceti `Matrix.exists_eq_mul_fin_rank`.

**Checks.**

- *The constant of (i).* 1 + 3 + √10 ≈ 7.162 < 10.
- *The arithmetic of (iv).* bits [rank M] ≤ bits(τ·#A·#B) = −2000 + bits A + bits B, and −2000 + 1000 = −1000 ≤ 0.
- *The inequality of (ii).* (1 + y²/2)² = 1 + y² + y⁴/4 ≥ 1 + y².

### 5.3 The shear identity

Define, for a finite abelian group G: the *shear* sh(x, y) = (x, x + y) of G × G, which adds the first register to the second; bk(x, y) = (x + y, y); bk⁻(x, y) = (x − y, y); and ν(x, y) = (x, −y). Their matrices are written with the same letters.

Prove:

- (a) sh ∘ bk⁻ ∘ sh is (x, y) ↦ (−y, x), the swap followed by negation of the first register;
- (b) bk⁻ = ν ∘ bk ∘ ν; if g + g = 0 for every g ∈ G, then bk⁻ = bk and (a) is the swap;
- (c) for a price system on P and points a, b, u, v: cost(bk⁻; pair(a, b) → pair(u, v)) = cost(sh; pair(b, a) → pair(v, u)), and the matrix of (x, y) ↦ (−y, x) costs (d(a, v) + d(b, u))·bits G from pair(a, b) to pair(u, v).

Route: (a) and (b) are computations in G × G. (c) after exchanging the registers, bk⁻ becomes (p, q) ↦ (p, q − p), the inverse shear, which is conjugate to sh by negating the first register. Negating one register is a bijection of the index set at one site, so it matches at sites (4.3(e)). The negated swap is matched with 1_(G×G) from pair(a, b) to pair(v, u) by the column bijection (x, y) ↦ (−y, x), which is local at the sites u and v; then 4.3(g).

Locator: OAI26lib, Rectangles/Shear.lean (shear, back, triplet, cost_back, cost_swap), there for g + g = 0.

*Needs:* 4.3.

**Checks.**

- *Exponent 2.* For G = ℤ/2, (0, 1) goes to (0, 1) under sh, then to (1, 1) under bk, then to (1, 0) under sh: the swap.
- *Exponent 3.* For G = ℤ/3, (0, 1) goes to (0, 1), then to (2, 1) under bk⁻, then to (2, 0) = (−1, 0) under sh, as (a) says. The swap would give (1, 0), so for G = ℤ/3 the composite of (a) is not the swap. The negation is needed, and it costs nothing by (c).
- *Integer form.* On G² = G ⊗ ℤ², sh and bk⁻ act as the elementary matrices with an off-diagonal entry 1 below and −1 above the diagonal, and (a) is the identity [[1, 0], [1, 1]]·[[1, −1], [0, 1]]·[[1, 0], [1, 1]] = [[0, −1], [1, 0]]. This is a Weyl element of ElementarySubgroupsOfChevalleyGroups §0.3, whose first Check has the transposed form.

### 5.4 No cheap shear

Prove: let H be a price system on ℝ² over k and G a finite abelian group with bits G ≥ 1000. Then some strip with price system H and second register G has excess_G(sh) > 25.

Route: let d₀ = √(1000/bits G), so 0 < d₀ ≤ 1 and d₀²·bits G = 1000, and let Z(x) = pair((x, d₀), (x, 0)). Suppose every strip with price system H and second register G has excess_G(sh) ≤ 25.

1. The strips (l, r, a, b) = (0, 3, d₀, 0) and (6, 9, d₀, 0) give cost(sh; Z(3) → Z(0)) and cost(sh; Z(9) → Z(6)) at most 25 + 6·bits G.
2. The strip (3, 6, 0, d₀), with 5.3(c), gives cost(bk⁻; Z(6) → Z(3)) ≤ 25 + 6·bits G.
3. By 4.3(c) and 5.3(a), the negated swap costs at most 75 + 18·bits G from Z(9) to Z(0).
4. By 5.3(c) it costs 2·√(81 + d₀²)·bits G. Since √(81 + d₀²) ≥ 9 + d₀²/20, this is at least 18·bits G + 100 > 75 + 18·bits G, a contradiction.

Locator: OAI26lib, Rectangles/Shear.lean (shear_hard), there under the class Prices.Existence, for fields of prime characteristic and groups of exponent 2.

*Needs:* 4.3, 5.1, 5.3.

**Checks.**

- *The margin at bits G = 1000.* There d₀ = 1, 2·√82·1000 ≈ 18110.8 and 75 + 18·1000 = 18075. The bound of step 4 gives 18·1000 + 100 = 18100 ≤ 18110.8.
- *The square root bound.* (9 + y/20)² = 81 + 0.9·y + y²/400 ≤ 81 + y exactly when y ≤ 40, and here y = d₀² ≤ 1.

### Examples

The identity carried along a strip; the three strips of 5.4; the shear of ℤ/2 and of ℤ/3.

### Dependencies

5.1 uses 4.1 and 4.2. 5.2 uses 4.1, 4.3, 5.1 and Tau Ceti's rank factorisation. 5.3 uses 4.3. 5.4 uses 4.3, 5.1 and 5.3.

## Layer 6: Recipes and messages

A recipe multiplies stages, each a sum of letters on the first register tensored with operators on the second. This layer proves that recipes in approximable letters have small excess, names the resulting price-free statement, the recipe exclusion, and derives from it that rank cannot read messages through approximable letters.

### 6.1 Recipes in approximable letters

Define, for finite sets A and B, a set I, a finite set J and letters T : I × J → matrices on B and M : I × J → matrices on A: the *stage* at i ∈ I is Σ_(j ∈ J) M(i, j) ⊗ T(i, j), a matrix on A × B. The *recipe* of a list (i₁, …, i_ℓ) of elements of I is the product of the stages at i₁, …, i_ℓ, in that order, with the identity for the empty list. Lean: `stage` and `recipe`, with the letters indexed by I × J.

Prove:

- (a) *Spectators:* the recipe of the letters 1_X ⊗ M(i, j) is 1_X ⊗ (recipe of M), after regrouping X × A.
- (b) *Comparison:* let F on A × X, R on X × A and P on Y × X satisfy F·R = 1, and let letters N on X satisfy M(i, j)·F − F·N(i, j) = E_(ij)·P for some matrices E_(ij). Then rank(recipe(M) − (F ⊗ 1_B)·recipe(N)·(R ⊗ 1_B)) ≤ ℓ·#Y·#B. Each stage satisfies stage_M·(F ⊗ 1) − (F ⊗ 1)·stage_N = stage_E·(P ⊗ 1), of rank at most #Y·#B; then induction on the list and right multiplication by R ⊗ 1.
- (c) *Polynomial entries:* the entries of the recipe of M + x·D are polynomials in x.
- (d) *Theorem.* Let k be infinite, A and B nonempty, w ≥ 1 a natural number with 3w ≤ 2^(bits B/1000), C a repertoire on I × J of size at most w, δ a real, and ℓ the length of the list with ℓ·δ ≤ τ. If the tuple of M is approximable over C with error δ, then every strip with second register B gives excess_A(recipe of M) ≤ 15.

Route of (d):

1. *Packed letters.* Let M be packed at (w, δ) (3.4), with r, b, p, G, F, R and P. Put N = 1_r ⊗ G. By (b), the recipe of M differs from (F ⊗ 1)·recipe(N)·(R ⊗ 1) by rank at most ℓ·p·#B ≤ ℓ·δ·#A·#B ≤ τ·#A·#B. By (a) and 5.2(vi), excess(recipe N) ≤ 1 exactly when excess(recipe G) ≤ 1. That holds by 5.2(iii), since bits [b] ≤ log₂(3w) ≤ bits B/1000. By 5.2(vii), with bits([r] × [b]) ≤ 1 + bits A (from r·b ≤ 2·#A), excess((F ⊗ 1)·recipe(N)·(R ⊗ 1)) ≤ 1 + 3. By 5.2(v), excess(recipe M) ≤ 4 + 10 ≤ 15. [r] × [b] is nonempty because F·R = 1 on the nonempty A.
2. *Lines.* If excess(recipe(M + x·D)) ≤ 15 for every x ≠ 0, then excess(recipe M) ≤ 15, by (c) and the curve form of 4.4 (k infinite).
3. By 3.3 some t^Z, Z finite nonempty, of the tuple of M is at some depth. The letters 1_Z ⊗ M have tuple t^Z (1.1). By (a) and 5.2(vi), excess(recipe M) ≤ 15 if and only if excess(recipe(1_Z ⊗ M)) ≤ 15. Apply 3.5 to the property "excess of the recipe ≤ 15" of letters on Z × A, with steps 1 and 2 as its hypotheses.

Locator: OAI26lib, Rectangles/Recipe.lean (stage, recipe, recipe_repeat, recipe_near, recipe_polynomial, recipe_packed, recipe_app).

*Needs:* 1.1, 1.3, 3.3, 3.4, 3.5, 4.4, 5.1, 5.2.

**Checks.**

- *The empty list.* The recipe is 1_(A×B), of excess 0 ≤ 15 (5.1, Checks), with no condition on the letters.
- *The constants of step 1.* 1 + 3 + 10 = 14 ≤ 15, and ℓ·p·#B ≤ ℓ·δ·#A·#B ≤ τ·#A·#B.
- *The repertoire bound.* 3w ≤ 2^(bits B/1000) has a solution w ≥ 1 only when bits B ≥ 1000·log₂ 3 ≈ 1585.

### 6.2 The recipe exclusion

Define: the *recipe exclusion* holds over k if, for every finite abelian group G with bits G ≥ 1000, every nonempty finite set S, every set I and finite set J, all letters T : I × J → matrices on G and M : I × J → matrices on S × G, every matrix R on S × G, every natural number w ≥ 1 with 3w ≤ 2^(bits G/1000), every repertoire C on I × J of size at most w, every real δ and every list of elements of I of length ℓ with ℓ·δ ≤ τ, the following holds. If the tuple of M is approximable over C with error δ, then rank(1_S ⊗ sh − (recipe of M)·(R ⊗ 1_G)) > τ·#S·#G². Here 1_S ⊗ sh is the shear of G with S joined to its first register, a matrix on (S × G) × G. Lean: `RecipeExclusion`, with `shearMatrix` for 1_S ⊗ sh.

Prove:

- (a) If k is infinite and carries a price system on ℝ² (Euc(k), 4.1), the recipe exclusion holds over k.
- (b) If K is an extension field of k and the recipe exclusion holds over K, it holds over k.
- (c) The recipe exclusion holds over every field of characteristic 0. It holds over every field k such that some infinite extension field K of k satisfies Euc(K), for instance K = k(X) when that field satisfies Euc.

Lean: `recipeExclusion_of_hasEuclideanPriceSystem` for (a), `RecipeExclusion.of_algebra` for (b) and `recipeExclusion_of_charZero` for the first sentence of (c); its second sentence is (a) with (b).

Routes:

- (a) Suppose the rank is at most τ·#S·#G², and take any strip with the given price system and second register G. By 5.2(vii) and 6.1(d), with first register S × G, excess((recipe of M)·(R ⊗ 1)) ≤ 15. By 5.2(v), excess(1_S ⊗ sh) ≤ 25. By 5.2(vi), with S as spectators, excess_G(sh) ≤ 25. This holds for every such strip, against 5.4.
- (b) Read data over k violating the conclusion as data over K. Recipes and Kronecker products commute with the entrywise inclusion of k in K, the shear has entries 0 and 1, and ranks do not change (Tau Ceti `Matrix.rank_map`). By 1.6 the tuple of M is approximable over C_K, of the same size, with error δ. So the data violate the recipe exclusion over K.
- (c) A field of characteristic 0 is infinite, and it satisfies Euc by ArithmeticTensorPricesPartII §9.3(b); then (a). For the second sentence, (a) over K and (b).

Locator: OAI26lib, Rectangles/Recipe.lean (impossible), which proves (a) under the class Prices.Existence for infinite fields of prime characteristic and groups of exponent 2. (b) and (c) are not in the library.

*Needs:* 1.6, 4.1, 5.2, 5.3, 5.4, 6.1; ArithmeticTensorPricesPartII §9.3(b); Tau Ceti `Matrix.rank_map`.

**Checks.**

- *A one-stage recipe that is the shear.* With I a single point i₀, J = G, M(i₀, j) = 1_S ⊗ (the diagonal projection onto j in k^G) and T(i₀, j) the matrix of translation by j, the stage is 1_S ⊗ sh exactly. So the recipe exclusion says that the tuple of the #G coordinate projections of k^G, with spectators S, is not approximable over a repertoire of size w with error δ ≤ τ. Its own decomposition uses #G templates of dimension 1, while 3w ≤ 2^(bits G/1000) = #G^(1/1000).
- *The threshold.* For bits G < 1000·log₂ 3, no w ≥ 1 satisfies 3w ≤ 2^(bits G/1000), and the statement is empty for that G.

### 6.3 Reading messages by rank

Define: for a finite set S, a finite set J and reals b and e, a family (A_j)_(j ∈ J) of matrices on S *reads* j₀ ∈ J with errors (b, e) if rank A_(j₀) ≥ (1 − b)·#S and rank A_j ≤ e·#S for every j ≠ j₀. Lean: `ReadsWith`.

Prove: suppose the recipe exclusion holds over k. Let J be a finite abelian group, I a finite set and G = J^I, with bits G ≥ 1000. Let S be a nonempty finite set, b a real and e ≥ 0 with #I·(b + #J·e) ≤ τ, w ≥ 1 with 3w ≤ 2^(bits G/1000), C a repertoire on I × J of size at most w, and δ a real with #I·δ ≤ τ. For each message g ∈ G let M_g : I × J → matrices on S be letters whose tuple is approximable over C with error δ. Then it is not the case that, for every g ∈ G and every i ∈ I, the family j ↦ M_g(i, j) reads g(i) with errors (b, e). Lean: `not_forall_readsWith`.

Route:

1. *Correction.* If rank A ≥ (1 − b)·#S, there is a matrix X with rank(1 − A·X) ≤ b·#S. There are matrices U′ and U with U′·A·U = 1 of size rank A (Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq`). With X = U·U′, U′·(1 − A·X) = 0, so rank U′ + rank(1 − A·X) ≤ #S (Mathlib `Matrix.rank_add_rank_le_card_of_mul_eq_zero`), and rank U′ ≥ rank A.
2. *One stage.* Call A on S × G approximately local to B on G with defect d₁ if rank(1_S ⊗ B − A·(R ⊗ 1_G)) ≤ d₁·#S·#G for some R. Defects add under products. If 1_S ⊗ B = A·(R ⊗ 1) + E and 1_S ⊗ B′ = A′·(R′ ⊗ 1) + E′, then, as R ⊗ 1 commutes with 1 ⊗ B′, 1_S ⊗ B·B′ − A·A′·(R′·R ⊗ 1) = E·(1 ⊗ B′) + A·E′·(R ⊗ 1). If j ↦ M(i, j) reads j₀ with errors (b, e), the stage at i, with T(i, j) the translation of G by the element equal to j at i and 0 elsewhere, is approximately local to T(i, j₀) with defect b + #J·e. Use step 1 for M(i, j₀), and 1.5 for the other terms, each of rank at most e·#S·#G.
3. *The message.* Over the list of all elements of I, the recipe of M_g is approximately local to translation by g, with defect #I·(b + #J·e) ≤ τ.
4. *Gathering.* Let the letters M(i, j) on S × G be block-diagonal, with block M_g(i, j) at g. Their tuple is the product of the tuples of the M_g, so it is approximable over C with error δ (1.3). The recipe of M is block-diagonal with blocks the recipes of the M_g. The block-diagonal matrix with blocks 1_S ⊗ (translation by g) is 1_S ⊗ sh, with S × G as first register. By 1.5, 1_S ⊗ sh − (recipe of M)·(R ⊗ 1_G), for R block-diagonal with the blocks of step 3, has rank at most #G·τ·#S·#G. This contradicts the recipe exclusion.

Locator: OAI26lib, Decoding/Letters.lean (correct, reads, Gets, Gets.one, Gets.mul, Gets.byStage, tr, shift, message, mux, app_mux, gather, gather_recipe, gather_tr, no_letters), there for infinite fields of prime characteristic under Prices.Existence, with J of exponent 2.

*Needs:* 1.3, 1.5, 5.3, 6.1, 6.2; Mathlib `Matrix.rank_add_rank_le_card_of_mul_eq_zero`, `Matrix.blockDiagonal`; Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq`, `Matrix.rank_add_le`.

**Checks.**

- *A perfect reader.* For S nonempty, the family with A_(j₀) = 1_S and A_j = 0 for j ≠ j₀ reads j₀ with errors (0, 0), and only j₀. For S empty every family reads every j, all ranks and bounds being 0.
- *The error budget.* Step 4 gives rank at most #G·#I·(b + #J·e)·#S·#G ≤ τ·#S·#G², the bound the recipe exclusion forbids.
- *Translations compose.* The matrix of translation by g + g′ is the product of those of g and g′, since G is abelian. So the recipe of the translations at the elements equal to g(i) at i, over all i, is translation by g.

### Examples

The shear as a one-stage recipe; perfect readers; block-diagonal letters indexed by messages.

### Dependencies

6.1 uses 1.1, 1.3, 3.3, 3.4, 3.5, 4.4, 5.1 and 5.2. 6.2 uses 1.6, 4.1, 5.2, 5.3, 5.4, 6.1, ArithmeticTensorPricesPartII §9.3(b) and Tau Ceti `Matrix.rank_map`. 6.3 uses 1.3, 1.5, 5.3, 6.1, 6.2 and the rank lemmas of Mathlib and Tau Ceti.

## Layer 7: Testers on the book of an affine plane

A tester is a program that separates arrays of integers by their row sums through the rank of its run. This layer encodes messages on an affine plane, so that every point's message can be checked along every line through it, and turns a tester into many families of letters that read messages. Layer 6 forbids that.

### 7.1 The book of an affine plane

Define, for an integer n ≥ 2, a field F with n² elements and a bijection e = (e₁, e₂) : F → [n] × [n]: a digit string is an element j of {0, 1}^n, with value val(j) = Σ_m j_m·2^m ∈ {0, …, 2^n − 1} (Mathlib `finFunctionFinEquiv`). A message is a map x : F² → {0, 1}^n. The *book* of F has one cell for each non-vertical line ℓ(m, c) = {(u, m·u + c) : u ∈ F} and two cells (p, β), β ∈ {0, 1}, for each point p ∈ F². The *record* of a message x is the integer function on the cells with value Σ_(u ∈ F) val(x(u, m·u + c)) at the line ℓ(m, c), and −val(x(p)) − β·2^(e₂(p₁)) at (p, β), where p₁ is the first coordinate of p.

Prove:

- (a) Two non-vertical lines through a point p with different slopes meet only at p.
- (b) For every point p and digit string j there is an injection φ from F × F into the cells such that, for every message x and every slope m, Σ_(u ∈ F) record_x(φ(m, u)) = val(x(p)) − val(j).
- (c) *Rows.* For a finite set R and integers s(r), r ∈ R, let enc_x(r, c) = s(r)·record_x(c) on R × (cells). For every p and j there is an injection ψ from F × (R × F) into R × (cells) with Σ_(u ∈ F) enc_x(ψ(m, r, u)) = s(r)·(val(x(p)) − val(j)) for every x, m and r.

Route:

1. *The bits of j.* Choose a ∈ [n] different from e₁(p₁), and let β(y) = j at the index e₂(y) if e₁(y) = a, and β(y) = 0 otherwise. Then β(p₁) = 0 and Σ_(y ∈ F) β(y)·2^(e₂(y)) = val(j), since y ↦ e₂(y) is a bijection from e₁⁻¹(a) onto [n]. This needs n ≥ 2.
2. For a slope m let ℓ_m be the line through p of slope m. Put φ(m, p₁) = ℓ_m, and for u ≠ p₁ let φ(m, u) = (the point of ℓ_m above u, β(u)). φ is injective by (a): the lines differ for different m, and the point cells determine u and then m, as u ≠ p₁.
3. The sum over u has Σ_(y) val(x(ℓ_m(y))) from the line, and −val(x(ℓ_m(u))) − β(u)·2^(e₂(u)) from each u ≠ p₁. What remains is val(x(p)) − val(j).
4. (c) with ψ(m, r, u) = (r, φ(m, u)).

Locator: OAI26lib, Decoding/Grid.lean (Digit, val, val_inj, val_diff, digit_add, Book, line, record, probe, Pins, grid).

*Needs:* Mathlib `finFunctionFinEquiv`, `Field`.

**Checks.**

- *Counting.* For n = 2 and F = 𝔽₄, the book has 16 lines and 32 point cells, 48 = 3·2⁴ cells. In general it has n⁴ + 2n⁴ = 3n⁴ cells, and R × (cells) has 3·#R·n⁴.
- *Zero sums.* For j = x(p), every slope's sum is 0. For j ≠ x(p) it is a nonzero integer d with |d| < 2^n, since val is injective with values below 2^n.
- *Non-example.* Two lines through p with the same slope coincide. That is why φ uses one line for each slope, and (a) needs different slopes.

### 7.2 Testers and largeness

Define, for a finite set R (the rows), n ≥ 1, integers s(r), r ∈ R, a finite alphabet Λ, finite sets W and M, a program g on the cells R × [n²] with workspace W, and letters L : ℤ × Λ → matrices on M: g is a *tester with gap α* for (s, L) if both of the following hold, where L ∘ w puts the letters L(w(c), ·) at each cell c.

- (zero) ρ(run(g; L ∘ w)) ≥ 1 − n^(−10) for every array w : R × [n²] → ℤ whose rows all sum to 0;
- (gap) ρ(run(g; L ∘ w)) ≤ α for every array w and every integer d with 0 < |d| < 2^n such that row r sums to s(r)·d for every r.

Let cap(D, K₀, r, n) = (n^D)^(n²)·(n^(K₀))^(3rn⁴). n is *large* for (α, D, K₀, r) if n > 1, n⁵ ≥ 1000, n⁴·(n²·n^(−10) + 2^n·α^(n²)) ≤ τ, 3·cap(D, K₀, r, n) ≤ 2^(n⁵/1000) and n⁴·3rn⁴·n^(−30) ≤ τ. Lean: `IsTester`, `cap` and `IsLarge`.

Prove: for 0 ≤ α < 1 and all D, K₀ and r, every sufficiently large n is large for (α, D, K₀, r).

Route: n⁴·n^(−8) → 0. α^n → 0 (Mathlib `tendsto_pow_atTop_nhds_zero_of_lt_one`), so eventually α^n ≤ 1/4 and n⁴·2^n·α^(n²) ≤ n⁴·2^(−n) → 0. For n ≥ 3, 3·cap ≤ (n^(1 + D + 3rK₀))^(n⁴), and n^(1 + D + 3rK₀) ≤ 2^(n/1000) eventually. Finally 3r·n^(−22) → 0.

Locator: OAI26lib, Decoding/Tester.lean (Tester) and Decoding/Numbers.lean (cap, Large, often_large).

*Needs:* 2.1; Mathlib `tendsto_pow_atTop_nhds_zero_of_lt_one`.

**Checks.**

- *Gap 1.* The identity program (2.1, Checks) has rank fraction 1 for every array when M is nonempty. So it is a tester with gap 1 for every (s, L). No n is large for α = 1, since n⁴·2^n > τ. The theorem needs α < 1.
- *The condition n⁵ ≥ 1000.* Alone it forces n ≥ 4: 3⁵ = 243 and 4⁵ = 1024. The third condition forces far more (the next Check).
- *Degenerate cap.* cap(0, 0, r, n) = 1.
- *The scale.* For α = 0 the third inequality reads n⁴·n²·n^(−10) = n^(−4) ≤ 2^(−2000), so large n are at least 2^500.

### 7.3 No tester

Prove: suppose the recipe exclusion holds over k (6.2). Let R be a finite set, s(r) integers, Λ, W and M finite, D and K₀ natural numbers, α ≥ 0, n large for (α, D, K₀, #R), and suppose there is a field F with n² elements, in particular if n is prime (Mathlib `GaloisField`, `GaloisField.card`). Then there is no tester g with gap α for (s, L) on the cells R × [n²] with #W ≤ n^D and letters L light at (K₀, n). Lean: `not_isTester`.

Route:

0. *Nonempty registers.* If R is empty, the only array is the empty one. Its rows all sum to 0, and, with d = 1, each of its rows sums to s(r)·d, so (zero) and (gap) give 1 − n^(−10) ≤ ρ ≤ α. Then α^(n²) ≥ (1 − n^(−10))^(n²) ≥ 1 − n^(−8) (Mathlib `one_add_mul_le_pow`), and as n ≥ 2, n⁴·2^n·α^(n²) ≥ 2⁴·2²·(1 − 2^(−8)) = 255/4 > τ, against the third condition of largeness. So R is nonempty. As n > 1, a tester has rank fraction at least 1 − n^(−10) > 0 at the zero array, so its run is not the empty matrix: W is nonempty, and so is M, as R is. So the set S of step 4 is nonempty, and 2.3(a) applies in step 1 with M nonempty.
1. *Protocol.* Let C and σ come from lightness (1.7). For a point p and a digit string j, let G(p, j) be the program on R × (cells of the book) with workspace W^F obtained from g by the parallel product (2.3(a)) along the injection ψ of 7.1(c), followed by the twist by σ (2.3(b)).
2. *Reading.* For every message x and point p, the family j ↦ run(G(p, j); σ(L ∘ enc_x)) reads x(p) with errors (n²·n^(−10), α^(n²)). At j = x(p) every block of rows sums to 0 (7.1(c)), so the rank fraction is at least (1 − n^(−10))^(n²) ≥ 1 − n²·n^(−10) (Mathlib `one_add_mul_le_pow`). At j ≠ x(p) the block sums are s(r)·d with 0 < |d| < 2^n (7.1, Checks), so it is at most α^(n²).
3. *Approximability.* For each message x, the letters σ(L(enc_x(c), ·)) at the cells c are approximable over C with error n^(−30). By 2.2 the tuple (p, j) ↦ run(G(p, j); ·) is approximable over the family repertoire, of size #W^(n²)·(size C)^(3·#R·n⁴) ≤ cap(D, K₀, #R, n), with error 3·#R·n⁴·n^(−30).
4. Apply 6.3 with I = F² (n⁴ points), J = {0, 1}^n under addition modulo 2, G = J^I the messages, bits G = n⁵ ≥ 1000, S = W^F × (the product of copies of M over R × (cells)), b = n²·n^(−10), e = α^(n²), w = cap(D, K₀, #R, n) and δ = 3·#R·n⁴·n^(−30). The conditions of largeness are those of 6.3, which gives a contradiction.

By 6.2(c) the hypothesis holds over every field of characteristic 0, and over every field k such that k(X) satisfies Euc.

Locator: OAI26lib, Decoding/Tester.lean (Tester.protocol, Tester.refute_field, Tester.refute), there for infinite fields of prime characteristic under Prices.Existence.

*Needs:* 1.7, 2.2, 2.3, 6.2, 6.3, 7.1, 7.2; Mathlib `GaloisField`, `GaloisField.card`, `one_add_mul_le_pow`.

**Checks.**

- *Bits of the messages.* #G = (2^n)^(n⁴), so bits G = n·n⁴ = n⁵.
- *Bernoulli.* (1 − y)^N ≥ 1 − N·y for 0 ≤ y ≤ 1. With y = n^(−10) and N = n², the zero-sum rank fraction is at least 1 − n^(−8).
- *The cells.* The repertoire exponent 3·#R·n⁴ is the number of cells of R × (book) (7.1, Checks), and the workspace W^F has #W^(n²) ≤ (n^D)^(n²) elements.

### Examples

The book of 𝔽₄; the identity program as a tester with gap 1; messages on F² with n-bit values.

### Dependencies

7.1 uses Mathlib's finite fields and binary digits. 7.2 uses 2.1 and Mathlib's limits of powers. 7.3 uses 1.7, 2.2, 2.3, 6.2, 6.3, 7.1, 7.2 and Mathlib's Galois fields and Bernoulli's inequality.

## Layer 8: Detectors

A detector is a family of transition matrices over a commutative k-algebra R, read affinely from letters, together with a rank test on tensor products of slots: words of row sum zero are corrected into a vacuum, while charged words lose a fixed fraction of rank. This layer defines detectors, carries them along field extensions, and compresses a working detector into a tester, against 7.3.

### 8.1 Slots and detector tests

Define, for a commutative k-algebra C, finite-dimensional over k, and a finite set ι: a *slot* is a triple of k-subspaces H, V and H⁺ of C^ι. The tags are full, H, V and H⁺; the space of a slot at a tag is C^ι for full and the named subspace otherwise. Fix q ≥ 0 and Pos = {0, …, q}. A *detector test* D over C consists of finite sets Row, Col and Term, a tag tag(j, i) for each column j and position i, and coefficients coeff(r, j, t, i) ∈ C. For slots S_i on ι (i ∈ Pos), output_D(S) is the k-span, in the space of maps Row → ⊗_(i ∈ Pos) C^ι (tensor product over k, Mathlib `PiTensorProduct`), of the vectors r ↦ Σ_(t ∈ Term) ⊗_i coeff(r, j, t, i)·v_i, over all columns j and all families v with v_i in the space of S_i at tag(j, i). rank_D(S) is its dimension, and score_D(S) = rank_D(S)/(#ι)^(q+1), with score 0 when ι is empty. Lean: `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `DetectorTest.output` and `DetectorTest.score`.

Locator: OAI26lib, FrobeniusGraphDetection/Test.lean (Pos, Slot, Tag, Slot.space, Test, Test.run, Test.output, Test.rank, Test.score).

*Needs:* Mathlib `PiTensorProduct`, `Basis.piTensorProduct`, `Submodule.span`.

**Checks.**

- *The full test.* With one row, column and term, all tags full and all coefficients 1, the output is all of ⊗_i C^ι, of dimension (dim C·#ι)^(q+1) (Mathlib `Basis.piTensorProduct`). For ι nonempty the score is (dim C)^(q+1); for ι empty the output is 0 and the score 0.
- *The empty test.* With all tags H and H = 0 in every slot, the output is 0 and the score is 0.

### 8.2 Vaults, words and working detectors

Define, for a commutative k-algebra C, finite-dimensional over k as in 8.1, a commutative k-algebra R and a finite set I: a *vault* consists of a k-algebra map act : C → R, a k-linear isomorphism chart : R → C^I, a slot vac on I, k-subspaces N and N⁺ of R, and an element e of R. It is *good at n* if:

- chart(act(c)·x) = c·chart(x) for all c and x;
- e² = e, and e·x = 0 implies x = 0 for x ∈ N and for x ∈ N⁺;
- dim vac.H ≤ dim N + #I/n^20 and dim vac.H⁺ ≤ dim N⁺ + #I/n^20.

For a finite set B′ and a matrix T on B′ over R, T is *corrected* by the vault if there is an invertible matrix S on B′ over R such that, for all a and b: chart(S(a, b)·x) ∈ vac.V whenever chart(x) ∈ vac.V; chart((S·T)(a, b)·x) ∈ vac.H for x ∈ N; and chart((S·T)(a, b)·x) ∈ vac.H⁺ for x ∈ N⁺. For a detector test D over C, a real δ and matrices T_i on B′ over R (i ∈ Pos), the vault has *gap δ at T* if there are a finite set ι with #ι = #I·#B′, a k-linear isomorphism f : R^(B′) → C^ι with f(act(c)·x) = c·f(x), and slots S_i on ι such that, for all i and b:

- f(the vector with x at b and 0 elsewhere) ∈ S_i.V whenever chart(x) ∈ vac.V;
- f(a ↦ T_i(a, b)·x) ∈ S_i.H for x ∈ N, and ∈ S_i.H⁺ for x ∈ N⁺;
- score_D(S) + δ ≤ score_D(vac, …, vac).

For letters G : ℤ → matrices on a finite M over R and w : [n²] → ℤ, the *word* word_G(w) is the matrix on M^([n²]) with entry Π_m G(w(m))(a_m, b_m), the Kronecker product of the G(w(m)). G *reads* letters L : ℤ × Λ → matrices on M over k (Λ finite) affinely if there are u ∈ R and v : Λ → R with G(z) = u·1 + Σ_a v(a)·L(z, a) for every z. A *working detector* at (δ, K₀, n, sign) for D, with sign : Pos → ℤ, is a vault on a finite I together with G and L such that:

- #I ≤ n^(K₀) and the vault is good at n;
- e·G(z) + (1 − e)·1 is invertible for every z;
- G reads L affinely, and L is light at (K₀, n) (1.7);
- word_G(w) is corrected for every w with Σ_m w(m) = 0;
- for every integer d with 0 < |d| < 2^n and every array w : Pos × [n²] → ℤ whose row i sums to sign(i)·d for every i, the vault has gap δ at (i ↦ word_G(w(i, ·))).

Lean: `Vault`, `Vault.IsGood`, `Vault.Corrects`, `Vault.HasGap`, `word`, `ReadsAffinely` and `Works`.

Locator: OAI26lib, Theorem.lean (Vault, Vault.Good, Vault.Correct, Vault.Gap, Len, word, Reads, Works).

*Needs:* 1.7, 8.1; Tau Ceti `Matrix.kroneckerPi`.

**Checks.**

- *The idempotent.* With e = 1, injectivity on N and N⁺ holds for all subspaces. With e = 0 it holds only for N = N⁺ = 0, and then goodness forces dim vac.H ≤ #I/n^20 and dim vac.H⁺ ≤ #I/n^20.
- *Constant words.* For the input w : [n²] → ℤ constant equal to z, word_G(w) is the n²-fold Kronecker power of G(z), and Σ_m w(m) = n²·z. For n ≥ 1 this sum is zero exactly when z = 0. For n = 0 every input has sum zero, and its word is the empty Kronecker product, the 1 × 1 identity on M^∅.
- *Gap and scores.* The output of D lies in a space of dimension #Row·(dim C·#ι)^(q+1), so scores lie between 0 and #Row·(dim C)^(q+1). A gap δ > #Row·(dim C)^(q+1) is never attained.

### 8.3 Base change of detectors

Prove: let K be an extension field of k to which the automorphism σ of the lightness of L extends, as it does for K = k(X) and K = k̄ (1.7). Then base change carries a working detector at (δ, K₀, n, sign) for D over (k, C, R, I, M, Λ) to a working detector at (δ, K₀, n, sign) for the base change D_K over (K, K ⊗ C, K ⊗ R, I, M, Λ), with L read over K.

Route: base change every space, subspace and map (Mathlib `Submodule.baseChange`, `LinearMap.baseChange`). Dimensions are kept (Mathlib `Module.finrank_baseChange`), and so are #I, #ι, Row, Col and Term. Inclusions of subspaces, invertibility, idempotence and the injectivity of multiplication by e on N and N⁺ pass along base change, which preserves injective maps over a field (Mathlib `Module.Flat.lTensor_preserves_injective_linearMap`). For outputs, identify K ⊗ (⊗_i C^ι) with ⊗_i (K ⊗ C^ι) through the bases of pure tensors of basis vectors (Mathlib `Basis.piTensorProduct`). The run of D is multilinear and the spaces of the slots are spanned by k-bases, so output_(D_K)(S_K) = K ⊗ output_D(S), and scores are kept. Lightness passes by 1.7.

Locator: no counterpart in OAI26lib; the definitions are those of Theorem.lean and FrobeniusGraphDetection/Test.lean.

*Needs:* 1.6, 1.7, 8.1, 8.2; Mathlib `Submodule.baseChange`, `LinearMap.baseChange`, `Module.finrank_baseChange`, `Basis.piTensorProduct`, `Module.Flat.lTensor_preserves_injective_linearMap`.

**Checks.**

- *Degenerate.* For K = k the statement is the identity.
- *Scores are kept.* For ι nonempty, the full test of 8.1 has score (dim C)^(q+1) over k and (dim_K (K ⊗ C))^(q+1), the same number, over K. For ι empty both scores are 0, by the convention of 8.1.

### 8.4 Observation by simple quotients

Define, for a commutative k-algebra A and a k-vector space M with a compatible A-module structure: two families x, y of elements of M indexed by one set are *linked over A* if they generate the same A-submodule. A k-linear map p : M → k^n *sees* a k-subspace I ⊆ M over A if x = 0 and y = 0 for all families x, y linked over A with p(x_b) = 0 and y_b ∈ I for every index b.

Prove: if k is algebraically closed, M is finite-dimensional over k and dim I ≤ n, some p : M → k^n sees I over A.

Route: induction on n. Let H be the A-submodule generated by I. If H = 0, take p = 0. Otherwise H, finitely generated over A, has a maximal A-submodule U (Mathlib `IsCoatomic`). H/U is a simple module over the commutative algebra A, so it is one-dimensional over k (Mathlib `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, with k algebraically closed). Extend H → H/U ≅ k to a linear form f on M (Mathlib `LinearMap.exists_extend`); an element x ∈ H with f(x) = 0 lies in U. I ∩ U is a proper subspace of I, since otherwise H ⊆ U, so by induction some p′ : M → k^(n−1) sees I ∩ U. Then p = (f, p′) sees I. For linked x and y with every y_b ∈ I, every x_b lies in H. f(x_b) = 0 puts every x_b in U, hence every y_b too, as they are linked. So every y_b lies in I ∩ U, and p′ gives x = y = 0.

Locator: OAI26lib, Compression/Observe.lean (linked, sees, drop, observe).

*Needs:* Mathlib `IsCoatomic`, `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `LinearMap.exists_extend`.

**Checks.**

- *Scalars.* For A = k, linked families span the same subspace. So p sees I exactly when p is injective on I, and n ≥ dim I coordinates are needed.
- *Non-example over ℝ.* Let A = ℂ act on M = ℂ² over ℝ, and I = ℝ·(1, 0), of dimension 1. No p : M → ℝ sees I. For every z ≠ 0, x = (z, 0) is linked with y = (1, 0) ∈ I, and a real linear form on ℂ × 0 vanishes at some z ≠ 0. The algebraic closure of k is needed: the simple quotient ℂ of ℂ × 0 has dimension 2 over ℝ.

### 8.5 Cuts

Prove: let k be algebraically closed, A and Z′ commutative k-algebras, M a finite-dimensional k-space with a compatible Z′-module structure, N a finite-dimensional k-space with a compatible A-module structure, Δ : M → N a k-linear map, X and Y subspaces of M, σ : M → M a k-linear map and h = dim Δ(Y). Then there are k-linear maps a : k^h → M with image in X and β : N → k^h such that:

- (i) β sees Δ(Y) over A;
- (ii) some linear map p sees σ(Y ∩ ker Δ) over Z′ and vanishes on σ(a(k^h));
- (iii) dim ker a ≤ max(0, dim Y − dim X).

For such a *cut* (a, β), a finite set B′ and a k-linear map t of M^(B′), let Ω = β ∘ Δ ∘ t ∘ a, applied in each coordinate, on (k^h)^(B′). Then:

- (iv) *Kernel bound.* Suppose σ is injective on X, and for every x ∈ X^(B′) there is y ∈ Y^(B′) with σ(x) and σ(y) linked over Z′, and Δ(t(x)) and Δ(y) linked over A. Then dim ker Ω ≤ #B′·max(0, dim Y − dim X).
- (v) *Range bound.* If J is a finite-dimensional subspace of a k-space U and φ : U → N^(B′) is k-linear with Δ(t(x)) ∈ φ(J) for every x ∈ X^(B′), then rank Ω ≤ dim J.
- (vi) *Linkage by invertible matrices.* If y = T·x for an invertible matrix T on B′ over A, acting on families in an A-module, then x and y are linked over A. The same holds over the ring of functions Col → A, coordinatewise, for a family of invertible matrices.

Route: (i) is 8.4 with I = Δ(Y) and n = h. (ii): 8.4 gives p seeing σ(Y ∩ ker Δ) with dim(Y ∩ ker Δ) = dim Y − h coordinates (Mathlib `LinearMap.finrank_range_add_finrank_ker`). On X, the kernel of p ∘ σ has dimension at least dim X − dim Y + h, so k^h embeds into (that kernel) × k^(max(0, dim Y − dim X)). a is the first component and bounds (iii) by the second. (iv): for w in ker Ω, put x = a(w), with y as given. β(Δ(t(x))) = 0 and Δ(y) ∈ Δ(Y), so linkage and (i) give Δ(t(x)) = 0 and Δ(y) = 0. Then σ(y) ∈ σ(Y ∩ ker Δ), linked with σ(x), on which p vanishes, so (ii) gives σ(x) = 0, and injectivity gives a(w) = x = 0. By (iii), ker Ω embeds in (k^(max(0, dim Y − dim X)))^(B′). (v): the image of Ω lies in the image of J under the coordinatewise map β ∘ φ. (vi): the inverse matrix writes x back in terms of y.

Locator: OAI26lib, Compression/Cut.lean (post, block, cuts, cut, cuts.op, cuts.high, cuts.low) and Compression/Link.lean (linked_matrix, linked_columns).

*Needs:* 8.4; Mathlib `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- *h = 0.* If Δ vanishes on Y, then k^h = 0, Ω = 0 on the zero space, and both bounds hold trivially.
- *The count of (ii).* With dim X = dim Y, the kernel of p ∘ σ on X has dimension at least h, so a can be injective and (iii) gives dim ker a = 0.

### 8.6 The compressed operator of a detector

Fix k algebraically closed, a finite-dimensional commutative k-algebra C, a detector test D over C and a vault good at n on a finite nonempty I. Define:

- A = ⊗_(i ∈ Pos) R, the tensor power of R over k, a commutative k-algebra; Z = A^Col and Out = A^Row.
- The *vacuum spaces* V_t ⊆ R are the preimages under chart of the spaces of vac at the tags t. The *negative spaces* are N_H = N, N_(H⁺) = N⁺, and N_t = V_t for t = full and t = V.
- 𝒴 ⊆ Z has at column j the image in A of ⊗_i V_(tag(j, i)), and 𝒳 the image of ⊗_i N_(tag(j, i)).
- The *mask* multiplies column j by ⊗_i m_(tag(j, i)), with m_t = e for t ∈ {H, H⁺} and m_t = 1 otherwise. The *test operator* is the A-linear map Δ : Z → Out with Δ(x)(r) = Σ_j Σ_(θ ∈ Term) (⊗_i act(coeff(r, j, θ, i)))·x_j, the index θ running over the terms of D and t over the tags. h = dim Δ(𝒴). (a, β) is a cut of 8.5 for (Δ, 𝒳, 𝒴, mask), with A acting on Out and Z acting on itself.
- For matrices T_i on a finite B′ over R and Reg = B′^Pos, the *transfer* P_T on Z^Reg is (P_T x)_a = Σ_b c(a, b)·x_b. The column j of c(a, b) ∈ Z is ⊗_i of T_i(a_i, b_i) if tag(j, i) ∈ {H, H⁺}, and of the entry of the identity at (a_i, b_i) otherwise. The *compressed operator* is Ω_T = β ∘ Δ ∘ P_T ∘ a on (k^h)^Reg.

Prove, with b(D) = 1 + #Col·(2·(dim C + 1))^(q+1) (Lean: `DetectorTest.bound`):

- (a) *Vacuum.* rank_D(vac, …, vac) ≤ h, and the mask is injective on 𝒳.
- (b) *Dimensions.* h ≤ b(D)·#I^(q+1), and dim 𝒴 − dim 𝒳 ≤ n^(−20)·b(D)·#I^(q+1).
- (c) *Zero-sum words.* Suppose every T_i is corrected by the vault, and e·T_i = e·U_i entrywise for an invertible U_i. Then dim ker Ω_T ≤ #Reg·max(0, dim 𝒴 − dim 𝒳). For a working detector, every word_G(w) satisfies the second hypothesis with U the word of e·G + (1 − e)·1. That word is invertible as a Kronecker product of invertible matrices, and e·(e·G(z) + (1 − e)·1) = e·G(z) since e² = e.
- (d) *Charged words.* If the vault has gap δ at T, then rank Ω_T ≤ (h − δ·#I^(q+1))·#Reg.
- (e) *Lower bound.* If a working detector exists at (δ, K₀, n, sign) with n ≥ 1, then δ·#I^(q+1) ≤ h.
- (f) *The program.* If G reads L affinely, there is a program on the cells Pos × [n²] with workspace [h] such that, for every array w, ρ(run(program; L ∘ w)) = rank Ω_T/(h·#Reg) with T_i = word_G(w(i, ·)) and B′ = M^([n²]).

Routes:

- (a) For a column j and v_i in the vacuum spaces of the slots at the tags, the element with the tensor of the chart⁻¹(v_i) at column j lies in 𝒴. Through chart, which is C-linear, Δ of it maps to the run of D at (j, v). Multiplication by e is injective on N and N⁺, and tensor products of injective linear maps are injective, so the mask is injective on 𝒳.
- (b) h ≤ dim 𝒴 ≤ #Col·(dim R)^(q+1) = #Col·(dim C·#I)^(q+1). For the second bound, write dim 𝒴 − dim 𝒳 = Σ_j (Π_i dim V_(t_i) − Π_i dim N_(t_i)), each factor between 0 and r₀ = (dim C + 1)·#I. By goodness, dim V_t − dim N_t ≤ #I/n^20 ≤ n^(−20)·r₀, as chart is an isomorphism. A product of q + 1 factors in [0, r₀], each moved by at most ε·r₀ for some ε ≥ 0 (here ε = n^(−20)), moves by at most ε·(2r₀)^(q+1), by induction on the factors.
- (c) Let S_i correct T_i. Then for each tag t, multiplication by the entries of S_i·T_i, or of S_i at the tags full and V, sends N_t into V_t. The mask commutes with it up to an invertible matrix: e·(S_i·T_i)(a, b) = (S_i·U_i)(a, b)·e. For x ∈ 𝒳^Reg let y be the Kronecker product of the S_i, an invertible matrix over A, applied to P_T(x). Then y ∈ 𝒴^Reg. The masks of x and y are linked over Z by 8.5(vi), and Δ(P_T(x)) and Δ(y) are linked over A because Δ is A-linear. Then 8.5(iv).
- (d) The isomorphism f and the slots S_i of the gap carry Δ ∘ P_T on 𝒳^Reg into the image of output_D(S), pulled back through f in each register. By 8.5(v), rank Ω_T ≤ rank_D(S) = score_D(S)·(#I·#B′)^(q+1) ≤ (score_D(vac) − δ)·(#I·#B′)^(q+1) ≤ (h − δ·#I^(q+1))·#B′^(q+1), by (a), and #Reg = #B′^(q+1).
- (e) The charged array with w(i, 0) = sign(i), all other entries 0, and d = 1 < 2^n has a gap: score_D(S) + δ ≤ score_D(vac, …, vac) for some slots S. Scores are nonnegative, so δ ≤ score_D(vac, …, vac) = rank_D(vac, …, vac)/#I^(q+1) ≤ h/#I^(q+1) by (a), I being nonempty.
- (f) With G(z) = u·1 + Σ_a v(a)·L(z, a), every entry of the transfer of words is a product, over the cells (i, m), of entries that are linear in the signal at (i, m) with coefficients in R: the identity entry at untouched tags. So the matrix entries of Ω_T in the standard basis of (k^h)^Reg are values of multilinear forms at the signals. One gate for each pair of indices in [h] gives the program, and its run is that matrix after identifying Reg with M^(Pos × [n²]).

Locator: OAI26lib, Compression/Tensor.lean (dim_tensor, tensor_inj, box, box_mem, box_le, box_finrank, box_mul, box_inj, weave, weave_mul, weave_one, weave_unit), Compression/Algebra.lean (uses, mask, pale, dark, rooms, X, Y, selector, selector_inj, delta, dim, Cutter, cutter, vacuum, path, passage, action), Compression/Correct.lean (Sound, Guided, guided, guidedOut, guided_lands, guided_source, high, sound_word), Compression/Charged.lean (Admits, pull, response, charged, volume, low), Compression/Bounds.lean (product_gap, bound, rooms_finrank, pale_gap, dim_le, defect), Compression/Program.lean (words, atom, frac_operator, program) and Compression/Proof.lean (dim_lower).

*Needs:* 2.1, 8.1, 8.2, 8.5; Mathlib `PiTensorProduct`, `PiTensorProduct.map`, `Basis.piTensorProduct`, `MultilinearMap.mkPiAlgebra`, `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- *The constant.* For q = 0, #Col = 1 and C = k, b(D) = 1 + 1·4 = 5 ≥ #Col·(dim C)^(q+1) = 1.
- *Products move little.* For one column and q + 1 = 2 factors with r₀ = 1, f = (1/2, 1/2) and g = (1/2 + ε, 1/2 + ε), the product moves by ε + ε², and ε·(2r₀)² = 4ε bounds it for 0 ≤ ε ≤ 1/2: at ε = 0, 1/4 and 1/2 the bound reads 0 ≤ 0, 5/16 ≤ 1 and 3/4 ≤ 2. For ε < 0 it fails: at ε = −1/4 the product moves by −3/16, which is not at most 4ε = −1.
- *Vacuum at the full test.* For the full test (8.1, Checks), 𝒴 = A, Δ is the identity of A (act(1) = 1), and h = dim A = (dim C·#I)^(q+1). This is the rank of the full test at the vacuum, so (a) holds with equality.

### 8.7 The detector exclusion

Prove:

- (a) Suppose k is algebraically closed and the recipe exclusion holds over k. Let C be a finite-dimensional commutative k-algebra, D a detector test over C, δ > 0, K₀ a natural number, b = b(D) and α = max(0, 1 − δ/b). Let n be a prime, large for (α, 1 + K₀(q + 1), K₀, q + 1), with b ≤ n and b/δ ≤ n^10. Then no working detector at (δ, K₀, n, sign) for D exists, for any sign, vault on a finite I, finite nonempty M, finite Λ, G and L.
- (b) Suppose the recipe exclusion holds over an algebraic closure of k. For every finite-dimensional commutative k-algebra C, detector test D over C, δ > 0 and natural numbers K₀ and n₀, there is n ≥ n₀, depending only on n₀, q, δ, K₀, #Col and dim C, such that no working detector at (δ, K₀, n, sign) for D exists over k, for any sign, vault, M, Λ, G and L as in (a).
- (c) (b) holds over every field of characteristic 0, and over every field k such that k̄ satisfies Euc.

Lean: `not_works_of_isAlgClosed` for (a) and `exists_forall_not_works` for (b); (c) is (b) with 6.2(a) and 6.2(c).

Routes:

- (a) Suppose a working detector exists. If I is empty, both scores of a gap are 0 (8.1), so no gap δ > 0 exists, while the charged array of 8.6(e) has one; so I is nonempty, and 8.6 applies. 8.5 gives a cut, as k is algebraically closed. By 8.6(e), h ≥ δ·#I^(q+1) > 0, and by 8.6(b), h ≤ b·#I^(q+1) ≤ n·(n^(K₀))^(q+1) = n^(1 + K₀(q+1)). 8.6(f) gives a program on Pos × [n²] with workspace [h], and it is a tester with gap α for (sign, L). For zero rows, 8.6(c) and (b) give dim ker Ω ≤ #Reg·n^(−20)·b·#I^(q+1) ≤ #Reg·n^(−10)·h, using b/δ ≤ n^10 and δ·#I^(q+1) ≤ h, so the rank fraction is at least 1 − n^(−10). For charged rows, 8.6(d) gives rank fraction at most 1 − δ·#I^(q+1)/h ≤ 1 − δ/b ≤ α. L is light at (K₀, n). Then 7.3, with R = Pos, workspace exponent 1 + K₀(q + 1) and n prime, gives a contradiction.
- (b) b and α depend only on q, #Col, dim C and δ, and α < 1 as δ > 0. By 7.2 there is N such that every n ≥ N is large for (α, 1 + K₀(q + 1), K₀, q + 1) with b ≤ n and b/δ ≤ n^10. Take a prime n ≥ max(n₀, N) (Mathlib `Nat.exists_infinite_primes`). Over k̄, (a) excludes working detectors. Over k, a working detector would give one over k̄ by 8.3, for the base change of D, which has the same #Col and a coefficient algebra of the same dimension.
- (c) 6.2(c) for k̄, which has characteristic 0 when k has.

Locator: OAI26lib, Compression/Proof.lean (impossible, obstruction) and Theorem.lean (the class Theorem), there for algebraically closed fields of prime characteristic under Prices.Existence.

*Needs:* 4.1, 6.2, 7.2, 7.3, 8.1, 8.2, 8.3, 8.5, 8.6; Mathlib `Nat.exists_infinite_primes`, `AlgebraicClosure`.

**Checks.**

- *The kernel arithmetic.* n^(−20)·b·#I^(q+1) = n^(−10)·(b/δ)·n^(−10)·δ·#I^(q+1) ≤ n^(−10)·n^10·n^(−10)·h = n^(−10)·h.
- *The gap is below 1.* For δ > 0, α = max(0, 1 − δ/b) < 1, as 7.2 needs. For δ ≥ b, α = 0, and charged words have rank fraction 0.
- *Workspace.* With q = 0 and K₀ = 1, the workspace bound is n^2, and b ≤ n gives h ≤ n·#I ≤ n·n.

### Examples

The full and the empty detector test; vaults with e = 1; constant words; the observation lemma over ℝ and over ℂ.

### Dependencies

8.1 uses Mathlib's tensor powers. 8.2 uses 1.7, 8.1 and the Tau Ceti Kronecker product of families. 8.3 uses 1.6, 1.7, 8.1, 8.2 and Mathlib's base change. 8.4 uses Mathlib's simple modules over commutative algebras. 8.5 uses 8.4. 8.6 uses 2.1, 8.1, 8.2 and 8.5. 8.7 uses 4.1, 6.2, 7.2, 7.3, 8.1, 8.2, 8.3, 8.5 and 8.6.

## Downstream consumers

- *RankTestsAndBlockApproximationPartII*, a Part II on the extraction of approximable tuples from codes, which lies outside this roadmap, would use 1.1–1.3: tuples, isomorphisms, short exact sequences, nearness with its symmetry, and approximability with its closure properties.
- *DivisorClassesOnSurfacesOverFiniteFields* can cite 7.3 and 8.7 for the rank-test step of the library's route to its surface statement, whose class Coding.Theorem follows from 8.7(b) over every algebraically closed field of prime characteristic that has the recipe exclusion (Conventions, "Reading the library"). In prime characteristic both hold given the recipe exclusion (6.2) over the field in question, or over its algebraic closure for 8.7.

## Scope and ownership

This roadmap owns:

- tuples on alphabets, repertoires, nearness and approximability over a repertoire, linear contexts, the base change of approximability, and lightness (Layer 1);
- the rank of the Kronecker product and of the block sum of a finite family of matrices (1.5). AsymptoticSpectra proves the two-matrix cases only as lemmas inside the route of its §3.2, on flattening ranks; the forms for finite families, which 2.3 and 6.3 use, have no other owner;
- programs that read each cell once, their runs, family repertoires, parallel products and twists (Layer 2);
- the scaling isomorphism E_(x·c) ≅ E_c of arrow extensions of quiver representations, and the resulting punctured line through an extension of tuples (3.1). The arrow extension and the classification of extensions with fixed end terms are already in Tau Ceti (`TauCeti.QuiverRep.arrowExtension`, `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends`), and QuiverRepresentations §4.1 uses them, while its list of Tau Ceti suppliers names them; QuiverRepresentations states no degenerations of representations;
- depth, stability, packing and propagation (3.2–3.5);
- layouts and costs of matrices under a price system, their calculus and closure (Layer 4);
- strips, excess, the shear identity for every finite abelian group, and the absence of cheap shears (Layer 5);
- recipes, the recipe exclusion with its base change and its characteristic-0 form, and reading messages by rank (Layer 6);
- the book of an affine plane over a finite field, testers, largeness, and the absence of testers (Layer 7);
- slots, detector tests, vaults, working detectors and their base change, observation by simple quotients, cuts, the compressed operator of a detector, and the detector exclusion (Layer 8).

Stated elsewhere and used here, not restated:

- SpectralPointsOfPlacedTensors: placed tensors and their products (§1.3), contraction as restriction (§1.4), the curve lemma (§3.1), prices (§4.1), their laws (§4.3), the sum bound (§4.4), closure at a fixed placement (§4.5) and price systems (§5.1).
- ArithmeticTensorPricesPartII: a price system on the Euclidean plane over every field of characteristic 0 (§9.3(b)). The characteristic-0 forms of 6.2, 7.3 and 8.7 rest on it, and its route goes through the inputs that its §8.1 states with locators.

Not in this roadmap:

- *The extraction of approximable tuples from codes.* It is the subject of a Part II, which would use 1.1–1.3 (Downstream consumers above).
- *Planar price systems in prime characteristic.* Euclidean planar price systems over fields of prime characteristic are the subject of PlanarPricesInPositiveCharacteristic: its §4.3 gives, in each prime characteristic, the planar dual-test price that the library's exclusions assume, and its §6.4(c) a price system on ℝ² with Euclidean wires over every field. This roadmap neither states nor uses them. In prime characteristic its exclusions keep the recipe exclusion, or Euc of an extension field, as a hypothesis.
- *Dual-test prices.* The library states its exclusions under a dual-test price on the plane with Euclidean wires (ArithmeticTensorPricesPartII §8.4) over fields of prime characteristic. Here every cost is taken under a price system. No comparison between the two notions is stated or used.
- *The manuscript's form.* The simultaneous approximation of OAI26TCD (Definitions 2.1–2.3 and Example 2.4, p. 8), its rank tests (Definitions 2.5–2.6, p. 9), its Theorem 2.7 (p. 9) and its Corollaries 2.14 (p. 13) and 2.22 (p. 17) are not stated here. Nothing here depends on them.
- *Designs.* The affine plane AG(2, F) as a resolvable design is not stated: 7.1 uses only the fact that two lines through a point with different slopes meet only there. StronglyRegularGraphsAndDesigns Layer 5 treats designs and projective planes.

*Comparison with the manuscript.* OAI26TCD proves a rank-test statement of another form, its Theorem 2.7 (p. 9). Neither statement is deduced from the other here. Against 7.3, the manuscript works:

- over an algebraic closure of 𝔽_p, where 7.3 works over every field with the recipe exclusion (6.2(c));
- with symbols in ℤ/n for n = ℓ^t and a subgroup of bounded order, where 7.3 has integers and no subgroup;
- along a sequence of levels with an asymptotic workspace bound log dim W = o(st), where 7.3 has one level n, explicit inequalities (7.2) and #W ≤ n^D;
- with s + 1 columns, s ≍ t² a prime power, and h rows with signs ±1, where 7.3 has n² columns and any integer signs;
- with approximation in the sense of its Definition 2.3 (p. 8), where 7.3 has lightness (1.7).

The manuscript's block approximation (Definition 2.11, p. 10) is a property of operators on two registers A ⊗ B: lying in the closure of bounded products of block and local operators, up to a term of small relative rank. It corresponds to recipes composed with R ⊗ 1 up to small rank (6.1–6.2), not to approximability (1.3), which this roadmap's title calls block approximation and whose counterpart there is simultaneous approximation (Definition 2.3, p. 8). Its exchange obstruction (Lemma 2.12, p. 10) corresponds to 5.4–6.2, and its Theorem 2.20 and Lemma 2.21 (p. 15) to 4.1 and 4.4. Its route to a detector-type statement (Section 7, p. 35, with Subsections 7.2–7.3, p. 37) chooses rows and columns by leading monomials, where 8.4–8.6 use one-dimensional simple quotients.

Roadmaps that use nearby words do not own these objects. A tuple is a representation of the quiver with one vertex and one loop per letter, but QuiverRepresentations states nothing about approximation, nearness or depth. Tuples of matrices up to simultaneous conjugation are studied through their invariants in SchurWeyl Layer 10, a different question. StructuredBlockOperators approximates operators by block-constant ones in the Frobenius norm, a numerical notion unrelated to the algebraic approximation here. The rank of a Kronecker product appears as an API remark in CocliquesColouringsAndTheta §6.2, as an inequality. ElementarySubgroupsOfChevalleyGroups §0.3 has the Weyl element whose action on G² is 5.3(a).

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`, `Matrix.rank_submatrix`, `Matrix.rank_one`, `Matrix.rank_add_rank_le_card_of_mul_eq_zero` (over a field, A·B = 0 gives rank A + rank B at most the inner dimension).
- `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`: `Matrix.kronecker`; `Mathlib/Data/Matrix/Block.lean`: `Matrix.blockDiagonal`; `Matrix.mulVecLin`.
- Linear algebra: `Module.Finite`, `Module.finBasis`, `LinearMap.pi`, `LinearMap.prodMap`, `Function.Exact` (exactness at the middle term, used for short exact sequences of tuples), `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`; `Mathlib/LinearAlgebra/Basis/VectorSpace.lean`: `LinearMap.exists_extend` (a linear map on a subspace of a vector space extends to the whole space).
- Base change: `Mathlib/LinearAlgebra/TensorProduct/Tower.lean`: `LinearMap.baseChange`, `Submodule.baseChange`; `Mathlib/LinearAlgebra/Dimension/Constructions.lean`: `Module.finrank_baseChange`; `Mathlib/RingTheory/Flat/Basic.lean`: `Module.Flat.lTensor_preserves_injective_linearMap`.
- Tensor powers and multilinear maps: `PiTensorProduct`, `PiTensorProduct.map`; `Mathlib/LinearAlgebra/PiTensorProduct/Basis.lean`: `Basis.piTensorProduct` (the pure tensors of basis vectors form a basis); `MultilinearMap`, `MultilinearMap.mkPiAlgebra`.
- `FreeAlgebra`, `FreeAlgebra.lift`.
- `Mathlib/RepresentationTheory/AlgebraRepresentation/Basic.lean`: `IsSimpleModule.finrank_eq_one_of_isMulCommutative` (a finite-dimensional simple module over a commutative algebra over an algebraically closed field is one-dimensional); `IsCoatomic`.
- Fields: `Field`, `RatFunc`, `AlgebraicClosure`, `IsAlgClosed`; `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`: `IsAlgClosure.equivOfEquiv`, `IsAlgClosure.equivOfEquiv_algebraMap` (an isomorphism of fields extends to their algebraic closures, compatibly with the inclusions); `Mathlib/FieldTheory/Finite/GaloisField.lean`: `GaloisField`, `GaloisField.card` (for a prime p and n ≠ 0, GaloisField p n has p^n elements).
- Numbers and limits: `Mathlib/Algebra/BigOperators/Fin.lean`: `finFunctionFinEquiv`; `Mathlib/Algebra/Order/Ring/Pow.lean`: `one_add_mul_le_pow` (1 + n·a ≤ (1 + a)^n for a ≥ −2); `tendsto_pow_atTop_nhds_zero_of_lt_one`; `Nat.exists_infinite_primes`; `Real.logb`.
- `EuclideanSpace`, the plane `EuclideanSpace ℝ (Fin 2)`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_map` (over fields, applying a ring homomorphism entrywise keeps the rank), `Matrix.rank_add_le`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (the rank of a two-block diagonal matrix is the sum of the ranks), `Matrix.exists_eq_mul_fin_rank` (a matrix factors through [rank]), `Matrix.rank_le_iff_exists_mul_mul_eq` (rank A′ ≤ rank A exactly when A′ = U′·A·U).
- `TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean`: `Matrix.kroneckerPi` (the Kronecker product of a finite family), `Matrix.kroneckerPi_mul`, `Matrix.kroneckerPi_one`.
- `TauCeti/RepresentationTheory/Quiver/Representation/Basic.lean`: `TauCeti.QuiverRep` (representations of a quiver over a ring, as functors from its path category to modules, with no finiteness); used in 3.1.
- `TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Basic.lean`: `TauCeti.QuiverRep.arrowExtension` (for representations of a quiver over a field, the representation with spaces U_i × V_i and upper triangular arrow maps with corner c), `TauCeti.QuiverRep.arrowExtensionComplex_shortExact` (its inclusion and projection form a short exact sequence), `TauCeti.QuiverRep.arrowExtensionSection` (the section of the projection of the zero-corner extension); used in 3.1.
- `TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Classification.lean`: `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends` (every short exact sequence of representations is isomorphic to an arrow extension by an isomorphism fixing the inclusion and the projection); used in 3.1.
- `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`: `TauCeti.CoordTensor` (a tensor given by its format and its array of coordinates, with the Kronecker product `*`) and `TauCeti.CoordTensor.restrictLE` (restriction by a Kronecker product of matrices); the restated price systems of the Lean file are written on them, as in SpectralPointsOfPlacedTensors.

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- §1.3: placed tensors, their products and grouping; the wire of two legs placed at two sites (its Checks); used in 4.2 and 4.3.
- §1.4(a): contracting two legs of equal dimension at one party is a restriction; used in 4.3(c).
- §3.1(d): the curve lemma over an infinite field; used in 4.4.
- §4.1: prices are monotone, additive on nonzero tensors, nonnegative and constant on ≈-classes; used in 4.2 and 4.3.
- §4.3: label and wire values, the diameter and tree bounds of the shared-bit price, and price 0 for tensors with all legs at one party; used in 4.1 and 4.3.
- §4.4: the sum bound by the shared-bit price; used in 4.3(b).
- §4.5: closure of price bounds at a fixed placement; used in 4.4.
- §5.1: price systems on a pseudometric space, vanishing at zero tensors, with the laws of §§4.3–4.4; used in Layers 4–6. The Lean file restates `IsNonzero`, `label`, `pad`, `IsPrice` and `PriceSystem` under these names.

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §9.3(b): over every field of characteristic 0 there is a price system on ℝ² whose wire pseudometric is the Euclidean distance; used in 6.2(c). Only the existence is used, not the value of the shared-bit price.

## References

- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, at commit 25d68c0; machine-written and unrefereed, cited by module and declaration name.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release preprint, December 19, 2026 edition, in the same repository; not peer reviewed. Printed numbers and pages.
