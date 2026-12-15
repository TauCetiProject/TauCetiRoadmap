module

public import Mathlib
public import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType
public import TauCeti.AlgebraicTopology.ClassifyingSpace.Torsion
public import TauCeti.AlgebraicTopology.Cohomology.Cap.Basic
public import TauCeti.AlgebraicTopology.Cohomology.Cup.Basic
public import TauCeti.AlgebraicTopology.Cohomology.Kronecker
public import TauCeti.AlgebraicTopology.EilenbergMacLane.Basic
public import TauCeti.AlgebraicTopology.Homotopy.CWApproximation.Naturality
public import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Basic
public import TauCeti.AlgebraicTopology.Homotopy.Relative.Hurewicz
public import TauCeti.AlgebraicTopology.SerreClass.PowerTorsion
public import TauCeti.AlgebraicTopology.SerreClass.Torsion
public import TauCeti.AlgebraicTopology.SemilocallySimplyConnected.Basic
public import TauCeti.AlgebraicTopology.Singular.Relative
public import TauCeti.AlgebraicTopology.UniversalCover.Classification.NumberedFiber
public import TauCeti.Topology.CWComplex.Classical.CWType
public import TauCeti.Topology.CWComplex.Classical.FiniteCWType
public import TauCeti.Topology.Homotopy.LusternikSchnirelmann.Basic
public import TauCeti.Topology.Homotopy.SerreFibration.Basic

/-!
# Algebraic topology of spaces and manifolds: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti APIs. The headlines are CW approximation of
an arbitrary space (§4.10); the relative form of the homotopy sequence of a Serre fibration
(§5.5); the index-`n` slice of the classification of pointed connected covers (§5.8); the
cup-length bound
for the Lusternik–Schnirelmann count; Poincaré duality by cap with a fundamental class and its
twisted, boundary and compact-triad Poincaré–Lefschetz forms; the product-ball intersection
theorem (§6.6); the bundle formula for the Euler characteristic; absolute Hurewicz in every
universe and relative Hurewicz for a simply connected subspace; homological Whitehead for
spaces of CW type; proper Whitehead; finite CW type of compact smooth manifolds and the
homology-sphere recognition corollary; CW type of mapping spaces from compact sources; the
nerve model of K(G,1); Hurewicz modulo a Serre class (§8.8d); rectification of a proper
homotopy inverse to a proper strong deformation retraction; the homological and cohomological
Serre spectral sequences (§5.5); the Künneth and Cartan–Leray spectral sequences; the topological
restriction-tower comparisons; ordinary representability by every Eilenberg–MacLane space of
positive degree, with its normalized class (§8.10); the EM loop comparison (§8.11b); relative
obstruction theory; the transverse circle classifying map of an integral degree-one
class (§8.13); and the non-freeness of `C_p × C_p` actions on spheres (§8.15).

Results that Tau Ceti proves are consumed through the README's supplier contracts and not
restated here: Brouwer's fixed-point theorem, the chain transfer of a finite covering,
Lusternik–Schnirelmann categorical covers and their count, the Wang sequence of a mapping torus
of a homeomorphism, the homology of tori as exterior powers, the ordered Čech double complex of
an open cover with its quasi-isomorphism to singular chains and its spectral sequence, the
coefficient Bockstein, the laws of the constant-coefficient cup and cap products, ordinary
Whitehead and spaces of CW type, the Euler characteristic of spaces of finite CW type with its
homotopy invariance, product, covering and Mayer–Vietoris formulas, the field and
hereditary-ring Künneth theorems, the universal coefficient sequence, based pairs with their
relative homotopy groups and Hurewicz maps, absolute Hurewicz for spaces in `Type`, relative
Hurewicz when the subspace and the space are both highly connected, the local homology system
of a manifold, which is a local coefficient system, and proper homotopy equivalences.

Not stated, with the missing carriers. The Serre spectral sequences of a Serre fibration over
a CW base are Tau Ceti's filtered-space spectral sequence `TauCeti.filteredSpaceSpectralSequence`
of the preimages of the skeleta, with the second page identified as the homology (or cohomology)
of the base with coefficients in the local system of fibre homology (or cohomology); that local
system is missing for a Serre fibration: the pins have it, `TauCeti.fiberLocalSystem`, only for a
Hurewicz fibration with a lifting function, and a statement for those alone would narrow §5.5.
The cohomological sequence needs as well the direct local-system cochains named next. The
twisted, boundary and compact-triad duality forms need direct local-system cochains (the
pinned twisted cochains are Hom of twisted chains, which computes cochains of the dual
system), the local-coefficient cap product and relative
fundamental classes of manifolds with boundary; the pinned fundamental classes are those of
boundaryless manifolds. The Künneth spectral sequence over a general ring needs the filtration
of the tensor product of chain complexes whose second page is `Tor`, and the Cartan–Leray
spectral sequence needs the double complex of the deck action with its group-homology second
page; neither pinned library has them. The topological Milnor comparison needs the skeletal
restriction tower of cohomology modules of a CW complex and its limit comparison; the generic
tower algebra is Tau Ceti's. The EM loop comparison is a family of pointed maps
K(A, n) → ΩK(A, n + 1), natural in homomorphisms A → A′ and inducing the identity on A; it needs
the functorial family A ↦ K(A, n) with its normalized identification of `πₙ` (§8.8c), and
the pins have only the K(G, 1) predicate and Milnor's classifying space. For one
pair of spaces the comparison is Tau Ceti's loop shift `HomotopyGroup.pathLoopSpaceMulEquiv`
followed by the uniqueness of Eilenberg–MacLane spaces (Hatcher, Proposition 4.30, p.366), so a
statement for one pair would drop the naturality that is its content. The obstruction extension
criteria need the cellular obstruction and difference cochains with their transport. Proper
Whitehead needs compactly supported singular cohomology with pullback along proper maps, the
carrier of its hypothesis, which neither pinned library has. Of the smooth-manifold CW-type
headlines, the boundary-pair and marked-point forms need a homotopy equivalence of pairs, and the
countable locally finite CW type of a noncompact manifold needs a local-finiteness predicate on
CW models. These constructions remain README targets, not admitted data here.

The category of pointed connected covers of §5.8 is the category of elements
`PointedConnectedCover x₀` of the fibre functor on connected covers; the equivalence with the
poset of subgroups of `π₁(X, x₀)` and its index-`n` slice are stated below.
-/

public section

namespace TauCetiRoadmap.AlgebraicTopology

open CategoryTheory CategoryTheory.Limits ContinuousMap Topology

universe u v

noncomputable section

/-! ## Layers 4 and 5: CW approximation, the homotopy sequence of a Serre fibration and pointed
covers -/

/-- **CW approximation of an arbitrary space** (§4.10; Hatcher, Proposition 4.13): every space
is the target of a weak homotopy equivalence from a space of CW type. The path-connected case is
Tau Ceti's `TauCeti.isWeakHomotopyEquivalence_cwApproximationMap`; the general case approximates
each path component. -/
theorem exists_cwApproximation (X : Type u) [TopologicalSpace X] :
    ∃ (Z : Type u) (_ : TopologicalSpace Z), TauCeti.CWType Z ∧
      ∃ f : C(Z, X), f.IsWeakHomotopyEquivalence := by
  sorry

/-- **The relative form of the homotopy sequence of a Serre fibration** (§5.5; Hatcher,
Theorem 4.41): for a Serre fibration `p : E ⟶ B`, a point `b` of `B` and a point `e` of the
fibre `F = p⁻¹(b)`, the map of based pairs `(E, F, e) ⟶ (B, {b}, b)` induced by `p` is a
bijection `π_{n+1}(E, F, e) → π_{n+1}(B, {b}, b)` of Tau Ceti's relative homotopy sets for every
`n`; `TauCeti.RelHomotopyGroup (Fin n)` is `π_{n+1}`. With the exact sequence of the pair
`(E, F)` this is the homotopy long exact sequence of the fibration. -/
theorem relHomotopyGroup_map_bijective_of_mem_serreFibrations {E B : TopCat.{u}} (p : E ⟶ B)
    (hp : TauCeti.TopCat.serreFibrations p) (b : B) (e : E) (he : p e = b) (n : ℕ) :
    Function.Bijective (TauCeti.RelHomotopyGroup.map (N := Fin n)
      (X := ⟨TopPair.ofSubset (X := E) (p ⁻¹' {b}), ⟨e, he⟩⟩)
      (Y := ⟨TopPair.ofSubset (X := B) {b}, ⟨b, rfl⟩⟩)
      ⟨TopPair.ofSubsetMap p (fun _ hx => hx),
        Subtype.ext ((TopPair.ofSubsetMap_snd_apply p _ _).trans he)⟩) := by
  sorry

/-- Pointed connected covers of `X` at `x₀` (§5.8): the category of elements of the fibre over
`x₀`, as a functor on connected covers. An object is a connected cover with a point of the fibre
over `x₀`; a morphism is a map over `X` carrying point to point. -/
abbrev PointedConnectedCover {X : TopCat.{u}} (x₀ : X) :=
  (TauCeti.ConnectedCoveringSpace.forget X ⋙ TauCeti.CoveringSpace.fiberActionFunctor x₀ ⋙
    Action.forget (Type u) (FundamentalGroup X x₀)).Elements

/-- **Pointed connected covers are the subgroups of `π₁`** (§5.8; Hatcher, Theorem 1.38): over a
path-connected, locally path-connected, semilocally simply connected base, the recovered subgroup
is an equivalence between pointed connected covers and the poset of subgroups of `π₁(X, x₀)`.
The target is thin, so the object map determines the equivalence up to isomorphism. -/
theorem exists_pointedConnectedCover_equivalence (X : TopCat.{u}) [PathConnectedSpace X]
    [LocallyPathConnectedSpace X] [TauCeti.SemilocallySimplyConnectedSpace X] (x₀ : X) :
    ∃ E : PointedConnectedCover x₀ ≌ Subgroup (FundamentalGroup X x₀),
      ∀ c : PointedConnectedCover x₀, E.functor.obj c =
        (FundamentalGroup.mapOfEq ⟨c.1.proj, c.1.isCoveringMap_proj.continuous⟩ c.2.2).range := by
  sorry

/-- **The index-`n` slice of the pointed classification of covers** (§5.8; Hatcher, Theorem 1.38
and Proposition 1.32): over a path-connected, locally path-connected, semilocally simply
connected base, for `n ≠ 0`, the classes of pointed connected covers of degree `n` correspond to
the subgroups of index `n` of `π₁(X, x₀)`, each class going to its recovered subgroup. -/
theorem exists_connectedPointedCoverClass_equiv_index (X : TopCat.{u}) [PathConnectedSpace X]
    [LocallyPathConnectedSpace X] [TauCeti.SemilocallySimplyConnectedSpace X] (x₀ : X) (n : ℕ)
    [NeZero n] :
    ∃ e : TauCeti.ConnectedPointedCoverClass x₀ n ≃
        {H : Subgroup (FundamentalGroup X x₀) // H.index = n},
      ∀ c : TauCeti.ConnectedPointedCover x₀ n,
        (e (TauCeti.ConnectedPointedCoverClass.mk c)).1 =
          (FundamentalGroup.mapOfEq ⟨c.cover.proj, c.cover.isCoveringMap_proj.continuous⟩
            c.e.2).range := by
  sorry

/-! ## Layer 6: the LS bound and manifold duality -/

/-- Singular cohomology with coefficients in the ring itself. -/
noncomputable abbrev singularCohomology (R : Type u) [CommRing R]
    (X : TopCat.{u}) (n : ℕ) : ModuleCat.{u} R :=
  X.singularCohomology (ModuleCat.of R R) R (ModuleCat.of R R) n

/-- Native cup product with the same Alexander–Whitney pairing and degree pin. -/
noncomputable def cupProduct (R : Type u) [CommRing R] (X : TopCat.{u}) (p q : ℕ) :
    singularCohomology R X p →ₗ[R] singularCohomology R X q →ₗ[R]
      singularCohomology R X (p + q) :=
  X.singularCup R (MonoidalCategory.leftUnitor (ModuleCat.of R R)).inv
    (MonoidalCategory.leftUnitor (ModuleCat.of R R)).hom p q (p + q) rfl

/-- A finite positive-degree cup product, using that actual native operation. -/
inductive LSPositiveCupProduct (X : TopCat.{u}) (R : Type u) [CommRing R] :
    ℕ → (Σ d : ℕ, singularCohomology R X d) → Prop where
  | single (d : ℕ) (hd : 0 < d) (a : singularCohomology R X d) :
      LSPositiveCupProduct X R 1 ⟨d, a⟩
  | mul {r p q : ℕ} (a : singularCohomology R X p) (b : singularCohomology R X q)
      (ha : LSPositiveCupProduct X R r ⟨p, a⟩) (hq : 0 < q) :
      LSPositiveCupProduct X R (r + 1) ⟨p + q, cupProduct R X p q a b⟩

/-- Supremum of lengths of nonzero products of positive-degree classes. -/
noncomputable def lsCupLength (X : TopCat.{u}) (R : Type u) [CommRing R] : ℕ∞ :=
  sSup {m : ℕ∞ | ∃ r : ℕ, m = (r : ℕ∞) ∧
    ∃ d : ℕ, ∃ a : singularCohomology R X d,
      a ≠ 0 ∧ LSPositiveCupProduct X R r ⟨d, a⟩}

/-- The cup length bounds the unnormalized Lusternik–Schnirelmann count: on a nonempty space
`X`, over every commutative coefficient ring `R` (the zero ring included),
`lsCupLength X R + 1 ≤ TauCeti.lsCategoryCount X Set.univ`. Equivalently, every cover of `X` by
`n` open sets, each with nullhomotopic inclusion into `X`, has `n > lsCupLength X R`. -/
theorem lsCupLength_add_one_le_categoryCount (X : TopCat.{u}) [Nonempty X]
    (R : Type u) [CommRing R] :
    lsCupLength X R + 1 ≤ TauCeti.lsCategoryCount X Set.univ := by
  sorry

/-- A fundamental class of a space `M` of dimension `n` with coefficients in a commutative ring
`R` (Hatcher, p.236): a class `μ ∈ Hₙ(M;R)` whose image in the local homology `Hₙ(M, M ∖ {x}; R)`
generates that `R`-module at every point `x`. -/
def IsFundamentalClass (n : ℕ) (M : Type u) [TopologicalSpace M] (R : Type u) [CommRing R]
    (μ : ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} R) n).obj
      (ModuleCat.of R R)).obj (TopCat.of M)) : Prop :=
  ∀ x : M, Submodule.span R
    {(TopPair.singularHomologyπ (TopPair.ofSubset ({x}ᶜ : Set (TopCat.of M)))
      (ModuleCat.of R R) n).hom μ} = ⊤

/-- Poincaré duality for a compact Hausdorff topological `n`-manifold `M` with a fundamental
class `μ` over a commutative ring `R`: capping with `μ` is bijective `H^p(M;R) → H_q(M;R)`
whenever `p + q = n` (Hatcher, Theorem 3.30, p.241). The cap is the native `TopCat.singularCap`
with the ring multiplication as pairing, the same data as `cupProduct`. -/
theorem poincareDuality_of_isFundamentalClass (n : ℕ) (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [T2Space M] [CompactSpace M]
    (R : Type u) [CommRing R]
    (μ : ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} R) n).obj
      (ModuleCat.of R R)).obj (TopCat.of M))
    (hμ : IsFundamentalClass n M R μ) (p q : ℕ) (h : p + q = n) :
    Function.Bijective
      (fun a : singularCohomology R (TopCat.of M) p =>
        ((TopCat.of M).singularCap R (MonoidalCategory.leftUnitor (ModuleCat.of R R)).inv
          (MonoidalCategory.leftUnitor (ModuleCat.of R R)).hom p q n h a).hom μ) := by
  sorry

/-- Poincaré duality for a compact connected Hausdorff topological `n`-manifold with
coefficients in a commutative ring `R` in which `2 = 0`: every manifold is `R`-orientable
for such `R` (Hatcher, p.235), so there is a fundamental class `μ` in `H_n(M;R)` such that
capping with `μ` is bijective `H^p(M;R) → H_q(M;R)` whenever `p + q = n` (Hatcher,
Theorem 3.30, p.241). The cap is the native `TopCat.singularCap` with the ring
multiplication as pairing, the same data as `cupProduct`. -/
theorem poincareDuality_twoTorsionCoefficients (n : ℕ) (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [T2Space M] [CompactSpace M]
    [ConnectedSpace M] (R : Type u) [CommRing R] (h2 : (2 : R) = 0) :
    ∃ μ : ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} R) n).obj
        (ModuleCat.of R R)).obj (TopCat.of M),
      ∀ (p q : ℕ) (h : p + q = n),
        Function.Bijective
          (fun a : singularCohomology R (TopCat.of M) p =>
            ((TopCat.of M).singularCap R (MonoidalCategory.leftUnitor (ModuleCat.of R R)).inv
              (MonoidalCategory.leftUnitor (ModuleCat.of R R)).hom p q n h a).hom μ) := by
  sorry

/-- **Product-ball intersection** (§6.6). Continuous fillings `f : D_p → D_p × D_q` and
`g : D_q → D_p × D_q` of the two coordinate factors, with `f x = (x, 0)` on the unit sphere of
`D_p` and `g y = (0, y)` on the unit sphere of `D_q`, have a common image point. The balls are the
native closed unit balls of `EuclideanSpace ℝ (Fin p)` and `EuclideanSpace ℝ (Fin q)`; for `p = 0`
or `q = 0` the ball is a point with empty sphere, and these cases are included. No smoothness,
injectivity or transversality is assumed: the proof is the relative-homology coefficient
`(−1)^q · d_f · d_g` of the README, here with `d_f = d_g = 1`. -/
theorem productBallImages_intersect {p q : ℕ}
    (f : C(Metric.closedBall (0 : EuclideanSpace ℝ (Fin p)) 1,
      Metric.closedBall (0 : EuclideanSpace ℝ (Fin p)) 1 ×
        Metric.closedBall (0 : EuclideanSpace ℝ (Fin q)) 1))
    (g : C(Metric.closedBall (0 : EuclideanSpace ℝ (Fin q)) 1,
      Metric.closedBall (0 : EuclideanSpace ℝ (Fin p)) 1 ×
        Metric.closedBall (0 : EuclideanSpace ℝ (Fin q)) 1))
    (hf : ∀ x : Metric.closedBall (0 : EuclideanSpace ℝ (Fin p)) 1,
      ‖(x : EuclideanSpace ℝ (Fin p))‖ = 1 → f x = (x, ⟨0, by simp⟩))
    (hg : ∀ y : Metric.closedBall (0 : EuclideanSpace ℝ (Fin q)) 1,
      ‖(y : EuclideanSpace ℝ (Fin q))‖ = 1 → g y = (⟨0, by simp⟩, y)) :
    ∃ (x : Metric.closedBall (0 : EuclideanSpace ℝ (Fin p)) 1)
      (y : Metric.closedBall (0 : EuclideanSpace ℝ (Fin q)) 1), f x = g y := by
  sorry

/-! ## Layer 7: Euler characteristic -/

/-- The Euler characteristic is multiplicative in fibre bundles: for a fibre bundle with base `B`
and fibre `F` of finite CW type, the alternating sum of the dimensions of the singular homology
of the total space over any field `k` is `χ(B)·χ(F)`, with no hypothesis on the monodromy
(Klein–Malkiewich–Ramzi, *On the multiplicativity of the Euler characteristic*, pp.1–2, and
Theorem A, p.2, for finitely dominated fibre and base); the route is the Serre spectral
sequence of the bundle projection. -/
theorem finsum_finrank_singularHomology_fiberBundle (k : Type u) [Field k]
    {B F : Type u} [TopologicalSpace B] [TopologicalSpace F] (E : B → Type u)
    [TopologicalSpace (Bundle.TotalSpace F E)] [∀ b, TopologicalSpace (E b)] [FiberBundle F E]
    [TauCeti.FiniteCWType B] [TauCeti.FiniteCWType F] :
    ∑ᶠ i : ℕ, (-1 : ℤ) ^ i * (Module.finrank k
      (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} k) i).obj
        (ModuleCat.of k k)).obj (TopCat.of (Bundle.TotalSpace F E))) : ℤ) =
      TauCeti.eulerChar B * TauCeti.eulerChar F := by
  sorry

