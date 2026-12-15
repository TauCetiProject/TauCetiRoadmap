module

public import Mathlib.Analysis.Convex.Cone.Closure
public import Mathlib.Analysis.Convex.Exposed
public import Mathlib.Analysis.InnerProductSpace.SingularValues
public import Mathlib.Geometry.Group.WordMetric
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.Topology.Algebra.Projectivization
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Projectivization.Basic

/-!
# Higher Teichmüller theory, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need, each with a real body.

The headline theorems stated here are:

* README 1.2, the cone description: for a real vector space `V` of finite positive dimension, a
  subset of `ℙ(V)` is properly convex exactly when it is the projectivisation of a convex cone
  whose closure is salient;
* README 2.3, faces: for `K ⊆ ℙ(V)` properly convex with nonempty interior, a boundary point `ξ`
  and an affine chart containing the closure of `K`, the chart image of the face of `ξ` is the
  smallest exposed face of the chart image of the closure containing the image of `ξ`; `ξ` is
  extremal exactly when its image is an exposed point; and `K` is strictly convex exactly when the
  chart image of its boundary contains no segment of positive length;
* README 4.1: for a group with finite generating families, the `k`-Anosov condition in
  singular-value-gap form, over `ℝ` or `ℂ` and over the fraction field of a discrete valuation
  ring, does not depend on the generating family and is invariant under conjugation.

Two headline theorems of the README are not statable at the pins.

* README 4.1, the comparison: for `GL_d(ℝ)`, `k`-Anosov representations are the `P_{α_k}`-Anosov
  representations in Cartan-projection form. The general Cartan-projection form needs the Cartan
  projection `μ : G → 𝔞̄⁺` of a real reductive Lie group, built from a Cartan involution, an
  Iwasawa datum and the `KAK` decomposition. Tau Ceti has Cartan involutions of Lie algebras and
  the matrix decompositions of `GL_n`, but no Cartan involution datum, Iwasawa datum or `KAK`
  decomposition of a Lie group.
* README 8.1: α-semistability, α-stability and α-polystability of `L`-twisted `(H, V)`-pairs on a
  curve, tested on integral or on real cocharacters, and their agreement with slope semistability
  of twisted Higgs bundles for `GL_n`. Tau Ceti has torsors under group schemes and their
  contracted products with schemes affine over the base, but not the locally free sheaf of sections
  of the contracted product `E ×^H V` with a linear representation, where the field `φ` lives
  (AutomorphicBundles §0.4 constructs it), nor the line bundle `E_σ ×^P k_χ` of a reduction and a
  character as an invertible sheaf with its degree, nor the rational characters of the dynamic
  parabolic subgroup `P(λ)`.

The definitions are the predicates these statements mention: convex and properly convex subsets
of `ℙ(V)` and the projectivisation of a cone (README 1.2); supporting hyperplanes (README 2.2);
faces, extremal points and strict convexity (README 2.3); singular-value gaps, the predicate
saying that a vector is the Cartan exponent vector of a matrix, and the integral gap of an exponent
vector (README 3.2); and the `k`-Anosov conditions (README 4.1). The vector space `V`
carries a norm, which in finite dimension determines the usual topology.
-/

@[expose] public section

namespace TauCetiRoadmap.HigherTeichmullerTheoryDictionary

open Set Projectivization
open scoped LinearAlgebra.Projectivization

noncomputable section

/-! ## Layer 1: convex sets in projective space and in the sphere of rays -/

/-- 1.2 A subset `Ω` of `ℙ(V)` is *convex* when it lies in the affine chart
`A_f = {[v] : f v ≠ 0}` of some nonzero linear form `f`, and its image in the affine hyperplane
`{f = 1}` under `[v] ↦ v / f v` (Tau Ceti's `Projectivization.normalizedRep f`) is convex. -/
def IsProjConvex {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (Ω : Set (ℙ ℝ V)) : Prop :=
  ∃ f : V →ₗ[ℝ] ℝ, f ≠ 0 ∧ Ω ⊆ linearProjectionDomain f ∧
    Convex ℝ (normalizedRep f '' Ω)

/-- 1.2 A subset of `ℙ(V)` is *properly convex* when it and its closure are convex (DGK24, §1.1
and §2.1, where the convexity of the set itself is left implicit). -/
def IsProperlyConvex {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (Ω : Set (ℙ ℝ V)) : Prop :=
  IsProjConvex Ω ∧ IsProjConvex (closure Ω)

/-- 1.2 The projectivisation `ℙ(C) = {[v] : v ∈ C, v ≠ 0}` of a set `C` of vectors. -/
def coneProjectivization {V : Type*} [AddCommGroup V] [Module ℝ V] (C : Set V) :
    Set (ℙ ℝ V) :=
  {x | ∃ (v : V) (hv : v ≠ 0), v ∈ C ∧ Projectivization.mk ℝ v hv = x}

/-- 1.2 The cone description: for a real vector space `V` of finite positive dimension, a subset
`Ω` of `ℙ(V)` is properly convex if and only if `Ω = ℙ(C)` for a convex cone `C` whose closure
is salient. -/
theorem isProperlyConvex_iff_exists_convexCone {V : Type*} [NormedAddCommGroup V]
    [NormedSpace ℝ V] [FiniteDimensional ℝ V] [Nontrivial V] (Ω : Set (ℙ ℝ V)) :
    IsProperlyConvex Ω ↔
      ∃ C : ConvexCone ℝ V, C.closure.Salient ∧ Ω = coneProjectivization (C : Set V) := sorry

/-! ## Layer 2: boundary structure of properly convex sets -/

/-- 2.2 The projective hyperplane `ℙ(ker φ)` *supports* `K` at `ξ`: `φ` is a nonzero linear form,
`ξ` lies on the hyperplane, and the hyperplane meets the closure of `K` only in the boundary of
`K` (BV25, Definition 3.5). -/
def IsSupportingHyperplane {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (K : Set (ℙ ℝ V)) (ξ : ℙ ℝ V) (φ : V →ₗ[ℝ] ℝ) : Prop :=
  φ ≠ 0 ∧ φ ξ.rep = 0 ∧ ∀ x ∈ closure K, φ x.rep = 0 → x ∈ frontier K

/-- 2.3 The closed face `F_K(ξ)` of `ξ`: the points of the closure of `K` lying on every
supporting hyperplane of `K` at `ξ` (BV25, Definition 3.8, with the closure of `K`). -/
def face {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (K : Set (ℙ ℝ V)) (ξ : ℙ ℝ V) : Set (ℙ ℝ V) :=
  closure K ∩ {x | ∀ φ : V →ₗ[ℝ] ℝ, IsSupportingHyperplane K ξ φ → φ x.rep = 0}

/-- 2.3 A point `ξ` is *extremal* for `K` when its face is `{ξ}` (BV25, Definition 3.9). -/
def IsExtremalPoint {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (K : Set (ℙ ℝ V)) (ξ : ℙ ℝ V) : Prop :=
  face K ξ = {ξ}

/-- 2.3 `K` is *strictly convex* when every boundary point of `K` is extremal (BV25,
Definition 3.9; DGK24, §1.1). -/
def IsStrictlyConvex {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (K : Set (ℙ ℝ V)) : Prop :=
  ∀ ξ ∈ frontier K, IsExtremalPoint K ξ

/-- 2.3 Faces are exposed faces: let `K ⊆ ℙ(V)` be properly convex with nonempty interior, `A_f`
an affine chart containing the closure of `K`, and `ξ` a boundary point of `K`. In the chart, the
image of the face of `ξ` is the smallest exposed face of the image of the closure of `K` that
contains the image of `ξ`. -/
theorem isLeast_normalizedRep_image_face {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V] {K : Set (ℙ ℝ V)} (hK : IsProperlyConvex K)
    (hint : (interior K).Nonempty) {f : V →ₗ[ℝ] ℝ} (hf : closure K ⊆ linearProjectionDomain f)
    {ξ : ℙ ℝ V} (hξ : ξ ∈ frontier K) :
    IsLeast {B | IsExposed ℝ (normalizedRep f '' closure K) B ∧ normalizedRep f ξ ∈ B}
      (normalizedRep f '' face K ξ) := sorry

/-- 2.3 Extremal means exposed: with the hypotheses of `isLeast_normalizedRep_image_face`, `ξ` is
extremal if and only if its image in the chart is an exposed point of the image of the closure
of `K`. -/
theorem isExtremalPoint_iff_mem_exposedPoints {V : Type*} [NormedAddCommGroup V]
    [NormedSpace ℝ V] [FiniteDimensional ℝ V] {K : Set (ℙ ℝ V)} (hK : IsProperlyConvex K)
    (hint : (interior K).Nonempty) {f : V →ₗ[ℝ] ℝ} (hf : closure K ⊆ linearProjectionDomain f)
    {ξ : ℙ ℝ V} (hξ : ξ ∈ frontier K) :
    IsExtremalPoint K ξ ↔ normalizedRep f ξ ∈ (normalizedRep f '' closure K).exposedPoints ℝ :=
  sorry

/-- 2.3 No boundary segments: let `K ⊆ ℙ(V)` be properly convex with nonempty interior and `A_f`
an affine chart containing its closure. Then `K` is strictly convex if and only if every segment
contained in the chart image of the boundary of `K` is a single point. -/
theorem isStrictlyConvex_iff_eq_of_segment_subset {V : Type*} [NormedAddCommGroup V]
    [NormedSpace ℝ V] [FiniteDimensional ℝ V] {K : Set (ℙ ℝ V)} (hK : IsProperlyConvex K)
    (hint : (interior K).Nonempty) {f : V →ₗ[ℝ] ℝ} (hf : closure K ⊆ linearProjectionDomain f) :
    IsStrictlyConvex K ↔ ∀ a b : V, segment ℝ a b ⊆ normalizedRep f '' frontier K → a = b :=
  sorry

/-! ## Layer 3: flags, Cartan projections and flow spaces -/

/-- 3.2 The `k`-th singular-value gap `log(σ_k(g)/σ_{k+1}(g))` of `g ∈ GL_d(𝕜)`, `𝕜 = ℝ` or `ℂ`,
with `σ_1 ≥ ⋯ ≥ σ_d` the singular values of `g` acting on `𝕜^d` with the standard inner product;
Mathlib indexes them from `0`, so `σ_k` is its value at `k - 1`. It is the gap for
`1 ≤ k ≤ d - 1`; for other `k` it takes the junk value `0`. -/
def singularValueGap {𝕜 : Type*} [RCLike 𝕜] {d : ℕ} (k : ℕ) (g : GL (Fin d) 𝕜) : ℝ :=
  Real.log ((Matrix.toEuclideanLin (g : Matrix (Fin d) (Fin d) 𝕜)).singularValues (k - 1) /
    (Matrix.toEuclideanLin (g : Matrix (Fin d) (Fin d) 𝕜)).singularValues k)

/-- 3.2 `a` is the vector of Cartan exponents `a_0 ≤ ⋯ ≤ a_{d-1}` of `g ∈ GL_d(K)`, for `K` an
`R`-algebra and `ϖ ∈ Kˣ`: `a` is monotone and
`g ∈ GL_d(R) · diag(ϖ^{a_0}, …, ϖ^{a_{d-1}}) · GL_d(R)`. When `R` is a discrete valuation ring with
fraction field `K` and `ϖ` is the image of a uniformiser, every `g` has exactly one such vector
(Tau Ceti `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`), and it does not depend on
the uniformiser. -/
def IsCartanExponents (R : Type*) [CommRing R] {K : Type*} [Field K] [Algebra R K] (ϖ : Kˣ)
    {d : ℕ} (g : GL (Fin d) K) (a : Fin d → ℤ) : Prop :=
  Monotone a ∧ g ∈ DoubleCoset.doubleCoset (TauCeti.diagGL fun i ↦ ϖ ^ a i)
    (Matrix.GeneralLinearGroup.map (n := Fin d) (algebraMap R K)).range
    (Matrix.GeneralLinearGroup.map (n := Fin d) (algebraMap R K)).range

/-- 3.2 The integral `k`-th gap `ν_k = a_k - a_{k-1}` of an exponent vector `a`, for
`1 ≤ k ≤ d - 1`; it is `0` for other `k`. For the Cartan exponents of `g`, and a residue field with
`q` elements, the non-archimedean singular-value gap of `g` is `ν_k · log q`. -/
def exponentGap {d : ℕ} (a : Fin d → ℤ) (k : ℕ) : ℤ :=
  if h : 1 ≤ k ∧ k < d then a ⟨k, h.2⟩ - a ⟨k - 1, by omega⟩ else 0

/-! ## Layer 4: Anosov representations -/

/-- 4.1 A homomorphism `ρ : Γ → GL_d(𝕜)`, `𝕜 = ℝ` or `ℂ`, is `k`-*Anosov* for the generating
family `S` when `gap_k(ρ γ) ≥ c |γ|_S - C` for all `γ`, for some `c > 0` and `C ≥ 0` (Tso26,
Definition 2.3; BPS19, (3.2)). Anosov representations use a finite generating family. For `k`
outside `1 ≤ k ≤ d - 1` the gap is the junk value `0`, and the condition says only that the word
length is bounded on `Γ`: for a finite generating family, that `Γ` is finite. -/
def IsKAnosov {Γ ι 𝕜 : Type*} [Group Γ] [RCLike 𝕜] {d : ℕ} (S : Group.Generators Γ ι)
    (k : ℕ) (ρ : Γ →* GL (Fin d) 𝕜) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 ≤ C ∧
    ∀ γ : Γ, c * (S.wordLength γ : ℝ) - C ≤ singularValueGap k (ρ γ)

/-- 4.1 A homomorphism `ρ : Γ → GL_d(K)`, `K` the fraction field of a discrete valuation ring `R`
and `ϖ` the image of a uniformiser, is `k`-*Anosov* for the generating family `S` when
`ν_k(ρ γ) ≥ c |γ|_S - C` for all `γ`, for some `c > 0` and `C ≥ 0`, where `ν_k(ρ γ)` is the
integral gap of the Cartan exponents of `ρ γ`. For `k` outside `1 ≤ k ≤ d - 1` the integral gap
is `0`, and since every element then has Cartan exponents, the condition says only that the word
length is bounded on `Γ`: for a finite generating family, that `Γ` is finite. -/
def IsIntegralKAnosov {Γ ι : Type*} [Group Γ] (R : Type*) [CommRing R] {K : Type*} [Field K]
    [Algebra R K] (ϖ : Kˣ) {d : ℕ} (S : Group.Generators Γ ι) (k : ℕ)
    (ρ : Γ →* GL (Fin d) K) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 ≤ C ∧ ∀ (γ : Γ) (a : Fin d → ℤ), IsCartanExponents R ϖ (ρ γ) a →
    c * (S.wordLength γ : ℝ) - C ≤ (exponentGap a k : ℝ)

/-- 4.1 Over `ℝ` or `ℂ`, being `k`-Anosov does not depend on the finite generating family. -/
theorem isKAnosov_iff_of_generators {Γ ι κ 𝕜 : Type*} [Group Γ] [Finite ι] [Finite κ]
    [RCLike 𝕜] {d : ℕ} (S : Group.Generators Γ ι) (S' : Group.Generators Γ κ) (k : ℕ)
    (ρ : Γ →* GL (Fin d) 𝕜) :
    IsKAnosov S k ρ ↔ IsKAnosov S' k ρ := sorry

/-- 4.1 Over `ℝ` or `ℂ`, being `k`-Anosov is invariant under conjugation by `h ∈ GL_d(𝕜)`, for
every generating family. -/
theorem isKAnosov_conj_iff {Γ ι 𝕜 : Type*} [Group Γ] [RCLike 𝕜] {d : ℕ}
    (S : Group.Generators Γ ι) (k : ℕ) (ρ : Γ →* GL (Fin d) 𝕜) (h : GL (Fin d) 𝕜) :
    IsKAnosov S k ((MulAut.conj h).toMonoidHom.comp ρ) ↔ IsKAnosov S k ρ := sorry

/-- 4.1 Over the fraction field `K` of a discrete valuation ring `R`, with `ϖ` the image of a
uniformiser `ϖ₀` of `R`, being `k`-Anosov does not depend on the finite generating family. The
proof compares word lengths only and holds for any `R`, `K` and `ϖ`; the hypotheses are those of
the setting, which `isIntegralKAnosov_conj_iff` needs. -/
theorem isIntegralKAnosov_iff_of_generators {Γ ι κ : Type*} [Group Γ] [Finite ι] [Finite κ]
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] {K : Type*} [Field K]
    [Algebra R K] [IsFractionRing R K] {ϖ₀ : R} (hϖ₀ : Irreducible ϖ₀) {ϖ : Kˣ}
    (hϖ : algebraMap R K ϖ₀ = ϖ) {d : ℕ} (S : Group.Generators Γ ι) (S' : Group.Generators Γ κ)
    (k : ℕ) (ρ : Γ →* GL (Fin d) K) :
    IsIntegralKAnosov R ϖ S k ρ ↔ IsIntegralKAnosov R ϖ S' k ρ := sorry

/-- 4.1 Over the fraction field `K` of a discrete valuation ring `R`, with `ϖ` the image of a
uniformiser `ϖ₀` of `R`, being `k`-Anosov is invariant under conjugation by `h ∈ GL_d(K)`, for every
generating family. -/
theorem isIntegralKAnosov_conj_iff {Γ ι : Type*} [Group Γ] (R : Type*) [CommRing R]
    [IsDomain R] [IsDiscreteValuationRing R] {K : Type*} [Field K] [Algebra R K]
    [IsFractionRing R K] {ϖ₀ : R} (hϖ₀ : Irreducible ϖ₀) {ϖ : Kˣ} (hϖ : algebraMap R K ϖ₀ = ϖ)
    {d : ℕ} (S : Group.Generators Γ ι) (k : ℕ) (ρ : Γ →* GL (Fin d) K) (h : GL (Fin d) K) :
    IsIntegralKAnosov R ϖ S k ((MulAut.conj h).toMonoidHom.comp ρ) ↔
      IsIntegralKAnosov R ϖ S k ρ := sorry

end

end TauCetiRoadmap.HigherTeichmullerTheoryDictionary
