import Mathlib
import TauCeti.AlgebraicTopology.UniversalCover.LensSpace.Basic
import TauCeti.Geometry.Manifold.Haken
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.LocallyFlat.Bicollar
import TauCeti.LowDimTopology.Heegaard.Splitting
import TauCeti.LowDimTopology.JSJDecomposition
import TauCeti.LowDimTopology.SeifertFibration
import TauCeti.Topology.Homotopy.Isotopy.Basic
import TauCeti.Topology.Homotopy.Isotopy.MappingClassGroup.Ambient

/-!
# Characteristic submanifolds of three-manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states some of the
roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the two definitions they need, and it is read as suggested forms, never as an exhaustive
checklist.

The carriers are Tau Ceti's: closed `3`-manifolds as in `TauCeti.JSJTheorem` (a compact connected
orientable smooth `3`-manifold modelled on `EuclideanSpace ℝ (Fin 3)`), irreducibility
`TauCeti.IsSphereBoundsBall`, incompressibility `TauCeti.IsIncompressible` (an embedding injective
on `π₁`), local flatness `TauCeti.IsLocallyFlat`, bicollars `TauCeti.IsBicollared`, atoroidality
and peripheral tori `TauCeti.IsAtoroidal`, `TauCeti.IsPeripheralTorus`, JSJ decompositions
`TauCeti.IsJSJDecomposition`, whose pieces are the connected components of the complement of the
tori, Seifert fibrations `TauCeti.IsSeifertFibered`, closed Haken
manifolds `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`, ambient isotopies
`TauCeti.AmbientIsotopy` with the homeomorphisms modulo ambient isotopy
`TauCeti.AmbientMappingClassGroup`, Heegaard splittings `TauCeti.HeegaardSplitting` and lens spaces
`TauCeti.LensSpace`. No supplier roadmap's definitions are used.

Stated here: Waldhausen's isotopy theorem for homotopic incompressible surfaces in closed
manifolds (§2.1), the gluing lemma in its closed separating form (§3.1), the Kneser–Haken bound on
independent tori and its comparison with the number of JSJ tori (§3.2), the torus theorem for
closed Haken manifolds (§5.3), Scott's torus theorem (§5.4), the centralizer theorem for closed
Haken manifolds in the form of Aschenbrenner–Friedl–Wilton's Theorem 3.1 (§6.5), Johannson's
finiteness theorems for closed simple Haken manifolds (§7.3), Myers' theorem on excellent knots in
closed manifolds (§8.2) and Bonahon's uniqueness of genus-one Heegaard tori in lens spaces (§9.1).

