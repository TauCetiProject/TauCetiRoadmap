# Roadmap: fusion matrices and fusion graphs of semisimple multitensor categories

**Summary.** In a semisimple rigid tensor category the tensor product of two simple objects is a finite
direct sum of simple objects. Tensoring all simple objects on the right by a fixed object z gives a matrix
of non-negative integers, the fusion matrix of z, and a directed multigraph, its fusion graph. This roadmap
develops both for an arbitrary object of an arbitrary semisimple multitensor category over an algebraically
closed field. The unit may be a sum of several simple objects, as for the bimodules over a pair of algebras,
and there may be infinitely many simple objects. No pivotal, spherical or unitary structure is assumed.

The unit is a finite sum `𝟙 = ⊕ 1_i` of non-isomorphic simple objects, and every simple object x has a
source i and a target j, with `1_i x 1_j ≅ x`. A product of simple objects is nonzero exactly when the
target of the first is the source of the second. The first main theorem says that right fusion matrices
multiply as the objects do, `R_a R_b = R_(a⊗b)`, that left ones multiply in the opposite order, that left
and right ones commute, that the transpose of the matrix of z is the matrix of its dual, and that duality
exchanges left and right. The matrices are infinite in general, with finite rows and columns.

The second main theorem describes the fusion graph of a self-dual object z from a summand `1_i` of the unit.
The number of paths of length n from `1_i` to y is the multiplicity of y in `1_i z^n`; the part reachable
from `1_i` is a connected, locally finite, undirected graph; duality matches the vertices of target j seen
from `1_i` with those of target i seen from `1_j`, at equal distance from the root; and if some power of z
joins i to j, then the graph seen from `1_i` is finite exactly when the one seen from `1_j` is. Cayley
graphs of groups, McKay graphs of finite groups and the principal graphs of subfactors are examples.

The roadmap builds on Tau Ceti's semisimple categories, their simple classes and multiplicities. It extends
the fusion coefficients and fusion matrices there, defined for simple objects, to arbitrary objects, and the
double dual and the transitivity of the fusion rules, proved there for a simple unit, to any unit.
[PrincipalGraphPathCalculus](../PrincipalGraphPathCalculus/README.md) applies it to a generator of a unitary
multitensor category, whose two rooted fusion graphs are the principal graphs.
[PivotalSpherical](../PivotalSpherical/README.md) treats categories with simple unit.

Layer 1 decomposes the unit and the category and proves the rules for multiplicities. Layer 2 builds the
matrices and their algebra, with dimension functions and the Grothendieck ring. Layer 3 builds the graphs.

## Conventions

- **The category.** k is an algebraically closed field. `C` is a k-linear abelian category with
  finite-dimensional morphism spaces in which every object is a finite direct sum of simple objects
  (`TauCeti.IsFiniteSemisimpleCategory`), with a rigid monoidal structure whose tensor product is k-bilinear
  on morphisms. This is a semisimple multitensor category (Etingof–Gelaki–Nikshych–Ostrik, Definition
  4.1.1). The set `Irr` of classes of simple objects, `TauCeti.SimpleClasses C`, may be infinite, and the
  unit need not be simple.
- **Products.** `ab` means `a ⊗ b`. `z^n` is the n-fold tensor power `TauCeti.tensorPow`, with `z^0 = 𝟙`.
- **Duals.** `z*` is the right dual `zᘁ` of Mathlib, with `𝟙 → z z*` and `z* z → 𝟙`. In the source just
  cited this object is called the left dual.
- **Multiplicity.** `[a : b] = dim_k Hom(a, b)`. For simple y, `[a : y]` is the multiplicity of y in a. The
  entries below are `Hom(x ⊗ z, y)`, in the direction of `TauCeti.fusionCoeff`.
- **Matrices.** Rows are indexed by the start of an edge. The right fusion matrix is `R_z(x, y) = [xz : y]`
  and the left one is `L_z(x, y) = [zx : y]`, for `x, y ∈ Irr` and any object z. For simple z, `L_z` is
  `TauCeti.fusionMatrix`.
