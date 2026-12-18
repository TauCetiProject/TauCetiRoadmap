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
  an annulus.
- *Local contractibility* (Černavskii, Edwards–Kirby). An embedding of a neighbourhood of a compact
  set close enough to the inclusion is the end of a small ambient isotopy, in every dimension, so
  the homeomorphism group of a compact manifold is locally contractible.
- *Classification of PL structures* (Kirby–Siebenmann). `TOP/PL` is an Eilenberg–MacLane space
  `K(ℤ/2, 3)`. A topological manifold of dimension at least six, or of dimension five relative to a
  PL structure near its boundary, has a PL structure if and only if `ks(M) = 0`, and the isotopy
  classes of PL structures then form a torsor for `H³(M; ℤ/2)`. So the Hauptvermutung fails: for
  `n ≥ 5` the torus `Tⁿ` carries PL structures that are not PL homeomorphic to the standard one,
  and for `n ≥ 6` there are closed simply connected topological manifolds with no PL structure.
- *Smoothing in low dimensions.* `Γ₅ = Γ₆ = 0` and `Θ₅ = 0`, so every PL manifold of dimension at
  most seven is smoothable, uniquely up to isotopy in dimension at most six.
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
the PL s-cobordism theorem), the microbundle carrier and `BPL`, spherical fibrations and `G/PL`,
the L-groups and the surgery exact sequence for smooth and PL manifolds, and the classification of
PL homotopy tori, the input to Kirby's torus trick. It uses HomotopySpheres for the groups `Θₙ`,
WhiteheadTorsionAndSCobordism for Whitehead torsion and Chapman's theorem, and GeometricTopology
for collars, PL manifolds and Whitehead triangulations. It supplies FourManifolds with the
topological foundations that four-dimensional topology rests on (CW type, the tangent classifier,
the torus trick, the product structure theorem, transversality away from dimension four, `BTOP`
and `G/TOP`), and GeometricTopology with the annulus theorem in dimensions at least five.

Layer 1 builds topological `ℝⁿ`-bundles, `TOP(n)`, the classifying spaces and the tangent
classifier. Layer 2 proves that manifolds have CW type and stable normal microbundles. Layer 3
builds the torus trick and proves local contractibility. Layer 4 proves the stable homeomorphism,
annulus, handle straightening and product structure theorems. Layer 5 computes `TOP/PL` and proves
the classification theorem. Layer 6 is smoothing theory. Layer 7 treats topological handlebodies,
the s-cobordism theorem and the Poincaré conjecture in high dimensions. Layer 8 is transversality,
normal bundles and bordism, and Layer 9 is topological surgery.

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
  topological group `TOP(n)`. `BO = colim BO(n)` is HomotopySpheres §4A's, and `BPL`, `BG`, `G/O`,
  `G/PL` and `PL/O` are SurgeryTheory §§2.1, 3.1 and 3.2's. `BTOP = colim BTOP(n)` along
  `h ↦ h × id_ℝ`. All maps `BO → BPL → BTOP → BG` are actual maps, and `X/Y` means the homotopy
  fibre of `BX → BY` (GeneralizedCohomology §2.10), not a space with prescribed homotopy groups.
  `[X, Y]` is the set of homotopy classes of maps; it is used for `X` of CW type.
- **Stable tangent bundle.** For a topological manifold `M` of dimension `n`, `τ_M : M → BTOP(n)`
  classifies the tangent bundle (§1.5), and `τ_M : M → BTOP` its stabilization. For `M` with
  boundary these are defined on `M` through the open collar `M⁺ = M ∪ (∂M × [0, 1))`, which
  deformation retracts onto `M`.
- **Dimension hypotheses.** Every theorem states its own dimension bound; there is no global bound.
  Whenever a statement involves dimension four in one of the ways listed in §8.1 it is
  FourManifolds', and the statement here excludes it explicitly.
- "Proved here" means that the route is written out in full in this README; it claims no novelty.
  Kirby–Siebenmann's *Foundational Essays* is cited as KS by essay; a theorem number or page is
  given only where it has been checked, through the survey of Friedl, Nagel, Orson and Powell
  (FNOP), which quotes them.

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

*Needs:* SurgeryTheory §2.1; GeometricTopology §1.1.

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
complex `B`, there is an open neighbourhood `F` of the zero section in the total space such that
the projection restricted to `F` is an `ℝⁿ`-bundle with structure group `TOP(n)` whose underlying
microbundle is ξ, and two `ℝⁿ`-bundles with isomorphic underlying microbundles are isomorphic
(Kister, *Microbundles are fibre bundles*, Ann. of Math. 80 (1964), Theorem 2 and Corollary 1;
FNOP, Theorem 6.17, states the case of manifold bases). Prove Kister's lemma underlying it: the
inclusion of the space of germs at `0` of embeddings `(ℝⁿ, 0) → (ℝⁿ, 0)` into the space of
homeomorphisms of `ℝⁿ` fixing `0` is a homotopy equivalence, through Kister's radial shrinking.

*Needs:* §1.1; Tau Ceti `TauCeti.instTopologicalSpaceHomeomorph`,
`TauCeti.instIsTopologicalGroupHomeomorph`; AlgebraicTopology §8.8.

**Checks.**

- `TOP(0)` is trivial, and `TOP(1)` has two path components, detected by orientation;
  `O(1) → TOP(1)` is a homotopy equivalence (Alexander's trick on the two half-lines).
- For the tangent microbundle of `ℝⁿ`, the open set `F` of Kister's theorem can be taken to be all
  of `ℝⁿ × ℝⁿ`, with the bundle chart `(x, y) ↦ (x, y − x)`.

### 1.3 BTOP(n), BTOP and the comparison maps

Define `BTOP(n)` and `BTOP` (Conventions) and prove that `[B, BTOP(n)]` is in bijection with
isomorphism classes of `ℝⁿ`-bundles, and through §1.2 of microbundles, over a paracompact space `B`
of CW type (GeneralizedCohomology §2.9). Construct the maps `BO(n) → BPL(n) → BTOP(n)`: the first is
SurgeryTheory §2.1's; the second forgets the PL structure of a PL `ℝⁿ`-bundle (Kuiper–Lashof,
SurgeryTheory §2.1, followed by Kister, §1.2), compatibly with stabilization and Whitney sum. Prove
that Whitney sum makes `BTOP` a homotopy commutative and associative H-space and that `BPL → BTOP`
is an H-map. Define `TOP/O`, `TOP/PL` as the homotopy fibres of `BO → BTOP` and `BPL → BTOP`, with
the fibre sequence `PL/O → TOP/O → TOP/PL`, and `TOP(n)/O(n)` for each `n`. Prove that
`π₁(BTOP(n)) = ℤ/2` for `n ≥ 1`, the map to `K(ℤ/2, 1)` being the first Stiefel–Whitney class
(FNOP, Proposition 7.6).

*Needs:* §1.2; SurgeryTheory §2.1; HomotopySpheres §4A; GeneralizedCohomology §§2.9 and 2.10.

**Checks.**

- `BTOP(0)` is a point and `BTOP(1) ≃ BO(1) = ℝP^∞`.
- An orientation-reversing element of `TOP(n)` is not in the identity component, so `BTOP(n)` is
  not simply connected; a definition using only orientation-preserving homeomorphisms would give
  `BSTOP(n)`.

### 1.4 Spherical fibrations, BTOP → BG and G/TOP

Deleting the zero section of an `ℝⁿ`-bundle gives an `S^(n−1)`-fibration, since `ℝⁿ − 0 ≃ S^(n−1)`;
construct from this the map `BTOP(n) → BG_n` of SurgeryTheory §3.1, compatibly with stabilization,
so that `BO → BPL → BTOP → BG` commutes up to homotopy. Define `G/TOP` as the homotopy fibre of
`BTOP → BG`, with the fibre sequences `TOP/PL → G/PL → G/TOP` and `TOP/O → G/O → G/TOP`. Define Thom
spaces and the mod 2 Thom class of `ℝⁿ`-bundles through their spherical fibrations, and the
Stiefel–Whitney classes of topological bundles as those of SurgeryTheory §3.1. Prove that `w₁`
detects orientability and that the Stiefel–Whitney classes of the tangent bundle of a closed
topological manifold satisfy Wu's formula `w = Sq(v)`, with `v` the Wu class defined through the
Poincaré duality of AlgebraicTopology §6.4 (TangentialBordism §4.3 for the formula on Thom spaces).
Define a topological reduction of a stable spherical fibration and give `[K, G/TOP]` its group
structure by SurgeryTheory §3.2's argument for `[K, G/CAT]`, with `TOP` bundles in place of CAT
bundles.

*Needs:* §1.3; SurgeryTheory §§3.1 and 3.2; TangentialBordism §4.3; AlgebraicTopology §6.4.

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

Layer 1 uses SurgeryTheory §§2.1, 3.1 and 3.2, HomotopySpheres §4A, GeneralizedCohomology §§2.9 and
2.10, TangentialBordism §4.3, AlgebraicTopology §§6.4 and 8.8, GeometricTopology §1.1 and Tau Ceti.

## Layer 2: homotopy type and normal microbundles

### 2.1 CW type

Prove that every topological manifold `M`, with or without boundary, has the homotopy type of a
countable CW complex: `M` is a separable metric ANR by Hanner's local-to-global theorem
(DiffeomorphismGroupsOfThreeManifolds §1.1, which covers open subsets of convex sets and so the
half-space model), hence is dominated by a countable locally finite simplicial complex, the nerve of
a countable locally finite open cover, and a space dominated by a CW complex has CW type
(AlgebraicTopology §8.11, block 8.11a); countability follows from the countable nerve (Milnor, *On
spaces having the homotopy type of a CW-complex*, Trans. Amer. Math. Soc. 90 (1959), Theorem 1 and
Corollary 1). State it in Tau Ceti's vocabulary as `TauCeti.CWType M`, in all dimensions including
four.

*Needs:* DiffeomorphismGroupsOfThreeManifolds §1.1; AlgebraicTopology §8.11; Tau Ceti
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

*Needs:* §§1.1–1.5; SurgeryTheory §2.2; GeometricTopology §1.1; Tau Ceti
`TauCeti.IsLocallyFlat`.

**Checks.**

- For `M = Sⁿ ⊆ ℝⁿ⁺¹` the normal microbundle is the trivial line bundle, and `ν_M` is trivial.
- The Alexander horned sphere in `ℝ³` has no normal microbundle, its complement not being simply
  connected on one side; local flatness is needed in the definition.

### Dependencies

Layer 2 uses Layer 1, DiffeomorphismGroupsOfThreeManifolds §1.1, AlgebraicTopology §8.11,
SurgeryTheory §2.2 and GeometricTopology §1.1.

## Layer 3: immersions, the torus trick and local contractibility

### 3.1 The immersion of the punctured torus

Let `Tⁿ = ℝⁿ/ℤⁿ` and `T₀ = Tⁿ − {0}`. Prove that there is a smooth immersion `α : T₀ → ℝⁿ`: `T₀` is
an open parallelizable `n`-manifold, the parallelization of `Tⁿ` restricting to it, and an open
parallelizable manifold immerses in `ℝⁿ` in codimension zero (Hirsch, *Immersions of manifolds*,
Trans. Amer. Math. Soc. 93 (1959), the codimension-zero theorem for open manifolds; Eliashberg and
Mishachev, *Introduction to the h-principle*, through holonomic approximation near a codimension-one
skeleton). Route: `T₀` deformation retracts into a neighbourhood `V` of the `(n − 1)`-skeleton of
the cubical cell structure; holonomic approximation of the formal solution given by the
parallelization over the skeleton, followed by compression of `T₀` into `V` by an isotopy, gives the
immersion. Kirby uses this immersion and notes that one can be written down by induction on `n`
(Kirby, *Stable homeomorphisms and the annulus conjecture*, Ann. of Math. 89 (1969)).

*Needs:* GeometricTopology §§1.1 and 3.3.

**Checks.**

- For `n = 1`, `T₀` is an open interval and `α` an embedding; for `n = 2`, `α` cannot be injective,
  `T₀` not embedding in `ℝ²` (it contains two circles meeting transversally in one point, whose
  intersection number in `ℝ²` would be zero).
- For `n ≥ 1` the compact torus does not immerse in `ℝⁿ`: the image of an immersion of a closed
  `n`-manifold in `ℝⁿ` would be open and compact, hence all of `ℝⁿ`.

### 3.2 Bounded homeomorphisms and the bounded-lift comparison

Call a homeomorphism `g` of `ℝⁿ` bounded when `sup |g(x) − x| < ∞`. Prove the bounded-lift
comparison: for a compact `K ⊆ T₀` with `α` injective on a neighbourhood of `K` and `ε > 0` small,
every embedding `h : U → ℝⁿ` of a neighbourhood `U` of `α(K)` with `|h(x) − x| < ε` pulls back
through `α` to an embedding `ĥ` of a neighbourhood of `K` in `T₀`, which, after Alexander's isotopy
near the puncture when `h` is the identity near the boundary of `U`, extends to a homeomorphism of
`Tⁿ` homotopic to the identity, whose lift to `ℝⁿ` commuting with the deck group `ℤⁿ` is bounded
(Kirby, 1969; Edwards and Kirby, *Deformations of spaces of imbeddings*, Ann. of Math. 93 (1971)).
Prove that a bounded homeomorphism of `ℝⁿ` is isotopic to the identity by the isotopy
`g_t(x) = t g(x/t)`, `g₀ = id`, which is continuous at `t = 0` because `g` is bounded, and that the
isotopy is fixed outside the image of any set on which `g` is the identity at the scales used.

*Needs:* §3.1; GeometricTopology §1.1.

**Checks.**

- A translation of `ℝⁿ` is bounded and the conjugated isotopy is `x ↦ x + t v`.
- The homeomorphism `x ↦ 2x` of `ℝ` is not bounded, and `t g(x/t) = 2x` for every `t`, so the
  conjugation does not tend to the identity.

### 3.3 Local contractibility of homeomorphism groups

Prove the Černavskii and Edwards–Kirby theorem: let `M` be a topological manifold, `C ⊆ M` compact
and `U` a neighbourhood of `C`. For every neighbourhood `V` of the inclusion `U → M` in the space of
embeddings there is a smaller neighbourhood `W` and a map assigning to each embedding `h ∈ W` an
ambient isotopy `H(h)` of `M`, continuous in `h`, from the identity to a homeomorphism agreeing with
`h` near `C`, supported in a compact neighbourhood of `C` and with each stage in `V`, and with
`H(inclusion)` constant. In particular the homeomorphism group of a compact manifold (Tau Ceti's
compact-open topology) is locally contractible (Edwards and Kirby, 1971, the main theorem and its
corollary; Černavskii, *Local contractibility of the group of homeomorphisms of a manifold*, Math.
USSR Sbornik 8 (1969)). Route: in a chart, handle by handle over a finite cover of `C` by balls,
pull the embedding back through `α` (§3.2), unwrap to a bounded homeomorphism of `ℝⁿ` and apply the
Alexander isotopy of §3.2, all choices depending continuously on `h`. All dimensions; there is no
PL or surgery input.

*Needs:* §§3.1 and 3.2; Tau Ceti `TauCeti.instTopologicalSpaceHomeomorph`,
`TauCeti.AmbientIsotopy`.

**Checks.**

- For `M = ℝ` and `C = [0, 1]` an increasing embedding close to the inclusion is the end of the
  straight-line isotopy `(1 − t) x + t h(x)`, which is fixed far from `C` after a cut-off.
- A homeomorphism of `S¹` close to the identity is isotopic to it through homeomorphisms close to
  the identity; a rotation by `π` is not close, and the theorem says nothing about it.

### 3.4 Topological immersion theory for open manifolds

Prove the Lees–Gauld theorem in codimension zero: for an open topological manifold `M` of dimension
`n` and a topological manifold `N` of dimension `n`, the map from topological immersions
`M → N` (local homeomorphisms, with the compact-open topology) to microbundle monomorphisms
`τ_M → τ_N` given by the differential (the map of tangent microbundles near the diagonal) is a weak
homotopy equivalence (Lees, *Immersions and surgeries of topological manifolds*, Bull. Amer. Math.
Soc. 75 (1969); Gauld, *Mersions of topological manifolds*, Trans. Amer. Math. Soc. 149 (1970)).
Route: Gromov's sheaf-theoretic h-principle for open manifolds, whose local input is §3.3's local
contractibility.

