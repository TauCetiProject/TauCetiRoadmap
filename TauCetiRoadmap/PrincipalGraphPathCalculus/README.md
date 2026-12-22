# Roadmap: principal graphs, the first discrepancy and path bases

**Summary.** A finite-index subfactor `N ⊆ M` that is extremal, meaning that its two canonical
normalised traces on `N′ ∩ M` agree, gives a unitary tensor category with two kinds of unit, one for
N and one for M, and a generating object X that passes from the first to the second. Alternating
words in X and its conjugate X̄ decompose into finitely many simple objects, and fusion with X and X̄
defines two rooted graphs, the principal graphs. This roadmap builds the calculus that lets one
decompose an alternating word into simple objects, act by it on either graph, and compute the same
categorical trace in an orthonormal basis indexed by paths. Everything is stated for an abstract
unitary multitensor category with such a generator, so it applies equally to subfactor planar
algebras, and no finiteness of the graphs is assumed.

Let `δ ≥ 2` be the dimension of X. The Temperley–Lieb algebras act on the alternating words, and
the image of the j-th Jones–Wenzl projection is an object `f_j` of dimension `[j+1]`, where
`[0] = 0`, `[1] = 1` and `[j+1] = δ[j] − [j−1]`. Suppose that `n ≥ 2`, that the endomorphisms of
every alternating word of length less than n are exactly the Temperley–Lieb ones, and that this fails
at length n. The first main theorem is the return formula: writing `B = dim End(f_n)`, one has
`B ≥ 2`, the number B is the same for the two shadings, and

`dim Hom(f_(n−1), f_(n+1)) = B − 1`.

So the Jones–Wenzl object `f_(n+1)` contains the old simple object `f_(n−1)` again, `B − 1 ≥ 1`
times, whatever the graph does beyond its branch point. A companion estimate bounds the dimension of
every simple summand of `f_n` below by `[n]/δ`.

The second main theorem concerns path bases. For a simple object x and a word W, the paths of the
fusion graph labelled by W and starting at x index an orthonormal basis of the morphisms from simple
objects into `x ⊗ W`. Weight the diagonal entry of an endomorphism T of W at a path from x to y by
the product `d_x d_y` of the dimensions of its ends. The marginal theorem says that summing these
weights over all prefixes and suffixes of a path on a middle subword gives the weight of the partial
trace of T over the outer letters. It holds on both sides, for arbitrary edge multiplicities and
unequal dimensions. Three consequences are the rotation invariance of the weighted mass of a loop,
the density of an invariant tensor on an arc, and the formula for the path entries of a bent
endomorphism.

The roadmap builds on [CategoricalOperatorAlgebras](../CategoricalOperatorAlgebras/README.md), which
supplies unitary multitensor categories with their balanced duals.
[TemperleyLieb](../TemperleyLieb/README.md) and
[TemperleyLiebOperatorAlgebras](../TemperleyLiebOperatorAlgebras/README.md) supply the universal
property of the Temperley–Lieb category and its unitary fusion rules.
[Subfactors](../Subfactors/README.md) supplies the standard invariant and the principal graphs of an
inclusion, which the last layer identifies with the ones here.

Layer 1 treats multiplicities, the unnormalised trace and bending. Layer 2 introduces the generator,
its alternating words, the two graphs and their fusion matrices. Layer 3 treats the Jones–Wenzl
objects, the first discrepancy and the return formula. Layer 4 builds path bases and proves the
marginal theorem with its consequences; it uses Layers 1 and 2 and, for one consequence, Layer 3.
Layer 5 instantiates the theory from subfactors and planar algebras.

## Conventions

- **The category.** `C` is a unitary multitensor category in the sense of
  CategoricalOperatorAlgebras: a semisimple, idempotent-complete, rigid C*-tensor category with
  finite-dimensional morphism spaces, whose objects are finite orthogonal sums of simple objects and
  whose unit has finitely many simple summands. It may have infinitely many simple classes. Write
  `𝟙 = ⊕_i 1_i` for the decomposition of the unit into simple objects. The `1_i` are pairwise
  non-isomorphic. An object a is homogeneous of type `(i, j)` when `1_i ⊗ a ⊗ 1_j ≅ a` through the
  unitors. Every simple object is homogeneous of exactly one type, called its source and target.
- **Products.** `ab` means `a ⊗ b`, read in the order of traversal: the target of a meets the source
  of b. If these differ and a, b are homogeneous, then `ab = 0`; no separate convention for
  incompatible products is needed.
- **Morphisms.** Formulas use operator composition, with the rightmost map applied first, and `T*`
  for the dagger. In Lean, `f ≫ g` is `gf` and `T*` is `TauCeti.DaggerCategory.dagger T`. Associators
  and unitors are suppressed in print and carried in Lean. An isometry `v : z → a` satisfies
  `v*v = 1_z`.
- **Multiplicity.** `[a : z] = dim_ℂ Hom(z, a)` for all objects a and z, written `mult a z` in
  Suggested.lean. It is a multiplicity when z is simple.
- **Duals.** Every object a carries the balanced unitary dual ā of CategoricalOperatorAlgebras CA2a,
  with cups `R_a : 𝟙 → a ā` and `R̄_a = R_ā : 𝟙 → ā a` satisfying
  `(R_a* ⊗ 1_a)(1_a ⊗ R_ā) = 1_a` and `(R_ā* ⊗ 1_ā)(1_ā ⊗ R_a) = 1_ā`. The canonical unitary
  identifications of the conjugate of ā with a and of `(ab)‾` with `b̄ ā` are suppressed in print.
- **Scalars.** `End(𝟙) = ∏_i End(1_i)`, and `End(1_i) = ℂ`. Write `s : End(𝟙) → ℂ` for the sum of the
  coefficients. It is the equal-weight functional of CA2a, normalised by `s(1_(1_i)) = 1`.
- **Trace and dimension.** `Tr(T) = s(R_a* (T ⊗ 1_ā) R_a) = s(R_ā* (1_ā ⊗ T) R_ā)` for `T ∈ End(a)`.
  It is unnormalised: `Tr(1_a) = d_a`, so `d_(1_i) = 1`. The two expressions agree because the dual is
  balanced.
- **Partial traces.** For `T ∈ End(ab)` with a, b homogeneous, `rptr_b(T) ∈ End(a)` closes b on the
  right and `lptr_a(T) ∈ End(b)` closes a on the left. Both are unnormalised. For
  `T ∈ End(l a r)`, `ptr_(l,r)(T) = lptr_l(rptr_r(T))`.
- **Generator.** A shaded generator is a homogeneous object X of type `(+, −)`, where `𝟙 = 1_+ ⊕ 1_−`
  with `1_+`, `1_−` simple. Put `X_+ = X`, `X_− = X̄` and `δ = d_X`. Signs are the two summands of the
  unit, and `−ε` is the other sign.
- **Words.** `W_(ε,j)` is the alternating word of length j starting at ε, so `W_(ε,0) = 1_ε`,
  `W_(ε,1) = X_ε` and `W_(ε,j+1) = X_ε W_(−ε,j)`. Its target is ε for j even and `−ε` for j odd.
- **Quantum integers.** `D_j = [j+1]` is `TauCeti.qInt` at loop value δ and index `j+1`: `D_0 = 1`,
  `D_1 = δ`, `D_(j+1) = δD_j − D_(j−1)`. It is the value at δ of the Chebyshev polynomial
  `p_j = Polynomial.Chebyshev.S ℤ j`, with `p_0 = 1`, `p_1 = X`, `p_(j+1) = X p_j − p_(j−1)`.
- **Graphs.** An edge set is indexed by `Fin` of its multiplicity, and paths are Mathlib's
  `Quiver.Path`. Rows of a matrix are indexed by the start of an edge.
- **Two inner products.** On `Hom(b, a)` the trace inner product is `⟨S, T⟩ = Tr(S*T)`. For a simple
  y, `Hom(y, a)` also has the scalar inner product with `v*w = ⟨v, w⟩ 1_y`. The first is `d_y` times
  the second. Edge and path bases are orthonormal for the scalar one.

