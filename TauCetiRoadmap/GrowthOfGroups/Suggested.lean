module

import Mathlib

/-!
# GrowthOfGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

A family of generators with prescribed values is given as a hypothesis on `P.val`, so that no
generating family has to be constructed here.

Stated here: growth functions and submultiplicativity (§1.1); comparison and invariance (§1.2);
the growth rate, exponential growth and its passage from a subgroup (§1.3); free abelian and
free groups (§1.4); growth series (§2.1) and their product formulas (§2.2); free and free
abelian groups (§2.3), the series of `ℤ` being the case `d = 1`; cones and regularity (§3.1);
rational growth of regular languages (§3.2); geodesic normal forms (§3.3); hyperbolic groups
(§3.4).

Stated in a written-out form, the carrier not being at the pins: invariance under quasi-isometry
(§1.2), for a quasi-isometric embedding given by two inequalities between word lengths, since
quasi-isometry of finitely generated groups is CoarseGeometryOfGroupsDictionary §1.4;
rationality (§§3.2–3.4), with `IsRational`, a copy of `Sequences.IsRational` of
ClassicalArithmeticCompletion §2.26; hyperbolic groups (§3.4), with the four-point condition for
the word metric of the family, which is its Gromov hyperbolicity in the sense of
CoarseGeometryOfGroupsDictionary §§3.1 and 4.1.

Not stated here, for want of that relation of quasi-isometry: the invariance of the growth types
under quasi-isometry (§1.3); that `ℤ^d` and `ℤ^e` are quasi-isometric exactly for `d = e`, and
neither to a free group of rank at least two (§1.4). Not declared here: the predicate
`Group.HasPolynomialGrowth` (§1.3). `one_lt_growthRate_iff` writes exponential growth out; apart
from `hasExponentialGrowth_of_subgroup`, the statements made with the two predicates (§§1.3,
1.4) are left to the README, as are the radius of convergence (§2.1) and the language of least
geodesic words (§3.4), which lack no carrier.
-/

namespace TauCetiRoadmap.GrowthOfGroups

variable {G H ι κ : Type*} [Group G] [Group H]

/-! ## Layer 1: growth functions -/