/-! ## Layer 8: Hurewicz, Whitehead, CW type, classifying spaces and proper deformation -/

/-- **Absolute Hurewicz in every universe.** If `πₖ(X, x)` is trivial for every `k < n + 2`,
then the Hurewicz map `πₙ₊₂(X, x) → Hₙ₊₂(X; ℤ)`, sending a class to the image of the cube
generator, is bijective (Hatcher, Theorem 4.37, p.371, for the pair `(X, {x})`; Theorem 4.32,
p.366, states only an abstract isomorphism). The space lives in an arbitrary universe
`u`, and `ℤ` is lifted to it; Tau Ceti's `HomotopyGroup.bijective_hurewicz` is the case of
spaces in `Type`. -/
theorem hurewicz_bijective {X : Type u} [TopologicalSpace X] (x : X) (n : ℕ)
    (hX : ∀ k < n + 2, Subsingleton (HomotopyGroup (Fin k) X x)) :
    Function.Bijective fun a : HomotopyGroup (Fin (n + 2)) X x ↦
      (HomotopyGroup.hurewicz (ModuleCat.of ℤ (ULift.{u} ℤ)) (n + 1) a).hom 1 := by
  sorry

/-- **Relative Hurewicz for a simply connected subspace.** Let `(X, A, a₀)` be a based pair,
in any universe, with `A` simply connected, every point of `X` joined by a path to a point of
`A` (every path component of `X` meets `A`), and `π_{k+1}(X, A, a₀)` trivial for `k < n + 1`.
Then the relative Hurewicz map `πₙ₊₂(X, A, a₀) → Hₙ₊₂(X, A; ℤ)` is bijective (Hatcher,
Theorem 4.37, p.371, whose quotient `π′ₙ₊₂(X, A, a₀)` is `πₙ₊₂(X, A, a₀)` itself because `π₁(A)`
is trivial). `TauCeti.RelHomotopyGroup (Fin k) X` is `π_{k+1}(X, A, a₀)`. Nothing is
assumed of `πₖ(A)` for `k ≥ 2` or of `πₖ(X)`: for `(D³, S²)` with `n = 1` the map is
`π₃(D³, S²) ≅ π₂(S²) = ℤ → H₃(D³, S²) = ℤ`, outside Tau Ceti's
`TauCeti.RelHomotopyGroup.bijective_hurewicz_of_subsingleton_homotopyGroup`. -/
theorem relativeHurewicz_bijective (X : TauCeti.BasedTopPair.{u}) (n : ℕ)
    [SimplyConnectedSpace X.pair.snd]
    (h₀ : ∀ y : X.pair.fst, ∃ a : X.pair.snd, Joined y (X.pair.map a))
    (h : ∀ k < n + 1, Subsingleton (TauCeti.RelHomotopyGroup (Fin k) X)) :
    Function.Bijective fun a : TauCeti.RelHomotopyGroup (Fin (n + 1)) X ↦
      (TauCeti.RelHomotopyGroup.hurewicz (ModuleCat.of ℤ (ULift.{u} ℤ)) (n + 1) a).hom 1 := by
  sorry

/-- **Homological Whitehead.** A map between simply connected spaces of CW type (Tau Ceti's
`TauCeti.CWType`) which induces isomorphisms on integral singular homology in every degree is
the forward map of a homotopy equivalence (Hatcher, Corollary 4.33, p.367). No CW structure is
assumed on `X` or `Y`; a Hausdorff CW complex has CW type. -/
theorem homologicalWhitehead {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SimplyConnectedSpace X] [SimplyConnectedSpace Y] [TauCeti.CWType X] [TauCeti.CWType Y]
    (f : C(X, Y))
    (hf : ∀ n : ℕ, IsIso (((AlgebraicTopology.singularHomologyFunctor
      (ModuleCat.{u} ℤ) n).obj (ModuleCat.of ℤ (ULift.{u} ℤ))).map (TopCat.ofHom f))) :
    ∃ e : X ≃ₕ Y, e.toFun = f := by
  sorry

open scoped ContDiff Manifold in
/-- A compact Hausdorff second-countable smooth manifold without boundary (Euclidean model)
has finite CW type: the Cairns–Whitehead smooth triangulation of GeometricTopology §11.3 makes
it a compact triangulable space, and Tau Ceti's `TauCeti.IsTriangulable.finiteCWType` gives the
finite CW model. -/
theorem compactManifoldFiniteCWType (n : ℕ) (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [IsManifold (𝓡 n) ∞ M]
    [T2Space M] [SecondCountableTopology M] [CompactSpace M] :
    TauCeti.FiniteCWType M := by
  sorry

open scoped ContDiff Manifold in
/-- A compact Hausdorff second-countable smooth manifold with boundary (half-space model)
has finite CW type, by the same route: the smooth triangulation of GeometricTopology §11.3 and
Tau Ceti's `TauCeti.IsTriangulable.finiteCWType`. -/
theorem compactManifoldWithBoundaryFiniteCWType (n : ℕ) [NeZero n] (M : Type u)
    [TopologicalSpace M] [ChartedSpace (EuclideanHalfSpace n) M] [IsManifold (𝓡∂ n) ∞ M]
    [T2Space M] [SecondCountableTopology M] [CompactSpace M] :
    TauCeti.FiniteCWType M := by
  sorry

/-- A simply connected space of CW type (Tau Ceti's `TauCeti.CWType`) whose integral singular
homology vanishes in every degree other than `0` and `n` and is `ℤ` in degree `n ≥ 2` is
homotopy equivalent to the standard sphere `Sⁿ`: Hurewicz, applied inductively, makes `X`
`(n − 1)`-connected (Hatcher, Theorem 4.32, p.366), the Hurewicz map `πₙ(X) → Hₙ(X; ℤ) ≅ ℤ` is
then an isomorphism (Hatcher, Theorem 4.37, p.371, for the pair of `X` and a point), so a
generator is a map `Sⁿ → X` inducing an isomorphism on homology, and homological Whitehead makes
it a homotopy equivalence (Hatcher, Corollary 4.33, p.367). -/
theorem nonempty_homotopyEquiv_sphere_of_homologySphere (n : ℕ) (hn : 2 ≤ n)
    (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] [TauCeti.CWType X]
    (hvanish : ∀ k : ℕ, k ≠ 0 → k ≠ n →
      IsZero (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} ℤ) k).obj
        (ModuleCat.of ℤ (ULift.{u} ℤ))).obj (TopCat.of X)))
    (htop : Nonempty ((((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} ℤ) n).obj
        (ModuleCat.of ℤ (ULift.{u} ℤ))).obj (TopCat.of X)) ≅ ModuleCat.of ℤ (ULift.{u} ℤ))) :
    Nonempty (X ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) := by
  sorry

/-- A compact Hausdorff source and a target of CW type have a mapping space of CW
type, Tau Ceti's `TauCeti.CWType` for the compact-open topology on `C(X, Y)` (Milnor,
Theorem 3, p.276); no metrizability of the source is assumed. Milnor's statement carries no
separation axiom on the compact source, but the function-space steps of its proof (continuity
of evaluation, the exponential law for homotopies into the mapping space) are available for
compact Hausdorff sources; the Hausdorff hypothesis on `X` is kept for that reason. No
separation axiom is needed on `Y`: postcomposition with the equivalence to a CW model `Z` in a
Hausdorff space and with its homotopies, transported through the exponential law for the
compact Hausdorff source, makes `C(X, Y)` homotopy equivalent to `C(X, Z)`. The route makes the
maps from `X` into the metric realization of a simplicial model a metric absolute
neighbourhood retract, which is dominated by a CW complex. -/
theorem finiteSourceMappingCWType {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X] [TauCeti.CWType Y] :
    TauCeti.CWType C(X, Y) := by
  sorry

open scoped Simplicial in
/-- The single generic bar/nerve realization for discrete groups. -/
abbrev groupClassifyingSpace (G : Type u) [Group G] : TopCat.{u} :=
  SSet.toTop.obj (CategoryTheory.nerve (SingleObj G))

open scoped Simplicial in
/-- The unique bar vertex, with its realization inclusion. -/
noncomputable def groupClassifyingSpaceBasepoint (G : Type u) [Group G] :
    groupClassifyingSpace G :=
  (SSet.toTop.map (SSet.const (X := SSet.stdSimplex.obj ⦋0⦌)
    (CategoryTheory.nerveEquiv.symm (SingleObj.star G))))
      ((SSet.toTopSimplex.app ⦋0⦌).inv
        (default : SimplexCategory.toTop.obj ⦋0⦌))

/-- The nerve realization of a discrete group is a K(G,1), including nonabelian G. -/
theorem groupClassifyingSpace_isEMOne (G : Type u) [Group G] :
    TauCeti.IsEilenbergMacLaneSpaceOne G (groupClassifyingSpace G)
      (groupClassifyingSpaceBasepoint G) := by
  sorry

/-- Serre's axioms on a class `C` of abelian groups beyond closure under subobjects, quotients
and extensions (§8.8d): `A ⊗ B` and `Tor₁(A, B)` lie in `C` for `A, B ∈ C`, and the
positive-degree integral homology of `K(A, 1)`, taken on Milnor's classifying space of `A`, lies
in `C` for `A ∈ C` (Serre 1953, Chapter I, axioms (II_A) and (III)). Tau Ceti's torsion classes
satisfy the first two, and the third for finite `A`. -/
structure SatisfiesSerreAxioms (C : ObjectProperty AddCommGrpCat.{0}) : Prop where
  /-- Closure under tensor products of two members. -/
  tensor : ∀ A B : AddCommGrpCat.{0}, C A → C B → C (AddCommGrpCat.of (TensorProduct ℤ A B))
  /-- Closure under `Tor₁` of two members. -/
  tor : ∀ A B : AddCommGrpCat.{0}, C A → C B →
    C (AddCommGrpCat.of (((Tor (ModuleCat.{0} ℤ) 1).obj (ModuleCat.of ℤ A)).obj (ModuleCat.of ℤ B)))
  /-- The `K(A, 1)` axiom: the positive-degree homology of `B(Multiplicative A)` lies in `C`. -/
  eilenbergMacLane : ∀ A : AddCommGrpCat.{0}, C A → ∀ n : ℕ,
    C (AddCommGrpCat.of (((TauCeti.singularChains ℤ).obj
      (TopCat.of (TauCeti.classifyingSpace (Multiplicative A)))).homology (n + 1)))

/-- **Hurewicz modulo a Serre class** (§8.8d): for a Serre class `C` satisfying Serre's axioms
and a simply connected `X` whose homotopy groups `π_i(X)` for `2 ≤ i < n + 2` lie in `C`, the
integral homology `H_i(X; ℤ)` lies in `C` for `0 < i < n + 2`, the Hurewicz homomorphism in
degree `n + 2` is a `C`-isomorphism (kernel and cokernel in `C`, Mathlib's `isoModSerre`), and
the one in degree `n + 3` is a `C`-epimorphism (cokernel in `C`, Mathlib's `epiModSerre`) (Serre
1953, Chapter III, Theorem 1, for all three clauses; Hatcher, *Spectral Sequences in Algebraic
Topology*, Theorem 1.8, p. 14, proves the `C`-isomorphism clause for the finitely generated,
torsion and finite classes). For `C = 0` this is the absolute Hurewicz theorem. -/
theorem hurewicz_isCIso (C : ObjectProperty AddCommGrpCat.{0}) [C.IsSerreClass]
    (hC : SatisfiesSerreAxioms C) (X : Type) [TopologicalSpace X] [SimplyConnectedSpace X]
    (x : X) (n : ℕ)
    (hπ : ∀ i < n, C (AddCommGrpCat.of (Additive (HomotopyGroup (Fin (i + 2)) X x)))) :
    (∀ i, 0 < i → i < n + 2 →
      C (AddCommGrpCat.of (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) i).obj
        (ModuleCat.of ℤ ℤ)).obj (TopCat.of X)))) ∧
    C.isoModSerre (AddCommGrpCat.ofHom
      (HomotopyGroup.hurewiczHom (X := X) (x := x) (ModuleCat.of ℤ ℤ) (n + 1))) ∧
    C.epiModSerre (AddCommGrpCat.ofHom
      (HomotopyGroup.hurewiczHom (X := X) (x := x) (ModuleCat.of ℤ ℤ) (n + 2))) := by
  sorry

/-- **Ordinary representability** (§8.10; Hatcher, Theorem 4.57, p.393, with the fundamental
class and the free homotopy classes of p.394). Let `A` be an abelian group and `K` a space whose
homotopy groups at `k` are trivial in every degree other than `n + 1` (in degree `0`: `K` is path
connected), with `e : π_(n+1)(K, k) ≅ A`. Then the class `ι ∈ H^(n+1)(K; A)` whose Kronecker
evaluation on the Hurewicz image of every `a ∈ π_(n+1)(K, k)` is `e a` represents
`H^(n+1)(-; A)` on spaces of CW type: for every space `X` of CW type every class of
`H^(n+1)(X; A)` is `f*ι` for some map `f : X → K`, and two maps with the same pullback of `ι` are
homotopic. No CW structure, separation axiom or finiteness is assumed of `K`, and `X` may be
empty or disconnected. -/
theorem ordinaryEMRepresentability (A : Type u) [AddCommGroup A] (n : ℕ)
    (K : Type u) [TopologicalSpace K] (k : K)
    (hK : ∀ i, i ≠ n + 1 → Subsingleton (HomotopyGroup (Fin i) K k))
    (e : HomotopyGroup (Fin (n + 1)) K k ≃* Multiplicative A) :
    ∃ ι : (TopCat.of K).singularCohomology (ModuleCat.of ℤ (ULift.{u} ℤ)) ℤ
        (ModuleCat.of ℤ A) (n + 1),
      (∀ a : HomotopyGroup (Fin (n + 1)) K k,
        ((TopCat.of K).singularKronecker ℤ (n + 1) ι).hom
            ((HomotopyGroup.hurewicz (ModuleCat.of ℤ (ULift.{u} ℤ)) n a).hom 1) =
          Multiplicative.toAdd (e a)) ∧
      ∀ (X : Type u) [TopologicalSpace X] [TauCeti.CWType X],
        (∀ c : (TopCat.of X).singularCohomology (ModuleCat.of ℤ (ULift.{u} ℤ)) ℤ
            (ModuleCat.of ℤ A) (n + 1),
          ∃ f : C(X, K), TopCat.singularCohomologyMap (TopCat.ofHom f) (n + 1) ι = c) ∧
        ∀ f g : C(X, K), TopCat.singularCohomologyMap (TopCat.ofHom f) (n + 1) ι =
            TopCat.singularCohomologyMap (TopCat.ofHom g) (n + 1) ι → f.Homotopic g := by
  sorry

/-- Proper extension retains a jointly proper map on the entire cylinder.
Layer 8.5 proves this for strongly locally finite CW pairs and their product pairs. -/
def HasProperHomotopyExtensionProperty {X : Type u} [TopologicalSpace X]
    (A : Set X) : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y],
    ∀ (f : C(X, Y)), IsProperMap f →
    ∀ (H : C(unitInterval × A, Y)), IsProperMap H →
      (∀ a : A, H (0, a) = f (a : X)) →
      ∃ K : C(unitInterval × X, Y), IsProperMap K ∧
        (∀ x : X, K (0, x) = f x) ∧
        (∀ (t : unitInterval) (a : A), K (t, (a : X)) = H (t, a))

/-- A proper homotopy inverse of a subspace inclusion is rectified to a proper strong
deformation retraction, using proper extension and its cylinder corollary. The hypotheses
spell out that the inclusion `A ↪ X` is proper with proper homotopy inverse `g` and jointly
proper homotopies `H : g ∘ incl ≃ id` on `I × A` and `K : incl ∘ g ≃ id` on `I × X`, the data
of Tau Ceti's `ContinuousMap.HasProperHomotopyInverse`. Closedness of `A` follows from
properness of the inclusion. -/
theorem properStrongDeformationRetract_of_inverse
    {X : Type u} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    (A : Set X) (hA : HasProperHomotopyExtensionProperty A)
    (hincl : IsProperMap (Subtype.val : A → X)) (g : C(X, A)) (hg : IsProperMap g)
    (H : ContinuousMap.Homotopy (g.comp ⟨Subtype.val, continuous_subtype_val⟩)
      (ContinuousMap.id A))
    (K : ContinuousMap.Homotopy
      ((⟨Subtype.val, continuous_subtype_val⟩ : C(A, X)).comp g) (ContinuousMap.id X))
    (hH : IsProperMap H) (hK : IsProperMap K) :
    ∃ r : C(X, A), IsProperMap r ∧ (∀ a : A, r (a : X) = a) ∧
      ∃ H : (ContinuousMap.id X).HomotopyRel
        ((⟨Subtype.val, continuous_subtype_val⟩ : C(A, X)).comp r) A,
        IsProperMap H := by
  sorry

/-! ## Layer 8: smooth representatives and free actions of finite groups -/

open scoped ContDiff Manifold in
/-- **Transverse circle classifying map** (§8.13). On a compact boundaryless smooth
manifold `M` (Hausdorff, second countable, any finite-dimensional real model `I`), every
integral degree-one class `a` is the pullback of a generator of `H¹(Circle; ℤ)` along a smooth
map `f : M → Circle` whose derivative is surjective at every point of `f⁻¹(1)`: `1` is a regular
value and `f⁻¹(1)` is a compact embedded codimension-one submanifold.
The generator is quantified; the README fixes the one given by the positive loop
`t ↦ exp(2πit)`, and either generator is carried to the other by complex conjugation. -/
theorem exists_transverse_circle_classifying_map
    {E H M : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] [TopologicalSpace M] (I : ModelWithCorners ℝ E H) [ChartedSpace H M]
    [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] [SecondCountableTopology M]
    [CompactSpace M]
    (b : Module.Basis (Fin 1) ℤ (singularCohomology ℤ (TopCat.of Circle) 1))
    (a : singularCohomology ℤ (TopCat.of M) 1) :
    ∃ f : C^∞⟮I, M; 𝓡 1, Circle⟯,
      (TopCat.singularCohomologyMap (R := ModuleCat.of ℤ ℤ) (k := ℤ) (M := ModuleCat.of ℤ ℤ)
        (TopCat.ofHom ⟨f, f.contMDiff.continuous⟩) 1) (b 0) = a ∧
      ∀ x : M, f x = 1 → Function.Surjective (mfderiv I (𝓡 1) f x) := by
  sorry

/-- **Non-freeness of `C_p × C_p` on spheres** (§8.15; Hatcher, Section 4.2, Exercise 28,
p. 391). For every prime `p` and every `n ≥ 0`, no continuous action of `C_p × C_p`, the
multiplicative wrapper of `ZMod p × ZMod p`, on the unit sphere of
`EuclideanSpace ℝ (Fin (n + 1))` is free: some nonidentity element fixes a point. For a finite
group, continuity of each translation is continuity of the action for the discrete topology. No
linearity, smoothness or cellularity of the action is assumed, and `S⁰` is included. -/
theorem elementaryAbelianPair_sphere_action_has_stabilizer (p n : ℕ) (hp : p.Prime)
    [MulAction (Multiplicative (ZMod p × ZMod p))
      ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1)]
    (hcont : ∀ g : Multiplicative (ZMod p × ZMod p),
      Continuous fun x : ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) => g • x) :
    ∃ g : Multiplicative (ZMod p × ZMod p), g ≠ 1 ∧
      ∃ x : ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1), g • x = x := by
  sorry

end

end TauCetiRoadmap.AlgebraicTopology