- **Infinite matrices.** Mathlib's product of matrices is indexed by a finite type. Here a matrix with
  finite rows is given by its rows, elements of `Irr →₀ ℕ`, or by the additive endomorphism of `Irr →₀ ℕ`
  that it defines; its products are finite sums in each entry. When `Irr` is finite these are the products
  of `Matrix`.
- **Graphs.** A fusion graph is a `Quiver` on `Irr` whose arrows from x to y are `Fin (R_z(x, y))`, and
  paths are `Quiver.Path`. A quiver is locally finite when every vertex has finitely many arrows in and out.

## Layer 1: components and multiplicities

### 1.1 The unit and the component categories

Prove that the unit is a direct sum `𝟙 = ⊕_(i∈I) 1_i` of simple objects, with I finite and the `1_i`
pairwise non-isomorphic, that `End(𝟙) ≅ k^I` as algebras, that `1_i 1_j = 0` for `i ≠ j`, `1_i 1_i ≅ 1_i`,
and `1_i* ≅ 1_i`. Route: `End(𝟙)` is commutative, so no simple object occurs twice in `𝟙`; `1_i 1_j` is a
direct summand of both `1_i` and `1_j`.

For an object a put `a_ij = 1_i a 1_j`. Call a homogeneous of type `(i, j)` when the inclusion of `a_ij` in
a is an isomorphism. Let `C_ij` be the full subcategory of these objects. Prove the following.

- `a ≅ ⊕_(i,j) a_ij`, naturally in a, and `Hom(a, b) = 0` for a of type `(i, j)` and b of a different type.
  So C is equivalent to the finite product of the `C_ij`. An object is homogeneous of two different types
  only when it is zero.
- Every simple object is homogeneous of exactly one type. Write `s(x)` for its source i and `t(x)` for its
  target j; they are functions on `Irr`.
- If a has type `(i, j)` and b has type `(l, m)`, then ab has type `(i, m)`, and it is zero when `j ≠ l`.
- If a has type `(i, j)`, then `a*` has type `(j, i)`.
- `C_ii` is a rigid monoidal category with simple unit `1_i`, and it satisfies the Conventions, so the
  library's theorems for a simple unit apply to it.

These are Etingof–Gelaki–Nikshych–Ostrik, Theorem 4.3.8(ii), Exercise 4.3.3 and Remark 4.3.4 (pp. 69–70),
here for semisimple C.

*Needs:* Mathlib `RigidCategory`, `Simple`, `CategoryTheory.ObjectProperty`; Tau Ceti
`TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`.

**Checks.**

- Let `A = k²`. The bimodules over A that are finite-dimensional over k are 2-by-2 matrices of vector
  spaces, multiplied as matrices. The simple objects are `e_11, e_12, e_21, e_22`, the unit is
  `e_11 ⊕ e_22`, and `e_12` has source 1 and target 2.
- In the direct product of two copies of the category of finite-dimensional vector spaces, I has two
  elements and `C_12 = 0`. So a component may vanish.

### 1.2 Nonzero products and the double dual

Prove the following.

- If a and b are nonzero of types `(i, j)` and `(j, l)`, then `ab ≠ 0` (Etingof–Gelaki–Nikshych–Ostrik,
  Exercise 4.3.11(1), p. 70). Route: `1_j` is a direct summand of `a* a`, so b is a direct
  summand of `a* a b`.
- For a simple object z, `z*` is simple and `z ≅ z**` (`nonempty_iso_rightDual_rightDual`;
  Etingof–Gelaki–Nikshych–Ostrik, Proposition 4.8.1, p. 76). So `TauCeti.SimpleClasses.dual` is an
  involution of `Irr`, written `x ↦ x*`, and `z ≅ z**` for every object z. The isomorphism is not claimed
  to be natural or monoidal. This extends `TauCeti.nonempty_iso_rightDual_rightDual` and
  `TauCeti.SimpleClasses.dual_dual`, which assume that the unit is simple; the route is the same, since the
  coevaluation of z is nonzero for any unit.
- For simple z of type `(i, j)`, `1_i` has multiplicity one in `z z*` and `1_j` has multiplicity one in
  `z* z`, and no other summand of the unit occurs in either. For simple z and w, `Σ_i [zw : 1_i]` is 1 if
  `w ≅ z*` and 0 otherwise.

*Needs:* §1.1; Tau Ceti `TauCeti.simple_rightDual`, `TauCeti.SimpleClasses.dual`,
`TauCeti.tensorRightHomLinearEquiv`, `TauCeti.tensorLeftHomLinearEquiv`.

**Checks.**

- For the bimodules of 1.1, `e_12 e_12 = 0`, `e_12 e_21 = e_11`, and `e_12* = e_21`.

### 1.3 Multiplicities

For all objects a, b, c prove the following.

- `[a : b] = Σ_(z∈Irr) [a : z][b : z] = [b : a]`, a finite sum. In particular a is simple exactly when
  `[a : a] = 1`.
- **Reciprocity.** `[ab : c] = [a : c b*]` and `[ab : c] = [b : a* c]`.
- **Duality.** `[a : b] = [a* : b*]`.
- **Associativity.** `[ab : c] = Σ_z [a : z][zb : c] = Σ_z [b : z][az : c]`, finite sums over simple
  classes.
- **Types.** For simple x, y and z, `[xz : y] ≠ 0` implies `t(x) = s(z)`, `t(z) = t(y)` and `s(x) = s(y)`.
- **Transitivity.** For simple x and y there is a simple z with `[xz : y] ≠ 0` exactly when `s(x) = s(y)`,
  and one with `[zx : y] ≠ 0` exactly when `t(x) = t(y)`.

Routes: the first statement and associativity are the additivity of `Hom` in each variable with Schur's
lemma. Reciprocity counts dimensions across the adjunctions (Etingof–Gelaki–Nikshych–Ostrik, Proposition
2.10.8), using `a ≅ a**` of 1.2 for the second form. Duality is the contravariant equivalence `a ↦ a*`. For
transitivity take a simple summand z of `x* y`, which is nonzero by 1.2. For simple a, b, c and any unit,
reciprocity is `TauCeti.fusionCoeff_dual_left` and `TauCeti.fusionCoeff_dual_right`; with a simple unit,
transitivity is `TauCeti.exists_fusionCoeff_pos_right` and `TauCeti.exists_fusionCoeff_pos_left`.

*Needs:* §1.2; Tau Ceti `TauCeti.simpleMultiplicities`,
`TauCeti.finrank_hom_simple_eq_simpleMultiplicities`,
`TauCeti.finrank_homTo_simple_eq_simpleMultiplicities`, `TauCeti.simpleMultiplicities_biprod`,
`TauCeti.tensorRightHomLinearEquiv`, `TauCeti.tensorLeftHomLinearEquiv`.

**Checks.**

- For the complex representations of the symmetric group S₃, with ρ the simple one of dimension 2,
  `ρρ ≅ 1 ⊕ sgn ⊕ ρ` and `[ρρ : ρρ] = 3`.

### Dependencies

None in this roadmap; Mathlib and Tau Ceti.

## Layer 2: fusion matrices

### 2.1 Left and right fusion matrices

Define `R_z` and `L_z` of the Conventions for every object z of C, as `rightFusionMatrix` and
`leftFusionMatrix`. Prove the following.

- `R_z` and `L_z` depend only on the isomorphism class of z. Every row and every column has finite support
  (for the rows of `R_z`, `finite_support_rightFusionMatrix`).
- `R_(a⊕b) = R_a + R_b` and `L_(a⊕b) = L_a + L_b`, so `R_z = Σ_(w∈Irr) [z : w] R_w`, and the same for L.
- `L_z = TauCeti.fusionMatrix` at the class of z for simple z, and `R_z(x, y)` is then the fusion
  coefficient `N_(xz)^y`.
- `R_𝟙 = L_𝟙 = 1`. `R_(1_j)` is the diagonal projection onto the classes with target j, and `L_(1_i)` the
  one onto those with source i.
- If z has type `(i, j)`, then `R_z(x, y) = 0` unless `t(x) = i`, `t(y) = j` and `s(x) = s(y)`. If also
  `z ≠ 0`, the row of every x with target i and the column of every y with target j are nonzero.

The statements are this roadmap's. Routes: 1.3 entry by entry; the columns of `R_z` are finite because they
are rows of `R_(z*)`, by reciprocity; nonzero rows and columns come from 1.2.

*Needs:* §§1.1–1.3; Tau Ceti `TauCeti.fusionCoeff`, `TauCeti.fusionMatrix`,
`TauCeti.fusionCoeff_eq_simpleMultiplicities`.

**Checks.**

- For the bimodules of 1.1, `R_(e_12)` has entries 1 at `(e_11, e_12)` and `(e_21, e_22)`, and `L_(e_12)` at
  `(e_21, e_11)` and `(e_22, e_12)`. So the left and right matrices of an object differ in general.

### 2.2 The algebra of fusion matrices

For all objects a and b prove the following, each product being a finite sum in each entry.

- `R_a R_b = R_(ab) = Σ_(z∈Irr) [ab : z] R_z`, and `L_a L_b = L_(ba)` (`finsum_rightFusionMatrix_mul`,
  `finsum_leftFusionMatrix_mul`).
- `L_a R_b = R_b L_a`, with `(x, y)` entry `[axb : y]` (`finsum_leftFusionMatrix_mul_rightFusionMatrix`).
- `R_(z*) = R_zᵀ` (`rightFusionMatrix_rightDual`) and `L_(z*) = L_zᵀ`.
- **Conjugation.** `L_z(x, y) = R_(z*)(x*, y*)` (`leftFusionMatrix_eq_rightFusionMatrix_dual`). So the
  permutation `x ↦ x*` of `Irr` carries `L_z` to `R_(z*)`.
- `R_a = R_b` only when `a ≅ b`, and the same for L.

When `Irr` is finite, state them for `Matrix`. For simple z, `L_(z*) = L_zᵀ` is `TauCeti.fusionMatrix_dual`.
The statements are this roadmap's. Routes: associativity, reciprocity and duality of 1.3; for the last,
`Σ_i R_z(1_i, y) = [z : y]`.

*Needs:* §§1.3, 2.1; Tau Ceti `TauCeti.fusionMatrix_dual`,
`TauCeti.nonempty_iso_iff_simpleMultiplicities_eq`.

**Checks.**

- For the category of G-graded vector spaces over a group G, the simple objects are the elements of G, and
  `R_g` and `L_g` are the permutation matrices of `x ↦ xg` and `x ↦ gx`. For non-commuting g and h,
  `L_g L_h = L_(hg) ≠ L_(gh)`.
- In the representations of S₃, in the order `1, sgn, ρ`, `R_ρ` has rows `(0,0,1)`, `(0,0,1)`, `(1,1,1)`,
  and `R_ρ² = R_1 + R_sgn + R_ρ`.

### 2.3 Dimension functions and the Grothendieck ring

Let A be a commutative semiring. A dimension function on C with values in A is a function d on objects that
is invariant under isomorphism, additive on direct sums, zero on zero objects, with `d(1_i) = 1` for every i
and `d(ab) = d(a) d(b)` for a of type `(i, j)` and b of type `(j, l)`. Prove the following.

- For z of type `(i, j)` and simple x with target i, `Σ_y R_z(x, y) d(y) = d(x) d(z)`. For z of type
  `(i, j)` and simple x with source j, `Σ_y L_z(x, y) d(y) = d(z) d(x)`. If `d(z*) = d(z)`, then for simple
  y with target j also `Σ_x d(x) R_z(x, y) = d(z) d(y)`. All sums are finite.
- Let `K₀(C)` be the Grothendieck ring `TauCeti.SplitK0 C`, for essentially small C. It is a based ring with
  basis `Irr`, unit `Σ_i [1_i]` and anti-involution `[x] ↦ [x*]` (Etingof–Gelaki–Nikshych–Ostrik, Definition
  3.1.3 and Proposition 4.9.1, p. 76). In the basis `TauCeti.SplitK0.simpleBasis` the coordinates of
  `[x][z]` are the row x of `R_z`, and those of `[z][x]` are the row x of `L_z`.