/-- The growth function: the number of elements of word length at most `n` (§1.1). -/
noncomputable def growth (P : Group.Generators G ι) (n : ℕ) : ℕ :=
  Nat.card {g : G // P.wordLength g ≤ n}

/-- The spherical growth function: the number of elements of word length `n` (§1.1). -/
noncomputable def sphereGrowth (P : Group.Generators G ι) (n : ℕ) : ℕ :=
  Nat.card {g : G // P.wordLength g = n}

/-- The growth function is submultiplicative (§1.1). -/
theorem growth_add_le [Finite ι] (P : Group.Generators G ι) (m n : ℕ) :
    growth P (m + n) ≤ growth P m * growth P n := by
  sorry

/-- An infinite group grows at least linearly (§1.1). -/
theorem add_one_le_growth [Finite ι] [Infinite G] (P : Group.Generators G ι) (n : ℕ) :
    n + 1 ≤ growth P n := by
  sorry

/-- `f` grows at most as fast as `g`, up to rescaling (§1.2). -/
def GrowthLE (f g : ℕ → ℕ) : Prop :=
  ∃ C : ℕ, ∀ n, f n ≤ C * g (C * n)

/-- `f` and `g` grow at the same rate, up to rescaling (§1.2). -/
def GrowthEquiv (f g : ℕ → ℕ) : Prop :=
  GrowthLE f g ∧ GrowthLE g f

/-- Two finite generating families of a group have equivalent growth functions (§1.2). -/
theorem growthEquiv_growth [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (Q : Group.Generators G κ) : GrowthEquiv (growth P) (growth Q) := by
  sorry

/-- A finitely generated subgroup grows at most as fast as the group (§1.2). -/
theorem growthLE_growth_subgroup [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (K : Subgroup G) (Q : Group.Generators K κ) : GrowthLE (growth Q) (growth P) := by
  sorry

/-- The growth function of a quotient, for the image family, is at most that of the group
(§1.2). -/
theorem growth_map_le [Finite ι] (P : Group.Generators G ι) (f : G →* H)
    (hf : Function.Surjective f) (n : ℕ) : growth (P.map f hf) n ≤ growth P n := by
  sorry

/-- A quasi-isometric embedding of word metrics bounds the growth function (§1.2). -/
theorem growthLE_of_quasiIsometricEmbedding [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (Q : Group.Generators H κ) (u : G → H) (c : ℕ)
    (h₁ : ∀ g g', Q.wordLength ((u g)⁻¹ * u g') ≤ c * P.wordLength (g⁻¹ * g') + c)
    (h₂ : ∀ g g', P.wordLength (g⁻¹ * g') ≤ c * Q.wordLength ((u g)⁻¹ * u g') + c) :
    GrowthLE (growth P) (growth Q) := by
  sorry

/-- The exponential growth rate (§1.3). -/
noncomputable def growthRate (P : Group.Generators G ι) : ℝ :=
  Filter.limUnder Filter.atTop fun n : ℕ ↦ (growth P n : ℝ) ^ (1 / (n : ℝ))

/-- The limit defining the growth rate exists: the exponential form of the limit of
EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 (§1.3). -/
theorem tendsto_growthRate [Finite ι] (P : Group.Generators G ι) :
    Filter.Tendsto (fun n : ℕ ↦ (growth P n : ℝ) ^ (1 / (n : ℝ))) Filter.atTop
      (nhds (growthRate P)) := by
  sorry

/-- The logarithm of the growth rate is the volume growth exponent of
EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2, written out as an infimum (§1.3). -/
theorem log_growthRate [Finite ι] (P : Group.Generators G ι) :
    Real.log (growthRate P) = ⨅ n : ℕ, Real.log (growth P (n + 1)) / (n + 1) := by
  sorry

/-- The growth rate is at least `1` (§1.3). -/
theorem one_le_growthRate [Finite ι] (P : Group.Generators G ι) : 1 ≤ growthRate P := by
  sorry

/-- The growth rate exceeds `1` exactly for exponential growth (§1.3). -/
theorem one_lt_growthRate_iff [Finite ι] (P : Group.Generators G ι) :
    1 < growthRate P ↔ GrowthLE (fun n ↦ 2 ^ n) (growth P) := by
  sorry

/-- Exponential growth: for some finite generating family, `2 ^ n` grows at most as fast as the
growth function (§1.3). -/
def HasExponentialGrowth (G : Type*) [Group G] : Prop :=
  ∃ (n : ℕ) (P : Group.Generators G (Fin n)), GrowthLE (fun k ↦ 2 ^ k) (growth P)

/-- A finitely generated group with a subgroup of exponential growth has exponential growth, a
consequence of `growthLE_growth_subgroup` (§1.3). -/
theorem hasExponentialGrowth_of_subgroup [Group.FG G] (K : Subgroup G)
    (h : HasExponentialGrowth K) : HasExponentialGrowth G := by
  sorry

/-- The growth of `ℤ^d` for its standard family (§1.4). -/
theorem growth_freeAbelian {d : ℕ} (P : Group.Generators (Multiplicative (Fin d → ℤ)) (Fin d))
    (hP : ∀ i, P.val i = Multiplicative.ofAdd (Pi.single i (1 : ℤ))) (n : ℕ) :
    (2 * (n / d) + 1) ^ d ≤ growth P n ∧ growth P n ≤ (2 * n + 1) ^ d := by
  sorry

/-- The growth type of `ℤ^d` (§1.4). -/
theorem growthEquiv_growth_freeAbelian {d : ℕ}
    (P : Group.Generators (Multiplicative (Fin d → ℤ)) (Fin d))
    (hP : ∀ i, P.val i = Multiplicative.ofAdd (Pi.single i (1 : ℤ))) :
    GrowthEquiv (growth P) (fun n ↦ (n + 1) ^ d) := by
  sorry

/-- Polynomial growth types of different degrees are different (§1.4). -/
theorem growthEquiv_pow_iff (d e : ℕ) :
    GrowthEquiv (fun n ↦ (n + 1) ^ d) (fun n ↦ (n + 1) ^ e) ↔ d = e := by
  sorry

/-- The spheres of a free group for its basis (§1.4). -/
theorem sphereGrowth_freeGroup {k : ℕ} (P : Group.Generators (FreeGroup (Fin k)) (Fin k))
    (hP : P.val = FreeGroup.of) (n : ℕ) :
    sphereGrowth P (n + 1) = 2 * k * (2 * k - 1) ^ n := by
  sorry

/-- The growth rate of a free group of rank at least `1` for its basis (§1.4). -/
theorem growthRate_freeGroup {k : ℕ} (P : Group.Generators (FreeGroup (Fin k)) (Fin k))
    (hP : P.val = FreeGroup.of) (hk : 1 ≤ k) : growthRate P = 2 * k - 1 := by
  sorry

/-! ## Layer 2: growth series -/

/-- The (spherical) growth series (§2.1). -/
noncomputable def growthSeries (P : Group.Generators G ι) : PowerSeries ℤ :=
  PowerSeries.mk fun n ↦ (sphereGrowth P n : ℤ)

/-- The series of the growth function (§2.1). -/
theorem mk_growth_mul [Finite ι] (P : Group.Generators G ι) :
    (PowerSeries.mk fun n ↦ (growth P n : ℤ)) * (1 - PowerSeries.X) = growthSeries P := by
  sorry

/-- The growth series of a direct product (§2.2). -/
theorem growthSeries_prod [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (Q : Group.Generators H κ) (R : Group.Generators (G × H) (ι ⊕ κ))
    (hR : R.val = Sum.elim (fun i ↦ (P.val i, 1)) (fun j ↦ (1, Q.val j))) :
    growthSeries R = growthSeries P * growthSeries Q := by
  sorry

/-- The growth series of a free product: `1/S = 1/S_G + 1/S_H - 1`, cleared of denominators
(§2.2). -/
theorem growthSeries_coprod [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (Q : Group.Generators H κ) (R : Group.Generators (Monoid.Coprod G H) (ι ⊕ κ))
    (hR : R.val = Sum.elim (fun i ↦ Monoid.Coprod.inl (P.val i))
      (fun j ↦ Monoid.Coprod.inr (Q.val j))) :
    growthSeries R * (growthSeries P + growthSeries Q - growthSeries P * growthSeries Q) =
      growthSeries P * growthSeries Q := by
  sorry

/-- The growth series of a free group for its basis (§2.3). -/
theorem growthSeries_freeGroup {k : ℕ} (P : Group.Generators (FreeGroup (Fin k)) (Fin k))
    (hP : P.val = FreeGroup.of) :
    growthSeries P * (1 - PowerSeries.C (2 * k - 1 : ℤ) * PowerSeries.X) =
      1 + PowerSeries.X := by
  sorry

/-- The growth series of `ℤ^d` for its standard family (§2.3). -/
theorem growthSeries_freeAbelian {d : ℕ}
    (P : Group.Generators (Multiplicative (Fin d → ℤ)) (Fin d))
    (hP : ∀ i, P.val i = Multiplicative.ofAdd (Pi.single i (1 : ℤ))) :
    growthSeries P * (1 - PowerSeries.X) ^ d = (1 + PowerSeries.X) ^ d := by
  sorry

/-! ## Layer 3: cones, regular languages and rationality -/

/-- The cone of `g`: the elements `h` that continue `g` geodesically (§3.1). -/
def cone (P : Group.Generators G ι) (g : G) : Set G :=
  {h | P.wordLength (g * h) = P.wordLength g + P.wordLength h}

/-- The language of geodesic words (§3.1). -/
def geodesicLanguage (P : Group.Generators G ι) : Language (ι × Bool) :=
  {l | P.IsGeodesic l}

/-- Finitely many cones if and only if the language of geodesics is regular (§3.1). -/
theorem finite_range_cone_iff [Finite ι] (P : Group.Generators G ι) :
    (Set.range (cone P)).Finite ↔ (geodesicLanguage P).IsRegular := by
  sorry

/-- The growth series of a language (§3.2). -/
noncomputable def languageGrowthSeries {A : Type*} (L : Language A) : PowerSeries ℤ :=
  PowerSeries.mk fun n ↦ (Nat.card {l : List A // l ∈ L ∧ l.length = n} : ℤ)

/-- A copy of `Sequences.IsRational` of ClassicalArithmeticCompletion §2.26. -/
def IsRational {K : Type*} [Field K] (f : PowerSeries K) : Prop :=
  ∃ p q : Polynomial K, q.coeff 0 ≠ 0 ∧ f * (q : PowerSeries K) = (p : PowerSeries K)

/-- A regular language has a rational growth series (§3.2). -/
theorem isRational_languageGrowthSeries {A : Type*} [Finite A] (L : Language A)
    (hL : L.IsRegular) :
    IsRational (PowerSeries.map (Int.castRingHom ℚ) (languageGrowthSeries L)) := by
  sorry

/-- A language of geodesic normal forms has the growth series of the group (§3.3). -/
theorem growthSeries_eq_languageGrowthSeries [Finite ι] (P : Group.Generators G ι)
    (L : Language (ι × Bool)) (hL : ∀ l ∈ L, P.IsGeodesic l)
    (hbij : ∀ g : G, ∃! l, l ∈ L ∧ P.wordProd l = g) :
    growthSeries P = languageGrowthSeries L := by
  sorry

/-- A regular language of geodesic normal forms gives a rational growth series (§3.3). -/
theorem isRational_growthSeries_of_isRegular [Finite ι] (P : Group.Generators G ι)
    (L : Language (ι × Bool)) (hreg : L.IsRegular) (hL : ∀ l ∈ L, P.IsGeodesic l)
    (hbij : ∀ g : G, ∃! l, l ∈ L ∧ P.wordProd l = g) :
    IsRational (PowerSeries.map (Int.castRingHom ℚ) (growthSeries P)) := by
  sorry

/-- A group whose word metric satisfies the four-point condition has finitely many cones
(§3.4). -/
theorem finite_range_cone_of_fourPoint [Finite ι] (P : Group.Generators G ι) (δ : ℕ)
    (hδ : ∀ w x y z : G, P.wordLength (w⁻¹ * x) + P.wordLength (y⁻¹ * z) ≤
      max (P.wordLength (w⁻¹ * y) + P.wordLength (x⁻¹ * z))
        (P.wordLength (w⁻¹ * z) + P.wordLength (x⁻¹ * y)) + δ) :
    (Set.range (cone P)).Finite := by
  sorry

/-- A group whose word metric satisfies the four-point condition has a rational growth series
(§3.4). -/
theorem isRational_growthSeries_of_fourPoint [Finite ι] (P : Group.Generators G ι) (δ : ℕ)
    (hδ : ∀ w x y z : G, P.wordLength (w⁻¹ * x) + P.wordLength (y⁻¹ * z) ≤
      max (P.wordLength (w⁻¹ * y) + P.wordLength (x⁻¹ * z))
        (P.wordLength (w⁻¹ * z) + P.wordLength (x⁻¹ * y)) + δ) :
    IsRational (PowerSeries.map (Int.castRingHom ℚ) (growthSeries P)) := by
  sorry

end TauCetiRoadmap.GrowthOfGroups
