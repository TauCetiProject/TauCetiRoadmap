# Roadmap: topological quantum field theories

**Summary.** A topological quantum field theory in the sense of Atiyah assigns a finite-dimensional
vector space `Z(Y)` to every closed `(n − 1)`-manifold `Y` and a linear map `Z(W) : Z(M) → Z(N)`
to every compact `n`-manifold `W` whose boundary is `M` read backwards together with `N`, so that
gluing bordisms composes the maps and disjoint union tensors them. Equivalently it is a symmetric
monoidal functor from the bordism category `Bord_n` to vector spaces. This roadmap builds the
smooth bordism categories `Bord_n^O` (unoriented) and `Bord_n^SO` (oriented) in every dimension
as rigid symmetric monoidal categories, the basic theory of TQFTs on them, unitary TQFTs, the
classification in dimensions one and two, and the finite gauge theories of Dijkgraaf–Witten and
Freed–Quinn in every dimension, with their computations and their applications to 3-manifold
topology.

The headline theorems are these.

- *Bordism categories.* For every `n ≥ 1`, closed `(n − 1)`-manifolds and diffeomorphism classes
  of bordisms form symmetric monoidal categories `Bord_n^O` and `Bord_n^SO` under disjoint union,
  in which every object has a dual; orientation reversal and reading a bordism backwards make
  `Bord_n^SO` a dagger category.
- *Consequences of the axioms.* The spaces of a TQFT are finite dimensional, `Z(Ȳ)` is the dual of
  `Z(Y)`, the partition function of `Y × S¹` is `dim Z(Y)`, the partition function of the mapping
  torus of `f` is the trace of `Z` of its mapping cylinder, and the mapping class group of `Y`
  acts linearly on `Z(Y)`. In a unitary TQFT the partition function of the double of `A` is
  `‖Z(A)‖² ≥ 0`, partition functions obey the Cauchy–Schwarz inequality, and the matrix of
  partition functions `Z(A_i ∪ Ā_j)` of any finite family of bordisms with common boundary is
  positive semidefinite.
- *Low dimensions.* One-dimensional oriented TQFTs over a field `k` are equivalent to
  finite-dimensional `k`-vector spaces and isomorphisms. Two-dimensional oriented TQFTs are
  equivalent to finite-dimensional commutative Frobenius algebras (Abrams, Kock), with
  `Z(Σ_g) = ε(h^g)` for the handle element `h`; two-dimensional unoriented TQFTs are classified by
  extended Frobenius algebras (Turaev–Turner). Unitary two-dimensional oriented TQFTs over `ℂ`
  are classified by `λ ∈ (0, ∞)^r` up to permutation, with `Z(Σ_g) = Σ_i λ_i^{1−g}`
  (Freed–Quinn).
- *Finite gauge theory.* For a finite group `G` and every `n ≥ 1` there is an `n`-dimensional
  unoriented TQFT `DW_G` over every field of characteristic zero whose space for `Y` has a basis
  indexed by the isomorphism classes of principal `G`-bundles on `Y`, whose partition function of
  a closed connected `M` is `|Hom(π₁M, G)|/|G|`, and whose relative partition function counts
  extensions of a bundle on the boundary, each weighted by the inverse of its number of
  automorphisms fixing the boundary. Over `ℝ` it is unitary: the inner product
  `⟨χ_α, χ_β⟩ = δ_{αβ}/|Aut α|` is positive definite and `Z_G(A ∪_S B) = ⟨Z_G(A), Z_G(B)⟩`
  (Dijkgraaf–Witten; Freed–Quinn). For a cocycle `ω ∈ Zⁿ(BG; ℝ/ℤ)` the twisted theory
  `DW_{G,ω}` is a unitary oriented TQFT over `ℂ` whose closed partition function is
  `(1/|G|) Σ_ρ exp(2πi ⟨ρ^*[ω], [M]⟩)` (Freed–Quinn, Theorem 2.13).
- *Computations.* The two-dimensional theory `DW_G` is the centre of the group algebra with
  `ε(g) = δ_{g,1}/|G|`, which gives the Frobenius–Mednykh formula
  `|Hom(π₁Σ_g, G)| = |G| Σ_χ (|G|/χ(1))^{2g−2}` and its non-orientable form with Frobenius–Schur
  indicators; `Z_G(#_g S¹ × S²) = |G|^{g−1}`; the lens spaces `L(p, q)` have
  `Z_G = |{x ∈ G : x^p = 1}|/|G|`, independent of `q`.
- *Applications.* If `A` and `B` are compact manifolds with common boundary component `S` and an
  element of `π₁(S)` dies in `A` but survives in a residually finite `π₁(B)`, then some `DW_G`
  separates `A` from `B`; in dimension three this separates compression sets (the mechanism of
  Calegari–Freedman–Walker, Lemma 3.8). Unitarity gives `Z_G(M) ≤ |G|^g/|G|` for a closed 3-manifold
  with a Heegaard splitting of genus `g`, and with it Theorem B.1 of Calegari–Freedman–Walker: a
  sequence of irreducible closed 3-manifolds, each with the integral homology of `S¹ × S²`, whose
  Heegaard genus exceeds a fixed positive multiple of the number of tetrahedra needed to triangulate
  them.

The roadmap builds on GeometricTopology, whose Layer 1 supplies collars, gluing and connected sums,
whose surface classification and mapping class groups give the generators of `Bord_2`, and whose
Heegaard splittings are used in the last layer; on TangentialBordism, whose collared bordism
witnesses it organizes into a category; on Tau Ceti's Frobenius functionals and Frobenius
coalgebras and the Frobenius algebra foundations of Foams; and on Tau Ceti's fundamental
groupoids, classifying spaces, groupoid masses, character tables and fundamental classes, from
which the finite gauge theories are built. PositivityOfUniversalPairings consumes the unitary
TQFTs, the positivity of partition-function matrices and the real Dijkgraaf–Witten theories.

Layer 1 builds the bordism categories, Layer 2 the basic theory of TQFTs and Layer 3 unitarity.
Layers 4–6 classify TQFTs in dimensions one and two. Layer 7 sets up groupoid cardinality and
`G`-local systems, Layer 8 builds the untwisted Dijkgraaf–Witten theories and Layer 9 the twisted
Freed–Quinn theories. Layer 10 computes them in dimensions two and three, and Layer 11 applies
them to 3-manifolds.

## Conventions

- **Manifolds.** Manifolds are smooth (`C^∞`), Hausdorff and second countable, and follow
  GeometricTopology's convention: a manifold is a type with `TopologicalSpace`, `ChartedSpace` and
  `IsManifold` instances, never a member of a quotient type of manifolds. Closed
  `(n − 1)`-manifolds are charted on `𝓡 (n − 1)`; bordisms are compact `n`-manifolds charted on the
  half-space model `𝓡∂ n`. The empty manifold is allowed in every dimension. Carriers live in
  `Type`, the universe of Tau Ceti's fundamental classes.
- **Objects are bundled.** An object of a bordism category is a bundled closed manifold: a
  structure with a carrier type in `Type` and its instances (and, in the oriented case, a
  `TauCeti.Manifold.Orientation`), in the design of Mathlib's bundled `SingularManifold`. Two
  objects with diffeomorphic carriers are isomorphic in the category, not equal.
- **Bordisms.** A bordism `W : M → N` is a compact `n`-manifold `W` with smooth embeddings
  `ι_in : M → W` and `ι_out : N → W` (`TauCeti.SmoothEmbedding`) with disjoint ranges whose union
  is the manifold boundary `(𝓡∂ n).boundary W`: the shape of Tau Ceti's
  `TauCeti.IsHomologyCobordism`. Two bordisms are equivalent when a diffeomorphism of the total
  spaces intertwines both pairs of ends (and preserves orientation in the oriented case). A
  morphism of `Bord_n` is an equivalence class. Collars are choices made to glue, not data of a
  bordism.
- **Orientations and signs.** Orientations are Tau Ceti's `TauCeti.Manifold.Orientation`, and the
  boundary carries `TauCeti.boundaryOrientation`, outward normal first. In an oriented bordism
  `W : M → N`, `ι_out` preserves and `ι_in` reverses orientation into the boundary orientation:
  `∂W = M̄ ⊔ N`, where `Ȳ` is `Y` with the opposite orientation. TangentialBordism §2.4 writes a
  bordism from `M` to `N` with boundary `M ⊔ (−N)`; the oriented bordism `W : M → N` here is its
  witness for `W̄`.
- **Compatibility in dimension three.** For `n = 3` the oriented conventions agree with those of the
  geometric bordism category of TuraevViroStateSum: objects closed oriented surfaces,
  a morphism `Σ₀ → Σ₁` a compact oriented 3-manifold with `∂M ≅ −Σ₀ ⊔ Σ₁`, modulo diffeomorphisms
  (there, PL homeomorphisms) respecting the boundary parametrization, collars being gluing choices.
  GeometricTopology §11.2 (unique smooth structures on PL 3-manifolds, homeomorphisms isotopic to
  diffeomorphisms) identifies the two categories.
- **Composition.** Composition is Mathlib's diagrammatic `≫`: for `W : M → N` and `W' : N → P`,
  `W ≫ W'` is `W ∪_N W'`. The identity of `Y` is the cylinder `Y × [0, 1]` with `ι_in = (·, 0)`
  and `ι_out = (·, 1)`.
- **TQFTs.** An `n`-dimensional TQFT over a field `k` is a functor `Z : Bord_n ⥤ ModuleCat k` with a
  Mathlib `Functor.Braided` structure, which contains its `Functor.Monoidal` structure (a braided
  functor between symmetric categories is symmetric). For a closed `n`-manifold `M`, read as a
  morphism `∅ → ∅`, the **partition function** `Z(M) ∈ k` is the image of `1` under `Z(M)`
  transported along the unit isomorphism `Z(∅) ≅ k`; for `A : ∅ → Y`, the **vector** `Z(A) ∈ Z(Y)`
  is the image of `1`. Morphisms of TQFTs are monoidal natural transformations.
- **Inner products.** An inner product on a finite-dimensional `𝕜`-module `V` (`RCLike 𝕜`) is a
  positive-definite conjugate-symmetric sesquilinear form `⟨·, ·⟩ : V →ₗ⋆[𝕜] V →ₗ[𝕜] 𝕜`,
  conjugate-linear in the first argument as in Mathlib, carried as data beside the `ModuleCat 𝕜`
  object rather than as an `InnerProductSpace` instance (which would put a second additive group
  structure on the carrier). The dagger of `W : M → N` is `W† : N → M`, the same manifold with its
  ends exchanged (and its orientation reversed in the oriented case). For `A, B : ∅ → S`, `A ∪_S B̄`
  denotes `A ≫ B†`, a closed manifold.
- **Finite gauge theory.** `G` is a finite group. A `G`-local system on a space `X` is a functor
  `FundamentalGroupoid X ⥤ SingleObj G` (Mathlib's `CategoryTheory.SingleObj`), and
  `Loc_G(X)` is the groupoid of these functors and natural transformations. The cardinality of an
  essentially finite groupoid is Tau Ceti's `TauCeti.groupoidMass`, `Σ_{[x]} 1/|Aut x|`. The
  untwisted theories are defined over any field `k` of characteristic zero, with values in `ℚ ⊆ k`.
  The coefficient group `ℝ/ℤ` is `AddCircle (1 : ℝ)`, and `exp(2πi ·)` is its map to the unit
  circle.
- **Classifying space.** `BG` is Tau Ceti's `TauCeti.classifyingSpace G`, the orbit space of the
  countable join `TauCeti.universalGSpace G` (written `EG`), which is a `K(G, 1)`.
- **Heegaard genus.** The Heegaard genus is Tau Ceti's `TauCeti.heegaardGenus`, defined under a
  `Nonempty (TauCeti.HeegaardSplitting M)` instance, which GeometricTopology §9.1 supplies for
  every closed connected orientable 3-manifold.

## Layer 1: bordism categories

### 1.1 Closed manifolds as objects

Define, for `n ≥ 1`, the type of bundled closed `(n − 1)`-manifolds: a carrier
`Y : Type` with `TopologicalSpace`, `ChartedSpace (EuclideanSpace ℝ (Fin (n − 1)))`,
`IsManifold (𝓡 (n − 1)) ∞`, `CompactSpace` and `T2Space` instances, and the type of oriented ones,
with in addition a `TauCeti.Manifold.Orientation (𝓡 (n − 1)) Y (Fin (n − 1))`. Define the empty
object `∅` (carrier `PEmpty`), disjoint union `Y ⊔ Y'` (carrier `Y ⊕ Y'`, Mathlib's disjoint-union
charted space, the orientation restricting to the given ones), and orientation reversal
`Y ↦ Ȳ` (`Orientation.neg`). Define the groupoid of objects and diffeomorphisms (orientation
preserving in the oriented case, `TauCeti.Manifold.IsOrientationPreservingAt` at every point) and
prove that disjoint union makes it a symmetric monoidal groupoid with unit `∅`, the associator,
unitors and braiding being the canonical diffeomorphisms of disjoint unions.

- `Ȳ̄ = Y`, `(Y ⊔ Y')‾ = Ȳ ⊔ Ȳ'` and `∅̄ = ∅`, as equalities of bundled objects.
- A diffeomorphism `Y ≃ Y'` is orientation preserving for the given orientations iff it is for
  the reversed ones.

*Needs:* Mathlib `IsManifold`, `Diffeomorph`, `ChartedSpace` on `Sum`; Tau Ceti
`TauCeti.Manifold.Orientation`, `TauCeti.Manifold.Orientation.neg`,
`TauCeti.Manifold.IsOrientationPreservingAt`, `TauCeti.Manifold.Orientation.pullback`.

### 1.2 Bordisms and their equivalence

Define a bordism `W : M → N` between objects of §1.1 as in *Conventions*: a compact
manifold `W : Type` charted on `EuclideanHalfSpace n` with `IsManifold (𝓡∂ n) ∞` and `T2Space`,
and smooth embeddings `ι_in : M → W`, `ι_out : N → W` with disjoint ranges covering
`(𝓡∂ n).boundary W`. An oriented bordism carries an orientation of `W` for which `ι_out` is
orientation preserving and `ι_in` orientation reversing into `TauCeti.boundaryOrientation`.
Define equivalence of bordisms by diffeomorphisms of total spaces commuting with both ends (and
orientation preserving), prove it is an equivalence relation, and define `Bord_n^O(M, N)` and
`Bord_n^SO(M, N)` as the quotients, in `Type 1`.

- A diffeomorphism of `W` restricts to a diffeomorphism of `∂W`, so an equivalence of bordisms
  restricts on `∂W` to the diffeomorphism prescribed by the two pairs of ends.
- The reversed bordism `W† : N → M` (ends exchanged, orientation `−o_W`) is a bordism, and `†`
  descends to equivalence classes and is an involution.
- **Comparison with TangentialBordism.** An oriented bordism `W : M → N` determines a collared
  witness of TangentialBordism §2.4 between `N` and `M` after a choice of collars (GeometricTopology
  §1.1), and `Bord_n^SO(M, N)` is nonempty iff `M` and `N` are oriented bordant, that is, have the
  same class in TangentialBordism §3.1's `Ω^SO_{n−1}`; likewise for `Bord_n^O` and `Ω^O_{n−1}`.

**Checks.**
- *The interval.* `[0, 1]` with `ι_in(pt) = 0`, `ι_out(pt) = 1` is the identity of the point in
  `Bord_1^SO`; with both endpoints outgoing it is a bordism `∅ → pt ⊔ pt̄`, and it is not a
  bordism `∅ → pt ⊔ pt`, since the boundary orientation of `[0, 1]` is `−` at `0` and `+` at `1`.
- *Closed manifolds.* `Bord_n^O(∅, ∅)` is the set of diffeomorphism classes of closed
  `n`-manifolds, `S¹ ⊔ S¹` and `S¹` being different elements for `n = 1`.

*Needs:* §1.1; Mathlib `ModelWithCorners.boundary`, `modelWithCornersEuclideanHalfSpace`; Tau
Ceti `TauCeti.SmoothEmbedding`, `TauCeti.isManifold_boundary`, `TauCeti.boundaryOrientation`;
TangentialBordism §2.4, TangentialBordism §3.1 (for the comparison item).

### 1.3 Gluing and the cylinder

For `W : M → N` and `W' : N → P`, choose collars of `ι_out(N) ⊆ ∂W` and `ι'_in(N) ⊆ ∂W'`
(GeometricTopology §1.1) and define `W ∪_N W'` by GeometricTopology §1.3's gluing along the
diffeomorphism `ι'_in ∘ ι_out⁻¹` of these boundary components; its ends are `ι_in` and `ι'_out`,
and in the oriented case its orientation is Tau Ceti's `TauCeti.Manifold.Orientation.glue` over
the three open pieces of GeometricTopology §1.3's atlas of the glued manifold (the interiors of `W`
and `W'` and the bicollar of the seam), on each of which the inclusion is an open embedding. The
orientations of the interiors and the product orientation of the bicollar agree on overlaps because
`ι_out` preserves and `ι'_in` reverses orientation.

- The glued bordism is independent of the collars up to equivalence of bordisms, and equivalent
  bordisms glue to equivalent bordisms (GeometricTopology §1.3, collar change and diffeomorphisms
  of pairs).
- Gluing is associative up to equivalence of bordisms.
- Gluing a cylinder `N × [0, 1]` onto `W` along `N` gives a bordism equivalent to `W`
  (GeometricTopology §1.3, exterior collars).
- Gluing commutes with reversal: `(W ∪_N W')† = W'† ∪_N W†`.

**Checks.**
- *Two discs.* The disc `D² : ∅ → S¹` and the reversed disc `D²† : S¹ → ∅` glue to `S²`.

*Needs:* §1.2; GeometricTopology §1.1 (existence and uniqueness of collars), GeometricTopology
§1.3 (gluing, its three-piece open atlas, its independence of collars, associativity and exterior
collars); Tau Ceti `TauCeti.Manifold.Orientation.glue`, `TauCeti.nonempty_smoothCollar` (smooth
collars), `TauCeti.BoundaryPushout.chartedSpace` and `TauCeti.BoundaryPushout.isManifold` (the
three-piece atlas when whole boundaries are glued, the case where `M` and `P` are empty).

### 1.4 The categories `Bord_n^O` and `Bord_n^SO`

Define the categories `Bord_n^O` and `Bord_n^SO` with objects the bundled closed manifolds of §1.1,
unoriented and oriented, morphisms the classes of §1.2, composition the gluing of §1.3 and
identities the cylinders, and prove the category axioms from §1.3. Define the forgetful functor
`Bord_n^SO ⥤ Bord_n^O`.

- The dagger `†` is a functor `(Bord_n)ᵒᵖ ⥤ Bord_n`, the identity on objects, with `† ∘ † = id`.

**Checks.**
- *Non-invertible.* For `n = 2`, the pair of pants `P : S¹ ⊔ S¹ → S¹` is not an isomorphism: for
  any `Q : S¹ → S¹ ⊔ S¹`, the component of `P ≫ Q` containing the connected `P` contains both
  incoming circles, while in the cylinder `𝟙_{S¹ ⊔ S¹}` they lie in different components.
- *Endomorphisms of the empty object.* `Bord_n^O(∅, ∅)` is a commutative monoid under composition,
  which is disjoint union of closed manifolds.

*Needs:* §1.3; GeometricTopology §1.1.

### 1.5 Mapping cylinders, mapping tori and mapping class groups

For a diffeomorphism `f : M ≃ N` (orientation preserving in the oriented case) define the mapping
cylinder `C_f : M → N` as `M × [0, 1]` with `ι_in = (·, 0)` and `ι_out = (f⁻¹(·), 1)`. Prove
`C_id = 𝟙`, `C_{g ∘ f} = C_f ≫ C_g`, and that smoothly isotopic diffeomorphisms (a
`TauCeti.Diffeotopy` between them) have equal mapping cylinders. Define the smooth mapping class
group `Mod(Y)` as the group of diffeomorphisms of `Y` (orientation preserving for an oriented
object) modulo smooth isotopy, and the homomorphism `Mod(Y) → Aut_{Bord_n}(Y)`, `[f] ↦ C_f`.

- `C_f` is an isomorphism with inverse `C_{f⁻¹}`, and `C_f† = C_{f⁻¹}`.
- By TeichmullerGeometry §0.2 (a path in `Diff(Y)` is homotopic to a smooth isotopy), `Mod(Y)` is
  `π₀ Diff(Y)` for the topology of GeometricTopology §3.1; for a closed oriented surface it is
  GeometricTopology §1.7.2's `Mod⁺(Σ)`.

**Checks.**
- *Rotations.* A rotation of `S¹` is smoothly isotopic to the identity through rotations, so its
  mapping cylinder is the identity of `S¹` in `Bord_2^SO`; the reflection `z ↦ z̄` reverses
  orientation and has no mapping cylinder in `Bord_2^SO`.
- *Gluing map is data.* For a diffeomorphism `f` of `T²`, the composite
  `(S¹ × D²) ≫ C_f ≫ (S¹ × D²)† : ∅ → ∅` of `Bord_3^O` is `S¹ × S²` for `f = id` and `S³` for the
  factor swap (GeometricTopology §1.3, *Gluing map is data*).

*Needs:* §1.4; Tau Ceti `TauCeti.Diffeotopy`, `TauCeti.Diff`; GeometricTopology §1.3, §3.1;
TeichmullerGeometry §0.2; GeometricTopology §1.7.2 (for the comparison with surface mapping
class groups).

### 1.6 Disjoint union and the symmetric monoidal structure

Define the tensor product of `Bord_n` as disjoint union on objects and on bordisms, with unit `∅`,
and the associator, unitors and braiding as the mapping cylinders (§1.5) of the canonical
diffeomorphisms of §1.1. Prove that this makes `Bord_n^O` and `Bord_n^SO` symmetric monoidal
categories (Mathlib `MonoidalCategory`, `SymmetricCategory`), the coherence identities following
from those of the groupoid of §1.1 through the mapping cylinder functor, and that the forgetful
functor and the dagger are symmetric monoidal.

- Disjoint union of bordisms descends to classes and is functorial: it commutes with gluing up to
  equivalence.
- The mapping cylinder functor from the groupoid of §1.1 to `Bord_n` is symmetric monoidal.

*Needs:* §1.1, §1.5; Mathlib
`CategoryTheory.MonoidalCategory`, `CategoryTheory.SymmetricCategory`, `Functor.Monoidal`,
`Functor.Braided`.

### 1.7 Duals

For an object `Y`, define `ev_Y : Ȳ ⊔ Y → ∅` and `coev_Y : ∅ → Y ⊔ Ȳ` as the cylinder
`Y × [0, 1]` with both ends incoming, respectively outgoing, and prove the zigzag identities: the
composites `Y → Y ⊔ Ȳ ⊔ Y → Y` and `Ȳ → Ȳ ⊔ Y ⊔ Ȳ → Ȳ` are equivalent to cylinders (an S-shaped
cylinder is diffeomorphic to a straight one relative to its ends). Conclude Mathlib's
`ExactPairing Y Ȳ` and a `RigidCategory` instance on `Bord_n^O` and `Bord_n^SO` (in the unoriented
case `Ȳ = Y`).

- Define the trace of an endomorphism `W : Y → Y` in the rigid symmetric monoidal category
  `Bord_n` as `coev_Y ≫ (W ⊔ id) ≫ β ≫ ev_Y : ∅ → ∅`, `β` the braiding, and prove it is the
  closed manifold obtained from `W` by gluing `ι_out` to `ι_in`.
- The trace of the mapping cylinder `C_f` of a diffeomorphism `f` of `Y` (§1.5) is the mapping torus
  `T_f = Y × [0, 1]/(x, 1) ∼ (f(x), 0)`.
- The dual of `W : M → N` (its transpose through the exact pairings) is `W` read as a bordism
  `N̄ → M̄`.
- **Partial trace and cutting.** If `W : M → N` contains a closed two-sided hypersurface `Y` in its
  interior, the manifold `W^cut : M ⊔ Y → N ⊔ Y` obtained by cutting along `Y` has `W` as its
  partial trace over `Y`.

**Checks.**
- *Circle.* For `n = 1` the trace of the identity of the point is `S¹`; the trace of the
  identity of `Y` is `Y × S¹` in every dimension.
- *Klein bottle.* The mapping torus of the reflection `z ↦ z̄` of `S¹` is the Klein bottle, a
  morphism `∅ → ∅` of `Bord_2^O` that is not in the image of `Bord_2^SO`.
- *Twisted cylinders differ.* For the Dehn twist `f` of `T²` acting by `A = [[1, 1], [0, 1]]` on
  `H₁`, `H₁(T_f) ≅ ℤ ⊕ coker(A − 1) ≅ ℤ²`, while `H₁(T_id) = H₁(T³) ≅ ℤ³`; so `T_f ≠ T_id` in
  `Bord_3^SO(∅, ∅)` and `C_f ≠ C_id`, although `f` is a diffeomorphism of the same object.

*Needs:* §1.5, §1.6; GeometricTopology §1.1, GeometricTopology §1.3 (bicollars of the seam, for
cutting); Mathlib `CategoryTheory.ExactPairing`, `CategoryTheory.RigidCategory`.

### Examples

`S²` as `D² ≫ D²†`; the torus as the trace of the identity of `S¹`; `S¹ × S²` and `S³` from two
solid tori; the Klein bottle as a mapping torus; the exact pairing of the point in `Bord_1^SO`.

### Dependencies

GeometricTopology Layer 1 (collars, gluing) and §3.1; TangentialBordism §§2.4 and 3.1 for the
comparison with bordism groups; TeichmullerGeometry §0.2 for mapping class groups; Tau Ceti
orientations, boundary orientation, smooth embeddings and diffeotopies.

## Layer 2: TQFTs and their basic theory

### 2.1 Definition

Define an `n`-dimensional unoriented, respectively oriented, TQFT over a field `k` as a functor
`Bord_n^O ⥤ ModuleCat k`, respectively `Bord_n^SO ⥤ ModuleCat k`, with a `Functor.Braided` structure
(which contains its `Functor.Monoidal` structure), and the category of TQFTs with monoidal natural
transformations (Atiyah, §2; Kock, 1.3.32 for TQFTs and §3.2 for monoidal natural transformations).
Define the partition function `Z(M) ∈ k` of a closed `n`-manifold and the vector `Z(A) ∈ Z(Y)` of
`A : ∅ → Y` as in *Conventions*. Restriction along the forgetful functor makes an unoriented TQFT
oriented.

- `Z(∅) ≅ k`, `Z(Y ⊔ Y') ≅ Z(Y) ⊗ Z(Y')` (the monoidal structure), `Z(M ⊔ M') = Z(M) Z(M')` for
  closed manifolds and `Z(∅) = 1` as a partition function.
- A diffeomorphism `f : M ≃ M'` of closed manifolds gives `Z(M) = Z(M')`.

**Checks.**
- *The trivial theory.* `Z(Y) = k`, `Z(W) = id` is a TQFT in every dimension; its partition
  functions are all `1`.
- *Not a functor.* `Z(Y) = k` for every `Y`, `Z(W) = 2` for every `W` is not a functor, since
  `Z(𝟙) = 2 ≠ 1`.

*Needs:* Layer 1; Mathlib `ModuleCat`, its symmetric monoidal structure, `Functor.Monoidal`,
`Functor.Braided`.

### 2.2 Finite dimensionality and duality

Prove that a monoidal functor carries exact pairings to exact pairings. An object of `ModuleCat k`
that is part of an exact pairing is finite dimensional (Tau Ceti's
`ModuleCat.finite_projective_of_hasRightDual` and `ModuleCat.finite_projective_of_hasLeftDual`,
over any commutative ring), and a finite-dimensional `V` forms an exact pairing with
`Module.Dual k V` (`ModuleCat.exactPairingDual`). Conclude that every `Z(Y)` is finite dimensional
and, by the uniqueness of right duals (Mathlib `CategoryTheory.rightDualIso`), that `Z(ev_Y)`
identifies `Z(Ȳ)` with `Module.Dual k (Z Y)` (Lurie, *On the classification of topological field
theories*, Proposition 1.1.8).
A TQFT therefore factors through Mathlib's `FGModuleCat k`.

- Under this identification `Z` of the transpose of `W` (§1.7) is the transpose of `Z(W)`.

**Checks.**
- *Infinite dimension excluded.* `ModuleCat k` has no exact pairing on `k[X]`: a coevaluation
  `k → k[X] ⊗ k[X]^*` has image in a finite-rank tensor, so the zigzag identity would make the
  identity of `k[X]` of finite rank.

*Needs:* §2.1; §1.7; Mathlib `ExactPairing`, `FGModuleCat`, `Module.Dual`, `Module.Finite`; Tau
Ceti `ModuleCat.finite_projective_of_hasRightDual`, `ModuleCat.finite_projective_of_hasLeftDual`,
`ModuleCat.exactPairingDual`.

### 2.3 Traces: dimensions and mapping tori

Prove that a symmetric monoidal functor carries the trace of §1.7 to the trace, and that in
`ModuleCat k` the categorical trace of an endomorphism of a finite-dimensional space is
`LinearMap.trace`. Conclude, for every TQFT and closed `(n − 1)`-manifold `Y` (Atiyah, §2):

- `Z(Y × S¹) = (Module.finrank k (Z Y) : k)`;
- `Z(T_f) = LinearMap.trace (Z(C_f))` for every diffeomorphism `f` of `Y`;
- for `W : Y → Y`, `Z` of the closed manifold obtained by gluing the ends of `W` is
  `LinearMap.trace (Z W)`;
- the partial trace formula: `Z(W)` is the partial trace over `Z(Y)` of `Z(W^cut)` (§1.7).

**Checks.**
- *Characteristic `p`.* Over `𝔽_p`, `Z(Y × S¹)` is `dim Z(Y)` mod `p`; the trivial theory has
  `Z(Y × S¹) = 1`.

*Needs:* §§2.1–2.2; §1.5, §1.7; Mathlib `LinearMap.trace`, `LinearMap.trace_id`.

### 2.4 Mapping class group representations

Define, for a TQFT `Z` and an object `Y`, the representation `ρ_Z : Mod(Y) → (Z(Y) ≃ₗ[k] Z(Y))`,
`[f] ↦ Z(C_f)`, and prove it is a group homomorphism (§1.5). Prove that `Z(T_f)` is the character
of `ρ_Z` at `[f]`, and that `Z(A)` for `A : ∅ → Y` transforms by
`Z(A ≫ C_f) = ρ_Z(f)(Z(A))`.

**Checks.**
- *Trivial theory.* The trivial theory gives the trivial representation, and `Z(T_f) = 1` for
  every `f`, consistent with `dim k = 1`.

*Needs:* §§2.1–2.3; §1.5.

### 2.5 Morphisms of TQFTs are isomorphisms

Prove that a monoidal natural transformation between monoidal functors out of a rigid monoidal
category is an isomorphism, its inverse at `Y` being the transpose of its component at `Ȳ`
(Kock, Lemma 2.4.5 and Theorem 3.3.2 for `n = 2`; the argument is general). Conclude that the
category of TQFTs is a groupoid.

*Needs:* §§2.1–2.2; §1.7.

### Examples

The trivial theory; the theories of Layers 4–6 and 8–9.

### Dependencies

Layer 1; Mathlib's monoidal categories, `ModuleCat`, `FGModuleCat` and traces.

## Layer 3: unitary TQFTs

### 3.1 Hermitian and unitary TQFTs

Let `𝕜` be `ℝ` or `ℂ` (Mathlib `RCLike 𝕜`). Define a **unitary** `n`-dimensional TQFT over `𝕜`
as a TQFT `Z` (oriented or unoriented) together with, for every object `Y`, a sesquilinear form
`h_Y : Z(Y) →ₗ⋆[𝕜] Z(Y) →ₗ[𝕜] 𝕜` that is conjugate symmetric (`h_Y y x = conj (h_Y x y)`) and
positive definite (`0 < re (h_Y x x)` for `x ≠ 0`), such that

1. (adjointness) `h_N (Z(W) x) y = h_M x (Z(W†) y)` for every bordism `W : M → N`, `x ∈ Z(M)` and
   `y ∈ Z(N)`;
2. (unit) under the unit isomorphism `Z(∅) ≅ 𝕜`, `h_∅` is `(a, b) ↦ conj a · b`;
3. (tensor) under the monoidal isomorphism `μ : Z(Y) ⊗ Z(Y') ≅ Z(Y ⊔ Y')`,
   `h_{Y ⊔ Y'} (μ (x ⊗ x')) (μ (y ⊗ y')) = h_Y x y · h_{Y'} x' y'`.

The forms are data beside the `ModuleCat 𝕜` objects, not instances (*Conventions*, inner
products). To use Mathlib's inner product theory, prove that each `(Z(Y), h_Y)` determines an
`InnerProductSpace.Core 𝕜` on a type synonym of `Z(Y)`, hence by `InnerProductSpace.ofCore` an
inner product space, finite dimensional by §2.2, on which `Z(W†)` is `LinearMap.adjoint (Z W)` by
condition 1, and on which condition 3 says that `μ` is an isometry for Mathlib's inner product on
`TensorProduct`. A **Hermitian** TQFT asks only that each `h_Y` be conjugate symmetric and
nondegenerate (`LinearMap.SeparatingLeft`), with conditions 1–3 unchanged (Turaev, *Quantum
invariants of knots and 3-manifolds*, Chapter III). Isomorphisms of unitary TQFTs are monoidal
natural isomorphisms whose components carry `h_Y` to `h'_Y`.

- In a unitary TQFT every `ρ_Z` of §2.4 is unitary, since `C_f† = C_{f⁻¹}`.
- An oriented unitary TQFT over `ℂ` has `Z(M̄) = conj Z(M)` for closed `M`, as `M† = M̄`; an
  unoriented unitary TQFT has real partition functions.
- For an oriented TQFT, a unitary structure determines the isomorphism `Z(Ȳ) ≅ conj Z(Y)` given by
  `Z(ev_Y)` and `h_Y`.

**Checks.**
- *Trivial theory.* The trivial theory with `h_Y (a, b) = conj a · b` on `Z(Y) = 𝕜` is unitary.
- *Hermitian, not unitary.* The two-dimensional theory of the Frobenius algebra `ℝ` with
  `ε(1) = −1` (§5.4) is Hermitian with the form `h(a, b) = −ab` on `Z(S¹)` but not unitary:
  `Z(S²) = −1` would be `h(Z(D²), Z(D²)) < 0`.

*Needs:* Layer 2; Mathlib `LinearMap` sesquilinear forms (`→ₗ⋆`), `LinearMap.SeparatingLeft`,
`InnerProductSpace.Core`, `InnerProductSpace.ofCore`, `LinearMap.adjoint`, the inner product on
`TensorProduct` (`Mathlib/Analysis/InnerProductSpace/TensorProduct.lean`).

### 3.2 Positivity of partition functions

For a unitary TQFT `Z` and bordisms `A, B, A₁, …, A_m : ∅ → S` prove the following, where
`⟨x, y⟩ = h_S x y` and `‖x‖² = h_S x x` (the inner product space of §3.1):

- `Z(A ∪_S B̄) = ⟨Z(B), Z(A)⟩`, and in particular `Z(A ∪_S Ā) = ‖Z(A)‖² ≥ 0`, with equality iff
  `Z(A) = 0`: doubles have nonnegative partition functions;
- the Cauchy–Schwarz inequality `|Z(A ∪_S B̄)|² ≤ Z(A ∪_S Ā) Z(B ∪_S B̄)`, with equality iff
  `Z(A)` and `Z(B)` are linearly dependent;
- over `ℝ`, either `Z(A ∪_S B̄) < max(Z(A ∪_S Ā), Z(B ∪_S B̄))` or `Z(A) = Z(B)` and the three
  partition functions are equal (Calegari–Freedman–Walker, (3.2.2));
- the **Gram matrix** `(Z(A_j ∪_S Ā_i))_{i,j}` is positive semidefinite (Mathlib
  `Matrix.PosSemidef`), and a vector `c` lies in its kernel iff `Σ_j c_j Z(A_j) = 0`; so for every
  formal combination `Σ c_j A_j` with `Σ_{i,j} c̄_i c_j Z(A_j ∪_S Ā_i) = 0`, the vector
  `Σ c_j Z(A_j)` vanishes.

The last item is the form in which PositivityOfUniversalPairings consumes unitarity. These
statements use nothing of `Bord_n` but the dagger: they hold for a monoidal functor to
`ModuleCat 𝕜` out of any monoidal category with a map reversing morphisms in place of `†`, and
forms satisfying 1–3 of §3.1.

**Checks.**
- *Strictness needs a difference.* For `A = B` the three partition functions are equal, so the
  strict inequality of the third item cannot hold for all pairs.
- *Gram matrix of discs.* For `S = S¹` and `A₁ = A₂ = D²`, the Gram matrix is `Z(S²) · [[1, 1],
  [1, 1]]`, positive semidefinite and singular, with kernel spanned by `(1, −1)` if `Z(S²) > 0`.

*Needs:* §3.1; Mathlib `inner_mul_le_norm_mul_norm`, `abs_real_inner_div_norm_mul_norm_eq_one_iff`,
`Matrix.PosSemidef`, `Matrix.gram`, `Matrix.posSemidef_gram`.

### Examples

The trivial theory; the real untwisted Dijkgraaf–Witten theories (§8.4); the twisted theories over
`ℂ` (§9.4).

### Dependencies

Layer 2; Mathlib sesquilinear forms and inner product spaces.

## Layer 4: dimension one

### 4.1 Compact one-manifolds

Prove that every compact connected smooth 1-manifold, with or without boundary, is diffeomorphic to
the circle or to `[0, 1]` (Milnor, *Topology from the Differentiable Viewpoint*, Appendix), and
that a compact 1-manifold is a finite disjoint union of these. Route: a Riemannian metric and
arc-length parametrizations; a maximal arc-length parametrized chart is a circle or an interval,
by Milnor's lemma that two such charts with overlapping images glue. Prove that every 1-manifold is
orientable, and that the orientation-preserving diffeomorphisms of `[0, 1]` fixing the ends, and of
`S¹`, are smoothly isotopic to the identity in their class.

**Checks.**
- *Boundary count.* A compact 1-manifold has an even number of boundary points, consistent with
  Tau Ceti's `TauCeti.Geometry.Manifold.Boundary.OneDimensional` parity theorem.

*Needs:* Mathlib `Circle`, `unitInterval` with its manifold structure, Riemannian metrics on
manifolds; Tau Ceti `TauCeti.Diffeotopy`; GeometricTopology §1.1.

### 4.2 Classification of one-dimensional TQFTs

Prove that every morphism of `Bord_1^SO` is a composite of tensor products of identities, braidings,
`ev_+`, `coev_+` and their duals (by §4.1 every bordism is a disjoint union of arcs and circles, and
an arc with both ends incoming or outgoing is an evaluation or coevaluation), and that a 1-bordism
is determined up to equivalence by its matching of ends (which ends are joined by an arc) together
with its number of circles. Then, given a symmetric monoidal category `C` and an object `X` with a
right dual, construct the functor: send `W` to the composite of `ev`, `coev` and braidings of `X`
prescribed by its matching, tensored with `(ev ∘ coev)^c` for its `c` circles; prove it well defined
by the normal form, and functorial because composing bordisms concatenates matchings, each closed
loop formed by concatenation contributing `ev ∘ coev` by the zigzag identities. Conclude that
`Bord_1^SO` is the free symmetric monoidal category with duals on the positive point: for every
symmetric monoidal category `C` and object `X` of `C` with a right dual, the category of symmetric
monoidal functors `F : Bord_1^SO ⥤ C` is equivalent to the groupoid of such `X` and isomorphisms, by
`F ↦ F(+)`. Conclude:

- one-dimensional oriented TQFTs over `k` are equivalent to the core of `FGModuleCat k`, by
  `Z ↦ Z(+)`, with `Z(S¹) = dim Z(+)` (Lurie, *On the classification of topological field
  theories*, Example 1.1.9);
- one-dimensional unoriented TQFTs over `k` are equivalent to the groupoid of finite-dimensional
  `k`-spaces with a nondegenerate symmetric bilinear form and isometries, the form being
  `Z(ev_pt)`, symmetric because the reflection of `[0, 1]` exchanges its ends.

**Checks.**
- *Symmetry is forced.* The form `⟨x, y⟩ = x₁y₁ + x₁y₂ + x₂y₂` on `k²` (matrix `[[1, 1], [0, 1]]`)
  is nondegenerate in every characteristic but not symmetric, so it gives no unoriented
  one-dimensional TQFT, although `k²` gives an oriented one.
- *Circle.* The oriented theory of `V` has `Z(S¹) = dim V` (§2.3).

*Needs:* §4.1; Layers 1–2; Mathlib `CategoryTheory.ExactPairing`, `LinearMap.BilinForm.IsSymm`,
`LinearMap.BilinForm.Nondegenerate`, `FGModuleCat`.

### Examples

`V = k^m`, with `Z(S¹ ⊔ … ⊔ S¹) = m^r`.

### Dependencies

Layers 1–2; Milnor's classification of 1-manifolds (§4.1).

## Layer 5: dimension two, oriented

### 5.1 Commutative Frobenius objects and algebras

Define a **Frobenius object** in a monoidal category as an object with a monoid structure
(Mathlib `MonObj`) and a comonoid structure (`ComonObj`) satisfying the Frobenius relations
`(δ ▷ X) ≫ (X ◁ μ) = μ ≫ δ = (X ◁ δ) ≫ (μ ▷ X)` up to associators, and a
**commutative** Frobenius object in a symmetric monoidal category as one whose monoid is
commutative (Mathlib `IsCommMonObj`). Morphisms are morphisms of monoids and comonoids. Prove that
every such morphism is an isomorphism, its inverse being its transpose through the self-duality
`ε ∘ μ` (Kock, Lemma 2.4.5).

In `ModuleCat k`, identify commutative Frobenius objects with **commutative Frobenius algebras**:
finite-dimensional commutative `k`-algebras `A` with a linear form `ε` that is a Frobenius
functional (Tau Ceti `LinearMap.IsFrobeniusFunctional`), the comultiplication being Tau Ceti's
`LinearMap.frobeniusCoalgebra` (Mathlib `Coalgebra.IsFrobenius`), unique by Tau Ceti's
`TauCeti.existsUnique_frobeniusCoalgebra`. The finite-free theory over a commutative ring is
Foams §0.8's and is consumed, not repeated; this roadmap uses its field case. Follow the shape of
the `FrobeniusAlgebra R A` design proposed for Mathlib (a structure with a field `dual`), so that
adopting it is a deletion plus an import. The **handle element** is Tau Ceti's
`Coalgebra.handleElem k A` `= μ(δ(1))`.

**Checks.**
- *Dual numbers.* `k[x]/(x²)` with `ε(1) = 0`, `ε(x) = 1` is a commutative Frobenius algebra with
  `δ(1) = 1 ⊗ x + x ⊗ 1`, `δ(x) = x ⊗ x` and handle element `2x` (Foams §0.8, Checks).
- *Degenerate trace.* `ε = 0` on any nonzero algebra is not a Frobenius functional.

*Needs:* Mathlib `MonObj`, `ComonObj`, `IsCommMonObj`, `Coalgebra.IsFrobenius`; Tau Ceti
`LinearMap.IsFrobeniusFunctional`, `LinearMap.frobeniusCoalgebra`,
`TauCeti.existsUnique_frobeniusCoalgebra`, `Coalgebra.handleElem`; Foams §0.8.

### 5.2 Generators and relations for `Bord_2^SO`

Prove that the circle `S¹` with the pair of pants `μ : S¹ ⊔ S¹ → S¹`, the disc `η : ∅ → S¹`, the
reversed pants `δ = μ†` and the reversed disc `ε = η†` is a commutative Frobenius object of
`Bord_2^SO`, and that every connected morphism of `Bord_2^SO` with `p` incoming and `q` outgoing
circles and genus `g` is equal to the normal form `μ^{(p)} ≫ (μ ∘ δ)^{g} ≫ δ^{(q)}` (iterated
products, `g` handles, iterated coproducts; Kock, 1.4.16), up to composition with mapping cylinders
of diffeomorphisms permuting the boundary circles. Every object is isomorphic, by the mapping
cylinder of a diffeomorphism (§4.1), to a disjoint union `⊔_m S¹` of standard circles, so it
suffices to treat bordisms between these. Route: GeometricTopology §1.7 classifies the surface by
genus and number of boundary circles; any two parametrizations of the boundary that induce the same
incoming/outgoing partition differ by a diffeomorphism of the boundary that extends over the
surface, since rotations of a boundary circle extend through a collar and permutations of boundary
circles extend (GeometricTopology §1.7.2, cutting along arcs); by §4.1 every orientation-preserving
diffeomorphism of `S¹` is isotopic to a rotation. Conclude that `Bord_2^SO` is the free symmetric
monoidal category on a commutative Frobenius object: for every symmetric monoidal category `C`,
evaluation at `(S¹, μ, η, δ, ε)` is an equivalence between symmetric monoidal functors
`Bord_2^SO ⥤ C` and commutative Frobenius objects of `C` (Kock, Theorem 3.6.19; Abrams).

