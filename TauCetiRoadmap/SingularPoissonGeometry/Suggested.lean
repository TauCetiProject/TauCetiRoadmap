module

public import Mathlib
public import TauCeti.Geometry.RealAlgebraic.Semialgebraic.Basic
public import TauCeti.Geometry.Symplectic.Hamiltonian.Reduction.SingularPoisson.SmoothFunctions

/-!
# Poisson geometry on singular spaces: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives suggested forms, against the
pinned Mathlib and Tau Ceti, for those targets of the roadmap that are statable at the pins, each
with `sorry`; it is not an exhaustive list of the roadmap's targets.

Stated below:

* the carrier `SikorskiSpace` of a differential space in the sense of Sikorski (Conventions 1,
  §1.1), its smooth maps and its charts onto subsets of `ℝⁿ` (§1.2);
* Hilbert's finiteness theorem for a compact group acting linearly on `ℝⁿ` (§3.1);
* the Hilbert map: it separates orbits, it is proper, and it induces a closed embedding of the
  orbit space, for Mathlib's `MulAction.orbitRel` of the linear action (§3.2); its image is
  semialgebraic by Tau Ceti's `TauCeti.IsSemialgebraic.image_eval` applied to `Set.univ`, which
  needs no new statement;
* Schwarz's theorem on smooth invariants, on `ℝⁿ` and on invariant open sets (§3.4);
* the orbit space of a proper smooth action as a locally closed subcartesian space, locally
  diffeomorphic to semialgebraic sets (§3.5);
* the singular reduced space as a locally closed subcartesian space whose smooth functions are Tau
  Ceti's reduced algebra (§4.1);
* Casimirs of a singular reduced space are locally constant (§4.5), for Tau Ceti's reduced algebra
  and bracket.

One statement is a sanity check rather than a headline theorem: the Zariski cotangent space of the
cone `ℝ²/ℤ₂` at its vertex is three-dimensional (the Check of §1.3 and the Worked examples),
stated for the algebra of even smooth functions on `ℝ²`, to test the carrier against a known
answer.

The following headline theorems are not stated here. The symplectic leaves need vector fields on a
differential space with their flows and orbits (§§1.4–1.5) and the Poisson differential space
structure of Layer 2, and the leaves of the reduced space need in addition a flow theory for the
Hamiltonian derivations of singular reduced spaces (§4.4), none of which is at the pins; Tau Ceti's
orbit-type models of the pieces, for σ-compact groups and locally closed coadjoint orbits, are in
`TauCeti.Geometry.Symplectic.Hamiltonian.MomentMap.OrbitType.StratifiedSymplectic`.

* The symplectic leaves of a locally closed subcartesian Poisson differential space (§2.4).
* Leaves of the singular reduced space are the strata (§4.4).
-/

@[expose] public noncomputable section

open scoped ContDiff Topology Matrix Manifold

namespace TauCetiRoadmap.SingularPoissonGeometry

/-! ## Layer 1: differential spaces -/

/-- A **differential structure in the sense of Sikorski** on a topological space `S` (Conventions 1;
Śniatycki, *Differential Geometry of Singular Spaces and Reduction of Symmetry*, Definition 2.1.1,
p. 15): a set of real functions whose initial topology is the topology of `S`, closed under
composition with smooth functions of finitely many variables, and local. -/
class SikorskiSpace (S : Type*) [t : TopologicalSpace S] where
  /-- The smooth functions `C∞(S)`. -/
  smooth : Set (S → ℝ)
  /-- The topology of `S` is the initial topology of the smooth functions. -/
  eq_iInf_induced : t = ⨅ f ∈ smooth, TopologicalSpace.induced f inferInstance
  /-- `F ∘ (f₁, …, fₙ)` is smooth for smooth `fᵢ` and smooth `F : ℝⁿ → ℝ`. -/
  comp_mem {n : ℕ} (f : Fin n → S → ℝ) (hf : ∀ i, f i ∈ smooth) (F : (Fin n → ℝ) → ℝ)
    (hF : ContDiff ℝ ∞ F) : (fun x ↦ F fun i ↦ f i x) ∈ smooth
  /-- A function that agrees near every point with a smooth function is smooth. -/
  mem_of_locally (f : S → ℝ) (hf : ∀ x, ∃ g ∈ smooth, ∀ᶠ y in 𝓝 x, f y = g y) : f ∈ smooth

namespace SikorskiSpace

variable {S R : Type*} [TopologicalSpace S] [TopologicalSpace R] [SikorskiSpace S]
  [SikorskiSpace R]

/-- A map of differential spaces is **smooth** when it pulls smooth functions back to smooth
functions (§1.1; Śniatycki, Definition 2.1.4, p. 16). -/
def Smooth (φ : S → R) : Prop :=
  ∀ f ∈ SikorskiSpace.smooth (S := R), f ∘ φ ∈ SikorskiSpace.smooth (S := S)

/-- A map `e : U → ℝⁿ` on a subset `U` of a differential space `S` is a **chart** when it is a
topological embedding and identifies germs of smooth functions (§1.2, Conventions 2): a function on
`U` agrees near `y` with a smooth function on `S` exactly when it agrees near `y` with a smooth
function of `e`. For open `U` this says that `e` is a diffeomorphism of `U` onto the differential
subspace `e(U)` of `ℝⁿ`. -/
def IsChart (U : Set S) {n : ℕ} (e : U → Fin n → ℝ) : Prop :=
  Topology.IsEmbedding e ∧ ∀ (y : U) (f : U → ℝ),
    (∃ g ∈ SikorskiSpace.smooth (S := S), ∀ᶠ z in 𝓝 y, f z = g z) ↔
      ∃ F : (Fin n → ℝ) → ℝ, ContDiff ℝ ∞ F ∧ ∀ᶠ z in 𝓝 y, f z = F (e z)

end SikorskiSpace

/-! ## Sanity check: the cone `ℝ²/ℤ₂` -/

/-- The smooth functions on `ℝ²` invariant under `v ↦ -v`; by Schwarz's theorem (§3.4) this is the
algebra of smooth functions of the cone `ℝ²/ℤ₂ ≅ {uw = v², u ≥ 0, w ≥ 0}`. -/
def evenSmooth : Subalgebra ℝ ((Fin 2 → ℝ) → ℝ) where
  carrier := {f | ContDiff ℝ ∞ f ∧ ∀ x, f (-x) = f x}
  mul_mem' {a b} ha hb := ⟨ha.1.mul hb.1, fun x ↦ by simp [ha.2 x, hb.2 x]⟩
  add_mem' {a b} ha hb := ⟨ha.1.add hb.1, fun x ↦ by simp [ha.2 x, hb.2 x]⟩
  algebraMap_mem' c := ⟨contDiff_const, fun _ ↦ rfl⟩

/-- Evaluation at the vertex of the cone. -/
def evalVertex : evenSmooth →ₐ[ℝ] ℝ :=
  (Pi.evalAlgHom ℝ (fun _ : Fin 2 → ℝ ↦ ℝ) 0).comp evenSmooth.val

/-- Sanity check, not a headline theorem. **The Zariski cotangent space of the cone at its vertex
is three-dimensional** (the Check of §1.3 and the Worked examples): `𝔪₀/𝔪₀²` has the basis `x², xy, y²`. Since the cone is two-dimensional away
from the vertex, it is not a manifold as a differential space, although it is homeomorphic to
`ℝ²`. -/
theorem finrank_cotangent_evenSmooth_vertex :
    Module.finrank ℝ (RingHom.ker evalVertex.toRingHom).Cotangent = 3 := by
  sorry

/-! ## Layer 3: invariant theory of compact groups -/

/-- A polynomial on `ℝⁿ` is **invariant** under a linear action `ρ` when its polynomial function
is. -/
def IsInvariantPoly {K : Type*} [Group K] {n : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (p : MvPolynomial (Fin n) ℝ) : Prop :=
  ∀ g x, MvPolynomial.eval ((ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) p = MvPolynomial.eval x p

/-- **Hilbert's finiteness theorem for compact groups** (§3.1; Pflaum, *Analytic and Geometric
Study of Stratified Spaces*, Theorem 4.4.2, p. 162): the invariant polynomials of a continuous
linear action of a compact group are generated by finitely many homogeneous invariants. -/
theorem exists_finset_isHomogeneous_generators_of_isInvariantPoly
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ)) :
    ∃ s : Finset (MvPolynomial (Fin n) ℝ),
      (∀ p ∈ s, (∃ d, p.IsHomogeneous d) ∧ IsInvariantPoly ρ p) ∧
        ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (s : Set (MvPolynomial (Fin n) ℝ)) := by
  sorry

/-- The **Hilbert map** `x ↦ (σ₁(x), …, σₖ(x))` of a family of polynomials (Conventions 7). The
theorems below hold for every finite family generating the invariant polynomials, homogeneous or
not; homogeneity is needed only inside the proofs. -/
def hilbertMap {n k : ℕ} (σ : Fin k → MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) : Fin k → ℝ :=
  fun i ↦ MvPolynomial.eval x (σ i)

/-- The action of `K` on `ℝⁿ` through a linear representation `ρ`, `g • x = ρ g *ᵥ x`. It is not
an instance, since `K` may act on `ℝⁿ` in other ways; its orbit relation is Mathlib's
`MulAction.orbitRel`. -/
abbrev linearAction {K : Type*} [Group K] {n : ℕ} (ρ : K →* GL (Fin n) ℝ) :
    MulAction K (Fin n → ℝ) :=
  MulAction.compHom (Fin n → ℝ) (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρ)

