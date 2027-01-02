module

public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Arithmetic tensor product formula, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need, each with a real body.

A class of pseudometrics is a family `C I` of real functions on `I × I`, one family for every type
`I`, of which only the nonempty finite `I` matter (`IsWireMetricClass`, the hypotheses of the
tensor-free metric theorem of ArithmeticTensorPricesPartII, restated here with its two laws
`IsBusemannConvex` and `SatisfiesCrossingInequality`). A member on an arbitrary type `S` is a
function whose pull-back along every map of a nonempty finite type into `S` lies in the class
(`IsMember`), and the class excludes the `k`-cube when the distance `|s Δ t|^(1/2)` on the subsets
of `Fin k` is not a member (`ExcludesCube`). An axis of dimension `k` is a pair `(b, i)` of a
Boolean and an index, `b = true` standing for the sign `+1`.

Stated here:

* README 2.3(e), a cube forces a flat: `isMember_cubeDist_iff`;
* README 2.3(f), uniform separation from an excluded cube: `exists_pos_forall_isMember_cube`;
* README 4.3(e), the gain of a class that excludes a cube: `exists_hasGain`;
* README 6.4(e), meshes for a class that excludes a cube: `exists_isMesh`;
* README 7.3(iii), valid orientation frames for a class that excludes a cube:
  `exists_frame_isValid`.

Not statable at the pins:

* README 8.3(a), the soundness of paid certificates: its exact prices at a tariff
  (ArithmeticTensorProductFormula §2.3), views (its §3.1) and paid functions
  (ArithmeticTensorProductFormulaPartIV §5.1) have no declaration in the pinned Mathlib or Tau Ceti;
* README 9.3, the two-place obstruction: it needs, besides those, the thermal families of
  ArithmeticTensorProductFormulaPartIII §1.3, the rail view and the return rail of
  ArithmeticTensorProductFormulaPartIV §7.2, none of which has a declaration at the pins;
* README 10.1, the barrier: its hypothesis is a flat over `ℚ`, a dual-test price of
  ArithmeticTensorPricesPartII §8.4, and its conclusion speaks of scales and trips
  (ArithmeticTensorProductFormulaPartIV §§1.1 and 7.4); none of these has a declaration at the
  pins.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartV

open Finset

/-! ## Layer 1: classes of pseudometrics and their tools -/

section Classes

/-- README 1.1, the first law of ArithmeticTensorPricesPartII §6.1, restated: a real function `d`
of pairs is Busemann convex when, for `t ∈ [0, 1]`, a point `z` at fraction `t` between `a` and
`b` (`d(a, z) = t d(a, b)` and `d(z, b) = (1 - t) d(a, b)`) and a point `z'` at fraction `t`
between `a'` and `b'` satisfy `d(z, z') ≤ (1 - t) d(a, a') + t d(b, b')`. -/
def IsBusemannConvex {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ (a b z a' b' z' : I) (t : ℝ), 0 ≤ t → t ≤ 1 →
    d a z = t * d a b → d z b = (1 - t) * d a b →
    d a' z' = t * d a' b' → d z' b' = (1 - t) * d a' b' →
    d z z' ≤ (1 - t) * d a a' + t * d b b'

/-- README 1.1, the second law of ArithmeticTensorPricesPartII §6.1, restated (the crossing
inequality): for reals `t, u > 0` and `δ` with `|δ| < t² + u²`, and points
`x, y, z, w, p, p', m, m'`, `t d(x, y) + u d(z, w)` is at most the larger of
`t (d(x, p) + d(y, p')) + u (d(z, p) + d(w, p')) + √(t² + u² + δ) d(p, p')` and
`t (d(x, m) + d(y, m')) + u (d(w, m) + d(z, m')) + √(t² + u² - δ) d(m, m')`. -/
def SatisfiesCrossingInequality {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ (t u δ : ℝ), 0 < t → 0 < u → |δ| < t ^ 2 + u ^ 2 → ∀ x y z w p p' m m' : I,
    t * d x y + u * d z w ≤
      max (t * (d x p + d y p') + u * (d z p + d w p') + √(t ^ 2 + u ^ 2 + δ) * d p p')
        (t * (d x m + d y m') + u * (d w m + d z m') + √(t ^ 2 + u ^ 2 - δ) * d m m')

/-- README 1.1(a), a class of pseudometrics as in ArithmeticTensorPricesPartII §6.2, restated:
on every nonempty finite type its members are pseudometrics with the two laws of
ArithmeticTensorPricesPartII §6.1; the class is closed in each space `ℝ^(I × I)`, stable under
pull-back along maps of nonempty finite types and under multiplication by positive reals, and it
allows a point to be inserted at every fraction `t ∈ [0, 1]` between two points (the new point
being `none : Option I`). -/
structure IsWireMetricClass (C : ∀ I : Type, Set (I → I → ℝ)) : Prop where
  /-- Members are pseudometrics. -/
  pseudometric : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I,
    (∀ a, d a a = 0) ∧ (∀ a b, d a b = d b a) ∧ ∀ a b c, d a c ≤ d a b + d b c
  /-- Members are Busemann convex. -/
  isBusemannConvex : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, IsBusemannConvex d
  /-- Members satisfy the crossing inequality. -/
  crossing : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, SatisfiesCrossingInequality d
  /-- The class is closed in each space of real functions on `I × I`. -/
  isClosed : ∀ (I : Type) [Finite I] [Nonempty I], IsClosed (C I)
  /-- Stability under pull-back along maps of nonempty finite types. -/
  comap_mem : ∀ (I J : Type) [Finite I] [Nonempty I] [Finite J] [Nonempty J] (f : I → J),
    ∀ d ∈ C J, (fun x y => d (f x) (f y)) ∈ C I
  /-- Stability under positive multiples. -/
  smul_mem : ∀ (I : Type) [Finite I] [Nonempty I] (s : ℝ), 0 < s → ∀ d ∈ C I, s • d ∈ C I
  /-- Insertion of a point at the fraction `t` between `a` and `b`. -/
  exists_insert : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, ∀ (a b : I) (t : ℝ),
    0 ≤ t → t ≤ 1 → ∃ d' ∈ C (Option I), (∀ x y, d' (some x) (some y) = d x y) ∧
      d' (some a) none = t * d a b ∧ d' none (some b) = (1 - t) * d a b

/-- README 1.1(a): `d` is a member of the class `C` on a type `S` of any size when its pull-back
along every map of a nonempty finite type into `S` lies in `C`. -/
def IsMember (C : ∀ I : Type, Set (I → I → ℝ)) {S : Type*} (d : S → S → ℝ) : Prop :=
  ∀ (I : Type) [Finite I] [Nonempty I] (φ : I → S), (fun x y => d (φ x) (φ y)) ∈ C I

/-- README 1.1 and Conventions: the distance `|s Δ t|^(1/2)` of the cube `Q_k`, on the subsets of
`Fin k`. -/
def cubeDist (k : ℕ) (s t : Finset (Fin k)) : ℝ :=
  √((symmDiff s t).card : ℝ)

/-- README 1.1(a): the class `C` excludes the `k`-cube when the distance of `Q_k` is not a
member. -/
def ExcludesCube (C : ∀ I : Type, Set (I → I → ℝ)) (k : ℕ) : Prop :=
  ¬ IsMember C (cubeDist k)

end Classes

/-! ## Layer 2: a cube forces a flat -/

/-- README 2.3(e), a cube forces a flat: for a class `C`, the distance of the cube `Q_k` is a
member exactly when the Euclidean distance of `ℝ^k` is a member, that is when `ℝ^k` lies in `C`.
So `C` excludes the `k`-cube exactly when `ℝ^k` does not lie in `C`. -/
theorem isMember_cubeDist_iff {C : ∀ I : Type, Set (I → I → ℝ)} (hC : IsWireMetricClass C)
    (k : ℕ) :
    IsMember C (cubeDist k) ↔ IsMember C (fun x y : EuclideanSpace ℝ (Fin k) => dist x y) := by
  sorry

/-- README 2.3(f), uniform separation: if `C` excludes the `k`-cube, some `η > 0` has the property
that no member `d` on `Q_k` satisfies `|d(s, t)² - |s Δ t|| ≤ η` for all `s, t`. -/
theorem exists_pos_forall_isMember_cube {C : ∀ I : Type, Set (I → I → ℝ)}
    (hC : IsWireMetricClass C) {k : ℕ} (hex : ExcludesCube C k) :
    ∃ η : ℝ, 0 < η ∧ ∀ d : Finset (Fin k) → Finset (Fin k) → ℝ, IsMember C d →
      ∃ s t, η < |d s t ^ 2 - ((symmDiff s t).card : ℝ)| := by
  sorry

/-! ## Layer 4: translation energies and the gain -/

section Gain

/-- README 4.1: the shift `shift_D(a) = 𝔼_x D(x, x + a)` of a real function `D` on `G × G`, for a
finite abelian group `G`. -/
def shift {G : Type*} [AddCommGroup G] [Fintype G] (D : G → G → ℝ) (a : G) : ℝ :=
  univ.expect fun x => D x (x + a)

/-- README 4.1: the scatter `𝔼_x |f(x) - 𝔼_y f(y)|` of a real function on a finite type. -/
def scatter {X : Type*} [Fintype X] (f : X → ℝ) : ℝ :=
  univ.expect fun x => |f x - univ.expect f|

/-- README 4.2: `d` is concentrated at `e` when, for every `a`, the function `x ↦ d(x, x + a)²`
has scatter at most `e`. -/
def IsConcentrated {G : Type*} [AddCommGroup G] [Fintype G] (d : G → G → ℝ) (e : ℝ) : Prop :=
  ∀ a : G, scatter (fun x => d x (x + a) ^ 2) ≤ e

/-- README 4.3, `Gain_C(k, ρ, τ)`: for every finite abelian group `G` of exponent `2`, every member
`d` of `C` on `G`, every `w > 0` such that `d` is concentrated at `τ w`, and all
`a_1, …, a_k ∈ G` with `shift_(d²)(a_i) ≤ w`, `shift_(d²)(a_1 + ⋯ + a_k) ≤ ρ k w`. -/
def HasGain (C : ∀ I : Type, Set (I → I → ℝ)) (k : ℕ) (ρ τ : ℝ) : Prop :=
  ∀ (G : Type) [AddCommGroup G] [Fintype G], (∀ x : G, x + x = 0) →
    ∀ d : G → G → ℝ, IsMember C d → ∀ w : ℝ, 0 < w → IsConcentrated d (τ * w) →
      ∀ a : Fin k → G, (∀ i, shift (fun x y => d x y ^ 2) (a i) ≤ w) →
        shift (fun x y => d x y ^ 2) (∑ i, a i) ≤ ρ * k * w

/-- README 4.3(e), the gain of a class that excludes a cube: if `k ≥ 1` and `C` excludes the
`k`-cube, there are `ρ ∈ (0, 1)` and `τ > 0` with `Gain_C(k, ρ, τ)`. -/
theorem exists_hasGain {C : ∀ I : Type, Set (I → I → ℝ)} (hC : IsWireMetricClass C) {k : ℕ}
    (hk : 1 ≤ k) (hex : ExcludesCube C k) :
    ∃ ρ τ : ℝ, 0 < ρ ∧ ρ < 1 ∧ 0 < τ ∧ HasGain C k ρ τ := by
  sorry

end Gain

/-! ## Layer 6: meshes -/

/-- README 6.1, a `C`-mesh with `N` ports and `d` routes (the meshes of
ArithmeticTensorProductFormulaPartVI §6.1(a), restated): routes `σ_1, …, σ_d` that are involutions
of the ports, connected (a property that holds at some port and passes along every route holds at
every port), such that every member `p` of `C` on the ports whose routes all have length at most
`1` has a port `y` with `𝔼_x p(y, x) ≤ 3`. -/
structure IsMesh (C : ∀ I : Type, Set (I → I → ℝ)) {N d : ℕ} (σ : Fin d → Fin N → Fin N) :
    Prop where
  /-- Every route is an involution. -/
  involutive : ∀ j, Function.Involutive (σ j)
  /-- The routes are connected. -/
  connected : ∀ P : Fin N → Prop, (∃ x, P x) → (∀ j x, P x → P (σ j x)) → ∀ x, P x
  /-- The centre property. -/
  centre : ∀ p : Fin N → Fin N → ℝ, IsMember C p → (∀ j x, p x (σ j x) ≤ 1) →
    ∃ y, univ.expect (fun x => p y x) ≤ 3

/-- README 6.4(e), meshes exist: if `k ≥ 1` and `C` excludes the `k`-cube, then for all `r ≥ 1`
and `s₀` there are `e ≥ s₀` and `d` with `d ^ r ≤ 2 ^ e`, and a `C`-mesh with `2 ^ e` ports and
`d` routes. -/
theorem exists_isMesh {C : ∀ I : Type, Set (I → I → ℝ)} (hC : IsWireMetricClass C) {k : ℕ}
    (hk : 1 ≤ k) (hex : ExcludesCube C k) {r : ℕ} (hr : 1 ≤ r) (s₀ : ℕ) :
    ∃ e d : ℕ, s₀ ≤ e ∧ d ^ r ≤ 2 ^ e ∧
      ∃ σ : Fin d → Fin (2 ^ e) → Fin (2 ^ e), IsMesh C σ := by
  sorry

/-! ## Layer 7: the orientation frame -/

section Frames

/-- Conventions, axes and lamps: `lamp_l(σ, i) = σ l e_i`, for an axis written as a Boolean and an
index, `true` standing for the sign `+1`. -/
def lamp {k : ℕ} (l : ℝ) (a : Bool × Fin k) : EuclideanSpace ℝ (Fin k) :=
  EuclideanSpace.single a.2 (if a.1 then l else -l)

/-- README 7.2(b), a frame of dimension `k` (the frames of ArithmeticTensorProductFormulaPartVIII
§0.7, restated): naturals `M ≥ L ≥ 1`, `h ≥ 1` and `m ≥ 1`; a finite type of sites with a centre,
a diode for every axis and the antipodes `π_i^±` (the antipode of the axis `(b, i)`); marks in
`ℝ^k` with the centre at `0` and the antipodes at `±M e_i`; positive rational caps bounding the
distances of the marks, with cap `2M` between the two antipodes of each index; and a positive
rational splice. -/
structure Frame (k : ℕ) where
  /-- The size `M`. -/
  M : ℕ
  /-- The reach `L`. -/
  L : ℕ
  /-- The weight `h`. -/
  h : ℕ
  /-- The length `m` of chains. -/
  m : ℕ
  /-- The sites. -/
  Site : Type
  /-- The sites form a finite type. -/
  finite_site : Finite Site
  /-- The centre `o`. -/
  centre : Site
  /-- The diode `δ_a` of each axis `a`. -/
  diode : Bool × Fin k → Site
  /-- The antipode `π_i^±` of the axis `(±, i)`. -/
  antipode : Bool × Fin k → Site
  /-- The marks `μ`. -/
  mark : Site → EuclideanSpace ℝ (Fin k)
  /-- The caps `c`. -/
  cap : Site → Site → ℚ
  /-- The splice `ς`. -/
  splice : ℚ
  /-- `1 ≤ L`. -/
  one_le_L : 1 ≤ L
  /-- `L ≤ M`. -/
  L_le_M : L ≤ M
  /-- `1 ≤ h`. -/
  one_le_h : 1 ≤ h
  /-- `1 ≤ m`. -/
  one_le_m : 1 ≤ m
  /-- The centre is marked at `0`. -/
  mark_centre : mark centre = 0
  /-- The antipode `π_i^±` is marked at `±M e_i`. -/
  mark_antipode : ∀ a, mark (antipode a) = lamp (M : ℝ) a
  /-- The caps are positive. -/
  cap_pos : ∀ a b, 0 < cap a b
  /-- The caps bound the distances of the marks. -/
  dist_mark_le_cap : ∀ a b, dist (mark a) (mark b) ≤ cap a b
  /-- The cap between the two antipodes of an index is `2M`. -/
  cap_antipode : ∀ i, cap (antipode (true, i)) (antipode (false, i)) = 2 * M
  /-- The splice is positive. -/
  splice_pos : 0 < splice

namespace Frame

/-- README 7.2(b): a row `r` fits when `d(r a, r b) ≤ c(a, b)` for all sites `a, b`. -/
def Fits {k : ℕ} (F : Frame k) {S : Type*} (d : S → S → ℝ) (r : F.Site → S) : Prop :=
  ∀ a b, d (r a) (r b) ≤ F.cap a b

/-- README 7.2(b): `(r, s)` is a pair when both rows fit and `d(r a, s a) ≤ 1` for every site. -/
def IsPair {k : ℕ} (F : Frame k) {S : Type*} (d : S → S → ℝ) (r s : F.Site → S) : Prop :=
  F.Fits d r ∧ F.Fits d s ∧ ∀ a, d (r a) (s a) ≤ 1

/-- README 7.2(b): the pairs `(r_i, s_i)`, `0 ≤ i < m`, form a chain when consecutive pairs are
spliced, `d(s_i a, r_(i+1) a) ≤ ς`, and the chain closes, `d(r_0 a, s_(m-1) a) ≤ 1`. -/
def IsChain {k : ℕ} (F : Frame k) {S : Type*} (d : S → S → ℝ) (r s : ℕ → F.Site → S) : Prop :=
  (∀ i < F.m, F.IsPair d (r i) (s i)) ∧
    (∀ i, i + 1 < F.m → ∀ a, d (s i a) (r (i + 1) a) ≤ F.splice) ∧
      ∀ a, d (r 0 a) (s (F.m - 1) a) ≤ 1

/-- README 7.2(b): `catalyst(r) = Σ_i d(r π_i^+, r π_i^-)`. -/
def catalyst {k : ℕ} (F : Frame k) {S : Type*} (d : S → S → ℝ) (r : F.Site → S) : ℝ :=
  ∑ i : Fin k, d (r (F.antipode (true, i))) (r (F.antipode (false, i)))

/-- README 7.2(b): `credit = 2 k M`. -/
def credit {k : ℕ} (F : Frame k) : ℝ :=
  2 * k * F.M

/-- README 7.2(b): `probe(r, s, a) = d(r o, s δ_a)`. -/
def probe {k : ℕ} (F : Frame k) {S : Type*} (d : S → S → ℝ) (r s : F.Site → S)
    (a : Bool × Fin k) : ℝ :=
  d (r F.centre) (s (F.diode a))

/-- README 7.2(b): the frame is `η`-valid for the class `C` when, for every type `S` and every
member `d` of `C` on `S`, (edge) every pair `(r, s)` has an axis `a` with
`d(r o, s o) + h (catalyst r + catalyst s) ≤ 2 h credit - k L + k probe(r, s, a) + η`, and (chain)
every chain and every axis `a` have
`(k/m) Σ_i probe(r_i, s_i, a) + h Σ_i (catalyst r_i + catalyst s_i) ≤ 2 h m credit + k L + η`. -/
def IsValid {k : ℕ} (F : Frame k) (C : ∀ I : Type, Set (I → I → ℝ)) (η : ℝ) : Prop :=
  ∀ (S : Type) (d : S → S → ℝ), IsMember C d →
    (∀ r s : F.Site → S, F.IsPair d r s → ∃ a : Bool × Fin k,
      d (r F.centre) (s F.centre) + F.h * (F.catalyst d r + F.catalyst d s) ≤
        2 * F.h * F.credit - k * F.L + k * F.probe d r s a + η) ∧
    ∀ r s : ℕ → F.Site → S, F.IsChain d r s → ∀ a : Bool × Fin k,
      (k / F.m : ℝ) * ∑ i ∈ range F.m, F.probe d (r i) (s i) a +
          F.h * ∑ i ∈ range F.m, (F.catalyst d (r i) + F.catalyst d (s i)) ≤
        2 * F.h * F.m * F.credit + k * F.L + η

end Frame

/-- README 7.3(iii), valid frames: if `k ≥ 1` and `C` excludes the `(k + 1)`-cube, then for every
`η > 0` some frame of dimension `k` is `η`-valid for `C`. -/
theorem exists_frame_isValid {C : ∀ I : Type, Set (I → I → ℝ)} (hC : IsWireMetricClass C)
    {k : ℕ} (hk : 1 ≤ k) (hex : ExcludesCube C (k + 1)) {η : ℝ} (hη : 0 < η) :
    ∃ F : Frame k, F.IsValid C η := by
  sorry

end Frames

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartV
