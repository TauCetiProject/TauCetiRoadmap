import Mathlib
import TauCeti.Analysis.Fredholm.NormalForm.Basic
import TauCeti.Analysis.Normed.Module.ContinuousInverse
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.LocallyFlat.Basic

/-!
# The local normal form of smooth maps between Banach manifolds: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms for the definitions and headline targets of each layer;
discharging them finishes neither a layer nor the roadmap.

Kernels and ranges of continuous linear maps are `T.ker` and `T.range`; topological complements
are Mathlib's `Submodule.IsTopCompl`, with the projections `Submodule.projectionL` (onto the first
summand, as an endomorphism) and `Submodule.projectionOntoL` (onto the first summand, as a map to
the submodule). Charts in normal-form statements are Mathlib `PartialDiffeomorph`s from a manifold
to its model vector space, centred at the base point. Manifolds have boundaryless models over `ℝ`
or `ℂ` with complete model spaces; maps are `C^n` with `1 ≤ n` on an open set containing the base
point, as in Tau Ceti's immersion theorem `ContMDiffOn.isImmersionAt_of_hasLeftInverse_mfderiv`.

Definitions contain no `sorry`: each proof obligation of a definition is a theorem of its own,
stated before it. Theorems are `sorry`, except for a few that follow in one line from the
definitions or from other statements of this file. These are proved in place, as sanity checks
that the definitions say what the README says.
-/

noncomputable section

open Set Function Filter Topology Manifold
open scoped ContDiff

namespace TauCetiRoadmap.NormalFormOfSmoothMaps

/-! ## Layer 1: generalized inverses -/

/-- 1.1 A continuous linear map `T` has a *generalized inverse* if there is a continuous linear
`S` with `T ∘ S ∘ T = T`. For maps between Banach spaces this says exactly that the kernel and
the range of `T` are closed and topologically complemented (1.2). Diez–Rudolph call such
operators *regular*, and operator theory also says *relatively regular*. -/
def _root_.ContinuousLinearMap.HasGeneralizedInverse {R : Type*} [Semiring R] {E F : Type*}
    [TopologicalSpace E] [AddCommMonoid E] [Module R E]
    [TopologicalSpace F] [AddCommMonoid F] [Module R F] (T : E →L[R] F) : Prop :=
  ∃ S : F →L[R] E, T ∘L S ∘L T = T

section Linear

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E F G : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G]
  {T : E →L[𝕜] F}

/-- 1.1 A generalized inverse can be chosen reflexive: `S T S = S` as well. -/
theorem _root_.ContinuousLinearMap.HasGeneralizedInverse.exists_reflexive
    (hT : T.HasGeneralizedInverse) : ∃ S : F →L[𝕜] E, T ∘L S ∘L T = T ∧ S ∘L T ∘L S = S := sorry

/-- 1.1 The zero map has a generalized inverse. -/
theorem hasGeneralizedInverse_zero : (0 : E →L[𝕜] F).HasGeneralizedInverse := ⟨0, by simp⟩

/-- 1.1 A continuous left inverse is a generalized inverse. -/
theorem _root_.ContinuousLinearMap.HasLeftInverse.hasGeneralizedInverse
    (h : T.HasLeftInverse) : T.HasGeneralizedInverse := sorry

/-- 1.1 A continuous right inverse is a generalized inverse. -/
theorem _root_.ContinuousLinearMap.HasRightInverse.hasGeneralizedInverse
    (h : T.HasRightInverse) : T.HasGeneralizedInverse := sorry

/-- 1.1 An isomorphism has a generalized inverse, its inverse. -/
theorem _root_.ContinuousLinearMap.IsInvertible.hasGeneralizedInverse
    (h : T.IsInvertible) : T.HasGeneralizedInverse := sorry

/-- 1.1 Composing on the left with an equivalence does not change whether a generalized inverse
exists. -/
theorem hasGeneralizedInverse_equiv_comp_iff (e : F ≃L[𝕜] G) :
    ((e : F →L[𝕜] G) ∘L T).HasGeneralizedInverse ↔ T.HasGeneralizedInverse := sorry

/-- 1.1 Composing on the right with an equivalence does not change whether a generalized inverse
exists. -/
theorem hasGeneralizedInverse_comp_equiv_iff (e : G ≃L[𝕜] E) :
    (T ∘L (e : G →L[𝕜] E)).HasGeneralizedInverse ↔ T.HasGeneralizedInverse := sorry

/-- 1.1 Generalized inverses of the factors give one of the product map. -/
theorem _root_.ContinuousLinearMap.HasGeneralizedInverse.prodMap {G' : Type*}
    [NormedAddCommGroup G'] [NormedSpace 𝕜 G'] {T' : G →L[𝕜] G'} (hT : T.HasGeneralizedInverse)
    (hT' : T'.HasGeneralizedInverse) : (T.prodMap T').HasGeneralizedInverse := sorry

/-- 1.2 A generalized inverse exists exactly for strict maps with complemented kernel and
range. -/
theorem hasGeneralizedInverse_iff :
    T.HasGeneralizedInverse ↔
      Topology.IsStrictMap T ∧ T.ker.ClosedComplemented ∧ T.range.ClosedComplemented := sorry

/-- 1.2 Between Banach spaces strictness is automatic (open mapping theorem). -/
theorem hasGeneralizedInverse_iff_closedComplemented [CompleteSpace E] [CompleteSpace F] :
    T.HasGeneralizedInverse ↔ T.ker.ClosedComplemented ∧ T.range.ClosedComplemented := sorry

/-- 1.2 An injective map with a generalized inverse is a split injection, and conversely. -/
theorem hasGeneralizedInverse_and_injective_iff :
    T.HasGeneralizedInverse ∧ Injective T ↔ T.HasLeftInverse := sorry

/-- 1.2 A surjective map with a generalized inverse is a split surjection, and conversely. -/
theorem hasGeneralizedInverse_and_surjective_iff :
    T.HasGeneralizedInverse ∧ Surjective T ↔ T.HasRightInverse := sorry

/-- 1.2 A bijective map with a generalized inverse is an isomorphism, and conversely. -/
theorem hasGeneralizedInverse_and_bijective_iff :
    T.HasGeneralizedInverse ∧ Bijective T ↔ T.IsInvertible := sorry

/-- 1.3 For a generalized inverse `S` and a complement `C` of the kernel, `pr_C ∘ S` undoes `T`
on `C`. -/
theorem projectionOntoL_apply_apply_of_comp_comp_eq {S : F →L[𝕜] E} (hS : T ∘L S ∘L T = T)
    {C : Submodule 𝕜 E} (hC : T.ker.IsTopCompl C) (c : C) :
    C.projectionOntoL T.ker hC.symm (S (T c)) = c := sorry

/-- 1.3 For a generalized inverse `S` and a complement `C` of the kernel, `T` undoes `pr_C ∘ S`
on the range. -/
theorem apply_projectionOntoL_apply_of_comp_comp_eq {S : F →L[𝕜] E} (hS : T ∘L S ∘L T = T)
    {C : Submodule 𝕜 E} (hC : T.ker.IsTopCompl C) {y : F} (hy : y ∈ T.range) :
    T (C.projectionOntoL T.ker hC.symm (S y)) = y := sorry

/-- 1.3 The core of a map with a generalized inverse: `T` restricted to a topological complement
`C` of its kernel is an isomorphism onto its range. The inverse is `y ↦ pr_C (S y)` for the
chosen generalized inverse `S`; it does not depend on the choice. -/
def coreEquiv (hT : T.HasGeneralizedInverse) {C : Submodule 𝕜 E} (hC : T.ker.IsTopCompl C) :
    C ≃L[𝕜] T.range :=
  ContinuousLinearEquiv.ofContinuousLinearMap
    ((T ∘L C.subtypeL).codRestrict T.range fun c ↦ ⟨c, rfl⟩)
    (C.projectionOntoL T.ker hC.symm ∘L Classical.choose hT ∘L T.range.subtypeL)
    (ContinuousLinearMap.ext fun y ↦ Subtype.ext
      (apply_projectionOntoL_apply_of_comp_comp_eq (Classical.choose_spec hT) hC y.2))
    (ContinuousLinearMap.ext fun c ↦
      projectionOntoL_apply_apply_of_comp_comp_eq (Classical.choose_spec hT) hC c)

/-- 1.3 The core isomorphism is `T` on the complement. -/
theorem coe_coreEquiv_apply (hT : T.HasGeneralizedInverse) {C : Submodule 𝕜 E}
    (hC : T.ker.IsTopCompl C) (c : C) : (coreEquiv hT hC c : F) = T c := rfl

/-- 1.3 The reflexive generalized inverse with range `C` and kernel `Q`. -/
def generalizedInverse (hT : T.HasGeneralizedInverse) {C : Submodule 𝕜 E} {Q : Submodule 𝕜 F}
    (hC : T.ker.IsTopCompl C) (hQ : Q.IsTopCompl T.range) : F →L[𝕜] E :=
  C.subtypeL ∘L ((coreEquiv hT hC).symm : T.range →L[𝕜] C) ∘L
    T.range.projectionOntoL Q hQ.symm

/-- 1.3 `generalizedInverse` is a reflexive generalized inverse, `S T` is the projection onto
`C` along the kernel and `T S` the projection onto the range along `Q`. -/
theorem generalizedInverse_spec (hT : T.HasGeneralizedInverse) {C : Submodule 𝕜 E}
    {Q : Submodule 𝕜 F} (hC : T.ker.IsTopCompl C) (hQ : Q.IsTopCompl T.range) :
    T ∘L generalizedInverse hT hC hQ ∘L T = T ∧
      generalizedInverse hT hC hQ ∘L T ∘L generalizedInverse hT hC hQ =
        generalizedInverse hT hC hQ ∧
      generalizedInverse hT hC hQ ∘L T = C.projectionL T.ker hC.symm ∧
      T ∘L generalizedInverse hT hC hQ = T.range.projectionL Q hQ.symm := sorry

/-- 1.3 The range of a reflexive generalized inverse is a topological complement of the kernel,
and its kernel a topological complement of the range. -/
theorem isTopCompl_of_reflexive {S : F →L[𝕜] E} (h₁ : T ∘L S ∘L T = T)
    (h₂ : S ∘L T ∘L S = S) : T.ker.IsTopCompl S.range ∧ S.ker.IsTopCompl T.range := sorry

/-- 1.3 Every reflexive generalized inverse is the `generalizedInverse` of its own range and
kernel. -/
theorem eq_generalizedInverse_of_reflexive {S : F →L[𝕜] E} (h₁ : T ∘L S ∘L T = T)
    (h₂ : S ∘L T ∘L S = S) :
    S = generalizedInverse ⟨S, h₁⟩ (isTopCompl_of_reflexive h₁ h₂).1
      (isTopCompl_of_reflexive h₁ h₂).2 := sorry

/-- 1.4 Mathlib's quasi-inverse of a Fredholm package is a generalized inverse. -/
theorem _root_.ContinuousLinearMap.FredholmPackage.comp_quasiInverse_comp
    (pkg : ContinuousLinearMap.FredholmPackage T) : T ∘L pkg.quasiInverse ∘L T = T := sorry

/-- 1.4 An operator with a Fredholm package has a generalized inverse, over any field. -/
theorem _root_.ContinuousLinearMap.FredholmPackage.hasGeneralizedInverse
    (pkg : ContinuousLinearMap.FredholmPackage T) : T.HasGeneralizedInverse :=
  ⟨pkg.quasiInverse, pkg.comp_quasiInverse_comp⟩

/-- 1.4 Fredholm operators have a generalized inverse. `CompleteSpace 𝕜` is the hypothesis of
Mathlib's `IsFredholm.closedComplemented_range`. -/
theorem _root_.ContinuousLinearMap.IsFredholm.hasGeneralizedInverse [CompleteSpace 𝕜]
    (hT : T.IsFredholm) : T.HasGeneralizedInverse := sorry

end Linear

section RCLikeLinear

variable {𝕜 : Type*} [RCLike 𝕜]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- 1.4 Operators of finite rank have a generalized inverse: Tau Ceti's
`ContinuousLinearMap.exists_comp_comp_eq_self`. -/
theorem hasGeneralizedInverse_of_finiteDimensional_range (T : E →L[𝕜] F)
    [FiniteDimensional 𝕜 T.range] : T.HasGeneralizedInverse :=
  T.exists_comp_comp_eq_self

/-- 1.4 Operators with finite-dimensional source have a generalized inverse. -/
theorem hasGeneralizedInverse_of_finiteDimensional_domain [FiniteDimensional 𝕜 E]
    (T : E →L[𝕜] F) : T.HasGeneralizedInverse :=
  hasGeneralizedInverse_of_finiteDimensional_range T

/-- 1.4 Operators with finite-dimensional target have a generalized inverse. -/
theorem hasGeneralizedInverse_of_finiteDimensional_codomain [FiniteDimensional 𝕜 F]
    (T : E →L[𝕜] F) : T.HasGeneralizedInverse :=
  hasGeneralizedInverse_of_finiteDimensional_range T

/-- 1.4 Between Hilbert spaces, having a generalized inverse is closedness of the range. -/
theorem hasGeneralizedInverse_iff_isClosed_range {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F] (T : E →L[𝕜] F) :
    T.HasGeneralizedInverse ↔ IsClosed (T.range : Set F) := sorry

end RCLikeLinear

/-! ## Layer 2: the normal form on Banach spaces -/

/-- 2.1 An abstract normal form (Diez–Rudolph, Definition 3.1). The linear part `linear` is
`f̂ ∘ pr_coimage`, the core `f̂ : coimage ≃ range` composed with the projection along the kernel;
the singular part takes values in the cokernel, vanishes on the coimage and has zero derivative
at `0`. The map itself is `x ↦ linear x + singular x`. -/
structure AbstractNormalForm (𝕜 : Type*) [NontriviallyNormedField 𝕜]
    (E F : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F] (n : ℕ∞ω) where
  /-- The linear part, the derivative of the normal form at `0`. -/
  linear : E →L[𝕜] F
  /-- A topological complement of the kernel of the linear part. -/
  coimage : Submodule 𝕜 E
  /-- A topological complement of the range of the linear part. -/
  cokernel : Submodule 𝕜 F
  isTopCompl_ker_coimage : linear.ker.IsTopCompl coimage
  isTopCompl_cokernel_range : cokernel.IsTopCompl linear.range
  /-- The open neighbourhood of `0` on which the singular part is controlled. -/
  source : Set E
  isOpen_source : IsOpen source
  zero_mem_source : (0 : E) ∈ source
  /-- The singular part. -/
  singular : E → F
  singular_mem_cokernel : ∀ x ∈ source, singular x ∈ cokernel
  singular_eq_zero_of_mem_coimage : ∀ x ∈ source, x ∈ coimage → singular x = 0
  contDiffOn_singular : ContDiffOn 𝕜 n singular source
  hasFDerivAt_singular : HasFDerivAt singular (0 : E →L[𝕜] F) 0

namespace AbstractNormalForm

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  {n : ℕ∞ω}

instance : CoeFun (AbstractNormalForm 𝕜 E F n) (fun _ ↦ E → F) :=
  ⟨fun A x ↦ A.linear x + A.singular x⟩

/-- 2.1 A normal form sends `0` to `0`. -/
theorem apply_zero (A : AbstractNormalForm 𝕜 E F n) : A 0 = 0 := sorry

/-- 2.1 The derivative of a normal form at `0` is its linear part. -/
theorem hasFDerivAt_zero (A : AbstractNormalForm 𝕜 E F n) : HasFDerivAt A A.linear 0 := sorry

/-- 2.1 A normal form is `C^n` on its source. -/
theorem contDiffOn (A : AbstractNormalForm 𝕜 E F n) : ContDiffOn 𝕜 n A A.source := sorry

/-- 2.1 The range component of `A x` is `linear x`. -/
theorem projectionL_range_apply (A : AbstractNormalForm 𝕜 E F n) {x : E} (hx : x ∈ A.source) :
    A.linear.range.projectionL A.cokernel A.isTopCompl_cokernel_range.symm (A x) =
      A.linear x := sorry

/-- 2.1 `A x` lies in the range of the linear part exactly when the singular part vanishes. -/
theorem apply_mem_range_iff (A : AbstractNormalForm 𝕜 E F n) {x : E} (hx : x ∈ A.source) :
    A x ∈ A.linear.range ↔ A.singular x = 0 := sorry

/-- 2.1 The zero set of a normal form is the zero set of the singular part on the kernel. -/
theorem apply_eq_zero_iff (A : AbstractNormalForm 𝕜 E F n) {x : E} (hx : x ∈ A.source) :
    A x = 0 ↔ x ∈ A.linear.ker ∧ A.singular x = 0 := sorry

/-- 2.1 With trivial cokernel the singular part vanishes. -/
theorem singular_eq_zero_of_cokernel_eq_bot (A : AbstractNormalForm 𝕜 E F n)
    (h : A.cokernel = ⊥) {x : E} (hx : x ∈ A.source) : A.singular x = 0 := by
  simpa [h] using A.singular_mem_cokernel x hx

/-- 2.1 With trivial kernel the singular part vanishes. -/
theorem singular_eq_zero_of_ker_eq_bot (A : AbstractNormalForm 𝕜 E F n)
    (h : A.linear.ker = ⊥) {x : E} (hx : x ∈ A.source) : A.singular x = 0 := sorry

/-- 2.1 Between Banach spaces the linear part of a normal form has a generalized inverse. -/
theorem hasGeneralizedInverse_linear [CompleteSpace E] [CompleteSpace F]
    (A : AbstractNormalForm 𝕜 E F n) : A.linear.HasGeneralizedInverse := sorry

/-- 2.1 `(u, q) ↦ linear u + q` is injective when the linear part is. -/
theorem ker_coprod_subtypeL (A : AbstractNormalForm 𝕜 E F n) (h : A.linear.ker = ⊥) :
    (A.linear.coprod A.cokernel.subtypeL).ker = ⊥ := sorry

/-- 2.1 `(u, q) ↦ linear u + q` is surjective, since the cokernel complements the range. -/
theorem range_coprod_subtypeL (A : AbstractNormalForm 𝕜 E F n) :
    (A.linear.coprod A.cokernel.subtypeL).range = ⊤ := sorry

/-- 2.1 For an injective linear part, the isomorphism `E × cokernel ≃ F`,
`(u, q) ↦ linear u + q`, a continuous linear bijection between Banach spaces. -/
def immersionEquiv [CompleteSpace E] [CompleteSpace F] (A : AbstractNormalForm 𝕜 E F n)
    (h : A.linear.ker = ⊥) : (E × A.cokernel) ≃L[𝕜] F :=
  haveI : CompleteSpace A.cokernel := A.isTopCompl_cokernel_range.isClosed.completeSpace_coe
  ContinuousLinearEquiv.ofBijective (A.linear.coprod A.cokernel.subtypeL)
    (A.ker_coprod_subtypeL h) A.range_coprod_subtypeL

/-- 2.1 `immersionEquiv` is `(u, q) ↦ linear u + q`. -/
theorem immersionEquiv_apply [CompleteSpace E] [CompleteSpace F]
    (A : AbstractNormalForm 𝕜 E F n) (h : A.linear.ker = ⊥) (u : E) (q : A.cokernel) :
    A.immersionEquiv h (u, q) = A.linear u + q := sorry

/-- 2.1 **Immersion form** (Diez–Rudolph, Proposition 3.3(2)): an abstract normal form with
injective linear part is, on its source, the inclusion `u ↦ (u, 0)` followed by
`immersionEquiv`. This is the chart equation of Mathlib's `ImmersionAtProp`. -/
theorem eqOn_immersionEquiv [CompleteSpace E] [CompleteSpace F]
    (A : AbstractNormalForm 𝕜 E F n) (h : A.linear.ker = ⊥) :
    EqOn A (A.immersionEquiv h ∘ fun u ↦ (u, 0)) A.source := sorry

/-- 2.1 `u ↦ (linear u, pr_ker u)` is injective. -/
theorem ker_prod_projectionOntoL (A : AbstractNormalForm 𝕜 E F n) :
    (A.linear.prod (A.linear.ker.projectionOntoL A.coimage A.isTopCompl_ker_coimage)).ker = ⊥ :=
  sorry

/-- 2.1 `u ↦ (linear u, pr_ker u)` is surjective when the cokernel is trivial. -/
theorem range_prod_projectionOntoL (A : AbstractNormalForm 𝕜 E F n) (h : A.cokernel = ⊥) :
    (A.linear.prod (A.linear.ker.projectionOntoL A.coimage A.isTopCompl_ker_coimage)).range =
      ⊤ := sorry

/-- 2.1 For a trivial cokernel, the isomorphism `E ≃ F × ker`, `u ↦ (linear u, pr_ker u)`, a
continuous linear bijection between Banach spaces. -/
def submersionEquiv [CompleteSpace E] [CompleteSpace F] (A : AbstractNormalForm 𝕜 E F n)
    (h : A.cokernel = ⊥) : E ≃L[𝕜] (F × A.linear.ker) :=
  ContinuousLinearEquiv.ofBijective
    (A.linear.prod (A.linear.ker.projectionOntoL A.coimage A.isTopCompl_ker_coimage))
    A.ker_prod_projectionOntoL (A.range_prod_projectionOntoL h)

/-- 2.1 `submersionEquiv` is `u ↦ (linear u, pr_ker u)`. -/
theorem submersionEquiv_apply [CompleteSpace E] [CompleteSpace F]
    (A : AbstractNormalForm 𝕜 E F n) (h : A.cokernel = ⊥) (u : E) :
    A.submersionEquiv h u =
      (A.linear u, A.linear.ker.projectionOntoL A.coimage A.isTopCompl_ker_coimage u) := sorry

/-- 2.1 **Submersion form** (Diez–Rudolph, Proposition 3.3(1)): an abstract normal form with
trivial cokernel is, on its source, `submersionEquiv` followed by the first projection. This is
the chart equation of Mathlib's `SubmersionAtProp`. -/
theorem eqOn_submersionEquiv [CompleteSpace E] [CompleteSpace F]
    (A : AbstractNormalForm 𝕜 E F n) (h : A.cokernel = ⊥) :
    EqOn A (Prod.fst ∘ A.submersionEquiv h) A.source := sorry

/-- 2.1 The Kuranishi map: the singular part on the kernel, as a map into the cokernel. Its zero
set near `0` is the zero set of the normal form. -/
def kuranishiMap (A : AbstractNormalForm 𝕜 E F n) (k : A.linear.ker) : A.cokernel :=
  A.cokernel.projectionOntoL A.linear.range A.isTopCompl_cokernel_range (A.singular k)

end AbstractNormalForm

section OneSided

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  {T : E →L[𝕜] F} {C : Submodule 𝕜 E} {Q : Submodule 𝕜 F}

/-- 2.2 The Lyapunov–Schmidt coordinate map at `a`:
`x ↦ pr_ker (x - a) + T̂⁻¹ (pr_range (f x - f a))`. -/
def lyapunovSchmidtMap (f : E → F) (a : E) (hT : T.HasGeneralizedInverse)
    (hC : T.ker.IsTopCompl C) (hQ : Q.IsTopCompl T.range) (x : E) : E :=
  T.ker.projectionL C hC (x - a) +
    ((coreEquiv hT hC).symm (T.range.projectionOntoL Q hQ.symm (f x - f a)) : E)

/-- 2.2 The Lyapunov–Schmidt map has derivative the identity at `a`. -/
theorem hasStrictFDerivAt_lyapunovSchmidtMap {f : E → F} {a : E} (hf : HasStrictFDerivAt f T a)
    (hT : T.HasGeneralizedInverse) (hC : T.ker.IsTopCompl C) (hQ : Q.IsTopCompl T.range) :
    HasStrictFDerivAt (lyapunovSchmidtMap f a hT hC hQ)
      ((ContinuousLinearEquiv.refl 𝕜 E : E ≃L[𝕜] E) : E →L[𝕜] E) a := sorry

/-- 2.2 The Lyapunov–Schmidt chart at `a`: the local homeomorphism with forward map the
Lyapunov–Schmidt map, given by the inverse function theorem. Its `symm` is the local inverse. -/
def lyapunovSchmidtChart {f : E → F} {a : E} (hf : HasStrictFDerivAt f T a)
    (hT : T.HasGeneralizedInverse) (hC : T.ker.IsTopCompl C) (hQ : Q.IsTopCompl T.range) :
    OpenPartialHomeomorph E E :=
  (hasStrictFDerivAt_lyapunovSchmidtMap hf hT hC hQ).toOpenPartialHomeomorph _

/-- 2.2 **One-sided normal form.** In the Lyapunov–Schmidt chart the range component of
`f - f a` is the linear map `T`; only the cokernel component is nonlinear. -/
theorem projectionL_range_apply_lyapunovSchmidtChart_symm {f : E → F} {a : E}
    (hf : HasStrictFDerivAt f T a) (hT : T.HasGeneralizedInverse) (hC : T.ker.IsTopCompl C)
    (hQ : Q.IsTopCompl T.range) {y : E} (hy : y ∈ (lyapunovSchmidtChart hf hT hC hQ).target) :
    T.range.projectionL Q hQ.symm (f ((lyapunovSchmidtChart hf hT hC hQ).symm y) - f a) =
      T y := sorry

/-- 2.2 The kernel component of the inverse chart is that of its argument, shifted by `a`. -/
theorem projectionL_ker_lyapunovSchmidtChart_symm {f : E → F} {a : E}
    (hf : HasStrictFDerivAt f T a) (hT : T.HasGeneralizedInverse) (hC : T.ker.IsTopCompl C)
    (hQ : Q.IsTopCompl T.range) {y : E} (hy : y ∈ (lyapunovSchmidtChart hf hT hC hQ).target) :
    T.ker.projectionL C hC ((lyapunovSchmidtChart hf hT hC hQ).symm y - a) =
      T.ker.projectionL C hC y := sorry

/-- 2.2 The inverse Lyapunov–Schmidt chart is `C^n` at every point of its target over which `f`
is `C^n`, over any field and for every `n`. -/
theorem contDiffAt_lyapunovSchmidtChart_symm {f : E → F} {a : E} {n : ℕ∞ω}
    (hf : HasStrictFDerivAt f T a) (hT : T.HasGeneralizedInverse) (hC : T.ker.IsTopCompl C)
    (hQ : Q.IsTopCompl T.range) {y : E} (hy : y ∈ (lyapunovSchmidtChart hf hT hC hQ).target)
    (hcont : ContDiffAt 𝕜 n f ((lyapunovSchmidtChart hf hT hC hQ).symm y)) :
    ContDiffAt 𝕜 n (lyapunovSchmidtChart hf hT hC hQ).symm y := sorry

/-- 2.2 The inverse Lyapunov–Schmidt chart is `C^n` on its target when `f` is `C^n` on the
source. -/
theorem contDiffOn_lyapunovSchmidtChart_symm {f : E → F} {a : E} {n : ℕ∞ω}
    (hf : HasStrictFDerivAt f T a) (hT : T.HasGeneralizedInverse) (hC : T.ker.IsTopCompl C)
    (hQ : Q.IsTopCompl T.range)
    (hcont : ContDiffOn 𝕜 n f (lyapunovSchmidtChart hf hT hC hQ).source) :
    ContDiffOn 𝕜 n (lyapunovSchmidtChart hf hT hC hQ).symm
      (lyapunovSchmidtChart hf hT hC hQ).target := sorry

/-- 2.4 Tau Ceti's Fredholm normal-form coordinates are the Lyapunov–Schmidt map for the
package's complements, followed by the affine isomorphism `y ↦ (pr_range (f a + T y), pr_ker y)`
onto `decCodom.X₁ × decDom.X₀`. -/
theorem _root_.ContinuousLinearMap.FredholmPackage.normalFormMap_eq
    (pkg : ContinuousLinearMap.FredholmPackage T) (hC : T.ker.IsTopCompl pkg.decDom.X₁)
    (hQ : pkg.decCodom.X₀.IsTopCompl T.range) (f : E → F) (a x : E) :
    pkg.normalFormMap f a x =
      (pkg.decCodom.proj (f a + T (lyapunovSchmidtMap f a pkg.hasGeneralizedInverse hC hQ x)),
        pkg.decDom.X₀.projectionOntoL pkg.decDom.X₁ pkg.decDom.isTopCompl.symm
          (lyapunovSchmidtMap f a pkg.hasGeneralizedInverse hC hQ x)) := sorry

end OneSided

section Banach

variable {𝕜 : Type*} [RCLike 𝕜]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F] [CompleteSpace F] {n : ℕ∞ω}

/-- 2.3 **Normal form theorem on Banach spaces.** A `C^n` map whose derivative at `a` has a
generalized inverse is, in `C^n` coordinates centred at `a` and `f a` with identity derivatives,
an abstract normal form whose linear part is `fderiv 𝕜 f a` and whose coimage and cokernel are any
prescribed topological complements. -/
theorem exists_normalForm {f : E → F} {U : Set E} {a : E} (hf : ContDiffOn 𝕜 n f U)
    (hU : IsOpen U) (ha : a ∈ U) (hn : 1 ≤ n) (hT : (fderiv 𝕜 f a).HasGeneralizedInverse)
    {C : Submodule 𝕜 E} {Q : Submodule 𝕜 F} (hC : (fderiv 𝕜 f a).ker.IsTopCompl C)
    (hQ : Q.IsTopCompl (fderiv 𝕜 f a).range) :
    ∃ (κ : PartialDiffeomorph 𝓘(𝕜, E) 𝓘(𝕜, E) E E n)
      (ρ : PartialDiffeomorph 𝓘(𝕜, F) 𝓘(𝕜, F) F F n) (A : AbstractNormalForm 𝕜 E F n),
      a ∈ κ.source ∧ κ.source ⊆ U ∧ κ a = 0 ∧ HasFDerivAt κ (ContinuousLinearMap.id 𝕜 E) a ∧
      f a ∈ ρ.source ∧ ρ (f a) = 0 ∧ HasFDerivAt ρ (ContinuousLinearMap.id 𝕜 F) (f a) ∧
      A.linear = fderiv 𝕜 f a ∧ A.coimage = C ∧ A.cokernel = Q ∧
      MapsTo f κ.source ρ.source ∧ κ.target ⊆ A.source ∧ EqOn (ρ ∘ f ∘ κ.symm) A κ.target :=
  sorry

/-- 4.2 **The submersion theorem** on Banach spaces, the companion of Tau Ceti's
`ContDiffOn.isImmersionAt_of_hasLeftInverse`. -/
theorem _root_.ContDiffOn.isSubmersionAt_of_hasRightInverse {f : E → F} {s : Set E} {x : E}
    (hf : ContDiffOn 𝕜 n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n)
    (hdf : (fderiv 𝕜 f x).HasRightInverse) : IsSubmersionAt 𝓘(𝕜, E) 𝓘(𝕜, F) n f x := sorry

/-- 4.2 On Banach spaces, a `C^n` map is a submersion at `x` exactly when its derivative is a
split surjection. -/
theorem _root_.ContDiffOn.isSubmersionAt_iff_hasRightInverse {f : E → F} {s : Set E} {x : E}
    (hf : ContDiffOn 𝕜 n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) :
    IsSubmersionAt 𝓘(𝕜, E) 𝓘(𝕜, F) n f x ↔ (fderiv 𝕜 f x).HasRightInverse := sorry

/-- 4.2 With finite-dimensional target, a `C^n` map is a submersion at `x` exactly when its
derivative is surjective. -/
theorem _root_.ContDiffOn.isSubmersionAt_iff_surjective_fderiv [FiniteDimensional 𝕜 F]
    {f : E → F} {s : Set E} {x : E} (hf : ContDiffOn 𝕜 n f s) (hs : IsOpen s) (hx : x ∈ s)
    (hn : 1 ≤ n) : IsSubmersionAt 𝓘(𝕜, E) 𝓘(𝕜, F) n f x ↔ Surjective (fderiv 𝕜 f x) := sorry

end Banach

/-! ## Layer 3: the normal form on Banach manifolds -/

section Manifold

variable {𝕜 : Type*} [RCLike 𝕜]
  {E E' : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E'] [CompleteSpace E']
  {H G : Type*} [TopologicalSpace H] [TopologicalSpace G]
  {I : ModelWithCorners 𝕜 E H} {J : ModelWithCorners 𝕜 E' G}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M] [TopologicalSpace N] [ChartedSpace G N]
  {n : ℕ∞ω}

variable (I J n) in
/-- 3.1 Normal-form charts of `f` at `x` (Diez–Rudolph, Definition 3.2): `C^n` charts centred at
`x` and `f x`, with values in the model spaces, in which `f` is an abstract normal form. -/
structure NormalFormAt (f : M → N) (x : M) where
  /-- The chart of the source, centred at `x`. -/
  domChart : PartialDiffeomorph I 𝓘(𝕜, E) M E n
  /-- The chart of the target, centred at `f x`. -/
  codChart : PartialDiffeomorph J 𝓘(𝕜, E') N E' n
  mem_domChart_source : x ∈ domChart.source
  mapsTo : MapsTo f domChart.source codChart.source
  domChart_apply : domChart x = 0
  codChart_apply : codChart (f x) = 0
  /-- The normal form read in these charts. -/
  normalForm : AbstractNormalForm 𝕜 E E' n
  target_subset_source : domChart.target ⊆ normalForm.source
  eqOn : EqOn (codChart ∘ f ∘ domChart.symm) normalForm domChart.target

variable (I J n) in
/-- 3.1 `f` can be brought into normal form at `x`. -/
def HasNormalFormAt (f : M → N) (x : M) : Prop := Nonempty (NormalFormAt I J n f x)

variable [I.Boundaryless] [J.Boundaryless] [IsManifold I n M] [IsManifold J n N]
  {f : M → N} {s : Set M} {x : M}

/-- 3.1 On a boundaryless model, a `C^n` partial diffeomorphism from `M` to the model vector
space is the extension of a chart of the maximal atlas, namely `I.symm ∘ e`. -/
theorem _root_.PartialDiffeomorph.exists_maximalAtlas_extend_eq
    (e : PartialDiffeomorph I 𝓘(𝕜, E) M E n) :
    ∃ φ ∈ IsManifold.maximalAtlas I n M, φ.extend I = e.toPartialEquiv := sorry

/-- 3.1 Conversely, a chart of the maximal atlas, translated so that `x` goes to `0`, is a `C^n`
partial diffeomorphism from its source to the model vector space. -/
def _root_.OpenPartialHomeomorph.centredPartialDiffeomorph (e : OpenPartialHomeomorph M H)
    (he : e ∈ IsManifold.maximalAtlas I n M) (x : M) : PartialDiffeomorph I 𝓘(𝕜, E) M E n where
  toPartialEquiv :=
    (e.extend I).trans (Homeomorph.addRight (-(e.extend I x))).toEquiv.toPartialEquiv
  open_source := by
    simpa [PartialEquiv.trans_source] using e.open_source
  open_target := by
    simpa [PartialEquiv.trans_target] using
      e.isOpen_extend_target.preimage (Homeomorph.addRight (-(e.extend I x))).symm.continuous
  contMDiffOn_toFun :=
    ((contDiff_id.add contDiff_const).contMDiff.comp_contMDiffOn (e.contMDiffOn_extend he)).mono
      (by simp [PartialEquiv.trans_source])
  contMDiffOn_invFun := by
    refine (contMDiffOn_extend_symm he).comp
      (contDiff_id.add contDiff_const).contMDiff.contMDiffOn ?_
    intro z hz
    have hz' : (Homeomorph.addRight (-(e.extend I x))).symm z ∈ (e.extend I).target := hz.2
    rwa [e.extend_target'] at hz'

/-- 3.1 The centred chart has the source of the chart. -/
theorem _root_.OpenPartialHomeomorph.centredPartialDiffeomorph_source
    (e : OpenPartialHomeomorph M H) (he : e ∈ IsManifold.maximalAtlas I n M) (x : M) :
    (e.centredPartialDiffeomorph he x).source = e.source := sorry

/-- 3.1 The centred chart is `y ↦ e.extend I y - e.extend I x`. -/
theorem _root_.OpenPartialHomeomorph.centredPartialDiffeomorph_apply
    (e : OpenPartialHomeomorph M H) (he : e ∈ IsManifold.maximalAtlas I n M) (x y : M) :
    e.centredPartialDiffeomorph he x y = e.extend I y - e.extend I x := sorry

/-- 3.1 Normal-form charts come from charts of the maximal atlases in which `f` is written as
the normal form. This is the input of Mathlib's chart-based constructors such as
`IsImmersionAtOfComplement.mk_of_charts`. -/
theorem NormalFormAt.exists_maximalAtlas_eqOn (h : NormalFormAt I J n f x) :
    ∃ φ ∈ IsManifold.maximalAtlas I n M, ∃ ψ ∈ IsManifold.maximalAtlas J n N,
      φ.extend I = h.domChart.toPartialEquiv ∧ ψ.extend J = h.codChart.toPartialEquiv ∧
      x ∈ φ.source ∧ MapsTo f φ.source ψ.source ∧
      EqOn ((ψ.extend J) ∘ f ∘ (φ.extend I).symm) h.normalForm (φ.extend I).target := sorry

/-- 3.1 At every point of the source chart, the chart derivatives conjugate the derivative of
`f` to the derivative of the normal form. -/
theorem NormalFormAt.mfderiv_eq (h : NormalFormAt I J n f x) (hn : 1 ≤ n) {y : M}
    (hy : y ∈ h.domChart.source) :
    mfderiv J 𝓘(𝕜, E') h.codChart (f y) ∘L mfderiv I J f y =
      fderiv 𝕜 h.normalForm (h.domChart y) ∘L mfderiv I 𝓘(𝕜, E) h.domChart y := sorry

/-- 3.1 The derivative of a map with normal-form charts has a generalized inverse: it is
conjugate to the linear part by the derivatives of the charts. -/
theorem NormalFormAt.hasGeneralizedInverse_mfderiv (h : NormalFormAt I J n f x) (hn : 1 ≤ n) :
    (mfderiv I J f x).HasGeneralizedInverse := sorry

/-- 3.1 Shrinking the source chart of normal-form charts to an open neighbourhood of `x`. -/
def NormalFormAt.restr (h : NormalFormAt I J n f x) (U : Set M) (hU : IsOpen U) (hxU : x ∈ U) :
    NormalFormAt I J n f x where
  domChart := h.domChart.restrOpen U hU
  codChart := h.codChart
  mem_domChart_source := ⟨h.mem_domChart_source, hxU⟩
  mapsTo := fun _ hy ↦ h.mapsTo hy.1
  domChart_apply := h.domChart_apply
  codChart_apply := h.codChart_apply
  normalForm := h.normalForm
  target_subset_source := fun _ hy ↦ h.target_subset_source hy.1
  eqOn := fun _ hy ↦ h.eqOn hy.1

/-- 3.1 Normal-form charts of `f` give normal-form charts of a map that agrees with `f` near `x`,
after shrinking the source chart to the interior of the set where the two maps agree. -/
def NormalFormAt.congr {g : M → N} (h : NormalFormAt I J n f x) (hfg : f =ᶠ[𝓝 x] g) :
    NormalFormAt I J n g x where
  domChart := h.domChart.restrOpen (interior {y | f y = g y}) isOpen_interior
  codChart := h.codChart
  mem_domChart_source := ⟨h.mem_domChart_source, mem_interior_iff_mem_nhds.2 hfg⟩
  mapsTo := fun y hy ↦ (interior_subset hy.2 : f y = g y) ▸ h.mapsTo hy.1
  domChart_apply := h.domChart_apply
  codChart_apply := hfg.eq_of_nhds ▸ h.codChart_apply
  normalForm := h.normalForm
  target_subset_source := fun _ hy ↦ h.target_subset_source hy.1
  eqOn := fun y hy ↦ by
    have hfg' : f (h.domChart.symm y) = g (h.domChart.symm y) := interior_subset hy.2
    exact (congrArg h.codChart hfg').symm.trans (h.eqOn hy.1)

omit [CompleteSpace E] [CompleteSpace E'] [I.Boundaryless] [J.Boundaryless] [IsManifold I n M]
  [IsManifold J n N] in
/-- 3.1 Maps that agree near `x` have normal-form charts at `x` together. -/
theorem hasNormalFormAt_congr {g : M → N} (hfg : f =ᶠ[𝓝 x] g) :
    HasNormalFormAt I J n f x ↔ HasNormalFormAt I J n g x :=
  ⟨fun ⟨h⟩ ↦ ⟨h.congr hfg⟩, fun ⟨h⟩ ↦ ⟨h.congr hfg.symm⟩⟩

/-- 3.2 **The normal form theorem** (Diez–Rudolph, Theorem 3.5): a `C^n` map between Banach
manifolds can be brought into normal form at `x` exactly when its derivative at `x` has a
generalized inverse. -/
theorem _root_.ContMDiffOn.hasNormalFormAt_iff (hf : ContMDiffOn I J n f s) (hs : IsOpen s)
    (hx : x ∈ s) (hn : 1 ≤ n) :
    HasNormalFormAt I J n f x ↔ (mfderiv I J f x).HasGeneralizedInverse := sorry

/-- 3.2 The refined form: the linear part is the derivative of `f` itself, and its coimage and
cokernel are any prescribed topological complements of the kernel and range of the derivative. -/
theorem _root_.ContMDiffOn.exists_normalFormAt (hf : ContMDiffOn I J n f s) (hs : IsOpen s)
    (hx : x ∈ s) (hn : 1 ≤ n) (hT : (mfderiv I J f x).HasGeneralizedInverse)
    {C : Submodule 𝕜 E} {Q : Submodule 𝕜 E'} (hC : (mfderiv I J f x).ker.IsTopCompl C)
    (hQ : Q.IsTopCompl (mfderiv I J f x).range) :
    ∃ h : NormalFormAt I J n f x,
      HasMFDerivAt I 𝓘(𝕜, E) h.domChart x (ContinuousLinearMap.id 𝕜 E) ∧
      HasMFDerivAt J 𝓘(𝕜, E') h.codChart (f x) (ContinuousLinearMap.id 𝕜 E') ∧
      h.normalForm.linear = mfderiv I J f x ∧ h.normalForm.coimage = C ∧
      h.normalForm.cokernel = Q := sorry

/-- 3.3 Every `C^n` map with finite-dimensional source or target model has a normal form at
every point of its domain. -/
theorem _root_.ContMDiffOn.hasNormalFormAt_of_finiteDimensional
    (hf : ContMDiffOn I J n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n)
    (hfin : FiniteDimensional 𝕜 E ∨ FiniteDimensional 𝕜 E') : HasNormalFormAt I J n f x :=
  sorry

/-! ## Layer 4: submersions, immersions and constant rank -/

/-- 4.1 The complement of an immersion is a topological complement of the range of the
derivative, up to isomorphism. -/
theorem _root_.ContMDiffOn.isImmersionAtOfComplement_iff (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) {F : Type*} [NormedAddCommGroup F]
    [NormedSpace 𝕜 F] :
    IsImmersionAtOfComplement F I J n f x ↔
      (mfderiv I J f x).HasLeftInverse ∧
        ∃ Q : Submodule 𝕜 E', Q.IsTopCompl (mfderiv I J f x).range ∧ Nonempty (F ≃L[𝕜] Q) :=
  sorry

/-- 4.1 The global complement form of the immersion theorem. -/
theorem _root_.ContMDiff.isImmersionOfComplement_iff (hf : ContMDiff I J n f) (hn : 1 ≤ n)
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] :
    IsImmersionOfComplement F I J n f ↔
      ∀ x, (mfderiv I J f x).HasLeftInverse ∧
        ∃ Q : Submodule 𝕜 E', Q.IsTopCompl (mfderiv I J f x).range ∧ Nonempty (F ≃L[𝕜] Q) :=
  sorry

/-- 4.2 **The submersion theorem** for Banach manifolds. -/
theorem _root_.ContMDiffOn.isSubmersionAt_of_hasRightInverse_mfderiv (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) (hdf : (mfderiv I J f x).HasRightInverse) :
    IsSubmersionAt I J n f x := sorry

/-- 4.2 With Tau Ceti's `Manifold.IsSubmersionAt.hasRightInverse_mfderiv`, the converse. -/
theorem _root_.ContMDiffOn.isSubmersionAt_iff_hasRightInverse_mfderiv
    (hf : ContMDiffOn I J n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) :
    IsSubmersionAt I J n f x ↔ (mfderiv I J f x).HasRightInverse := sorry

/-- 4.2 The complement of a submersion is the kernel of the derivative, up to isomorphism. -/
theorem _root_.ContMDiffOn.isSubmersionAtOfComplement_iff (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) {F : Type*} [NormedAddCommGroup F]
    [NormedSpace 𝕜 F] :
    IsSubmersionAtOfComplement F I J n f x ↔
      (mfderiv I J f x).HasRightInverse ∧ Nonempty (F ≃L[𝕜] (mfderiv I J f x).ker) := sorry

/-- 4.2 The global complement form: `f` is a submersion with complement `F` exactly when every
derivative is a split surjection with kernel isomorphic to `F`. -/
theorem _root_.ContMDiff.isSubmersionOfComplement_iff (hf : ContMDiff I J n f) (hn : 1 ≤ n)
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] :
    IsSubmersionOfComplement F I J n f ↔
      ∀ x, (mfderiv I J f x).HasRightInverse ∧ Nonempty (F ≃L[𝕜] (mfderiv I J f x).ker) :=
  sorry

/-- 4.2 With a finite-dimensional target model, a submersion is a map with surjective
derivative. -/
theorem _root_.ContMDiffOn.isSubmersionAt_iff_surjective_mfderiv [FiniteDimensional 𝕜 E']
    (hf : ContMDiffOn I J n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) :
    IsSubmersionAt I J n f x ↔ Surjective (mfderiv I J f x) := sorry

variable (I J M N) in
/-- 4.3 The local property of reading as a linear map with a generalized inverse in a pair of
charts. Diez–Rudolph's subimmersions read as linear maps; the generalized inverse is added here,
since without it the linear map need not have a normal form. -/
def SubimmersionAtProp :
    (M → N) → OpenPartialHomeomorph M H → OpenPartialHomeomorph N G → Prop :=
  fun f φ ψ ↦ ∃ L : E →L[𝕜] E', L.HasGeneralizedInverse ∧
    EqOn (ψ.extend J ∘ f ∘ (φ.extend I).symm) L (φ.extend I).target

variable (I J M N) in
/-- 4.3 Reading as a linear map with a generalized inverse is a local property, which gives the
restriction API of `LiftSourceTargetPropertyAt`. -/
theorem isLocalSourceTargetProperty_subimmersionAtProp :
    IsLocalSourceTargetProperty (SubimmersionAtProp I J M N) := sorry

variable (I J n) in
/-- 4.3 `f` is a subimmersion at `x`: in suitable charts of the maximal atlases around `x` and
`f x` it is a continuous linear map with a generalized inverse. -/
def IsSubimmersionAt (f : M → N) (x : M) : Prop :=
  LiftSourceTargetPropertyAt I J n f x (SubimmersionAtProp I J M N)

/-- 4.3 Subimmersions are the maps with a normal form whose singular part vanishes
(Diez–Rudolph, after Definition 3.2). -/
theorem isSubimmersionAt_iff_exists_normalFormAt :
    IsSubimmersionAt I J n f x ↔
      ∃ h : NormalFormAt I J n f x, ∀ y ∈ h.domChart.target, h.normalForm.singular y = 0 :=
  sorry

/-- 4.3 Immersions are subimmersions. -/
theorem _root_.Manifold.IsImmersionAt.isSubimmersionAt (h : IsImmersionAt I J n f x) :
    IsSubimmersionAt I J n f x := sorry

/-- 4.3 Submersions are subimmersions. -/
theorem _root_.Manifold.IsSubmersionAt.isSubimmersionAt (h : IsSubmersionAt I J n f x) :
    IsSubimmersionAt I J n f x := sorry

/-- 4.3 Constant maps are subimmersions. -/
theorem isSubimmersionAt_const (y₀ : N) : IsSubimmersionAt I J n (fun _ : M ↦ y₀) x := sorry

/-- 4.3 A subimmersion at `x` is a subimmersion at every point near `x`. -/
theorem IsSubimmersionAt.eventually (h : IsSubimmersionAt I J n f x) :
    ∀ᶠ y in 𝓝 x, IsSubimmersionAt I J n f y := sorry

/-- 4.3 The derivative of a subimmersion has a generalized inverse. -/
theorem IsSubimmersionAt.hasGeneralizedInverse_mfderiv (h : IsSubimmersionAt I J n f x)
    (hn : 1 ≤ n) : (mfderiv I J f x).HasGeneralizedInverse := sorry

/-- 4.3 The rank of the derivative of a subimmersion is locally constant. -/
theorem IsSubimmersionAt.eventually_rank_eq (h : IsSubimmersionAt I J n f x) (hn : 1 ≤ n) :
    ∀ᶠ y in 𝓝 x, Module.rank 𝕜 (mfderiv I J f y).range = Module.rank 𝕜 (mfderiv I J f x).range :=
  sorry

/-- 4.3 **The constant rank theorem** for Banach manifolds: a `C^n` map whose derivative has the
same finite rank at all points near `x` is a subimmersion at `x`. -/
theorem _root_.ContMDiffOn.isSubimmersionAt_of_eventually_rank_eq (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) {r : ℕ}
    (hr : ∀ᶠ y in 𝓝 x, Module.rank 𝕜 (mfderiv I J f y).range = r) :
    IsSubimmersionAt I J n f x := sorry

/-- 4.3 At a point of finite rank, a `C^n` map is a subimmersion exactly when its rank is
locally constant. -/
theorem _root_.ContMDiffOn.isSubimmersionAt_iff_eventually_rank_eq (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) [FiniteDimensional 𝕜 (mfderiv I J f x).range] :
    IsSubimmersionAt I J n f x ↔
      ∀ᶠ y in 𝓝 x, Module.rank 𝕜 (mfderiv I J f y).range =
        Module.rank 𝕜 (mfderiv I J f x).range := sorry

/-! ## Layer 5: level sets, Kuranishi models and transversality -/

/-- 5.1 In normal-form charts the level set of `f` through `x` is the zero set of the Kuranishi
map. -/
theorem NormalFormAt.isSliceChart_preimage (h : NormalFormAt I J n f x) :
    TauCeti.IsSliceChart h.domChart.toOpenPartialHomeomorph
      {y | y ∈ h.normalForm.linear.ker ∧ h.normalForm.singular y = 0} (f ⁻¹' {f x}) := sorry

/-- 5.1 **Local regular value theorem**: at a point where the derivative is a split surjection,
a `C^n` chart centred at `x` flattens the level set onto the kernel of the derivative. -/
theorem _root_.ContMDiffOn.exists_isSliceChart_preimage (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) (hdf : (mfderiv I J f x).HasRightInverse) :
    ∃ κ : PartialDiffeomorph I 𝓘(𝕜, E) M E n, x ∈ κ.source ∧ κ x = 0 ∧
      TauCeti.IsSliceChart κ.toOpenPartialHomeomorph {v : E | mfderiv I J f x v = 0}
        (f ⁻¹' {f x}) := sorry

/-- 5.1 **Finite-dimensional reduction**: at a point where the derivative is Fredholm, the
Kuranishi map is a map between finite-dimensional spaces whose dimensions differ by the index. -/
theorem _root_.ContMDiffOn.exists_normalFormAt_of_isFredholm (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) (hdf : (mfderiv I J f x).IsFredholm) :
    ∃ h : NormalFormAt I J n f x, FiniteDimensional 𝕜 h.normalForm.linear.ker ∧
      FiniteDimensional 𝕜 h.normalForm.cokernel ∧
      (Module.finrank 𝕜 h.normalForm.linear.ker : ℤ) - Module.finrank 𝕜 h.normalForm.cokernel =
        (mfderiv I J f x).toLinearMap.index := sorry

end Manifold

section Transversality

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {X Y : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X] [CompleteSpace X]
  [NormedAddCommGroup Y] [NormedSpace 𝕜 Y] [CompleteSpace Y]

omit [CompleteSpace X] [CompleteSpace Y] in
/-- 5.2 The kernel of the transverse component of `T` relative to `Z` is the preimage of `Z`. -/
theorem _root_.ContinuousLinearMap.ker_projectionOntoL_comp (T : X →L[𝕜] Y)
    {W Z : Submodule 𝕜 Y} (h : W.IsTopCompl Z) :
    (W.projectionOntoL Z h ∘L T).ker = Z.comap (T : X →ₗ[𝕜] Y) := by
  ext x; simp

/-- 5.2 Linear transversality: the transverse component of `T` relative to `Z` is a split
surjection exactly when `T.range + Z` is everything and `T⁻¹ Z` is complemented. -/
theorem _root_.ContinuousLinearMap.hasRightInverse_projectionOntoL_comp_iff (T : X →L[𝕜] Y)
    {W Z : Submodule 𝕜 Y} (h : W.IsTopCompl Z) :
    (W.projectionOntoL Z h ∘L T).HasRightInverse ↔
      T.range ⊔ Z = ⊤ ∧ (Z.comap (T : X →ₗ[𝕜] Y)).ClosedComplemented := sorry

end Transversality

section Manifold

variable {𝕜 : Type*} [RCLike 𝕜]
  {E E' : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E'] [CompleteSpace E']
  {H G : Type*} [TopologicalSpace H] [TopologicalSpace G]
  {I : ModelWithCorners 𝕜 E H} {J : ModelWithCorners 𝕜 E' G}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M] [TopologicalSpace N] [ChartedSpace G N]
  {n : ℕ∞ω} [I.Boundaryless] [J.Boundaryless] [IsManifold I n M] [IsManifold J n N]
  {f : M → N} {s : Set M} {x : M}

/-- 5.2 **Relative normal form** (Diez–Rudolph, Theorem 3.15). Let `ψ` be a `C^n` chart of `N`
centred at `f x` flattening `P` onto the closed subspace `Z`, with topological complement `W`. If
the `W`-component of the derivative of `ψ ∘ f` at `x` has a generalized inverse, there are
`C^n` charts `κ` at `x` and `ρ` at `f x`, with `ρ` still flattening `P` onto `Z`, in which `f`
is an abstract normal form valued in `W` plus a `C^n` map valued in `Z`. -/
theorem _root_.ContMDiffOn.exists_relativeNormalForm (hf : ContMDiffOn I J n f s)
    (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) {P : Set N}
    (ψ : PartialDiffeomorph J 𝓘(𝕜, E') N E' n) (hψ : f x ∈ ψ.source) (hψ0 : ψ (f x) = 0)
    {W Z : Submodule 𝕜 E'} (hWZ : W.IsTopCompl Z)
    (hP : TauCeti.IsSliceChart ψ.toOpenPartialHomeomorph (Z : Set E') P)
    (hT : (W.projectionOntoL Z hWZ ∘L mfderiv I 𝓘(𝕜, E') (ψ ∘ f) x).HasGeneralizedInverse) :
    ∃ (κ : PartialDiffeomorph I 𝓘(𝕜, E) M E n) (ρ : PartialDiffeomorph J 𝓘(𝕜, E') N E' n)
      (A : AbstractNormalForm 𝕜 E W n) (g : E → E'),
      x ∈ κ.source ∧ κ x = 0 ∧ HasMFDerivAt I 𝓘(𝕜, E) κ x (ContinuousLinearMap.id 𝕜 E) ∧
      ρ (f x) = 0 ∧ MapsTo f κ.source ρ.source ∧
      A.linear = W.projectionOntoL Z hWZ ∘L mfderiv I 𝓘(𝕜, E') (ψ ∘ f) x ∧
      κ.target ⊆ A.source ∧ TauCeti.IsSliceChart ρ.toOpenPartialHomeomorph (Z : Set E') P ∧
      ContDiffOn 𝕜 n g κ.target ∧ (∀ y ∈ κ.target, g y ∈ Z) ∧
      EqOn (ρ ∘ f ∘ κ.symm) (fun y ↦ (A y : E') + g y) κ.target := sorry

/-- 5.2 **Transverse preimages**: if the `W`-component of the derivative of `ψ ∘ f` at `x` is a
split surjection, a `C^n` chart centred at `x` flattens `f ⁻¹' P` onto its kernel. -/
theorem _root_.ContMDiffOn.exists_isSliceChart_preimage_of_transverse
    (hf : ContMDiffOn I J n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n) {P : Set N}
    (ψ : PartialDiffeomorph J 𝓘(𝕜, E') N E' n) (hψ : f x ∈ ψ.source) (hψ0 : ψ (f x) = 0)
    {W Z : Submodule 𝕜 E'} (hWZ : W.IsTopCompl Z)
    (hP : TauCeti.IsSliceChart ψ.toOpenPartialHomeomorph (Z : Set E') P)
    (hT : (W.projectionOntoL Z hWZ ∘L mfderiv I 𝓘(𝕜, E') (ψ ∘ f) x).HasRightInverse) :
    ∃ κ : PartialDiffeomorph I 𝓘(𝕜, E) M E n, x ∈ κ.source ∧ κ x = 0 ∧
      TauCeti.IsSliceChart κ.toOpenPartialHomeomorph
        {v : E | W.projectionOntoL Z hWZ (mfderiv I 𝓘(𝕜, E') (ψ ∘ f) x v) = 0} (f ⁻¹' P) :=
  sorry

end Manifold

end TauCetiRoadmap.NormalFormOfSmoothMaps