The following headline theorems are not stated here, each for the reason given.
- The theorems about compact manifolds with nonempty boundary (the annulus theorem, the
  `I`-bundle theorem, the characteristic submanifold relative to the boundary with
  Calegari–Freedman–Walker's Definition 4.4, Johannson's homotopy equivalence theorem, the union
  of acylindrical caps of §3.3, Myers' theorem for `1`-manifolds with boundary). The boundary
  `(𝓡∂ 3).boundary M` of a manifold modelled on `EuclideanHalfSpace 3` is available, and a
  boundary component can be given as the image of a closed surface, so the hypothesis of the
  `I`-bundle theorem is expressible; its twisted conclusion needs an `I`-bundle carrier, which the
  pins lack, and the other theorems need properly embedded surfaces with boundary, boundary
  patterns, cut manifolds or regluing of `3`-manifolds along surfaces of higher genus, which the
  pins also lack.
- Johannson's finiteness of the manifolds with nonempty incompressible boundary that share a
  fundamental group (§7.2): the pins have no predicate for a boundary all of whose components are
  incompressible and not spheres, which would have to be encoded through every closed surface
  embedded in the boundary.
- The characteristic submanifold of a closed manifold, the enclosing theorem and the finite index
  of the mapping classes supported in the characteristic submanifold (§§6.1–6.3, 7.3): the pins
  have no Seifert fibred submanifold with its frontier, only Seifert fibred open subsets, and the
  last names the characteristic submanifold in its conclusion.
- Myers' anannularity clause: in the open complement of a knot there is no boundary for a
  properly embedded annulus to end on.
-/

noncomputable section

open Function Set Topology TauCeti
open scoped Manifold ContDiff

universe u

namespace TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

/-! ## Layer 2: product regions and `I`-bundles -/

/-- 2.1 **Waldhausen's isotopy theorem for surfaces**, closed case (Waldhausen, *On irreducible
3-manifolds which are sufficiently large*, §5): in a closed orientable irreducible `3`-manifold,
two homotopic bicollared incompressible embeddings of a closed connected surface with infinite
fundamental group have images carried onto each other by an ambient isotopy. -/
theorem exists_ambientIsotopy_image_eq_of_homotopic
    {M S : Type u} [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M] [Orientable (𝓡 3) M]
    [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S] [CompactSpace S]
    [ConnectedSpace S] (hM : IsSphereBoundsBall M)
    (hπ : ∃ s : S, Infinite (FundamentalGroup S s)) {f g : C(S, M)} (hfb : IsBicollared f)
    (hgb : IsBicollared g) (hf : IsIncompressible f) (hg : IsIncompressible g)
    (hfg : f.Homotopic g) :
    ∃ Φ : AmbientIsotopy M, Φ.final '' range f = range g := by
  sorry

/-! ## Layer 3: gluing and finiteness -/

/-- 3.1 **Gluing lemma** (Calegari–Freedman–Walker, Remark 3.21), closed separating case. A
bicollared closed connected surface with infinite fundamental group cutting a `3`-manifold `M`
into two pieces, each irreducible and each receiving the surface incompressibly, is
incompressible in `M`, and `M` is irreducible. -/
theorem isSphereBoundsBall_and_isIncompressible_of_separating
    {M S : Type u} [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S] [CompactSpace S]
    [ConnectedSpace S] (f : C(S, M)) (hf : IsBicollared f)
    (hπ : ∃ s : S, Infinite (FundamentalGroup S s)) (U V : Set M) (hU : IsOpen U)
    (hV : IsOpen V) (hUc : IsConnected U) (hVc : IsConnected V) (hUV : Disjoint U V)
    (hcover : U ∪ V = (range f)ᶜ) (hfU : ∀ s, f s ∈ closure U) (hfV : ∀ s, f s ∈ closure V)
    (hincU : IsIncompressible (⟨Set.codRestrict f _ hfU, f.continuous.codRestrict hfU⟩ :
      C(S, closure U)))
    (hincV : IsIncompressible (⟨Set.codRestrict f _ hfV, f.continuous.codRestrict hfV⟩ :
      C(S, closure V)))
    (hirrU : IsSphereBoundsBall U) (hirrV : IsSphereBoundsBall V) :
    IsSphereBoundsBall M ∧ IsIncompressible f := by
  sorry

section Tori

