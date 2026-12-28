module

public import Mathlib
public import TauCeti.GroupTheory.Coxeter.Artin
public import TauCeti.GroupTheory.Coxeter.Graph
public import TauCeti.GroupTheory.Coxeter.LongestElement
public import TauCeti.GroupTheory.Coxeter.Parabolic.Basic
public import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

/-!
# Garside monoids and Artin groups of spherical type: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need, all with real bodies: the enveloping group of a monoid and its canonical
homomorphism, the predicates for a Garside element and a Garside monoid, the infimum, supremum and
super summit set of an element of the enveloping group, and the Artin monoid of a Coxeter matrix
with its standard generators.

Three headline statements of the README are not stated here.

- The parts of the conjugacy theorem (README 3.3) on cycling, decycling, cyclic sliding and sliding
  circuits. These operations are built from the first and last factors of the left normal form and
  from the meet `∧_L` of simple elements, and the pinned libraries have no gcd or meet operation on
  a noncommutative monoid (Mathlib's `GCDMonoid` is for commutative monoids with zero). The super
  summit set, which needs only the infimum and the supremum, is stated.
- The recognition of Garside monoids from a complemented presentation (README 4.2). It needs word
  reversing of signed words and the partial complement operation `\_f` on positive words, which the
  pinned libraries do not have.
- The decidability of the word problem of a Garside group (README 3.2). It is a statement about a
  function on words built from the finite tables of the simple elements, which the pinned libraries
  do not have; the uniqueness of the left normal form, on which it rests, is stated.

Left divisibility `a ≤_L b` of the README is Mathlib's `a ∣ b`, and right divisibility is
divisibility in the opposite monoid.
-/

@[expose] public section

namespace TauCetiRoadmap.GarsideTheory

/-! ## Layer 1: divisibility and the enveloping group -/

/-- The enveloping group of a monoid (README 1.3): the group presented by the elements of `N` as
generators and the multiplication table of `N` as relations. -/
abbrev EnvelopingGroup (N : Type*) [Monoid N] : Type _ :=
  PresentedGroup (Set.range fun p : N × N =>
    FreeGroup.of p.1 * FreeGroup.of p.2 * (FreeGroup.of (p.1 * p.2))⁻¹)

/-- The canonical homomorphism `η` from a monoid to its enveloping group (README 1.3). -/
def EnvelopingGroup.of {N : Type*} [Monoid N] : N →* EnvelopingGroup N where
  toFun a := PresentedGroup.of a
  map_one' := by
    have h := PresentedGroup.mk_eq_mk_of_mul_inv_mem
      (rels := Set.range fun p : N × N =>
        FreeGroup.of p.1 * FreeGroup.of p.2 * (FreeGroup.of (p.1 * p.2))⁻¹)
      (x := FreeGroup.of 1 * FreeGroup.of 1) (y := FreeGroup.of (1 * 1)) ⟨(1, 1), rfl⟩
    rw [map_mul, mul_one] at h
    exact mul_eq_left.mp h
  map_mul' a b := (PresentedGroup.mk_eq_mk_of_mul_inv_mem
    (rels := Set.range fun p : N × N =>
      FreeGroup.of p.1 * FreeGroup.of p.2 * (FreeGroup.of (p.1 * p.2))⁻¹)
    (x := FreeGroup.of a * FreeGroup.of b) (y := FreeGroup.of (a * b)) ⟨(a, b), rfl⟩).symm

/-- **Ore's theorem** (README 1.3): if `N` is cancellative and any two elements of `N` have a common
right multiple, then `η` is injective and every element of the enveloping group is
`η a * (η b)⁻¹` with `a`, `b` in `N`. -/
theorem EnvelopingGroup.ore {N : Type*} [CancelMonoid N] (h : ∀ a b : N, ∃ c, a ∣ c ∧ b ∣ c) :
    Function.Injective (EnvelopingGroup.of (N := N)) ∧
      ∀ g : EnvelopingGroup N, ∃ a b : N, g = EnvelopingGroup.of a * (EnvelopingGroup.of b)⁻¹ := by
  sorry

