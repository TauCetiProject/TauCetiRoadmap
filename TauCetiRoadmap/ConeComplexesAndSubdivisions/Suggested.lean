module

import Mathlib
import TauCeti.Geometry.Toric.Algebraic.Cone.Sublattice
import TauCeti.Geometry.Toric.Algebraic.Fan.Subdivision.Basic
import TauCeti.Geometry.Toric.Algebraic.Regular

/-!
# Cone complexes, subdivisions and the Knudsen–Mumford–Waterman theorem for complexes: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions their statements need; the README carries every other target, its API and its
checks.

Every cell of a cone complex is presented here on the standard lattice `ℤ^r ⊆ ℝ^r`
(`stdLattice r`). A cone with integral structure on an abstract lattice is isomorphic to one so
presented by the choice of a basis of its lattice, and each statement below is invariant under
isomorphisms of cone complexes, so this presentation loses no generality.

The headline theorems, all statable at the pins and all stated below:

* `exists_regular_projective_subdivision` (README 8.2): every finite cone complex has a regular
  subdivision, projective over it, obtained by finitely many star subdivisions at lattice points,
  keeping every regular cell.
* `exists_projective_unimodular_dilation` (README 11.1, in the cone form of 9.1–9.3): the
  Knudsen–Mumford–Waterman theorem for lattice polytopal complexes.
* `exists_projective_semistable_subdivision` (README 11.2): the semistable form over the
  half-line.
* `exists_normalFan` (README 7.1–7.2): the normal fan of a nonempty full-dimensional
  rational-normal polyhedron, its support, and strict convexity of the negative of its support
  function.
-/

namespace TauCetiRoadmap.ConeComplexesAndSubdivisions

open TauCeti.Toric

noncomputable section

/-! ## Layer 0: Cones with integral structure -/

/-- The standard lattice `ℤ^r` in `ℝ^r`, the coordinatewise inclusion. -/
def stdLattice (r : ℕ) : (Fin r → ℤ) →+ (Fin r → ℝ) :=
  (Int.castAddHom ℝ).compLeft (Fin r)

/-- The standard lattice is an integral lattice: the standard basis of `ℤ^r` maps to the standard
basis of `ℝ^r`. -/
theorem isIntegralLattice_stdLattice (r : ℕ) : IsIntegralLattice (stdLattice r) :=
  isIntegralLattice_of_basis (Pi.basisFun ℤ (Fin r)) (Pi.basisFun ℝ (Fin r)) fun j ↦ by
    ext k
    simp [stdLattice, Pi.single_apply]

/-- The real-linear extension `ℝ^r → ℝ^s` of an additive map `ℤ^r → ℤ^s`. -/
def stdExtend {r s : ℕ} (f : (Fin r → ℤ) →+ (Fin s → ℤ)) : (Fin r → ℝ) →ₗ[ℝ] (Fin s → ℝ) :=
  (isIntegralLattice_stdLattice r).extend (stdLattice s) f

/-- A face morphism `(ℤ^r, σ) → (ℤ^s, σ')` of cones with integral structure (README 0.1): an
injective additive map whose real extension carries `σ` onto a face `τ` of `σ'`, and whose image is
the lattice `coneSublattice` of that face. -/
def IsFaceMorphism {r s : ℕ} (σ : PointedCone ℝ (Fin r → ℝ)) (σ' : PointedCone ℝ (Fin s → ℝ))
    (f : (Fin r → ℤ) →+ (Fin s → ℤ)) : Prop :=
  Function.Injective f ∧ (σ.map (stdExtend f)).IsFaceOf σ' ∧
    f.range = coneSublattice (stdLattice s) (σ.map (stdExtend f))

/-! ## Layer 1: Cone complexes -/

/-- A cone complex (README 1.1), its cells indexed by a partially ordered type `ι`: for each cell
`a` a toric cone `cone a` spanning `ℝ^(rank a)`; for each `a ≤ b` a face morphism
`face h : ℤ^(rank a) → ℤ^(rank b)`, the identity for `a = b` and compatible with composition; and
every face of every cell is the image of exactly one cell below it. The theorems below assume
that `ι` is finite. -/
structure ConeComplex (ι : Type*) [PartialOrder ι] where
  /-- The rank of the lattice of a cell. -/
  rank : ι → ℕ
  /-- The cone of a cell. -/
  cone : ∀ a, PointedCone ℝ (Fin (rank a) → ℝ)
  /-- The cone of a cell is lattice rational and salient. -/
  isToricCone : ∀ a, IsToricCone (stdLattice (rank a)) (cone a)
  /-- The cone of a cell spans its vector space. -/
  span_cone : ∀ a, Submodule.span ℝ (cone a : Set (Fin (rank a) → ℝ)) = ⊤
  /-- The face morphism of a pair of comparable cells. -/
  face : ∀ {a b : ι}, a ≤ b → (Fin (rank a) → ℤ) →+ (Fin (rank b) → ℤ)
  /-- The face morphism of a cell to itself is the identity. -/
  face_refl : ∀ a, face (le_refl a) = AddMonoidHom.id _
  /-- Face morphisms compose. -/
  face_trans : ∀ {a b c : ι} (hab : a ≤ b) (hbc : b ≤ c),
    face (hab.trans hbc) = (face hbc).comp (face hab)
  /-- The face morphisms are face morphisms of cones with integral structure. -/
  isFaceMorphism : ∀ {a b : ι} (h : a ≤ b), IsFaceMorphism (cone a) (cone b) (face h)
  /-- Every face of a cell is the image of exactly one cell below it. -/
  existsUnique_face : ∀ (b : ι) (τ : PointedCone ℝ (Fin (rank b) → ℝ)), τ.IsFaceOf (cone b) →
    ∃! a, ∃ h : a ≤ b, (cone a).map (stdExtend (face h)) = τ

namespace ConeComplex

/-- A slicing function on a cone complex (README 1.3): an integral linear function on each cell,
compatible with the face morphisms and positive at every nonzero lattice point of the cell. -/
structure SlicingFunction {ι : Type*} [PartialOrder ι] (K : ConeComplex ι) where
  /-- The integral linear function on a cell. -/
  toFun : ∀ a, (Fin (K.rank a) → ℤ) →+ ℤ
  /-- Compatibility with the face morphisms. -/
  comp_face : ∀ {a b : ι} (h : a ≤ b), (toFun b).comp (K.face h) = toFun a
  /-- Positivity at the nonzero lattice points of each cell. -/
  pos : ∀ a (n : Fin (K.rank a) → ℤ), n ≠ 0 → stdLattice (K.rank a) n ∈ K.cone a →
    0 < toFun a n

/-! ## Layer 2: Subdivisions and lattice alterations -/

/-- A subdivision of a cone complex (README 2.1): in every cell a fan subdividing the fan of faces
of the cell, compatible with the face morphisms: for `a ≤ b`, the cones of the fan of `b` lying in
the image of the cell `a` are exactly the images of the cones of the fan of `a`. -/
structure Subdivision {ι : Type*} [PartialOrder ι] (K : ConeComplex ι) where
  /-- The fan subdividing a cell. -/
  fan : ∀ a, Fan (stdLattice (K.rank a))
  /-- The fan of a cell subdivides the fan of faces of the cell. -/
  isSubdivision : ∀ a,
    (fan a).IsSubdivision (Fan.ofCone (isIntegralLattice_stdLattice (K.rank a)) (K.isToricCone a))
  /-- The fans agree along the face morphisms. -/
  compatible : ∀ {a b : ι} (h : a ≤ b),
    {C | C ∈ (fan b).cones ∧ C ≤ (K.cone a).map (stdExtend (K.face h))} =
      (fun C ↦ C.map (stdExtend (K.face h))) '' (fan a).cones

namespace Subdivision

/-- A subdivision is regular when every cone of every one of its fans is regular (README 2.1). -/
def IsRegular {ι : Type*} [PartialOrder ι] {K : ConeComplex ι} (S : K.Subdivision) : Prop :=
  ∀ a, (S.fan a).IsRegular

end Subdivision

end ConeComplex

/-! ## Layer 3: Multiplicity, box points and star subdivisions -/

/-- The cones of the star subdivision of a family of cones `Φ` at a point `x` (README 3.3): the
cones of `Φ` not containing `x`, and the cones `C + ℝ≥0 x` for the cones `C` of `Φ` not containing
`x` that lie in a cone of `Φ` containing `x`. -/
def starCones {V : Type*} [AddCommGroup V] [Module ℝ V] (Φ : Set (PointedCone ℝ V)) (x : V) :
    Set (PointedCone ℝ V) :=
  {C | C ∈ Φ ∧ x ∉ C} ∪
    {D | ∃ C ∈ Φ, x ∉ C ∧ (∃ E ∈ Φ, C ≤ E ∧ x ∈ E) ∧ D = C ⊔ PointedCone.hull ℝ {x}}

namespace ConeComplex.Subdivision

/-- `S'` is the star subdivision of the subdivision `S` at the lattice point `n` of the cell `τ`
(README 3.3): `n` is nonzero and lies in the relative interior of the cone of `τ` (the only face
of the cone containing it is the cone itself); in every cell `b ≥ τ` the fan of `S'` is the star
subdivision of the fan of `S` at the image of `n`, and in every other cell the two fans agree. -/
def IsStarSubdivisionAt {ι : Type*} [PartialOrder ι] {K : ConeComplex ι} (S S' : K.Subdivision)
    (τ : ι) (n : Fin (K.rank τ) → ℤ) : Prop :=
  n ≠ 0 ∧ stdLattice (K.rank τ) n ∈ K.cone τ ∧
    (∀ F : PointedCone ℝ (Fin (K.rank τ) → ℝ), F.IsFaceOf (K.cone τ) →
      stdLattice (K.rank τ) n ∈ F → F = K.cone τ) ∧
    ∀ b, (∀ h : τ ≤ b,
        (S'.fan b).cones = starCones (S.fan b).cones (stdLattice (K.rank b) (K.face h n))) ∧
      (¬ τ ≤ b → S'.fan b = S.fan b)

/-- `S` is obtained from the trivial subdivision of `K`, whose fans are the fans of faces of the
cells, by finitely many star subdivisions at lattice points (README 3.3 and 8.2). -/
def IsIteratedStarSubdivision {ι : Type*} [PartialOrder ι] {K : ConeComplex ι}
    (S : K.Subdivision) : Prop :=
  ∃ (k : ℕ) (T : Fin (k + 1) → K.Subdivision),
    (∀ a, ((T 0).fan a).cones = {C | C.IsFaceOf (K.cone a)}) ∧ T (Fin.last k) = S ∧
      ∀ j : Fin k, ∃ (τ : ι) (n : Fin (K.rank τ) → ℤ),
        (T j.castSucc).IsStarSubdivisionAt (T j.succ) τ n

/-! ## Layer 4: Convex conewise linear functions and projective subdivisions -/

/-- A subdivision `S` of `K` is projective over `K` (README 4.2, in the additive form of
strict convexity of README 4.1): there is a family of functions on the cells, compatible with
the face morphisms, agreeing on every cone of `S` with a linear form rational on the lattice,
convex on every cell, and additive on two points of a cell only when they lie in a common cone
of `S`. -/
def IsProjective {ι : Type*} [PartialOrder ι] {K : ConeComplex ι} (S : K.Subdivision) : Prop :=
  ∃ ψ : ∀ a, (Fin (K.rank a) → ℝ) → ℝ,
    (∀ {a b : ι} (h : a ≤ b), ∀ x ∈ K.cone a, ψ b (stdExtend (K.face h) x) = ψ a x) ∧
    (∀ a, ∀ C ∈ (S.fan a).cones, ∃ m : Module.Dual ℝ (Fin (K.rank a) → ℝ),
      (∀ n, ∃ q : ℚ, m (stdLattice (K.rank a) n) = q) ∧ ∀ x ∈ C, ψ a x = m x) ∧
    (∀ a, ConvexOn ℝ (K.cone a : Set (Fin (K.rank a) → ℝ)) (ψ a)) ∧
    (∀ a, ∀ x ∈ K.cone a, ∀ y ∈ K.cone a, ψ a (x + y) = ψ a x + ψ a y →
      ∃ C ∈ (S.fan a).cones, x ∈ C ∧ y ∈ C)

end ConeComplex.Subdivision

/-! ## Layer 7: Normal fans and support functions -/

/-- The rational-normal polyhedron `{u : b j ≤ ⟨u, i (n j)⟩ for all j}` in the dual space, cut out
by finitely many inequalities with integral normals `n j` and real offsets `b j` (README 7.1): a
rational-normal polyhedron in the sense of ScatteringDiagrams §1.1, whose offsets need not be
rational. -/
def rationalNormalPolyhedron {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    (i : N →+ V) {κ : Type*} (n : κ → N) (b : κ → ℝ) : Set (Module.Dual ℝ V) :=
  {u | ∀ j, b j ≤ u (i (n j))}

/-- The cone of the points `x` such that the linear form `⟨·, x⟩` attains its minimum over `P`
at `u` (README 7.1): for `u` in the relative interior of a face `F` of `P`, the cone of `F`. -/
def minimizingCone {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Set (Module.Dual ℝ V))
    (u : Module.Dual ℝ V) : PointedCone ℝ V :=
  PointedCone.dual (LinearMap.id : Module.Dual ℝ V →ₗ[ℝ] Module.Dual ℝ V) ((· - u) '' P)

/-- The function `h_P(x) = min_{u ∈ P} ⟨u, x⟩` (README 7.2). It is meaningful on the support of
the normal fan, where the minimum is attained; elsewhere the infimum of a set unbounded below is
`0` by convention. -/
def minPairing {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Set (Module.Dual ℝ V)) (x : V) :
    ℝ :=
  sInf ((fun u : Module.Dual ℝ V ↦ u x) '' P)

/-- **Normal fans** (README 7.1–7.2; Danilov §5.8 and §6.9). Let `P` be a nonempty
full-dimensional polyhedron in the dual of `V`, cut out by finitely many inequalities with
integral normals and real offsets. The cones `minimizingCone P u`, for `u ∈ P`, are the cones
of a fan, the normal fan of `P`; its support is the dual of the recession cone of `P`; and the negative of
`h_P = minPairing P` is strictly convex for it: for `x, y` in the support,
`h_P(x + y) = h_P(x) + h_P(y)` exactly when `x` and `y` lie in a common cone. -/
theorem exists_normalFan {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (hi : IsIntegralLattice i) {κ : Type*} [Finite κ] (n : κ → N) (b : κ → ℝ)
    (hne : (rationalNormalPolyhedron i n b).Nonempty)
    (hfull : affineSpan ℝ (rationalNormalPolyhedron i n b) = ⊤) :
    ∃ Φ : Fan i,
      Φ.cones = Set.range (fun u : rationalNormalPolyhedron i n b ↦
        minimizingCone (rationalNormalPolyhedron i n b) u) ∧
      Φ.support = (PointedCone.dual (LinearMap.id : Module.Dual ℝ V →ₗ[ℝ] Module.Dual ℝ V)
        {w | ∀ u ∈ rationalNormalPolyhedron i n b, u + w ∈ rationalNormalPolyhedron i n b} :
          Set V) ∧
      ∀ x ∈ Φ.support, ∀ y ∈ Φ.support,
        (minPairing (rationalNormalPolyhedron i n b) (x + y) =
            minPairing (rationalNormalPolyhedron i n b) x +
              minPairing (rationalNormalPolyhedron i n b) y ↔
          ∃ σ ∈ Φ.cones, x ∈ σ ∧ y ∈ σ) := by
  sorry

/-! ## Layer 8: Simplicial and regular projective subdivisions -/

/-- **Regular projective subdivisions** (README 8.2; Danilov §8.2 and Remark 8.3 for fans;
Kempf–Knudsen–Mumford–Saint-Donat, Chapter I §2). Every finite cone complex has a regular
subdivision that is projective over it, is obtained from it by finitely many star subdivisions
at lattice points, and keeps every regular cell. -/
theorem exists_regular_projective_subdivision {ι : Type*} [PartialOrder ι] [Finite ι]
    (K : ConeComplex ι) :
    ∃ S : K.Subdivision, S.IsRegular ∧ S.IsProjective ∧ S.IsIteratedStarSubdivision ∧
      ∀ a, IsRegularCone (stdLattice (K.rank a)) (K.cone a) → K.cone a ∈ (S.fan a).cones := by
  sorry

/-! ## Layer 9: Lattice polytopal complexes -/

/-- A cone `C ⊆ ℝ^r` is generated by a basis of its lattice in `{n : c ∣ ℓ n}` consisting of
vectors on which `ℓ` takes the value `c` (README 9.3 and 11.2): there are linearly independent
lattice vectors `v j` with `ℓ (v j) = c` that generate `C` as a cone and generate the group of the
lattice points `n` of the real span of `C` with `c ∣ ℓ n`. -/
def IsHeightBasisCone {r : ℕ} (ℓ : (Fin r → ℤ) →+ ℤ) (c : ℕ) (C : PointedCone ℝ (Fin r → ℝ)) :
    Prop :=
  ∃ (k : ℕ) (v : Fin k → Fin r → ℤ), LinearIndependent ℤ v ∧ (∀ j, ℓ (v j) = c) ∧
    C = PointedCone.hull ℝ (stdLattice r '' Set.range v) ∧
    (AddSubgroup.closure (Set.range v) : Set (Fin r → ℤ)) =
      {n | (c : ℤ) ∣ ℓ n ∧ stdLattice r n ∈ Submodule.span ℝ (C : Set (Fin r → ℝ))}

/-! ## Layer 11: The Knudsen–Mumford–Waterman theorem for complexes -/

/-- **The Knudsen–Mumford–Waterman theorem for lattice polytopal complexes** (README 11.1, in
the cone form of 9.1–9.3; Kempf–Knudsen–Mumford–Saint-Donat, Chapter III, Theorem 4.1). Let `ℓ`
be a slicing function on a finite cone complex taking the value `1` on every primitive ray
generator, so that the complex is the cone of the lattice polytopal complex of its slices at
height one. There is `c ≥ 1` such that for every `m ≥ 1` the dilation by `c m` has a projective
unimodular triangulation: a subdivision projective over the complex every cone of which is
generated by a basis of its lattice in `{n : c m ∣ ℓ n}` consisting of vectors of height `c m`. -/
theorem exists_projective_unimodular_dilation {ι : Type*} [PartialOrder ι] [Finite ι]
    (K : ConeComplex ι) (ℓ : K.SlicingFunction)
    (hℓ : ∀ a (ρ : ToricRay (K.cone a)) (n : Fin (K.rank a) → ℤ),
      IsPrimitiveGenerator (stdLattice (K.rank a)) ρ n → ℓ.toFun a n = 1) :
    ∃ c : ℕ, 0 < c ∧ ∀ m : ℕ, 0 < m → ∃ S : K.Subdivision, S.IsProjective ∧
      ∀ a, ∀ C ∈ (S.fan a).cones, IsHeightBasisCone (ℓ.toFun a) (c * m) C := by
  sorry

/-- **Semistable form over the half-line** (README 11.2; Karu, Definition 1.4 and the paragraph
after Conjecture 1.5). For every slicing function `ℓ` on a finite cone complex there are `c ≥ 1`
and a subdivision projective over the complex every cone of which is generated by a basis of its
lattice in `{n : c ∣ ℓ n}` consisting of vectors on which `ℓ` takes the value `c`. -/
theorem exists_projective_semistable_subdivision {ι : Type*} [PartialOrder ι] [Finite ι]
    (K : ConeComplex ι) (ℓ : K.SlicingFunction) :
    ∃ c : ℕ, 0 < c ∧ ∃ S : K.Subdivision, S.IsProjective ∧
      ∀ a, ∀ C ∈ (S.fan a).cones, IsHeightBasisCone (ℓ.toFun a) c C := by
  sorry

end

end TauCetiRoadmap.ConeComplexesAndSubdivisions
