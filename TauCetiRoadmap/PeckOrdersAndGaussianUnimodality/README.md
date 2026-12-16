# Roadmap: Peck orders, the sl₂ method and the unimodality of Gaussian coefficients

**Summary.** This roadmap develops the linear-algebraic theory of Sperner properties for finite graded orders, and applies it to Young's lattice to prove Sylvester's theorem.

A finite graded order of total rank `R` is *Peck* if it has three properties:

- its rank numbers are symmetric;
- its rank numbers are unimodal;
- no family containing no chain of `k + 1` elements is larger than its `k` largest levels together (*strongly Sperner*).

The headline theorems are these.

- *Stanley's criterion (1980).* Suppose a finite graded order carries a linear operator `U`, raising every element to a combination of the elements that cover it, such that the power `U^{R−2i}` maps the span of level `i` bijectively onto the span of level `R − i` for every `i ≤ R/2`. Then the order is Peck.
- *Proctor's sl₂ criterion (1982).* Suppose a raising operator `U` and a lowering operator `D` satisfy `UD − DU = H`, where `H` multiplies each element of level `i` by `2i − R`. Then `(H, U, D)` is an sl₂-triple, Stanley's hypothesis holds, and the order is Peck. Such structures multiply: a product of two orders that carry them carries one.
- *Young's lattice `L(m, n)`.* The partitions with at most `m` parts, each at most `n`, ordered by containment of Young diagrams, form a Peck order. Its rank numbers are the coefficients of the Gaussian polynomial `[m+n m]`. It carries the explicit sl₂ structure of 4.3.
- *Sylvester's theorem (1878).* For `k ≤ n`, the coefficients of the Gaussian polynomial `[n k]` are symmetric and unimodal.

**Place in Tau Ceti.** The Gaussian polynomial `[n k] ∈ ℕ[t]` and its basic identities come from *Arithmetic statistics, Part IV* (§3.2). This roadmap adds their combinatorial interpretation through `L(m, n)`, together with the symmetry and unimodality of their coefficients. The sl₂-triples are Mathlib's `IsSl2Triple`.

The roadmap is the linear-algebraic counterpart of *Symmetric chain decompositions, Sperner properties and Dedekind numbers*, which owns the combinatorial (chain-decomposition) proofs, including the strong Sperner property of products of chains. The balanced Laurent Gaussian binomials of *Quantum enveloping algebras* are a different normalization and are not used.

## How to read the build

The layers are built in order.

- **Layer 1** defines Peck orders and derives the Sperner property.
- **Layer 2** proves Stanley's criterion.
- **Layer 3** proves Proctor's criterion: it builds the operator `H_R`, the notion of a Proctor structure, the sl₂ facts it needs, and the product construction.
- **Layer 4** constructs Young's lattice and its explicit sl₂ structure, and proves Sylvester's theorem.

## Conventions

- **Graded orders.** `α` is a finite partial order with decidable equality and `[GradeOrder ℕ α]`. A *total rank* `R` is a natural number with `grade ℕ x ≤ R` for all `x`. *Level `i`* is `{x | grade ℕ x = i}`, and `Nᵢ` is its cardinality.
- **The vector space.** Vectors are functions `α → ℚ`, and `e_x = Pi.single x 1`. `V_i` is the span of the `e_x` with `x` in level `i`.
- **Operators.** Operators are elements of `Module.End ℚ (α → ℚ)`. Commutators are written as ring expressions, `U * D − D * U`. Where Lie-theoretic statements are needed, `Module.End ℚ (α → ℚ)` is regarded as a Lie ring through Mathlib's `LieRing.ofAssociativeRing`, whose bracket is this commutator (`LieRing.of_associative_ring_bracket`).
  - `U` is *order-raising* if `U e_x` is a combination of the `e_y` with `x ⋖ y`.
  - `D` is *order-lowering* if `D e_x` is a combination of the `e_y` with `y ⋖ x`.
  - `H_R` is the diagonal operator `e_x ↦ (2 · grade ℕ x − R) e_x`.
