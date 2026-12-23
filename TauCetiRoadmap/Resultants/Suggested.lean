module

public import Mathlib
public import TauCeti.Algebra.Category.GradedModuleCat.Abelian
public import TauCeti.Algebra.Category.ModuleCat.ChangeOfRings
public import TauCeti.Algebra.Homology.Contractible
public import TauCeti.Algebra.Homology.Split
public import TauCeti.LinearAlgebra.SymmetricPower.Lift
public import TauCeti.LinearAlgebra.SymmetricAlgebra.Functoriality
public import TauCeti.RingTheory.FittingIdeal.Matrix
public import TauCeti.RingTheory.KoszulComplex.Basic

/-!
# Resultants and the geometric technique

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones. Discharging them finishes neither
a layer nor the roadmap. Proofs of the targets are left as `sorry`.

* Layer 0 covers splitting, the Koszul resolution of a split quotient and graded minimality.
* Layer 3 gives the Eagon–Northcott maps, generic and specialized exactness, and the acyclicity
  lemma. For a finite projective module `G`, dualizing its symmetric powers supplies the
  divided powers of the dual, as in Weyman, *Cohomology of Vector Bundles and Syzygies*,
  (6.1.6)–(6.1.7).
* Layer 4 specifies the local determinant up to units. For a square matrix `D` it is `det D`, not
  its inverse. The comparison with the resultant (§4.3) is not prototyped here.
-/

public section

namespace TauCetiRoadmap.Resultants

open CategoryTheory
open scoped TensorProduct

universe u v w

set_option maxSynthPendingDepth 3

/-! ## Layer 0: graded algebra -/

/-- If the maps from cycles to homology split, a complex receives a map from its homology, with zero
differential, that induces the identity on homology (§0.1). In particular the map is a
quasi-isomorphism. Projective homology is enough, by
`HomologicalComplex.isSplitEpi_homologyπ_of_projective`. No boundedness is assumed. -/
theorem _root_.HomologicalComplex.exists_hom_homologyComplex {C ι : Type*} [Category* C]
    [Limits.HasZeroMorphisms C] {c : ComplexShape ι} (K : HomologicalComplex C c)
    [∀ i, K.HasHomology i] [∀ i, IsSplitEpi (K.homologyπ i)] :
    ∃ f : K.homologyComplex ⟶ K, ∀ i,
      (K.homologyComplex.XIsoHomologyOfDEqZero i rfl rfl).hom ≫
        HomologicalComplex.homologyMap f i = 𝟙 (K.homology i) := by
  sorry

section SplitKoszul

variable {R N M : Type*} [CommRing R] [AddCommGroup N] [Module R N] [AddCommGroup M] [Module R M]

/-- The Koszul complex `Sym M ⊗ ⋀ N` of a split injection with flat source is exact in
positive degrees (§0.2). With `SymmetricAlgebra.ker_map_of_surjective` it resolves `Sym Q`, for `Q`
the cokernel. For finite free modules compare Q. Jiang, *Derived projectivizations
of complexes*, arXiv:2202.11636v4, Construction 2.23, (2.1)–(2.2). -/
theorem exact_koszulDifferential_of_split [Module.Flat R N] (i : N →ₗ[R] M)
    (hi : ∃ s : M →ₗ[R] N, s ∘ₗ i = LinearMap.id) (k : ℕ) :
    Function.Exact
      (TauCeti.koszulDifferential ((SymmetricAlgebra.ι R M ∘ₗ i).liftBaseChange _) (k + 1))
      (TauCeti.koszulDifferential ((SymmetricAlgebra.ι R M ∘ₗ i).liftBaseChange _) k) := by
  sorry

end SplitKoszul

section Minimal

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] {𝒜 : ℤ → Submodule R A}
  [GradedAlgebra 𝒜] {c : ComplexShape ι}

/-- A complex of graded modules is minimal if its differential has image in `A₊F` (§0.5). For a
multigraded complex use the grading by the total degree, which has the same `A₊`. This is the notion
of the README when `𝒜` is supported in nonnegative degrees. -/
def _root_.HomologicalComplex.IsGradedMinimal
    (F : HomologicalComplex (TauCeti.GradedModuleCat 𝒜) c) : Prop :=
  ∀ i j (x : F.X i), (F.d i j).hom x ∈
    (⨆ (m : ℤ) (_ : 0 < m), 𝒜 m) • (⊤ : Submodule R (F.X j))

omit [GradedAlgebra 𝒜] in
theorem _root_.HomologicalComplex.isGradedMinimal_iff
    {F : HomologicalComplex (TauCeti.GradedModuleCat 𝒜) c} :
    F.IsGradedMinimal ↔ ∀ i j (x : F.X i), (F.d i j).hom x ∈
      (⨆ (m : ℤ) (_ : 0 < m), 𝒜 m) • (⊤ : Submodule R (F.X j)) :=
  Iff.rfl

/-- A homotopy equivalence of minimal complexes whose terms are bounded below is an isomorphism
(§0.5). -/
theorem isIso_hom_of_isGradedMinimal {F F' : HomologicalComplex (TauCeti.GradedModuleCat 𝒜) c}
    (hF : F.IsGradedMinimal) (hF' : F'.IsGradedMinimal)
    (bF : ∀ i, ∃ b, ∀ p < b, (F.X i).grading.piece p = ⊥)
    (bF' : ∀ i, ∃ b, ∀ p < b, (F'.X i).grading.piece p = ⊥) (e : HomotopyEquiv F F') :
    IsIso e.hom := by
  sorry

end Minimal

/-! ## Layer 3: Eagon–Northcott complexes -/

noncomputable section EagonNorthcott

open Module

section Maps

variable {A F G : Type*} [CommRing A] [AddCommGroup F] [Module A F] [AddCommGroup G] [Module A G]

/-- The comultiplication `⋀ᵏ⁺¹F → F ⊗ ⋀ᵏF`. -/
def _root_.exteriorPower.comul (A F : Type*) [CommRing A] [AddCommGroup F] [Module A F] (k : ℕ) :
    ⋀[A]^(k + 1) F →ₗ[A] F ⊗[A] ⋀[A]^k F :=
  exteriorPower.alternatingMapLinearEquiv (AlternatingMap.alternatizeUncurryFin
    { toFun f := (TensorProduct.mk A F (⋀[A]^k F) f).compAlternatingMap (exteriorPower.ιMulti A k)
      map_add' f g := by ext; simp
      map_smul' c f := by ext; simp })

theorem _root_.exteriorPower.comul_ιMulti (k : ℕ) (v : Fin (k + 1) → F) :
    exteriorPower.comul A F k (exteriorPower.ιMulti A (k + 1) v) =
      ∑ i : Fin (k + 1), (-1 : ℤ) ^ (i : ℕ) •
        (v i ⊗ₜ[A] exteriorPower.ιMulti A k (i.removeNth v)) := by
  simp [exteriorPower.comul, AlternatingMap.alternatizeUncurryFin_apply]

/-- The map `G ⊗ (Symⁱ⁺¹G)^∨ → (SymⁱG)^∨` that sends `g ⊗ l` to `s ↦ l(gs)`. -/
def symDualContract (A G : Type*) [CommRing A] [AddCommGroup G] [Module A G] (i : ℕ) :
    G ⊗[A] Dual A (Sym[A]^(i + 1) G) →ₗ[A] Dual A (Sym[A]^i G) :=
  TensorProduct.lift ((LinearMap.llcomp A (Sym[A]^i G) (Sym[A]^(i + 1) G) A).flip ∘ₗ
    SymmetricPower.consMul A G i)

@[simp]
theorem symDualContract_tmul (i : ℕ) (g : G) (l : Dual A (Sym[A]^(i + 1) G)) (s : Sym[A]^i G) :
    symDualContract A G i (g ⊗ₜ[A] l) s = l (SymmetricPower.consMul A G i g s) := by
  simp [symDualContract]

/-- The term `⋀ⁿ⁺ⁱF ⊗ (SymⁱG)^∨ ⊗ (⋀ⁿG)^∨` of index `i + 1` in the Eagon–Northcott complex. -/
abbrev EagonNorthcottTerm (A F G : Type*) [CommRing A] [AddCommGroup F] [Module A F]
    [AddCommGroup G] [Module A G] (n i : ℕ) : Type _ :=
  (⋀[A]^(n + i) F ⊗[A] Dual A (Sym[A]^i G)) ⊗[A] Dual A (⋀[A]^n G)

/-- The differential `d_{i+2}`: comultiplication on `⋀F`, then `φ`, then `symDualContract`. -/
def eagonNorthcottTermDifferential (φ : F →ₗ[A] G) (n i : ℕ) :
    EagonNorthcottTerm A F G n (i + 1) →ₗ[A] EagonNorthcottTerm A F G n i :=
  ((symDualContract A G i).lTensor (⋀[A]^(n + i) F) ∘ₗ
    (TensorProduct.leftComm A G (⋀[A]^(n + i) F) (Dual A (Sym[A]^(i + 1) G))).toLinearMap ∘ₗ
    (TensorProduct.assoc A _ _ _).toLinearMap ∘ₗ
    (φ.rTensor _ ∘ₗ exteriorPower.comul A F (n + i)).rTensor _).rTensor _

theorem eagonNorthcottTermDifferential_tmul (φ : F →ₗ[A] G) (n i : ℕ) (v : Fin (n + i + 1) → F)
    (l : Dual A (Sym[A]^(i + 1) G)) (μ : Dual A (⋀[A]^n G)) :
    eagonNorthcottTermDifferential φ n i ((exteriorPower.ιMulti A (n + i + 1) v ⊗ₜ[A] l) ⊗ₜ[A] μ) =
      ∑ j : Fin (n + i + 1), (-1 : ℤ) ^ (j : ℕ) •
        ((exteriorPower.ιMulti A (n + i) (j.removeNth v) ⊗ₜ[A]
          symDualContract A G i (φ (v j) ⊗ₜ[A] l)) ⊗ₜ[A] μ) := by
  simp only [eagonNorthcottTermDifferential, LinearMap.rTensor_tmul, LinearMap.coe_comp,
    LinearEquiv.coe_toLinearMap, Function.comp_apply, exteriorPower.comul_ιMulti,
    TensorProduct.smul_tmul', map_sum, LinearMap.map_smul_of_tower, TensorProduct.sum_tmul,
    TensorProduct.assoc_tmul, TensorProduct.leftComm_tmul, LinearMap.lTensor_tmul]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rcases neg_one_pow_eq_or ℤ (j : ℕ) with h | h <;>
    simp [h, TensorProduct.neg_tmul, TensorProduct.tmul_neg]

/-- The differential `d_1 : ⋀ⁿF ⊗ (⋀ⁿG)^∨ → A` given by `⋀ⁿφ`. The factor `(Sym⁰G)^∨` is `A`. -/
def eagonNorthcottAugmentation (φ : F →ₗ[A] G) (n : ℕ) : EagonNorthcottTerm A F G n 0 →ₗ[A] A :=
  TensorProduct.lift (((LinearMap.lcomp A A (exteriorPower.map n φ)).flip ∘ₗ
    (TensorProduct.rid A _).toLinearMap ∘ₗ
    (LinearMap.lTensor _ (Dual.eval A _ (⨂ₛ[A] i : Fin 0, (i.elim0 : G))))))

@[simp]
theorem eagonNorthcottAugmentation_tmul (φ : F →ₗ[A] G) (n : ℕ) (x : ⋀[A]^n F)
    (l : Dual A (Sym[A]^0 G)) (μ : Dual A (⋀[A]^n G)) :
    eagonNorthcottAugmentation φ n ((x ⊗ₜ[A] l) ⊗ₜ[A] μ) =
      l (⨂ₛ[A] i : Fin 0, (i.elim0 : G)) * μ (exteriorPower.map n φ x) := by
  simp [eagonNorthcottAugmentation]

/-- For `G` finite projective the image `Iₙ(φ)` of `d_1` is the ideal of `n × n` minors of `φ`
(§3.3). For a matrix see `Matrix.minorsIdeal_range_eq_span_det_submatrix`. -/
theorem range_eagonNorthcottAugmentation [Module.Finite A G] [Projective A G] (φ : F →ₗ[A] G)
    (n : ℕ) :
    LinearMap.range (eagonNorthcottAugmentation φ n) = (LinearMap.range φ).minorsIdeal n := by
  sorry

end Maps

section Complex

variable {A : Type u} [CommRing A] {F G : Type u} [AddCommGroup F] [Module A F]
  [AddCommGroup G] [Module A G]

/-- The terms of the Eagon–Northcott complex. -/
@[expose] def eagonNorthcottX (A F G : Type u) [CommRing A] [AddCommGroup F] [Module A F]
    [AddCommGroup G] [Module A G] (n : ℕ) : ℕ → ModuleCat.{u} A
  | 0 => .of A A
  | i + 1 => .of A (EagonNorthcottTerm A F G n i)

/-- The differentials of the Eagon–Northcott complex. -/
def eagonNorthcottD (φ : F →ₗ[A] G) (n : ℕ) :
    ∀ i, eagonNorthcottX A F G n (i + 1) ⟶ eagonNorthcottX A F G n i
  | 0 => ModuleCat.ofHom (eagonNorthcottAugmentation φ n)
  | i + 1 => ModuleCat.ofHom (eagonNorthcottTermDifferential φ n i)

@[simp]
theorem eagonNorthcottD_zero (φ : F →ₗ[A] G) (n : ℕ) :
    eagonNorthcottD φ n 0 = ModuleCat.ofHom (eagonNorthcottAugmentation φ n) := (rfl)

@[simp]
theorem eagonNorthcottD_succ (φ : F →ₗ[A] G) (n i : ℕ) :
    eagonNorthcottD φ n (i + 1) = ModuleCat.ofHom (eagonNorthcottTermDifferential φ n i) := (rfl)

/-- The differentials compose to zero, for every linear map to a module with `⋀ⁿ⁺¹G = 0` (§3.3). -/
theorem eagonNorthcottD_comp_eagonNorthcottD (φ : F →ₗ[A] G) (n : ℕ)
    [Subsingleton (⋀[A]^(n + 1) G)] (i : ℕ) :
    eagonNorthcottD φ n (i + 1) ≫ eagonNorthcottD φ n i = 0 := by
  sorry

/-- The Eagon–Northcott complex `EN(φ)` of a linear map `φ : F → G` with `⋀ⁿ⁺¹G = 0` (§3.3). Neither
projectivity nor a condition on ranks is needed to define it. -/
@[expose] def eagonNorthcottComplex (φ : F →ₗ[A] G) (n : ℕ) [Subsingleton (⋀[A]^(n + 1) G)] :
    ChainComplex (ModuleCat.{u} A) ℕ :=
  ChainComplex.of (eagonNorthcottX A F G n) (eagonNorthcottD φ n)
    (eagonNorthcottD_comp_eagonNorthcottD φ n)

@[simp]
theorem eagonNorthcottComplex_d_succ (φ : F →ₗ[A] G) (n : ℕ) [Subsingleton (⋀[A]^(n + 1) G)]
    (i : ℕ) : (eagonNorthcottComplex φ n).d (i + 1) i = eagonNorthcottD φ n i := by
  simp [eagonNorthcottComplex, ChainComplex.of_d]

/-- `H₀(EN(φ))` is the quotient of `A` by the image of `d_1`, for every linear map `φ` with
`⋀ⁿ⁺¹G = 0` (§3.3). -/
def eagonNorthcottHomologyZeroIso (φ : F →ₗ[A] G) (n : ℕ) [Subsingleton (⋀[A]^(n + 1) G)] :
    (eagonNorthcottComplex φ n).homology 0 ≅
      .of A (A ⧸ LinearMap.range (eagonNorthcottAugmentation φ n)) :=
  (eagonNorthcottComplex φ n).homologyZeroIsoCokernel ≪≫ ModuleCat.cokernelIsoRangeQuotient _ ≪≫
    (Submodule.quotEquivOfEq _ _ (by
      rw [eagonNorthcottComplex_d_succ, eagonNorthcottD_zero]; rfl)).toModuleIso

/-- The isomorphism is compatible with the maps from `A`. -/
@[reassoc (attr := simp)]
theorem homologyπ_comp_eagonNorthcottHomologyZeroIso_hom (φ : F →ₗ[A] G) (n : ℕ)
    [Subsingleton (⋀[A]^(n + 1) G)] :
    (eagonNorthcottComplex φ n).homologyπ 0 ≫ (eagonNorthcottHomologyZeroIso φ n).hom =
      (eagonNorthcottComplex φ n).iCycles 0 ≫
        ModuleCat.ofHom (LinearMap.range (eagonNorthcottAugmentation φ n)).mkQ := by
  rw [eagonNorthcottHomologyZeroIso, Iso.trans_hom,
    ChainComplex.homologyπ_comp_homologyZeroIsoCokernel_hom_assoc]
  exact congrArg (_ ≫ ·) ((Category.assoc _ _ _).symm.trans
    ((eq_whisker (ModuleCat.cokernel_π_cokernelIsoRangeQuotient_hom _) _).trans rfl))

/-- For `G` finite projective `EN(φ)` commutes with every base change (§3.3). The isomorphism is the
canonical one: in degree `0` it is `B ⊗ A ≅ B`, and in degree `i + 1` it extends the forms `l` and
`μ` to `B`. The condition on `⋀ⁿ⁺¹(B ⊗ G)` follows from the one on `⋀ⁿ⁺¹G`. -/
theorem exists_extendScalars_eagonNorthcottComplex_iso {B : Type u} [CommRing B] [Algebra A B]
    [Module.Finite A G] [Projective A G] (φ : F →ₗ[A] G) (n : ℕ) [Subsingleton (⋀[A]^(n + 1) G)]
    [Subsingleton (⋀[B]^(n + 1) (B ⊗[A] G))] :
    ∃ e : ((ModuleCat.extendScalars (algebraMap A B)).mapHomologicalComplex _).obj
        (eagonNorthcottComplex φ n) ≅ eagonNorthcottComplex (φ.baseChange B) n,
      (∀ (b : B) (a : A),
        (e.hom.f 0).hom ((ModuleCat.extendScalarsAlgebraMapIso (.of A A)).inv (b ⊗ₜ[A] a)) =
          b * algebraMap A B a) ∧
      ∀ (i : ℕ) (v : Fin (n + i) → F) (l : Dual A (Sym[A]^i G)) (μ : Dual A (⋀[A]^n G))
        (l' : Dual B (Sym[B]^i (B ⊗[A] G))) (μ' : Dual B (⋀[B]^n (B ⊗[A] G))),
        (∀ g : Fin i → G, l' (⨂ₛ[B] j, (1 : B) ⊗ₜ[A] g j) = algebraMap A B (l (⨂ₛ[A] j, g j))) →
        (∀ g : Fin n → G, μ' (exteriorPower.ιMulti B n fun j ↦ (1 : B) ⊗ₜ[A] g j) =
          algebraMap A B (μ (exteriorPower.ιMulti A n g))) →
        (e.hom.f (i + 1)).hom
            ((ModuleCat.extendScalarsAlgebraMapIso (.of A (EagonNorthcottTerm A F G n i))).inv
              ((1 : B) ⊗ₜ[A] ((exteriorPower.ιMulti A (n + i) v ⊗ₜ[A] l) ⊗ₜ[A] μ))) =
          ((exteriorPower.ιMulti B (n + i) (fun j ↦ (1 : B) ⊗ₜ[A] v j) ⊗ₜ[B] l') ⊗ₜ[B] μ' :
            EagonNorthcottTerm B (B ⊗[A] F) (B ⊗[A] G) n i) := by
  sorry

end Complex

section Generic

variable (R : Type u) [CommRing R] {m n : ℕ}

/-- The generic linear map from a free module of rank `m` to one of rank `n`. -/
abbrev genericMap (m n : ℕ) :
    (Fin m → MvPolynomial (Fin n × Fin m) R) →ₗ[MvPolynomial (Fin n × Fin m) R]
      (Fin n → MvPolynomial (Fin n × Fin m) R) :=
  Matrix.toLin' (Matrix.mvPolynomialX (Fin n) (Fin m) R)

/-- The ideals of minors of the generic map are Mathlib's determinantal ideals. -/
theorem minorsIdeal_range_genericMap (p : ℕ) :
    (LinearMap.range (genericMap R m n)).minorsIdeal p =
      MvPolynomial.determinantalIdeal R (Fin n) (Fin m) (Fin p) := by
  rw [genericMap, Matrix.toLin'_apply', Matrix.minorsIdeal_range_eq_span_det_submatrix,
    MvPolynomial.determinantalIdeal_eq_span_determinantalMinors]
  congr 1
  ext f
  simp [MvPolynomial.mem_determinantalMinors, Matrix.mvPolynomialMinor_eq_det_submatrix]

instance subsingleton_exteriorPower_succ_fin (A : Type*) [CommRing A] (n : ℕ) :
    Subsingleton (⋀[A]^(n + 1) (Fin n → A)) :=
  exteriorPower.subsingleton_of_span_eq_top_of_card_lt _ (Pi.basisFun A (Fin n)).span_eq _ (by simp)

/-- The Eagon–Northcott complex of the generic map is exact in positive degrees over every
commutative ring (§§3.2–3.3). -/
theorem exactAt_eagonNorthcottComplex_genericMap (i : ℕ) :
    (eagonNorthcottComplex (genericMap R m n) n).ExactAt (i + 1) := by
  sorry

/-- The Eagon–Northcott complex of the generic map is minimal: the entries of its differentials have
no constant term (§3.3). -/
theorem eagonNorthcottComplex_genericMap_d_mem (hn : 1 ≤ n) (i j : ℕ)
    (x : (eagonNorthcottComplex (genericMap R m n) n).X i) :
    (eagonNorthcottComplex (genericMap R m n) n).d i j x ∈
      Ideal.span (Set.range (MvPolynomial.X (R := R) (σ := Fin n × Fin m))) •
        (⊤ : Submodule (MvPolynomial (Fin n × Fin m) R)
          ((eagonNorthcottComplex (genericMap R m n) n).X j)) := by
  sorry

end Generic

/-- The acyclicity lemma (§3.4), Stacks Project, Tag 00N0. Let `C` be a complex of finite modules
over a Noetherian local ring with `depth Cᵢ ≥ i`. At the largest index `i > 0` where `C` is not
exact, the homology has depth at least `1`. The depth of the zero module is `⊤`, and the condition
on depth makes `C` bounded. -/
theorem _root_.ChainComplex.one_le_depth_homology {R : Type u} [CommRing R] [IsLocalRing R]
    [IsNoetherianRing R]
    (C : ChainComplex (ModuleCat.{u} R) ℕ) [∀ i, Module.Finite R (C.X i)]
    (hdepth : ∀ i : ℕ, (i : ℕ∞) ≤ IsLocalRing.depth (C.X i)) (i : ℕ) (hi : 0 < i)
    (hexact : ∀ j, i < j → C.ExactAt j) (hne : ¬ C.ExactAt i) :
    1 ≤ IsLocalRing.depth (C.homology i) := by
  sorry

section Grade

variable {R : Type u} [CommRing R] [IsNoetherianRing R] {F G : Type u}
  [AddCommGroup F] [Module R F] [Module.Finite R F] [Projective R F]
  [AddCommGroup G] [Module R G] [Module.Finite R G] [Projective R G] {m n : ℕ}
  [Subsingleton (⋀[R]^(n + 1) G)]

/-- Let `R` be Noetherian and let `F` and `G` be finite projective of ranks `m ≥ n`. If the ideal
`Iₙ(φ)` of `n × n` minors contains a weakly regular sequence of length `m - n + 1`, then `EN(φ)` is
exact in positive degrees (§3.4). The case `Iₙ(φ) = R` is allowed. The condition on `⋀ⁿ⁺¹G` follows
from `hG`. Also `hG`, and `hm` if `R ≠ 0`, follow from the other hypotheses. -/
theorem exactAt_eagonNorthcottComplex_of_isWeaklyRegular (hm : n ≤ m)
    (hF : ∀ p, rankAtStalk (R := R) F p = m) (hG : ∀ p, rankAtStalk (R := R) G p = n)
    (φ : F →ₗ[R] G) (rs : List R) (hrs : RingTheory.Sequence.IsWeaklyRegular R rs)
    (hlen : rs.length = m - n + 1) (hmem : ∀ x ∈ rs, x ∈ (LinearMap.range φ).minorsIdeal n)
    (i : ℕ) :
    (eagonNorthcottComplex φ n).ExactAt (i + 1) := by
  sorry

/-- If moreover `Iₙ(φ) ≠ R`, the projective dimension of `R/Iₙ(φ)` is `m - n + 1` (§3.4). Without
this hypothesis the quotient can be zero. -/
theorem projectiveDimension_quotient_minorsIdeal (hm : n ≤ m)
    (hF : ∀ p, rankAtStalk (R := R) F p = m) (hG : ∀ p, rankAtStalk (R := R) G p = n)
    (φ : F →ₗ[R] G) (rs : List R) (hrs : RingTheory.Sequence.IsWeaklyRegular R rs)
    (hlen : rs.length = m - n + 1) (hmem : ∀ x ∈ rs, x ∈ (LinearMap.range φ).minorsIdeal n)
    (hne : (LinearMap.range φ).minorsIdeal n ≠ ⊤) :
    projectiveDimension (ModuleCat.of R (R ⧸ (LinearMap.range φ).minorsIdeal n)) =
      (m - n + 1 : ℕ) := by
  sorry

end Grade

end EagonNorthcott

/-! ## Layer 4: resultants

The parity convention is that of P. Deligne, *Le déterminant de la cohomologie*, §1.1 and
Example 4.13. For the divisor convention compare Knudsen–Mumford, *The projectivity of the moduli
space of stable curves I*, Chapter II, Theorem 3. The local equation for a two-term complex in
degrees `−1, 0` is the determinant of its differential.
-/

noncomputable section Determinant

open Module DirectSum
open scoped ChangeOfRings

/-- For a contraction `h` of a complex `C`, the map `d + h` from the sum of the odd terms to the sum
of the even terms. On biproducts, the inverse of `Homotopy.biproductEvenIsoBiproductOdd` is this map
for the normalized contraction `h.normalize`. -/
def _root_.Homotopy.oddToEven {K : Type*} [Ring K] {C : CochainComplex (ModuleCat.{v} K) ℤ}
    (h : Homotopy (𝟙 C) 0) :
    (⨁ i : ℤ, C.X (2 * i + 1)) →ₗ[K] ⨁ i : ℤ, C.X (2 * i) :=
  DirectSum.toModule K ℤ _ fun i ↦
    DirectSum.lof K ℤ (fun i : ℤ ↦ C.X (2 * i)) (i + 1) ∘ₗ (C.d (2 * i + 1) (2 * (i + 1))).hom +
      DirectSum.lof K ℤ (fun i : ℤ ↦ C.X (2 * i)) i ∘ₗ (h.hom (2 * i + 1) (2 * i)).hom

@[simp]
theorem _root_.Homotopy.oddToEven_lof {K : Type*} [Ring K]
    {C : CochainComplex (ModuleCat.{v} K) ℤ}
    (h : Homotopy (𝟙 C) 0) (i : ℤ) (x : C.X (2 * i + 1)) :
    h.oddToEven (DirectSum.lof K ℤ (fun i : ℤ ↦ C.X (2 * i + 1)) i x) =
      DirectSum.lof K ℤ (fun i : ℤ ↦ C.X (2 * i)) (i + 1)
          ((C.d (2 * i + 1) (2 * (i + 1))).hom x) +
        DirectSum.lof K ℤ (fun i : ℤ ↦ C.X (2 * i)) i ((h.hom (2 * i + 1) (2 * i)).hom x) := by
  simp [Homotopy.oddToEven]

/-- On a bounded complex `d + h` is an isomorphism for every contraction `h` (§4.1). -/
theorem _root_.Homotopy.bijective_oddToEven {K : Type*} [Ring K]
    {C : CochainComplex (ModuleCat.{v} K) ℤ} (h : Homotopy (𝟙 C) 0) (a b : ℤ)
    [C.IsStrictlyGE a] [C.IsStrictlyLE b] : Function.Bijective h.oddToEven := by
  sorry

section DirectSum

variable {B : Type u} (K : Type v) [CommRing B] [CommRing K] [Algebra B K] {ι : Type*}
  [DecidableEq ι] (M : ι → ModuleCat.{w} B)

/-- Extension of scalars commutes with direct sums. -/
def _root_.ModuleCat.extendScalarsDirectSumEquiv :
    K ⊗[B] (⨁ i, M i) ≃ₗ[K] ⨁ i, (ModuleCat.extendScalars (algebraMap B K)).obj (M i) :=
  (TensorProduct.directSumRight B K K fun i ↦ M i).trans
    (DirectSum.congrLinearEquiv fun i ↦
      (ModuleCat.extendScalarsAlgebraMapIso (M i)).symm.toLinearEquiv)

variable {K}

@[simp]
theorem _root_.ModuleCat.extendScalarsDirectSumEquiv_tmul_lof (c : K) (i : ι) (x : M i) :
    ModuleCat.extendScalarsDirectSumEquiv K M (c ⊗ₜ[B] DirectSum.lof B ι (fun i ↦ M i) i x) =
      DirectSum.lof K ι (fun i ↦ (ModuleCat.extendScalars (algebraMap B K)).obj (M i)) i
        (c ⊗ₜ[B, algebraMap B K] x) := by
  rw [ModuleCat.extendScalarsDirectSumEquiv, LinearEquiv.trans_apply,
    TensorProduct.directSumRight_tmul_lof, DirectSum.coe_congrLinearEquiv, DirectSum.lmap_lof]
  exact congrArg _ (ModuleCat.extendScalarsAlgebraMapIso_inv_tmul (M i) c x)

@[simp]
theorem _root_.ModuleCat.extendScalarsDirectSumEquiv_symm_lof_tmul (c : K) (i : ι) (x : M i) :
    (ModuleCat.extendScalarsDirectSumEquiv K M).symm
        (DirectSum.lof K ι (fun i ↦ (ModuleCat.extendScalars (algebraMap B K)).obj (M i)) i
          (c ⊗ₜ[B, algebraMap B K] x)) =
      c ⊗ₜ[B] DirectSum.lof B ι (fun i ↦ M i) i x := by
  rw [LinearEquiv.symm_apply_eq, ModuleCat.extendScalarsDirectSumEquiv_tmul_lof]

end DirectSum

variable {B K : Type u} [CommRing B] [CommRing K] [Algebra B K]

/-- `δ` represents the determinant of `F` over the `B`-algebra `K` (§4.1): the complex `F ⊗ K` has a
contraction `h`, and `δ` is the determinant of `d + h : F_odd → F_even` in bases that come from
`B`, up to a unit of `B`. The term `F_i` of the README is `F.X (-i)`. -/
def _root_.CochainComplex.IsDeterminant (F : CochainComplex (ModuleCat.{u} B) ℤ) (δ : K) : Prop :=
  ∃ (n : ℕ) (b₁ : Basis (Fin n) B (⨁ i : ℤ, F.X (2 * i + 1)))
    (b₀ : Basis (Fin n) B (⨁ i : ℤ, F.X (2 * i))) (u : Bˣ)
    (h : Homotopy
      (𝟙 (((ModuleCat.extendScalars (algebraMap B K)).mapHomologicalComplex _).obj F)) 0),
    δ = algebraMap B K u *
      (LinearMap.toMatrix
        ((b₁.baseChange K).map (ModuleCat.extendScalarsDirectSumEquiv K fun i ↦ F.X (2 * i + 1)))
        ((b₀.baseChange K).map (ModuleCat.extendScalarsDirectSumEquiv K fun i ↦ F.X (2 * i)))
        h.oddToEven).det

theorem _root_.CochainComplex.isDeterminant_iff {F : CochainComplex (ModuleCat.{u} B) ℤ} {δ : K} :
    F.IsDeterminant δ ↔
    ∃ (n : ℕ) (b₁ : Basis (Fin n) B (⨁ i : ℤ, F.X (2 * i + 1)))
      (b₀ : Basis (Fin n) B (⨁ i : ℤ, F.X (2 * i))) (u : Bˣ)
      (h : Homotopy
        (𝟙 (((ModuleCat.extendScalars (algebraMap B K)).mapHomologicalComplex _).obj F)) 0),
      δ = algebraMap B K u *
        (LinearMap.toMatrix
          ((b₁.baseChange K).map (ModuleCat.extendScalarsDirectSumEquiv K fun i ↦ F.X (2 * i + 1)))
          ((b₀.baseChange K).map (ModuleCat.extendScalarsDirectSumEquiv K fun i ↦ F.X (2 * i)))
          h.oddToEven).det :=
  Iff.rfl

/-- Every contraction and every pair of bases compute the determinant. -/
theorem _root_.CochainComplex.IsDeterminant.of_homotopy
    {F : CochainComplex (ModuleCat.{u} B) ℤ} {n : ℕ}
    (b₁ : Basis (Fin n) B (⨁ i : ℤ, F.X (2 * i + 1))) (b₀ : Basis (Fin n) B (⨁ i : ℤ, F.X (2 * i)))
    (h : Homotopy
      (𝟙 (((ModuleCat.extendScalars (algebraMap B K)).mapHomologicalComplex _).obj F)) 0) :
    F.IsDeterminant (LinearMap.toMatrix
      ((b₁.baseChange K).map (ModuleCat.extendScalarsDirectSumEquiv K fun i ↦ F.X (2 * i + 1)))
      ((b₀.baseChange K).map (ModuleCat.extendScalarsDirectSumEquiv K fun i ↦ F.X (2 * i)))
      h.oddToEven).det :=
  ⟨n, b₁, b₀, 1, h, by simp⟩

/-- A bounded complex of finite free modules that becomes exact over `K ≠ 0` has a determinant. -/
theorem _root_.CochainComplex.exists_isDeterminant [Nontrivial K]
    (F : CochainComplex (ModuleCat.{u} B) ℤ) (a b : ℤ)
    [F.IsStrictlyGE a] [F.IsStrictlyLE b] [∀ i, Module.Finite B (F.X i)]
    [∀ i, Module.Free B (F.X i)]
    (hF : (((ModuleCat.extendScalars (algebraMap B K)).mapHomologicalComplex _).obj F).Acyclic) :
    ∃ δ : K, F.IsDeterminant δ := by
  sorry

/-- The determinant is a unit of `K`. -/
theorem _root_.CochainComplex.IsDeterminant.isUnit {F : CochainComplex (ModuleCat.{u} B) ℤ} {δ : K}
    (h : F.IsDeterminant δ) : IsUnit δ := by
  sorry

/-- The determinants of `F` over `K` form one class modulo the units of `B`. -/
theorem _root_.CochainComplex.IsDeterminant.iff_exists_unit
    {F : CochainComplex (ModuleCat.{u} B) ℤ} {δ δ' : K}
    (h : F.IsDeterminant δ) : F.IsDeterminant δ' ↔ ∃ u : Bˣ, δ' = algebraMap B K u * δ := by
  sorry

/-- The determinant is compatible with every commutative square of rings. -/
theorem _root_.CochainComplex.IsDeterminant.map {B' K' : Type u} [CommRing B'] [CommRing K']
    [Algebra B B'] [Algebra B' K'] [Algebra K K'] [Algebra B K'] [IsScalarTower B B' K']
    [IsScalarTower B K K']
    {F : CochainComplex (ModuleCat.{u} B) ℤ} {δ : K} (h : F.IsDeterminant δ) :
    CochainComplex.IsDeterminant
      (((ModuleCat.extendScalars (algebraMap B B')).mapHomologicalComplex _).obj F)
      (algebraMap K K' δ) := by
  sorry

/-- The determinant is multiplicative in short exact sequences. -/
theorem _root_.CochainComplex.IsDeterminant.mul
    {S : ShortComplex (CochainComplex (ModuleCat.{u} B) ℤ)}
    (hS : S.ShortExact) {δ₁ δ₃ : K} (h₁ : S.X₁.IsDeterminant δ₁) (h₃ : S.X₃.IsDeterminant δ₃) :
    S.X₂.IsDeterminant (δ₁ * δ₃) := by
  sorry

/-- The complex `D : Bⁿ → Bⁿ` in homological degrees `1` and `0` has determinant `det D`, if
`det D` is a unit in `K`. -/
theorem isDeterminant_double {n : ℕ} (D : Matrix (Fin n) (Fin n) B)
    (hD : IsUnit (algebraMap B K D.det)) :
    CochainComplex.IsDeterminant (HomologicalComplex.double (c := .up ℤ) (i₀ := -1) (i₁ := 0)
      (ModuleCat.ofHom (Matrix.toLin' D)) (by simp)) (algebraMap B K D.det) := by
  sorry

/-- The common localization in the base change of §4.1. If an ideal lies in no associated prime of
`B` and in no inverse image of one of `B'`, it contains an element that is a nonzerodivisor in `B`
and in `B'`. Apply this to the annihilator of the direct sum of the cohomology modules. It
follows from `Ideal.exists_mem_isSMulRegular_iff_of_finite_associatedPrimes` for the `B`-module
`B × B'`. -/
theorem exists_mem_nonZeroDivisors_of_not_le {B B' : Type*} [CommRing B] [CommRing B']
    [Algebra B B'] [IsNoetherianRing B] [IsNoetherianRing B'] (J : Ideal B)
    (hB : ∀ 𝔭 ∈ associatedPrimes B B, ¬ J ≤ 𝔭)
    (hB' : ∀ 𝔭 ∈ associatedPrimes B' B', ¬ J ≤ 𝔭.comap (algebraMap B B')) :
    ∃ s ∈ J, s ∈ nonZeroDivisors B ∧ algebraMap B B' s ∈ nonZeroDivisors B' := by
  sorry

end Determinant

end TauCetiRoadmap.Resultants