/-! ## Layer 2: Garside monoids and groups -/

/-- A Garside element of a monoid (README 2.1): its left divisors and its right divisors are the
same elements, they are finitely many, and they generate the monoid. -/
structure IsGarsideElement {N : Type*} [Monoid N] (Δ : N) : Prop where
  /-- Left divisors and right divisors of `Δ` coincide. -/
  dvd_iff : ∀ a : N, a ∣ Δ ↔ MulOpposite.op a ∣ MulOpposite.op Δ
  /-- `Δ` has finitely many divisors. -/
  finite : {a : N | a ∣ Δ}.Finite
  /-- The divisors of `Δ` generate the monoid. -/
  closure : Submonoid.closure {a : N | a ∣ Δ} = ⊤

/-- A Garside monoid with Garside element `Δ` (README 2.1): a Gaussian monoid, that is a
cancellative atomic monoid in which any two elements have a least common multiple and a greatest
common divisor on each side, in which `Δ` is a Garside element. Atomicity is stated through a
function `ν` as in README 1.1, which exists exactly when every norm is finite. -/
structure IsGarsideMonoid {N : Type*} [Monoid N] (Δ : N) : Prop where
  /-- The monoid is cancellative. -/
  isCancelMul : IsCancelMul N
  /-- The monoid is atomic. -/
  atomic : ∃ ν : N → ℕ, (∀ x y, ν x + ν y ≤ ν (x * y)) ∧ ∀ x, x ≠ 1 → 1 ≤ ν x
  /-- Any two elements have a least common right multiple. -/
  exists_lcm : ∀ a b : N, ∃ c, a ∣ c ∧ b ∣ c ∧ ∀ d, a ∣ d → b ∣ d → c ∣ d
  /-- Any two elements have a greatest common left divisor. -/
  exists_gcd : ∀ a b : N, ∃ c, c ∣ a ∧ c ∣ b ∧ ∀ d, d ∣ a → d ∣ b → d ∣ c
  /-- Any two elements have a least common left multiple. -/
  exists_lcm_op : ∀ a b : Nᵐᵒᵖ, ∃ c, a ∣ c ∧ b ∣ c ∧ ∀ d, a ∣ d → b ∣ d → c ∣ d
  /-- Any two elements have a greatest common right divisor. -/
  exists_gcd_op : ∀ a b : Nᵐᵒᵖ, ∃ c, c ∣ a ∧ c ∣ b ∧ ∀ d, d ∣ a → d ∣ b → d ∣ c
  /-- `Δ` is a Garside element. -/
  isGarsideElement : IsGarsideElement Δ

section Garside

variable {N : Type*} [Monoid N] {Δ : N}

/-- In the group of fractions of a Garside monoid every element is `Δ ^ (-k) * a` with `k : ℕ` and
`a` in the monoid (README 2.3). -/
theorem IsGarsideMonoid.exists_eq_zpow_mul (h : IsGarsideMonoid Δ) (g : EnvelopingGroup N) :
    ∃ (k : ℕ) (a : N), g = EnvelopingGroup.of Δ ^ (-(k : ℤ)) * EnvelopingGroup.of a := by
  sorry

/-- The left divisibility order of a Garside monoid extends to a lattice order on its group of
fractions (README 2.3): with `g ≤_L h` meaning `h = g * η a` for some `a` in the monoid, any two
elements `g`, `g'` have a least upper bound `j` and a greatest lower bound `m` for `≤_L`. -/
theorem IsGarsideMonoid.exists_lub_and_glb (h : IsGarsideMonoid Δ) (g g' : EnvelopingGroup N) :
    (∃ j, ∀ k, (∃ a : N, k = j * EnvelopingGroup.of a) ↔
      (∃ a : N, k = g * EnvelopingGroup.of a) ∧ ∃ a : N, k = g' * EnvelopingGroup.of a) ∧
    ∃ m, ∀ k, (∃ a : N, m = k * EnvelopingGroup.of a) ↔
      (∃ a : N, g = k * EnvelopingGroup.of a) ∧ ∃ a : N, g' = k * EnvelopingGroup.of a := by
  sorry

/-- Some positive power of the Garside element is central (README 2.2). -/
theorem IsGarsideMonoid.exists_pow_mem_center (h : IsGarsideMonoid Δ) :
    ∃ e : ℕ, 0 < e ∧ Δ ^ e ∈ Submonoid.center N := by
  sorry

/-- A Garside group is torsion free (README 2.3). -/
theorem IsGarsideMonoid.eq_one_of_isOfFinOrder (h : IsGarsideMonoid Δ) {g : EnvelopingGroup N}
    (hg : IsOfFinOrder g) : g = 1 := by
  sorry

/-! ## Layer 3: normal forms and the conjugacy problem -/

/-- **The left normal form** (README 3.2): if `Δ ≠ 1`, every element of the group of fractions is
uniquely `Δ ^ p * x₁ * ⋯ * x_r` with each `x_i` a divisor of `Δ` other than `1` and `Δ`, and each
`x_i` the greatest simple left divisor of `x_i * x_(i+1)`. -/
theorem IsGarsideMonoid.existsUnique_leftNormalForm (h : IsGarsideMonoid Δ) (hΔ : Δ ≠ 1)
    (g : EnvelopingGroup N) :
    ∃! q : ℤ × List N, (∀ x ∈ q.2, x ∣ Δ ∧ x ≠ 1 ∧ x ≠ Δ) ∧
      q.2.IsChain (fun x y => ∀ s, s ∣ Δ → s ∣ x * y → s ∣ x) ∧
      g = EnvelopingGroup.of Δ ^ q.1 * (q.2.map EnvelopingGroup.of).prod := by
  sorry

/-- The infimum of `g` (README 3.2): the greatest `p` with `Δ ^ p ≤_L g`, that is with
`Δ ^ (-p) * g` in the image of the monoid. -/
noncomputable def garsideInf (Δ : N) (g : EnvelopingGroup N) : ℤ :=
  sSup {p : ℤ | ∃ a : N, g = EnvelopingGroup.of Δ ^ p * EnvelopingGroup.of a}

/-- The supremum of `g` (README 3.2): the least `q` with `g ≤_L Δ ^ q`, that is with
`g⁻¹ * Δ ^ q` in the image of the monoid. -/
noncomputable def garsideSup (Δ : N) (g : EnvelopingGroup N) : ℤ :=
  sInf {q : ℤ | ∃ a : N, EnvelopingGroup.of Δ ^ q = g * EnvelopingGroup.of a}

/-- The infimum and the supremum are read off the left normal form (README 3.2): if `Δ ≠ 1` and
`g = Δ ^ p * x₁ * ⋯ * x_r` is the left normal form of `g`, then `garsideInf Δ g = p` and
`garsideSup Δ g = p + r`. -/
theorem IsGarsideMonoid.garsideInf_eq_and_garsideSup_eq (h : IsGarsideMonoid Δ) (hΔ : Δ ≠ 1)
    {g : EnvelopingGroup N} {p : ℤ} {l : List N} (hl : ∀ x ∈ l, x ∣ Δ ∧ x ≠ 1 ∧ x ≠ Δ)
    (hc : l.IsChain (fun x y => ∀ s, s ∣ Δ → s ∣ x * y → s ∣ x))
    (hg : g = EnvelopingGroup.of Δ ^ p * (l.map EnvelopingGroup.of).prod) :
    garsideInf Δ g = p ∧ garsideSup Δ g = p + l.length := by
  sorry

/-- The super summit set of `g` (README 3.3): the conjugates of `g` whose infimum is the greatest
and whose supremum is the least among all conjugates of `g`. -/
def superSummitSet (Δ : N) (g : EnvelopingGroup N) : Set (EnvelopingGroup N) :=
  {h | IsConj g h ∧ ∀ h', IsConj g h' →
    garsideInf Δ h' ≤ garsideInf Δ h ∧ garsideSup Δ h ≤ garsideSup Δ h'}

/-- The super summit set of an element of a Garside group is finite (README 3.3). -/
theorem IsGarsideMonoid.finite_superSummitSet (h : IsGarsideMonoid Δ) (g : EnvelopingGroup N) :
    (superSummitSet Δ g).Finite := by
  sorry

/-- The super summit set of an element of a Garside group is nonempty (README 3.3), so that two
elements are conjugate exactly when their super summit sets are equal. -/
theorem IsGarsideMonoid.nonempty_superSummitSet (h : IsGarsideMonoid Δ) (g : EnvelopingGroup N) :
    (superSummitSet Δ g).Nonempty := by
  sorry

/-- **Elrifai and Morton** (README 3.3): any two elements of a super summit set are joined by a
chain of conjugations by simple elements all of whose members lie in the super summit set. -/
theorem IsGarsideMonoid.reflTransGen_superSummitSet (h : IsGarsideMonoid Δ)
    (g : EnvelopingGroup N) {x y : EnvelopingGroup N} (hx : x ∈ superSummitSet Δ g)
    (hy : y ∈ superSummitSet Δ g) :
    Relation.ReflTransGen (fun u v => u ∈ superSummitSet Δ g ∧ v ∈ superSummitSet Δ g ∧
      ∃ s : N, s ∣ Δ ∧ v = (EnvelopingGroup.of s)⁻¹ * u * EnvelopingGroup.of s) x y := by
  sorry

end Garside

/-! ## Layer 5: the Artin monoid of a Coxeter matrix -/

section Artin

variable {B : Type*} (M : CoxeterMatrix B)

/-- The defining relations of the Artin monoid (README 5.1): the two alternating words of length
`M i j` in `i` and `j` are identified. -/
def artinMonoidRel : FreeMonoid B → FreeMonoid B → Prop := fun u v =>
  ∃ i j, u = FreeMonoid.ofList (CoxeterSystem.braidWord M i j) ∧
    v = FreeMonoid.ofList (CoxeterSystem.braidWord M j i)

/-- The Artin monoid `A⁺(M)` of a Coxeter matrix (README 5.1). -/
abbrev ArtinMonoid : Type _ := PresentedMonoid (artinMonoidRel M)

/-- The standard generator `σ i` of the Artin monoid (README 5.1). -/
def ArtinMonoid.gen (i : B) : ArtinMonoid M := PresentedMonoid.of (artinMonoidRel M) i

/-- The universal property of the Artin monoid (README 5.1): a family satisfying the braid
relations in a monoid extends uniquely to a homomorphism. -/
theorem ArtinMonoid.existsUnique_lift {N : Type*} [Monoid N] (f : B → N)
    (hf : TauCeti.ArtinGroup.IsLiftable M f) :
    ∃! φ : ArtinMonoid M →* N, ∀ i, φ (ArtinMonoid.gen M i) = f i := by
  sorry

/-- For reduced words `ω` and `ω'`, the product of the standard generators along `ω` left divides
the product along `ω'` exactly when `u ≤ v` in the weak order, where `u` and `v` are the elements of
the Coxeter group that the words spell: `ℓ u + ℓ (u⁻¹ * v) = ℓ v` (README 5.1). -/
theorem ArtinMonoid.prod_map_gen_dvd_iff {ω ω' : List B} (hω : M.toCoxeterSystem.IsReduced ω)
    (hω' : M.toCoxeterSystem.IsReduced ω') :
    (ω.map (ArtinMonoid.gen M)).prod ∣ (ω'.map (ArtinMonoid.gen M)).prod ↔
      M.toCoxeterSystem.length (M.toCoxeterSystem.wordProd ω) +
          M.toCoxeterSystem.length
            ((M.toCoxeterSystem.wordProd ω)⁻¹ * M.toCoxeterSystem.wordProd ω') =
        M.toCoxeterSystem.length (M.toCoxeterSystem.wordProd ω') := by
  sorry

/-- The Artin monoid of every Coxeter matrix is cancellative (README 5.2). -/
theorem ArtinMonoid.isCancelMul : IsCancelMul (ArtinMonoid M) := by
  sorry

/-- Two standard generators of the Artin monoid have a common right multiple exactly when the
entry of the Coxeter matrix is finite (README 5.2). -/
theorem ArtinMonoid.exists_gen_dvd_and_gen_dvd_iff {i j : B} (hij : i ≠ j) :
    (∃ x : ArtinMonoid M, ArtinMonoid.gen M i ∣ x ∧ ArtinMonoid.gen M j ∣ x) ↔ M i j ≠ 0 := by
  sorry

/-- Any two elements of the Artin monoid have a greatest common left divisor (README 5.2). -/
theorem ArtinMonoid.exists_gcd (x y : ArtinMonoid M) :
    ∃ d : ArtinMonoid M, d ∣ x ∧ d ∣ y ∧ ∀ e, e ∣ x → e ∣ y → e ∣ d := by
  sorry

/-- Two elements of the Artin monoid that have a common right multiple have a least common right
multiple (README 5.2). -/
theorem ArtinMonoid.exists_lcm_of_dvd {x y z : ArtinMonoid M} (hx : x ∣ z) (hy : y ∣ z) :
    ∃ l : ArtinMonoid M, x ∣ l ∧ y ∣ l ∧ ∀ e, x ∣ e → y ∣ e → l ∣ e := by
  sorry

/-- The standard generators indexed by a set `T` have a common right multiple exactly when the
standard parabolic subgroup `W_T` of the Coxeter group is finite (README 5.4). -/
theorem ArtinMonoid.exists_forall_gen_dvd_iff_finite (T : Set B) :
    (∃ x : ArtinMonoid M, ∀ t ∈ T, ArtinMonoid.gen M t ∣ x) ↔
      Finite (M.toCoxeterSystem.parabolic T) := by
  sorry

/-- **Crisp's theorem** (README 5.5): a homomorphism of Artin monoids that respects lcms reflects
and preserves left divisibility, and so is injective. Respecting lcms means that no standard
generator goes to `1`; that for `i ≠ j` with `M i j ≠ 0` the images of `σ i` and `σ j` have as
least common right multiple the image of `σ i ∨_L σ j`, the product along
`CoxeterSystem.braidWord M i j`; and that for `M i j = 0` the images have no common right
multiple. -/
theorem ArtinMonoid.injective_of_respectsLcms {B' : Type*} {M' : CoxeterMatrix B'}
    (φ : ArtinMonoid M →* ArtinMonoid M') (hne : ∀ i, φ (ArtinMonoid.gen M i) ≠ 1)
    (hlcm : ∀ i j, i ≠ j → M i j ≠ 0 → ∀ e,
      (φ (ArtinMonoid.gen M i) ∣ e ∧ φ (ArtinMonoid.gen M j) ∣ e ↔
        φ ((CoxeterSystem.braidWord M i j).map (ArtinMonoid.gen M)).prod ∣ e))
    (hinf : ∀ i j, i ≠ j → M i j = 0 → ∀ e,
      ¬ (φ (ArtinMonoid.gen M i) ∣ e ∧ φ (ArtinMonoid.gen M j) ∣ e)) :
    Function.Injective φ ∧ ∀ x y, φ x ∣ φ y ↔ x ∣ y := by
  sorry

/-! ## Layer 6: spherical type -/

/-- If the Coxeter group is finite, the Artin monoid is a Garside monoid whose Garside element is
divisible by every standard generator, whose left divisors are the products along the reduced
words, and whose divisors are as many as the elements of the Coxeter group (README 6.1). -/
theorem ArtinMonoid.exists_isGarsideMonoid [Finite M.Group] :
    ∃ Δ : ArtinMonoid M, IsGarsideMonoid Δ ∧ (∀ i, ArtinMonoid.gen M i ∣ Δ) ∧
      (∀ a : ArtinMonoid M, a ∣ Δ ↔
        ∃ ω, M.toCoxeterSystem.IsReduced ω ∧ a = (ω.map (ArtinMonoid.gen M)).prod) ∧
      Nat.card {a : ArtinMonoid M // a ∣ Δ} = Nat.card M.Group := by
  sorry

/-- If the Coxeter group is finite, the Artin monoid embeds in the Artin group (README 6.1). -/
theorem ArtinMonoid.exists_injective_toArtinGroup [Finite M.Group] :
    ∃ φ : ArtinMonoid M →* TauCeti.ArtinGroup M,
      (∀ i, φ (ArtinMonoid.gen M i) = TauCeti.ArtinGroup.gen M i) ∧ Function.Injective φ := by
  sorry

/-- An Artin group of spherical type is torsion free (README 6.1). -/
theorem artinGroup_eq_one_of_isOfFinOrder [Finite M.Group] (g : TauCeti.ArtinGroup M)
    (hg : IsOfFinOrder g) : g = 1 := by
  sorry

/-- **The centre** (README 6.2): if the Coxeter group is finite and the Coxeter graph is connected,
the centre of the Artin group is infinite cyclic, generated by the image of the least common right
multiple `Δ` of the standard generators when the longest element `w₀` of the Coxeter group is
central in it, and by the image of `Δ ^ 2` otherwise. -/
theorem center_artinGroup_eq_zpowers [Finite M.Group] (hM : M.graph.Connected)
    (φ : ArtinMonoid M →* TauCeti.ArtinGroup M)
    (hφ : ∀ i, φ (ArtinMonoid.gen M i) = TauCeti.ArtinGroup.gen M i) {Δ : ArtinMonoid M}
    (hΔ : ∀ x, (∀ i, ArtinMonoid.gen M i ∣ x) ↔ Δ ∣ x) {w₀ : M.Group}
    (hw₀ : M.toCoxeterSystem.IsLongest w₀) :
    ¬ IsOfFinOrder (φ Δ) ∧
      (w₀ ∈ Subgroup.center M.Group →
        Subgroup.center (TauCeti.ArtinGroup M) = Subgroup.zpowers (φ Δ)) ∧
      (w₀ ∉ Subgroup.center M.Group →
        Subgroup.center (TauCeti.ArtinGroup M) = Subgroup.zpowers (φ Δ ^ 2)) := by
  sorry

/-- **Folding into simply laced type** (README 6.4): the Artin group of a finite Coxeter group
embeds in the Artin group of a simply laced Coxeter matrix with finite Coxeter group, by a
homomorphism that maps each standard generator to a product of distinct pairwise commuting
standard generators. -/
theorem exists_injective_artinGroup_simplyLaced [Finite M.Group] :
    ∃ (n : ℕ) (M' : CoxeterMatrix (Fin n)) (p : B → List (Fin n))
      (φ : TauCeti.ArtinGroup M →* TauCeti.ArtinGroup M'),
      (∀ t u, t ≠ u → M' t u = 2 ∨ M' t u = 3) ∧ Finite M'.Group ∧ Function.Injective φ ∧
      ∀ i, (p i).Nodup ∧ (p i).Pairwise (fun t u => M' t u = 2) ∧
        φ (TauCeti.ArtinGroup.gen M i) = ((p i).map (TauCeti.ArtinGroup.gen M')).prod := by
  sorry

end Artin

/-- The braid groups are torsion free (README 6.3). -/
theorem braidGroup_eq_one_of_isOfFinOrder (n : ℕ) (g : TauCeti.BraidGroup n)
    (hg : IsOfFinOrder g) : g = 1 := by
  sorry

end TauCetiRoadmap.GarsideTheory