- **Proctor structure.** A pair `(U, D)` with `U` order-raising, `D` order-lowering and `U * D − D * U = H_R`.
- **Gaussian polynomials.** `[n k] ∈ ℕ[t]` is the Gaussian polynomial of *Arithmetic statistics, Part IV*, §3.2. It is defined by `[n 0] = 1`, `[0 k+1] = 0` and `[n+1 k+1] = [n k] + t^{k+1}[n k+1]`. Its coefficients are read with Mathlib's `Polynomial.coeff`.
- **Young's lattice.** `L(m, n)` is the type of antitone maps `λ : Fin m → Fin (n + 1)` (so `λ₁ ≥ ⋯ ≥ λ_m`, each at most `n`), with the pointwise order (containment of Young diagrams). Its grade is `|λ| = ∑ r, λ_r`, and its total rank is `mn`.
  - Boxes are indexed `(r, c)`, 1-based, with `1 ≤ r ≤ m` and `1 ≤ c ≤ n`.
  - *Adding a box in row `r`* means `λ_r ↦ λ_r + 1`; the added box is `(r, λ_r + 1)`.
  - Row `r` is *addable* if `λ_r < n` and either `r = 1` or `λ_{r−1} > λ_r`. Row `r` is *removable* if `λ_r > 0` and either `r = m` or `λ_{r+1} < λ_r`.
  - Mathlib's `YoungDiagram` is ungraded and unbounded. `L(m, n)` is taken as antitone maps rather than as a subtype of `YoungDiagram` so that it is a finite type with the pointwise order directly, its grade is a plain sum, and its rows are indexed by `Fin m`.

## Layer 1: Peck orders

### 1.1 Definition

*Needs:* nothing earlier in this roadmap.

`α` is *Peck of total rank `R`* if three conditions hold:

- for `i ≤ R`, `Nᵢ = N_{R−i}` (rank-symmetric);
- for `i ≤ j ≤ R/2`, `Nᵢ ≤ N_j` (rank-unimodal);
- for `k ≤ R + 1`, every finset `s` containing no chain of `k + 1` elements satisfies `#s ≤ ∑_{j=1}^{k} N_{(R+1−j)/2}` (strongly Sperner).

By the first two conditions, the right-hand side of the third is the total size of the `k` largest levels.

### 1.2 Sperner property

*Needs:* 1.1.

If `α` is Peck of total rank `R`, then every antichain has at most `N_{R/2}` elements, and `Nᵢ ≤ N_{R/2}` for all `i`.

*Check:* `Finset (Fin 1)`, the chain `∅ < {0}`, is Peck of total rank `1`.

*Check:* consider the order with two minimal elements, one middle element above both, and two maximal elements above it. Its levels have sizes `2, 1, 2`, so it is rank-symmetric but not rank-unimodal, hence not Peck.

## Layer 2: Stanley's criterion

### 2.1 Disjoint chains from full rank

*Needs:* nothing earlier in this roadmap.

Let `U` be order-raising and `i < j`. A *saturated chain from level `i` to level `j`* is a sequence `x_i ⋖ x_{i+1} ⋖ ⋯ ⋖ x_j` with `x_l` in level `l`.

- If `U^{j−i}` restricted to `V_i → V_j` is injective, there are `Nᵢ` pairwise disjoint saturated chains from level `i` to level `j`.
- If it is surjective, there are `N_j` pairwise disjoint saturated chains from level `i` to level `j`.

The case `j = i + 1` is an order matching [St13, Lemma 4.5]: an injection `f` from level `i` to level `i + 1` with `x ⋖ f(x)`, or an injection `g` from level `i + 1` to level `i` with `g(y) ⋖ y`.

Proof outline: the matrix of `U^{j−i}` from level `i` to level `j` is the product of the matrices of `U` between consecutive levels. A nonzero maximal minor of it expands, by the Cauchy–Binet formula, into products of minors of these matrices, and those into products of entries; a nonzero term gives the chains, since the entry of `U` at `(x, y)` is nonzero only when `x ⋖ y`.

*Check:* consecutive matchings alone do not suffice for 2.2. Take levels `{a₁, a₂}`, `{b₁, b₂, b₃}`, `{c₁, c₂}` with covers `a₁ ⋖ b₁`, `a₂ ⋖ b₂`, `b₂ ⋖ c₂`, `b₃ ⋖ c₁`, and `R = 2`. The rank numbers `2, 3, 2` are symmetric and unimodal, and `U` with `e_{a₁} ↦ e_{b₁}`, `e_{a₂} ↦ e_{b₂}`, `e_{b₂} ↦ e_{c₂}`, `e_{b₃} ↦ e_{c₁}`, `e_{b₁} ↦ 0` is injective `V₀ → V₁` and surjective `V₁ → V₂`. But `U²` kills `e_{a₁}`, so the several-level case of 2.1 does not apply from level `0` to level `2`; and indeed `{a₁, a₂, b₁, b₃, c₁, c₂}` has `6` elements and no chain of `3`, while the two largest levels hold `5`. The order is not Peck.

### 2.2 Stanley's criterion

*Needs:* 1.1, 2.1.

Let `U` be order-raising and `R` a total rank. Suppose that for every `i ≤ R/2`, `U^{R−2i}` maps `V_i` bijectively onto `V_{R−i}`. Then `α` is Peck of total rank `R`.

- *Rank symmetry and unimodality:* from the bijections and the factorization of `U^{R−2i}` through consecutive levels.
- *The strongly Sperner property:* Stanley [St80, Lemma 1.1]. Let `1 ≤ k ≤ R + 1` and `c = (R + 1 − k) / 2`. By rank symmetry, `N_c + ⋯ + N_{c+k−1}` is the right-hand side of the strongly Sperner clause of 1.1, and `c + k − 1` is `R − c` or `R − c − 1`.
  - Since `U^{R−2c}` is injective on `V_c`, 2.1 gives `N_c` pairwise disjoint saturated chains from level `c` to level `R − c`; as `N_c = N_{R−c}`, they cover both levels.
  - For `i < c`, `U` is injective on `V_i`, because `U^{R−2i}` factors through it; so 2.1 with `j = i + 1` gives an order matching from level `i` into level `i + 1`. Dually, for `j > R − c`, `U` maps `V_{j−1}` onto `V_j`, because `U^{2j−R}` from `V_{R−j}` factors through it; so 2.1 gives an order matching from level `j` into level `j − 1`.
  - Following these matchings attaches every element below level `c` or above level `R − c` to one of the `N_c` chains. Every remaining element lies strictly between levels `c` and `R − c`, hence in levels `c, …, c + k − 1`, and forms a chain by itself.
  - Each chain `C` of this partition meets levels `c, …, c + k − 1` in `min(k, #C)` elements. A family with no chain of `k + 1` elements meets `C` in at most `min(k, #C)` elements, so it has at most `N_c + ⋯ + N_{c+k−1}` elements.

*Check:* for the two-element chain `Finset (Fin 1)` with `U e_∅ = e_{0}` and `U e_{0} = 0`, the hypothesis holds with `R = 1`.

## Layer 3: Proctor's sl₂ criterion

### 3.1 Proctor structures are sl₂-triples

*Needs:* nothing earlier in this roadmap.

If `(U, D)` is a Proctor structure of total rank `R`, then:

- `H_R * U − U * H_R = 2 • U`, because `U` raises grade by one;
- `H_R * D − D * H_R = −(2 • D)`, because `D` lowers grade by one;
- `U * D − D * U = H_R`, by definition.

When `H_R ≠ 0`, these say that `IsSl2Triple H_R U D` holds for the Lie ring structure `LieRing.ofAssociativeRing` on `Module.End ℚ (α → ℚ)`.

### 3.2 The bijectivity theorem for sl₂

*Needs:* nothing earlier in this roadmap.

Let `M` be a finite-dimensional `ℚ`-vector space and `h, e, f ∈ Module.End ℚ M` with `h e − e h = 2e`, `h f − f h = −2f` and `e f − f e = h`. For each `k : ℕ`, `e^k` maps the `(−k)`-eigenspace of `h` bijectively onto its `k`-eigenspace.

Proof outline: use the commutation formula `f eʲ = eʲ f − j e^{j−1} (h + j − 1)`, which follows from `⁅e, f⁆ = h` and `⁅h, e⁆ = 2e` by induction on `j` (`j = 1` gives `ef − h`, `j = 2` gives `e²f − 2e(h + 1)`). Show that `eʲ` is injective on `M_{−k}` for all `j ≤ k`, by downward induction on the weight (the eigenspaces vanish for `k` large, since `M` is finite-dimensional). If `v ∈ M_{−k}` is nonzero and `j ≤ k` is least with `eʲ v = 0`, then `0 = f eʲ v = eʲ f v − j (j − 1 − k) e^{j−1} v`. Applying `e` gives `e^{j+1} f v = 0` with `f v ∈ M_{−k−2}`, so `f v = 0` by induction; since `j (j − 1 − k) ≠ 0`, this forces `e^{j−1} v = 0`, a contradiction. So `e^k` is injective from `M_{−k}` to `M_k`. The triple `(−h, f, e)` satisfies the same relations, so `f^k` is injective from `M_k` to `M_{−k}`; the two eigenspaces have equal dimension, and `e^k` is a bijection. Complete reducibility is not needed.

### 3.3 Proctor's criterion

*Needs:* 2.2, 3.1, 3.2.

If `α` has a Proctor structure of total rank `R`, then `α` is Peck of total rank `R` ([Pr82a, Theorem 1], which also proves the converse; the locator is as stated in [Len14, Theorem 3.3]). This is 3.1, then 3.2 with `V_i` the `(2i − R)`-eigenspace of `H_R`, then 2.2. The bound `grade ℕ x ≤ R` of a total rank is automatic here: if `x` had grade `g > R`, then `e_x` would lie in the `(2g − R)`-eigenspace of `H_R`, which 3.2 puts in bijection with the `(R − 2g)`-eigenspace, the span of the empty level `R − g < 0`, which is zero.

### 3.4 Products

*Needs:* 3.3.

`GradeOrder ℕ (α × β)`, with `grade (a, b) = grade a + grade b`. Its covering law follows from Mathlib's description of covers in `α × β` (`Prod.mk_covBy_mk_iff`: one coordinate covers, the other is equal).

If `(U, D)` is a Proctor structure on `α` of total rank `R` and `(U', D')` one on `β` of total rank `S`, then `(U ⊗ 1 + 1 ⊗ U', D ⊗ 1 + 1 ⊗ D')` is a Proctor structure of total rank `R + S`. Here `(U ⊗ 1) e_{(a,b)} = ∑_{a'} (U e_a)(a') · e_{(a',b)}`, and similarly for the other terms. Hence `α × β` is Peck.

### 3.5 Chains

*Needs:* 3.3.

`GradeOrder ℕ (Fin (t + 1))` with `grade v = v`. On `Fin (t + 1)`, the operators `U e_v = (v + 1)(t − v) e_{v+1}` (with `U e_t = 0`) and `D e_{v+1} = e_v` (with `D e_0 = 0`) form a Proctor structure of total rank `t`.

*Check:* on `Fin 3` (`t = 2`), `U` has weights `2, 2`, and `U * D − D * U` acts on levels `0, 1, 2` by `−2, 0, 2`.

## Layer 4: Young's lattice and Sylvester's theorem

### 4.1 Young's lattice

*Needs:* nothing earlier in this roadmap.

The following API for `L(m, n)`:

- the type, with its `Fintype` and `DecidableEq` instances;
- `GradeOrder ℕ (L(m, n))` with `grade λ = ∑ r, λ_r`;
- covers are exactly "add one box";
- the total rank is `mn` [St13, Proposition 6.2].

*Check:* `L(1, n)` is order-isomorphic to `Fin (n + 1)`, and `L(m, 1)` to `Fin (m + 1)`.

### 4.2 Rank-generating function

*Needs:* 4.1; *Arithmetic statistics, Part IV*, §3.2.

For all `m, n, j`: `#{λ ∈ L(m, n) | |λ| = j} = ([m+n m]).coeff j` [St13, Theorem 6.6].

Proof outline: induct on `m + n`. Split according to the last part `λ_m`. If `λ_m = 0`, the partition lies in `L(m − 1, n)`. If `λ_m > 0`, subtracting `1` from every part gives an element of `L(m, n − 1)` with size reduced by `m`. This is the successor recursion `[N K] = [N−1 K−1] + t^K [N−1 K]` of *Arithmetic statistics, Part IV*, with `N = m + n` and `K = m`.

*Check:* the rank numbers of `L(2, 2)` are `1, 1, 2, 1, 1`, the coefficients of `[4 2] = 1 + t + 2t² + t³ + t⁴`. Those of `L(3, 4)` are `1, 1, 2, 3, 4, 4, 5, 4, 4, 3, 2, 1, 1`.

### 4.3 The explicit sl₂ structure

*Needs:* 3.5, 4.1.

Define order-raising `U` and order-lowering `D` on `L(m, n)` by
- `U e_λ = ∑_{r addable} (n − c + r)(m − r + c) · e_{λ + box(r)}`, where `c = λ_r + 1`, and
- `D e_λ = ∑_{r removable} e_{λ − box(r)}`.

Then `(U, D)` is a Proctor structure of total rank `mn`. Explicit raising and lowering operators of this kind on `L(m, n)` are the linear-algebra proof of [Pr82b] (see the account in [Ek18, §3]); the normalisation of the coefficients above is this roadmap's.

Proof outline: off-diagonal terms of `U * D − D * U` cancel, because adding box `A` and removing box `B ≠ A` commute and the coefficient depends only on the box added. On the diagonal, the box `(r, c)` has weight `(n − k)(m + k)` with content `k = c − r`. The identity
`∑_{addable} (n − k)(m + k) − ∑_{removable} (n − k)(m + k) = mn − 2|λ|`
follows by induction on `|λ|`.

*Check:* for `m = 1` the coefficients `(n − c + 1) · c` are the chain weights of 3.5 with `t = n` and `v = c − 1`.

*Check:* for `L(2, 2)` and `λ = ∅`, `U e_∅ = 4 e_{(1)}`, and `(U * D − D * U) e_∅ = −4 e_∅ = (2 · 0 − 4) e_∅`.

### 4.4 `L(m, n)` is Peck

*Needs:* 3.3, 4.3.

This follows from 4.3 and 3.3 ([St80]; [Pr82b]). In particular, `L(m, n)` has the Sperner property; rank symmetry, rank unimodality and the Sperner property, without the strongly Sperner property, are [St13, Corollary 6.10].

### 4.5 Sylvester's theorem

*Needs:* 4.2, 4.4.

For `k ≤ n`, write `c_j = ([n k]).coeff j`. Then:

- the degree of `[n k]` is `k(n − k)`;
- `c_j = c_{k(n−k)−j}` for `j ≤ k(n − k)`;
- `c_i ≤ c_j` for `i ≤ j ≤ k(n − k)/2`.

Proof: `[n k]` is the rank-generating function of `L(k, n − k)` by 4.2, which is Peck by 4.4. This is the argument of [St13, Corollary 6.10 and the remark after it], which credits the unimodality to Sylvester (1878).

*Check:* the coefficients of `[6 3]` are `1, 1, 2, 3, 3, 3, 3, 2, 1, 1`. Those of `[8 4]` are `1, 1, 2, 3, 5, 5, 7, 7, 8, 7, 7, 5, 5, 3, 2, 1, 1`.

