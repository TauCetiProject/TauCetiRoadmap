# Roadmap: the Hilbert cube, the countable product of lines, and Z-sets

**Summary.** The Hilbert cube `Q` is the countable product of copies of the unit interval, and `s`
is the countable product of copies of the real line. A closed subset `A` of a space `X` is a
*Z-set* when the identity of `X` can be approximated, as closely as any open cover prescribes, by
maps of `X` into the complement of `A`. This roadmap develops the topology of `Q` and `s`, the
theory of Z-sets in metrizable spaces and in absolute neighbourhood retracts, and the two basic
theorems of infinite-dimensional topology that rest on them.

The headline theorems are these.

- **Z-sets in ANRs.** For a closed subset `A` of an ANR `X` the following are equivalent: `A` is a
  Z-set; the complement of `A` is homotopy dense in `X`; for every `n`, every map of the `n`-cube
  into `X` can be approximated by maps into the complement of `A`. In a completely metrizable ANR,
  a closed set that is a countable union of Z-sets is a Z-set.
- **Approximation by Z-embeddings.** For every compact metrizable space `A`, the embeddings of `A`
  in `Q` whose image is a Z-set form a dense `G_δ` subset of the space of maps `A → Q`.
- **Anderson's homeomorphism extension theorem.** Every homeomorphism between two Z-sets of `Q`
  extends to a homeomorphism of `Q`, and if the given homeomorphism moves no point by `ε` or more
  in the standard metric of `Q`, the extension can be chosen with the same property.
- **Homogeneity.** For any two points of `Q` there is a homeomorphism of `Q` carrying one to the
  other (Keller). So `Q`, unlike a finite-dimensional cube, has no topologically distinguished
  boundary points.
- **Cap sets.** The pseudo-boundary of `Q`, the set of points with some coordinate equal to `0` or
  `1`, is a cap set, and any two cap sets of `Q` correspond under a homeomorphism of `Q`
  arbitrarily close to the identity. The complement of every cap set is homeomorphic to `s`.
- **Anderson's theorem.** The separable Hilbert space `ℓ²` is homeomorphic to `s`.

The AbsoluteRetractsAndExtensors roadmap supplies ANRs, control by open covers and homotopy dense
subsets, of which Z-sets are the complements. The CellLikeMapsAndNearHomeomorphisms roadmap
supplies the convergence criterion for infinite compositions of homeomorphisms, by which every
homeomorphism of `Q` here is built. Mathlib supplies the product topology, `unitInterval` and the
sequence space `lp`. The HilbertCubeManifolds roadmap continues with manifolds modelled on `Q`, and
the HilbertSpaceManifolds roadmap with manifolds modelled on `ℓ²`.

Layer 1 treats `Q`, `s`, the pseudo-interior and the pseudo-boundary. Layer 2 treats Z-sets in
metrizable spaces and in ANRs, and the approximation of maps into `Q` by Z-embeddings. Layer 3
proves the homeomorphism extension theorem and homogeneity. Layer 4 treats cap sets and proves
that `ℓ²` is homeomorphic to `s`.

## Conventions

- **The Hilbert cube.** `Q` is `ℕ → unitInterval` with the product topology. Coordinates are
  indexed from `0`. No statement depends on the choice of `[0, 1]` over `[−1, 1]`: §1.1 proves that
  every countably infinite product of nondegenerate compact intervals is homeomorphic to `Q` by the
  coordinatewise affine map.
- **The standard metric.** `ρ x y = ∑' n, 2⁻ⁿ⁻¹ * |x n − y n|` on `Q`. It induces the product
  topology (§1.1) and `Q` has `ρ`-diameter `1`. Mathlib provides no metric space instance on a
  countably infinite product, and none is declared: statements with an `ε` name `ρ`, and all other
  statements use open covers.
