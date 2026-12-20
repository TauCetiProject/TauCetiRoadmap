# Roadmap: Khovanov's arc algebras, Brundan–Stroppel algebras and their Hochschild homology

**Summary.** Khovanov's arc algebra `Hⁿ` is the algebraic shadow of Khovanov homology for tangles.
Its idempotents are the crossingless matchings of `2n` points, of which there are `catalan n`. For
two matchings `a`, `b`, the summand `1_b Hⁿ 1_a` is `A^{⊗c(a,b)}`, one copy of the Frobenius
algebra `A = R[X]/(X²)` for each circle of the closed diagram obtained by reflecting `b` and
gluing it on top of `a`. Multiplication is the two-dimensional TQFT of `A` applied to the
cobordism that contracts `b` against its reflection. With `X` in degree `−2`, the grading of the
KhovanovHomology roadmap, and the summand shifted by `c(a,b) − n`, `Hⁿ` is a nonpositively graded,
finite free, symmetric algebra over every commutative ring `R`, whose degree-zero part is
`R^{catalan n}`. Khovanov proved that its centre is
`ℤ[X₁,…,X₂ₙ]/(X_i², e_1,…,e_{2n})`, free of rank `binomial(2n, n)`, which is the cohomology ring
of the `(n,n)` Springer fibre. To a flat `(m,n)`-tangle he attached a graded `(H^m, Hⁿ)`-bimodule,
projective on each side, and to a tangle diagram a complex of such bimodules whose chain
homotopy type is an invariant of the tangle; composition of tangles is tensor product over the
middle arc algebra.

Brundan and Stroppel embedded `Hⁿ` in a family `K_Λ` indexed by blocks `Λ` of `∨∧`-sequences, with
bases of oriented circle diagrams. For a finite block, `K_Λ` is a graded cellular algebra over
every commutative ring, a quasi-hereditary algebra over every field with standard modules the cell
modules and Cartan matrix `C(q) = D(q) D(q)ᵀ` for the explicit `q`-decomposition matrix `D(q)`, and
a Koszul algebra. The idempotent truncation of `K_Λ` at the weights of maximal defect is the
generalized Khovanov algebra `H_Λ`, and `K_Λ` is recovered from it as the endomorphism algebra of
the truncated projectives (the double centralizer property). For `n > 0`, `Hⁿ` itself has infinite
global dimension.

The roadmap also builds bigraded Hochschild homology for internally graded algebras: Hochschild
degree `n` and internal degree `q`. Over every commutative ring `k`, it computes the Hochschild
homology and cohomology of `k[X]/(X²)` with `X` in degree `−2` explicitly. Over a field of
characteristic other than `2` the homology classes sit at `(n, q) = (0,0), (0,−2)` and, for each
`n ≥ 1`, at `(n, −2n)` for odd `n` and `(n, −2n−2)` for even `n`. In the diagonal grading
`δ = q + n` these are `(δ, q) = (0,0), (−2,−2), (−1,−2), (−4,−6), (−3,−6), (−6,−10), (−5,−10), …`.
For the arc algebras it proves that Hochschild homology in internal degree `0` is `R^{catalan n}`
in Hochschild degree `0`, that it vanishes in every odd internal degree, and that the
internal-degree `−2` complex has Euler characteristic zero, with an explicit computation for `H²`.
It proves Keller's weight-vanishing theorem: a finite-dimensional nonpositively graded algebra over
a field, with separable degree-zero part and finite global dimension, has Hochschild homology only
in bidegree `(0, 0)`. So `HH_•(K_Λ) = R^Λ` in bidegree `(0, 0)` over every commutative ring, and,
since the relative normalized chains of the corner `Hⁿ = eK_Λe` form a subcomplex of those of
`K_Λ`, `HH_{m,−m}(Hⁿ) = 0` for every `m ≥ 1`: on the diagonal `δ = 0`, every cycle of positive
Hochschild degree is zero, although `Hⁿ` has infinite global dimension and homology off the
diagonal.

Finally, it places the arc algebra among the gl(N) web algebras. For every `N`, the gl(N) web
algebra of a finite family of webs in a disk category of the Foams roadmap is the graded
endomorphism algebra of their sum. Over the equivariant ring `Λ_N` it is finite free and graded
symmetric Frobenius, with a trace whose degree is computed from the boundary labels, and it is
Morita invariant under change of generating webs. For `N = 2`,
consider the vertex-free webs `z_a` drawn by the crossingless matchings `a` on an alternating
boundary of `2m` points of label `1`. After the degree reversal of Foams §1.4,
`Hom(z_a, z_b) ≅ A^{⊗c(a,b)}{c(a,b) − m}` for the circle algebra `A = Λ₂[x]/(x² − e₁x + e₂)` with
`x`, `e₁`, `e₂` in degrees `−2`, `−2`, `−4`, and the web algebra of the `z_a` is the arc algebra
`H^m` built from that Frobenius algebra. The same holds in the Bar-Natan 2-category of any finite
free commutative Frobenius algebra. Khovanov's tangle bimodules are the values of the functor
represented by matching webs, and applying it to the gl(2) tangle complexes of the
EquivariantGlNLinkHomology roadmap extends his tangle invariant to the universal rank-two
Frobenius algebra. Khovanov's and Brundan–Stroppel's algebras are still built directly in Layers
2–6, since their cellularity, Koszulity and Hochschild computations are specific to `N = 2`.

The roadmap rests on Tau Ceti's planar matchings, Khovanov circle tensors, cellular bases, graded
module categories and Hochschild complexes. It builds most directly on five neighbours.
**TemperleyLieb** (Layer 1) supplies the planar matchings and their Catalan count. **Foams**
supplies the Frobenius-algebra foundations of its §0.8 and, in Layer 7, the Bar-Natan and gl(N) foam
disk categories in which the web algebras live. **EquivariantKhovanovHomology** supplies the
rank-two Frobenius extensions `A_{h,t}` and the circle tensors, fiberwise multiplication and
comultiplication over an arbitrary commutative Frobenius algebra, from which Layer 2 builds
`Hⁿ(A)`. **KhovanovHomology** supplies the formal surface category and the local
Reidemeister homotopies from which the tangle invariant of Layer 5 is obtained.
**HochschildHomologyAndHKR** supplies the ungraded Hochschild complexes to which Layer 6 adds
internal gradings.

Layer 1 is the combinatorics of cup diagrams, circle diagrams and weights. Layer 2 builds `Hⁿ`
from an arbitrary commutative Frobenius algebra and proves its basic structure and its centre.
Layer 3 builds the Brundan–Stroppel algebras, their cellular bases and their quasi-hereditary
structure. Layer 4 adds the geometric bimodules of Brundan–Stroppel, the double centralizer
property and Koszulity. Layer 5 is Khovanov's tangle bimodules and tangle invariant. Layer 6 is
bigraded Hochschild homology with the computations above, the weight-vanishing theorem and its
consequence for corners. Layer 7 defines the gl(N) web algebras, identifies the case `N = 2` on
matching webs with the arc algebras, and obtains the tangle bimodules of Layer 5 from gl(2) tangle
complexes.

## Conventions

| Item | Convention |
| --- | --- |
| Coefficients | `R` is a commutative ring, `k` a field where a field is required; every statement names its hypothesis |
| Points | The `2n` points of a cup diagram are `Fin (2 * n)`, numbered `0, …, 2n − 1` from left to right on a horizontal line |
| Matchings | `Bⁿ := TauCeti.PlanarMatching (2 * n)`; `a ∈ Bⁿ` is drawn as a cup diagram below the line |
| Reflection | `W(b)` is the cap diagram obtained by reflecting `b` in the line (Khovanov's `W(b)`, Brundan–Stroppel's `b*`) |
| Circles | The circles of `W(b)a` are the connected components of the graph on `Fin (2 * n)` with an edge `{i, a i}` and an edge `{i, b i}` for every `i`; `c(a,b)` is their number |
| Arc algebra order | Khovanov's: `1_b Hⁿ 1_a = F(W(b)a){−n}` contains the maps from `a` to `b`, and `(1_c Hⁿ 1_b)(1_b Hⁿ 1_a) ⊆ 1_c Hⁿ 1_a` |
| Brundan–Stroppel order | `e_λ K_Λ e_μ` has the cup diagram of `λ` at the bottom and the cap diagram of `μ` on top; Layer 3 proves `H_Λ ≅ (Hⁿ)ᵐᵒᵖ` on Khovanov blocks |
| Frobenius algebra | A commutative `R`-algebra `A` with Mathlib's `Coalgebra R A`, `Coalgebra.IsFrobenius R A` and `Coalgebra.IsCocomm R A`, finite free over `R`, counit `ε`, comultiplication `Δ` |
| Rank-two default | `A = R[ε]` (Mathlib's `DualNumber R`, `X = ε`) with Tau Ceti's scoped `TauCeti.Khovanov.coalgebra`: `Δ(1) = 1⊗X + X⊗1`, `Δ(X) = X⊗X`, `ε(1) = 0`, `ε(X) = 1` |
| Labels | A circle labelled `1` is anticlockwise, labelled `X` clockwise (Brundan–Stroppel's types `1` and `x`) |
| Internal degree | The grading of KhovanovHomology §2.2: `deg 1 = 0`, `deg X = −2` on `A` (Tau Ceti's `TauCeti.Khovanov.instGradedAlgebraShiftOne`), and a circle in a tangle diagram carries `V = A{1}`, with `1` in degree `+1` and `X` in degree `−1`; `1_b Hⁿ 1_a = A^{⊗c(a,b)}{c(a,b) − n}`, so a labelling with `j` copies of `X` has degree `c(a,b) − n − 2j`. In the graded rank-two case `X`, `h`, `t` have degrees `−2`, `−2`, `−4`, as in EquivariantKhovanovHomology, Conventions 4–5 and §1.5; in Foams' terms this is `c = −1` (Foams §1.4) |
| Shift | Tau Ceti's: `(M{s})_d = M_{d−s}`, so `{s}` raises degrees by `s` |
| Dictionary | Khovanov (*A functor-valued invariant of tangles*) and Brundan–Stroppel grade with `deg X = 2`; their degree `d` and shift `{s}` (resp. `⟨s⟩`) are degree `−d` and shift `{−s}` here, and their `q` is `q⁻¹` here |
| Bruhat order | Generated by `∨∧ ↦ ∧∨` at any two positions: moving a `∨` to the right makes a weight bigger |
| Cellular order | Brundan–Stroppel's cellular ideals are spanned by *higher* cells; Tau Ceti's `TauCeti.CellularBasis` uses `lowerSpan`, the span of *lower* cells; the cell poset of Layer 3 is therefore `OrderDual` of the Bruhat order |
| Complexes | Cochain complexes, `ComplexShape.up ℤ`, differentials of cohomological degree `+1`; Khovanov's `[s]` is the native shift by `s` |
| Hochschild bidegree | `HH_{n,q}`: Hochschild degree `n`, internal degree `q`; the diagonal degree is `δ = q + n`. A cochain of internal degree `j` sends `A_{j₁} ⊗ ⋯ ⊗ A_{jₙ}` into `M_{j₁+⋯+jₙ+j}` |
| Graded objects | Internal gradings are `TauCeti.InternalGrading`; graded modules are objects of `TauCeti.GradedModuleCat`; graded bimodules over one graded algebra are objects of `TauCeti.GradedBimoduleCat`, and graded `(A, B)`-bimodules are graded modules over the enveloping grading `Ξ.tensorProduct Ξ'.opposite` of gradings `Ξ` of `A` and `Ξ'` of `B` (`TauCeti.InternalGrading.tensorProduct`, `TauCeti.InternalGrading.opposite`) |
| Names | A backticked name without a library prefix is declared in `Suggested.lean`, namespace `TauCetiRoadmap.KhovanovArcAlgebras`, unless the sentence attributes it to another roadmap; other targets are described in prose |

## Layer 1: cup diagrams, circle diagrams and weights

### 1.1 Crossingless matchings and closed circle diagrams

The carrier of crossingless matchings is Tau Ceti's `TauCeti.PlanarMatching (2 * n)`, which the
TemperleyLieb roadmap (Layer 1) identifies with noncrossing pair partitions and counts by
`catalan n` (`TauCeti.PlanarMatching.card_planarMatching`). The noncrossing condition in the
cyclic order of `TauCeti.PlanarMatching` is the condition that the arcs can be drawn as disjoint
cups below a line, since it is invariant under rotation.

For `a b : Bⁿ`, define `circleGraph a b`, the simple graph on `Fin (2 * n)` built by Mathlib's
`SimpleGraph.fromRel` from the relation `a i = j ∨ b i = j`, and the circle type of `W(b)a` as its
`SimpleGraph.ConnectedComponent`. Define `circleCount a b`, written `c(a,b)`, as the number of
components. Prove:

- every component is either a common arc of `a` and `b`, with two points, or a cycle of length at
  least four alternating between arcs of `a` and arcs of `b`; in both cases it has an even number
  of points;
- `c(a,b) = c(b,a)`, `c(a,a) = n`, and `c(a,b) ≤ n` with equality exactly when `a = b`;
- `c` is invariant under simultaneous rotation and simultaneous reflection of `a` and `b`
  (`TauCeti.PlanarMatching.rotate`, `TauCeti.PlanarMatching.reflect`);
- under the TemperleyLieb diagram category of its §2.1, viewing `a` as a diagram `0 → 2n` and
  `W(b)` as a diagram `2n → 0`, the composite `W(b) ∘ a` is the empty diagram with `c(a,b)`
  circles.

*Needs:* Tau Ceti `TauCeti.PlanarMatching`, `TauCeti.PlanarMatching.card_planarMatching`,
`TauCeti.PlanarMatching.rotate`, `TauCeti.PlanarMatching.reflect`; Mathlib
`SimpleGraph.fromRel`, `SimpleGraph.ConnectedComponent`; TemperleyLieb §2.1 for the last item.

**Checks.**

- For `n = 2`, with `a = {0,1},{2,3}` and `b = {0,3},{1,2}`: `c(a,a) = c(b,b) = 2` and
  `c(a,b) = 1`. The components of `circleGraph a a` are the single edges `{0,1}` and `{2,3}`,
  which are not cycles of a simple graph; the component of `circleGraph a b` is the 4-cycle
  `0 – 1 – 2 – 3 – 0`.
- A component count that used only the arcs of `a` would give `n` for every pair, and could not
  distinguish `a` from `b`.

### 1.2 The circle-count calculus

Prove, for all `a b c : Bⁿ`:

- the **triangle inequality** `c(a,b) + c(b,c) ≤ n + c(a,c)`;
- the **parity rule** `c(a,b) + c(b,c) ≡ n + c(a,c) (mod 2)`.

Together they say that `s(a,b,c) := (n + c(a,c) − c(a,b) − c(b,c)) / 2` is a natural number. It is
the number of splits, and `n − s` the number of merges, in the multiplication cobordism of §2.3.
Route: contracting `b` against `W(b)` is a sequence of `n` saddles, each of which changes the number
of circles by exactly one, starting from `c(a,b) + c(b,c)` circles and ending with `c(a,c)`.
Consequences:

- `d(a,b) := n − c(a,b)` is a metric on `Bⁿ`;
- there is a function `p : Bⁿ → ZMod 2` with `n − c(a,b) ≡ p(a) + p(b)`; one choice is
  `p(a) = n − c(a,a₀)` for a fixed `a₀`.

Define a **flip** `a → b` (Khovanov, *Crossingless matchings*, §3): for `i < j < k < l`, the arcs
`{i,j}` and `{k,l}` of `a` are replaced by `{i,l}` and `{j,k}`, the other arcs being kept. Prove
that `c(a,b) = n − 1` exactly when `a` and `b` differ by a flip in one direction or the other, and
that `d` is the path metric of the flip graph (Khovanov, *Crossingless matchings*, §3, the
interpretation of the distance there).

*Needs:* §1.1.

**Checks.**

- For `n = 3`, `a = {0,1},{2,3},{4,5}` and `b = {0,5},{1,4},{2,3}`: `c(a,b) = 2`, so `a` and `b` are
  related by a flip, on the outer arcs `{0,1}` and `{4,5}`. The other two flips from `a`, on
  `{0,1},{2,3}` and on `{2,3},{4,5}`, also give circle count `2`: any two arcs of `a` can be
  flipped, since no arc of `a` encloses another.
- With `n = 2`, `a = b = c` gives `s = (2 + 2 − 2 − 2)/2 = 0`; with `a = c ≠ b` it gives
  `(2 + 2 − 1 − 1)/2 = 1`: the product `(1_a H² 1_b)(1_b H² 1_a)` involves one merge and one split.

### 1.3 Weights, blocks and the Bruhat order

A **weight** on `N` vertices is a function `Fin N → Bool`, `false` read as `∨` and `true` as `∧`.
For `m p : ℕ`, the **block** `Λ(m, p)` is the finite set of weights on `m + p` vertices with `m`
symbols `∨` and `p` symbols `∧`; its **defect** is `min m p`. The Khovanov block is `Λ(n, n)`.
Brundan–Stroppel's labels `◦` and `×` and their unbounded blocks are not used in this roadmap.

Define the **Bruhat order** on a block as the reflexive transitive closure of `λ ≤ μ` when `μ` is
obtained from `λ` by exchanging a `∨` at position `i` with an `∧` at position `j > i`. Prove it is a
partial order, that `Λ(m, p)` has a least element `∨^m ∧^p` and a greatest element `∧^p ∨^m`,
that rotation through 180°, which reverses a weight and exchanges its symbols (Brundan–Stroppel I,
§2, `λ ↦ λ↶`), is an order-preserving bijection of `Λ(m,p)` onto `Λ(p,m)`, and that exchanging the
symbols alone (*loc. cit.*, `λ ↦ λ*`) is an order-reversing bijection of `Λ(m,p)` onto `Λ(p,m)`.

The subset `Λ°(n,n)` of **closed** weights consists of those whose every prefix has at least as
many `∨` as `∧`. Prove that reading `∨` as an up step and `∧` as a down step identifies `Λ°(n,n)`
with the Dyck words of semilength `n`, hence (through `TauCeti.PlanarMatching.dyckWordEquiv`) with
`Bⁿ`; the composite sends a closed weight to its cup diagram of §1.4.

*Needs:* Mathlib `DyckWord`, `catalan`; Tau Ceti `TauCeti.PlanarMatching.dyckWordEquiv`.

**Checks.**

- `Λ(2,2)` has six weights; in Brundan–Stroppel's notation they are `∨∨∧∧ < ∨∧∨∧ < ∧∨∨∧, ∨∧∧∨ <
  ∧∨∧∨ < ∧∧∨∨`, with `∧∨∨∧` and `∨∧∧∨` incomparable. Exactly two of them, `∨∨∧∧` and `∨∧∨∧`, are
  closed, matching `catalan 2 = 2`.
- On `Λ(1,1)`, where `∨∧ < ∧∨`, rotation fixes both weights, so it does not reverse the order,
  while `λ ↦ λ*` exchanges them.

### 1.4 Cup diagrams of weights, oriented diagrams and the clockwise count

A **cup diagram** on `N` vertices is a set of noncrossing cups (pairs of vertices) together with a
ray down to infinity at each remaining vertex, no cup enclosing a ray. Cap diagrams are their
reflections. For a weight `λ`, the cup diagram `λ̲` is obtained by repeatedly joining a `∨` and the
next `∧` to its right that has only already-joined vertices between them, then drawing rays at the
remaining vertices (Brundan–Stroppel I, §2, the cup diagram associated to a weight). `λ̄` is its
reflection.

For a cup diagram `a` and a weight `λ`, `aλ` is **oriented** when each cup has one end `∨` and one
`∧`, and no two rays carry `∨∧` in that order from left to right. A cup is **anticlockwise** when
its left end is `∨`, **clockwise** otherwise. Oriented cap diagrams and oriented circle diagrams
`aλb` are defined by reflection and gluing. The **clockwise count** `cw(aλ)` is its number of
clockwise cups (Brundan–Stroppel's degree), and `cw(aλb) = cw(aλ) + cw(λb)`; the internal degree
of the corresponding basis vectors is `−cw` (Conventions). Write `μ ⊂ λ` when `μ` and `λ` lie in one block and `μ̲λ` is
oriented. Prove (Brundan–Stroppel I, Lemmas 2.1–2.4):

- an anticlockwise circle with `r` caps has clockwise count `r − 1`, a clockwise one `r + 1`; hence
  a closed oriented circle diagram `aλb` on `2n` vertices has `cw(aλb) = n − c + 2x`, with `c` its
  number of circles and `x` its number of clockwise circles;
- if `aλ` is oriented then `a = α̲` for a unique `α ⊂ λ`; similarly for cap and circle diagrams;
- `μ ⊂ λ` implies `μ ≤ λ`, and the transitive closure of `⊂` is the Bruhat order;
- the number of `μ` with `λ ⊂ μ` is `2^{def(λ)}`, where `def(λ)` is the number of cups of `λ̲`.

For a closed oriented circle diagram with closed weights `α, β`, the orientations `λ` with
`α ⊂ λ ⊃ β` are in bijection with the labellings of the circles of `W(β̲)α̲` by `1` and `X`.

*Needs:* §§1.1, 1.3.

**Checks.**

- The two orientations of the small circle on two vertices are `∨∧` (anticlockwise, clockwise count
  `0`) and `∧∨` (clockwise, clockwise count `2`).
- For `λ = ∧∨` the cup diagram `λ̲` has two rays and no cups, so `def(λ) = 0`; for `λ = ∨∧` it is a
  single cup and the two `μ` with `λ ⊂ μ` are `∨∧` and `∧∨`.

## Layer 2: Khovanov's arc algebra

### 2.1 Circle tensors for a commutative Frobenius algebra

For a Frobenius algebra `A` (Conventions) and a finite type `ι` of circles, the circle tensor
`⨂[R] _ : ι, A`, the fiberwise multiplication `PiTensorProduct.fiberwiseMul f` along a map
`f : σ → τ` of circle types, and the fiberwise comultiplication along `f`, the adjoint of
`PiTensorProduct.fiberwiseMul f` for the tensor-power trace pairings, are supplied by
EquivariantKhovanovHomology §2.1, with the formula along a surjection with one
two-point fibre, coassociativity, compatibility with reindexing and disjoint union, the product
bases and the identification with `TauCeti.Khovanov.fiberwiseSplit` at `A = R[ε]`. Prove here what
the arc algebra needs beyond that: functoriality of the fiberwise comultiplication in `f` for
arbitrary fibres (empty fibres give `ε`); the Frobenius relation between
`PiTensorProduct.fiberwiseMul` and the fiberwise comultiplication along a pushout square of finite
types; and base change along `R → S`. At `A = R[ε]` the first two
specialize to `TauCeti.Khovanov.fiberwiseSplit_comp` and
`TauCeti.Khovanov.fiberwiseSplit_fiberwiseMul_mul`.

The main instances are `R[ε]` and the rank-two Frobenius extensions `A_{h,t} = R[X]/(X² − hX − t)`,
`h, t ∈ R`, with `ε(1) = 0`, `ε(X) = 1` (Khovanov, *Link homology and Frobenius extensions*, the
system `F₅` over `ℤ[h, t]` and Proposition 5: every rank-two Frobenius system is a base change and
twist of it).
EquivariantKhovanovHomology §1.1 supplies them as `FrobeniusExt R h t` with their
coalgebra and handle formulas, §1.2 their base change and the universal pair over `ℤ[h, t]`, §1.3
the changes of variable and the comparison `A_{0,0} ≅ R[ε]`, and §1.4 the twists. Arbitrary finite
free Frobenius algebras, used in §2.4 and Layer 7, come from a perfect trace by Foams §0.8.

*Needs:* the EquivariantKhovanovHomology roadmap §§1.1–1.4, 2.1; Mathlib `PiTensorProduct`,
`Coalgebra.IsFrobenius`, `Coalgebra.IsCocomm`; Tau Ceti `PiTensorProduct.fiberwiseMul`,
`PiTensorProduct.fiberwiseMul_comp`, `TauCeti.Khovanov.fiberwiseSplit`,
`TauCeti.Khovanov.coalgebra`; Foams §0.8.

**Checks.**

- For `A_{h,t}` (EquivariantKhovanovHomology §1.1): `Δ(1) = 1⊗X + X⊗1 − h·1⊗1` and
  `Δ(X) = X⊗X + t·1⊗1`; the pairing matrix in the basis `1, X` is `[[0,1],[1,h]]`, of determinant `−1`, so the
  pairing is perfect over every `R`.
- The handle element `m(Δ(1))` is `2X` for `R[ε]` and `2X − h` for `A_{h,t}`.

### 2.2 Surgery sequences and their normal form

A **surgery sequence** on a finite type of circles is a finite list of saddles, each a merge of two
circles into one or a split of one circle into two, recorded as maps of finite types. Its value on
circle tensors is the composite of the corresponding fiberwise multiplications
(`PiTensorProduct.fiberwiseMul`) and fiberwise comultiplications.
Attach to a sequence its **cobordism graph**: its vertices are the circles of every stage of the
sequence, each saddle joins the circles it consumes to the circles it produces, and each circle a
saddle leaves untouched is joined to its copy at the next stage. A connected component with `p`
initial circles, `q` final circles and `s` saddles has genus `g = (2 + s − p − q)/2`. Prove that
`g` is a natural number and the **normal form theorem**: the value of the sequence is the tensor
product over components of `Δ_q ∘ (m ∘ Δ)^g ∘ m_p`, where `m_p` multiplies `p` factors
(`m₀ = η`) and `Δ_q` comultiplies into `q` factors (`Δ₀ = ε`). In particular two sequences with
the same initial and final circles that group them into components in the same way, with the same
genera, have the same value.

This is the commutative Frobenius normal form that KhovanovHomology §3.7 proves for the
dual-number Frobenius object on closed formal surfaces, and that EquivariantKhovanovHomology §3.1
reuses, as independent of the algebra, for the Frobenius algebras satisfying the conditions of its
§1.7; prove it here for every Frobenius algebra and for these saddle sequences, by the same
spanning-tree contraction.

*Needs:* §2.1; KhovanovHomology §3.7 and the EquivariantKhovanovHomology roadmap §3.1, as the
model of the argument.

**Checks.**

- A split followed by the merge of the same two circles has one component with `p = q = 1`,
  `s = 2`, hence `g = 1`, and value multiplication by the handle element; for `R[ε]` it sends `1`
  to `2X` and `X` to `0`.

### 2.3 The algebra `Hⁿ(A)`

Define the free `R`-module `Hⁿ(A) = ⨁_{a,b ∈ Bⁿ} 1_b Hⁿ 1_a` with `1_b Hⁿ 1_a` the circle tensor on
the circles of `W(b)a`. For `a, b, c ∈ Bⁿ` define `1_c Hⁿ 1_b ⊗ 1_b Hⁿ 1_a → 1_c Hⁿ 1_a` as the
value of the surgery sequence contracting `b` against `W(b)` inside `W(c) b W(b) a`: one saddle for
each arc of `b`, taken in increasing order of the left endpoint (Khovanov, *A functor-valued
invariant of tangles*, §2.4; Brundan–Stroppel I, §3, the surgery procedure). Products of summands
with mismatched middle indices are zero. Prove:

- by §2.2, the product does not depend on the order of the saddles;
- associativity, by comparing the cobordism graphs of the two bracketings;
- the elements `1_a`, the all-`1` labelling of `W(a)a`, are orthogonal idempotents summing to the
  unit;
- for `A = R[ε]`, on labellings the product is the Brundan–Stroppel rule: merges `1⊗1 ↦ 1`,
  `1⊗X ↦ X`, `X⊗X ↦ 0`, splits `1 ↦ 1⊗X + X⊗1`, `X ↦ X⊗X`, with structure constants in `{0, 1}`;
- `Hⁿ(A)` is free of rank `∑_{a,b} (rank A)^{c(a,b)}`;
- base change: `S ⊗_R Hⁿ(A) ≅ Hⁿ(S ⊗_R A)` as `S`-algebras, given on each summand for `A = R[ε]` by
  Tau Ceti's `TauCeti.Khovanov.circleBaseChange`;
- a trace-preserving isomorphism of Frobenius algebras induces an isomorphism of arc algebras;
  in the rank-two case, the trace-preserving changes of variable
  `A_{h,t} ≅ A_{h − 2a, t + ha − a²}` of EquivariantKhovanovHomology §1.3 induce isomorphisms of
  arc algebras; for the scalar twist `ε ↦ uε`, `Δ ↦ u⁻¹Δ` of its §1.4 by a square `u = v²` of a
  unit, multiplying each summand `1_b Hⁿ 1_a` by `v^{c(a,b) − n}` is an isomorphism from the twisted
  arc algebra to `Hⁿ(A)`, since the twisted product of `1_c Hⁿ 1_b ⊗ 1_b Hⁿ 1_a` is `u^{−s(a,b,c)}`
  times the original one.

Write `Hⁿ := Hⁿ(R[ε])`.

*Needs:* §§1.1–1.2, 2.1–2.2.

**Checks.**

- `H⁰ = R`, and `H¹ ≅ R[ε]` as algebras.
- The rank of `Hⁿ` over `R` is `1, 2, 12, 104, 1092` for `n = 0, 1, 2, 3, 4`; for `n = 2` it is
  `4 + 2 + 2 + 4`.
- For `n = 2`, with `a`, `b` as in §1.1, the product of the all-`1` labellings
  `(1_a H² 1_b)(1_b H² 1_a)` is `X₁ + X₂`, the sum of the two labellings of `W(a)a` with one `X`
  (Khovanov's `Δ ∘ m`): one merge `1 ⊗ 1 ↦ 1` followed by one split `1 ↦ 1 ⊗ X + X ⊗ 1`.

### 2.4 Grading and the opposite algebra

Give `1_b Hⁿ(A) 1_a` the internal grading of `A^{⊗c(a,b)}{c(a,b) − n}` (Conventions), for `A` an
internally graded Frobenius algebra over `R` in degree zero with `deg m = deg η = 0`,
`deg Δ = −deg ε = −2`, supported in even degrees (Foams §§0.8 and 1.3, graded version, with
`c = −1`). Prove, using §1.2 for the degree count `n − s` merges and `s` splits:

- multiplication preserves degree, so `Hⁿ(A)` is a graded algebra (`TauCeti.InternalGrading`);
- if moreover `A` is nonpositively graded with `A₀ = R·1`, as `R[ε]` is, then `Hⁿ(A)` is
  nonpositively graded, with degree-zero part spanned by the `1_a`, free of rank `catalan n`, and
  `1_b Hⁿ(A) 1_a` vanishes above degree `c(a,b) − n`, which is negative for `a ≠ b`;
- for `A = R[ε]`, the degree of the labelling of `W(b)a` with orientation `λ` is `−cw(a λ W(b))`,
  minus the clockwise count of the oriented circle diagram of §1.4;
- the parity of every homogeneous element of `1_b Hⁿ(A) 1_a` is `p(a) + p(b)`, with `p` from §1.2.

For the graded rank-two extensions `A_{h,t}` of EquivariantKhovanovHomology §1.5 over a graded
parameter ring `R` (its Conventions 5), with `X`, `h`, `t` in degrees `−2`, `−2`, `−4` as there,
prove with the balanced graded tensor products of Foams §0.10 that multiplication preserves degree
and that the labelling of `W(b)a` with orientation `λ` is homogeneous of degree `−cw(a λ W(b))`. If
`R` is concentrated in even nonpositive degrees, prove moreover that `Hⁿ(A_{h,t})` is
nonpositively graded, with degree-zero part `⨁_a R₀·1_a`, free of rank `catalan n` over `R₀`, and
that the parity statement holds.

The reflection `W` gives an anti-involution `ω` of `Hⁿ` sending `1_b Hⁿ 1_a` to `1_a Hⁿ 1_b` by the
identity on labellings (the circles of `W(b)a` and `W(a)b` correspond by reflection). Prove that `ω`
is an anti-automorphism of graded algebras.

*Needs:* §§1.2, 1.4, 2.3; Tau Ceti `TauCeti.InternalGrading`,
`TauCeti.Khovanov.instGradedAlgebraShiftOne`; KhovanovHomology §2.2; Foams §§0.8, 0.10, 1.3;
EquivariantKhovanovHomology Conventions 5 and §1.5.

**Checks.**

- The graded rank of `H²` is `2(1 + q⁻²)² + 2q⁻¹(1 + q⁻²) = 2 + 2q⁻¹ + 4q⁻² + 2q⁻³ + 2q⁻⁴`.
- With `deg X = 2` but the same shift `{c(a,b) − n}`, the summand `1_b H² 1_a` for `a ≠ b` would
  sit in degrees `−1` and `1`, and `H²` would be neither nonpositively nor nonnegatively graded:
  the sign of the shift is tied to the sign of `deg X`.
- The hypotheses on degrees in the second statement and in the graded-base statement are needed.
  `A = R[u, v]/(u², v²)` with `deg u = 2`, `deg v = −4` and trace `ε(uv) = 1`, zero on `1`, `u`,
  `v`, satisfies the standing hypotheses of this subsection, and `H¹(A) = A` has `u` in degree
  `2`. Over the graded parameter ring `ℤ[h, h⁻¹]` with `deg h = −2` and `t = 0`, the element
  `h⁻¹·1_a` of `Hⁿ(A_{h,0})` has degree `2`.

### 2.5 The symmetric form, projectives and homological dimension

Define `τ : Hⁿ → R` as the coefficient of the lowest-degree labellings: `τ` is `1` on the all-`X`
labelling of each `W(a)a`, which has degree `−2n`, and `0` on every other basis vector. Prove
(Khovanov, *A functor-valued invariant of tangles*, Proposition 32; Brundan–Stroppel I,
Theorem 6.3):

- `τ(xy) = τ(yx)`, and the pairing `(x, y) ↦ τ(xy)` is perfect over every `R`; on basis vectors it
  pairs a labelling of `W(b)a` with the labelling of `W(a)b` reversing every circle's label, and
  nothing else;
- so `Hⁿ` is a symmetric algebra, finite free over `R`.

The projectives `P_a = Hⁿ 1_a` and the right projectives `1_a Hⁿ` decompose `Hⁿ`. Over a field `k`
prove:

- **graded projectives** (Khovanov, *A functor-valued invariant of tangles*, Proposition 2 and its
  Lemma 1, applied to the reversed grading; the source takes the degree-zero part to be a finite
  product of copies of `ℤ`, and its argument is the same over `k`): for a nonpositively graded
  ring whose degree-zero part is a finite product of copies of `k`, every indecomposable graded
  projective module is `P_a{s}` for a unique `a` and `s`;
- `End(P_a) ≅ (1_a Hⁿ 1_a)ᵐᵒᵖ ≅ A^{⊗n}`, which is local, so `P_a` is indecomposable;
- **infinite global dimension** (Khovanov, *loc. cit.*, Proposition 33, for `Hⁿ` over `ℤ`;
  Brundan–Stroppel I, Remark 3.5): for `n > 0`, `TauCeti.globalDimension (Hⁿ) = ⊤`; route: a
  self-injective algebra of finite global dimension is semisimple, and `Hⁿ` is not, since its
  negative-degree part is a nonzero nilpotent two-sided ideal.

*Needs:* §§2.3–2.4; Tau Ceti `TauCeti.globalDimension`, `LinearMap.IsFrobeniusFunctional`; Mathlib
`IsSemisimpleRing`, `Module.Projective`.

**Checks.**

- For `n = 1`, `τ` is `ε` on `R[ε]`, and the pairing matrix in the basis `1, X` is `[[0,1],[1,0]]`.

### 2.6 The centre

Let `x_{a,i} ∈ 1_a Hⁿ 1_a` be the labelling of `W(a)a` with `X` on the circle through point `i` and
`1` elsewhere. Define `ζ : ℤ[X₀,…,X_{2n−1}] → Hⁿ` over `R = ℤ` by `X_i ↦ (−1)^{i+1} ∑_a x_{a,i}`
(Khovanov's sign `(−1)^i` for points numbered from `1`). Prove (Khovanov, *Crossingless matchings
and the cohomology of (n,n) Springer varieties*, Theorems 1, 3, 4 and Corollary 1):

- `ζ` lands in the centre `Subalgebra.center ℤ Hⁿ` and is surjective onto it;
- its kernel is generated by the `X_i²` and the elementary symmetric polynomials
  `MvPolynomial.esymm _ ℤ k`, `1 ≤ k ≤ 2n`;
- the centre is free of rank `binomial(2n, n)`, with basis the monomials `X_I` over the admissible
  subsets `I`, those with `|I ∩ {0,…,r−1}| ≤ r/2` for every `r`;
- the centre is graded, `ζ` sending polynomials of degree `d` to internal degree `−2d`;
- for `R` flat over `ℤ` (Mathlib `Module.Flat ℤ R`), `R ⊗ Z(Hⁿ_ℤ) → Z(Hⁿ_R)` is an isomorphism,
  since the centre is the kernel of a map of free modules.

Route: Khovanov's equalizer description. A central element is diagonal, `z = ∑_a z_a`, and is
central exactly when `z_a 1_a h 1_b = 1_a h 1_b z_b` in every `1_a Hⁿ 1_b`; this identifies the
centre with an equalizer of ring maps `∏_a A^{⊗n} → ∏_{a≠b} A^{⊗c(a,b)}`. The rank count uses the
filtration of the equalizer along a total order refining the flip order; independence of the
admissible monomials is Khovanov's Lemma 9. The Springer fibre and the space `S̃` of Khovanov's
paper are not formalized: the theorem is stated for the presentation.

*Needs:* §§1.2, 2.3–2.4; Mathlib `Subalgebra.center`, `MvPolynomial.esymm`, `Ideal.span`,
`Module.Flat`.

**Checks.**

- For `n = 1`: `Z(H¹) = H¹ = ℤ[ε]`, and `ℤ[X₀,X₁]/(X₀², X₁², X₀+X₁, X₀X₁)` is free on `1, X₁`,
  of rank `2 = binomial(2,1)`; under `ζ`, `X₁ ↦ X` and `X₀ ↦ −X`.
- For `n = 2` the rank is `6`. The two endpoints of every arc have opposite parity, so with the
  sign `(−1)^{i+1}` their contributions to `ζ(e₁)` cancel and `ζ(e₁) = 0`; without the sign,
  `ζ(e₁)` would be twice the sum over `a` and over the arcs of `a` of the labellings with one `X`,
  which is nonzero over `ℤ`.

## Layer 3: Brundan–Stroppel algebras, cellularity and quasi-heredity

### 3.1 The algebras `K_Λ` and `H_Λ`

For a block `Λ = Λ(m, p)` define the free `R`-module `K_Λ` with basis the oriented circle diagrams
`(αλβ)` with `α ⊂ λ ⊃ β`, `α, λ, β ∈ Λ` (Brundan–Stroppel I, (4.1)), graded by `−cw(α̲ λ β̄)`.
Let `Λ° = {λ ∈ Λ | def(λ) = def(Λ)}` be the set of weights of maximal defect, whose cup diagrams
have the maximal number `min m p` of cups; for `Λ(n,n)` these are the closed weights of §1.3.
Define `H_Λ` as the span of the `(αλβ)` with `α, β ∈ Λ°` (Brundan–Stroppel I, (6.7)–(6.8); for a
Khovanov block, its (3.1)).

Define the multiplication by the **closure construction** (Brundan–Stroppel I, §4, bounded case):
the closure `cl(λ)` adds `p` vertices labelled `∨` on the left and `m` labelled `∧` on the right,
giving an injection `cl : Λ → Δ°` into the closed weights of the Khovanov block
`Δ = Λ(m+p, m+p)`. Prove that `cl` extends to a degree-preserving bijection from the basis of `K_Λ`
onto a basis of `H_Δ / I_Λ`, where `I_Λ` is the span of the basis vectors `(aνb)` of `H_Δ` with
`ν ∉ cl(Λ)`, that `I_Λ` is a two-sided ideal (its weights form an upper set by Brundan–Stroppel I,
Lemma 4.1), and define the multiplication of `K_Λ` by transport. Here `H_Δ` is identified with the
arc algebra by the dictionary below.

**Dictionary.** For the Khovanov block `Λ(n,n)`, identify `Λ°(n,n)` with `Bⁿ` (§1.3). The map
sending `(αλβ) ∈ e_α H_Λ e_β` to the labelling of `W(β̲)α̲` with orientation `λ` in `1_β Hⁿ 1_α` is
an isomorphism of graded algebras `H_Λ ≅ (Hⁿ)ᵐᵒᵖ` (Brundan–Stroppel I, §3, Khovanov's definition
via TQFTs); composed with `ω` of §2.4 it is an isomorphism `H_Λ ≅ Hⁿ`.

Prove: `K_Λ` is a graded associative unital algebra with orthogonal idempotents
`e_λ = (λλλ)` summing to `1`, nonpositively graded with degree-zero part spanned by the `e_λ`;
`H_Λ = e K_Λ e` for `e = ∑_{λ ∈ Λ°} e_λ`; and `(aλb)* = (b* λ a*)` is a graded anti-automorphism
(Brundan–Stroppel I, (4.14) and (6.12)). Every construction is over an arbitrary `R`: the
structure constants are integers.

*Needs:* §§1.3–1.4, 2.3–2.4.

**Checks.**

- `K_{Λ(1,1)}` has rank `5`: the weight `∨∧` contributes `1²` basis vectors and `∧∨` contributes
  `2²`. Its multiplication table is Brundan–Stroppel I, Table 1. `H_{Λ(1,1)}` is `e_{∨∧} K e_{∨∧}`,
  of rank `2`, isomorphic to `R[ε]`.
- For `Λ(n,n)`, `rank K_Λ ≥ rank Hⁿ`, with equality only for `n = 0`.
- In `Λ(2,1)` no cup diagram is closed, since each has a ray, but `Λ° = {∨∨∧, ∨∧∨}` (one cup
  each), and `H_{Λ(2,1)}` contains `e_{∨∨∧} ≠ 0`: a span of the diagrams without rays would be
  `0`.

### 3.2 Generalized surgery and triangularity

Prove the generalized surgery procedure (Brundan–Stroppel I, Theorem 6.1): the product
`(aλb)(b* μ d)` is computed by stacking, stitching rays, and performing surgeries in any order with
the rules of §2.3 for circles and the line rules `1⊗y ↦ y`, `X⊗y ↦ 0`, `y ↦ X⊗y`, and
`y⊗y ↦ y⊗y` when one line has both rays `∧` and the other both rays `∨`, `0` otherwise
(Brundan–Stroppel I, (6.1)–(6.2)). Prove the triangularity theorem (Brundan–Stroppel I,
Theorems 3.1 and 4.4): `(aλb)(cμd) = 0` unless `b = c*`; if `b = c*` and `aμ` is oriented it is
`s_{aλb}(μ)(aμd) + (†)`, otherwise `(†)`, where `(†)` is a combination of `(aνd)` with `ν > μ`,
`s_{aλb}(μ) ∈ {0,1}` does not depend on `d`, and `s = 1` when `b = λ̄`. Deduce that the product is
a combination of `(aνd)` with `λ ≤ ν ≥ μ` (Corollaries 3.2 and 4.5).

*Needs:* §3.1.

**Checks.**

- In `K_{Λ(1,1)}`, the product of the two degree-`−1` basis vectors in the two orders gives the
  degree-`−2` basis vector `(∨∧ ∧∨ ∨∧)` of `e_{∨∧} K e_{∨∧}` in one order and `0` in the other,
  since `e_{∧∨} K e_{∧∨}` is spanned by `e_{∧∨}` (Brundan–Stroppel I, Table 1).

### 3.3 Cellular bases

Construct `TauCeti.CellularBasis` structures over every commutative `R`:

- on `K_Λ`, with cell poset `OrderDual Λ` (Conventions), index sets `M(λ) = {α ∈ Λ | α ⊂ λ}`,
  basis `C^λ_{α,β} = (αλβ)` and anti-involution `*` (Brundan–Stroppel I, Corollary 4.6);
- on `H_Λ`, with `M(λ) = {α ∈ Λ° | α ⊂ λ}` (Brundan–Stroppel I, Corollary 3.3 and Theorem 6.2).

The cellular axiom is the triangularity of §3.2: Tau Ceti's `TauCeti.CellularBasis.lowerSpan` for
`OrderDual` is the span of the cells strictly above in the Bruhat order. Prove the graded refinement
(Brundan–Stroppel I, Remark 3.4): `C^λ_{α,β}` has degree `−cw(α̲λ) − cw(λβ̄)`. Compute the Gram
matrices `TauCeti.CellularBasis.gramMatrix`: over every `R`, the Gram matrix of the cell `λ` of
`K_Λ` is the matrix unit at `(λ, λ)`. Its entry at `(t, u)` is the coefficient of `(αλβ)` in
`(αλt)(uλβ)`. By §3.2 the product vanishes for `t ≠ u`, and the coefficient is `s_{αλλ̄}(λ) = 1`
for `t = u = λ`. For `t = u ≠ λ` it vanishes by degree: the product has degree
`deg(αλβ) − 2cw(t̲λ)`, and `cw(t̲λ) > 0`, since otherwise `(tλλ)` would be a basis vector of degree
zero in `e_t K_Λ e_λ` with `t ≠ λ` (§3.1).

*Needs:* §3.2; Tau Ceti `TauCeti.CellularBasis`, `TauCeti.CellularBasis.lowerSpan`,
`TauCeti.CellularBasis.gramMatrix`; TemperleyLieb §5.1 (cell modules, forms and the classification
of simples over a field).

**Checks.**

- `∑_{λ ∈ Λ(n,n)} |{α ∈ Λ° | α ⊂ λ}|²` equals the rank of `Hⁿ`: `2` for `n = 1`, `12` for `n = 2`.
- With the Bruhat order itself as the cell poset the axiom fails in `K_{Λ(1,1)}`: the cell of
  `∨∧` is `{e_{∨∧}}`, nothing lies below it, and `e_{∨∧} · (∨∧ ∧∨ ∧∨) = (∨∧ ∧∨ ∧∨)` lies in the
  cell of `∧∨`.
- In `K_{Λ(1,1)}` the cell `∧∨` has `M(∧∨) = {∨∧, ∧∨}` and, in that order, Gram matrix
  `diag(0, 1)`: the product `(∧∨ ∧∨ ∨∧)(∨∧ ∧∨ ∧∨)` would lie in degree `−2` of `e_{∧∨} K e_{∧∨}`,
  which is spanned by `e_{∧∨}`, so it is `0`. Reading every entry as the coefficient `s = 1` of
  §3.2 would give the all-ones matrix.

### 3.4 Cell modules, `q`-decomposition numbers and the Cartan matrix

Over a field `k`, define the graded cell modules `V(μ)` with basis `(cμ|` for oriented cup diagrams
`cμ`, in degree `−cw(cμ)` (Brundan–Stroppel I, (5.10)–(5.11)), the simple modules `L(λ) = k` in
degree `0`, and the
projectives `P(λ) = K_Λ e_λ`. Identify `V(μ)` with the cell module of §3.3 (TemperleyLieb §5.1).
Prove:

- `P(λ)` has a filtration with sections `V(μ){−cw(λ̲μ)}` over the `μ ⊃ λ`, ordered compatibly with
  the Bruhat order, `V(λ)` on top (Brundan–Stroppel I, Theorem 5.1);
- the radical filtration of `V(μ)` by degree has sections `⊕_{λ ⊂ μ, cw(λ̲μ) = j} L(λ){−j}`
  (Brundan–Stroppel I, Theorem 5.2);
- with `d_{λμ}(q) = q^{−cw(λ̲μ)}` if `λ ⊂ μ` and `0` otherwise, and the graded Cartan matrix
  `c_{λμ}(q) = ∑_j q^j dim (e_λ K_Λ e_μ)_j`, the factorization `C_Λ(q) = D_Λ(q) D_Λ(q)ᵀ`
  (Brundan–Stroppel I, (5.9), (5.12) and (5.17), with `q` replaced by `q⁻¹`); `D_Λ(q)` is
  unitriangular for any linear order refining the Bruhat order.

State the Grothendieck-group form with the graded Cartan maps of Tau Ceti's
`GradedModuleCat` (GrothendieckEulerForms §4.5).

*Needs:* §3.3; Tau Ceti `TauCeti.GradedModuleCat`; GrothendieckEulerForms §4.5 (the graded
Cartan map).

**Checks.**

- For `Λ(1,1)` with rows and columns `(∨∧, ∧∨)`: `D = [[1, q⁻¹], [0, 1]]` and
  `C = [[1 + q⁻², q⁻¹], [q⁻¹, 1]]`; `dim e_{∨∧} K e_{∨∧} = 2`, in degrees `0` and `−2`.
- For `Λ(2,2)` the matrix `D` is Brundan–Stroppel I, (5.16), with `q` replaced by `q⁻¹`.

### 3.5 Quasi-heredity

Over a field `k`, prove that `K_Λ` is quasi-hereditary for the Bruhat order, with standard modules
`V(λ)`, in the sense of the StratifiedAlgebras roadmap's `IsQuasihereditary` (Brundan–Stroppel I,
Theorem 5.3 and Corollary 5.4): the labelled covers are `P(λ) → L(λ)`, each standard is `V(λ)`, its
endomorphism ring is `k`, and the kernel of `P(λ) → V(λ)` is filtered by `V(μ){j}` with `μ > λ`
(§3.4). Deduce from that roadmap's `globalDimension_le_of_isQuasihereditary` that
`TauCeti.globalDimension K_Λ ≤ 2|Λ| − 2`, and BGG reciprocity `(P(λ) : V(μ)) = [V(μ) : L(λ)]` in
the graded form `d_{λμ}(q)`. Contrast: §2.5 gives infinite global dimension for `Hⁿ ≅ H_{Λ(n,n)}`,
`n > 0`.

*Needs:* §3.4; StratifiedAlgebras Layer 2 (`IsQuasihereditary` and the global dimension bound);
Tau Ceti `TauCeti.globalDimension`.

**Checks.**

- `K_{Λ(1,1)}` has global dimension `2 = 2·2 − 2`: `P(∨∧)` has composition factors `L(∨∧)`,
  `L(∧∨){−1}`, `L(∨∧){−2}` and `P(∧∨) = V(∧∨)` has `L(∧∨)`, `L(∨∧){−1}`; so `L(∨∧)` has the
  resolution `0 → P(∧∨){−1} → P(∨∧) → L(∨∧) → 0` and `L(∧∨)` has
  `0 → P(∧∨){−2} → P(∨∧){−1} → P(∧∨) → L(∧∨) → 0`, of length `2`.

## Layer 4: geometric bimodules, the double centralizer property and Koszulity

### 4.1 Geometric bimodules

For blocks `Λ`, `Γ` and a crossingless `ΛΓ`-matching `t` (Brundan–Stroppel II, §2), define the
graded `(K_Λ, K_Γ)`-bimodule `K^t_{ΛΓ}` with basis the oriented circle diagrams `a(λ t γ)b`, and its
multiplication by the generalized surgery procedure applied through the middle (Brundan–Stroppel II,
§3: the multiplication (3.12), associative by (3.4), and Theorems 3.1, 3.3 and 3.5). Prove:

- `K^t_{ΛΓ}` is projective as a left `K_Λ`-module and as a right `K_Γ`-module (Corollary 4.3);
- the **projective functor** `G^t_{ΛΓ} = K^t_{ΛΓ}{caps(t)} ⊗_{K_Γ} −`, with `caps(t)` the number of
  caps of `t` (Brundan–Stroppel II, (4.1)), is exact and sends projectives to projectives
  (Corollary 4.4), with the explicit images `G^t_{ΛΓ} P(γ)` of Theorem 4.2 and the graded
  adjunction of Theorem 4.7 and Corollaries 4.8–4.9;
- composition: `K^u_{ΩΛ} ⊗_{K_Λ} K^t_{ΛΓ} ≅ K^v_{ΩΓ} ⊗ V^{⊗r}{caps(v) − caps(u) − caps(t)}` as
  graded bimodules, where `v` is the reduction of the `ΩΛΓ`-matching formed by `t` on top of `u`
  (its internal circles and its middle number line removed), `r` is the number of internal circles,
  and `V = A{1}` (Brundan–Stroppel II, Theorems 3.5(iii) and 3.6); hence `G^u_{ΩΛ} ∘ G^t_{ΛΓ}` is
  a direct sum of `2^r` shifted copies of `G^v_{ΩΓ}`, with graded multiplicity `(q + q⁻¹)^r`.

For `(K_Λ, K_Γ)`-bimodules use the graded modules over the enveloping grading,
`TauCeti.GradedModuleCat (Ξ.tensorProduct Ξ'.opposite).piece` for the gradings `Ξ` of `K_Λ` and `Ξ'`
of `K_Γ` (Conventions), and their balanced tensor `TauCeti.GradedModuleCat.bimoduleTensor`; for
`Λ = Γ` this is `TauCeti.GradedBimoduleCat`.

*Needs:* §§3.1–3.4; Tau Ceti `TauCeti.GradedModuleCat`, `TauCeti.InternalGrading.tensorProduct`,
`TauCeti.InternalGrading.opposite`, `TauCeti.GradedModuleCat.bimoduleTensor`.

### 4.2 Truncation and the double centralizer property

Over a field, prove (Brundan–Stroppel II, Theorem 6.2 and Corollaries 6.3–6.4):

- the truncation functor `M ↦ eM` from graded `K_Λ`-modules to graded `H_Λ`-modules,
  `e = ∑_{λ ∈ Λ°} e_λ`, is fully faithful on projectives;
- hence `K_Λ ≅ ⊕_{λ,μ} Hom_{H_Λ}(eP(λ), eP(μ))` as graded algebras: `K_Λ` is the endomorphism
  algebra of the Young modules `eP(λ)`, and `H_Λ = eK_Λe` with `K_Λ` a quasi-hereditary cover of it;
- the route: every `P(λ)` has a copresentation `0 → P(λ) → Q₀ → Q₁` by prinjective modules
  `P(μ)`, `μ ∈ Λ°`, built with projective functors from the maximal weight of a smaller block.

*Needs:* §§3.5, 4.1.

### 4.3 Koszulity

Koszulity is the notion of DGAInfinity §11.2, stated in the vocabulary of GrothendieckEulerForms
§3.7: the degree-zero part is semisimple and the degree-zero quotient has a linear graded
projective resolution (`TauCeti.GradedProjectiveResolution.IsLinear`). DGAInfinity §11.2 also
supplies that a Koszul algebra is quadratic and that its quadratic dual is Koszul and is its Yoneda
`Ext` algebra. That notion is for nonnegatively graded
algebras, so throughout this subsection `K_Λ` and its modules carry the **reversed grading**
`rev(M)_j = M_{−j}` (Foams §1.4), which is Brundan–Stroppel's; in it `D_Λ` becomes `D_Λ(q⁻¹)`,
written `D^rev_Λ(q)`, and similarly `C^rev_Λ(q) = C_Λ(q⁻¹)`. Over a field, for a finite block `Λ`,
prove (Brundan–Stroppel II, Theorems 5.3 and 5.6, Corollaries 5.4, 5.5, 5.7 and 5.9):

- each standard module `V(λ)` has a linear projective resolution, built with projective functors;
  the multiplicity of `P(μ){i}` in its `i`-th term is the coefficient `p^{(i)}_{λμ}` of the
  Kazhdan–Lusztig polynomial `p_{λμ}(q)`;
- `P_Λ(−q)` is the inverse of `D^rev_Λ(q)`, and
  `p_{λμ}(q) = ∑_i q^i dim Ext^i(V(λ), L(μ))`;
- `rev(K_Λ)` is Koszul, hence quadratic (DGAInfinity §11.2), and its Koszul dual has graded
  Cartan matrix
  `C^rev_Λ(−q)⁻¹ = P_Λ(q)ᵀ P_Λ(q)`.

Route: a quasi-hereditary algebra whose left and right standard modules have linear projective
resolutions is Koszul (Ágoston–Dlab–Lukács, Theorem 1, as applied in Brundan–Stroppel II, proof of
Theorem 5.6), with the right standard modules obtained
through `*`.

*Needs:* §§3.5, 4.1; Foams §1.4 (degree reversal); GrothendieckEulerForms §3.7
(`TauCeti.GradedProjectiveResolution`, `TauCeti.GradedProjectiveResolution.IsLinear`); DGAInfinity
§11.2 (Koszulity, quadraticity and the Koszul dual); StratifiedAlgebras.

**Checks.**

- For `Λ(1,1)`: `P_Λ(q) = [[1, q], [0, 1]]` read as polynomials, `(D^rev)⁻¹ = [[1, −q], [0, 1]]`,
  and the resolutions in the Check of §3.5 are linear for the reversed grading: their `i`-th terms
  are generated in degree `−i`, that is in degree `i` after reversal.

## Layer 5: tangle bimodules and Khovanov's tangle invariant

### 5.1 Flat tangles and their bimodules

A **flat `(m,n)`-tangle** is a crossingless diagram in a strip with `2n` endpoints on the bottom
and `2m` on the top, possibly with closed circles: an object of the formal local cobordism category
of KhovanovHomology §2.5 for the boundary consisting of the `2n` bottom and `2m` top ports, the
base point at the bottom left. For such `t`, define the graded `(H^m, Hⁿ)`-bimodule
`F(t) = ⨁_{b ∈ Bⁿ, c ∈ B^m} F(W(c) t b){−n}`, with `F` of a closed diagram the tensor product of
one copy of `V = A{1}` for each circle (Conventions), and the actions by the surgery maps of §2.3
(Khovanov, *A functor-valued invariant of tangles*, §2.7, with the grading of the Conventions).
Prove (*loc. cit.*):

- `F(id_{2n}) ≅ Hⁿ` as bimodules, `F(a) ≅ P_a{n}` for `a ∈ Bⁿ` viewed as an `(n,0)`-tangle, and
  adding a circle to `t` gives `F(t ⊔ O) ≅ F(t){1} ⊕ F(t){−1}` (§2.7);
- `F(t)` is projective and finitely generated as a left `H^m`-module and as a right `Hⁿ`-module
  (Lemma 2 and Proposition 3);
- an isotopy of flat tangles induces an isomorphism of bimodules, determined by the induced
  bijection of circles (Proposition 4);
- if `R` has no idempotents other than `0` and `1` (for example `ℤ` or a field), then for `t`
  without closed circles and with `m + n > 0`, `F(t)` is indecomposable (Proposition 8, stated over
  `ℤ` and applied over a field in the proof of Proposition 22).

*Needs:* §§2.3–2.4; KhovanovHomology §§1.8, 2.5; Tau Ceti `TauCeti.GradedModuleCat` with the
enveloping grading of §4.1.

**Checks.**

- Over `R = ℤ × ℤ`, `F(id₂) ≅ H¹ = R[ε] = ℤ[ε] × ℤ[ε]` is the direct sum of the sub-bimodules cut
  out by the central idempotents `(1, 0)` and `(0, 1)` of `R`, so the hypothesis on idempotents is
  needed.

### 5.2 Composition is tensor product

For a flat `(k,m)`-tangle `s` and a flat `(m,n)`-tangle `t`, construct the canonical isomorphism of
graded `(H^k, Hⁿ)`-bimodules `F(s) ⊗_{H^m} F(t) ≅ F(st)` (Khovanov, *A functor-valued invariant of
tangles*, Theorem 1), using `TauCeti.GradedModuleCat.bimoduleTensor`. Prove its associativity and
unit coherence with the isomorphisms `F(id) ≅ H`.

*Needs:* §5.1; Tau Ceti `TauCeti.GradedModuleCat.bimoduleTensor`.

**Checks.**

- For `a ∈ Bⁿ` as an `(n,0)`-tangle and `W(b)` as a `(0,n)`-tangle,
  `F(W(b)) ⊗_{Hⁿ} F(a) ≅ F(W(b)a) = V^{⊗c(a,b)}`, which is `1_b Hⁿ 1_a{n}`.

### 5.3 Surfaces act by bimodule maps

Construct the functor `𝓕` from KhovanovHomology's formal surface category modulo `S`, `T` and
`4Tu` (§2.7), for the boundary of §5.1, to graded `(H^m, Hⁿ)`-bimodules and homogeneous bimodule
maps: on a surface presentation `Σ : t → t'`, the component `F(W(c) t b) → F(W(c) t' b)` is the
closed evaluation of KhovanovHomology §3.7 of `W(c) Σ b` glued with the identity surfaces of `b` and
`W(c)`; the arc grading is the grading of KhovanovHomology, so no regrading is needed. Prove that it
is a bimodule map of degree `χ(Σ) − m − n`, the degree of KhovanovHomology §2.7 (so that identity
surfaces have degree `0`), that it kills `S`, `T` and `4Tu`, that it is compatible with
composition and with the planar insertion that stacks tangles, and that it is the 2-functor of
Khovanov's Proposition 9 on the Euler–Temperley–Lieb 2-category `ETL` (*loc. cit.*, §2.3). Extend
to the additive envelopes (KhovanovHomology §2.8, `CategoryTheory.Mat_.lift`) and to bounded
cochain complexes.

*Needs:* §§5.1–5.2; KhovanovHomology §§2.5–2.8, 3.7; Mathlib `CategoryTheory.Mat_.lift`.

**Checks.**

- The saddle between the two flat `(2,0)`-tangles `a`, `b ∈ B²` is a disc, of degree
  `1 − 2 − 0 = −1`, and is sent to a bimodule map `P_a{2} → P_b{2}` of degree `−1`: right
  multiplication by the degree-`−1` generator of `1_a H² 1_b`.

### 5.4 Tangle complexes and invariance

For an oriented tangle diagram `T` with `2n` bottom and `2m` top endpoints, an open diagram of
KhovanovHomology §3.6, define `𝓕(T)` as the image under §5.3 of its formal complex: a bounded
cochain complex of graded `(H^m, Hⁿ)`-bimodules, projective on each side. Prove:

- **invariance** (Khovanov, *A functor-valued invariant of tangles*, Theorem 2): if `T` and `T'`
  are related by a planar insertion (KhovanovHomology §3.6) of one of the local moves of
  KhovanovHomology §4.1 into the same exterior, then `𝓕(T)` and `𝓕(T')` are chain homotopy
  equivalent (Mathlib `HomotopyEquiv`) as complexes of graded bimodules, through degree-zero maps;
  the homotopy equivalence is the image under §5.3 of the formal one;
- **composition**: `𝓕(T₁ T₂) ≅ Tot(𝓕(T₁) ⊗_{H^m} 𝓕(T₂))` with the totalization signs of
  KhovanovHomology §3.6;
- **closure**: for a link diagram `L` viewed as a `(0,0)`-tangle, `𝓕(L)` is the complex of
  `TauCeti.OrientedPDCode.khovanovComplex`, with the same quantum grading, through the comparison
  of KhovanovHomology §3.7;
- for a tangle `T` from `2n` to `0` points and `a ∈ Bⁿ`, `𝓕(T) ⊗_{Hⁿ} P_a` computes the Khovanov
  complex of the closure of `T` by `a`, up to the shift.

*Needs:* §§5.2–5.3; KhovanovHomology §§3.6, 4.1, 4.4; Mathlib `HomotopyEquiv`,
`HomologicalComplex₂.total`.

### 5.5 Grothendieck groups and the Kauffman bracket

Over a field, prove that the classes `[P_a]`, `a ∈ Bⁿ`, form a `ℤ[q, q⁻¹]`-basis of the graded
Grothendieck group of finitely generated graded projective `Hⁿ`-modules, and that `[F(t)]` for
flat `t` acts by the corresponding Temperley–Lieb diagram at loop value `q + q⁻¹`, so that `[𝓕(T)]`
is the Kauffman bracket of `T` (Khovanov, *A functor-valued invariant of tangles*, Propositions
20–24, stated there over `ℤ`, by arguments that apply over a field). Use TemperleyLieb Layer 3
for the linear Temperley–Lieb category and Tau Ceti's graded Cartan maps for the Grothendieck
groups.

*Needs:* §§2.5, 5.4; TemperleyLieb Layer 3; GrothendieckEulerForms §§2.6, 4.5 (graded Grothendieck groups and Cartan maps).

## Layer 6: bigraded Hochschild homology of internally graded algebras

### 6.1 Internal gradings on Hochschild complexes

Let `A` be a `k`-algebra with an internal grading `Γ : TauCeti.InternalGrading k A` making it a
graded algebra, and `M` a graded `A`-bimodule (an object of `TauCeti.GradedBimoduleCat k Γ`). Grade
the chains `C_n(A,M) = M ⊗ A^{⊗n}` of HochschildHomologyAndHKR §1.1 by total internal degree
(`TauCeti.InternalGrading.tensorProduct`, iterated), and prove that the Hochschild boundary is
homogeneous of degree `0`. Define `HH_{n,q}(A,M)` as the degree-`q` piece of the homology and prove
`HH_n(A,M) ≅ ⨁_q HH_{n,q}(A,M)`. Do the same for the normalized chains of HochschildHomologyAndHKR
§2.1 and Tau Ceti's `TauCeti.normalizedHochschildChains.chainComplex`, and prove the normalization
theorem preserves the internal grading.

For cochains, define the graded cochains of internal degree `j` (Conventions) and
`HH^{n,j}(A,M)`; prove the coboundary of HochschildHomologyAndHKR §1.2
(`TauCeti.hochschildBimoduleCoboundary`) preserves internal degree, and that the natural map
`⨁_j HH^{n,j}(A,M) → HH^n(A,M)` is an isomorphism when `A` is finite free over `k` and `A` and `M`
are supported in finitely many degrees. The cup product of HochschildHomologyAndHKR Layer 5 adds
internal degrees.

*Needs:* HochschildHomologyAndHKR §§1.1–1.2, 2.1–2.2, Layer 5; Tau Ceti
`TauCeti.InternalGrading`, `TauCeti.InternalGrading.tensorProduct`, `TauCeti.GradedBimoduleCat`,
`TauCeti.normalizedHochschildChains.chainComplex`, `TauCeti.hochschildBimoduleCoboundary`.

**Checks.**

- For `A = M = k` in degree `0`, `HH_{0,0} = k` and every other `HH_{n,q}` vanishes.
- The class of `1 ⊗ X` in `HH_1(k[X])` has bidegree `(1, −2)` when `deg X = −2`.

### 6.2 Normalized chains relative to a separable degree-zero part

Let `A` be nonpositively graded, finite free over `k`, with `A₀ = ⨁_{i ∈ I} k e_i` for a finite
family of orthogonal idempotents summing to `1`, and `Ā = A_{<0}`. Define the **relative normalized
complex** `C̄_n = A ⊗_{A₀ᵉ} Ā^{⊗_{A₀} n}`, with the Hochschild boundary, concretely the span of the
cyclic words `a₀ ⊗ a₁ ⊗ ⋯ ⊗ aₙ` with `a₀ ∈ e_{i₀} A e_{i₁}`, `a_r ∈ e_{i_r} Ā e_{i_{r+1}}` and
`i_{n+1} = i₀`. Prove that the quotient map from normalized chains to `C̄` is a quasi-isomorphism
preserving internal degree (Loday, *Cyclic homology*, the normalized and relative Hochschild
complexes). Route: `A₀` is separable over `k`
with separability idempotent `∑ e_i ⊗ e_i`, which gives a contracting homotopy of the kernel.

Prove the **weight bound**: if `Ā` is concentrated in degrees `≤ −d < 0`, then `C̄_n` vanishes in
internal degrees `> −nd`. Consequently `HH_{n,q}(A) = 0` for `n > −q/d`, `HH_{•,0}(A) = k^I` in
Hochschild degree `0`, and the internal-degree-`q` part of `HH_•(A)` is the homology of a finite
complex of length at most `−q/d`.

*Needs:* §6.1.

**Checks.**

- For `A = k[X]/(X²)`, `I` is a single point and `C̄_n` is free on `1 ⊗ X^{⊗n}` and `X ⊗ X^{⊗n}`,
  of internal degrees `−2n` and `−2n − 2`.

### 6.3 The dual numbers

Let `A = k[X]/(X²)` (`DualNumber k`) with `deg X = −2`, `k` any commutative ring, and write `k[2]`
for `{c ∈ k | 2c = 0}`. Prove:

- **homology**: `HH_{0,0} = k` (class of `1`) and `HH_{0,−2} = k` (class of `X`); for odd `n`,
  `HH_{n,−2n} = k` (class of `1 ⊗ X^{⊗n}`) and `HH_{n,−2n−2} = k/2k` (class of `X ⊗ X^{⊗n}`); for
  even `n ≥ 2`, `HH_{n,−2n} = k[2]` and `HH_{n,−2n−2} = k`; all other `HH_{n,q}` vanish. Route: on
  `C̄`, `b(1 ⊗ X^{⊗n}) = (1 + (−1)ⁿ) X ⊗ X^{⊗(n−1)}` and `b(X ⊗ X^{⊗n}) = 0`.
- **cohomology** with coefficients in `A`: `HH^0 = A`, in internal degrees `0` and `−2`; for odd
  `n`, `HH^{n,2n} = k[2]` (the cochain `X^{⊗n} ↦ 1`) and `HH^{n,2n−2} = k` (the cochain
  `X^{⊗n} ↦ X`); for even `n ≥ 2`, `HH^{n,2n} = k` and `HH^{n,2n−2} = k/2k`. In particular
  `HH^{1,0} = k`, spanned by the Euler derivation `X ↦ X`. Route: on normalized cochains,
  `δf_1 = (1 + (−1)^{n+1}) f_X` for the cochains `f_1, f_X` with values `1`, `X`.
- **diagonal grading**: over a field of characteristic other than `2`, the classes lie at
  `(δ, q) = (q + n, q)` equal to `(0,0), (−2,−2)` and, for `n ≥ 1`, `(−n, −2n)` for odd `n` and
  `(−n − 2, −2n − 2)` for even `n`: the list
  `(0,0), (−1,−2), (−2,−2), (−3,−6), (−4,−6), (−5,−10), (−6,−10), …`.
- In characteristic `2`, `HH_{n,−2n} = HH_{n,−2n−2} = k` for every `n ≥ 0`.

Compare with the native complex: `TauCeti.normalizedHochschildChains.chainComplex k k[ε]` has
homology of rank `2` in degree `0` and `1` in every positive degree over a field of characteristic
other than `2`.

*Needs:* §§6.1–6.2; Mathlib `DualNumber`.

**Checks.**

- Over `ℤ`: `HH_1 = ℤ ⊕ ℤ/2`, in internal degrees `−2` and `−4`; `HH_2 = ℤ`, in internal degree
  `−6`; `b(1 ⊗ X ⊗ X) = 2 X ⊗ X`, which is the `ℤ/2` in `HH_1`.
- Khovanov's convention `deg X = 2` would place the class of `1 ⊗ X` at internal degree `2` and
  negate every bidegree `(δ, q)` above.

### 6.4 Arc algebras in low internal degree

Apply §6.2 to `Hⁿ` (`I = Bⁿ`, `d = 1`) over any commutative `R`. Prove:

- `HH_{•,0}(Hⁿ) = R^{catalan n}`, in Hochschild degree `0`;
- `HH_{•,q}(Hⁿ) = 0` for every odd `q`: by §2.4 the homogeneous elements of `1_b Hⁿ 1_a` have
  parity `p(a) + p(b)`, so every cyclic word of `C̄` has even internal degree;
- in internal degree `−2`, `C̄` is the three-term complex of free modules
  `C̄₂ → C̄₁ → C̄₀` of ranks `2f`, `n·catalan n + 2f` and `n·catalan n`, where `f` is the number of
  unordered flip pairs (§1.2); its Euler characteristic is zero. The bases are: `e_a ⊗ x_{ab} ⊗ x_{ba}`
  for ordered flip pairs, then `e_a ⊗ X^a_i` and `x_{ab} ⊗ x_{ba}`, then `X^a_i`, with `x_{ab}`
  the degree-`−1` generator of `1_a Hⁿ 1_b` and `X^a_i` the labelling of `W(a)a` with one `X`. The
  differentials are given by `x_{ab} x_{ba} = X^a_i + X^a_j`, where `i`, `j` are the two arcs of `a`
  changed by the flip.
- for `n = 2`: `HH_{0,−2}(H²) ≅ R³`, `HH_{1,−2}(H²) ≅ R³` and `HH_{2,−2}(H²) = 0`, over every `R`.

The interpretation of `HH_•(Hⁿ)` through Khovanov homology of links in `S² × S¹` is not a target
here; it is AnnularKhovanovHomology Layer 7.

*Needs:* §§1.2, 2.3–2.4, 6.1–6.2.

**Checks.**

- `H¹ = R[ε]` gives `HH_{0,−2} = HH_{1,−2} = R`, as in §6.3.
- For `n = 2`, `f = 1`, and the ranks are `2, 6, 4`. In `C̄₁`, the cycle
  `x_{ab} ⊗ x_{ba} + x_{ba} ⊗ x_{ab}` is homologous to `e_a ⊗ (X^a_1 + X^a_2)`, since
  `b(e_a ⊗ x_{ab} ⊗ x_{ba}) = x_{ab} ⊗ x_{ba} + x_{ba} ⊗ x_{ab} − e_a ⊗ (X^a_1 + X^a_2)`.

### 6.5 Finite global dimension, the weight-vanishing theorem and corners

**Weight vanishing.** Let `k` be a field and `A` a finite-dimensional nonpositively graded
`k`-algebra whose degree-zero part `A₀` is separable over `k`, with
`TauCeti.globalDimension A < ⊤`. Prove that the inclusion `A₀ → A` induces an isomorphism
`HH_•(A₀) → HH_•(A)` of bigraded vector spaces (§6.1). Consequently `HH_{n,q}(A) = 0` for
`(n, q) ≠ (0, 0)`, and `HH_{0,0}(A) = HH_0(A₀) = A₀/[A₀, A₀]`. In the setting of §6.2,
`A₀ = ⨁_{i ∈ I} k e_i`, this reads `HH_{•,•}(A) = k^I` in bidegree `(0, 0)`, and the relative
normalized complex `C̄` is acyclic in every internal degree `q < 0`. The ungraded form over an
algebraically closed field, on Tau Ceti's `TauCeti.normalizedHochschildChains.chainComplex`, is
`subsingleton_homology_normalizedHochschildChains_of_globalDimension_lt_top`.

Source: Keller, *Invariance and localization for cyclic homology of DG algebras*, §2.5,
Proposition. For a finite-dimensional algebra `A` of finite global dimension with
`A/r ≅ k × ⋯ × k`, `r` the Jacobson radical, and a subalgebra `E` with `A = E ⊕ r`, the inclusion
`E → A` is an isomorphism of mixed complexes in the mixed derived category, hence on Hochschild and
cyclic homology. In characteristic `0` the vanishing is also Igusa, *Notes on the no loops
conjecture*, Corollary 5.7 (as cited in Keller, §2.5), from Goodwillie's theorem. Route:

- **reduction to Keller's hypotheses**: `A_{<0}` is a nilpotent ideal with semisimple quotient
  `A₀`, so it is the radical and `E = A₀` is a complement. Extend scalars to an algebraic closure
  `k̄`: the Hochschild complex and its internal grading commute with field extension, `A₀ ⊗ k̄` is
  semisimple because `A₀` is separable, and the global dimension stays finite (it is the projective
  dimension of `A/r`, computed by a minimal projective resolution, which extends). Then replace
  `A ⊗ k̄` by its basic algebra `fAf`, for a full idempotent `f` of degree `0` taking one primitive
  idempotent of `A₀ ⊗ k̄` from each isotypic block: Hochschild homology is Morita invariant
  (DGAInfinity Layers 6 and 8, compared with the ungraded complexes by HochschildHomologyAndHKR
  §6.3; Loday, *Cyclic homology*, Morita invariance), and the Morita equivalence given by the
  degree-zero idempotent `f` preserves
  the internal degree;
- **Keller's argument**: let `X = ⨁ S_i` be the sum of the simple modules and `Y = ⨁ P_i^*` the sum
  of the duals of their projective covers. Finite global dimension makes `X` perfect,
  `X ⊗^L_A Y ≅ E`, and in `K₀` of perfect `A`-bimodules, which is `Hom(K₀(A), K₀(A))` because
  `A^{op} ⊗ A` again has finite global dimension, the classes of `A` and `Y ⊗_E X` agree, both
  acting as the identity. A bimodule that is perfect over the right-hand algebra induces a map
  on Hochschild homology depending only on its class and additive on triangles
  (RefinedTraceMethods §1.6, Keller's `rep(A, B)`), so `HH_•(A) → HH_•(E) → HH_•(A)` is the
  identity;
- **bigrading**: the isomorphism is induced by a homomorphism of graded algebras, hence is
  homogeneous of internal degree `0`, and `HH_•(A₀)` is `A₀/[A₀, A₀]` in bidegree `(0, 0)`
  because `A₀` is separable.

Over a commutative ring: if `A` is finite free over `ℤ`, nonpositively graded with
`A₀ = ⨁_{i ∈ I} ℤ e_i`, and `A ⊗ 𝔽_p` and `A ⊗ ℚ` have finite global dimension for every prime
`p`, then `C̄(A)` is a bounded complex of finite free `ℤ`-modules in each internal degree, acyclic
after every base change to a prime field, hence contractible in each internal degree `q < 0`, and
`HH_{n,q}(A ⊗ R) = 0` for `(n, q) ≠ (0, 0)` over every commutative ring `R`.

**Brundan–Stroppel algebras.** For a finite block `Λ` and a field `k`, `K_Λ` is finite-dimensional,
nonpositively graded, with `(K_Λ)₀ = ⨁_{λ ∈ Λ} k e_λ` (§3.1) and finite global dimension (§3.5,
from quasi-heredity). Hence, over every field, and by the integral form above over every
commutative ring `R` (the structure constants of §3.1 are integers, and §3.5 applies over every
prime field):
`HH_{•,•}(K_Λ) = R^Λ`, in bidegree `(0, 0)`, spanned by the classes of the `e_λ`; and `C̄(K_Λ)` is
acyclic in every internal degree `q < 0`.

**Corners.** Let `A` be as in §6.2, with `Ā` in degrees `≤ −1`, and let `B = eAe` for
`e = ∑_{i ∈ J} e_i`, `J ⊆ I`; then `B₀ = ⨁_{i ∈ J} k e_i` and `B̄ = eĀe`. Prove:

- `C̄(B)` is the subcomplex of `C̄(A)` spanned by the cyclic words all of whose indices
  `i₀, …, iₙ` lie in `J`, and it is a direct summand of `C̄(A)` in each degree as a module (not as a
  complex);
- **diagonal vanishing**: by the weight bound of §6.2 (`d = 1`), `C̄_{n+1}(A)` and `C̄_{n+1}(B)`
  vanish in internal degree `−n`. Hence `HH_{n,−n}(B)` is the module of cycles of `C̄_n(B)` of
  internal degree `−n`, which embeds in the corresponding module of cycles of `C̄(A)`, which is
  `HH_{n,−n}(A)`. So if `HH_{n,−n}(A) = 0` for some `n ≥ 1`, then the boundary
  `C̄_n(B) → C̄_{n−1}(B)` is injective in internal degree `−n`: every cycle of `C̄_n(B)` of internal
  degree `−n` is zero, and `HH_{n,−n}(B) = 0`.

Apply this to `H_Λ = e K_Λ e` (§3.1) and, through the dictionary of §3.1 and the isomorphism `ω` of
§2.4, to Khovanov's `Hⁿ ≅ H_{Λ(n,n)}`: over every commutative ring `R` and for every `n ≥ 1`, the
boundary of `C̄_m(Hⁿ)` is injective in internal degree `−m` for every `m ≥ 1`, and
`HH_{m,−m}(Hⁿ) = 0`. The corner `Hⁿ` itself does not satisfy the weight-vanishing hypothesis
(§2.5: infinite global dimension for `n ≥ 1`), and nothing follows from `K_Λ` about `HH_{m,q}(H_Λ)`
for `q < −m`: the map `HH_•(H_Λ) → HH_•(K_Λ)` kills all of it, and it is nonzero in general. The
computations of §§6.3–6.4 are consistent with this and show that it is so:

- for `H¹ = R[ε]`, the classes of §6.3 lie at `q = −2m` and `q = −2m − 2`, never on the diagonal
  `q = −m` for `m ≥ 1`, while `HH_{0,−2}(H¹) = HH_{1,−2}(H¹) = R`;
- for `Hⁿ`, odd internal degrees vanish (§6.4), which covers `HH_{1,−1}`, and for `n = 2`,
  `HH_{2,−2}(H²) = 0` is the diagonal vanishing, while `HH_{0,−2}(H²) ≅ HH_{1,−2}(H²) ≅ R³` lie
  off the diagonal.

The cohomology `HH^{•,•}(Hⁿ)` is not addressed: the inclusion of chains gives no map of cochains.

*Needs:* §§2.4–2.5, 3.1, 3.5, 6.1–6.2; HochschildHomologyAndHKR §§1.3, 4.5, 6.3 (functoriality,
`HH_• = Tor^{Aᵉ}_•(A, A)` and the comparison with DGAInfinity's chains); DGAInfinity Layers 6 and 8
(Morita invariance of Hochschild homology); RefinedTraceMethods §1.6 (maps induced by bimodules in
`rep(A, B)`); StratifiedAlgebras Layer 2 (the global dimension bound); Tau Ceti
`TauCeti.globalDimension`.

**Checks.**

- `K_{Λ(1,1)}`, internal degree `−2`. Write `e₁ = e_{∨∧}`, `e₂ = e_{∧∨}`, `u ∈ e₁ K e₂` and
  `v ∈ e₂ K e₁` for the degree-`−1` basis vectors, and `x = uv`, which spans the degree-`−2` part of
  `e₁ K e₁`, while `vu = 0` (§3.1). `C̄` has bases `{x}`, `{e₁ ⊗ x, u ⊗ v, v ⊗ u}`,
  `{e₁ ⊗ u ⊗ v, e₂ ⊗ v ⊗ u}`, Euler characteristic `1 − 3 + 2 = 0`, and
  `b(u ⊗ v) = x`, `b(v ⊗ u) = −x`, `b(e₁ ⊗ x) = 0`, `b(e₁ ⊗ u ⊗ v) = u ⊗ v + v ⊗ u − e₁ ⊗ x`,
  `b(e₂ ⊗ v ⊗ u) = u ⊗ v + v ⊗ u`; it is exact, as weight vanishing requires.
- In the same example the corner `e₁ K e₁ = span(e₁, x) ≅ R[ε]` has the cycle `e₁ ⊗ x`, which is
  the class of `1 ⊗ X` generating `HH_{1,−2}(R[ε]) = R` (§6.3), and in `C̄(K)` it is the boundary
  `b(e₂ ⊗ v ⊗ u − e₁ ⊗ u ⊗ v)` of a chain outside the corner: off the diagonal the corner's
  homology does not inject.

## Layer 7: gl(N) web algebras and the comparison with foams

### 7.1 The Bar-Natan 2-category

Let `A` be a finite free commutative Frobenius algebra over `R` as in Foams §0.8, graded with
`deg X = −2` and `c = −1` in the rank-two case (Foams §1.4). In the unoriented Bar-Natan
2-category `BN_A` of Foams §4.2, the 1-morphisms from the empty word to the word of `2n` points
include the cup words `cup_a`, `a ∈ Bⁿ`. Prove:

- `Hom^•(cup_a, cup_b) ≅ A^{⊗c(a,b)}{c(a,b) − n}`, through the closure of `cup_a` and `cup_b`,
  which is `W(b)a` with each circle carrying `A{1}`, and the closure shift `δ = −n` of Foams §4.2;
- vertical composition of 2-morphisms corresponds to the multiplication of `Hⁿ(A)` in Khovanov's
  order, so that `End^•(⊕_a cup_a) ≅ Hⁿ(A)` as graded `R`-algebras, the decorated-disk basis of
  Foams §2.12 going to the labelling basis;
- for every crossingless 1-morphism `w : ∅ → 2n` with closed circles, `w ≅ ⨁ cup_a{s}` in the
  additive envelope with shifts, by the circle decompositions of Foams §2.12.

*Needs:* §§2.3–2.4; Foams §§0.8, 1.3–1.4, 2.12, 4.2.

**Checks.**

- For `n = 1`, `End^•(cup)` is the state space `A{1}` of one circle shifted by `{−1}`: `A` itself,
  with identity `1` in degree `0`.

### 7.2 gl(N) web algebras

Fix `N ≥ 1`, the normalization `σ = 1` or a unit `σ` (Foams §1.2), a boundary profile `b` of the
disk categories `Can(b)` of Foams §7.2, and a finite family `𝐖 = (W_i)_{i ∈ I}` of webs with
profile `b`. The **gl(N) web algebra** of `𝐖` is the graded `Λ_N`-algebra

`K_N(𝐖) = End^•(⨁_i W_i) = ⨁_{i,j} Hom^•(W_i, W_j)`,

in Foams' grading, with composition written in Khovanov's order:
`Hom^•(W_j, W_k) · Hom^•(W_i, W_j) ⊆ Hom^•(W_i, W_k)`. Here `Hom^•(W_i, W_j)` is the state space of
the closure `Cl(W_i, W_j)` with the closure shift `δ` (Foams §§2.10, 4.1, 7.2). This is the foam
form of the web algebras of Mackaay–Pan–Tubbenhauer (Definition 3.1, for `N = 3` and Kuperberg's
basis webs, over `ℂ`) and of Mackaay (Definition 5.3, for every `N` and the ladder webs `A^T`
indexed by standard tableaux, defined there through matrix factorizations over `ℂ`); comparing
matrix factorizations with foams is not part of this roadmap. For the boundary points `p` of `b`,
with labels `a_p`, put `g(b) = Σ_p a_p(N − a_p)`; it equals `2 w_N(W)` for every web `W` with
profile `b`, with `w_N` as in Foams §4.1. Prove:

- `K_N(𝐖)` is finite graded free over `Λ_N`, which acts centrally, and its formation commutes with
  every coefficient map `Λ_N → S` and every change of unit `σ`, through the decompositions into
  shifted empty webs and their transport (Foams §§2.8–2.10);
- the **trace** `tr : K_N(𝐖) → Λ_N`, which closes an element of `End^•(W_i)` by the identity foam
  of `W_i` and evaluates the closed foam (Foams §§1.1–1.2), and vanishes on `Hom^•(W_i, W_j)` for
  `i ≠ j`, is homogeneous of degree `−g(b)` and symmetric, `tr(fg) = tr(gf)` by isotopy of closed
  foams. Its pairing `Hom^•(W_i, W_j) ⊗ Hom^•(W_j, W_i) → Λ_N` is perfect, since the decomposition
  of the closed web `Cl(W_i, W_j)` into shifted empty webs (Foams §2.8) supplies dual bases. So
  `K_N(𝐖)` is a graded symmetric Frobenius `Λ_N`-algebra, and stays one after every coefficient
  change. Over `ℂ` this is Mackaay, Proposition 5.4, with Gorenstein parameter
  `2d(k) = N(N − 1)ℓ − Σ_i k_i(k_i − 1)`, and Mackaay–Pan–Tubbenhauer, Theorem 3.9, with
  Gorenstein parameter `2ℓ(S)`; both are `g(b)` for their profiles;
- **Morita invariance**: if every member of `𝐖'` is a summand of a finite sum of shifted members
  of `𝐖` in the shifted additive envelope of `Can(b)`, and conversely, then
  `⨁_{i,j} Hom^•(W_i, W'_j)` is a graded Morita bimodule between `K_N(𝐖)` and `K_N(𝐖')`.

The centre of Mackaay's algebra is the cohomology of a Spaltenstein variety (Mackaay, Corollary
7.10) and his algebras are Morita equivalent to cyclotomic KLR algebras (Mackaay, Theorem 7.7);
neither statement is a target here. For `N = 2` the theory of §7.3 identifies the web algebra of
matching webs with Khovanov's arc algebra.

*Needs:* Foams §§1.1–1.2, 2.8–2.10, 4.1, 7.2; Mathlib `Module.Free`, `Module.Finite`.

**Checks.**

- For a single arc of label `a`, `K_N` is `End^•` of the arc: the circle algebra `A_(a,N)` of Foams
  §2.11, the circle shift `{−a(N − a)}` cancelling the closure shift `δ = a(N − a)`, with trace
  `ε_σ` of degree `−2a(N − a) = −g(b)`. For `a = 1` it is `Λ_N[x]/(x^N − e₁x^{N−1} + ⋯ + (−1)^N e_N)`.
- Mackaay's profile has bottom labels `k₁, …, k_m` with `Σ k_i = Nℓ` and top labels `N`, so
  `g(b) = Σ_i k_i(N − k_i) = N²ℓ − Σ_i k_i² = 2d(k)`. Mackaay–Pan–Tubbenhauer's sign strings have
  `ℓ(S)` points of label `1` or `2` at `N = 3`, so `g(b) = 2ℓ(S)`.
- For a single web `W`, `K_N((W))` is `End^•(W)`; for `𝐖 = (W, W{s})` it is `M₂(End^•(W))` with
  off-diagonal entries shifted by `±s`, Morita equivalent to `End^•(W)`.

### 7.3 The case `N = 2`: matching webs and Khovanov's arc algebra

Fix `N = 2`, the default normalization `σ = 1` or a unit `σ`, and the boundary profile
`b_m = (+1, −1, +1, −1, …)` of length `2m` in the disk categories `Can(b)` of Foams §7.2. For
`a ∈ B^m`, the **matching web** `z_a` is the vertex-free web with one arc of label `1` from `i` to
`a i` for each arc of `a`, oriented by the profile; the alternation is compatible because every arc
of a noncrossing matching joins points of opposite parity. Write `𝐙_m = (z_a)_{a ∈ B^m}`. Let
`A_σ = A_{(1,2)}` with trace `ε_σ`, the circle algebra `Λ₂[x]/(x² − e₁x + e₂)` of Foams §2.11.
Foams grades gl(2) foams with `x`, `e₁`, `e₂` in degrees `2`, `2`, `4`; write `rev` for the degree
reversal `rev(M)_j = M_{−j}` of Foams §1.4, under which `rev(Λ₂)` and `rev(A_σ)` have `x`, `e₁`,
`e₂` in degrees `−2`, `−2`, `−4`, the grading of the Conventions (`h = e₁`, `t = −e₂`). Prove:

- `Hom^•(z_a, z_b) ≅ A_σ^{⊗c(a,b)}{m − c(a,b)}` as graded `Λ₂`-modules in Foams' grading, the
  closure `Cl(z_a, z_b)` being `c(a,b)` circles of label `1` with circle shift `{−1}` each and
  closure shift `δ = m` (Foams §§2.10–2.11, 4.1); after reversal,
  `rev Hom^•(z_a, z_b) ≅ rev(A_σ)^{⊗c(a,b)}{c(a,b) − m}`, the summand `1_b H^m(rev A_σ) 1_a`;
- composition corresponds to the multiplication of `H^m(A_σ)` in Khovanov's order, with **no sign
  twist**: the composition foams between matching webs are seamless surfaces of label `1`, whose
  gl(2) evaluation (Foams §§1.1–1.2) has no seam signs and does not depend on facet orientations, and
  is therefore the Frobenius TQFT of `(A_σ, ε_σ)` by the neck-cutting of Foams §2.11; hence the
  gl(2) web algebra of §7.2 is `rev K_2(𝐙_m) ≅ H^m(rev A_σ)` as graded `rev Λ₂`-algebras. The
  trace of §7.2, of Foams degree `−g(b_m) = −2m`, is `ε_σ^{⊗m}` on each `End^•(z_a) ≅ A_σ^{⊗m}`,
  and at `e₁ = e₂ = 0`, `σ = 1` it is the form `τ` of §2.5;
- every vertex-free web with profile `b_m` (label-`1` arcs and circles) is isomorphic in the
  additive envelope with shifts to a finite direct sum of shifted matching webs. Through the
  equivalence of GlNLinkHomologyFunctoriality §7.1 between the oriented Bar-Natan disk category and
  `Can(b_m)`, the same holds for every web with profile `b_m`, including webs with `2`-labelled
  edges and trivalent vertices. So by the Morita invariance of §7.2, the gl(2) web algebra of every
  finite family of webs with profile `b_m` that contains `𝐙_m` is graded Morita equivalent to
  `H^m(rev A_σ)`;
- under a coefficient map `Λ₂ → S` and unit `σ`, the comparison specializes, compatibly with
  Foams §2.9.

For upward-oriented webs with 2-labelled edges, the gl(2) web algebras of Ehrig–Stroppel–Tubbenhauer
are isomorphic to arc algebras only after the explicit sign twist of their Theorem 3.7 and
Proposition 3.15; that comparison is not part of this roadmap.

*Needs:* §§2.3–2.5, 7.1–7.2; Foams §§1.1–1.2, 1.4, 2.9–2.11, 4.1, 7.2; the
GlNLinkHomologyFunctoriality roadmap §7.1.

**Checks.**

- For `m = 1`, `End^•(z)` is `A_σ` with `x` in Foams degree `2`, that is in degree `−2` after
  reversal; its trace pairing is
  `[[0, σ], [σ, σe₁]]` (Foams §2.11), and `H¹(A_σ) ≅ A_σ`.
- For `m = 2`, the product of the generators of `Hom(z_b, z_a)` and `Hom(z_a, z_b)` of Foams
  degree `1` (degree `−1` after reversal) is
  `Δ(1) = σ⁻¹(x₁ + x₂ − e₁)` in `End(z_a)`, computed from the inverse
  `[[−σ⁻¹e₁, σ⁻¹], [σ⁻¹, 0]]` of the trace pairing; at `e₁ = 0`, `σ = 1` it is the `X₁ + X₂` of
  §2.3.

### 7.4 The specialization `x² = T`

Let `S = R[T]` with `deg T = −4` (Foams degree `4`), and specialize `Λ₂ → S` by `e₁ ↦ 0`,
`e₂ ↦ −T`, with `σ = 1`. Then `A_σ ⊗ S = S[x]/(x² − T)`, the graded Lee theory `A_{0,T}` of
EquivariantKhovanovHomology Conventions 5. In the grading of the Conventions (after
reversal), prove:

- `rev Hom^•(z_a, z_b) ≅ (S[x]/(x² − T))^{⊗c(a,b)}{c(a,b) − m}`, free over `S` on generators of
  degrees `c(a,b) − m − 2j`, `0 ≤ j ≤ c(a,b)`;
- it vanishes in positive degrees, and its degree-zero part is `R·id` if `a = b` and `0`
  otherwise;
- `T = 0` recovers `H^m` over `R` and `T = 1` (ungraded) gives the arc algebra of Lee's Frobenius
  algebra `R[x]/(x² − 1)`, the extension `A_{0,1}` of EquivariantKhovanovHomology §1.3.

*Needs:* §7.3; the EquivariantKhovanovHomology roadmap §1.3 and Conventions 5.

**Checks.**

- At `T = 0`, `m = 2`: `rev End^•(⊕ z_a) ≅ H²`, of graded rank `2 + 2q⁻¹ + 4q⁻² + 2q⁻³ + 2q⁻⁴`
  over `R`.

### 7.5 Tangle bimodules as representable functors on gl(2) tangle complexes

Keep `N = 2` and the unit `σ` of §7.3, write `H^k` for `H^k(rev A_σ)`, and fix `n, m ≥ 0`. Let
`∂_{m,n}` be the profile of `2n` bottom and `2m` top points of label `1`, read around the disk from
the bottom left, with alternating signs. For `b ∈ Bⁿ` and `c ∈ B^m` let `z_{c,b}` be the matching
web of `∂_{m,n}` whose closure with a flat `(m,n)`-tangle `t` is `W(c) t b` (§5.1), and write
`𝐙_{m,n} = (z_{c,b})_{b,c}`. On the shifted additive envelope `Mat(∂_{m,n})` of
EquivariantGlNLinkHomology §1.5 define the representable functor

`Y(X) = ⨁_{b ∈ Bⁿ, c ∈ B^m} rev Hom^•(z_{c,b}, X){m}`,

a right module over `rev K_2(𝐙_{m,n})` by precomposition. Prove:

- `rev K_2(𝐙_{m,n}) ≅ (H^m)ᵒᵖ ⊗ Hⁿ` as graded algebras: the closure `Cl(z_{c,b}, z_{c',b'})` is the
  disjoint union of `W(b')b` and `W(c)c'`, and §7.3 applies to each. So `Y(X)` is a graded
  `(H^m, Hⁿ)`-bimodule, and `Y` is an additive functor of degree zero to graded bimodules;
- for a flat `(m,n)`-tangle `t`, `Y(t) ≅ F(t)`, the bimodule of §5.1 for the Frobenius algebra
  `rev A_σ`, and on surface foams between flat tangles `Y` is the functor `𝓕` of §5.3; the shift
  `{m}` is the one for which this holds;
- for planar stacking, `Y(s ∘ t) ≅ Y(s) ⊗_{H^m} Y(t)`, naturally, extending §5.2 from flat tangles
  to all objects of `Mat` through the decompositions of §7.3;
- for a `1`-labelled oriented tangle diagram `T` whose boundary signs alternate as in `∂_{m,n}`,
  let `⟦T⟧` be its tangle complex over `Λ₂` (EquivariantGlNLinkHomology §2.3). Then `Y⟦T⟧`,
  applied termwise, is a bounded complex of graded `(H^m, Hⁿ)`-bimodules, projective on each side.
  Reidemeister moves give homotopy equivalent complexes, since `Y` carries the homotopy
  equivalences of EquivariantGlNLinkHomology §3.2 to homotopy equivalences, and stacking of
  diagrams gives `Y⟦T₁ T₂⟧ ≅ Tot(Y⟦T₁⟧ ⊗_{H^m} Y⟦T₂⟧)`;
- at `e₁ = e₂ = 0`, `σ = 1`, where `rev A_σ ⊗ R = R[X]/(X²)` with the coalgebra of the
  Conventions, `Y⟦T⟧ ⊗ R ≅ 𝓕(T)`, the complex of §5.4, by an isomorphism that is the termwise
  identification of the previous items up to signs on cube vertices (GlNLinkHomologyFunctoriality
  §7.2).

So `Y⟦T⟧` extends Khovanov's tangle invariant to the arc algebras of the universal rank-two
Frobenius algebra over `Λ₂`. Tangle diagrams whose boundary signs do not alternate need webs with
`2`-labelled ends, and are not treated here.

*Needs:* §§5.1–5.4, 7.2–7.3; Foams §§4.1, 7.2; EquivariantGlNLinkHomology §§1.5, 2.3, 3.2; the
GlNLinkHomologyFunctoriality roadmap §§7.1–7.2.

**Checks.**

- For `n = m = 1` and `t = id₂`, the closure `Cl(z_{c,b}, id₂)` is one circle. The circle shift
  `{−1}` and the closure shift `δ = 2` put `Hom^•(z_{c,b}, id₂)` in Foams degrees `1` and `3`,
  reversal gives `−1` and `−3`, and `{m} = {1}` gives `0` and `−2`: `Y(id₂) ≅ rev A_σ = H¹`, as
  §5.1 requires.
- For `m = 0`, `n = 1` and `t` the cap, `Y(t) = rev Hom^•(z, t) = rev A_σ`, which is
  `F(t) = V{−1} = rev A_σ`.

## Scope and ownership

**This roadmap owns:** the circle-count calculus of crossingless matchings, weights, blocks, the
Bruhat order and oriented circle diagrams (Layer 1); circle tensors and saddle maps for an
arbitrary commutative Frobenius algebra and their normal form for saddle sequences; Khovanov's arc
algebras `Hⁿ(A)`, their grading, symmetric form, graded projectives, homological dimension and
centre (Layer 2); the Brundan–Stroppel algebras `K_Λ` and `H_Λ` for finite blocks, their cellular
bases, cell modules, `q`-decomposition and Cartan matrices and quasi-hereditary structure
(Layer 3); their geometric bimodules, projective functors, the double centralizer property and
Koszulity (Layer 4); Khovanov's flat-tangle bimodules, the functor from the formal surface category,
the tangle complexes and their invariance, composition and closure properties, and the Kauffman
bracket on Grothendieck groups (Layer 5); internal gradings on Hochschild complexes, relative
normalized complexes over separable degree-zero parts, the computations for `k[X]/(X²)` and for arc
algebras in low internal degree, the weight-vanishing theorem for graded algebras of finite global
dimension, its application to `K_Λ` and the diagonal vanishing for corners such as `Hⁿ`
(Layer 6); and the gl(N) web algebras of finite families of webs, their freeness, symmetric
Frobenius structure and Morita invariance, their identification with arc algebras for `N = 2` on
matching webs, the comparison with the Bar-Natan 2-category, and the representable functor that
turns gl(2) tangle complexes into complexes of tangle bimodules (Layer 7).

**Owned elsewhere.**

- TemperleyLieb: planar matchings, noncrossing pair partitions, Dyck words and the Catalan count
  (Layer 1), the diagram category (§2.1), the linear category (Layer 3) and cellular-algebra cell
  modules and forms (§5.1).
- Foams: Frobenius algebras from perfect traces (§0.8), graded coefficient tensors (§0.10), gl(N)
  evaluation (Layer 1), circle state spaces (§§2.10–2.12), the foam and Bar-Natan 2-categories
  (Layer 4) and disk categories (§7.2). This roadmap defines the web algebras as endomorphism
  algebras in those disk categories and proves their algebraic properties.
- EquivariantKhovanovHomology: the rank-two Frobenius extensions `A_{h,t}`, their base change,
  changes of variable, twists and gradings (Layer 1), circle tensors with fiberwise multiplication
  and comultiplication over an arbitrary Frobenius algebra (§2.1), closed evaluation by the
  Frobenius algebras satisfying the conditions of its §1.7, with the spanning-tree normal form as
  independent of the algebra (§3.1), and the equivariant link homology.
- KhovanovHomology: the formal surface category and its relations (§§2.5–2.8), formal tangle
  complexes and planar insertion (§3.6), closed evaluation and the Frobenius normal form for the
  dual numbers (§3.7), and local Reidemeister homotopies (Layer 4).
- HochschildHomologyAndHKR: the ungraded Hochschild complexes, normalization, cup product and
  their theory; DGAInfinity: Hochschild theory of DG algebras and categories, derived Morita
  invariance (Layers 6 and 8), Koszulity, quadratic duals and the Koszul dual (§11.2);
  RefinedTraceMethods: cyclic, negative cyclic and periodic homology, their Morita invariance and
  the maps induced by bimodules in Keller's `rep(A, B)` (§1.6).
- ZigzagPreprojective: zigzag algebras, Khovanov–Seidel braid actions and bigraded Hochschild
  cohomology of zigzag and Ginzburg algebras. The bigraded conventions of Layer 6 here are those of
  internally graded ordinary algebras; ZigzagPreprojective's Adams-graded DG conventions are
  separate.
- StratifiedAlgebras: quasi-hereditary algebras, standard modules and their
  homological theory. GrothendieckEulerForms: linear resolutions, the diagonal criterion and
  graded Cartan matrices.
- GlNLinkHomologyFunctoriality: the equivalence of the gl(2) disk categories with the oriented
  Bar-Natan disk categories and the chain-level comparison of tangle complexes (its §§7.1–7.2), and
  sign-fixed functoriality of tangle complexes under tangle cobordisms (its Layers 5–6); the tangle
  invariant of Layer 5 here is not made functorial under tangle cobordisms.
- EquivariantGlNLinkHomology: the shifted additive envelopes and complexes over the foam disk
  categories (its §1.5), and the gl(N) tangle complexes over `Λ_N` and their Reidemeister
  invariance (its §§2.3, 3.2), to which §7.5 applies the representable functor.
- AnnularKhovanovHomology: the link homology of `S¹ × S²` and `#^r(S¹ × S²)`, and
  Rozansky's identification of it with Hochschild homology of tangle bimodule complexes (its
  Layer 7), together with the Hochschild homology of complexes of bimodules (its §5.4).

**Downstream consumers.**

- AnnularKhovanovHomology, §7.3, consumes §2.3 (the algebras `Hⁿ`), §§5.1–5.4 (flat
  tangle bimodules, composition as tensor product, tangle complexes and their invariance) and §6.1
  (bigraded Hochschild homology with graded bimodule coefficients). The grading of those sections
  is the grading of KhovanovHomology, which AnnularKhovanovHomology also uses.

**Not part of this roadmap:** the geometry of Springer fibres and of perverse sheaves on
Grassmannians, the equivalences of `K_Λ`-modules with parabolic category `O` and with blocks of
`GL(m|n)` (Brundan–Stroppel III and IV), the infinite and locally unital limits `K^∞_m`, blocks with
`◦` and `×` labels, the Blanchet–Khovanov algebras, the matrix-factorization definition of web
algebras and its comparison with foams, the Morita equivalence of web algebras with cyclotomic KLR
algebras and the centres of web algebras for `N ≥ 3`, and Hochschild theory of algebras of finite
global dimension beyond §6.5: Han's conjecture and the Hochschild cohomology of `Hⁿ`.

Suggested homes: `TauCeti/Combinatorics/PlanarMatching/` for Layer 1,
`TauCeti/RepresentationTheory/ArcAlgebra/` for Layers 2–4, `TauCeti/KnotTheory/Khovanov/Tangle/`
for Layer 5, `TauCeti/RingTheory/HochschildHomology/Graded/` for Layer 6 and
`TauCeti/KnotTheory/Foam/` for Layer 7.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph.fromRel`, `SimpleGraph.ConnectedComponent` for circles; `DyckWord`, `catalan`.
- `DualNumber`, `PiTensorProduct`, `Coalgebra`, `Coalgebra.IsFrobenius`, `Coalgebra.IsCocomm`,
  `MulOpposite`, `Subalgebra.center`, `MvPolynomial.esymm`, `Ideal.span`, `Module.Flat`,
  `Module.Free`, `Module.finrank`.
- `CochainComplex`, `HomotopyEquiv`, `HomologicalComplex₂.total`, `HomologicalComplex.homology`,
  `CategoryTheory.Mat_`, `IsSemisimpleRing`, `Module.Projective`.

### From Tau Ceti

- `TauCeti.PlanarMatching`, `TauCeti.PlanarMatching.card_planarMatching`,
  `TauCeti.PlanarMatching.dyckWordEquiv`, `TauCeti.PlanarMatching.rotate`,
  `TauCeti.PlanarMatching.reflect`.
- `TauCeti.Khovanov.CircleTensor`, `TauCeti.Khovanov.circleBasis`, `PiTensorProduct.fiberwiseMul`,
  `PiTensorProduct.fiberwiseMul_comp`, `TauCeti.Khovanov.fiberwiseSplit`,
  `TauCeti.Khovanov.fiberwiseSplit_comp`, `TauCeti.Khovanov.fiberwiseSplit_fiberwiseMul_mul`,
  `TauCeti.Khovanov.circleBaseChange`, `TauCeti.Khovanov.coalgebra`.
- `TauCeti.CellularBasis`, `TauCeti.CellularBasis.lowerSpan`, `TauCeti.CellularBasis.cellRep`,
  `TauCeti.CellularBasis.gramMatrix`.
- `TauCeti.InternalGrading`, `TauCeti.InternalGrading.tensorProduct`,
  `TauCeti.InternalGrading.opposite`, `TauCeti.GradedModuleCat`, `TauCeti.GradedBimoduleCat`,
  `TauCeti.GradedModuleCat.bimoduleTensor`,
  `TauCeti.GradedProjectiveResolution`, `TauCeti.GradedProjectiveResolution.IsLinear`,
  `TauCeti.globalDimension`, `LinearMap.IsFrobeniusFunctional`.
- `TauCeti.normalizedHochschildChains`, `TauCeti.normalizedHochschildChains.chainComplex`,
  `TauCeti.hochschildBimoduleCoboundary`; `TauCeti.OrientedPDCode.khovanovComplex`.

### From other roadmaps

| Supplier and section | Contract consumed | Used in |
| --- | --- | --- |
| TemperleyLieb, Layer 1, §2.1, Layer 3, §5.1 | Planar matchings and counts; the diagram category and circle counts of composites; the linear category; cell modules, forms, simples over a field | §§1.1, 1.3, 3.3–3.4, 5.5 |
| EquivariantKhovanovHomology, Conventions 4–5, §§1.1–1.5 | `FrobeniusExt R h t` with its coalgebra, base change, universal pair, changes of variable, `A_{0,0} ≅ R[ε]`, twists, graded parameter rings with `X`, `h`, `t` in degrees `−2`, `−2`, `−4` | §§2.1, 2.3–2.4, 7.4 |
| EquivariantKhovanovHomology, §§2.1, 3.1 | Circle tensors, `PiTensorProduct.fiberwiseMul` and the fiberwise comultiplication over any Frobenius algebra; closed evaluation by the Frobenius algebras satisfying the conditions of its §1.7, with the spanning-tree normal form as independent of the algebra | §§2.1–2.2 |
| Foams, §§0.8, 1.3–1.4 | Coalgebra of a finite free commutative algebra with perfect trace; graded version with `c = −1`; the degree reversal `rev` | §§2.1, 2.4, 4.3, 7.1–7.4 |
| Foams, §0.10 | Graded balanced tensors over a graded base ring | §2.4 |
| Foams, §§1.1–1.2, 2.8–2.12 | gl(N) evaluation, decompositions of closed webs into shifted empty webs and their transport, scalar change, circle algebras `A_{(a,N)}` with trace `ε_σ`, nilvalent circle decompositions | §§7.1–7.3 |
| Foams, §§4.1–4.2, 7.2 | gl(N) and Bar-Natan 2-categories with closure-state 2-homs, shifts and `w_N`; disk categories `Can(b)` and planar insertion | §§7.1–7.5 |
| GlNLinkHomologyFunctoriality, §§7.1–7.2 | The equivalence of the oriented Bar-Natan disk category with the gl(2) disk category; the comparison of gl(2) tangle complexes with Bar-Natan complexes up to signs on cube vertices | §§7.3, 7.5 |
| EquivariantGlNLinkHomology, §§1.5, 2.3, 3.2 | Shifted additive envelopes `Mat(b)` and complexes over the disk categories; gl(N) tangle complexes over `Λ_N` and their invariance up to homotopy equivalence | §7.5 |
| KhovanovHomology, §§1.8, 2.2, 2.5–2.8 | Planar calculus with boundary, the quantum grading (`X` in degree `−2` on `A`), formal surface category modulo `S`, `T`, `4Tu`, grading, additive envelope | Conventions, §§5.1, 5.3 |
| KhovanovHomology, §§3.6–3.7, 4.1, 4.4 | Formal complexes of open diagrams with planar insertion; closed evaluation and Frobenius normal form; local Reidemeister homotopies and cancellations | §§2.2, 5.3–5.4 |
| HochschildHomologyAndHKR, §§1.1–1.2, 2.1–2.2, Layer 5 | Hochschild chains and cochains with bimodule coefficients, normalization, cup product | §6.1 |
| HochschildHomologyAndHKR, §§1.3, 4.5, 6.3 | Functoriality of Hochschild chains in the algebra; `HH_•(A) ≅ Tor^{Aᵉ}_•(A, A)`; comparison of the ungraded chains with DGAInfinity's | §6.5 |
| DGAInfinity, Layers 6 and 8 | Derived Morita equivalences and Morita invariance of Hochschild homology | §6.5 |
| DGAInfinity, §11.2 | Koszulity on GrothendieckEulerForms' linear resolutions; Koszul algebras are quadratic, with Koszul quadratic dual equal to the Yoneda algebra | §4.3 |
| RefinedTraceMethods, §1.6 | The map on Hochschild homology induced by a bimodule in `rep(A, B)`, depending only on its class and additive on triangles | §6.5 |
| GrothendieckEulerForms, §§2.6, 3.7, 4.5 | Linear resolutions and the diagonal criterion, graded Grothendieck groups and Cartan matrices | §§3.4, 4.3, 5.5 |
| StratifiedAlgebras, Layer 2 | `IsQuasihereditary`, standard filtrations, `globalDimension_le_of_isQuasihereditary`, BGG reciprocity | §§3.5, 4.2–4.3, 6.5 |

## References

- M. Khovanov, *A functor-valued invariant of tangles*, Algebr. Geom. Topol. 2 (2002), 665–741,
  arXiv:math/0103190v2 (the published AGT version; numbering as there). §§2.1, 2.4–2.9, 3.5, 5.2,
  6.7; Theorems 1–2; Propositions 1–4, 8, 9, 20–24, 32, 33.
- M. Khovanov, *Crossingless matchings and the cohomology of (n,n) Springer varieties*, Commun.
  Contemp. Math. 6 (2004), 561–577, arXiv:math/0202110v1 (numbering as in this version). Theorems
  1–4, Corollary 1, §3.
- M. Khovanov, *Link homology and Frobenius extensions*, Fund. Math. 190 (2006), 179–190,
  arXiv:math/0411447v2 (numbering as in this version). The system `F₅` and Proposition 5.
- J. Brundan and C. Stroppel, *Highest weight categories arising from Khovanov's diagram algebra I:
  cellularity*, Mosc. Math. J. 11 (2011), 685–722, arXiv:0806.1532v3 (numbering, including equation
  numbers, as in this version). §§2–6; Lemmas 2.1–2.4, 4.1–4.2; Theorems 3.1, 4.4, 5.1–5.3, 6.1–6.3;
  Corollaries 3.2, 3.3, 4.5, 4.6, 5.4; Remark 3.5.
- J. Brundan and C. Stroppel, *Highest weight categories arising from Khovanov's diagram algebra II:
  Koszulity*, Transform. Groups 15 (2010), 1–45, arXiv:0806.3472v2 (numbering, including equation
  numbers, as in this version). Theorems 3.1–3.6, 4.2, 4.7, 5.3, 5.6, 6.2; Corollaries 4.3, 4.4,
  4.8, 4.9, 5.4, 5.5, 5.7, 5.9, 6.3, 6.4.
- M. Ehrig, C. Stroppel and D. Tubbenhauer, *Generic gl2-foams, web and arc algebras*,
  arXiv:1601.08010v3 (numbering as in this version). Theorem 3.7; Proposition 3.15.
- M. Mackaay, *The sl_N-web algebras and dual canonical bases*, J. Algebra 409 (2014), 54–100,
  arXiv:1308.0566v2 (numbering as in this version). Definition 5.3; Proposition 5.4; Theorem 7.7;
  Corollary 7.10.
- M. Mackaay, W. Pan and D. Tubbenhauer, *The sl3-web algebra*, Math. Z. 277 (2014), 401–479,
  arXiv:1206.2118v5 (numbering as in this version). Definitions 3.1, 3.8; Theorem 3.9.
- I. Ágoston, V. Dlab and E. Lukács, *Quasi-hereditary extension algebras*, Algebr. Represent.
  Theory 6 (2003), 97–117. Theorem 1, as cited in Brundan–Stroppel II (arXiv:0806.3472v2), proof of
  Theorem 5.6.
- J.-L. Loday, *Cyclic homology*, 2nd ed., Grundlehren 301, Springer, 1998. The chapter on
  Hochschild homology (normalized and relative complexes, Morita invariance), cited without section
  numbers.
- B. Keller, *Invariance and localization for cyclic homology of DG algebras*, J. Pure Appl. Algebra
  123 (1998), 223–273. §2.5, Proposition (finite-dimensional algebras of finite global dimension).
- K. Igusa, *Notes on the no loops conjecture*, J. Pure Appl. Algebra 69 (1990), 161–176. Corollary
  5.7, as cited in Keller, §2.5.
