# Roadmap: projective configuration theorems

**Summary.** This roadmap states the classical configuration theorems of projective geometry at
the generality of their coordinates. Points are the points of the projective space of a left
vector space `V` over a division ring `K`, as in Mathlib; a set of points is collinear when it
lies in the projective line (or point) of a subspace of dimension at most two. An intersection
point is never constructed: it is a point collinear with each of two pairs, and when each pair
consists of distinct points, hypotheses that the two lines are distinct make it unique. The non-degeneracy hypotheses are those the theorems
need: for each, a Check gives a configuration that satisfies the others and violates the
conclusion.

The headline theorems:

- *Desargues.* For every division ring `K` and every `V`, two triangles in perspective from a
  point, with corresponding sides on distinct lines, are in perspective from a line. The centre
  may be a vertex and a vertex may be fixed.
- *Pappus and commutativity.* Pappus' theorem holds in the projective space of `V` exactly when
  `K` is commutative or `V` has rank at most two; over the rational quaternions it fails on an
  explicit configuration. Fano's theorem: the diagonal points of a complete quadrangle are
  collinear exactly when `2 = 0` in `K`.
- *Hessenberg.* In every abstract projective plane (Mathlib's projective planes), Pappus'
  theorem implies Desargues' theorem; Mathlib's plane over a field is Pappian.
- *Pascal, Braikenridge–Maclaurin and Brianchon over every field.* For a hexagon of the
  projective plane over a field whose consecutive vertices are distinct and whose opposite sides
  lie on distinct lines, the six vertices lie on a conic (the zero set of a nonzero quadratic
  form, a pair of lines or a double line allowed) exactly when the three meets of opposite sides are collinear;
  Pappus' theorem over a field is the case of a pair of lines. For six points of a conic, no
  three collinear, the diagonals of the hexagon formed by the tangent lines are concurrent;
  characteristic 2 is included.
- *Menelaus.* In an affine space over a field, the points dividing the sides of a triangle with
  parameters `r₀, r₁, r₂` are collinear exactly when `r₀r₁r₂ = −(1 − r₀)(1 − r₁)(1 − r₂)`, the
  companion of Mathlib's Ceva theorem.

The statements rest on Mathlib alone: projectivizations and their collinear sets, the cross product
and Mathlib's projective plane over a field, abstract projective planes, quadratic forms, and
affine triangles; one route step uses a Tau Ceti lemma on the triple product. The cross-ratio and the fundamental theorem on a projective line are Tau Ceti's
and are not restated.

Layer 1 proves the three configuration theorems over a division ring. Layer 2 moves Desargues and
Pappus to abstract projective planes and proves Hessenberg's theorem. Layer 3 treats hexagons and
conics over a field through one determinant identity. Layer 4 is Menelaus' theorem.

## Conventions

- `ℙ K V` is Mathlib's projectivization of a module `V` over a division ring `K`, scalars acting on
  the left; `[v]` is the point of a nonzero vector `v`. "Collinear" for a set of points is
  Mathlib's `Projectivization.IsCollinear`: the set lies in the projectivization of a subspace of
  finite dimension at most two. Every set of at most two points is collinear.
- "`X` is a meet of `AB` and `A'B'`" means that `{A, B, X}` and `{A', B', X}` are collinear.
  "`AB` and `A'B'` lie on distinct lines" means that `{A, B, A', B'}` is not collinear; if also
  `A ≠ B` and `A' ≠ B'`, the meet, when it exists, is unique.
- Labels. Desargues: `X`, `Y`, `Z` are meets of `AB, A'B'`, of `AC, A'C'`, of `BC, B'C'`.
  Pappus: of `AB', A'B`, of `AC', A'C`, of `BC', B'C`. A complete quadrangle `A, B, C, D`: of
  `AB, CD`, of `AC, BD`, of `AD, BC`.
- Over a field `K` the plane is `ℙ K (Fin 3 → K)`. A line is the point of its normal vector, as
  in Mathlib's projective-plane instance: `x` lies on `t` when the dot product of
  representatives vanishes (`Projectivization.orthogonal`). `cross` is Mathlib's
  `Projectivization.cross`: for distinct points it is the line through them, for distinct lines
  their meet, and `cross v v = v`.
- A conic is the zero set of a quadratic form `Q` on `K³`, read on representatives
  (`Q(λv) = λ²Q(v)`). With the polar form `B(v, w) = Q(v + w) − Q(v) − Q(w)`, the value `Q(v)`
  is the sum of the terms `Q(eᵢ)vᵢ²` and, for `i < j`, `B(eᵢ, eⱼ)vᵢvⱼ`; `Q = 0` exactly when
  these six coefficients vanish. A hexagon is `p : Fin 6 → ℙ K (Fin 3 → K)`, indices modulo 6.
- An abstract incidence structure is a type of points, a type of lines and a membership relation
  `p ∈ l`; a set of points is collinear when one line contains all of them. Mathlib's
  `Configuration.ProjectivePlane` adds the axioms of a projective plane.

## Layer 1: configuration theorems over a division ring

### 1.1 Desargues' theorem

Let `K` be a division ring and `V` a `K`-module. Let `O, A, B, C, A', B', C', X, Y, Z` be points
of `ℙ K V` such that `{A, B, C}` and `{A', B', C'}` are not collinear, `{O, A, A'}`,
`{O, B, B'}`, `{O, C, C'}` are collinear, the pairs `AB, A'B'`, `AC, A'C'`, `BC, B'C'` lie on
distinct lines, and `X`, `Y`, `Z` are their meets. Then `{X, Y, Z}` is collinear
(`desargues`). There is no hypothesis on the dimension of `V`, and none keeping `O` off the
vertices or `A'` away from `A`.

**Checks.**
- Over `ℚ`: `A, B, C = [1:0:0], [0:1:0], [0:0:1]`, `O = [1:1:1]`, `A' = [2:1:1]`,
  `B' = [1:2:1]`, `C' = [1:1:2]`. Then `X = [1:−1:0]`, `Y = [1:0:−1]`, `Z = [0:1:−1]`, all on
  the line `x + y + z = 0`.
- The perspectivity cannot be dropped: with `A, B, C` as above, `A', B', C' = B, C, A` and
  `O = [0:0:1]`, the lines through `B, B'` and `C, C'` pass through `O` but `{O, A, A'}` is not
  collinear; every other hypothesis holds, and the meets are `X = [0:1:0]`, `Y = [1:0:0]`,
  `Z = [0:0:1]`, not collinear, over every division ring.
- A triangle cannot be degenerate: `O = A = B = C = [1:1:1]` and `A', B', C'` the coordinate
  points satisfy every other hypothesis with `X = A'`, `Y = C'`, `Z = B'`, not collinear.
- Distinct sides cannot be dropped: with `A, B, C` the coordinate points, `A' = [0:1:0]`,
  `B' = [1:0:0]`, `C' = [0:1:1]`, `O = [0:1:0]`, the sides `AB`, `A'B'` coincide; every other
  hypothesis holds with `X = [1:0:0]`, `Y = [0:0:1]`, `Z = [0:1:1]`, not collinear. By the
  symmetry of the statement under permuting the labels and exchanging the two triangles, the
  last three Checks cover all eight hypotheses.

*Needs:* Mathlib collinearity of projective points and the line through two points.

Source: Schultz, Theorem IV.5, p. 71 (with the centre off the vertices), and Theorem V.18,
p. 99 (the coordinate proof over a skew-field); Hartshorne, Theorem 6.1, p. 45, and axiom P5,
p. 7.

*Route.* Lines are the projectivizations of two-dimensional subspaces; two distinct points lie on
one line (Mathlib `Projectivization.line_unique`), and two distinct lines that meet do so in one
point. The non-collinearity of the triangles gives `A ≠ B` and the like, so `X` is the unique
meet of the distinct lines `AB` and `A'B'`, and so for `Y`, `Z`.
1. If `A = A'`, then `X` and `Y` both equal `A`, the only common point of the distinct lines
   `AB`, `AB'` and of `AC`, `AC'`; a set of two points is collinear. Likewise if `B = B'` or
   `C = C'`.
2. If `O = A`, then `B'` lies on `AB` and `C'` on `AC`. As `B'` lies on `A'B'` too, `X = B'`;
   likewise `Y = C'`; and `Z` lies on `B'C'`, so `{X, Y, Z}` is collinear. Likewise if `O` is
   `B` or `C`, and, exchanging the triangles, if `O` is `A'`, `B'` or `C'`.
3. Otherwise `O` differs from all six vertices and `A ≠ A'`, `B ≠ B'`, `C ≠ C'`. Take
   representatives `o, a, b, c`. As `A'` lies on the line `OA` and differs from `O` and `A`,
   `A'` has a representative `s•o + t•a` with `s, t ≠ 0`; replacing it by `s⁻¹•` of itself and `a`
   by `s⁻¹t•a`, the representative is `a' = o + a`. Likewise `b' = o + b`, `c' = o + c`. Then
   `a − b = a' − b'` is nonzero and lies in both lines, so it represents `X`; likewise `a − c`
   represents `Y` and `b − c` represents `Z`. Since `(a − b) − (a − c) + (b − c) = 0`, the three
   vectors span at most two dimensions, and `{X, Y, Z}` is collinear.

### 1.2 Pappus' theorem and commutativity

`IsPappian K V` says: for all points with `{A, B, C}` and `{A', B', C'}` collinear, the pairs
`AB', A'B` and `AC', A'C` and `BC', B'C` on distinct lines, and `X`, `Y`, `Z` their meets, the
set `{X, Y, Z}` is collinear. Then `IsPappian K V` holds exactly when `K` is commutative or the
rank of `V` is at most two (`isPappian_iff`). Over a field it holds in every `ℙ K V`; when the
rank is at most two, every set is collinear and no configuration satisfies the hypotheses.

**Checks.**
- Over the rational quaternions with `A = [1:0:0]`, `B = [0:1:0]`, `C = [1:i:0]`,
  `A' = [0:0:1]`, `B' = [1:1:1]`, `C' = [j:j:1+j]`, all hypotheses hold and the meets are
  `X = [0:1:1]`, `Y = [1:i:i−k]`, `Z = [1:1−j−k:1−j]`, which are not collinear: a left relation
  `αX + βY + γZ = 0` forces `β + γ = 0` from the first coordinates and then `2βk = 0` from the
  difference of the other two.
- Over `ℚ` the same construction with `i` replaced by `2` and `j` by `3` gives
  `X = [0:1:1]`, `Y = [3:6:8]`, `Z = [3:2:4]`, collinear (the determinant vanishes).
- A triple cannot be non-collinear: `A = [1:0:0]`, `B = [0:0:1]`, `C = [0:1:0]`,
  `A' = B' = [0:1:0]`, `C' = [1:0:1]` satisfy every other hypothesis with `X = [0:1:0]`,
  `Y = [0:0:1]`, `Z = [1:0:0]`.
- Distinct cross joins cannot be dropped: `A = B = [1:0:0]`, `C = [0:0:1]`,
  `A' = B' = [0:1:0]`, `C' = [1:0:0]` make `{A, B', A', B}` collinear, satisfy every other
  hypothesis, and admit `X = [1:0:0]`, `Y = [0:0:1]`, `Z = [0:1:0]`. By the symmetry under
  permuting the indices and exchanging the triples, these two Checks cover all five hypotheses.

*Needs:* 1.1 (its first paragraph, on lines and meets).

Source: Schultz, Theorem V.19, p. 100 (Pappus in the coordinate space over a skew-field holds
exactly when it is commutative; six distinct points on two distinct lines); Hartshorne,
Theorem 6.9, p. 47, and axiom P6, p. 37 (three distinct points on each of two distinct lines,
none at their meet).

*Route.* Rank at most two: `V` is finite-dimensional of dimension at most two, so every set of
points is collinear, `{A, B', A', B}` in particular, and the property holds vacuously.

Rank at least three and `K` not commutative: pick `a, b` with `ab ≠ ba` (so `a, b ≠ 0`) and
linearly independent `e₁, e₂, e₃`. Put `A = [e₁]`, `B = [e₂]`, `C = [e₁ + a e₂]`, `A' = [e₃]`,
`B' = [e₁ + e₂ + e₃]`, `C' = [b(e₁ + e₂ + e₃) + e₃]`. The collinearities and the three distinct
lines are read off the coordinates (the second uses `a ≠ 0`). Solving left-linear equations, the
meets are `X = [e₂ + e₃]`, `Y = [e₁ + a e₂ + (ab⁻¹ + a) e₃]` and
`Z = [b e₁ + (1 + b − a) e₂ + (1 + b) e₃]`. A relation `αX + βY + γZ = 0` gives `β = −γb` from the
first coordinate, and the difference of the other two coordinates is `γ(bab⁻¹ − a) = 0`. As
`bab⁻¹ ≠ a`, `γ = 0`, so `β = 0` and `α = 0`: the meets are not collinear and `IsPappian` fails.

`K` commutative: let the points satisfy the hypotheses.
1. Suppose `A = B'`. Then `A, A', B` are not collinear. `C'` lies on `AA'` and `C` on `AB`. If
   `C' = A`, the third distinct-lines hypothesis reads that `{A, B, C}` is not collinear, which
   is false; if `C = A`, the second reads that `{A, C', A'}` is not collinear, which is false. So
   `AC'` is the line `AA'`, `C` is off it, and `Y = A'`. As `C ≠ A`, `B'C` is the line `AB`;
   `C'` lies on `AA'`, differs from `A` and so is off `AB`, so `BC'` and `AB` are distinct lines
   through `B` and `Z = B`. And `X` lies on `A'B`. So `{X, Y, Z}` lies on `A'B`.
   The statement is symmetric under permuting the indices and exchanging the triples, and these
   symmetries carry `A = B'` to each of `A' = B`, `A = C'`, `A' = C`, `B = C'`, `B' = C`.
2. Suppose none of these six equalities holds, so `AB'`, `A'B` and the other four joins are
   lines, and the meets are unique. If `A = B`, then `X = A` (the meet of `AB'` and `A'A`), and
   `Y`, `Z` lie on `AC'`, so `{X, Y, Z}` lies on `AC'`; likewise for any two equal points of one
   triple.
3. Otherwise each triple spans a line, `l = ABC` and `l' = A'B'C'`, and `l ≠ l'` since
   `{A, B', A', B}` is not collinear. If `A` is the meet of `l` and `l'`, then `AB' = AC' = l'`,
   so `X = Y = A'`; likewise for any point at the meet, and two of `X, Y, Z` coincide.
4. Otherwise this is Pappus' configuration of the sources; the existence of `X` puts `l` and
   `l'` in one plane, and Schultz's coordinate proof (Theorem V.19, the "if" part) applies.

### 1.3 Fano's theorem on diagonal points

Let `A, B, C, D` be points of `ℙ K V`, no three collinear, and `X`, `Y`, `Z` meets of `AB, CD`,
of `AC, BD`, of `AD, BC`. Then `{X, Y, Z}` is collinear exactly when `2 = 0` in `K`
(`isCollinear_diagonal_iff`).

**Checks.**
- For `A, B, C, D = [1:0:0], [0:1:0], [0:0:1], [1:1:1]` the diagonal points are `[1:1:0]`,
  `[1:0:1]`, `[0:1:1]`, with determinant `−2`: on the line `x + y + z = 0` over `𝔽₂`, not
  collinear over `𝔽₃` or `ℚ`.
- No three collinear cannot be weakened: `A = [1:0:0]`, `B = [0:1:0]`, `C = [1:1:0]`,
  `D = [0:0:1]` have `{A, B, C}` collinear and the other three triples not; the meets are
  `X = C`, `Y = B`, `Z = A`, collinear over `ℚ` where `2 ≠ 0`. The statement is symmetric under
  permuting `A, B, C, D`.

*Needs:* 1.1 (its first paragraph).

Source: Schultz, Theorem V.23, p. 106 (four coplanar points over a skew-field); Hartshorne,
Theorem 6.11, p. 48, and axiom P7, p. 29.

*Route.* The existence of `X` on the distinct lines `AB` and `CD` puts the four points in one
plane. Take representatives `a, b, c` of `A, B, C`; they are linearly independent, and a
representative of `D` is `αa + βb + γc` with `α, β, γ ≠ 0` (no three collinear). Rescaling `a`,
`b`, `c` on the left, `d = a + b + c`. Then `a + b = d − c` represents `X`, `a + c = d − b`
represents `Y`, `b + c = d − a` represents `Z`. A relation `λ(a + b) + μ(a + c) + ν(b + c) = 0`
gives `λ + μ = λ + ν = μ + ν = 0`, so `μ = ν = −λ` and `2λ = 0`; a nonzero relation exists
exactly when `2 = 0`.

### 1.4 The lattice form of Fano's theorem

Let `M` be an abelian group and `𝓛` a set of subgroups of `M` that is closed under intersection
and sum and under halving: `2x ∈ S` implies `x ∈ S` for every `S ∈ 𝓛` and `x ∈ M`. Then for all
`X, A, B, D ∈ 𝓛` the two inclusions below hold (`fano_le_of_halving`):

    X ∩ (A + B + D) ⊆ (X + A) ∩ (B + D) + (X + B) ∩ (D + A) + (X + D) ∩ (A + B)
    (X ∩ A + B ∩ D) ∩ (X ∩ B + D ∩ A) ∩ (X ∩ D + A ∩ B) ⊆ X + A ∩ B ∩ D

The second inclusion is the first read in the order dual. The submodules of a module over a ring
in which `2` is a unit form such a family; so do the subspaces of a left vector space `V` over a
division ring `K` in which `2 ≠ 0`, and the subgroups of a finite abelian group of odd order.

**Checks.**
- Halving cannot be dropped. In `𝔽₂³`, and in `ℤ³`, where doubling is injective, let `A, B, D`
  be the coordinate lines and `X` the line of `(1, 1, 1)`. Then `X ∩ (A + B + D) = X`, while the
  three meets on the right are spanned by `(0, 1, 1)`, `(1, 0, 1)` and `(1, 1, 0)`; their sum is
  the subgroup of vectors with even coordinate sum, which contains `2·(1, 1, 1)` and not
  `(1, 1, 1)`.
- The dual fails over `𝔽₂` for the coordinate planes `A = {x₁ = 0}`, `B = {x₂ = 0}`,
  `D = {x₃ = 0}` and the plane `X = {x₁ + x₂ + x₃ = 0}`: the three sums on the left are the planes
  `x₂ = x₃`, `x₁ = x₃` and `x₁ = x₂`, which meet in the line of `(1, 1, 1)`, not contained in
  `X + A ∩ B ∩ D = X`. Over `ℚ` the same sums are the planes `x₂ + x₃ = 0`, `x₁ + x₃ = 0` and
  `x₁ + x₂ = 0`, which meet in `0`.
- Agreement with 1.3. Let `V` have rank 3 over a division ring with `2 ≠ 0`, and let
  `X, A, B, D` be the lines of four points of `ℙ K V`, no three collinear. The three meets on the
  right of the first inclusion are the lines of the diagonal points of the quadrangle; by 1.3
  they are not collinear, so their sum is `V` and contains `X`.

*Needs:* Mathlib `AddSubgroup`, `AddSubgroup.mem_sup`; 1.3 (for the Checks only).

*Route.* If `x ∈ X` and `x = a + b + d` with `a ∈ A`, `b ∈ B`, `d ∈ D`, the elements
`x − a = b + d`, `x − b = d + a` and `x − d = a + b` lie in the three meets on the right of the
first inclusion and sum to `2x`. If `x = a + v = b + w = d + z` with `a ∈ X ∩ A`, `v ∈ B ∩ D`,
`b ∈ X ∩ B`, `w ∈ D ∩ A`, `d ∈ X ∩ D` and `z ∈ A ∩ B`, the element `y = 2x − a − b − d` equals
`w + z − a ∈ A`, `v + z − b ∈ B` and `v + w − d ∈ D`, so `2x = (a + b + d) + y` lies in
`X + A ∩ B ∩ D`. In both cases the right side belongs to `𝓛`, and halving gives `x`.

### Examples

- Every finite division ring is a field (Mathlib's `littleWedderburn`), so by 1.2 Pappus' theorem
  holds in every projective space over a finite division ring.
- Over `𝔽₂` and `𝔽₄` the diagonal points of every complete quadrangle are collinear; over `𝔽₃`,
  `𝔽₅` and the quaternions never.

### Dependencies

1.1 uses Mathlib only; 1.2 and 1.3 use the first paragraph of the route of 1.1.

## Layer 2: abstract projective planes

### 2.1 Collinearity, Desarguesian and Pappian planes

For an incidence structure `(P, L)`, `PlaneCollinear P L s` says one line contains every point of
`s`. `IsDesarguesianPlane P L` and `IsPappianPlane P L` are the statements of 1.1 and 1.2 with
this collinearity in place of `Projectivization.IsCollinear`.

### 2.2 Hessenberg's theorem

In every projective plane (`Configuration.ProjectivePlane P L`), if `IsPappianPlane P L` holds
then `IsDesarguesianPlane P L` holds (`isDesarguesianPlane_of_isPappianPlane`).

*Needs:* steps 1 and 2 of the route of 1.1, read in an abstract plane.

Source: Schultz, Theorem V.21, p. 103, with a reference for the proof (Bumcrot, pp. 64–66) and
the remark that Hessenberg's proof missed exceptional cases, first completed by Cronheim;
Hartshorne, Proposition 5.8, p. 42 (the three applications of P6 in general position); Bordg,
theories `Pappus_Property` and `Pappus_Desargues`, a complete formal proof in Isabelle that treats
the exceptional positions (`pappus12`, `lemma_1`, `lemma_2`, `lemma_3`, `hessenberg_thereom`).

*Route.* Bordg works with an incidence relation in which any two points lie on a common line, any
two lines meet, and two distinct points lie on at most one common line; his proof of Hessenberg's
theorem does not use his fourth axiom. These hold in every `Configuration.ProjectivePlane`:
distinct points have `Configuration.HasLines.mkLine`, distinct lines
`Configuration.HasPoints.mkPoint`, uniqueness is `Configuration.Nondegenerate.eq_or_eq`, and every
point lies on a line and every line contains a point because
`Configuration.ProjectivePlane.exists_config` provides two distinct points and two distinct lines.
1. Bordg's `is_pappus1` asks, for six distinct points with `{A, B, C}` and `{A', B', C'}` collinear
   and with the lines `AB'` and `A'B`, `BC'` and `B'C`, `AC'` and `A'C` distinct, that the three
   cross meets be collinear. For distinct points these line conditions say that `{A, B', A', B}`,
   `{B, C', B', C}` and `{A, C', A', C}` are not collinear, so `IsPappianPlane` gives `is_pappus1`;
   Bordg's `pappus12` upgrades it to his `is_pappus`, which also admits six distinct points with two
   cross joins on one line.
2. Let the points satisfy the hypotheses of `IsDesarguesianPlane`. If `A = A'`, `B = B'` or
   `C = C'`, or `O` is one of the six vertices, steps 1 and 2 of the route of 1.1 apply as written,
   since they use only that two distinct points lie on one line and two distinct lines meet in one
   point. Otherwise the lines `OA`, `OB`, `OC` are distinct (if `OA = OB`, then `{A, B, A', B'}`
   lies on it), so the seven points `O, A, B, C, A', B', C'` are distinct: `A = B'` would put `A`
   on `OA` and `OB`, so `A = O`; likewise for the other pairs. The triangles are non-degenerate,
   corresponding sides lie on distinct lines, and `X`, `Y`, `Z` are the meets of corresponding sides:
   this is Bordg's `are_perspective_from_point` with the hypotheses of `are_perspective_from_line`.
3. Bordg's `hessenberg_thereom` derives his Desargues property from `is_pappus`. If `A` is off `B'C'`
   and `C'` is off `AB`, three applications of Pappus' theorem give the claim (`lemma_1`, the
   argument of Hartshorne's Proposition 5.8); rotating the labels, the only remaining case is that
   one triangle is inscribed in the other (`lemma_2`), and three further applications of Pappus'
   theorem treat it (`lemma_3`). So `{X, Y, Z}` is collinear.

### 2.3 The plane over a field is Pappian

For a field `K`, Mathlib's projective plane with points and lines `ℙ K (Fin 3 → K)` and incidence
`Projectivization.orthogonal` satisfies `IsPappianPlane` (`isPappianPlane_projectivization`).

*Needs:* 1.2.

(Proved here.) *Route.* A set of points lies on the line with normal `[w]` exactly when it lies in
the projectivization of the two-dimensional subspace orthogonal to `w`. Every subspace of
dimension at most two of `K³` lies in such a subspace (the orthogonal of a nonzero vector
orthogonal to it), so `PlaneCollinear` agrees with `Projectivization.IsCollinear` for this plane.
Then 1.2 for the commutative `K` gives the claim.

### Examples

- By 2.2 and 2.3, Mathlib's plane over a field is Desarguesian.
- In the plane over `𝔽₂` (seven points), the point `[1:1:0]` lies on the line `[1:1:1]` since
  `1 + 1 = 0`; the three diagonal points of the quadrangle of 1.3 lie on this line.

### Dependencies

2.2 uses the incidence steps of the route of 1.1; 2.3 uses 1.2.

## Layer 3: hexagons and conics over a field

### 3.1 Pascal's theorem and its converse

Let `K` be a field and `p` a hexagon of `ℙ K (Fin 3 → K)` with `p i ≠ p (i + 1)` for every `i`,
and with the opposite sides `p₀p₁, p₃p₄`, `p₁p₂, p₄p₅`, `p₂p₃, p₅p₀` on distinct lines. Then the
six vertices lie on a conic, that is, some nonzero quadratic form vanishes at all of them,
exactly when the three meets

```text
cross (cross p₀ p₁) (cross p₃ p₄)
cross (cross p₁ p₂) (cross p₄ p₅)
cross (cross p₂ p₃) (cross p₅ p₀)
```

are collinear (`exists_quadraticForm_iff_isCollinear`). The forward direction is Pascal's
theorem, the converse the Braikenridge–Maclaurin theorem; a pair of lines is a conic, and six
points alternating on two lines give Pappus' theorem over `K`.

**Checks.**
- Over `ℚ`, the points `[1:t:t²]`, `t = 0, …, 5`, of the conic `y² = xz` have meets
  `[1:2:2]`, `[1:3:7]`, `[0:1:5]` on the line `8x − 5y + z = 0`; replacing the last point by
  `[1:5:26]` (off the conic) gives meets `[1:2:2]`, `[7:22:52]`, `[1:−30:−156]`, not collinear.
- Over `𝔽₄ = {0, 1, ω, ω²}` the six points `[1:0:0]`, `[1:1:1]`, `[1:ω:ω²]`, `[1:ω²:ω]`,
  `[0:0:1]`, `[0:1:0]` (a conic and its nucleus) have no three collinear and lie on no conic,
  and in each of their 720 orders the meets are not collinear.
- Pappus: `A, B, C = [1:0:1], [2:0:1], [3:0:1]` and `A', B', C' = [0:1:1], [0:2:1], [0:3:1]`
  in the order `A, B', C, A', B, C'` give the collinear meets `[2:2:3]`, `[6:6:5]`, `[3:3:4]`.
- Consecutive vertices must differ: the hexagon `[1:0:0], [1:0:0], [0:0:1], [0:1:0], [0:0:1],
  [0:1:0]` lies on a conic, its opposite sides lie on distinct lines, and its meets (with
  `cross v v = v`) are not collinear.
- Opposite sides must lie on distinct lines: `[1:0:0], [0:1:0], [0:0:1], [1:0:0], [0:1:0],
  [1:1:0]` lies on a conic with `p₀p₁ = p₃p₄`, the other hypotheses hold, and the meets are not
  collinear. The statement is invariant under `i ↦ i + 1`, so these two Checks cover all nine
  hypotheses.

*Needs:* Mathlib's cross product on `ℙ K (Fin 3 → K)`, the polar expansion of a quadratic form,
and the determinant criterion for a nonzero kernel vector.

Sources: Schultz, Theorem VII.24 (Pascal) and Theorem VII.26 (the converse), pp. 169–171, for a
nonsingular conic over a field with `2 ≠ 0`, and the remark after VII.24 on Pappus as the case of
two lines. The statement here, over every field and with any nonzero quadratic form, is proved
here.

(Proved here.) *Route.* For `uᵢ = (xᵢ, yᵢ, zᵢ)` in `K³`, `i = 0, …, 5`,

```text
det[(u₀×u₁)×(u₃×u₄); (u₁×u₂)×(u₄×u₅); (u₂×u₃)×(u₅×u₀)] = det[xᵢ²  yᵢ²  zᵢ²  xᵢyᵢ  xᵢzᵢ  yᵢzᵢ]
```

where the left side is the determinant with the three rows shown and the right side the
determinant of the `6 × 6` matrix with row `i` as shown. This is an identity in the polynomial
ring over `ℤ` in eighteen variables, proved by expanding both sides; it holds in every
commutative ring.
1. Let `uᵢ` represent `p i`. By the hypotheses, `p₀ ≠ p₁`, so `cross p₀ p₁ = [u₀ × u₁]`
   (Mathlib `Projectivization.cross_mk_of_ne`), and the lines `p₀p₁`, `p₃p₄` are distinct, so
   `(u₀×u₁)×(u₃×u₄)` is nonzero and represents the first meet; likewise for the other two.
2. Three nonzero vectors of `K³` represent collinear points exactly when their determinant
   vanishes (for two independent ones, the third lies in their span exactly when the triple
   product vanishes: Tau Ceti `TauCeti.triple_product_eq_zero_iff_mem_span_pair`). So the meets
   are collinear exactly when the left side vanishes.
3. By the polar expansion (Mathlib `QuadraticMap.map_sum`), a quadratic form `Q` is
   `Σ cₖ mₖ` with `mₖ` the six monomials of the right side and `cₖ` its coefficients, `Q = 0`
   exactly when `c = 0`, and every `c` arises (sums of `QuadraticMap.proj`). So a nonzero form
   vanishes at the six representatives exactly when the `6 × 6` matrix has a nonzero kernel
   vector, that is (Mathlib `Matrix.exists_mulVec_eq_zero_iff`), when the right side vanishes.

### 3.2 Brianchon's theorem

Let `K` be a field, `Q` a quadratic form on `K³`, and `p 0, …, p 5` points with `Q` vanishing at
each, no three collinear. Let `t i` be a line through `p i` that meets the conic `Q = 0` only at
`p i`. Then there is a point `O` with `{tᵢ ∩ tᵢ₊₁, tᵢ₊₃ ∩ tᵢ₊₄, O}` collinear for `i = 0, 1, 2`,
the meets being `cross (t i) (t (i + 1))` (`brianchon`): the diagonals of the circumscribed
hexagon are concurrent.

**Checks.**
- Over `ℚ`, the conic `x² + y² = z²` and the points `[1:0:1]`, `[3:4:5]`, `[0:1:1]`,
  `[−1:0:1]`, `[−4:−3:5]`, `[0:−1:1]` (the tangent at `[a:b:c]` is the line `[a:b:−c]`) have
  vertices `[2:1:2]`,
  `[1:3:3]`, `[1:−1:−1]`, `[3:1:−3]`, `[1:2:−2]`, `[1:−1:1]`, and the three diagonals meet at
  `[1:−1:−17]`.
- No three collinear cannot be dropped: for `Q(x, y, z) = z²` the conic is the line `z = 0`; the
  points `[1:i:0]`, `i = 0, …, 5`, and the lines joining them to `[0:0:1]` (for `i = 0, 1, 2`),
  to `[1:1:1]` (for `i = 3, 4`) and to `[2:1:1]` (for `i = 5`) meet the conic only at their
  points, and the three diagonals are not concurrent.

*Needs:* 3.1.

Source: Schultz, Theorem VII.25, p. 171, for a nonsingular conic over a field with `2 ≠ 0`. The
statement here, with tangency defined by incidence and over every field, is proved here.

(Proved here.) *Route.* Let `B` be the polar form of `Q` and `M` its matrix, `Mⱼₖ = B(eⱼ, eₖ)`.
1. `Q ≠ 0`, since `t 0` has a point other than `p 0`. A line contained in the conic makes `Q`
   the product of two linear forms (a nonzero binary quadratic form has at most two zeros on a
   projective line, and a line has at least three points), and then the six points lie on two
   lines, three of them on one; so no line lies in the conic. If `B(p, ·) = 0` for a point `p` of
   the conic, then `Q(x + sp) = Q(x)`, so `Q` is a nonzero binary form in coordinates where
   `p = [1:0:0]`, and the conic's points lie on at most two lines through `p`: again excluded.
2. For `p` on the conic and `w ≠ p` on a line through `p`, `Q(p + sw) = sB(p, w) + s²Q(w)`. So the
   line meets the conic only at `p` exactly when `B(p, w) = 0`: `t i` is the line
   `{x : B(p i, x) = 0}`, with normal `[M uᵢ]`.
3. If `2 = 0`, `M` is symmetric with zero diagonal, so its determinant `2M₀₁M₀₂M₁₂` vanishes; for
   a nonzero kernel vector `n`, `B(p i, n) = 0` for every `i`, so all six tangents pass through
   `[n]`. Consecutive tangents differ (`t i` meets the conic only at `p i`), so every vertex is
   `[n]` and `O = [n]` works.
4. If `2 ≠ 0`, `Q(x) = xᵀMx/2` and `M` is invertible (a singular `M` gives a point with
   `B(p, ·) = 0` on the conic, excluded in 1). The normals `vᵢ = M uᵢ` satisfy
   `vᵢᵀM⁻¹vᵢ = 2Q(uᵢ) = 0`: they lie on the conic of the nonzero form `v ↦ vᵀM⁻¹v`. A point lies
   on at most two tangents (its tangency points lie on its polar line, which meets the conic in at
   most two points by 1), so consecutive normals differ, and the four tangents `t₀, t₁, t₃, t₄`
   do not pass through one point, nor do their rotations: the hypotheses of 3.1 hold for `v`.
   Its forward direction makes the three normals `cross (cross v₀ v₁) (cross v₃ v₄)` and its
   rotations, the lines joining opposite vertices, collinear; a nonzero vector orthogonal to
   them gives `O`.

### Examples

- Over `𝔽₈` the conic `y² = xz` has nine points, and all its tangents pass through `[0:1:0]`:
  for six of its points every vertex of the circumscribed hexagon is that point.
- Over `𝔽₅` the conic `y² = xz` has exactly six points, so 3.1 and 3.2 apply to its orderings.
- Over `𝔽₂`, `𝔽₃` and `𝔽₄` no nonzero quadratic form vanishes at six points no three of which are
  collinear (a nonsingular conic has `q + 1` points, and the zero set of a singular nonzero form
  lies on at most two lines), and for `Q = 0` no line meets the zero set in one point, so the
  hypotheses of 3.2 are never met there.

### Dependencies

3.1 uses Mathlib only; 3.2 uses 3.1.

## Layer 4: Menelaus' theorem

### 4.1 Menelaus' theorem

Let `k` be a field, `t` a triangle (three affinely independent points `P₀, P₁, P₂`) in an affine
space over `k`, and `r : Fin 3 → k`. The points `Dᵢ = Pᵢ₊₁ + rᵢ(Pᵢ₊₂ − Pᵢ₊₁)` (indices modulo 3)
are collinear exactly when `r₀r₁r₂ = −(1 − r₀)(1 − r₁)(1 − r₂)` (`menelaus`). The points are
written as in Mathlib's Ceva theorem.

**Checks.**
- With `P₀, P₁, P₂ = (0, 0), (1, 0), (0, 1)` in `ℚ²` and `r = (−1, −1, 4/3)` the points are
  `(2, −1)`, `(0, 2)`, `(4/3, 0)`, collinear, and both sides equal `4/3`.
- If `r₀ = r₁ = 1/2` (two midpoints, `2 ≠ 0`), the equation reads `r₂ = r₂ − 1`: no point of the
  line `P₀P₁` is collinear with the two midpoints. The sign matters: Ceva's equation
  `∏ rᵢ = ∏ (1 − rᵢ)` holds at `r₂ = 1/2`.
- `r = (0, 1, s)` gives `D₀ = P₁`, `D₁ = P₀` and `D₂` on `P₀P₁`, collinear; both sides are 0.

*Needs:* Mathlib affine triangles, collinearity and affine combinations.

Source: Schultz, Exercise 2 of Section II.3, pp. 23–24 (with the point `q` of `ac` written as
`a + u(c − a)`; in that convention the middle factor of the product is `(1 − u)/u`, not the
printed `u/(1 − u)`: the points with `t = v = 2`, `u = 4/3` are collinear, and the printed
product is `−16`), and Exercise 1 there (the determinant criterion).

(Proved here.) *Route.* Let `wᵢ` be the barycentric coordinates of `Dᵢ`: `w₀ = (0, 1 − r₀, r₀)`,
`w₁ = (r₁, 0, 1 − r₁)`, `w₂ = (1 − r₂, r₂, 0)`. By affine independence, the map sending
`x ∈ k³` with `x₀ + x₁ + x₂ = 0` to `Σ xⱼ(Pⱼ − P₀)` is injective, so `D₁ − D₀`, `D₂ − D₀` are
linearly dependent exactly when `w₁ − w₀`, `w₂ − w₀` are. As `w₀` has coordinate sum 1 and the
differences sum 0, the rows `w₀, w₁, w₂` have rank `1 + rank(w₁ − w₀, w₂ − w₀)`, so the points
are collinear exactly when `det(w₀; w₁; w₂) = 0`. Expanding,
`det = (1 − r₀)(1 − r₁)(1 − r₂) + r₀r₁r₂`.

### Examples

- With `r` constant equal to `s`, the condition `s³ = −(1 − s)³` reads `3s² − 3s + 1 = 0`, of
  discriminant `−3`: over `ℚ` three points dividing the sides cyclically in one ratio are never
  collinear, while over `𝔽₇` the ratios `s = 2` and `s = 6` give collinear points.

### Dependencies

4.1 uses Mathlib only.

## Scope and ownership

Already in the libraries or on main, and therefore not targets:

- Mathlib: projectivizations over division rings, `Projectivization.IsCollinear`, projective
  subspaces, the cross product and orthogonality on `ℙ K (Fin 3 → K)`, the projective plane
  `Configuration.ProjectivePlane` with its dual and the counts of a finite plane, and the plane
  instance on `ℙ K (Fin 3 → K)`; Ceva's theorem for a triangle
  (`Affine.Triangle.prod_eq_prod_one_sub_of_mem_line_point_lineMap`, the direction from
  concurrence to the product, over a commutative ring without zero divisors).
- Tau Ceti: the cross-ratio of four points of the projective line over a field
  (`OnePoint.crossRatio`), its invariance under `GL(2, K)` and `PGL(2, K)`, and the theorem that
  it is a complete invariant of ordered quadruples of distinct points
  (`OnePoint.crossRatio_eq_crossRatio_iff`); with Tau Ceti's sharp three-transitivity of
  `PGL(2, K)` (`OnePoint.existsUnique_pgl_smul_zero_one_infty_eq`) this is the fundamental
  theorem on a projective line. The roadmap
  PolylogarithmFunctions (§5.8) states its field-general cross-ratio on the projective line.

Not treated: the coordinatization of Desarguesian planes by division rings and the fundamental
theorem of projective geometry for collineations; finite planes, ovals and non-Desarguesian
planes; harmonic sets and the classification of conics; Poncelet's porism; point–line incidence
bounds in the real plane.

**Prior formalization.** Several public developments prove special cases or neighbours of these
targets; the headline theorems stay targets at the generality above.

- [facebookresearch/atlas-lean](https://github.com/facebookresearch/atlas-lean) (its licence
  restricts machine-learning use; read at commit f99a5a5dc):
  `MathlibExt/Geometry/Euclidean/PascalTheorem.lean`, `pascal_theorem`, proves Pascal's theorem
  in an affine plane over a field with `2 ≠ 0` for a conic given by a nondegenerate symmetric
  bilinear form; `MathlibExt/Geometry/PascalPappus.lean`, `pascal`, proves it for real projective
  conics in coordinates; `MathlibExt/Geometry/Euclidean/Menelaus.lean`, with declarations
  menelaus and menelaus_general, proves Menelaus' theorem in the Euclidean plane `ℝ²`;
  `v1/Atlas/AlgebraicGeometryI/code/PascalTheorem.lean`, `pascal_theorem_projective`, states
  Pascal's theorem for an irreducible projective conic over a field and derives it from a Bézout
  step left as `sorry`. It has no Desargues or Pappus theorem for projective spaces or planes,
  and no Fano, Hessenberg, Brianchon or Braikenridge–Maclaurin theorem.
- [math-proof/lemma](https://github.com/math-proof/lemma) (commit eb705e14d) mirrors the atlas-lean
  Pascal and Menelaus statements (`Lemma/Set/Euclidean/PascalTheorem.lean`,
  `Lemma/Set/Euclidean/Menelaus.lean`).
- [leanprover/lean-eval](https://github.com/leanprover/lean-eval) (Apache-2.0, commit
  8b20b1784): the problem `pascal` (`LeanEval/Geometry/PascalPappus.lean`) states the real
  projective case that atlas-lean proves.
- [LeanPool/lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0, commit c948577d):
  `LeanPool/Desargues`, by Abdullah Uyu, develops Faure–Frölicher axioms for projective
  geometries given by a collinearity relation, proves that central projection between lines is a
  bijection (`Basic.cen_proj_bij`), and makes every Mathlib projectivization over a division ring
  such a geometry (`PV.lean`); its header records that Desargues' theorem itself is not
  formalized there.
- [project-numina/LeanGeo](https://github.com/project-numina/LeanGeo) (MIT, commit 9212b89):
  `MenelausTheorem` in `LeanGeo/Theorem/Metrics/Area.lean`, the direction from collinearity to
  the product of unsigned lengths, in its synthetic Euclidean plane.
- The Isabelle/AFP entry *Projective Geometry* by Anthony Bordg (2018, BSD) proves Hessenberg's
  theorem for projective planes, with Desargues' and Pappus' properties stated for distinct
  points, and Desargues' theorem from rank axioms of higher projective space; the route of 2.2
  follows its case analysis.

## Exact supplier contracts

### From Mathlib

- `Projectivization.IsCollinear` (`Mathlib/LinearAlgebra/Projectivization/Collinear.lean`):
  `K` a division ring; a set of points lies in `M` for a projective subspace `M` whose submodule
  is finite with `finrank ≤ 2`. `Projectivization.IsCollinear_iff_rank` (rank form),
  `Projectivization.isCollinear_pair` (two points), `Projectivization.line_unique` (two distinct
  points lie in at most one two-dimensional submodule).
- `Projectivization.independent_iff` (`Mathlib/LinearAlgebra/Projectivization/Independence.lean`)
  and `Projectivization.mk_eq_mk_iff` (`Mathlib/LinearAlgebra/Projectivization/Basic.lean`):
  independence of points is linear independence of representatives; `[v] = [w]` exactly when
  `w` is a left multiple of `v`.
- `Projectivization.cross`, `Projectivization.cross_mk_of_ne`, `Projectivization.cross_self`,
  `Projectivization.orthogonal`, `Projectivization.mk_eq_mk_iff_crossProduct_eq_zero`
  (`Mathlib/LinearAlgebra/Projectivization/Constructions.lean`): `K` a field with decidable
  equality for `cross`; for distinct points the cross is the point of the cross product.
- `Configuration.ProjectivePlane` and `Configuration.ofField.mem_iff`
  (`Mathlib/Combinatorics/Configuration.lean`): the axioms of a projective plane
  (`Configuration.HasLines.mkLine`, `Configuration.HasPoints.mkPoint`,
  `Configuration.Nondegenerate.eq_or_eq`, `Configuration.ProjectivePlane.exists_config`); on
  `ℙ K (Fin 3 → K)`, `v ∈ w` is `orthogonal v w`.
- `QuadraticMap.map_sum` and `QuadraticMap.proj`
  (`Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`): the polar expansion of `Q` on a finite sum
  (commutative ring), and the form `v ↦ vᵢvⱼ`.
- `Matrix.exists_mulVec_eq_zero_iff` (`Mathlib/LinearAlgebra/Matrix/ToLinearEquiv.lean`): over a
  domain, a square matrix has a nonzero kernel vector exactly when its determinant vanishes.
- `littleWedderburn` (`Mathlib/RingTheory/LittleWedderburn.lean`): a finite division ring is a
  field.
- `Affine.Triangle` (`Mathlib/LinearAlgebra/AffineSpace/Simplex/Basic.lean`), `Collinear` and
  `collinear_iff_of_mem` (`Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean`),
  `AffineMap.lineMap`: triangles as affinely independent triples, and collinearity of a set
  containing `p₀` as lying on `p₀ + k·v` for one vector `v`.

### From Tau Ceti

- `TauCeti.triple_product_eq_zero_iff_mem_span_pair`
  (`TauCeti/LinearAlgebra/CrossProduct.lean`): over a field, for linearly independent `u, v`,
  `x · (u × v) = 0` exactly when `x` lies in the span of `u` and `v`; used in step 2 of the route
  of 3.1.

## References

- [Schultz] R. Schultz, *Essential Concepts of Projective Geometry*, course notes, Purdue
  University (1973, corrected 1978), revised edition, University of California, Riverside, 2007.
  https://math.ucr.edu/~res/progeom/pg-all.pdf
- [Hartshorne] R. Hartshorne, *Foundations of Projective Geometry*, lecture notes, Harvard
  University, 1967.
  https://www.math.columbia.edu/~dejong/reu/lib/exe/fetch.php%3Fmedia=hartshorne_foundations_of_projective_geometry.pdf
- [Bordg] A. Bordg, *Projective Geometry*, Archive of Formal Proofs, 2018.
  https://www.isa-afp.org/entries/Projective_Geometry.html