## Layer 1: multiplicities, trace and bending

### 1.1 Homogeneous objects and multiplicities

Develop the type decomposition of the Conventions: the orthogonal decomposition of every object into
homogeneous parts, the vanishing of `Hom(a, b)` between homogeneous objects of different types, the
vanishing of incompatible products, and `ā` of type `(j, i)` when a has type `(i, j)` (the component
subcategories of a multitensor category: Etingof–Gelaki–Nikshych–Ostrik, Remark 4.3.4, p. 69). For
homogeneous nonzero a and b with matching inner unit, prove `ab ≠ 0`; route: `ā a` contains `1_j`
through `R_ā`, so `ā(ab) ≅ (ā a)b` contains `b ≠ 0`.

For every object a, construct a finite family of simple objects z, pairwise non-isomorphic, and
isometries `v_(z,i) : z → a`, `1 ≤ i ≤ [a : z]`, with

`v_(z,i)* v_(w,j) = 0` unless `(z,i) = (w,j)`, and `Σ_(z,i) v_(z,i) v_(z,i)* = 1_a`.

Prove that the `v_(z,i)` for fixed z form an orthonormal basis of `Hom(z, a)` for the scalar inner
product, and that every orthonormal basis arises this way. Being semisimple, C is abelian, and for
simple z the number `[a : z]` is the multiplicity of the class of z in a:
`TauCeti.finrank_hom_simple_eq_simpleMultiplicities`. That `[a : z]` depends only on the isomorphism
classes and is additive in each variable is `TauCeti.simpleMultiplicities_eq_of_iso`,
`TauCeti.simpleMultiplicities_biprod`, `TauCeti.finrank_hom_biprod` and `TauCeti.finrank_homTo_biprod`.
Frobenius reciprocity on each side, `[ab : c] = [a : c b̄] = [b : ā c]` for all a, b, c, is the count
of dimensions across the linear isomorphisms `TauCeti.tensorRightHomLinearEquiv` and
`TauCeti.tensorLeftHomLinearEquiv` for the duals of CategoricalOperatorAlgebras CA2a (Longo–Roberts,
Lemma 2.1). Prove the following.

- `dim Hom(b, a) = Σ_z [a : z][b : z] = [b : a]`, a finite sum over simple classes.
- `End(a) ≅ ∏_z M_([a:z])(ℂ)` as a *-algebra, through `T ↦ (v_(z,i)* T v_(z,j))_(i,j)`. In
  particular a is simple exactly when `dim End(a) = 1`.
- Duality: `[ā : z̄] = [a : z]`.
- For a simple a of type `(i, j)`, `1_i` has multiplicity one in `a ā`, and `1_j` in `ā a`; route:
  `Hom(1_i, a ā) ≅ End(a)` by reciprocity (Longo–Roberts, the remark after Lemma 2.1).

The decomposition by isometries and these statements are this roadmap's, from semisimplicity and the
reciprocity above; duality uses the antilinear conjugation of morphisms (Longo–Roberts, Lemma 2.3).

*Needs:* CategoricalOperatorAlgebras §§CA1a, CA2a; Tau Ceti `TauCeti.simpleMultiplicities`,
`TauCeti.SimpleClasses`, `TauCeti.HasUnitarySplittings`,
`TauCeti.finrank_hom_simple_eq_simpleMultiplicities`, `TauCeti.simpleMultiplicities_eq_of_iso`,
`TauCeti.simpleMultiplicities_biprod`, `TauCeti.finrank_hom_biprod`, `TauCeti.finrank_homTo_biprod`,
`TauCeti.tensorRightHomLinearEquiv`, `TauCeti.tensorLeftHomLinearEquiv`.

**Checks.**

- For the category of the finite-dimensional Hilbert spaces, `[ℂ³ : ℂ] = 3` and
  `dim Hom(ℂ², ℂ³) = 6 = 3·2`.
- In the 2-by-2 matrix category `End†(Hilb_fd ⊕ Hilb_fd)`, the off-diagonal simple object `e_12` has
  `e_12 e_12 = 0` and `e_12 e_21 ≅ 1_1`, so a product of simple objects can vanish.

### 1.2 The unnormalised trace and its inner product

For the trace of the Conventions prove the following.

- `Tr` is a faithful positive trace: `Tr(ST) = Tr(TS)` for `S : b → a` and `T : a → b`, and
  `Tr(T*T) > 0` for `T ≠ 0`. Positivity of the traces is CategoricalOperatorAlgebras CA2a; that the
  traces of the balanced dual are tracial and faithful is Penneys, Fact 3.22 and Corollary 3.26 (with
  Lemma 3.8), and s is faithful on `End(𝟙)`.
- `d` is invariant under isomorphism, additive over direct sums and satisfies `d_ā = d_a`. It is
  multiplicative on homogeneous objects with matching inner unit. A simple object has `d ≥ 1`, with
  equality exactly when `z z̄` is simple (Longo–Roberts, §3: additivity before Lemma 3.6, Lemma 3.6, the
  inequality `d ≥ 1` after it, Lemma 3.5, and `d(ρ̄) = d(ρ)` after Lemma 3.7; for the balanced dual of
  a multitensor category, Penneys, Proposition 3.24 and Lemma 3.25).
- In the decomposition of 1.1, `Tr(T) = Σ_z d_z tr(T_z)`, where `T_z` is the matrix block at z and tr
  the ordinary matrix trace (Longo–Roberts, §3, the trace of a projection after Lemma 3.7).
- For orthonormal bases `(v_i)` of `Hom(z, a)` and `(w_j)` of `Hom(z, b)`, the morphisms
  `d_z^(−1/2) v_i w_j* : b → a`, over all simple z, form an orthonormal basis of `Hom(b, a)` for
  the trace inner product.
- For a positive `T ∈ End(a)` with `Tr(T) = 1`, if `d_z ≥ c > 0` for every simple constituent z of a,
  then `Tr(T²) ≤ 1/c`.

The last two statements are this roadmap's. Routes: by traciality
`Tr((v_i w_j*)* v_k w_l*) = δ_(i,k) δ_(j,l) d_z`; and since `tr(T_z²) ≤ (tr T_z)²` for the positive
blocks, `Tr(T²) ≤ Σ_z (d_z tr T_z)²/d_z ≤ (1/c)(Σ_z d_z tr T_z)² = 1/c`.

*Needs:* §1.1; CategoricalOperatorAlgebras §CA2a; Tau Ceti `TauCeti.leftTrace`, `TauCeti.rightTrace`.

**Checks.**

- On a sum of two simple objects of dimensions 1 and 2 with no common constituent, the projection
  onto the second has `Tr = 2`; the ordinary trace of its matrix is 1.
- For z simple, `Tr(1_z* 1_z) = d_z`, so `1_z` has norm `√d_z` for the trace inner product and norm 1 for
  the scalar one.

### 1.3 Partial traces and the bending isometries

Define `rptr_b` and `lptr_a` of the Conventions. Prove that they are positive linear maps, that they are
bimodule maps over the endomorphisms of the remaining factor, that `rptr_(bc) = rptr_b ∘ rptr_c` and
`lptr_(ab) = lptr_b ∘ lptr_a`, that left and right partial traces over disjoint factors commute, and that
`rptr_b(1_(ab)) = d_b 1_a` and `lptr_a(1_(ab)) = d_a 1_b` on homogeneous objects with matching inner
unit. For the `TauCeti.PivotalCategory` structure that the balanced dual induces (CategoricalOperatorAlgebras
CA2a), `lptr_a` and `rptr_b` are the partial traces inside `TauCeti.leftTrace_tensorObj` and
`TauCeti.rightTrace_tensorObj`; applying s to these gives `Tr ∘ rptr_b = Tr = Tr ∘ lptr_a` on `End(ab)`.
The other properties are this roadmap's, from the interchange law, the conjugate equations and 1.2.

Define the four bending maps

- `Hom(ab, c) → Hom(a, c b̄)`, `T ↦ (T ⊗ 1_b̄)(1_a ⊗ R_b)`, and `Hom(ab, c) → Hom(b, ā c)`,
  `T ↦ (1_ā ⊗ T)(R_ā ⊗ 1_b)`;
