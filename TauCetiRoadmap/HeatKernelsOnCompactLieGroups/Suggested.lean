module

public import Mathlib
public import TauCeti.Algebra.Lie.Coadjoint.Height
public import TauCeti.Algebra.Lie.UniversalEnveloping.Casimir
public import TauCeti.Analysis.InnerProductSpace.LinearPMap.Diagonal
public import TauCeti.Analysis.InnerProductSpace.LinearPMap.KatoRellich
public import TauCeti.Analysis.InnerProductSpace.LinearPMap.Spectral.Diagonal
public import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace
public import TauCeti.Geometry.Lie.Adjoint.Basic
public import TauCeti.Geometry.Lie.EnvelopingAlgebra.Basic
public import TauCeti.Geometry.Lie.Exponential.Basic
public import TauCeti.Geometry.Lie.RightInvariantVectorField
public import TauCeti.Geometry.Lie.Subgroup.Torus
public import TauCeti.Geometry.Lie.Subgroup.Weyl.Group
public import TauCeti.Geometry.Lie.Subgroup.Weyl.RootPairing
public import TauCeti.Geometry.Lie.Tangent.LieEquiv
public import TauCeti.Geometry.Manifold.Algebra.Pi
public import TauCeti.Geometry.Manifold.Riemannian.Laplacian
public import TauCeti.Geometry.Manifold.Riemannian.LieGroup.HomogeneousSpace
public import TauCeti.Geometry.Manifold.Riemannian.LieGroup.LeftInvariant
public import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
public import TauCeti.RepresentationTheory.Compact.Convolution
public import TauCeti.RepresentationTheory.Compact.PeterWeyl
public import TauCeti.RepresentationTheory.Continuous.Character
public import TauCeti.Topology.Algebra.Module.LinearPMap.Resolvent.Compact

/-!
# The Laplacian and the heat kernel on compact Lie groups: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for the main targets of the layers, so that contributors
and reviewers converge on names and signatures; discharging all of them finishes neither a layer
nor the roadmap.

Conventions are those of the README: `G` is a compact Lie group, not assumed connected unless
`[ConnectedSpace G]` appears; the inner product `B` on the Lie algebra is a parameter, invariant
under `Ad g` for every `g : G`; the Laplacian is the nonpositive operator `∑ i, X i ^ 2`; the heat
semigroup is `e^{tΔ}` without a factor `1/2`; the kernel is a density for the Haar probability
measure `TauCeti.haarProb G`.

The Lie algebra is Mathlib's `GroupLieAlgebra I G`, the tangent space at the identity. Layer 6 uses
Tau Ceti's maximal-torus theory, which is written for `LeftInvariantDerivation I G`; the form is
transported there by `AdInvariantInner.bilinForm`.

The statements of the README about function spaces that have no carrier here, namely the Sobolev
norms of §2.5 and the algebra of invariant functions of a subgroup of `G × G` in §2.6, are given in
words there and not in this file.

The definitions have real bodies; every theorem is stated with `sorry`.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.HeatKernelsOnCompactLieGroups

open Bundle MeasureTheory Filter Topology Set TauCeti
open Module (Dual)
open scoped Manifold ContDiff InnerProductSpace ComplexConjugate ComplexOrder Real

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

/-! ## Layer 1: the operator -/

section Operator

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable (I G) in
/-- An inner product on the Lie algebra of `G` that is invariant under `Ad g` for **every** `g : G`,
not only for `g` in the identity component. -/
structure AdInvariantInner where
  /-- The bilinear form. -/
  form : GroupLieAlgebra I G →L[ℝ] GroupLieAlgebra I G →L[ℝ] ℝ
  symm : ∀ X Y, form X Y = form Y X
  pos : ∀ X, X ≠ 0 → 0 < form X X
  ad_invariant : ∀ (g : G) (X Y : GroupLieAlgebra I G),
    form (Lie.adjointContinuousLinearMap (I := I) g X)
      (Lie.adjointContinuousLinearMap (I := I) g Y) = form X Y

/-- The derivative `X̃ f` of `f` along the left-invariant vector field of `X`. -/
def lieDeriv (X : GroupLieAlgebra I G) (f : G → F) (g : G) : F :=
  mfderiv I 𝓘(ℝ, F) f g (mulInvariantVectorField X g)

/-- The basis of the Lie algebra used in the definition of `laplacian`; no statement depends on
it. -/
def lieBasis : Module.Basis (Fin (Module.finrank ℝ E)) ℝ (GroupLieAlgebra I G) :=
  Module.finBasis ℝ E

/-- The Gram matrix of the invariant inner product in `lieBasis`. -/
def AdInvariantInner.gram (B : AdInvariantInner I G) :
    Matrix (Fin (Module.finrank ℝ E)) (Fin (Module.finrank ℝ E)) ℝ :=
  Matrix.of fun i j ↦ B.form (lieBasis i) (lieBasis j)

/-- **The Laplacian of an invariant inner product**, `∑ i j, B^{ij} X̃_i X̃_j` in any basis
(README §1.1); it is `∑ i, X̃_i ^ 2` in an orthonormal one. -/
def laplacian (B : AdInvariantInner I G) (f : G → F) (g : G) : F :=
  ∑ i, ∑ j, (B.gram⁻¹ i j) • lieDeriv (I := I) (lieBasis i) (lieDeriv (I := I) (lieBasis j) f) g

/-- The Laplacian is the sum of squares of the left-invariant fields of any orthonormal basis. -/
theorem laplacian_eq_sum (B : AdInvariantInner I G) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Module.Basis ι ℝ (GroupLieAlgebra I G))
    (hb : ∀ i j, B.form (b i) (b j) = if i = j then 1 else 0)
    {f : G → F} (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) (g : G) :
    laplacian B f g = ∑ i, lieDeriv (I := I) (b i) (lieDeriv (I := I) (b i) f) g := by
  sorry

/-- The Laplacian is also the sum of squares of the right-invariant fields. -/
theorem laplacian_eq_sum_right (B : AdInvariantInner I G) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Module.Basis ι ℝ (GroupLieAlgebra I G))
    (hb : ∀ i j, B.form (b i) (b j) = if i = j then 1 else 0)
    {f : G → F} (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) (g : G) :
    laplacian B f g = ∑ i, mfderiv I 𝓘(ℝ, F)
      (fun x ↦ mfderiv I 𝓘(ℝ, F) f x (mulRightInvariantVectorField (I := I) (b i) x)) g
        (mulRightInvariantVectorField (I := I) (b i) g) := by
  sorry

/-- Rescaling the inner product by `s` divides the Laplacian by `s`. -/
theorem laplacian_of_form_eq_smul (B B' : AdInvariantInner I G) {s : ℝ}
    (hB : ∀ X Y, B'.form X Y = s * B.form X Y) {f : G → F} (hf : ContMDiff I 𝓘(ℝ, F) ∞ f)
    (g : G) : laplacian B' f g = s⁻¹ • laplacian B f g := by
  sorry

/-- The Laplacian of a smooth function is smooth. -/
theorem contMDiff_laplacian (B : AdInvariantInner I G) {f : G → F}
    (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) : ContMDiff I 𝓘(ℝ, F) ∞ (laplacian B f) := by
  sorry

theorem laplacian_comp_mul_left (B : AdInvariantInner I G) {f : G → F}
    (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) (a g : G) :
    laplacian B (fun x ↦ f (a * x)) g = laplacian B f (a * g) := by
  sorry

theorem laplacian_comp_mul_right (B : AdInvariantInner I G) {f : G → F}
    (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) (a g : G) :
    laplacian B (fun x ↦ f (x * a)) g = laplacian B f (g * a) := by
  sorry

theorem laplacian_comp_inv (B : AdInvariantInner I G) {f : G → F}
    (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) (g : G) :
    laplacian B (fun x ↦ f x⁻¹) g = laplacian B f g⁻¹ := by
  sorry

/-- Leibniz rule: `Δ(fh) = f Δh + 2 ∑ i, X̃_i f X̃_i h + h Δf`. -/
theorem laplacian_mul (B : AdInvariantInner I G) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Module.Basis ι ℝ (GroupLieAlgebra I G))
    (hb : ∀ i j, B.form (b i) (b j) = if i = j then 1 else 0) {f h : G → ℂ}
    (hf : ContMDiff I 𝓘(ℝ, ℂ) ∞ f) (hh : ContMDiff I 𝓘(ℝ, ℂ) ∞ h) (g : G) :
    laplacian B (fun x ↦ f x * h x) g = f g * laplacian B h g +
      2 * ∑ i, lieDeriv (I := I) (b i) f g * lieDeriv (I := I) (b i) h g +
        h g * laplacian B f g := by
  sorry

section Casimir

variable [T2Space G]

/-- The Casimir element `∑ i j, B^{ij} X_i X_j` of the inner product, in the enveloping algebra of
the Lie algebra of left-invariant derivations. -/
def AdInvariantInner.casimir (B : AdInvariantInner I G) :
    UniversalEnvelopingAlgebra ℝ (LeftInvariantDerivation I G) :=
  let e := leftInvariantDerivationEquivGroupLieAlgebra (I := I) (G := G)
    BoundarylessManifold.isInteriorPoint
  ∑ i, ∑ j, (B.gram⁻¹ i j) • (UniversalEnvelopingAlgebra.ι ℝ (e.symm (lieBasis i)) *
    UniversalEnvelopingAlgebra.ι ℝ (e.symm (lieBasis j)))

theorem casimir_mem_center (B : AdInvariantInner I G) :
    B.casimir ∈ Subalgebra.center ℝ
      (UniversalEnvelopingAlgebra ℝ (LeftInvariantDerivation I G)) := by
  sorry

/-- The Laplacian is the action of the Casimir element on smooth functions. -/
theorem envelopingAction_casimir (B : AdInvariantInner I G) (f : C^∞⟮I, G; ℝ⟯) (g : G) :
    envelopingAction I G B.casimir f g = laplacian B f g := by
  sorry

/-- The form of `B` on left-invariant derivations. -/
def AdInvariantInner.bilinForm (B : AdInvariantInner I G) :
    LinearMap.BilinForm ℝ (LeftInvariantDerivation I G) :=
  let e := leftInvariantDerivationEquivGroupLieAlgebra (I := I) (G := G)
    BoundarylessManifold.isInteriorPoint
  LinearMap.mk₂ ℝ (fun X Y ↦ B.form (e X) (e Y)) (by simp) (by simp) (by simp) (by simp)

/-- Comparison with the Casimir element of the Killing form: if `B = -s κ` with `s > 0`, then
`∑ i, X_i ^ 2 = -s⁻¹ · casimirElement`. The form `κ` is then nondegenerate. -/
theorem casimir_eq_smul_casimirElement [FiniteDimensional ℝ (LeftInvariantDerivation I G)]
    [LieAlgebra.IsKilling ℝ (LeftInvariantDerivation I G)] (B : AdInvariantInner I G) {s : ℝ}
    (hs : 0 < s) (hB : B.bilinForm = -s • killingForm ℝ (LeftInvariantDerivation I G)) :
    B.casimir = -s⁻¹ • casimirElement ℝ (LeftInvariantDerivation I G) := by
  sorry

end Casimir

/-- The bi-invariant Riemannian metric of `B`. -/
def AdInvariantInner.metric (B : AdInvariantInner I G) :
    Bundle.ContMDiffRiemannianMetric I ∞ E (fun x : G ↦ TangentSpace I x) :=
  leftInvariantMetric (m := ∞) (n := ∞) (by simp) B.form B.symm B.pos

/-- The Laplacian is the Laplace–Beltrami operator of the bi-invariant metric. -/
theorem laplacian_eq_laplaceBeltrami (B : AdInvariantInner I G) {f : G → ℝ}
    (hf : ContMDiff I 𝓘(ℝ, ℝ) ∞ f) (g : G) :
    letI : Bundle.RiemannianBundle (fun x : G ↦ TangentSpace I x) :=
      ⟨B.metric.toRiemannianMetric⟩
    laplacian B f g = Manifold.laplaceBeltrami I f g := by
  sorry

end Operator

/-! ### Homomorphisms and products (README §1.4) -/

section Naturality

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  {H' : Type*} [TopologicalSpace H'] {I' : ModelWithCorners ℝ E' H'}
  {G' : Type*} [TopologicalSpace G'] [ChartedSpace H' G'] [Group G'] [LieGroup I' ∞ G']
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The differential at the identity of a homomorphism, as a map of the tangent Lie algebras. -/
def lieDifferential (I : ModelWithCorners ℝ E H) (I' : ModelWithCorners ℝ E' H') (φ : G →* G') :
    GroupLieAlgebra I G →L[ℝ] E' :=
  mfderiv I I' φ 1

/-- `φ : G → G'` is a *metric homomorphism* for `B` and `B'`: it is smooth, its differential at the
identity is onto, and that differential is isometric on the orthogonal complement of its kernel.
Coverings, the projections `G → G ⧸ N` and the inclusion of the identity component are the
examples; `φ` need not be surjective, but its image is open. -/
structure IsMetricHom (B : AdInvariantInner I G) (B' : AdInvariantInner I' G') (φ : G →* G') :
    Prop where
  contMDiff : ContMDiff I I' ∞ φ
  surjective_mfderiv : Function.Surjective (lieDifferential I I' φ)
  form_eq : ∀ X Y : GroupLieAlgebra I G,
    (∀ Z, lieDifferential I I' φ Z = 0 → B.form X Z = 0) →
      B'.form (lieDifferential I I' φ X) (lieDifferential I I' φ Y) = B.form X Y

theorem laplacian_comp_of_isMetricHom {B : AdInvariantInner I G} {B' : AdInvariantInner I' G'}
    {φ : G →* G'} (hφ : IsMetricHom B B' φ) {f : G' → F} (hf : ContMDiff I' 𝓘(ℝ, F) ∞ f)
    (g : G) : laplacian B (f ∘ φ) g = laplacian B' f (φ g) := by
  sorry

/-- `P` is the orthogonal sum of `B` and `B'`. -/
def IsProductForm (B : AdInvariantInner I G) (B' : AdInvariantInner I' G')
    (P : AdInvariantInner (I.prod I') (G × G')) : Prop :=
  ∀ X Y : E × E', P.form X Y = B.form X.1 Y.1 + B'.form X.2 Y.2

theorem exists_isProductForm (B : AdInvariantInner I G) (B' : AdInvariantInner I' G') :
    ∃! P : AdInvariantInner (I.prod I') (G × G'), IsProductForm B B' P := by
  sorry

theorem laplacian_prod {B : AdInvariantInner I G} {B' : AdInvariantInner I' G'}
    {P : AdInvariantInner (I.prod I') (G × G')} (hP : IsProductForm B B' P) {f : G × G' → F}
    (hf : ContMDiff (I.prod I') 𝓘(ℝ, F) ∞ f) (x : G) (y : G') :
    laplacian P f (x, y) =
      laplacian B (fun x' ↦ f (x', y)) x + laplacian B' (fun y' ↦ f (x, y')) y := by
  sorry

/-- `P` is the orthogonal sum of copies of `B` over the finite set `ε`. -/
def IsPowerForm {ε : Type*} [Fintype ε] (B : AdInvariantInner I G)
    (P : AdInvariantInner (ModelWithCorners.pi fun _ : ε ↦ I) (ε → G)) : Prop :=
  ∀ X Y : ε → E, P.form X Y = ∑ e, B.form (X e) (Y e)

theorem laplacian_pi {ε : Type*} [Fintype ε] [DecidableEq ε] {B : AdInvariantInner I G}
    {P : AdInvariantInner (ModelWithCorners.pi fun _ : ε ↦ I) (ε → G)} (hP : IsPowerForm B P)
    {f : (ε → G) → F} (hf : ContMDiff (ModelWithCorners.pi fun _ : ε ↦ I) 𝓘(ℝ, F) ∞ f)
    (x : ε → G) :
    laplacian P f x = ∑ e, laplacian B (fun y ↦ f (Function.update x e y)) (x e) := by
  sorry

end Naturality

/-! ## Layer 2: the spectral decomposition

This section begins with the two statements of §1.2 that integrate over `G`. -/

section Compact

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

omit [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G] in
variable (I G) in
/-- A compact Lie group has an invariant inner product. -/
theorem nonempty_adInvariantInner : Nonempty (AdInvariantInner I G) := by
  sorry

/-- Green's identity: `∫ conj f Δh = -∑ i, ∫ conj (X̃_i f) X̃_i h`. -/
theorem integral_conj_mul_laplacian (B : AdInvariantInner I G) {ι : Type*} [Fintype ι]
    [DecidableEq ι] (b : Module.Basis ι ℝ (GroupLieAlgebra I G))
    (hb : ∀ i j, B.form (b i) (b j) = if i = j then 1 else 0) {f h : G → ℂ}
    (hf : ContMDiff I 𝓘(ℝ, ℂ) ∞ f) (hh : ContMDiff I 𝓘(ℝ, ℂ) ∞ h) :
    ∫ g, conj (f g) * laplacian B h g ∂haarProb G =
      -∑ i, ∫ g, conj (lieDeriv (I := I) (b i) f g) * lieDeriv (I := I) (b i) h g
        ∂haarProb G := by
  sorry

/-- The kernel of the Laplacian on smooth functions consists of the locally constant functions. -/
theorem laplacian_eq_zero_iff (B : AdInvariantInner I G) {f : G → ℂ}
    (hf : ContMDiff I 𝓘(ℝ, ℂ) ∞ f) : laplacian B f = 0 ↔ IsLocallyConstant f := by
  sorry

/-- The Casimir eigenvalue `c_σ` of an irreducible representation, read off from the character. -/
def casimirEigenvalue (B : AdInvariantInner I G) (σ : IrrepModel ℂ G) : ℝ :=
  -(laplacian B (ContRepresentation.character σ.rep σ.continuous_rep : G → ℂ) 1).re / σ.dim

/-- Every matrix coefficient of `σ` is an eigenfunction of `Δ` with eigenvalue `-c_σ`. -/
theorem laplacian_matrixCoeff (B : AdInvariantInner I G) (σ : IrrepModel ℂ G)
    (v w : EuclideanSpace ℂ (Fin σ.dim)) (g : G) :
    laplacian B (ContRepresentation.matrixCoeff σ.rep σ.continuous_rep v w : G → ℂ) g =
      -(casimirEigenvalue B σ : ℂ) *
        ContRepresentation.matrixCoeff σ.rep σ.continuous_rep v w g := by
  sorry

theorem casimirEigenvalue_nonneg (B : AdInvariantInner I G) (σ : IrrepModel ℂ G) :
    0 ≤ casimirEigenvalue B σ := by
  sorry

/-- `c_σ = 0` exactly when `σ` is trivial on the identity component. -/
theorem casimirEigenvalue_eq_zero_iff (B : AdInvariantInner I G) (σ : IrrepModel ℂ G) :
    casimirEigenvalue B σ = 0 ↔ ∀ g ∈ Subgroup.connectedComponentOfOne G, σ.rep g = 1 := by
  sorry

/-- Equivalent representations have the same eigenvalue. -/
theorem casimirEigenvalue_congr (B : AdInvariantInner I G) {σ τ : IrrepModel ℂ G}
    (h : Nonempty (_root_.ContRepresentation.Equiv σ.rep τ.rep)) :
    casimirEigenvalue B σ = casimirEigenvalue B τ := by
  sorry

/-- **The elementary Sobolev inequality**: with `n = dim G`,
`|f(x)|² ≤ C ∫ conj f (1 - Δ)^n f`. -/
theorem exists_norm_sq_le_integral (B : AdInvariantInner I G) :
    ∃ C : ℝ, 0 < C ∧ ∀ f : G → ℂ, ContMDiff I 𝓘(ℝ, ℂ) ∞ f → ∀ x,
      ‖f x‖ ^ 2 ≤ C * (∫ g, conj (f g) *
        (fun h : G → ℂ ↦ h - laplacian B h)^[Module.finrank ℝ E] f g ∂haarProb G).re := by
  sorry

/-- `∑ σ, d_σ² (1 + c_σ)^{-n}` converges, with `n = dim G`. -/
theorem summable_dim_sq_div (B : AdInvariantInner I G) :
    Summable fun i : IrrepClass ℂ G ↦
      (i.model.dim : ℝ) ^ 2 / (1 + casimirEigenvalue B i.model) ^ Module.finrank ℝ E := by
  sorry

theorem finite_setOf_casimirEigenvalue_le (B : AdInvariantInner I G) (R : ℝ) :
    {i : IrrepClass ℂ G | casimirEigenvalue B i.model ≤ R}.Finite := by
  sorry

/-- **The self-adjoint operator `-Δ` on `L²(G)`**, diagonal in the Peter–Weyl basis. -/
def negLaplacian (B : AdInvariantInner I G) : Lp ℂ 2 (haarProb G) →ₗ.[ℂ] Lp ℂ 2 (haarProb G) :=
  (stdPeterWeylBasis ℂ G).diagonalPMap fun x ↦ (casimirEigenvalue B x.1.model : ℂ)

variable (I G) in
/-- The `L²` classes of smooth functions. -/
def smoothL2 : Submodule ℂ (Lp ℂ 2 (haarProb G)) :=
  Submodule.span ℂ {u | ∃ f : C(G, ℂ), ContMDiff I 𝓘(ℝ, ℂ) ∞ f ∧
    u = ContinuousMap.toLp 2 (haarProb G) ℂ f}

variable (G) in
/-- The `L²` classes of the finite sums of matrix coefficients. -/
def matrixCoeffL2 : Submodule ℂ (Lp ℂ 2 (haarProb G)) :=
  (modelSubmodule (IrrepClass.model (𝕜 := ℂ) (G := G))).map
    (ContinuousMap.toLp 2 (haarProb G) ℂ).toLinearMap

theorem isSelfAdjoint_negLaplacian (B : AdInvariantInner I G) :
    IsSelfAdjoint (negLaplacian B) := by
  sorry

/-- On smooth functions `negLaplacian` is `-Δ`. -/
theorem negLaplacian_toLp (B : AdInvariantInner I G) (f k : C(G, ℂ))
    (hf : ContMDiff I 𝓘(ℝ, ℂ) ∞ f) (hk : ∀ g, k g = -laplacian B f g) :
    ∃ hu : ContinuousMap.toLp 2 (haarProb G) ℂ f ∈ (negLaplacian B).domain,
      negLaplacian B ⟨_, hu⟩ = ContinuousMap.toLp 2 (haarProb G) ℂ k := by
  sorry

/-- `Δ` is essentially self-adjoint on the span of the matrix coefficients. -/
theorem hasCore_matrixCoeffL2 (B : AdInvariantInner I G) :
    (negLaplacian B).HasCore (matrixCoeffL2 G) := by
  sorry

/-- `Δ` is essentially self-adjoint on the smooth functions. -/
theorem hasCore_smoothL2 (B : AdInvariantInner I G) :
    (negLaplacian B).HasCore (smoothL2 I G) := by
  sorry

theorem spectrum_negLaplacian (B : AdInvariantInner I G) :
    (negLaplacian B).spectrum =
      range fun i : IrrepClass ℂ G ↦ (casimirEigenvalue B i.model : ℂ) := by
  sorry

theorem hasCompactResolvent_negLaplacian (B : AdInvariantInner I G) :
    (negLaplacian B).HasCompactResolvent := by
  sorry

/-- The spectral gap: the smallest nonzero Casimir eigenvalue. It is a minimum when
`0 < dim G`. -/
def spectralGap (B : AdInvariantInner I G) : ℝ :=
  sInf {c | 0 < c ∧ ∃ i : IrrepClass ℂ G, casimirEigenvalue B i.model = c}

theorem exists_casimirEigenvalue_eq_spectralGap (B : AdInvariantInner I G)
    (hG : 0 < Module.finrank ℝ E) :
    0 < spectralGap B ∧ ∃ i : IrrepClass ℂ G, casimirEigenvalue B i.model = spectralGap B := by
  sorry

/-- The Poincaré inequality on a connected group; `spectralGap_isGreatest` says that the constant
is the best one. -/
theorem spectralGap_mul_integral_le [ConnectedSpace G] (B : AdInvariantInner I G) {ι : Type*}
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι ℝ (GroupLieAlgebra I G))
    (hb : ∀ i j, B.form (b i) (b j) = if i = j then 1 else 0) {f : G → ℂ}
    (hf : ContMDiff I 𝓘(ℝ, ℂ) ∞ f) :
    spectralGap B * ∫ g, ‖f g - ∫ x, f x ∂haarProb G‖ ^ 2 ∂haarProb G ≤
      ∑ i, ∫ g, ‖lieDeriv (I := I) (b i) f g‖ ^ 2 ∂haarProb G := by
  sorry

theorem spectralGap_isGreatest [ConnectedSpace G] (B : AdInvariantInner I G)
    (hG : 0 < Module.finrank ℝ E) {ι : Type*}
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι ℝ (GroupLieAlgebra I G))
    (hb : ∀ i j, B.form (b i) (b j) = if i = j then 1 else 0) :
    IsGreatest {C : ℝ | ∀ f : G → ℂ, ContMDiff I 𝓘(ℝ, ℂ) ∞ f →
      C * ∫ g, ‖f g - ∫ x, f x ∂haarProb G‖ ^ 2 ∂haarProb G ≤
        ∑ i, ∫ g, ‖lieDeriv (I := I) (b i) f g‖ ^ 2 ∂haarProb G} (spectralGap B) := by
  sorry

/-- **Smooth functions are the rapidly decreasing Fourier series.** -/
theorem mem_smoothL2_iff (B : AdInvariantInner I G) (u : Lp ℂ 2 (haarProb G)) :
    u ∈ smoothL2 I G ↔ ∀ k : ℕ, ∃ C : ℝ, ∀ x,
      (1 + casimirEigenvalue B x.1.model) ^ k * ‖(stdPeterWeylBasis ℂ G).repr u x‖ ≤ C := by
  sorry

/-! ## Layer 3: the heat semigroup and the heat kernel -/

/-- **The heat kernel** `p_t = ∑ σ, d_σ e^{-t c_σ} χ_σ`, a sum in the Banach space `C(G, ℂ)`. For
`t ≤ 0` the series has no meaning in general and the value is not used. -/
def groupHeatKernel (B : AdInvariantInner I G) (t : ℝ) : C(G, ℂ) :=
  ∑' i : IrrepClass ℂ G,
    ((i.model.dim * Real.exp (-t * casimirEigenvalue B i.model) : ℝ) : ℂ) •
      ContRepresentation.character i.model.rep i.model.continuous_rep

theorem summable_groupHeatKernel (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) :
    Summable fun i : IrrepClass ℂ G ↦
      ‖((i.model.dim * Real.exp (-t * casimirEigenvalue B i.model) : ℝ) : ℂ) •
        ContRepresentation.character i.model.rep i.model.continuous_rep‖ := by
  sorry

/-- The heat kernel is jointly smooth in `(t, x)` for `t > 0`. -/
theorem contMDiffOn_groupHeatKernel (B : AdInvariantInner I G) :
    ContMDiffOn (𝓘(ℝ).prod I) 𝓘(ℝ, ℂ) ∞ (fun p : ℝ × G ↦ groupHeatKernel B p.1 p.2)
      (Ioi 0 ×ˢ univ) := by
  sorry

theorem hasDerivAt_groupHeatKernel (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) (g : G) :
    HasDerivAt (fun s ↦ groupHeatKernel B s g) (laplacian B (groupHeatKernel B t) g) t := by
  sorry

/-- The heat kernel is a class function, invariant under inversion. -/
theorem groupHeatKernel_conj (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) (g x : G) :
    groupHeatKernel B t (g * x * g⁻¹) = groupHeatKernel B t x ∧
      groupHeatKernel B t x⁻¹ = groupHeatKernel B t x := by
  sorry

theorem integral_groupHeatKernel (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) :
    ∫ g, groupHeatKernel B t g ∂haarProb G = 1 := by
  sorry

/-- The semigroup law `p_s * p_t = p_{s+t}`. -/
theorem groupHeatKernel_add (B : AdInvariantInner I G) {s t : ℝ} (hs : 0 < s) (ht : 0 < t) (x : G) :
    ∫ y, groupHeatKernel B s (x * y⁻¹) * groupHeatKernel B t y ∂haarProb G =
      groupHeatKernel B (s + t) x := by
  sorry

/-- The heat operator `e^{tΔ}`, `t > 0`, as the convolution with the heat kernel. -/
def heatOperator (B : AdInvariantInner I G) (t : ℝ) :
    Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G) :=
  convolutionOperator (groupHeatKernel B t)

/-- The heat operator is `e^{-t c_σ}` on the matrix coefficients of `σ`. -/
theorem heatOperator_stdPeterWeylBasis (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t)
    (x : Σ i : IrrepClass ℂ G, Fin i.model.dim × Fin i.model.dim) :
    heatOperator B t (stdPeterWeylBasis ℂ G x) =
      (Real.exp (-t * casimirEigenvalue B x.1.model) : ℂ) • stdPeterWeylBasis ℂ G x := by
  sorry

/-- The generator of the heat semigroup is the closure of `Δ`. -/
theorem mem_domain_negLaplacian_iff_tendsto (B : AdInvariantInner I G)
    (u v : Lp ℂ 2 (haarProb G)) :
    (∃ hu : u ∈ (negLaplacian B).domain, negLaplacian B ⟨u, hu⟩ = -v) ↔
      Tendsto (fun t : ℝ ↦ (t⁻¹ : ℂ) • (heatOperator B t u - u)) (𝓝[>] 0) (𝓝 v) := by
  sorry

/-- The heat operator is trace class, with trace `p_t(1) = ∑ σ, d_σ² e^{-t c_σ}`. -/
theorem trace_heatOperator (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) :
    heatOperator B t ∈ ((OperatorIdealFamily.traceClass ℂ).operatorGauge (Lp ℂ 2 (haarProb G))
        (Lp ℂ 2 (haarProb G))).finiteSubmodule ∧
      (heatOperator B t).trace = groupHeatKernel B t 1 ∧
      groupHeatKernel B t 1 = ∑' i : IrrepClass ℂ G,
        ((i.model.dim ^ 2 * Real.exp (-t * casimirEigenvalue B i.model) : ℝ) : ℂ) := by
  sorry

/-- **Uniqueness for the heat equation**, for solutions that are smooth for positive time and
continuous up to time zero. -/
theorem heatEquation_unique (B : AdInvariantInner I G) {T : ℝ} {u : ℝ → G → ℂ}
    (hu : ContMDiffOn (𝓘(ℝ).prod I) 𝓘(ℝ, ℂ) ∞ (fun p : ℝ × G ↦ u p.1 p.2) (Ioo 0 T ×ˢ univ))
    (hc : ContinuousOn (fun p : ℝ × G ↦ u p.1 p.2) (Ico 0 T ×ˢ univ))
    (heq : ∀ t ∈ Ioo 0 T, ∀ g, HasDerivAt (fun s ↦ u s g) (laplacian B (u t) g) t)
    {t : ℝ} (ht : t ∈ Ioo 0 T) (x : G) :
    u t x = ∫ y, groupHeatKernel B t (x * y⁻¹) * u 0 y ∂haarProb G := by
  sorry

theorem groupHeatKernel_nonneg (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) (g : G) :
    0 ≤ groupHeatKernel B t g := by
  sorry

/-- The heat kernel is an approximate identity: `p_t * f → f` uniformly as `t → 0`. -/
theorem tendsto_groupHeatKernel_convolution (B : AdInvariantInner I G) (f : C(G, ℂ)) :
    TendstoUniformly (fun (t : ℝ) x ↦ ∫ y, groupHeatKernel B t (x * y⁻¹) * f y ∂haarProb G) f
      (𝓝[>] 0) := by
  sorry

/-- **Strict positivity.** For `t > 0` the heat kernel is positive exactly on the identity
component, and zero elsewhere. -/
theorem groupHeatKernel_pos_iff (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) (g : G) :
    0 < groupHeatKernel B t g ↔ g ∈ Subgroup.connectedComponentOfOne G := by
  sorry

theorem groupHeatKernel_eq_zero_of_notMem (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t)
    {g : G} (hg : g ∉ Subgroup.connectedComponentOfOne G) : groupHeatKernel B t g = 0 := by
  sorry

/-- Check: on a finite group the Laplacian is zero and `p_t = |G| · 1_{e}` for every `t > 0`. -/
theorem groupHeatKernel_of_finrank_eq_zero [Finite G] (hE : Module.finrank ℝ E = 0)
    (B : AdInvariantInner I G) {t : ℝ} (ht : 0 < t) (g : G) [Decidable (g = 1)] :
    groupHeatKernel B t g = if g = 1 then (Nat.card G : ℂ) else 0 := by
  sorry

/-- Convergence to equilibrium on a connected group, at the rate of the spectral gap. -/
theorem exists_norm_groupHeatKernel_sub_one_le [ConnectedSpace G] (B : AdInvariantInner I G) :
    ∃ C : ℝ, ∀ t ≥ (1 : ℝ), ∀ g,
      ‖groupHeatKernel B t g - 1‖ ≤ C * Real.exp (-t * spectralGap B) := by
  sorry

end Compact

/-! ## Layer 4: products, quotients and homogeneous spaces -/

section KernelNaturality

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  {H' : Type*} [TopologicalSpace H'] {I' : ModelWithCorners ℝ E' H'}
  {G' : Type*} [TopologicalSpace G'] [ChartedSpace H' G'] [Group G'] [LieGroup I' ∞ G']
  [IsTopologicalGroup G'] [CompactSpace G']

theorem groupHeatKernel_prod {B : AdInvariantInner I G} {B' : AdInvariantInner I' G'}
    {P : AdInvariantInner (I.prod I') (G × G')} (hP : IsProductForm B B' P) {t : ℝ} (ht : 0 < t)
    (x : G) (y : G') :
    groupHeatKernel P t (x, y) = groupHeatKernel B t x * groupHeatKernel B' t y := by
  sorry

theorem groupHeatKernel_pi {ε : Type*} [Fintype ε] {B : AdInvariantInner I G}
    {P : AdInvariantInner (ModelWithCorners.pi fun _ : ε ↦ I) (ε → G)} (hP : IsPowerForm B P)
    {t : ℝ} (ht : 0 < t) (x : ε → G) :
    groupHeatKernel P t x = ∏ e, groupHeatKernel B t (x e) := by
  sorry

omit [MeasurableSpace G] [BorelSpace G] in
/-- Reduction to an open subgroup, in particular to the identity component: for an injective metric
homomorphism the kernel of `G'` on the image is the index of the image times the kernel of `G`. -/
theorem groupHeatKernel_of_isMetricHom_of_injective {B : AdInvariantInner I G}
    {B' : AdInvariantInner I' G'} {φ : G →* G'} (hφ : IsMetricHom B B' φ)
    (hi : Function.Injective φ) {t : ℝ} (ht : 0 < t) (x : G) :
    groupHeatKernel B' t (φ x) = (φ.range.index : ℂ) * groupHeatKernel B t x := by
  sorry

/-- The heat kernel of a quotient: the integral of the kernel of `G` over the fibre, for Haar
probability densities on both sides. -/
theorem groupHeatKernel_of_isMetricHom {B : AdInvariantInner I G} {B' : AdInvariantInner I' G'}
    {φ : G →* G'} (hφ : IsMetricHom B B' φ)
    (hs : Function.Surjective φ) [CompactSpace φ.ker] {t : ℝ} (ht : 0 < t) (x : G) :
    groupHeatKernel B' t (φ x) = ∫ n : φ.ker, groupHeatKernel B t (x * n) ∂haarProb φ.ker := by
  sorry

omit [MeasurableSpace G] [BorelSpace G] in
/-- For a finite kernel, for instance a covering of compact connected groups, the integral is the
mean over the kernel. -/
theorem groupHeatKernel_of_isMetricHom_of_finite {B : AdInvariantInner I G}
    {B' : AdInvariantInner I' G'} {φ : G →* G'} (hφ : IsMetricHom B B' φ)
    (hs : Function.Surjective φ) [Fintype φ.ker] {t : ℝ} (ht : 0 < t) (x : G) :
    groupHeatKernel B' t (φ x) =
      (Fintype.card φ.ker : ℂ)⁻¹ * ∑ n : φ.ker, groupHeatKernel B t (x * n) := by
  sorry

omit [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G] in
/-- On right `K`-invariant functions the Laplacian of `G` is the Laplace–Beltrami operator of the
normal homogeneous metric on `G ⧸ K`. -/
theorem laplacian_comp_quotientMk [I.Boundaryless] (B : AdInvariantInner I G) {K : Subgroup G}
    (hK : IsClosed (K : Set G)) (g : G) :
    letI := Subgroup.quotientChartedSpaceOfIsClosed I hK
    haveI := Subgroup.isManifold_quotientOfIsClosed (I := I) hK
    letI : Bundle.RiemannianBundle (fun x : G ↦ TangentSpace I x) :=
      ⟨B.metric.toRiemannianMetric⟩
    ∀ (hAd : ∀ (g : G) (a c : TangentSpace I (1 : G)),
      inner ℝ (E := TangentSpace I (1 : G)) (Lie.adjointContinuousLinearMap (I := I) g a)
        (Lie.adjointContinuousLinearMap (I := I) g c) = inner ℝ a c),
    letI : Bundle.RiemannianBundle
        (fun x : G ⧸ K ↦ TangentSpace 𝓘(ℝ, Subgroup.QuotientModelSpace I K) x) :=
      ⟨(Subgroup.normalHomogeneousMetric hK hAd).toRiemannianMetric⟩
    ∀ f : G ⧸ K → ℝ, ContMDiff 𝓘(ℝ, Subgroup.QuotientModelSpace I K) 𝓘(ℝ, ℝ) ∞ f →
      laplacian B (fun x : G ↦ f (x : G ⧸ K)) g =
        Manifold.laplaceBeltrami 𝓘(ℝ, Subgroup.QuotientModelSpace I K) f (g : G ⧸ K) := by
  sorry

end KernelNaturality

/-! ## Layer 5: positivity improving semigroups and ground states -/

section GroundState

/-- A bounded operator on complex `L²(μ)` is *positivity improving* when it maps every nonzero
nonnegative function to a function that is positive almost everywhere. -/
def IsPositivityImproving {X : Type*} [MeasurableSpace X] {μ : Measure X}
    (T : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ) : Prop :=
  ∀ f : Lp ℂ 2 μ, (∀ᵐ x ∂μ, 0 ≤ f x) → f ≠ 0 → ∀ᵐ x ∂μ, 0 < T f x

/-- **Perron–Frobenius for positivity improving operators.** If the norm of a positive self-adjoint
positivity improving operator is an eigenvalue, it is simple and has a positive eigenfunction. -/
theorem IsPositivityImproving.exists_eigenspace_eq_span {X : Type*} [MeasurableSpace X]
    {μ : Measure X} {T : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ} (hT : IsPositivityImproving T)
    (hpos : T.IsPositive)
    (h : Module.End.HasEigenvalue (T : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ) (‖T‖ : ℂ)) :
    ∃ ψ : Lp ℂ 2 μ, (∀ᵐ x ∂μ, 0 < ψ x) ∧
      Module.End.eigenspace (T : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ) (‖T‖ : ℂ) = Submodule.span ℂ {ψ} := by
  sorry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

theorem isPositivityImproving_heatOperator [ConnectedSpace G] (B : AdInvariantInner I G) {t : ℝ}
    (ht : 0 < t) : IsPositivityImproving (heatOperator B t) := by
  sorry

/-- `M` is multiplication by the function `V`. -/
def IsMultiplicationBy (M : Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G)) (V : G → ℝ) : Prop :=
  ∀ f : Lp ℂ 2 (haarProb G), ∀ᵐ x ∂haarProb G, M f x = V x * f x

/-- The operator `-aΔ + V`, for a multiplication operator `M` by a real function `V`. -/
def schrodinger (B : AdInvariantInner I G) (a : ℝ)
    (M : Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G)) :
    Lp ℂ 2 (haarProb G) →ₗ.[ℂ] Lp ℂ 2 (haarProb G) :=
  (M : Lp ℂ 2 (haarProb G) →ₗ[ℂ] Lp ℂ 2 (haarProb G)) +ᵥ ((a : ℂ) • negLaplacian B)

/-- `-aΔ + V` is self-adjoint with compact resolvent, and the smooth functions are a core. -/
theorem isSelfAdjoint_schrodinger (B : AdInvariantInner I G) {a : ℝ} (ha : 0 < a) {V : G → ℝ}
    {M : Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G)} (hM : IsMultiplicationBy M V) :
    IsSelfAdjoint (schrodinger B a M) ∧ (schrodinger B a M).HasCompactResolvent ∧
      (schrodinger B a M).HasCore (smoothL2 I G) := by
  sorry

/-- **The ground state** of `-aΔ + V` on a connected compact group: the bottom `E₀` of the spectrum
is a simple eigenvalue with an almost everywhere positive eigenfunction. -/
theorem exists_groundState [ConnectedSpace G] (B : AdInvariantInner I G) {a : ℝ} (ha : 0 < a)
    {V : G → ℝ} {M : Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G)}
    (hM : IsMultiplicationBy M V) :
    ∃ (E₀ : ℝ) (ψ : (schrodinger B a M).domain),
      (E₀ : ℂ) ∈ (schrodinger B a M).spectrum ∧
      (∀ z ∈ (schrodinger B a M).spectrum, (E₀ : ℂ) ≤ z) ∧
      schrodinger B a M ψ = (E₀ : ℂ) • (ψ : Lp ℂ 2 (haarProb G)) ∧
      (∀ᵐ x ∂haarProb G, 0 < (ψ : Lp ℂ 2 (haarProb G)) x) ∧
      ∀ φ : (schrodinger B a M).domain,
        schrodinger B a M φ = (E₀ : ℂ) • (φ : Lp ℂ 2 (haarProb G)) → ∃ z : ℂ, φ = z • ψ := by
  sorry

/-- For smooth `V` every eigenfunction of `-aΔ + V` has a smooth representative. -/
theorem mem_smoothL2_of_schrodinger_eq (B : AdInvariantInner I G) {a : ℝ} (ha : 0 < a) {V : G → ℝ}
    (hV : ContMDiff I 𝓘(ℝ, ℝ) ∞ V) {M : Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G)}
    (hM : IsMultiplicationBy M V) {z : ℂ} {φ : (schrodinger B a M).domain}
    (hφ : schrodinger B a M φ = z • (φ : Lp ℂ 2 (haarProb G))) :
    (φ : Lp ℂ 2 (haarProb G)) ∈ smoothL2 I G := by
  sorry

/-- For smooth `V` the ground state is smooth and positive everywhere: the bottom `E₀` of the
spectrum has an eigenfunction `ψ > 0`, and every smooth eigenfunction for `E₀` is a multiple of
it. -/
theorem exists_smooth_groundState [ConnectedSpace G] (B : AdInvariantInner I G) {a : ℝ}
    (ha : 0 < a) {V : G → ℝ} (hV : ContMDiff I 𝓘(ℝ, ℝ) ∞ V)
    {M : Lp ℂ 2 (haarProb G) →L[ℂ] Lp ℂ 2 (haarProb G)} (hM : IsMultiplicationBy M V) :
    ∃ (E₀ : ℝ) (ψ : G → ℝ), (E₀ : ℂ) ∈ (schrodinger B a M).spectrum ∧
      (∀ z ∈ (schrodinger B a M).spectrum, (E₀ : ℂ) ≤ z) ∧
      ContMDiff I 𝓘(ℝ, ℝ) ∞ ψ ∧ (∀ x, 0 < ψ x) ∧
      (∀ x, -a * laplacian B ψ x + V x * ψ x = E₀ * ψ x) ∧
      ∀ φ : G → ℂ, ContMDiff I 𝓘(ℝ, ℂ) ∞ φ →
        (∀ x, -a * laplacian B φ x + V x * φ x = E₀ * φ x) → ∃ z : ℂ, ∀ x, φ x = z * ψ x := by
  sorry

end GroundState

/-! ## Layer 6: the maximal torus and the Gaussian formula -/

section Torus

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  [IsTopologicalGroup G] [T2Space G] [CompactSpace G]

variable (I) in
/-- The Lie algebra `𝔱` of the subgroup `T`, as a space of left-invariant derivations. -/
abbrev torusLie (T : Subgroup G) : Submodule ℝ (LeftInvariantDerivation I G) :=
  (Lie.lieSubalgebraOfSubgroup (I := I) T).toSubmodule

/-- **A positive root system** of the maximal torus `T`: a decomposition of the Lie algebra into
`𝔱` and nonzero root planes with roots `α i`, a regular vector on which all `α i` are positive, and
the vector `ρ` of `𝔱` dual to half the sum of the `α i`. -/
structure PositiveRoots (B : AdInvariantInner I G) (T : Subgroup G) {ι : Type*} [Fintype ι]
    (α : ι → Dual ℝ (torusLie I T)) where
  isMaximalTorus : Lie.IsMaximalTorus T
  /-- The root planes. -/
  plane : ι → Submodule ℝ (LeftInvariantDerivation I G)
  /-- The rotations of the root planes. -/
  rotation : ∀ i, Module.End ℝ (plane i)
  isRootPlaneDecomposition :
    IsRootPlaneDecomposition B.bilinForm (torusLie I T) α plane rotation
  plane_ne_bot : ∀ i, plane i ≠ ⊥
  exists_pos : ∃ X, ∀ i, 0 < α i X
  /-- The Weyl vector `ρ`, as an element of `𝔱`. -/
  rho : torusLie I T
  form_rho : ∀ X : torusLie I T, B.bilinForm rho X = 2⁻¹ * ∑ i, α i X

variable {B : AdInvariantInner I G} {T : Subgroup G} {ι : Type*} [Fintype ι]
  {α : ι → Dual ℝ (torusLie I T)}

variable (I T) in
/-- The unit lattice `Γ = ker (exp : 𝔱 → T)`. -/
def unitLattice : Set (torusLie I T) :=
  {γ | lieExp (I := I) (γ : LeftInvariantDerivation I G) = 1}

/-- The norm squared `‖X‖²` of the invariant inner product on `𝔱`. -/
def torusNormSq (B : AdInvariantInner I G) (X : torusLie I T) : ℝ :=
  B.bilinForm (X : LeftInvariantDerivation I G) X

/-- The sine product `∏ i, 2 sin (α i X / 2)`; the Weyl denominator is `i^m` times it. -/
def sineProduct (α : ι → Dual ℝ (torusLie I T)) (X : torusLie I T) : ℝ :=
  ∏ i, 2 * Real.sin (α i X / 2)

/-- `μ` is a weight of `σ`: there is `v ≠ 0` with `σ(exp X) v = e^{iμ(X)} v` for all `X` in `𝔱`. -/
def IsWeight (σ : IrrepModel ℂ G) (μ : Dual ℝ (torusLie I T)) : Prop :=
  ∃ v ≠ 0, ∀ X : torusLie I T,
    σ.rep (lieExp (I := I) (X : LeftInvariantDerivation I G)) v =
      Complex.exp (Complex.I * μ X) • v

/-- `ℓ` is the vector of `𝔱` dual to the *highest weight* of `σ`: `⟨ℓ, ·⟩` is a weight, and it is
no longer a weight after adding a positive root. -/
def IsHighestWeight (_P : PositiveRoots B T α) (σ : IrrepModel ℂ G) (ℓ : torusLie I T) : Prop :=
  IsWeight σ (B.bilinForm.domRestrict₁₂ (torusLie I T) (torusLie I T) ℓ) ∧
    ∀ i, ¬ IsWeight σ (B.bilinForm.domRestrict₁₂ (torusLie I T) (torusLie I T) ℓ + α i)

/-- On a connected group every irreducible representation has exactly one highest weight; it is
dominant and takes values in `2πℤ` on the unit lattice. -/
theorem existsUnique_isHighestWeight [ConnectedSpace G] (P : PositiveRoots B T α)
    (σ : IrrepModel ℂ G) :
    ∃! ℓ : torusLie I T, IsHighestWeight P σ ℓ ∧ (∀ i, 0 ≤ α i ℓ) ∧
      ∀ γ ∈ unitLattice I T, ∃ k : ℤ,
        B.bilinForm (ℓ : LeftInvariantDerivation I G) γ = 2 * π * k := by
  sorry

/-- **The Casimir eigenvalue in terms of the highest weight**: `c_σ = ‖λ + ρ‖² - ‖ρ‖²`. -/
theorem IsHighestWeight.casimirEigenvalue_eq [ConnectedSpace G] {P : PositiveRoots B T α}
    {σ : IrrepModel ℂ G} {ℓ : torusLie I T} (h : IsHighestWeight P σ ℓ) :
    casimirEigenvalue B σ = torusNormSq B (ℓ + P.rho) - torusNormSq B P.rho := by
  sorry

/-- **The Weyl dimension formula** for a compact connected group. -/
theorem IsHighestWeight.dim_eq [ConnectedSpace G] {P : PositiveRoots B T α}
    {σ : IrrepModel ℂ G} {ℓ : torusLie I T} (h : IsHighestWeight P σ ℓ) :
    (σ.dim : ℝ) = ∏ i, α i (ℓ + P.rho) / α i P.rho := by
  sorry

/-- **The Weyl character formula** on the maximal torus of a compact connected group, as an
identity of functions on `𝔱`. -/
theorem IsHighestWeight.character_lieExp_mul [ConnectedSpace G] [IsMulCommutative T]
    [Fintype T.normalizerQuotient] {P : PositiveRoots B T α} {σ : IrrepModel ℂ G}
    {ℓ : torusLie I T} (h : IsHighestWeight P σ ℓ) (X : torusLie I T) :
    ContRepresentation.character σ.rep σ.continuous_rep
        (lieExp (I := I) (X : LeftInvariantDerivation I G)) *
      ∏ i, 2 * Complex.I * Real.sin (α i X / 2) =
    ∑ w : T.normalizerQuotient,
      ((LinearMap.det (T.weylAdjointRepresentation (I := I) w) : ℝ) : ℂ) *
        Complex.exp (Complex.I * B.bilinForm ((ℓ + P.rho : torusLie I T) :
          LeftInvariantDerivation I G) (T.weylAdjointRepresentation (I := I) w X)) := by
  sorry

variable [MeasurableSpace G] [BorelSpace G] in
/-- The total Riemannian volume of `G` for the bi-invariant metric of `B`. -/
def AdInvariantInner.volume (B : AdInvariantInner I G) : ℝ :=
  letI : Bundle.RiemannianBundle (fun x : G ↦ TangentSpace I x) := ⟨B.metric.toRiemannianMetric⟩
  haveI : IsContinuousRiemannianBundle E (fun x : G ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := E) (V := fun x : G ↦ TangentSpace I x)
  (riemannianVolume I G univ).toReal

omit [IsTopologicalGroup G] [CompactSpace G] in
/-- **The radial part.** For a smooth class function `f` and a `B`-orthonormal basis `h` of `𝔱`,
`s · (Δf ∘ exp) = (∑ j, ∂_j² + ‖ρ‖²)(s · (f ∘ exp))` on all of `𝔱`, with `s` the sine product. -/
theorem sineProduct_mul_laplacian_lieExp [IsTopologicalGroup G] [CompactSpace G]
    [ConnectedSpace G] (P : PositiveRoots B T α) {κ : Type*} [Fintype κ]
    [DecidableEq κ] (h : Module.Basis κ ℝ (torusLie I T))
    (hh : ∀ j k, B.bilinForm (h j : LeftInvariantDerivation I G) (h k) = if j = k then 1 else 0)
    {f : G → ℂ} (hf : ContMDiff I 𝓘(ℝ, ℂ) ∞ f) (hc : ∀ g x, f (g * x * g⁻¹) = f x)
    (X : torusLie I T) :
    sineProduct α X * laplacian B f (lieExp (I := I) (X : LeftInvariantDerivation I G)) =
      (∑ j, iteratedDeriv 2 (fun s : ℝ ↦ (sineProduct α (X + s • h j) : ℂ) *
        f (lieExp (I := I) ((X + s • h j : torusLie I T) : LeftInvariantDerivation I G))) 0) +
        torusNormSq B P.rho * (sineProduct α X *
          f (lieExp (I := I) (X : LeftInvariantDerivation I G))) := by
  sorry

variable [MeasurableSpace G] [BorelSpace G]

/-- The Riemannian volume is `B.volume` times the Haar probability measure. -/
theorem riemannianVolume_eq (B : AdInvariantInner I G) :
    letI : Bundle.RiemannianBundle (fun x : G ↦ TangentSpace I x) :=
      ⟨B.metric.toRiemannianMetric⟩
    haveI : IsContinuousRiemannianBundle E (fun x : G ↦ TangentSpace I x) :=
      IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
        (IB := I) (n := ∞) (F := E) (V := fun x : G ↦ TangentSpace I x)
    0 < B.volume ∧ riemannianVolume I G = ENNReal.ofReal B.volume • haarProb G := by
  sorry

/-- The volume of a connected group: `vol(G) ∏ ⟨ρ, α⟩ = (2π)^m covol(Γ)`, with `m` the number of
positive roots and the covolume of the unit lattice written as the square root of the Gram
determinant of a lattice basis `γ`. -/
theorem volume_mul_prod_rho [ConnectedSpace G] (P : PositiveRoots B T α) {κ : Type*} [Fintype κ]
    [DecidableEq κ] (γ : Module.Basis κ ℝ (torusLie I T))
    (hγ : unitLattice I T = {X | ∃ k : κ → ℤ, X = ∑ j, k j • γ j}) :
    B.volume * ∏ i, α i P.rho = (2 * π) ^ Fintype.card ι *
      √(Matrix.det (Matrix.of fun j k ↦
        B.bilinForm (γ j : LeftInvariantDerivation I G) (γ k))) := by
  sorry

/-- **The heat kernel as a sum of Gaussians over the unit lattice**, on a connected compact group
with `n = dim G`. -/
theorem groupHeatKernel_lieExp_mul_sineProduct [ConnectedSpace G] (P : PositiveRoots B T α) {t : ℝ}
    (ht : 0 < t) (X : torusLie I T) :
    groupHeatKernel B t (lieExp (I := I) (X : LeftInvariantDerivation I G)) * sineProduct α X =
      ((Real.exp (t * torusNormSq B P.rho) * (4 * π * t) ^ (-(Module.finrank ℝ E : ℝ) / 2) *
        B.volume : ℝ) : ℂ) *
        ∑' γ : unitLattice I T,
          Complex.exp (Complex.I * B.bilinForm (P.rho : LeftInvariantDerivation I G) γ.1) *
            ((∏ i, α i (X + γ.1)) * Real.exp (-torusNormSq B (X + γ.1) / (4 * t)) : ℝ) := by
  sorry

/-- The short-time behaviour on the diagonal, with an exponentially small relative error. -/
theorem exists_norm_groupHeatKernel_one_sub_le [ConnectedSpace G] (P : PositiveRoots B T α) :
    ∃ C κ : ℝ, 0 < κ ∧ ∀ t ∈ Ioc (0 : ℝ) 1,
      ‖groupHeatKernel B t 1 - ((Real.exp (t * torusNormSq B P.rho) *
        (4 * π * t) ^ (-(Module.finrank ℝ E : ℝ) / 2) * B.volume : ℝ) : ℂ)‖ ≤
          C * Real.exp (-κ / t) := by
  sorry

/-- **Weyl's law** for a compact Lie group, connected or not:
`∑_{c_σ ≤ R} d_σ² ∼ vol(G) ω_n R^{n/2} / (2π)^n`, with `ω_n` the volume of the unit ball. -/
theorem tendsto_sum_dim_sq (B : AdInvariantInner I G) :
    Tendsto (fun R : ℝ ↦ (∑' i : {i : IrrepClass ℂ G // casimirEigenvalue B i.model ≤ R},
        (i.1.model.dim : ℝ) ^ 2) / R ^ ((Module.finrank ℝ E : ℝ) / 2)) atTop
      (𝓝 (B.volume * (π ^ ((Module.finrank ℝ E : ℝ) / 2) /
        Real.Gamma ((Module.finrank ℝ E : ℝ) / 2 + 1)) / (2 * π) ^ Module.finrank ℝ E)) := by
  sorry

end Torus

end TauCetiRoadmap.HeatKernelsOnCompactLieGroups
