import Mathlib
import TauCeti.GroupTheory.ConedOffCayleyGraph
import TauCeti.GroupTheory.RelativelyFinitelyPresented
import TauCeti.GroupTheory.TrivialIntersection
import TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested

/-!
# Relatively hyperbolic groups and Dehn filling: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. This file gives
suggested forms of some of its definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; it is not an exhaustive checklist of the README's targets.
Every definition has a real body.

Vocabulary owned elsewhere:

* CoarseGeometryOfGroupsDictionary (on main) is imported: `IsHyperbolicWith`, `IsQuasiconvex`,
  `IsConvergenceAction`, `IsParabolicPoint`. Its §§6.1–6.2 (fine graphs, relative hyperbolicity
  in graph and family form) have no Lean form there; they are written below from its README, in
  the form it describes, in a marked section.
* GromovHyperbolicGroups (open pull request #7168) and ResidualFinitenessAndSubgroupSeparability
  (open pull request #7164) are not imported; the few definitions used here are copied verbatim
  in marked sections whose docstrings name the owner.
* CATZeroCubeComplexes, which is not on main, owns bounded packing; its definition
  is copied verbatim in a marked section.

New here: peripheral structures as finite families with possibly finite members
(`IsRelativelyHyperbolic`, README 2.1), the cusped space (README 3.2), fillings and
`H`-fillings (README 1.3), relative quasiconvexity in Osin's form (README 6.1) and full relative
quasiconvexity (README 6.3).
-/

noncomputable section

open Set

universe u

namespace TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling

open TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

/-! ## Copied from CoarseGeometryOfGroupsDictionary §§6.1–6.2 (README form) -/

section Dictionary

/-- CoarseGeometryOfGroupsDictionary §6.1: a simple graph is *fine* if every edge lies in only
finitely many cycles of each length (counted as closed walks with a base point, which changes
no finiteness). -/
def IsFineGraph {V : Type*} (K : SimpleGraph V) : Prop :=
  ∀ e ∈ K.edgeSet, ∀ n : ℕ,
    {c : Σ v : V, K.Walk v v | c.2.IsCycle ∧ c.2.length = n ∧ e ∈ c.2.edges}.Finite

/-- The graph distance of a connected simple graph, as a pseudometric on its vertex type. A
definition, never an instance. -/
@[instance_reducible]
def graphPseudoMetricSpace {V : Type*} (K : SimpleGraph V) (hK : K.Connected) :
    PseudoMetricSpace V where
  dist x y := K.dist x y
  dist_self x := by simp
  dist_comm x y := by rw [SimpleGraph.dist_comm]
  dist_triangle x y z := by exact_mod_cast hK.dist_triangle

/-- CoarseGeometryOfGroupsDictionary §§3.1 and 6.2: a simple graph is hyperbolic with constant
`δ` if it is connected and its vertex set with the graph distance satisfies the Dictionary's
`IsHyperbolicWith`. -/
def IsHyperbolicGraph {V : Type*} (K : SimpleGraph V) (δ : ℝ) : Prop :=
  ∃ hK : K.Connected,
    letI := graphPseudoMetricSpace K hK
    IsHyperbolicWith V δ

/-- CoarseGeometryOfGroupsDictionary §6.2, graph form (Bow12, Definition 2): `G` acts by graph
automorphisms on a connected, fine, Gromov hyperbolic simple graph with finitely many orbits of
edges and finite edge stabilisers, and `𝒬` is the set of infinite vertex stabilisers. -/
def IsRelHypGraphForm (G : Type u) [Group G] (𝒬 : Set (Subgroup G)) : Prop :=
  ∃ (V : Type u) (_ : MulAction G V) (K : SimpleGraph V),
    K.Connected ∧ (∀ (g : G) (x y : V), K.Adj (g • x) (g • y) ↔ K.Adj x y) ∧ IsFineGraph K ∧
    (∃ δ : ℝ, IsHyperbolicGraph K δ) ∧
    (∃ F : Finset (Sym2 V), ∀ e ∈ K.edgeSet, ∃ g : G, ∃ f ∈ F, Sym2.map (g • ·) f = e) ∧
    (∀ e ∈ K.edgeSet, {g : G | Sym2.map (g • ·) e = e}.Finite) ∧
    𝒬 = {H | ∃ v : V, H = MulAction.stabilizer G v ∧ (H : Set G).Infinite}

/-- CoarseGeometryOfGroupsDictionary §6.2, family form: the members are pairwise non-conjugate and
`G` is hyperbolic relative to the set of all their conjugates. -/
def IsRelHypFamily (G : Type u) [Group G] {κ : Type*} (Q : κ → Subgroup G) : Prop :=
  (∀ i j (g : G), (Q i).map (MulAut.conj g).toMonoidHom = Q j → i = j) ∧
    IsRelHypGraphForm G {H | ∃ i g, H = (Q i).map (MulAut.conj g).toMonoidHom}

end Dictionary

/-! ## Copied from GromovHyperbolicGroups (open pull request #7168) -/

section GromovHyperbolicGroups

/-- GromovHyperbolicGroups (PR #7168) Conventions: hyperbolicity of the word metric of a
generating family, the body of `Group.Generators.IsHyperbolicWith` in mathlib4#44339. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  letI := P.normedGroup
  IsHyperbolicWith G δ

/-- GromovHyperbolicGroups (PR #7168) Conventions: a hyperbolic group, the class
`Group.IsHyperbolic` of mathlib4#44339. -/
class IsHyperbolicGroup (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWithGenerators :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), IsHyperbolicWithGenerators P δ

/-- GromovHyperbolicGroups (PR #7168) §9.1: `H` is almost malnormal if `H ∩ gHg⁻¹` is finite
for `g ∉ H`. -/
def IsAlmostMalnormal {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  ∀ g : G, g ∉ H → Finite ↥(H ⊓ H.map (MulAut.conj g).toMonoidHom)

open scoped Classical in
/-- GromovHyperbolicGroups (PR #7168) §9.1: the height of `H` (GMRS, Definition 0.2). -/
def height {G : Type*} [Group G] (H : Subgroup G) : ℕ∞ :=
  if Finite H then 0 else
    ⨆ (n : ℕ) (g : Fin n → G) (_ : Pairwise fun i j => (g i)⁻¹ * g j ∉ H)
      (_ : Infinite ↥(⨅ i, H.map (MulAut.conj (g i)).toMonoidHom)), (n : ℕ∞)

end GromovHyperbolicGroups

/-! ## Copied from ResidualFinitenessAndSubgroupSeparability (open pull request #7164) -/

section ResidualFiniteness

open Topology Pointwise

/-- ResidualFinitenessAndSubgroupSeparability (PR #7164) §1.1: the profinite topology, generated
by the left cosets of the finite-index subgroups. A definition, never an instance. -/
@[instance_reducible]
def profiniteTopology (G : Type*) [Group G] : TopologicalSpace G :=
  TopologicalSpace.generateFrom
    {S | ∃ (K : Subgroup G) (g : G), K.FiniteIndex ∧ S = g • (K : Set G)}

/-- ResidualFinitenessAndSubgroupSeparability (PR #7164) §1.2: a subset is separable when it is
closed in the profinite topology. -/
def IsSeparable {G : Type*} [Group G] (S : Set G) : Prop := IsClosed[profiniteTopology G] S

/-- ResidualFinitenessAndSubgroupSeparability (PR #7164) §1.2: a subgroup is separable when its
carrier is. The body names this file's copy of `IsSeparable` in place of the original's. -/
def _root_.Subgroup.IsSeparable {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling.IsSeparable (H : Set G)

/-- ResidualFinitenessAndSubgroupSeparability (PR #7164) §1.5: a group is LERF when every finitely
generated subgroup is separable. -/
def IsLERF (G : Type*) [Group G] : Prop := ∀ H : Subgroup G, H.FG → H.IsSeparable

end ResidualFiniteness

/-! ## Layer 1: peripheral structures and fillings -/

section Layer1

variable {G : Type u} [Group G] {ι : Type*}

/-- README 1.1: an element is *parabolic* for the peripheral structure `P` if it is conjugate
into some `P i`. -/
def IsParabolicElement (P : ι → Subgroup G) (g : G) : Prop :=
  ∃ i, ∃ x : G, x * g * x⁻¹ ∈ P i

/-- README 1.1: a finite generating set `S` of `G` is *compatible* with `P` if `S ∩ P i`
generates `P i` for every `i`. -/
def IsCompatibleGenerating (S : Set G) (P : ι → Subgroup G) : Prop :=
  S.Finite ∧ Subgroup.closure S = ⊤ ∧
    ∀ i, Subgroup.closure ((↑) ⁻¹' S : Set (P i)) = ⊤

/-- README 1.3: the filling kernel `K(N) = ⟪⋃ N i⟫` of a family of filling kernels. -/
def fillingKernel (N : ι → Subgroup G) : Subgroup G :=
  Subgroup.normalClosure (⋃ i, (N i : Set G))

instance (N : ι → Subgroup G) : (fillingKernel N).Normal :=
  inferInstanceAs (Subgroup.normalClosure _).Normal

/-- README 1.3: `N` is a family of filling kernels for `P`: `N i` is a normal subgroup of `P i`. -/
def IsFillingKernels (P N : ι → Subgroup G) : Prop :=
  ∀ i, N i ≤ P i ∧ ((N i).subgroupOf (P i)).Normal

/-- README 1.3: a filling avoids the finite set `B` of nontrivial elements if no filling kernel
meets `B`. A statement holds *for all sufficiently long fillings* if it holds for all fillings
avoiding some such `B` (AGM16, Definition 7.1). -/
def AvoidsSet (N : ι → Subgroup G) (B : Finset G) : Prop :=
  ∀ i, Disjoint (N i : Set G) (B : Set G)

/-- README 1.3: an `H`-filling (AGM16, Definition 7.9; the form valid with torsion, MMP10
Appendix B): whenever `gP_ig⁻¹ ∩ H` is infinite, `gN_ig⁻¹ ⊆ H`. -/
def IsHFilling (P N : ι → Subgroup G) (H : Subgroup G) : Prop :=
  ∀ i (g : G), (((P i).map (MulAut.conj g).toMonoidHom ⊓ H : Subgroup G) : Set G).Infinite →
    (N i).map (MulAut.conj g).toMonoidHom ≤ H

end Layer1

/-! ## Layers 2–3: relative hyperbolicity and the cusped space -/

section Layer3

variable {G : Type u} [Group G] {ι : Type u}

/-- README 2.1: `(G, P)` is *relatively hyperbolic*: `G` is finitely generated, the index
type is finite, and `G` is hyperbolic relative to the subfamily of infinite members in the
Dictionary's family form. Finite members are arbitrary (Agol, Proposition A.22 and Remark A.23). -/
def IsRelativelyHyperbolic (G : Type u) [Group G] {ι : Type u} (P : ι → Subgroup G) : Prop :=
  Group.FG G ∧ Finite ι ∧
    IsRelHypFamily G (fun i : {i : ι // (P i : Set G).Infinite} => P i)

open scoped Classical in
/-- README 3.2: the length of `g ∈ H` in the word metric of `H` for the generators `S ∩ H`, the
graph distance from `1` in the Cayley graph of `H`; `0` off `H`. -/
def peripheralLength (S : Set G) (H : Subgroup G) (g : G) : ℕ :=
  if h : g ∈ H then (SimpleGraph.mulCayley ((↑) ⁻¹' S : Set H)).dist 1 ⟨g, h⟩ else 0

/-- README 3.2: vertices of the cusped space: the elements of `G`, and for each `i`, `x ∈ G` and
`k : ℕ` the vertex at depth `k + 1` above `x` in the horoball over the coset `xP_i`. -/
abbrev CuspedVertex (G ι : Type u) := G ⊕ (ι × G × ℕ)

/-- README 3.2: the cusped space `X(G, P, S)` of Groves–Manning (GM08, Definition 3.12; AGM09,
Definition 1.5), as a simple graph: the Cayley graph of `S`, vertical edges from `x` to depth `1`
and from depth `k` to depth `k + 1`, and horizontal edges at depth `k ≥ 1` between points of one
coset of `P i` at `S ∩ P_i`-distance at most `2^k`. -/
def cuspedSpace (S : Set G) (P : ι → Subgroup G) : SimpleGraph (CuspedVertex G ι) :=
  SimpleGraph.fromRel fun a b =>
    match a, b with
    | .inl x, .inl y => x⁻¹ * y ∈ S
    | .inl x, .inr (_, y, k) => x = y ∧ k = 0
    | .inr (i, x, k), .inr (j, y, l) =>
        i = j ∧ ((x = y ∧ l = k + 1) ∨
          (k = l ∧ x⁻¹ * y ∈ P i ∧ 0 < peripheralLength S (P i) (x⁻¹ * y) ∧
            peripheralLength S (P i) (x⁻¹ * y) ≤ 2 ^ (k + 1)))
    | _, _ => False

/-- README 3.3 (GM08, Theorem 3.25; Hruska, Theorem 5.1; Agol, Proposition A.22): for a finitely
generated group with a finite family and a finite compatible generating set, `(G, P)` is
relatively hyperbolic if and only if its cusped space is Gromov hyperbolic. -/
theorem isRelativelyHyperbolic_iff_cuspedSpace [Group.FG G] [Finite ι] {P : ι → Subgroup G}
    {S : Set G} (hS : IsCompatibleGenerating S P) :
    IsRelativelyHyperbolic G P ↔ ∃ δ : ℝ, IsHyperbolicGraph (cuspedSpace S P) δ := sorry

/-- README 3.2: the cusped space of a compatible generating set is connected. -/
theorem cuspedSpace_connected {P : ι → Subgroup G} {S : Set G}
    (hS : IsCompatibleGenerating S P) : (cuspedSpace S P).Connected := sorry

end Layer3

/-! ## Layer 5: elements, subgroups and the absolute case -/

section Layer5

variable {G : Type u} [Group G] {ι : Type u}

/-- README 5.1 (Osin, Proposition 2.36): the infinite peripheral subgroups form an almost
malnormal family. -/
theorem IsRelativelyHyperbolic.finite_inf_conj {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) (i j : ι) (g : G) (hij : i ≠ j ∨ g ∉ P i) :
    Finite ↥(P i ⊓ (P j).map (MulAut.conj g).toMonoidHom) := sorry

/-- README 5.2 (AGM16, Theorem 2.6; Bow12, Theorem 7.11; Osin): a hyperbolic group is hyperbolic
relative to a finite family of subgroups exactly when the family is an almost malnormal family
of quasiconvex subgroups. The almost malnormal clause is stated for the family: `P i ∩ gP_jg⁻¹`
is finite unless `i = j` and `g ∈ P i`. -/
theorem isRelativelyHyperbolic_iff_of_isHyperbolicGroup [IsHyperbolicGroup G] [Finite ι]
    {n : ℕ} (Q : Group.Generators G (Fin n)) (P : ι → Subgroup G) :
    IsRelativelyHyperbolic G P ↔
      (∀ i, ∃ K : ℝ, IsQuasiconvex Q (P i) K) ∧
        ∀ i j (g : G), (i ≠ j ∨ g ∉ P i) →
          Finite ↥(P i ⊓ (P j).map (MulAut.conj g).toMonoidHom) := sorry

/-- README 5.2 (Osin, Corollary 2.41): a finitely generated group hyperbolic
relative to hyperbolic subgroups is hyperbolic. -/
theorem isHyperbolicGroup_of_isRelativelyHyperbolic {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) (hyp : ∀ i, IsHyperbolicGroup (P i)) :
    IsHyperbolicGroup G := sorry

end Layer5

/-! ## Layer 6: relative quasiconvexity -/

section Layer6

variable {G : Type u} [Group G] {ι : Type u}

/-- README 2.3: the relative Cayley graph `Γ(G, S ⊔ ⋃ P)`. -/
def relCayleyGraph (S : Set G) (P : ι → Subgroup G) : SimpleGraph G :=
  SimpleGraph.mulCayley (S ∪ ⋃ i, (P i : Set G))

/-- README 6.1: `H` is `λ`-relatively quasiconvex for the finite generating set `S` (Osin,
Definition 4.9; AGM16, Definition 7.3): every vertex of every geodesic of the relative Cayley
graph between points of `H` is within `S`-distance `λ` of `H`. -/
def IsRelQuasiconvexWith (S : Set G) (P : ι → Subgroup G) (H : Subgroup G) (lam : ℕ) : Prop :=
  ∀ ⦃a b : G⦄, a ∈ H → b ∈ H → ∀ w : (relCayleyGraph S P).Walk a b,
    w.length = (relCayleyGraph S P).dist a b →
      ∀ v ∈ w.support, ∃ h ∈ H, (SimpleGraph.mulCayley S).dist v h ≤ lam

/-- README 6.1: relative quasiconvexity, for some finite generating set and some constant; 6.1
proves independence of the generating set. -/
def IsRelQuasiconvex (P : ι → Subgroup G) (H : Subgroup G) : Prop :=
  ∃ S : Set G, S.Finite ∧ Subgroup.closure S = ⊤ ∧ ∃ lam, IsRelQuasiconvexWith S P H lam

/-- README 6.3: `H` is *fully* relatively quasiconvex (MMP10, Definition 1.6; Agol,
Definition A.26): relatively quasiconvex, and each `H ∩ gP_ig⁻¹` is finite or of finite index in
`gP_ig⁻¹`. -/
def IsFullyRelQuasiconvex (P : ι → Subgroup G) (H : Subgroup G) : Prop :=
  IsRelQuasiconvex P H ∧ ∀ i (g : G),
    Finite ↥(H ⊓ (P i).map (MulAut.conj g).toMonoidHom) ∨
      ((H ⊓ (P i).map (MulAut.conj g).toMonoidHom).subgroupOf
        ((P i).map (MulAut.conj g).toMonoidHom)).FiniteIndex

/-- README 6.2 (Hruska, Corollary 9.5): intersections of relatively quasiconvex subgroups are
relatively quasiconvex. -/
theorem IsRelQuasiconvex.inf {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    {H K : Subgroup G} (hH : IsRelQuasiconvex P H) (hK : IsRelQuasiconvex P K) :
    IsRelQuasiconvex P (H ⊓ K) := sorry

/-- README 6.2 (Hruska, Theorem 9.1; AGM16, Theorem 7.6 and Remark 7.7): a finitely generated
relatively quasiconvex subgroup is relatively hyperbolic relative to a family `D` of intersections
with conjugates of peripheral subgroups, such that every infinite such intersection is
`H`-conjugate to a member of `D`. -/
theorem IsRelQuasiconvex.exists_isRelativelyHyperbolic {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) {H : Subgroup G} (hH : IsRelQuasiconvex P H)
    (hfg : Group.FG H) :
    ∃ (κ : Type u) (D : κ → Subgroup H), IsRelativelyHyperbolic H D ∧
      (∀ k, ∃ i, ∃ g : G, (D k).map H.subtype = H ⊓ (P i).map (MulAut.conj g).toMonoidHom) ∧
      ∀ i (g : G), ((H ⊓ (P i).map (MulAut.conj g).toMonoidHom : Subgroup G) : Set G).Infinite →
        ∃ k, ∃ h : H, ((D k).map H.subtype).map (MulAut.conj (h : G)).toMonoidHom =
          H ⊓ (P i).map (MulAut.conj g).toMonoidHom := sorry

/-- README 6.3 (AGM16, Proposition 7.5; Hruska, Theorem 1.5): in a hyperbolic group, a
quasiconvex subgroup is relatively quasiconvex for every relatively hyperbolic structure. -/
theorem isRelQuasiconvex_of_isQuasiconvex [IsHyperbolicGroup G] {n : ℕ}
    (Q : Group.Generators G (Fin n)) {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    {H : Subgroup G} {K : ℝ} (hH : IsQuasiconvex Q H K) : IsRelQuasiconvex P H := sorry

end Layer6

/-! ## Copied from CATZeroCubeComplexes: bounded packing -/

section BoundedPacking

variable {G : Type u} [Group G]

/-- CATZeroCubeComplexes owns this definition, with its general-group lemmas; copied verbatim from
it (that roadmap is not on main).

README 8.3 (HW, Definition 3.26): `H` has bounded packing if, for a finite generating family
and every `D`, families of left cosets of `H` that are pairwise at word distance less than `D`
have boundedly many members. -/
def HasBoundedPacking (H : Subgroup G) : Prop :=
  ∃ (n : ℕ) (P : Group.Generators G (Fin n)), ∀ D : ℕ, ∃ M : ℕ, ∀ s : Finset (G ⧸ H),
    (∀ a ∈ s, ∀ b ∈ s, ∃ x y : G, (x : G ⧸ H) = a ∧ (y : G ⧸ H) = b ∧
      P.wordLength (x⁻¹ * y) < D) → s.card ≤ M

end BoundedPacking

/-! ## Layer 7: packing and relative height -/

section Layer7

variable {G : Type u} [Group G] {ι : Type u}

/-- README 7.2 (HW09, Theorem 1.1): a relatively quasiconvex subgroup `H` such that each
`H ∩ gP_ig⁻¹` has bounded packing in `gP_ig⁻¹` has bounded packing in `G`. -/
theorem IsRelQuasiconvex.hasBoundedPacking {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) {H : Subgroup G} (hH : IsRelQuasiconvex P H)
    (hpk : ∀ i (g : G), HasBoundedPacking
      ((H ⊓ (P i).map (MulAut.conj g).toMonoidHom).subgroupOf
        ((P i).map (MulAut.conj g).toMonoidHom))) :
    HasBoundedPacking H := sorry

end Layer7

/-! ## Layer 8: the Dehn filling theorem -/

section Layer8

variable {G : Type u} [Group G] {ι : Type u}

/-- README 8.1, the relatively hyperbolic Dehn filling theorem (Osin07, Theorem 1.1; GM08,
Theorem 7.2 in the torsion-free case; AGM16, Theorem 7.2; Agol, Theorem A.15): for every finite
`F ⊆ G` there is a finite set `B` of nontrivial elements such that every filling avoiding `B`
restricts to `P i` with kernel `N i`, is relatively hyperbolic relative to the images, and is
injective on `F`. -/
theorem dehn_filling {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P) (F : Finset G) :
    ∃ B : Finset G, (1 : G) ∉ B ∧ ∀ N : ι → Subgroup G, IsFillingKernels P N → AvoidsSet N B →
      (∀ i, fillingKernel N ⊓ P i = N i) ∧
      IsRelativelyHyperbolic (G ⧸ fillingKernel N)
        (fun i => (P i).map (QuotientGroup.mk' (fillingKernel N))) ∧
      Set.InjOn (QuotientGroup.mk' (fillingKernel N)) (F : Set G) := sorry

/-- README 8.1 (Osin07, Corollary 1.2): if moreover each `P i / N i` is hyperbolic, so is the
filled group; in particular when every `N i` has finite index in `P i`. -/
theorem dehn_filling_isHyperbolicGroup {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P) :
    ∃ B : Finset G, (1 : G) ∉ B ∧ ∀ N : ι → Subgroup G, IsFillingKernels P N → AvoidsSet N B →
      (∀ i, ((N i).subgroupOf (P i)).FiniteIndex) →
      IsHyperbolicGroup (G ⧸ fillingKernel N) := sorry

end Layer8

/-! ## Layer 9: quasiconvex Dehn filling -/

section Layer9

variable {G : Type u} [Group G] {ι : Type u}

/-- README 9.3 (AGM09, Proposition 4.5, with torsion by MMP10, Appendix B; AGM16,
Theorem 7.11(3)): for a fully relatively quasiconvex `H` and `g ∉ H`, all sufficiently long
`H`-fillings keep the image of `g` out of the image of `H`. -/
theorem not_mem_map_of_long_hFilling {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    {H : Subgroup G} (hH : IsFullyRelQuasiconvex P H) {g : G} (hg : g ∉ H) :
    ∃ B : Finset G, (1 : G) ∉ B ∧ ∀ N : ι → Subgroup G, IsFillingKernels P N → AvoidsSet N B →
      IsHFilling P N H →
      QuotientGroup.mk' (fillingKernel N) g ∉ H.map (QuotientGroup.mk' (fillingKernel N)) :=
  sorry

/-- README 9.2 (AGM09, Proposition 4.4; AGM16, Theorem 7.11(2)): for sufficiently long
`H`-fillings, the kernel restricted to `H` is the filling kernel of the induced filling, the
normal closure in `H` of the conjugates `gN_ig⁻¹` contained in `H`. -/
theorem inf_fillingKernel_of_long_hFilling {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) {H : Subgroup G} (hH : IsFullyRelQuasiconvex P H) :
    ∃ B : Finset G, (1 : G) ∉ B ∧ ∀ N : ι → Subgroup G, IsFillingKernels P N → AvoidsSet N B →
      IsHFilling P N H →
      (H ⊓ fillingKernel N : Subgroup G) =
        (Subgroup.normalClosure (⋃ (i : ι) (g : G)
          (_ : (((P i).map (MulAut.conj g).toMonoidHom ⊓ H : Subgroup G) : Set G).Infinite),
          (((N i).map (MulAut.conj g).toMonoidHom).comap H.subtype : Set H))).map H.subtype :=
  sorry

end Layer9

/-! ## Layer 10: height reduction and separability -/

section Layer10

/-- README 10.3 (AGM09, Theorem 0.1): if every hyperbolic group is residually finite, then every
quasiconvex subgroup of every hyperbolic group is separable. -/
theorem isSeparable_of_forall_residuallyFinite
    (hRF : ∀ (Γ : Type u) [Group Γ] [IsHyperbolicGroup Γ], Group.ResiduallyFinite Γ)
    (G : Type u) [Group G] [IsHyperbolicGroup G] {n : ℕ} (Q : Group.Generators G (Fin n))
    {H : Subgroup G} {K : ℝ} (hH : IsQuasiconvex Q H K) : IsSeparable (H : Set G) := sorry

/-- README 10.1 (AGM16, Theorem 7.12, which takes it from the discussion before Corollary A.46
of Ago13 in the published numbering): for all sufficiently long `H`-fillings of a fully relatively quasiconvex
`H`, the height of the image of `H` does not exceed that of `H`. -/
theorem height_map_le_of_long_hFilling {G : Type u} [Group G] {ι : Type u}
    {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    {H : Subgroup G} (hH : IsFullyRelQuasiconvex P H) :
    ∃ B : Finset G, (1 : G) ∉ B ∧ ∀ N : ι → Subgroup G, IsFillingKernels P N → AvoidsSet N B →
      IsHFilling P N H →
      height (H.map (QuotientGroup.mk' (fillingKernel N))) ≤ height H := sorry

end Layer10

/-! ## Layer 11: separation of relatively quasiconvex subgroups -/

section Layer11

variable {G : Type u} [Group G] {ι : Type u}

/-- README 11.2 (MMP10, Theorem 1.7): with slender LERF peripheral subgroups, every relatively
quasiconvex `Q` and `g ∉ Q` admit a fully relatively quasiconvex `H ≥ Q` with `g ∉ H`. -/
theorem exists_isFullyRelQuasiconvex {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    (hslender : ∀ i, ∀ A : Subgroup (P i), A.FG) (hlerf : ∀ i, IsLERF (P i))
    {Q : Subgroup G} (hQ : IsRelQuasiconvex P Q) {g : G} (hg : g ∉ Q) :
    ∃ H : Subgroup G, IsFullyRelQuasiconvex P H ∧ Q ≤ H ∧ g ∉ H := sorry

/-- README 11.3 (MMP10, Theorem 1.9): in a torsion-free relatively hyperbolic group with slender
LERF peripheral subgroups, a relatively quasiconvex `Q` and `g ∉ Q` are separated by a
surjection onto a hyperbolic group in which the image of a fully quasiconvex `H ≥ Q` is
quasiconvex and misses the image of `g`. -/
theorem exists_hyperbolic_quotient_separating {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) (htf : ∀ g : G, g ≠ 1 → orderOf g = 0)
    (hslender : ∀ i, ∀ A : Subgroup (P i), A.FG) (hlerf : ∀ i, IsLERF (P i))
    {Q : Subgroup G} (hQ : IsRelQuasiconvex P Q) {g : G} (hg : g ∉ Q) :
    ∃ (H : Subgroup G) (Γ : Type u) (_ : Group Γ) (π : G →* Γ),
      IsFullyRelQuasiconvex P H ∧ Q ≤ H ∧ Function.Surjective π ∧ IsHyperbolicGroup Γ ∧
      (∃ (n : ℕ) (R : Group.Generators Γ (Fin n)) (K : ℝ), IsQuasiconvex R (H.map π) K) ∧
      π g ∉ H.map π := sorry

/-- README 11.3 (MMP10, Theorem 1.2 with Remark 1.10 and Appendix B): if every hyperbolic group
is residually finite, every relatively quasiconvex subgroup of a relatively hyperbolic group with
slender LERF peripheral subgroups is separable. -/
theorem isSeparable_of_isRelQuasiconvex
    (hRF : ∀ (Γ : Type u) [Group Γ] [IsHyperbolicGroup Γ], Group.ResiduallyFinite Γ)
    {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    (hslender : ∀ i, ∀ A : Subgroup (P i), A.FG) (hlerf : ∀ i, IsLERF (P i))
    {Q : Subgroup G} (hQ : IsRelQuasiconvex P Q) : IsSeparable (Q : Set G) := sorry

end Layer11

end TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling
