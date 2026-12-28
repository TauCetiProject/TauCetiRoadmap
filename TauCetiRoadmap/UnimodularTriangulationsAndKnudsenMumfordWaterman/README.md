# Roadmap: unimodular triangulations and the Knudsen–Mumford–Waterman theorem

**Summary.** A lattice polytope is the convex hull of finitely many points of a lattice `L` in a
finite-dimensional real vector space, such as `ℤ^d` in `ℝ^d`. A lattice simplex is unimodular when
its edge vectors generate all lattice vectors parallel to it; for a full-dimensional simplex this
says that its normalized volume `d! vol` is `1`, the volume being scaled so that a fundamental
domain of `L` has volume `1`. In
dimension three and more many lattice polytopes have no triangulation into unimodular simplices:
Reeve's tetrahedra contain no lattice points but their vertices and have normalized volume as
large as one likes. The theorem of Knudsen, Mumford and Waterman, proved for the semistable
reduction theorem in Kempf–Knudsen–Mumford–Saint-Donat's *Toroidal embeddings I*, says that
dilation repairs this.

The headline theorems are these.

- *The Knudsen–Mumford–Waterman theorem.* For every lattice polytope `P` there is `c ≥ 1` such
  that for every `m ≥ 1` the dilate `c m P` has a regular unimodular triangulation. Regular
  (coherent) means that the triangulation is the projection of the lower faces of a lifting of its
  vertices to heights.
- *Index reduction.* If a lattice triangulation of a full-dimensional lattice polytope has all
  its simplices of normalized volume at most `V ≥ 2`, then for some `c` the triangulation dilated
  by `c` has a refinement with all normalized volumes below `V`, regular when the given one is
  regular; when `V` is prime, every positive multiple of `(d + 1)!` is such a factor `c`.
- *Canonical triangulations.* For every ordered lattice simplex `Δ` and `c ≥ 1`, slicing `c Δ`
  by the hyperplanes on which a sum of consecutive barycentric coordinates is an integer gives a
  regular triangulation whose simplices have the edge lattice of `Δ`; for a triangulation with
  ordered vertices these glue, so a (regular) unimodular triangulation of `P` gives one of every
  `c P`.
- *Low dimension and integer decomposition.* Every lattice polytope of dimension at most two has
  a regular unimodular triangulation, and every lattice triangulation of it using all its lattice
  points is unimodular. A polytope with a unimodular triangulation has the integer decomposition
  property: every lattice point of `k P` is a sum of `k` lattice points of `P`.

A form of the Knudsen–Mumford–Waterman theorem for complexes of rational cones is already proved
in an outside Lean project (see Scope). The content here is the lattice-polytope theory around
it, on Mathlib's simplicial complexes; the theorem is its capstone, stated for polytopes.

The roadmap builds on Mathlib's full lattices, geometric simplicial complexes, convex hulls and
indices of subgroups, on Tau Ceti's images of simplicial complexes under piecewise affine
injections and on its integral lattices of toric geometry, whose ranges are shown to be full
lattices so that every theorem here applies to them, and on the Kuhn cells of the roadmap
TopologicalCombinatorics, which are the canonical triangulations of dilated standard simplices.

Layer 1 treats the index of a lattice simplex, the standard lattice `ℤ^d` and Tau Ceti's integral
lattices, Layer 2 regular and full triangulations and lattice polygons, Layer 3 canonical
triangulations of dilations and integer decomposition, and Layer 4 index reduction through box
points and the Knudsen–Mumford–Waterman theorem.

## Conventions

- Points are in a real vector space `E` with a lattice `L : Submodule ℤ E`. The theorems assume
  `[L.IsFullLattice ℝ]`, Mathlib's `Submodule.IsFullLattice`: `L` is finitely generated, every
  `ℤ`-linearly independent family in `L` is linearly independent over `ℝ`, and `L` spans `E` over
  `ℝ`. Then `E` is finite-dimensional (`Submodule.IsFullLattice.finiteDimensional`), and a
  `ℤ`-basis of `L` is an `ℝ`-basis of `E` (`Module.Basis.extendOfIsFullLattice`), in whose
  coordinates `L` is `ℤ^d`. No topology on `E` is used. Throughout, `d` is `Module.finrank ℝ E`, and
  a set `P` is full-dimensional when `affineSpan ℝ P = ⊤`; for a convex set in `ℝ^d` this is
  `(interior P).Nonempty` (`Convex.interior_nonempty_iff_affineSpan_eq_top`). The definitions take
  `L` as an argument and make sense for every `ℤ`-submodule. Points of `L` are called lattice
  points.
- The standard instance is `ℤ^d` in `Fin d → ℝ`: `latticePoints d` is the `ℤ`-span of the standard
  basis `Pi.basisFun ℝ (Fin d)`, a full lattice by `Submodule.IsFullLattice.span_range_basis`, and
  its elements are the vectors with integer coordinates, the range of the coordinatewise inclusion
  `intCoe d` of `Fin d → ℤ` (1.3). On it each definition below is the coordinate notion for
  `ℤ^d ⊆ ℝ^d`: membership in `latticePoints d` is having integer coordinates, and the index is the
  relative index computed in `Fin d → ℤ` (1.3). Checks and Examples are stated in coordinates on
  this instance.
- Tau Ceti's toric library describes a lattice as an integral lattice
  `TauCeti.Toric.IsIntegralLattice i` for an additive map `i : N →+ V`; its range is a full
  lattice (1.4), so every theorem here applies to it.
- A lattice polytope (`IsLatticePolytope L P`) is the convex hull of a finite subset of `L`; the
  empty set is one. Dilation is the pointwise scalar action `(c : ℝ) • P` for `c : ℕ`; `0 • P` is
  `{0}` for nonempty `P`.
- For a finite set `s`, `directionLattice L s` is the group `L ⊓ vectorSpan ℝ s` of lattice vectors
  parallel to `s`, `edgeLattice L s` the group generated by the vectors of `L` that are differences
  of two points of `s`, both subgroups of `E`, and `latticeIndex L s` the relative index
  `(edgeLattice L s).relIndex (directionLattice L s)`. For `s ⊆ L` and a full lattice `L` the edge
  lattice lies in the direction lattice and has the same rank, so the index is a positive
  integer; the index is intrinsic to the affine span of `s`, so a lower-dimensional simplex is
  measured in its own lattice. If a point of `s` is not in `L` the index can be `0`, Mathlib's value
  for an infinite index (`{0, 1/2}` in `ℝ` with `L = ℤ`). For an affinely independent
  `s = {v 0, …, v d}` of `d + 1` lattice points the direction lattice is all of `L`, the edge
  vectors `v i − v 0` form a `ℤ`-basis of the edge lattice, and Mathlib's
  `AddSubgroup.relIndex_eq_natAbs_det` gives `latticeIndex L s = |det(v 1 − v 0, …, v d − v 0)|`,
  the determinant taken in a `ℤ`-basis of `L`: the normalized volume of the literature. The empty
  set and singletons have index `1`.
- A lattice triangulation of `P` (`IsLatticeTriangulation L K P`) is a Mathlib geometric simplicial
  complex `K : Geometry.SimplicialComplex ℝ E` with finitely many faces, vertices in `L` and
  underlying space `K.space = P`. It is unimodular (`IsUnimodular L K`) when every face has index
  `1`. It is full when its vertices are all the lattice points of `P`.
- `IsRegularTriangulation K` asks for heights `ω` such that every face `s` is a strict lower face:
  some affine `g` equals `ω` on `s` and is strictly below `ω` at every other vertex of `K`. This is
  the notion of Haase–Paffenholz–Piechnik–Santos (§1.1, equations (1.1)–(1.2)), which puts
  weights on all lattice points of `P`: given such weights, the vertices of `K` outside a cell lie
  strictly above its affine function, because a vertex of `K` in the convex hull of a face is a
  vertex of that face; conversely, lattice points that are not vertices may be given heights above
  the piecewise affine function of `K`.
- The closed star of a face `F` of `K` is the set of faces `s` with `F ∪ s` a face of `K`.
- A non-degenerate box point of a finite set `F` (`IsNondegenerateBoxPoint L F x`) is a lattice
  point `x = Σ μ_y y` (`y ∈ F`, `Σ μ_y = 1`) with no `μ_y` an integer. When `F` is affinely
  independent, the classes of lattice points of its affine span modulo its edge lattice are the box
  points of the literature, and a non-degenerate box point of `F` exists only when its index is at
  least `2`.
- Ordered simplices and Kuhn cells. `simplexGrid`, `kuhnVertex` and `kuhnCells` are copied
  verbatim from TopologicalCombinatorics §1.1: the grid points of the `c`-th subdivision of the
  standard `k`-simplex are the `x : Fin (k + 1) → ℤ` with `x i ≥ 0` and `Σ x i = c`, and a Kuhn
  cell is a base point with an order `σ` of the `k` steps `e_j − e_(j+1)`. For
  `v : Fin (k + 1) → E`, the canonical cells `canonicalCells v c` are the images of the Kuhn cells
  under `x ↦ Σ x i • v i`, and `canonicalFaces v c` their nonempty subsets. In the partial sums
  `z_j = x_0 + ⋯ + x_j` a Kuhn cell is a Freudenthal simplex `z, z + e_(σ 0), …`, so the canonical
  cells are cut out by the hyperplanes on which a sum `x_i + ⋯ + x_j` of consecutive barycentric
  coordinates is an integer (Haase–Paffenholz–Piechnik–Santos, Definition 4.9 and Lemma 4.10).
- For a family `w : Fin n → E` listing the vertices of `K` without repetition,
  `sortedVertices w s` lists the points of `s` in the order of their indices, and
  `canonicalRefinement K w c` is the union over the faces `s` of `K` of
  `canonicalFaces (sortedVertices w s) c`.

## Layer 1: Lattice simplices

### 1.1 Empty segments and triangles are unimodular

Prove `latticeIndex_eq_one_of_card_le_three`: if `s` is a set of at most three points and the
only lattice points in its convex hull are the points of `s` (so the points of `s` are lattice
points), then `latticeIndex L s = 1`. The dimension `d` is arbitrary and `s` need not be affinely
independent. (Proved here; the planar case is the statement behind
Haase–Paffenholz–Piechnik–Santos, Proposition 1.1.)

Route. For at most one point both lattices are trivial. Two points `a ≠ b`: if `b − a = n u` with
`u ∈ L` and `n ≥ 2`, then `a + u` is a lattice point of the segment; so `b − a` is primitive in `L`,
and a primitive vector generates the vectors of `L` on its line, which form an infinite cyclic group
because `L` is `ℤ^d` in suitable coordinates. Three collinear points: the segment between the outer
two has exactly three lattice points, which are therefore equally spaced by a primitive vector, and
the previous case applies. Three affinely independent points `a, b, c`: let `u = b − a`,
`w = c − a`. Every vector `z` of `L` in the direction plane is `z = α u + β w` with real `α, β`;
then `z − ⌊α⌋ u − ⌊β⌋ w = α' u + β' w` with `0 ≤ α', β' < 1` is in `L`, so `p = a + α' u + β' w` is
a lattice point of the parallelogram `a, b, c, b + c − a`. If `α' + β' ≤ 1`, `p` lies in the
triangle, so `p ∈ {a, b, c}` and `α' = β' = 0`. Otherwise the point reflection `x ↦ b + c − x`,
which maps `L` to `L`, sends `p` to a lattice point of the triangle with coordinates
`(1 − α', 1 − β')`, both positive and below `1`, which is none of `a, b, c`: impossible. So `z` is
an integer combination of `u` and `w`, and the edge lattice is the direction lattice. *Needs:*
Mathlib `convexHull`, `vectorSpan`, `AddSubgroup.relIndex_eq_one`.

**Checks.**
- Reeve's tetrahedron with vertices `(0, 0, 0)`, `(0, 0, 1)`, `(0, 1, 0)`, `(q, 1, 1)` contains no
  lattice points but its four vertices and has index `q` (the determinant of the three edge
  vectors from the origin is `q` up to sign): the bound three on the number of points cannot be
  raised.
- The triangle `(0, 0), (2, 0), (0, 1)` has index `2` and contains the lattice point `(1, 0)`; the
  emptiness hypothesis cannot be dropped.

### 1.2 The index of a face divides the index of the simplex

Prove `latticeIndex_dvd_of_subset`: if `s` is an affinely independent set of lattice points and
`t ⊆ s`, then `latticeIndex L t` divides `latticeIndex L s`. (Haase–Paffenholz–Piechnik–Santos,
§4.3, the natural inclusion of the box points of a face into those of the simplex; proved here.)

Route. The inclusion of `directionLattice t` into `directionLattice s` induces a homomorphism
of the quotients by the edge lattices. It is injective: a vector of `L` parallel to `t` that is
an integer combination `Σ n_i (v_i − v_0)` of edge vectors of `s` (with `v_0 ∈ t` when `t` is
nonempty) has, by affine independence, `n_i = 0` for `v_i ∉ t`, so it lies in the edge lattice of
`t`. Both quotients are finite (equal ranks), so the order of the first divides the order of the
second by Lagrange's theorem. For `t` empty both sides of the claim are trivial.
*Needs:* Mathlib `AddSubgroup.relIndex`, `AffineIndependent`.

**Checks.**
- Without affine independence the claim fails: in `ℝ` the set `{0, 1, 2}` has index `1`, its
  subset `{0, 2}` index `2`.
- The tetrahedron with vertices `(0, 0, 0)`, `(1, 0, 0)`, `(0, 1, 0)`, `(1, 1, 2)` has index `2`
  and its face `{(0, 0, 0), (1, 1, 2)}` (edge vector `(1, 1, 2)`, primitive) has index `1`.

### 1.3 The standard lattice

Prove `coe_latticePoints`: the elements of `latticePoints d` are the vectors with integer
coordinates, `(latticePoints d : Set (Fin d → ℝ)) = Set.range (intCoe d)`. Prove
`latticeIndex_latticePoints`: for a finite `s ⊆ Fin d → ℝ`, `latticeIndex (latticePoints d) s` is
the relative index, in `Fin d → ℤ`, of the group generated by the integer vectors `z` with
`intCoe d z ∈ s -ᵥ s` in the group of the integer vectors `z` with `intCoe d z ∈ vectorSpan ℝ s`.
So on `latticePoints d` the lattice polytopes, lattice triangulations, indices, unimodularity and
box points of this roadmap are the coordinate notions for `ℤ^d ⊆ ℝ^d`. (Proved here.)

Route. The first claim is Mathlib's `Module.Basis.mem_span_iff_repr_mem` for the basis
`Pi.basisFun ℝ (Fin d)`, whose coordinates are the entries of a vector. For the second, `intCoe d`
is injective, so by `AddSubgroup.relIndex_map_map_of_injective` the right side is the relative
index of the images of the two groups in `Fin d → ℝ`. The image of the closure is the closure of
the image (`AddMonoidHom.map_closure`), and by the first claim the image of the generating set is
`(s -ᵥ s) ∩ latticePoints d`; the image of the second group is
`latticePoints d ⊓ vectorSpan ℝ s`, again by the first claim. *Needs:* Mathlib
`Module.Basis.mem_span_iff_repr_mem`, `AddSubgroup.relIndex_map_map_of_injective`,
`AddMonoidHom.map_closure`.

**Checks.**
- For `s = {(0, 0), (2, 0)}` in `ℝ²` the edge lattice is generated by `(2, 0)` and the direction
  lattice is `ℤ × {0}`, in `latticePoints 2` and in `ℤ²` alike: index `2` in both forms.
- For `s = {0, 1/2}` in `ℝ` (`d = 1`) no difference of two points of `s` other than `0` is an
  integer, so the edge lattice is trivial while the direction lattice is `ℤ`: both forms give `0`,
  Mathlib's value of an infinite index.

### 1.4 Integral lattices are full lattices

Prove `isFullLattice_range_of_isIntegralLattice`: if `i : N →+ V` is an integral lattice in the
sense of Tau Ceti (`TauCeti.Toric.IsIntegralLattice i`: `N` is a free and finitely generated
`ℤ`-module and `i` exhibits the real vector space `V` as `ℝ ⊗[ℤ] N`), then its range
`LinearMap.range i.toIntLinearMap` is a full lattice in `V` over `ℝ`. So every theorem of this
roadmap applies to the lattices of Tau Ceti's toric library. (Proved here.)

Route. Choose a `ℤ`-basis `b` of `N`; its index type is finite because `N` is finitely generated.
Tau Ceti's `TauCeti.Toric.IsIntegralLattice.range_eq_span` writes the range as the `ℤ`-span of the
`ℝ`-basis `h.isBaseChange.basis b` of `V`, and the `ℤ`-span of a finite `ℝ`-basis is a full lattice
(`Submodule.IsFullLattice.span_range_basis`). Conversely, the inclusion of a full lattice `L` into
`E` is an integral lattice: `L` is free and finite over `ℤ` (`Submodule.IsLattice.free`,
`Submodule.IsLattice.finite`), and `TauCeti.Toric.isIntegralLattice_of_basis` applies to a `ℤ`-basis
`b` of `L` and the `ℝ`-basis `b.extendOfIsFullLattice ℝ` of `E`, which agree by
`Module.Basis.extendOfIsFullLattice_apply`. *Needs:* Tau Ceti `TauCeti.Toric.IsIntegralLattice`,
`TauCeti.Toric.IsIntegralLattice.range_eq_span`; Mathlib `Submodule.IsFullLattice.span_range_basis`.

**Checks.**
- The coordinatewise inclusion `intCoe d` is an integral lattice (Tau Ceti's
  `TauCeti.Toric.isIntegralLattice_intCast d`), and its range is `latticePoints d` (1.3).
- Injectivity of `i` is not enough: `(a, b) ↦ a + b √2` from `ℤ²` to `ℝ` is injective, but its
  range `ℤ + ℤ √2` is not a lattice, since `1` and `√2` are linearly independent over `ℤ` and not
  over `ℝ`; the map is not an integral lattice, since `ℝ ⊗[ℤ] ℤ²` has dimension `2`.

### Examples

Unimodular simplices are the faces of the standard simplex and their images under affine maps
preserving `ℤ^d`; Reeve's tetrahedra are empty and not unimodular for `q ≥ 2`.

### Dependencies

Mathlib; Tau Ceti's integral lattices (1.4).

## Layer 2: Regular and full triangulations

### 2.1 Regular refinements

Prove `isRegularTriangulation_of_refines`: let `K` be regular and `K'` a complex with finitely
many faces, and let `ω'` be heights such that every face `s'` of `K'` lies in the convex hull of
some face `s` of `K` and is a strict lower face, for `ω'`, of the vertices of `K'` lying in the
convex hull of `s`. Then `K'` is regular. (The lemma on regular refinements quoted by
Haase–Paffenholz–Piechnik–Santos in the proof of Theorem 4.11; proved here.)

Route. Let `ω` be heights for `K` and `φ` the function on `K.space` that is affine on each face
and equals `ω` at the vertices. For a face `σ` of `K` with supporting affine `g₀` (equal to `ω` on
`σ`, below `ω` at the other vertices), `φ − g₀` vanishes on `conv σ` and is positive on the rest
of `K.space`: at `y = Σ μ_v v` in a face `τ`, `φ(y) − g₀(y) = Σ μ_v (ω(v) − g₀(v))`, which vanishes
only if every `v` with `μ_v > 0` lies in `σ`. For each face `s'` of `K'` choose `σ` and `g₁` as in
the hypothesis. The vertices of `K'` lie in `K.space`, since `{x}` is a face. Put
`h = φ + ε ω'` on them and `g = g₀ + ε g₁`. Then `g = h` on `s'`; at a vertex of `K'` in
`conv σ` outside `s'`, `h − g = ε (ω' − g₁) > 0`; at a vertex outside `conv σ`,
`h − g ≥ δ − ε |ω' − g₁| > 0` once `ε` is below `δ / max |ω' − g₁|`, where `δ` is the least value
of `φ − g₀` there. There are finitely many faces and vertices of `K'`, so one `ε` serves for all.
*Needs:* Mathlib `Geometry.SimplicialComplex`, `AffineMap`.