## Scope and ownership

In scope: everything in Layers 1–4.

Outside this roadmap:

- the definition and basic identities of the Gaussian polynomial, which belong to *Arithmetic statistics, Part IV* (§3.2);
- symmetric chain decompositions, and the strong Sperner property of products of chains, which belong to *Symmetric chain decompositions, Sperner properties and Dedekind numbers*;
- the Peck product theorem for Peck orders without an sl₂ structure (Proctor–Saks–Sturtevant, Canfield);
- hard-Lefschetz applications (the Erdős–Moser problem, Weyl-group posets);
- O'Hara's combinatorial proof of Sylvester's theorem;
- q-analogues of Sperner's theorem for subspace lattices;
- the balanced Gaussian binomials of *Quantum enveloping algebras*.

## Exact supplier contracts

### From Mathlib

- `GradeOrder`, `grade`, `CovBy` (`⋖`), `IsChain`, `IsAntichain`, `Antitone`, `Fintype`, `Finset.card`: graded orders, chains and antichains.
- `Prod.mk_covBy_mk_iff` (`Mathlib/Order/Cover.lean`): covers in `α × β`, for the grading of 3.4. Mathlib has no `GradeOrder ℕ (α × β)` instance; that instance is a target of 3.4.
- `Module.End`, `Pi.single`, `Submodule.span`, `Set.BijOn`: operators and level spaces.
- `LieRing.ofAssociativeRing` and `LieRing.of_associative_ring_bracket`: the commutator Lie ring structure, used to phrase 3.1 through `IsSl2Triple`.
- `IsSl2Triple` (`Mathlib/Algebra/Lie/Sl2.lean`; conditions `h ≠ 0`, `⁅e, f⁆ = h`, `⁅h, e⁆ = 2 • e`, `⁅h, f⁆ = −(2 • f)`) and `IsSl2Triple.HasPrimitiveVectorWith`: 3.1 and 3.2.
- `Polynomial`, `Polynomial.coeff`, `Polynomial.natDegree`: 4.2 and 4.5.

### From *Arithmetic statistics, Part IV*

- §3.2: the Gaussian polynomial `[n k] ∈ ℕ[t]`, its successor recursion, `[n k] = [n n−k]` for `k ≤ n`, and `[n k]` evaluated at `1` equals `Nat.choose n k`.

## References

- [St80] R. P. Stanley, *Weyl groups, the hard Lefschetz theorem, and the Sperner property*, SIAM J. Algebraic Discrete Methods 1 (1980), 168–184.
- [Pr82a] R. A. Proctor, *Representations of sl(2, ℂ) on posets and the Sperner property*, SIAM J. Algebraic Discrete Methods 3 (1982), 275–280.
- [Pr82b] R. A. Proctor, *Solution of two difficult combinatorial problems with linear algebra*, Amer. Math. Monthly 89 (1982), 721–734.
- [Len14] C. Lenart, *Combinatorial representation theory of Lie algebras. Richard Stanley's work and the way it was continued*, arXiv:1406.0352 (2014), §3 (secondary account of [Pr82a]).
- [Ek18] B. Ek, *q-Binomials and related symmetric unimodal polynomials*, arXiv:1711.11252 (version of 20 November 2018), §3 (secondary account of [Pr82b]).
- [St13] R. P. Stanley, *Algebraic Combinatorics: Walks, Trees, Tableaux, and More*, Springer, 2013 (2nd ed. 2018), Chapters 4 and 6. Locators refer to the author's version of 1 February 2013, https://math.mit.edu/~rstan/algcomb/algcomb.pdf.
- J. J. Sylvester, *Proof of the hitherto undemonstrated fundamental theorem of invariants*, Philos. Mag. 5 (1878), 178–188.
- K. Engel, *Sperner Theory*, Cambridge University Press, 1997 (general reference for Peck orders and the Sperner property).