**Checks.**
- *Torus.* `η ≫ δ ≫ μ ≫ ε` is the torus, the trace of the identity of `S¹`.
- *Commutativity is forced.* The braiding composed with `μ` is equivalent to `μ`, by the
  diffeomorphism of the pants exchanging its legs; this is why the Frobenius objects are
  commutative.

*Needs:* §5.1; §4.1; Layer 1; GeometricTopology §1.7 (classification of compact surfaces with
boundary), GeometricTopology §1.7.2 (cutting and mapping classes), GeometricTopology §1.3.1 (Morse
functions on triads and the elementary handle step).

### 5.3 Classification of two-dimensional oriented TQFTs

Conclude from §5.2 and §5.1 that two-dimensional oriented TQFTs over `k` are equivalent to the
groupoid of commutative Frobenius algebras over `k`, by `Z ↦ (Z(S¹), Z(μ), Z(η), Z(ε))` (Abrams;
Kock, Theorem 3.3.2), and prove:

- `Z(Σ_g) = ε(h^g)` for the closed surface of genus `g` and handle element `h`;
- `Z(T²) = dim A = ε(h)`, and `Z(S²) = ε(1)`;
- for a compact connected oriented surface `Σ` of genus `g` with `r` boundary circles, all
  outgoing, `Z(Σ) = δ^{(r)}(h^g)`.

**Checks.**
- *Torus two ways.* `ε(h) = dim A` holds for the dual numbers: `ε(2x) = 2 = dim k[x]/(x²)`.

*Needs:* §§5.1–5.2; Layer 2; Tau Ceti `Coalgebra.iterate_handleOp_one`.

### 5.4 Examples

- *Semisimple algebras.* `A = k^r` with `ε(e_i) = λ_i ≠ 0` has `h = Σ λ_i⁻¹ e_i` and
  `Z(Σ_g) = Σ_i λ_i^{1−g}`; for `r = 1` and `λ = λ₁` this is `λ^{χ(Σ_g)/2}`.
- *Dual numbers.* `k[x]/(x²)`: `Z(S²) = 0`, `Z(T²) = 2`, and `Z(Σ_g) = 0` for `g ≥ 2`, since
  `h² = 4x² = 0`.
- *Group algebras.* The centre of the group algebra of a finite group with `ε(g) = δ_{g,1}/|G|`,
  identified in §10.1 with the two-dimensional Dijkgraaf–Witten theory.

**Checks.**
- *Matrices.* `M_m(k)` with the trace is a symmetric Frobenius algebra (Tau Ceti
  `Matrix.isSymmetricFrobeniusFunctional_traceLinearMap`) but is not commutative for `m ≥ 2`, so
  it is not the circle algebra of an oriented two-dimensional TQFT.
- *A sign.* `ℝ` with `ε(1) = −1` is a commutative Frobenius algebra with `Z(S²) = −1`, the
  Hermitian non-unitary theory of §3.1.

*Needs:* §5.3; Tau Ceti `Matrix.isSymmetricFrobeniusFunctional_traceLinearMap`.

### 5.5 Unitary two-dimensional TQFTs

Let `𝕜` be `ℝ` or `ℂ`. Define a **commutative Frobenius `*`-algebra** over `𝕜` as a commutative
Frobenius algebra `(A, ε)` with a conjugate-linear involutive algebra automorphism `a ↦ a*`
(Mathlib `StarRing`, `StarModule`) for which `h(a, b) = ε(a* b)` is conjugate symmetric and
positive definite, and isomorphisms as Frobenius algebra isomorphisms commuting with `*`. Prove
that unitary two-dimensional oriented TQFTs over `𝕜` (§3.1) are equivalent to the groupoid of
commutative Frobenius `*`-algebras, by `(Z, h) ↦ (Z(S¹), Z(μ), Z(η), Z(ε), *)`, where `*` is the
unique conjugate-linear map with `h_{S¹}(a, b) = ε(a* b)`. Route: `*` exists because `h_{S¹}` and
`(a, b) ↦ ε(ab)` are both nondegenerate (§5.1); adjointness for `μ` and `δ = μ†`, `ε = η†`
makes `*` multiplicative, unital and involutive; conversely `h(a, b) = ε(a* b)` and its tensor
powers make the TQFT of §5.3 unitary, adjointness for the generators of §5.2 giving it for all
bordisms. Then classify (Freed–Quinn, (5.15)–(5.16)):

- a commutative Frobenius `*`-algebra is reduced: a self-adjoint `c` with `c² = 0` has
  `ε(c* c) = 0`, so `c = 0`; if `b² = 0` then `c = b* b` is such an element, so `ε(b* b) = 0` and
  `b = 0`; and every nonzero nilpotent has a nonzero power of square zero. Hence `A` is a finite
  product of finite field extensions of `𝕜` (Mathlib `IsArtinianRing.equivPi`), and `*` fixes every
  primitive idempotent `e_i`, since `ε(e_i* e_i) > 0` forces `e_i* e_i ≠ 0`;
- over `ℂ`, `A ≅ ℂ^r` with coordinatewise conjugation and `λ_i = ε(e_i) = h(e_i, e_i) > 0`, and
  `Z(Σ_g) = Σ_i λ_i^{1−g}` (§5.4); conversely every `λ ∈ (0, ∞)^r` occurs, and two such algebras
  are isomorphic iff the multisets of `λ_i` agree;
- over `ℝ`, `A ≅ ℝ^p × ℂ^q` with conjugation on the `ℂ` factors (the identity on a `ℂ` factor
  makes `ε((ie)* (ie)) = −ε(e) < 0`), `ε` is `λ_i` on the `ℝ` factors and `μ_j · Re` on the `ℂ`
  factors with all `λ_i, μ_j > 0`, and `Z(Σ_g) = Σ_i λ_i^{1−g} + Σ_j 2 (μ_j/2)^{1−g}`.

Freed–Quinn's `λ_i²` is the present `λ_i`.

**Checks.**
- *Torus.* Over `ℝ`, `Z(T²) = p + 2q = dim_ℝ A`, as §5.3 requires.
- *A real `ℂ` factor.* For `G = ℤ/3` the real theory `DW_G` (§8.4) has `A = Z(ℝ[ℤ/3]) ≅ ℝ × ℂ`
  with `λ₁ = 1/9` and `μ₁ = 2/9`, giving `Z(Σ_g) = 9^{g−1} + 2 · 9^{g−1} = 3^{2g−1}`, which is
  `|Hom(π₁Σ_g, ℤ/3)|/3 = 3^{2g}/3`.
- *Non-unitary sign.* `ℝ` with `ε(1) = −1` (§5.4) has `λ₁ < 0` and admits no `*`-structure.

*Needs:* §§5.1–5.4; §3.1; Mathlib `StarRing`, `StarModule`, `IsReduced`,
`IsArtinianRing.equivPi`.

### Dependencies

Layers 1–3; §4.1; GeometricTopology §§1.3.1, 1.7, 1.7.2; Foams §0.8; Tau Ceti Frobenius
functionals and coalgebras.

## Layer 6: dimension two, unoriented

### 6.1 Extended Frobenius algebras

Define an **extended Frobenius algebra** over `k` (Turaev–Turner, Definition 2.5) as a commutative
Frobenius algebra `(A, ε)` with an involution `φ` of Frobenius algebras and an element `θ ∈ A` with
`φ(θ a) = θ a` for all `a` and `μ((φ ⊗ id)(δ(1))) = θ²`, and isomorphisms as Frobenius algebra
isomorphisms carrying `φ` and `θ` to `φ'` and `θ'`. Prove Turaev–Turner Lemma 2.8:
`μ((φ ⊗ id)(δ(a))) = θ² a` and `μ(δ(θ)) = θ³`.

**Checks.**
- *Odd truncated polynomials.* For odd `N` and `N` a square in `k`, `k[x]/(x^N)` with `φ = id` and
  `θ = √N x^{(N−1)/2}` is extended Frobenius (Turaev–Turner, Example 2.6), since
  `μ(δ(1)) = N x^{N−1}`.

*Needs:* §5.1.

### 6.2 Classification of two-dimensional unoriented TQFTs

Prove that `Bord_2^O` is generated, as a symmetric monoidal category, by the commutative Frobenius
object `S¹` of §5.2 (viewed unoriented), the Möbius band `θ : ∅ → S¹` and the mapping cylinder
`φ = C_c` of the reflection `c(z) = z̄`, subject to the relations of an extended Frobenius object,
using the classification of non-orientable compact surfaces with boundary (GeometricTopology §1.7)
and Dyck's relation `T² # ℝP² ≅ ℝP² # ℝP² # ℝP²`. Conclude that two-dimensional unoriented TQFTs
over `k` are equivalent to the groupoid of extended Frobenius algebras, by
`Z ↦ (Z(S¹), Z(φ), Z(θ))` (Turaev–Turner, Proposition 2.9, upgraded from isomorphism classes to an
equivalence of groupoids by §2.5).

- For the non-orientable closed surface `N_m` with `m` crosscaps, `Z(N_m) = ε(θ^m)`.
- The Klein bottle is the mapping torus of `c` (§1.7), so `ε(θ²) = LinearMap.trace φ` (§2.3).

**Checks.**
- *Odd truncated polynomials.* For the extended Frobenius algebra `k[x]/(x^N)` of §6.1 (`N ≥ 3`
  odd, `ε(x^{N−1}) = 1` and `ε(x^j) = 0` otherwise), `Z(ℝP²) = ε(θ) = 0` and
  `Z(K) = ε(θ²) = N = LinearMap.trace id`, as the Klein bottle formula requires.

*Needs:* §6.1; §§5.2–5.3; Layer 1; Layer 2; GeometricTopology §1.7.

### Dependencies

Layer 5; GeometricTopology §1.7.

## Layer 7: groupoid cardinality and local systems

### 7.1 Groupoid cardinality and isofibrations

Call a groupoid **essentially finite** when it has finitely many isomorphism classes and finite
automorphism groups; its cardinality is Tau Ceti's `TauCeti.groupoidMass`. Define an
**isofibration** of groupoids `p : X ⥤ Z`: for every `x` and isomorphism `p x ≅ z` there is an
isomorphism `x ≅ x'` mapping to it. The strict fibre `X_z` is Mathlib's `Functor.Fiber p z`, with
the morphisms over `𝟙 z`. Prove:

- fibres of an isofibration over isomorphic objects are equivalent;
- the **fibre formula** `|X| = Σ_{[z]} |X_z| / |Aut z|` for an isofibration with `Z` essentially
  finite and essentially finite fibres;
- the **pullback formula**: for isofibrations `p : X ⥤ Z`, `q : Y ⥤ Z` and the strict pullback
  `X ×_Z Y` (pairs with `p x = q y`, morphisms with `p f = q g`), the projection to `Z` is an
  isofibration with fibres `X_z × Y_z`, so `|X ×_Z Y| = Σ_{[z]} |X_z| |Y_z| / |Aut z|`.

**Checks.**
- *Disc over circle.* For the restriction `Loc_G(D²) ⥤ Loc_G(S¹)` (§7.2), the strict fibre over
  the system with holonomy `x` is empty for `x ≠ 1` and equivalent to a point for `x = 1` (an
  automorphism of an extension that is `1` on `S¹` is `1`, `D²` being connected), so the fibre
  formula reads `|Loc_G(D²)| = 1 · 1/|G|`, the term of `x = 1` with `Aut = G`.
- *Annulus over circle.* For `Loc_G(S¹ × [0, 1]) ⥤ Loc_G(S¹ × {0})` every strict fibre is
  equivalent to a point, and the fibre formula reads `1 = Σ_{[x]} 1/|C_G(x)|`, the class equation
  divided by `|G|`.
- *Isofibration needed.* The functor from the point to `SingleObj G`, `G ≠ 1`, is not an
  isofibration, and its strict fibre (a point) does not satisfy the fibre formula
  (`1 ≠ 1 · 1/|G|`).

*Needs:* Tau Ceti `TauCeti.groupoidMass`, `TauCeti.groupoidMass_eq_finsum`,
`CategoryTheory.Equivalence.groupoidMass_eq`, `TauCeti.groupoidMass_prod`,
`TauCeti.groupoidMass_sum`; Mathlib `CategoryTheory.Functor.Fiber`, `Groupoid`.

### 7.2 `G`-local systems

Define `Loc_G(X)` as in *Conventions*, the restriction functor `f^* : Loc_G(X) ⥤ Loc_G(X')` along
a continuous `f : X' → X`, and prove:

- for a path-connected `X` with base point `x`, `Loc_G(X)` is equivalent to the action groupoid of
  `G` acting by conjugation on `Hom(π₁(X, x), G)` (Mathlib `ActionCategory`), so `π₀ Loc_G(X)` is
  `Hom(π₁(X, x), G)/G` and the automorphism group of `ρ` is the centralizer of its image
  (Calegari–Freedman–Walker, Appendix A); with Tau Ceti's `TauCeti.groupoidMass_actionCategory`,
  `|Loc_G(X)| = |Hom(π₁(X, x), G)|/|G|`;
- `Loc_G(X ⊔ X') ≃ Loc_G(X) × Loc_G(X')`, and `Loc_G(∅)` is the point;
- `Loc_G(X)` is essentially finite when `X` has finitely many path components with finitely
  generated fundamental groups, in particular for a compact smooth manifold with or without
  boundary, which is of finite CW type (GeometricTopology §11.3 smooth triangulations, Tau Ceti's
  `TauCeti.IsTriangulable.finiteCWType`);
- restriction to a subspace `S ⊆ X` is an isofibration: an isomorphism `F|_S ≅ a` extends by `1`
  off `S` to an isomorphism `F ≅ F'`.

**Checks.**
- *Circle.* `π₀ Loc_G(S¹)` is the set of conjugacy classes of `G` and `|Loc_G(S¹)| = 1`.
- *Projective plane.* `|Loc_G(ℝP²)| = |{x : x² = 1}|/|G|`, which for `G = S₃` is `4/6`.

*Needs:* §7.1; Mathlib `FundamentalGroupoid`, `FundamentalGroup`, `SingleObj`, `ActionCategory`;
Tau Ceti `TauCeti.groupoidMass_actionCategory`, `TauCeti.IsTriangulable.finiteCWType`;
GeometricTopology §11.3.

### 7.3 Gluing local systems

For a bordism `W` and a closed hypersurface along which `W = A ∪_S B` (or for `A ≫ B` in `Bord_n`),
prove that restriction gives an isomorphism of groupoids
`Loc_G(A ∪_S B) ≅ Loc_G(A) ×_{Loc_G(S)} Loc_G(B)` (strict pullback). Route: thicken `A` and `B` by
the collars of the seam to an open cover with `A`, `B` and `S` as deformation retracts, apply Tau
Ceti's van Kampen theorem for fundamental groupoids `TauCeti.isPushout_fundamentalGroupoid`, and
map the pushout in `Grpd` to a pullback by `Functor · (SingleObj G)`. State the relative form with
boundary: for `W : M → N` and `W' : N → P`, restriction gives
`Loc_G(W ∪_N W') ≅ Loc_G(W) ×_{Loc_G(N)} Loc_G(W')` over `Loc_G(M) × Loc_G(P)`.

**Checks.**
- *Sphere from discs.* `Loc_G(S²) ≅ Loc_G(D²) ×_{Loc_G(S¹)} Loc_G(D²)`: both discs force trivial
  holonomy, and `|Loc_G(S²)| = 1/|G|`.

*Needs:* §§7.1–7.2; §1.3; Tau Ceti `TauCeti.isPushout_fundamentalGroupoid`; GeometricTopology §1.1.

### 7.4 Principal bundles and classifying maps

Define a principal `G`-bundle over `X` as a covering map `P → X` with a free right `G`-action
transitive on fibres, and prove:

- for `X` locally path connected and semilocally simply connected, the groupoid of principal
  `G`-bundles is equivalent to `Loc_G(X)`, through Tau Ceti's classification of covering spaces
  `TauCeti.CoveringSpace.monodromyEquivalence` and the equivalence between `G`-torsors and
  `SingleObj G`;
- for path-connected `X` of CW type, free homotopy classes of maps `X → BG` correspond to
  `π₀ Loc_G(X) = Hom(π₁(X, x), G)/G`, by Tau Ceti's
  `TauCeti.homotopicQuotientEquivMonoidHomConjQuotient`, `BG` being aspherical; every local system
  `P` has a classifying map `f_P : X → BG`, unique up to homotopy, and a `G`-equivariant
  classifying map `P → EG` covering it, any two of which are `G`-homotopic, `EG` being
  contractible (Tau Ceti, `TauCeti.ClassifyingSpace.Contractible`).

These are the identifications by which Calegari–Freedman–Walker and Freed–Quinn speak of bundles
and of maps to `BG`.

**Checks.**
- *Trivial group.* For `G = 1` there is one bundle on every `X`, and `BG` is contractible.

*Needs:* §7.2; Tau Ceti `TauCeti.CoveringSpace.monodromyEquivalence`, `TauCeti.classifyingSpace`,
`TauCeti.universalGSpace`, `TauCeti.homotopicQuotientEquivMonoidHomConjQuotient`,
`TauCeti.exists_mapOfEq`; GeometricTopology §11.3 (compact manifolds are of CW type).

### Dependencies

Layer 1 for gluing; Tau Ceti groupoid masses, fundamental groupoids, covering spaces and
classifying spaces.

## Layer 8: untwisted Dijkgraaf–Witten theory

Fix a finite group `G`, `n ≥ 1` and a field `k` of characteristic zero.

### 8.1 State spaces

For an object `Y` of `Bord_n^O` define `V_G(Y)` as the `k`-space of functions on `π₀ Loc_G(Y)`,
with basis the indicator functions `χ_α`, and the symmetric bilinear form
`⟨χ_α, χ_β⟩ = δ_{αβ}/|Aut α|` (Calegari–Freedman–Walker, Appendix A; Freed–Quinn, (2.11) with
the measure (2.1)). Prove
that it is nondegenerate, positive definite for `k = ℝ` (Hermitian positive definite over `ℂ`
with conjugation in the first argument), that `V_G(∅) = k`, that `V_G(Y ⊔ Y') ≅ V_G(Y) ⊗ V_G(Y')`
isometrically, and that a diffeomorphism `Y ≃ Y'` induces an isometry `V_G(Y) ≅ V_G(Y')`.

**Checks.**
- *Dimension.* `dim V_G(S¹)` is the number of conjugacy classes of `G`, and `dim V_G(S²) = 1`.

Over `𝕜 = ℝ` or `ℂ` this form, extended sesquilinearly, is the form `h_Y` of §3.1.

*Needs:* §7.2; §3.1; Mathlib `Module.Basis`, `LinearMap.BilinForm`, sesquilinear forms.

### 8.2 Relative partition functions

For a bordism `W : M → N`, write `r : Loc_G(W) ⥤ Loc_G(M) × Loc_G(N)` for restriction to the ends
`ι_in`, `ι_out`. Define, for `a ∈ Loc_G(M)`, `b ∈ Loc_G(N)`, the relative partition function
`Z_W(a, b) = |Loc_G(W)_{(a,b)}|`, the cardinality of the strict fibre of `r`: the sum over
isomorphism classes of extensions `β` of `(a, b)` over `W` of the inverse of the number of
automorphisms of `β` restricting to the identity on `∂W` (Calegari–Freedman–Walker, Appendix A).
For `A : ∅ → S` write `Z_G(A) = Σ_{[a]} Z_A(a) χ_{[a]} ∈ V_G(S)`. Prove:

- `Z_W(a, b)` depends only on the isomorphism classes of `a` and `b` (§7.1), is a nonnegative
  rational, and is positive iff `(a, b)` extends over `W`;
- for a closed `M`, `Z_G(M) = |Loc_G(M)| = Π_i |Hom(π₁(M_i), G)|/|G|` over the components `M_i`;
- for connected `W` with connected nonempty boundary, a base point `w ∈ ∂W`, and `a` read (§7.2)
  as a homomorphism `π₁(∂W, w) → G`, `Z_W(a)` is the number of homomorphisms
  `ρ : π₁(W, w) → G` with `ρ ∘ i_* = a`; relative automorphisms are trivial there, being `1` at
  `w`.
- Equivalent bordisms have equal relative partition functions.

**Checks.**
- *Solid torus.* `Z_{S¹ × D²}(a) = 1` if the meridian holonomy of `a` is trivial and `0` otherwise,
  `∂(S¹ × D²) = T²` being connected.
- *Ball.* `Z_{D^n}(a) = 1` for the trivial system on `S^{n−1}`, `n ≥ 2`.

*Needs:* §8.1; §§7.1–7.2; Layer 1.

### 8.3 The Dijkgraaf–Witten TQFT

Define `Z_G(W) : V_G(M) → V_G(N)` by
`Z_G(W)(f)([b]) = Σ_{[a] ∈ π₀ Loc_G(M)} Z_W(a, b) f([a]) / |Aut a|`, and prove that `W ↦ Z_G(W)`,
`Y ↦ V_G(Y)` is a symmetric monoidal functor `DW_G : Bord_n^O ⥤ ModuleCat k`, the untwisted
Dijkgraaf–Witten theory (Dijkgraaf–Witten; Freed–Quinn, Theorem 2.13 with `α̂ = 0`). Route:
cylinders have `Z_{Y×I}(a, a') = |Iso(a, a')|`, so `DW_G(𝟙) = 𝟙`; the gluing law follows from
§7.3 and the pullback formula of §7.1; disjoint unions from §7.2. Define the oriented theory as its
restriction to `Bord_n^SO`.

- **Gluing formula.** For `A, B : ∅ → S`, `Z_G(A ∪_S B̄) = ⟨Z_G(A), Z_G(B)⟩`
  (Calegari–Freedman–Walker, (3.2.1) and Appendix A).
- `DW_G` is natural in `G` for isomorphisms of groups, and `DW_1` is the trivial theory.

**Checks.**
- *Identity.* For `W = Y × [0, 1]` the formula gives
  `Z_G(W)(f)([b]) = Σ_{[a]} |Aut a| δ_{[a],[b]} f([a]) / |Aut a| = f([b])`.
- *`S³`.* `Z_G(S³) = ⟨Z_G(D³), Z_G(D³)⟩ = 1 · 1 / |G| = |Hom(1, G)|/|G|`.

*Needs:* §§8.1–8.2; §§7.1–7.3; Layers 1–2.

### 8.4 Unitarity and the real package

Prove that over `k = ℝ` (and over `ℂ`) `DW_G`, with the forms of §8.1, is a unitary TQFT (§3.1):
`Z_{W†}(b, a) = Z_W(a, b)`, so `Z_G(W†)` is the adjoint of `Z_G(W)`, and the monoidal isomorphisms
are isometric. Record the package consumed by PositivityOfUniversalPairings in the form used by
Calegari–Freedman–Walker (§3.2 and Appendix A), for `n = 3`: for every finite group `G` and every
closed, possibly disconnected surface `S`,

- a finite-dimensional real vector space `V_G(S)` with a positive-definite symmetric form, an inner
  product space through §3.1, with an orthogonal basis `χ_α` indexed by isomorphism classes of
  principal `G`-bundles on `S` (§7.4), `⟨χ_α, χ_α⟩ = 1/|Aut α|`;
- for every compact 3-manifold `A` with `∂A` identified with `S`, the vector `Z_G(A) ∈ V_G(S)`
  whose `α`-component is the groupoid cardinality of extensions of `α` over `A` relative to the
  boundary;
- the gluing formula `Z_G(A ∪_S B̄) = ⟨Z_G(A), Z_G(B)⟩`;
- the dictionary: for connected `S`, isomorphism classes of principal `G`-bundles are
  `Hom(π₁S, G)/G`, and `Aut α` is the centralizer of the image of a representative.

The entries of `Z_G(W)` in the bases `χ` are nonnegative rationals.

**Checks.**
- *Positivity, concretely.* For `S = S²`, `V_G(S²) = ℝ χ_triv` with `‖χ_triv‖² = 1/|G|`, and
  `Z_G(D³) = χ_triv`, so `‖Z_G(D³)‖² = Z_G(S³) = 1/|G| > 0`.

*Needs:* §8.3; Layer 3; §7.4.

### 8.5 Counting formulas

Define the **handlebody bordism** `H_g : ∅ → Σ_g` for `n = 3` as the `0`-handle `D³` with `g`
`1`-handles attached along disjoint pairs of discs in `S²` (GeometricTopology §1.3, handle
attachment), oriented by extending the orientation of `D³` (each pair of attaching discs chosen so
that this is possible), and set `Σ_g = ∂H_g` with its boundary orientation, the object used for
genus-`g` surfaces in §§8.5 and 11.2. Prove that `H_g` is homeomorphic to Tau Ceti's
`TauCeti.handlebody g` (GeometricTopology §9.1), so that the smooth Heegaard splittings used here
are those of GeometricTopology §9.1, and that `π₁(H_g)` is free of rank `g` with `π₁(Σ_g) → π₁(H_g)`
surjective.

Prove, for closed manifolds:

- `Z_G(S^n) = 1/|G|` for `n ≥ 2`, and `Z_G(S¹) = 1`;
- `Z_G(Y × S¹) = dim V_G(Y) = |π₀ Loc_G(Y)|`, which for connected `Y` is the number of
  `G`-conjugacy classes in `Hom(π₁ Y, G)`;
