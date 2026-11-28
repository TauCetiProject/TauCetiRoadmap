module

public import Mathlib
public import TauCeti.GroupTheory.SpecificGroups.Affine.Primitive
public import TauCeti.LinearAlgebra.AffineSpace.AffineEquiv

/-!
# Socles of primitive permutation groups: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions, all with real bodies, that those statements need: the base-point bijection of a
regular action and the action of the affine group `V ≃ᵃ[K] V` on `V`. Every other target, with
its API and its Checks, is specified in `README.md` only; in particular the homomorphism
`toAffine` of README 3.3 appears here only through `exists_affine_of_regular_normal`.

Minimal normal subgroups, the socle and almost simple groups belong to the FiniteGroupInvariants
roadmap (§§0.3, 0.7, 1.5) and are not declarations of the pinned libraries. The statements below
that mention them are written with those definitions unfolded: `IsMinimalNormal` repeats the
definition of FiniteGroupInvariants §0.3 word for word, and the almost simple alternative of
`exists_regular_or_almostSimple_of_two_pretransitive` is the body of its `IsAlmostSimple` with
the witness named.
-/

@[expose] public section

namespace TauCetiRoadmap.PrimitiveGroupSocles

open MulAction Subgroup

/-! ## Layer 1: regular actions and regular normal subgroups -/

section Regular

variable {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]

/-- The base-point bijection of a regular action (README 1.1): for a transitive and free action
of `N` on `Ω` and a point `a`, the orbit map `n ↦ n • a`. -/
noncomputable def regularEquiv (N : Type*) [Group N] [MulAction N Ω] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] (a : Ω) : N ≃ Ω :=
  Equiv.ofBijective (fun n => n • a)
    ⟨fun _ _ h => IsCancelSMul.right_cancel _ _ a h, fun b => exists_smul_eq N a b⟩

/-- A regular normal subgroup is complemented by every point stabilizer (README 1.3). -/
theorem isComplement'_stabilizer_of_regular (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] (a : Ω) : N.IsComplement' (stabilizer G a) := sorry

/-- The base-point bijection of a regular normal subgroup `N` carries the conjugation action of
the stabilizer of the base point on `N` to its action on `Ω` (README 1.3). -/
theorem smul_regularEquiv_of_mem_stabilizer (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] (a : Ω) {g : G} (hg : g ∈ stabilizer G a) (n : N) :
    g • regularEquiv N a n = regularEquiv N a (MulAut.conjNormal g n) := sorry

/-- A regular normal subgroup of a finite 2-transitive group is elementary abelian
(README 1.4). -/
theorem exists_prime_pow_eq_one_of_regular_normal [Finite Ω] [Nonempty Ω]
    [IsMultiplyPretransitive G Ω 2]
    (N : Subgroup G) [N.Normal] [IsPretransitive N Ω] [IsCancelSMul N Ω] :
    IsMulCommutative N ∧ ∃ p : ℕ, p.Prime ∧ ∀ n : N, n ^ p = 1 := sorry

/-- A regular normal subgroup of a 3-transitive group of degree at least four has exponent two
(README 1.4). -/
theorem sq_eq_one_of_regular_normal_of_three_pretransitive [IsMultiplyPretransitive G Ω 3]
    (hΩ : 4 ≤ ENat.card Ω) (N : Subgroup G) [N.Normal] [IsPretransitive N Ω] [IsCancelSMul N Ω]
    (n : N) : n ^ 2 = 1 := sorry

/-- A regular normal subgroup of a 2-primitive group of degree at least four has exponent two
(README 1.4; Dixon–Mortimer, Theorem 7.2A). -/
theorem sq_eq_one_of_regular_normal_of_two_preprimitive [IsMultiplyPreprimitive G Ω 2]
    (hΩ : 4 ≤ ENat.card Ω) (N : Subgroup G) [N.Normal] [IsPretransitive N Ω] [IsCancelSMul N Ω]
    (n : N) : n ^ 2 = 1 := sorry