- For a commutative ring A, `a ↦ (d(a_ij))_(i,j)` is a bijection from dimension functions with values in A
  to the ring homomorphisms `K₀(C) → Mat_I(A)` that send the class of every object of type `(i, j)` to a
  multiple of the matrix unit `e_ij` and that send `[1_i]` to `e_ii`. When the unit is simple these are the
  ring homomorphisms `K₀(C) → A`. For simple z and finitely many simple classes, the left-matrix form of the
  first statement is `TauCeti.SplitK0.fusionMatrix_map_mulVec_ringHom`, which is stated there for any unit
  and every ring homomorphism from `K₀(C)`.

A dimension function is not claimed to exist, and when there are several unit summands it is not a ring
homomorphism to A. The statements without a citation are this roadmap's, from 1.1, 2.1 and 2.2.

*Needs:* §§1.1–1.3, 2.1, 2.2; Tau Ceti `TauCeti.SplitK0`, `TauCeti.SplitK0.simpleBasis`,
`TauCeti.SplitK0.simpleBasis_repr_of`, `TauCeti.SplitK0.fusionMatrix_map_mulVec_ringHom`.

**Checks.**

- For the bimodules of 1.1 and `t ∈ A` invertible, `d(e_11) = d(e_22) = 1`, `d(e_12) = t` and
  `d(e_21) = t⁻¹` is a dimension function. For `t ≠ t⁻¹` it is not invariant under duality.
- In the representations of S₃ the vector `(1, 1, 2)` satisfies `R_ρ (1, 1, 2)ᵀ = 2 (1, 1, 2)ᵀ`.
- For the bimodules of 1.1, `K₀(C)` is the ring of 2-by-2 integer matrices, which has no ring homomorphism
  to ℝ.

### Dependencies

Layer 1.

## Layer 3: fusion graphs

### 3.1 Fusion graphs and path counts

For an object z define the right fusion graph `Γ(z)`, with vertex set `Irr` and `R_z(x, y)` arrows from x to
y (the instance `fusionQuiver` on the type `FusionGraph`, which records k and z), and the left fusion graph
`Γˡ(z)`, with `L_z(x, y)` arrows. More generally, for a family of objects `(z_c)_(c∈S)` define the graph
with arrows labelled by S, the arrows with label c being those of `Γ(z_c)`. Prove the following.

- `Γ(z)` and `Γˡ(z)` are locally finite.
- The number of paths in `Γ(z)` of length n from x to y is `[x z^n : y]` (`card_path_eq_finrank`). For
  labels `c_1, …, c_n`, the number of paths from x to y with these labels in order is
  `[x z_(c_1) ⋯ z_(c_n) : y]`. In `Γˡ(z)` the number of paths of length n from x to y is `[z^n x : y]`.
- **Reversal.** `Γ(z*)` has as many arrows from y to x as `Γ(z)` has from x to y. If `z ≅ z*`, then `Γ(z)`
  has as many arrows from x to y as from y to x, so it is an undirected multigraph.
- **Conjugation.** `x ↦ x*` and a choice of bijections between arrows give an isomorphism of quivers
  `Γˡ(z) ≅ Γ(z*)`.
- Every arrow of `Γ(z)` joins vertices of the same source. If z has type `(i, j)`, every arrow goes from a
  vertex of target i to one of target j.

The statements are this roadmap's: the counts follow from 2.2 by induction on n, and the others are 2.1 and
2.2 read as statements about arrows.

*Needs:* §§2.1, 2.2; Mathlib `Quiver`, `Quiver.Path`; Tau Ceti `TauCeti.tensorPow`.

**Checks.**

- For G-graded vector spaces and `z = ⊕_(s∈S) s` with S a finite subset of G, `Γ(z)` is the right Cayley
  graph of G with arrows `x → xs`, and `Γˡ(z)` the left one.
- In the representations of S₃, `Γ(ρ)` has one edge from ρ to each of 1 and sgn and one loop at ρ. It has
  `[ρ³ : ρ] = 3` paths of length 3 from 1 to ρ, which pass through ρ and then through 1, sgn or ρ.

### 3.2 The graph seen from a vertex

For a simple object x let `V(z, x)` (`reachableClasses`) be the set of simple classes y that occur in
`x z^n` for some `n ≥ 0`, and let `Γ(z, x)` be the full subgraph of `Γ(z)` on it, with root x. The depth of
`y ∈ V(z, x)` is the least such n. Prove the following.

- `V(z, x)` is the set of vertices reachable from x by paths in `Γ(z)`, and the depth of y is the least
  length of such a path. The number of these shortest paths is `[x z^n : y]` at n the depth.
- `V(z, x)` is countable, and there are finitely many vertices of each depth. So `V(z, x)` is finite exactly
  when the depths of its vertices are bounded.
- Every arrow of `Γ(z)` that starts in `V(z, x)` ends in it.
- **Closure.** If `y ∈ V(z, 1_i)` and w is a simple constituent of `1_(t(y)) z^n` for some n, then every
  simple constituent of `yw` lies in `V(z, 1_i)`.

The statements are this roadmap's, from 3.1 and local finiteness.

*Needs:* §§1.3, 3.1.

**Checks.**

- For ℤ-graded vector spaces and z the simple object of degree 1, `V(z, 0)` is the set of natural numbers.
  The arrow from −1 to 0 ends in it and does not start in it. So `V(z, x)` need not be a connected component
  of the undirected graph when z is not self-dual.

### 3.3 Self-dual objects

Suppose that `z ≅ z*`. Prove the following.

- `V(z, x)` is the connected component of x in the undirected multigraph `Γ(z)`, and the depth is the
  distance from x in it. If `yz ≠ 0`, then y occurs in `y z²`. So if y occurs in `x z^n` with `n ≥ 1`, or
  with `n = 0` and `xz ≠ 0`, it occurs in `x z^(n+2)`.
- For w a finite direct sum of simple constituents of the objects `z^n`, `R_w(x′, y) = 0` when exactly one
  of x′ and y lies in `V(z, 1_i)`. So the restrictions of these right fusion matrices to `V(z, 1_i)`
  satisfy the sum, product and transpose identities of 2.1 and 2.2 and the first statement of 2.3, with the
  sums taken over `V(z, 1_i)`.
- **Matching.** For y of source i and target j and every n, `[1_i z^n : y] = [1_j z^n : y*]`
  (`finrank_tensorPow_hom_eq_dual`). So `y ↦ y*` is a depth-preserving bijection from the vertices of
  target j of `Γ(z, 1_i)` to the vertices of target i of `Γ(z, 1_j)`. In particular it is a
  depth-preserving involution of the vertices of target i of `Γ(z, 1_i)`.
- **Left multiplication.** Let w be of type `(i, i)` and a finite direct sum of simple constituents of the
  `z^n`. For `b, c ∈ V(z, 1_i)` of target j, `[wb : c] = R_(w*)(b*, c*)`, an entry of a right fusion matrix
  restricted to `V(z, 1_j)`.
- **Finiteness at different roots.** Let m be the least number with `1_i z^m 1_j ≠ 0`, supposing that there
  is one. Then `V(z, 1_i)` is finite exactly when `V(z, 1_j)` is (`finite_reachableClasses_iff`), and the
  largest depths of their vertices then differ by at most m.
- **Bipartite graphs.** Suppose that `z = u ⊕ u*` with u of type `(i, j)` and `i ≠ j`. Every edge of `Γ(z)`
  joins a vertex of target i and one of target j, so `Γ(z)` is bipartite. In `Γ(z, 1_i)` the depth of y is
  even when `t(y) = i` and odd when `t(y) = j`.

The statements are this roadmap's. Routes: `Hom(y, y z z*) ≅ End(yz)` for the return after two steps;
conjugation of 2.2, with `(1_i z^n 1_j)* ≅ 1_j z^n 1_i`, for the matching and for left multiplication; for
the finiteness, take a simple constituent w of `1_i z^m 1_j`: a vertex x of `Γ(z, 1_j)` occurs in `w* y` for
a constituent y of `wx`, and `y ∈ V(z, 1_i)`, so x has depth at most m more than y.