- **The product of lines.** `s` is `ℕ → ℝ` with the product topology. The *pseudo-interior* of `Q`
  is `{x | ∀ n, 0 < x n ∧ x n < 1}` and the *pseudo-boundary* `B(Q)` is its complement. The
  *endfaces* are `W n 0 = {x | x n = 0}` and `W n 1 = {x | x n = 1}`.
- **Hilbert space.** `ℓ²` is Mathlib's `lp (fun _ : ℕ => ℝ) 2`.
- **Covers and control.** Open covers, `𝒰`-closeness and `𝒰`-homotopies are those of
  AbsoluteRetractsAndExtensors §2.1; ANR and AR are as in that roadmap; homotopy dense subsets are
  those of its §5.1; `Iⁿ` is `Fin n → unitInterval`.
- **Z-sets.** A subset `A` of a topological space `X` is a *Z-set* when it is closed and for every
  open cover `𝒰` of `X` there is a continuous `f : X → X` with `f x ∉ A` for all `x` that is
  `𝒰`-close to the identity. It is a *strong Z-set* when `f` can moreover be chosen with
  `closure (range f)` disjoint from `A`. A *σ-Z-set* is a countable union of Z-sets. A *Z-embedding*
  is a closed embedding whose range is a Z-set.
- **Homes.** `TauCeti/Topology/HilbertCube/` for Layers 1, 3 and 4 and `TauCeti/Topology/ZSet/`
  for Layer 2.

## Layer 1: the Hilbert cube and the product of lines

### 1.1 The Hilbert cube

Prove the basic properties of `Q`.

- `Q` is compact, metrizable, connected, locally connected, contractible and an AR
  (AbsoluteRetractsAndExtensors §§1.2, 1.4).
- `ρ` is a metric inducing the product topology, `ρ x y ≤ 1`, and `ρ` is convex in the sense that
  `ρ ((1 − t) x + t y) x = t * ρ x y` for the coordinatewise convex combination.
- **Reindexing.** For every countably infinite type `ι`, `ι → unitInterval` is homeomorphic to `Q`.
  Hence `Q × Q`, `ℕ → Q`, `Q × unitInterval` and `Q × Iⁿ` are homeomorphic to `Q`, by
  homeomorphisms that permute and regroup coordinates. For real numbers `a n < b n`, the product
  of the intervals `Set.Icc (a n) (b n)` is homeomorphic to `Q` by the coordinatewise affine map.
- **The convex model.** The subset `{x | ∀ n, |x n| ≤ 1 / (n + 1)}` of `ℓ²` is compact and convex,
  and the map sending `x` to the sequence `((n + 1) * x n + 1) / 2` is a homeomorphism from it onto
  `Q`.
- **Universality.** Every separable metrizable space embeds in `Q`, and every compact metrizable
  space is homeomorphic to a closed subset of `Q`.
- `Q` is not homeomorphic to `Iⁿ` for any `n`: the covering dimension of `Q` is infinite, because
  `Q` contains a closed copy of every `Iⁿ` and `Iⁿ` has covering dimension `n`.
- Coordinate projections `Q → Iⁿ` onto the first `n` coordinates, and the sections `Iⁿ → Q` that
  fill the remaining coordinates with a fixed value, satisfy `ρ (section (proj x)) x ≤ 2⁻ⁿ`.

*Needs:* Mathlib `unitInterval`, `Pi.topologicalSpace`, `isCompact_univ_pi`, `lp`,
`TopologicalSpace.exists_embedding_l_infty`; Tau Ceti `TauCeti.coveringDimension`;
AbsoluteRetractsAndExtensors §§1.2, 1.4.

**Checks.**

- `ρ 0 1 = 1` for the constant sequences `0` and `1`, and `ρ x y = 2⁻ⁿ⁻¹` for two points differing
  only in coordinate `n`, where they are `0` and `1`.
- The sup distance `sup_n |x n − y n|` does not induce the product topology: the points `e n`
  with a single coordinate `1` in position `n` converge to `0` in `Q` and stay at sup distance `1`.
- In the convex model the weights `1 / (n + 1)` are square summable; the subset
  `{x | ∀ n, |x n| ≤ 1}` of `ℓ²` is not compact and is not homeomorphic to `Q`.

### 1.2 The pseudo-interior and the pseudo-boundary

Prove:

- the pseudo-interior is homeomorphic to `s` by a coordinatewise homeomorphism `(0, 1) ≃ ℝ`; it is
  a dense `G_δ` subset of `Q`, an AR, not locally compact and not σ-compact;
- the pseudo-boundary is the union of the endfaces, each endface is homeomorphic to `Q`, and the
  pseudo-boundary is a dense, σ-compact, connected subset of `Q`;
- the pseudo-interior is homotopy dense in `Q`, through `h (t, x) n = (1 − t) * x n + t / 2`;
- the pseudo-boundary is homotopy dense in `Q`: there is a homotopy `h` from the identity such
  that for `t > 0` some coordinate of `h (t, x)` is `0`, obtained for `t` between `1 / (n + 2)` and
  `1 / (n + 1)` by first moving coordinate `n + 1` linearly to `0` while coordinate `n` is `0`, and
  then restoring coordinate `n`;
- `s` is separable, completely metrizable, an AR, and every compact subset of `s` has empty
  interior; `s × s`, `ℕ → s` and `s × ℝ` are homeomorphic to `s` by regrouping coordinates.

*Needs:* Mathlib `Pi.topologicalSpace`, `IsGδ`, `IsSigmaCompact`; §1.1; AbsoluteRetractsAndExtensors
§§1.2, 5.1.

**Checks.**

- In `I¹ = [0, 1]` the analogue of the pseudo-boundary is the two-point set `{0, 1}`, which is not
  dense and not homotopy dense. In `Q` both the pseudo-interior and the pseudo-boundary are
  homotopy dense, which is possible only because neither is closed.
- The point with all coordinates `1/2` lies in the pseudo-interior, and the points equal to it
  except for a `0` in coordinate `n` lie in the pseudo-boundary and converge to it.

## Layer 2: Z-sets

### 2.1 Z-sets in metrizable spaces

Define Z-sets, strong Z-sets, σ-Z-sets and Z-embeddings as in the Conventions. Prove the API, for a
metrizable space `X`.

- A closed subset of a Z-set is a Z-set. The image of a Z-set under a homeomorphism is a Z-set. A
  strong Z-set is a Z-set. The empty set is a strong Z-set.
- A Z-set has empty interior, and its complement is dense.
- **Compact metric form.** If `X` is a compact metric space, a closed `A ⊆ X` is a Z-set if and
  only if for every `ε > 0` there is a continuous `f : X → X ∖ A` with `dist (f x) x < ε` for all
  `x`; every Z-set of `X` is then a strong Z-set.
- If the complement of a closed set `A` is homotopy dense in `X`, then `A` is a Z-set
  (AbsoluteRetractsAndExtensors §5.1, the control statement).

*Needs:* AbsoluteRetractsAndExtensors §§2.1, 5.1.

**Checks.**

- `{0}` is a Z-set in `[0, 1]`, through `f x = (1 − ε) x + ε`; `{1/2}` is not, since a map
  `[0, 1] → [0, 1] ∖ {1/2}` has connected image on one side of `1/2` and moves `0` or `1` by at
  least `1/2`.
- In a discrete space the only Z-set is the empty set. In `ℚ` every nowhere dense closed set is a
  Z-set, so Z-sets are not informative outside ANRs.
- A closed set with empty interior need not be a Z-set: `{1/2} ⊆ [0, 1]`.

### 2.2 Z-sets in ANRs

Let `X` be an ANR and `A ⊆ X` closed. Prove that the following are equivalent.

1. `A` is a Z-set.
2. `X ∖ A` is homotopy dense in `X`.
3. For every `n`, every continuous `f : Iⁿ → X` and every open cover `𝒰` of `X` there is a
   continuous `g : Iⁿ → X ∖ A` that is `𝒰`-close to `f`.
4. For every open `U ⊆ X`, every `n` and every continuous `f : Iⁿ → U` with `f (∂Iⁿ) ∩ A = ∅`
   there is a homotopy in `U`, stationary on `∂Iⁿ`, from `f` to a map into `U ∖ A`.

(Toruńczyk, *Concerning locally homotopy negligible sets and characterization of ℓ₂-manifolds*;
van Mill, *Infinite-Dimensional Topology*, Chapter 7, section "Z-Sets in ANR's"; Sakai, *Topology
of Infinite-Dimensional Manifolds*, §2.8.) The equivalence of 2 and 4 is
AbsoluteRetractsAndExtensors §5.2; 2 ⇒ 1 is §2.1; 1 ⇒ 3 is immediate; for 3 ⇒ 4, approximate `f` by
a map into `U ∖ A`, join the two by a small homotopy (AbsoluteRetractsAndExtensors §2.3), and
correct the homotopy on `∂Iⁿ × unitInterval` by approximating it, as a map of an `n`-cube, into the
complement of `A`.

Consequences, each a target.

- **Unions.** A finite union of Z-sets of an ANR is a Z-set. In a completely metrizable ANR, a
  closed set that is a countable union of Z-sets is a Z-set: for each `n`, the maps `Iⁿ → X` that
  miss a given Z-set form a dense open subset of the completely metrizable space `C(Iⁿ, X)`, and
  the Baire category theorem applies.
- **Local nature.** If `A` is a Z-set of an ANR `X` and `U ⊆ X` is open, then `A ∩ U` is a Z-set
  of `U`. A closed subset `A` of an ANR `X` is a Z-set if and only if every point of `A` has an
  open neighbourhood `U` in `X` such that `A ∩ U` is a Z-set of `U`.
- **Products.** If `A` is a Z-set in an ANR `X` and `Y` is an ANR, then `A × Y` is a Z-set in
  `X × Y`.
- **Maps of compacta.** If `A` is a Z-set in an ANR `X`, then for every compact metrizable space
  `K`, every continuous `f : K → X` and every open cover `𝒰` of `X` there is a continuous
  `g : K → X ∖ A` that is `𝒰`-close to `f`.
- **Strong Z-sets.** Every Z-set of a locally compact ANR is a strong Z-set. In ANRs that are not
  locally compact a Z-set need not be a strong Z-set: in
  `X = [0, 1] × {0} ∪ {2⁻ⁿ | n : ℕ} × [0, 1] ⊆ ℝ²` the point `(0, 0)` is a Z-set and not a strong
  Z-set (Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, Example A2, due to
  Bowers and Walsh).
- **Cubes.** A closed subset of `Iⁿ` is a Z-set if and only if it is contained in the boundary
  `∂Iⁿ`, the set of points with some coordinate equal to `0` or `1`.
- **The Hilbert cube.** Each endface of `Q` is a Z-set. A closed subset of `Q` that is contained in
  the pseudo-interior, or contained in the pseudo-boundary, is a Z-set; in particular every point
  of `Q` and every compact subset of the pseudo-interior is a Z-set. A closed subset of `Q` whose
  projection to coordinate `n` is a single point for infinitely many `n` (a set of *infinite
  deficiency*) is a Z-set.

*Needs:* §§1.1, 1.2, 2.1; AbsoluteRetractsAndExtensors §§2.2, 2.3, 5.1, 5.2; Mathlib
`BaireSpace` for completely metrizable spaces, `ContinuousMap` with the compact-open topology.

**Checks.**

- The centre of `I²` is not a Z-set of `I²`: statement 3 fails for the identity map of `I²`, by
  the no-retraction theorem. Every point of `Q` is a Z-set. So a homeomorphism `Q ≃ₜ Iⁿ` cannot
  exist for a second reason, independent of dimension.
- The closed set `{x | x 0 = 1/2}` has empty interior and is not a Z-set of `Q`: its complement
  is disconnected, while a homotopy dense subset of the path connected space `Q` is path
  connected.
- The pseudo-boundary is a countable union of Z-sets of `Q` and is not a Z-set: it is dense and
  not closed. The closedness hypothesis in the countable union theorem is needed.

### 2.3 Approximation by Z-embeddings in the Hilbert cube

Let `A` be a compact metrizable space, and give `C(A, Q)` the uniform metric induced by `ρ`. Prove:

- the Z-embeddings `A → Q` form a dense `G_δ` subset of `C(A, Q)` (van Mill, *Infinite-Dimensional
  Topology*, Chapter 6, section "Z-Sets");
- **relative form**: if `B ⊆ A` is closed, `f : C(A, Q)` restricts to a Z-embedding of `B`, and
  `ε > 0`, there is a Z-embedding `g : A → Q` with `g = f` on `B` and `ρ (g a) (f a) < ε` for all
  `a`;
- every map `A → Q` is within `ε` of an embedding with image in a single endface, and within `ε`
  of an embedding with image in the pseudo-interior.

*Needs:* §§1.1, 2.2; Mathlib `IsGδ`, `BaireSpace`, `ContinuousMap` with the compact-open topology.

**Checks.**

- For `A = Q` and `f` the identity, the map `x ↦ (x 0, …, x (n − 1), 0, x n, x (n + 1), …)` that
  inserts a `0` in coordinate `n` is an embedding of `Q` onto the endface `W n 0`, a Z-set, and it
  is within `2⁻ⁿ` of the identity for `ρ`.
- For `A = Iⁿ` and the target `Iⁿ` in place of `Q` the statement fails: no embedding of `Iⁿ` in
  `Iⁿ` has image a Z-set, since by invariance of domain the image has interior points, and these
  are not in `∂Iⁿ`.

## Layer 3: homeomorphism extension and homogeneity

### 3.1 The homeomorphism extension theorem

Prove **Anderson's theorem with estimates** (van Mill, *Infinite-Dimensional Topology*, Chapter 6,
section "The Estimated Homeomorphism Extension Theorem"; Sakai, *Topology of Infinite-Dimensional
Manifolds*, §2.10): let `A`, `B` be Z-sets of `Q`, `h : A ≃ₜ B` a homeomorphism and `ε > 0` with
`ρ (h a) a < ε` for all `a ∈ A`. Then there is a homeomorphism `H : Q ≃ₜ Q` with `H a = h a` for
`a ∈ A` and `ρ (H x) x < ε` for all `x`.

Targets:

- the theorem for `A`, `B` contained in a single endface, by a homeomorphism of `Q` that slides
  along the corresponding coordinate;
- **moving Z-sets into the pseudo-boundary**: for every Z-set `A` of `Q` and `ε > 0` there is a
  homeomorphism `H` of `Q` with `ρ (H x) x < ε` for all `x` and `H '' A` contained in an endface;
- the estimated theorem;
- its corollary without estimates: every homeomorphism between Z-sets of `Q` extends to a
  homeomorphism of `Q` (take `ε > 1`);
- **compacta in `s`**: every homeomorphism between two compact subsets of `ℕ → ℝ` extends to a
  homeomorphism of `ℕ → ℝ` (van Mill, the same chapter, section "The Estimated Homeomorphism
  Extension Theorem for Compacta in s").

The homeomorphisms are limits of infinite left products obtained from the inductive convergence
criterion (CellLikeMapsAndNearHomeomorphisms §1.2).

*Needs:* §§1.1, 1.2, 2.2, 2.3; CellLikeMapsAndNearHomeomorphisms §1.2.

**Checks.**

- For `A = {x}` and `B = {y}` the theorem gives a homeomorphism of `Q` moving `x` to `y` and
  moving no point by `ρ x y + δ` or more, for every `δ > 0`.
- The theorem is false for `I²`. The set of the four corners is a Z-set of `I²`, and the
  bijection of it that exchanges `(1, 0)` and `(1, 1)` and fixes the other two corners is a
  homeomorphism between Z-sets that does not extend: a homeomorphism of `I²` restricts to a
  homeomorphism of the boundary circle, which preserves or reverses the cyclic order of the
  corners.

### 3.2 Homogeneity

Prove:

- **homogeneity** (Keller): for all `x y : Q` there is `H : Q ≃ₜ Q` with `H x = y`;
- **estimated form**: `H` can be chosen with `ρ (H z) z < ε` for all `z` whenever `ρ x y < ε`;
- **strong `n`-homogeneity**: for distinct points `x 1, …, x n` and distinct points `y 1, …, y n`
  of `Q` there is a homeomorphism of `Q` with `H (x i) = y i` for all `i`;
- for every Z-set `A` of `Q` there is a homeomorphism of `Q` carrying `A` into the endface `W 0 0`,
  and for every compact subset `K` of the pseudo-interior there is one carrying `K` into `W 0 0`;
- the pseudo-interior and the pseudo-boundary are not preserved by all homeomorphisms of `Q`:
  some homeomorphism of `Q` maps a point of one to a point of the other.

*Needs:* §§2.2, 3.1.

**Checks.**

- `Iⁿ` is not homogeneous for `n ≥ 1`: no homeomorphism moves a boundary point to an interior
  point, since the first is a Z-set and the second is not (§2.2).
- The estimated form for `x = y` allows the identity; for `ρ x y = 1`, the constant sequences `0`
  and `1`, every homeomorphism with `H x = y` moves some point by at least `1`, and the theorem
  provides one that moves no point by `1 + δ`.

## Layer 4: cap sets and the homeomorphism of Hilbert space with the product of lines

### 4.1 Cap sets

A subset `M` of `Q` is a *cap set* when `M = ⋃ n, M n` for an increasing sequence of Z-sets `M n`
of `Q` with the following *absorption property*: for every `ε > 0`, every `n` and every Z-set `K`
of `Q` there are `m ≥ n` and an embedding `e : K → M m` with `e x = x` for `x ∈ K ∩ M n` and
`ρ (e x) x < ε` for all `x ∈ K`.

Prove (Anderson; Chapman, *Dense sigma-compact subsets of infinite-dimensional manifolds*; van
Mill, *Infinite-Dimensional Topology*, Chapter 6, section "Absorbers"):

- a cap set is a dense σ-compact σ-Z-set, and the image of a cap set under a homeomorphism of `Q`
  is a cap set;
- **the pseudo-boundary is a cap set**, with `M n` the union of the endfaces `W k 0`, `W k 1` for
  `k ≤ n`;
- **uniqueness**: for cap sets `M`, `N` of `Q` and `ε > 0` there is a homeomorphism `H : Q ≃ₜ Q`
  with `H '' M = N` and `ρ (H x) x < ε` for all `x`. The proof is a back-and-forth construction:
  alternately extend, by §3.1, a homeomorphism defined on `M n` into `N` and one defined on `N n`
  into `M`, with motions small enough for the convergence criterion;
- the complement of every cap set of `Q` is homeomorphic to `s`;
- if `M` is a cap set and `K` is a Z-set of `Q`, then `M ∪ K` is a cap set, and so
  `Q ∖ (M ∪ K)` is homeomorphic to `s`. In particular the pseudo-interior with a compact subset
  removed is homeomorphic to `s`, and `s` with a compact subset removed is homeomorphic to `s`.

*Needs:* §§1.2, 2.2, 2.3, 3.1; CellLikeMapsAndNearHomeomorphisms §1.2.

**Checks.**

- A single endface is a Z-set and not a cap set: it is not dense.
- A cap set contains a closed copy of `Q`: absorb an endface. So a countable dense subset of `Q`,
  although it is a dense σ-compact σ-Z-set, is not a cap set; the absorption property is not
  implied by density.
- `Q` itself is not a cap set, since it is not a σ-Z-set of itself by the Baire category theorem.

### 4.2 Hilbert space is homeomorphic to the product of lines

Prove **Anderson's theorem**: `ℓ²` is homeomorphic to `ℕ → ℝ` (Anderson, *Hilbert space is
homeomorphic to the countable infinite product of lines*; van Mill, *Infinite-Dimensional
Topology*, Chapter 6, section "Hilbert Space is Homeomorphic to the Countable Infinite Product of
Lines").

The proof in the cited section of van Mill rests on the homeomorphism extension theorem (§3.1)
and on the uniqueness of absorbing sets of the kind treated in §4.1; it uses nothing beyond
Layers 1 to 3 and §4.1.

Consequences, each a target.

- `ℓ²` is homeomorphic to the pseudo-interior of `Q`, and `ℕ → ℓ²` with the product topology is
  homeomorphic to `ℓ²`, since `ℕ → s` is homeomorphic to `s` (§1.2).
- `ℓ²` with a compact subset removed is homeomorphic to `ℓ²` (§4.1). In particular `ℓ²` is
  homeomorphic to `ℓ²` with a point removed.
- Every homeomorphism between compact subsets of `ℓ²` extends to a homeomorphism of `ℓ²` (§3.1).
- Every compact subset of `ℓ²` is a Z-set of `ℓ²`.

*Needs:* §§1.1, 1.2, 3.1, 4.1; Mathlib `lp`.

**Checks.**

- The statement is topological only: `ℓ²` is a normed space and `ℕ → ℝ` is not normable, so no
  linear homeomorphism exists.
- `ℝⁿ` with a point removed is not homeomorphic to `ℝⁿ`, by the fundamental group or homology of a
  sphere; the corresponding statement for `ℓ²` holds.

## Scope and ownership

This roadmap owns:

- the Hilbert cube `Q`, its standard metric, its reindexing homeomorphisms, its convex model in
  `ℓ²`, the pseudo-interior, the pseudo-boundary and the endfaces, and the space `s` (Layer 1);
- Z-sets, strong Z-sets, σ-Z-sets and Z-embeddings in metrizable spaces, the characterisations of
  Z-sets in ANRs and their consequences, and the approximation of maps of compacta into `Q` by
  Z-embeddings (Layer 2);
- Anderson's homeomorphism extension theorem for Z-sets of `Q` with estimates, the extension
  theorem for compacta in `s`, and the homogeneity of `Q` (Layer 3);
- cap sets of `Q`, their uniqueness, and the theorem that `ℓ²` is homeomorphic to `s` (Layer 4).

The following belong elsewhere.

- Manifolds modelled on `Q`, their stability, Z-set unknotting in them, the disjoint cells
  property, Toruńczyk's and Edwards's theorems, and Keller's theorem that infinite-dimensional
  compact convex sets are Hilbert cubes belong to HilbertCubeManifolds.
- Manifolds modelled on `ℓ²`, the Anderson–Kadec theorem for Fréchet spaces, and strong Z-sets and
  discrete approximation in spaces that are not locally compact belong to HilbertSpaceManifolds.
- ANRs, control by covers and homotopy dense subsets belong to AbsoluteRetractsAndExtensors; the
  convergence criterion for compositions of homeomorphisms belongs to
  CellLikeMapsAndNearHomeomorphisms §1.2.
- The Cantor space, the Baire space and the characterisations of zero-dimensional spaces belong to
  CantorSetAndCompactMetricSpaces, which states no characterisation of the Hilbert cube.
- Finite-dimensional cap sets, absorbing sets for Borel classes, and manifolds modelled on
  incomplete spaces such as the linear span of the Hilbert cube in `ℓ²` are not part of this
  roadmap.
- Hilbert cubes of uncountable weight (Tychonoff cubes) and nonseparable Hilbert spaces are not
  part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/UnitInterval.lean`: `unitInterval`.
  `Mathlib/Topology/Constructions.lean` and `Mathlib/Topology/Compactness/Compact.lean`: the
  product topology and Tychonoff's theorem `isCompact_univ_pi`.
- `Mathlib/Analysis/Normed/Lp/lpSpace.lean`: `lp`.
- `Mathlib/Topology/Metrizable/Urysohn.lean`: `TopologicalSpace.exists_embedding_l_infty`.
- `Mathlib/Topology/GDelta/Basic.lean`: `IsGδ`. `Mathlib/Topology/Baire/CompleteMetrizable.lean`:
  the Baire category theorem for completely metrizable spaces.
- `Mathlib/Topology/ContinuousMap/Compact.lean`: the uniform metric on `C(A, Y)` for compact `A`
  and metric `Y`.
- Mathlib has no Z-sets and no homeomorphism between `ℓ²` and `ℕ → ℝ`.

### From Tau Ceti

- `TauCeti/Topology/Dimension/Covering.lean`: `TauCeti.coveringDimension`, used only for the
  statement that `Q` has infinite covering dimension (§1.1).

### From TauCetiRoadmap.AbsoluteRetractsAndExtensors

- Conventions and §1.1: ANR and AR. §1.2: convex sets are ARs. §1.4: countable products of ARs.
- §2.1: covers, `𝒰`-closeness, `𝒰`-homotopies. §2.2: homotopy extension. §2.3: small homotopies.
- §5.1: homotopy dense subsets, with control. §5.2: their characterisation in ANRs.

### From TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms

- §1.2: the inductive convergence criterion for left products of homeomorphisms, compact form.

## References

- R. D. Anderson, *Hilbert space is homeomorphic to the countable infinite product of lines*,
  Bull. Amer. Math. Soc. 72 (1966), 515–519.
- R. D. Anderson, *On topological infinite deficiency*, Michigan Math. J. 14 (1967), 365–383.
- C. Bessaga and A. Pełczyński, *Selected Topics in Infinite-Dimensional Topology*, Monografie
  Matematyczne 58, PWN, Warsaw, 1975.
- T. A. Chapman, *Dense sigma-compact subsets of infinite-dimensional manifolds*, Trans. Amer.
  Math. Soc. 154 (1971), 399–426.
- T. A. Chapman, *Lectures on Hilbert Cube Manifolds*, CBMS Regional Conference Series in
  Mathematics 28, American Mathematical Society, 1976.
- O.-H. Keller, *Die Homoiomorphie der kompakten konvexen Mengen im Hilbertschen Raum*, Math.
  Ann. 105 (1931), 748–758.
- J. van Mill, *Infinite-Dimensional Topology: Prerequisites and Introduction*, North-Holland
  Mathematical Library 43, North-Holland, Amsterdam, 1989. Chapter 6, sections "Z-Sets", "The
  Estimated Homeomorphism Extension Theorem for Compacta in s", "The Estimated Homeomorphism
  Extension Theorem", "Absorbers" and "Hilbert Space is Homeomorphic to the Countable Infinite
  Product of Lines"; Chapter 7, section "Z-Sets in ANR's".
- K. Sakai, *Topology of Infinite-Dimensional Manifolds*, Springer Monographs in Mathematics,
  Springer, 2020. §2.8 (Z-sets and strong Z-sets in ANRs), §2.10 (Z-sets in the Hilbert cube and
  Q-manifolds).
- H. Toruńczyk, *Concerning locally homotopy negligible sets and characterization of
  ℓ₂-manifolds*, Fund. Math. 101 (1978), 93–110.
- H. Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, Fund. Math. 125 (1985),
  89–93. §A (Z-sets and strong Z-sets).