**Checks.**
- The strict inequality in `IsRegularTriangulation` matters: with `≤` every complex would be
  regular (`ω = 0`, `g = 0`). The complex of seven triangles on `1 = (0, 0)`, `2 = (4, 0)`,
  `3 = (0, 4)`, `4 = (1, 1)`, `5 = (2, 1)`, `6 = (1, 2)`, namely `456`, `125`, `154`, `236`, `265`,
  `314`, `346`, is not regular: the conditions at the vertices `4`, `5`, `6` for the faces `125`,
  `236`, `314` read `ω₄ − (ω₁ − ω₂)/4 − ω₅ > 0`, `ω₅ − (ω₂ − ω₃)/4 − ω₆ > 0` and
  `ω₆ − (ω₃ − ω₁)/4 − ω₄ > 0`, and their sum is `0 > 0`.

### 2.2 Full regular triangulations

Prove `exists_regular_full_triangulation`: every lattice polytope `P` has a regular lattice
triangulation whose vertices are exactly the lattice points of `P`.
(Haase–Paffenholz–Piechnik–Santos, Lemma 2.1 (1) and (2): strongly pulling all lattice points of
`P`, starting from the trivial subdivision, gives a full triangulation, and each pulling step
preserves regularity.)

Route. Let `A = P ∩ L`, a finite set with convex hull `P`: in the coordinates of a `ℤ`-basis of
`L`, which is an `ℝ`-basis of `E` (`Module.Basis.extendOfIsFullLattice`), `L` is `ℤ^d` and `P` is
bounded. Let `|·|` be the Euclidean norm in these coordinates, and lift `a ∈ A` to height
`ω(a) = |a|² + ε t(a)`. For a fixed `a`, the affine function `x ↦ 2⟨a, x⟩ − |a|²` equals `|x|²` at
`a` and is below it by `|x − a|²` elsewhere, so for small `ε` every `{a}` is a strict lower face:
every lattice point is a vertex. Choose `t` with `Σ λ_a t(a) ≠ 0` for the affine dependence `λ` of
each of the finitely many minimal affinely dependent subsets of `A`, and then `ε > 0` avoiding the
finitely many values where `Σ λ_a ω(a) = 0`. The lifted points of a lower face lie on the graph of
an affine function, against which every affine dependence sums to `0`; so no lower face contains
an affinely dependent set, and the lower faces are simplices. Projected to `E` they are the
faces of a simplicial complex with space `P` (the description of regular subdivisions in
Haase–Paffenholz–Piechnik–Santos, §1.1), regular by construction. Alternatively follow the
pulling proof of Lemma 2.1 step by step. *Needs:* Mathlib `Geometry.SimplicialComplex`,
`convexHull`, `AffineIndependent`.

### 2.3 Lattice polygons

Prove `isUnimodular_of_finrank_le_two`: if `P` is a lattice polytope whose direction space has
dimension at most two, then every lattice triangulation of `P` whose vertices are all the lattice
points of `P` is unimodular, and `P` has a regular unimodular lattice triangulation.
(Haase–Paffenholz–Piechnik–Santos, Proposition 1.1 and the remark before it.)

Route. A face `s` of such a triangulation is affinely independent inside the affine span of `P`,
so it has at most three points. A lattice point `x` of `conv s` is a vertex, so `{x}` is a face and
`conv {x} ∩ conv s = conv ({x} ∩ s)` forces `x ∈ s`. Hence 1.1 applies to every face. The second
claim is the first applied to the triangulation of 2.2. *Needs:* 1.1, 2.2; Mathlib
`Geometry.SimplicialComplex.convexHull_inter_convexHull`.

**Checks.**
- The full triangulations of the square `[0, 2]²`, with nine lattice points, have `8` triangles,
  all of normalized area `1`, while the triangulation with only the four corners and one diagonal
  has two triangles of normalized area `4` each: a lattice triangulation that misses lattice points
  need not be unimodular.
- In dimension three both claims fail: Reeve's tetrahedron (1.1) with `q ≥ 2` has only the
  trivial lattice triangulation, which is full and of index `q`.

### Examples

Every lattice segment and every lattice polygon; the square `[0, 2]²`.

### Dependencies

Layer 1; Mathlib.

## Layer 3: Canonical triangulations of dilations

### 3.1 The canonical triangulation of a dilated simplex

Prove `exists_canonical_triangulation`: for affinely independent lattice points `v 0, …, v k` and
`c ≥ 1`, there is a regular lattice triangulation of `c • conv {v 0, …, v k}` whose faces are the
canonical faces `canonicalFaces v c`, and every canonical cell has the same edge lattice and the
same index as `{v 0, …, v k}`. (Haase–Paffenholz–Piechnik–Santos, Definition 4.9 and Lemma 4.10;
the equal index is the remark after Definition 4.9 and the equal edge lattice Lemma 4.24 (1);
regularity by the weights of the proof of Theorem 2.4.)

Route. The map `x ↦ Σ x i • v i` is an affine isomorphism from the hyperplane `Σ x i = c` onto the
affine span of `c Δ`, carrying the scaled standard simplex onto `c Δ`; it is injective because
the `v i` are affinely independent. So it suffices to treat the Kuhn cells, which triangulate the
scaled standard simplex by TopologicalCombinatorics §1.1: their union is the simplex and two of
them meet in a common face. In the partial sums `z_j = x_0 + ⋯ + x_j` (`j < k`) the scaled
standard simplex is `0 ≤ z_0 ≤ ⋯ ≤ z_(k−1) ≤ c`, the Kuhn cells are the Freudenthal simplices
`z, z + e_(σ 0), …, z + e_(σ 0) + ⋯ + e_(σ (k−1))` with integer `z`, and they are the closures of
the regions of the arrangement of the hyperplanes `z_j ∈ ℤ`, `z_j − z_i ∈ ℤ`, that is
`x_i + ⋯ + x_j ∈ ℤ` (Lemma 4.10). Regularity: the weight `Σ_(i ≤ j) (x_i + ⋯ + x_j)²` is affine
on each cell, since every grid point of a cell lies on one of two consecutive hyperplanes of each
family, and it is strictly convex across every wall, which lies in a hyperplane of some family
(the proof of Theorem 2.4).
Index: the consecutive vertices of a cell differ by the images `v j − v (j+1)` of the steps, each
`j < k` once, so the edge lattice of a cell is the group generated by the `v j − v (j+1)`, which
is the edge lattice of `Δ`; the direction spaces are equal, hence so are the indices.
*Needs:* TopologicalCombinatorics §1.1 (the copied definitions and the triangulation property);
Mathlib `AffineIndependent`, `convexHull`, `Geometry.SimplicialComplex`.

