import Mathlib
import TauCeti.Analysis.CStarAlgebra.Action.Basic

/-!
# Assembly maps and the Novikov conjecture: target signatures

**This file is not the roadmap and is not exhaustive.** The roadmap is `README.md`. This file states
the headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need: the orbit category and families of subgroups (§2.1), the
crossed product `ℓ¹(G, A)` (presented by its universal formulas), Hermitian forms on finitely
generated projective modules and their Witt group (§1.1), the column isometry (§5.1) and the
vanishing theorem (§8.3) in degree zero.

The other headline theorems are not statable at the pins, and nothing is stated in their place:

* Assembly over a family (§2.2), the `L`-theory coefficient functors (§2.3) and the assembly
  isomorphism (§9.3), including its form for torsion free groups, need the `L`-spectra of
  HermitianKTheoryOfPoincareCategories and the assembly maps built on them.
* Higher signatures and the Novikov conjecture (§§3.1, 10.2, 10.3) need rational Pontryagin classes
  (CharacteristicClasses §3.3).
* The symmetric signature and the rational formula (§§3.2–3.5) need Poincaré complexes
  (SurgeryTheory §4.1) and the `L`-spectra.
* The Hermitian transfer (§7.4) needs the norms and sampling of §§7.1–7.2, which are stated in the
  README.

Forms live on right modules: a matrix acts on column vectors from the left.
-/

noncomputable section

open Matrix CategoryTheory TauCeti

namespace TauCetiRoadmap.AssemblyMapsAndNovikovConjecture

universe u v

/-! ## Layer 2: the orbit category and families of subgroups -/

/-- The orbit category of `G` (README §2.1): objects are the subgroups `H`, standing for the
homogeneous sets `G ⧸ H`, and morphisms are the `G`-maps. -/
structure OrbitCategory (G : Type u) [Group G] where
  /-- The isotropy group of the base coset. -/
  subgroup : Subgroup G

instance (G : Type u) [Group G] : Category (OrbitCategory G) where
  Hom H K := (G ⧸ H.subgroup) →[G] (G ⧸ K.subgroup)
  id H := MulActionHom.id G
  comp f g := g.comp f

/-- A family of subgroups: nonempty, closed under conjugation and under passage to subgroups
(README §2.1). -/
structure SubgroupFamily (G : Type u) [Group G] where
  /-- The members of the family. -/
  carrier : Set (Subgroup G)
  /-- The trivial subgroup is a member. -/
  bot_mem : ⊥ ∈ carrier
  /-- Closure under passage to subgroups. -/
  mem_of_le : ∀ {H K : Subgroup G}, K ≤ H → H ∈ carrier → K ∈ carrier
  /-- Closure under conjugation. -/
  conj_mem : ∀ (g : G) {H : Subgroup G}, H ∈ carrier →
    H.map (MulAut.conj g).toMonoidHom ∈ carrier

/-- The family of finite subgroups. -/
def finiteSubgroups (G : Type u) [Group G] : SubgroupFamily G where
  carrier := {H | (H : Set G).Finite}
  bot_mem := by simp
  mem_of_le hle hH := hH.subset hle
  conj_mem g H hH := by simpa using hH.image (MulAut.conj g)

/-! ## The crossed product `ℓ¹(G, A)` -/

/-- A ring with involution `B` presented as `ℓ¹(G, A)`: its elements are the absolutely summable
families `Σ a_g [g]`, with `(a[g])(b[k]) = a α_g(b) [gk]` and `(a[g])^* = α_(g⁻¹)(a^*) [g⁻¹]`
(README, *Conventions*). -/
structure L1CrossedProduct {G : Type u} {A : Type v} [Group G] [TopologicalSpace G]
    [CStarAlgebra A] (α : CStarAction G A) (B : Type*) [Ring B] [StarRing B] where
  /-- The coefficients. -/
  coeff : B ≃ {f : G → A // Summable fun g => ‖f g‖}
  coeff_add : ∀ (x y : B) (g : G), (coeff (x + y)).1 g = (coeff x).1 g + (coeff y).1 g
  coeff_mul : ∀ (x y : B) (g : G),
    (coeff (x * y)).1 g = ∑' h : G, (coeff x).1 h * α h ((coeff y).1 (h⁻¹ * g))
  coeff_star : ∀ (x : B) (g : G), (coeff (star x)).1 g = α g (star ((coeff x).1 g⁻¹))

/-- The crossed product exists. -/
theorem exists_l1CrossedProduct {G : Type u} {A : Type v} [Group G] [TopologicalSpace G]
    [DiscreteTopology G] [CStarAlgebra A] (α : CStarAction G A) :
    ∃ (B : Type max u v) (_ : Ring B) (_ : StarRing B), Nonempty (L1CrossedProduct α B) := by
  sorry

/-! ## Layer 1: Hermitian forms and the Witt group -/

/-- A nonsingular Hermitian form on the finitely generated projective right module `proj · R^ι`
(README §1.1): `gram` is the matrix of the form and `inv` the matrix of its inverse. -/
structure HermitianForm (R : Type u) [Ring R] [StarRing R] where
  /-- The index set of the ambient free module. -/
  ι : Type
  [fintype : Fintype ι]
  [decidableEq : DecidableEq ι]
  /-- The idempotent whose image is the module. -/
  proj : Matrix ι ι R
  /-- The matrix of the form. -/
  gram : Matrix ι ι R
  /-- The matrix of the inverse form. -/
  inv : Matrix ι ι R
  proj_idem : proj * proj = proj
  gram_herm : gramᴴ = gram
  gram_corner : projᴴ * gram * proj = gram
  inv_herm : invᴴ = inv
  inv_corner : proj * inv * projᴴ = inv
  inv_gram : inv * gram = proj

attribute [instance] HermitianForm.fintype HermitianForm.decidableEq

namespace HermitianForm

variable {R : Type u} [Ring R] [StarRing R]

/-- The zero form. -/
def zero : HermitianForm R where
  ι := Empty
  proj := 0
  gram := 0
  inv := 0
  proj_idem := by simp
  gram_herm := by simp
  gram_corner := by simp
  inv_herm := by simp
  inv_corner := by simp
  inv_gram := by simp

/-- Orthogonal sum. -/
def add (x y : HermitianForm R) : HermitianForm R where
  ι := x.ι ⊕ y.ι
  proj := fromBlocks x.proj 0 0 y.proj
  gram := fromBlocks x.gram 0 0 y.gram
  inv := fromBlocks x.inv 0 0 y.inv
  proj_idem := by simp [fromBlocks_multiply, x.proj_idem, y.proj_idem]
  gram_herm := by simp [fromBlocks_conjTranspose, x.gram_herm, y.gram_herm]
  gram_corner := by
    simp [fromBlocks_conjTranspose, fromBlocks_multiply, x.gram_corner, y.gram_corner]
  inv_herm := by simp [fromBlocks_conjTranspose, x.inv_herm, y.inv_herm]
  inv_corner := by
    simp [fromBlocks_conjTranspose, fromBlocks_multiply, x.inv_corner, y.inv_corner]
  inv_gram := by simp [fromBlocks_multiply, x.inv_gram, y.inv_gram]

/-- The orthogonal sum of `n` copies. -/
def multiple : ℕ → HermitianForm R → HermitianForm R
  | 0, _ => zero
  | n + 1, x => (multiple n x).add x

/-- The hyperbolic form on `P ⊕ P^*` for `P` the image of the idempotent `p`. -/
def hyperbolic {κ : Type} [Fintype κ] [DecidableEq κ] (p : Matrix κ κ R) (hp : p * p = p) :
    HermitianForm R where
  ι := κ ⊕ κ
  proj := fromBlocks p 0 0 pᴴ
  gram := fromBlocks 0 pᴴ p 0
  inv := fromBlocks 0 p pᴴ 0
  proj_idem := by
    have h : pᴴ * pᴴ = pᴴ := by rw [← conjTranspose_mul, hp]
    simp [fromBlocks_multiply, hp, h]
  gram_herm := by simp [fromBlocks_conjTranspose]
  gram_corner := by
    have h : pᴴ * pᴴ = pᴴ := by rw [← conjTranspose_mul, hp]
    simp [fromBlocks_conjTranspose, fromBlocks_multiply, hp, h]
  inv_herm := by simp [fromBlocks_conjTranspose]
  inv_corner := by
    have h : pᴴ * pᴴ = pᴴ := by rw [← conjTranspose_mul, hp]
    simp [fromBlocks_conjTranspose, fromBlocks_multiply, hp, h]
  inv_gram := by
    have h : pᴴ * pᴴ = pᴴ := by rw [← conjTranspose_mul, hp]
    simp [fromBlocks_multiply, hp, h]

/-- Isometry of forms. -/
def Isometric (x y : HermitianForm R) : Prop :=
  ∃ (a : Matrix y.ι x.ι R) (b : Matrix x.ι y.ι R),
    y.proj * a * x.proj = a ∧ x.proj * b * y.proj = b ∧ b * a = x.proj ∧ a * b = y.proj ∧
      aᴴ * y.gram * a = x.gram

/-- Isometry after adding hyperbolic forms: the relation defining the Witt group when `2` is
invertible. -/
def StablyIsometric (x y : HermitianForm R) : Prop :=
  ∃ (κ : Type) (_ : Fintype κ) (_ : DecidableEq κ) (p : Matrix κ κ R) (hp : p * p = p)
    (μ : Type) (_ : Fintype μ) (_ : DecidableEq μ) (q : Matrix μ μ R) (hq : q * q = q),
    Isometric (x.add (hyperbolic p hp)) (y.add (hyperbolic q hq))

/-- The class of `x` in the Witt group is torsion. -/
def RationallyZero (x : HermitianForm R) : Prop :=
  ∃ n : ℕ, 0 < n ∧ StablyIsometric (multiple n x) zero

end HermitianForm

/-- A model of the Witt group `L₀(R)`. -/
structure WittGroup (R : Type u) [Ring R] [StarRing R] (W : Type*) [AddCommGroup W] where
  /-- The class of a form. -/
  cl : HermitianForm R → W
  cl_surjective : Function.Surjective cl
  cl_add : ∀ x y, cl (x.add y) = cl x + cl y
  cl_eq_iff : ∀ x y, cl x = cl y ↔ HermitianForm.StablyIsometric x y

/-- The Witt group exists when `2` is invertible (README §1.1). -/
theorem exists_wittGroup (R : Type u) [Ring R] [StarRing R] [Invertible (2 : R)] :
    ∃ (W : Type (max u 1)) (_ : AddCommGroup W), Nonempty (WittGroup R W) := by
  sorry

/-- `L₀(ℂ) ≅ ℤ` by the signature (README §1.1). -/
theorem wittGroup_complex_signature (W : Type*) [AddCommGroup W] (w : WittGroup ℂ W) :
    ∃ e : W ≃+ ℤ, e (w.cl
      { ι := Unit, proj := 1, gram := 1, inv := 1
        proj_idem := by simp
        gram_herm := by simp
        gram_corner := by simp
        inv_herm := by simp
        inv_corner := by simp
        inv_gram := by simp }) = 1 := by
  sorry

/-! ## Layer 5: the column isometry -/

/-- `W(a) = (r, a r / 2, a (1 + r / 2))` with `r = 1 - a^* a` is an isometry into
`E₁ ⊕ (-E₂) ⊕ E₂` (README §5.1). -/
theorem columnIsometry {R : Type u} [Ring R] [StarRing R] [Invertible (2 : R)] (a : R) :
    let r := 1 - star a * a
    let b := a * r * ⅟2
    let c := a * (1 + r * ⅟2)
    star r * r - star b * b + star c * c = 1 := by
  sorry

/-! ## Layer 8: vanishing from finite subgroups -/

/-- The vanishing theorem (README §8.3) in degree zero, for unital coefficients. Coefficients in
`C(Circle, A)` carry the degrees zero and one of `A`. -/
theorem rationallyZero_of_finite_subgroups
    (G : Type u) [Group G] [Countable G] [TopologicalSpace G] [DiscreteTopology G]
    (A : Type u) [CStarAlgebra A] [TopologicalSpace.SeparableSpace A]
    (α : CStarAction G A) (β : CStarAction G C(Circle, A))
    (hβ : ∀ g f z, β g f z = α g (f z))
    (finite_vanish : ∀ (H : Subgroup G) [Finite H] (B : Type u) [Ring B] [StarRing B],
      L1CrossedProduct (β.comp (⟨H.subtype, continuous_subtype_val⟩ : ContinuousMonoidHom H G)) B →
        ∀ x : HermitianForm B, x.RationallyZero)
    (B : Type u) [Ring B] [StarRing B] (hB : L1CrossedProduct α B) (x : HermitianForm B) :
    x.RationallyZero := by
  sorry

end TauCetiRoadmap.AssemblyMapsAndNovikovConjecture
