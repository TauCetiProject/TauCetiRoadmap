module

public import Mathlib
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.SpecialUnitaryFrobenius
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Simple
public import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
public import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.NonzeroVectors
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic

/-!
# The finite 2-transitive groups: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti, those headline targets of the roadmap that are statable at the pins, each with
`sorry`, together with the definitions, all with real bodies, that those statements need: the
semilinear group, the linear groups attached to a vector space structure, the matrices of the
Ree groups, Hering's classes, the
table of almost simple rows with its socles and degrees, and the propositions
`AffineStatement` and `AlmostSimpleDegreeStatement`. Those two definitions are propositions that
the roadmap does not prove. Every other target, with its API and its Checks, is specified in
`README.md` only.

The 2-transitive actions of the rows of the table are stated here for the projective special
linear, unitary, Suzuki, Ree and symplectic groups, for `A₇` on fifteen points, for `PSL₂(11)` on
eleven points, for the group of order 1512 on 28 points, as the automorphism group of `PSL₂(8)`,
and for the Mathieu groups `M11`, `M12` and `M24` in their natural actions. The following are not
statable at the pins, so not stated here: the actions of `M22`, `M23` and `Co3`, whose
SporadicOrders models are not declarations of the pinned libraries; and the actions of `M11` on
twelve points and of `HS` on 176 points, whose permutations (README 4.2 and 4.4) are not
declarations of the pinned libraries. For the same reason the point sets of the rows of
README 5.1, and the propositions of README 5.2 and 5.4 that mention them, are not stated, and
neither are the consequences of README 5.5 for 4-transitive groups. The combined theorem is stated in its
form with degrees, `affine_or_almostSimple_of_statements`.
-/

@[expose] public section

namespace TauCetiRoadmap.FiniteTwoTransitiveGroups

open MulAction Subgroup

universe u v

/-! ## Layer 1: tools for multiple transitivity -/

section Tools

variable {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]

/-- The double coset criterion (README 1.1): `G` is 2-transitive on `G ⧸ H` exactly when any two
elements outside `H` lie in the same double coset of `H`. -/
theorem isMultiplyPretransitive_two_quotient_iff (H : Subgroup G) :
    IsMultiplyPretransitive G (G ⧸ H) 2 ↔
      ∀ g g' : G, g ∉ H → g' ∉ H → ∃ h₁ ∈ H, ∃ h₂ ∈ H, g' = h₁ * g * h₂ := sorry

/-- A `k`-transitive group on at least `k` points is sharply `k`-transitive exactly when its
order is the number of injections of `Fin k` into the set of points (README 1.2). For `k ≥ 1`
the hypothesis `hk` makes `Ω` finite; `G` is not assumed finite. -/
theorem isCancelSMul_embedding_iff_natCard {k : ℕ} (hk : k ≤ Nat.card Ω)
    [IsMultiplyPretransitive G Ω k] :
    IsCancelSMul G (Fin k ↪ Ω) ↔ Nat.card G = (Nat.card Ω).descFactorial k := sorry

open scoped ENat in
/-- A group acting freely on the injections of `Fin k` into a set with at least `k` points acts
faithfully (README 1.2). -/
theorem faithfulSMul_of_isCancelSMul_embedding {k : ℕ} (hk : (k : ℕ∞) ≤ ENat.card Ω)
    [IsCancelSMul G (Fin k ↪ Ω)] : FaithfulSMul G Ω := sorry

open scoped ENat in
/-- On at least `k + 1` points, sharp `(k + 1)`-transitivity is transitivity together with sharp
`k`-transitivity of the stabilizer of a point on the other points (README 1.2). -/
theorem isMultiplyPretransitive_succ_and_isCancelSMul_iff {k : ℕ}
    (hk : ((k + 1 : ℕ) : ℕ∞) ≤ ENat.card Ω) (a : Ω) :
    IsMultiplyPretransitive G Ω (k + 1) ∧ IsCancelSMul G (Fin (k + 1) ↪ Ω) ↔
      IsPretransitive G Ω ∧
        IsMultiplyPretransitive (stabilizer G a) (SubMulAction.ofStabilizer G a) k ∧
        IsCancelSMul (stabilizer G a) (Fin k ↪ SubMulAction.ofStabilizer G a) := sorry

open scoped ENat in
/-- A group acting freely on the injections of `Fin k` into a set with at least `k + 2` points
is not `(k + 1)`-transitive (README 1.2). -/
theorem not_isMultiplyPretransitive_succ_of_isCancelSMul_embedding {k : ℕ}
    (hk : ((k + 2 : ℕ) : ℕ∞) ≤ ENat.card Ω) [IsCancelSMul G (Fin k ↪ Ω)] :
    ¬ IsMultiplyPretransitive G Ω (k + 1) := sorry

/-- The first obstruction (README 1.3): if `G` is `(k + 1)`-transitive and `T` is a normal
subgroup, the stabilizer in `T` of `k` points has orbits of equal size on the other points. -/
theorem ncard_orbit_fixingSubgroup_eq (T : Subgroup G) [T.Normal] {s : Set Ω} {k : ℕ}
    (hs : s.Finite) (hk : s.ncard = k) [IsMultiplyPretransitive G Ω (k + 1)] {a b : Ω}
    (ha : a ∉ s) (hb : b ∉ s) :
    (orbit (fixingSubgroup T s) a).ncard = (orbit (fixingSubgroup T s) b).ncard := sorry

/-- The second obstruction (README 1.3): if `G` is `(k + 2)`-transitive and faithful on a finite
set, a subgroup of the stabilizer of `k` points that is normalized by that stabilizer and
regular on the other points is elementary abelian. -/
theorem commutative_of_regular_of_normal_in_fixingSubgroup [Finite Ω] [FaithfulSMul G Ω]
    {s : Set Ω} {k : ℕ} (hk : s.ncard = k) [IsMultiplyPretransitive G Ω (k + 2)]
    (Q : Subgroup G) (hQ : Q ≤ fixingSubgroup G s)
    (hnorm : fixingSubgroup G s ≤ normalizer (Q : Set G))
    (hreg : ∀ a b : Ω, a ∉ s → b ∉ s → ∃! q : Q, q • a = b) :
    (∀ x y : Q, x * y = y * x) ∧ ∃ p : ℕ, p.Prime ∧ ∀ x : Q, x ^ p = 1 := sorry

end Tools

/-! ## Layer 2: semilinear groups and transitive linear groups -/

section Semilinear

variable (K : Type*) [Field K] (V : Type*) [AddCommGroup V] [Module K V]

/-- The semilinear group `ΓL(V)` (README 2.1): the additive automorphisms of `V` that are
semilinear with respect to some ring automorphism of `K`. The multiplicative group of additive
automorphisms of `V` is `V ≃ₗ[ℤ] V`. -/
def semilinearGroup : Subgroup (V ≃ₗ[ℤ] V) where
  carrier := {f | ∃ σ : K ≃+* K, ∀ (c : K) (v : V), f (c • v) = σ c • f v}
  one_mem' := ⟨RingEquiv.refl K, fun _ _ => rfl⟩
  mul_mem' := by
    rintro f g ⟨σ, hσ⟩ ⟨τ, hτ⟩
    refine ⟨τ.trans σ, fun c v => ?_⟩
    change f (g (c • v)) = σ (τ c) • f (g v)
    rw [hτ, hσ]
  inv_mem' := by
    rintro f ⟨σ, hσ⟩
    refine ⟨σ.symm, fun c v => ?_⟩
    apply f.injective
    rw [hσ, RingEquiv.apply_symm_apply]
    change f (f.symm (c • v)) = c • f (f.symm v)
    rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]

/-- The `K`-linear automorphisms of `V` as additive automorphisms. -/
def linearToInt : (V ≃ₗ[K] V) →* (V ≃ₗ[ℤ] V) where
  toFun f := f.toAddEquiv.toIntLinearEquiv
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The special linear group `SL(V)` as a group of additive automorphisms (README 2.1). -/
noncomputable def specialLinearInt : Subgroup (V ≃ₗ[ℤ] V) :=
  ((LinearEquiv.det : (V ≃ₗ[K] V) →* Kˣ).ker).map (linearToInt K V)

variable {K V} in
/-- The isometry group of a bilinear form, as a group of additive automorphisms
(README 5.3, class A3). -/
def isometryInt (B : LinearMap.BilinForm K V) : Subgroup (V ≃ₗ[ℤ] V) where
  carrier := {f | (∀ (c : K) (v : V), f (c • v) = c • f v) ∧ ∀ u v : V, B (f u) (f v) = B u v}
  one_mem' := ⟨fun _ _ => rfl, fun _ _ => rfl⟩
  mul_mem' := by
    rintro f g ⟨hf, hf'⟩ ⟨hg, hg'⟩
    refine ⟨fun c v => ?_, fun u v => ?_⟩
    · change f (g (c • v)) = c • f (g v)
      rw [hg, hf]
    · change B (f (g u)) (f (g v)) = B u v
      rw [hf', hg']
  inv_mem' := by
    rintro f ⟨hf, hf'⟩
    refine ⟨fun c v => ?_, fun u v => ?_⟩
    · apply f.injective
      rw [hf]
      change f (f.symm (c • v)) = c • f (f.symm v)
      rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]
    · have h := hf' (f.symm u) (f.symm v)
      rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply] at h
      exact h.symm

/-- `SL(V)` is a normal subgroup of `ΓL(V)` (README 2.1). -/
theorem specialLinearInt_le_semilinearGroup :
    specialLinearInt K V ≤ semilinearGroup K V ∧
      ((specialLinearInt K V).subgroupOf (semilinearGroup K V)).Normal := sorry

/-- In dimension at least two, `ΓL(V)` is the normalizer of `SL(V)` among the additive
automorphisms (README 2.1). -/
theorem normalizer_specialLinearInt (h : 2 ≤ Module.finrank K V) :
    normalizer (specialLinearInt K V : Set (V ≃ₗ[ℤ] V)) = semilinearGroup K V := sorry

/-- The order of `ΓL(V)` for a field with `p ^ e` elements and `V ≠ 0` (README 2.1). In
infinite dimension both sides are `0`. -/
theorem natCard_semilinearGroup [Nontrivial V] {p e : ℕ} (hp : p.Prime) (hK : Nat.card K = p ^ e) :
    Nat.card (semilinearGroup K V) = e * Nat.card (V ≃ₗ[K] V) := sorry

/-- `ΓL₁(K)` consists of the maps `x ↦ a * σ x` (README 2.2). -/
theorem mem_semilinearGroup_self_iff (f : K ≃ₗ[ℤ] K) :
    f ∈ semilinearGroup K K ↔ ∃ a : Kˣ, ∃ σ : K ≃+* K, ∀ x : K, f x = a * σ x := sorry

/-- The normalizer of a Singer cycle (README 2.2): for every field, the additive automorphisms
normalizing the group of multiplications by nonzero elements are the elements of `ΓL₁(K)`. -/
theorem normalizer_range_toModuleAut :
    normalizer ((DistribMulAction.toModuleAut ℤ K : Kˣ →* (K ≃ₗ[ℤ] K)).range :
      Set (K ≃ₗ[ℤ] K)) = semilinearGroup K K := sorry

/-- In dimension at least two the special linear group is transitive on the nonzero vectors
(README 2.3). -/
theorem exists_mem_specialLinearInt_apply_eq (h : 2 ≤ Module.finrank K V) {v w : V}
    (hv : v ≠ 0) (hw : w ≠ 0) : ∃ f ∈ specialLinearInt K V, f v = w := sorry

end Semilinear

/-! ## Layer 3: the infinite families of almost simple 2-transitive groups -/

section Families

open Matrix

/-- `PSL_d(K)` is 2-transitive on the points of the projective space (README 3.2). -/
theorem isMultiplyPretransitive_two_projectiveSpecialLinearGroup (ι : Type*) [Fintype ι]
    [DecidableEq ι] (K : Type*) [Field K] :
    IsMultiplyPretransitive (Matrix.ProjectiveSpecialLinearGroup ι K)
      (Projectivization K (ι → K)) 2 := sorry

/-- In dimension at least three, `PSL_d(K)` is not 3-transitive on the points of the projective
space (README 3.2). -/
theorem not_isMultiplyPretransitive_three_projectiveSpecialLinearGroup {d : ℕ} (hd : 3 ≤ d)
    (K : Type*) [Field K] :
    ¬ IsMultiplyPretransitive (Matrix.ProjectiveSpecialLinearGroup (Fin d) K)
      (Projectivization K (Fin d → K)) 3 := sorry

/-- The special unitary group `SU₃(q)` of Tau Ceti, the fixed subgroup of the graph-twisted
Frobenius of `SL₃` over the field with `q²` elements, is 2-transitive on the `q³ + 1` points of
the orbit of the line spanned by the first basis vector, the isotropic points of its Hermitian
form, and is not 3-transitive there (README 3.3). -/
theorem isMultiplyPretransitive_two_specialUnitaryGroup (q : TauCeti.PrimePower)
    (hv : (TauCeti.LieTypeIndex.twistedA 2 q).Valid) :
    let d : TauCeti.ValidLieTypeIndex := ⟨.twistedA 2 q, hv⟩
    let K := GaloisField d.characteristic (d.fieldExponent * 2)
    let SU := TauCeti.fixedSubgroup (d.galoisFieldTwistedFrobenius 2)
    let pt : Projectivization K (Fin 3 → K) := Projectivization.mk K (Pi.single 0 1) (by simp)
    IsMultiplyPretransitive SU (orbit SU pt) 2 ∧ Nat.card (orbit SU pt) = q.card ^ 3 + 1 ∧
      ¬ IsMultiplyPretransitive SU (orbit SU pt) 3 := sorry

/-- The Suzuki group is 2-transitive on the cosets of its Borel subgroup (README 3.4). -/
theorem isMultiplyPretransitive_two_suzukiGroup {m : ℕ} (hm : m ≠ 0) :
    IsMultiplyPretransitive (TauCeti.suzukiGroup m)
      (TauCeti.suzukiGroup m ⧸ TauCeti.Suzuki.borelSubgroupOf m) 2 := sorry

/-- The Suzuki group `Sz(q)`, `q = 2 ^ (2m + 1)`, acts on `q² + 1` points (README 3.4). -/
theorem natCard_suzukiGroup_quotient_borelSubgroupOf {m : ℕ} (hm : m ≠ 0) :
    Nat.card (TauCeti.suzukiGroup m ⧸ TauCeti.Suzuki.borelSubgroupOf m) =
      (2 ^ (2 * m + 1)) ^ 2 + 1 := sorry

/-- The order of the Suzuki group (README 3.4). -/
theorem natCard_suzukiGroup {m : ℕ} (hm : m ≠ 0) :
    Nat.card (TauCeti.suzukiGroup m) =
      (2 ^ (2 * m + 1)) ^ 2 * ((2 ^ (2 * m + 1)) ^ 2 + 1) * (2 ^ (2 * m + 1) - 1) := sorry

/-- The Suzuki group is not 3-transitive on the cosets of its Borel subgroup (README 3.4). -/
theorem not_isMultiplyPretransitive_three_suzukiGroup {m : ℕ} (hm : m ≠ 0) :
    ¬ IsMultiplyPretransitive (TauCeti.suzukiGroup m)
      (TauCeti.suzukiGroup m ⧸ TauCeti.Suzuki.borelSubgroupOf m) 3 := sorry

/-! ### The Ree groups (README 3.5) -/

section Ree

variable (m : ℕ)

/-- The root element `x(t, u, v)` of the Ree group `²G₂(3 ^ (2m + 1))`, with `θ = 3 ^ m`
(README 3.5). -/
noncomputable def reeRoot (t u v : GaloisField 3 (2 * m + 1)) :
    Matrix (Fin 7) (Fin 7) (GaloisField 3 (2 * m + 1)) :=
  let θ := 3 ^ m
  !![1, t ^ θ, -u ^ θ, (t * u) ^ θ - v ^ θ, -u - t ^ (3 * θ + 1) - (t * v) ^ θ,
      -v - (u * v) ^ θ - t ^ (3 * θ + 2) - t ^ θ * u ^ (2 * θ),
      t ^ θ * v - u ^ (θ + 1) + t ^ (4 * θ + 2) - v ^ (2 * θ) - t ^ (3 * θ + 1) * u ^ θ
        - (t * u * v) ^ θ;
    0, 1, t, u ^ θ + t ^ (θ + 1), -t ^ (2 * θ + 1) - v ^ θ,
      -u ^ (2 * θ) + t ^ (θ + 1) * u ^ θ + t * v ^ θ,
      v + t * u - t ^ (2 * θ + 1) * u ^ θ - (u * v) ^ θ - t ^ (3 * θ + 2) - t ^ (θ + 1) * v ^ θ;
    0, 0, 1, t ^ θ, -t ^ (2 * θ), v ^ θ + (t * u) ^ θ,
      u + t ^ (3 * θ + 1) - (t * v) ^ θ - t ^ (2 * θ) * u ^ θ;
    0, 0, 0, 1, t ^ θ, u ^ θ, (t * u) ^ θ - v ^ θ;
    0, 0, 0, 0, 1, -t, u ^ θ + t ^ (θ + 1);
    0, 0, 0, 0, 0, 1, -t ^ θ;
    0, 0, 0, 0, 0, 0, 1]

/-- The torus element `h(l)` of the Ree group (README 3.5). -/
noncomputable def reeTorus (l : (GaloisField 3 (2 * m + 1))ˣ) :
    Matrix (Fin 7) (Fin 7) (GaloisField 3 (2 * m + 1)) :=
  let θ := 3 ^ m
  Matrix.diagonal ![((l ^ θ : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)),
    ((l * (l ^ θ)⁻¹ : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)),
    ((l ^ (2 * θ) * l⁻¹ : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)), 1,
    ((l * (l ^ (2 * θ))⁻¹ : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)),
    ((l ^ θ * l⁻¹ : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)),
    (((l ^ θ)⁻¹ : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1))]

/-- The Weyl element `r` of the Ree group: `-1` on the antidiagonal (README 3.5). -/
noncomputable def reeWeyl : Matrix (Fin 7) (Fin 7) (GaloisField 3 (2 * m + 1)) :=
  Matrix.of fun i j => if (i : ℕ) + (j : ℕ) = 6 then -1 else 0

/-- The Ree group `²G₂(3 ^ (2m + 1))` as a group of `7 × 7` matrices (README 3.5). -/
noncomputable def reeGroup : Subgroup (GL (Fin 7) (GaloisField 3 (2 * m + 1))) :=
  Subgroup.closure {g | (∃ t u v, (g : Matrix (Fin 7) (Fin 7) _) = reeRoot m t u v) ∨
    (∃ l, (g : Matrix (Fin 7) (Fin 7) _) = reeTorus m l) ∨
    (g : Matrix (Fin 7) (Fin 7) _) = reeWeyl m}

/-- The multiplication law of the root elements (README 3.5). -/
theorem reeRoot_mul (t u v t' u' v' : GaloisField 3 (2 * m + 1)) :
    reeRoot m t u v * reeRoot m t' u' v' =
      reeRoot m (t + t') (u + u' - t * t' ^ (3 * 3 ^ m))
        (v + v' - t' * u + t * t' ^ (3 * 3 ^ m + 1) - t ^ 2 * t' ^ (3 * 3 ^ m)) := sorry

/-- The norm `N(t, u, v)`, the top right entry of a root element, vanishes only at the identity
(README 3.5). -/
theorem reeRoot_zero_six_eq_zero_iff (t u v : GaloisField 3 (2 * m + 1)) :
    reeRoot m t u v 0 6 = 0 ↔ t = 0 ∧ u = 0 ∧ v = 0 := sorry

/-- The order of the Ree group (README 3.5). -/
theorem natCard_reeGroup :
    Nat.card (reeGroup m) =
      (3 ^ (2 * m + 1)) ^ 3 * ((3 ^ (2 * m + 1)) ^ 3 + 1) * (3 ^ (2 * m + 1) - 1) := sorry

/-- The Ree group `reeGroup m` is 2-transitive on the `q³ + 1` points of the orbit of the line
spanned by the first basis vector, and not 3-transitive there (README 3.5). -/
theorem isMultiplyPretransitive_two_reeGroup :
    let K := GaloisField 3 (2 * m + 1)
    let pt : Projectivization K (Fin 7 → K) := Projectivization.mk K (Pi.single 0 1) (by simp)
    IsMultiplyPretransitive (reeGroup m) (orbit (reeGroup m) pt) 2 ∧
      Nat.card (orbit (reeGroup m) pt) = (3 ^ (2 * m + 1)) ^ 3 + 1 ∧
      ¬ IsMultiplyPretransitive (reeGroup m) (orbit (reeGroup m) pt) 3 := sorry

/-- For `m ≥ 1` the matrix group `reeGroup m` is isomorphic to the Ree group `²G₂(3 ^ (2m + 1))`
of the classification index (README 3.5). -/
theorem nonempty_mulEquiv_reeGroup (hv : (TauCeti.LieTypeIndex.reeG2 m).Valid) :
    Nonempty (reeGroup m ≃* TauCeti.CFSGIndex.Group (.lie ⟨.reeG2 m, hv⟩)) := sorry

end Ree

section Symplectic

attribute [local instance] arrowAction

/-- The symplectic group `Sp_2m(2)`, `m ≥ 3`, acts on the quadratic forms on
`Fin (m + m) → ZMod 2` whose polar form is the form of `TauCeti.JFin m (ZMod 2)`, by
`(g • θ) v = θ (g⁻¹ v)` (Mathlib's `arrowAction`). The orbit of such a form has
`2 ^ (m - 1) * (2 ^ m + 1)` or `2 ^ (m - 1) * (2 ^ m - 1)` points, and the group is 2-transitive
and not 3-transitive on it (README 3.6). -/
theorem isMultiplyPretransitive_two_GLSymplecticFin_quadraticForm {m : ℕ} (hm : 3 ≤ m)
    (θ : (Fin (m + m) → ZMod 2) → ZMod 2)
    (hθ : ∀ u v, θ (u + v) = θ u + θ v + u ⬝ᵥ (TauCeti.JFin m (ZMod 2) *ᵥ v)) :
    IsMultiplyPretransitive (TauCeti.GLSymplecticFin m (ZMod 2))
        (orbit (TauCeti.GLSymplecticFin m (ZMod 2)) θ) 2 ∧
      (Nat.card (orbit (TauCeti.GLSymplecticFin m (ZMod 2)) θ) = 2 ^ (m - 1) * (2 ^ m + 1) ∨
        Nat.card (orbit (TauCeti.GLSymplecticFin m (ZMod 2)) θ) = 2 ^ (m - 1) * (2 ^ m - 1)) ∧
      ¬ IsMultiplyPretransitive (TauCeti.GLSymplecticFin m (ZMod 2))
        (orbit (TauCeti.GLSymplecticFin m (ZMod 2)) θ) 3 := sorry

end Symplectic

end Families

/-! ## Layer 4: the eleven further almost simple cases -/

section Mathieu

open TauCeti.Sporadic

/-- `M11` is sharply 4-transitive on eleven points (README 4.1). -/
theorem isMultiplyPretransitive_four_M11 :
    IsMultiplyPretransitive M11 (Fin 11) 4 ∧ IsCancelSMul M11 (Fin 4 ↪ Fin 11) := sorry

/-- `M12` is sharply 5-transitive on twelve points (README 4.1). -/
theorem isMultiplyPretransitive_five_M12 :
    IsMultiplyPretransitive M12 (Fin 12) 5 ∧ IsCancelSMul M12 (Fin 5 ↪ Fin 12) := sorry

/-- `M24` is 5-transitive and not 6-transitive on twenty-four points (README 4.1). -/
theorem isMultiplyPretransitive_five_M24 :
    IsMultiplyPretransitive M24 (Fin 24) 5 ∧ ¬ IsMultiplyPretransitive M24 (Fin 24) 6 := sorry

/-- No group of permutations of twenty-four points normalizing `M24` is 6-transitive
(README 4.1). -/
theorem not_isMultiplyPretransitive_six_of_M24_normal (G : Subgroup (Equiv.Perm (Fin 24)))
    (hle : M24 ≤ G) (hn : (M24.subgroupOf G).Normal) :
    ¬ IsMultiplyPretransitive G (Fin 24) 6 := sorry

end Mathieu

/-- `PSL₂(11)` is 2-transitive and not 3-transitive on the eleven cosets of the image of the
subgroup of `SL₂(ZMod 11)` generated by `!![0, -1; 1, 0]` and `!![0, 2; 5, 1]` (README 4.2). -/
theorem isMultiplyPretransitive_two_psl_two_eleven :
    let L : Subgroup (Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11)) :=
      (Subgroup.closure {g : Matrix.SpecialLinearGroup (Fin 2) (ZMod 11) |
        (g : Matrix (Fin 2) (Fin 2) (ZMod 11)) = !![0, -1; 1, 0] ∨
          (g : Matrix (Fin 2) (Fin 2) (ZMod 11)) = !![0, 2; 5, 1]}).map (QuotientGroup.mk' _)
    Nat.card (Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11) ⧸ L) = 11 ∧
      IsMultiplyPretransitive (Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11))
        (Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11) ⧸ L) 2 ∧
      ¬ IsMultiplyPretransitive (Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11))
        (Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11) ⧸ L) 3 := sorry

/-- The subgroup of `GL₄(ZMod 2)` generated by the two matrices of README 2.4 is isomorphic to
the alternating group on seven letters, and is 2-transitive and not 3-transitive on the fifteen
nonzero vectors (README 4.3). -/
theorem isMultiplyPretransitive_two_nonzeroVectors_A7 :
    let H : Subgroup (GL (Fin 4) (ZMod 2)) := Subgroup.closure
      {g | (g : Matrix (Fin 4) (Fin 4) (ZMod 2)) =
          !![1, 1, 1, 1; 0, 0, 1, 1; 1, 0, 1, 0; 0, 1, 0, 0] ∨
        (g : Matrix (Fin 4) (Fin 4) (ZMod 2)) = !![1, 1, 0, 0; 1, 0, 0, 0; 0, 0, 1, 1; 0, 0, 1, 0]}
    Nonempty (H ≃* alternatingGroup (Fin 7)) ∧
      IsMultiplyPretransitive H
        (Units.nonZeroSubMul (Matrix (Fin 4) (Fin 4) (ZMod 2)) (Fin 4 → ZMod 2)) 2 ∧
      ¬ IsMultiplyPretransitive H
        (Units.nonZeroSubMul (Matrix (Fin 4) (Fin 4) (ZMod 2)) (Fin 4 → ZMod 2)) 3 := sorry

/-- The automorphism group of `PSL₂(8)` has order `1512`, and it is 2-transitive and not
3-transitive on the `28` Sylow 3-subgroups of `PSL₂(8)` (README 4.6). -/
theorem isMultiplyPretransitive_two_mulAut_psl_two_eight :
    let T := Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 3)
    Nat.card (MulAut T) = 1512 ∧ Nat.card (Sylow 3 T) = 28 ∧
      IsMultiplyPretransitive (MulAut T) (Sylow 3 T) 2 ∧
      ¬ IsMultiplyPretransitive (MulAut T) (Sylow 3 T) 3 := sorry

/-! ## Layer 5: the classification statements -/

section Statements

open TauCeti

local instance (q : PrimePower) : Fact q.p.Prime := ⟨q.prime_p⟩

/-- The rows of the table of almost simple 2-transitive groups (README 5.1). -/
inductive AlmostSimpleRow : Type
  /-- `A_n` on `n` points. -/
  | alternating (n : ℕ) (hn : 5 ≤ n)
  /-- `PSL_d(q)` on the points of the projective space. -/
  | psl (d : ℕ) (q : PrimePower) (hd : 2 ≤ d) (hdq : ¬(d = 2 ∧ q.card ≤ 3))
  /-- `PSU₃(q)`, `q ≥ 3`, on `q³ + 1` points. -/
  | psu (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
  /-- `Sz(2 ^ (2m + 1))`, `m ≥ 1`, on `q² + 1` points. -/
  | suzuki (m : ℕ) (hv : (LieTypeIndex.suzuki m).Valid)
  /-- `²G₂(3 ^ (2m + 1))`, `m ≥ 1`, on `q³ + 1` points. -/
  | ree (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid)
  /-- `Sp_2m(2)`, `m ≥ 3`, on `2 ^ (m - 1) * (2 ^ m + 1)` points. -/
  | spPlus (m : ℕ) (hm : 3 ≤ m)
  /-- `Sp_2m(2)`, `m ≥ 3`, on `2 ^ (m - 1) * (2 ^ m - 1)` points. -/
  | spMinus (m : ℕ) (hm : 3 ≤ m)
  /-- `PSL₂(11)` on 11 points. -/
  | psl2_11
  /-- `PSL₂(8)` on 28 points. -/
  | psl2_8
  /-- `A₇` on 15 points. -/
  | a7
  /-- `M11` on 11 points. -/
  | m11
  /-- `M11` on 12 points. -/
  | m11_12
  /-- `M12` on 12 points. -/
  | m12
  /-- `M22` on 22 points. -/
  | m22
  /-- `M23` on 23 points. -/
  | m23
  /-- `M24` on 24 points. -/
  | m24
  /-- The Higman–Sims group on 176 points. -/
  | hs
  /-- The Conway group `Co3` on 276 points. -/
  | co3

namespace AlmostSimpleRow

/-- The socle of a row (README 5.1). -/
abbrev Socle : AlmostSimpleRow → Type
  | alternating n _ => alternatingGroup (Fin n)
  | psl d q _ _ => Matrix.ProjectiveSpecialLinearGroup (Fin d) (GaloisField q.p q.exponent)
  | psu q hv => CFSGIndex.Group (.lie ⟨.twistedA 2 q, hv⟩)
  | suzuki m hv => CFSGIndex.Group (.lie ⟨.suzuki m, hv⟩)
  | ree m hv => CFSGIndex.Group (.lie ⟨.reeG2 m, hv⟩)
  | spPlus m _ => GLSymplecticFin m (ZMod 2)
  | spMinus m _ => GLSymplecticFin m (ZMod 2)
  | psl2_11 => Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11)
  | psl2_8 => Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 3)
  | a7 => alternatingGroup (Fin 7)
  | m11 => CFSGIndex.Group (.sporadic .M11)
  | m11_12 => CFSGIndex.Group (.sporadic .M11)
  | m12 => CFSGIndex.Group (.sporadic .M12)
  | m22 => CFSGIndex.Group (.sporadic .M22)
  | m23 => CFSGIndex.Group (.sporadic .M23)
  | m24 => CFSGIndex.Group (.sporadic .M24)
  | hs => CFSGIndex.Group (.sporadic .HS)
  | co3 => CFSGIndex.Group (.sporadic .Co3)

noncomputable instance (r : AlmostSimpleRow) : Group r.Socle := by
  cases r <;> infer_instance

/-- The degree of a row (README 5.1). -/
def degree : AlmostSimpleRow → ℕ
  | alternating n _ => n
  | psl d q _ _ => (q.card ^ d - 1) / (q.card - 1)
  | psu q _ => q.card ^ 3 + 1
  | suzuki m _ => (2 ^ (2 * m + 1)) ^ 2 + 1
  | ree m _ => (3 ^ (2 * m + 1)) ^ 3 + 1
  | spPlus m _ => 2 ^ (m - 1) * (2 ^ m + 1)
  | spMinus m _ => 2 ^ (m - 1) * (2 ^ m - 1)
  | psl2_11 => 11
  | psl2_8 => 28
  | a7 => 15
  | m11 => 11
  | m11_12 => 12
  | m12 => 12
  | m22 => 22
  | m23 => 23
  | m24 => 24
  | hs => 176
  | co3 => 276

/-- Every socle of the table is a finite nonabelian simple group (README 5.1). -/
theorem isSimpleGroup_socle (r : AlmostSimpleRow) :
    Finite r.Socle ∧ IsSimpleGroup r.Socle ∧ ¬ IsMulCommutative r.Socle := sorry

end AlmostSimpleRow

/-- **The almost simple statement, with degrees** (README 5.2): the socle of a finite almost
simple 2-transitive group, and its number of points, are those of a row of the table. This is a
proposition; the roadmap does not prove it. -/
def AlmostSimpleDegreeStatement : Prop :=
  ∀ (G : Type u) [Group G] [Finite G] (Ω : Type v) [MulAction G Ω] [FaithfulSMul G Ω]
    [IsMultiplyPretransitive G Ω 2] (T : Subgroup G),
    T.Normal → IsSimpleGroup T → ¬ IsMulCommutative T → centralizer (T : Set G) = ⊥ →
      ∃ r : AlmostSimpleRow, Nonempty (T ≃* r.Socle) ∧ Nat.card Ω = r.degree

/-- Hering's classes of linear groups (README 5.3), for a group `H` of additive automorphisms of
a finite additive group `V`: the necessary conditions, in the nine classes A1 to A4, B1, B2
and C1 to C3, for `H` to be transitive on the nonzero elements of `V`. -/
def IsHeringClass {V : Type*} [AddCommGroup V] (H : Subgroup (V ≃ₗ[ℤ] V)) : Prop :=
  -- A1: semilinear in dimension one
  (∃ (K : Type) (_ : Field K) (_ : Module K V),
      Module.finrank K V = 1 ∧ H ≤ semilinearGroup K V) ∨
  -- A2: the special linear group is normal in `H`
  (∃ (K : Type) (_ : Field K) (_ : Module K V),
      2 ≤ Module.finrank K V ∧ specialLinearInt K V ≤ H ∧
        ((specialLinearInt K V).subgroupOf H).Normal) ∨
  -- A3: the isometry group of a nondegenerate alternating form is normal in `H`
  (∃ (K : Type) (_ : Field K) (_ : Module K V) (B : LinearMap.BilinForm K V),
      4 ≤ Module.finrank K V ∧ B.IsAlt ∧ B.Nondegenerate ∧ isometryInt B ≤ H ∧
        ((isometryInt B).subgroupOf H).Normal) ∨
  -- A4: dimension six in characteristic two, with a normal subgroup `G₂(q)'`
  (∃ (K : Type) (_ : Field K) (_ : Module K V),
      CharP K 2 ∧ Module.finrank K V = 6 ∧ H ≤ semilinearGroup K V ∧
        ∃ N : Subgroup H, N.Normal ∧
          ((∃ (q : PrimePower) (hv : (LieTypeIndex.G2 q).Valid), q.card = Nat.card K ∧
              Nonempty (N ≃* CFSGIndex.Group (.lie ⟨.G2 q, hv⟩))) ∨
            (Nat.card K = 2 ∧
              ∃ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.card = 3 ∧
                Nonempty (N ≃* CFSGIndex.Group (.lie ⟨.twistedA 2 q, hv⟩))))) ∨
  -- B1: a normal quaternion group, in degrees 5², 7², 11², 23²
  (Nat.card V ∈ ({5 ^ 2, 7 ^ 2, 11 ^ 2, 23 ^ 2} : Set ℕ) ∧
      ∃ N : Subgroup H, N.Normal ∧ Nonempty (N ≃* QuaternionGroup 2)) ∨
  -- B2: a normal extraspecial group of order 32, in degree 3⁴
  (Nat.card V = 3 ^ 4 ∧
      ∃ R : Subgroup H, R.Normal ∧ Nat.card R = 32 ∧ ∃ Q D : Subgroup H,
        Q ⊔ D = R ∧ (∀ x ∈ Q, ∀ y ∈ D, x * y = y * x) ∧
          Nonempty (Q ≃* QuaternionGroup 2) ∧ Nonempty (D ≃* DihedralGroup 4)) ∨
  -- C1: `A₆` or `A₇` in degree 2⁴
  (Nat.card V = 2 ^ 4 ∧
      (Nonempty (H ≃* alternatingGroup (Fin 6)) ∨ Nonempty (H ≃* alternatingGroup (Fin 7)))) ∨
  -- C2: `SL₂(13)` in degree 3⁶
  (Nat.card V = 3 ^ 6 ∧ Nonempty (H ≃* Matrix.SpecialLinearGroup (Fin 2) (ZMod 13))) ∨
  -- C3: a normal `SL₂(5)`, in degrees 9², 11², 19², 29², 59²
  (Nat.card V ∈ ({9 ^ 2, 11 ^ 2, 19 ^ 2, 29 ^ 2, 59 ^ 2} : Set ℕ) ∧
      ∃ N : Subgroup H, N.Normal ∧
        Nonempty (N ≃* Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)))

/-- **The affine statement** (README 5.3; Hering's theorem): a group of automorphisms of a
finite additive group that is transitive on the nonzero elements lies in one of Hering's
classes. This is a proposition; the roadmap does not prove it. -/
def AffineStatement : Prop :=
  ∀ (V : Type u) [AddCommGroup V] [Finite V] [Nontrivial V] (H : Subgroup (V ≃ₗ[ℤ] V)),
    (∀ v w : V, v ≠ 0 → w ≠ 0 → ∃ h ∈ H, h v = w) → IsHeringClass H

/-- The affine statement in `Type` implies it in every universe (README 5.3). -/
theorem affineStatement_of_zero (h : AffineStatement.{0}) : AffineStatement.{u} := sorry

/-- The almost simple statement with degrees, for groups and sets in `Type`, implies it in all
universes (README 5.2). -/
theorem almostSimpleDegreeStatement_of_zero (h : AlmostSimpleDegreeStatement.{0, 0}) :
    AlmostSimpleDegreeStatement.{u, v} := sorry

/-- **The finite 2-transitive groups, with degrees** (README 5.4). Assuming the affine and
almost simple statements, a finite faithful 2-transitive group on at least two points is the
group of all maps `v ↦ b + h v` of a finite additive group `V`, with `h` in a group `H` of
automorphisms of `V` in one of Hering's classes, or it has a nonabelian simple normal subgroup
with trivial centralizer whose isomorphism type and number of points are those of a row of the
table. -/
theorem affine_or_almostSimple_of_statements (hA : AffineStatement.{u})
    (hS : AlmostSimpleDegreeStatement.{u, v}) (G : Type u) [Group G] [Finite G] (Ω : Type v)
    [MulAction G Ω] [FaithfulSMul G Ω] [Nontrivial Ω] [IsMultiplyPretransitive G Ω 2] :
    (∃ (V : Type u) (_ : AddCommGroup V) (_ : Finite V) (H : Subgroup (V ≃ₗ[ℤ] V)) (f : Ω ≃ V),
        IsHeringClass H ∧ ∀ σ : Equiv.Perm V,
          (∃ g : G, ∀ x : Ω, σ (f x) = f (g • x)) ↔ ∃ b : V, ∃ h ∈ H, ∀ v : V, σ v = b + h v) ∨
      (∃ T : Subgroup G, T.Normal ∧ IsSimpleGroup T ∧ ¬ IsMulCommutative T ∧
        centralizer (T : Set G) = ⊥ ∧
          ∃ r : AlmostSimpleRow, Nonempty (T ≃* r.Socle) ∧ Nat.card Ω = r.degree) := sorry

end Statements

end TauCetiRoadmap.FiniteTwoTransitiveGroups
