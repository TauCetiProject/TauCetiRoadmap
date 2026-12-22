# Roadmap: Bridgeland stability conditions on triangulated categories

**Summary.** A stability condition on a triangulated category `C`, in Bridgeland's sense, consists
of a *slicing* and a *central charge*. The slicing is a family of full subcategories `P(φ)` indexed
by real numbers `φ`, the semistable objects of phase `φ`. It satisfies `P(φ + 1) = P(φ)[1]` and has
no nonzero maps from higher to lower phase. Every object has a Harder–Narasimhan filtration whose
factors are semistable with strictly decreasing phases. The central charge is an additive map `Z` to
`ℂ`, and it sends each nonzero semistable object of phase `φ` to a point of the open ray through
`exp(iπφ)`. Following Kontsevich–Soibelman, the central charge factors through a class map
`v : K₀(C) → Λ` to a finitely generated free abelian group, and the stability condition must satisfy
the *support property*: some quadratic form `Q` on `Λ ⊗ ℝ` is negative definite on the kernel of `Z`
and nonnegative on the classes of semistable objects.

The basic dictionary says that a slicing gives a family of bounded t-structures: `P((a, a + 1])` is
the heart of a bounded t-structure for every real `a`. By Bridgeland's Proposition 5.3, a
pre-stability condition is the same as a bounded heart `A` together with a central charge
`Z : Λ →+ ℂ` whose composite with `v` is a *stability function* on `A` with the Harder–Narasimhan
property: it sends every nonzero object of `A` to the semi-closed upper half-plane
`{r·exp(iπφ) : r > 0, 0 < φ ≤ 1}`. On a finite-length abelian category with finitely many simple
objects, every such `Z` has the Harder–Narasimhan property and satisfies the support property.

The headline theorem is Bridgeland's deformation theorem. The set `Stab_Λ(C)` of stability
conditions carries a natural topology, coming from a generalised metric on slicings and the topology
of `Hom(Λ, ℂ)`. For this topology, the map `Stab_Λ(C) → Hom(Λ, ℂ)` taking a stability condition to
its central charge is a local homeomorphism, so `Stab_Λ(C)` is a complex manifold of dimension
`rank Λ`. In its effective form, if `σ` satisfies the support property with respect to `Q`, then the
component of `σ` over the component `U` of central charges with `Q`-negative definite kernel covers
`U`, and every point of it satisfies the support property with respect to the same `Q`. The roadmap
also builds the commuting actions of the universal cover of `GL⁺(2, ℝ)` and of autoequivalences, the
tilt of the heart at the torsion pair cut out by a phase, and the wall-and-chamber structure for a
set of objects of bounded mass, with the support property in place of the K3 lattice of Bridgeland's
original argument. The flagship calculation is the bounded derived category of finite-dimensional
vector spaces with `Λ = ℤ`: its space of stability conditions is a copy of `ℂ`, the action of `ℂ` is
free and transitive, and, from the base point with `Z(k) = i`, the central charge map is the
universal covering `ℂ → ℂ^×`, `λ ↦ i · exp(−iπλ)`.

The roadmap builds on Mathlib's pretriangulated categories, t-structures and hearts, and on Tau
Ceti's triangulated and abelian Grothendieck groups and the abelian structure on the heart of a
t-structure, from which it takes `K₀` and the abelian structure of every heart.
EtaleDualityAndPerverseSheaves supplies torsion theories and the tilt of a t-structure along a
torsion theory of its heart. ZigzagPreprojective §8.2 constructs Seidel–Thomas twists; the twist
along a spherical object acts on `Stab_Λ` through Layer 5 once a compatible class map is fixed.
ScatteringDiagrams and CountingBundlesAndHallAlgebrasOfCurves cite stability conditions in their
sources; neither depends on this roadmap and this roadmap does not depend on them.

Layer 0 builds Harder–Narasimhan filtrations and slicings, and Layer 1 relates slicings to bounded
t-structures. Layer 2 treats stability functions on abelian categories and pre-stability conditions.
Layer 3 adds the support property, local finiteness and Jordan–Hölder filtrations. Layer 4 builds
the topology and its metrics. Layer 5 builds the group actions, Layer 6 proves the deformation
theorem and the manifold structure, and Layer 7 treats torsion pairs, tilting and walls. Layer 8
holds the worked examples.

## How to read the build

Each section names the objects it fixes and the facts later sections use, then lists targets
introduced by "Define", "Construct" or "Prove". Layers are in build order. Each *Needs:* line names
the inputs of the statement and of the route sketched, so a target proved by another route is not
blocked behind an unrelated section. `Suggested.lean` prototypes the central structures
(`HNFiltration`, `Slicing`, `PreStabilityCondition`, `StabilityCondition`, the topology) and states
the t-structure of a slicing (§1.2), the action of `ℂ` (§5.2), the deformation theorem in both forms
(§6.1) and the stability conditions on vector spaces (§8.1). The prototypes are suggested forms; the
README is the specification.

Names in code font that are not declared in `Suggested.lean` or in a supplier, such as
`s.phiPlus`, `σ.mass`, `StabilityFunction` or `GL2PlusCover`, are proposed names for the objects a
target constructs. An implementation may choose other names.

## Conventions

These choices are part of the specification.

1. **Ambient category.** `C` is a pretriangulated category in Mathlib's sense:
   `[Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]`
   `[∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]`. Every statement that uses
   truncation by phase (the last bullet of §0.3, the t-structures and hearts of a slicing, and
   everything built on them) also assumes `[IsTriangulated C]`, since truncation uses the octahedral
   axiom; §5.2 notes that the actions of `GL2PlusCover` and of `ℂ` need only a pretriangulated
   category. Composition is Mathlib's: `f ≫ g` is `f` followed by `g`. Objects of `C` live in
   `Type u` and morphisms in `Type v`.
2. **Subcategories are object properties.** Phase slices, interval subcategories, hearts, torsion
   classes and torsion-free classes are `CategoryTheory.ObjectProperty C`, closed under isomorphisms
   and containing the zero objects. Abelian structures on them are installed on
   `ObjectProperty.FullSubcategory`, as Tau Ceti does for the heart
   (`CategoryTheory.Triangulated.TStructure.instAbelianHeartFullSubcategory`). No second notion of
   full subcategory is introduced.
3. **Phases.** Phases are real numbers. A slicing satisfies `P(φ + 1) = P(φ)[1]`, with `[1]` the
   shift by `(1 : ℤ)`; in Lean, `P (φ + 1) (X⟦1⟧) ↔ P φ X` together with closure under
   isomorphisms. "Semistable of phase `φ`" means nonzero and in `P(φ)`; "stable" means a simple
   object of the abelian category `P(φ)` (§3.4).
4. **Harder–Narasimhan filtrations.** An HN filtration of `E` is a chain `0 = E₀ → E₁ → ⋯ → Eₙ ≅ E`
   whose steps extend to distinguished triangles `Eᵢ₋₁ → Eᵢ → Aᵢ → Eᵢ₋₁[1]`, with every factor `Aᵢ`
   nonzero and in `P(φᵢ)` and with `φ₁ > φ₂ > ⋯ > φₙ`. Zero factors are not allowed; the zero object
   has the filtration with `n = 0`. For nonzero `E`, `φ⁺(E) = φ₁` and `φ⁻(E) = φₙ`. In an abelian
   category the filtration is a chain of subobjects with semistable quotients of strictly decreasing
   phase (Bridgeland, Definition 2.3).
5. **Intervals.** For `I ⊆ ℝ`, `P(I)` is the object property "has an HN filtration all of whose
   phases lie in `I`", which contains the zero objects. Bridgeland's description as the extension
   closure of the `P(φ)` with `φ ∈ I` is a theorem (§0.3). The heart used throughout is
   `P((0, 1])`, with the half-open convention `(a, a + 1]`.
6. **t-structures.** t-structures are Mathlib's `CategoryTheory.Triangulated.TStructure`, with
   cohomological indexing: `t.le n` is `D^{≤ n}`, `t.ge n` is `D^{≥ n}`, and the heart is
   `t.heart = t.le 0 ⊓ t.ge 0`. A t-structure is *bounded* when every object satisfies `t.bounded`,
   that is, lies in `t.le n ⊓ t.ge m` for some integers `n` and `m`. The t-structure of a slicing
   at `a` has `D^{≤ 0} = P((a, ∞))` and `D^{≥ 0} = P((−∞, a + 1])`.
7. **Grothendieck groups.** `K₀(C)` is `TauCeti.TriangulatedK0 C`, which needs
   `[EssentiallySmall.{w} C]`; `K₀` of an abelian category is `TauCeti.AbelianK0`. Every statement
   that mentions `K₀` carries the essential-smallness hypothesis; nothing installs a
   `SmallCategory` instance on a large category.
8. **Class map and central charge.** `Λ` is an additive commutative group with
   `[Module.Free ℤ Λ] [Module.Finite ℤ Λ]`, and `v : TriangulatedK0 C →+ Λ` is any additive map,
   which need not be surjective. Finite generation is used from §3.1 on and a basis of `Λ` in §§4.1
   and 6.2, while Layer 2 and the actions of §5.2 use neither. Bayer–Macrì–Stellari (Appendix A)
   assume `v` surjective; Bayer's proof of the deformation theorem does not, and it is the source
   for this generality. The central charge is `Z : Λ →+ ℂ`; on objects one writes `Z(E) = Z(v[E])`.
   A nonzero `E ∈ P(φ)` satisfies `Z(E) ∈ ℝ_{>0} · exp(iπφ)`. Bridgeland's original setting,
   `Λ = K₀(C)` and `v = id`, is the case where `K₀(C)` is free of finite rank, and the numerical
   setting is `Λ` the numerical Grothendieck group; both are instances, not separate definitions.
   `Λ_ℝ` is `ℝ ⊗[ℤ] Λ`, and `Z_ℝ : Λ_ℝ →ₗ[ℝ] ℂ` is `Z.toIntLinearMap.liftBaseChange ℝ`
   (`PreStabilityCondition.realCharge` in `Suggested.lean`).