- `Hom(a, bc) → Hom(a c̄, b)`, `T ↦ (1_b ⊗ R_c*)(T ⊗ 1_c̄)`, and `Hom(a, bc) → Hom(b̄ a, c)`,
  `T ↦ (R_b̄* ⊗ 1_c)(1_b̄ ⊗ T)`.

Prove that each is a unitary for the trace inner products, with inverse the evident map of the other
kind, and that each is natural in every variable. That the maps of each pair are mutually inverse is
Frobenius reciprocity (Longo–Roberts, Lemma 2.1); that they preserve the trace inner products follows
from the traciality of 1.2 and the conjugate equations. Deduce that every composite of bendings
preserves the trace inner product. For homogeneous a of type `(i, j)`, bending the input of `End(a)` to
the right gives a unitary `End(a) ≅ Hom(1_i, a ā)`.

Define the rotation `ρ : Hom(𝟙, ab) → Hom(𝟙, b a)` by `ρ(t) = (R_ā* ⊗ 1_b ⊗ 1_a)(1_ā ⊗ t ⊗ 1_a) R_ā`. Prove
that it is unitary, and that rotating `Hom(𝟙, a_1 ⋯ a_k)` successively past every letter is the
identity. For the relative commutants of a strongly Markov inclusion this is the periodicity of the
rotation of the box spaces (Jones–Penneys, Corollaries 2.33 and 2.38); in C it follows from the
conjugate equations of the Conventions with `R̄_a = R_ā`.

*Needs:* §1.2; CategoricalOperatorAlgebras §CA2a; Tau Ceti `TauCeti.leftTrace_tensorObj`,
`TauCeti.rightTrace_tensorObj`.

**Checks.**

- For `T = R_a R_a* ∈ End(a ā)` with a simple, `rptr_ā(T) = 1_a` and `Tr(T) = d_a`, while
  `rptr_ā(1) = d_a 1_a`.
- Bending `1_a` gives `R_a`, and both have squared trace norm `d_a`.

### Dependencies

CategoricalOperatorAlgebras §§CA1a and CA2a. No other layer of this roadmap.

## Layer 2: the generator and its two graphs

### 2.1 Shaded generators and alternating words

Define a shaded generator as in the Conventions. It is the category side of the dictionary between
2-shaded connected planar algebras and pivotal categories `C` with `𝟙 = 1_+ ⊕ 1_−`, both summands simple,
and a generator `X = 1_+ X 1_−` (Penneys, Theorem 4.1 and the table after it); the constructions of this
section are this roadmap's. Construct the words `W_(ε,j)` with their unitary
concatenation `W_(ε,i+j) ≅ W_(ε,i) W_(ε′,j)`, where ε′ is the target of `W_(ε,i)`, and prove its
associativity. Construct the unitary `(W_(ε,j))‾ ≅ W_(ε′,j)` given by reversal, with ε′ the target of
`W_(ε,j)`, and its compatibility with concatenation. For a consecutive subword
`W_(ε,j) = L A R`, construct the injective unital *-homomorphism `End(A) → End(W_(ε,j))`,
`T ↦ 1_L ⊗ T ⊗ 1_R`, its compatibility with composition of subwords, and the commutation of the images
of disjoint subwords.

Put `Y = X ⊕ X̄`. Construct the cup `R_Y : 𝟙 → Y Y` as the orthogonal sum of `R_X` and `R_X̄`, and prove
that it is a cup of sign +1 in the sense of `TauCeti.IsSignedCup`, that `R_Y* R_Y = δ 1_𝟙`, and that
`1_ε Y^(⊗j) ≅ W_(ε,j)` unitarily, compatibly with concatenation. So `Y^(⊗j) ≅ W_(+,j) ⊕ W_(−,j)`, and
there are no nonzero morphisms between the two summands. This is how both shadings are treated at
once. In Suggested.lean, `word E Y j` is the word `E Y ⋯ Y` with j letters Y, bracketed to the left;
with `E = 1_ε` it is `1_ε Y^(⊗j)`.

*Needs:* §1.3; Tau Ceti `TauCeti.IsSignedCup`, `TauCeti.IsSignedCup.exactPairing`.

**Checks.**

- `R_Y* R_Y` is δ on both `1_+` and `1_−` because the dual is balanced. For the unbalanced dual with
  dimension ratio `t ≠ 1` the two values are different and there is no single loop value.
- `X ⊗ X = 0`, while `Y ⊗ Y ≅ X X̄ ⊕ X̄ X`.

### 2.2 The two rooted graphs

Fix a sign σ, the source. Let `V_σ` be the set of classes of simple objects occurring in some
`W_(σ,j)`. Define the graph `Γ_σ` with vertex set `V_σ`, root `1_σ`, and `[x Y : y]` edges from x to y;
for x of target τ this number is `[x X_τ : y]`. The graphs `Γ_+` and `Γ_−` are the principal and dual
principal graphs. Prove the following.

- The number of edges from x to y equals the number from y to x, and edges join vertices of
  different target. So `Γ_σ` is an undirected bipartite multigraph, the parity of x being even when
  its target is σ.
- `Γ_σ` is connected, every vertex has finitely many edges, and `V_σ` is countable.
- `[W_(σ,j) : x]` is the number of paths of length j from the root to x, parallel edges being
  distinguished.
- The distance from the root to x, called its depth, is the least j with `[W_(σ,j) : x] ≠ 0`. At that j
  the multiplicity counts geodesics. If x occurs in `W_(σ,j)`, it occurs in `W_(σ,j+2)`.
- If x lies in `V_σ` and z is a simple constituent of a word with source the target of x, every simple
  constituent of xz lies in `V_σ`.
- Conjugation is a depth-preserving bijection from the odd vertices of `Γ_σ` to those of `Γ_(−σ)`, and
  a depth-preserving involution of the even vertices of each graph.
- The following are equivalent: `V_+` is finite; `V_−` is finite; the depths of the vertices of `Γ_+` are
  bounded; those of `Γ_−` are bounded. The generator then has finite depth, and the maximal depths of
  the two graphs differ by at most one.

For a subfactor planar algebra these are the principal graphs whose loops index bases of the box
spaces, and the odd vertices of the two graphs are matched by the contragredient map (Jones, Planar
algebras I, Theorem 3.1.3; Jones, Quadratic tangles, §2.6, facts (iii), (iv) and (vi);
Morrison–Penneys–Peters–Snyder, §2.2, the duality of a graph pair). Here the graphs are built in C
with no finiteness assumed, and the statements are this roadmap's. Routes: the edge symmetry is
Frobenius reciprocity (1.1; Longo–Roberts, Lemma 2.1) for the self-dual Y; the path count follows from
1.1 by induction on j; the matching of odd vertices is conjugation (1.1), and the bound on the maximal
depths follows from it, since every even vertex other than the root is adjacent to an odd vertex one
step nearer the root.

*Needs:* §§1.1, 2.1.

**Checks.**

- Let G be a finite group and let C have corners `Hilb_fd(G)` at `+` and `Rep(G)` at `−`, with one
  simple off-diagonal class and X that simple object, so `δ = √|G|`. For `G = S₃`, `Γ_+` is a star with six
  edges to six vertices of dimension 1, and `Γ_−` has a central vertex joined to the trivial and sign
  representations by one edge each and to the 2-dimensional representation by two parallel edges.
- In the same example `[W_(−,2) : ρ] = 2` for the 2-dimensional ρ: two geodesics, through the two
  parallel edges.

### 2.3 Fusion matrices

For an object z define `N_z(x, y) = [xz : y]` for `x, y ∈ V_σ`. For z a finite sum of constituents of
alternating words, prove that rows and columns have finite support, and prove the following identities,
in which every matrix product is a finite sum in each entry.

- `N_(a⊕b) = N_a + N_b`, `N_z^T = N_z̄`, and `N_a N_b = N_(ab) = Σ_z [ab : z] N_z`.
- `N_𝟙 = 1`, and `N_(1_ε)` is the diagonal projection onto the vertices of target ε.
- `G = N_Y = N_(X_+) + N_(X_−)` is the adjacency matrix of `Γ_σ`. It is symmetric.
- `Σ_y G(x, y) d_y = δ d_x`, and `Σ_y N_z(x, y) d_y = d_x d_z` for z homogeneous with source the target
  of x. Both sums are finite.