**Checks.**
- There are `c^k` cells; for `k = 2`, `c = 2` and `Δ` the unit triangle these are the four
  triangles cut out by the three midlines.
- For `k = 1` and `c = 0` there is no cell (every step leaves the grid `{(0, 0)}`), while
  `0 • Δ = {0}`: the hypothesis `c ≥ 1` cannot be dropped.
- For `Δ = conv {(0, 0), (1, 0), (1, 2)}` (index `2`) and `c = 2` the four cells have index `2`
  each, and their normalized areas add up to `8 = 2² · 2`.

### 3.2 Gluing over a triangulation

Prove `exists_canonicalRefinement`: let `K` be a lattice triangulation of `P`, `w` a list of its
vertices without repetition and `c ≥ 1`. The canonical refinement `canonicalRefinement K w c` is
the set of faces of a lattice triangulation of `c • P`, which is regular when `K` is regular and
unimodular when `K` is unimodular. (Haase–Paffenholz–Piechnik–Santos, Theorem 4.11 (1)–(3) and
Theorem 4.8.)

Route. On a face `G` of `c s`, where the barycentric coordinates outside `G` vanish, the sums of
consecutive coordinates of `s` become sums of consecutive coordinates of `G` in the induced
order, since an interval of the order of `s` meets `G` in an interval of the order of `G`. So by
the description of 3.1 the canonical triangulation of `c s` restricts on `c G` to the canonical
triangulation of `c G`; it depends only on the order of the vertices of `G`, which `w` fixes once
for all faces. Two canonical faces `A ⊆ c s`, `B ⊆ c t` meet inside `c conv (s ∩ t)`, where both
restrict to the canonical triangulation of `c (s ∩ t)`, so they meet in a common face; the
underlying space is `c • K.space = c • P`. Regularity: for each interval `I` of the order of `w`
let `φ_I` be the function on `c • P`, affine on each `c s`, equal to `0` at `c v` for `v ∈ I` and
to `1` at the other vertices; on `c s` with integer barycentric coordinates `x` (summing to `c`),
`φ_I = 1 − Σ_(v ∈ I ∩ s) x_v / c`, and `I ∩ s` is an interval of the order of `s`, every interval of
`s` arising this way. So `ω' = Σ_I φ_I²` restricted to `c s` is a positive combination of the
squares of the consecutive sums plus an affine function, and the argument of 3.1 makes the
canonical triangulation of `c s` regular for `ω'`. The dilation `c K` (Tau Ceti's `map` of `K`
under `x ↦ c x`) is regular with the heights `ω(x / c)`, and 2.1 applied to `c K` and `ω'` gives
regularity. Unimodularity is the index statement of 3.1 together with 1.2 for the faces of cells.
*Needs:* 1.2, 2.1, 3.1; Tau Ceti `Geometry.SimplicialComplex.map`,
`Geometry.SimplicialComplex.space_map`.

**Checks.**
- The canonical triangulation depends on the order, which is why one global order is used. For
  the tetrahedron with vertices `v 0, …, v 3` and `c = 2` there are `8` cells: four corner
  tetrahedra and four tetrahedra around one diagonal of the central octahedron, whose vertices
  are the sums `v i + v j`. In the order `v 0, v 1, v 2, v 3` the diagonal joins `v 0 + v 2` and
  `v 1 + v 3`; in the order `v 0, v 2, v 1, v 3` it joins `v 0 + v 1` and `v 2 + v 3`.

### 3.3 Integer decomposition

Prove `exists_sum_eq_of_isUnimodular`: if `K` is a unimodular lattice triangulation of `P`, then
for every `k : ℕ` every lattice point of `k • P` is a sum of `k` lattice points of `P`.
(Haase–Paffenholz–Piechnik–Santos, §1.2.2, stated; proved here.)

Route. For `k = 0`, `0 • P` is empty or `{0}` and the empty sum is `0`. For `k ≥ 1` and a lattice
point `x` of `k P`, `x / k` lies in `conv s` for a face `s = {v_0, …, v_j}` of `K`; write
`x = Σ k λ_i v_i` with `λ` convex. The vector `x − k v_0 = Σ_(i ≥ 1) k λ_i (v_i − v_0)` of `L` is
parallel to `s`, hence in its edge lattice since `latticeIndex L s = 1`, so by affine independence
the `k λ_i` (`i ≥ 1`) are integers, and so is `k λ_0 = k − Σ_(i ≥ 1) k λ_i`. These are nonnegative
integers summing to `k`, and `x` is the sum of `k λ_i` copies of each `v_i`. *Needs:* Mathlib
`AddSubgroup.relIndex_eq_one`, `AffineIndependent`.

**Checks.**
- Unimodularity cannot be dropped: for Reeve's tetrahedron with `q = 2` the point `(1, 1, 1)`
  lies in its double but is not a sum of two of its four lattice points (the vertices).

### Examples

Dilates of the standard simplex and of the unit square; the `c`-th dilate of a unimodular
triangle cut into `c²` triangles by the three families of lattice lines parallel to its edges.

### Dependencies

Layers 1 and 2; TopologicalCombinatorics §1.1; Tau Ceti's images of simplicial complexes.

## Layer 4: Index reduction and the Knudsen–Mumford–Waterman theorem

### 4.1 Index reduction in the stars of box points

Prove `exists_refinement_latticeIndex_lt`: let `K` be a lattice triangulation of a
full-dimensional lattice polytope `P` with vertices listed by `w`, and let `F i` (`i < N`) be faces
of `K`, each with a non-degenerate box point, such that no face of `K` contains `F i ∪ F j` for
`i ≠ j`. For every positive multiple `c` of `(d + 1)!` there is a lattice triangulation `K'` of
`c • P`, regular when `K` is regular, such that every face of `K'` lies in `c • conv s` for a
face `s` of `K`, the canonical faces of `c s` are faces of `K'` for every face `s` of `K` outside
the closed stars of all the `F i`, and every full-dimensional simplex of `K'` lying in
`c • conv s` for a face `s` of the closed star of some `F i` has index smaller than that of `s`.
(Haase–Paffenholz–Piechnik–Santos, Lemma 4.15, Lemma 4.16 and Corollary 4.18.)

Route. One face first (Lemma 4.16). Let `F` have `k + 1` vertices and box point
`m = Σ m_i v_i` with `0 < m_i < 1` on `F` and height `h = Σ m_i`, an integer with `1 ≤ h ≤ k`.
Since `(k + 1) ∣ c`, in each full-dimensional `Δ ⊇ F` of the star the sets
`A_j = j s_F + (c − j(k + 1)) Δ` and `B_j = m + j s_F + (c − h − j(k + 1)) Δ`, with `s_F` the sum of
the vertices of `F`, are lattice dilates of `Δ` and are nested,
`c Δ = A_0 ⊇ B_0 ⊇ A_1 ⊇ ⋯ ⊇ A_(c/(k+1))`, because `0 < m_i < 1`. Their parts over the faces of
`Δ` missing a vertex of `F` bound Cayley polytopes: over such a face `G`, missing the vertex `p`,
the copies of `G` in `A_j`, `B_j` and `A_(j+1)` lie on the parallel hyperplanes `x_p = j`,
`x_p = j + m_p` and `x_p = j + 1`, in the barycentric coordinates `x` of `c Δ` (sum `c`).
Heights constant on each copy, increasing from the innermost copy outwards, each much larger
than the next inner one, give this subdivision of `c` times the closed star as a regular
refinement (with the inner copy lower, the piecewise affine function is a maximum of affine
functions across the walls between Cayley polytopes over different facets), constant on `c`
times its boundary; refining it with heights inducing canonical triangulations on all copies
gives `T_m`. Lemma 4.15: a triangulation of the Cayley polytope of two dilates of an ordered
simplex that restricts to their canonical triangulations is unimodular in the lattice generated by
the two levels (the join of two faces from the two levels is reduced, by induction on the
dimension, to `0/1` vectors with increasing supports, whose determinant is `0` or `±1`). Over
`G` that lattice is generated by the edge lattice of `G` and one vector of `p`-coordinate `m_p`
(between `A_j` and `B_j`) or `1 − m_p` (between `B_j` and `A_(j+1)`), while the edge lattice of
`Δ` is generated by that of `G` and `v_q − v_p` (`q ≠ p`), of `p`-coordinate `−1`. So, with `V`
the index of `Δ`, each full-dimensional simplex of `T_m` has index `m_p V` or `(1 − m_p) V`, both
positive and below `V` because `0 < m_p < 1`. On the boundary of the star `T_m`
is canonical, and the heights there are only the canonical ones. Several faces (Corollary 4.18):
when no face contains `F i ∪ F j`, the closed stars meet only in their boundaries, where all the
`T_(m_i)` are canonical; outside the stars take the canonical refinement of 3.2. Together these
heights `ω'` are one function on the lattice points of `c • P`, and `K'` consists of the lower
faces of `ω'` over the vertices in each `c • conv s`, `s ∈ K`; these agree on common faces, since
they depend only on `ω'` there, so `K'` is a triangulation whatever `K` is. When `K` is regular,
`K'` is regular by 2.1 applied to `c K` and `ω'`. *Needs:* 1.2, 2.1, 3.1, 3.2; Mathlib
`Geometry.SimplicialComplex`.

### 4.2 Index reduction

Prove `exists_regular_latticeIndex_lt`: if `K` is a lattice triangulation of a
full-dimensional lattice polytope `P` with every index at most `V`, and `V ≥ 2`, then for some
`c ≥ 1` the dilate `c • P` has a lattice triangulation `K'` with every index smaller than `V`,
every face of `K'` lying in `c • conv s` for a face `s` of `K`, and `K'` regular when `K` is
regular. (Haase–Paffenholz–Piechnik–Santos, Theorem 4.19, with Lemmas 4.24 and 4.25.)

Route. Order the vertices, fix a positive multiple `c₀` of `(d + 1)!`, and let `Δ_1, …, Δ_N` be the
full-dimensional simplices of index `V`. Call two ordered simplices A-equivalent when they have
the same edge lattice and the same set of differences of consecutive vertices (Lemma 4.24: every
cell of the canonical triangulation of `c Δ`, listed so that consecutive vertices differ by the
edge vectors `v (j+1) − v j` of `Δ`, is A-equivalent to `Δ`, as in the index part of 3.1). Step
`i` applies 4.1 to the current triangulation of `c₀^(i−1) P`, its vertices listed (for `i ≥ 2`)
by increasing value of the function that is affine on each face of the previous triangulation's
dilate and equals, at each dilated vertex, that vertex's position in the previous list. On a
dilated face with vertices `u_0, …, u_k` in the previous order, at positions `p_0 < ⋯ < p_k`, it
is `Σ_j p_j x_j / c₀` in barycentric coordinates `x`; it increases strictly along each canonical
cell in the order just described, so every canonical cell is listed in that order. After step
`i − 1` every simplex of index `V` lies in `c₀^(i−1) Δ_l` for some `l ≥ i` and is A-equivalent to
`Δ_l`: by the last two conclusions of 4.1 simplices in the stars lose index, and outside them the
canonical refinement keeps A-equivalence classes (Lemma 4.24). Choose a box point `m` of one of
these simplices in `c₀^(i−1) Δ_i` and translate it to the others along their A-equivalence. The
carriers (minimal faces on which the translates are non-degenerate) have closed stars covering
all these simplices, and no face contains two distinct carriers (Lemma 4.25, whose proof compares
the flats of the type-A dicings of two A-equivalent simplices in a common simplex). So 4.1 applies
and removes every simplex of index `V` inside `c₀^i Δ_i` while creating none. After `N` steps
`c = c₀^N` works; faces of lower dimension have index dividing that of a full-dimensional simplex
(1.2), and the triangulation is pure because `P` is convex and full-dimensional. Each step refines
the `c₀`-fold dilate of the previous triangulation and is regular when that one is (4.1), so the
last one refines `c₀^N K` and is regular when `K` is. *Needs:* 1.2,
3.1, 3.2, 4.1.

**Checks.**
- `V ≥ 2` cannot be weakened: for a unimodular `K` and `V = 1` the conclusion would ask for
  indices `0`, while every face of a lattice triangulation of a nonempty polytope has index at
  least `1`.

### 4.3 The prime case

Prove `exists_regular_latticeIndex_lt_of_prime`: if `K` is a lattice triangulation of a
full-dimensional lattice polytope `P` with every index at most a prime `V`, then for every
positive multiple `c` of `(d + 1)!` the dilate `c • P` has a lattice triangulation `K'` with
every index smaller than `V`, every face of `K'` lying in `c • conv s` for a face `s` of `K`, and
`K'` regular when `K` is regular. (Haase–Paffenholz–Piechnik–Santos, Lemma 4.21, Corollaries 4.22
and 4.23.)

Route. Box points of a full-dimensional lattice simplex `Δ` of index `V` form the group
`G = L / edgeLattice L Δ`, of order `V`, each element having a unique representative vector `(μ_i)`
of fractional barycentric parts; for a face `F`, the classes with `μ_i = 0` off `F` form a subgroup
`G_F` of order `latticeIndex L F` (1.2 and its route). Since `G_F ∩ G_F' = G_(F ∩ F')`, the faces
with `G_F = G` are closed under intersection, so `Δ` has a unique minimal face `F₀` of index `V`,
the union of the supports of all box points (Lemma 4.21 (1), here by this subgroup argument). When
`V` is prime every nonzero box point generates `G`, so its support is `F₀` and it is non-degenerate
on `F₀` (Lemma 4.21 (2)). If two distinct minimal faces of index `V` of `K` lay in a common simplex,
that simplex would have index `V` (1.2 and the bound) and two minimal faces of index `V`; so the
minimal faces of index `V` satisfy the hypothesis of 4.1 (Corollary 4.22). Every simplex of index
`V` contains one of them and lies in its closed star; a face outside these stars has index below
`V`, and so does every boundary face of a star (otherwise it would contain a second minimal face in
a common simplex). Apply 4.1 once, and 1.2 for lower-dimensional faces. *Needs:* 1.2, 3.1, 4.1.

**Checks.**
- For the tetrahedron with vertices `(0, 0, 0)`, `(1, 0, 0)`, `(0, 1, 0)`, `(1, 1, 3)` (index
  `3`, prime) every nonzero box point has full support, so `F₀` is the whole tetrahedron; for the
  tetrahedron `(0, 0, 0)`, `(2, 0, 0)`, `(0, 1, 0)`, `(0, 0, 1)` (index `2`) the box point is the
  midpoint of the long edge and `F₀` is that edge.

### 4.4 The Knudsen–Mumford–Waterman theorem

Prove `exists_dilate_regular_unimodular`: for every lattice polytope `P` there is `c ≥ 1` such
that for every `m ≥ 1` the dilate `c m • P` has a regular unimodular lattice triangulation.
(Haase–Paffenholz–Piechnik–Santos, Theorem 4.1, with Theorem 4.8 for the multiples; Kempf,
Knudsen, Mumford and Saint-Donat, Chapter III.)

Route. The empty polytope is trivial. Otherwise reduce to a full-dimensional polytope: let `p` be
a vertex of `P`, `W = vectorSpan ℝ P`, and `L_W` the vectors of `L` lying in `W`, as a
`ℤ`-submodule of `W`. It is a full lattice of `W`: it is finitely generated, being a subgroup of
`L`; a family in it that is linearly independent over `ℤ` is so over `ℝ`, being a family in `L`;
and it spans `W`, which is spanned by the differences of the vertices of `P`, all in `L_W`. The
affine map `y ↦ p + y` from `W` to `E` is injective, maps `L_W` onto the lattice points of the
affine span of `P` (as `p ∈ L`), and maps the full-dimensional lattice polytope `Q = P − p` of `W`
onto `P`; it maps `c Q` onto `c P` after the lattice translation by `(c − 1) p`. It carries lattice
triangulations to lattice triangulations (Tau Ceti's `map`), preserves indices (its linear part is
the inclusion of `W`, which maps the direction and edge lattices of a simplex for `L_W` onto those
for `L`) and regularity (compose the heights, and extend an affine function on the affine span of
`P` to `E`). For `Q` take the regular triangulation of
2.2, then apply 4.2 at most `V − 1` times, where `V` is its largest index, each time to the
dilate obtained before (a dilate of a full-dimensional lattice polytope is one). This gives `c`
with a regular unimodular triangulation of `c Q`, hence of `c P`, and 3.2 gives the multiples.
*Needs:* 2.2, 3.2, 4.2; Tau Ceti `Geometry.SimplicialComplex.map`,
`Geometry.SimplicialComplex.space_map`, `Geometry.SimplicialComplex.vertices_map`.

**Checks.**
- For Reeve's tetrahedron with `q ≥ 2` the factor `c = 1` does not work: its only lattice
  triangulation is the trivial one, of index `q` (1.1, Checks).

### Examples

Lattice polygons need `c = 1` (2.3); Reeve's tetrahedra and the empty tetrahedra of index `q`;
dilates of simplices with prime index.

### Dependencies

Layers 1–3; Tau Ceti's images of simplicial complexes.

## Scope and ownership

This roadmap owns the index of a lattice simplex as a relative index, lattice and regular
triangulations as properties of Mathlib's geometric simplicial complexes, canonical triangulations
of dilated ordered simplices and their gluing, the integer decomposition property of polytopes
with a unimodular triangulation, the index-reduction theorems and the Knudsen–Mumford–Waterman
theorem for lattice polytopes, all for a full lattice in a real vector space, and the statement that
the range of an integral lattice of Tau Ceti's toric library is a full lattice (1.4).

- TopologicalCombinatorics §1.1 owns the Kuhn cells; their three definitions are copied verbatim
  above, and the triangulation property of the cells, which it proves, is used in 3.1.
- GroebnerGeometry §2.7 owns Ehrhart counts of affine semigroups and the degree of a projective
  toric variety as a normalized volume; nothing here concerns semigroup rings. The correspondence
  between regular unimodular triangulations and squarefree initial ideals of toric ideals is not
  treated.
- IntegerPolyhedraAndTotalUnimodularity owns totally unimodular matrices and integral polyhedra;
  facet-unimodular polytopes and lattice dicings are used here only through the explicit
  canonical triangulations of 3.1.
- Not treated: the compatible version for rational conical polyhedral complexes of
  Kempf–Knudsen–Mumford–Saint-Donat, Chapter III, and its use for toroidal embeddings and
  semistable reduction; the effective bound of Haase–Paffenholz–Piechnik–Santos, Theorem 4.5;
  integral closedness of `c P` for `c ≥ dim P − 1` (Bruns–Gubeladze–Trung) and unimodular covers;
  KMW numbers of three-dimensional polytopes (Santos–Ziegler, Kantor–Sarkaria); unimodular
  triangulations of all sufficiently large dilations (G. Liu); flag and quadratic triangulations;
  Ehrhart theory through unimodular triangulations.

Prior formalization. The Resolution Lean project
(github.com/CBirkbeck/resolutionOfSingularities) proves a
Knudsen–Mumford–Waterman theorem for finite complexes of rational polyhedral cones with face maps
and positive heights: one `c`, triangulations unimodular at height `c`, compatible with the face
maps, with a strictly concave integral support function. The statement is
`Desingularization.SemistableReduction.KnudsenMumfordWaterman.KnudsenMumfordWaterman`
(`Desingularization/SemistableReduction/StrictSemistability/KnudsenMumfordWaterman.lean`), the
proof `Desingularization.SemistableReduction.RationalConeComplexes.knudsenMumfordWaterman`
(`Desingularization/SemistableReduction/KnudsenMumfordWaterman/KnudsenMumfordWaterman.lean`), by
index reduction through marked box points (files of that directory such as
`IndexReduction.lean`, `BoxPointIndexDecrease.lean`, `HalfOpenBox.lean`). Its case of one cone
over `P × {1}` is the existence part of 4.4 in cone language; 4.4 is restated here in polytope
language as the endpoint of Layers 1–4, and the other targets are not there.
google-deepmind/formal-papers (PaperLib, github.com/google-deepmind/formal-papers, at commit
`91adefe64`, where the files below are) defines lattice polytopes
(`LatticePolytope.IsLatticePolytope`, `PaperLib/Combinatorics/LatticePolytope/Unimodular.lean`),
unimodular lattice simplices through integer affine combinations and shows that unimodularity
passes to faces (`LatticePolytope.IsUnimodularLatticeSimplex.subset`, `UnimodularSimplex.lean`),
unimodular triangulations as geometric simplicial complexes with Stanley's `h*`-polynomial theorem
(`UnimodularTriangulation.lean`), regular triangulations of point configurations with the
existence of a regular triangulation for generic heights
(`PaperLib.PointConfiguration.IsFullDim.exists_isRegularTriangulationWith`,
`PaperLib/Combinatorics/Polytope/PointConfiguration/SecondaryPolytope.lean`), unimodularity of
empty planar lattice triangles (the private lemma `abs_det2Int_eq_one_of_empty_lattice_triangle`,
`PaperLib/Optimization/LatticeFree/PlanarQuadFacet.lean`, and, as an area statement for empty
triangles in planes of `ℝ³`, `ZLattice.area_elementary_triangle_eq_half_covolume`,
`PaperLib/NumberTheory/GeometryOfNumbers/PlanePick.lean`), and the integer decomposition property
of planar lattice polytopes by a different route
(`LatticePolytope.hasIntegerDecomposition_of_fin_two`, `LatticePolytope/PlanarIDP.lean`). These
are not dependencies of Tau Ceti, so 1.1 and 2.2, which the routes of 2.3 and 4.4 use, are
stated here in their own shape and in every dimension; 3.3 is the integer decomposition property
in every dimension, of which PaperLib proves the planar case for all lattice polygons.

## Exact supplier contracts

### From Mathlib

- `Geometry.SimplicialComplex` with `faces`, `vertices`, `space`, and
  `Geometry.SimplicialComplex.convexHull_inter_convexHull` (two faces meet in the convex hull of
  their intersection).
- `AddSubgroup.relIndex`, `AddSubgroup.relIndex_eq_one` (`H.relIndex K = 1 ↔ K ≤ H`),
  `AddSubgroup.relIndex_eq_natAbs_det` (for `L₁ ≤ L₂` with `ℤ`-bases indexed by one finite type,
  the relative index is the absolute value of the determinant of the basis of `L₁` in that of
  `L₂`), `AddSubgroup.relIndex_map_map_of_injective`, `AddMonoidHom.map_closure`, `vectorSpan`,
  `affineSpan`, `convexHull`, `AffineIndependent`, `AffineMap`,
  `Convex.interior_nonempty_iff_affineSpan_eq_top` (for a convex set in a finite-dimensional real
  normed space, nonempty interior is affine span `⊤`).
- `Submodule.IsFullLattice` (`Mathlib/Algebra/Module/Lattice/Full.lean`): a `ℤ`-submodule `L` of a
  real vector space `E` is a full lattice over `ℝ` when it is finitely generated, every family in
  `L` linearly independent over `ℤ` is linearly independent over `ℝ`, and its `ℝ`-span is `E`. With
  `Submodule.IsFullLattice.span_range_basis` (the `ℤ`-span of a finite `ℝ`-basis is a full lattice),
  `Submodule.IsFullLattice.finiteDimensional`, `Module.Basis.extendOfIsFullLattice` and
  `Module.Basis.extendOfIsFullLattice_apply` (a `ℤ`-basis of `L` is an `ℝ`-basis of `E`), and
  `Submodule.IsLattice.free`, `Submodule.IsLattice.finite`
  (`Mathlib/Algebra/Module/Lattice/Basic.lean`).
- `Module.Basis.mem_span_iff_repr_mem` (a vector is in the `ℤ`-span of an `ℝ`-basis exactly when
  its coordinates are integers), `Pi.basisFun`.

### From Tau Ceti

- `Geometry.SimplicialComplex.map`, `Geometry.SimplicialComplex.space_map`,
  `Geometry.SimplicialComplex.vertices_map` (`TauCeti/Analysis/Convex/SimplicialComplex/Map.lean`):
  for `f` injective on `K.space` and affine on every face, the images of the faces form a complex
  with space `f '' K.space` and vertices `f '' K.vertices`.
- `TauCeti.Toric.IsIntegralLattice`, `TauCeti.Toric.IsIntegralLattice.range_eq_span`,
  `TauCeti.Toric.isIntegralLattice_of_basis`, `TauCeti.Toric.isIntegralLattice_intCast`
  (`TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.lean`): integral lattices `i : N →+ V` (`N` free
  and finitely generated over `ℤ`, `i` a base change from `ℤ` to `ℝ`), their range as the `ℤ`-span
  of a real basis, their construction from a `ℤ`-basis mapped to an `ℝ`-basis, and the standard
  lattice `ℤ^n ⊆ ℝ^n` (used in 1.4).

### From TauCetiRoadmap.TopologicalCombinatorics

- `simplexGrid`, `kuhnVertex`, `kuhnCells` (§1.1), copied verbatim.
- §1.1, the cells triangulate the scaled simplex: their union is the simplex and two of them meet
  in a common face (used in 3.1).

## References

- C. Haase, A. Paffenholz, L. C. Piechnik, F. Santos, *Existence of unimodular triangulations —
  positive results*, Mem. Amer. Math. Soc. 270 (2021), no. 1321; arXiv:1405.1687v3. Numbering
  of the arXiv version.
- G. Kempf, F. Knudsen, D. Mumford, B. Saint-Donat, *Toroidal embeddings I*, Lecture Notes in
  Math. 339, Springer, 1973, Chapter III (F. Knudsen, *Construction of nice polyhedral
  subdivisions*).
- J. Reeve, *On the volume of lattice polyhedra*, Proc. London Math. Soc. (3) 7 (1957), 378–395.
