import Mathlib
import TauCeti.Topology.CWComplex.Classical.CWType
import TauCeti.Topology.CWComplex.Classical.FiniteCWType
import TauCeti.Geometry.Manifold.LocallyFlat.Annulus.Basic
import TauCeti.Geometry.Manifold.PLGroupoid.Map
import TauCeti.AlgebraicTopology.UniversalCover.LensSpace.Basic
import TauCeti.Topology.Homeomorph.CompactOpen

/-!
# Topological manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need.

A topological manifold is a Hausdorff, second countable space with a Mathlib `ChartedSpace` over
the model space of a model with corners, with no groupoid condition. A PL structure is a
`ChartedSpace` instance on the same topological space with `HasGroupoid` for Tau Ceti's
`TauCeti.PLGroupoid`, as in the README's Conventions.

The following headline theorems of the README are not stated here, each for want of a carrier at
the pins:

* the well-defined simple homotopy type of a compact manifold (README §7.2): there is no Whitehead
  group and no simple homotopy equivalence of CW complexes;
* topological handle decompositions in dimensions at least six (README §7.1): there is no carrier
  of topological handle decompositions;
* the topological s-cobordism theorem (README §7.3): there is no Whitehead torsion of an
  h-cobordism;
* `TOP/PL ≃ K(ℤ/2, 3)`, the criterion `ks(M) = 0` for a PL structure and the `H³(M; ℤ/2)`-torsor of
  PL structures (README §§5.1–5.3): there are no microbundles, no classifying map of the tangent
  bundle of a topological manifold, no `BPL` and no Kirby–Siebenmann class;
* `Γ₅ = Γ₆ = 0` and the smoothing of PL manifolds of dimension at most seven, unique up to isotopy
  in dimension at most six (README §6.2): the groups `Γ_n` are not defined, and there is no notion
  of a smooth structure Whitehead compatible with a PL one;
* the rational equivalence `BO → BTOP` and the topological invariance of rational Pontryagin
  classes (README §6.3): there are no Pontryagin classes of topological bundles or manifolds;
* topological transversality, normal bundles in codimension two and the Thom spectra `MSPL` and
  `MSTOP` (README §§8.1–8.3): there are no normal microbundles and no Thom spectra of topological
  bundles;
* the topological surgery exact sequence (README §9.2): there are no L-groups and no structure sets.

The local contractibility of the homeomorphism group of a compact manifold (README §3.3) is a
consequence of the Černavskii–Edwards–Kirby theorem of the roadmap FourManifolds, §3.4, and is not
a headline of this roadmap.

The torus and its standard PL structure are copied verbatim from the `Suggested.lean` of the
roadmap SurgeryTheory, which owns them.
-/

noncomputable section

open Set Metric TauCeti
open scoped Manifold

namespace TauCetiRoadmap.TopologicalManifolds

universe u

/-! ## Copied from SurgeryTheory

Owner: the roadmap SurgeryTheory, Layer 13, whose `Suggested.lean` declares them. -/

/-- The torus `Tⁿ = ℝⁿ/ℤⁿ`, as a topological space. -/
abbrev Torus (n : ℕ) : Type := Fin n → AddCircle (1 : ℝ)

/-- The boundaryless Euclidean model in dimension `n`. -/
abbrev EuclideanModel (n : ℕ) : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin n))
    (EuclideanSpace ℝ (Fin n)) :=
  𝓘(ℝ, EuclideanSpace ℝ (Fin n))

/-- The quotient map `ℝⁿ → Tⁿ`. A PL structure on `Tⁿ` for which this map is PL is the standard
one (SurgeryTheory §13.1): local inverses of the quotient map are then PL, being inverses of PL
homeomorphisms onto open subsets. -/
def torusQuotient (n : ℕ) : EuclideanSpace ℝ (Fin n) → Torus n :=
  fun x i => ((x i : ℝ) : AddCircle (1 : ℝ))

/-! ## Layer 2: homotopy type -/

/-- README §2.1. Every topological manifold, modelled on the model space of a model with corners on
a finite-dimensional real normed space (so with or without boundary), has CW type. The model with
corners `I` is not used in the conclusion; it constrains `H` to be a closed convex subset with
nonempty interior of `E`, which makes the charts Euclidean or half-space charts. -/
theorem cwType_of_chartedSpace {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {H : Type*} [TopologicalSpace H] (_I : ModelWithCorners ℝ E H)
    (M : Type u) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M] [ChartedSpace H M] :
    CWType M := by
  sorry

/-- README §7.2. Every compact topological manifold, in every dimension, has finite CW type. -/
theorem finiteCWType_of_chartedSpace {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {H : Type*} [TopologicalSpace H] (_I : ModelWithCorners ℝ E H)
    (M : Type u) [TopologicalSpace M] [T2Space M] [CompactSpace M] [ChartedSpace H M] :
    FiniteCWType M := by
  sorry

/-! ## Layer 4: stable homeomorphisms and the annulus theorem -/

/-- README §3.2. A homeomorphism of `ℝⁿ` is *stable* when it is a finite composite of
homeomorphisms each of which is the identity on a nonempty open set (FNOP, Definition 4.2). -/
def IsStableHomeomorph {n : ℕ} (h : EuclideanSpace ℝ (Fin n) ≃ₜ EuclideanSpace ℝ (Fin n)) :
    Prop :=
  ∃ l : List (EuclideanSpace ℝ (Fin n) ≃ₜ EuclideanSpace ℝ (Fin n)),
    (∀ g ∈ l, ∃ U : Set (EuclideanSpace ℝ (Fin n)), IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, g x = x) ∧
      l.foldr (fun g acc => g.trans acc) (Homeomorph.refl _) = h

/-- README §4.1, Kirby's stable homeomorphism theorem. For `n ≥ 5`, every homeomorphism of `ℝⁿ`
is stable or becomes stable after composing with the reflection in the hyperplane orthogonal to a
nonzero vector `v`; that is, every orientation-preserving homeomorphism is stable. The hypothesis
`v ≠ 0` is needed: for `v = 0` the reflection is the identity. -/
theorem isStableHomeomorph_or_trans_reflection {n : ℕ} (hn : 5 ≤ n)
    (v : EuclideanSpace ℝ (Fin n)) (hv : v ≠ 0)
    (h : EuclideanSpace ℝ (Fin n) ≃ₜ EuclideanSpace ℝ (Fin n)) :
    IsStableHomeomorph h ∨
      IsStableHomeomorph (h.trans ((ℝ ∙ v)ᗮ.reflection).toHomeomorph) := by
  sorry

/-- README §4.1. The annulus theorem for `n`-spheres in `ℝⁿ⁺¹` when `n + 1 ≥ 5`, in Tau Ceti's form;
the cases `n ≤ 2` are GeometricTopology's and `n = 3` is FourManifolds'. -/
theorem annulusConjecture_of_four_le {n : ℕ} (hn : 4 ≤ n) : AnnulusConjecture n := by
  sorry

/-- README §4.1. For `n ≥ 5`, `π₀ TOP(n) = ℤ/2`: the group `TOP(n)` of homeomorphisms of `ℝⁿ`
fixing the origin, with Tau Ceti's compact-open topology (on a map and its inverse), has exactly
two path components, the orientation-preserving and the orientation-reversing homeomorphisms. -/
theorem card_zerothHomotopy_top_eq_two {n : ℕ} (hn : 5 ≤ n) :
    Nat.card (ZerothHomotopy
      {h : EuclideanSpace ℝ (Fin n) ≃ₜ EuclideanSpace ℝ (Fin n) // h 0 = 0}) = 2 := by
  sorry

/-! ## Layer 5: fake tori -/

/-- README §5.4. For `n ≥ 5` there is a PL manifold homeomorphic to `Tⁿ` that is not PL homeomorphic
to `Tⁿ` with its standard PL structure, characterized as in SurgeryTheory by the hypothesis that
the quotient map `ℝⁿ → Tⁿ` is PL. So the Hauptvermutung fails. -/
theorem exists_homeomorph_torus_not_plHomeomorph {n : ℕ} (hn : 5 ≤ n)
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) (Torus n)]
    [HasGroupoid (Torus n) (PLGroupoid (EuclideanModel n))]
    (hstd : IsPLMap (EuclideanModel n) (EuclideanModel n) (torusQuotient n)) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin n)) M)
      (_ : HasGroupoid M (PLGroupoid (EuclideanModel n))),
      Nonempty (M ≃ₜ Torus n) ∧
        ∀ e : M ≃ₜ Torus n,
          ¬ (IsPLMap (EuclideanModel n) (EuclideanModel n) e ∧
            IsPLMap (EuclideanModel n) (EuclideanModel n) e.symm) := by
  sorry

/-! ## Layer 7: the Poincaré conjecture and lens spaces -/

/-- README §7.4. The topological Poincaré conjecture in dimensions at least five: the case `n ≥ 5`
of Mathlib's `proof_wanted` `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere`, with the same
hypotheses. -/
theorem nonempty_homeomorph_sphere_of_five_le (M : Type u) [TopologicalSpace M] [T2Space M]
    {n : ℕ} (hn : 5 ≤ n) [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (e : ContinuousMap.HomotopyEquiv M (sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1)) :
    Nonempty (M ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) := by
  sorry

/-- README §7.4. The smooth Poincaré conjecture in dimension five, from `Θ₅ = 0` (README §3.4). -/
theorem nonempty_diffeomorph_sphere_five (M : Type u) [TopologicalSpace M] [T2Space M] :
    ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere M 5 := by
  sorry

/-- README §7.5. Lens spaces of dimension `2k + 1 ≥ 5` are homeomorphic exactly when the
diffeomorphism criterion of GeometricTopologyPartII Layer 10 holds: there are a unit `a`, a
permutation `σ` and signs `ε j = ±1` with `ℓ' j = ε j * a * ℓ (σ j)` for every `j`. -/
theorem nonempty_lensSpace_homeomorph_iff {m : ℕ} [NeZero m] {k : ℕ} (hk : 2 ≤ k)
    (ℓ ℓ' : Fin (k + 1) → (ZMod m)ˣ) :
    Nonempty (LensSpace m ℓ ≃ₜ LensSpace m ℓ') ↔
      ∃ (a : (ZMod m)ˣ) (σ : Equiv.Perm (Fin (k + 1))) (ε : Fin (k + 1) → (ZMod m)ˣ),
        (∀ j, ε j = 1 ∨ ε j = -1) ∧ ∀ j, ℓ' j = ε j * a * ℓ (σ j) := by
  sorry

/-! ## Layer 9: closed manifolds without PL structures -/

/-- README §9.3. For every `n ≥ 6` there is a closed simply connected topological `n`-manifold
admitting no PL structure: no atlas of charts for its topology is PL compatible. -/
theorem exists_closed_simplyConnected_not_pl {n : ℕ} (hn : 6 ≤ n) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : T2Space M) (_ : CompactSpace M)
      (_ : SimplyConnectedSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin n)) M),
      ∀ c : ChartedSpace (EuclideanSpace ℝ (Fin n)) M,
        ¬ @HasGroupoid _ _ M _ c (PLGroupoid (EuclideanModel n)) := by
  sorry

end TauCetiRoadmap.TopologicalManifolds