/-- Invariant polynomials are constant on orbits, so the Hilbert map descends to orbits. -/
theorem hilbertMap_eq_of_orbitRel {K : Type*} [Group K] {n k : ℕ} {ρ : K →* GL (Fin n) ℝ}
    {σ : Fin k → MvPolynomial (Fin n) ℝ} (hσ : ∀ i, IsInvariantPoly ρ (σ i)) {x y : Fin n → ℝ}
    (hxy : letI := linearAction ρ; MulAction.orbitRel K (Fin n → ℝ) x y) :
    hilbertMap σ x = hilbertMap σ y := by
  obtain ⟨g, rfl⟩ := hxy
  funext i
  exact hσ i g y

/-- **The Hilbert map separates orbits** (§3.2): if `σ` generates the invariant polynomials of a
continuous linear action of a compact group, two points have the same image exactly when they lie
in the same orbit. -/
theorem hilbertMap_eq_iff
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ))
    (x y : Fin n → ℝ) :
    hilbertMap σ x = hilbertMap σ y ↔
      letI := linearAction ρ; MulAction.orbitRel K (Fin n → ℝ) x y := by
  sorry

/-- **The Hilbert map is proper** (§3.2): the squared norm for an invariant inner product is a
polynomial in `σ`. -/
theorem isProperMap_hilbertMap
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ)) :
    IsProperMap (hilbertMap σ) := by
  sorry

/-- **The Hilbert map embeds the orbit space** (§3.2; Pflaum, Theorem 4.4.3, last assertion,
p. 163): the induced map from the orbit space, with its quotient topology, is a closed embedding
into `ℝᵏ`. -/
theorem isClosedEmbedding_hilbertMap_quotient
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ)) :
    letI := linearAction ρ
    Topology.IsClosedEmbedding
      (Quotient.lift (s := MulAction.orbitRel K (Fin n → ℝ)) (hilbertMap σ)
        fun _ _ h ↦ hilbertMap_eq_of_orbitRel hσ h) := by
  sorry

/-- **Schwarz's theorem** (§3.4; Schwarz, Topology 14 (1975); Field, *Dynamics and Symmetry*,
Theorem 6.6.1, p. 217): if `σ₁, …, σₖ` generate the invariant polynomials of a continuous linear
action of a compact group, every smooth invariant function is a smooth function of `σ`. -/
theorem exists_contDiff_eq_comp_hilbertMap
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ))
    (f : (Fin n → ℝ) → ℝ) (hf : ContDiff ℝ ∞ f)
    (hfK : ∀ g x, f ((ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) = f x) :
    ∃ F : (Fin k → ℝ) → ℝ, ContDiff ℝ ∞ F ∧ ∀ x, f x = F (hilbertMap σ x) := by
  sorry

/-- **Schwarz's theorem on invariant open sets** (§3.4; Field, *Dynamics and Symmetry*, Theorem
6.6.1, p. 217): a smooth invariant function on an invariant open set `U` is a smooth function of
`σ` on an open neighbourhood of `σ(U)`. The lift need not extend to all of `ℝᵏ`: for the sign
action on `ℝ ∖ {0}`, `1/x²` is `1/t` on `t > 0`. -/
theorem exists_contDiffOn_eq_comp_hilbertMap
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ))
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hUK : ∀ g, ∀ x ∈ U, (ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x ∈ U)
    (f : (Fin n → ℝ) → ℝ) (hf : ContDiffOn ℝ ∞ f U)
    (hfK : ∀ g, ∀ x ∈ U, f ((ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) = f x) :
    ∃ (W : Set (Fin k → ℝ)) (F : (Fin k → ℝ) → ℝ), IsOpen W ∧ hilbertMap σ '' U ⊆ W ∧
      ContDiffOn ℝ ∞ F W ∧ ∀ x ∈ U, f x = F (hilbertMap σ x) := by
  sorry

/-! ## Layer 3: the orbit space of a proper action -/

section OrbitSpace

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  {E' H' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {I' : ModelWithCorners ℝ E' H'} [I'.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H' M] [IsManifold I' ∞ M] [T2Space M]
  [SecondCountableTopology M] [MulAction G M] [smoothAction : ContMDiffSMul I I' ∞ G M]
  [ProperSMul G M]

include smoothAction in
/-- **The orbit space of a proper smooth action is a locally closed subcartesian space, locally
diffeomorphic to semialgebraic sets** (§3.5; Śniatycki, Proposition 4.3.1, p. 68, and Theorem
4.3.4, pp. 72–73): the functions whose pullbacks to `M` are smooth form a differential structure on
`M/G` for its quotient topology, which is Hausdorff and second countable, and every orbit has a
neighbourhood with a chart onto a locally closed semialgebraic subset of some `ℝⁿ`. The action
must be smooth, which the conclusion does not mention: for the continuous proper involution
`(x, y) ↦ (x, |x| − y)` of `ℝ²`, the smooth invariant functions do not separate orbits. -/
theorem exists_sikorskiSpace_orbitRel_quotient :
    ∃ D : SikorskiSpace (MulAction.orbitRel.Quotient G M),
      T2Space (MulAction.orbitRel.Quotient G M) ∧
      SecondCountableTopology (MulAction.orbitRel.Quotient G M) ∧
      (∀ f, f ∈ D.smooth ↔ ContMDiff I' 𝓘(ℝ) ∞ (f ∘ Quotient.mk (MulAction.orbitRel G M))) ∧
      ∀ x : MulAction.orbitRel.Quotient G M, ∃ U, IsOpen U ∧ x ∈ U ∧
        ∃ (n : ℕ) (e : U → Fin n → ℝ), SikorskiSpace.IsChart U e ∧
          IsLocallyClosed (Set.range e) ∧ TauCeti.IsSemialgebraic (Set.range e) := by
  sorry

end OrbitSpace

/-! ## Layer 4: singular symplectic reduction -/

section Reduction

open TauCeti

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {G : Type*} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  {E' H' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {I' : ModelWithCorners ℝ E' H'}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H' M] [IsManifold I' ∞ M]
  [BoundarylessManifold I' M] [T2Space M] [SecondCountableTopology M] [MulAction G M]
  [ContMDiffSMul I I' ∞ G M] [ProperSMul G M] {σ : SmoothTwoForm I' M}
  {μ : M → Module.Dual ℝ (GroupLieAlgebra I G)}

/-- **The singular reduced space is a locally closed subcartesian space whose smooth functions
are the reduced algebra** (§4.1; Arms–Cushman–Gotay, Proposition 2, pp. 39–40): for a proper
action with an equivariant momentum map of a smooth two-form `σ`, nondegenerate or not,
`M₀ = μ⁻¹(0)/G` carries a differential structure whose
smooth functions are Tau Ceti's `reducedSmoothFunctions 0`, and are exactly the functions that are
near each point induced by a smooth invariant function on `M`; `M₀` is Hausdorff and second
countable and has charts onto locally closed subsets of some `ℝⁿ`. -/
theorem exists_sikorskiSpace_reducedSmoothFunctions (h : σ.IsEquivariantMomentMap μ) :
    let Q := MulAction.orbitRel.Quotient G (h.orbitPreimageSubMulAction 0)
    ∃ D : SikorskiSpace Q, D.smooth = (h.reducedSmoothFunctions 0 : Set (Q → ℝ)) ∧
      (∀ f : Q → ℝ, f ∈ D.smooth ↔ ∀ q : Q, ∃ g : M → ℝ, ContMDiff I' 𝓘(ℝ) ∞ g ∧
        (∀ (a : G) x, g (a • x) = g x) ∧ ∀ᶠ r in 𝓝 q,
          ∀ z : h.orbitPreimageSubMulAction 0, Quotient.mk _ z = r → f r = g z) ∧
      T2Space Q ∧ SecondCountableTopology Q ∧
      ∀ x : Q, ∃ U, IsOpen U ∧ x ∈ U ∧ ∃ (n : ℕ) (e : U → Fin n → ℝ),
        SikorskiSpace.IsChart U e ∧ IsLocallyClosed (Set.range e) := by
  sorry

/-- **Casimirs of a singular reduced space are locally constant** (§4.5; Arms–Cushman–Gotay,
Theorem 2, p. 41): for a proper Hamiltonian action, a smooth function on `M₀ = μ⁻¹(0)/G` whose
reduced Poisson bracket with every smooth function vanishes is locally constant. The reduced
algebra and bracket are Tau Ceti's; the bracket is taken on the subalgebra of smooth functions,
since off it the unbundled `reducedPoissonBracket` is `0`. -/
theorem isLocallyConstant_of_reducedSmoothFunctionsPoissonBracket_eq_zero
    (h : σ.IsEquivariantMomentMap μ) (hσ : σ.IsSymplectic)
    (hσG : ∀ g : G, SmoothForm.mpullback (fun x : M ↦ g • x)
      (ContMDiffSMul.contMDiff_const_smul (I := I) g) σ = σ)
    (F : h.reducedSmoothFunctions 0)
    (hF : ∀ F' : h.reducedSmoothFunctions 0,
      h.reducedSmoothFunctionsPoissonBracket 0 hσ hσG F F' = 0) :
    IsLocallyConstant (F : MulAction.orbitRel.Quotient G (h.orbitPreimageSubMulAction 0) → ℝ) := by
  sorry

end Reduction

end TauCetiRoadmap.SingularPoissonGeometry
