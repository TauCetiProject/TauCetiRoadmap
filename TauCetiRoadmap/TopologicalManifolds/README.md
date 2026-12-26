# Roadmap: topological manifolds

**Summary.** A topological manifold is a Hausdorff, second countable space locally homeomorphic to
`ℝⁿ` or to a half-space, with no further structure. This roadmap builds the theory of such
manifolds that Kirby and Siebenmann developed in their *Foundational Essays*: how far a topological
manifold is from a PL or smooth one, and which of the classical theorems of high-dimensional
topology hold without any structure at all. Its objects are the topological tangent bundle (a
microbundle, made into an `ℝⁿ`-bundle by Kister's theorem), the group `TOP(n)` of homeomorphisms
of `ℝⁿ` fixing the origin and its classifying space `BTOP(n)`, the homotopy fibres `TOP/PL`,
`TOP/O` and `G/TOP`, and the Kirby–Siebenmann class `ks(M) ∈ H⁴(M; ℤ/2)`.

The headline theorems are these.

- *Homotopy type.* Every topological manifold has the homotopy type of a countable CW complex, and
  every compact one, in every dimension, has the homotopy type of a finite CW complex and a
  well-defined simple homotopy type.
- *Stable homeomorphism and annulus theorems* (Kirby). For `n ≥ 5` every orientation-preserving
  homeomorphism of `ℝⁿ` is a finite composite of homeomorphisms each of which is the identity on a
  nonempty open set; consequently two disjoint nested locally flat `(n − 1)`-spheres in `ℝⁿ` bound
  an annulus, and `π₀ TOP(n) = ℤ/2`.
- *Classification of PL structures* (Kirby–Siebenmann). `TOP/PL` is an Eilenberg–MacLane space
  `K(ℤ/2, 3)`. A topological manifold of dimension at least six, or of dimension five relative to a
  PL structure near its boundary, has a PL structure if and only if `ks(M) = 0`, and the isotopy
  classes of PL structures then form a torsor for `H³(M; ℤ/2)`. So the Hauptvermutung fails: for
  `n ≥ 5` the torus `Tⁿ` carries PL structures that are not PL homeomorphic to the standard one,
  and for `n ≥ 6` there are closed simply connected topological manifolds with no PL structure.
- *Smoothing.* `Θ₅ = 0` and `Γ₅ = Γ₆ = 0`, so every PL manifold of dimension at most seven is
  smoothable, uniquely up to isotopy in dimension at most six. `BO → BTOP` is a rational
  equivalence, so the rational Pontryagin classes of topological manifolds are defined and are
  topological invariants (Novikov).
- *Handles, s-cobordism and Poincaré.* Topological manifolds of dimension at least six have handle
  decompositions, the s-cobordism theorem holds for topological h-cobordisms of dimension at least
  six, and a topological manifold of dimension `n ≥ 5` homotopy equivalent to `Sⁿ` is homeomorphic
  to it; lens spaces of dimension at least five are homeomorphic exactly when diffeomorphic.
- *Transversality, bordism and surgery.* Topological transversality holds whenever nothing of
  dimension four is involved, locally flat codimension-two submanifolds of manifolds of dimension
  at least five have normal `ℝ²`-bundles, the PL and topological bordism theories are represented
  by Thom spectra `MSPL` and `MSTOP`, and the surgery exact sequence holds for topological manifolds
  of dimension at least five.

The roadmap rests on SurgeryTheory, which supplies PL topology (regular neighbourhoods, PL handles,
the PL s-cobordism theorem), the microbundle carrier and `BPL`, spherical fibrations and `G/PL`, the
L-groups and the surgery exact sequence for smooth and PL manifolds, and the classification of PL
homotopy tori, the input to Kirby's torus trick. It uses WhiteheadTorsionAndSCobordism for
Whitehead torsion, Chapman's theorem and the smooth h-cobordism theorem, and GeometricTopology for
collars, PL manifolds and Whitehead triangulations. It takes from FourManifolds the
Černavskii–Edwards–Kirby theorem, which makes the homeomorphism group of a compact manifold locally
contractible, and the stable map `BTOP → BG` with its homotopy fibre `G/TOP`. It proves the cases of
GeometricTopology's annulus theorem in dimensions at least five.

Layer 1 builds topological `ℝⁿ`-bundles, `TOP(n)`, the classifying spaces and the tangent
classifier. Layer 2 proves that manifolds have CW type and stable normal microbundles. Layer 3
builds the torus trick and stable homeomorphisms, deduces the local contractibility of
homeomorphism groups, and proves `Θ₅ = 0`.
Layer 4 proves the stable homeomorphism and annulus theorems, concordance handle straightening,
concordance implies isotopy and the product structure theorem. Layer 5 proves the classification
theorem, computes `TOP/PL` and classifies PL structures. Layer 6 is smoothing theory. Layer 7 treats
topological handlebodies, the s-cobordism theorem, the Poincaré conjecture in high dimensions and
the Whitehead spectrum. Layer 8 is transversality, normal bundles, bordism and general position, and
Layer 9 is topological surgery.

## Conventions

- **Topological manifolds.** A topological manifold of dimension `n` is a type `M` with
  `[TopologicalSpace M] [T2Space M] [SecondCountableTopology M]` and a Mathlib `ChartedSpace H M`,
  where `H` is `EuclideanSpace ℝ (Fin n)` (no boundary) or `EuclideanHalfSpace n` (boundary
  allowed); there is no groupoid condition, every chart being a homeomorphism onto an open subset.
  No bundled manifold record is introduced. `∂M` and `int M` are Mathlib's boundary and interior
  for the model with corners `𝓡∂ n`. Compact means compact with possibly nonempty boundary; closed
  means compact with empty boundary; open means without boundary and with no compact component.
- **Categories.** CAT is Diff, PL or TOP. A smooth manifold is a topological manifold with
  `IsManifold (𝓡 n) ∞ M` (or `𝓡∂ n`); a PL manifold is one with
  `HasGroupoid M (TauCeti.PLGroupoid I)`, as in GeometricTopology §1.6 and SurgeryTheory. A smooth
  manifold is a PL manifold through its Whitehead triangulation (GeometricTopology §11.3).
- **Structures.** A PL (smooth) structure on a topological manifold `M` is a maximal PL (smooth)
  atlas of charts of `M`, that is a `ChartedSpace H M` instance for the given topology with
  `HasGroupoid` for the PL groupoid (`IsManifold`), two instances being the same structure when
  their union is still PL (smooth) compatible. A structure Σ on `M` *near* a closed set `C` is a
  structure on some open neighbourhood of `C`; two structures *agree near* `C` when they agree on
  some open neighbourhood. Two structures `Σ₀, Σ₁` on `M` are *isotopic* (rel `C`) when there is an
  ambient isotopy `h_t` of `M` (Tau Ceti `TauCeti.AmbientIsotopy`), fixed near `C`, with `h₀ = id`
  and `h₁` a CAT isomorphism from `(M, Σ₀)` to `(M, Σ₁)`. They are *concordant* (rel `C`) when
  `M × [0, 1]` has a structure that is the product `Σ₀ × [0, ε)` near `M × 0`, `Σ₁ × (1 − ε, 1]`
  near `M × 1`, and a product near `C × [0, 1]`.
- **Relative cohomology.** For a closed set `C ⊆ M`, `H^k(M, C; A)` means the direct limit of the
  singular cohomology groups `H^k(M, U; A)` over open neighbourhoods `U` of `C`. When `C` is `∂M`,
  a union of boundary components, or a codimension-zero submanifold with collared frontier, it is
  the singular cohomology of the pair, by the collars of §1.1.
- **Microbundles.** The microbundle carrier, the tangent microbundle and PL microbundles are
  SurgeryTheory §2.1's. An `ℝⁿ`-bundle is a fibre bundle with fibre `ℝⁿ`, a section called the
  zero section and structure group `TOP(n)`; its underlying microbundle forgets everything but the
  germ near the zero section.
- **Classifying spaces.** `BTOP(n)` is GeneralizedCohomology §2.9's classifying space of the
  topological group `TOP(n)`. `BO = colim BO(n)` is TopologicalKTheory's (T1.5–T1.6), and `BPL`,
  `BG`, `G/O`, `G/PL` and `PL/O` are SurgeryTheory §§2.1, 3.1 and 3.2's. `BTOP = colim BTOP(n)`
  along `h ↦ h × id_ℝ`. All maps `BO → BPL → BTOP → BG` are actual maps, and `X/Y` means the
  homotopy fibre of `BX → BY` (GeneralizedCohomology §2.10), not a space with prescribed homotopy
  groups. `[X, Y]` is the set of homotopy classes of maps; it is used for `X` of CW type.
- **Stable tangent bundle.** For a topological manifold `M` of dimension `n`, `τ_M : M → BTOP(n)`
  classifies the tangent bundle (§1.5), and `τ_M : M → BTOP` its stabilization. For `M` with
  boundary these are defined on `M` through the open collar `M⁺ = M ∪ (∂M × [0, 1))`, which
  deformation retracts onto `M`.
- **Dimension hypotheses.** Every theorem states its own dimension bound; there is no global bound.
  Whenever a statement involves dimension four in one of the ways listed in §8.1 it is
  FourManifolds', and the statement here excludes it explicitly.
- "Proved here" means that the route is written out in full in this README; it claims no novelty.
  Kirby–Siebenmann's *Foundational Essays* is cited as KS by essay; a theorem number or page is
  given only where it has been checked, against the book or through the survey of Friedl, Nagel,
  Orson and Powell (FNOP), which quotes them.

## Layer 1: topological bundles and their classifying spaces

### 1.1 The microbundle API

On the carrier of SurgeryTheory §2.1, build the general theory of microbundles (Milnor,
*Microbundles I*, Topology 3 (1964)): restriction to a subspace, pullback along a map,
Whitney sum, product, isomorphism as germs near the zero section, and the induced microbundle
morphism of an open embedding. Prove that an open embedding of manifolds `U → M` identifies the
tangent microbundle of `U` with the restriction of that of `M`, that the tangent microbundle of a
product is the product of tangent microbundles, and that the tangent microbundle of a smooth
manifold is the microbundle underlying its tangent vector bundle (through the exponential map of
a Riemannian metric). Prove Brown's collaring theorem: the boundary of a topological manifold has
an open collar, an open embedding `∂M × [0, 1) → M` restricting to the identity on `∂M × 0`, unique
up to isotopy, and its relative form (Brown, *Locally flat imbeddings of topological manifolds*,
Ann. of Math. 75 (1962); KS, Essay I, Theorem A.2, p. 40, as quoted in FNOP). Define
`M⁺ = M ∪_(∂M) (∂M × [0, 1))`, a manifold without boundary into which `M` includes as a deformation
retract, and the tangent microbundle of `M` as the restriction of that of `M⁺`.

*Needs:* the SurgeryTheory roadmap §2.1; GeometricTopology §1.1.

**Checks.**

- The tangent microbundle of `ℝⁿ` is trivial, the map `(x, y) ↦ (x, y − x)` being a trivialization.
- The tangent microbundle of `S¹` is trivial; that of `S²` is not trivial, since its underlying
  vector bundle has Euler number 2.

### 1.2 TOP(n) and Kister's theorem

Define `TOP(n)` as the subgroup of homeomorphisms `h : ℝⁿ ≃ₜ ℝⁿ` with `h 0 = 0`, with Tau Ceti's
compact-open topology `TauCeti.instTopologicalSpaceHomeomorph` (the map and its inverse), which
makes it a topological group (`TauCeti.instIsTopologicalGroupHomeomorph`); `O(n) ⊆ TOP(n)`, and
`TOP(n) → TOP(n + 1)` is `h ↦ h × id_ℝ` (FNOP, Definition 6.3). Prove Kister's theorem: for a
microbundle ξ of fibre dimension `n` over a topological manifold or a locally finite simplicial
complex `B`, there is an open neighbourhood `F` of the zero section in the total space such that the
projection restricted to `F` is an `ℝⁿ`-bundle with structure group `TOP(n)` whose underlying
microbundle is ξ, and two `ℝⁿ`-bundles with isomorphic underlying microbundles are isomorphic
(Kister, *Microbundles are fibre bundles*, Ann. of Math. 80 (1964), Theorem 2 and Corollary 1; FNOP,
Theorem 6.17, states the case of manifold bases). Prove the Kister–Mazur theorem underlying it: the
inclusion of `TOP(n)` into the space `Emb₀(ℝⁿ)` of topological embeddings `(ℝⁿ, 0) → (ℝⁿ, 0)`, with
the compact-open topology, is a homotopy equivalence, through Kister's radial shrinking (Kister,
1964).

*Needs:* §1.1; Tau Ceti `TauCeti.instTopologicalSpaceHomeomorph`,
`TauCeti.instIsTopologicalGroupHomeomorph`; AlgebraicTopology §8.8.

**Checks.**

- `TOP(0)` is trivial, and `TOP(1)` has two path components, detected by orientation;
  `O(1) → TOP(1)` is a homotopy equivalence (Alexander's trick on the two half-lines).
- For the tangent microbundle of `ℝⁿ`, the open set `F` of Kister's theorem can be taken to be all
  of `ℝⁿ × ℝⁿ`, with the bundle chart `(x, y) ↦ (x, y − x)`.

### 1.3 BTOP(n), BTOP and the comparison maps

Define `BTOP(n)` and `BTOP` (Conventions) and prove that `[B, BTOP(n)]` is in bijection with
isomorphism classes of `ℝⁿ`-bundles over a paracompact space `B` of CW type
(GeneralizedCohomology §2.9), and through §1.2 with isomorphism classes of microbundles of fibre
dimension `n` when `B` is moreover a topological manifold or a locally finite simplicial complex.
Construct the maps `BO(n) → BPL(n) → BTOP(n)`: the first is SurgeryTheory §2.1's; the second
forgets the PL structure of a PL `ℝⁿ`-bundle (Kuiper–Lashof, SurgeryTheory §2.1, followed by
Kister, §1.2), compatibly with stabilization and Whitney sum. Prove that Whitney sum makes `BTOP` a
homotopy commutative and associative H-space and that `BPL → BTOP` is an H-map. Define `TOP/O`,
`TOP/PL` as the homotopy fibres of `BO → BTOP` and `BPL → BTOP`, with
the fibre sequence `PL/O → TOP/O → TOP/PL`. Define the orientation character `TOP(n) → ℤ/2`, sending
`h` to the sign of the degree of `h` on the local homology `H_n(ℝⁿ, ℝⁿ − 0) = ℤ`; it is locally
constant, so continuous. Its kernel is `STOP(n)`, and `BSTOP(n) → BTOP(n) → K(ℤ/2, 1)` is a fibre
sequence; composed with `BO(n) → BTOP(n)`, the second map is the first Stiefel–Whitney class.

*Needs:* §1.2; the SurgeryTheory roadmap §2.1; TopologicalKTheory T1.5–T1.6; GeneralizedCohomology §§2.9 and
2.10.

**Checks.**

- `BTOP(0)` is a point and `BTOP(1) ≃ BO(1) = ℝP^∞`.
- An orientation-reversing element of `TOP(n)` is not in the identity component, so `BTOP(n)` is
  not simply connected; a definition using only orientation-preserving homeomorphisms would give
  `BSTOP(n)`.

### 1.4 Spherical fibrations, BTOP → BG and G/TOP

The stable map `BTOP → BG`, by fibrewise one-point compactification, its homotopy fibre `G/TOP`
and the comparison `G/PL → G/TOP` are FourManifolds §3.6's. Deleting the zero section of an
`ℝⁿ`-bundle gives an `S^(n−1)`-fibration, since `ℝⁿ − 0 ≃ S^(n−1)`; construct from this the map
`BTOP(n) → BG_n` of SurgeryTheory §3.1, compatibly with stabilization, and prove that its
stabilization is FourManifolds' map up to homotopy. Route: the fibrewise one-point compactification
`E⁺` of an `ℝⁿ`-bundle `E` is the union of two open sets, `E` and the complement `E⁺ − 0` of the
zero section, each with fibres homeomorphic to `ℝⁿ`, meeting in `E − 0`; so `E⁺` is fibre homotopy
equivalent to the fibrewise unreduced suspension of `E − 0`, the fibrewise suspension along which
SurgeryTheory §3.1 forms `BG`. So `BO → BPL → BTOP → BG` commutes up to homotopy, and there are
fibre sequences `TOP/PL → G/PL → G/TOP` and `TOP/O → G/O → G/TOP`. Define Thom
spaces and the mod 2 Thom class of `ℝⁿ`-bundles through their spherical fibrations, and the
Stiefel–Whitney classes of topological bundles as those of SurgeryTheory §3.1. Prove that `w₁`
detects orientability and that the Stiefel–Whitney classes of the tangent bundle of a closed
topological manifold satisfy Wu's formula `w = Sq(v)`, with `v` the Wu class defined through the
Poincaré duality of AlgebraicTopology §6.4 (TangentialBordism §4.3 for the formula on Thom spaces).
Define a topological reduction of a stable spherical fibration and give `[K, G/TOP]` its group
structure by SurgeryTheory §3.2's argument for `[K, G/CAT]`, with `TOP` bundles in place of CAT
bundles.

*Needs:* §1.3; the SurgeryTheory roadmap §§3.1 and 3.2; FourManifolds §3.6; TangentialBordism §4.3;
AlgebraicTopology §6.4.

**Checks.**

- The composite `BO(n) → BTOP(n) → BG_n` is SurgeryTheory §3.1's map deleting the zero section of
  a vector bundle, so on `π₂` of the stable spaces it is the J-homomorphism `ℤ/2 → ℤ/2`, an
  isomorphism.
- The Stiefel–Whitney classes of a PL bundle regarded as a TOP bundle are its PL ones, since both
  are read off the same spherical fibration.

### 1.5 The tangent classifier

For a topological manifold `M` of dimension `n` define `τ_M : M → BTOP(n)` as the classifying map of
the `ℝⁿ`-bundle in its tangent microbundle (§1.2), unique up to homotopy, and its stabilization
`M → BTOP` (FNOP, Definition 6.18). Prove naturality for open embeddings and for products, that for
a PL manifold `τ_M` factors through `BPL(n)` by the PL tangent microbundle, and for a smooth
manifold through `BO(n)` by its tangent bundle, up to homotopy. Prove that a homeomorphism `f` of
manifolds satisfies `τ_N ∘ f ≃ τ_M`, so that the stable tangent bundle and its Stiefel–Whitney
classes are topological invariants.

*Needs:* §§1.1–1.4.

**Checks.**

- For `M = ℝⁿ` the classifier is null-homotopic; for `M = Sⁿ` the stable classifier is
  null-homotopic, `Sⁿ` bounding `Dⁿ⁺¹` in `ℝⁿ⁺¹`.
- For `M = ℝP²` the classifier is not null-homotopic, `w₁ ≠ 0`.

### Dependencies

Layer 1 uses SurgeryTheory §§2.1, 3.1 and 3.2, FourManifolds §3.6, TopologicalKTheory T1.5–T1.6,
GeneralizedCohomology §§2.9 and 2.10, TangentialBordism §4.3, AlgebraicTopology §§6.4 and 8.8,
GeometricTopology §1.1 and Tau Ceti.

## Layer 2: homotopy type and normal microbundles

### 2.1 CW type

Prove that every topological manifold `M`, with or without boundary, has the homotopy type of a
countable CW complex. For `M` without boundary, that `M` is a metric ANR of CW type is
DiffeomorphismGroupsOfThreeManifolds §1.1's conclusion for second-countable finite-dimensional
manifolds; this section adds manifolds with boundary and the countability. A half-space chart is an
open subset of a convex set, hence a metric ANR by the Dugundji theorem of that section, so `M` is
a separable metric ANR by its form of Hanner's local-to-global theorem; hence `M` is dominated by a
countable locally finite simplicial complex, the nerve of a countable locally finite open cover, and
a space dominated by a CW complex has CW type
(AlgebraicTopology §8.11, block 8.11a); countability follows from the countable nerve (Milnor, *On
spaces having the homotopy type of a CW-complex*, Trans. Amer. Math. Soc. 90 (1959), Theorem 1 and
Corollary 1). State it in Tau Ceti's vocabulary as `TauCeti.CWType M`, in all dimensions including
four.

*Needs:* the DiffeomorphismGroupsOfThreeManifolds roadmap §1.1; AlgebraicTopology §8.11; Tau Ceti
`TauCeti.CWType`.

**Checks.**

- The open Möbius band and the open surface of infinite genus have CW type; the second is not of
  finite CW type, its first homology being free of infinite rank.
- The long line is Hausdorff and locally Euclidean but not second countable, and is not covered:
  it is not metrizable, so Hanner's theorem does not apply.

### 2.2 Euclidean embeddings and stable normal microbundles

Prove that every topological manifold `M` of dimension `n` has a proper locally flat embedding as a
closed subset of some `ℝᴺ`, with `∂M` embedded in `ℝᴺ⁻¹ × 0` and `M` meeting it only there: take a
cover of `M` by `n + 1` open sets each a disjoint union of chart domains (dimension theory, with the
second countability of `M`) and a subordinate partition of unity `λᵢ`, and map
`x ↦ (λᵢ(x) φᵢ(x), λᵢ(x))ᵢ` with a proper function added; near a point where `λⱼ > 0` the image is
the graph of a continuous map over a chart, hence locally flat. Define normal microbundles of
locally flat submanifolds (FNOP, Definition 6.19). Prove Milnor's and Hirsch's stable existence and
uniqueness: for an embedding `M ⊆ ℝᴺ` as above, `M × 0 ⊆ ℝᴺ × ℝˢ` has a normal microbundle `ν` for
`s` large, `ν ⊕ τ_M` is trivial, and any two such normal microbundles, for embeddings in `ℝᴺ` and
`ℝᴺ'`, become isomorphic after adding trivial bundles (Milnor, *Microbundles I*; Hirsch, *On
normal microbundles*, Topology 5 (1966)). Define the stable normal bundle `ν_M : M → BTOP` as the
stable inverse of `τ_M`, and prove that for a smooth or PL manifold it is the image of the smooth or
PL stable normal bundle (SurgeryTheory §2.2).

*Needs:* §§1.1–1.5; the SurgeryTheory roadmap §2.2; GeometricTopology §1.1; Tau Ceti
`TauCeti.IsLocallyFlat`.

**Checks.**

- For `M = Sⁿ ⊆ ℝⁿ⁺¹` the normal microbundle is the trivial line bundle, and `ν_M` is trivial.
- The Alexander horned sphere in `ℝ³` has no normal microbundle, its complement not being simply
  connected on one side; local flatness is needed in the definition.

### Dependencies

Layer 2 uses Layer 1, DiffeomorphismGroupsOfThreeManifolds §1.1, AlgebraicTopology §8.11,
SurgeryTheory §2.2 and GeometricTopology §1.1.

## Layer 3: the torus trick, local contractibility and Θ₅ = 0

### 3.1 The immersion of the punctured torus

Let `Tⁿ = ℝⁿ/ℤⁿ`, let `D ⊆ Tⁿ` be a small closed smooth disc centred at `0`, `rD` the concentric
disc of `r` times its radius, and `T₀ = Tⁿ − D`, which is diffeomorphic to `Tⁿ − {0}`. Prove that
there is a smooth immersion `α : T₀ → ℝⁿ`, by Milnor's explicit construction (KS, Essay I, Appendix
B, pp. 43–45, a letter of Milnor). Say that a closed smooth manifold `M` of dimension `d` has
property (S) when it has a smooth embedding in `ℝ^(d+1)` together with a smooth disc `D_M ⊆ M` and a
hyperplane `P` such that orthogonal projection `M − D_M → P` is a submersion. A circle in `ℝ²` drawn
so that the two points where its tangent is perpendicular to `P` lie in one arc has (S). Prove
Milnor's theorem that if `M` has (S) then so does `M × S¹`, through the embedding
`(x, θ) ↦ r_θ(x + t(θ) ν(x))` of `M × S¹` in `ℝ^(d+2)`, where `ℝ^(d+1)` is placed in a half-space,
`r_θ` is the rotation through the angle θ about a codimension-two subspace, `ν` the unit normal of
`M` and `t` a small function chosen as in the letter. By induction `T^(n−1)` has (S) in `ℝⁿ`, so
`Tⁿ = T^(n−1) × S¹` has (S) in `ℝ^(n+1)`, and projection gives the immersion `Tⁿ − D → P ≅ ℝⁿ`.
Kirby uses this immersion and cites Hirsch for its existence (Kirby, 1969, Proposition 3, citing
Hirsch, *On embedding differentiable manifolds in euclidean space*, Ann. of Math. 73 (1961), Theorem
4.7); Milnor's construction replaces that citation. Prove that `α` pulls back the smooth structure
of `ℝⁿ` to the standard smooth structure of `T₀`, being a smooth immersion, and so, by the
uniqueness of Whitehead triangulations (GeometricTopology §11.3), pulls back the standard PL
structure of `ℝⁿ` to the standard PL structure of `T₀`; the same holds for `id_B × α` for every
smooth manifold `B`.

*Needs:* GeometricTopology §11.3.

**Checks.**

- For `n = 1`, `T₀` is an open interval and `α` an embedding; for `n = 2`, `α` cannot be injective,
  `T₀` not embedding in `ℝ²` (it contains two circles meeting transversally in one point, whose
  intersection number in `ℝ²` would be zero).
- For `n ≥ 1` the compact torus does not immerse in `ℝⁿ`: the image of an immersion of a closed
  `n`-manifold in `ℝⁿ` would be open and compact, hence all of `ℝⁿ`.

### 3.2 Stable and bounded homeomorphisms

Call a homeomorphism `g` of `ℝⁿ` *bounded* when `sup |g(x) − x| < ∞`, and *stable* when it is a
finite composite of homeomorphisms each of which is the identity on a nonempty open set (FNOP,
Definition 4.2). A homeomorphism between open subsets of `ℝⁿ` is stable when each point has a
neighbourhood on which it is the restriction of a stable homeomorphism of `ℝⁿ`; this defines stable
atlases, stable manifolds and stable homeomorphisms between them, and oriented smooth and PL
manifolds are stable manifolds through their orientation-preserving charts (Kirby, 1969, p. 577).
A stable atlas orients its manifold, since stable homeomorphisms of `ℝⁿ` preserve orientation.
Prove, in every dimension, Kirby's elementary propositions
(Kirby, 1969, pp. 577–578): a homeomorphism of `ℝⁿ` agreeing with a stable one on a nonempty open
set is stable (Proposition 1); a bounded homeomorphism is stable (Proposition 2, which is Lemma 5 of
Connell, *Approximating stable homeomorphisms by piecewise linear ones*, Ann. of Math. 78 (1963));
every matrix of `SL_n(ℤ)` is the action on `π₁` of a diffeomorphism of `Tⁿ`, being a product of
elementary matrices, each realised by a diffeomorphism (Proposition 4); and a homeomorphism of a
connected stable manifold that is stable on a nonempty open set is stable (Proposition 5). Prove
Kirby's lemma (Kirby, 1969, p. 578): every orientation-preserving homeomorphism `h` of `Tⁿ`, with
the stable structure given by the covering `e : ℝⁿ → Tⁿ`, is stable. Route: the action of `h` on
`π₁(Tⁿ) = ℤⁿ` has determinant the degree of `h`, which is `1`, so it lies in `SL_n(ℤ)`; after
composing with a diffeomorphism moving `h(0)` back to `0` and one given by Proposition 4, both
orientation-preserving, `h` fixes `0` and acts on `π₁` as the identity,
so its lift to `ℝⁿ` fixing `0` fixes the integer lattice and moves every unit cube as it moves
`[0, 1]ⁿ`, hence is bounded, hence stable.

Prove the bounded-lift comparison (Kirby, 1969, proof of Theorem 2; Edwards and Kirby, 1971): for a
compact `C ⊆ ℝⁿ` containing `α(Tⁿ − D)` and `ε > 0` small enough, every homeomorphism `h` of `ℝⁿ`
with `|h(x) − x| < ε` on `C` lifts through `α` to an embedding `ĥ : Tⁿ − 2D → Tⁿ − D` with
`α ∘ ĥ = h ∘ α`, depending continuously on `h` and equal to the inclusion when `h` is the identity.
By the canonical Schoenflies theorem (Kirby, 1969, Proposition 6, the canonical form of Brown's
theorem, GeometricTopology §2.2), the restriction of `ĥ` to `Tⁿ − 3D` extends to a homeomorphism of
`Tⁿ`, depending continuously on `h`, homotopic to the identity, and with lift to `ℝⁿ` commuting with
the deck group bounded. Deduce Kirby's Theorem 2, in every dimension: the stable homeomorphisms form
an open, hence closed, subgroup of the orientation-preserving homeomorphisms of `ℝⁿ`, so a
homeomorphism of `ℝⁿ` is stable if and only if it is isotopic to the identity (Kirby, 1969, Theorem
2 and its corollary). Deduce that orientation-preserving linear automorphisms and PL homeomorphisms
of `ℝⁿ` are stable, a PL homeomorphism being affine on an open simplex. Prove that a bounded
homeomorphism `g` of `ℝⁿ` is isotopic to the identity by the Alexander isotopy `g_t(x) = t g(x/t)`,
`g₀ = id`, which is continuous at `t = 0` because `g` is bounded.

*Needs:* §3.1; GeometricTopology §§1.1 and 2.2.

**Checks.**

- A translation of `ℝⁿ` is bounded and the Alexander isotopy is `x ↦ x + t v`.
- The homeomorphism `x ↦ 2x` of `ℝ` is not bounded, and `t g(x/t) = 2x` for every `t`, so the
  isotopy does not tend to the identity; `x ↦ 2x` is nevertheless stable, being isotopic to the
  identity.
- Kirby's lemma needs its orientation hypothesis: the reflection `(x₁, …, x_n) ↦ (−x₁, x₂, …, x_n)`
  of `Tⁿ` is, in the charts given by `e`, a linear reflection of local degree `−1`, while a stable
  homeomorphism of `ℝⁿ` has local degree `+1`; so it is not stable, and its action on `π₁` has
  determinant `−1`, outside the reach of Proposition 4.

### 3.3 Local contractibility of homeomorphism groups

The Černavskii–Edwards–Kirby theorem, that an embedding close enough to a given one is the end of a
small ambient isotopy agreeing with it on a prescribed closed set, with its parameter form, is
FourManifolds §3.4's, in every dimension. Deduce from it that for a compact topological manifold
`M`, possibly with boundary, the homeomorphism group `M ≃ₜ M` with Tau Ceti's compact-open topology
is locally contractible: apply the theorem to the identity of `M`, with closed set and neighbourhood
both `M`, so that every homeomorphism `g` close enough to the identity is joined to it by an
ambient isotopy through homeomorphisms close to the identity, depending continuously on `g` and
constant at `g = id`, and translate by the group law (`TauCeti.instIsTopologicalGroupHomeomorph`).
A homeomorphism carries `∂M` onto `∂M`, so the condition `h⁻¹(∂M) = U ∩ ∂M` that the theorem
needs for an embedding `h` of a neighbourhood `U` meeting the boundary (see the Checks) is automatic
here (Edwards and Kirby, 1971, the main theorem and its corollary; FNOP, Definition 2.19 (2) and
Theorem 2.20, which state the isotopy extension corollary for proper isotopies; Černavskii, *Local
contractibility of the group of homeomorphisms of a manifold*, Math. USSR Sbornik 8 (1969)).

*Needs:* FourManifolds §3.4; Tau Ceti `TauCeti.instTopologicalSpaceHomeomorph`,
`TauCeti.instIsTopologicalGroupHomeomorph`, `TauCeti.AmbientIsotopy`.

**Checks.**

- The boundary condition is needed for embeddings: for `M = [0, ∞)`, `C = {0}`, `U = [0, 1)` and
  `h_ε(x) = x + ε`, the embeddings `h_ε` converge uniformly to the inclusion as `ε → 0`, but every
  homeomorphism of `M` fixes `0`, its only boundary point, so none agrees with `h_ε` near `0`; here
  `h_ε⁻¹(∂M) = ∅ ≠ {0} = U ∩ ∂M`.
- A homeomorphism of `S¹` close to the identity is isotopic to it through homeomorphisms close to
  the identity; a rotation by `π` is not close, and the theorem says nothing about it.

### 3.4 Homotopy 5-spheres

Prove `Θ₅ = 0`: every smooth homotopy 5-sphere `Σ` is diffeomorphic to `S⁵` (`Θ_n` as in §6.1).
The proof is by surgery on a framed 6-manifold in the manner of Kervaire and Milnor (*Groups of
homotopy spheres I*, 1963). Route. (1) `Σ` is stably parallelizable, its stable tangent bundle being
classified by an element of `π₅(BO) = π₄(O) = 0` (TopologicalKTheory T7.1). (2) A stable framing of
`Σ` gives a class in the framed bordism group `Ω₅^fr ≅ π₅ˢ` (StringOrientation §2.3), which is zero
(StableHomotopyKTheory §7.36), so `Σ = ∂W` for a compact framed 6-manifold `W`. (3) The
framing makes the collapse `(W, Σ) → (D⁶, S⁵)` a degree-one normal map that is a homotopy
equivalence on the boundary (SurgeryTheory §5.1); surgery below the middle dimension makes it
3-connected (SurgeryTheory §6.2), and the obstruction to completing surgery relative to the boundary
is its Kervaire–Arf invariant in `L₆(ℤ) = ℤ/2` (SurgeryTheory §§8.4 and 8.5). (4) If this invariant
is one, replace `W` by its boundary connected sum with `S³ × S³ − int D⁶`, carrying the restriction
of the Lie group framing of `S³ × S³`, whose Kervaire–Arf invariant is one (SurgeryTheory §11.1);
the boundary is still `Σ # S⁵ = Σ`, and the invariant, being additive (SurgeryTheory §8.5), becomes
zero. (5) Surgery relative to the boundary then gives a compact manifold `W′` with `∂W′ = Σ` and
`W′ → D⁶` a homotopy equivalence, so `W′` is contractible. (6) `W′` minus an open disc in its
interior is a simply connected h-cobordism of dimension six from `S⁵` to `Σ`, hence a product
(WhiteheadTorsionAndSCobordism §5.4, with `Wh(1) = 0` from its §1.2), and `Σ` is diffeomorphic to
`S⁵`. Deduce that every PL homotopy 5-sphere is PL homeomorphic to `S⁵`: it is smoothable, the
obstructions lying in `H^(i+1)(−; Γ_i)` with `Γ_i = 0` for `i ≤ 4` (SurgeryTheory §3.3), and
Whitehead triangulations are unique (GeometricTopology §11.3).

*Needs:* TopologicalKTheory T7.1; StringOrientation §2.3; the StableHomotopyKTheory roadmap §7.36;
the SurgeryTheory roadmap §§3.3, 5.1, 6.2, 8.4, 8.5 and 11.1; the WhiteheadTorsionAndSCobordism roadmap §§1.2 and 5.4;
GeometricTopology §11.3.

**Checks.**

- For `Σ = S⁵` one may take `W = D⁶`, whose normal map is the identity; the invariant is zero and
  steps (4)–(6) are trivial.
- The corresponding obstruction for a homotopy 7-sphere lies in `L₈(ℤ) = ℤ`, the signature of `W`
  divided by eight, and cannot always be cancelled without changing the boundary: for the `E₈`
  plumbing of §6.5 in dimension eight it is `−1`, the signature being `−8`, and the boundary, a
  homotopy 7-sphere, is not diffeomorphic to `S⁷` (§6.1).

### 3.5 Engulfing and the inputs of the end theorems

This section owns the external theorems that the end theorems of §4.1 and the general position
theory of §8.4 use; no other roadmap supplies them. Each statement is given in the form used.

- *Stallings' engulfing theorem* (Stallings, *The piecewise-linear structure of Euclidean space*,
  Proc. Cambridge Philos. Soc. 58 (1962), the engulfing theorem). Let `V` be a PL manifold of
  dimension `w ≥ 5` without boundary, `U ⊆ V` open and `P ⊆ V` a compact polyhedron of dimension
  `p ≤ w − 3` such that the pair `(V, U)` is `p`-connected. Then there is a PL ambient isotopy of
  `V` with compact support whose final map carries `U` onto a set containing `P`. Route: induction
  on `p`, over the simplices of a triangulation of `P`; a `p`-simplex is pushed into `U` along a
  null-homotopy of it rel `U`, whose track has dimension `p + 1` and is put in general position
  (SurgeryTheory §1.1); its singular set has dimension at most `2(p + 1) − w ≤ p − 1`, so it is
  engulfed by the inductive hypothesis, and then a regular neighbourhood of the track
  (SurgeryTheory §1.2) is engulfed by pushing along its collapse.
- *Controlled engulfing* (the form of Stallings' theorem used in Edwards' simplex-by-simplex
  engulfing, KS, Essay III, C.3). Let `V`, `w`, `U`, `P` and `p` be as above, `Q ⊆ P` a
  subpolyhedron with `Q ⊆ U`, and `δ > 0`. Suppose that for some `δ′ > 0` every map
  `(Dⁱ, S^(i−1)) → (V, U)` with `i ≤ p` and image of diameter less than `δ′` is homotopic rel
  `S^(i−1)` into `U` by a homotopy with image of diameter less than `δ`. Then there is a PL ambient
  isotopy of `V`, fixed near `Q` and outside the `cδ`-neighbourhood of `P`, moving points less than
  `cδ` for a constant `c` depending only on `p`, whose final map carries `U` onto a set containing
  `P`. Route: the proof above, run over the simplices of a triangulation of `P` of mesh less than
  `δ′`, each simplex being engulfed along a small null-homotopy, so that each isotopy is supported
  in a small neighbourhood of a track of diameter less than `δ`; the simplices of `Q` are already in
  `U` and are not moved.