*Needs:* §§1.5 and 3.3.

**Checks.**

- For `M = N = ℝⁿ` the space of tangent monomorphisms is homotopy equivalent to `TOP(n)`, and every
  homeomorphism of `ℝⁿ` is an immersion.
- The theorem fails for closed `M`: `Tⁿ` is parallelizable but does not immerse in `ℝⁿ` (§3.1).

### Dependencies

Layer 3 uses Layers 1–2 and GeometricTopology §§1.1 and 3.3.

## Layer 4: stable homeomorphisms, handle straightening and the product structure theorem

### 4.1 The stable homeomorphism and annulus theorems

Call a homeomorphism of `ℝⁿ` *stable* when it is a finite composite of homeomorphisms each of which
is the identity on a nonempty open set (FNOP, Definition 4.2). Prove that bounded homeomorphisms are
stable, that a homeomorphism agreeing with a stable one on a nonempty open set is stable
(Brown–Gluck), and Kirby's stable homeomorphism theorem: for `n ≥ 5` every orientation-preserving
homeomorphism of `ℝⁿ` is stable (Kirby, 1969, Theorem 1 for `n ≥ 6`, and its addenda for `n = 5`, as
GeometricTopology §2.3 records them; FNOP, Theorem 4.3). Route, for `n ≥ 6`: given `h`, pull back
the PL structure of `ℝⁿ` along `h ∘ α` to a PL structure on `T₀`; its end, homeomorphic to
`S^(n−1) × [0, ∞)`, is tame and simply connected at infinity, so it has a PL collar by Browder,
Levine and Livesay (*Finding a boundary for an open manifold*, Amer. J. Math. 87 (1965)), whose
proof is handle cancellation near the end with the PL h-cobordism theorem (SurgeryTheory §1.4); so
`T₀` compactifies to a PL homotopy torus `M` with a homotopy equivalence to `Tⁿ` that is a
homeomorphism; by SurgeryTheory §13.3 its `2ⁿ`-fold cover is PL homeomorphic to `Tⁿ` through a map
homotopic to the lift of the homotopy equivalence; unwrapping gives a homeomorphism of `ℝⁿ` that
agrees with `h` on an open set and is a bounded homeomorphism composed with a linear one, hence
stable. For `n = 5` the end of `T₀` is collared by Wall's theorem on ends in dimension five, as in
Kirby's addendum. Deduce, by Brown–Gluck's argument (FNOP, Lemma 4.8 and Theorem 4.10), the annulus
theorem: for `n ≥ 5` two orientation-preserving locally flat embeddings `f, g : Dⁿ → ℝⁿ` with
`f(Dⁿ) ⊆ int g(Dⁿ)` bound an annulus `g(Dⁿ) − int f(Dⁿ) ≅ S^(n−1) × [0, 1]` (FNOP, Theorem 4.1). In
Tau Ceti's form this is `TauCeti.AnnulusConjecture n` for every `n ≥ 4`, the case `n + 1 ≥ 5` of
GeometricTopology §2.3.

*Needs:* §3.2; SurgeryTheory §§1.4 and 13.3; GeometricTopology §2.3; Tau Ceti
`TauCeti.AnnulusConjecture`, `TauCeti.CoboundAnnulus`, `TauCeti.IsLocallyFlat`.

**Checks.**

- A reflection of `ℝⁿ` is not stable: a composite of homeomorphisms each fixing an open set is
  orientation-preserving. So the orientation hypothesis is needed.
- For `n = 1` an increasing homeomorphism of `ℝ` need fix no open set, but it is the composite of
  two homeomorphisms each fixing a half-line; the theorem holds in every dimension (Quinn for
  `n = 4`), and only `n ≥ 5` is proved here.

### 4.2 Handle straightening

Prove the handle straightening theorem (KS, Essay I, the torus trick in its relative form; Essay
II): let `Σ` be a PL structure on the handle `Bᵏ × ℝⁿ` of index `k`, `k + n ≥ 6`, that is the
standard structure near `∂Bᵏ × ℝⁿ`. If `k ≠ 3` there is an isotopy of `Σ` rel `∂Bᵏ × ℝⁿ` to a
structure that is standard near `Bᵏ × 0`; if `k = 3` the obstruction is an element of `ℤ/2`. Route:
the torus trick in the cocore direction. Immerse `Bᵏ × (Tⁿ − pt)` in `Bᵏ × ℝⁿ` by the identity times
§3.1's `α`, pull `Σ` back, and compactify to a PL structure on `Dᵏ × Tⁿ` that is standard near the
boundary, an element of `S_PL(Tⁿ × Dᵏ, ∂) ≅ H^(3−k)(Tⁿ; ℤ/2)` (SurgeryTheory §13.2). The element is
fixed by the coverings `p_m` of `Tⁿ`, which act by `m^(3−k)` (SurgeryTheory §13.3), so for `k < 3`
it vanishes after passing to the `2ⁿ`-fold cover, for `k > 3` the group is zero, and the bounded
lift of §3.2 then straightens the handle. Deduce the relative form, rel a closed set near which `Σ`
is already standard, and the dimension five case for `k ≠ 3` when `Σ` is standard near
`∂(Bᵏ × ℝⁿ)`.

*Needs:* §§3.2 and 4.1; SurgeryTheory §§13.2 and 13.3.

**Checks.**

- For `k = 0` the handle is `ℝⁿ` itself and the theorem says that a PL structure on `ℝⁿ`, `n ≥ 6`,
  is standard near the origin up to isotopy.
- For `k = 3` the obstruction group is `H⁰(Tⁿ; ℤ/2) = ℤ/2`, and the coverings act on it by
  `m⁰ = 1`, so passing to finite covers cannot kill it; the argument for `k ≠ 3` does not apply.

### 4.3 The product structure theorem

Prove the product structure theorem for PL structures (KS, Essay I, Theorem 5.1, p. 31; FNOP,
Theorem 4.16): let `M` be a topological manifold of dimension `m ≥ 5`, `s ≥ 1`, and `Σ` a PL
structure on `M × ℝˢ`. Let `U ⊆ M` be open with a PL structure `ρ` such that `ρ × ℝˢ = Σ` on
`U × ℝˢ`; if `m = 5` suppose `∂M ⊆ U`. Then there is a PL structure `σ` on `M` extending `ρ` near
any closed subset of `U` and a concordance from `Σ` to `σ × ℝˢ` that is a product near `U × ℝˢ`.
Prove the local product structure theorem (KS, Essay I, Theorem 5.2, p. 36; FNOP, Theorem 4.18) in
the form FNOP states, with the hypothesis `∂M ⊆ C` when `m = 5`. Route: induction over a cover of
`M` by handles `Bᵏ × ℝ^(m−k)`; at each step the structure on `Bᵏ × ℝ^(m−k) × ℝˢ`, a product near
`∂Bᵏ`, is carried by the torus trick of §4.2 in the cocore direction `ℝ^(m−k) × ℝˢ` to a class in
`H^(3−k)(T^(m−k+s); ℤ/2)` fixed by the coverings; it vanishes for `k ≠ 3`, and for `k = 3` it lies
in `H⁰`, which is the image of `H⁰(T^(m−3); ℤ/2)` under the projection, so the structure is
concordant rel `∂Bᵏ` to a product with `ℝˢ` (KS, Essay I, §5).

*Needs:* §4.2.

**Checks.**

- For `M = ℝᵐ`, `m ≥ 5`, every PL structure on `ℝᵐ × ℝ` is concordant to a product structure
  `σ × ℝ`.
- With `s = 0` the theorem is empty: it does not assert that `M` has a structure.

### 4.4 Concordance implies isotopy, Cairns–Hirsch and smooth product structures

Prove that concordant CAT structures on a topological manifold `M` of dimension `m` are isotopic
when `m ≥ 6`, or `m = 5` and the structures agree near `∂M`, by an isotopy rel any closed set near
which the concordance is a product (KS, Essay I, Theorem 4.1, p. 25). Prove the Cairns–Hirsch
theorem: if `M` has a PL structure `π` and `M × ℝˢ` has a smooth structure Whitehead compatible
with `π × ℝˢ`, then `M` has a smooth structure Whitehead compatible with `π` (KS, Essay I,
Theorem 5.3, p. 37), in every dimension. Deduce the product structure theorem and the local product
structure theorem of §4.3 for smooth structures (FNOP, Theorems 4.16 and 4.18, and Remark 4.17):
apply §4.3 to the PL structure of the Whitehead triangulation of `Σ`, then Cairns–Hirsch to the
resulting PL structure on `M`.