9. **Upper half-plane.** A stability function takes nonzero objects to
   `ℍ = {r · exp(iπφ) : r > 0, 0 < φ ≤ 1}`, the open upper half-plane together with the open
   negative real axis. The phase of a nonzero object is `arg Z(E) / π ∈ (0, 1]`, using Mathlib's
   `Complex.arg` with values in `(−π, π]`.
10. **Support property.** The definition is the quadratic-form one (Bayer–Macrì–Stellari, Definition
    A.3; Bayer, Definition 1.1): a quadratic form `Q : QuadraticForm ℝ Λ_ℝ` with `Q x < 0` for every
    nonzero `x ∈ ker Z_ℝ`, and `Q(v(E)) ≥ 0` for every semistable `E`. The norm form (Definition
    A.2) is a theorem (§3.1). A *pre-stability condition* has no support condition; a *stability
    condition* is a pre-stability condition with the support property for some `Q`. This is Bayer's
    terminology; Bridgeland's "stability condition" is a pre-stability condition here.
11. **The action of `GL⁺(2, ℝ)`'s cover is a left action.** The universal cover is the group of
    pairs `(T, f)` of §5.1, and it acts on the left by `(T, f) · (Z, P) = (T ∘ Z, P')` with
    `P'(f(φ)) = P(φ)` (Bayer, Proposition 2.3). Bridgeland's right action (Lemma 8.2 and its proof,
    `Z' = T⁻¹ ∘ Z`, `P'(φ) = P(f(φ))`) is `σ · g = g⁻¹ · σ`. The complex numbers act through the
    embedding `λ ↦ (exp(−iπλ), φ ↦ φ − Re λ)`, so `λ · (Z, P) = (exp(−iπλ) Z, φ ↦ P(φ + Re λ))`.
12. **Hom(Λ, ℂ) and its topology.** `Λ →+ ℂ` carries the topology of pointwise convergence,
    induced from `Λ → ℂ`. For `Λ` free of finite rank this is the topology of a complex vector
    space of dimension `rank Λ` (§4.1). Norms on it are used only through this identification;
    no preferred norm is part of any definition.

## Layer 0: Harder–Narasimhan filtrations and slicings

### 0.1 Filtrations and slicings

Define `HNFiltration P E` for a family `P : ℝ → ObjectProperty C` and an object `E`, as in
Convention 4 and `Suggested.lean`: the steps, the maps, the factors, their phases, the
distinguished triangles, nonvanishing of the factors and membership `Aᵢ ∈ P(φᵢ)`. Define `Slicing C`
(Bridgeland, Definition 3.3): `P : ℝ → ObjectProperty C`, each `P φ` closed under isomorphisms and
containing zero, the shift axiom, the vanishing `Hom(A, B) = 0` for `A ∈ P(φ₁)`, `B ∈ P(φ₂)`,
`φ₁ > φ₂`, and the existence of an HN filtration for every object.

API:

- `Slicing.ext`: two slicings with the same `P` are equal.
- Shift by any integer: `P(φ + n) = P(φ)[n]` for `n : ℤ`, in the form `P (φ + n) (X⟦n⟧) ↔ P φ X`.
- Transport of HN filtrations along isomorphisms of `E` and along shifts: an HN filtration of `E`
  with phases `φᵢ` gives one of `E[n]` with phases `φᵢ + n`.
- The zero object: an object has an HN filtration with `n = 0` exactly when it is zero.

*Needs:* Mathlib `Pretriangulated`, `Triangle.mk`, `distTriang`, `ObjectProperty`,
`ObjectProperty.ContainsZero`, `ObjectProperty.IsClosedUnderIsomorphisms`.

### 0.2 Uniqueness and the extreme phases

Prove that HN filtrations are unique: two HN filtrations of `E` have the same number of factors, the
same phases, and isomorphic factors, and their steps are related by isomorphisms commuting with the
maps (Bridgeland, the paragraph after Definition 3.3). The argument uses only the hom-vanishing
axiom and the long exact hom sequences of distinguished triangles.

Define, for a slicing `s` and an object `E`, `s.phiPlus E` and `s.phiMinus E` as the first and last
phases of any HN filtration when `E` is nonzero, and `0` when `E` is zero; every theorem about them
other than this defining equation assumes `¬ IsZero E`. Define the factors `s.hnFactor E i`.
Prove, for nonzero objects:

- `phiMinus E ≤ phiPlus E`, with equality exactly when `E ∈ P(φ)` for some `φ`, and then
  `φ = phiPlus E`.
- `phiPlus (E[n]) = phiPlus E + n`, and the same for `phiMinus`.
- If `Hom(A, E) ≠ 0` for some nonzero `A ∈ P(φ)` then `φ ≤ phiPlus E`; if `Hom(E, B) ≠ 0` for some
  nonzero `B ∈ P(φ)` then `phiMinus E ≤ φ`. The first factor gives a nonzero map `A₁ → E` with
  `A₁ ∈ P(phiPlus E)`, and `E` maps nonzero to its last factor.
- For a distinguished triangle `A → E → B → A[1]` with `A`, `E` and `B` nonzero,
  `phiPlus E ≤ max (phiPlus A) (phiPlus B)` and `min (phiMinus A) (phiMinus B) ≤ phiMinus E`.

*Needs:* §0.1.

**Checks.**
- The family with `P(φ) = 0` for every `φ` is a slicing only of a category whose objects are all
  zero: a nonzero object has no HN filtration, because every factor must be nonzero.
- If `P` is a slicing then so is `φ ↦ P(φ + c)` for any real `c`, with `phiPlus` decreased by `c`;
  for `c ≠ 0` it is a different slicing whenever `C` has a nonzero object, integer `c` included:
  `P(φ + 1) = P(φ)[1]` is not `P(φ)`.

### 0.3 Interval subcategories

Define `Slicing.interval s I` as in Convention 5. "Interval" means a set `I ⊆ ℝ` with
`Set.OrdConnected I` (Mathlib). Prove:

- `s.interval {φ} = s.P φ`, `s.interval ∅` is the zero objects, and `I ⊆ J` gives
  `s.interval I ≤ s.interval J`.
- For nonzero `E`, `E ∈ s.interval I` exactly when every HN phase of `E` lies in `I`; for an
  interval `I`, exactly when `phiMinus E ∈ I` and `phiPlus E ∈ I`.
- **Extension closure** (Bridgeland, the paragraph before Lemma 3.4): for a nonempty interval `I`,
  `s.interval I` is the smallest isomorphism-closed object property containing every `P(φ)` with
  `φ ∈ I` and closed under extensions in distinguished triangles, in Mathlib's sense
  `ObjectProperty.IsTriangulatedClosed₂`, phrased with `ObjectProperty.extensionProduct`. (Mathlib's
  `ObjectProperty.IsClosedUnderExtensions` is about short exact sequences of an abelian category and
  is not the notion here.)
- `(s.interval I)⟦n⟧ = s.interval (I + n)`.
- **Bridgeland, Lemma 3.4**: if `I` is an interval of length at most one and `A → E → B → A[1]`
  is a distinguished triangle with all three vertices nonzero and in `s.interval I`, then
  `phiPlus A ≤ phiPlus E` and `phiMinus E ≤ phiMinus B`.
- Truncation: for every `a`, every `E` sits in a distinguished triangle `E' → E → E'' → E'[1]`
  with `E' ∈ s.interval (Set.Ioi a)` and `E'' ∈ s.interval (Set.Iic a)`, and with no nonzero maps
  from `s.interval (Set.Ioi a)` to `s.interval (Set.Iic a)`.

*Needs:* §0.2; `[IsTriangulated C]` (octahedral axiom) for truncation; Mathlib `Set.OrdConnected`,
`ObjectProperty.extensionProduct`, `ObjectProperty.IsTriangulatedClosed₂`.

### 0.4 The generalised metric on slicings

Define the distance `Slicing.edist s t : ℝ≥0∞` as the infimum of the `ε ≥ 0` such that each `t.P φ`
lies in `s.interval (Set.Icc (φ − ε) (φ + ε))` and each `s.P φ` lies in
`t.interval (Set.Icc (φ − ε) (φ + ε))`, as in `Suggested.lean`. Prove that it equals Bridgeland's
`sup_{E ≠ 0} max (|phiPlus_s E − phiPlus_t E|, |phiMinus_s E − phiMinus_t E|)` (Bridgeland, §6,
Lemma 6.1). Prove also Bayer's Lemma 2.8: the supremum may be taken over semistable objects of `s`
alone. Construct the `EMetricSpace (Slicing C)` instance; `edist s t = 0` gives `s = t` because each
`P(φ)` is contained in the other slicing's `P(φ)`.

API: `edist (s.shift c) s = |c|` for a real `c` when `C` has a nonzero object, where
`(s.shift c).P φ = s.P (φ + c)`.

*Needs:* §§0.2–0.3; Mathlib `EMetricSpace`.

## Layer 1: slicings and bounded t-structures

### 1.1 Bounded t-structures and their hearts

Boundedness of a t-structure `t` is `∀ X, t.bounded X` (Convention 6), used as it is. Prove
Bridgeland's Lemma 3.2 in both directions:

- A bounded t-structure is determined by its heart: two bounded t-structures with the same heart
  are equal (Bridgeland, the paragraph before Lemma 3.2).
- An isomorphism-closed full additive `A` is the heart of a bounded t-structure exactly when
  `Hom(A[k₁], B[k₂]) = 0` for `A, B ∈ A` and `k₁ > k₂`, and every nonzero object has a finite
  filtration by distinguished triangles with factors in `A[k₁], …, A[kₙ]` for integers
  `k₁ > ⋯ > kₙ`.
- The slicing of a bounded heart: `P(n) = A[n − 1]` for `n ∈ ℤ` and `P(φ)` the zero objects for
  `φ ∉ ℤ` is a slicing whose HN filtrations are the cohomology filtrations, with
  `P((0, 1]) = P(1) = A`. This indexing matches Proposition 5.3, where objects of the heart have
  phases in `(0, 1]`.

The heart is abelian by Tau Ceti's `CategoryTheory.Triangulated.TStructure.heartAbelian`, and its
short exact sequences are the distinguished triangles with vertices in the heart
(`CategoryTheory.Triangulated.TStructure.shortExact_iff_exists_distTriang`).

**`K₀` of a bounded heart.** For a bounded t-structure with heart `A` on an essentially small `C`,
prove that the inclusion induces an isomorphism `TauCeti.AbelianK0 A ≃+ TauCeti.TriangulatedK0 C`
(Bridgeland, proof of Proposition 5.3), with inverse `[E] ↦ Σᵢ (−1)ⁱ [Hⁱ(E)]`. For the standard
heart of `DerivedCategory.Bounded A` this agrees with Tau Ceti's
`TauCeti.AbelianK0.boundedDerivedK0Equiv`, and the target includes that comparison.
(GeometryOfNumbersAndQuadraticArithmetic's `stableKHeartComparison` is the ∞-categorical theorem of
the heart for connective K-theory, a different object; this target is about `K₀` of a triangulated
category.)

*Needs:* §0.3; EtaleDualityAndPerverseSheaves §2.1 (the cohomology functors `Hⁱ` of a t-structure);
Mathlib `TStructure`, `TStructure.heart`, `TStructure.bounded`; Tau Ceti `heartAbelian`,
`shortExact_iff_exists_distTriang`, `TriangulatedK0`, `AbelianK0`,
`AbelianK0.boundedDerivedK0Equiv`.

### 1.2 The t-structures of a slicing

For a slicing `s` and `a : ℝ`, construct `s.tStructure a : TStructure C` with
`le 0 = s.interval (Set.Ioi a)` and `ge 0 = s.interval (Set.Iic (a + 1))`, and prove:

- it is bounded (Bridgeland, proof of Proposition 5.3);
- its heart is `s.interval (Set.Ioc a (a + 1))` (Bridgeland, the paragraph after Lemma 3.4;
  `exists_tStructure` in `Suggested.lean` states the existence of such a t-structure);
- `(s.tStructure (a + 1)).le n = (s.tStructure a).le (n − 1)` and
  `(s.tStructure (a + 1)).ge n = (s.tStructure a).ge (n − 1)` for every integer `n`;
- each `P(φ)` with `a < φ ≤ a + 1` lies in the heart `s.interval (Set.Ioc a (a + 1))` and is closed
  under extensions there;
- the truncation triangles of §0.3 at `a` are those of Mathlib's `TStructure.truncLE 0` and
  `TStructure.truncGE 1` for `s.tStructure a`, so they are functorial in `E`.

A slice `P(φ)` of a bare slicing need not be abelian: that needs a central charge (§2.2).

*Needs:* §§0.3, 1.1; Mathlib `TStructure.truncLE`, `TStructure.truncGE`.

**Checks.**
- A slicing whose slices are not abelian. Let `A` be the finite-dimensional representations of the
  quiver `1 → 2`, with `0 → S₂ → P₁ → S₁ → 0` as in the Checks of §2.1, and `C = D^b(A)`. Fix
  `0 < ψ < φ ≤ 1` and put `P(φ + n) = add(P₁[n], S₁[n])`, `P(ψ + n) = add(S₂[n])` for `n ∈ ℤ`,
  and `P` zero elsewhere. Since `Hom(P₁, S₂) = Hom(S₁, S₂) = 0` and negative Ext groups vanish,
  there are no maps from higher to lower phase, and every object, a sum of shifts of `S₁`, `S₂` and
  `P₁`, has an HN filtration; the heart `P((0, 1])` is `A`. The map `P₁ → S₁` between objects of
  `P(φ)` has kernel `S₂ ∈ P(ψ)` in the heart, and inside `add(P₁, S₁)` it is a monomorphism and an
  epimorphism that is not an isomorphism, so `P(φ)` is not abelian. No central charge is compatible
  with this slicing: `Z(P₁) = Z(S₁) + Z(S₂)` cannot hold with phases `φ, φ, ψ`.
- For the slicing of a bounded heart `A` (§1.1), `s.tStructure 0` and `s.tStructure (1/2)` both
  have heart `P(1) = A`, since `(0, 1]` and `(1/2, 3/2]` contain the same single integer, so
  `a ↦ s.tStructure a` is not injective; `s.tStructure 1` has heart `P(2) = A[1]`.

## Layer 2: stability functions and pre-stability conditions

### 2.1 Stability functions on abelian categories

Let `A` be an essentially small abelian category. Define `StabilityFunction A` as an additive map
`Z : AbelianK0 A →+ ℂ` with `Z[E] ∈ ℍ` for nonzero `E` (Convention 9; Bridgeland, Definition 2.1),
the phase `Z.phase E ∈ (0, 1]`, semistability (every nonzero subobject has phase at most that of
`E`; Definition 2.2), and HN filtrations in `A` (Definition 2.3). Prove:

- Semistability can be tested on quotients: `E` is semistable exactly when every nonzero quotient
  has phase at least that of `E`.
- **See-saw.** For a short exact sequence `0 → A → E → B → 0` of nonzero objects, the phases
  satisfy `φ(A) ≤ φ(E) ↔ φ(E) ≤ φ(B)`, and similarly with strict inequalities. The proof is
  convexity of `ℍ`: `Z(E) = Z(A) + Z(B)`.
- A nonzero map between semistable objects forces `φ(source) ≤ φ(target)`; HN filtrations are
  unique when they exist.
- For each `φ ∈ (0, 1]`, the semistable objects of phase `φ`, together with zero, form an abelian
  full subcategory closed under extensions, kernels and cokernels.
- **Bridgeland, Proposition 2.4.** If there is no infinite chain of subobjects
  `⋯ ⊂ Eⱼ₊₁ ⊂ Eⱼ ⊂ ⋯ ⊂ E₁` with `φ(Eⱼ₊₁) > φ(Eⱼ)` for all `j`, and no infinite chain of quotients
  `E₁ ↠ E₂ ↠ ⋯` with `φ(Eⱼ) > φ(Eⱼ₊₁)` for all `j`, then `Z` has the HN property.
- In particular, if every object of `A` is Artinian and Noetherian (Mathlib `IsArtinianObject`,
  `IsNoetherianObject`), every stability function on `A` has the HN property.

This phase-ordered Harder–Narasimhan theory is separate from Tau Ceti's lattice-theoretic
`TauCeti.RankDegree` (`Order/HarderNarasimhan/`), which orders by slope `degree / rank` with a
natural-number rank; phases have no rank and allow phase-one objects of zero imaginary part. No
comparison between the two is part of this roadmap.

*Needs:* Mathlib `Abelian`, `Subobject`, `IsArtinianObject`, `IsNoetherianObject`,
`Complex.arg`; Tau Ceti `AbelianK0`, `AbelianK0.of_shortExact`.

**Checks.**
- On finite-dimensional vector spaces over a field, `Z(V) = i · dim V` is a stability function;
  every nonzero space is semistable of phase `1/2`.
- On the same category, `Z(V) = −dim V` is a stability function with every nonzero space of phase
  `1`; `Z(V) = dim V` is not a stability function, because `dim V > 0` is a positive real and
  `ℍ` excludes the positive real axis.
- For finite-dimensional representations of the quiver `1 → 2` over a field, with simples `S₁`, `S₂`
  and the indecomposable projective `P₁` (an extension `0 → S₂ → P₁ → S₁ → 0`), the stability
  function with `Z(S₁) = −1 + i` and `Z(S₂) = 1 + i` has `φ(S₂) = 1/4 < φ(P₁) = 1/2 < φ(S₁) = 3/4`,
  so `S₂ ⊂ P₁` does not destabilize and `P₁` is semistable; with the values exchanged, `S₂`
  destabilizes `P₁`, whose HN filtration is then `0 ⊂ S₂ ⊂ P₁`.

### 2.2 Pre-stability conditions

Fix `[EssentiallySmall.{w} C]`, `Λ` and `v : TriangulatedK0 C →+ Λ` as in Convention 8. Define
`PreStabilityCondition v` (Bridgeland, Definition 5.1; Bayer, Definition 2.2) as in
`Suggested.lean`: a slicing and `Z : Λ →+ ℂ` with the ray condition. Define the mass
`σ.mass E = Σᵢ |Z(Aᵢ)|` over the HN factors of `E`. Prove:

- `|Z(E)| ≤ σ.mass E`, with equality when `E` is semistable; `σ.mass E = 0` exactly when `E` is
  zero.
- `Z(v[E]) = Σᵢ Z(v[Aᵢ])` over the HN factors.
- The classes `v[E]` of semistable objects generate the image of `v`.
- **Bridgeland, Lemma 5.2.** For a pre-stability condition `σ` and every `φ`, the slice
  `σ.slicing.P φ` is closed under kernels and cokernels in the abelian heart `P((φ − 1, φ])` of
  §1.2, and so is an abelian full subcategory of `C`. The proof uses Bridgeland's Lemma 3.4
  (§0.3) and the ray condition to place kernels and cokernels in `P(φ)`; the structure does not
  depend on the heart chosen. The Check of §1.2 shows that the ray condition is needed.

*Needs:* §§0.2, 0.3, 1.2; Tau Ceti `TriangulatedK0.of`, `TriangulatedK0.of_distTriang`.

### 2.3 Hearts and stability functions

**Bridgeland, Proposition 5.3, with a class map.** Prove the equivalence between:

- pre-stability conditions `σ` with respect to `v`; and
- pairs of a bounded t-structure `t` on `C` with heart `A` and an additive `Z : Λ →+ ℂ` such that
  `Z ∘ v ∘ (AbelianK0 A → TriangulatedK0 C)` is a stability function on `A` with the HN property.

The forward map takes `t = σ.slicing.tStructure 0` with heart `P((0, 1])`; the semistable objects
of the stability function are the nonzero objects of `P(φ)`, `0 < φ ≤ 1`, with the same phase. The
backward map sets `P(φ)` for `φ ∈ (0, 1]` to the semistable objects of phase `φ` together with
zero, extends by the shift axiom, and builds HN filtrations by combining the cohomology filtration
of §1.1 with HN filtrations in the heart. Prove that the two constructions are mutually inverse.

*Needs:* §§1.1, 1.2, 2.1, 2.2.

**Checks.**
- The heart determines a pre-stability condition only together with `Z`: for the standard heart of
  `DerivedCategory.Bounded` of finite-dimensional vector spaces with `Λ = ℤ` (§8.1), the
  stability functions `−dim` and `i · dim` give pre-stability conditions with the same heart and
  different slicings (`k ∈ P(1)` in the first, `k ∈ P(1/2)` in the second).

## Layer 3: the support property, local finiteness and Jordan–Hölder filtrations

### 3.1 The support property

Define `PreStabilityCondition.SupportProperty σ Q` as in `Suggested.lean` (Convention 10), and
`StabilityCondition v`, the type `Stab_Λ(C)`, as pre-stability conditions with the support property
for some `Q` (Bayer, Definition 2.7). Prove:

- **Norm form** (Bayer–Macrì–Stellari, Definition A.2 and Lemma A.4). `σ` has the support property
  for some `Q` exactly when, for some (equivalently every) norm on `Λ_ℝ`, there is `K > 0` with
  `‖v(E)‖ ≤ K |Z(E)|` for every semistable `E`. In one direction take `Q(x) = K² |Z_ℝ(x)|² − ‖x‖²`
  for a Euclidean norm; in the other, use compactness of the unit sphere.
- **Finiteness.** For `σ ∈ Stab_Λ(C)` and `m ≥ 0`, the set of classes `v(E)` of semistable `E` with
  `|Z(E)| ≤ m` is finite, and the nonzero ones have `|Z(E)|` bounded below by a positive constant
  depending only on `σ`.
- **Bounded mass.** For `m ≥ 0`, the set of classes `v(E)` of objects with `σ.mass E ≤ m` is
  finite.

*Needs:* §2.2; Mathlib `QuadraticForm`, `TensorProduct`, `LinearMap.liftBaseChange`, norms on
finite-dimensional real vector spaces.

**Checks.**
- If `v = 0` then `Z ∘ v = 0`, and no pre-stability condition exists on a category with a nonzero
  object: the ray condition forces `Z(E) ≠ 0` for semistable `E`.
- If `Z_ℝ` is injective, for instance `Λ = ℤ` and `Z(1) = i`, every pre-stability condition with
  central charge `Z` has the support property with respect to `Q = |Z_ℝ|²`: negative definiteness
  on `ker Z_ℝ = 0` is vacuous and `Q ≥ 0` everywhere. With `Λ = ℤ²` and `Z(a, b) = i(a + b√2)`,
  `Z_ℝ` has a one-dimensional kernel and `|Z_ℝ|²` no longer works; a `Q` must be negative on that
  line.

### 3.2 Local finiteness

Define `Slicing.IsLocallyFinite` (Bridgeland, Definition 5.7): there is `η ∈ (0, 1/2)` such that for
every `t`, every object of `P((t − η, t + η))` has finite length with respect to the short exact
sequences of the abelian heart `P((t − 1/2, t + 1/2])` all of whose terms lie in `P((t − η, t + η))`
(these are the strict short exact sequences of the quasi-abelian category `P((t − η, t + η))`;
Bridgeland, Lemma 4.3). Prove that every stability condition is locally finite: by §3.1 a chain of
such subobjects has factors whose semistable factors have classes in a finite set and central
charges in a narrow sector, so it is finite.

*Needs:* §§0.3, 1.2, 3.1.

### 3.3 Jordan–Hölder filtrations

First, in any abelian category, `Subobject X` is a modular lattice (Tau Ceti
`CategoryTheory.Subobject.isModularLattice`, on main), so Mathlib's `JordanHolderLattice` instance
for weakly lower modular lattices applies to it, with `IsMaximal` the covering relation. Prove that
`A ⋖ B` exactly when `A < B` and the quotient `B / A` is simple (for `A = ⊥` this is Mathlib's
`subobject_simple_iff_isAtom`), and that `JordanHolderLattice.Iso` of two pairs gives isomorphic
quotients. Deduce that an object that is Artinian and Noetherian has a composition series, any two
of which have the same simple factors up to permutation and isomorphism, and define the multiplicity
of each simple object. For modules of finite length Tau Ceti has these multiplicities already
(`TauCeti.jordanHolderMultiplicity`, at the pin), and on main the length of an object
(`CategoryTheory.length`) and its additivity on short exact sequences
(`CategoryTheory.length_eq_add_of_shortExact`); the targets here are for objects of an abelian
category, and include the comparison with `TauCeti.jordanHolderMultiplicity` for modules of finite
length.

Then, for a stability condition, prove that each `P(φ)` is an abelian category of finite length, so
every semistable object has a Jordan–Hölder filtration in `P(φ)` whose factors are stable, unique
up to permutation and isomorphism. Stable objects are the simple objects of `P(φ)`.

*Needs:* §§1.2, 2.2, 3.2; Mathlib `JordanHolderLattice` and its instance for weakly lower modular
lattices, `CompositionSeries`, `Subobject`, `IsArtinianObject`, `IsNoetherianObject`,
`CategoryTheory.Simple`, `CategoryTheory.subobject_simple_iff_isAtom`; Tau Ceti
`CategoryTheory.Subobject.isModularLattice`, `CategoryTheory.length`,
`CategoryTheory.length_eq_add_of_shortExact`, `TauCeti.jordanHolderMultiplicity`.

### 3.4 Stable objects

Define `σ.IsStable E` as: `E` is a simple object of `P(φ)` for some `φ`. Prove that a stable object
has `End(E)` a division ring (and a division algebra over `k` when `C` is `k`-linear), and that two
stable objects of the same phase are isomorphic or have no nonzero maps between them (Schur's lemma,
Mathlib `CategoryTheory.Simple`).

*Needs:* §3.3; Mathlib `CategoryTheory.Simple`, `CategoryTheory.Linear`.

## Layer 4: the topology on `Stab_Λ(C)`

### 4.1 The space of central charges

Equip `Λ →+ ℂ` with the topology of pointwise convergence (Convention 12; `chargeTopology` in
`Suggested.lean`). Prove that for `Λ` free of finite rank `r`, evaluation on a basis is a
homeomorphism, and a `ℂ`-linear equivalence, to `Fin r → ℂ`; so `Λ →+ ℂ` is a finite-dimensional
complex topological vector space and locally compact. Define the set of central charges with
`Q`-negative definite kernel (`negDefKernelCharges` in `Suggested.lean`), prove it is open, and
prove that `W ↦ W_ℝ` is continuous into `Λ_ℝ →ₗ[ℝ] ℂ` with the topology of pointwise convergence.

*Needs:* Mathlib `Module.finBasis`, `Module.Finite`, `Pi.topologicalSpace`,
`LinearMap.liftBaseChange`.

### 4.2 The topology

Give `StabilityCondition v` the coarsest topology for which `σ ↦ σ.Z` and `σ ↦ σ.slicing` are
continuous, the latter for the topology of `Slicing.edist` (Bayer, §2; the instance in
`Suggested.lean`). Prove:

- **Local injectivity** (Bridgeland, Lemma 6.4): if `σ = (Z, P)` and `τ = (Z, P')` have the same
  central charge and `edist P P' < 1`, then `σ = τ`.
- **Bayer's Lemma 2.9** (with Corollary 2.10): let `σ = (Z, P)` and `τ = (W, P')` be pre-stability
  conditions with `σ` satisfying the support property for the quadratic form `Q`, and let `ε > 0`.
  If `|W(x) − Z(x)| < sin(πε) |Z(x)|` for all nonzero `x ∈ Λ` with `Q(x) ≥ 0`, and either
  `edist P P' < 1/4` or `P((0, 1]) = P'((0, 1])`, then `edist P P' < ε`. Corollary 2.10: a section
  `W ↦ σ_W` of the central charge map over a set of central charges, all of whose values have the
  support property for `Q`, is continuous if its domain is covered by open sets on each of which any
  two of the slicings are at `edist` less than `1/4`.
- **Continuity of phases** (Bridgeland, the paragraph after Proposition 8.1): for each nonzero `E`,
  the functions `σ ↦ phiPlus E` and `σ ↦ phiMinus E` are continuous. The continuity of
  `σ ↦ σ.mass E` uses the mass estimate in the proof of Proposition 8.1 and is proved in §4.3.
- **Closed semistable locus**: for each nonzero `E`, the set of `σ` in which `E` is semistable is
  closed, being the locus `phiPlus E = phiMinus E`.

*Needs:* §§0.4, 2.2, 3.1, 4.1.

### 4.3 Bridgeland's metric

Define the generalised metric of Bridgeland's Proposition 8.1, the supremum over nonzero `E` of

```text
max (|phiMinus_σ E − phiMinus_τ E|, |phiPlus_σ E − phiPlus_τ E|, |log (mass_τ E / mass_σ E)|),
```

and prove:

- it is an extended pseudometric on `StabilityCondition v`, and an extended metric when the image
  of `v` spans `Λ_ℝ`;
- when the image of `v` spans `Λ_ℝ`, its topology is the topology of §4.2 (Bridgeland,
  Proposition 8.1, proved there for `v = id`);
- for every `v`, each open `d`-ball is open in the topology of §4.2 (one half of Bridgeland's
  Proposition 8.1, which needs no spanning hypothesis);
- consequently distances between points of one connected component are finite;
- for each nonzero `E`, `σ ↦ σ.mass E` is continuous in the topology of §4.2 (the mass estimate
  in the proof of Bridgeland's Proposition 8.1).

*Needs:* §§3.1, 4.2.

**Checks.**
- Without the spanning hypothesis `d` is not a metric: for `Λ = ℤ²` and `v` with image `ℤ × 0`,
  two stability conditions with the same slicing whose central charges differ only at `(0, 1)`
  are distinct points at distance zero, and they are separated in the topology of §4.2.

## Layer 5: group actions

### 5.1 The universal cover of `GL⁺(2, ℝ)`

Define `GL2PlusCover` (Bridgeland, proof of Lemma 8.2; Huybrechts, Lemma 2.14) as the group of
pairs `(T, f)` with `T ∈ Matrix.GLPos (Fin 2) ℝ`, acting on `ℂ` through the real basis
`Complex.basisOneI` (`1`, `i`), which fixes the orientation, and `f : ℝ → ℝ` strictly
increasing with `f(φ + 1) = f(φ) + 1`, such that `T · exp(iπφ) ∈ ℝ_{>0} · exp(iπ f(φ))` for every
`φ`; multiplication is componentwise composition. Give it the topology induced from
`GL⁺(2, ℝ) × C(ℝ, ℝ)` with the compact-open topology; the topology and the inverse `(T⁻¹, f⁻¹)` need
the first fact below. Prove:

- every `f` occurring in an element is continuous: by the ray condition `exp(iπ f(φ))` is the
  direction of `T · exp(iπφ)`, which depends continuously on `φ`, so a jump of the increasing
  function `f` would be a positive multiple of `2`, while `f` increases by exactly `1` over every
  interval of length `1`;
- the projection `(T, f) ↦ T` is a surjective continuous homomorphism with kernel the infinite
  cyclic group generated by `(1, φ ↦ φ + 2)`;
- `GL2PlusCover` is a topological group, the projection is a covering map and `GL2PlusCover` is
  simply connected; both groups are locally path-connected and `GL⁺(2, ℝ)` is semilocally simply
  connected (a manifold), so Tau Ceti's `IsCoveringMap.continuousMulEquivUniversalCover` identifies
  it, as a topological group over `GL⁺(2, ℝ)`, with the universal covering group
  `TauCeti.UniversalCover (1 : Matrix.GLPos (Fin 2) ℝ)` (RepresentationTheory/LieGroups §5.1); the
  pair model is kept because the action of §5.2 uses `f`;
- `λ ↦ (exp(−iπλ), φ ↦ φ − Re λ)` is an injective continuous homomorphism `ℂ → GL2PlusCover`,
  where `exp(−iπλ)` is the matrix of complex multiplication in the basis `Complex.basisOneI`.

*Needs:* RepresentationTheory/LieGroups §5.1; Mathlib `Matrix.GLPos`, `Complex.basisOneI`,
`IsCoveringMap`, `SimplyConnectedSpace`, `ContinuousMap`; Tau Ceti `TauCeti.UniversalCover`,
`IsCoveringMap.continuousMulEquivUniversalCover`.

**Checks.**
- `(1, φ ↦ φ + 1)` is not an element: `exp(iπ(φ + 1)) = −exp(iπφ)` is not a positive multiple of
  `exp(iπφ)`. `(−1, φ ↦ φ + 1)` is an element, and it is the image of `λ = −1`.

### 5.2 The action on stability conditions

Construct the left action of `GL2PlusCover` on `PreStabilityCondition v` of Convention 11 (Bayer,
Proposition 2.3), and prove that it preserves the support property with the same `Q`, so that it
restricts to `StabilityCondition v`, that the restricted action is continuous, and that it preserves
the semistable objects, relabelling their phases. Construct the induced actions of `ℂ` on both types
(`exists_complexAddAction` in `Suggested.lean` for stability conditions) and prove their formulas
for `Z` and `P`. Neither the action of `GL2PlusCover` nor that of `ℂ` needs `[IsTriangulated C]` or
that `Λ` be free of finite rank: an element of `GL2PlusCover` relabels the slices and composes `Z`
with a real-linear automorphism of `ℂ`, so the Harder–Narasimhan filtrations are the same, the
kernel of `Z_ℝ` is the same, and the same `Q` works. For the action of `ℂ`, `l` sends the slice
`P(φ + Re l)`, whose central charges lie on `ℝ_{>0} · exp(iπ(φ + Re l))`, to phase `φ`.

**Autoequivalences.** For a triangulated autoequivalence `Φ : C ≌ C` (with `CommShift ℤ` and
`IsTriangulated` functors) and an additive automorphism `g : Λ ≃+ Λ` with
`v ∘ TriangulatedK0.mapEquiv Φ = g ∘ v`, define `(Φ, g) · (Z, P) = (Z ∘ g⁻¹, φ ↦ Φ(P(φ)))` on
`PreStabilityCondition v` (Bridgeland, Lemma 8.2 and its proof), where `Φ(P(φ))` is the essential
image (Mathlib's `ObjectProperty.map`). Prove that it preserves the support property, with
`Q ∘ g_ℝ⁻¹`, that it is compatible with composition of pairs and with isomorphisms of functors, that
it is an isometry for the metric of §4.3, and that it commutes with the action of `GL2PlusCover`.

*Needs:* §§2.2, 3.1, 4.2, 4.3, 5.1; Mathlib `ObjectProperty.map`, `Functor.IsTriangulated`; Tau Ceti
`TriangulatedK0.map`, `TriangulatedK0.mapEquiv`, `TriangulatedK0.of_shift_one`.

**Checks.**
- The shift: `Φ = [1]` is compatible with `g = −1`, since `[E[1]] = −[E]` in `K₀`
  (`TauCeti.TriangulatedK0.of_shift_one`), and `([1], −1) · σ = 1 · σ` for the action of `1 ∈ ℂ`:
  both have central charge `−Z` and slicing `φ ↦ P(φ)[1] = P(φ + 1)`.
- `2 · σ` has central charge `Z` and slicing `φ ↦ P(φ + 2) = P(φ)[2]`; it differs from `σ` as soon
  as `C` has a nonzero object, so the action of `ℂ` does not factor through `exp(−iπλ)`.

## Layer 6: the deformation theorem

### 6.1 Local homeomorphism and the effective form

Prove:

- **Bridgeland's deformation theorem** (`isLocalHomeomorph_Z`; Bridgeland, Theorem 1.2; in the
  support-property form, Bayer, Theorem 1.2): `σ ↦ σ.Z` is a local homeomorphism
  `Stab_Λ(C) → (Λ →+ ℂ)`.
- **The effective form** (`isCoveringMap_Z_restrict`; Bayer–Macrì–Stellari, Proposition A.5; Bayer,
  Theorem 1.2): if `σ` has the support property for `Q`, `U` is the connected component of `σ.Z` in
  the open set of central charges with `Q`-negative definite kernel, and `𝒰` is the connected
  component of `σ` in the preimage of `U`, then every point of `𝒰` has the support property for the
  same `Q`, and `Z` restricts to a covering map `𝒰 → U`.
- **Path lifting**: let `σ` have the support property for `Q`. A continuous path `Z_t`,
  `t ∈ [0, 1]`, starting at `σ.Z`, along which `Q` stays negative definite on `ker Z_t`, lifts
  uniquely to a continuous path `σ_t` with `σ_0 = σ` (Bayer, Theorem 1.2).

The route is Bayer's. For a variation `W = Z + u ∘ p` of the real part of the central charge with
`‖u‖ < 1` for the norm of `−Q` on `ker Z`, after replacing `Z` by a `GL⁺(2, ℝ)`-translate (Bayer,
Lemmas 4.2 and 5.1), keep the heart `P((0, 1])`, build the HN filtrations of `W` on it through the
HN polygon (Bayer, §3), and prove that the resulting stability function has the HN property and the
support property for `Q` (Bayer, §§4–6). Obtain imaginary variations, and then a lift of every `W`
in the component `U` of the second bullet, through the action of `GL2PlusCover` on pre-stability
conditions (Bayer, proof of Theorem 1.2, with Lemma 4.4), after reducing to Bayer's Assumption 4.1
(Bayer, §7). Conclude with the local injectivity of §4.2 and Bayer's Corollary 2.10. Both theorems
need `Λ` finitely generated but not free: torsion in `Λ` is invisible to `Λ →+ ℂ` and to `Λ_ℝ`.

*Needs:* §§2.3, 3.1, 4.2, 5.1, 5.2 (the action of `GL2PlusCover` on `PreStabilityCondition v`);
Mathlib `IsLocalHomeomorph`, `IsCoveringMap`, `connectedComponentIn`.

### 6.2 The complex manifold

With `r = Module.finrank ℤ Λ` and `e : (Λ →+ ℂ) ≃ (Fin r → ℂ)` evaluation on `Module.finBasis ℤ Λ`
(a homeomorphism by §4.1), take the charted space `ChartedSpace (Fin r → ℂ) (StabilityCondition v)`
pulled back along the local homeomorphism `e ∘ Z` of §6.1 by Tau Ceti's
`IsLocalHomeomorph.chartedSpaceComap`, whose charts are `e` composed with the local inverses of `Z`;
`IsManifold 𝓘(ℂ, Fin r → ℂ) ⊤` is `IsLocalHomeomorph.isManifold_chartedSpaceComap`, and `e ∘ Z` is a
local diffeomorphism by `IsLocalHomeomorph.isLocalDiffeomorph_chartedSpaceComap`. No norm is
installed on `Λ →+ ℂ` itself (Convention 12). Hence every connected component of `Stab_Λ(C)` is a
complex manifold of dimension `r`, and `e ∘ Z` is a local biholomorphism onto open subsets of
`Fin r → ℂ`.

*Needs:* §§4.1, 6.1; Mathlib `ChartedSpace`, `IsManifold`, `modelWithCornersSelf`,
`Module.finBasis`; Tau Ceti `IsLocalHomeomorph.chartedSpaceComap`,
`IsLocalHomeomorph.isManifold_chartedSpaceComap`,
`IsLocalHomeomorph.isLocalDiffeomorph_chartedSpaceComap`.

## Layer 7: torsion pairs, tilting and walls

### 7.1 Torsion pairs and the Happel–Reiten–Smalø tilt

Torsion theories with torsion sequences, and the tilt of a t-structure along a torsion theory of its
heart, are EtaleDualityAndPerverseSheaves §2.3 (*Abstract intermediate extension and torsion
tilting*): for a t-structure `t` with heart `A` and a torsion theory `(T, F)` of `A`
(`Hom(T, F) = 0` and a torsion sequence `0 → E_T → E → E_F → 0` for every `E`), the tilt `t⁺` has
`t⁺.le 0 = {X ∈ t.le 1 : H¹X ∈ T}`, `t⁺.ge 0 = {X ∈ t.ge 0 : H⁰X ∈ F}`, and its heart carries the
torsion theory `(F, T[−1])`. This roadmap uses that tilt and adds:

- **Mathlib's torsion theories.** Mathlib's `CategoryTheory.Abelian.TorsionTheory T F` asks only
  that `T` and `F` be each other's orthogonals. Prove that a torsion theory of
  EtaleDualityAndPerverseSheaves §2.3 is a `TorsionTheory` in Mathlib's sense, and that a
  `TorsionTheory` with torsion sequences for every object is one of §2.3 (Huybrechts, Definition
  1.10).
- **Uniqueness and adjoints.** The torsion sequence of an object is unique up to unique isomorphism,
  and `T ↪ A` has a right adjoint and `F ↪ A` a left adjoint. The closure of `T` under quotients and
  extensions, and of `F` under subobjects and extensions, is Mathlib's (the instances for
  `IsTorsionClass` and `IsTorsionFreeClass`).