- *Stallings' characterization of Euclidean space* (Stallings, 1962, main theorem). A contractible
  PL manifold `W` of dimension `w ≥ 5` without boundary that is simply connected at infinity is PL
  homeomorphic to `ℝ^w`. Route (Stallings'): it suffices to put every compact `C ⊆ W` in the
  interior of a PL ball, for then `W` is an increasing union of PL balls `B_i ⊆ int B_(i+1)` with
  `B_(i+1) − int B_i ≅ S^(w−1) × [0, 1]` by the uniqueness of regular neighbourhoods
  (SurgeryTheory §1.2). For this, find a compact `D ⊇ C`, a PL ball `B` and isotopies `h` and `g`
  with `W = h(int B) ∪ g(W − D)`; then `g(D) ⊆ h(int B)`, and `C` lies in the PL ball `g⁻¹h(B)`.
  Here `h` engulfs the 2-skeleton of a triangulation of a compact neighbourhood of `D` into `int B`,
  the pair `(W, int B)` being `∞`-connected since `W` is contractible, and `g` engulfs the dual
  `(w − 3)`-skeleton into `W − D`. This needs `(W, W − D)` to be `(w − 3)`-connected, that is,
  `W − D` to be `(w − 4)`-connected, `W` being contractible; simple connectivity at infinity is used
  to choose `D` so.
- *An h-cobordism with one end removed is a product* (Stallings, *On infinite processes leading to
  differentiability in the complement of a point*, in *Differential and Combinatorial Topology*,
  Princeton University Press, 1965, pp. 245–253; Wall, 1967, p. 67, uses it in this form). If
  `(Z; A, B)` is a compact PL h-cobordism of dimension at least five, then `Z − B` is PL
  homeomorphic to `A × [0, 1)`. Route: by engulfing (with the 2-skeleton engulfed by a collar of `A`
  and the dual skeleton by a neighbourhood of `B`, the pairs being highly connected because `Z` is
  an h-cobordism) every compact subset of `Z − B` lies in a collar of `A`; so `Z − B` is an
  increasing union of collars of `A`, consecutive differences being products by the uniqueness of
  collars and regular neighbourhoods (SurgeryTheory §1.2).
- *Simply connected separating hypersurfaces* (Siebenmann, *The obstruction to finding a boundary
  for an open manifold of dimension greater than five*, thesis, Princeton, 1965; Wall, 1967, p. 67,
  uses it). Let `V` be a simply connected PL or smooth manifold of dimension `v ≥ 5` without
  boundary with two ends, and `P ⊆ V` a closed codimension-one submanifold separating them, for
  instance a regular level of a proper map `V → ℝ` (SurgeryTheory §2.3 in the PL case). Then there
  is a connected and simply connected such `P′`, and the closures of both sides of `P′` are simply
  connected. Route: first make `P` connected by ambient 0-surgeries along arcs in `V` joining its
  components, which keep it separating the ends since the new hypersurface is homologous to the old.
  Then represent generators of `π₁(P)` by embedded circles; each bounds an embedded 2-disc in `V`
  (`v ≥ 5`) meeting `P` transversally in circles; for an innermost circle, do ambient surgery on `P`
  along the subdisc it bounds, with the framing that extends over the subdisc. Each surgery replaces
  `S¹ × D^(v−2)` by `D² × S^(v−3)` with `v − 3 ≥ 2`, so it adds no fundamental group and keeps `P`
  connected, and finitely many surgeries kill `π₁(P)`. Van Kampen's theorem then makes both sides
  simply connected, `V` being simply connected.
- *Automorphisms of the form of `#_r (S² × S²)` are realized by diffeomorphisms* (Wall,
  *Diffeomorphisms of 4-manifolds*, J. London Math. Soc. 39 (1964), 131–140, Corollary to Theorem 2,
  in the form quoted by Wall, *On simply-connected 4-manifolds*, J. London Math. Soc. 39 (1964),
  141–149, p. 144). For `r ≥ 1`, every automorphism of `H₂(#_r (S² × S²))` preserving the
  intersection form is induced by an orientation-preserving diffeomorphism. Route (Wall's): for
  `r = 1` the four automorphisms of the hyperbolic plane are induced by the identity, the exchange
  of the factors, the product of reflections of both factors and its composite with the exchange.
  For `r ≥ 2` the orthogonal group of the hyperbolic form of rank `2r` is generated by the
  automorphisms of one hyperbolic summand and the automorphisms of a sum of two hyperbolic summands
  fixing the others (Wall, *On the orthogonal groups of unimodular quadratic forms*, Math. Ann. 147
  (1962)); the latter are induced by diffeomorphisms of `(S² × S²) # (S² × S²)` minus a ball that
  are the identity near the boundary, obtained by sliding a 2-handle of the standard handle
  decomposition over another. FourManifolds on main realizes isometries of the forms of closed
  simply connected topological 4-manifolds by homeomorphisms only, which does not give
  diffeomorphisms; so this statement is proved here.
- *A simply connected 4-manifold with hyperbolic form bounds with a prescribed kernel* (the middle
  of Wall's proof of Theorem 2 of *On simply-connected 4-manifolds*, pp. 144–145, with his Lemma 1,
  p. 142, Theorem 1, p. 142, and Lemma 2, p. 143). Let `M` be a closed simply connected smooth
  4-manifold with `H₂(M) = K₁ ⊕ K₂ ≠ 0`, where `K₁` and `K₂` are isotropic for the intersection
  form. Then `M` bounds a compact simply connected smooth 5-manifold `V′` with
  `ker(H₂(M) → H₂(V′)) = K₂`. Route. The form is hyperbolic, so even and of signature zero, and `M`
  is spin, `w₂(M)` being the characteristic class of the form (Wu). Wall's Lemma 1: `M` bounds a
  spin 5-manifold, since `Ω^Spin₄ → Ω^SO₄` is injective, both groups being `ℤ` detected by the
  signature (TangentialBordism §8.4). Wall's Theorem 1: surgery on circles in the interior makes it
  simply connected keeping it spin (SurgeryTheory §6.1), and surgeries on embedded 2-spheres with
  trivial normal bundles, chosen primitive with nonzero image in `H₂(W, M)`, reduce `H₂(W, M)` to
  zero; then `W ≃ ⋁ S²`. For `H₂(M)` of rank two Wall obtains Theorem 1 on p. 146 from the rank-four
  case; the same route applies here, through `M # (S² × S²)`. Wall's Lemma 2: `W` contains a
  handlebody `H` of 0- and 2-handles with `W − int H` a simply connected h-cobordism from `M` to
  `∂H`; `H` is spin, so it is a boundary connected sum of copies of `S² × D³` and
  `∂H = #_r (S² × S²)`. Let `L = ker(H₂(∂H) → H₂(H))` and `K` the image of `K₂` under the
  isomorphism `H₂(M) ≅ H₂(∂H)` of the h-cobordism. Both are direct summands equal to their own
  annihilators, so dual bases, corrected using evenness to have square zero, give an automorphism of
  the form carrying `L` to `K` (Wall, p. 145), and the previous item realizes it by a diffeomorphism
  `φ` of `∂H`. Then `V′ = (W − int H) ∪_φ H` has `ker(H₂(M) → H₂(V′)) = K₂`. PL 4-manifolds are
  smoothable here, the obstructions lying in `H^(i+1)(−; Γ_i) = 0` (SurgeryTheory §3.3).
- *Browder–Levine–Livesay, relative form* (Browder, Levine and Livesay, *Finding a boundary for an
  open manifold*, Amer. J. Math. 87 (1965), 1017–1028). Let `W` be a smooth manifold of dimension at
  least six with compact simply connected boundary and one end, with `π₁(W) = 0`, simply connected
  at infinity, and with `H_*(W; ℤ)` finitely generated. Then there is a compact smooth
  codimension-zero submanifold `K ⊇ ∂W` with `W − int K` diffeomorphic to `∂′K × [0, ∞)`, where
  `∂′K` is the frontier of `K`. Route: attach the open collar `∂W × (−∞, 0]` along `∂W`, which gives
  a simply connected manifold without boundary with two ends, and apply the separating-hypersurface
  lemma above to a regular level far out in the end of `W`; this gives `K` with connected simply
  connected frontier. Trade handles in a neighbourhood of the end, using the finite generation of
  homology, until the frontier includes into the complement of `K` by a homotopy equivalence; two
  such frontiers far apart then bound a simply connected h-cobordism, a product
  (WhiteheadTorsionAndSCobordism §5.4), and stacking these products gives the collar.

*Needs:* the SurgeryTheory roadmap §§1.1, 1.2, 2.3, 3.3 and 6.1; TangentialBordism §8.4;
the WhiteheadTorsionAndSCobordism roadmap §§1.2 and 5.4.

**Checks.**

- For `w = 4` the engulfing theorem allows only `p ≤ 1`, so the 2-skeleton and the dual skeleton
  cannot both be engulfed, and Stallings' characterization is not proved in dimension four by this
  route.
- Simple connectivity at infinity is needed in Stallings' characterization: the Whitehead manifold
  is a contractible open 3-manifold not homeomorphic to `ℝ³`, and its products with `ℝ²` are,
  consistently with the theorem, `ℝ⁵`.
- For `M = S² × S²` with `K₁` and `K₂` the classes of the two factors, the route gives
  `V′ = S² × D³`, with the factor of class `K₂` bounding, after an exchange of the factors where
  needed.

### Dependencies

Layer 3 uses Layers 1–2, GeometricTopology §§1.1, 2.2 and 11.3, SurgeryTheory §§1.1, 1.2, 2.3, 3.3,
5.1, 6.1, 6.2, 8.4, 8.5 and 11.1, WhiteheadTorsionAndSCobordism §§1.2 and 5.4,
TopologicalKTheory T7.1, StringOrientation §2.3, StableHomotopyKTheory §7.36,
TangentialBordism §8.4, FourManifolds §3.4 and Tau Ceti.

## Layer 4: stable homeomorphisms, handle straightening and the product structure theorem

### 4.1 The stable homeomorphism and annulus theorems

Prove Kirby's stable homeomorphism theorem: for `n ≥ 5` every orientation-preserving homeomorphism
of `ℝⁿ` is stable (Kirby, 1969, Theorem 1 for `n ≥ 6`, and the addendum for `n = 5`; FNOP, Theorem
4.3). Route, after Kirby (1969, pp. 578–579). Let `g` be an orientation-preserving homeomorphism of
`ℝⁿ`, and compose `α` with a reflection of `ℝⁿ` if necessary so that it preserves orientation.
Pulling back the smooth structure of `ℝⁿ` along the local homeomorphism `g ∘ α` gives a smooth
manifold `T̃` with underlying space `T₀ = Tⁿ − D`; since `α` and `g ∘ α` are smooth and
orientation-preserving, hence stable,
`g` is stable as soon as the identity `T₀ → T̃` is stable on a nonempty open set (§3.2, Propositions
1 and 5). The open set `E = int(2D) − D`, with the structure of `T̃`, is a smooth manifold
homeomorphic to `S^(n−1) × ℝ`.

- *End theorem, `n ≥ 6`.* Prove that a smooth manifold `E` of dimension `n ≥ 6` homeomorphic to
  `S^(n−1) × ℝ` has a smooth closed submanifold `N` separating its ends such that the closure of the
  inner side is diffeomorphic to `N × (−∞, 0]`; `N` is then a smooth homotopy `(n − 1)`-sphere.
  Route. Kirby applies Browder–Levine–Livesay to `T̃` itself; their theorem is for simply connected
  manifolds with one end, and `T₀` is not simply connected, so a one-ended simply connected piece of
  `E` is produced first. A regular level `P` of a smooth proper map `E → ℝ` close to the projection
  separates the ends; by the separating-hypersurface lemma of §3.5, `P` may be taken simply
  connected, and then the closure `E₋` of its inner side is simply connected. `E₋` has compact
  boundary `P` and one end, simply connected at infinity since `E ≅ S^(n−1) × ℝ`, and `H_*(E₋)` is
  finitely generated by the Mayer–Vietoris sequence of `E = E₋ ∪_P E₊`. The relative form of
  Browder–Levine–Livesay (§3.5) gives the collar `N × (−∞, 0]` of the inner end. `N` is
  diffeomorphic to `S⁵` when `n = 6` (§3.4) and PL homeomorphic to `S^(n−1)` for its Whitehead
  triangulation when `n ≥ 7` (SurgeryTheory §1.5; GeometricTopology §11.3).
- *End theorem, `n = 5`* (Wall, *On bundles over a sphere with fibre euclidean space*, Fund. Math.
  61 (1967), the Proposition on p. 67, which Kirby's addendum cites). Prove that a PL 5-manifold `V`
  properly homotopy equivalent to `S⁴ × ℝ` is PL homeomorphic to `S⁴ × ℝ`. Route, after Wall (pp.
  67–69), with its last step replaced. By the separating-hypersurface lemma (§3.5) applied to a
  regular level of a proper map `V → ℝ` (SurgeryTheory §2.3), `V` contains a simply connected closed
  PL 4-manifold `M` separating the ends, with simply connected sides `V₁` and `V₂`. As Wall shows
  (p. 67, with Lemma 3 on p. 69, the Mayer–Vietoris argument for the invariance of signature under
  cobordism, with compactly supported cohomology), `K_a = ker(H₂(M) → H₂(V_a))` is isotropic for
  `a = 1, 2`, and the Mayer–Vietoris sequence of `V ≃ S⁴` gives `H₂(M) = K₁ ⊕ K₂`. If `H₂(M) = 0`,
  first replace `M` by the result of an ambient surgery on a circle bounding a disc in `V₁`, which
  adds a 2-sphere bundle over `S²` to `M` by connected sum, keeps it simply connected and
  separating, and makes `H₂(M)` nonzero; the argument above applies to it. By the bounding lemma
  of §3.5 (a simply connected 4-manifold with hyperbolic form bounds with a prescribed kernel), `M`
  bounds compact simply connected PL 5-manifolds `V′` and `V″` with kernels `K₂` and `K₁`. Then
  `V₁ ∪_M V′` and `V₂ ∪_M V″` are contractible and simply connected at infinity, so PL homeomorphic
  to `ℝ⁵` (Stallings' characterization, §3.5). The compact set `V′` lies in a PL 5-ball
  `D₁ ⊆ V₁ ∪_M V′` with boundary a PL 4-sphere `Σ₁ ⊆ V₁`, and the complement of `int D₁` is
  `Σ₁ × [0, ∞)`; likewise for `V″`, `D₂` and `Σ₂ ⊆ V₂`. So `V = (Σ₁ × (−∞, 0]) ∪ Z ∪ (Σ₂ × [0, ∞))`,
  where `Z = (D₁ − int V′) ∪_M (D₂ − int V″)` is a compact cobordism from `Σ₁` to `Σ₂`. `Z` is a
  simply connected h-cobordism: `V` deformation retracts to `Z`, and each `Σ_a` separates the ends
  of `V ≃ S⁴`, so its inclusion has degree one. By §3.5, `Z ∪ (Σ₂ × [0, ∞)) ≅ Z − Σ₂ ≅ Σ₁ × [0, 1)`,
  so `V ≅ Σ₁ × ℝ` with `Σ₁` a PL 4-sphere. Wall finishes instead by applying Stallings'
  infinite-process theorem directly to the side of `Σ₁` containing `V₂`.

Apply the end theorem to `E` (for `n = 5`, with the Whitehead PL structure of `T̃`, `E` being
homeomorphic, hence properly homotopy equivalent, to `S⁴ × ℝ`): it gives a compact PL manifold
`(Tⁿ − D) ∪ (N × [−∞, 0])` with boundary the PL sphere `N`, and coning off the boundary gives a
closed PL manifold `τ`. The sphere `∂(2D)` lies in a PL ball of `τ` and is locally flat, so it
bounds a ball (GeometricTopology §2.2), and coning extends the identity of `Tⁿ − 2D` to a
homeomorphism `f : Tⁿ → τ`. So `τ` is a PL manifold homotopy equivalent to `Tⁿ`, oriented so that
`f` preserves orientation; its covering `τ̃` of degree `2ⁿ` corresponding to the doubling map has a
PL homeomorphism `k : Tⁿ → τ̃` (SurgeryTheory §13.3), orientation-preserving after composing it
with a coordinate reflection of `Tⁿ` if necessary, and the lift `f̃ : Tⁿ → τ̃` of `f` is stable,
since `k⁻¹ ∘ f̃` preserves orientation, hence is stable by Kirby's lemma (§3.2), and `k` is an
orientation-preserving PL homeomorphism. So `f` is stable on `Tⁿ − 2D`, where it is the identity
`T₀ → T̃`, and `g` is stable. Kirby's text assumes a classification of homotopy tori stronger than
SurgeryTheory §13.3 and notes that only a stable homeomorphism `Tⁿ → τ` is needed; the `2ⁿ`-fold
covering supplies it.

Deduce, by Brown–Gluck's argument (FNOP, Lemma 4.8 and Theorem 4.10), the annulus theorem: for
`n ≥ 5` two orientation-preserving locally flat embeddings `f, g : Dⁿ → ℝⁿ` with `f(Dⁿ) ⊆ int g(Dⁿ)`
bound an annulus `g(Dⁿ) − int f(Dⁿ) ≅ S^(n−1) × [0, 1]` (FNOP, Theorem 4.1). Deduce Tau Ceti's
`TauCeti.AnnulusConjecture n` for `n ≥ 4`, the case `n + 1 ≥ 5` of GeometricTopology §2.3. Let
`f, g` be locally flat embeddings of `Sⁿ` in `ℝ^(n+1)` with the range of `g` in
`filledHull (range f) \ range f`. By Brown's generalized Schoenflies theorem
(GeometricTopology §2.2, with `TauCeti.brownBicollaring` for the bicollar), `f` and `g` extend to
locally flat embeddings `F, G : D^(n+1) → ℝ^(n+1)` with images `filledHull (range f)` and
`filledHull (range g)`; the second lies in the interior of the first, since the unbounded component
of the complement of `range g` contains the complement of `F(D^(n+1))`. Precomposing `F` or `G` with
a reflection of `D^(n+1)` makes both orientation-preserving without changing their images, and
`TauCeti.CoboundAnnulus` depends only on ranges (`TauCeti.coboundAnnulus_congr`); so the disc form
gives `TauCeti.CoboundAnnulus f g`, through `TauCeti.coboundAnnulus_iff`.

Deduce `π₀ TOP(n) = ℤ/2` for `n ≥ 5`, the orientation character of §1.3 being an isomorphism: an
orientation-preserving `h ∈ TOP(n)` is stable, hence isotopic to the identity (§3.2), and composing
the isotopy `h_t` with the translations by `−h_t(0)` gives an isotopy in `TOP(n)`. So
`π₁(BTOP(n)) = ℤ/2` and `BSTOP(n)` is the universal cover of `BTOP(n)` for `n ≥ 5`; the cases
`n ≤ 4` are not stated here (FNOP, Proposition 7.6, gives `π₁(BTOP(n)) = ℤ/2` for every `n ≥ 2`,
the case `n = 4` through Freedman and Quinn).

*Needs:* §§1.3, 3.1, 3.2, 3.4 and 3.5; the SurgeryTheory roadmap §§1.5, 2.3 and 13.3;
GeometricTopology §§2.2, 2.3 and 11.3; Tau Ceti `TauCeti.AnnulusConjecture`,
`TauCeti.CoboundAnnulus`, `TauCeti.coboundAnnulus_iff`, `TauCeti.coboundAnnulus_congr`,
`TauCeti.brownBicollaring`, `TauCeti.IsLocallyFlat`.

**Checks.**

- A reflection of `ℝⁿ` is not stable: a composite of homeomorphisms each fixing an open set is
  orientation-preserving. So the orientation hypothesis is needed, and it is also why `π₀ TOP(n)` is
  `ℤ/2` and not `0`.
- For `n = 1` an increasing homeomorphism of `ℝ` need fix no open set, but it is the composite of
  two homeomorphisms each fixing a half-line; the theorem holds in every dimension (Quinn for
  `n = 4`), and only `n ≥ 5` is proved here.

### 4.2 Concordance handle straightening and concordance implies isotopy

Let CAT be PL or DIFF. Prove the concordance handle straightening theorem (KS, Essay I, Theorem 3.1,
p. 16): let `B₊ = [0, 1) × Bᵏ`, `m = n + k ≥ 5`, and `h : B₊ × ℝⁿ → X` a homeomorphism onto a CAT
manifold that is a CAT embedding near `⊐ = (0 × Bᵏ ∪ [0, 1) × ∂Bᵏ) × ℝⁿ`. Then there is an isotopy
`h_t`, `0 ≤ t ≤ 1`, of `h = h₀` such that `h₁` is a CAT embedding near `I × Bᵏ × Bⁿ`, for a compact
interval `I = [0, a] ⊆ [0, 1)`, and `h_t = h` near `⊐` and outside a compact set. There is no
obstruction in any index `k`. Route (KS, Essay I, §3, Diagram 3-a). Let `Σ` be the structure on
`B₊ × ℝⁿ` pulled back from `X`, standard near `⊐`. (1) Pull `Σ` back along `id × α` (§3.1) to a
structure `Σ₁` on `B₊ × (Tⁿ − D)`. (2) Extend it, after restriction away from the puncture, to a
structure `Σ₂` on `B₊ × Tⁿ` standard near `⊐`: near the puncture the structure is a product near
infinity by the non-compact s-cobordism theorem of KS, Essay I, Proposition 3.1.1, for manifolds
`M × ℝ` with `M` compact with free abelian fundamental group, and the puncture is filled by the
Schoenflies theorem (KS, Essay I, Lemma 3.1.2; GeometricTopology §2.2). Proposition 3.1.1 is proved
from the compact s-cobordism theorem (SurgeryTheory §1.4; WhiteheadTorsionAndSCobordism §5.4) with
`Wh(ℤʳ) = 0` (WhiteheadTorsionAndSCobordism §1.3) and `K̃₀(ℤ[ℤʳ]) = 0`
(GeneralAlgebraicKTheory §10.12a), by Siebenmann's gluing device as KS describe it. (3) `B₊ × Tⁿ`
with `Σ₂`, cut off at a level of `[0, 1)`, is an h-cobordism relative to `[0, 1) × ∂Bᵏ × Tⁿ` from
`0 × Bᵏ × Tⁿ`; the s-cobordism theorem with `Wh(ℤⁿ) = 0` gives a CAT isomorphism `g` to the standard
structure that is the identity near `⊐`. (4) Lift `g` to the covering `B₊ × ℝⁿ`: a CAT isomorphism
`G` from the pulled-back structure `Σ₃`, the identity near `⊐` and bounded (KS, Essay I, Lemma
3.1.3). (5) Radial compression and engulfing (KS, Essay I, Lemma 3.1.4) give a CAT isomorphism `H`
from a structure `Σ₄`, agreeing with `Σ` over a neighbourhood of `I × Bᵏ × Bⁿ`, to the standard one,
the identity near `⊐` and near infinity. (6) The Alexander isotopy of §3.2 applied to `H` gives
`h_t`.

Prove that concordance implies isotopy (KS, Essay I, Theorem 4.1, p. 25): concordant CAT structures
on a topological manifold `M` of dimension `m` are isotopic when `m ≥ 6`, or `m = 5` and the
concordance is a product near `∂M`, by an isotopy rel any closed set near which the concordance is a
product, and arbitrarily close to the identity in the sense of KS's `ε`-control. Prove the
concordance extension theorem (KS, Essay I, Theorem 4.2): a concordance defined near a closed set
extends to a concordance of the whole structure. Route (KS, Essay I, §4): cover `M` by countably
many charts, decompose each into handles `Bᵏ × ℝ^(m−k)`, and straighten the concordance over
`[0, 1) × Bᵏ × ℝ^(m−k)` one handle at a time by the concordance handle straightening theorem,
relative to the part already straightened.

*Needs:* §§3.1 and 3.2; the SurgeryTheory roadmap §1.4; the WhiteheadTorsionAndSCobordism roadmap §§1.3 and 5.4;
GeneralAlgebraicKTheory §10.12a; GeometricTopology §2.2.

**Checks.**

- For `k = 3` there is no obstruction, because step (3) is an h-cobordism and `Wh(ℤⁿ) = 0`, while a
  PL structure on `B³ × Tⁿ` relative to the whole boundary need not be standard (SurgeryTheory §13.2
  gives `ℤ/2`); the concordance direction is what makes the problem solvable.
- On `ℝᵐ`, `m ≥ 6`, the structures `Σ` and `h*Σ` for a homeomorphism `h` isotopic to the identity
  are concordant through the trace of the isotopy, and isotopic; concordance implies isotopy is a
  statement about structures on one space, not about homeomorphism types.

### 4.3 The product structure theorem

Prove the product structure theorem (KS, Essay I, Theorem 5.1, p. 31; FNOP, Theorem 4.16), for CAT =
PL or DIFF: let `M` be a topological manifold of dimension `m`, `s ≥ 1`, and `Σ` a CAT structure on
`M × ℝˢ`. Let `U ⊆ M` be open with a CAT structure `ρ` such that `ρ × ℝˢ = Σ` on `U × ℝˢ`, and
suppose `m ≥ 6`, or `m = 5` and `∂M ⊆ U`. Then there is a CAT structure `σ` on `M` extending `ρ`
near any closed subset of `U` and a concordance from `Σ` to `σ × ℝˢ` rel `U × ℝˢ`; `σ` is unique up
to concordance rel `U` (KS, Essay I, Complement 5.1.1). Route (KS, Essay I, §5, pp. 32–35). By the
stable homeomorphism theorem in dimensions `m` to `m + s` (§4.1) and Proposition 5 of §3.2, an
oriented `M` has a stable atlas compatible with `Σ`, KS's hypothesis (H). The route uses (H) only in
the model case below, which the induction applies to charts of `M`, copies of `ℝᵐ` or of a
half-space; these are orientable, so `M` need not be. Reduce to `s = 1` by induction,
`M × ℝˢ = (M × ℝ^(s−1)) × ℝ`. In the model case `M = ℝᵐ`, `m ≥ 5`, or a half-space, `m ≥ 6`, the
stability of the transition makes `Σ` concordant to the standard structure; two applications of
concordance implies isotopy (§4.2), the second with `ε`-control, make `Σ` standard near `M × [1, ∞)`
and a product near `U × [0, 1]`, and cutting and regluing as in KS's Figure 5-a gives `σ × ℝ`. The
general case is an induction over a countable cover of `M` by charts, relative to the part already
done, with concordance extension (§4.2) and the Windowblind Lemma (KS, Essay I, Lemma 5.1.2, p. 35).
Prove the local product structure theorem (KS, Essay I, Theorem 5.2, p. 36; FNOP, Theorem 4.18) in
the form FNOP states, with the hypothesis `∂M ⊆ C` when `m = 5`.

*Needs:* §§3.2, 4.1 and 4.2.

**Checks.**

- For `M = ℝᵐ`, `m ≥ 5`, every PL structure on `ℝᵐ × ℝ` is concordant to a product structure
  `σ × ℝ`.

### 4.4 The Cairns–Hirsch theorem

Prove the Cairns–Hirsch theorem: if `M` has a PL structure `π` and `M × ℝˢ` has a smooth structure
Whitehead compatible with `π × ℝˢ`, then `M` has a smooth structure Whitehead compatible with `π`
(KS, Essay I, Theorem 5.3, p. 37), in every dimension. Route: the Hirsch–Mazur classification of
smoothings of PL manifolds (SurgeryTheory §3.3), under which smoothings of `M` compatible with `π`
and of `M × ℝˢ` compatible with `π × ℝˢ` both correspond to lifts of the PL tangent bundle to `BO`,
the projection `M × ℝˢ → M` being a homotopy equivalence.

*Needs:* the SurgeryTheory roadmap §3.3; GeometricTopology §11.3.

**Checks.**

- The theorem concerns smoothings compatible with a fixed PL structure; it does not compare smooth
  manifolds whose products with `ℝˢ` are diffeomorphic but which are not related through `π`.

### Dependencies

Layer 4 uses Layers 1–3, SurgeryTheory §§1.4, 1.5, 2.3, 3.3 and 13.3,
WhiteheadTorsionAndSCobordism §§1.3 and 5.4, GeneralAlgebraicKTheory §10.12a,
GeometricTopology §§2.2, 2.3 and 11.3, and Tau Ceti.

## Layer 5: the classification of PL structures

### 5.1 The classification theorem and TOP/PL ≃ K(ℤ/2, 3)

Let CAT be PL or DIFF. Prove the classification theorem (KS, Essay IV, Theorem 10.1, p. 194): let
`M` be a topological manifold of dimension `m`, `C ⊆ M` closed and Σ a CAT structure near `C`, with
`m ≥ 6`, or `m = 5` and `∂M ⊆ C`. Then concordance classes rel `C` of CAT structures on `M` agreeing
with Σ near `C` correspond bijectively to vertical homotopy classes rel `C` of lifts of
`τ_M : M → BTOP` to `BCAT` extending the lift that Σ gives near `C`. The bijection is natural for
open embeddings (KS) and for coverings, a covering pulling back tangent microbundles to tangent
microbundles and the bijection being defined through them. Route (KS, Essay IV, §§9–10). A structure
gives a lift, its CAT tangent bundle. In the other direction (KS, Essay IV, §10.4), a lift is turned
into a CAT structure on `M × ℝˢ` for large `s`, through an embedding of `M` in Euclidean space and
its stable normal bundle (§2.2), and the product structure theorem (§4.3) descends it to `M`; that
the two constructions are inverse on concordance classes, relative to `C`, is the Weak Stability
Lemma (KS, Essay IV, Lemma 9.5), proved by the product structure theorem relative to the boundary
and concordance extension (§4.2).

Deduce the form near a closed set (KS, Essay IV, §§10.8–10.9): for closed sets `B ⊆ A` of a
topological manifold of dimension at least five without boundary and a CAT structure near `B`, there
is a CAT structure on a neighbourhood of `A` agreeing with the given one near `B` when the
successive obstructions, which lie in the Čech cohomology groups `Ȟ^(i+1)(A, B; π_i(TOP/CAT))`,
vanish; apply the theorem to open neighbourhoods of `A` and pass to the limit over them.

Prove that `TOP/PL` is an Eilenberg–MacLane space `K(ℤ/2, 3)` (KS, Essay IV, §10.12, pp. 200–202;
Essay V, §5; FNOP, §9.2 and Proposition 7.5). Route. Fix `k ≥ 0` and `n ≥ 3` with `k + n ≥ 6`. By
the classification theorem, `π_k(TOP/PL)` is the set of concordance classes of PL structures on
`Bᵏ × ℝⁿ` standard near `∂Bᵏ × ℝⁿ`, and `[Bᵏ × Tⁿ rel ∂, TOP/PL]` that of PL structures on `Bᵏ × Tⁿ`
standard near `∂Bᵏ × Tⁿ`. Let `(#) : π_k(TOP/PL) → S_PL(Bᵏ × Tⁿ, ∂)` be pullback along the
projection `Bᵏ × Tⁿ → Bᵏ` followed by the map sending a structure Σ to the class of the identity
`(Bᵏ × Tⁿ)_Σ → Bᵏ × Tⁿ`. Its image is fixed by every covering `p_λ` of `Tⁿ`, by naturality for
coverings.

- *Injectivity* (KS, Essay IV, §10.12, part 1, p. 201). If `(#)` of a class is trivial, the
  corresponding structure Σ on `Bᵏ × Tⁿ` is `α*(std)` for a PL homeomorphism `α` homotopic rel ∂ to
  the identity. The lift `α̃` of `α` to `Bᵏ × ℝⁿ` is bounded, so the Alexander isotopy `t α̃(x/t)`
  of §3.2, fixed near `∂Bᵏ × ℝⁿ`, makes `α̃*(std)` isotopic rel ∂ to the standard structure. By
  naturality for the universal covering, `α̃*(std)` represents the given class, which is therefore
  zero.
- *Vanishing for `k ≠ 3`.* `S_PL(Bᵏ × Tⁿ, ∂) ≅ H^(3−k)(Tⁿ; ℤ/2)` (SurgeryTheory §13.2) is zero for
  `k > 3`, and for `k < 3` the covering `p₂` acts on it by `2^(3−k) = 0` (SurgeryTheory §13.3), so a
  class it fixes is zero. By injectivity, `π_k(TOP/PL) = 0` for every `k ≠ 3`, so `TOP/PL` is a
  `K(π₃, 3)`, and `[B³ × Tⁿ rel ∂, TOP/PL] ≅ H⁰(Tⁿ; π₃) = π₃` through the projection.
- *Surjectivity for `k = 3`* (KS, Essay IV, §10.12, part 2, p. 202). Let `h : W → B³ × Tⁿ` represent
  the nonzero element of `S_PL(B³ × Tⁿ, ∂) = ℤ/2`. Writing `B³ = [0, 1] × B²`, `W` is a PL
  h-cobordism relative to the boundary from `B² × Tⁿ` to itself, a product by the PL s-cobordism
  theorem (SurgeryTheory §1.4) since `Wh(ℤⁿ) = 0` (WhiteheadTorsionAndSCobordism §1.3). So `h` is
  determined by a PL automorphism `α` of `B² × Tⁿ` rel ∂, homotopic rel ∂ to the identity, and the
  class of `h` is zero exactly when `α` is PL pseudo-isotopic rel ∂ to the identity. For an integer
  `λ ≥ 2` define the scaled lift `α^[λ]`: lift `α` to the `ℤⁿ`-equivariant map `ᾱ` of `B² × ℝⁿ`,
  conjugate it by the homothety `x ↦ x/λ` of `ℝ² × ℝⁿ`, which gives a `(λ⁻¹ℤ)ⁿ`-equivariant, hence
  `ℤⁿ`-equivariant, map of `λ⁻¹B² × ℝⁿ`, descend to `λ⁻¹B² × Tⁿ` and extend by the identity to
  `B² × Tⁿ`; this is a PL automorphism rel ∂ because `α` is the identity near `∂B² × Tⁿ`. Since `ᾱ`
  is bounded, `α^[λ]` moves points by at most `c/λ`, and `(α^[λ])^[μ] = α^[λμ]`. The class of
  `α^[λ]` is that of `α`, by naturality for the covering `id × p_λ` (SurgeryTheory §13.3) and for
  the codimension-zero embedding `λ⁻¹B² × Tⁿ ⊆ B² × Tⁿ`, outside which the structure is the
  identity; so there is a PL pseudo-isotopy `P` rel ∂ from `α` to `α^[λ]`. Applying the same
  construction to `P` in the `B² × Tⁿ` factor gives PL pseudo-isotopies `P^[λ^j]` rel ∂ from
  `α^[λ^j]` to `α^[λ^(j+1)]` moving points of `B² × Tⁿ` by at most `c′ λ^(−j)`; their displacement
  in the time direction is made small by the compression into short time intervals below.
  Siebenmann's infinite iteration (Siebenmann, *Topological manifolds*, Proc. Internat. Congress
  Math. Nice 1970, §3, as KS, Essay IV, p. 202, refers to it): placing `P^[λ^j]` in the time
  interval `[1 − 2^(−j), 1 − 2^(−j−1)]` and the identity at time one gives a homeomorphism of
  `[0, 1] × B² × Tⁿ`, continuous at time one because the displacements in `B² × Tⁿ` tend to zero and
  the time intervals have length `2^(−j−1)`, that is a topological pseudo-isotopy rel ∂ from `α` to
  the identity. So `W` is homeomorphic to `B³ × Tⁿ` rel ∂ by a homeomorphism homotopic to `h`, and
  transporting the PL structure of `W` along it gives a PL structure on `B³ × Tⁿ` rel ∂ whose image
  in `S_PL` is the nonzero element. Its class in `[B³ × Tⁿ rel ∂, TOP/PL] ≅ π₃` is therefore
  nonzero, a zero class giving a structure concordant, hence isotopic (§4.2), to the standard one.

So `π₃(TOP/PL) ≅ ℤ/2` and `TOP/PL ≃ K(ℤ/2, 3)`. Prove that `TOP/PL` is an infinite loop space and
`BPL → BTOP` an infinite loop map, by GeneralizedCohomology §2.8's Γ-space machine applied to
Whitney sum as SurgeryTheory §3.2 does for `BPL → BG`, so that there is a delooping
`B(TOP/PL) ≃ K(ℤ/2, 4)` and a fibre sequence `BPL → BTOP → K(ℤ/2, 4)`; the same holds for
`BO → BTOP` and `B(TOP/O)`.

*Needs:* §§2.2, 3.2, 4.2 and 4.3; the SurgeryTheory roadmap §§1.4, 3.2, 13.2 and 13.3;
the WhiteheadTorsionAndSCobordism roadmap §1.3; GeneralizedCohomology §2.8; AlgebraicTopology §8.8c.

**Checks.**

- `π_i(BPL) → π_i(BTOP)` is an isomorphism for `i ≠ 4`, and for `i = 4` its cokernel is `ℤ/2`.
- The composite `BPL → BTOP → K(ℤ/2, 4)` is null-homotopic, and `BTOP → K(ℤ/2, 4)` is onto on `π₄`,
  since `π₃(BPL) = π₂(PL) = 0`.

### 5.2 The Kirby–Siebenmann class

Define the universal class `ks ∈ H⁴(BTOP; ℤ/2)` as the pullback of the fundamental class along
`BTOP → K(ℤ/2, 4)` (§5.1), and for a topological manifold `M` with a PL structure near a closed set
`C`, `ks(M, C) ∈ H⁴(M, C; ℤ/2)` as the obstruction to a lift of `τ_M` to `BPL` extending the given
one near `C`; `ks(M) = ks(M, ∅) = τ_M*(ks)`. Prove: `ks` is primitive, `ks(ξ ⊕ η) = ks(ξ) + ks(η)`;
it vanishes on bundles that come from `BPL`; `ks(ν_M) = ks(τ_M)`; it is natural for open embeddings
and for restriction to boundaries; `ks(M × N) = ks(M) × 1 + 1 × ks(N)`; it is a topological
invariant; and `ks(M, C)` depends only on the isotopy class of the germ of the structure near `C`.
For a compact connected 4-manifold `M`, possibly with boundary, define `ks(M) ∈ ℤ/2` as
`ks(M, ∂M) ∈ H⁴(M, ∂M; ℤ/2) = ℤ/2`, for the PL structure near `∂M` given by a PL structure on the
3-manifold `∂M` (Moise, GeometricTopology §11.2) extended as a product over a collar (§1.1). Prove
that it does not depend on the choices: collars are unique up to isotopy (§1.1), and any two PL
structures on a 3-manifold are isotopic, since they have compatible smoothings
(GeometricTopology §§11.2 and 11.3) and a homeomorphism of smooth 3-manifolds is isotopic to a
diffeomorphism (GeometricTopology §11.2). This relative class is the one FNOP (§9.2) and
FourManifolds use; for closed `M` it is `ks(M)`. Its properties specific to dimension four are
FourManifolds'.

*Needs:* §§1.1, 1.5 and 5.1; AlgebraicTopology §8.9; GeometricTopology §§11.2 and 11.3.

**Checks.**

- `ks(Sⁿ) = 0` for every `n`, since `H⁴(Sⁿ; ℤ/2) = 0` for `n ≠ 4` and `S⁴` is smooth.
- For a compact connected 4-manifold with nonempty boundary the absolute class `τ_M*(ks)` lies in
  `H⁴(M; ℤ/2) ≅ H₀(M, ∂M; ℤ/2) = 0` (Lefschetz duality) and carries no information, which is why
  the relative class is used; connectedness is needed, `H⁴(S⁴ ⊔ D⁴; ℤ/2) = ℤ/2`.

### 5.3 The classification of PL structures

Deduce the Kirby–Siebenmann classification (KS, Essay IV, §10, pp. 194 and 202; FNOP, §9.2): let `M`
be a topological manifold of dimension `m`, `C ⊆ M` closed and Σ a PL structure near `C`, with
`m ≥ 6`, or `m = 5` and `∂M ⊆ C`. Then there is a PL structure on `M` agreeing with Σ near `C` if
and only if `ks(M, C) = 0`, and when there is one, isotopy classes rel `C` of such structures
correspond bijectively, and naturally for open embeddings and for coverings, to vertical homotopy
classes of lifts of `τ_M` to `BPL` rel `C`, a torsor for `H³(M, C; ℤ/2)`. Route: the classification
theorem of §5.1, obstruction theory for lifts along `BPL → BTOP`, whose fibre is `K(ℤ/2, 3)` and
whose classifying map is `BTOP → K(ℤ/2, 4)` (§5.1; AlgebraicTopology §8.9), and concordance implies
isotopy (§4.2).

*Needs:* §§4.2, 5.1 and 5.2; AlgebraicTopology §8.9.

**Checks.**

- A closed topological manifold of dimension `m ≥ 5` with `H⁴(M; ℤ/2) = 0` and `H³(M; ℤ/2) = 0`, for
  example a homotopy sphere, has exactly one PL structure up to isotopy.
- The dimension five hypothesis is needed only relative to the boundary: a closed 5-manifold is
  covered, and for `M = N⁴ × [0, 1]` with no structure given on the boundary the theorem says
  nothing.

### 5.4 Fake tori and the failure of the Hauptvermutung

Prove that for `n ≥ 5` the isotopy classes of PL structures on `Tⁿ` correspond to
`H³(Tⁿ; ℤ/2)` (§5.3, `ks(Tⁿ) = 0`), and that for a nonzero class the PL manifold `Tⁿ_Σ` is
homeomorphic to `Tⁿ` (it is `Tⁿ` with another structure) but not PL homeomorphic to it. Route,
proved here. The classification is natural for the coverings `p_k : Tⁿ → Tⁿ`, `x ↦ kx`, which are PL
for the standard structure and act on `H³(Tⁿ; ℤ/2)` by `k³`, the identity for odd `k`. Let
`φ : Tⁿ_Σ → Tⁿ` be a PL homeomorphism; composing with a linear automorphism of `Tⁿ`, which is PL, we
may take `φ` homotopic to the identity, so its lift to `ℝⁿ` is bounded. Then the lift `φ_k` of `φ`
along `p_k` satisfies `|φ_k − id| ≤ C/k`, so for large odd `k` it is isotopic to the
identity (§3.3), and `p_k*Σ = φ_k*(std)` is isotopic to the standard structure; as `p_k*` is the
identity on `H³`, Σ is isotopic to the standard structure. So the Hauptvermutung fails for closed PL
manifolds of every dimension `n ≥ 5`. The same argument applied to a PL homeomorphism `Tⁿ_Σ → Tⁿ_Σ'`
homotopic to the identity shows that `Σ ↦ [Tⁿ_Σ, id]` maps the isotopy classes injectively to
`S_PL(Tⁿ) ≅ H³(Tⁿ; ℤ/2)` (SurgeryTheory §13.2), hence bijectively, both sets being finite of the
same size; so every closed PL manifold homotopy equivalent to `Tⁿ`, `n ≥ 5`, is homeomorphic to
`Tⁿ`, by a homeomorphism homotopic to the given equivalence. Prove that the `2ⁿ`-fold cover of
`Tⁿ_Σ` along the doubling map is PL homeomorphic to `Tⁿ` (SurgeryTheory §13.3).

*Needs:* §§3.3 and 5.3; the SurgeryTheory roadmap §§13.1–13.3.

**Checks.**

- `H³(T⁵; ℤ/2)` has `2^10` elements, so `T⁵` carries `2^10` PL structures up to isotopy.
- For `n ≤ 2`, `H³(Tⁿ; ℤ/2) = 0`, consistent with Radó's theorem and the Hauptvermutung in dimension
  two (GeometricTopology §11.2.1); dimensions three and four are outside the theorem.

### Dependencies

Layer 5 uses Layers 1–4, SurgeryTheory §§1.4, 3.2 and 13.1–13.3, WhiteheadTorsionAndSCobordism §1.3,
GeneralizedCohomology §2.8, AlgebraicTopology §§8.8c and 8.9, and GeometricTopology §§11.2 and 11.3.

## Layer 6: smoothing theory

### 6.1 Twisted spheres

For `n ≥ 5` let `Θ_n` be the set of oriented smooth homotopy `n`-spheres, closed oriented smooth
`n`-manifolds homotopy equivalent to `Sⁿ`, up to orientation-preserving diffeomorphism. Prove that
connected sum (GeometricTopology §1.4) makes `Θ_n` an abelian group with zero `[Sⁿ]`, in which
`[−Σ]` is inverse to `[Σ]`: `Σ # (−Σ)` is the boundary of the contractible manifold
`(Σ − int Dⁿ) × [0, 1]`, corners straightened, and removing an open disc from its interior leaves a
simply connected h-cobordism from `Sⁿ` to `Σ # (−Σ)`, a product
(WhiteheadTorsionAndSCobordism §5.4). It is Kervaire and Milnor's group of homotopy spheres, whose
elements are h-cobordism classes, the two relations agreeing in these dimensions by the
h-cobordism theorem.

For a diffeomorphism `f` of `S^(n−1)` let `Σ_f = Dⁿ ∪_f Dⁿ`. Prove that `f ↦ Σ_f` defines a
homomorphism `Γ_n → Θ_n` from SurgeryTheory §3.3's group (composition), for `n ≥ 5`, and that it is
injective: a diffeomorphism `Σ_f → Sⁿ` can be isotoped to carry one disc to a standard disc (the
disc theorem, GeometricTopology §3.3), after which `f` extends over `Dⁿ`. Prove that it is
surjective for `n ≥ 6`, because a homotopy sphere of dimension at least six minus an open disc is
diffeomorphic to `Dⁿ` by the smooth h-cobordism theorem (WhiteheadTorsionAndSCobordism §5.4). So
`Γ_n ≅ Θ_n` for `n ≥ 6`. Compare with PseudoIsotopy §3.4's identification
`π₀ Diff⁺(S^(n−1)) ≅ Γ_n`.

*Needs:* the SurgeryTheory roadmap §3.3; GeometricTopology §§1.4 and 3.3;
the WhiteheadTorsionAndSCobordism roadmap §§1.2 and 5.4; the PseudoIsotopy roadmap §3.4.

**Checks.**

- For `Σ = Sⁿ` the construction gives `D^(n+1)` and the product h-cobordism `Sⁿ × [0, 1]`. The
  puncture is needed: `Σ × [0, 1]` has boundary `Σ ⊔ (−Σ)`, with two components, and is not a
  null-bordism of `Σ # (−Σ)`.
- `Γ₇ ≅ Θ₇ ≠ 0`: the boundary of §6.5's `E₈` plumbing `P⁸` is a homotopy 7-sphere not
  diffeomorphic to `S⁷`, since gluing `D⁸` to `P⁸` along such a diffeomorphism would smooth the PL
  manifold `M` of §6.5 for `k = 2`; so it is a twisted sphere `Σ_f` with `f` not extending over
  `D⁷`.

### 6.2 Γ₅, Γ₆ and smoothing PL manifolds of dimension at most seven

Prove `Θ₆ = 0`: every smooth homotopy 6-sphere `Σ` is diffeomorphic to `S⁶`. Route, that of §3.4
one dimension higher. `Σ` is stably parallelizable, with a unique stable framing up to homotopy,
since `π₆(BO) = π₅(O) = 0` and `π₆(O) = 0` (TopologicalKTheory T7.1). The collapse of a closed
framed 6-manifold onto `S⁶` is a degree-one normal map (SurgeryTheory §5.1), and a framed bordism
gives a normal bordism of the collapses, so the surgery obstruction in `L₆(ℤ) = ℤ/2` depends only on
the class in `Ω₆^fr ≅ π₆ˢ = ℤ/2` (SurgeryTheory §8.4; StringOrientation §2.3;
StableHomotopyKTheory §7.36). It is one for the Lie group framing of `S³ × S³` (SurgeryTheory §11.1)
and zero for `S⁶` with the framing that extends over `D⁷`, so these represent the two classes; it is
zero for `Σ`, whose collapse is a homotopy equivalence, so `Σ = ∂W` for a compact framed 7-manifold
`W`. The obstruction to completing surgery on `(W, Σ) → (D⁷, S⁶)` relative to the boundary lies in
`L₇(ℤ) = 0` (SurgeryTheory §§7.6 and 8.4), so surgery gives a contractible `W′` with `∂W′ = Σ`, and
`Σ` is diffeomorphic to `S⁶` as in step (6) of §3.4.

Deduce `Γ₅ = 0` from `Θ₅ = 0` (§3.4) and the injectivity of §6.1, and `Γ₆ ≅ Θ₆ = 0` from §6.1.
Hence `PL/O` is 6-connected and `BO → BPL` is 7-connected (SurgeryTheory §3.3
for `i ≤ 4`), and by obstruction theory (AlgebraicTopology §8.9) every PL manifold of dimension at
most seven has a smoothing, and any two smoothings of a PL manifold of dimension at most six are
concordant, hence isotopic (Hirsch–Mazur, *Smoothings of piecewise linear manifolds*, Ann. of Math.
Studies 80 (1974), Part II, Theorem 4.2, as quoted in the proof of FNOP, Theorem 3.5 (2); FNOP,
§3). Prove the relative forms rel a closed set near which a smoothing is given.

*Needs:* §§3.4 and 6.1; TopologicalKTheory T7.1; StringOrientation §2.3;
the StableHomotopyKTheory roadmap §7.36; the SurgeryTheory roadmap §§3.3, 5.1, 7.6, 8.4 and 11.1;
the WhiteheadTorsionAndSCobordism roadmap §§1.2 and 5.4; AlgebraicTopology §8.9.

**Checks.**

- The first obstruction group not shown to vanish is `H⁸(M; Γ₇)`, which is `Γ₇ ≠ 0` (§6.1) for a
  closed connected orientable 8-manifold `M`.
- Uniqueness stops at dimension six: two smoothings of a PL 7-manifold differ by a class in
  `H⁷(M; Γ₇)`, and the smoothings of `S⁷` up to concordance form a torsor for
  `[S⁷, PL/O] = Γ₇ ≠ 0` (SurgeryTheory §3.3), so there is more than one.

### 6.3 TOP/O, smoothing topological manifolds and rational Pontryagin classes

Prove that `TOP/O → TOP/PL` induces isomorphisms on `π_i` for `i ≤ 6` and is onto on `π₇`, from the
fibre sequence `PL/O → TOP/O → TOP/PL` (§1.3) and §6.2. Since `TOP/PL` has only `π₃`, the same
sequence gives `π₃(TOP/O) = ℤ/2` and `π_i(TOP/O) ≅ π_i(PL/O) = Γ_i` for every `i ≠ 3`. Prove the
smoothing classification: §5.3 holds with `BO`, `TOP/O` and smooth structures in place of `BPL`,
`TOP/PL` and PL structures, from the classification theorem of §5.1 for CAT = DIFF, so a topological
manifold of dimension `m ≥ 6`, or `m = 5` relative to a smooth structure near `∂M`, is smoothable if
and only if `τ_M` lifts to `BO`; when moreover `m ≤ 7` this happens if and only if `ks(M) = 0`.

Prove that every `π_i(PL/O)` is finite, and deduce Novikov's theorem in the form that follows from
it. Route. The groups `π_i(G) = π_iˢ`, `i ≥ 1` (SurgeryTheory §3.4), are finite: they are torsion
(GeneralizedCohomology §5.6), and finitely generated by AlgebraicTopology §8.8d's Hurewicz theorem
modulo the Serre class of finitely generated abelian groups, applied inductively in the degree to
the spheres `Sᵏ`, `k ≥ 2`. That class satisfies Serre's axioms, since tensor products and Tor groups
of finitely generated groups are finitely generated, and so is the homology of `K(A, 1)` for
finitely generated `A`, a product of circles and infinite lens spaces. So in the fibre sequences
`O → G → G/O` and `PL/O → G/O → G/PL` (SurgeryTheory §3.2) all homotopy groups are finitely
generated, those of `O` (TopologicalKTheory T7.1) and of `G/PL` (below) being so, and
`π_i(G/O) ⊗ ℚ ≅ π_(i−1)(O) ⊗ ℚ`, which is `ℚ` for `i ≡ 0 (mod 4)`, `i > 0`, and zero otherwise
(TopologicalKTheory T7.1); and `π_i(G/PL)` is `L_i(ℤ)` for `i ≠ 4` (SurgeryTheory §11.1) and `ℤ` for
`i = 4` (SurgeryTheory §3.4), so also `ℚ` exactly in the positive degrees divisible by four after
tensoring with `ℚ`. In degree `4j` the composite `π_(4j)(G/O) → π_(4j)(G/PL) → L_(4j)(ℤ) = ℤ` is the
surgery obstruction, one eighth of the signature of the normal map over `S^(4j)`
(SurgeryTheory §8.5); for the normal map of an element whose vector bundle has nonzero Pontryagin
class `p_j`, the signature theorem (IndexTheory §7.2) makes it nonzero. So `G/O → G/PL` is a
rational equivalence and `π_*(PL/O) ⊗ ℚ = 0`. Hence every `π_i(TOP/O)` is finite, `BO → BTOP` and
`BPL → BTOP` are rational equivalences, and `H*(BTOP; ℚ) ≅ H*(BO; ℚ)`. Define the rational
Pontryagin classes `p_i ∈ H^(4i)(BTOP; ℚ)` of topological bundles as the classes restricting to the
Pontryagin classes on `BO`; by §1.5 the rational Pontryagin classes of a topological manifold are
topological invariants (Novikov, *Topological invariance of rational Pontrjagin classes*, Dokl.
Akad. Nauk SSSR 163 (1965)). This route through `π_*(TOP/O)` is the one KS's computation makes
available; Novikov's original proof is different.

*Needs:* §§1.3, 1.5, 5.1, 5.3 and 6.2; the SurgeryTheory roadmap §§3.2, 3.3, 3.4, 8.5 and 11.1;
TopologicalKTheory T7.1; GeneralizedCohomology §5.6; AlgebraicTopology §8.8d; IndexTheory §7.2.

**Checks.**

- `π₃(TOP/O) = ℤ/2` and `π₃(PL/O) = 0`, so a smooth structure and a PL structure on the same
  topological manifold of dimension at least five are obstructed by the same class `ks`, in
  dimensions at most seven.
- `π₇(TOP/O) ≅ Γ₇ ≠ 0` (§6.1) while `π₇(TOP/PL) = 0`, so in dimension eight the obstruction to a
  smoothing of a manifold with `ks(M) = 0` lies in `H⁸(M; Γ₇)` and need not vanish (§6.5).

### 6.4 PL surfaces in smooth four-manifolds

Prove the smoothing input of GeometricTopology §6.4's PL discs: let `X` be a smooth 4-manifold with
the PL structure of its Whitehead triangulation (GeometricTopology §11.3) and `F ⊆ X` a compact PL
surface, a subcomplex of a triangulation of `X`, that is locally flat at every point except finitely
many interior vertices `v₁, …, v_r`, with `F ∩ ∂X = ∂F` a smooth link along which `F` is collared.
Then there is an ambient isotopy of `X`, fixed near `∂X`, carrying `F` to a surface that is smooth
away from `v₁, …, v_r` and, in a smooth chart at each `vⱼ`, is the cone on a smooth knot in `S³`.
Route: at each `vⱼ` choose a PL chart in which `F` is the cone on its link knot `K_j` and isotope
the smooth structure of `X` near `vⱼ` to one for which this chart is a diffeomorphism onto a round
ball, by the uniqueness of smoothings of PL 4-manifolds up to isotopy rel a closed set (§6.2, with
`Γ_i = 0` for `i ≤ 4`), smoothing `K_j` in the PL 3-sphere; on the rest of `F`, cover by finitely
many PL charts of the pair `(ℝ⁴, ℝ²)` and apply the same relative uniqueness chart by chart, rel the
part already made smooth; an isotopy of smoothings of `X` is realized by an ambient isotopy, which
carries `F` to the required surface.

*Needs:* §6.2; GeometricTopology §§6.4 and 11.3.

**Checks.**

- A smooth disc is already of the required form, with `r = 0`, and the isotopy may be taken to be
  the identity.
- The cone point cannot be removed in general: the cone on a non-slice knot is a PL disc in `D⁴`
  isotopic to no smooth disc.

### 6.5 PL manifolds without smooth structures

Prove that for every `k ≥ 2` the space `M = P⁴ᵏ ∪ cone(∂P⁴ᵏ)`, where `P⁴ᵏ` is the plumbing of eight
copies of the tangent disc bundle of `S²ᵏ` along the `E₈` graph (GeometricTopologyPartII §12.1), is
a closed PL manifold of dimension `4k` with no smoothing. Route. `∂P⁴ᵏ` is a smooth homotopy sphere
of dimension `4k − 1 ≥ 7` (GeometricTopologyPartII §12.1), hence PL homeomorphic to `S^(4k−1)`
(SurgeryTheory §1.5), so the cone is a PL disc and `M` is a closed PL manifold with intersection
form `−E₈` and signature `−8`. Suppose `σ` is a smoothing of `M`. Its stable tangent bundle
restricted to `P⁴ᵏ ≃ ⋁₈ S²ᵏ` has trivial image in `BPL`, the stable PL tangent bundle of `P⁴ᵏ` being
trivial since `P⁴ᵏ` is stably parallelizable as a smooth manifold; so on each core sphere it lies in
the kernel of `π_(2k)(BO) → π_(2k)(BPL)`, the image of the finite group `π_(2k)(PL/O)` (§6.3), and
its rational Pontryagin classes vanish there. As `M` minus a point deformation retracts onto
`P⁴ᵏ`, the rational Pontryagin classes `p_i` of `(M, σ)` vanish for `0 < i < k`. `M` is
`(2k − 1)`-connected, so the smoothing is a spin manifold; `⟨p_k, [M]⟩` is its only nonzero
Pontryagin number, the signature is `s_k⟨p_k, [M]⟩` (IndexTheory §7.2) and
`Â(M) = â_k⟨p_k, [M]⟩`, where `s_k = 2^(2k)(2^(2k−1) − 1)|B_(2k)|/(2k)!` and
`â_k = −|B_(2k)|/(2·(2k)!)` are the coefficients of `p_k` in the L and Â polynomials, read from the
series `x/tanh x` and `(x/2)/sinh(x/2)`, with `B_(2k)` the Bernoulli numbers. So
`â_k/s_k = −1/(2^(2k+1)(2^(2k−1) − 1))` and `Â(M) = −8â_k/s_k = 1/(2^(2k−2)(2^(2k−1) − 1))`, which
is not an integer. This contradicts the integrality of the Â-genus of closed spin manifolds
(IndexTheory §7.5). So no smoothing exists.

*Needs:* §§6.2 and 6.3; the SurgeryTheory roadmap §§1.5 and 3.3; the GeometricTopologyPartII roadmap §12.1;
IndexTheory §§7.2 and 7.5.

**Checks.**

- For `k = 2` the example is an 8-dimensional PL manifold. A smoothing would have `p₁ = 0`,
  `⟨p₂, [M]⟩ = −360/7`, from `s₂ = 7/45`, and `Â(M) = 1/28`, from `â₂ = −1/1440`; the obstruction
  lies in `H⁸(M; Γ₇) ≅ Γ₇` (§6.2), which is therefore nonzero.
- Kervaire's 10-manifold (Kervaire, *A manifold which does not admit any differentiable structure*,
  Comment. Math. Helv. 34 (1960)), the analogous construction in dimension `10 = 4·2 + 2` from the
  plumbing of two tangent disc bundles of `S⁵`, is a closed PL manifold with no smooth structure,
  the obstruction lying in `H¹⁰(M; Γ₉)`; it is outside this section's construction, which works in
  dimensions `4k`.

### Dependencies

Layer 6 uses Layers 1–5, SurgeryTheory §§1.5, 3.2, 3.3, 3.4, 5.1, 7.6, 8.4, 8.5 and 11.1,
TopologicalKTheory T7.1, StringOrientation §2.3, StableHomotopyKTheory §7.36,
GeneralizedCohomology §5.6, IndexTheory §§7.2 and 7.5, GeometricTopologyPartII §12.1,
WhiteheadTorsionAndSCobordism §§1.2 and 5.4, PseudoIsotopy §3.4,
AlgebraicTopology §§8.8d and 8.9 and GeometricTopology §§1.4, 3.3, 6.4 and 11.3.

## Layer 7: handlebodies, s-cobordism and the Poincaré conjecture

### 7.1 Topological handle decompositions

Define topological handles `Dᵏ × D^(m−k)` attached along topological embeddings of
`S^(k−1) × D^(m−k)`, handle decompositions relative to a union of boundary components, and their
cores. Prove that every topological manifold of dimension `m ≥ 6` has a topological handle
decomposition relative to any given union of boundary components, finite when the manifold is
compact (KS, Essay III, Theorem 2.1, p. 104, as quoted in FNOP, Theorem 3.6; dimension five is
Quinn's and is not stated here). Route: build the decomposition chart by chart, using the product
structure theorem (§4.3) to give a neighbourhood of the part already built and of the next chart a
PL structure compatible with the handles already placed, and taking the new handles from a PL
handle decomposition of that neighbourhood relative to the old part (SurgeryTheory §1.3). Prove
the mapping cylinder neighbourhood theorem of the same essay (KS, Essay III, Theorem 2.2, p. 107),
in the form stated there.

*Needs:* §4.3; the SurgeryTheory roadmap §1.3.

**Checks.**

- The theorem does not give a PL structure: handles are attached by topological embeddings, and the
  PL structures of the handles need not glue, since `ks` of the manifold may be nonzero (§5.3).
- A decomposition of `S^m` with one 0-handle and one `m`-handle is a topological handle
  decomposition in this sense, the attaching map being the identity of `S^(m−1)`.

### 7.2 Finite CW type and simple homotopy type

Prove that every compact topological manifold `M` of dimension `m`, in every dimension including
four, has the homotopy type of a finite CW complex (`TauCeti.FiniteCWType M`) and a well-defined
simple homotopy type (KS, Essay III, §4, pp. 117–120). Route (FNOP, Construction 14.3, after KS).
Embed `M` in some `ℝ^q`, `q > 2m + 5`, with a stable normal microbundle (§2.2), made an
`ℝ^(q−m)`-bundle by Kister's theorem (§1.2), and pass to a normal disc bundle `B(M)` after
stabilizing once (KS, Essay III, Proposition 4.4, p. 120). Its total space `D(M)` is a compact
topological manifold; the local product structure theorem (§4.3) on a collar of its boundary,
followed by concordance implies isotopy (§4.2), moves it by an isotopy to a compact PL submanifold
of `ℝ^q`, with corners when `∂M` is nonempty. A triangulation of `D(M)` is a finite CW complex
homotopy equivalent to `M`, `D(M)` deformation retracting to the zero section. Two triangulations of
`D(M)` are two finite CW structures on one compact space, so they are simple homotopy equivalent
through the identity by Chapman's theorem (WhiteheadTorsionAndSCobordism §4.3); different embeddings
and disc bundles are compared through the stable uniqueness of normal microbundles (§2.2). When `M`
is triangulated, the simple homotopy type is that of the triangulation (KS, Essay III, Theorem 5.11,
p. 123). Prove that a compact topological manifold pair `(M, ∂M)` of dimension `m` is a simple
Poincaré pair of formal dimension `m` in the sense of SurgeryTheory §4.1 (KS, Essay III, Theorem
5.13, p. 136; FNOP, Theorem 14.9), and that a homeomorphism of compact manifolds is a simple
homotopy equivalence, the induced homeomorphism of disc bundles being one by Chapman's theorem.

*Needs:* §§1.2, 2.2, 4.2 and 4.3; the WhiteheadTorsionAndSCobordism roadmap §4.3; the SurgeryTheory roadmap §§4.1 and 4.2;
AlgebraicTopology §6.4; Tau Ceti `TauCeti.FiniteCWType`.

**Checks.**

- For a closed smooth manifold the class agrees with that of its Whitehead triangulation, and Tau
  Ceti's `TauCeti.FiniteCWType.of_isManifold` gives the finite CW type directly.
- A noncompact manifold need not have finite CW type (§2.1's surface of infinite genus), so
  compactness is needed.

### 7.3 The topological s-cobordism theorem

Prove the s-cobordism theorem for topological manifolds (KS, Essay III, §3): let `(W; M₀, M₁)` be a
compact topological h-cobordism of dimension at least six, relative to a given product structure on
a cobordism of the boundaries. Then `W` is homeomorphic to `M₀ × [0, 1]` relative to `M₀` if and
only if the Whitehead torsion `τ(W, M₀) ∈ Wh(π₁W)` vanishes; torsion is defined through any CW
structure (§7.2). Prove realization and classification: for a closed topological manifold `M₀` of
dimension at least five and each `τ ∈ Wh(π₁M₀)` there is an h-cobordism with torsion `τ`, and
h-cobordisms on `M₀` up to homeomorphism rel `M₀` correspond bijectively to `Wh(π₁M₀)`, with the
duality formula of WhiteheadTorsionAndSCobordism §5.5. Route: a handle decomposition of `W` relative
to `M₀` (§7.1) gives the based chain complex of the universal cover, and the algebra is
WhiteheadTorsionAndSCobordism §5.4's. The handle moves of the smooth proof (handle slides,
cancellation of complementary pairs, the Whitney trick) are performed by the PL moves of
SurgeryTheory §§1.3 and 1.4 in a neighbourhood, in a level manifold, of the attaching sphere, the
belt sphere and the Whitney disc involved. That neighbourhood has a PL structure compatible with the
handles: relative to the spheres it has homotopy dimension at most two, so the relative obstruction
in `H⁴` vanishes (§5.3). A neighbourhood of a whole pair of handles need not have one, the relative
obstruction lying in `H⁴` and being nonzero in general for handles of index three and four.

*Needs:* §§5.3, 7.1 and 7.2; the SurgeryTheory roadmap §§1.3 and 1.4; the WhiteheadTorsionAndSCobordism roadmap §§1.1, 5.4
and 5.5.

**Checks.**

- For simply connected `W`, `Wh(1) = 0` (WhiteheadTorsionAndSCobordism §1.2), so every h-cobordism
  of dimension at least six is a product.
- For `π₁W = ℤ`, `Wh(ℤ) = 0` (WhiteheadTorsionAndSCobordism §1.3), and the same holds.

### 7.4 The Poincaré conjecture in dimensions at least five

Prove: a Hausdorff topological manifold of dimension `n ≥ 5` modelled on `ℝⁿ` and homotopy
equivalent to `Sⁿ` is homeomorphic to `Sⁿ`. This is the case `n ≥ 5` of Mathlib's
`ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere` (a `proof_wanted` in
`Wanted/Geometry/Manifold/PoincareConjecture.lean`, whose hypotheses are `[T2Space M]` and
`[ChartedSpace ℝⁿ M]` only). Route: Tau Ceti's `ContinuousMap.HomotopyEquiv.compactSpace_of_sphere`
and `ContinuousMap.HomotopyEquiv.secondCountableTopology_of_sphere` make `M` closed and second
countable; `ks(M) ∈ H⁴(M; ℤ/2) = 0`, so `M` has a PL structure (§5.3); for `n ≥ 6` it is PL
homeomorphic to `Sⁿ` (SurgeryTheory §1.5), and for `n = 5` it is PL homeomorphic to `S⁵` by §3.4.
Prove the smooth statement in dimension five,
`ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere M 5`, from `Θ₅ = 0` (§3.4). Prove the
relative form: a compact contractible topological manifold `W` of dimension `n ≥ 5` whose boundary
is homeomorphic to `S^(n−1)` is homeomorphic to `Dⁿ`. Route:
`W ∪ Dⁿ`, glued along the boundary, is simply connected with the homology of `Sⁿ`, hence homotopy
equivalent and so homeomorphic to `Sⁿ`; the glued disc is collared on both sides (§1.1), so its
complement `W` is a disc by the generalized Schoenflies theorem (GeometricTopology §2.2).

*Needs:* §§1.1, 3.4 and 5.3; the SurgeryTheory roadmap §1.5; GeometricTopology §2.2; Tau
Ceti `ContinuousMap.HomotopyEquiv.compactSpace_of_sphere`,
`ContinuousMap.HomotopyEquiv.secondCountableTopology_of_sphere`; Mathlib
`ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`.

**Checks.**

- `ℝⁿ` is not homotopy equivalent to `Sⁿ` (Tau Ceti
  `TauCeti.isEmpty_homotopyEquiv_sphere_of_noncompactSpace`), so compactness is a consequence, not
  a hypothesis.
- The smooth statement fails in dimension seven, `Θ₇ ≠ 0` (§6.1), while the topological one holds.

### 7.5 Lens spaces up to homeomorphism

Prove that for `n ≥ 3` two lens spaces `L(m; q₁, …, q_n)` and `L(m; q′₁, …, q′_n)` of dimension
`2n − 1 ≥ 5` (Tau Ceti's `TauCeti.LensSpace`) are homeomorphic if and only if they are
diffeomorphic, so the classification of GeometricTopologyPartII Layer 10 holds up to homeomorphism.
Route: a homeomorphism is a simple homotopy equivalence (§7.2), so it preserves the Reidemeister
torsion invariant on which that classification rests, whose proof uses only this invariance.

*Needs:* §7.2; the GeometricTopologyPartII roadmap Layer 10; Tau Ceti `TauCeti.LensSpace`.

**Checks.**

- Homotopy equivalence does not suffice: `L(11; 1, 1, 1)` and `L(11; 1, 1, 2)` are homotopy
  equivalent, since `2 ≡ 7³ (mod 11)`, but not homeomorphic, no choice of unit, permutation and
  signs carrying one parameter triple to the other.
- In dimension three the classification up to homeomorphism is GeometricTopologyPartII Layer 10's
  directly; this section adds nothing there.

### 7.6 The Whitehead spectrum

For a group π, define the Whitehead spectrum `S(π)` as the cofibre of the assembly map
`A_π : Σ^∞Bπ₊ ∧ Kᴮ(ℤ) → Kᴮ(ℤ[π])`, where `Kᴮ` is the nonconnective Bass K-theory spectrum
(GeneralAlgebraicKTheory §10.10). Define `A_π` as the `Kᴮ(ℤ)`-module map, through the pairing of
GeneralAlgebraicKTheory §7.4 and its extension to Bass spectra (GeneralAlgebraicKTheory §13.7),
determined by the map of spaces `Bπ → B Aut(ℤ[π]) → |iso(free ℤ[π]-modules)| → Ω^∞K(ℤ[π])`, where π
acts on the free module `ℤ[π]` by right multiplication; this map lands in the component of the class
`[ℤ[π]]`, not in the zero component. Equivalently, `A_π` comes from the biexact functor from free
π-sets of finite type and finitely generated free ℤ-modules to ℤ[π]-modules, `(X, A) ↦ ℤ[X] ⊗ A`.
Prove that `S` is a functor from groups and homomorphisms to spectra, that an inner automorphism of
π induces a self-map of `S(π)` homotopic to the identity (conjugation by `h` is realized on `Bπ` by
a map homotopic to the identity, along the loop `h`, and on `ℤ[π]`-modules by the automorphism
`x ↦ h⁻¹xh`, which is naturally isomorphic to the identity functor through multiplication by the
unit `h`), and that `π₁ S(π) = Wh(π)`, `π₀ S(π) = K̃₀(ℤ[π])` and `π_(−i) S(π) = K_(−i)(ℤ[π])` for
`i ≥ 1`, naturally in π, the negative groups being Bass's (GeneralAlgebraicKTheory §§10.3 and
10.11). Route. By the Atiyah–Hirzebruch spectral sequence (StableHomotopyKTheory §7.27), with
`Kᴮ(ℤ)` connective, `K₀(ℤ) = ℤ`, `K₁(ℤ) = {±1}` and `K_(−i)(ℤ) = 0`
(GeneralAlgebraicKTheory §10.13), the source of `A_π` has no homotopy in negative degrees and has
`π₀ = ℤ`, mapped to the class of the free module of rank one, injectively since the augmentation
`ℤ[π] → ℤ` splits it. Its `π₁` is generated by `−1` and the classes of the elements of π (the
differential `d²` into `E_(0,1)` is dual to `Sq²` on `H⁰`, hence zero), mapped onto the subgroup of
`K₁(ℤ[π])` generated by the units `±g`. The long exact sequence of the cofibre gives the three
groups, `Wh(π)` being WhiteheadTorsionAndSCobordism §1.1's quotient of `K₁(ℤ[π])` by those units.
This spectrum is the coefficient system of the controlled h-cobordism theory of Freedman and Quinn
(*Topology of 4-manifolds*, §7.4; Quinn, *Ends of maps I*, Ann. of Math. 110 (1979)), whose
four-dimensional use is FourManifolds'; the invariance under inner automorphisms is what lets the
neighbourhood fundamental groups of a reference map define a coefficient cosheaf.

*Needs:* the WhiteheadTorsionAndSCobordism roadmap §1.1; GeneralAlgebraicKTheory §§7.4, 10.3, 10.10, 10.11,
10.13 and 13.7; StableHomotopyKTheory §7.27.

**Checks.**

- For π trivial, `S(1)` has `π₁ = Wh(1) = 0`, `π₀ = K̃₀(ℤ) = 0` and no negative homotopy.
- For `π = ℤ`, `π₁ S(ℤ) = Wh(ℤ) = 0` and `π₀ S(ℤ) = K̃₀(ℤ[t, t⁻¹]) = 0`
  (GeneralAlgebraicKTheory §10.12a), consistent with WhiteheadTorsionAndSCobordism §1.3.

### Dependencies

Layer 7 uses Layers 1–6, SurgeryTheory §§1.3, 1.4, 1.5, 4.1 and 4.2,
WhiteheadTorsionAndSCobordism §§1.1, 1.2, 1.3, 4.3, 5.4 and 5.5,
GeneralAlgebraicKTheory §§7.4, 10.3, 10.10, 10.11, 10.12a, 10.13 and 13.7,
StableHomotopyKTheory §7.27, GeometricTopology §2.2, GeometricTopologyPartII Layer 10,
AlgebraicTopology §6.4, Tau Ceti and Mathlib.

## Layer 8: transversality, normal bundles and bordism

### 8.1 Topological transversality

Define transversality of a submanifold to a normal microbundle and of a map to a normal microbundle
(FNOP, Definitions 10.1 and 10.9). Prove submanifold and map transversality for topological
manifolds (KS, Essay III, §1, p. 83; Marin, *La transversalité topologique*, Ann. of Math. 106
(1977), 269–293; FNOP, Theorems 10.3 and 10.10, in Quinn's formulation): proper submanifolds `X`,
`Y` of a manifold `M`, `Y` with a normal microbundle, can be made transverse by an isotopy of `X`
supported near `X ∩ Y` and fixed near a closed set where they already are, and a map `f : N → M`
can be made transverse to a normal microbundle of `Y` by a small homotopy, relative to a closed set
where it already is. Prove Marin's transversality for stabilized microbundles (Marin, 1977,
Definition 1.6). The statements here exclude exactly these cases: the ambient manifold has
dimension four; a submanifold of dimension four meets one of codimension one or two; the expected
intersection has dimension four; and, for maps, the domain or the expected preimage has dimension
four (Freedman–Quinn, *Topology of 4-manifolds*, §9.12). Every excluded case is FourManifolds'.

*Needs:* §§2.2, 4.3 and 5.3.

**Checks.**

- Transversality of a map `N → Sᵏ` to a point gives a submanifold of `N` with a trivialized normal
  bundle; for the identity of `S⁵` it is a point.
- Local transversality is not enough: Hudson's PL examples (FNOP, Remark 10.4) show that local
  transversality near a closed set need not extend, so the theorem is stated for normal
  microbundles.

### 8.2 Normal bundles in codimensions one and two and in Stern's range

Prove Brown's theorem that a locally flat two-sided codimension-one submanifold of a topological
manifold is bicollared, so it has a trivial normal `ℝ`-bundle, by the local-to-global collaring
argument that Tau Ceti's `TauCeti.brownBicollaring` carries out for spheres in spheres (Brown,
*Locally flat imbeddings of topological manifolds*, Ann. of Math. 75 (1962)). Prove the
Kirby–Siebenmann theorem on codimension two: in a topological manifold of dimension at least five,
every locally flat codimension-two submanifold has a normal `ℝ²`-bundle, unique up to ambient
isotopy, with structure group reducible to `TOP(2)` (Kirby–Siebenmann, *Normal bundles for
codimension 2 locally flat imbeddings*, in *Geometric Topology*, Lecture Notes in Math. 438 (1975),
310–324). Prove Stern's theorem: a proper submanifold `Nⁿ ⊆ M^(n+q)` with `n ≤ q + 1 + j` and
`q ≥ 5 + j` for some `j ∈ {0, 1, 2}` has a normal microbundle restricting to one of `∂N ⊆ ∂M`,
unique up to isotopy if moreover `n ≤ q + j` (Stern, *On topological and piecewise linear vector
fields*, Topology 14 (1975), Theorem 4.5, as quoted in FNOP, Theorem 6.20; KS, Essay IV, Appendix A,
p. 203). Define the stable topological normal bundle of a closed manifold through Stern's theorem as
FNOP, Definition 6.22, does, and prove that it agrees with §2.2's.

*Needs:* §§2.2, 4.3 and 5.3; Tau Ceti `TauCeti.brownBicollaring`.

**Checks.**

- A locally flat circle in a 6-manifold satisfies Stern's hypotheses with `j = 0` (`1 ≤ 5 + 1` and
  `5 ≥ 5`), so it has a normal microbundle, unique up to isotopy (`1 ≤ 5`).
- A locally flat 2-sphere in a 4-manifold is outside the codimension-two theorem here (the ambient
  dimension is four); it is FourManifolds'.

### 8.3 PL and topological bordism and Pontryagin–Thom

Define the Thom spectra `MSPL` and `MSTOP` (and the unoriented `MPL`, `MTOP`) from the universal
`ℝⁿ`-bundles over `BSPL(n)` and `BSTOP(n)` through §1.4's Thom spaces, as spectra in the sense of
GeneralizedCohomology §2.7, with maps `MSO → MSPL → MSTOP`. Define bordism `Ω^SCAT_n(X, A)` of CW
pairs for CAT = PL, TOP and prove that it is a homology theory (TangentialBordism §§3.1–3.4 with CAT
manifolds, using the collars of §1.1 and GeometricTopology §1.1 and the bicollars of §8.2). Prove
the Pontryagin–Thom theorem: the Thom–Pontryagin map `Ω^SCAT_n(X, A) → π_n(MSCAT ∧ Σ^∞(X/A))` is an
isomorphism for CAT = PL in every degree (SurgeryTheory §2.3's PL transversality) and for CAT = TOP
for `n ∉ {3, 4}` (§8.1); for `n = 3` it is onto and for `n = 4` injective, the remaining halves
being FourManifolds'. Prove that the comparison maps `Ω^SO_* → Ω^SPL_* → Ω^STOP_*` correspond to
`MSO → MSPL → MSTOP`, and that Stiefel–Whitney numbers (§1.4) are bordism invariants of closed
topological manifolds.

*Needs:* §§1.4, 8.1 and 8.2; the SurgeryTheory roadmap §2.3; TangentialBordism §§3.1–3.4 and 5.1;
GeneralizedCohomology §2.7; GeometricTopology §1.1.

**Checks.**

- `Ω^STOP_0 = ℤ` and `Ω^STOP_1 = 0`, as in the smooth case.
- The orientation is needed for `ℤ`: unoriented bordism in degree zero is `ℤ/2`.

### 8.4 Topological general position in codimension at least three

This section owns the topological general position theory of KS, Essay III, Appendix C (pp.
145–151), the dimension theory it rests on, and its form for maps of polyhedra that §9.2 uses; no
other roadmap supplies them. KS state the general position lemma for open immersions (their C.1, C.2
and C.6), which need topological immersion theory, not treated here; the form for maps of polyhedra
replaces them. General position gives no CAT structure near the image of a map (see the
Checks); §9.2 builds its smoothings from bundle data and from the vanishing of `π_i(TOP/O)` for
`i ≤ 2`. Throughout, `M` is a topological manifold of dimension `n ≥ 5` without boundary, with a
metric.

- *Covering dimension.* Consume AlgebraicKTheory §4.3's predicate `HasCoveringDimensionLE X d` and
  its dimension value in `WithBot ℕ∞`, where the empty space has value `⊥`, read as dimension `−1`;
  write `dim X`. Here, as in KS (Essay III, p. 146, footnote), the empty set is given dimension `−∞`
  instead: for `k < 0`, `dim X ≤ k` means `X = ∅`, which for `k = −1` agrees with AlgebraicKTheory's
  value `⊥ ≤ −1` and for `k ≤ −2` is the convention adopted here. Prove, for separable metrizable
  spaces (Engelking, *Dimension Theory*, North-Holland, 1978, Chapter 1 and §§3.1–3.2; Hurewicz and
  Wallman, *Dimension Theory*, Princeton University Press, 1941, Chapters III–VIII): (i) a compact
  polyhedron has covering dimension equal to its simplicial dimension, and a subset of `ℝⁿ` has
  dimension `n` if and only if it has interior (Lebesgue's covering theorem); (ii) the countable sum
  theorem: a space that is a countable union of closed subsets of dimension at most `d` has
  dimension at most `d` (Engelking, Theorem 3.1.8, for normal spaces); (iii) for a compact pair
  `(X, A)` with `dim X ≤ d`, `Ȟ^j(X, A; G) = 0` for `j > d`; (iv) Alexandroff's theorem: a compact
  space of dimension exactly `d ≥ 0` contains a closed pair `(B, A)` with `Ȟ^d(B, A; ℤ) ≠ 0`; (v)
  non-separation: a closed set `A` of an open set `V ⊆ ℝⁿ` with `dim A ≤ n − 2` meets no connected
  open `U ⊆ V` in a set separating `U`, and a closed set of dimension `n − 1` separates some small
  connected open set; (vi) Hurewicz's theorem: a closed map with finite fibres onto a space of
  dimension at most `d` has domain of dimension at most `d`. Routes. (i) The upper bound from the
  closed cover by simplices and (ii); the lower bound for the cube from Lebesgue's covering lemma,
  proved by Brouwer's fixed point theorem, and the interior criterion from it with (iii), (iv) and
  Alexander duality. (ii) Engelking's proof, through the characterization of `dim X ≤ d` by the
  extension of maps from closed subsets into `S^d` (Engelking, Theorem 3.2.10), whose compact case
  is AlgebraicKTheory §4.4. (iii) Čech cohomology is the colimit of the cohomology of nerves of
  finite open covers, and covers of order at most `d + 1` are cofinal, their nerves being simplicial
  pairs of dimension at most `d`. (iv) By the sphere-extension characterization there is a map
  `A → S^(d−1)` from a closed `A ⊆ X` with no extension over `X`, and by Hopf's extension theorem
  for spaces of dimension at most `d` its class has nonzero coboundary in `Ȟ^d(X, A; ℤ)`. (v)
  Alexander duality in small balls with (iii) for the first part and (iv) for the converse. (vi)
  Hurewicz's proof through the sum theorem (Engelking, §1.12).
- *Štan'ko's demension* (KS, Essay III, Appendix C, pp. 146–147, after Štan'ko). A closed set
  `A ⊆ M` is `k`-LC embedded if each neighbourhood `N` of a point of `A` contains a neighbourhood
  `N′` such that every map `S^k → N′ − A` is null-homotopic in `N − A`, and `LC^k` embedded if it is
  `j`-LC embedded for `j = 0, …, k`. Define `dem A = m` if `−1 < dim A < n` and `A` is `LC^(n−m−2)`
  embedded but not `LC^(n−m−1)` embedded, and `dem A = dim A` if `A` is empty (so `dem ∅ = −∞`) or
  `dim A = n`. Prove KS's list of properties: (a) `dem` is local and is a topological invariant of
  the pair; (b) `dem = dim` for a subpolyhedron of a chart with its PL structure; (c)
  `dem A ≤ n − 1` if and only if `A` is nowhere dense; (d) `dem A ≤ n − 2` if and only if
  `dim A ≤ n − 2`; (e) if `dem A ≤ n − 1` and `A` is `LC¹` embedded, then `dem A = dim A ≤ n − 3`;
  (f) for `A` nowhere dense, `A` is `LC^k` embedded if and only if for each open `V₀` the inclusion
  `V₀ − A → V₀` is `(k + 1)`-connected (Eilenberg and Wilder, *Uniform local connectedness and
  contractibility*, Amer. J. Math. 64 (1942), Theorem 1, as KS cite it); (g) a closed subset of a
  set of `dem ≤ k` has `dem ≤ k`; (h) a closed countable union of closed sets of `dem ≤ k` has
  `dem ≤ k`. Routes. (a) The definition uses only covering dimension and local homotopy conditions.
  (b) For a polyhedron `A` of dimension `a`, small spheres of dimension at most `n − a − 2` in the
  complement bound small discs, which PL general position in the chart (SurgeryTheory §1.1) moves
  off `A`; a small `(n − a − 1)`-sphere linking an open `a`-simplex does not bound in the
  complement. (c) By the interior criterion of (i). (d) `LC⁰` embedding of a nowhere dense set is
  local non-separation, which is (v). (e) By (d), `dim A ≤ n − 2`; if `dim A = d`, then by (iii) and
  Alexander duality in small balls the local homology of the complement vanishes in degrees at most
  `n − d − 2`, and with the `LC¹` embedding the local Hurewicz theorem gives the `LC^(n−d−2)`
  embedding; by (iv) and Alexander duality some small `(n − d − 1)`-cycle in the complement does not
  bound nearby, so `A` is not `LC^(n−d−1)` embedded, and `d ≤ n − 3` since `d = n − 2` would
  contradict the `LC¹` embedding. (f) Eilenberg and Wilder's argument: given a map of a disc into
  `V₀` with boundary in `V₀ − A`, subdivide it finely and push its cells off `A` one by one by small
  null-homotopies in the complement, in order of increasing dimension. (g) and (h) use the
  noncompact general position theorem below, whose proof uses only (a)–(f): small spheres in the
  complement of the union and their small null-homotopies are pushed off the other sets by it, and
  for (h) the countably many pushes, with displacements tending to zero, converge by Baire's theorem
  in the complete space of maps.
- *Noncompact general position for closed sets* (KS, Essay III, C.3, which KS attribute to Edwards,
  *Dimension theory*, in *Geometric Topology*, Lecture Notes in Math. 438 (1975), 195–211, and to
  Sullivan and Ursell). Let `X` and `Y` be closed subsets of an open set `V₀` with a PL structure,
  of dimension `n ≥ 5`, with `dem X ≤ x` and `dem Y ≤ y`, where `x, y ≥ 2` (a set of `dem ≤ 1` has
  `dem ≤ 2`). Then for every continuous `ε : V₀ → (0, ∞)` there are homeomorphisms `f_∞` and `g_∞`
  of `V₀`, `ε`-isotopic to the identity, such that `f_∞X ∩ g_∞Y` is empty when `x + y < n` and has
  `dem ≤ x + y − n` otherwise. Route (KS's). The `x`-skeleton `P` of a sufficiently fine
  triangulation of `V₀` is an `ε`-spine of `X`: `X` lies in the `ε`-neighbourhood of `P` and can be
  moved arbitrarily near `P` by `ε`-isotopies, because the dual skeleton `P*`, of dimension
  `n − x − 1 ≤ n − 3`, can be pushed a little to miss `X`. This is Edwards' simplex-by-simplex
  engulfing of `P*` with `V₀ − X`: the controlled engulfing theorem of §3.5, with `U = V₀ − X`,
  whose hypothesis is the `LC^(n−x−2)` embedding of `X` in the uniform form given by (f) on compact
  sets. Likewise `Y` has an `ε`-spine `Q` of dimension `y`, with `P` and `Q` in PL general position.
  If `f` and `g` are `ε`-pushes of `X` and `Y` close enough to `P` and `Q`, then `fX ∩ gY` has
  `P ∩ Q`, of dimension at most `x + y − n`, as an `ε`-spine. Composing such pushes for spines with
  `ε_j → 0`, applied to the one-point compactification so that the limits `f_∞` and `g_∞` are
  homeomorphisms, gives `f_∞X ∩ g_∞Y` with `ε_j`-spines of dimension at most `x + y − n` for every
  `j`, empty for every `j` when `x + y < n`; so it is `LC` embedded as highly as needed and
  `dem(f_∞X ∩ g_∞Y) ≤ x + y − n`. KS note that the argument needs `x ≥ 2`, so that `P*` has
  codimension at least three.
- *General position for maps of polyhedra.* Let `P` be a compact polyhedron and `p` an integer with
  `dim P ≤ p`, `2 ≤ p ≤ n − 3` and `2p ≤ n`, and let `g : P → M` be a map. When `2p = n`, suppose
  also that the pullback along `g` of the stable tangent microbundle of `M` lifts to `BPL`. Then `g`
  is homotopic, by an arbitrarily small homotopy, to a map `g′` such that `dem g′(P) ≤ p`, the set
  `S(g′) ⊆ P` of points `a` with `g′⁻¹(g′(a)) ≠ {a}` is closed, and `g′` is finite-to-one; `S(g′)`
  is empty when `2p < n`, so that `g′` is an embedding, and `S(g′)` and `g′(S(g′))` have dimension
  zero when `2p = n`. Route. (1) Triangulate `P` finely, so that each closed simplex `σ` maps into a
  chart `V_σ` with its PL structure, and redefine `g`, simplex by simplex in order of increasing
  dimension `j`, so that on the open simplex `σ°` it is PL with respect to some triangulation of
  `σ°`, infinite near `∂σ`, and in general position in `V_σ` (SurgeryTheory §1.1), and `g(σ°)`
  misses `g(∂σ)`. The last condition is obtained by pushing the cells of that triangulation off the
  closed set `g(∂σ)`, of `dem ≤ j − 1`, one by one with displacements tending to zero at `∂σ`, using
  its `LC^(n−j−1)` embedding, which covers cells of dimension `j ≤ n − j`. Then `g|σ°` is injective
  when `2j < n` and has a discrete set of double points in `σ°` when `2j = n`, and `g(σ)`, a closed
  countable union of compact polyhedra of dimension at most `j` in `V_σ` and of `g(∂σ)`, has
  `dem ≤ j` and `dim ≤ j` by (b), (h), (i) and (ii). (2) The case `2p < n`. Order the simplices
  `σ₁, …, σ_m` by nondecreasing dimension, so that each `P_i = σ₁ ∪ … ∪ σ_i` is a subcomplex, and
  assume inductively that `g` is injective on `P_(i−1)`. Apply the theorem above in
  `O = V_(σ_i) − g(∂σ_i)` to `X = g(P_(i−1)) ∩ O` and `Y = g(σ_i) ∩ O`, both of `dem ≤ p`, with `ε`
  at most half the distance to `M − O`, so that `f_∞` and `g_∞` extend by the identity to
  homeomorphisms of `M` preserving `O`. Since `2p − n < 0`, `f_∞X ∩ g_∞Y = ∅`. Replace `g` by
  `f_∞ ∘ g` on `P_(i−1)` and by `g_∞ ∘ g` on `σ_i`; they agree on `∂σ_i`, whose image lies outside
  `O`. The new map is injective on `P_i`: a double point `(a, b)` with `a ∈ σ_i°` and `b ∈ P_(i−1)`
  cannot have `g(a) ∉ O`, since `g(σ_i°)` misses `g(∂σ_i)`, nor `g(a), g(b) ∈ O`, since
  `f_∞X ∩ g_∞Y = ∅`, nor `g(a) ∈ O` and `g(b) ∉ O`, since `f_∞` and `g_∞` preserve `O` and fix its
  complement. (3) The case `2p = n`, where `p ≥ 3`. First make `g` injective on the
  `(p − 1)`-skeleton `P′` by (2), as `2(p − 1) < n`. The lift of the hypothesis restricts along the
  embedding `g|P′` to a lift of `τ_M` to `BPL` over `g(P′)`, which extends up to vertical homotopy
  to an open neighbourhood `U₀` of `g(P′)`, so `U₀` has a PL structure (§5.3). Make `g` PL and in
  general position in `U₀` on a compact polyhedral neighbourhood `R ⊆ g⁻¹(U₀)` of the compact set
  `g⁻¹(g(P′))`, by a perturbation small enough that `g(P − R)` still misses `g(P′)`. PL general
  position makes `g(P′)` meet `g(R)` only in the injective image of `P′`, since `(p − 1) + p < n`,
  and the double points of `g|R` finite and off `P′`; so `g⁻¹(g(P′)) = P′`, and by compactness there
  is a neighbourhood `W*` of `g(P′)` containing no double value of `g`. Now treat the top simplices
  `σ₁, …, σ_m` in turn, with `X` the image of `P′` and of the earlier top simplices, `Y = g(σ_i)`
  and `O = V_(σ_i) − g(∂σ_i)`, as in (2), but with `ε(z) ≤ (d(z, X) + d(z, Y))/3` on `W* ∩ O`, where
  `X ∩ Y = ∅`. If `g_∞(a) = f_∞(b)` with `a ∈ Y` and `b ∈ X` in `W*`, then
  `d(a, b) ≤ ε(a) + ε(b) ≤ (2/3) d(a, b)`, a contradiction; so no new double values arise in `W*`.
  The new double values form `f_∞X ∩ g_∞Y`, closed in `O`, of `dem ≤ 0`, inside a compact subset of
  `V_(σ_i)` and away from `W* ⊇ g(∂σ_i)`, so compact; the old ones are carried by the
  homeomorphisms; and after shrinking `W*` slightly the inductive hypothesis persists. At the end
  the double values form a compact set of `dem ≤ 0`, hence of dimension zero, outside `W*`; `g′` is
  finite-to-one, each closed top simplex meeting a fibre in finitely many points by (1) and `W*`; so
  `S(g′)` is closed, and of dimension zero by (vi).

*Needs:* §§3.5 and 5.3; the SurgeryTheory roadmap §1.1; AlgebraicKTheory §§4.3 and 4.4.

**Checks.**

- For `M` a PL manifold and `g` PL, `dem = dim` for the images, and the theorem is PL general
  position (SurgeryTheory §1.1).
- A point has `dem 0`: small punctured balls are `(n − 2)`-connected, so a point is `LC^(n−2)`
  embedded, and a small `(n − 1)`-sphere around it does not bound in the complement.
- With AlgebraicKTheory's value `−1` for the empty set in place of `−∞`, the conclusion of the
  noncompact general position theorem would fail for `x = y = 2` and `n ≥ 6`, where
  `x + y − n ≤ −2`; the statement above says "empty" instead.
- The conclusion gives no PL structure near `g′(P)`, and none can be given in general for `p ≥ 4`:
  for §9.3's closed 7-manifold `M ≃ S⁴ × S³` with `ks(M)` restricting nontrivially to `S⁴ × pt`, and
  `g` that inclusion, every open `U ⊇ g′(S⁴)` has `g′*ks(U) = g*ks(M) ≠ 0`, so `U` has no PL
  structure (§5.3). Here `2p = 8 > 7 = n`, outside the range of the statement.

### Dependencies

Layer 8 uses Layers 1–7, SurgeryTheory §§1.1 and 2.3, TangentialBordism §§3.1–3.4 and 5.1,
GeneralizedCohomology §2.7, GeometricTopology §1.1, AlgebraicKTheory §§4.3 and 4.4 and Tau Ceti.

## Layer 9: topological surgery

### 9.1 Topological normal maps and normal invariants

Define degree-one topological normal maps `(f, b) : M → X` from compact topological manifolds to
Poincaré complexes or pairs (SurgeryTheory §4.1), with `b` a map of stable topological bundles from
`ν_M` to a bundle ξ over `X`, normal bordism, and the set `T_TOP(X)` of normal bordism classes, as
SurgeryTheory §5.1 does for CAT. Prove that `T_TOP(X)` is nonempty exactly when the Spivak fibration
of `X` (SurgeryTheory §4.3) reduces to `BTOP`, and that it is then a torsor for `[X, G/TOP]`
(SurgeryTheory §5.2 with §1.4), for `X` of formal dimension `n ∉ {3, 4}`; for a topological manifold
`X` of such a dimension, `T_TOP(X) ≅ [X/∂X, G/TOP]` with the identity as base point. Prove that
`π_i(G/PL) → π_i(G/TOP)` is an isomorphism for `i ≠ 4`, and for `i = 4` injective with cokernel
`ℤ/2`, from the fibre sequence `TOP/PL → G/PL → G/TOP` (§1.4), `TOP/PL ≃ K(ℤ/2, 3)` (§5.1) and
`π₃(G/PL) = 0` (SurgeryTheory §3.4); the structure of `π₄(G/TOP)` and of the fourth Postnikov stage
of `G/TOP` is FourManifolds'. Prove that the composite `G/TOP → BTOP → K(ℤ/2, 4)` (§5.1) is onto on
`π₄`, and that for a normal map to a PL manifold `X` with normal invariant `x`,
`ks(M) = f*(ks(x))`, where `ks(x)` is the pullback of the universal class (§5.2).

*Needs:* §§1.4, 5.1, 5.2 and 8.1; the SurgeryTheory roadmap §§3.4, 4.1, 4.3, 5.1 and 5.2.

**Checks.**

- The image of `π₄(G/PL)` in `π₄(G/TOP)` has index two, and an element outside it has nonzero image
  in `π₄(K(ℤ/2, 4))`.
- `[S², G/TOP] = π₂(G/PL) = ℤ/2`, detected by the Arf invariant of a framed torus
  (SurgeryTheory §11.1).

### 9.2 The topological surgery exact sequence

Prove, for compact topological manifolds and simple Poincaré complexes of dimension `n ≥ 5`, the
topological forms of SurgeryTheory Layers 6, 8, 9 and 10: surgery below the middle dimension, the
surgery obstruction `θ : T_TOP(X) → L^s_n(ℤ[π]^w)` and its vanishing criterion, Wall realization and
the π-π theorem, and the exact sequence
`S(X × I, ∂) → [Σ(X/∂X), G/TOP] → L^s_(n+1) → S^s_TOP(X, ∂X) → [X/∂X, G/TOP] → L^s_n`, with
structure sets `S^s_TOP` of simple homotopy equivalences from compact topological manifolds up to
homeomorphism over `X`, exact in Wall's sense (for pairs without a fixed boundary, `n ≥ 6`). Route.
The inputs of SurgeryTheory that depend on the category are their topological forms here: normal
invariants and the identification of `T_TOP(X)` rest on transversality (§§8.1 and 9.1); handle
decompositions and the s-cobordism theorem (§§7.1 and 7.3) give exactness at the structure set and
the last step of the π-π theorem; simple Poincaré duality is §7.2. The surgeries are smooth
surgeries in smoothable open sets, built in the following order. Let elements of the kernel in
degree `k ≤ n/2`, for instance a basis of it in the middle dimension, be represented by `g : Σ → M`,
where `Σ` is a disjoint union of finitely many copies of `Sᵏ`, with a null-homotopy of `f ∘ g`
covered by the bundle data. The bundle data make `g*τ_M` stably trivial, so they give a lift of
`τ_M` to `BO` over `Σ`, that is, a section over `Σ` of the bundle with fibre `TOP/O` associated to
`τ_M`, and in particular a lift to `BPL`. (1) By §8.4, applied with `p = max(k, 2)`, `g` is
homotopic to a finite-to-one map `g′` whose set `D = S(g′) ⊆ Σ` of non-injectivity is closed of
dimension zero, and empty when `2k < n`; put `X = g′(Σ)`, the pushout of `Σ` and `g′(D)` along `D`.
(2) Choose a section over the zero-dimensional compact set `g′(D)`. Its pullback to `D` and the
restriction of the given section are vertically homotopic, the obstructions lying in
`Ȟ^i(D; π_i(TOP/O))`, which vanishes for `i ≥ 1` since `D` has dimension zero (§8.4 (iii)) and for
`i = 0` since `TOP/O` is connected (§6.3); extending the homotopy over `Σ` (Borsuk's homotopy
extension theorem), the two sections glue to a section over `X`. (3) This section extends, up to
vertical homotopy, to an open neighbourhood `U` of `X`, the fibre having the homotopy type of a CW
complex; so `τ_U` lifts to `BO`, and `U`, an open manifold of dimension at least five, is
smoothable (§6.3). (4) In this smoothing, immersion theory and Whitney's normal form
(SurgeryTheory §2.5) give an immersion `g″` homotopic to `g′` in `U` with transverse double points.
(5) The Whitney discs and arcs that the smooth construction uses are maps of polyhedra of dimension
at most two with boundary on `g″(Σ)`; make them smooth in `U` near their boundaries, and redefine
them rel a collar of their boundaries, simplex by simplex, to be PL on each open simplex with
respect to some triangulation of it, infinite near its boundary, in the PL structure of a chart
(step (1) of the route of §8.4); their union `A` of images is then a closed countable union of
compact polyhedra of dimension at most two and has dimension at most two (§8.4 (i) and (ii)). (6)
Let `B` be the union of `g″(Σ)` and the images of the collars, near which the smoothing of `U` is
given. The smoothing extends to a neighbourhood of `A ∪ B`, agreeing with the given one near `B`, by
the argument of KS, Essay III, Lemma C.5: by §5.1 (the Čech form) the obstructions lie in
`Ȟ^(i+1)(A ∪ B, B; π_i(TOP/O)) ≅ Ȟ^(i+1)(A, A ∩ B; π_i(TOP/O))`, by excision for Čech cohomology of
compact pairs, which vanishes for `i ≥ 2` since `A` has dimension at most two (§8.4 (iii)), and for
`i ≤ 2` since `π_i(TOP/O) = 0` (§6.3). (7) In this neighbourhood, smooth approximation and general
position rel the collars (SurgeryTheory §2.5) make the discs and arcs smooth embeddings, disjoint
from each other and from `g″(Σ)` away from their collars since `2 + 2 < n` and `2 + k < n`, and the
smooth constructions of SurgeryTheory §§6.1, 8.1 and 9.1 are performed there. Prove that the
forgetful maps from the PL sequence to the topological one commute with all maps of both sequences.

*Needs:* §§5.1, 6.3, 7.1, 7.2, 7.3, 8.1, 8.4 and 9.1; the SurgeryTheory roadmap §§2.5, 6.1, 6.2, 8.1–8.5,
9.1, 9.2 and 10.1–10.4.

**Checks.**

- `S^s_TOP(Sⁿ)` is a point for `n ≥ 5` (§7.4), so `π_n(G/TOP) → L_n(ℤ)` is injective and
  `π_(n+1)(G/TOP) → L_(n+1)(ℤ)` onto for `n ≥ 5`.
- The forgetful map `S^s_PL(Tⁿ) → S^s_TOP(Tⁿ)`, `n ≥ 5`, has a single point as image (§5.4: every
  closed PL homotopy torus is homeomorphic to `Tⁿ` by a homeomorphism homotopic to the given
  equivalence), while `S^s_PL(Tⁿ) ≅ H³(Tⁿ; ℤ/2)` (SurgeryTheory §13.2); so it is not injective.

### 9.3 Closed manifolds without PL structures

Prove that for every `n ≥ 6` there is a closed simply connected topological manifold of dimension
`n` homotopy equivalent to `S⁴ × S^(n−4)` with `ks ≠ 0`, hence with no PL structure and no smooth
one. Route, proved here. Let `X = S⁴ × S^(n−4)`, `ξ ∈ π₄(G/TOP)` with nonzero image in
`π₄(K(ℤ/2, 4)) = ℤ/2` (§9.1), and `x ∈ [X, G/TOP]` its pullback along the projection to `S⁴`. The
surgery obstruction `θ(x) ∈ L_n(ℤ)` is cancelled by adding to `x` an element `y` pulled back from
`π_n(G/TOP)` along the collapse `X → Sⁿ`: `π_n(G/TOP) ≅ π_n(G/PL) → L_n(ℤ)` is onto for
`n ≥ 6` (§9.1 and SurgeryTheory §11.1), and `θ(x + y) = θ(x) + θ(y)`, the action of the top cell
being connected sum with a normal map over `Sⁿ` (SurgeryTheory §8.5). As `Wh(1) = 0`
(WhiteheadTorsionAndSCobordism §1.2), §9.2 gives a homotopy equivalence `f : M → X` with normal
invariant `x + y`, and `ks(M) = f*(ks(x)) + f*(ks(y))` (§§5.2 and 9.1), where `ks(y) = 0` because
`H⁴(Sⁿ; ℤ/2) = 0` and `ks(x)` is the pullback of the generator of `H⁴(S⁴; ℤ/2)`. Siebenmann
constructed orientable manifolds with no PL structure in every dimension at least five (KS, Annex
C, §2, as cited by FNOP, Theorem 3.6); dimension five is not reached by this route.

*Needs:* §§5.2, 9.1 and 9.2; the SurgeryTheory roadmap §§8.5 and 11.1; the WhiteheadTorsionAndSCobordism roadmap §1.2.

**Checks.**

- For `n = 5` the route fails: `X = S⁴ × S¹` has `π₁ = ℤ`, the obstruction of `x` lies in the
  summand `L₄(ℤ)` of `L₅(ℤ[ℤ])` (SurgeryTheory §12.3), and `π₅(G/TOP) = 0` gives no correction.
- `M` is not homeomorphic to `X`, since `ks` is a topological invariant (§5.2) and `ks(X) = 0`.

### Dependencies

Layer 9 uses Layers 1–8, SurgeryTheory §§2.5, 3.4, 4.1, 4.3, 5.1, 5.2, 6.1, 6.2, 8.1–8.5, 9.1, 9.2,
10.1–10.4, 11.1 and 12.3 and WhiteheadTorsionAndSCobordism §1.2.

## Downstream consumers

- **GeometricTopology.** §4.1 proves `TauCeti.AnnulusConjecture n` for `n ≥ 4`, the case
  `n + 1 ≥ 5` of its §2.3; §6.4 supplies the smoothing input of its §6.4 PL discs; §5.4 is the
  failure of the Hauptvermutung that its §1.6 Checks mention; §5.3 is the Kirby–Siebenmann
  obstruction its Scope names.
- **WhiteheadTorsionAndSCobordism.** §7.3 is the topological s-cobordism theorem that its Scope
  leaves to topological handlebody theory.
- **GeometricTopologyPartII.** §7.5 is the classification of lens spaces up to homeomorphism in
  dimensions at least five that its Layer 10 leaves to the high-dimensional development.
- **PositivityOfUniversalPairings.** §3.5's realization of the automorphisms of the form of
  `#_r (S² × S²)` by diffeomorphisms, and bounding with a prescribed kernel, enter its proof of
  Wall's h-cobordism theorem for simply connected 4-manifolds.
- **Mathlib.** §7.4 proves the case `n ≥ 5` of the `proof_wanted`
  `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere`, and the case `n = 5` of
  `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`.

## Scope and ownership

This roadmap owns topological manifolds in the sense of the Conventions in all dimensions, and the
structure theory of Kirby and Siebenmann: topological `ℝⁿ`-bundles, `TOP(n)`, Kister's theorem,
`BTOP(n)`, `BTOP`, `BPL → BTOP`, `BTOP(n) → BG_n`, `TOP/PL` and `TOP/O` (Layer 1); the countable CW
type of manifolds with or without boundary, and stable normal microbundles (Layer 2); the
punctured-torus immersion, stable homeomorphisms in every dimension, the local contractibility of
the homeomorphism group of a compact manifold, `Θ₅ = 0`, Stallings' engulfing theorem, also in
controlled form, and characterization of Euclidean space, the product theorem for an h-cobordism
with one end removed, simply connected separating hypersurfaces, Wall's realization of the
automorphisms of the form of `#_r (S² × S²)` by diffeomorphisms, the bounding of simply connected
4-manifolds with
hyperbolic form with a prescribed kernel and the relative Browder–Levine–Livesay theorem (Layer 3);
the stable homeomorphism and annulus theorems in dimensions at least five with the two end theorems
they use, `π₀ TOP(n)` for `n ≥ 5`, concordance handle straightening, concordance implies isotopy,
the product structure theorem and the Cairns–Hirsch theorem (Layer 4); the classification theorem,
`TOP/PL ≃ K(ℤ/2, 3)`, the Kirby–Siebenmann class, the classification of PL structures and fake tori
(Layer 5); the group `Θ_n` of homotopy spheres for `n ≥ 5`, `Γ_n → Θ_n`, `Θ₆ = 0`, `Γ₅ = Γ₆ = 0`,
smoothing PL manifolds of dimension at most seven, `TOP/O` smoothing, the topological invariance of
rational Pontryagin classes, PL surfaces in smooth 4-manifolds and non-smoothable PL manifolds
(Layer 6); topological handles, simple homotopy type,
the topological s-cobordism theorem, the Poincaré conjecture in dimensions at least five, lens
spaces up to homeomorphism and the Whitehead spectrum (Layer 7); transversality away from dimension
four, normal bundles in codimension two and in Stern's range, `MSPL`, `MSTOP`, Pontryagin–Thom, the
dimension theory of separable metrizable spaces, Štan'ko's demension, noncompact general position
for closed sets and topological general position for maps of polyhedra in codimension at least three
(Layer 8); topological surgery in dimensions at least five and closed non-PL manifolds (Layer 9).

Already in the pinned libraries and not restated: the annulus theorem in dimensions at most two
(`TauCeti.annulusConjecture_of_le_one`), Brown's bicollaring theorem, the compactness and second
countability of a manifold homotopy equivalent to a sphere, finite CW type of compact smooth
manifolds without boundary, and the compact-open topology on homeomorphism groups.

Left to other roadmaps:

- SurgeryTheory owns PL topology (polyhedra, regular neighbourhoods, PL handles, the PL h- and
  s-cobordism theorems, the PL Poincaré conjecture in dimensions at least six), the microbundle
  carrier and PL microbundles, `BPL(n)`, `BPL`, `BG`, the Spivak fibration, `G/O`, `G/PL`, `PL/O`,
  the Hirsch–Mazur classification with `Γ_i = 0` for `i ≤ 4`, PL Pontryagin–Thom for normal maps,
  the decorated L-groups, the surgery exact sequence for smooth and PL manifolds, `π_i(G/PL)`,
  Shaneson's splitting and PL homotopy tori.
- FourManifolds owns the Černavskii–Edwards–Kirby theorem (its §3.4), from which §3.3 deduces the
  local contractibility of homeomorphism groups, and the stable map `BTOP → BG`, `G/TOP` and
  `G/PL → G/TOP` (its §3.6), which §1.4 compares with the unstable maps `BTOP(n) → BG_n`. It also
  owns every statement about topological manifolds in which dimension four enters as in §8.1,
  `π₄(G/TOP)` and the fourth Postnikov stage of `G/TOP`, the Kirby–Siebenmann number of 4-manifolds
  and its properties, handle decompositions in dimension five (Quinn), and the controlled
  h-cobordism theory of four-manifolds.
- PseudoIsotopy owns `π₀ Diff(S^(n−1))` and pseudo-isotopy; WhiteheadTorsionAndSCobordism owns
  Whitehead torsion, Chapman's theorem and the smooth s-cobordism theorem; GeometricTopology owns
  collars, PL manifolds through charts, Whitehead triangulations and the annulus theorem in
  dimensions at most three; GeometricTopologyPartII owns the classification
  of lens spaces up to diffeomorphism and plumbing; DiffeomorphismGroupsOfThreeManifolds owns
  Hanner's theorem and the CW type of second-countable finite-dimensional manifolds.

Not treated here: Novikov's original analytic and surgical proof of the topological invariance of
rational Pontryagin classes (§6.3 deduces the theorem from `π_*(TOP/O)`); the Kervaire–Milnor
computation of `Θ_n` through the subgroups `bP_(n+1)` and the stable stems, beyond `Θ₅ = Θ₆ = 0`
and `Θ₇ ≠ 0`; the Galewski–Stern–Matumoto classification of triangulations, Manolescu's theorem and
the double suspension theorem; Siebenmann's end theorem and the theory of ends beyond the two end
theorems of §4.1; topological immersion theory (Lees, Gauld) and the unstable groups
`π_*(TOP(m)/PL(m))`; controlled topology and the α-approximation theorem; topological manifolds
that are not second countable; Hilbert cube manifolds beyond Chapman's theorem.

## Exact supplier contracts

### From Mathlib

- `ChartedSpace`, `EuclideanSpace`, `EuclideanHalfSpace`, `ModelWithCorners`, `IsManifold`,
  `ModelWithCorners.boundary`, `ModelWithCorners.interior` (Conventions).
- `Homeomorph`, `ContinuousMap.HomotopyEquiv`, `Metric.sphere`; used throughout.
- `Mathlib/Geometry/Manifold/PoincareConjecture.lean`:
  `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`; used in 7.4.
- `Wanted/Geometry/Manifold/PoincareConjecture.lean`: the `proof_wanted`
  `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere`, whose case `n ≥ 5` is 7.4.
- `AddCircle`, the torus `Fin n → AddCircle 1`; used in 3.1, 4.1, 5.1 and 5.4.
- `ZerothHomotopy`, the set of path components; `π₀ TOP(n)` in 4.1.

### From Tau Ceti

- `TauCeti/Topology/Homeomorph/CompactOpen.lean`: `TauCeti.instTopologicalSpaceHomeomorph`,
  `TauCeti.instIsTopologicalGroupHomeomorph`; used in 1.2 and 3.3.
- `TauCeti/Topology/Homotopy/Isotopy/Basic.lean`: `TauCeti.AmbientIsotopy`; Conventions and 3.3.
- `TauCeti/Topology/CWComplex/Classical/CWType.lean`: `TauCeti.CWType`; 2.1. Imported by
  `Suggested.lean`.
- `TauCeti/Topology/CWComplex/Classical/FiniteCWType.lean`: `TauCeti.FiniteCWType`; 7.2. Imported by
  `Suggested.lean`.
- `TauCeti/Geometry/Manifold/Morse/CWModel.lean`: `TauCeti.FiniteCWType.of_isManifold` (closed
  smooth manifolds); a Check of 7.2.
- `TauCeti/Geometry/Manifold/LocallyFlat/Annulus/Basic.lean`: `TauCeti.AnnulusConjecture`,
  `TauCeti.CoboundAnnulus`, `TauCeti.coboundAnnulus_iff`, `TauCeti.coboundAnnulus_congr`; 4.1.
  Imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/LocallyFlat/Basic.lean`: `TauCeti.IsLocallyFlat`; 2.2 and 4.1.
- `TauCeti/Geometry/Manifold/LocallyFlat/Brown.lean`: `TauCeti.brownBicollaring` (locally flat
  `n`-spheres in `Sⁿ⁺¹`); 4.1, and 8.2 generalizes its argument.
- `TauCeti/Geometry/Manifold/PLGroupoid/Basic.lean` and `…/PLGroupoid/Map.lean`:
  `TauCeti.PLGroupoid`, `TauCeti.IsPLMap`; Conventions and 5.4. Imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/PoincareConjecture.lean`:
  `ContinuousMap.HomotopyEquiv.compactSpace_of_sphere`,
  `ContinuousMap.HomotopyEquiv.secondCountableTopology_of_sphere`,
  `TauCeti.isEmpty_homotopyEquiv_sphere_of_noncompactSpace`; 7.4.
- `TauCeti.LensSpace`; 7.5.

### From TauCetiRoadmap.SurgeryTheory

- §1.1 PL general position; 3.5 and 8.4. §1.2 regular neighbourhoods and collars; 3.5. §1.3 PL
  handle decompositions; 7.1 and 7.3. §1.4 the PL h- and s-cobordism theorems; 4.2, 5.1 and
  7.3. §1.5 the PL Poincaré conjecture in dimensions at least six; 4.1, 6.5 and 7.4.
- §2.1 the microbundle carrier, the tangent microbundle, `PL(n)`, `BPL(n)`, `BPL`, Kuiper–Lashof,
  `BO(n) → BPL(n)`; Layer 1. §2.2 stable normal PL bundles; 2.2. §2.3 PL transversality; 3.5, 4.1
  and 8.3. §2.5 immersions in the surgery range and Whitney's normal form; 9.2.
- §3.1 `BG_n`, `BG`, Thom classes and Stiefel–Whitney classes of spherical fibrations; 1.4. §3.2
  `G/O`, `G/PL`, `PL/O`, the group structure on `[K, G/CAT]` and the Γ-space delooping; 1.4, 5.1 and
  6.3. §3.3 `Γ_i`, Hirsch–Mazur, `Γ_i = 0` for `i ≤ 4`; 3.4, 3.5, 4.4 and Layer 6. §3.4
  `π_i(G) = π_iˢ` and `π_i(G/PL)` for `i ≤ 5`; 6.3 and 9.1.
- §§4.1–4.3 Poincaré complexes, simple Poincaré duality of manifolds and the Spivak fibration; 7.2
  and 9.1. §§5.1–5.2 normal maps and normal invariants; 3.4, 6.2 and 9.1. §7.6 the L-groups of
  ℤ; 6.2.
- §§6.1–6.2, 8.1–8.5, 9.1–9.2 and 10.1–10.4 surgery below the middle dimension, the surgery
  obstruction, the Kervaire–Arf invariant and its additivity, realization and the surgery exact
  sequence; 3.4, 3.5, 6.2, 6.3, 9.2 and 9.3. §11.1 `π_i(G/PL) ≅ L_i(ℤ)` for `i ≠ 4`, and the
  Kervaire–Arf invariant one of the collapse of `S³ × S³` with its Lie group framing; 3.4, 6.2,
  6.3, 9.1 and 9.3. §§12.1–12.3 Shaneson's splitting and `L_*(ℤ[ℤ^r])`; a Check of 9.3.
- §§13.1–13.3 the standard PL torus, `S_PL(Tⁿ × Dᵏ, ∂) ≅ H^(3−k)(Tⁿ; ℤ/2)` for `n + k ≥ 5`, the
  action `m^(3−k)` of the coverings and the `2ⁿ`-fold cover theorem; 4.1, 4.2, 5.1 and 5.4.
- `Suggested.lean` copies `Torus`, `EuclideanModel` and `torusQuotient` verbatim from
  SurgeryTheory's `Suggested.lean` in a marked section.

### From TauCetiRoadmap.WhiteheadTorsionAndSCobordism

- §1.1 `Wh(π)`; 7.3 and 7.6. §1.2 `Wh(1) = 0`; 3.4, 3.5, 6.1, 6.2, 7.3 and 9.3. §1.3
  `Wh(ℤʳ) = 0` (Bass–Heller–Swan); 4.2, 5.1 and 7.3.
- §4.3 Chapman's topological invariance of Whitehead torsion; 7.2.
- §5.4 the smooth h- and s-cobordism theorems; 3.4, 3.5, 4.2, 6.1, 6.2 and 7.3. §5.5
  realization, classification and duality of h-cobordisms; 7.3.

### From TauCetiRoadmap.PseudoIsotopy

- §3.4 `π₀ Diff⁺(S^(n−1)) ≅ Γ_n` for `n ≥ 6`; compared in 6.1.

### From TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds

- §1.1 Dugundji's theorem, that an open subset of a convex set is a metric ANR, Hanner's theorem,
  that a separable metrizable union of open metric ANRs is a metric ANR, and its conclusion that a
  second-countable finite-dimensional manifold is a metric ANR and has CW type; 2.1.

### From TauCetiRoadmap.FourManifolds

- §3.4 the Černavskii–Edwards–Kirby theorem: an embedding close enough to a given one is the end of
  a small ambient isotopy agreeing with it on a prescribed closed set, depending continuously on it
  (its parameter form), in every dimension; 3.3.
- §3.6 the stable map `BTOP → BG` by fibrewise one-point compactification, its homotopy fibre
  `G/TOP` and the comparison `G/PL → G/TOP`, applied to the universal bundles of 1.3; 1.4, and
  through it 9.1–9.3.

### From TauCetiRoadmap.GeometricTopology

- §1.1 smooth collars; Layer 1, 2.2, 3.2 and 8.3. §1.4 connected sum; 6.1. §1.6 PL manifolds through
  charts; Conventions. §2.2 Brown's generalized Schoenflies theorem; 3.2, 4.1, 4.2 and 7.4. §2.3 the
  annulus theorem in Tau Ceti's form; 4.1. §3.3 the disc theorem for arbitrary centres; 6.1. §6.4 PL
  discs; 6.4. §11.2 Moise's triangulation and Hauptvermutung for 3-manifolds and their smoothing;
  5.2. §11.3 Whitehead triangulations; 3.1, 3.4, 4.1, 4.4, 5.2 and 6.4. §11.2.1 the Hauptvermutung
  in dimension two; a Check of 5.4.

### From TauCetiRoadmap.GeometricTopologyPartII

- Layer 10 the classification of lens spaces up to diffeomorphism; 7.5. §12.1 plumbing of disc
  bundles in dimension `2n`; 6.5.

### From TauCetiRoadmap.AlgebraicTopology

- §6.4 Poincaré–Lefschetz duality; 1.4 and 7.2. §8.8 classifying spaces; 1.2. §8.8c functorial
  Eilenberg–MacLane models; 5.1. §8.8d Hurewicz modulo a Serre class; 6.3. §8.9 relative
  obstruction theory; 5.2, 5.3 and 6.2. §8.11 (its
  block 8.11a) ANR domination and CW type; 2.1.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.7 represented theories; 8.3. §2.8 the Γ-space infinite loop machine; 5.1. §2.9 classifying
  spaces of topological groups; 1.3. §2.10 homotopy fibres; 1.3. §5.6 Serre's theorem that the
  positive stable stems are torsion; 6.3.

### From TauCetiRoadmap.TopologicalKTheory

- T1.5–T1.6 `BO(n)` and `BO`; Conventions and 1.3. T7.1 the stable orthogonal group `O`,
  `π_(i+1)(BO) ≅ π_i(O)`, and `π_i(O) = ℤ/2, ℤ/2, 0, ℤ, 0, 0, 0, ℤ` for `i ≡ 0, …, 7 (mod 8)`;
  3.4, 6.2 and 6.3.

### From TauCetiRoadmap.StringOrientation

- §2.3 the framed Pontryagin–Thom isomorphism `Ω^fr_n ≅ π_nˢ`; 3.4 and 6.2.

### From TauCetiRoadmap.GeneralAlgebraicKTheory

- §7.4 the K-theoretic pairing and §13.7 its extension to Bass spectra; 7.6. §10.3 Bass's negative
  K-groups, §10.10 the nonconnective Bass spectrum and §10.11 its homotopy groups; 7.6. §10.12a
  Laurent invariance of `K₀`; 4.2 and a Check of 7.6. §10.13 the vanishing of negative K-groups of
  regular rings; 7.6.

### From TauCetiRoadmap.StableHomotopyKTheory

- §7.27 the Atiyah–Hirzebruch spectral sequence; 7.6. §7.36 the stable stems `π₅ˢ = 0` and
  `π₆ˢ = ℤ/2` of the sphere spectrum; 3.4 and 6.2.

### From TauCetiRoadmap.IndexTheory

- §7.2 the signature theorem; 6.3 and 6.5. §7.5 the integrality of the Â-genus of closed spin
  manifolds; 6.5.

### From TauCetiRoadmap.TangentialBordism

- §§3.1–3.4 bordism as a homology theory; 8.3. §4.3 Thom and Wu classes; 1.4. §5.1 the
  normal classifier and collapse; 8.3. §8.4 the low-dimensional bordism groups, with `Ω^SO₄` and
  `Ω^Spin₄` infinite cyclic and detected by the signature; 3.5.

### From TauCetiRoadmap.AlgebraicKTheory

- §4.3 the covering-dimension predicate `HasCoveringDimensionLE` and its value in `WithBot ℕ∞`,
  closed-subspace monotonicity and finite closed sums; 8.4. §4.4 the finite-cover and
  sphere-extension characterizations for compact Hausdorff spaces; 8.4.

## References

- R. C. Kirby and L. C. Siebenmann, *Foundational Essays on Topological Manifolds, Smoothings, and
  Triangulations*, Ann. of Math. Studies 88, Princeton University Press, 1977 (KS); Essay I, §§3–5
  and Appendix B (J. Milnor, *Submerging a punctured torus*), Essay III, Appendices B and C, Essay
  IV, §§9–10, and Essay V, §5, checked against the book; other numbers as quoted in FNOP.
- S. Friedl, M. Nagel, P. Orson and M. Powell, *A survey of the foundations of four-manifold
  theory in the topological category*, arXiv:1910.07372 (FNOP); statement numbers of that version.
- R. C. Kirby, *Stable homeomorphisms and the annulus conjecture*, Ann. of Math. 89 (1969),
  575–582.
- R. D. Edwards and R. C. Kirby, *Deformations of spaces of imbeddings*, Ann. of Math. 93 (1971),
  63–88.
- A. V. Černavskii, *Local contractibility of the group of homeomorphisms of a manifold*, Math. USSR
  Sbornik 8 (1969) (not consulted).
- J. M. Kister, *Microbundles are fibre bundles*, Ann. of Math. 80 (1964), 190–199.
- M. Brown, *Locally flat imbeddings of topological manifolds*, Ann. of Math. 75 (1962), 331–341.
- W. Browder, J. Levine and G. R. Livesay, *Finding a boundary for an open manifold*, Amer. J. Math.
  87 (1965), 1017–1028 (not consulted).
- C. T. C. Wall, *On bundles over a sphere with fibre euclidean space*, Fund. Math. 61 (1967), 57–72
  (the Proposition on p. 67 and Lemma 3).
- C. T. C. Wall, *On simply-connected 4-manifolds*, J. London Math. Soc. 39 (1964), 141–149
  (Lemmas 1 and 2, Theorems 1 and 2 and the quotation of the next item on p. 144).
- C. T. C. Wall, *Diffeomorphisms of 4-manifolds*, J. London Math. Soc. 39 (1964), 131–140 (the
  Corollary to Theorem 2, as quoted in the previous item; not consulted), and *On the orthogonal
  groups of unimodular quadratic forms*, Math. Ann. 147 (1962), 328–338 (not consulted).
- L. C. Siebenmann, *The obstruction to finding a boundary for an open manifold of dimension greater
  than five*, thesis, Princeton University, 1965 (as cited by Wall, 1967, and KS; not consulted).
- J. Stallings, *The piecewise-linear structure of Euclidean space*, Proc. Cambridge Philos. Soc. 58
  (1962), 481–488, and *On infinite processes leading to differentiability in the complement of a
  point*, in *Differential and Combinatorial Topology*, Princeton University Press, 1965, 245–253
  (as cited by Wall, 1967, and KS; not consulted).
- E. Connell, *Approximating stable homeomorphisms by piecewise linear ones*, Ann. of Math. 78
  (1963), 326–338 (Lemma 5, as cited by Kirby; not consulted).
- L. C. Siebenmann, *Topological manifolds*, Proc. Internat. Congress Math. (Nice, 1970), vol. 2,
  133–163 (§3, the infinite iteration, as cited by KS; not consulted).
- M. A. Štan'ko, *Embedding of compacta in euclidean space*, Mat. Sb. 83 (1970), 234–255; Math.
  USSR Sbornik 12 (1970), 234–255 (not consulted; as cited by KS, Essay III, Appendix C).
- R. D. Edwards, *Dimension theory*, in *Geometric Topology*, Lecture Notes in Math. 438 (1975),
  195–211 (not consulted; as cited by KS, Essay III, Appendix C).
- S. Eilenberg and R. L. Wilder, *Uniform local connectedness and contractibility*, Amer. J. Math.
  64 (1942), 613–622 (Theorem 1, as cited by KS; not consulted).
- R. Engelking, *Dimension Theory*, North-Holland, 1978, and W. Hurewicz and H. Wallman, *Dimension
  Theory*, Princeton University Press, 1941 (not consulted; Engelking's Theorems 3.1.8 and 3.2.10
  as cited by AlgebraicKTheory §§4.3–4.4).
- S. P. Novikov, *Topological invariance of rational Pontrjagin classes*, Dokl. Akad. Nauk SSSR 163
  (1965), 298–300 (not consulted).
- F. Quinn, *Ends of maps I*, Ann. of Math. 110 (1979), 275–331 (not consulted).
- J. Milnor, *Microbundles I*, Topology 3 (1964), suppl. 1, 53–80.
- J. Milnor, *On spaces having the homotopy type of a CW-complex*, Trans. Amer. Math. Soc. 90
  (1959), 272–280.
- M. W. Hirsch, *On embedding differentiable manifolds in euclidean space*, Ann. of Math. 73 (1961),
  566–571 (Theorem 4.7, cited by Kirby; not consulted); *On normal microbundles*, Topology 5 (1966),
  229–240.
- M. W. Hirsch and B. Mazur, *Smoothings of piecewise linear manifolds*, Ann. of Math. Studies 80,
  Princeton University Press, 1974.
- A. Marin, *La transversalité topologique*, Ann. of Math. 106 (1977), 269–293.
- R. C. Kirby and L. C. Siebenmann, *Normal bundles for codimension 2 locally flat imbeddings*, in
  *Geometric Topology*, Lecture Notes in Math. 438, Springer, 1975, 310–324.
- R. J. Stern, *On topological and piecewise linear vector fields*, Topology 14 (1975), 257–269
  (Theorem 4.5 as quoted in FNOP; not consulted).
- M. Freedman and F. Quinn, *Topology of 4-manifolds*, Princeton University Press, 1990, §9.12 (the
  excluded cases of transversality).
- M. A. Kervaire and J. W. Milnor, *Groups of homotopy spheres I*, Ann. of Math. 77 (1963),
  504–537.
- M. A. Kervaire, *A manifold which does not admit any differentiable structure*, Comment. Math.
  Helv. 34 (1960), 257–270.
- C. T. C. Wall, *Surgery on compact manifolds*, 2nd ed., Amer. Math. Soc., 1999, §15A.
