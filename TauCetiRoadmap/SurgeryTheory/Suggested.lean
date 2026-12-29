import Mathlib
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Stable
import TauCeti.Geometry.Manifold.PLGroupoid.Map

/-!
# Surgery theory of smooth and PL manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need: twisted group rings with their involution, decorations,
and the decorated algebraic L-groups of Layer 7, presented by split quadratic forms and formations
on based free modules. It states the L-groups of `ℤ` (§7.6), Shaneson's splitting (§12.1), the
L-groups of free abelian groups (§12.3) and the `2ⁿ`-fold covering theorem for PL homotopy tori
(§13.3), which uses no surgery-theoretic carrier.

The other headline theorems are not statable at the pins, and nothing is stated in their place:

* Wall's theorem (§8.4), Wall realization and the π-π theorem (§§9.1–9.2) need Poincaré complexes
  and pairs, with duality over `ℤ[π₁]` twisted by the orientation character, and degree-one normal
  maps with their surgery obstruction; none of these is a carrier at the pins.
* The surgery exact sequence and its naturality for finite coverings (§§10.2–10.3) need, besides
  these, the structure sets of §10.1 and the normal invariants `[X, G/CAT]`.
* `π_i(G/PL) ≅ L_i(ℤ)` away from degree four and the Postnikov stage of `G/PL` through dimension
  five (§§11.1–11.2) need the classifying spaces `BPL` and `BG` and the fibre `G/PL` of §§2.1, 3.1
  and 3.2.
* The classification `S_PL(Tⁿ × Dᵏ, ∂) ≅ H^(3−k)(Tⁿ; ℤ/2)` and its naturality for linear coverings
  (§13.2) need the structure sets of `Tⁿ × Dᵏ` relative to the boundary.

Conventions follow the README: modules are left modules of row vectors, a matrix `A` acts by
`x ↦ x ᵥ* A`, and `Aᴴ` is the conjugate transpose for the involution.
-/

noncomputable section

open Matrix TauCeti
open scoped Manifold

namespace TauCetiRoadmap.SurgeryTheory

universe u

/-! ## Layer 7: rings with involution, twisted group rings and decorations -/

/-- The group ring `ℤ[π]` with the `w`-twisted involution `Σ n_g g ↦ Σ n_g w(g) g⁻¹`
(README §7.1). It is a type synonym of `MonoidAlgebra ℤ π`, so that the `StarRing` instance does not
conflict with any other structure on the monoid algebra. -/
def TwistedGroupRing (π : Type u) [Group π] (_w : π →* ℤˣ) : Type u :=
  MonoidAlgebra ℤ π

namespace TwistedGroupRing

variable {π : Type u} [Group π] (w : π →* ℤˣ)

instance : Ring (TwistedGroupRing π w) :=
  inferInstanceAs (Ring (MonoidAlgebra ℤ π))

/-- The anti-homomorphism `g ↦ w(g) g⁻¹` from `π` to `ℤ[π]`, as a homomorphism to the opposite
ring; its linear extension is the `w`-twisted involution `Σ n_g g ↦ Σ n_g w(g) g⁻¹`. -/
def twistedStar : π →* (MonoidAlgebra ℤ π)ᵐᵒᵖ where
  toFun g := MulOpposite.op (MonoidAlgebra.single g⁻¹ ((w g : ℤˣ) : ℤ))
  map_one' := by simp [MonoidAlgebra.one_def]
  map_mul' g h := by
    apply MulOpposite.unop_injective
    simp [MonoidAlgebra.single_mul_single, mul_comm]

/-- The twisted involution makes `ℤ[π]^w` a ring with involution (README §7.1): it is additive and
anti-multiplicative as the linear extension of `twistedStar`, and involutive because
`w(g⁻¹) w(g) = 1`. -/
instance : StarRing (TwistedGroupRing π w) where
  star f := MulOpposite.unop
    (MonoidAlgebra.lift ℤ (MonoidAlgebra ℤ π)ᵐᵒᵖ π (twistedStar w) (f : MonoidAlgebra ℤ π))
  star_involutive f := by
    change MulOpposite.unop (MonoidAlgebra.lift ℤ (MonoidAlgebra ℤ π)ᵐᵒᵖ π (twistedStar w)
      (MulOpposite.unop (MonoidAlgebra.lift ℤ (MonoidAlgebra ℤ π)ᵐᵒᵖ π (twistedStar w)
        (f : MonoidAlgebra ℤ π)))) = (f : MonoidAlgebra ℤ π)
    induction (f : MonoidAlgebra ℤ π) using MonoidAlgebra.induction_on with
    | of g =>
      rcases Int.units_eq_one_or (w g) with h | h <;>
        simp [twistedStar, MonoidAlgebra.of_apply, MonoidAlgebra.lift_single, h]
    | add f g hf hg => simp only [map_add, MulOpposite.unop_add, hf, hg]
    | smul r f hf => simp only [map_zsmul, MulOpposite.unop_smul, hf]
  star_mul a b :=
    (congrArg MulOpposite.unop (map_mul _ (a : MonoidAlgebra ℤ π) (b : MonoidAlgebra ℤ π))).trans
      (MulOpposite.unop_mul _ _)
  star_add a b :=
    (congrArg MulOpposite.unop (map_add _ (a : MonoidAlgebra ℤ π) (b : MonoidAlgebra ℤ π))).trans
      (MulOpposite.unop_add _ _)

/-- The units `g ∈ π` of the group ring. -/
def groupUnits : π →* (TwistedGroupRing π w)ˣ :=
  (MonoidAlgebra.of ℤ π).toHomUnits

end TwistedGroupRing

variable {R : Type u} [Ring R] [StarRing R]

/-- The involution `[A] ↦ [Aᴴ]` on algebraic `K₁` (README §7.1). It is a homomorphism because
`K₁` is abelian, and it is compatible with stabilization because the conjugate transpose of the
block sum `A ⊕ 1` is `Aᴴ ⊕ 1`. -/
def k1Star (R : Type u) [Ring R] [StarRing R] : AlgebraicK1 R →* AlgebraicK1 R :=
  AlgebraicK1.lift
    (fun n =>
      { toFun := fun A => AlgebraicK1.mk R n (star A)
        map_one' := by simp
        map_mul' := fun A B => by rw [star_mul, map_mul, mul_comm] })
    (fun m n h u => by
      simp only [MonoidHom.coe_mk, OneHom.coe_mk]
      rw [← AlgebraicK1.mk_stabilizeGL h (star u)]
      congr 1
      ext i j
      simp only [Units.coe_star, star_eq_conjTranspose, conjTranspose_apply,
        coe_stabilizeGL_apply]
      by_cases hi : (i : ℕ) < m <;> by_cases hj : (j : ℕ) < m <;>
        simp only [hi, hj, and_true, and_false, dite_true, dite_false] <;>
        by_cases hij : i = j
      all_goals first
        | (subst hij; simp)
        | simp [hij, Ne.symm hij])

/-- A decoration (README Conventions and §7.1): a subgroup of `K₁(R)` containing the class of `-1`
and closed under the involution. -/
structure Decoration (R : Type u) [Ring R] [StarRing R] where
  carrier : Subgroup (AlgebraicK1 R)
  neg_one_mem : AlgebraicK1.ofUnits R (-1) ∈ carrier
  star_mem : ∀ x ∈ carrier, k1Star R x ∈ carrier

/-- The decoration `h`: all of `K₁(R)`. -/
def Decoration.h (R : Type u) [Ring R] [StarRing R] : Decoration R where
  carrier := ⊤
  neg_one_mem := Subgroup.mem_top _
  star_mem _ _ := Subgroup.mem_top _

/-- The decoration `s` of `ℤ[π]^w`: the subgroup generated by the classes of the units `±g`, so
that `K₁(ℤ[π]) / s` is the Whitehead group (README §7.1). It is closed under the involution because
`[g]* = [w(g) g⁻¹]`. -/
def Decoration.s (π : Type u) [Group π] (w : π →* ℤˣ) : Decoration (TwistedGroupRing π w) where
  carrier := Subgroup.closure
    (insert (AlgebraicK1.ofUnits (TwistedGroupRing π w) (-1))
      (Set.range fun g => AlgebraicK1.ofUnits (TwistedGroupRing π w) (TwistedGroupRing.groupUnits w g)))
  neg_one_mem := Subgroup.subset_closure (Set.mem_insert _ _)
  star_mem := by
    have hstar : ∀ u : (TwistedGroupRing π w)ˣ,
        k1Star _ (AlgebraicK1.ofUnits _ u) = AlgebraicK1.ofUnits _ (star u) := by
      intro u
      simp only [k1Star, AlgebraicK1.ofUnits_apply, AlgebraicK1.lift_mk, MonoidHom.coe_mk,
        OneHom.coe_mk]
      congr 1
      ext i j
      fin_cases i; fin_cases j
      simp [Units.coe_star, Matrix.GeneralLinearGroup.scalar]
    have hg : ∀ g : π, ((star (TwistedGroupRing.groupUnits w g) : (TwistedGroupRing π w)ˣ) :
        TwistedGroupRing π w) =
          (MonoidAlgebra.single g⁻¹ ((w g : ℤˣ) : ℤ) : MonoidAlgebra ℤ π) := by
      intro g
      change MulOpposite.unop (MonoidAlgebra.lift ℤ (MonoidAlgebra ℤ π)ᵐᵒᵖ π
        (TwistedGroupRing.twistedStar w) (MonoidAlgebra.of ℤ π g)) = _
      simp [TwistedGroupRing.twistedStar, MonoidAlgebra.of_apply]
    intro x hx
    induction hx using Subgroup.closure_induction with
    | mem x hx =>
      rcases hx with rfl | ⟨g, rfl⟩
      · have : star (-1 : (TwistedGroupRing π w)ˣ) = -1 := Units.ext (by simp)
        rw [hstar, this]
        exact Subgroup.subset_closure (Set.mem_insert _ _)
      · rw [hstar]
        rcases Int.units_eq_one_or (w g) with h | h
        · have : star (TwistedGroupRing.groupUnits w g) = TwistedGroupRing.groupUnits w g⁻¹ :=
            Units.ext (by rw [hg, h]; rfl)
          rw [this]
          exact Subgroup.subset_closure (Set.mem_insert_of_mem _ ⟨g⁻¹, rfl⟩)
        · have : star (TwistedGroupRing.groupUnits w g) =
              -1 * TwistedGroupRing.groupUnits w g⁻¹ :=
            Units.ext (by
              rw [Units.val_mul, Units.val_neg, Units.val_one, neg_one_mul, hg, h]
              exact MonoidAlgebra.single_neg (R := ℤ) g⁻¹ 1)
          rw [this, map_mul]
          exact mul_mem (Subgroup.subset_closure (Set.mem_insert _ _))
            (Subgroup.subset_closure (Set.mem_insert_of_mem _ ⟨g⁻¹, rfl⟩))
    | one => simp
    | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
    | inv x _ hx => rw [map_inv]; exact inv_mem hx

/-! ## Layer 7: split quadratic forms and the even L-groups -/

/-- The relation `ψ ∼ ψ + χ - ε χᴴ` on split `ε`-quadratic forms (README §7.2). -/
def QuadraticRel (ε : ℤˣ) {r : ℕ} (ψ ψ' : Matrix (Fin r) (Fin r) R) : Prop :=
  ∃ χ : Matrix (Fin r) (Fin r) R, ψ' = ψ + χ - (((ε : ℤ) : R)) • χᴴ

/-- A nonsingular `X`-simple split `ε`-quadratic form on the based free module `R^r`
(README §7.2): a matrix `ψ` whose symmetrization `ψ + ε ψᴴ` is invertible with class in `X`. -/
structure SplitQuadraticForm (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R)
    (r : ℕ) where
  ψ : Matrix (Fin r) (Fin r) R
  symmetrization : GL (Fin r) R
  symmetrization_eq : (symmetrization : Matrix (Fin r) (Fin r) R) = ψ + (((ε : ℤ) : R)) • ψᴴ
  simple : AlgebraicK1.mk R r symmetrization ∈ X.carrier

/-- The block sum of two square matrices, on `Fin (r + s)`. -/
def blockSum {r s : ℕ} (A : Matrix (Fin r) (Fin r) R) (B : Matrix (Fin s) (Fin s) R) :
    Matrix (Fin (r + s)) (Fin (r + s)) R :=
  (Matrix.fromBlocks A 0 0 B).submatrix finSumFinEquiv.symm finSumFinEquiv.symm

/-- The hyperbolic split form `(0 I; 0 0)` on `R^r ⊕ R^r`. -/
def hyperbolicMatrix (R : Type u) [Ring R] (r : ℕ) : Matrix (Fin (r + r)) (Fin (r + r)) R :=
  (Matrix.fromBlocks 0 1 0 0).submatrix finSumFinEquiv.symm finSumFinEquiv.symm

/-- A nonsingular form with its rank, the generators of the even L-group. -/
abbrev SomeForm (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) :=
  Σ r : ℕ, SplitQuadraticForm R ε X r

/-- The isometry, sum and hyperbolic relations of the even L-group (README §7.2). -/
def evenRelations (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) :
    Set (FreeAddCommGroup (SomeForm R ε X)) :=
  {x | (∃ (r : ℕ) (F G : SplitQuadraticForm R ε X r) (A : GL (Fin r) R),
          AlgebraicK1.mk R r A ∈ X.carrier ∧
          QuadraticRel ε ((A : Matrix (Fin r) (Fin r) R) * G.ψ * (A : Matrix _ _ R)ᴴ) F.ψ ∧
          x = FreeAddCommGroup.of ⟨r, F⟩ - FreeAddCommGroup.of ⟨r, G⟩) ∨
      (∃ (r s : ℕ) (F : SplitQuadraticForm R ε X r) (G : SplitQuadraticForm R ε X s)
          (K : SplitQuadraticForm R ε X (r + s)),
          QuadraticRel ε (blockSum F.ψ G.ψ) K.ψ ∧
          x = FreeAddCommGroup.of ⟨r + s, K⟩ - FreeAddCommGroup.of ⟨r, F⟩ -
            FreeAddCommGroup.of ⟨s, G⟩) ∨
      (∃ (r : ℕ) (H : SplitQuadraticForm R ε X (r + r)),
          QuadraticRel ε (hyperbolicMatrix R r) H.ψ ∧ x = FreeAddCommGroup.of ⟨r + r, H⟩)}

/-- The even L-group `L^X_{2k}(R)` for `ε = (-1)^k` (README §7.2). -/
abbrev EvenLGroup (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) :=
  FreeAddCommGroup (SomeForm R ε X) ⧸ AddSubgroup.closure (evenRelations R ε X)

/-! ## Layer 7: split formations and the odd L-groups -/

/-- The first `r` rows of a `2r × 2r` matrix. For an isometry `α` of the hyperbolic form these rows
are the basis of the lagrangian `(R^r ⊕ 0)α`, the image of the standard basis of `R^r ⊕ 0`. -/
def topRows {r : ℕ} (M : Matrix (Fin (r + r)) (Fin (r + r)) R) : Matrix (Fin r) (Fin (r + r)) R :=
  M.submatrix (Fin.castAdd r) id

/-- The square matrix whose rows are the rows of `P` followed by the rows of `Q`. -/
def stackRows {r : ℕ} (P Q : Matrix (Fin r) (Fin (r + r)) R) :
    Matrix (Fin (r + r)) (Fin (r + r)) R :=
  (Matrix.fromRows P Q).submatrix finSumFinEquiv.symm id

/-- Two based lagrangians, given by the rows of `P` and of `Q`, are `X`-simply complementary: the
rows of `P` and `Q` together form a basis of `R^r ⊕ R^r` whose change-of-basis matrix from the
standard basis has class in `X`. -/
def IsSimpleComplement (X : Decoration R) {r : ℕ} (P Q : Matrix (Fin r) (Fin (r + r)) R) : Prop :=
  ∃ U : GL (Fin (r + r)) R, (U : Matrix (Fin (r + r)) (Fin (r + r)) R) = stackRows P Q ∧
    AlgebraicK1.mk R (r + r) U ∈ X.carrier

/-- An `X`-simple isometry of the hyperbolic `ε`-quadratic form on `R^r ⊕ R^r`. -/
structure HyperbolicIsometry (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R)
    (r : ℕ) where
  α : GL (Fin (r + r)) R
  isometry : QuadraticRel ε
    ((α : Matrix (Fin (r + r)) (Fin (r + r)) R) * hyperbolicMatrix R r * (α : Matrix _ _ R)ᴴ)
    (hyperbolicMatrix R r)
  simple : AlgebraicK1.mk R (r + r) α ∈ X.carrier

/-- A based `ε`-quadratic formation `(H_ε(R^r); R^r ⊕ 0, (R^r ⊕ 0)α)` (README §7.3; Ranicki,
*Algebraic and geometric surgery*, Definition 12.1 and Proposition 12.3). -/
abbrev SplitFormation (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) (r : ℕ) :=
  HyperbolicIsometry R ε X r

/-- The shuffle `(R^r ⊕ R^s) ⊕ (R^r ⊕ R^s) ≅ (R^r ⊕ R^r) ⊕ (R^s ⊕ R^s)` used to add formations. -/
def formationShuffle (r s : ℕ) : Fin ((r + s) + (r + s)) ≃ Fin (r + r) ⊕ Fin (s + s) :=
  finSumFinEquiv.symm.trans <|
    (Equiv.sumCongr finSumFinEquiv.symm finSumFinEquiv.symm).trans <|
      (Equiv.sumSumSumComm _ _ _ _).trans (Equiv.sumCongr finSumFinEquiv finSumFinEquiv)

/-- The matrix of the sum of two formations. -/
def formationSumMatrix {r s : ℕ} (A : Matrix (Fin (r + r)) (Fin (r + r)) R)
    (B : Matrix (Fin (s + s)) (Fin (s + s)) R) :
    Matrix (Fin ((r + s) + (r + s))) (Fin ((r + s) + (r + s))) R :=
  (Matrix.fromBlocks A 0 0 B).submatrix (formationShuffle r s) (formationShuffle r s)

/-- The based formation `K` is isomorphic to the based formation whose second lagrangian has basis
the first `r` rows of `M` (README §7.3). The isomorphism is an `X`-simple isometry `ι` of the
hyperbolic form that carries the standard lagrangian to itself by an `X`-simple change of basis
`A`, and carries the basis of the second lagrangian to an `X`-simple change of basis `C` of the
basis of the second lagrangian of `K`. Ranicki's formations in *Algebraic and geometric surgery*,
§12, are unbased (Definition 12.2 asks only that the lagrangians correspond); this based version
is an adaptation of them, keeping bases up to `X`-simple change as Wall's simple unitary groups do
for `L^s` (Wall, *Surgery on compact manifolds*, §6). -/
def FormationIsoTo {ε : ℤˣ} {X : Decoration R} {r : ℕ} (K : SplitFormation R ε X r)
    (M : Matrix (Fin (r + r)) (Fin (r + r)) R) : Prop :=
  ∃ (ι : HyperbolicIsometry R ε X r) (A C : GL (Fin r) R),
    AlgebraicK1.mk R r A ∈ X.carrier ∧ AlgebraicK1.mk R r C ∈ X.carrier ∧
    topRows (ι.α : Matrix (Fin (r + r)) (Fin (r + r)) R) =
      (A : Matrix (Fin r) (Fin r) R) * topRows (1 : Matrix (Fin (r + r)) (Fin (r + r)) R) ∧
    topRows (M * (ι.α : Matrix (Fin (r + r)) (Fin (r + r)) R)) =
      (C : Matrix (Fin r) (Fin r) R) * topRows (K.α : Matrix (Fin (r + r)) (Fin (r + r)) R)

/-- A formation with its rank, the generators of the odd L-group. -/
abbrev SomeFormation (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) :=
  Σ r : ℕ, SplitFormation R ε X r

/-- The relations of the odd L-group (README §7.3; Ranicki, *Algebraic and geometric surgery*,
Proposition 12.19 and Definition 12.23): isomorphism and sum, and the vanishing of trivial
formations, whose two lagrangians are `X`-simply complementary, and of boundary formations, which
admit a lagrangian `X`-simply complementary to both. -/
def oddRelations (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) :
    Set (FreeAddCommGroup (SomeFormation R ε X)) :=
  {x | (∃ (r : ℕ) (F G : SplitFormation R ε X r),
          FormationIsoTo G (F.α : Matrix (Fin (r + r)) (Fin (r + r)) R) ∧
          x = FreeAddCommGroup.of ⟨r, F⟩ - FreeAddCommGroup.of ⟨r, G⟩) ∨
      (∃ (r s : ℕ) (F : SplitFormation R ε X r) (G : SplitFormation R ε X s)
          (K : SplitFormation R ε X (r + s)),
          FormationIsoTo K (formationSumMatrix (F.α : Matrix (Fin (r + r)) (Fin (r + r)) R)
            (G.α : Matrix (Fin (s + s)) (Fin (s + s)) R)) ∧
          x = FreeAddCommGroup.of ⟨r + s, K⟩ - FreeAddCommGroup.of ⟨r, F⟩ -
            FreeAddCommGroup.of ⟨s, G⟩) ∨
      (∃ (r : ℕ) (F : SplitFormation R ε X r),
          (IsSimpleComplement X (topRows (1 : Matrix (Fin (r + r)) (Fin (r + r)) R))
              (topRows (F.α : Matrix (Fin (r + r)) (Fin (r + r)) R)) ∨
            ∃ β : HyperbolicIsometry R ε X r,
              IsSimpleComplement X (topRows (1 : Matrix (Fin (r + r)) (Fin (r + r)) R))
                (topRows (β.α : Matrix (Fin (r + r)) (Fin (r + r)) R)) ∧
              IsSimpleComplement X (topRows (F.α : Matrix (Fin (r + r)) (Fin (r + r)) R))
                (topRows (β.α : Matrix (Fin (r + r)) (Fin (r + r)) R))) ∧
          x = FreeAddCommGroup.of ⟨r, F⟩)}

/-- The odd L-group `L^X_{2k+1}(R)` for `ε = (-1)^k` (README §7.3). Formations are based: both
lagrangians carry bases, and the isomorphism and boundary relations ask the induced changes of basis
to have class in `X`, adapting Ranicki's unbased formations as described at `FormationIsoTo`. This is what the `s`-decorated
Shaneson statements below need. For `X = h` the basis conditions only ask for invertibility, so the
relations depend on the lagrangians alone. -/
abbrev OddLGroup (R : Type u) [Ring R] [StarRing R] (ε : ℤˣ) (X : Decoration R) :=
  FreeAddCommGroup (SomeFormation R ε X) ⧸ AddSubgroup.closure (oddRelations R ε X)

/-! ## Layer 7: the L-groups of the integers (README §7.6) -/

/-- `L_0(ℤ) ≅ ℤ`, detected by the signature divided by eight (README §7.6). -/
theorem nonempty_evenLGroup_int_one_addEquiv_int :
    Nonempty (EvenLGroup ℤ 1 (Decoration.h ℤ) ≃+ ℤ) := by
  sorry

/-- `L_2(ℤ) ≅ ℤ/2`, detected by the Arf invariant (README §7.6). -/
theorem nonempty_evenLGroup_int_neg_one_addEquiv_zmod_two :
    Nonempty (EvenLGroup ℤ (-1) (Decoration.h ℤ) ≃+ ZMod 2) := by
  sorry

/-- The odd L-groups of `ℤ` vanish: `L_1(ℤ) = L_3(ℤ) = 0` (README §7.6). -/
theorem subsingleton_oddLGroup_int (ε : ℤˣ) :
    Subsingleton (OddLGroup ℤ ε (Decoration.h ℤ)) := by
  sorry

/-! ## Layer 12: Shaneson's splitting -/

/-- The orientation character of `π × ℤ` extending `w` trivially on `ℤ`. -/
def prodIntOrientation {π : Type u} [Group π] (w : π →* ℤˣ) : π × Multiplicative ℤ →* ℤˣ :=
  w.comp (MonoidHom.fst π (Multiplicative ℤ))

/-- Shaneson's splitting in even degrees (README §12.1):
`L^s_{2k}(ℤ[π × ℤ]) ≅ L^s_{2k}(ℤ[π]) ⊕ L^h_{2k-1}(ℤ[π])`; the sign of degree `2k - 1` is `-ε`
when `ε = (-1)^k`. -/
theorem nonempty_evenLGroup_prod_int_addEquiv {π : Type u} [Group π] (w : π →* ℤˣ) (ε : ℤˣ) :
    Nonempty (EvenLGroup (TwistedGroupRing (π × Multiplicative ℤ) (prodIntOrientation w)) ε
        (Decoration.s (π × Multiplicative ℤ) (prodIntOrientation w)) ≃+
      EvenLGroup (TwistedGroupRing π w) ε (Decoration.s π w) ×
        OddLGroup (TwistedGroupRing π w) (-ε) (Decoration.h (TwistedGroupRing π w))) := by
  sorry

/-- Shaneson's splitting in odd degrees (README §12.1):
`L^s_{2k+1}(ℤ[π × ℤ]) ≅ L^s_{2k+1}(ℤ[π]) ⊕ L^h_{2k}(ℤ[π])`. -/
theorem nonempty_oddLGroup_prod_int_addEquiv {π : Type u} [Group π] (w : π →* ℤˣ) (ε : ℤˣ) :
    Nonempty (OddLGroup (TwistedGroupRing (π × Multiplicative ℤ) (prodIntOrientation w)) ε
        (Decoration.s (π × Multiplicative ℤ) (prodIntOrientation w)) ≃+
      OddLGroup (TwistedGroupRing π w) ε (Decoration.s π w) ×
        EvenLGroup (TwistedGroupRing π w) ε (Decoration.h (TwistedGroupRing π w))) := by
  sorry

/-- **The L-groups of free abelian groups** in even degrees (README §12.3; Wall, Theorem 13A.8):
for `π = ℤ^r` with trivial orientation character, `L_{2k}(ℤ[ℤ^r])` is the product, over the subsets
`A` of `{1, …, r}`, of `L_{2k−r+|A|}(ℤ)`, which is `ℤ` when `2k − r + |A| ≡ 0 (mod 4)`, `ℤ/2` when
`2k − r + |A| ≡ 2 (mod 4)` and zero otherwise. -/
theorem nonempty_evenLGroup_freeAbelian_addEquiv (r k : ℕ) :
    Nonempty (EvenLGroup (TwistedGroupRing (Multiplicative (Fin r → ℤ)) 1) ((-1) ^ k)
        (Decoration.h (TwistedGroupRing (Multiplicative (Fin r → ℤ)) 1)) ≃+
      ({A : Finset (Fin r) // (2 * k - r + A.card : ℤ) % 4 = 0} → ℤ) ×
        ({A : Finset (Fin r) // (2 * k - r + A.card : ℤ) % 4 = 2} → ZMod 2)) := by
  sorry

/-- **The L-groups of free abelian groups** in odd degrees (README §12.3; Wall, Theorem 13A.8):
for `π = ℤ^r` with trivial orientation character, `L_{2k+1}(ℤ[ℤ^r])` is the product, over the
subsets `A` of `{1, …, r}`, of `L_{2k+1−r+|A|}(ℤ)`, which is `ℤ` when
`2k + 1 − r + |A| ≡ 0 (mod 4)`, `ℤ/2` when `2k + 1 − r + |A| ≡ 2 (mod 4)` and zero otherwise. -/
theorem nonempty_oddLGroup_freeAbelian_addEquiv (r k : ℕ) :
    Nonempty (OddLGroup (TwistedGroupRing (Multiplicative (Fin r → ℤ)) 1) ((-1) ^ k)
        (Decoration.h (TwistedGroupRing (Multiplicative (Fin r → ℤ)) 1)) ≃+
      ({A : Finset (Fin r) // (2 * k + 1 - r + A.card : ℤ) % 4 = 0} → ℤ) ×
        ({A : Finset (Fin r) // (2 * k + 1 - r + A.card : ℤ) % 4 = 2} → ZMod 2)) := by
  sorry

/-! ## Layer 13: PL homotopy tori -/

/-- The torus `Tⁿ = ℝⁿ/ℤⁿ`, as a topological space. -/
abbrev Torus (n : ℕ) : Type := Fin n → AddCircle (1 : ℝ)

/-- The boundaryless Euclidean model in dimension `n`. -/
abbrev EuclideanModel (n : ℕ) : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin n))
    (EuclideanSpace ℝ (Fin n)) :=
  𝓘(ℝ, EuclideanSpace ℝ (Fin n))

/-- The quotient map `ℝⁿ → Tⁿ`. A PL structure on `Tⁿ` for which this map is PL is the standard
one (README §13.1): local inverses of the quotient map are then PL, being inverses of PL
homeomorphisms onto open subsets. -/
def torusQuotient (n : ℕ) : EuclideanSpace ℝ (Fin n) → Torus n :=
  fun x i => ((x i : ℝ) : AddCircle (1 : ℝ))

/-- The covering `p₂ : Tⁿ → Tⁿ` that squares every coordinate, `x ↦ 2x` in additive notation. -/
def torusDoubling (n : ℕ) : C(Torus n, Torus n) :=
  ⟨fun x => (2 : ℕ) • x, continuous_const_smul _⟩

/-- A finite PL covering of a closed PL `n`-manifold `M`: a closed PL `n`-manifold `M'` with a PL
covering map `M' → M` with finite fibres. -/
structure FinitePLCover (n : ℕ) (M : Type) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] where
  carrier : Type
  [topologicalSpace : TopologicalSpace carrier]
  [t2Space : T2Space carrier]
  [compactSpace : CompactSpace carrier]
  [chartedSpace : ChartedSpace (EuclideanSpace ℝ (Fin n)) carrier]
  [hasGroupoid : HasGroupoid carrier (PLGroupoid (EuclideanModel n))]
  proj : carrier → M
  isCoveringMap : IsCoveringMap proj
  isPLMap : IsPLMap (EuclideanModel n) (EuclideanModel n) proj
  finite_fibres : ∀ x, (proj ⁻¹' {x}).Finite

attribute [instance] FinitePLCover.topologicalSpace FinitePLCover.t2Space
  FinitePLCover.compactSpace FinitePLCover.chartedSpace FinitePLCover.hasGroupoid

/-- **Fake tori become standard on the `2ⁿ`-fold covering** (README §13.3; Wall, §15A). Let `Tⁿ`
carry its standard PL structure, characterized by the hypothesis that the quotient map `ℝⁿ → Tⁿ`
is PL. For `n ≥ 5`, every closed PL manifold `M` with a homotopy equivalence `f : M → Tⁿ` has a
PL covering `M'` of degree `2ⁿ` and a PL homeomorphism `e : M' → Tⁿ` such that `f` composed with the
covering is homotopic to the doubling covering `p₂` composed with `e`. So `M'` is the covering
pulled back from `p₂` along `f`, and the lift of `f` to it is homotopic to a PL homeomorphism. -/
theorem exists_finitePLCover_two_pow_plHomeomorph_torus {n : ℕ} (hn : 5 ≤ n)
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) (Torus n)]
    [HasGroupoid (Torus n) (PLGroupoid (EuclideanModel n))]
    (hstd : IsPLMap (EuclideanModel n) (EuclideanModel n) (torusQuotient n))
    (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [HasGroupoid M (PLGroupoid (EuclideanModel n))]
    (f : ContinuousMap.HomotopyEquiv M (Torus n)) :
    ∃ (M' : FinitePLCover n M) (e : M'.carrier ≃ₜ Torus n),
      (∀ x, (M'.proj ⁻¹' {x}).ncard = 2 ^ n) ∧
      IsPLMap (EuclideanModel n) (EuclideanModel n) e ∧
      IsPLMap (EuclideanModel n) (EuclideanModel n) e.symm ∧
      ContinuousMap.Homotopic
        (f.toFun.comp ⟨M'.proj, M'.isCoveringMap.continuous⟩)
        ((torusDoubling n).comp e.toContinuousMap) := by
  sorry

end TauCetiRoadmap.SurgeryTheory