- **The heart `A♯`.** Write `A♯` for the heart of `t⁺` shifted by `[1]`. Prove that `E ∈ A♯` exactly
  when `E` sits in a distinguished triangle `F[1] → E → T → F[2]` with `F ∈ F` and `T ∈ T`, exactly
  when `H⁰(E) ∈ T`, `H⁻¹(E) ∈ F` and `Hⁱ(E) = 0` otherwise (Happel–Reiten–Smalø, Chapter I,
  Proposition 2.1; Huybrechts, §1.4, the second to fourth paragraphs), and that `(F[1], T)` is a
  torsion theory of `A♯`.
- **Boundedness.** If `t` is bounded, so is `t⁺`, and so `A♯` is the heart of a bounded t-structure
  (Huybrechts, Proposition 1.17 for `D^b(A)` and the sentence after it for a general heart).

*Needs:* §1.1; EtaleDualityAndPerverseSheaves §§2.1, 2.3; Mathlib
`CategoryTheory.Abelian.TorsionTheory`, `CategoryTheory.Abelian.IsTorsionClass`,
`CategoryTheory.Abelian.IsTorsionFreeClass`.

**Checks.**
- `F = 0` gives `A♯ = A`, and `T = 0` gives `A♯ = A[1]`, matching the Checks of
  EtaleDualityAndPerverseSheaves §2.3 (`T = 0` gives `t⁺ = t`; `F = 0` gives `t` shifted by one).

### 7.2 Tilting stability conditions

For a pre-stability condition with heart `P((0, 1])` and `b ∈ (0, 1)`, prove that
`(P((b, 1]), P((0, b]))` is a torsion pair in `P((0, 1])`, and that the heart `A♯` of its tilt is
`P((b, b + 1])`, the heart of the rotated condition `b · σ` for the action of `ℂ`: since
`(b · σ).slicing.P φ = σ.slicing.P (φ + b)`, `((b · σ).slicing.tStructure 0)` has heart
`σ.slicing.interval (Set.Ioc b (b + 1))`. These statements are made for pre-stability conditions and
hold for stability conditions by restriction.

*Needs:* §§1.2, 5.2, 7.1.

### 7.3 Walls and chambers

Say a set `S` of objects has *bounded mass* on a connected component `Σ` of `Stab_Λ(C)` if
`sup_{E ∈ S} σ.mass E < ∞` for some `σ ∈ Σ`; prove that it then holds at every point of `Σ`
(Bridgeland, *K3 surfaces*, Definition 9.1, using §4.3). Prove:

- **Finitely many classes** (Bridgeland, *K3 surfaces*, Lemma 9.2, with §3.1 in place of the K3
  lattice): if `S` has bounded mass on `Σ`, the set `{v(E) : E ∈ S}` is finite.
- **Walls** (Bridgeland, *K3 surfaces*, Proposition 9.3 and its proof). Let `S` have bounded mass on
  `Σ` and let `B ⊆ Σ` be compact. There is a finite set `Γ` of pairs `(a, b)` in `Λ`, linearly
  independent in `Λ_ℝ`, such that, with `W_{a,b} = {σ ∈ Σ : σ.Z a = r · σ.Z b for some r > 0}`,
  every connected component `𝒞` of `B \ ⋃_{(a,b) ∈ Γ} W_{a,b}` has the following property: if
  `E ∈ S` is semistable at some point of `𝒞`, it is semistable at every point of `𝒞`; if moreover
  `v(E)` is primitive in `Λ`, it is stable at every point of `𝒞`. Bridgeland's proof that the
  semistable locus of `E` is open in `𝒞` uses a metric ball inside `𝒞`, which need not exist when
  `B` has empty interior. Argue instead at a point `σ ∈ 𝒞` where `E` is semistable of
  phase `φ`: the subobjects of `E` in `P((φ − 1/2, φ + 1/2])` that can destabilise it near `σ` have
  classes in a finite set (first bullet), and for each such class `a` not proportional to `v(E)`
  one has `Im(σ.Z a / σ.Z (v(E))) < 0`, since `σ` is on no wall; by continuity of `Z` this persists
  on a neighbourhood of `σ`.
- **The walls are thin**: the image of `W_{a,b}` under `Z` lies in the real hypersurface
  `{W : Im(W(a) · conj W(b)) = 0}` of `Λ →+ ℂ`, which has empty interior when `a` and `b` are
  linearly independent in `Λ_ℝ`.

*Needs:* §§3.1, 3.3, 3.4, 4.2, 4.3.

## Layer 8: worked examples

### 8.1 Finite-dimensional vector spaces

Let `k` be a field with `[Small.{v} k]` in the universe conventions of Tau Ceti's
`TauCeti.AbelianK0.finrankEquiv` (stated there for a division ring), `A = FGModuleCat k` with its
abelian structure and a choice of `[HasDerivedCategory A]`, `C = DerivedCategory.Bounded A` with
Mathlib's standard t-structure, and `Λ = ℤ`. First prove that `DerivedCategory.Bounded A` is
essentially small (every object is isomorphic to a finite sum of shifts of `k`), which
`TriangulatedK0` and `TauCeti.AbelianK0.boundedDerivedK0Equiv` require. Take `v` the composite of
`(AbelianK0.boundedDerivedK0Equiv A).symm` with `TauCeti.AbelianK0.finrankEquiv`. Prove:

- the stability function `i · dim` on the standard heart gives `σ₀ ∈ Stab_ℤ(C)`, in which `k[n]`
  is semistable of phase `1/2 + n` and `Z(k[n]) = (−1)ⁿ i`;
- every stability condition on `C` is `λ · σ₀` for a unique `λ ∈ ℂ` (every object is a finite sum of
  shifts of `k`, so `k` is semistable in every stability condition, and its phase and `|Z(k)|`
  determine `λ`), so the action of `ℂ` is free and transitive and `λ ↦ λ · σ₀` is a homeomorphism
  `ℂ ≃ₜ Stab_ℤ(C)`;
- under this homeomorphism `Z` is `λ ↦ exp(−iπλ) · i`, a universal covering of `ℂ^×` and a local
  homeomorphism that is not injective.

`exists_homeomorph_stabilityCondition_fgModuleCat` in `Suggested.lean` states the homeomorphism of
the second bullet with the formula of the third, taking essential smallness as a hypothesis.

*Needs:* §§2.3, 3.1, 4.2, 5.2, 6.1; Mathlib `HasDerivedCategory`, `DerivedCategory.Bounded`,
`FGModuleCat`, `EssentiallySmall`; Tau Ceti `TriangulatedK0`, `AbelianK0.boundedDerivedK0Equiv`,
`AbelianK0.finrankEquiv`.

### 8.2 Finite-length hearts

Let `A` be an essentially small abelian category in which every object is Artinian and Noetherian
and which has finitely many isomorphism classes of simple objects `S₁, …, Sₙ`, and let `t` be a
bounded t-structure on an essentially small `C` with heart `A` (for instance the standard heart of
`DerivedCategory.Bounded` of finite-dimensional modules over a finite-dimensional algebra;
Bridgeland, Example 5.5). Prove that the Jordan–Hölder multiplicities of §3.3 induce an isomorphism
`AbelianK0 A ≃+ (Fin n → ℤ)` sending `[Sᵢ]` to the `i`-th basis vector; this is the abelian-category
form of Tau Ceti's `TauCeti.simpleClassBasis` for modules over an Artinian ring
(GrothendieckEulerForms §4.1), which it recovers for `FGModuleCat R` with `R` Artinian through
`TauCeti.finiteModulesExactStructure_eq_abelian`. Take `Λ = Fin n → ℤ` and `v` the composite of the
isomorphism `TriangulatedK0 C ≃+ AbelianK0 A` of §1.1 with it. Prove that every choice `Z(Sᵢ) ∈ ℍ`
gives a stability condition with heart `A`, that `σ ↦ (Z(Sᵢ))ᵢ` is a bijection from the stability
conditions with heart `A` onto `ℍⁿ`, and that it restricts to a homeomorphism from the open subset
where every `Z(Sᵢ)` has positive imaginary part onto the `n`-th power of the open upper half-plane.
The support property holds because the finitely many `Z(Sᵢ)` lie in `ℍ`, so the cone they generate
contains no line and `|Σ nᵢ Z(Sᵢ)| ≥ c · Σ nᵢ` for some `c > 0` and all `nᵢ ≥ 0`.

*Needs:* §§1.1, 2.1, 2.3, 3.1, 3.3, 4.2; Tau Ceti `AbelianK0.lift`, `TauCeti.simpleClassBasis`,
`TauCeti.finiteModulesExactStructure_eq_abelian`.

**Checks.**
- For the quiver `1 → 2` of §2.1, the stability conditions with `Z(S₁) = −1 + i, Z(S₂) = 1 + i` and
  with the values exchanged are not joined inside any chamber for `S = {P₁}`: `P₁` is semistable in
  the first and not in the second, and any path between them in the heart-`A` locus crosses the wall
  `W_{[S₁],[S₂]}` where `Z(S₁)` and `Z(S₂)` have the same phase.

## Downstream consumers

- ZigzagPreprojective §8.2 builds Seidel–Thomas twists in a DG enhancement, to which §5.2 applies:
  the twist along a spherical object is a triangulated autoequivalence (Seidel–Thomas, Proposition
  2.10), so, once that is proved, it acts on `Stab_Λ` for any compatible class map.
- A future roadmap on stability conditions on smooth projective varieties (curves, surfaces, K3
  surfaces) would use every layer here; see "Beyond this roadmap".

## Scope and ownership

This roadmap owns: Harder–Narasimhan filtrations, slicings, interval subcategories and the slicing
metric (Layer 0); bounded t-structures, Bridgeland's Lemma 3.2, the `K₀` of a bounded heart, and the
t-structures of a slicing (Layer 1); stability functions on abelian categories, phase-ordered HN
filtrations, pre-stability conditions with a class map and Bridgeland's Proposition 5.3 (Layer 2);
the support property, local finiteness, Jordan–Hölder filtrations and stable objects (Layer 3); the
topology on `Hom(Λ, ℂ)` and on `Stab_Λ(C)`, local injectivity, continuity of phases and masses and
Bridgeland's metric (Layer 4); the pair model `GL2PlusCover` of the universal cover of `GL⁺(2, ℝ)`
and the actions of it, of `ℂ` and of autoequivalences (Layer 5); the deformation theorem in
Bridgeland's and in the effective form and the complex-manifold structure on `Stab_Λ(C)` (Layer 6);
the comparison of torsion theories with Mathlib's `TorsionTheory`, the uniqueness of torsion
sequences and their adjoints, the heart `A♯` of a tilt and the boundedness of the tilt, tilting
stability conditions, and walls and chambers for sets of bounded mass (Layer 7); and the examples of
Layer 8.

Not owned here: t-structures, hearts and their abelian structure, and triangulated and abelian `K₀`
(Mathlib and Tau Ceti, as listed below); torsion theories with torsion sequences and the tilt of a
t-structure along a torsion theory (EtaleDualityAndPerverseSheaves §2.3); spherical twists
(ZigzagPreprojective); the universal covering group of a connected Lie group
(RepresentationTheory/LieGroups §5.1, implemented in Tau Ceti for topological groups) and smooth
structures pulled back along local homeomorphisms (Tau Ceti, cited by DifferentialGeometry);
scattering diagrams (ScatteringDiagrams); slope Harder–Narasimhan filtrations in lattices (Tau Ceti
`Order/HarderNarasimhan/`); and every geometric construction of stability conditions (see "Beyond
this roadmap").

**Already in the library.** No target above is in Tau Ceti as stated. Tau Ceti has these inputs,
each cited where it is used: the modularity of `Subobject X` and the length of an object (on main;
§3.3); the module cases of §§3.3 and 8.2 (`TauCeti.jordanHolderMultiplicity`,
`TauCeti.simpleClassBasis`); the universal covering group (§5.1); and smooth structures pulled back
along local homeomorphisms (§6.2). The declarations under "From Tau Ceti" are on Tau Ceti's main
branch, and its preamble says which are absent at this repository's pin; the sections cited from
EtaleDualityAndPerverseSheaves (§§2.1, 2.3) are that roadmap's targets and are not in Tau Ceti.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Pretriangulated`, `CategoryTheory.IsTriangulated`, `CategoryTheory.HasShift`,
  `CategoryTheory.Pretriangulated.Triangle.mk`,
  `CategoryTheory.Pretriangulated.distinguishedTriangles` (notation `distTriang C`),
  `CategoryTheory.Functor.CommShift`, `CategoryTheory.Functor.IsTriangulated`: pretriangulated and
  triangulated categories and triangulated functors.
- `CategoryTheory.ObjectProperty`, `ObjectProperty.FullSubcategory`,
  `ObjectProperty.IsClosedUnderIsomorphisms`, `ObjectProperty.ContainsZero`,
  `ObjectProperty.IsTriangulatedClosed₂`, `ObjectProperty.extensionProduct`, `ObjectProperty.map`:
  subcategories as object properties, closure under extensions in distinguished triangles, and
  essential images.
- `CategoryTheory.Triangulated.TStructure` with `le`, `ge`, `IsLE`, `IsGE`, `heart`, `bounded`,
  `TStructure.Heart`, `TStructure.ιHeart`, `TStructure.truncLE`, `TStructure.truncGE`:
  t-structures, hearts and truncation functors.
- `HasDerivedCategory`, `DerivedCategory`, `DerivedCategory.Bounded` with
  `DerivedCategory.TStructure.t.onBounded` (`TStructure.onBounded`): derived categories and their
  standard t-structure.
- `CategoryTheory.Abelian.TorsionTheory`, `CategoryTheory.Abelian.IsTorsionClass`,
  `CategoryTheory.Abelian.IsTorsionFreeClass`: torsion theories by orthogonality.
- `JordanHolderLattice`, `CompositionSeries`: the Jordan–Hölder theorem for lattices.
- `CategoryTheory.Abelian`, `CategoryTheory.Subobject`, `CategoryTheory.IsArtinianObject`,
  `CategoryTheory.IsNoetherianObject`, `CategoryTheory.Simple`,
  `CategoryTheory.subobject_simple_iff_isAtom`, `CategoryTheory.Linear`, `FGModuleCat`.
- `Complex.exp`, `Complex.arg`, `QuadraticForm`, `TensorProduct`, `LinearMap.liftBaseChange`,
  `AddMonoidHom.toIntLinearMap`, `Module.Free`, `Module.Finite`, `Module.finBasis`,
  `Module.finrank`, `Complex.basisOneI`, `EssentiallySmall`.
- `Set.OrdConnected`, `Pi.topologicalSpace`, `EMetricSpace`, `IsLocalHomeomorph`, `IsCoveringMap`,
  `connectedComponentIn`, `SimplyConnectedSpace`, `ContinuousMap` with the compact-open topology,
  `ChartedSpace`, `IsManifold`, `modelWithCornersSelf`, `Matrix.GLPos`.

### From EtaleDualityAndPerverseSheaves

- §2.1 (*The abstract heart and its cohomology*): the cohomology functors `H⁰_t` and
  `Hⁱ_t(X) = H⁰_t(X[i])` of a t-structure, valued in its abelian heart, with the long exact
  sequence of a distinguished triangle and the detection of bounded objects by their cohomology.
- §2.3 (*Abstract intermediate extension and torsion tilting*): torsion theories on an abelian
  category with torsion sequences; the tilt `t⁺` of a t-structure along a torsion theory of its
  heart, with `t⁺.le 0` and `t⁺.ge 0` as above, the torsion theory `(F, T[−1])` of its heart, and
  its Checks.

### From RepresentationTheory/LieGroups

- §5.1 (*Simply-connected covers*): the universal covering group `TauCeti.UniversalCover (1 : G)` of
  a connected Lie group, implemented in Tau Ceti for topological groups (below); this roadmap's §5.1
  identifies `GL2PlusCover` with it.

### From Tau Ceti

Paths are under `TauCeti/` on `main`. At the roadmap repository's pin, triangulated `K₀` is the
single module `CategoryTheory/GrothendieckGroup/Triangulated.lean`, and the abelian-heart file
`CategoryTheory/Triangulated/TStructure/Heart.lean`, the modular-lattice file
`CategoryTheory/Abelian/Subobject/Modular.lean`, the length files
`CategoryTheory/Subobject/Length.lean` and `CategoryTheory/Abelian/Length.lean`, and
`TauCeti.RankDegree` (`Order/HarderNarasimhan/Basic.lean`) do not exist; they are on `main`.

- *Triangulated `K₀`* (`CategoryTheory/GrothendieckGroup/Triangulated/Basic.lean`):
  `TauCeti.TriangulatedK0` for an essentially small pretriangulated category, with
  `TriangulatedK0.of`, `of_distTriang`, `of_shift_one`, `of_shift`, `hom_ext`, `lift`,
  `TriangulatedK0.map` and `TriangulatedK0.mapEquiv` for triangulated functors and equivalences.
- *Abelian `K₀`* (`CategoryTheory/GrothendieckGroup/Abelian.lean`): `TauCeti.AbelianK0`,
  `AbelianK0.of`, `AbelianK0.of_shortExact`, `AbelianK0.lift`.
- *Finite-dimensional vector spaces*
  (`CategoryTheory/GrothendieckGroup/FiniteDimensionalVectorSpace.lean`):
  `TauCeti.AbelianK0.finrankEquiv`.
- *Derived `K₀`* (`CategoryTheory/GrothendieckGroup/Derived/Basic.lean`):
  `TauCeti.AbelianK0.boundedDerivedK0Equiv`.
- *Modular subobject lattices* (`CategoryTheory/Abelian/Subobject/Modular.lean`):
  `CategoryTheory.Subobject.isModularLattice`.
- *Length of an object* (`CategoryTheory/Subobject/Length.lean`): `CategoryTheory.length`; its
  additivity (`CategoryTheory/Abelian/Length.lean`): `CategoryTheory.length_eq_add_of_shortExact`.
- *Jordan–Hölder multiplicities of modules* (`RingTheory/CompositionSeries/Multiplicity.lean`):
  `TauCeti.jordanHolderMultiplicity`.
- *Simple classes of modules* (`RepresentationTheory/GrothendieckGroup/SimpleBasis.lean`):
  `TauCeti.simpleClassBasis`; its comparison with the abelian exact structure
  (`Algebra/Category/ModuleCat/CartanMap/Basic.lean`):
  `TauCeti.finiteModulesExactStructure_eq_abelian`.
- *Universal covering groups* (`AlgebraicTopology/UniversalCover/Group.lean`):
  `TauCeti.UniversalCover` with its group structure, `TauCeti.UniversalCover.projHom`,
  `IsCoveringMap.continuousMulEquivUniversalCover`.
- *Charted spaces pulled back along local homeomorphisms*
  (`Geometry/Manifold/Instances/Comap.lean`): `IsLocalHomeomorph.chartedSpaceComap`,
  `IsLocalHomeomorph.isManifold_chartedSpaceComap`,
  `IsLocalHomeomorph.isLocalDiffeomorph_chartedSpaceComap`.
- *Abelian heart* (`CategoryTheory/Triangulated/TStructure/Heart.lean`):
  `CategoryTheory.Triangulated.TStructure.heartAbelian`,
  `CategoryTheory.Triangulated.TStructure.instAbelianHeartFullSubcategory`,
  `CategoryTheory.Triangulated.TStructure.shortExact_iff_exists_distTriang`.

## Beyond this roadmap

*This section is a roadmap for future roadmaps. Contributors must not implement anything in it
under this roadmap.*

- **Geometric stability conditions.** Stability conditions on the bounded derived category of
  coherent sheaves of a smooth projective curve (Bridgeland, Theorem 9.1 for genus one; Macrì,
  *Stability conditions on curves*, for higher genus), on surfaces by tilting `Coh(X)` (Bridgeland,
  *K3 surfaces*; Arcara–Bertram, *Bridgeland-stable moduli spaces for K-trivial surfaces*), the
  distinguished component of `Stab(X)` of a K3 surface and its covering of the period domain, and
  the action of spherical twists on it. These need coherent cohomology and Riemann–Roch from
  SchemeAndStackFoundations and K3Surfaces, and the Bogomolov–Gieseker inequality, which no roadmap
  states.
- **Stokes data and wall-crossing.** Bridgeland–Toledano Laredo's description of wall-crossing for
  Joyce invariants as the Stokes data of a family of irregular connections on `ℙ¹` parametrized by
  `Stab(C)`, the Kontsevich–Soibelman wall-crossing formula, and the comparison with scattering
  diagrams. These need Hall algebras, Joyce invariants and irregular connections, none of which this
  roadmap supplies.

## Provenance

The roadmap author's repository
[derived-alg-geo-lean](https://github.com/chris-dare-dev/derived-alg-geo-lean) (MIT/Apache-2.0)
formalizes much of Layers 0–6 against Lean and Mathlib v4.35.0, with Bridgeland's original
locally-finite definition and his subspace `V(Σ)` in place of the support property. It is a cited
source, not the specification. The relevant directories are
`DerivedAlgGeo/CategoryTheory/Triangulated/StabilityCondition/` (slicings, the deformation theorem,
the metric, the group actions, walls) and `DerivedAlgGeo/CategoryTheory/Triangulated/TStructure/`.

## References

- Tom Bridgeland, [*Stability conditions on triangulated
  categories*](https://arxiv.org/abs/math/0212237), Annals of Mathematics 166 (2007), 317–345:
  Definitions 2.1–2.3, Proposition 2.4, Lemma 3.2 and the paragraph before it, Definition 3.3 and
  the paragraph after it, Lemma 3.4 and the paragraphs before and after it, Lemma 4.3, Definition
  5.1, Lemma 5.2, Proposition 5.3 and its proof, Example 5.5, Definition 5.7, §6 with Lemmas 6.1 and
  6.4, Theorem 1.2 (proved in §7), Proposition 8.1, its proof and the paragraph after it, Lemma 8.2
  and its proof, Theorem 9.1.
- Tom Bridgeland, [*Stability conditions on K3 surfaces*](https://arxiv.org/abs/math/0307164), Duke
  Mathematical Journal 141 (2008), 241–291: Definition 9.1, Lemma 9.2, Proposition 9.3 and its
  proof.
- Arend Bayer, [*A short proof of the deformation property of Bridgeland stability
  conditions*](https://arxiv.org/abs/1606.02169), Mathematische Annalen 375 (2019), 1597–1613:
  Definition 1.1, Theorem 1.2 and its proof, §2 (Definitions 2.1, 2.2 and 2.7, Proposition 2.3,
  Lemmas 2.8–2.9, Corollary 2.10), Assumption 4.1, Lemmas 4.2, 4.4 and 5.1, §§3–7.
- Arend Bayer, Emanuele Macrì and Paolo Stellari, [*The space of stability conditions on abelian
  threefolds, and on some Calabi-Yau threefolds*](https://arxiv.org/abs/1410.1585), Inventiones
  Mathematicae 206 (2016), 869–933: Appendix A, Definitions A.2–A.3, Lemma A.4, Proposition A.5.
- Maxim Kontsevich and Yan Soibelman, [*Stability structures, motivic Donaldson-Thomas invariants
  and cluster transformations*](https://arxiv.org/abs/0811.2435) (2008), §§1.2 and 2.1: the
  support property.
- Daniel Huybrechts, [*Introduction to stability conditions*](https://arxiv.org/abs/1111.1745), in
  *Moduli Spaces*, LMS Lecture Note Series 411 (2014): Definition 1.10, §1.4 (the second to fourth
  paragraphs), Proposition 1.17 and the sentence after it, Lemma 2.14.
- Dieter Happel, Idun Reiten and Sverre O. Smalø, *Tilting in abelian categories and quasitilted
  algebras*, Memoirs of the AMS 120 (1996), no. 575, Chapter I, Proposition 2.1.
- Paul Seidel and Richard Thomas, [*Braid group actions on derived categories of coherent
  sheaves*](https://arxiv.org/abs/math/0001043), Duke Mathematical Journal 108 (2001), 37–108:
  Proposition 2.10, cited in "Downstream consumers".
- Emanuele Macrì, [*Stability conditions on curves*](https://arxiv.org/abs/0705.3794),
  Mathematical Research Letters 14 (2007), 657–672: cited in "Beyond this roadmap" only.
- Daniele Arcara and Aaron Bertram, [*Bridgeland-stable moduli spaces for K-trivial
  surfaces*](https://arxiv.org/abs/0708.2247), with an appendix by Max Lieblich, Journal of the
  European Mathematical Society 15 (2013), 1–38: cited in "Beyond this roadmap" only.
- Tom Bridgeland and Valerio Toledano Laredo, [*Stability conditions and Stokes
  factors*](https://arxiv.org/abs/0801.3974), Inventiones Mathematicae 187 (2012), 61–98: cited in
  "Beyond this roadmap" only.