*Needs:* §§1.2, 2.2, 2.3, 3.1, 3.2.

**Checks.**

- For the bimodules of 1.1 and `z = e_12 ⊕ e_21`, `Γ(z)` has two components, each a single edge: one joins
  `e_11` and `e_12`, the other `e_22` and `e_21`. Duality exchanges `e_12` and `e_21`, and fixes the roots.
- For ℤ-graded vector spaces and `z = 1 ⊕ (−1)`, `Γ(z, 0)` is the line, with infinite depth. Parity of the
  degree makes it bipartite although the unit is simple, so the hypothesis `i ≠ j` is sufficient and not
  necessary.
- In the direct product of the categories of graded vector spaces for a finite group and an infinite
  finitely generated one, take z to be a self-dual object whose constituents generate each group. One of the
  two graphs is finite and the other infinite. No power of z joins the two unit summands, so the hypothesis
  on m cannot be omitted.

### Dependencies

Layers 1 and 2.

## Scope and ownership

This roadmap owns, for semisimple multitensor categories over an algebraically closed field with any number
of simple classes:

- the decomposition of the unit and of the category into components, and the rules for multiplicities (Layer
  1);
- fusion matrices of arbitrary objects, their algebra and their dimension functions (Layer 2);
- fusion graphs, their rooted parts and depth (Layer 3).

It leaves the following to named roadmaps.

- Pivotal and spherical structures, global dimensions and the theorems special to a simple unit belong to
  PivotalSpherical.
- Module categories over a fusion category and their fusion rules belong to OcneanuRigidity Layer 6 and
  FiniteTensorAndExactModuleCategories.
- Unitary multitensor categories, their balanced duals and their dimensions belong to
  CategoricalOperatorAlgebras.
- The shaded generator of a unitary multitensor category, Jones–Wenzl objects and path bases belong to
  PrincipalGraphPathCalculus.
- Fusion graphs as operators on `ℓ²`, graph norms and amenability belong to Subfactors 5.2.

Outside its conclusions are categories that are not semisimple, and simple objects whose endomorphism
algebra is larger than k.

## Exact supplier contracts

### From Mathlib

`MonoidalCategory`, `RigidCategory`, `ExactPairing`, `Simple`, `CategoryTheory.ObjectProperty`, `Quiver`,
`Quiver.Path`, `Finsupp`, `Matrix`.

### From Tau Ceti

- Semisimple categories: `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`,
  `TauCeti.simpleMultiplicities`, `TauCeti.simpleMultiplicities_biprod`,
  `TauCeti.nonempty_iso_iff_simpleMultiplicities_eq`, `TauCeti.finrank_hom_simple_eq_simpleMultiplicities`,
  `TauCeti.finrank_homTo_simple_eq_simpleMultiplicities`.
- Duality: `TauCeti.simple_rightDual`, `TauCeti.SimpleClasses.dual`, `TauCeti.tensorRightHomLinearEquiv`,
  `TauCeti.tensorLeftHomLinearEquiv`. For a simple unit, `TauCeti.nonempty_iso_rightDual_rightDual` and
  `TauCeti.SimpleClasses.dual_dual`.
- Fusion rules of simple classes: `TauCeti.fusionCoeff`, `TauCeti.fusionMatrix`,
  `TauCeti.fusionCoeff_eq_simpleMultiplicities`, `TauCeti.fusionCoeff_dual_left`,
  `TauCeti.fusionCoeff_dual_right`, `TauCeti.fusionMatrix_dual`. For a simple unit,
  `TauCeti.exists_fusionCoeff_pos_right` and `TauCeti.exists_fusionCoeff_pos_left`.
- The Grothendieck ring: `TauCeti.SplitK0`, `TauCeti.SplitK0.simpleBasis`,
  `TauCeti.SplitK0.simpleBasis_repr_of`, `TauCeti.SplitK0.fusionMatrix_map_mulVec_ringHom`.
- Tensor powers: `TauCeti.tensorPow`.

## References

- P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor categories*, Mathematical Surveys and Monographs
  205, American Mathematical Society, 2015. Multitensor categories, their component subcategories, double
  duals in the semisimple case and based rings.