*Needs:* §4.3; SurgeryTheory §3.3; GeometricTopology §11.3.

**Checks.**

- On `ℝᵐ`, `m ≥ 6`, the structures `Σ` and `h*Σ` for a homeomorphism `h` isotopic to the identity
  are concordant through the trace of the isotopy, and isotopic, as the theorem says.
- Concordance implies isotopy is a statement about structures on one space, not about
  homeomorphism types: two non-isotopic structures may still be CAT isomorphic.

### Dependencies

Layer 4 uses Layer 3, SurgeryTheory §§1.4, 3.3, 13.2 and 13.3, GeometricTopology §§2.3 and 11.3, and
Tau Ceti.

## Layer 5: the classification of PL structures

### 5.1 TOP/PL is K(ℤ/2, 3)

Prove that `TOP/PL` is an Eilenberg–MacLane space `K(ℤ/2, 3)` (KS, Essay IV, §10, p. 194,
and §10.12, p. 200, as quoted in FNOP, §9.2 and Proposition 7.5). Route: identify
`π_k(TOP(m)/PL(m))`, `m ≥ 6`, with the set of isotopy classes of PL structures on `Bᵏ × ℝ^(m−k)`
standard near `∂Bᵏ × ℝ^(m−k)`; by §4.2 it is 0 for `k ≠ 3`, and for `k = 3` the torus trick maps it
injectively to `H⁰(T^(m−3); ℤ/2) = ℤ/2`; the map is onto, the nonzero element of
`S_PL(T^(m−3) × D³, ∂)` (SurgeryTheory §13.2) unwrapping along the universal cover of `T^(m−3)` to a
structure on `D³ × ℝ^(m−3)`, standard near `∂D³ × ℝ^(m−3)`, whose torus-trick image it is (KS, Essay
V). Prove that stabilization `TOP(m)/PL(m) → TOP/PL` is an equivalence for `m ≥ 6`. Prove that
`TOP/PL` is an infinite loop space and `BPL → BTOP` an infinite loop map, by
GeneralizedCohomology §2.8's Γ-space machine applied to Whitney sum as SurgeryTheory §3.2 does for
`BPL → BG`, so that there is a delooping `B(TOP/PL) ≃ K(ℤ/2, 4)` and a fibre sequence
`BPL → BTOP → K(ℤ/2, 4)`.

*Needs:* §4.2; SurgeryTheory §§3.2 and 13.2; GeneralizedCohomology §2.8; AlgebraicTopology §8.8c.

**Checks.**

- `π_i(BPL) → π_i(BTOP)` is an isomorphism for `i ≠ 4`, and for `i = 4` its cokernel is `ℤ/2`.
- The composite `BPL → BTOP → K(ℤ/2, 4)` is null-homotopic, and `BTOP → K(ℤ/2, 4)` is onto on
  `π₄`, since `π₃(BPL) = π₂(PL) = 0`.

### 5.2 The Kirby–Siebenmann class

Define the universal class `ks ∈ H⁴(BTOP; ℤ/2)` as the pullback of the fundamental class along
`BTOP → K(ℤ/2, 4)` (§5.1), and for a topological manifold `M` with a PL structure near a closed set
`C`, `ks(M, C) ∈ H⁴(M, C; ℤ/2)` as the obstruction to a lift of `τ_M` to `BPL` extending the given
one near `C`; `ks(M) = ks(M, ∅) = τ_M*(ks)`. Prove: `ks` is primitive, `ks(ξ ⊕ η) = ks(ξ) + ks(η)`;
it vanishes on bundles that come from `BPL`; `ks(ν_M) = ks(τ_M)`; it is natural for open embeddings
and for restriction to boundaries; `ks(M × N) = ks(M) × 1 + 1 × ks(N)`; and it is a topological
invariant. For compact `M` of dimension four with `H⁴(M, ∂M; ℤ/2) = ℤ/2` (connected) it is a number
`ks(M) ∈ ℤ/2`, the form FourManifolds uses (FNOP, §9.2); its properties specific to dimension four
are FourManifolds'.

*Needs:* §§1.5 and 5.1; AlgebraicTopology §8.9.

**Checks.**

- `ks(Sⁿ) = 0` for every `n`, since `H⁴(Sⁿ; ℤ/2) = 0` for `n ≠ 4` and `S⁴` is smooth.
- `ks` of a PL manifold is zero, and `ks(M, C)` depends only on the germ of the structure near `C`.

### 5.3 The classification theorem

Prove the Kirby–Siebenmann classification (KS, Essays IV and V; FNOP, §9.2): let `M` be a
topological manifold of dimension `m`, `C ⊆ M` closed and Σ a PL structure near `C`, with `m ≥ 6`,
or `m = 5` and `∂M ⊆ C`. Then there is a PL structure on `M` agreeing with Σ near `C` if and only if
`ks(M, C) = 0`, and when there is one, isotopy classes rel `C` of such structures correspond
bijectively, and naturally for open embeddings, to vertical homotopy classes of lifts of `τ_M` to
`BPL` rel `C`, a torsor for `H³(M, C; ℤ/2)`. Route: for open `M`, structures up to concordance
correspond to lifts, by topological immersion theory (§3.4) and the pullback of PL structures along
immersions into a PL manifold, after Lashof (*The immersion approach to triangulation*, in *Topology
of Manifolds*, Markham, 1970); for general `M`, apply this to `M × ℝ` and descend by the product
structure theorem (§4.3); concordance implies isotopy (§4.4).

*Needs:* §§3.4, 4.3, 4.4, 5.1 and 5.2; AlgebraicTopology §8.9.

**Checks.**

- A closed topological manifold of dimension `m ≥ 5` with `H⁴(M; ℤ/2) = 0` and `H³(M; ℤ/2) = 0`,
  for example a homotopy sphere, has exactly one PL structure up to isotopy.
- The dimension five hypothesis is needed only relative to the boundary: a closed 5-manifold is
  covered, and for `M = N⁴ × [0, 1]` with no structure given on the boundary the theorem says
  nothing.

### 5.4 Fake tori and the failure of the Hauptvermutung

Prove that for `n ≥ 5` the isotopy classes of PL structures on `Tⁿ` correspond to `H³(Tⁿ; ℤ/2)`
(§5.3, `ks(Tⁿ) = 0`), and that for a nonzero class the PL manifold `Tⁿ_Σ` is homeomorphic to `Tⁿ`
(it is `Tⁿ` with another structure) but not PL homeomorphic to it. Route, proved here. The
classification is natural for the coverings `p_k : Tⁿ → Tⁿ`, `x ↦ kx`, which are PL for the
standard structure and act on `H³(Tⁿ; ℤ/2)` by `k³`, the identity for odd `k`. Let
`φ : Tⁿ_Σ → Tⁿ` be a PL homeomorphism; composing with a linear automorphism of `Tⁿ`, which is PL, we
may take `φ` homotopic to the identity, so its lift to `ℝⁿ` is bounded. Then the lift `φ_k` of `φ`
along `p_k` satisfies `|φ_k − id| ≤ C/k`, so for large odd `k` it is isotopic to the identity
(§3.3), and `p_k*Σ = φ_k*(std)` is isotopic to the standard structure; as `p_k*` is the identity on
`H³`, Σ is isotopic to the standard structure. So the Hauptvermutung fails for closed PL manifolds
of every dimension `n ≥ 5`. The same argument applied to a PL homeomorphism `Tⁿ_Σ → Tⁿ_Σ'`
homotopic to the identity shows that `Σ ↦ [Tⁿ_Σ, id]` maps the isotopy classes injectively to
`S_PL(Tⁿ) ≅ H³(Tⁿ; ℤ/2)` (SurgeryTheory §13.2), hence bijectively, both sets being finite of the
same size; so every closed PL manifold homotopy equivalent to `Tⁿ`, `n ≥ 5`, is homeomorphic to
`Tⁿ`, by a homeomorphism homotopic to the given equivalence. Prove that the `2ⁿ`-fold cover of
`Tⁿ_Σ` along the doubling map is PL homeomorphic to `Tⁿ` (SurgeryTheory §13.3).

*Needs:* §§3.3 and 5.3; SurgeryTheory §§13.1–13.3.

**Checks.**

- `H³(T⁵; ℤ/2)` has `2^10` elements, so `T⁵` carries `2^10` PL structures up to isotopy.
- For `n ≤ 2`, `H³(Tⁿ; ℤ/2) = 0`, consistent with Radó's theorem and the Hauptvermutung in dimension
  two (GeometricTopology §11.2.1); dimensions three and four are outside the theorem.

### Dependencies

Layer 5 uses Layers 1–4, SurgeryTheory §§3.2 and 13.1–13.3, GeneralizedCohomology §2.8 and
AlgebraicTopology §§8.8c and 8.9.

## Layer 6: smoothing theory

### 6.1 Twisted spheres

For a diffeomorphism `f` of `S^(n−1)` let `Σ_f = Dⁿ ∪_f Dⁿ`. Prove that `f ↦ Σ_f` defines a
homomorphism `Γ_n → Θ_n` from SurgeryTheory §3.3's group (composition) to HomotopySpheres §2.4's
group (connected sum), for every `n ≥ 1`; that it is injective, because a diffeomorphism `Σ_f → Sⁿ`
can be isotoped to carry one disc to a standard disc (the disc theorem, GeometricTopology §§1.2 and
3.3), after which `f` extends over `Dⁿ`; and that it is surjective for `n ≥ 6`, because a homotopy
sphere of dimension at least six minus an open disc is diffeomorphic to `Dⁿ` by the smooth
h-cobordism theorem (WhiteheadTorsionAndSCobordism §5.4). So `Γ_n ≅ Θ_n` for `n ≥ 6`. Compare with
PseudoIsotopy §3.4's identification `π₀ Diff⁺(S^(n−1)) ≅ Γ_n`.

*Needs:* SurgeryTheory §3.3; HomotopySpheres §2.4; GeometricTopology §§1.2 and 3.3;
WhiteheadTorsionAndSCobordism §5.4; PseudoIsotopy §3.4.

**Checks.**

- For `n ≤ 2`, `Γ_n = Θ_n = 0` (HomotopySpheres §2.2), and `Γ₃ = 0` by Smale
  (SurgeryTheory §3.3).
- `Γ₇ ≅ Θ₇ ≅ ℤ/28` (HomotopySpheres §9A.2): every exotic 7-sphere is a twisted sphere.

### 6.2 Θ₅, Γ₅, Γ₆ and smoothing PL manifolds of dimension at most seven

Prove `Θ₅ = 0`. Route: by HomotopySpheres §8.3 with `π₄(SO) = 0`, `Θ₅/bP₆` embeds in
`coker J₅`, which is zero since `π₅ˢ = 0` (HomotopySpheres §9.2); `bP₆` is the image of
`b : P₆ → Θ₅` (HomotopySpheres §6C.3), and `b = 0` by exactness at `P₆` (HomotopySpheres §6C.2 with
`n = 6`), since `A₆ → P₆` is onto, `A₆ ≅ coker J₆` mapping isomorphically to `P₆ ≅ ℤ/2` by the
Kervaire invariant (HomotopySpheres §§8.3, 8.4 and 9.7). Deduce `Γ₅ = 0` from §6.1 (injectivity) and
`Γ₆ ≅ Θ₆ = 0` (HomotopySpheres §9.7). Hence `PL/O` is 6-connected and `BO → BPL` is 7-connected
(SurgeryTheory §3.3 for `i ≤ 4`), and by obstruction theory (AlgebraicTopology §8.9) every PL
manifold of dimension at most seven has a smoothing, and any two smoothings of a PL manifold of
dimension at most six are concordant, hence isotopic (Hirsch–Mazur, *Smoothings of piecewise linear
manifolds*, Ann. of Math. Studies 80 (1974), Part II, Theorem 4.2, as quoted in FNOP, Theorem 3.6;
FNOP, §3). Prove the relative forms rel a closed set near which a smoothing is given. Deduce that a
PL homotopy 5-sphere is PL homeomorphic to `S⁵`: smooth it, apply `Θ₅ = 0`, and use the uniqueness
of Whitehead triangulations (GeometricTopology §11.3).

*Needs:* §6.1; HomotopySpheres §§6C.2, 6C.3, 8.3, 8.4, 9.2 and 9.7; SurgeryTheory §3.3;
AlgebraicTopology §8.9; GeometricTopology §11.3.

**Checks.**

- The first obstruction group not shown to vanish is `H⁸(M; Γ₇)` with `Γ₇ ≅ ℤ/28`, which is nonzero
  for closed 8-manifolds.
- `Θ₅ = 0` and `Θ₇ ≠ 0`: the argument uses `π₅ˢ = 0` and the Kervaire invariant in dimension six,
  and fails in dimension seven, where `bP₈ ≅ ℤ/28`.

### 6.3 TOP/O and smoothing topological manifolds

Prove that `TOP/O → TOP/PL` induces isomorphisms on `π_i` for `i ≤ 6` and is onto on `π₇`, from the
fibre sequence `PL/O → TOP/O → TOP/PL` (§1.3) and §6.2. Since `TOP/PL` has only `π₃`, the same
sequence gives `π₃(TOP/O) = ℤ/2` and `π_i(TOP/O) ≅ π_i(PL/O) = Γ_i` for every `i ≠ 3`. Prove the
smoothing classification: §5.3 holds with `BO`, `TOP/O` and smooth structures in place of `BPL`,
`TOP/PL` and PL structures (KS, Essay IV; the Cairns–Hirsch theorem of §4.4 gives the descent from
`M × ℝ`), so a topological manifold of dimension `m ≥ 6`, or `m = 5` relative to a smooth structure
near `∂M`, is smoothable if and only if `τ_M` lifts to `BO`; when moreover `m ≤ 7` this happens if
and only if `ks(M) = 0`.

*Needs:* §§4.4, 5.3 and 6.2.

**Checks.**

- `π₃(TOP/O) = ℤ/2` and `π₃(PL/O) = 0`, so a smooth structure and a PL structure on the same
  topological manifold of dimension at least five are obstructed by the same class `ks`, in
  dimensions at most seven.
- `π₇(TOP/O) ≅ Γ₇ ≅ ℤ/28` while `π₇(TOP/PL) = 0`, so in dimension eight the obstruction to a
  smoothing of a manifold with `ks(M) = 0` lies in `H⁸(M; ℤ/28)` and need not vanish.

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

Prove that for `k ≥ 2` with `k ≢ 1 (mod 4)` the space `M = P⁴ᵏ ∪ cone(∂P⁴ᵏ)`, where `P⁴ᵏ` is
HomotopySpheres §6B's `E₈` plumbing (an instance of GeometricTopologyPartII §12.1), is a closed PL
manifold of dimension `4k` with no smoothing. Route. `∂P⁴ᵏ` is a smooth homotopy sphere of dimension
`4k − 1 ≥ 7`, hence PL homeomorphic to `S^(4k−1)` (SurgeryTheory §1.5), so the cone is a PL disc
and `M` is a closed PL manifold with intersection form `−E₈` and signature `−8`. Suppose `σ` is a
smoothing of `M`. Its stable tangent bundle restricted to `P⁴ᵏ ≃ ⋁₈ S²ᵏ` maps to the stable PL
tangent bundle of `P⁴ᵏ`, which is trivial since `P⁴ᵏ` is stably parallelizable as a smooth
manifold; so on each core sphere it lies in the image of `π_(2k)(PL/O) = Γ_(2k)` in `π_(2k)(BO)`,
a finite subgroup of `π_(2k)(BO) = π_(2k−1)(O)`, which is `ℤ` for `k` even and `0` for
`k ≡ 3 (mod 4)` (HomotopySpheres §4A). So `(M, σ)` is a closed smooth `4k`-manifold whose stable
tangent bundle is trivial on the complement of a disc and whose signature is `−8`, which the
signature divisibility of HomotopySpheres §9A.4 excludes for `k > 1`: that section proves that the
signature of such a manifold is a multiple of an integer of 2-adic valuation at least four for
`k ≥ 3`, and the integrality contradiction `7p₂ = −360` for `k = 2`. For `k ≡ 1 (mod 4)` the group
`π_(2k)(BO) = ℤ/2` can carry the image of `Γ_(2k)`, and this argument does not apply.

*Needs:* §6.2; HomotopySpheres §§4A, 6B and 9A.4; SurgeryTheory §§1.5 and 3.3;
GeometricTopologyPartII §12.1.

**Checks.**

- For `k = 2` the example is an 8-dimensional PL manifold, and the obstruction lies in
  `H⁸(M; Γ₇) = ℤ/28`, consistent with §6.2.
- Kervaire's 10-manifold (Kervaire, *A manifold which does not admit any differentiable
  structure*, Comment. Math. Helv. 34 (1960)) is a closed PL manifold with no smooth structure, the
  obstruction lying in `H¹⁰(M; Γ₉)`; it is the case `k ≡ 1 (mod 4)` in dimension `4k + 2`, outside
  this section's construction.

### Dependencies

Layer 6 uses Layers 1–5, SurgeryTheory §§1.5 and 3.3, HomotopySpheres §§2.4, 4A, 6B, 6C.2, 6C.3,
8.3, 8.4, 9.2, 9.7 and 9A.4, GeometricTopologyPartII §12.1, WhiteheadTorsionAndSCobordism §5.4,
PseudoIsotopy §3.4, AlgebraicTopology §8.9 and GeometricTopology §§1.2,
3.3, 6.4 and 11.3.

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

*Needs:* §4.3; SurgeryTheory §1.3.

**Checks.**

- The theorem does not give a PL structure: handles are attached by topological embeddings, and the
  PL structures of the handles need not glue, since `ks` of the manifold may be nonzero (§5.3).
- A decomposition of `S^m` with one 0-handle and one `m`-handle is a topological handle
  decomposition in this sense, the attaching map being the identity of `S^(m−1)`.

### 7.2 Finite CW type and simple homotopy type

Prove that every compact topological manifold `M`, in every dimension including four, has the
homotopy type of a finite CW complex (`TauCeti.FiniteCWType M`) and a well-defined simple homotopy
type: `M × Dᵏ` with `m + k ≥ 6` has a finite handle decomposition (§7.1), whose cores form a finite
CW complex `K` with a homotopy equivalence `M ≃ M × Dᵏ ≃ K`, and two such complexes, for different
`k` or decompositions, are simple homotopy equivalent through the given maps, by Chapman's
topological invariance of Whitehead torsion (WhiteheadTorsionAndSCobordism §4.3) applied to the
homeomorphisms between the products (KS, Essay III, §4, p. 117, and Proposition 4.4, p. 120). When
`M` is triangulated, the simple homotopy type is that of the triangulation (KS, Essay III,
Theorem 5.11, p. 123). Prove that a compact topological manifold pair `(M, ∂M)` of dimension `m` is
a simple Poincaré pair of formal dimension `m` in the sense of SurgeryTheory §4.1 (KS, Essay III,
Theorem 5.13, p. 136; FNOP, Theorem 14.9), and that a homeomorphism of compact manifolds is a
simple homotopy equivalence.

*Needs:* §7.1; WhiteheadTorsionAndSCobordism §4.3; SurgeryTheory §§4.1 and 4.2;
AlgebraicTopology §6.4; Tau Ceti `TauCeti.FiniteCWType`.

**Checks.**

- For a closed smooth manifold the class agrees with that of its Whitehead triangulation, and
  Tau Ceti's `TauCeti.FiniteCWType.of_isManifold` gives the finite CW type directly.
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
to `M₀` (§7.1) gives the based chain complex of the universal cover; the handle moves of the smooth
proof (handle slides, cancellation of complementary pairs, the Whitney trick) take place in a
neighbourhood of finitely many handles, which carries a PL structure compatible with the remaining
handles by §4.3, so they are performed by the PL moves of SurgeryTheory §§1.3 and 1.4, and the
algebra is WhiteheadTorsionAndSCobordism §5.4's.

*Needs:* §§4.3, 7.1 and 7.2; SurgeryTheory §§1.3 and 1.4; WhiteheadTorsionAndSCobordism §§1.1, 5.4
and 5.5.

**Checks.**

- For simply connected `W`, `Wh(1) = 0` (WhiteheadTorsionAndSCobordism §1.2), so every h-cobordism
  of dimension at least six is a product.
- For `π₁W = ℤ`, `Wh(ℤ) = 0` (WhiteheadTorsionAndSCobordism §1.3), and the same holds.

### 7.4 The Poincaré conjecture in dimensions at least five

Prove: a Hausdorff topological manifold of dimension `n ≥ 5` modelled on `ℝⁿ` and homotopy
equivalent to `Sⁿ` is homeomorphic to `Sⁿ`. This is the case `n ≥ 5` of Mathlib's
`ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere` (a `proof_wanted` in
`Mathlib/Wanted/Geometry/Manifold/PoincareConjecture.lean`, whose hypotheses are `[T2Space M]` and
`[ChartedSpace ℝⁿ M]` only). Route: Tau Ceti's `ContinuousMap.HomotopyEquiv.compactSpace_of_sphere`
and `ContinuousMap.HomotopyEquiv.secondCountableTopology_of_sphere` make `M` closed and second
countable; `ks(M) ∈ H⁴(M; ℤ/2) = 0`, so `M` has a PL structure (§5.3); for `n ≥ 6` it is PL
homeomorphic to `Sⁿ` (SurgeryTheory §1.5), and for `n = 5` it is PL homeomorphic to `S⁵` by §6.2.
Prove the smooth statement in dimension five,
`ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere M 5`, from `Θ₅ = 0` (§6.2) and
HomotopySpheres §2.4. Prove the relative form: a compact contractible topological manifold of
dimension at least six whose boundary is homeomorphic to a sphere is homeomorphic to a disc.

*Needs:* §§5.3 and 6.2; SurgeryTheory §1.5; HomotopySpheres §2.4; Tau Ceti
`ContinuousMap.HomotopyEquiv.compactSpace_of_sphere`,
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

*Needs:* §7.2; GeometricTopologyPartII Layer 10; Tau Ceti `TauCeti.LensSpace`.

**Checks.**

- Homotopy equivalence does not suffice: `L(11; 1, 1, 1)` and `L(11; 1, 1, 2)` are homotopy
  equivalent, since `2 ≡ 7³ (mod 11)`, but not homeomorphic, no choice of unit, permutation and
  signs carrying one parameter triple to the other.
- In dimension three the classification up to homeomorphism is GeometricTopologyPartII Layer 10's
  directly; this section adds nothing there.

### Dependencies

Layer 7 uses Layers 4–6, SurgeryTheory §§1.3, 1.4, 1.5, 4.1 and 4.2,
WhiteheadTorsionAndSCobordism §§1.1, 1.2, 1.3, 4.3, 5.4 and 5.5, HomotopySpheres §2.4,
GeometricTopologyPartII Layer 10, AlgebraicTopology §6.4, Tau Ceti and Mathlib.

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

*Needs:* §§1.4, 8.1 and 8.2; SurgeryTheory §2.3; TangentialBordism §§3.1–3.4 and 5.1;
GeneralizedCohomology §2.7; GeometricTopology §1.1.

**Checks.**

- `Ω^STOP_0 = ℤ` and `Ω^STOP_1 = 0`, as in the smooth case.
- The orientation is needed for `ℤ`: unoriented bordism in degree zero is `ℤ/2`.

### Dependencies

Layer 8 uses Layers 1–7, SurgeryTheory §2.3, TangentialBordism §§3.1–3.4 and 5.1,
GeneralizedCohomology §2.7, GeometricTopology §1.1 and Tau Ceti.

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

*Needs:* §§1.4, 5.1, 5.2 and 8.1; SurgeryTheory §§3.4, 4.1, 4.3, 5.1 and 5.2.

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
`S(X × I, ∂) → [Σ(X/∂X), G/TOP] → L^s_(n+1) → S^s_TOP(X, ∂X) → [X/∂X, G/TOP] → L^s_n`,
with structure sets `S^s_TOP` of simple homotopy equivalences from compact topological manifolds up
to homeomorphism over `X`, exact in Wall's sense (for pairs without a fixed boundary, `n ≥ 6`).
Route: the inputs of SurgeryTheory that depend on the category are replaced by their topological
forms here: transversality by §8.1, handles and the s-cobordism theorem by §§7.1 and 7.3, and simple
Poincaré duality by §7.2. Surgery on a sphere representing an element of the kernel happens in an
open neighbourhood `U` of an immersed sphere (§3.4) together with its Whitney discs; the bundle data
of the normal map trivialize `τ_U` stably, so `U` is smoothable (§6.3; `U` is open of dimension at
least five), and the smooth constructions of SurgeryTheory §§6.1, 8.1 and 9.1 are performed in `U`.
Prove that the forgetful maps from the PL sequence to the topological one commute with all maps of
both sequences.

