import Mathlib
import TauCeti.GroupTheory.ConedOffCayleyGraph
import TauCeti.GroupTheory.RelativelyFinitelyPresented
import TauCeti.GroupTheory.TrivialIntersection

/-!
# Relatively hyperbolic groups and Dehn filling: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need, each with a real body.

The headline theorems stated here are, by README section:

* 3.3 the definitions agree, in the form: a finitely generated group with a finite family of
  subgroups is relatively hyperbolic exactly when its cusped space is Gromov hyperbolic;
* 5.1 the infinite peripheral subgroups form an almost malnormal family; 5.2 Bowditch–Osin (a
  hyperbolic group is hyperbolic relative to a finite family exactly when the family is an almost
  malnormal family of quasiconvex subgroups), and a group hyperbolic relative to hyperbolic
  subgroups is hyperbolic;
* 6.2 finitely generated relatively quasiconvex subgroups are relatively hyperbolic relative to
  their infinite peripheral intersections, and intersections of relatively quasiconvex subgroups
  are relatively quasiconvex; 6.3 quasiconvex subgroups of hyperbolic groups are relatively
  quasiconvex;
* 7.1 relatively quasiconvex subgroups have finite relative height; 7.2 bounded packing;
* 8.1 the Dehn filling theorem, and the hyperbolicity of fillings with hyperbolic peripheral
  quotients;
* 9.2 long `H`-fillings keep the image of a fully relatively quasiconvex `H` fully relatively
  quasiconvex and restrict on `H` to the induced filling; 9.3 they keep a given `g ∉ H` out of the
  image of `H`; 10.1 they do not raise height;
* 10.3 if hyperbolic groups are residually finite, quasiconvex subgroups of hyperbolic groups are
  separable; 11.2 fully quasiconvex overgroups; 11.3 separation by hyperbolic quotients, and the
  separability of relatively quasiconvex subgroups.

Headline theorems of the README that are not statable at the pins, and are not stated here:

* the weakly geometrically finite form of the equivalence of definitions (3.3, 4.2), and Hruska's
  equivalence of his five forms of relative quasiconvexity (6.1): they need the Bowditch boundary,
  the Gromov boundary of the cusped space as a compact topological space, which has no definition
  at the pins;
* Agol's theorem that height equals the multiplicity of a hull (7.4; Agol, Theorem A.31): it needs
  `R`-hulls in the cusped space and the multiplicity of a map of graphs (Agol, Definitions
  A.27–A.29), which have no definition at the pins;
* height reduction for the peripheral structure induced by a quasiconvex subgroup (10.2; Agol,
  Theorems A.16 and A.40): it needs the malnormal core and the induced peripheral structure, which
  GromovHyperbolicGroups also records as not statable at the pins;
* the relative cubulation theorems (12.1–12.5): they need CAT(0) cube complexes, wallspaces and
  their dual cube complexes, which have no definition at the pins, and the boundary criterion of
  12.3 needs the Bowditch boundary as well.

The definitions this file takes from other roadmaps are copied into marked sections whose
docstrings name the owning roadmap and section: CoarseGeometryOfGroupsDictionary (`IsHyperbolicWith`
and `IsQuasiconvex` from its `Suggested.lean`, and its §§6.1–6.2, which have no Lean form there,
in the form its README describes), GromovHyperbolicGroups, ResidualFinitenessAndSubgroupSeparability
and CATZeroCubeComplexes. Two are adapted rather than copied verbatim: `IsHyperbolicWithGenerators`
and `IsLERF`, as their docstrings say.
-/

noncomputable section

open Set

universe u

namespace TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling

/-! ## Copied from CoarseGeometryOfGroupsDictionary -/

section Dictionary

open Metric in
/-- CoarseGeometryOfGroupsDictionary §3.1 (copied from its `Suggested.lean`): a pseudometric space
is *`δ`-hyperbolic* if Gromov's inequality `(x|z)_w ≥ min((x|y)_w, (y|z)_w) − δ` holds for all
`x, y, z, w`, with Mathlib's Gromov product, base point first. -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ x y z w : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z

/-- CoarseGeometryOfGroupsDictionary §4.2 (copied from its `Suggested.lean`): a subgroup `H` is
*`K`-quasiconvex* for the generating family `P` if, for every geodesic word `l` whose product lies
in `H`, every prefix product of `l` lies within word distance `K` of `H`. -/
def IsQuasiconvex {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) (K : ℝ) :
    Prop :=
  ∀ l : List (ι × Bool), P.IsGeodesic l → P.wordProd l ∈ H →
    ∀ k : ℕ, ∃ h ∈ H, (P.wordLength ((P.wordProd (l.take k))⁻¹ * h) : ℝ) ≤ K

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
`δ` if it is connected and its vertex set with the graph distance satisfies `IsHyperbolicWith`. -/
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

/-! ## Copied from GromovHyperbolicGroups -/

section GromovHyperbolicGroups

/-- GromovHyperbolicGroups Conventions (adapted): hyperbolicity of the word metric of a
generating family. GromovHyperbolicGroups puts the word metric on a type synonym of `G`; here it
is put on `G` itself, inside the definition only. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  letI := P.normedGroup
  IsHyperbolicWith G δ

/-- GromovHyperbolicGroups Conventions: a hyperbolic group, one with a finite generating family
whose word metric is Gromov hyperbolic. -/
class IsHyperbolicGroup (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWithGenerators :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), IsHyperbolicWithGenerators P δ

/-- GromovHyperbolicGroups §9.1: `H` is almost malnormal if `H ∩ gHg⁻¹` is finite
for `g ∉ H`. -/
def IsAlmostMalnormal {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  ∀ g : G, g ∉ H → Finite ↥(H ⊓ H.map (MulAut.conj g).toMonoidHom)

open scoped Classical in
/-- GromovHyperbolicGroups §9.1: the height of `H` (GMRS, Definition 0.2). -/
def height {G : Type*} [Group G] (H : Subgroup G) : ℕ∞ :=
  if Finite H then 0 else
    ⨆ (n : ℕ) (g : Fin n → G) (_ : Pairwise fun i j => (g i)⁻¹ * g j ∉ H)
      (_ : Infinite ↥(⨅ i, H.map (MulAut.conj (g i)).toMonoidHom)), (n : ℕ∞)

end GromovHyperbolicGroups

/-! ## Copied from ResidualFinitenessAndSubgroupSeparability -/

section ResidualFiniteness

open Topology Pointwise

/-- ResidualFinitenessAndSubgroupSeparability §1.1: the profinite topology, generated
by the left cosets of the finite-index subgroups. A definition, never an instance. -/
@[instance_reducible]
def profiniteTopology (G : Type*) [Group G] : TopologicalSpace G :=
  TopologicalSpace.generateFrom
    {S | ∃ (K : Subgroup G) (g : G), K.FiniteIndex ∧ S = g • (K : Set G)}

/-- ResidualFinitenessAndSubgroupSeparability §1.2: a subset is separable when it is
closed in the profinite topology. -/
def IsSeparable {G : Type*} [Group G] (S : Set G) : Prop := IsClosed[profiniteTopology G] S

/-- ResidualFinitenessAndSubgroupSeparability §1.5 (adapted): a group is LERF when every finitely
generated subgroup is separable, the separability of a subgroup being that of its carrier
(ResidualFinitenessAndSubgroupSeparability §1.2), written out here. -/
def IsLERF (G : Type*) [Group G] : Prop := ∀ H : Subgroup G, H.FG → IsSeparable (H : Set G)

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

/-- CATZeroCubeComplexes §8.3 (copied verbatim; HW14, Definition 3.26): `H` has bounded packing
if, for a finite generating family and every `D`, families of left cosets of `H` that are pairwise
at word distance less than `D` have boundedly many members. -/
def HasBoundedPacking (H : Subgroup G) : Prop :=
  ∃ (n : ℕ) (P : Group.Generators G (Fin n)), ∀ D : ℕ, ∃ M : ℕ, ∀ s : Finset (G ⧸ H),
    (∀ a ∈ s, ∀ b ∈ s, ∃ x y : G, (x : G ⧸ H) = a ∧ (y : G ⧸ H) = b ∧
      P.wordLength (x⁻¹ * y) < D) → s.card ≤ M

end BoundedPacking

/-! ## Layer 7: packing and relative height -/

section Layer7

variable {G : Type u} [Group G] {ι : Type u}

/-- README 7.1: the *relative height* of `H` for the peripheral structure `P` (HW09, §1.3 and
Definition 8.1): the largest `n` such that `n` essentially distinct conjugates of `H` meet in a
subgroup that is neither finite (elliptic) nor contained in a conjugate of a member of `P`
(parabolic); `0` if there is none, and `⊤` if there is no largest. -/
def relHeight (P : ι → Subgroup G) (H : Subgroup G) : ℕ∞ :=
  ⨆ (n : ℕ) (g : Fin n → G) (_ : Pairwise fun i j => (g i)⁻¹ * g j ∉ H)
    (_ : ¬ (Finite ↥(⨅ i, H.map (MulAut.conj (g i)).toMonoidHom) ∨
      ∃ k x, (⨅ i, H.map (MulAut.conj (g i)).toMonoidHom) ≤
        (P k).map (MulAut.conj x).toMonoidHom)), (n : ℕ∞)

/-- README 7.1 (HW09, Theorem 1.4): a relatively quasiconvex subgroup has finite relative
height. -/
theorem IsRelQuasiconvex.relHeight_lt_top {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P)
    {H : Subgroup G} (hH : IsRelQuasiconvex P H) : relHeight P H < ⊤ := sorry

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

/-- README 8.1 (Osin07, Corollary 1.2): for all sufficiently long fillings, if moreover each
`P i / N i` is hyperbolic, so is the filled group; in particular when every `N i` has finite index
in `P i`, the quotients `P i / N i` being finite. The filling kernels are given as in
`IsFillingKernels`, with the normality of `N i` in `P i` as an instance binder. -/
theorem dehn_filling_isHyperbolicGroup {P : ι → Subgroup G} (hP : IsRelativelyHyperbolic G P) :
    ∃ B : Finset G, (1 : G) ∉ B ∧
      ∀ (N : ι → Subgroup G) [∀ i, ((N i).subgroupOf (P i)).Normal], (∀ i, N i ≤ P i) →
        AvoidsSet N B → (∀ i, IsHyperbolicGroup (P i ⧸ (N i).subgroupOf (P i))) →
        IsHyperbolicGroup (G ⧸ fillingKernel N) := sorry

end Layer8

/-! ## Layer 9: quasiconvex Dehn filling -/

section Layer9

variable {G : Type u} [Group G] {ι : Type u}

/-- README 9.2 (AGM16, Theorem 7.11(1); AGM09, Proposition 4.3, with torsion by MMP10,
Appendix B): for a fully relatively quasiconvex `H`, all sufficiently long `H`-fillings keep the
image of `H` fully relatively quasiconvex for the images of the peripheral subgroups. -/
theorem isFullyRelQuasiconvex_map_of_long_hFilling {P : ι → Subgroup G}
    (hP : IsRelativelyHyperbolic G P) {H : Subgroup G} (hH : IsFullyRelQuasiconvex P H) :
    ∃ B : Finset G, (1 : G) ∉ B ∧ ∀ N : ι → Subgroup G, IsFillingKernels P N → AvoidsSet N B →
      IsHFilling P N H →
      IsFullyRelQuasiconvex (fun i => (P i).map (QuotientGroup.mk' (fillingKernel N)))
        (H.map (QuotientGroup.mk' (fillingKernel N))) := sorry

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