variable {M : Type u} [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
  [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M] [Orientable (𝓡 3) M]

/-- An **independent family of tori**: finitely many pairwise disjoint locally flat incompressible
tori, no two of which are carried onto each other by an ambient isotopy. -/
structure IsIndependentTorusFamily {n : ℕ} (T : Fin n → C(Circle × Circle, M)) : Prop where
  /-- Each torus is locally flat. -/
  isLocallyFlat (i : Fin n) : IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ (T i)
  /-- Each torus is incompressible. -/
  isIncompressible (i : Fin n) : IsIncompressible (T i)
  /-- The tori are pairwise disjoint. -/
  pairwise_disjoint : Pairwise (Disjoint on fun i ↦ range (T i))
  /-- No ambient isotopy carries one torus of the family onto another. -/
  not_isotopic : Pairwise fun i j ↦ ∀ Φ : AmbientIsotopy M, Φ.final '' range (T i) ≠ range (T j)

variable (M) in
/-- The **number of independent tori** `m(M)`, the first term of Calegari–Freedman–Walker's
complexity `c_S` (their Definition 4.20): the largest size of an independent family. It is
`sSup` of the set of sizes, which takes the junk value `0` on an unbounded set; on closed
orientable irreducible manifolds the set is bounded (`bddAbove_isIndependentTorusFamily`). -/
def independentTorusNumber : ℕ :=
  sSup {n | ∃ T : Fin n → C(Circle × Circle, M), IsIndependentTorusFamily T}

/-- 3.2 **Kneser–Haken bound** for tori: in a closed orientable irreducible `3`-manifold the sizes
of independent families of tori are bounded. -/
theorem bddAbove_isIndependentTorusFamily (hM : IsSphereBoundsBall M) :
    BddAbove {n | ∃ T : Fin n → C(Circle × Circle, M), IsIndependentTorusFamily T} := by
  sorry

/-- 3.2 The tori of a JSJ decomposition form an independent family, so their number `m'(M)` is at
most `m(M)`. -/
theorem card_le_independentTorusNumber (hM : IsSphereBoundsBall M) {n : ℕ}
    {T : Fin n → C(Circle × Circle, M)} (hT : IsJSJDecomposition T) :
    n ≤ independentTorusNumber M := by
  sorry

/-! ## Layer 5: the annulus and torus theorems -/

/-- 5.3 **Torus theorem for Haken manifolds**, closed case (Jaco–Shalen; Johannson; Feustel): a
closed orientable Haken `3`-manifold admitting a map of a torus that is injective on fundamental
groups contains a locally flat incompressible torus or is Seifert fibred. -/
theorem exists_isIncompressible_torus_or_isSeifertFibered
    (hM : IsPossiblyNonorientableClosedHakenThreeManifold M) (f : C(Circle × Circle, M))
    (hf : ∀ s, Injective (FundamentalGroup.map f s)) :
    (∃ S : C(Circle × Circle, M), IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ S ∧
        IsIncompressible S) ∨ IsSeifertFibered M := by
  sorry

/-- 5.4 **Scott's torus theorem**: if the fundamental group of a closed orientable irreducible
`3`-manifold contains `ℤ²`, the manifold contains a locally flat incompressible torus or its
fundamental group has a nontrivial cyclic normal subgroup. -/
theorem exists_isIncompressible_torus_or_cyclic_normal (hM : IsSphereBoundsBall M) (x : M)
    (h : ∃ H : Subgroup (FundamentalGroup M x), Nonempty (H ≃* Multiplicative (ℤ × ℤ))) :
    (∃ S : C(Circle × Circle, M), IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ S ∧
        IsIncompressible S) ∨
      ∃ N : Subgroup (FundamentalGroup M x), N.Normal ∧ IsCyclic N ∧ N ≠ ⊥ := by
  sorry

/-! ## Layer 6: the characteristic submanifold -/

/-- 6.5 **Centralizer theorem**, closed case (Jaco–Shalen; Aschenbrenner–Friedl–Wilton,
*3-manifold groups*, Theorem 3.1): in a closed orientable Haken `3`-manifold with JSJ tori `T`, the
centralizer of a nontrivial element `g` of `π₁`, when it is not cyclic, is the image of `π₁` of one
of the JSJ tori, or lies in the image of `π₁` of a Seifert fibred component of the complement of
the tori, in both cases up to the conjugation carried by the path `p` to the base point. -/
theorem centralizer_eq_jsjTorus_or_le_seifertPiece
    (hM : IsPossiblyNonorientableClosedHakenThreeManifold M) {n : ℕ}
    {T : Fin n → C(Circle × Circle, M)} (hT : IsJSJDecomposition T) {x : M}
    {g : FundamentalGroup M x} (hg : g ≠ 1) (hc : ¬ IsCyclic (Subgroup.centralizer {g})) :
    (∃ (i : Fin n) (t : Circle × Circle) (p : Path (T i t) x),
        Subgroup.centralizer {g} = ((FundamentalGroup.map (T i) t).range).map
          (FundamentalGroup.fundamentalGroupMulEquivOfPath p).toMonoidHom) ∨
      ∃ (U : TopologicalSpace.Opens M) (u : U),
        (U : Set M) = connectedComponentIn (⋃ i, range (T i))ᶜ u ∧ IsSeifertFibered U ∧
          ∃ p : Path (u : M) x, Subgroup.centralizer {g} ≤ ((FundamentalGroup.map
            (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, M)) u).range).map
            (FundamentalGroup.fundamentalGroupMulEquivOfPath p).toMonoidHom := by
  sorry

/-! ## Layer 7: Johannson's theorems -/

/-- 7.3 **Johannson's finiteness theorem**, closed case: a closed orientable Haken `3`-manifold
that is atoroidal and not Seifert fibred has finite outer automorphism group, that is, the inner
automorphisms have finite index in `MulAut π₁(M)`. -/
theorem finiteIndex_range_conj (hM : IsPossiblyNonorientableClosedHakenThreeManifold M)
    (hat : IsAtoroidal M) (hsf : ¬ IsSeifertFibered M) (x : M) :
    (MulAut.conj : FundamentalGroup M x →* MulAut (FundamentalGroup M x)).range.FiniteIndex := by
  sorry

/-- 7.3 **Johannson's finiteness of the mapping class group** of a simple Haken manifold, closed
case (Johannson, *On the mapping class group of simple 3-manifolds*): a closed orientable Haken
`3`-manifold that is atoroidal and not Seifert fibred has only finitely many homeomorphisms up to
ambient isotopy. -/
theorem finite_ambientMappingClassGroup
    (hM : IsPossiblyNonorientableClosedHakenThreeManifold M) (hat : IsAtoroidal M)
    (hsf : ¬ IsSeifertFibered M) : Finite (AmbientMappingClassGroup M) := by
  sorry

/-! ## Layer 8: excellent `1`-manifolds -/

/-- 8.2 **Myers' theorem** for knots in closed manifolds: every loop in a closed orientable
`3`-manifold is homotopic to a locally flat knot whose complement is irreducible and atoroidal
and whose peripheral torus is incompressible, the closed-manifold reading of an excellent knot
(the anannularity clause is not stated here). -/
theorem exists_homotopic_excellent_knot (K : C(Circle, M)) :
    ∃ K' : C(Circle, M), K'.Homotopic K ∧ IsLocallyFlat ℝ (EuclideanSpace ℝ (Fin 2)) K' ∧
      IsSphereBoundsBall ((range K')ᶜ : Set M) ∧ IsAtoroidal ((range K')ᶜ : Set M) ∧
      ∃ P : C(Circle × Circle, ((range K')ᶜ : Set M)), IsPeripheralTorus P ∧
        IsIncompressible P := by
  sorry

end Tori

/-! ## Layer 9: genus-one Heegaard splittings of lens spaces -/

/-- 9.1 **Bonahon's theorem**: any two genus-one Heegaard splittings of a three-dimensional lens
space `L(p; ℓ₀, ℓ₁)` have Heegaard tori carried onto each other by an ambient isotopy. For `p = 1`
this is the genus-one case of Waldhausen's theorem for `S³`. -/
theorem exists_ambientIsotopy_heegaardTorus (p : ℕ) [NeZero p] (ℓ : Fin 2 → (ZMod p)ˣ)
    (s s' : HeegaardSplitting (LensSpace p ℓ)) (hs : s.genus = 1) (hs' : s'.genus = 1) :
    ∃ Φ : AmbientIsotopy (LensSpace p ℓ),
      Φ.final '' (s.left ∩ s.right) = s'.left ∩ s'.right := by
  sorry

end TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds
