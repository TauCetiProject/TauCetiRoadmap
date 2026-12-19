module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.ModularLattice
public import Mathlib.Order.Sublattice

/-!
# Continuous rank lattices and their filtrations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* continuous rank lattices (1.1–1.3): `IsRealValuedLattice.isModularLattice`,
  `IsRealValuedLattice.exists_metricSpace`, `IsRealValuedLattice.completeSpace`,
  `IsContinuousRankLattice.exists_isLUB`, `IsContinuousRankLattice.isLUB_inf_image`,
  `IsContinuousRankLattice.isGLB_sup_image`;
* bivariate survival functions and joint rank measures (4.1, 4.2):
  `existsUnique_measure_Ici_prod_Ici`, `existsUnique_isJointRankMeasure`;
* the L² distance (5.1, 5.3, 6.2, 6.4): `filtrationDist_sq_eq_integral`,
  `exists_metricSpace_filtrationDist`, `completeSpace_and_dense_finite_range`;
* sup-convolution and superadditivity (7.1, 8.2, 8.3): `isSquareIntegrableFiltration_supConv`,
  `degreeIntegral_add_le`, `integral_mul_add_integral_mul_le`;
* finite-mass systems and congruence quotients (10.3, 11.2):
  `IsFiniteMassSystem.isContinuousRankLattice`, `exists_surjective_isSystemHom`.

Conventions of the formal statements:

* A filtration lives in a complete lattice. Layer 1 proves that a continuous rank lattice is
  complete (1.3(d)); the statements of Layers 3–8 take the complete-lattice structure as given. It
  is the one whose order, `⊔`, `⊓`, `⊤` and `⊥` are the given ones, with suprema chosen by
  `IsContinuousRankLattice.exists_isLUB`; README 1.3(d) describes it.
* A metric on a type that already carries an order is stated twice: an existence statement for
  a `MetricSpace` with the given distance, and a statement under an instance binder with a
  hypothesis `hd` identifying `dist` with the formula.
* A submodule system is a family `D ι` of submodules of `ι → W` indexed by every `ι : Type`; its
  axioms speak only of finite `ι`. Morphisms, preorders and the relative size `rel` are total
  functions, and their axioms constrain them on distinguished submodules only.
* Square-integrable filtrations are left-continuous: `x a` is the meet of the `x b` for `b < a`.

Targets other than the headlines are not restated here; README.md states them. Among them is
rank–nullity in a measured system (README 10.2), which follows from three fields of
`IsMeasuredSystem` (`rel_image_sup` with `E = ⊥`, then `rel_inf_right` and `rel_chain`).
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology Set
open scoped ENNReal

universe u v

namespace TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

/-! ## Layer 1: Real-valued lattices and the rank distance -/

/-- README 1.1: a real-valued lattice is a lattice with a function `val : L → ℝ` that is modular,
strictly monotone, and has limits along monotone sequences on which it is bounded: an increasing
sequence with `val` bounded above has an upper bound `b` with `val (u n) → val b`, and dually. -/
structure IsRealValuedLattice {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val
  upper_limit : ∀ u : ℕ → L, Monotone u → BddAbove (range (val ∘ u)) →
    ∃ b, (∀ n, u n ≤ b) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))
  lower_limit : ∀ u : ℕ → L, Antitone u → BddBelow (range (val ∘ u)) →
    ∃ b, (∀ n, b ≤ u n) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))

/-- README 1.1: a continuous rank lattice is a bounded real-valued lattice with `val ⊥ = 0`. -/
structure IsContinuousRankLattice {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) : Prop
    extends IsRealValuedLattice val where
  val_bot : val ⊥ = 0

/-- README Conventions: the rank distance `rd(a, b) = val(a ⊔ b) − val(a ⊓ b)`. -/
def rankDist {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val (a ⊔ b) - val (a ⊓ b)

/-- README Conventions: the relative rank `rel(a, b) = val(a) − val(a ⊓ b)`. -/
def relRank {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val a - val (a ⊓ b)

/-- README 1.1: a real-valued lattice is modular. -/
theorem IsRealValuedLattice.isModularLattice {L : Type*} [Lattice L] {val : L → ℝ}
    (h : IsRealValuedLattice val) : IsModularLattice L := by
  sorry

/-- README 1.2(b): the rank distance of a real-valued lattice is a metric. -/
theorem IsRealValuedLattice.exists_metricSpace {L : Type*} [Lattice L] {val : L → ℝ}
    (h : IsRealValuedLattice val) : ∃ m : MetricSpace L, ∀ a b, m.dist a b = rankDist val a b := by
  sorry

/-- README 1.3(c): a real-valued lattice is complete for its rank distance. -/
theorem IsRealValuedLattice.completeSpace {L : Type*} [Lattice L] [MetricSpace L] {val : L → ℝ}
    (h : IsRealValuedLattice val) (hd : ∀ a b, dist a b = rankDist val a b) : CompleteSpace L := by
  sorry

/-- README 1.3(d): a continuous rank lattice is a complete lattice: every subset has a least upper
bound. -/
theorem IsContinuousRankLattice.exists_isLUB {L : Type*} [Lattice L] [BoundedOrder L]
    {val : L → ℝ} (h : IsContinuousRankLattice val) (s : Set L) : ∃ a, IsLUB s a := by
  sorry

/-- README 1.3(d): in a continuous rank lattice, meets distribute over directed joins:
`b ⊓ ⨆ D = ⨆_(d ∈ D) (b ⊓ d)` for every directed set `D`. -/
theorem IsContinuousRankLattice.isLUB_inf_image {L : Type*} [Lattice L] [BoundedOrder L]
    {val : L → ℝ} (h : IsContinuousRankLattice val) {D : Set L} (hD : DirectedOn (· ≤ ·) D)
    {s : L} (hs : IsLUB D s) (b : L) : IsLUB ((b ⊓ ·) '' D) (b ⊓ s) := by
  sorry

/-- README 1.3(d): in a continuous rank lattice, joins distribute over codirected meets:
`b ⊔ ⨅ D = ⨅_(d ∈ D) (b ⊔ d)` for every codirected set `D`. -/
theorem IsContinuousRankLattice.isGLB_sup_image {L : Type*} [Lattice L] [BoundedOrder L]
    {val : L → ℝ} (h : IsContinuousRankLattice val) {D : Set L} (hD : DirectedOn (· ≥ ·) D)
    {s : L} (hs : IsGLB D s) (b : L) : IsGLB ((b ⊔ ·) '' D) (b ⊔ s) := by
  sorry

/-! ## Layer 3: Square-integrable filtrations -/

/-- README 3.1: an L² filtration of a continuous rank lattice `L`, taken with its complete-lattice
structure (README 1.3(d)), is a decreasing, left-continuous map `x : ℝ → L` with join `⊤` and meet
`⊥` such that `a ↦ a · val (x a)` is integrable on `(0, ∞)` and `a ↦ a · (val ⊤ − val (x a))` on
`(−∞, 0)`. -/
structure IsSquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ)
    (x : ℝ → L) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥
  integrableOn_Ioi : IntegrableOn (fun a => a * val (x a)) (Ioi 0)
  integrableOn_Iio : IntegrableOn (fun a => a * (val ⊤ - val (x a))) (Iio 0)

/-- README 3.1: the set of L² filtrations of `L`, as a type. -/
abbrev SquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ) : Type _ :=
  {x : ℝ → L // IsSquareIntegrableFiltration val x}

/-! ## Layer 4: Bivariate survival functions and the joint rank measure -/

/-- README 4.1, bivariate survival functions: a bounded nonnegative `G : ℝ → ℝ → ℝ` that is
2-increasing, left-continuous in each variable and has vanishing marginal tails
(`sup_b G(a, b) → 0` as `a → ∞`, and symmetrically) is the quadrant function of exactly one finite
Borel measure on `ℝ²`: `ν([a, ∞) × [b, ∞)) = G(a, b)` for all `a, b`. -/
theorem existsUnique_measure_Ici_prod_Ici (G : ℝ → ℝ → ℝ) (hbdd : ∃ C, ∀ a b, G a b ≤ C)
    (hnonneg : ∀ a b, 0 ≤ G a b)
    (hrect : ∀ a a' b b', a ≤ a' → b ≤ b' → 0 ≤ G a b - G a' b - G a b' + G a' b')
    (hleft₁ : ∀ a b, ContinuousWithinAt (fun a' => G a' b) (Iio a) a)
    (hleft₂ : ∀ a b, ContinuousWithinAt (G a) (Iio b) b)
    (htail₁ : ∀ ε > 0, ∃ A, ∀ a b, A ≤ a → G a b ≤ ε)
    (htail₂ : ∀ ε > 0, ∃ B, ∀ a b, B ≤ b → G a b ≤ ε) :
    ∃! ν : Measure (ℝ × ℝ), IsFiniteMeasure ν ∧
      ∀ a b, ν (Ici a ×ˢ Ici b) = ENNReal.ofReal (G a b) := by
  sorry

/-- README 4.2: `ν` is a joint rank measure of `x` and `y` if it is a finite Borel measure on
`ℝ²` with `ν([a, ∞) × [b, ∞)) = val (x a ⊓ y b)` for all `a, b`. -/
def IsJointRankMeasure {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L)
    (ν : Measure (ℝ × ℝ)) : Prop :=
  IsFiniteMeasure ν ∧ ∀ a b, ν (Ici a ×ˢ Ici b) = ENNReal.ofReal (val (x a ⊓ y b))

/-- README 4.2: two L² filtrations of a continuous rank lattice have exactly one joint rank
measure. -/
theorem existsUnique_isJointRankMeasure {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) : ∃! ν, IsJointRankMeasure val x y ν := by
  sorry

/-! ## Layer 5: The L² distance and moments -/

/-- README 5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-- README 5.1(b): `d(x, y)² = ∫ (s − t)² dν_(x,y)`. -/
theorem filtrationDist_sq_eq_integral {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) {ν : Measure (ℝ × ℝ)}
    (hν : IsJointRankMeasure val x y ν) :
    filtrationDist val x y ^ 2 = ∫ p, (p.1 - p.2) ^ 2 ∂ν := by
  sorry

/-- README 5.3: the L² distance is a metric on the L² filtrations. -/
theorem exists_metricSpace_filtrationDist {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) :
    ∃ m : MetricSpace (SquareIntegrableFiltration val),
      ∀ x y, m.dist x y = filtrationDist val x.1 y.1 := by
  sorry

/-! ## Layer 6: Completeness and density -/

/-- README 6.2 and 6.4(a): for the L² distance, the L² filtrations form a complete metric space
in which the filtrations with finitely many values are dense. -/
theorem completeSpace_and_dense_finite_range {L : Type*} [CompleteLattice L] {val : L → ℝ}
    [MetricSpace (SquareIntegrableFiltration val)] (hL : IsContinuousRankLattice val)
    (hd : ∀ x y : SquareIntegrableFiltration val, dist x y = filtrationDist val x.1 y.1) :
    CompleteSpace (SquareIntegrableFiltration val) ∧
      Dense {x : SquareIntegrableFiltration val | (range x.1).Finite} := by
  sorry

/-! ## Layer 7: Convolution -/

/-- README 7.1: the sup-convolution `(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

/-- README 7.1: the sup-convolution of two L² filtrations is an L² filtration; the joint rank
measure of `x` and `x ∗ y` is the image of `ν_(x,y)` under `(s, t) ↦ (s, s + t)`, and the rank
measure of `x ∗ y` is the image of `ν_(x,y)` under `(s, t) ↦ s + t`. -/
theorem isSquareIntegrableFiltration_supConv {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) :
    IsSquareIntegrableFiltration val (supConv x y) ∧
      ∀ ν, IsJointRankMeasure val x y ν →
        IsJointRankMeasure val x (supConv x y) (ν.map fun p => (p.1, p.1 + p.2)) ∧
          ∀ c, ν.map (fun p => p.1 + p.2) (Ici c) = ENNReal.ofReal (val (supConv x y c)) := by
  sorry

/-! ## Layer 8: Integrated degrees -/

/-- README Layer 8: the integrated degree
`ID_deg(z) = ∫_(a > 0) deg(z_a) da + ∫_(a ≤ 0) (deg(z_a) − deg(⊤)) da`. -/
def degreeIntegral {L : Type*} [CompleteLattice L] (deg : L → ℝ) (z : ℝ → L) : ℝ :=
  (∫ a in Ioi 0, deg (z a)) + ∫ a in Iic 0, (deg (z a) - deg ⊤)

/-- README 8.2: let `P` be a sublattice and `deg` supermodular on `P` with `deg ⊥ = 0`. For
finite-step filtrations `x`, `y` with all values in `P`, `x ∗ y` has all values in `P` and
`ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y)`. -/
theorem degreeIntegral_add_le {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) (P : Sublattice L) (deg : L → ℝ)
    (hdeg : ∀ S ∈ P, ∀ T ∈ P, deg S + deg T ≤ deg (S ⊔ T) + deg (S ⊓ T)) (hbot : deg ⊥ = 0)
    {x y : ℝ → L} (hx : IsSquareIntegrableFiltration val x) (hxf : (range x).Finite)
    (hxP : ∀ a, x a ∈ P) (hy : IsSquareIntegrableFiltration val y) (hyf : (range y).Finite)
    (hyP : ∀ a, y a ∈ P) :
    (∀ c, supConv x y c ∈ P) ∧
      degreeIntegral deg x + degreeIntegral deg y ≤ degreeIntegral deg (supConv x y) := by
  sorry

/-- README 8.3: for finite-step filtrations `x`, `y` and every L² filtration `z`, the mixed
moments satisfy `M(z, x) + M(z, y) ≤ M(z, x ∗ y)`, where `M(z, w) = ∫ s t dν_(z,w)`. -/
theorem integral_mul_add_integral_mul_le {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y z : ℝ → L} (hz : IsSquareIntegrableFiltration val z)
    (hx : IsSquareIntegrableFiltration val x) (hxf : (range x).Finite)
    (hy : IsSquareIntegrableFiltration val y) (hyf : (range y).Finite)
    {ν₁ ν₂ ν₃ : Measure (ℝ × ℝ)} (h₁ : IsJointRankMeasure val z x ν₁)
    (h₂ : IsJointRankMeasure val z y ν₂) (h₃ : IsJointRankMeasure val z (supConv x y) ν₃) :
    ∫ p, p.1 * p.2 ∂ν₁ + ∫ p, p.1 * p.2 ∂ν₂ ≤ ∫ p, p.1 * p.2 ∂ν₃ := by
  sorry

/-! ## Layer 9: Submodule systems -/

/-- README Conventions: a `κ × ι` matrix `t` over `R` acts on `W^ι` by
`(t · x)_k = Σ_i t_(k i) • x_i`. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- README 9.1: a family `D ι` of submodules of `W^ι`, one for each finite type `ι`, is a
submodule system if it contains `0` and is closed under intersections, sums, and images and
preimages under matrices over `R`. -/
structure IsSubmoduleSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Prop where
  zero_mem : ∀ (ι : Type) [Finite ι], ⊥ ∈ D ι
  inf_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊓ B ∈ D ι
  sup_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊔ B ∈ D ι
  image_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → A.map (matrixAct t) ∈ D κ
  preimage_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → B.comap (matrixAct t) ∈ D ι

/-- README 9.1: the distinguished subspaces of `W^ι`, as a sublattice of the submodules. -/
def distLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))} (hD : IsSubmoduleSystem D) (ι : Type)
    [Finite ι] : Sublattice (Submodule R (ι → W)) where
  carrier := D ι
  supClosed' _ ha _ hb := hD.sup_closed ha hb
  infClosed' _ ha _ hb := hD.inf_closed ha hb

/-- README 9.1: `0` and `W^ι` are distinguished, so the lattice of distinguished subspaces is
bounded; `W^ι` is the preimage of `0` under the zero matrix. -/
instance {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))} (hD : IsSubmoduleSystem D) (ι : Type)
    [Finite ι] : BoundedOrder (distLattice hD ι) :=
  Subtype.boundedOrder (hD.zero_mem ι) (by
    have := Fintype.ofFinite ι
    have h := hD.preimage_mem (ι := ι) (κ := ι) (0 : Matrix ι ι R) (hD.zero_mem ι)
    have h0 : (matrixAct (W := W) (0 : Matrix ι ι R)) = 0 := by
      ext x k
      simp [matrixAct]
    rw [h0, Submodule.comap_zero] at h
    exact h)

/-- README 9.3: a family of maps `φ ι` from submodules of `W^ι` to submodules of `W'^ι` is a
morphism of the submodule systems `D → D'` if it maps distinguished subspaces to distinguished
subspaces, is a bounded-lattice homomorphism on them, and commutes with images and preimages under
matrices. -/
structure IsSystemHom {R : Type u} {W : Type v} {W' : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] [AddCommGroup W'] [Module R W'] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (D' : (ι : Type) → Set (Submodule R (ι → W')))
    (φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ {ι : Type} [Finite ι] {A}, A ∈ D ι → φ ι A ∈ D' ι
  map_bot : ∀ (ι : Type) [Finite ι], φ ι ⊥ = ⊥
  map_top : ∀ (ι : Type) [Finite ι], φ ι ⊤ = ⊤
  map_inf : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊓ B) = φ ι A ⊓ φ ι B
  map_sup : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊔ B) = φ ι A ⊔ φ ι B
  map_image : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → φ κ (A.map (matrixAct t)) = (φ ι A).map (matrixAct t)
  map_preimage : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → φ ι (B.comap (matrixAct t)) = (φ κ B).comap (matrixAct t)

/-- README 9.3: a congruence preorder on a submodule system is a family of preorders on the
distinguished subspaces that contain inclusion, are preserved by `A ↦ A ∩ C` and `A ↦ A + C`, and
are preserved by images and preimages under matrices. -/
structure IsCongruencePreorder {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (r : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → Prop) : Prop where
  of_le : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ≤ B → r ι A B
  trans : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι →
    r ι A B → r ι B C → r ι A C
  inf_right : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι →
    r ι A B → r ι (A ⊓ C) (B ⊓ C)
  sup_right : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι →
    r ι A B → r ι (A ⊔ C) (B ⊔ C)
  image : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ D ι → B ∈ D ι →
    r ι A B → r κ (A.map (matrixAct t)) (B.map (matrixAct t))
  preimage : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ D κ →
    B ∈ D κ → r κ A B → r ι (A.comap (matrixAct t)) (B.comap (matrixAct t))

/-! ## Layer 10: Measured and finite-mass systems -/

/-- README 10.1: a relative size `rel` on a submodule system `D`, with values in `[0, ∞]`, makes it
a measured system if `rel(A, B) = 0` for `A ⊆ B`, `rel(A, A ∩ B) = rel(A, B)`,
`rel(A, C) = rel(A, B) + rel(B, C)` for `C ⊆ B ⊆ A`, and `rel(tA + E, E) = rel(A, t⁻¹E)` for every
matrix `t`. -/
structure IsMeasuredSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsSubmoduleSystem D where
  rel_of_le : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ≤ B → rel ι A B = 0
  rel_inf_right : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A (A ⊓ B) = rel ι A B
  rel_chain : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι → C ≤ B → B ≤ A →
    rel ι A C = rel ι A B + rel ι B C
  rel_image_sup : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A E}, A ∈ D ι →
    E ∈ D κ → rel κ (A.map (matrixAct t) ⊔ E) E = rel ι A (E.comap (matrixAct t))

/-- README 10.1: a finite-mass system is a measured system that is complete (increasing sequences
of bounded relative size have a distinguished upper limit, and dually), strict
(`rel(A, B) = 0` forces `A ⊆ B`), and of finite mass (`rel(W, 0) < ∞` in one coordinate). -/
structure IsFiniteMassSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B
  mass_lt_top : rel Unit ⊤ ⊥ < ∞

/-- README 10.3 (with 10.2): in a finite-mass system each lattice of distinguished subspaces of
`W^ι`, ranked by `rank(A) = rel(A, 0)`, is a continuous rank lattice of total rank
`card(ι) · mass`, and its relative rank is the relative size. -/
theorem IsFiniteMassSystem.isContinuousRankLattice {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (ι : Type) [Fintype ι] :
    IsContinuousRankLattice
        (fun A : distLattice hM.toIsSubmoduleSystem ι =>
          (rel ι (A : Submodule R (ι → W)) ⊥).toReal) ∧
      (rel ι ⊤ ⊥).toReal = Fintype.card ι * (rel Unit ⊤ ⊥).toReal ∧
      ∀ A ∈ D ι, ∀ B ∈ D ι,
        rel ι A B = ENNReal.ofReal ((rel ι A ⊥).toReal - (rel ι (A ⊓ B) ⊥).toReal) := by
  sorry

/-! ## Layer 11: Quotients -/

/-- README 11.2: every congruence preorder `≼` on a submodule system is the kernel of a surjective
morphism: there are a submodule system `D'` on some module `W'` and a morphism `φ : D → D'`, onto on
distinguished subspaces, with `φ A ⊆ φ B` exactly when `A ≼ B`. -/
theorem exists_surjective_isSystemHom {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} (hD : IsSubmoduleSystem D)
    {r : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → Prop}
    (hr : IsCongruencePreorder D r) :
    ∃ (W' : Type (max u v)) (_ : AddCommGroup W') (_ : Module R W')
      (D' : (ι : Type) → Set (Submodule R (ι → W')))
      (φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')),
      IsSubmoduleSystem D' ∧ IsSystemHom D D' φ ∧
        (∀ (ι : Type) [Finite ι], ∀ B ∈ D' ι, ∃ A ∈ D ι, φ ι A = B) ∧
        ∀ (ι : Type) [Finite ι], ∀ A ∈ D ι, ∀ B ∈ D ι, (φ ι A ≤ φ ι B ↔ r ι A B) := by
  sorry

end TauCetiRoadmap.ContinuousRankLatticesAndFiltrations