*Needs:* §§3.4, 6.3, 7.1, 7.2, 7.3, 8.1 and 9.1; SurgeryTheory §§6.1, 6.2, 8.1–8.5, 9.1, 9.2 and
10.1–10.4.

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

*Needs:* §§5.2, 9.1 and 9.2; SurgeryTheory §§8.5 and 11.1; WhiteheadTorsionAndSCobordism §1.2.

**Checks.**

- For `n = 5` the route fails: `X = S⁴ × S¹` has `π₁ = ℤ`, the obstruction of `x` lies in the
  summand `L₄(ℤ)` of `L₅(ℤ[ℤ])` (SurgeryTheory §12.3), and `π₅(G/TOP) = 0` gives no correction.
- `M` is not homeomorphic to `X`, since `ks` is a topological invariant (§5.2) and `ks(X) = 0`.

### Dependencies

Layer 9 uses Layers 1–8, SurgeryTheory §§3.4, 4.1, 4.3, 5.1, 5.2, 6.1, 6.2, 8.1–8.5, 9.1, 9.2,
10.1–10.4, 11.1 and 12.3, and WhiteheadTorsionAndSCobordism §1.2.

## Downstream consumers

- **FourManifolds.** Its §2.1 uses the CW type of §2.1; its §3.4 builds the four-dimensional
  controlled theory on §§3.1–3.3 (the immersion of the punctured torus, the bounded-lift comparison
  and Černavskii–Edwards–Kirby local contractibility, which this roadmap owns in all dimensions);
  its §3.5 uses §§1.2, 1.3, 1.5 and 2.2 (tangent classifier and stable normal microbundles),
  §§4.3, 4.4, 5.3 and 6.2 (relative PL and smooth structure theory in dimension five), §8.1
  (transversality away from dimension four) and §8.2 (codimension-two normal bundles); its §3.6
  constructs `G/TOP`'s fourth Postnikov stage and `π₄(G/TOP)` on §§1.4, 5.1 and 9.1; its §3.8
  defines the Kirby–Siebenmann number through §5.2. FourManifolds owns every case this roadmap
  excludes because dimension four is involved.
- **GeometricTopology.** §4.1 proves `TauCeti.AnnulusConjecture n` for `n ≥ 4`, the case
  `n + 1 ≥ 5` of its §2.3; §6.4 supplies the smoothing input of its §6.4 PL discs; §5.4 is the
  failure of the Hauptvermutung that its §1.6 Checks mention; §5.3 is the Kirby–Siebenmann
  obstruction its Scope names.
- **WhiteheadTorsionAndSCobordism.** §7.3 is the topological s-cobordism theorem that its Scope
  leaves to topological handlebody theory.
- **GeometricTopologyPartII.** §7.5 is the classification of lens spaces up to homeomorphism in
  dimensions at least five that its Layer 10 leaves to the high-dimensional development.
- **Mathlib.** §7.4 proves the case `n ≥ 5` of the `proof_wanted`
  `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere`, and the case `n = 5` of
  `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`.

## Scope and ownership

This roadmap owns topological manifolds in the sense of the Conventions in all dimensions, and the
structure theory of Kirby and Siebenmann: topological `ℝⁿ`-bundles, `TOP(n)`, Kister's theorem,
`BTOP(n)`, `BTOP`, `BPL → BTOP`, `BTOP → BG`, `TOP/PL`, `TOP/O` and `G/TOP` (Layer 1); CW type and
stable normal microbundles (Layer 2); the torus trick, local contractibility and topological
immersion theory in codimension zero (Layer 3); the stable homeomorphism and annulus theorems in
dimensions at least five, handle straightening, the product structure theorem and concordance
implies isotopy (Layer 4); `TOP/PL ≃ K(ℤ/2, 3)`, the Kirby–Siebenmann class, the classification of
PL structures and fake tori (Layer 5); `Γ_n → Θ_n`, `Θ₅ = Γ₅ = Γ₆ = 0`, smoothing PL manifolds of
dimension at most seven, `TOP/O` smoothing, PL surfaces in smooth 4-manifolds and non-smoothable PL
manifolds (Layer 6); topological handles, simple homotopy type, the topological s-cobordism theorem,
the Poincaré conjecture in dimensions at least five and lens spaces up to homeomorphism (Layer 7);
transversality away from dimension four, normal bundles in codimension two and in Stern's range,
`MSPL`, `MSTOP` and Pontryagin–Thom (Layer 8); topological surgery in dimensions at least five and
closed non-PL manifolds (Layer 9).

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
- FourManifolds owns every statement about topological manifolds in which dimension four enters as
  in §8.1, `π₄(G/TOP)` and the fourth Postnikov stage of `G/TOP`, the Kirby–Siebenmann number of
  4-manifolds and its properties, handle decompositions in dimension five (Quinn), and the
  controlled h-cobordism theory of four-manifolds.
- HomotopySpheres owns `Θ_n`, `bP_(n+1)`, the Kervaire–Milnor exact sequence and `Θ₆ = 0`;
  PseudoIsotopy owns `π₀ Diff(S^(n−1))` and pseudo-isotopy; WhiteheadTorsionAndSCobordism owns
  Whitehead torsion, Chapman's theorem and the smooth s-cobordism theorem; GeometricTopology owns
  collars, PL manifolds through charts, Whitehead triangulations and the annulus theorem in
  dimensions at most three; GeometricTopologyPartII owns the classification of lens spaces up to
  diffeomorphism and plumbing; DiffeomorphismGroupsOfThreeManifolds owns Hanner's theorem.

Not treated here: Novikov's topological invariance of rational Pontryagin classes; the
Galewski–Stern–Matumoto classification of triangulations, Manolescu's theorem and the double
suspension theorem; Siebenmann's end theorem and the theory of ends; controlled topology and the
α-approximation theorem; topological manifolds that are not second countable; Hilbert cube
manifolds beyond Chapman's theorem.

## Exact supplier contracts

### From Mathlib

- `ChartedSpace`, `EuclideanSpace`, `EuclideanHalfSpace`, `ModelWithCorners`, `IsManifold`,
  `ModelWithCorners.boundary`, `ModelWithCorners.interior` (Conventions).
- `Homeomorph`, `ContinuousMap.HomotopyEquiv`, `Metric.sphere`; used throughout.
- `Mathlib/Geometry/Manifold/PoincareConjecture.lean`:
  `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`; used in 7.4.
- `Mathlib/Wanted/Geometry/Manifold/PoincareConjecture.lean`: the `proof_wanted`
  `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere`, whose case `n ≥ 5` is 7.4.
- `AddCircle`, the torus `Fin n → AddCircle 1`; used in 3.1, 4.1 and 5.4.

### From Tau Ceti

- `TauCeti/Topology/Homeomorph/CompactOpen.lean`: `TauCeti.instTopologicalSpaceHomeomorph`,
  `TauCeti.instIsTopologicalGroupHomeomorph`; used in 1.2 and 3.3.
- `TauCeti/Topology/Homotopy/Isotopy/Basic.lean`: `TauCeti.AmbientIsotopy`; Conventions and 3.3.
- `TauCeti/Topology/CWComplex/Classical/CWType.lean`: `TauCeti.CWType`; 2.1. Imported by
  `Suggested.lean`.
- `TauCeti/Topology/CWComplex/Classical/FiniteCWType.lean`: `TauCeti.FiniteCWType`; 7.2. Imported by
  `Suggested.lean`. `TauCeti.FiniteCWType.of_isManifold` (closed smooth manifolds); a Check of 7.2.
- `TauCeti/Geometry/Manifold/LocallyFlat/Annulus/Basic.lean`: `TauCeti.AnnulusConjecture`,
  `TauCeti.CoboundAnnulus`; 4.1. Imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/LocallyFlat/Basic.lean`: `TauCeti.IsLocallyFlat`; 2.2 and 4.1.
- `TauCeti/Geometry/Manifold/LocallyFlat/Brown.lean`: `TauCeti.brownBicollaring` (locally flat
  `n`-spheres in `Sⁿ⁺¹`); 8.2 generalizes its argument.
- `TauCeti/Geometry/Manifold/PLGroupoid/Basic.lean` and `…/PLGroupoid/Map.lean`:
  `TauCeti.PLGroupoid`, `TauCeti.IsPLMap`; Conventions and 5.4. Imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/PoincareConjecture.lean`:
  `ContinuousMap.HomotopyEquiv.compactSpace_of_sphere`,
  `ContinuousMap.HomotopyEquiv.secondCountableTopology_of_sphere`,
  `TauCeti.isEmpty_homotopyEquiv_sphere_of_noncompactSpace`; 7.4.
- `TauCeti.LensSpace`; 7.5.

### From TauCetiRoadmap.SurgeryTheory

- §1.3 PL handle decompositions; 7.1 and 7.3. §1.4 the PL h- and s-cobordism theorems; 4.1 and 7.3.
  §1.5 the PL Poincaré conjecture in dimensions at least six; 6.5 and 7.4.
- §2.1 the microbundle carrier, the tangent microbundle, `PL(n)`, `BPL(n)`, `BPL`, Kuiper–Lashof,
  `BO(n) → BPL(n)`; Layer 1. §2.2 stable normal PL bundles; 2.2. §2.3 PL transversality; 8.3.
- §3.1 `BG_n`, `BG`, Thom classes and Stiefel–Whitney classes of spherical fibrations; 1.4. §3.2
  `G/O`, `G/PL`, `PL/O`, the group structure on `[K, G/CAT]` and the Γ-space delooping; 1.4 and 5.1.
  §3.3 `Γ_i`, Hirsch–Mazur, `Γ_i = 0` for `i ≤ 4`; Layer 6. §3.4 `π_i(G/PL)` for `i ≤ 6`; 9.1.
- §§4.1–4.3 Poincaré complexes, simple Poincaré duality of manifolds and the Spivak fibration; 7.2
  and 9.1. §§5.1–5.2 normal maps and normal invariants; 9.1.
- §§6.1–6.2, 8.1–8.5, 9.1–9.2 and 10.1–10.4 surgery below the middle dimension, the surgery
  obstruction, realization and the surgery exact sequence; 9.2 and 9.3. §11.1 `π_i(G/PL) ≅ L_i(ℤ)`
  for `i ≠ 4`; 9.1 and 9.3. §12.3 `L_*(ℤ[ℤ^r])`; a Check of 9.3.
- §13.1–§13.3 the standard PL torus, `S_PL(Tⁿ × Dᵏ, ∂) ≅ H^(3−k)(Tⁿ; ℤ/2)` for `n + k ≥ 5`, the
  action `m^(3−k)` of the coverings and the `2ⁿ`-fold cover theorem; 4.1, 4.2, 5.1 and 5.4.
- `Suggested.lean` copies `Torus`, `EuclideanModel` and `torusQuotient` verbatim
  from SurgeryTheory's `Suggested.lean` in a marked section.

### From TauCetiRoadmap.HomotopySpheres

- §2.4 `Θ_n`, with equality equivalent to orientation-preserving diffeomorphism for `n ≥ 5`; 6.1
  and 7.4. §2.2 `Θ₁ = Θ₂ = 0`; a Check of 6.1.
- §4A `BO`, stable framings and `π_*(O)`; Conventions and 6.5.
- §6B the `E₈` plumbing `P⁴ᵏ` and its framing; 6.5. §§6C.2–6C.3 the exact sequence and `bP`; 6.2.
- §§8.3–8.4 `Θ_n/bP_(n+1) ↪ coker J_n` when `π_(n−1)(SO) = 0`, and the Kervaire invariant; 6.2.
- §9.2 `π₄ˢ = π₅ˢ = 0`; §9.7 `Θ₆ = 0`; 6.2. §9A.2 `Θ₇ ≅ ℤ/28`; a Check of 6.1. §9A.4 the signature
  divisibility of `E₈`-capped manifolds; 6.5.

### From TauCetiRoadmap.WhiteheadTorsionAndSCobordism

- §1.1 `Wh(π)`; §1.2 `Wh(1) = 0`; §1.3 `Wh(ℤ) = 0`; 7.3 and 9.3.
- §4.3 Chapman's topological invariance of Whitehead torsion; 7.2 and 7.5.
- §5.4 the smooth h- and s-cobordism theorems; 6.1 and 7.3. §5.5 realization, classification and
  duality of h-cobordisms; 7.3.

### From TauCetiRoadmap.PseudoIsotopy

- §3.4 `π₀ Diff⁺(S^(n−1)) ≅ Γ_n` for `n ≥ 6`; compared in 6.1.

### From TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds

- §1.1 Hanner's theorem: a second countable finite-dimensional manifold, modelled on open subsets of
  convex sets, is a metric ANR; 2.1.

### From TauCetiRoadmap.GeometricTopology

- §1.1 smooth collars; Layer 1, 2.2, 3.1, 3.2 and 8.3. §1.2 complements of embedded balls and the
  disc theorem; 6.1. §1.6 PL manifolds through charts; Conventions. §2.3 the annulus theorem in
  Tau Ceti's form; 4.1. §3.3 isotopy extension; 3.1 and 6.1. §6.4 PL discs; 6.4. §11.3 Whitehead
  triangulations; 4.4, 6.2 and 6.4. §11.2.1 the Hauptvermutung in dimension two; a Check of 5.4.

### From TauCetiRoadmap.GeometricTopologyPartII

- Layer 10 the classification of lens spaces up to diffeomorphism; 7.5. §12.1 plumbing of disc
  bundles in dimension `2n`; 6.5.

### From TauCetiRoadmap.AlgebraicTopology

- §6.4 Poincaré–Lefschetz duality; 1.4 and 7.2. §8.8 classifying spaces; 1.2. §8.8c functorial
  Eilenberg–MacLane models; 5.1. §8.9 relative obstruction theory; 5.2, 5.3 and 6.2. §8.11 (its
  block 8.11a) ANR domination and CW type; 2.1.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.7 represented theories; 8.3. §2.8 the Γ-space infinite loop machine; 5.1. §2.9 classifying
  spaces of topological groups; 1.3. §2.10 homotopy fibres; 1.3.

### From TauCetiRoadmap.TangentialBordism

- §§3.1–3.4 bordism as a homology theory; 8.3. §4.3 Thom and Wu classes; 1.4. §5.1 the normal
  classifier and collapse; 8.3.

## References

- R. C. Kirby and L. C. Siebenmann, *Foundational Essays on Topological Manifolds, Smoothings, and
  Triangulations*, Ann. of Math. Studies 88, Princeton University Press, 1977 (KS); essay, theorem
  and page numbers are given only as quoted in FNOP.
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
- W. Browder, J. Levine and G. R. Livesay, *Finding a boundary for an open manifold*, Amer. J.
  Math. 87 (1965), 1017–1028.
- J. Milnor, *Microbundles I*, Topology 3 (1964), suppl. 1, 53–80.
- J. Milnor, *On spaces having the homotopy type of a CW-complex*, Trans. Amer. Math. Soc. 90
  (1959), 272–280.
- M. W. Hirsch, *Immersions of manifolds*, Trans. Amer. Math. Soc. 93 (1959), 242–276; *On normal
  microbundles*, Topology 5 (1966), 229–240.
- M. W. Hirsch and B. Mazur, *Smoothings of piecewise linear manifolds*, Ann. of Math. Studies 80,
  Princeton University Press, 1974.
- Y. Eliashberg and N. Mishachev, *Introduction to the h-principle*, Graduate Studies in Math. 48,
  Amer. Math. Soc., 2002.
- R. Lashof, *The immersion approach to triangulation*, in *Topology of Manifolds* (Proc. Univ. of
  Georgia Inst., 1969), Markham, 1970, 52–56 (not consulted).
- J. A. Lees, *Immersions and surgeries of topological manifolds*, Bull. Amer. Math. Soc. 75
  (1969), 529–534 (not consulted); D. B. Gauld, *Mersions of topological manifolds*, Trans. Amer.
  Math. Soc. 149 (1970) (not consulted).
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
