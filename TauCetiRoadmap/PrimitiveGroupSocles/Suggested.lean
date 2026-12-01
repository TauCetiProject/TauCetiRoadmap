module

public import Mathlib
public import TauCeti.GroupTheory.SpecificGroups.Affine.Primitive
public import TauCeti.LinearAlgebra.AffineSpace.AffineEquiv

/-!
# Socles of primitive permutation groups: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need. Three have real bodies: the base-point bijection of a regular action, the
subaction on the points other than a point fixed by the whole group, and the action of the affine
group `P ≃ᵃ[K] P` on an affine space `P`. The isomorphism `IsMinimalNormal.mulEquivOfNe` is a
target, stated with `sorry` and characterised by the theorem that follows it. Every other target,
with its API and its Checks, is specified in `README.md` only; in particular the affine
representation of README 3.3 appears here only through `exists_affine_of_regular_normal`.

Minimal normal subgroups, the socle and almost simple groups belong to the FiniteGroupInvariants
roadmap (§§0.3, 0.7, 1.5) and are not declarations of the pinned libraries. The statements below
that mention them are written with those definitions unfolded: `IsMinimalNormal` repeats the
definition of FiniteGroupInvariants §0.3 word for word, and the almost simple alternative of
`exists_regular_or_almostSimple_of_two_pretransitive` is the body of its `IsAlmostSimple` with
the witness named.
-/

@[expose] public section

universe u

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

/-- The base-point bijection of a regular normal subgroup `N` carries the conjugation action of
the stabilizer of the base point on `N` to its action on `Ω` (README 1.3). -/
theorem smul_regularEquiv_of_mem_stabilizer (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] (a : Ω) {g : G} (hg : g ∈ stabilizer G a) (n : N) :
    g • regularEquiv N a n = regularEquiv N a (MulAut.conjNormal g n) := sorry

/-- A group with a regular normal subgroup `N` is primitive exactly when no subgroup of `N` other
than `⊥` and `⊤` is invariant under conjugation by the stabilizer of a point (README 1.3). -/
theorem isPreprimitive_iff_of_regular_normal (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] (a : Ω) :
    IsPreprimitive G Ω ↔ ∀ M : Subgroup N,
      (∀ g ∈ stabilizer G a, ∀ m ∈ M, MulAut.conjNormal g m ∈ M) → M = ⊥ ∨ M = ⊤ := sorry

/-- A group with a regular normal subgroup `N` is 2-transitive exactly when the stabilizer of a
point is transitive by conjugation on the nonidentity elements of `N` (README 1.3). -/
theorem isMultiplyPretransitive_two_iff_of_regular_normal (N : Subgroup G) [N.Normal]
    [IsPretransitive N Ω] [IsCancelSMul N Ω] (a : Ω) :
    IsMultiplyPretransitive G Ω 2 ↔ ∀ m n : N, m ≠ 1 → n ≠ 1 →
      ∃ g ∈ stabilizer G a, MulAut.conjNormal g m = n := sorry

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

/-- The centralizer in the symmetric group of a semiregular permutation group is transitive
(README 1.2). -/
theorem isPretransitive_centralizer_of_isCancelSMul (H : Subgroup (Equiv.Perm Ω))
    [IsCancelSMul H Ω] : IsPretransitive (centralizer (H : Set (Equiv.Perm Ω))) Ω := sorry

/-- A primitive permutation group with a nontrivial point stabilizer has trivial centralizer in
the symmetric group (README 1.2). -/
theorem centralizer_eq_bot_of_isPreprimitive (H : Subgroup (Equiv.Perm Ω)) [IsPreprimitive H Ω]
    (hreg : ¬ IsCancelSMul H Ω) : centralizer (H : Set (Equiv.Perm Ω)) = ⊥ := sorry

end Regular

/-! ### Groups of automorphisms acting on the nonidentity elements (README 1.3, 1.4) -/

section Automorphisms

/-- For a group acting on a type and a point fixed by every element of the group, the other
points form a subaction (README 1.3). -/
def complFixedPoint (M : Type*) {X : Type*} [Group M] [MulAction M X] (x : X)
    (hx : ∀ g : M, g • x = x) : SubMulAction M X where
  carrier := {y | y ≠ x}
  smul_mem' g _ hy h := hy (smul_left_cancel g (h.trans (hx g).symm))

/-- The nonidentity elements of a group `N`, as a subaction for a group `H` of automorphisms of
`N` (README 1.3): the case of `complFixedPoint` for the point `1`. -/
abbrev nonidentity {N : Type*} [Group N] (H : Subgroup (MulAut N)) : SubMulAction H N :=
  complFixedPoint H (1 : N) fun g => smul_one g

/-- A finite group whose automorphisms are transitive on its nonidentity elements is elementary
abelian (README 1.4). -/
theorem exists_prime_pow_eq_one_of_forall_exists_mulAut {N : Type*} [Group N] [Finite N]
    (h : ∀ m n : N, m ≠ 1 → n ≠ 1 → ∃ f : MulAut N, f m = n) :
    IsMulCommutative N ∧ ∃ p : ℕ, p.Prime ∧ ∀ n : N, n ^ p = 1 := sorry

/-- A group with at least four elements and a group of automorphisms that is 2-transitive on
its nonidentity elements has exponent two (README 1.4). -/
theorem sq_eq_one_of_two_pretransitive_mulAut {N : Type*} [Group N] (H : Subgroup (MulAut N))
    [IsMultiplyPretransitive H (nonidentity H) 2] (hN : 4 ≤ ENat.card N) (n : N) :
    n ^ 2 = 1 := sorry

/-- A group with at least four elements and a group of automorphisms that is 3-transitive on
its nonidentity elements has exactly four elements (README 1.4). -/
theorem natCard_eq_four_of_three_pretransitive_mulAut {N : Type*} [Group N]
    (H : Subgroup (MulAut N)) [IsMultiplyPretransitive H (nonidentity H) 3]
    (hN : 4 ≤ ENat.card N) : Nat.card N = 4 := sorry

/-- A group with at least four elements and a group of automorphisms that is primitive on its
nonidentity elements has exponent two (README 1.4). -/
theorem sq_eq_one_of_isPreprimitive_mulAut {N : Type*} [Group N] (H : Subgroup (MulAut N))
    [IsPreprimitive H (nonidentity H)] (hN : 4 ≤ ENat.card N) (n : N) : n ^ 2 = 1 := sorry

end Automorphisms

/-! ## Layer 2: the socle of a primitive group -/

section Socle

variable {G : Type*} [Group G] {Ω : Type*} [MulAction G Ω]

/-- A minimal normal subgroup. This repeats `IsMinimalNormal` of FiniteGroupInvariants §0.3,
which owns the definition and its API. -/
def IsMinimalNormal (N : Subgroup G) : Prop :=
  N.Normal ∧ N ≠ ⊥ ∧ ∀ M ≤ N, M.Normal → M = ⊥ ∨ M = N

/-- A minimal normal subgroup of a faithful quasi-primitive group is transitive (README 2.1). -/
theorem IsMinimalNormal.isPretransitive [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K : Subgroup G} (hK : IsMinimalNormal K) : IsPretransitive K Ω := sorry

/-- The centralizer of a minimal normal subgroup of a faithful quasi-primitive group is
semiregular (README 2.1). -/
theorem IsMinimalNormal.isCancelSMul_centralizer [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K : Subgroup G} (hK : IsMinimalNormal K) : IsCancelSMul (centralizer (K : Set G)) Ω := sorry

/-- A commutative minimal normal subgroup of a faithful quasi-primitive group is regular, equal
to its own centralizer, and the only minimal normal subgroup (README 2.2). -/
theorem IsMinimalNormal.regular_of_commutative [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K : Subgroup G} (hK : IsMinimalNormal K) [IsMulCommutative K] :
    IsCancelSMul K Ω ∧ centralizer (K : Set G) = K ∧
      ∀ L : Subgroup G, IsMinimalNormal L → L = K := sorry

/-- In a faithful quasi-primitive group with two distinct minimal normal subgroups `K` and `L`,
each is the centralizer of the other (README 2.2; Dixon–Mortimer, Theorem 4.3B, for
primitive groups). The statement for `K` is this one with the two subgroups exchanged. -/
theorem IsMinimalNormal.eq_centralizer_of_ne [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L) :
    L = centralizer (K : Set G) := sorry

/-- Each of two distinct minimal normal subgroups of a faithful quasi-primitive group is
semiregular; it is transitive by `IsMinimalNormal.isPretransitive` (README 2.2). -/
theorem IsMinimalNormal.isCancelSMul_of_ne [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L) :
    IsCancelSMul K Ω := sorry

/-- Neither of two distinct minimal normal subgroups of a faithful quasi-primitive group is
commutative (README 2.2). -/
theorem IsMinimalNormal.not_isMulCommutative_of_ne [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L) :
    ¬ IsMulCommutative K := sorry

/-- A faithful quasi-primitive group has at most two minimal normal subgroups (README 2.2). -/
theorem IsMinimalNormal.eq_or_eq_of_ne [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L)
    {M : Subgroup G} (hM : IsMinimalNormal M) : M = K ∨ M = L := sorry

/-- Two distinct minimal normal subgroups `K` and `L` of a faithful quasi-primitive group are
isomorphic: for each base point `a`, the isomorphism sending `k` to the element of `L` that
moves `a` to `k⁻¹ • a` (README 2.2). -/
noncomputable def IsMinimalNormal.mulEquivOfNe [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L)
    (a : Ω) : K ≃* L := sorry

/-- The property that characterises `IsMinimalNormal.mulEquivOfNe`, since `L` is regular
(README 2.2). -/
theorem IsMinimalNormal.mulEquivOfNe_apply_smul [FaithfulSMul G Ω] [IsQuasiPreprimitive G Ω]
    {K L : Subgroup G} (hK : IsMinimalNormal K) (hL : IsMinimalNormal L) (hKL : K ≠ L) (a : Ω)
    (k : K) : (hK.mulEquivOfNe hL hKL a k : G) • a = (k : G)⁻¹ • a := sorry

end Socle

/-! ## Layer 3: affine groups -/

section Affine

variable (K : Type*) [Ring K] (V : Type*) [AddCommGroup V] [Module K V]

/-- The affine group `P ≃ᵃ[K] P` of an affine space `P` over `V` acts on `P` by evaluation
(README 3.1). The case `P = V` is the action of `V ≃ᵃ[K] V` on `V`. -/
instance applyMulAction (P : Type*) [AddTorsor V P] : MulAction (P ≃ᵃ[K] P) P where
  smul g x := g x
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

/-- The translations of an affine space are a regular subgroup of its affine group: they are
transitive and free (README 3.1). -/
theorem regular_range_constVAddHom (P : Type*) [AddTorsor V P] :
    IsPretransitive (AffineEquiv.constVAddHom K P).range P ∧
      IsCancelSMul (AffineEquiv.constVAddHom K P).range P := sorry

/-- In the affine group, the translations and the stabilizer of `0` are complements
(README 3.1). -/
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

/-- Tau Ceti's one-dimensional affine group `F ⋊ Fˣ` of a commutative ring is the affine group
of `F` as a module over itself, compatibly with the two actions on `F` (README 3.1). -/
theorem exists_affineGroup_mulEquiv_affineEquiv (F : Type*) [CommRing F] :
    ∃ e : TauCeti.AffineGroup F ≃* (F ≃ᵃ[F] F), ∀ (g : TauCeti.AffineGroup F) (x : F),
      e g x = g • x := sorry

/-- **Recognition of affine groups** (README 3.3). A faithful permutation group with a regular
normal subgroup `N` that is abelian with `n ^ p = 1` for all `n` is, in coordinates, a group of
affine transformations of a module over `ZMod p` in which `N` is the group of all translations.
For `p` prime the module is a vector space over `𝔽_p`; primality is not needed. -/
theorem exists_affine_of_regular_normal {G : Type*} [Group G] {Ω : Type u} [MulAction G Ω]
    [Nonempty Ω] [FaithfulSMul G Ω] (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] [IsMulCommutative N] (p : ℕ) (hp : ∀ n : N, n ^ p = 1) :
    ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module (ZMod p) V) (f : Ω ≃ V)
      (φ : G →* (V ≃ᵃ[ZMod p] V)),
      Function.Injective φ ∧ (∀ (g : G) (x : Ω), f (g • x) = φ g (f x)) ∧
        N.map φ = (AffineEquiv.constVAddHom (ZMod p) V).range := sorry

/-- **Recognition over `ℤ`** (README 3.3). A faithful permutation group with a commutative
regular normal subgroup `N` is a group of affine transformations of an additive group in which
`N` is the group of all translations; no modulus is involved. This is
`exists_affine_of_regular_normal` for `p = 0`, since `ZMod 0` is `ℤ` and `n ^ 0 = 1`. -/
theorem exists_affine_int_of_regular_normal {G : Type*} [Group G] {Ω : Type u} [MulAction G Ω]
    [Nonempty Ω] [FaithfulSMul G Ω] (N : Subgroup G) [N.Normal] [IsPretransitive N Ω]
    [IsCancelSMul N Ω] [IsMulCommutative N] :
    ∃ (V : Type u) (_ : AddCommGroup V) (f : Ω ≃ V) (φ : G →* (V ≃ᵃ[ℤ] V)),
      Function.Injective φ ∧ (∀ (g : G) (x : Ω), f (g • x) = φ g (f x)) ∧
        N.map φ = (AffineEquiv.constVAddHom ℤ V).range := sorry

end Affine

/-! ## Layer 5: Burnside's theorem -/

section Burnside

variable {G : Type*} [Group G] [Finite G] {Ω : Type u} [MulAction G Ω] [FaithfulSMul G Ω]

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
    ∃ (p : ℕ) (_ : Fact p.Prime) (V : Type u) (_ : AddCommGroup V) (_ : Module (ZMod p) V)
      (f : Ω ≃ V) (φ : G →* (V ≃ᵃ[ZMod p] V)),
      Function.Injective φ ∧ (∀ (g : G) (x : Ω), f (g • x) = φ g (f x)) ∧
        (AffineEquiv.constVAddHom (ZMod p) V).range ≤ φ.range := sorry

end Burnside

end TauCetiRoadmap.PrimitiveGroupSocles