- `Z_G(T^n) = |Hom(ℤ^n, G)|/|G|`, the number of conjugacy classes of commuting `(n − 1)`-tuples;
- for `n ≥ 3` and connected `M, N`, `Z_G(M # N) = |G| Z_G(M) Z_G(N)`, from
  `π₁(M # N) = π₁M * π₁N` (Tau Ceti's van Kampen theorem and GeometricTopology §1.4);
- for `n = 3`, `Z_G(#_g S¹ × S²) = |G|^{g−1}` (Calegari–Freedman–Walker, Lemma B.2), and
  `‖Z_G(H_g)‖² = |G|^{g−1}`, the double `H_g ≫ H_g†` being `#_g S¹ × S²`.

**Checks.**
- *`S₃` and the 3-torus.* `Z_{S₃}(T³) = 48/6 = 8 = dim V_{S₃}(T²)`, the number of conjugacy
  classes of commuting pairs.
- *`S¹ × S²`.* `Z_G(S¹ × S²) = 1` for every `G`, both as `|Hom(ℤ, G)|/|G|` and as
  `dim V_G(S²)`.

*Needs:* §§8.2–8.4; §2.3; Tau Ceti `TauCeti.isPushout_fundamentalGroup`, `TauCeti.handlebody`;
GeometricTopology §1.3 (handle attachment), GeometricTopology §1.4, GeometricTopology §9.1 (for the
comparison with `TauCeti.handlebody g`).

### Dependencies

Layers 1–3 and 7.

## Layer 9: twisted Freed–Quinn theories

Fix a finite group `G`, `n ≥ 1` and a singular `n`-cocycle `ω̂` on `BG` with values in `ℝ/ℤ`,
representing `[ω] ∈ Hⁿ(BG; ℝ/ℤ)`, which Tau Ceti's
`TauCeti.classifyingSpaceSingularCohomologyIsoGroupCohomology` identifies with the group cohomology
`Hⁿ(G; ℝ/ℤ)`. All manifolds in this layer are oriented, and the theory is over `ℂ`.

### 9.1 Closed partition functions

For a closed oriented `n`-manifold `M`, with the homological orientation
`TauCeti.Manifold.Orientation.toHomologicalOrientation` of its smooth orientation, define
`Z_ω(M) = Σ_{[P] ∈ π₀ Loc_G(M)} exp(2πi ⟨f_P^*[ω], [M]⟩) / |Aut P|`, with `f_P` a classifying map
(§7.4) and the pairing Tau Ceti's `TauCeti.HomologicalOrientation.evalFundamentalClass`, well
defined by `TauCeti.HomologicalOrientation.evalFundamentalClass_eq_of_homotopic` (Dijkgraaf–Witten;
Freed–Quinn, (1.2) and (2.9)). Prove:

- for connected `M`, `Z_ω(M) = (1/|G|) Σ_{ρ ∈ Hom(π₁(M, x), G)} exp(2πi ⟨f_ρ^*[ω], [M]⟩)`;
- `Z_ω(M)` depends only on `[ω]`, `Z_0 = Z_G` of Layer 8, and `Z_ω(M̄) = conj Z_ω(M)`
  (`TauCeti.HomologicalOrientation.evalFundamentalClass_neg` and
  `TauCeti.Manifold.Orientation.toHomologicalOrientation_neg`);
- `Z_ω(M ⊔ M') = Z_ω(M) Z_ω(M')`.

**Checks.**
- *A nondegenerate class on the torus.* For `G = ℤ/2 × ℤ/2`, `n = 2` and `[ω]` the nonzero class
  whose commutator pairing is the nondegenerate alternating form `β`,
  `Z_ω(T²) = (1/4) Σ_{a,b} β(a, b) = 1`, while `Z_G(T²) = 4`.

*Needs:* §7.4; §8.5; Tau Ceti `TauCeti.Manifold.Orientation.toHomologicalOrientation`,
`TauCeti.Manifold.Orientation.toHomologicalOrientation_neg`, `TauCeti.HomologicalOrientation`,
`TauCeti.HomologicalOrientation.evalFundamentalClass`,
`TauCeti.HomologicalOrientation.evalFundamentalClass_eq_of_homotopic`,
`TauCeti.HomologicalOrientation.evalFundamentalClass_neg`,
`TauCeti.classifyingSpaceSingularCohomologyIsoGroupCohomology`.

### 9.2 Integration lines

For a closed oriented `(n − 1)`-manifold `Y` and a singular `n`-cocycle `α` on `Y` with values in
`ℝ/ℤ`, define the integration line `I_{Y,α}`: functions `ψ` on the singular fundamental cycles `y`
of `Y` with `ψ(y') = exp(2πi α(c)) ψ(y)` whenever `y' − y = ∂c`, with its canonical norm; and for a
compact oriented `n`-manifold `X` and an `n`-cocycle `α` on `X`, the element
`exp(2πi ∫_X α) ∈ I_{∂X, i^*α}`, defined from relative fundamental cycles of `(X, ∂X)`
(AlgebraicTopology §6.3), keeping track of degenerate chains (Freed–Quinn, Appendix B). Prove
Freed–Quinn Proposition B.1: functoriality under orientation-preserving diffeomorphisms,
`I_{−Y,α} ≅ conj I_{Y,α}`, additivity under disjoint union, the gluing law (B.2), Stokes' theorem
`exp(2πi ∫_{∂W} α) = 1` (B.3), and the trivialization `I_{Y,δβ} ≅ ℂ` from an `(n − 1)`-cochain `β`.

*Needs:* AlgebraicTopology §6.3 (homological orientation and relative fundamental classes); Tau
Ceti `TauCeti.HomologicalOrientation.fundamentalClass`; Mathlib singular chains,
`AddCircle.toCircle`.

### 9.3 Classical action and lines

For a principal `G`-bundle `Q → Y` over a closed oriented `(n − 1)`-manifold, define the line `L_Q`
of invariant sections of the functor from the groupoid of `G`-equivariant classifying maps
`Q → EG` (morphisms: homotopy classes rel ends of `G`-homotopies) to metrized lines,
`f ↦ I_{Y, f̄^*ω̂}`, with transition maps `exp(2πi ∫ h̄^*ω̂)`, and prove it has no holonomy
(Freed–Quinn, §1). For a bundle `P → X` over a compact oriented `n`-manifold define the action
`exp(2πi S_X(P)) ∈ L_{∂P}`, and prove Freed–Quinn Theorem 1.7: functoriality under bundle maps,
orientation reversal, additivity and the gluing law. The automorphism group of `P` acts on
`L_{∂P}`, and the action vanishes when this action is nontrivial.

*Needs:* §9.2; §7.4; Tau Ceti `TauCeti.universalGSpace` and its `G`-action.

### 9.4 The twisted TQFT

Define `E_ω(Y) = ⊕_{[Q]} L_Q^{Aut Q}` (the invariant sections of the line bundle over the groupoid
of bundles on `Y`) with the positive-definite Hermitian form `h_Y` (§3.1) weighted by `1/|Aut Q|`,
and for a bordism `X` the
vector `Z_X ∈ E_ω(∂X)` by Freed–Quinn (2.12), and prove Freed–Quinn Theorem 2.13 (functoriality,
orientation reversal, multiplicativity and the gluing law (2.17)). Turn these axioms into a functor:

- **Hom spaces.** The pairing `E_ω(Ȳ) ⊗ E_ω(Y) → ℂ` of Theorem 2.13's orientation axiom and
  multiplicativity give a natural isomorphism `E_ω(M̄ ⊔ N) ≅ Hom(E_ω(M), E_ω(N))`; define
  `DW_{G,ω}(W)` for `W : M → N` as the image of `Z_W`.
- **Cylinders.** `DW_{G,ω}(Y × [0, 1]) = id`: bundles on `Y × [0, 1]` are pulled back from `Y`
  (§7.4), the action of `Q × [0, 1]` with a classifying map pulled back from `Q` is the transition
  map of the constant homotopy (§9.3), which is the identity of `L_Q`, and the sum (2.12) then
  reduces to the computation of §8.3's *Identity* check.
- **Functor.** With these, Theorem 2.13's gluing law gives
  `DW_{G,ω}(W ≫ W') = DW_{G,ω}(W') ∘ DW_{G,ω}(W)`, multiplicativity gives `Functor.Monoidal`, and
  its compatibility with the swap of components gives `Functor.Braided`:
  `DW_{G,ω} : Bord_n^SO ⥤ ModuleCat ℂ` is a unitary oriented TQFT in the sense of §3.1, the twisted
  Dijkgraaf–Witten theory.

Prove:

- its closed partition functions are those of §9.1;
- `DW_{G,ω}` and `DW_{G,ω'}` are isomorphic unitary TQFTs when `ω̂` and `ω̂'` are cohomologous, an
  `(n − 1)`-cochain `β` with `ω̂' − ω̂ = δβ` giving the isomorphism through §9.2's trivializations;
- `DW_{G,0}` is isomorphic to the restriction of `DW_G` (Layer 8) to `Bord_n^SO`, complexified;
- `dim E_ω(Y)` is the number of isomorphism classes `[Q]` on which `Aut Q` acts trivially on `L_Q`.

*Needs:* §§9.1–9.3; Layer 3; Layer 8; §7.1.

### Dependencies

Layers 1–3, 7 and 8; AlgebraicTopology §6.3; Tau Ceti classifying spaces and fundamental classes.

## Layer 10: computations in dimensions two and three

### 10.1 The two-dimensional theory and the Frobenius–Mednykh formula

Prove that for `n = 2` the Frobenius algebra of `DW_G` (§5.3) is isomorphic to the centre of the
group algebra `Z(k[G])` with `ε(Σ a_g g) = a_1/|G|`, by `f ↦ Σ_g f(g) g` on class functions; the
pants product is convolution and the inner product is `(1/|G|) Σ_x f₁(x) f₂(x)` (Freed–Quinn,
Proposition 5.17). For `k` algebraically closed of characteristic zero, prove with the central
idempotents of `k[G]` that the handle element is `Σ_χ (|G|/χ(1))² e_χ`, and conclude the
Frobenius–Mednykh formula

`Z_G(Σ_g) = |Hom(π₁Σ_g, G)|/|G| = Σ_χ (|G|/χ(1))^{2g−2}`,

the sum over the irreducible characters (Freed–Quinn, (5.19); Mednykh).

- Over `ℂ`, `DW_G` is unitary (§8.4), and its commutative Frobenius `*`-algebra (§5.5) is
  `ℂ^r` with `λ_χ = ε(e_χ) = (χ(1)/|G|)²`, so the Frobenius–Mednykh formula is the case of §5.5's
  `Z(Σ_g) = Σ_χ λ_χ^{1−g}`.

**Checks.**
- *`S₃` in genus two.* `Z_{S₃}(Σ₂) = 6² + 6² + 3² = 81`, and indeed
  `|Hom(π₁Σ₂, S₃)| = 486 = 6 · 81`.
- *Genus one.* The formula at `g = 1` is the number of irreducible characters, equal to the number
  of conjugacy classes, `Z_G(T²)`.
- *Genus zero.* `Σ_χ (χ(1)/|G|)² = 1/|G|` by Tau Ceti's `TauCeti.sum_finrank_sq_eq_card`.

*Needs:* §§5.1–5.3, §5.5; Layer 8; Tau Ceti `TauCeti.SurfaceGroup.Orientable`,
`TauCeti.sum_finrank_sq_eq_card`,
`TauCeti.ClassFunction.basisOfIrreducibleCharacters`, the central idempotents of
`TauCeti.RepresentationTheory.CharacterTable.CentralIdempotent`; Mathlib `MonoidAlgebra`,
`Subalgebra.center`.

### 10.2 The unoriented two-dimensional theory

Prove that the extended Frobenius algebra (§6.1) of the unoriented two-dimensional `DW_G` is
`(Z(k[G]), φ, θ)` with `φ(g) = g⁻¹` and `θ = Σ_{x ∈ G} x²`, the vector of the Möbius band, and
conclude Mednykh's non-orientable formula

`Z_G(N_m) = |Hom(π₁N_m, G)|/|G| = Σ_χ ν(χ)^m (|G|/χ(1))^{m−2}`,

`ν` the Frobenius–Schur indicator (Tau Ceti `TauCeti.Representation.frobeniusSchurIndicator`,
`card_squareRoot_eq_sum_frobeniusSchurIndicator`).

**Checks.**
- *Projective plane.* `Z_{S₃}(ℝP²) = (1 + 1 + 2)/6 = 4/6`, the involutions and the identity of
  `S₃` divided by `6`.
- *Klein bottle.* `Z_G(K) = Σ_χ ν(χ)²` is the number of real-valued irreducible characters, and as
  the trace of `φ` (§6.2) it is the number of conjugacy classes `C` with `C = C⁻¹`.

*Needs:* §10.1; Layer 6; Tau Ceti `TauCeti.SurfaceGroup.Nonorientable`,
`TauCeti.Representation.frobeniusSchurIndicator` and the
`TauCeti.RepresentationTheory.CharacterTable.FrobeniusSchur.InvolutionCount` counts.

### 10.3 Three-dimensional state spaces and lens spaces

For `n = 3` prove:

- `V_G(Σ_g)` has basis `Hom(π₁Σ_g, G)/G`, and `ρ_{DW_G}` (§2.4) of `[f] ∈ Mod⁺(Σ_g)` permutes it:
  `χ_{[ρ]} ↦ χ_{[ρ ∘ f_*⁻¹]}`;
- `Z_G(Σ_g × S¹) = |Hom(π₁Σ_g, G)/G|`;
- for the lens space `L(p, q)`, `Z_G(L(p, q)) = |{x ∈ G : x^p = 1}|/|G|`, independent of `q`.

**Checks.**
- *Torus state space.* `dim V_{S₃}(T²) = 8`, the number of orbits of commuting pairs.
- *Untwisted theories do not separate lens spaces.* `L(5, 1)` and `L(5, 2)` are not homotopy
  equivalent, but `Z_G(L(5, 1)) = Z_G(L(5, 2))` for every finite `G`.
- *`S₃` values.* `Z_{S₃}(L(2, 1)) = 2/3`, `Z_{S₃}(L(3, 1)) = 1/2`, `Z_{S₃}(L(6, 1)) = 1`.

*Needs:* Layer 8; §2.4; §1.5; GeometricTopology §1.7.2; GeometricTopology §5.2 (lens spaces as Dehn
fillings, with `π₁ L(p, q) = ℤ/p`); Tau Ceti `TauCeti.LensSpace`.

### 10.4 Twisted theories in dimension two

For `n = 2` and `ω̂` a 2-cocycle, prove that `dim E_ω(S¹)` is the number of `ω`-regular conjugacy
classes: classes of `g` on which the character `h ↦ ω(g, h) − ω(h, g)` of the centralizer of `g`
is trivial. Route: by the last item of §9.4, `dim E_ω(S¹)` is the number of classes `[Q]` on which
`Aut Q` acts trivially on `L_Q`; a bundle `Q` on `S¹` is given up to isomorphism by the conjugacy
class of its holonomy `g`, with `Aut Q` the centralizer of `g`, and by the gluing law of §9.3 an
element `h` of the centralizer acts on the line `L_Q` by the action of the bundle on the torus with
holonomies `g` and `h`, which is `1` exactly when `ω(g, h) = ω(h, g)`. Freed–Quinn, §5, describes
this twisted 1 + 1-dimensional theory through the central extension of `G` determined by `ω̂`.

**Checks.**
- *Klein four.* For the nonzero class on `ℤ/2 × ℤ/2` only the identity is `ω`-regular, so
  `dim E_ω(S¹) = 1 = Z_ω(T²)`, agreeing with §9.1.

*Needs:* Layer 9; §5.3; §7.2.

### Dependencies

Layers 5, 6, 8 and 9; Tau Ceti character tables.

## Layer 11: applications to 3-manifolds

### 11.1 Separation by finite gauge theories

Prove, for every `n`: let `A, B : ∅ → S` be bordisms, `s` a point of `S` in the component `S'`,
`γ ∈ π₁(S', s)` with image `1` in `π₁(A, s)` and image `≠ 1` in `π₁(B, s)`, and suppose `π₁` of
the component of `B` containing `s` is residually finite. Then there is a finite group `G` with
`Z_G(A) ≠ Z_G(B)` in `V_G(S)`. Route: a homomorphism `θ` to a finite `G` detecting `γ` defines a
local system `β` on `B` (trivial on the other components) whose restriction `α` to `S` has
`Z_B(α) > 0` and does not extend over `A`, so `Z_A(α) = 0` (§8.2).

Deduce the three-dimensional form (Calegari–Freedman–Walker, Lemma 3.8, its Claim and (3.2.3)): for
compact orientable 3-manifolds `A, B` with boundary identified with a surface `S`, if an essential
simple closed curve `γ ⊂ S` bounds an embedded disc in `A` but not in `B`, then some finite `G` has
`Z_G(A) ≠ Z_G(B)`, by Dehn's lemma (GeometricTopology §8.1) and the residual finiteness of
fundamental groups of compact 3-manifolds (Hempel for Haken manifolds; for all compact 3-manifolds
through geometrization; GeometrizationAndItsConsequences §7.4). With §3.2, `Z_G(A ∪_S B̄) <
max(Z_G(A ∪_S Ā), Z_G(B ∪_S B̄))` for that `G`.

**Checks.**
- *Residual finiteness is used.* `γ` nontrivial in `π₁(B)` is not enough without it: a
  homomorphism to a finite group may kill `γ`, as every homomorphism from a group without
  nontrivial finite quotients does.

*Needs:* Layer 8; §3.2; Mathlib residually finite groups (`Group.ResiduallyFinite`); for the
three-dimensional form also GeometricTopology §8.1 and GeometrizationAndItsConsequences §7.4
(residual finiteness of fundamental groups of compact 3-manifolds).

### 11.2 Heegaard genus bounds

Exponents of `|G|` are integers (`zpow`), and `|G|^{g−1}` means `|G|^g/|G|`. Prove, for a closed
orientable 3-manifold `M = H_g ∪_φ H_g` presented as a smooth Heegaard splitting of genus `g` (two
copies of the handlebody bordism `H_g : ∅ → Σ_g` of §8.5 glued along a diffeomorphism `φ` of
`Σ_g`), and every finite `G`, that `Z_G(M) ≤ |G|^{g−1}`: by §3.2,
`Z_G(M) = ⟨Z_G(H_g), Z_G(H_g ≫ C_φ)⟩ ≤ ‖Z_G(H_g)‖² = |G|^{g−1}` (§8.5;
Calegari–Freedman–Walker, proof of Corollary B.3), `C_φ` being unitary (§3.1). Prove the
corresponding bound for the Heegaard genus, `Z_G(M) ≤ |G|^{heegaardGenus M}/|G|` for closed
connected orientable `M`, by
`|Hom(π₁M, G)| ≤ |G|^{rank π₁M}` and Tau Ceti's `TauCeti.rank_fundamentalGroup_le_heegaardGenus`.

**Checks.**
- *Sharpness.* `#_g S¹ × S²` has Heegaard genus `g` and `Z_G = |G|^{g−1}`, so the bound is attained.
- *Genus zero.* `S³` has genus `0` and `Z_G(S³) = 1/|G| = |G|^{0}/|G|`; with natural-number
  subtraction in the exponent the bound would read `1`.
- *Lens spaces.* For `L(p, q)`, genus `1`, the bound reads `|{x : x^p = 1}| ≤ |G|`.

*Needs:* §§8.4–8.5; §3.2; §1.5; GeometricTopology §9.1, GeometricTopology §9.2; Tau Ceti
`TauCeti.heegaardGenus`, `TauCeti.rank_fundamentalGroup_le_heegaardGenus`; Mathlib `Group.rank`.

### 11.3 The tower inequality

Let `C` be a compact connected 3-manifold with torus boundary and `S = S¹ × D²` a solid torus with
a gluing `C ∪ S ≅ S¹ × S²`, such that the meridian `μ` of `S` is nontrivial in `π₁(C)` and `π₁(C)`
is residually finite. Fix `G` given by §11.1 with `Z_G(S) ≠ Z_G(C)` and set `l = ‖Z_G(C)‖`. Prove
(Calegari–Freedman–Walker, proof of Theorem B.1, (B.0.1)–(B.0.2)):

- `‖Z_G(S)‖ = 1` and `⟨Z_G(C), Z_G(S)⟩ = Z_G(S¹ × S²) = 1`, hence `l > 1` by the equality case of
  Cauchy–Schwarz;
- for `C₁ = C`, closed manifolds `DC_i = C_i ∪ C̄_i` (the doubles), and `C_{i+1} = DC_i ∖ ω_i`
  for any embedded open solid torus `ω_i ⊂ DC_i` with smooth boundary,
  `Z_G(DC_i) ≥ l^{2^i}`. Route: `Z_G(DC_i) = ‖Z_G(C_i)‖²`, and
  `Z_G(DC_i) = ⟨Z_G(C_{i+1}), Z_G(S_{ω_i})⟩ ≤ ‖Z_G(C_{i+1})‖`, the double of a solid torus being
  `S¹ × S²`.

The inequality uses only the unoriented theory of Layer 8, so no orientation conventions on the
gluings enter.

*Needs:* §§11.1–11.2; §§8.4–8.5; §3.2.

### 11.4 Calegari–Freedman–Walker, Theorem B.1

Define `T(M)`, for a closed 3-manifold `M`, as the least number of 3-simplices of a finite abstract
simplicial complex whose realization is homeomorphic to `M` (GeometricTopology §11.2,
`TauCeti.IsTriangulable`). Prove: there are a constant `c > 0` and irreducible
(`TauCeti.IsSphereBoundsBall`) closed orientable 3-manifolds `M₁, M₂, …`, each with
`H_*(M_i; ℤ) ≅ H_*(S¹ × S²; ℤ)`, with `heegaardGenus M_i > c · T(M_i)` and `T(M_i) → ∞`
(Calegari–Freedman–Walker, Theorem B.1).

Call a knot `J` in the interior of a compact orientable 3-manifold `N` **good** when its exterior
`N ∖ int N(J)`, for `N(J)` a closed tubular neighbourhood of `J` taken in the boundaryless manifold
`int N` (GeometricTopology §1.5, sphere and disc bundles), is irreducible and has incompressible
boundary. The exterior is a compact manifold with boundary `∂N ⊔ ∂N(J)`, since it is closed in `N`
and `∂N(J)` is a closed two-sided hypersurface of `int N`; GeometricTopology §1.5 states this
directly only for closed `N`, such as `S¹ × S²`.
Goodness is the property used below; it is a consequence of Myers' stronger notion of an *excellent*
knot, whose exterior is irreducible, ∂-irreducible, anannular and atoroidal, contains a two-sided
properly embedded incompressible surface and is not a 3-ball
(CharacteristicSubmanifoldsOfThreeManifolds §8.1).

Route (the construction of the proof of Theorem B.1, with `M_i = DC_i`):

1. Choose a good knot `K ⊂ S¹ × S²` homotopic to `S¹ × pt`, with exterior `C` and `S = N(K)`, and a
   good knot `J ⊂ int C` representing a generator of `H₁(C; ℤ) ≅ ℤ`, obtained from an embedded loop
   by general position and then a homotopy, with exterior `P = C ∖ int N(J)`; with `N(J)` taken
   inside `int C`, `P` is also the exterior of the link `K ∪ J` in `S¹ × S²`. Both come from Myers'
   theorem that every nonempty compact properly embedded 1-manifold in a compact connected
   orientable 3-manifold with no 2-sphere boundary components is homotopic to an excellent one
   (CharacteristicSubmanifoldsOfThreeManifolds §8.2), applied to the knots `S¹ × pt ⊂ S¹ × S²` and
   the embedded loop in `C`, each a single circle and so nonempty. Then `C` is Haken
   (GeometricTopology §8.3), so `π₁(C)` is residually finite by Hempel's theorem for Haken
   manifolds (GeometrizationAndItsConsequences §7.4), and the meridian `μ` of `S` is nontrivial in
   `π₁(C)` since `∂C` is incompressible.
2. **Homology of `P`.** `P` is a homology `T² × [0, 1]`: `H_*(P; ℤ) ≅ H_*(T²; ℤ)`, and both
   inclusions `∂N(K) → P` and `∂N(J) → P` are isomorphisms on `H₁`, the meridian `μ_J` of `J`
   being `±μ`. Route: `μ` bounds a surface `Σ ⊂ C` generating `H₂(C, ∂C; ℤ) ≅ ℤ`; Lefschetz
   duality and `[J]` generating `H₁(C)` give `Σ · J = ±1`, so `Σ ∖ N(J)` makes `μ = ±μ_J` in
   `H₁(P)`; Mayer–Vietoris for `C = P ∪ N(J)` with `H₂(C) = 0` gives the rest.
3. Set `C₁ = C`, and take `ω_i` a tubular neighbourhood of a copy of `J` in a copy of `C` (or `C̄`)
   inside `DC_i`, so that `C_{i+1} = DC_i ∖ ω_i`. Then `DC_i` is a union of `2^i` copies of `C`,
   `C̄`, `P` and `P̄` glued along tori incompressible on both sides, hence irreducible by the gluing
   lemma of CharacteristicSubmanifoldsOfThreeManifolds §3.1, applied one gluing torus at a time,
   the remaining boundary tori staying incompressible (Calegari–Freedman–Walker, Remark 3.21, is
   its closed two-piece case).
4. Pin the longitude of `C_i` as the curve on `∂C_i` parallel to the removed knot: to `K` for
   `i = 1`, and to the copy of `J` removed to form `C_i` for `i > 1`. By step 2, Mayer–Vietoris and
   induction, each `C_i` has `H₁(C_i; ℤ) ≅ ℤ`, with the meridian of its boundary torus `0` and its
   longitude a generator, so each `DC_i` has the integral homology of `S¹ × S²`.
5. Fix a triangulation of `C` in which `N(J)` is a subcomplex, and pass to its second barycentric
   subdivision, so that `∂N(K)` and `∂N(J)` are full subcomplexes and `P` is triangulated by the
   complement. Every gluing in step 3 is the identity of `∂N(K)` or `∂N(J)`, so gluing these
   triangulations along full boundary subcomplexes gives simplicial complexes (not only
   Δ-complexes) realizing `DC_i`, and `T(DC_i) ≤ c'' · 2^i`.
6. §11.3 and §11.2 give `heegaardGenus DC_i − 1 ≥ 2^i log l / log |G|`, hence the bound with
   `c = log l / (c'' log |G|)`, and `T(DC_i) → ∞` since there are finitely many homeomorphism types
   with `T ≤ t` while the genus is unbounded.

**Checks.**
- *Homology is blind.* All `M_i` have the integral homology of `S¹ × S²`, of Heegaard genus `1`,
  so no homological invariant gives the lower bound.
- *Rank route.* The bound of step 6 also follows from `rank π₁(M_i) ≥ log_{|G|} |Hom(π₁ M_i, G)|`,
  which is what the Dijkgraaf–Witten count measures (§11.2).

*Needs:* §§11.1–11.3; GeometricTopology §1.5 (closed tubular neighbourhoods, and their exteriors
in a closed manifold), GeometricTopology §8.3 (Haken manifolds), GeometricTopology §9.2,
GeometricTopology §11.2 (triangulations of 3-manifolds); GeometrizationAndItsConsequences §7.4
(Hempel's residual finiteness for Haken manifolds); CharacteristicSubmanifoldsOfThreeManifolds §3.1
(the gluing lemma), CharacteristicSubmanifoldsOfThreeManifolds §8.1 (excellent knots),
CharacteristicSubmanifoldsOfThreeManifolds §8.2 (Myers' theorem); Tau Ceti `TauCeti.IsTriangulable`,
`TauCeti.IsSphereBoundsBall`, `TauCeti.heegaardGenus`; Mathlib singular homology (Mayer–Vietoris).

### Dependencies

Layers 3 and 8; GeometricTopology §1.5 and GeometricTopology Layers 8, 9 and 11;
GeometrizationAndItsConsequences §7.4; CharacteristicSubmanifoldsOfThreeManifolds §§3.1, 8.1 and
8.2.

## Downstream consumers

- **PositivityOfUniversalPairings** consumes the bordism categories of §1.4, the unitary TQFTs of
  §3.1, the Gram positivity of §3.2 (to state that vectors of a universal pairing with zero norm
  vanish in every unitary TQFT), the real Dijkgraaf–Witten package of §8.4 and the separation of
  §11.1 (Calegari–Freedman–Walker, §3.2 and Appendix A).
- **Foams** builds a combinatorial category of prefoams (Foams §0.3) whose oriented nilvalent
  prefoams model oriented surface cobordisms combinatorially; their comparison with `Bord_2^SO`
  through §5.2 is not made in this roadmap.
- **TuraevViroStateSum** and **ModularFunctorsAndAnomalyReconstruction** construct three-dimensional
  TQFTs on bordism categories of their own; Layers 1–3 supply the
  smooth oriented bordism category, the TQFT axioms and unitarity in a form they can consume.

## Scope and ownership

This roadmap owns the smooth unoriented and oriented bordism categories `Bord_n^O`, `Bord_n^SO` in
every dimension with their symmetric monoidal, rigid and dagger structures and mapping cylinders
(Layer 1); non-extended TQFTs valued in vector spaces over a field and their basic theory (Layer 2);
Hermitian and unitary TQFTs and the positivity of their partition functions (Layer 3); the
classification of compact 1-manifolds and of TQFTs in dimensions one and two, oriented and
unoriented (Layers 4–6); groupoid cardinality of isofibrations, `G`-local systems and their
gluing (Layer 7); the untwisted Dijkgraaf–Witten and twisted Freed–Quinn theories in every
dimension, with their unitarity and computations (Layers 8–10); and their applications to
3-manifolds, including Calegari–Freedman–Walker Theorem B.1 (Layer 11).

Already in the pinned libraries and not restated: Mathlib's monoidal, braided, symmetric and rigid
categories, `ModuleCat`, `FGModuleCat`, `Coalgebra.IsFrobenius` and singular manifolds; Tau Ceti's
Frobenius functionals, Frobenius coalgebras and handle elements, orientations and boundary
orientations, smooth embeddings, diffeotopies, groupoid masses, van Kampen theorems for fundamental
groups and groupoids, covering space classification, classifying spaces and their group cohomology,
fundamental classes, Heegaard genus and the rank bound, character tables, and the finite
projectivity of modules with a dual (the first step of §2.2).

Left to other roadmaps:

- GeometricTopology owns collars, gluing, connected sums, the classification of surfaces, mapping
  class groups of surfaces, Heegaard splittings and triangulations of 3-manifolds; TangentialBordism
  owns bordism groups and collared bordism witnesses with structure; TeichmullerGeometry §0.2 owns
  the comparison of paths and smooth isotopies in diffeomorphism groups.
- Foams §0.8 owns the finite-free theory of commutative Frobenius algebras over a commutative ring;
  Foams and KhovanovHomology own their combinatorial cobordism categories.
- GeometrizationAndItsConsequences §7.4 owns the residual finiteness of compact 3-manifold groups
  (Hempel for Haken manifolds, and in general through geometrization);
  CharacteristicSubmanifoldsOfThreeManifolds §3.1 owns the gluing lemma along incompressible
  surfaces, of which Calegari–Freedman–Walker, Remark 3.21, is the closed two-piece case, and
  CharacteristicSubmanifoldsOfThreeManifolds §§8.1–8.2 own excellent 1-manifolds and Myers'
  theorem. Both roadmaps belong to the family on the path to Agol's virtual Haken theorem and the
  Calegari–Freedman–Walker positivity theorem.
- PositivityOfUniversalPairings owns universal pairings in dimensions at most four, their
  positivity in dimensions at most two and, for oriented manifolds, in dimension three, and its
  failure in dimension four, and every statement about them in those dimensions.
  The positivity of the unoriented pairing in dimension three (Calegari–Freedman–Walker,
  Theorem 7.1) is a target of neither this roadmap nor PositivityOfUniversalPairings.
  Universal pairings in dimensions five and above (Kreck–Teichner) are not treated by this roadmap
  or by PositivityOfUniversalPairings.
- TQFTs whose input is a fusion, spherical, ribbon or modular tensor category (Turaev–Viro,
  Barrett–Westbury, Reshetikhin–Turaev) are not treated here; BraidedFusionAndModularData excludes
  them, and a series of dimension-three roadmaps treats them. Their overlaps with this
  roadmap are these.
  - TuraevViroStateSum constructs a category of oriented PL 3-bordisms with parametrized
    boundary, its disjoint union and symmetric monoidal comparisons, and a symmetric monoidal
    functor on it. Its category is the case `n = 3` of §§1.2–1.6 in the PL setting, with the same
    sign conventions (*Conventions*); its TQFT axioms are §2.1's. This roadmap is the
    general-dimension home of both: that roadmap can consume §§1.2–1.7 and §2.1 for `n = 3`
    through GeometricTopology §11.2.
  - TuraevViroCentreComparison and ReshetikhinTuraevSurgeryInvariants compare and construct TQFTs
    and invariants from tensor categories; they overlap only in consuming bordism categories and
    the TQFT axioms.
  - ModularFunctorsAndAnomalyReconstruction builds weighted cobordisms and mapping
    cylinders (its GeometricTopology §1.7.4) and unitary modular functors (its §4.3). Weighted
    (anomalous) bordisms are not treated here; its unitarity for modular functors specializes, for
    anomaly-free theories, to §3.1's.
  - CrossedModuleHomotopyStateSums builds homotopy quantum field theories with target a
    crossed module; for the crossed module `1 → G` and the trivial graded category its state spaces
    are indexed by maps to `BG` as in Layer 8, but HQFTs (theories on bordisms with maps to a target
    space) are not treated here, and Layer 8 is the untwisted Dijkgraaf–Witten theory obtained by
    summing over those maps.
  - FiniteGroupLatticeAnyons builds Kitaev's quantum double lattice model; its ground
    space on a closed surface has the dimension `|Hom(π₁Σ, G)/G|` of `V_G(Σ)` (§10.3), but lattice
    Hamiltonians and their comparison with Layer 8 are not treated here.
- GaugeQuiltFieldTheory owns its bundle-decorated connected bordism category (its Layer 0);
  Foams §2.11 owns the identification of its circle state spaces as Frobenius algebras.

Not treated here: extended and fully extended TQFTs and the cobordism hypothesis; spin, framed and
other tangential structures on bordism categories; TQFTs valued in categories other than vector
spaces (super vector spaces, chain complexes); invertible field theories and their classification
by bordism spectra.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/Monoidal/Category.lean`, `Braided/Basic.lean`, `Functor.lean`:
  `MonoidalCategory`, `SymmetricCategory`, `Functor.Monoidal`, `Functor.Braided`; Layers 1–2.
- `Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`: `ExactPairing`, `RigidCategory`,
  `rightDualIso`; §§1.7, 2.2.
- `Mathlib/CategoryTheory/Monoidal/Mon.lean`, `Comon_.lean`, `CommMon_.lean`: `MonObj`, `ComonObj`,
  `IsCommMonObj`; §5.1.
- `Mathlib/Algebra/Category/ModuleCat/Monoidal/*`, `Mathlib/Algebra/Category/FGModuleCat/Basic.lean`
  (`FGModuleCat.rightRigidCategory`); Layer 2.
- `Mathlib/RingTheory/Coalgebra/IsFrobenius.lean`: `Coalgebra.IsFrobenius`; §5.1. The
  `FrobeniusAlgebra` design proposed for Mathlib is followed in shape.
- `Mathlib/Geometry/Manifold/Bordism.lean`: `SingularManifold`, the bundled design followed in §1.1.
- `Mathlib/CategoryTheory/FiberedCategory/Fiber.lean`: `Functor.Fiber`; §7.1.
- `FundamentalGroupoid`, `FundamentalGroup`, `CategoryTheory.SingleObj`, `ActionCategory`; §7.2.
- `LinearMap.trace`, sesquilinear forms (`→ₗ⋆`), `LinearMap.SeparatingLeft`,
  `InnerProductSpace.Core`, `InnerProductSpace.ofCore`, `LinearMap.adjoint`, the inner product on
  `TensorProduct` (`Mathlib/Analysis/InnerProductSpace/TensorProduct.lean`), `Matrix.PosSemidef`;
  Layers 2–3.
- `Group.rank`, `Group.ResiduallyFinite`, `MonoidAlgebra`, `Subalgebra.center`; Layers 10–11.
- `Mathlib/AlgebraicTopology/SingularHomology/Basic.lean`:
  `AlgebraicTopology.singularHomologyFunctor`;
  `Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`: `AbstractSimplicialComplex`; §11.4.

### From Tau Ceti

- `TauCeti/Geometry/Manifold/Orientation/Basic.lean`, `Pullback.lean`, `Preserving.lean`,
  `Glue.lean`: `TauCeti.Manifold.Orientation`, `.neg`, `.pullback`, `.glue`,
  `TauCeti.Manifold.IsOrientationPreservingAt`; Layer 1.
- `TauCeti/Geometry/Manifold/Boundary/InducedOrientation.lean`: `TauCeti.boundaryOrientation`;
  `TauCeti.isManifold_boundary`; §1.2.
- `TauCeti/Geometry/Manifold/SmoothEmbedding/Basic.lean`: `TauCeti.SmoothEmbedding`; §1.2.
  `TauCeti/Geometry/Manifold/HomologyCobordism.lean`: `TauCeti.IsHomologyCobordism`, whose shape
  §1.2 follows.
- `TauCeti/Geometry/Manifold/Boundary/Collar/Existence.lean`: `TauCeti.nonempty_smoothCollar`;
  `TauCeti/Geometry/Manifold/Boundary/Pushout.lean`: `TauCeti.BoundaryPushout`;
  `TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.lean`: `TauCeti.BoundaryPushout.chartedSpace`,
  `TauCeti.BoundaryPushout.isManifold`, the gluing of two manifolds along their whole boundaries;
  §1.3.
- `TauCeti.Diffeotopy`, `TauCeti.Diff` (`TauCeti/Geometry/Diffeomorphism/Group.lean`); §1.5.
- `TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Dualizable.lean`:
  `ModuleCat.finite_projective_of_hasRightDual`, `ModuleCat.finite_projective_of_hasLeftDual`,
  `ModuleCat.exactPairingDual`; §2.2.
- `TauCeti/Algebra/Algebra/Frobenius/Basic.lean`: `LinearMap.IsFrobeniusFunctional`;
  `TauCeti/Algebra/Algebra/Frobenius/Coalgebra/Basic.lean`: `LinearMap.frobeniusCoalgebra`,
  `TauCeti.existsUnique_frobeniusCoalgebra`; `.../Coalgebra/Handle.lean`: `Coalgebra.handleElem`,
  `Coalgebra.iterate_handleOp_one`; `.../Frobenius/Matrix.lean`:
  `Matrix.isSymmetricFrobeniusFunctional_traceLinearMap`; Layers 5–6.
- `TauCeti/CategoryTheory/Groupoid/Mass.lean`: `TauCeti.groupoidMass`, `groupoidMass_eq_finsum`,
  `CategoryTheory.Equivalence.groupoidMass_eq`, `groupoidMass_prod`, `groupoidMass_sum`,
  `groupoidMass_actionCategory`, `groupoidMass_singleObj`; Layer 7.
- `TauCeti/AlgebraicTopology/FundamentalGroupoid/Pushout.lean`:
  `TauCeti.isPushout_fundamentalGroupoid`; §7.3. `TauCeti.isPushout_fundamentalGroup`; §8.5.
- `TauCeti/AlgebraicTopology/UniversalCover/Classification/Monodromy/Equivalence.lean`:
  `TauCeti.CoveringSpace.monodromyEquivalence`; §7.4.
- `TauCeti/AlgebraicTopology/ClassifyingSpace/Basic.lean`: `TauCeti.classifyingSpace`,
  `TauCeti.universalGSpace`; `.../Contractible.lean`; `.../MapsToAspherical.lean`:
  `TauCeti.homotopicQuotientEquivMonoidHomConjQuotient`, `TauCeti.exists_mapOfEq`;
  `.../Cohomology.lean`: `TauCeti.classifyingSpaceSingularCohomologyIsoGroupCohomology`;
  §§7.4, 9.1.
- `TauCeti/AlgebraicTopology/Cohomology/FundamentalClass.lean`:
  `TauCeti.HomologicalOrientation.evalFundamentalClass`, `evalFundamentalClass_eq_of_homotopic`,
  `evalFundamentalClass_neg`; `TauCeti.HomologicalOrientation.fundamentalClass`; Layer 9.
- `TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Smooth.lean`:
  `TauCeti.Manifold.Orientation.toHomologicalOrientation`, `toHomologicalOrientation_neg`; §9.1.
- `TauCeti/RepresentationTheory/CharacterTable/Completeness.lean`: `TauCeti.sum_finrank_sq_eq_card`,
  `TauCeti.ClassFunction.basisOfIrreducibleCharacters`; `.../CentralIdempotent`;
  `.../FrobeniusSchur/InvolutionCount.lean`: `card_squareRoot_eq_sum_frobeniusSchurIndicator`;
  `TauCeti.Representation.frobeniusSchurIndicator`; Layer 10.
- `TauCeti/LowDimTopology/Heegaard/Splitting.lean`, `FundamentalGroup.lean`:
  `TauCeti.HeegaardSplitting`, `TauCeti.heegaardGenus`,
  `TauCeti.rank_fundamentalGroup_le_heegaardGenus`; §§11.2, 11.4.
- `TauCeti/LowDimTopology/Handlebody/Basic.lean`: `TauCeti.handlebody`; §8.5.
- `TauCeti.IsTriangulable`, `TauCeti.IsTriangulable.finiteCWType`; §§7.2, 11.4.
- `TauCeti/Geometry/Manifold/Irreducible.lean`: `TauCeti.IsSphereBoundsBall`;
  `TauCeti/Geometry/Manifold/Basic.lean`: `TauCeti.IsClosedConnectedManifold`; `TauCeti.Orientable`;
  `TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`:
  `AbstractSimplicialComplex.Realization`; §11.4.
- `TauCeti/GroupTheory/SurfaceGroup/Basic.lean`: `TauCeti.SurfaceGroup.Orientable`,
  `TauCeti.SurfaceGroup.Nonorientable`;
  `TauCeti/AlgebraicTopology/UniversalCover/LensSpace/Basic.lean`: `TauCeti.LensSpace`; Layer 10.
- `TauCeti/Geometry/Manifold/Boundary/OneDimensional.lean`; a Check of §4.1.

### From TauCetiRoadmap.GeometricTopology

- §1.1 (smooth collars, existence and uniqueness), §1.3 (gluing along the boundary, independence of
  collars, associativity, exterior collars, bicollars of the seam), §1.3.1 (Morse functions on
  triads), §1.4 (connected sum), §1.5 (closed tubular neighbourhoods in a boundaryless manifold,
  and their exteriors in a closed one), §1.7
  (classification of compact surfaces, orientable and not, with boundary), §1.7.2 (mapping class
  groups, cutting), §3.1 (`Diff(M)`), §5.2 (Dehn filling, lens spaces), §8.1 (Dehn's lemma), §8.3
  (Haken manifolds), §9.1 (handlebodies, Heegaard splittings and their existence), §9.2 (Heegaard
  genus), §11.2 (triangulations of 3-manifolds), §11.3 (smooth triangulations, so compact manifolds
  have finite CW type).

### From TauCetiRoadmap.TangentialBordism

- §2.4 (collared bordism witnesses, gluing, cylinders) and §3.1 (the bordism quotient), for the
  comparison item of §1.2.

### From TauCetiRoadmap.TeichmullerGeometry

- §0.2 (paths in `Diff(M)` and smooth isotopies), for §1.5.

### From TauCetiRoadmap.Foams

- §0.8 (finite free commutative Frobenius algebras, trace-to-coalgebra correspondence, handle
  element), for §5.1.

### From TauCetiRoadmap.AlgebraicTopology

- §6.3 (homological orientations and relative fundamental classes of manifolds with boundary), for
  §9.2.

### From TauCetiRoadmap.GeometrizationAndItsConsequences

- §7.4: residual finiteness of the fundamental group of every compact 3-manifold, with Hempel's
  theorem for Haken manifolds (Hempel 1987) stated separately, and for all compact 3-manifolds
  through geometrization (§11.1). §11.4 uses only the Haken case.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

- §§8.1–8.2, Myers' theorem: every nonempty compact properly embedded 1-manifold in a compact
  connected orientable 3-manifold with no 2-sphere boundary components is homotopic to an excellent
  one, whose exterior is irreducible, ∂-irreducible, anannular and atoroidal; §11.4 uses only that
  the exterior is irreducible with incompressible boundary, for the two knots `K` and `J`, each a
  single circle.
- §3.1, the gluing lemma: gluing compact connected irreducible 3-manifolds along incompressible
  boundary components gives an irreducible 3-manifold in which the gluing surfaces and the other
  incompressible boundary components are incompressible; Calegari–Freedman–Walker, Remark 3.21, is
  its closed two-piece case (§11.4).

## References

- M. Atiyah, *Topological quantum field theories*, Publ. Math. IHÉS 68 (1988), 175–186; §2 (the
  axioms and their first consequences).
- L. Abrams, *Two-dimensional topological quantum field theories and Frobenius algebras*,
  J. Knot Theory Ramifications 5 (1996), 569–587 (the main theorem).
- J. Kock, *Frobenius Algebras and 2D Topological Quantum Field Theories*, LMS Student Texts 59,
  Cambridge University Press, 2004; §1.3 (TQFTs, 1.3.32), §1.4
  (generators, relations and the normal form 1.4.16 of `2Cob`), Lemma 2.4.5 (Frobenius algebra
  homomorphisms are isomorphisms), §3.2 (monoidal natural transformations), Theorem 3.3.2 (the
  classification), Theorem 3.6.19 (`2Cob` is free on a commutative Frobenius object).
- V. Turaev and P. Turner, *Unoriented topological quantum field theory and link homology*,
  Algebr. Geom. Topol. 6 (2006), 1069–1093, arXiv:math/0506229; Definition 2.5, Example 2.6,
  Lemma 2.8, Proposition 2.9.
- J. Lurie, *On the classification of topological field theories*, Current Developments in
  Mathematics 2008, 129–280, arXiv:0905.0465; §1.1, Proposition 1.1.8 (finite dimensionality and
  duality), Example 1.1.9 (the one-dimensional case).
- R. Dijkgraaf and E. Witten, *Topological gauge theories and group cohomology*, Comm. Math. Phys.
  129 (1990), 393–429 (finite gauge groups and their cohomological twists).
- D. S. Freed and F. Quinn, *Chern–Simons theory with finite gauge group*, Comm. Math. Phys. 156
  (1993), 435–472, arXiv:hep-th/9111004; §1, (1.2), Theorem 1.7, (2.1), (2.9), (2.11), (2.12),
  Theorem 2.13, Proposition 5.17
  and (5.19), §5 (the twisted 1 + 1-dimensional theory), Appendix B and Proposition B.1.
- D. Calegari, M. H. Freedman and K. Walker, *Positivity of the universal pairing in 3 dimensions*,
  J. Amer. Math. Soc. 23 (2010), 107–188, arXiv:0802.3208; §3.2 ((3.2.1)–(3.2.4), Lemma 3.8),
  Appendix A, Appendix B (Theorem B.1, Lemma B.2, Corollary B.3 and its proof).
- A. D. Mednykh, *Determination of the number of nonequivalent coverings over a compact Riemann
  surface*, Soviet Math. Dokl. 19 (1978), 318–320.
- J. Milnor, *Topology from the Differentiable Viewpoint*, University Press of Virginia, 1965;
  Appendix (classification of 1-manifolds).
- J. Milnor, *Lectures on the h-cobordism theorem*, Princeton, 1965; §1.
- V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter, 1994; Chapter III (Hermitian
  and unitary TQFTs).
- R. Myers, *Excellent 1-manifolds in compact 3-manifolds*, Topology Appl. 49 (1993), 115–127.
- J. Hempel, *Residual finiteness for 3-manifolds*, in *Combinatorial group theory and topology*,
  Ann. of Math. Stud. 111 (1987), 379–396.
