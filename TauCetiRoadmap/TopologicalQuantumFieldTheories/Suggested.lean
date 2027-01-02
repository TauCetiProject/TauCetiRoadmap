import Mathlib
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Basic
import TauCeti.AlgebraicTopology.UniversalCover.LensSpace.Basic
import TauCeti.CategoryTheory.Groupoid.Mass.Basic
import TauCeti.Geometry.Manifold.Basic
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.GroupTheory.SurfaceGroup.Basic
import TauCeti.LowDimTopology.Heegaard.FundamentalGroup
import TauCeti.RepresentationTheory.CharacterTable.FrobeniusSchur.Basic

/-!
# Topological quantum field theories: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need.

Not statable at the pins:

- The bordism categories `Bord_n^O` and `Bord_n^SO` of Layer 1 and their dagger: composition is
  gluing of compact manifolds along collars of a union of boundary components (GeometricTopology
  §§1.1 and 1.3), well defined on classes of bordisms only by the independence of the glued
  manifold from the collars and the associativity of gluing. Tau Ceti has smooth collars
  (`TauCeti.nonempty_smoothCollar`) and the gluing of two manifolds along their whole boundaries
  (`TauCeti.BoundaryPushout`, `TauCeti.BoundaryPushout.isManifold`); neither library has gluing
  along a union of boundary components, its independence of the collars or its associativity.
  With the categories go the TQFT-level forms of Layers 2 and 3. Their content is stated here
  for an arbitrary rigid monoidal (for traces, symmetric) category `C`: a monoidal functor
  `F : C ⥤ ModuleCat k` plays the part of a TQFT and a map `dag` reversing morphisms the part of
  the dagger; a TQFT is the case `C = Bord_n`.
- The classifications of one- and two-dimensional TQFTs, oriented, unoriented and unitary
  (Layers 4–6): they are equivalences between groupoids of functors out of `Bord_1^SO`,
  `Bord_2^SO` and `Bord_2^O` and groupoids of algebraic data, and lack those categories.
- The Dijkgraaf–Witten theories `DW_G` as functors (Layer 8), with the identification of the
  two-dimensional `DW_G` with the centre of the group algebra (§§10.1–10.2), and the twisted
  theories `DW_{G,ω}` (Layer 9): they are functors out of `Bord_n^O` and `Bord_n^SO`, and the
  twisted theories also lack the integration lines of cocycles over relative fundamental cycles
  (Freed–Quinn, Appendix B), which are not at the pins. The untwisted finite gauge theory is stated
  here at the level of `G`-local systems (`FundamentalGroupoid X ⥤ SingleObj G`) and Tau Ceti's
  groupoid mass.

Unitary structures follow the README's design (§3.1): a positive-definite conjugate-symmetric
sesquilinear form on each `F(Y)`, carried as data beside the `ModuleCat` object rather than as an
`InnerProductSpace` instance.
-/

noncomputable section

open CategoryTheory MonoidalCategory Manifold Set Filter
open scoped Manifold ContDiff ComplexOrder

namespace TauCetiRoadmap.TopologicalQuantumFieldTheories

/-! ## Layer 1: bordism categories -/

/-- 1.7 The trace of an endomorphism in a rigid symmetric monoidal category. In `Bord_n` the trace
of `W : Y → Y` is the closed manifold obtained by gluing the two ends of `W`. -/
def catTrace {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C]
    [RigidCategory C] {Y : C} (f : Y ⟶ Y) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ Y Yᘁ ≫ (f ▷ Yᘁ) ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ

/-! ## Layer 2: TQFTs and their basic theory -/

/-- 2.1 The partition function of an endomorphism `M` of the unit under a monoidal functor
`F : C ⥤ ModuleCat k` (for `C = Bord_n`, of a closed `n`-manifold under a TQFT): transport `F(M)`
along the unit isomorphism `F(𝟙_ C) ≅ k` and evaluate at `1`. -/
def partition {C : Type*} [Category C] [MonoidalCategory C] {k : Type} [Field k]
    (F : C ⥤ ModuleCat.{0} k) [F.Monoidal] (M : 𝟙_ C ⟶ 𝟙_ C) : k :=
  (CategoryStruct.comp (Functor.Monoidal.εIso F).hom
    (CategoryStruct.comp (F.map M) (Functor.Monoidal.εIso F).inv)).hom (1 : k)

/-- 2.2 Every value of a monoidal functor from a rigid monoidal category to `k`-modules is finite
dimensional (Lurie, Proposition 1.1.8): the functor carries the exact pairing of `Y` and its dual
to an exact pairing in `ModuleCat k`, and an object of `ModuleCat k` with a dual is finite
dimensional (Tau Ceti's `ModuleCat.finite_projective_of_hasRightDual`). For `C = Bord_n` these
are the spaces of a TQFT. -/
theorem finiteDimensional_obj {C : Type*} [Category C] [MonoidalCategory C] [RigidCategory C]
    {k : Type} [Field k] (F : C ⥤ ModuleCat.{0} k) [F.Monoidal] (Y : C) :
    FiniteDimensional k (F.obj Y) := sorry

/-- 2.3 For a braided monoidal functor `F` from a rigid symmetric monoidal category to `k`-modules,
the partition function of the trace of the identity of `Y` is the dimension of `F(Y)`; for
`C = Bord_n` this is `Z(Y × S¹) = dim Z(Y)` (Atiyah, §2). -/
theorem partition_catTrace_id {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C]
    [RigidCategory C] {k : Type} [Field k] (F : C ⥤ ModuleCat.{0} k) [F.Braided] (Y : C) :
    partition F (catTrace (𝟙 Y)) = (Module.finrank k (F.obj Y) : k) := sorry

/-- 2.3 More generally the partition function of the trace of `W : Y ⟶ Y` is the trace of `F(W)`;
for `C = Bord_n` and a mapping cylinder this is the partition function of the mapping torus
(Atiyah, §2). -/
theorem partition_catTrace {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C]
    [RigidCategory C] {k : Type} [Field k] (F : C ⥤ ModuleCat.{0} k) [F.Braided] {Y : C}
    (W : Y ⟶ Y) :
    partition F (catTrace W) = LinearMap.trace k (F.obj Y) (F.map W).hom := sorry

/-- 2.5 A monoidal natural transformation between monoidal functors out of a rigid monoidal
category is an isomorphism, its inverse at `Y` being the transpose of its component at the dual
of `Y`; for `C = Bord_n`, morphisms of TQFTs are isomorphisms. -/
theorem isIso_of_monoidal {C : Type*} [Category C] [MonoidalCategory C] [RigidCategory C]
    {k : Type} [Field k] (F G : C ⥤ ModuleCat.{0} k) [F.Monoidal] [G.Monoidal] (α : F ⟶ G)
    [NatTrans.IsMonoidal α] : IsIso α := sorry

/-! ## Layer 3: unitary TQFTs -/

/-- 3.1 A unitary structure on a monoidal functor `F : C ⥤ ModuleCat 𝕜` (`𝕜 = ℝ` or `ℂ`) relative
to a map `dag` reversing morphisms of `C` (for `C = Bord_n`, the dagger `W ↦ W†`, and then `F` with
this structure is a unitary TQFT): a positive-definite conjugate-symmetric sesquilinear form on
every `F(Y)`, for which `F(dag W)` is adjoint to `F(W)` and the unit and tensor structure maps are
isometric. -/
structure UnitaryStructure {C : Type*} [Category C] [MonoidalCategory C] {𝕜 : Type} [RCLike 𝕜]
    (dag : ∀ {M N : C}, (M ⟶ N) → (N ⟶ M)) (F : C ⥤ ModuleCat.{0} 𝕜) [F.Monoidal] where
  /-- The form on `F(Y)`, conjugate-linear in the first argument. -/
  form : ∀ Y : C, F.obj Y →ₗ⋆[𝕜] F.obj Y →ₗ[𝕜] 𝕜
  conj_symm : ∀ (Y : C) (x y : F.obj Y), form Y y x = star (form Y x y)
  pos : ∀ (Y : C) (x : F.obj Y), x ≠ 0 → 0 < RCLike.re (form Y x x)
  adjoint : ∀ {M N : C} (W : M ⟶ N) (x : F.obj M) (y : F.obj N),
    form N ((F.map W).hom x) y = form M x ((F.map (dag W)).hom y)
  unit : ∀ a b : 𝕜, form (𝟙_ C) ((Functor.LaxMonoidal.ε F).hom a)
    ((Functor.LaxMonoidal.ε F).hom b) = star a * b
  tensor : ∀ (Y Y' : C) (x y : F.obj Y) (x' y' : F.obj Y'),
    form (Y ⊗ Y') ((Functor.LaxMonoidal.μ F Y Y').hom (x ⊗ₜ[𝕜] x'))
      ((Functor.LaxMonoidal.μ F Y Y').hom (y ⊗ₜ[𝕜] y')) = form Y x y * form Y' x' y'

/-- 3.2 For a monoidal functor with a unitary structure, the Gram matrix of partition functions
`partition F (A j ≫ dag (A i))` of finitely many `A_i : 𝟙_ C ⟶ S` is positive semidefinite; for
`C = Bord_n` it is the matrix `Z(A_j ∪_S Ā_i)` of bordisms `A_i : ∅ → S`. -/
theorem UnitaryStructure.posSemidef_partition {C : Type*} [Category C] [MonoidalCategory C]
    {𝕜 : Type} [RCLike 𝕜] {dag : ∀ {M N : C}, (M ⟶ N) → (N ⟶ M)} {F : C ⥤ ModuleCat.{0} 𝕜}
    [F.Monoidal] (h : UnitaryStructure dag F) {S : C} {m : ℕ} (A : Fin m → (𝟙_ C ⟶ S)) :
    (Matrix.of fun i j => partition F (A j ≫ dag (A i))).PosSemidef := sorry

/-! ## Layer 7: groupoid cardinality and local systems -/

/-- 7.2 The groupoid of `G`-local systems on `X`. -/
abbrev Loc (G : Type) [Group G] (X : Type) [TopologicalSpace X] : Type :=
  FundamentalGroupoid X ⥤ SingleObj G

/-- 7.2 Restriction of local systems along a continuous map. -/
def Loc.restrict (G : Type) [Group G] {S X : Type} [TopologicalSpace S] [TopologicalSpace X]
    (i : C(S, X)) : Loc G X ⥤ Loc G S :=
  (Functor.whiskeringLeft _ _ _).obj (FundamentalGroupoid.map i)

/-- 7.1 A groupoid is essentially finite when it has finitely many isomorphism classes and finite
automorphism groups; then `TauCeti.groupoidMass` is its groupoid cardinality. -/
def IsEssentiallyFinite (C : Type*) [Category C] : Prop :=
  Finite (Quotient (isIsomorphicSetoid C)) ∧ ∀ x : C, Finite (Aut x)

/-- 7.2 For a path-connected `X`, `|Loc_G(X)| = |Hom(π₁(X, x), G)| / |G|`. -/
theorem groupoidMass_loc (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X]
    [PathConnectedSpace X] (x : X) [Finite (FundamentalGroup X x →* G)] :
    TauCeti.groupoidMass (Loc G X) =
      (Nat.card (FundamentalGroup X x →* G) : ℚ) / Nat.card G := sorry

/-! ## Layer 8: untwisted Dijkgraaf–Witten theory -/

/-- 8.2 The relative partition function: the groupoid cardinality of the strict fibre of the
restriction `Loc_G(X) ⥤ Loc_G(S)` over `a`, that is, extensions of `a` counted with the inverse of
the number of their automorphisms restricting to the identity. -/
def relPartition (G : Type) [Group G] {S X : Type} [TopologicalSpace S] [TopologicalSpace X]
    (i : C(S, X)) (a : Loc G S) : ℚ :=
  TauCeti.groupoidMass ((Loc.restrict G i).Fiber a)

/-- 8.1 The state space of `Y`: real functions on isomorphism classes of `G`-local systems. -/
abbrev StateSpace (G : Type) [Group G] (Y : Type) [TopologicalSpace Y] : Type :=
  Quotient (isIsomorphicSetoid (Loc G Y)) → ℝ

/-- 8.1 The Dijkgraaf–Witten form `⟨χ_α, χ_β⟩ = δ_{αβ} / |Aut α|`. -/
def dwForm (G : Type) [Group G] (Y : Type) [TopologicalSpace Y] (f g : StateSpace G Y) : ℝ :=
  ∑ᶠ α : Quotient (isIsomorphicSetoid (Loc G Y)), f α * g α / Nat.card (Aut α.out)

/-- 8.4 The form is positive definite: the inner product of the real Dijkgraaf–Witten theory. -/
theorem dwForm_self_pos (G : Type) [Group G] (Y : Type) [TopologicalSpace Y]
    (hY : IsEssentiallyFinite (Loc G Y)) (f : StateSpace G Y) (hf : f ≠ 0) :
    0 < dwForm G Y f f := sorry

/-- 8.2 For an injective `i` (an end of a bordism), the relative partition function depends only
on the isomorphism class of the boundary local system: restriction along `i` is an isofibration,
an isomorphism on `S` extending by `1` off the image of `i`. -/
theorem relPartition_eq_of_iso (G : Type) [Group G] {S X : Type} [TopologicalSpace S]
    [TopologicalSpace X] (i : C(S, X)) (hi : Function.Injective i) {a b : Loc G S} (e : a ≅ b) :
    relPartition G i a = relPartition G i b := sorry

/-- 8.3 The gluing formula `Z_G(A ∪_S B) = ⟨Z_G(A), Z_G(B)⟩`, in its open-cover form: for an open
cover by the interiors of `A` and `B` (collar-thickened pieces of a glued manifold, §7.3), the
cardinality of `Loc_G(X)` is the Dijkgraaf–Witten pairing of the relative partition functions of
`A` and `B` along `A ∩ B`. -/
theorem groupoidMass_loc_eq_dwPairing (G : Type) [Group G] [Finite G] {X : Type}
    [TopologicalSpace X] (A B : Set X) (hCover : interior A ∪ interior B = univ)
    (hX : IsEssentiallyFinite (Loc G X)) (hA : IsEssentiallyFinite (Loc G A))
    (hB : IsEssentiallyFinite (Loc G B)) (hAB : IsEssentiallyFinite (Loc G (A ∩ B : Set X))) :
    TauCeti.groupoidMass (Loc G X) =
      ∑ᶠ α : Quotient (isIsomorphicSetoid (Loc G (A ∩ B : Set X))),
        relPartition G (ContinuousMap.inclusion inter_subset_left) α.out *
          relPartition G (ContinuousMap.inclusion inter_subset_right) α.out /
            Nat.card (Aut α.out) := sorry

/-- 8.5 For a space whose fundamental group is free of rank `g` (for example `#_g S¹ × S²`),
`Z_G = |G|^(g - 1)` (Calegari–Freedman–Walker, Lemma B.2). -/
theorem groupoidMass_loc_of_free (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X]
    [PathConnectedSpace X] (x : X) (g : ℕ)
    (e : FundamentalGroup X x ≃* FreeGroup (Fin g)) :
    TauCeti.groupoidMass (Loc G X) = (Nat.card G : ℚ) ^ (g : ℤ) / Nat.card G := sorry

/-! ## Layer 10: computations in dimensions two and three -/

/-- 10.1 The Frobenius–Mednykh formula `|Hom(π₁Σ_g, G)| = |G| Σ_χ (|G|/χ(1))^(2g − 2)`, the
exponent an integer, for the closed orientable surface group `π₁Σ_g` (Tau Ceti's
`TauCeti.SurfaceGroup.Orientable g 0`), a finite group `G` and a complete family of pairwise
non-isomorphic irreducible representations of `G` over an algebraically closed field of
characteristic zero (Freed–Quinn, (5.19); Mednykh). -/
theorem card_hom_surfaceGroup (G : Type) [Group G] [Finite G] (g : ℕ) (k : Type) [Field k]
    [IsAlgClosed k] [CharZero k] {ι : Type} [Fintype ι] {V : ι → Type}
    [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)] [∀ i, FiniteDimensional k (V i)]
    (ρ : ∀ i, Representation k G (V i)) [∀ i, (ρ i).IsIrreducible]
    (hind : Pairwise fun i j => IsEmpty ((ρ i).Equiv (ρ j)))
    (hcard : Nat.card ι = Nat.card (ConjClasses G)) :
    (Nat.card (TauCeti.SurfaceGroup.Orientable g 0 →* G) : ℚ) =
      Nat.card G * ∑ i, ((Nat.card G : ℚ) / Module.finrank k (V i)) ^ (2 * (g : ℤ) - 2) :=
  sorry

/-- 10.2 Mednykh's non-orientable formula `|Hom(π₁N_m, G)| = |G| Σ_χ ν(χ)^m (|G|/χ(1))^(m − 2)`,
the exponent an integer and `ν` the Frobenius–Schur indicator, for the group
`TauCeti.SurfaceGroup.Nonorientable m 0` of the closed surface with `m` crosscaps, under the
hypotheses of `card_hom_surfaceGroup`. -/
theorem card_hom_nonorientableSurfaceGroup (G : Type) [Group G] [Fintype G] (m : ℕ) (k : Type)
    [Field k] [IsAlgClosed k] [CharZero k] {ι : Type} [Fintype ι] {V : ι → Type}
    [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)] [∀ i, FiniteDimensional k (V i)]
    (ρ : ∀ i, Representation k G (V i)) [∀ i, (ρ i).IsIrreducible]
    (hind : Pairwise fun i j => IsEmpty ((ρ i).Equiv (ρ j)))
    (hcard : Nat.card ι = Nat.card (ConjClasses G)) :
    (Nat.card (TauCeti.SurfaceGroup.Nonorientable m 0 →* G) : k) =
      Nat.card G * ∑ i, TauCeti.Representation.frobeniusSchurIndicator (ρ i) ^ m *
        ((Nat.card G : k) / Module.finrank k (V i)) ^ ((m : ℤ) - 2) :=
  sorry

/-- 10.3 The lens space value `Z_G(L(p, q)) = |{x ∈ G : x^p = 1}| / |G|`, independent of `q`, for
the lens space `L(p, q)`, Tau Ceti's `TauCeti.LensSpace p ![1, q]`. -/
theorem groupoidMass_loc_lensSpace (G : Type) [Group G] [Finite G] (p : ℕ) [NeZero p]
    (q : (ZMod p)ˣ) :
    TauCeti.groupoidMass (Loc G (TauCeti.LensSpace p ![1, q])) =
      (Nat.card {x : G // x ^ p = 1} : ℚ) / Nat.card G := sorry

/-! ## Layer 11: applications to 3-manifolds -/

/-- 11.1 Separation by finite gauge theories: if `γ ∈ π₁(S)` dies in `A` but survives in a
residually finite `π₁(B)`, some finite group separates the relative partition functions. The local
system groupoids are essentially finite, as for compact manifolds (§7.2); the maps `i`, `j` need
not be injective. -/
theorem exists_relPartition_ne {S A B : Type} [TopologicalSpace S] [TopologicalSpace A]
    [TopologicalSpace B] (i : C(S, A)) (j : C(S, B))
    (hfin : ∀ (G : Type) [Group G] [Finite G], IsEssentiallyFinite (Loc G S) ∧
      IsEssentiallyFinite (Loc G A) ∧ IsEssentiallyFinite (Loc G B))
    (s : S) (γ : FundamentalGroup S s)
    (hA : FundamentalGroup.map i s γ = 1) (hB : FundamentalGroup.map j s γ ≠ 1)
    [Group.ResiduallyFinite (FundamentalGroup B (j s))] :
    ∃ (G : Type) (_ : Group G) (_ : Finite G) (a : Loc G S),
      relPartition G i a ≠ relPartition G j a := sorry

/-- 11.2 The Heegaard genus bound `Z_G(M) ≤ |G|^g(M) / |G|` for a closed 3-manifold, the exponent
an integer. -/
theorem groupoidMass_loc_le_heegaardGenus {E M : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] (hE : Module.finrank ℝ E = 3)
    [Nonempty (TauCeti.HeegaardSplitting M)] [PathConnectedSpace M] (x : M)
    [Group.FG (FundamentalGroup M x)] (G : Type) [Group G] [Finite G] :
    TauCeti.groupoidMass (Loc G M) ≤
      (Nat.card G : ℚ) ^ (TauCeti.heegaardGenus M : ℤ) / Nat.card G := sorry

/-- 11.4 The triangulation complexity `T(M)`: the least number of 3-simplices (faces with four
vertices) of a finite abstract simplicial complex whose realization is homeomorphic to `M`, and
`0` when there is none. -/
def triangulationComplexity (M : Type) [TopologicalSpace M] : ℕ :=
  sInf {t | ∃ (ι : Type) (K : AbstractSimplicialComplex ι), K.faces.Finite ∧
    {s | s ∈ K.faces ∧ s.card = 4}.ncard = t ∧
      Nonempty (AbstractSimplicialComplex.Realization K ≃ₜ M)}

/-- 11.4 Calegari–Freedman–Walker, Theorem B.1: there are a constant `c > 0` and closed connected
orientable irreducible smooth 3-manifolds `M₀, M₁, …`, each with the integral singular homology of
`S¹ × S²`, whose Heegaard genus exceeds `c` times their triangulation complexity, which tends to
infinity. Irreducibility is Tau Ceti's `TauCeti.IsSphereBoundsBall`. -/
theorem exists_heegaardGenus_gt_triangulationComplexity :
    ∃ c : ℝ, 0 < c ∧ ∃ (M : ℕ → Type) (_ : ∀ i, TopologicalSpace (M i))
      (_ : ∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 3)) (M i))
      (_ : ∀ i, Nonempty (TauCeti.HeegaardSplitting (M i))),
      (∀ i, IsManifold (𝓡 3) ∞ (M i)) ∧ (∀ i, TauCeti.IsClosedConnectedManifold 3 (M i)) ∧
      (∀ i, TauCeti.Orientable (𝓡 3) (M i)) ∧ (∀ i, TauCeti.IsSphereBoundsBall (M i)) ∧
      (∀ i n, Nonempty
        (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj
            (ModuleCat.of ℤ ℤ)).obj (TopCat.of (M i)) ≅
          ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj
            (ModuleCat.of ℤ ℤ)).obj
              (TopCat.of (Circle × Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))) ∧
      (∀ i, c * triangulationComplexity (M i) < TauCeti.heegaardGenus (M i)) ∧
      Tendsto (fun i => triangulationComplexity (M i)) atTop atTop := sorry

end TauCetiRoadmap.TopologicalQuantumFieldTheories
