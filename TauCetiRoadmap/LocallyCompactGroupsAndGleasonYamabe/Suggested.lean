module

public import Mathlib
public import TauCeti.Topology.Algebra.Group.NoSmallSubgroups

/-!
# Locally compact groups and the Gleason–Yamabe theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems and the deep results they rest on against the pinned Mathlib and Tau Ceti, each with
`sorry`, together with the few definitions their statements need, which have real bodies. Every
headline theorem of the README is statable at the pins and is stated here. Every other target,
with its API and its Checks, is specified in `README.md` only.

Metrics are passed as functions `d : G → G → ℝ` with the properties of `IsLeftInvariantMetric`,
not as instances, because one group carries several. The hypothesis that `G ⧸ G⁰` is compact is
written as the existence of a compact set meeting every coset of the identity component.
-/

@[expose] public section

namespace TauCetiRoadmap.LocallyCompactGroupsAndGleasonYamabe

open TauCeti
open scoped Manifold ContDiff Topology commutatorElement

/-! ## Layer 0: Lie groups among topological groups -/

/-- A topological group that carries the structure of a finite-dimensional real Lie group
inducing its topology (README 0.1). No countability or connectedness is assumed. -/
def IsLieTopologicalGroup (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (d : ℕ) (_ : ChartedSpace (EuclideanSpace ℝ (Fin d)) G),
    LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin d)) ∞ G

section Basic

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- **Local criterion** (README 0.1): a group with an open subgroup that is Lie is Lie. -/
theorem IsLieTopologicalGroup.of_openSubgroup (H : Subgroup G) (hH : IsOpen (H : Set G))
    (h : IsLieTopologicalGroup H) : IsLieTopologicalGroup G :=
  sorry

/-- A left-invariant metric inducing the topology of a group, as a function (README
Conventions). -/
structure IsLeftInvariantMetric (d : G → G → ℝ) : Prop where
  /-- The distance from a point to itself is zero. -/
  dist_self : ∀ g, d g g = 0
  /-- Points at distance zero are equal. -/
  eq_of_dist_eq_zero : ∀ g h, d g h = 0 → g = h
  /-- The distance is symmetric. -/
  dist_comm : ∀ g h, d g h = d h g
  /-- The triangle inequality. -/
  dist_triangle : ∀ g h k, d g k ≤ d g h + d h k
  /-- The distance is invariant under left translation. -/
  dist_mul_left : ∀ k g h, d (k * g) (k * h) = d g h
  /-- The balls around `1` form a basis of neighbourhoods of `1`. -/
  mem_nhds_one_iff : ∀ s : Set G, s ∈ 𝓝 (1 : G) ↔ ∃ ε > 0, {g | d g 1 < ε} ⊆ s

/-- **The Birkhoff–Kakutani theorem with invariance** (README 0.3). -/
theorem exists_leftInvariant_metric [T2Space G] [FirstCountableTopology G] :
    ∃ d : G → G → ℝ, IsLeftInvariantMetric d :=
  sorry

/-! ## Layers 1 and 2: Gleason metrics -/

/-- A weak Gleason metric with constant `C` (README 1.1): a left-invariant metric inducing the
topology with the escape property. -/
structure IsWeakGleasonMetric (d : G → G → ℝ) (C : ℝ) : Prop
    extends IsLeftInvariantMetric d where
  /-- The constant is positive. -/
  pos : 0 < C
  /-- The escape property. -/
  escape : ∀ (g : G) (n : ℕ), 1 ≤ n → n * d g 1 ≤ 1 / C → n * d g 1 / C ≤ d (g ^ n) 1

/-- A Gleason metric with constant `C` (README 1.1): a weak Gleason metric with the commutator
estimate. -/
structure IsGleasonMetric (d : G → G → ℝ) (C : ℝ) : Prop
    extends IsWeakGleasonMetric d C where
  /-- The commutator estimate. -/
  commutator : ∀ g h : G, d g 1 ≤ 1 / C → d h 1 ≤ 1 / C → d ⁅g, h⁆ 1 ≤ C * d g 1 * d h 1

/-- A group with a weak Gleason metric has no small subgroups (README 1.1). -/
theorem IsWeakGleasonMetric.hasNoSmallSubgroups {d : G → G → ℝ} {C : ℝ}
    (h : IsWeakGleasonMetric d C) : HasNoSmallSubgroups G :=
  sorry

/-- **Central extensions of Lie groups are Lie** (README 1.3; Tao, preliminary version,
Theorem 2.6.1). -/
theorem IsLieTopologicalGroup.of_central_extension [LocallyCompactSpace G] [T2Space G]
    (N : Subgroup G) [N.Normal] (hcent : N ≤ Subgroup.center G) (hN : IsClosed (N : Set G))
    (h₁ : IsLieTopologicalGroup N) (h₂ : IsLieTopologicalGroup (G ⧸ N)) :
    IsLieTopologicalGroup G :=
  sorry

/-- **A locally compact group with a Gleason metric is a Lie group** (README 1.3). -/
theorem IsLieTopologicalGroup.of_isGleasonMetric [LocallyCompactSpace G] {d : G → G → ℝ}
    {C : ℝ} (h : IsGleasonMetric d C) : IsLieTopologicalGroup G :=
  sorry

/-- **Every weak Gleason metric is a Gleason metric** after enlarging the constant (README 2.1;
Tao, preliminary version, Theorem 1.5.5). -/
theorem IsWeakGleasonMetric.exists_isGleasonMetric [LocallyCompactSpace G]
    {d : G → G → ℝ} {C : ℝ} (h : IsWeakGleasonMetric d C) :
    ∃ C' : ℝ, IsGleasonMetric d C' :=
  sorry

/-- **Groups with no small subgroups have weak Gleason metrics** (README 2.2; Tao, preliminary
version, Theorem 1.5.7). -/
theorem exists_isWeakGleasonMetric_of_hasNoSmallSubgroups [LocallyCompactSpace G] [T2Space G]
    (h : HasNoSmallSubgroups G) :
    ∃ (d : G → G → ℝ) (C : ℝ), IsWeakGleasonMetric d C :=
  sorry

/-- **A locally compact group is Lie if and only if it has no small subgroups**
(README 2.3). -/
theorem isLieTopologicalGroup_iff_hasNoSmallSubgroups [LocallyCompactSpace G] [T2Space G] :
    IsLieTopologicalGroup G ↔ HasNoSmallSubgroups G :=
  sorry

/-- **von Neumann's theorem** (README 2.3): a locally compact group with an injective
continuous homomorphism into a Lie group is Lie. -/
theorem IsLieTopologicalGroup.of_injective {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [LocallyCompactSpace H] [T2Space H] (hG : IsLieTopologicalGroup G)
    (f : H →* G) (hf : Continuous f) (hinj : Function.Injective f) :
    IsLieTopologicalGroup H :=
  sorry

/-- **Gleason's theorem on extensions** (README 2.3). -/
theorem IsLieTopologicalGroup.of_extension [LocallyCompactSpace G] [T2Space G]
    (N : Subgroup G) [N.Normal] (hN : IsClosed (N : Set G)) (h₁ : IsLieTopologicalGroup N)
    (h₂ : IsLieTopologicalGroup (G ⧸ N)) : IsLieTopologicalGroup G :=
  sorry

/-! ## Layer 3: the Gleason–Yamabe theorem -/

/-- The subgroup trapping property (README 3.2). -/
def HasSubgroupTrapping (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G),
    ((⨆ H ∈ {H : Subgroup G | (H : Set G) ⊆ V}, H : Subgroup G) : Set G) ⊆ U

/-- **Subgroup trapping gives quotients with no small subgroups** (README 3.2; Tao, preliminary
version, Proposition 1.5.12). -/
theorem exists_openSubgroup_quotient_hasNoSmallSubgroups [LocallyCompactSpace G] [T2Space G]
    (htrap : HasSubgroupTrapping G) {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ (G' : Subgroup G) (N : Subgroup G') (_ : N.Normal), IsOpen (G' : Set G) ∧
      IsCompact (N : Set G') ∧ (∀ n ∈ N, (n : G) ∈ U) ∧ HasNoSmallSubgroups (G' ⧸ N) :=
  sorry

/-- **Every locally compact first countable group has the subgroup trapping property**
(README 3.3; Tao, preliminary version, Proposition 1.5.13). -/
theorem hasSubgroupTrapping_of_locallyCompact [LocallyCompactSpace G] [T2Space G]
    [FirstCountableTopology G] : HasSubgroupTrapping G :=
  sorry

/-- **The Gleason–Yamabe theorem** (README 3.4, item 1). -/
theorem exists_openSubgroup_quotient_isLie [LocallyCompactSpace G] [T2Space G] {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) :
    ∃ (G' : Subgroup G) (K : Subgroup G') (_ : K.Normal), IsOpen (G' : Set G) ∧
      IsCompact (K : Set G') ∧ (∀ k ∈ K, (k : G) ∈ U) ∧ IsLieTopologicalGroup (G' ⧸ K) :=
  sorry

/-- **The Gleason–Yamabe theorem for almost connected groups** (README 3.4, item 2). -/
theorem exists_normal_quotient_isLie_of_almostConnected [LocallyCompactSpace G] [T2Space G]
    (hG : ∃ C : Set G, IsCompact C ∧
      ∀ g, ∃ c ∈ C, c⁻¹ * g ∈ Subgroup.connectedComponentOfOne G)
    {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ (K : Subgroup G) (_ : K.Normal), IsCompact (K : Set G) ∧ (K : Set G) ⊆ U ∧
      IsLieTopologicalGroup (G ⧸ K) :=
  sorry

/-- **Almost connected groups are inverse limits of Lie groups** (README 3.4, item 4): if
`G ⧸ G⁰` is compact, let `ι` be the set of compact normal subgroups `K` of `G` with `G ⧸ K` Lie.
The map `g ↦ (g K)_K` from `G` to the product of the quotients `G ⧸ K`, `K ∈ ι`, is a
topological embedding whose range is the set of families compatible with the projections
`G ⧸ K → G ⧸ L` for `K ≤ L`. -/
theorem isEmbedding_pi_quotient_of_almostConnected [LocallyCompactSpace G] [T2Space G]
    (hG : ∃ C : Set G, IsCompact C ∧
      ∀ g, ∃ c ∈ C, c⁻¹ * g ∈ Subgroup.connectedComponentOfOne G) :
    let ι := {K : Subgroup G //
      ∃ _ : K.Normal, IsCompact (K : Set G) ∧ IsLieTopologicalGroup (G ⧸ K)}
    Topology.IsEmbedding (fun (g : G) (K : ι) ↦ (g : G ⧸ (K : Subgroup G))) ∧
      Set.range (fun (g : G) (K : ι) ↦ (g : G ⧸ (K : Subgroup G))) =
        {x | ∀ (K L : ι) (h : (K : Subgroup G) ≤ L),
          Subgroup.quotientMapOfLE h (x K) = x L} :=
  sorry

/-! ## Layer 4: locally Euclidean groups and transitive actions -/

/-- **Hilbert's fifth problem** (README 4.1): a topological group that is locally Euclidean of
dimension `n` carries, for its own topology, a charted space structure over
`EuclideanSpace ℝ (Fin n)` for which it is a Lie group. -/
theorem exists_lieGroup_of_chartedSpace (n : ℕ) [ChartedSpace (EuclideanSpace ℝ (Fin n)) G] :
    ∃ _ : ChartedSpace (EuclideanSpace ℝ (Fin n)) G,
      LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ G :=
  sorry

/-- **Transitive actions on manifolds** (README 4.2). -/
theorem isLieTopologicalGroup_of_transitive_faithful [LocallyCompactSpace G] [T2Space G]
    [SigmaCompactSpace G] {M : Type*} [TopologicalSpace M] [T2Space M] [ConnectedSpace M]
    (n : ℕ) [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [MulAction G M] [ContinuousSMul G M]
    [MulAction.IsPretransitive G M] [FaithfulSMul G M] : IsLieTopologicalGroup G :=
  sorry

end Basic

end TauCetiRoadmap.LocallyCompactGroupsAndGleasonYamabe