/-- A 4-transitive group of degree at least four with a regular normal subgroup has degree
exactly four (README 1.4). -/
theorem natCard_eq_four_of_regular_normal_of_four_pretransitive [IsMultiplyPretransitive G Ω 4]
    (hΩ : 4 ≤ ENat.card Ω) (N : Subgroup G) [N.Normal] [IsPretransitive N Ω] [IsCancelSMul N Ω] :
    Nat.card Ω = 4 := sorry

/-- The centralizer of a regular permutation group is regular (README 1.2). -/
theorem isPretransitive_centralizer_of_regular (H : Subgroup (Equiv.Perm Ω)) [IsPretransitive H Ω]
    [IsCancelSMul H Ω] : IsPretransitive (centralizer (H : Set (Equiv.Perm Ω))) Ω := sorry

/-- A primitive permutation group with a nontrivial point stabilizer has trivial centralizer in
the symmetric group (README 1.2). -/
theorem centralizer_eq_bot_of_isPreprimitive (H : Subgroup (Equiv.Perm Ω)) [IsPreprimitive H Ω]
    (hreg : ¬ IsCancelSMul H Ω) : centralizer (H : Set (Equiv.Perm Ω)) = ⊥ := sorry

end Regular

/-! ## Layer 2: the socle of a primitive group -/

section Socle

variable {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]

/-- A minimal normal subgroup. This repeats `IsMinimalNormal` of FiniteGroupInvariants §0.3,
which owns the definition and its API. -/
def IsMinimalNormal (N : Subgroup G) : Prop :=
  N.Normal ∧ N ≠ ⊥ ∧ ∀ M ≤ N, M.Normal → M = ⊥ ∨ M = N

/-- A minimal normal subgroup of a faithful primitive group is transitive, and its centralizer
is semiregular (README 2.1). -/
theorem IsMinimalNormal.isPretransitive [FaithfulSMul G Ω] [IsPreprimitive G Ω] {K : Subgroup G}
    (hK : IsMinimalNormal K) :
    IsPretransitive K Ω ∧ IsCancelSMul (centralizer (K : Set G)) Ω := sorry

/-- A commutative minimal normal subgroup of a faithful primitive group is regular, equal to
its own centralizer, and the only minimal normal subgroup (README 2.2). -/
theorem IsMinimalNormal.regular_of_commutative [FaithfulSMul G Ω] [IsPreprimitive G Ω]
    {K : Subgroup G} (hK : IsMinimalNormal K) [IsMulCommutative K] :
    IsCancelSMul K Ω ∧ centralizer (K : Set G) = K ∧
      ∀ L : Subgroup G, IsMinimalNormal L → L = K := sorry

/-- A commutative minimal normal subgroup of a finite faithful primitive group is elementary
abelian, and the number of points is its order (README 2.2). -/
theorem IsMinimalNormal.exists_prime_pow_eq_one_of_commutative [Finite G] [Nonempty Ω]
    [FaithfulSMul G Ω] [IsPreprimitive G Ω] {K : Subgroup G} (hK : IsMinimalNormal K)
    [IsMulCommutative K] :
    (∃ p : ℕ, p.Prime ∧ ∀ n : K, n ^ p = 1) ∧ Nat.card Ω = Nat.card K := sorry

/-- A faithful primitive group with two distinct minimal normal subgroups `K` and `L`: each is
the centralizer of the other, both are regular and nonabelian, they are isomorphic, and there is
no third (README 2.2; Dixon–Mortimer, Theorem 4.3B). -/
theorem IsMinimalNormal.eq_centralizer_of_ne [FaithfulSMul G Ω] [IsPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L) :
    L = centralizer (K : Set G) ∧ K = centralizer (L : Set G) ∧
      IsCancelSMul K Ω ∧ IsCancelSMul L Ω ∧ ¬ IsMulCommutative K ∧ ¬ IsMulCommutative L ∧
      Nonempty (K ≃* L) ∧
      ∀ M : Subgroup G, IsMinimalNormal M → M = K ∨ M = L := sorry

end Socle

/-! ## Layer 3: affine groups -/

section Affine

variable (K : Type*) [Ring K] (V : Type*) [AddCommGroup V] [Module K V]

/-- The affine group `V ≃ᵃ[K] V` acts on `V` by evaluation (README 3.1). -/
instance applyMulAction : MulAction (V ≃ᵃ[K] V) V where
  smul g v := g v
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

@[simp]
theorem affineEquiv_smul_def (g : V ≃ᵃ[K] V) (v : V) : g • v = g v := rfl

/-- The translations form a regular normal subgroup of the affine group, and the affine group
is the semidirect product of the translations by the linear automorphisms (README 3.1). -/
theorem isComplement'_range_constVAddHom_stabilizer_zero :
    (AffineEquiv.constVAddHom K V).range.IsComplement' (stabilizer (V ≃ᵃ[K] V) (0 : V)) := sorry

variable {K V} in
/-- The group `V ⋊ H` of affine maps with linear part in `H` is 2-transitive on `V` exactly when
`H` is transitive on the nonzero vectors (README 3.2). -/
theorem isMultiplyPretransitive_two_comap_linearHom_iff (H : Subgroup (V ≃ₗ[K] V)) :
    IsMultiplyPretransitive (H.comap (AffineEquiv.linearHom : (V ≃ᵃ[K] V) →* (V ≃ₗ[K] V))) V 2 ↔
      ∀ v w : V, v ≠ 0 → w ≠ 0 → ∃ h ∈ H, h v = w := sorry

variable {K V} in
/-- `V ⋊ H` is primitive on `V` exactly when `H` leaves invariant no additive subgroup of `V`
other than `⊥` and `⊤` (README 3.2). -/
theorem isPreprimitive_comap_linearHom_iff (H : Subgroup (V ≃ₗ[K] V)) :
    IsPreprimitive (H.comap (AffineEquiv.linearHom : (V ≃ᵃ[K] V) →* (V ≃ₗ[K] V))) V ↔
      ∀ W : AddSubgroup V, (∀ h ∈ H, ∀ w ∈ W, h w ∈ W) → W = ⊥ ∨ W = ⊤ := sorry

/-- The full affine group of a vector space over a division ring is 2-transitive
(README 3.1). -/
theorem isMultiplyPretransitive_two_affineEquiv (K : Type*) [DivisionRing K] (V : Type*)
    [AddCommGroup V] [Module K V] : IsMultiplyPretransitive (V ≃ᵃ[K] V) V 2 := sorry

/-- The full affine group of a vector space over the field with two elements is 3-transitive
(README 3.1). -/
theorem isMultiplyPretransitive_three_affineEquiv_zmod_two (V : Type*) [AddCommGroup V]
    [Module (ZMod 2) V] : IsMultiplyPretransitive (V ≃ᵃ[ZMod 2] V) V 3 := sorry

/-- Tau Ceti's one-dimensional affine group `F ⋊ Fˣ` of a field is the affine group of `F` as a
vector space over itself, compatibly with the two actions on `F` (README 3.1). -/
theorem exists_affineGroup_mulEquiv_affineEquiv (F : Type*) [Field F] :
    ∃ e : TauCeti.AffineGroup F ≃* (F ≃ᵃ[F] F), ∀ (g : TauCeti.AffineGroup F) (x : F),
      e g x = g • x := sorry

/-- **Recognition of affine groups** (README 3.3). A faithful permutation group with a regular
normal subgroup `N` that is abelian of prime exponent `p` is, in coordinates, a group of affine
transformations of a vector space over `𝔽_p` in which `N` is the group of all translations. -/
theorem exists_affine_of_regular_normal {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]
    [Nonempty Ω] [FaithfulSMul G Ω] (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] [IsMulCommutative N] (p : ℕ) [Fact p.Prime] (hp : ∀ n : N, n ^ p = 1) :
    ∃ (V : Type _) (_ : AddCommGroup V) (_ : Module (ZMod p) V) (f : Ω ≃ V)
      (φ : G →* (V ≃ᵃ[ZMod p] V)),
      Function.Injective φ ∧ (∀ (g : G) (x : Ω), f (g • x) = φ g (f x)) ∧
        N.map φ = (AffineEquiv.constVAddHom (ZMod p) V).range := sorry

/-- **Recognition over `ℤ`** (README 3.3). A faithful permutation group with a commutative
regular normal subgroup `N` is a group of affine transformations of an additive group in which
`N` is the group of all translations; no prime is involved. -/
theorem exists_affine_int_of_regular_normal {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]
    [Nonempty Ω] [FaithfulSMul G Ω] (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] [IsMulCommutative N] :
    ∃ (V : Type _) (_ : AddCommGroup V) (f : Ω ≃ V) (φ : G →* (V ≃ᵃ[ℤ] V)),
      Function.Injective φ ∧ (∀ (g : G) (x : Ω), f (g • x) = φ g (f x)) ∧
        N.map φ = (AffineEquiv.constVAddHom ℤ V).range := sorry

/-- Additive automorphisms of a `ZMod p`-module are the same as its `ZMod p`-linear
automorphisms (README 3.3). -/
theorem exists_linearEquiv_zmod_mulEquiv_int (p : ℕ) [Fact p.Prime] (V : Type*) [AddCommGroup V]
    [Module (ZMod p) V] :
    ∃ e : (V ≃ₗ[ZMod p] V) ≃* (V ≃ₗ[ℤ] V), ∀ (g : V ≃ₗ[ZMod p] V) (v : V), e g v = g v := sorry

/-- The group `V ⋊ H` is the case `L = ⊤` of Tau Ceti's `AffineEquiv.semidirectSubgroup`
(README 3.2). -/
theorem comap_linearHom_eq_semidirectSubgroup (H : Subgroup (V ≃ₗ[K] V)) :
    H.comap (AffineEquiv.linearHom : (V ≃ᵃ[K] V) →* (V ≃ₗ[K] V)) =
      AffineEquiv.semidirectSubgroup H ⊤ (fun _ _ _ _ => trivial) := sorry

end Affine

/-! ## Layer 5: Burnside's theorem -/

section Burnside

variable {G : Type*} [Group G] [Finite G] {Ω : Type*} [MulAction G Ω] [FaithfulSMul G Ω]

/-- **Burnside's theorem** (README 5.1; Dixon–Mortimer, Theorem 4.1B; Cameron, Theorem 4.3). A
finite faithful 2-transitive group on at least two points has a normal subgroup contained in
every nontrivial normal subgroup, and it is either regular and elementary abelian, or a
nonabelian simple group with trivial centralizer that acts primitively and not regularly. -/
theorem exists_regular_or_almostSimple_of_two_pretransitive [Nontrivial Ω]
    [IsMultiplyPretransitive G Ω 2] :
    (∃ N : Subgroup G, N.Normal ∧ IsPretransitive N Ω ∧ IsCancelSMul N Ω ∧
        (∃ p : ℕ, p.Prime ∧ ∀ n : N, n ^ p = 1) ∧ IsMulCommutative N ∧
        ∀ M : Subgroup G, M.Normal → M ≠ ⊥ → N ≤ M) ∨
      (∃ T : Subgroup G, T.Normal ∧ IsSimpleGroup T ∧ ¬ IsMulCommutative T ∧
        centralizer (T : Set G) = ⊥ ∧ IsPreprimitive T Ω ∧ ¬ IsCancelSMul T Ω ∧
        ∀ M : Subgroup G, M.Normal → M ≠ ⊥ → T ≤ M) := sorry

/-- **The affine alternative in coordinates** (README 5.2). A finite faithful 2-transitive group
with a nontrivial abelian normal subgroup is a group of affine transformations of a vector space
over a prime field that contains every translation; its degree is a prime power. -/
theorem exists_affine_of_two_pretransitive_of_abelian_normal [IsMultiplyPretransitive G Ω 2]
    (A : Subgroup G) [A.Normal] (hA : A ≠ ⊥) [IsMulCommutative A] :
    ∃ (p : ℕ) (_ : Fact p.Prime) (V : Type _) (_ : AddCommGroup V) (_ : Module (ZMod p) V)
      (f : Ω ≃ V) (φ : G →* (V ≃ᵃ[ZMod p] V)),
      Function.Injective φ ∧ (∀ (g : G) (x : Ω), f (g • x) = φ g (f x)) ∧
        (AffineEquiv.constVAddHom (ZMod p) V).range ≤ φ.range := sorry

end Burnside

end TauCetiRoadmap.PrimitiveGroupSocles