**Left multiplication.** For `A = X_σ X̄_σ` and an odd vertex b of `Γ_σ`, prove that Ab is a sum of odd
vertices of `Γ_σ` and that for every odd c

`[Ab : c] = [b̄ A : c̄] = Σ_w G′(b̄, w) G′(w, c̄)`,

where G′ is the adjacency matrix of `Γ_(−σ)`. So left multiplication by A on the odd vertices of one
graph is two-step right adjacency on the other. More generally, prove `[zb : c] = [b̄ z̄ : c̄]` for every z
of type `(σ, σ)`. No isomorphism between the two graphs is assumed.

The eigenvector relation is the dimension function of a graph pair, normalised at the root
(Morrison–Penneys–Peters–Snyder, Definition 2.2; Jones, Quadratic tangles, §2.6(vii)). Here the
statements of this section are this roadmap's. Routes: the matrix identities are 1.1 applied entry by
entry; the eigenvector relation is `d_(xz) = d_x d_z` from 1.2; for left multiplication, conjugation (1.1)
gives `[Ab : c] = [b̄ Ā : c̄]` with `Ā ≅ A`, and `b̄ A = b̄ X_σ X̄_σ` is read letter by letter on `Γ_(−σ)`.

*Needs:* §§1.2, 2.1–2.2.

**Checks.**

- For the S₃ example with `σ = +` and b the odd vertex X, `AX = 6X`, and on `Γ_−` the two-step count is
  `1² + 1² + 2² = 6`.
- At infinite depth `(d_x)` satisfies `Gd = δd` but is not square summable, since every `d_x ≥ 1`.

### Dependencies

Layer 1.

## Layer 3: Jones–Wenzl objects and the first discrepancy

Throughout this layer X is a shaded generator with `δ ≥ 2`.

### 3.1 The Temperley–Lieb action and the Jones–Wenzl objects

Apply the universal property of the linear Temperley–Lieb category to Y with the cup `R_Y`. This gives a
monoidal linear functor `Φ : TL(ℂ, δ) → C` with `Φ(j) ≅ Y^(⊗j)`. Prove that Φ preserves the dagger
that is conjugate-linear and reflects diagrams. Projecting to the summand `W_(ε,j)`, obtain unital
*-homomorphisms `φ_(ε,j) : TL_j(ℂ, δ) → End(W_(ε,j))` sending the i-th generator to the cup–cap
`1 ⊗ R R* ⊗ 1` at the letters i and i+1. Prove the following.

- `Tr ∘ φ_(ε,j)` is the closure trace, with value `δ^j` on 1. Each `φ_(ε,j)` is injective, since the
  closure trace is faithful for `δ ≥ 2`.
- The `φ_(ε,j)` commute with the inclusions of consecutive subwords, with the partial traces on
  both sides, and with bending. The images of `Hom_TL(i, j)` in `Hom(W_(ε,i), W_(ε,j))` are the
  Temperley–Lieb morphisms.

Let `f_(ε,j)` be a unitary splitting of the projection `φ_(ε,j)(jonesWenzl δ j)`: an object with an
isometry into `W_(ε,j)` whose range projection is that image. The projection is denoted by the same
symbol. Prove the following.

- **Cap kernel.** For a morphism `T : a → W_(ε,j)`, `f_(ε,j) T = T` exactly when T is killed by each of
  the `j − 1` adjacent caps. So `f_(ε,j)` is the largest subobject of the word killed by the caps.
- **Absorption.** `f_(ε,j)(1_L ⊗ f_k ⊗ 1_R) = f_(ε,j) = (1_L ⊗ f_k ⊗ 1_R) f_(ε,j)` for each consecutive
  subword of length k, with f_k of the shading of that subword.
- **Duality.** The reversal unitary of 2.1 carries `(f_(ε,j))‾` to `f_(ε′,j)`, with ε′ the target of
  `W_(ε,j)`.
- **Dimension and partial traces.** `d_(f_(ε,j)) = D_j`. For `j ≥ 1`, closing the last letter of
  `f_(ε,j)/D_j` gives `f_(ε,j−1)/D_(j−1)`, and closing the first letter gives `f_(−ε,j−1)/D_(j−1)`.

The facts about the projections are those of TemperleyLieb §§6.1 and 6.4 (characterisation, traces,
partial traces and absorption) transported by Φ; the transport is this roadmap's. Route for the cap
kernel: `f_j e_i = 0` for each generator, and `1 − f_j` lies in the left ideal the `e_i` generate,
since every other diagram has a cap at two adjacent input points. In
Suggested.lean, `capAt` is the cap at two adjacent letters of a word, and `IsJonesWenzlObject` says that
an isometry into a word has the cap-kernel property.

*Needs:* §§1.3, 2.1; TemperleyLieb §§3.1a, 4.4–4.7, 6.1, 6.4; Subfactors §§3.1–3.3; Tau Ceti
`TauCeti.TemperleyLieb.jonesWenzl`, `TauCeti.TemperleyLieb.jonesWenzl_mul`,
`TauCeti.TemperleyLieb.star_jonesWenzl`, `TauCeti.IsSignedCup.exactPairing`.

**Checks.**

- `f_(ε,0) = 1_ε`, `f_(ε,1) = X_ε`, and `f_(ε,2) = 1 − δ⁻¹ R R*` with `D_2 = δ² − 1`.
- Closing one letter of `f_(ε,2)` gives `(δ − δ⁻¹) 1_(X_ε) = (D_2/D_1) 1_(X_ε)`.
- At `δ = 2`, `D_j = j + 1`, and every statement of this layer applies.

### 3.2 The strand recursion on both graphs

For `j ≥ 1` prove `f_(ε,j) Y ≅ f_(ε,j+1) ⊕ f_(ε,j−1)` and `Y f_(ε,j) ≅ f_(−ε,j+1) ⊕ f_(−ε,j−1)`, unitarily,
with the isometry from `f_(ε,j−1)` given by `√(D_(j−1)/D_j) (f_(ε,j) ⊗ 1)(1 ⊗ R)` restricted to
`f_(ε,j−1)`. For `j = 0`, `1_ε Y ≅ X_ε`. Deduce the following for `p_j` of the Conventions.

- `N_(f_(+,j)) + N_(f_(−,j)) = p_j(G)` on each graph `Γ_σ`.
- `D_j = p_j(δ) ≥ 1` for `j ≥ 0`, and `D_j < δ D_(j−1)` for `j ≥ 2`.
- `W_(ε,j)` is the orthogonal sum of copies of the `f_(ε,k)` with `k ≤ j` and `k ≡ j` mod 2, the number of
  copies being the number of j-step walks from 0 to k on the half-line `0, 1, 2, …`.

The fusion rule is TemperleyLiebOperatorAlgebras §3.4 transported by Φ; the stated isometry has norm
one because closing a letter of `f_(ε,j)` gives `(D_j/D_(j−1)) f_(ε,j−1)` (3.1). The three consequences
are this roadmap's, by induction on j from the recursion and 2.3. Suggested.lean states the recursion
as `nonempty_iso_strand_recursion`.

*Needs:* §§2.3, 3.1; TemperleyLiebOperatorAlgebras §3.4; Mathlib `Polynomial.Chebyshev.S`.

**Checks.**

- `f_(ε,1) Y ≅ f_(ε,2) ⊕ 1_ε`, with dimensions `δ² = (δ² − 1) + 1`. The isometry from `1_ε` is `δ^(−1/2) R`.
- `p_2(G)(1_σ, x) = [f_(σ,2) : x]`, which is `G²(1_σ, x)` minus 1 at `x = 1_σ`.

### 3.3 The first discrepancy

Call X Temperley–Lieb at level j on the shading ε when `φ_(ε,j)` is surjective. Prove that this implies
the same at every lower level on ε, and at level j on `−ε`. So the condition does not depend on the
shading. Say that X has first discrepancy n when n is the least level at which it fails. In the
language of subfactors, X is then `(n − 1)`-supertransitive and not n-supertransitive (Jones, Quadratic
tangles, Definition 3.2.1; Morrison–Penneys–Peters–Snyder, §2.1). A first discrepancy is always
at least 1, and it is at least 2 exactly when X is simple. In Suggested.lean, `IsTemperleyLiebAt` states
the condition at a level as generation of the endomorphisms by the cup–caps.

Suppose that `n ≥ 2` and that X is Temperley–Lieb at every level below n. For both signs ε prove the
following.

- **Old objects.** If `i ≠ j`, `i ≡ j` mod 2 and `i + j < 2n`, then `Hom(f_(ε,i), f_(ε,j)) = 0`. In
  particular `Hom(f_(ε,n−2), f_(ε,n)) = 0`.
- For `j < n`, `f_(ε,j)` is simple; those with different j of the same parity are not isomorphic.
- The ball of radius `n − 1` around the root of `Γ_σ` is a path `f_(σ,0), …, f_(σ,n−1)` with single edges.

Suppose now that X has first discrepancy `n ≥ 2`. For both signs ε prove the following.

- **New elements.** Let `Q_ε` be the orthogonal complement of the image of `φ_(ε,n)` in
  `End(W_(ε,n))` for the trace inner product. Then `Q_ε ≠ 0`, and `t ∈ End(W_(ε,n))` lies in `Q_ε`
  exactly when the bent tensor in `Hom(1_ε, W_(ε,2n))` is killed by each of the 2n adjacent caps,
  including the cap joining the last letter to the first. Every `t ∈ Q_ε` satisfies
  `f_(ε,n) t = t = t f_(ε,n)`, and `End(f_(ε,n)) = ℂ f_(ε,n) ⊕ Q_ε` orthogonally.
- **Rotation.** The rotation by one letter is a unitary `Q_ε → Q_(−ε)`, and its 2n-th power is the
  identity.
- Put `B = dim End(f_(ε,n))`. Then `B = 1 + dim Q_ε ≥ 2`, and B does not depend on ε.

For a subfactor planar algebra, the elements of `Q_ε` are the lowest-weight vectors of weight n, the
vectors orthogonal to all lower weights being those killed by every cap (Jones, The annular structure of
subfactors, Lemma 3.8 and Corollary 3.9; Jones, Quadratic tangles, §2.7); the rotation acts on the
orthogonal complement of the Temperley–Lieb subspace (Jones, Quadratic tangles, §3.4); and `B − 1` is
the n-th annular multiplicity (Jones, Quadratic tangles, Definition 3.3.1). In C these statements are
this roadmap's. Routes: bending (1.3) identifies `Hom(W_(ε,i), W_(ε,j))` with the endomorphisms of a
word of length `(i + j)/2 < n`, so every morphism there is Temperley–Lieb, and for `i ≠ j` every
Temperley–Lieb diagram from i to j has a cup or a cap at adjacent points, which the Jones–Wenzl
projections kill (3.1); a bent tensor is orthogonal to the Temperley–Lieb tensors exactly when every
cap kills it, since each Temperley–Lieb tensor is `c* u` for a cap c and a tensor u with two letters
fewer, all of which are Temperley–Lieb (the argument of Jones's Lemma 3.8); the rotation of 1.3
permutes the 2n caps.

*Needs:* §§1.3, 3.1, 3.2.

**Checks.**

- For the S₃ example `δ = √6` and `n = 2`. On the shading `+`, `f_2` is the sum of five
  non-isomorphic objects of dimension 1, so `B = 5`. On the shading `−`, `f_2` is the sign
  representation and two copies of the 2-dimensional one, so `B = 1 + 2² = 5`. So B is not the number of simple
  constituents, which on the shading `−` is 2 without multiplicity and 3 with it.
- The Temperley–Lieb category at `δ ≥ 2` has no first discrepancy.

### 3.4 The return formula and the dimension bound

Suppose that `n ≥ 2` and that X is Temperley–Lieb at every level below n. Prove, for both signs, the

**Return formula.** `[f_(ε,n+1) : f_(ε,n−1)] = dim End(f_(ε,n)) − 1`.

By 3.2, `[f_(ε,n) Y : f_(ε,n−1)] = [f_(ε,n+1) : f_(ε,n−1)] + 1`. By reciprocity and 3.2 the same number
is `dim Hom(f_(ε,n−1) Y, f_(ε,n)) = dim End(f_(ε,n)) + dim Hom(f_(ε,n−2), f_(ε,n))`, and the last term
is 0 by the old objects of 3.3. This derivation is this roadmap's. When X is Temperley–Lieb at level n
as well, both sides are 0. Suggested.lean states the formula in this generality as
`mult_jonesWenzl_add_one`.

When X has first discrepancy n, `dim End(f_(ε,n))` is the number B of 3.3. Deduce that `f_(ε,n−1)` is
then a direct summand of `f_(ε,n+1)`, with multiplicity `B − 1 ≥ 1`. Prove the following estimates for
every simple constituent z of `f_(ε,n)`.

- `z` is adjacent to `f_(ε,n−1)` in `Γ_ε`, with exactly `[f_(ε,n) : z]` edges, and
  `d_z ≥ D_(n−1)/δ > D_n/δ²`.
- If `T ∈ End(f_(ε,n))` is positive with `Tr(T) = 1`, then `Tr(T²)^(1/2) < δ/√D_n`.

Routes, this roadmap's: the edges from `f_(ε,n−1)` to z number `[f_(ε,n−1) Y : z] = [f_(ε,n) : z]` by 3.2
and the old objects of 3.3, so the eigenvector relation of 2.3 gives `δ d_z ≥ D_(n−1)`, and
`D_(n−1)/δ > D_n/δ²` by 3.2; the trace bound is the last statement of 1.2 with `c = D_(n−1)/δ`.

*Needs:* §§1.1, 1.2, 2.3, 3.2, 3.3.

**Checks.**

- In the S₃ example `f_(ε,3)` is the sum of four copies of `f_(ε,1) = X_ε` for both signs:
  `D_3 = δ³ − 2δ = 4δ`, and `B − 1 = 4`. Counting constituents of `f_(−,2)` with multiplicity, minus
  one, would give 2.
- There `D_1/δ = 1`, attained by the constituents of dimension 1, so the bound `D_(n−1)/δ` is sharp.

### Dependencies

Layers 1 and 2; TemperleyLieb Layers 3, 4 and 6; TemperleyLiebOperatorAlgebras §3.4; Subfactors §§3.1–3.3.

## Layer 4: path bases and marginals

The letters of a word are homogeneous objects of C with nonzero product; no alternation is assumed. For
the generator of Layer 2 the paths below are the paths of `Γ_σ` when the start x lies in `V_σ`.

### 4.1 Edge bases and reversal

For a simple object x and a letter u, choose a finite orthonormal family of isometries
`v_e : y_e → x u`, with each `y_e` one of a fixed set of representatives of the simple classes, such
that `v_e* v_e′ = 0` for `e ≠ e′` and `Σ_e v_e v_e* = 1_(xu)`. Each e is an edge from x to `y = y_e` labelled by
u, and there are `[xu : y]` of them for each y. For such an edge define the reversed morphism

`v_ē = √(d_x/d_y) (v_e* ⊗ 1_ū)(1_x ⊗ R_u) : x → y ū`.

Prove the following.

- `v_ē* v_ē′ = δ_(e,e′) 1_x` for edges `e, e′ : x → y` labelled by u, and the reversals of an orthonormal basis of
  `Hom(y, xu)` form one of `Hom(x, y ū)`. Reversing twice gives `v_e`.
- Changing the basis of `Hom(y, xu)` by a unitary matrix changes the reversed basis by the conjugate
  matrix.
- Let bases be chosen on every x for a set of letters containing exactly one of u and ū for each letter
  used, with u not isomorphic to ū. Then reversal defines bases for the other letters, and the choice is
  closed under reversal. For X and X̄ this gives an edge basis of `Γ_σ` with a fixed-point-free
  involution `e ↦ ē` on directed edges.
- **Cup.** For an edge `e : x → y` labelled by u and an edge `g : y → x` labelled by ū,
  `((v_e ⊗ 1_ū) v_g)* (1_x ⊗ R_u) = √(d_y/d_x)` if `g = ē`, and 0 otherwise. The coefficient of `1_x ⊗ R_u` along a
  two-step path from x to `x′ ≠ x` is 0.

For a finite connected bipartite graph with its Markov trace, the reversal weight and the cup
coefficient are those of the Jones projections of the loop-algebra model (Jones–Penneys, Definition
3.20). The statements here, for arbitrary multiplicities and possibly infinite graphs, are this roadmap's.
Route: by 1.3, `v_ē* v_ē′ = (d_x/d_y) rptr_u(v_e v_e′*)`, a scalar on the simple x whose trace is
`δ_(e,e′) d_y`; by the definition of the reversal the cup coefficient is `√(d_y/d_x) v_g* v_ē`. In
Suggested.lean, `reverseEdge` is the reversed morphism, with the two dimensions as parameters.

*Needs:* §§1.1–1.3, 2.1.

**Checks.**

- The squares of the cup coefficients at x sum to `Σ_e d_(y_e)/d_x = d_u`, which is `R_u* R_u`.
- On `Γ_−` of the S₃ example, with `e, e′` the two parallel edges from the central vertex to ρ, the cup has
  coefficient 0 on the path `e ē′`, although it is a loop.
- Without the factor `√(d_x/d_y)` the reversed morphism has square norm `d_y/d_x` and reversal is not
  norm-preserving.

### 4.2 Path bases and matrix entries

For a word `W = u_1 ⋯ u_k`, a path b from x labelled by W is a sequence of edges `e_i : x_(i−1) → x_i`
labelled by `u_i`, with `x_0 = x`. Define `v_b : x_k → x W` as the composite of the `v_(e_i)`. The
empty path gives the unitor. Prove the following.

- The `v_b` with end y form an orthonormal basis of `Hom(y, xW)`, and `Σ_b v_b v_b* = 1_(xW)`. So
  `[xW : y]` counts the paths from x to y labelled by W.
- `v_(bc) = (v_b ⊗ 1) v_c` for a concatenation, up to the associator.

For `T : W → W′` define `T_x[b′, b] ∈ ℂ` by `v_b′* (1_x ⊗ T) v_b = T_x[b′, b] 1_y` when b and b′ have
the same end y, and `T_x[b′, b] = 0` otherwise. Prove the following.

- `(ST)_x[b″, b] = Σ_b′ S_x[b″, b′] T_x[b′, b]`, `(T*)_x[b, b′]` is the conjugate of `T_x[b′, b]`, and
  `(1_W)_x[b′, b] = δ_(b′,b)`. A positive T has positive semidefinite matrices `T_x`.
- **Outside identities.** `(1_L ⊗ T ⊗ 1_R)_x[a′b′c′, abc] = δ_(a,a′) δ_(c,c′) T_z[b′, b]`, where z is the
  end of a.
- `Tr` is computed at any simple x with target the source of W: `d_x Tr(T) = Σ_b d_(end b) T_x[b, b]`.
- `T = 0` as soon as `T_x = 0` for one such x.

For a subfactor planar algebra the box spaces have bases indexed by loops on the principal graphs, and
the trace weighs a loop by the dimension at its middle vertex (Jones, Quadratic tangles, §2.6, facts
(iii) and (vii); for the loop-algebra model of a finite graph, Jones–Penneys, Definition 3.17). The
statements here are this roadmap's. Routes: induction on the length of W from 4.1; the trace formula is
1.2 applied to `1_x ⊗ T`, whose trace is `d_x Tr(T)`.

*Needs:* §§1.2, 4.1.

**Checks.**

- For `T = R_X R_X*` on `X X̄` and `x = 1_+`, all paths from `1_+` returning to `1_+` pass through X when X is
  simple. So there is one loop, with entry δ, and `Tr(T) = δ`.
- The number of paths of length j from `1_σ` to y is `[W_(σ,j) : y]`, as in 2.2.

### 4.3 The marginal theorem

For `T ∈ End(W)` and a path b from x to y labelled by W put `w_T(b) = d_x d_y T_x[b, b]`. Prove
the two one-letter statements, for arbitrary homogeneous letter u and word A.

- **Right.** For `T ∈ End(A u)` and b from x to y labelled by A,
  `Σ_c d_z T_x[bc, bc] = d_y (rptr_u T)_x[b, b]`, over all edges `c : y → z` labelled by u.
- **Left.** For `T ∈ End(u A)` and b from x to y labelled by A,
  `Σ_a d_w T_w[ab, ab] = d_x (lptr_u T)_x[b, b]`, over all edges `a : w → x` labelled by u, with w ranging over
  all simple classes. The edges a are the reversals of the edges from x labelled by ū, so the sum
  is finite.

Prove also the off-diagonal forms, with b replaced by a pair `b′, b` of paths with common ends and the
outer edges kept equal. Deduce the

**Marginal theorem.** For `W = L A R`, `T ∈ End(W)` and a path b labelled by A,

`Σ_(a,c) w_T(abc) = w_(ptr_(L,R)(T))(b)`,

over all paths a labelled by L ending at the start of b and all paths c labelled by R starting at its end.
The sum is finite, and the statement is linear in T; no positivity is assumed. For T positive every term
is nonnegative.

In the loop-algebra model of a finite connected bipartite graph with its Markov trace, the right
statement is the formula for the conditional expectation (Jones–Penneys, Proposition 3.19). The
statements here, for arbitrary multiplicities and dimensions, are this roadmap's. Routes: in the right
statement both sides are `Tr` of the compression `(v_b* ⊗ 1_u)(1_x ⊗ T)(v_b ⊗ 1_u)` of T to `y u`,
computed by 1.2 in the edge basis at y and by 1.3 through `rptr_u`; in the left statement each edge a
is the reversal of an edge from x labelled ū (4.1), the weights combine as `d_w · (d_x/d_w) = d_x`, and
the completeness of the edge basis at `x ū` turns the sum into `lptr_u`; the marginal theorem follows by
applying the one-letter statements letter by letter, first on R and then on L, through the outside
identities of 4.2. Suggested.lean states the left statement as `sum_smul_leftMarginal`, with
`leftClose` the closing of the first letter, for an arbitrary orthonormal edge family and arbitrary
positive weights.

*Needs:* §§1.2, 1.3, 4.1, 4.2.

**Checks.**

- For `T = 1` on `u A` the left statement is `Σ_a d_w = d_u d_x`, the eigenvector equation of 2.3. If the
  weight `d_w` of the starting vertex is omitted, the left side counts edges into x. On the half-line graph
  of the Temperley–Lieb category with `δ > 2` and `x = f_1`, that count is 2, while the two sides of
  the correct identity are both `δ²`.
- For `T = R_ū R_ū*` on `ū u`, with b an edge `e : x → y` labelled by u, the only edge a that contributes
  is `ē : y → x`, and the left side is `d_y·(d_x/d_y) = d_x`. This agrees with `lptr_ū(T) = 1_u`.

### 4.4 Rotation of loop mass

For `t ∈ Hom(𝟙, W)` and a loop ℓ at x labelled by W, let `t_x(ℓ)` be the entry of `1_x ⊗ t` from the empty path
to ℓ. Let `W = u W′` and `ℓ = e ℓ′` with `e : x → y`, and let ρ be the rotation of 1.3 past the letter u. Prove

`ρ(t)_y(ℓ′ e) = (d_x/d_y) t_x(e ℓ′)`, hence `d_y² |ρ(t)_y(ℓ′ e)|² = d_x² |t_x(e ℓ′)|²`

for each labelled loop separately. Prove the corresponding statement for moving the marked point any
number of letters. The total mass `Σ_(x,ℓ) d_x² |t_x(ℓ)|²` over `V_σ` equals `Σ_x d_x² ‖t‖²`, over the x with
target the source of W. It is infinite for `t ≠ 0` when there are infinitely many such x, and no statement
here assumes that it is finite.

These statements are this roadmap's. Route: expand `1_y ⊗ ρ(t)` in the path basis at y; the cup of ρ
contributes `√(d_x/d_y)` on the path `ē e` by the cup formula of 4.1, and expressing `v_e` through the
reversal of `ē` contributes the same factor again. The total mass is `Σ_ℓ |t_x(ℓ)|² = t* t` at each x,
by the completeness of the path basis (4.2).

*Needs:* §§1.3, 4.1, 4.2.

**Checks.**

- For `t = R_u` and the loop `e ē` at x, `d_x² t_x(e ē)² = d_x d_y`, which is symmetric in x and y, as the
  rotation to `R_ū` and the loop `ē e` at y requires. The unweighted squares are `d_y/d_x` and `d_x/d_y`.

### 4.5 The density of a tensor on an arc

Let `t ∈ Hom(𝟙, A K)` for words A and K, with A the chosen arc and K the complementary arc. Bend K to obtain
`L = (1_A ⊗ R_K*)(t ⊗ 1_K̄) : K̄ → A`. Prove for each
path b from x to y labelled by A

`Σ_k d_x² |t_x(bk)|² = w_(LL*)(b)`,

over all paths k from y to x labelled by K, and `Tr(LL*) = ‖t‖²`. For an arc in another position, first rotate
by 4.4.

Suppose that X is a shaded generator with `δ ≥ 2` and first discrepancy `n ≥ 2`, and that
`t ∈ Hom(1_ε, W_(ε,2n))` is a unit vector killed by every adjacent cap, including the cap joining the last letter
to the first. For an arc of length `k ≤ n` starting at any letter, with source ε′, prove that `LL*` is a
positive element of `End(W_(ε′,k))` with `Tr(LL*) = 1` and `f_(ε′,k) LL* = LL*`. For `k < n` prove
`LL* = f_(ε′,k)/D_k`, so that the mass of the loops with a given path b on the arc is
`w_(f_(ε′,k))(b)/D_k`, independently of t. For `k = n` prove `Tr((LL*)²)^(1/2) < δ/√D_n`.

These statements are this roadmap's. Routes: the first identity is the marginal theorem of 4.3 for
`T = LL*`, whose entries are the sums over k by the bending of 1.3, and `Tr(LL*) = ‖t‖²` because bending
is unitary; L is killed by the caps along the arc, so `f_(ε′,k) LL* = LL*` by the cap kernel of 3.1; for
`k < n`, `End(f_(ε′,k)) = ℂ f_(ε′,k)` by 3.3; for `k = n` the bound is the trace estimate of 3.4.

*Needs:* §§1.3, 3.1, 3.3, 3.4, 4.3, 4.4.

**Checks.**

- For `k = 0` the density is 1 on `1_ε′`, and the mass of all loops at x is `d_x²`. For `k = 1` the mass of the
  loops through a given first edge `x → y` is `d_x d_y/δ`; summing over the edges at x gives `d_x²`.
- In the S₃ example with `n = 2` the density at `k = 2` need not be `f_2/D_2`, since `End(f_2)` has
  dimension 5.

### 4.6 Path entries of a bent endomorphism

Let A and B be words with common source, and let `T ∈ End(Ā B)`. Define

`S = (R_A* ⊗ 1_(B B̄))(1_A ⊗ T ⊗ 1_B̄)(1_(A Ā) ⊗ R_B) : A Ā → B B̄`,

where `R_A` is read as a cup `𝟙 → A Ā`. For paths `b : x → y` labelled by A and `c : x → z` labelled by B, let `b̄` and
`c̄` be the reversed paths. Prove

`S_x[c c̄, b b̄] = √(d_y/d_x) √(d_z/d_x) T_y[b̄ c, b̄ c]`,

and, for further paths b′ from x to y and c′ from x to z with the same labels,
`S_x[c′ c̄, b b̄′] = √(d_y/d_x) √(d_z/d_x) T_y[b̄ c′, b̄′ c]`.

Prove that `T ↦ S` is a unitary from `End(Ā B)` to `Hom(A Ā, B B̄)` for the trace inner products. For a positive T,
deduce that `S_x[c c̄, b b̄] ≥ 0` for all b and c, and for every x the finite inequality
`Σ_(b,c) √(d_y/d_x) √(d_z/d_x) T_y[b̄ c, b̄ c] ξ_b η_c ≤ ‖S_x‖ ‖ξ‖ ‖η‖` for real vectors ξ and η indexed by the paths
from x labelled by A and by B.

These statements are this roadmap's. Routes: the entries follow from the cup formula of 4.1, applied
letter by letter to `R_A` and `R_B`, and the outside identities of 4.2; `T ↦ S` is a composite of the
bendings of 1.3, hence unitary.

*Needs:* §§1.3, 4.1, 4.2.

**Checks.**

- For `T = 1`, `S = R_B R_A*`, whose entry is `√(d_y/d_x) √(d_z/d_x)` by the cup formula of 4.1.
- For `A = B = u` and `T = R_ū R_ū*`, `S = 1_(u ū)`. The entry is 1 for `c = b` and 0 for `c ≠ b`; correspondingly
  `T_y[b̄ b, b̄ b] = d_x/d_y`.

### Dependencies

Layers 1 and 2; §4.5 also uses Layer 3.

## Layer 5: subfactors and planar algebras

### 5.1 The generator of an extremal subfactor

Let `N ⊆ M` be an extremal inclusion of II₁ factors of finite index, and let `X = _N L²(M)_M`. Construct the
unitary multitensor category `C(N ⊆ M)` with unit `L²(N) ⊕ L²(M)`, whose objects are the 2-by-2 matrices of
finite direct sums of bimodules isomorphic to subbimodules of alternating fusion powers of X and X̄, and
whose tensor product is Connes fusion. Prove that X is a shaded generator with `1_+ = L²(N)`,
`1_− = L²(M)` and `δ = √[M : N]`, and identify the balanced duals with the standard solutions for bifinite
bimodules. Identify the following with the corresponding data of Subfactors 5.1 and 5.2.

- `End(W_(+,j))` with `P_(j,+) = N′ ∩ M_(j−1)` and `End(W_(−,j))` with `P_(j,−) = M′ ∩ M_j`, for `j ≥ 1`, by
  *-isomorphisms compatible with adding letters on either side. Under them `Tr` is `δ^j` times the
  normalised trace, `φ_(+,j)` is the Temperley–Lieb action of the Jones tower, and `rptr` of the last letter
  is δ times the trace-preserving expectation. These are the planar-algebra structure maps of the
  relative commutants (Jones, Planar algebras I, Theorem 4.2.1 (i), (ii) and (iv)). The other
  identifications of this section are this roadmap's, made on the data of Subfactors §§5.1 and 5.2.
- `Γ_+` and `Γ_−` with the principal and dual principal graphs, and `(d_x)` with the dimension vector
  normalised at the root.
- Finite depth of X with finite depth of `N ⊆ M`.

Deduce that X has first discrepancy at least 2 exactly when `N′ ∩ M = ℂ`; an irreducible inclusion is
extremal, so extremality is then automatic. Deduce the return formula and the dimension bound for every
irreducible inclusion with `[M : N] ≥ 4` whose relative commutants `N′ ∩ M_(j−1)` are generated by Jones projections
for `j < n` and not for `j = n`, with `n ≥ 2`.

*Needs:* §§2.1–2.3, 3.1, 3.3, 3.4; Subfactors §§2.3, 2.4, 3.4, 5.1, 5.2; CategoricalOperatorAlgebras §§CA1b, CA2a.

**Checks.**

- For the fixed points `M^G ⊆ M` of an outer action of a finite group, `δ = √|G|`, and `C(N ⊆ M)` is the example
  of 2.2, up to exchange of the two shadings. For `G = S₃` the index is 6.
- The diagonal corner inclusion of Subfactors with parameter `t ≠ 1/2` has finite index and is not extremal, so it
  is excluded. There `d(X) = 2`, while `[M : N] = t⁻¹ + (1 − t)⁻¹ > 4`, so `δ = √[M : N]` fails.

### 5.2 The generator of a subfactor planar algebra

Let P be a subfactor planar algebra with circle value δ, and let `(C, X)` be the unitary multitensor category
and generator that CategoricalOperatorAlgebras CA2b attaches to it. Prove that X is a shaded generator with
`End(W_(ε,j)) = P_(j,ε)`, that `Tr` is the closure of a box, that the maps of 1.3 and 2.1 are the partial closure,
inclusion, bending and rotation tangles, and that the image of `φ_(ε,j)` is spanned by the Temperley–Lieb tangles.
Deduce the return formula for P when `δ ≥ 2`. For the planar algebra of an extremal finite-index
subfactor prove that the resulting `(C, X)` is unitarily equivalent to that of 5.1, by an equivalence
carrying X to X and preserving balanced duals. The correspondence is Penneys, Theorem 4.1 with the table
after it, and the planar algebra of an extremal subfactor is that of Jones, Planar algebras I, Theorem
4.2.1; the comparisons stated here are this roadmap's.

*Needs:* §§3.3, 3.4, 5.1; Subfactors §§6.1, 6.4; CategoricalOperatorAlgebras §CA2b.

**Checks.**

- In the Temperley–Lieb planar algebra at `δ > 2`, `dim P_(j,ε) = catalan j`, both graphs are half-lines with
  single edges, and there is no first discrepancy.

### Dependencies

Layers 1 to 3; Subfactors Layers 2, 3, 5 and 6; CategoricalOperatorAlgebras §§CA1b, CA2a and CA2b.

## Scope and ownership

This roadmap owns:

- multiplicities, the unnormalised trace, partial traces and bending isometries for unitary multitensor
  categories (Layer 1);
- shaded generators in such categories, their two graphs and the fusion matrices on them, at finite and
  infinite depth (Layer 2);
- the Jones–Wenzl objects in a category with a shaded generator, the first discrepancy and the return
  formula (Layer 3);
- edge and path bases in unitary multitensor categories, and the marginal, rotation, density and
  bending formulas (Layer 4);
- the comparison of these with subfactors and subfactor planar algebras (Layer 5).

It leaves the following to named roadmaps.

- C*-tensor categories, balanced duals, the equal-weight functional on the unit and the planar algebra
  correspondence belong to CategoricalOperatorAlgebras.
- The Temperley–Lieb category, its universal property and the Jones–Wenzl projections as elements of the
  Temperley–Lieb algebras belong to TemperleyLieb, Subfactors Layer 3 and TemperleyLiebOperatorAlgebras.
- The principal graphs of an inclusion as graphs of bimodules, bounded adjacency operators on `ℓ²`, graph
  norms and amenability belong to Subfactors 5.2. This roadmap makes no statement about `‖Γ_σ‖`.
- Graph planar algebras and embedding theorems, which organise loops on a finite graph into a planar
  algebra, belong to Subfactors 7.1–7.3.
- For an unshaded factor planar algebra, the rooted principal graph with its reciprocity, local
  finiteness and eigenvector relation, the orthonormal loop bases fixed by the reciprocity involution,
  the extremum weights `√(μ(w)/μ(v))` and the trace-preserving planar embedding belong to
  CategoricalOperatorAlgebras CA8. This roadmap treats a shaded generator, whose letters X and X̄ are not
  isomorphic, and states formulas for path entries rather than a planar embedding.
- F-symbols, which compare tree bases of a finite fusion category, belong to
  PresentationsOfMonoidalCategories.

Outside its conclusions are measures on spaces of infinite paths or loops, and norm or spectral estimates
for principal graphs.

## Exact supplier contracts

### From Mathlib

`MonoidalCategory`, `ExactPairing`, `tensorLeftHomEquiv`, `tensorRightHomEquiv`, `Quiver.Path`, `Matrix`,
`Polynomial.Chebyshev.S`.

### From Tau Ceti

- Dagger and C*-categories: `TauCeti.DaggerCategory`, `TauCeti.DaggerMonoidalCategory`,
  `TauCeti.CStarCategory`, `TauCeti.HasUnitarySplittings`, `TauCeti.IsSignedCup`.
- Semisimple categories, for the abelian structure of the semisimple category C: `TauCeti.SimpleClasses`,
  `TauCeti.simpleMultiplicities`, `TauCeti.finrank_hom_simple_eq_simpleMultiplicities`,
  `TauCeti.simpleMultiplicities_eq_of_iso`, `TauCeti.simpleMultiplicities_biprod`; and, for the
  finite-dimensional morphism spaces of C, `TauCeti.finrank_hom_biprod`, `TauCeti.finrank_homTo_biprod`.
- Frobenius reciprocity as linear isomorphisms: `TauCeti.tensorRightHomLinearEquiv`,
  `TauCeti.tensorLeftHomLinearEquiv`.
- Traces: `TauCeti.leftTrace`, `TauCeti.rightTrace`, and their partial-trace decompositions
  `TauCeti.leftTrace_tensorObj`, `TauCeti.rightTrace_tensorObj` for a `TauCeti.PivotalCategory`.
- Temperley–Lieb: `TauCeti.TemperleyLieb.jonesWenzl` with its characterisation, `TauCeti.qInt`.

### From CategoricalOperatorAlgebras

- CA1a: C*-categories, orthogonal sums and unitary splittings.
- CA1b: the bicategory of normal correspondences, for 5.1.
- CA2a: unitary multitensor categories, balanced solutions of the conjugate equations, and the equality of
  the left and right traces under the equal-weight functional.
- CA2b: the category and generator of a shaded planar algebra, for 5.2.

### From TemperleyLieb and TemperleyLiebOperatorAlgebras

- TemperleyLieb §3.1a: the functor out of `TL(R, δ)` given by a self-dual object. §§4.4–4.7: closure traces and
  expectations. §§6.1 and 6.4: characterisation, partial trace and absorption for Jones–Wenzl projections.
- TemperleyLiebOperatorAlgebras §3.4: the unitary fusion rule `X_j ⊗ X_1 ≅ X_(j+1) ⊕ X_(j−1)` for `δ ≥ 2`.

### From Subfactors

- 2.3–2.4: the Jones tower and bifinite bimodules. 3.1–3.4: the analytic adjoint, faithfulness of the closure
  trace for `δ ≥ 2`, and the action in the tower.
- 5.1–5.2: the standard invariant, extremality and the principal graphs. 6.1 and 6.4: subfactor planar algebras.

## References

- R. Longo, J. E. Roberts, *A theory of dimension*, K-Theory 11 (1997), 103–159; arXiv:funct-an/9604008,
  whose numbering is cited. Standard solutions, dimension and trace.
- D. Penneys, *Unitary dual functors for unitary multitensor categories*, Higher Structures 4 (2020), 22–56;
  arXiv:1808.00323, whose numbering is cited.
- P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor categories*, Mathematical Surveys and Monographs
  205, American Mathematical Society, 2015. Component subcategories of a multitensor category.
- V. F. R. Jones, *Planar algebras I*, arXiv:math/9909027.
- V. F. R. Jones, *The annular structure of subfactors*, in Essays on geometry and related topics, Monogr.
  Enseign. Math. 38 (2001), 401–463; arXiv:math/0105071, whose numbering is cited. New elements killed by
  all caps.
- V. F. R. Jones, *Quadratic tangles in planar algebras*, Duke Math. J. 161 (2012), 2257–2295;
  arXiv:1007.1158, whose numbering is cited. Supertransitivity, lowest-weight vectors, annular
  multiplicity and the rotation.
- V. F. R. Jones, D. Penneys, *The embedding theorem for finite depth subfactor planar algebras*, Quantum Topol. 2
  (2011), 301–337; arXiv:1007.3173, whose numbering is cited. Loop algebras, their traces and expectations,
  and the rotation.
- K. Morrison, D. Penneys, E. Peters, N. Snyder, *Subfactors of index less than 5, part 2: triple points*,
  Internat. J. Math. 23 (2012), 1250016; arXiv:1007.2240, whose numbering is cited. Supertransitivity and
  the dual data of a pair of principal graphs.
