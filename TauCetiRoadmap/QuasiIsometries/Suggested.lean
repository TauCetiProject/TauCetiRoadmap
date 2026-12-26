module

import Mathlib
import TauCeti.Topology.MetricSpace.Length

/-!
# QuasiIsometries: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; the forms are suggestions.

CoarseGeometryOfGroupsDictionary owns quasi-isometries, word metrics, the Cayley-graph distance,
the change of finite generating families, and metrically proper and cobounded actions. The
definitions of these notions here are the forms of the README that the theorems below need, with
constants in `ℝ≥0` and quasi-dense range in place of a coarse inverse; the theorems about them that
the dictionary states are not repeated.

Stated here: the definitions of quasi-isometric embeddings and quasi-isometries (§§1.1, 1.3–1.5);
chains and coarsely geodesic spaces (§2.1); change of generators for families of any size with
uniformly bounded lengths (§3.3); Lipschitz maps out of a group (§3.4); metrically proper and
cobounded actions, the Milnor–Schwarz lemma and its topological form (§§4.1–4.4); quasi-isometry
of groups (§5.1); finite-index subgroups and finite kernels (§5.2); `ℤⁿ` in Euclidean space
(§5.3); free groups of rank at least `2` (§5.4).

The type synonym `Group.Generators.WithWordMetric` (§3.1) is not defined here, and neither Mathlib
nor Tau Ceti has it at the pins. A statement that a given map out of or into a word metric is
Lipschitz or a quasi-isometry is given as inequalities between word lengths and distances, which
is what it unfolds to; the additive constant of the lower bound is a free one in place of `c * b`,
which is the same for existentially quantified constants. The relation `Group.QuasiIsometric`
(§5.1) is stated with the metric of Mathlib's definition `Group.Generators.normedGroup` passed
explicitly; that metric is `dist g h = P.wordLength (g⁻¹ * h)`.

Not stated here: virtual isomorphism (§5.2), which combines the two statements of §5.2 through
the relation of §5.1; the relation form of §5.3, which the map form stated here gives at once.
Completions, products and quasi-dense subspaces (§§1.4–1.5), the quasi-isometry group (§1.6),
length spaces (§2.2), quasi-geodesics (§2.3), and walks and words in the Cayley graph (§3.2) are
specified in `README.md` only.
-/

namespace TauCetiRoadmap.QuasiIsometries

open scoped NNReal Pointwise

variable {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]

/-! ## Layer 1: quasi-isometries -/

/-- `f` expands distances by at most `L * · + C` (§1.1). For `L ≥ 1` this is an `(L, C)`-coarse
Lipschitz map of CoarseGeometryOfGroupsDictionary §1.2. -/
def CoarseLipschitzWith (L C : ℝ≥0) (f : X → Y) : Prop :=
  ∀ x x', dist (f x) (f x') ≤ L * dist x x' + C

/-- `f` contracts distances by at most `L * · + C` (§1.1). -/
def CoarseAntilipschitzWith (L C : ℝ≥0) (f : X → Y) : Prop :=
  ∀ x x', dist x x' ≤ L * dist (f x) (f x') + C

/-- A `(c, b)`-quasi-isometric embedding:
`dist x x' / c - b ≤ dist (f x) (f x') ≤ c * dist x x' + b` (§1.3). For `c ≥ 1` this is that of
CoarseGeometryOfGroupsDictionary §1.2. -/
structure IsQuasiIsometricEmbeddingWith (c b : ℝ≥0) (f : X → Y) : Prop where
  coarseLipschitzWith : CoarseLipschitzWith c b f
  /-- The lower bound, written without division. -/
  coarseAntilipschitzWith : CoarseAntilipschitzWith c (c * b) f

/-- A quasi-isometric embedding, for some constants (§1.3). -/
def IsQuasiIsometricEmbedding (f : X → Y) : Prop :=
  ∃ c b, IsQuasiIsometricEmbeddingWith c b f

/-- Every point of `Y` is within a fixed distance of the range of `f` (§1.4). -/
def QuasiDenseRange {ι : Type*} (f : ι → Y) : Prop :=
  ∃ C : ℝ≥0, ∀ y, ∃ i, dist (f i) y ≤ C

/-- A quasi-isometry: a quasi-isometric embedding with quasi-dense range (§1.4).
CoarseGeometryOfGroupsDictionary §1.2 translates between this form and a map with a coarse
inverse. -/
structure IsQuasiIsometry (f : X → Y) : Prop where
  isQuasiIsometricEmbedding : IsQuasiIsometricEmbedding f
  quasiDenseRange : QuasiDenseRange f

/-- Two pseudometric spaces are quasi-isometric (§1.5; CoarseGeometryOfGroupsDictionary §1.2). -/
def QuasiIsometric (X Y : Type*) [PseudoMetricSpace X] [PseudoMetricSpace Y] : Prop :=
  ∃ f : X → Y, IsQuasiIsometry f

/-! ## Layer 2: coarsely geodesic spaces -/

/-- The graph on `X` joining distinct points at distance at most `r`; its walks are the
`r`-chains (§2.1). -/
def ripsGraph (X : Type*) [PseudoMetricSpace X] (r : ℝ≥0) : SimpleGraph X where
  Adj x x' := x ≠ x' ∧ dist x x' ≤ r
  symm := ⟨fun _ _ h ↦ ⟨h.1.symm, (dist_comm (α := X) _ _).trans_le h.2⟩⟩
  loopless := ⟨fun _ h ↦ h.1 rfl⟩

/-- Any two points `x, x'` are joined by an `r`-chain of at most `L * dist x x' + C` steps
(§2.1). -/
def IsCoarselyGeodesicSpaceWith (X : Type*) [PseudoMetricSpace X] (r L C : ℝ≥0) : Prop :=
  ∀ x x' : X, ∃ p : (ripsGraph X r).Walk x x', (p.length : ℝ) ≤ L * dist x x' + C

/-- A map out of a coarsely geodesic space that moves `r`-close points by at most `K` is coarse
Lipschitz (§2.1). -/
theorem IsCoarselyGeodesicSpaceWith.coarseLipschitzWith {r L C K : ℝ≥0}
    (hX : IsCoarselyGeodesicSpaceWith X r L C) {f : X → Y}
    (hf : ∀ x x', dist x x' ≤ r → dist (f x) (f x') ≤ K) :
    CoarseLipschitzWith (K * L) (K * C) f := by
  sorry

/-! ## Layer 3: the word metric -/

variable {G ι κ : Type*} [Group G]

/-- Change of generators for families of any size (§3.3): the bound `K` replaces the finiteness
assumed in CoarseGeometryOfGroupsDictionary §1.4. -/
theorem wordLength_le_mul_wordLength (P : Group.Generators G ι) (Q : Group.Generators G κ)
    {K : ℕ} (hK : ∀ i, Q.wordLength (P.val i) ≤ K) (g : G) :
    Q.wordLength g ≤ K * P.wordLength g := by
  sorry

/-- A map that moves each `g` and `g * P.val i` at most `K` apart is `K`-Lipschitz for the word
length (§3.4). -/
theorem dist_le_mul_wordLength (P : Group.Generators G ι) {φ : G → X} {K : ℝ≥0}
    (hφ : ∀ g i, dist (φ g) (φ (g * P.val i)) ≤ K) (g h : G) :
    dist (φ g) (φ h) ≤ K * P.wordLength (g⁻¹ * h) := by
  sorry

/-! ## Layer 4: the Milnor–Schwarz lemma -/

/-- Every bounded set meets only finitely many of its translates (§4.1): the metrically proper
actions of CoarseGeometryOfGroupsDictionary §2.2, as a class. -/
class IsMetricallyProperSMul (G X : Type*) [SMul G X] [Bornology X] : Prop where
  finite_setOf_smul_inter_nonempty :
    ∀ s : Set X, Bornology.IsBounded s → {g : G | (g • s ∩ s).Nonempty}.Finite

/-- The translates of some bounded set cover the space (§4.1): the cobounded actions of
CoarseGeometryOfGroupsDictionary §2.1, as a class. -/
class IsCoboundedSMul (G X : Type*) [SMul G X] [Bornology X] : Prop where
  exists_isBounded_iUnion_smul_eq_univ :
    ∃ s : Set X, Bornology.IsBounded s ∧ ⋃ g : G, g • s = Set.univ

/-- A group acting by isometries, metrically properly and coboundedly on a coarsely connected
space is finitely generated (§4.2). -/
theorem Group.fg_of_isCoboundedSMul [MulAction G X] [IsIsometricSMul G X]
    [IsMetricallyProperSMul G X] [IsCoboundedSMul G X] {r : ℝ≥0}
    (hX : (ripsGraph X r).Connected) : Group.FG G := by
  sorry

/-- **The Milnor–Schwarz lemma** (§4.3): the orbit map is a quasi-isometry from the word metric
of a finite generating family. -/
theorem Group.Generators.isQuasiIsometry_smul_const [Nonempty X] [MulAction G X]
    [IsIsometricSMul G X] [IsMetricallyProperSMul G X] [IsCoboundedSMul G X] {r L C : ℝ≥0}
    (hX : IsCoarselyGeodesicSpaceWith X r L C) [Finite ι] (P : Group.Generators G ι) (x₀ : X) :
    (∃ c b : ℝ≥0, ∀ g h : G,
        dist (g • x₀) (h • x₀) ≤ c * P.wordLength (g⁻¹ * h) + b ∧
          (P.wordLength (g⁻¹ * h) : ℝ) ≤ c * dist (g • x₀) (h • x₀) + b) ∧
      QuasiDenseRange fun g : G ↦ g • x₀ := by
  sorry

/-- The topological form (§4.4): a group acting by isometries, properly discontinuously and with
compact orbit space on a nonempty proper length space is finitely generated. -/
theorem Group.fg_of_properlyDiscontinuousSMul [Nonempty X] [ProperSpace X]
    [TauCeti.IsLengthSpace X] [MulAction G X] [IsIsometricSMul G X]
    [ProperlyDiscontinuousSMul G X] [CompactSpace (MulAction.orbitRel.Quotient G X)] :
    Group.FG G := by
  sorry

/-- The topological form (§4.4): under the same hypotheses the orbit map is a quasi-isometry from
the word metric of a finite generating family. -/
theorem Group.Generators.isQuasiIsometry_smul_const_of_properlyDiscontinuousSMul [Nonempty X]
    [ProperSpace X] [TauCeti.IsLengthSpace X] [MulAction G X] [IsIsometricSMul G X]
    [ProperlyDiscontinuousSMul G X] [CompactSpace (MulAction.orbitRel.Quotient G X)] [Finite ι]
    (P : Group.Generators G ι) (x₀ : X) :
    (∃ c b : ℝ≥0, ∀ g h : G,
        dist (g • x₀) (h • x₀) ≤ c * P.wordLength (g⁻¹ * h) + b ∧
          (P.wordLength (g⁻¹ * h) : ℝ) ≤ c * dist (g • x₀) (h • x₀) + b) ∧
      QuasiDenseRange fun g : G ↦ g • x₀ := by
  sorry

/-! ## Layer 5: consequences -/

/-- Two groups are quasi-isometric: they have finite generating families whose word metrics,
those of `Group.Generators.normedGroup`, are quasi-isometric (§5.1;
CoarseGeometryOfGroupsDictionary §1.4). -/
def Group.QuasiIsometric (G H : Type*) [Group G] [Group H] : Prop :=
  ∃ (k l : ℕ) (P : Group.Generators G (Fin k)) (Q : Group.Generators H (Fin l)),
    @QuasiIsometries.QuasiIsometric G H P.normedGroup.toPseudoMetricSpace
      Q.normedGroup.toPseudoMetricSpace

/-- The inclusion of a finite-index subgroup is a quasi-isometry of word metrics (§5.2): word
lengths in `H` and in `G` bound each other, and `H` is quasi-dense. -/
theorem Subgroup.isQuasiIsometry_subtype [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (H : Subgroup G) [H.FiniteIndex] (Q : Group.Generators H κ) :
    ∃ c : ℕ, (∀ h : H, P.wordLength (h : G) ≤ c * Q.wordLength h + c ∧
        Q.wordLength h ≤ c * P.wordLength (h : G) + c) ∧
      ∀ g : G, ∃ h : H, P.wordLength (g⁻¹ * (h : G)) ≤ c := by
  sorry

/-- A surjective homomorphism with finite kernel is a quasi-isometry of word metrics (§5.2): word
lengths in `G` and in `H` bound each other; the range is all of `H`. -/
theorem MonoidHom.isQuasiIsometry_of_finite_ker {H : Type*} [Group H] [Finite ι] [Finite κ]
    (P : Group.Generators G ι) (Q : Group.Generators H κ) (f : G →* H)
    (hf : Function.Surjective f) [Finite f.ker] :
    ∃ c : ℕ, ∀ g : G, Q.wordLength (f g) ≤ c * P.wordLength g + c ∧
      P.wordLength g ≤ c * Q.wordLength (f g) + c := by
  sorry

/-- The inclusion `e` of `ℤⁿ` in Euclidean `n`-space is a quasi-isometry from the word metric of
a finite generating family (§5.3). -/
theorem Int.isQuasiIsometry_pi_euclideanSpace {n : ℕ} [Finite ι]
    (P : AddGroup.Generators (Fin n → ℤ) ι) {e : (Fin n → ℤ) → EuclideanSpace ℝ (Fin n)}
    (he : ∀ v i, e v i = v i) :
    (∃ c b : ℝ≥0, ∀ v w : Fin n → ℤ,
        dist (e v) (e w) ≤ c * P.wordLength (-v + w) + b ∧
          (P.wordLength (-v + w) : ℝ) ≤ c * dist (e v) (e w) + b) ∧
      QuasiDenseRange e := by
  sorry

/-- Free groups of ranks at least `2` are quasi-isometric (§5.4). -/
theorem FreeGroup.quasiIsometric_of_two_le {m n : ℕ} (hm : 2 ≤ m) (hn : 2 ≤ n) :
    Group.QuasiIsometric (FreeGroup (Fin m)) (FreeGroup (Fin n)) := by
  sorry

end TauCetiRoadmap.QuasiIsometries
