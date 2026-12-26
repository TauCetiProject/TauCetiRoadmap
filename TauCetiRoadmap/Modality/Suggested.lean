module

public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.FreeAlgebra
public import Mathlib.Data.Matrix.Composition
public import Mathlib.LinearAlgebra.Matrix.Reindex
public import Mathlib.Logic.Equiv.Fin.Basic
public import Mathlib.Topology.Semicontinuity.Defs
public import TauCeti.RepresentationTheory.Quiver.AdmissibleIdeal.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.CategoryTheory.Linear.FunctorCategory
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
public import Mathlib.AlgebraicGeometry.Morphisms.Separated
public import Mathlib.Topology.Constructible
public import Mathlib.Topology.KrullDimension
public import TauCeti.AlgebraicGeometry.GroupAction.Orbit.Dimension
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import TauCeti.RepresentationTheory.Quiver.Reflection.DimensionVector
public import TauCeti.RepresentationTheory.Quiver.Representation.DimensionVector
public import TauCeti.RepresentationTheory.Quiver.Representation.FiniteDimensional

/-!
# Modality of algebraic group actions and families of representations

The roadmap is README.md. This file is not the roadmap and is not exhaustive.
The target proofs are admitted. Block evaluation includes a checked compatibility lemma.

In Layers 0–2, `dimG` uses the supremum of n for which n + d is bounded by the
dimension of a nonempty d-stratum. This keeps the empty locus at bottom in
`WithBot ℕ∞` and avoids truncated subtraction. For connected groups, `topFamilies`
counts the components attaining this bound (§1.5). The two estimates of §2.4
use the traces of constructible parameter spaces on rational points.

Layer 4 sets up the matrix coordinates used in Layers 5 and 6. By §4.2,
`endStrataSup` computes the modality plus the full base-change group dimension
and `endTopCount` computes the multiplicity. The comparisons with `dimG` and
`topFamilies` for the actual base-change action belong to §4.2. Section 5.4
uses the dense summand locus for the canonical decomposition and the Euler
identity for orbit codimension. The maximum over all partitions is a separate
statement. The doubled matrices in §5.5 model moment fibres and their projection.

The prototypes for §§6.1–6.2 use coordinates on closed points of the fixed-unit
law space. The dimension of a locus is taken after closure in the affine scheme.
The threshold construction of §6.2 computes mₙ. The families in §§6.1 and 6.3 follow
BiserialAlgebras §0.2. The bound-quiver statements in §§6.4–6.5 use the
path-algebra action. The comparison with fixed-idempotent varieties, component
decomposition, and strict wildness in dimension-vector coordinates are in the text.

The following statements in the roadmap need geometric constructions beyond these signatures.

* Rosenlicht's partitions (§1.3) use geometric quotients of action groupoids.
* Sumihiro's theorem (§3.0) needs linearised embeddings and invariant affine torus charts.
* The torus theorem (§3.1) passes from weight spaces on affine charts to arbitrary
  irreducible torus varieties by equivariant normalisation and an invariant open cover.
* Knop's comparison (§3.2) uses Sumihiro's equivariant embeddings and the characters
  of rational semi-invariants.
* Vinberg's theorem (§3.3) needs a Borel subgroup and its unipotent radical acting
  as group objects over `Spec k`, starting from the Hopf-algebra description.
* Popov's visibility theorem (§3.4) uses the fibres of the affine invariant quotient.
* Akhiezer's maximum (§3.5) needs equivariant birational models and Borel eigenvectors
  in the homogeneous coordinate ring of a projective model.
* Popov's classification (§3.6) uses induced varieties and invariant affine torus charts.
* Component decomposition and its Ext¹ criterion (§6.4) need direct-sum loci and
  extensions for finitely generated algebras with fixed idempotents. Here
  `genericCount_directSum` assumes the component decomposition for a bound quiver.
* Geiß's local formula (§7.1) needs the unreduced module scheme and the identification
  of its tangent spaces with cocycles computing self-Ext.
* The Geiß–de la Peña formula (§7.2) needs the scheme of algebra laws with varying unit
  and its tangent spaces of Hochschild 2-cocycles.
* The inertia equivalence (§8.1) needs the action quotient and inertia on one fppf site.
* Soibelman's equality (§8.2) uses the dimension of algebraic stacks to pass from
  `dimG_add_groupDim_eq_stabilizerFamily` to the quotient by the group.
* The very good criterion (§8.3) uses the quotient by diagonal scalars and its
  stabilisers. The numerical estimate here is `endStratum_dim_lt`.
-/

open CategoryTheory Limits MonoidalCategory CartesianMonoidalCategory MonObj AlgebraicGeometry
open scoped CategoryTheory.Obj

public noncomputable section

open TauCeti

namespace TauCetiRoadmap.Modality

open TauCeti.SchemeAction

universe u

variable {k : Type u} [Field k]
  (G : Over (Spec (.of k))) {X : Over (Spec (.of k))} [GrpObj G] [ModObj G X]

local notation "pt" => 𝟙_ (Over (Spec (CommRingCat.of k)))

/-- The trace of a scheme subset on rational points, used for constructible loci in §0.1. -/
def trace (U : Set X.left) : Set (pt ⟶ X) :=
  {x | Set.range x.left ⊆ U}

/-- Dimension of the closure in the ambient scheme of a set of rational points (§0.1). -/
def locusDim (Y : Set (pt ⟶ X)) : WithBot ℕ∞ :=
  topologicalKrullDim ↥(closure (⋃ x ∈ Y, Set.range x.left))

/-- The part of a locus with geometric orbit dimension d (§0.2). -/
def orbitPart (Y : Set (pt ⟶ X)) (d : ℕ) : Set (pt ⟶ X) :=
  {x ∈ Y | topologicalKrullDim ↥(orbitClosure G x) = (d : ℕ∞)}

/-- The number of parameters (§1.1). A stratum contributes all n with n + d ≤ dim Y(d).
An empty stratum contributes no n, even for d = 0. -/
def dimG (Y : Set (pt ⟶ X)) : WithBot ℕ∞ :=
  ⨆ (d : ℕ) (n : ℕ) (_ : ((n + d : ℕ) : ℕ∞) ≤ locusDim (orbitPart G Y d)), ((n : ℕ∞) : WithBot ℕ∞)

/-- A finite collection of orbits covering the given locus, with representatives in it. -/
def finiteOrbits (Y : Set (pt ⟶ X)) : Prop :=
  ∃ R : Set (pt ⟶ X), R.Finite ∧ R ⊆ Y ∧ ∀ x ∈ Y, ∃ y ∈ R, ∃ g : pt ⟶ G, g • y = x

/-- The number of top-dimensional families for a connected group (§1.5).
Count each component of the closure of the d-stratum with dimension dimG Y + d.
The stratum index records the common orbit dimension on the corresponding piece. -/
def topFamilies (Y : Set (pt ⟶ X)) : ℕ∞ :=
  ENat.card (Σ d : ℕ, {C : Set ↥(closure (⋃ x ∈ orbitPart G Y d, Set.range x.left)) //
    C ∈ irreducibleComponents _ ∧
    topologicalKrullDim ↥C = dimG G Y + ((d : ℕ∞) : WithBot ℕ∞)})

/-- The scheme of pairs (g,x) with g acting trivially on x (§8.1). -/
def stabilizerFamily (X : Over (Spec (.of k))) [ModObj G X] : Over (Spec (.of k)) :=
  equalizer (ModObj.smul (M := G) (X := X)) (snd G X)

variable [IsAlgClosed k]
  [LocallyOfFiniteType G.hom] [CompactSpace G.left] [IsAffine G.left] [IsReduced G.left]
  [LocallyOfFiniteType X.hom] [CompactSpace X.left] [IsSeparated X.hom] [IsReduced X.left]

/-- Stabiliser formula for a constructible invariant locus (§1.1), in additive form.
Only nonempty stabiliser strata enter the supremum. -/
theorem dimG_add_groupDim (U : Set X.left) (hU : Topology.IsConstructible U)
    (h : ∀ (g : pt ⟶ G) x, x ∈ trace (X := X) U → g • x ∈ trace (X := X) U) :
    dimG G (X := X) (trace U) + topologicalKrullDim G.left =
      ⨆ x ∈ trace (X := X) U,
        locusDim (X := X) {y ∈ trace (X := X) U |
          topologicalKrullDim (stabilizer G y).left = topologicalKrullDim (stabilizer G x).left} +
        topologicalKrullDim (stabilizer G x).left := by
  sorry

/-- The stabiliser scheme over the whole variety has dimension dim G plus the
modality (§1.1). This is the scheme calculation used for the inertia stack in §8.2. -/
theorem dimG_add_groupDim_eq_stabilizerFamily [Nonempty X.left] :
    dimG G (X := X) Set.univ + topologicalKrullDim G.left =
      topologicalKrullDim (stabilizerFamily G X).left := by
  sorry

/-- Farnsteiner’s finiteness criterion with the identity-component reduction (§1.2). -/
theorem dimG_eq_zero_iff [Nonempty X.left] :
    dimG G (X := X) Set.univ = 0 ↔ finiteOrbits G (X := X) Set.univ := by
  sorry

/-- Finite stable cover by sets of constant orbit dimension (§1.4, Popov, Lemma 2).
The cover members need not be disjoint or locally closed. -/
theorem dimG_of_cover [ConnectedSpace G.left] [Nonempty X.left]
    {J : Type*} [Finite J] (C : J → Set (pt ⟶ X)) (d : J → ℕ)
    (hcover : (⋃ i, C i) = Set.univ)
    (hirr : ∀ i, IsIrreducible (closure (⋃ x ∈ C i, Set.range x.left)))
    (hstable : ∀ i (g : pt ⟶ G) x, x ∈ C i → g • x ∈ C i)
    (hd : ∀ i, orbitPart G (C i) (d i) = C i) :
    dimG G (X := X) Set.univ =
      ⨆ (i : J) (n : ℕ) (_ : ((n + d i : ℕ) : ℕ∞) ≤ locusDim (C i)),
        ((n : ℕ∞) : WithBot ℕ∞) := by
  sorry

/-- At modality zero the top-dimensional families count the actual orbits (§1.5). -/
theorem topFamilies_eq_orbit_count [ConnectedSpace G.left]
    (U : Set X.left) (hU : Topology.IsConstructible U)
    (h : ∀ (g : pt ⟶ G) x, x ∈ trace (X := X) U → g • x ∈ trace (X := X) U)
    (hzero : dimG G (X := X) (trace U) = 0) :
    topFamilies G (X := X) (trace U) =
      (MulAction.orbit (pt ⟶ G) '' trace (X := X) U).encard := by
  sorry

/-- Crawley-Boevey's finite-orbit comparison (§2.1). The action of H is the restriction
along a closed immersion of groups. Each intersection is taken inside the slice Z. -/
theorem dimG_eq_of_finite_intersections
    (H : Over (Spec (.of k))) [GrpObj H] [ModObj H X]
    [LocallyOfFiniteType H.hom] [CompactSpace H.left] [IsAffine H.left] [IsReduced H.left]
    (i : H ⟶ G) [IsMonHom i] [IsClosedImmersion i.left]
    (hact : ModObj.smul (M := H) (X := X) = (i ⊗ₘ 𝟙 X) ≫ ModObj.smul (M := G) (X := X))
    (U V : Set X.left) (hU : Topology.IsConstructible U) (hV : Topology.IsConstructible V)
    (hZ : ∀ (h : pt ⟶ H) x, x ∈ trace (X := X) V → h • x ∈ trace (X := X) V)
    (hcover : ∀ x : pt ⟶ X, x ∈ trace (X := X) U ↔
      ∃ y ∈ trace (X := X) V, ∃ g : pt ⟶ G, g • y = x)
    (hf : ∀ x ∈ trace (X := X) U,
      finiteOrbits H (X := X) {z ∈ trace (X := X) V | ∃ g : pt ⟶ G, g • x = z}) :
    dimG H (X := X) (trace V) = dimG G (X := X) (trace U) := by
  sorry

/-- Popov's comparison for equivariant surjections of irreducible varieties (§2.2). -/
theorem dimG_le_of_surjective [ConnectedSpace G.left] [IrreducibleSpace X.left]
    {Y : Over (Spec (.of k))} [ModObj G Y] [LocallyOfFiniteType Y.hom]
    [CompactSpace Y.left] [IsSeparated Y.hom] [IsReduced Y.left] [IrreducibleSpace Y.left]
    (f : X ⟶ Y) [IsModHom G f] [Surjective f.left] :
    dimG G (X := Y) Set.univ ≤ dimG G (X := X) Set.univ := by
  sorry

/-- An orbit-meeting constructible subset bounds the modality from above (§2.4). -/
theorem dimG_le_locusDim_of_meets_orbits
    (U V : Set X.left) (hU : Topology.IsConstructible U) (hV : Topology.IsConstructible V)
    (hne : (trace (X := X) U).Nonempty)
    (hstable : ∀ (g : pt ⟶ G) x, x ∈ trace (X := X) U → g • x ∈ trace (X := X) U)
    (hsub : trace (X := X) V ⊆ trace (X := X) U)
    (hmeets : ∀ x ∈ trace (X := X) U, ∃ g : pt ⟶ G, g • x ∈ trace (X := X) V) :
    dimG G (X := X) (trace U) ≤ locusDim (X := X) (trace V) := by
  sorry

/-- A bound on the dimensions of orbit preimages gives a lower bound on
the modality (§2.4). The parameter space T carries no group action. -/
theorem locusDim_le_dimG_add_of_orbit_preimages
    {T : Over (Spec (.of k))} [LocallyOfFiniteType T.hom] [CompactSpace T.left]
    [IsSeparated T.hom] [IsReduced T.left] (f : T ⟶ X)
    (U : Set X.left) (V : Set T.left) (hU : Topology.IsConstructible U)
    (hV : Topology.IsConstructible V) (hne : (trace (X := X) U).Nonempty)
    (hstable : ∀ (g : pt ⟶ G) x, x ∈ trace (X := X) U → g • x ∈ trace (X := X) U)
    (himage : ∀ t ∈ trace (X := T) V, t ≫ f ∈ trace (X := X) U)
    (d : ℕ) (hpre : ∀ x ∈ trace (X := X) U,
      locusDim (X := T) {t ∈ trace (X := T) V | t ≫ f ∈ MulAction.orbit (pt ⟶ G) x} ≤
        ((d : ℕ∞) : WithBot ℕ∞)) :
    locusDim (X := T) (trace V) ≤ dimG G (X := X) (trace U) + ((d : ℕ∞) : WithBot ℕ∞) := by
  sorry

end TauCetiRoadmap.Modality

namespace TauCetiRoadmap.Modality

universe u v w

variable (Q : Type v) [Quiver.{w} Q] [Fintype Q] [∀ a b : Q, Fintype (a ⟶ b)]
  [DecidableEq Q]

/-- The fundamental region in the vertex lattice (§5.1). -/
def inFundamentalRegion (b : Q → ℤ) : Prop :=
  b ≠ 0 ∧ 0 ≤ b ∧ ((Quiver.underlyingGraph Q).induce {i | b i ≠ 0}).Connected ∧
    ∀ i, titsPolarForm Q b (Pi.single i 1) ≤ 0

/-- Positive roots for a loopless quiver via finite strings of simple reflections (§5.1). -/
def isPositiveRoot (α : Q → ℕ) : Prop :=
  α ≠ 0 ∧ ∃ b : Q → ℤ, ((∃ i, b = Pi.single i 1) ∨ inFundamentalRegion Q b) ∧
    Relation.ReflTransGen (fun x y : Q → ℤ => ∃ i, vertexPreReflection Q i x = y)
      b (fun i => (α i : ℤ))

/-- The parameter value in Kac's theorem at a positive root (§5.2). -/
def parameterValue (α : Q → ℕ) : ℤ :=
  1 - titsForm Q (fun i => (α i : ℤ))

/-- Kac's nonemptiness assertion (§5.2). -/
theorem exists_indecomposable_iff (k : Type u) [Field k] [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (α : Q → ℕ) :
    (∃ M : QuiverRep.{u, v, w, u} k Q,
      IsFinDim k Q M ∧ Indecomposable M ∧ dimVector M = α) ↔
      isPositiveRoot Q α := by
  sorry

/-- Matrix coordinates of the affine arrow space with the target row first (§4.2). -/
abbrev Entries (α : Q → ℕ) :=
  Σ i : Q, Σ j : Q, (i ⟶ j) × Fin (α j) × Fin (α i)

variable (k : Type u) [Field k] (α : Q → ℕ)

/-- Interpret an arrow tuple on the coordinate spaces at the vertices (§4.2). -/
def ofEntries (x : Entries Q α → k) : QuiverRep.{u, v, w, u} k Q :=
  Paths.lift
    { obj := fun i ↦ ModuleCat.of k (Fin (α i) → k)
      map := fun {i j} a ↦ ModuleCat.ofHom
        (Matrix.mulVecLin (Matrix.of fun r c ↦ x ⟨i, j, a, r, c⟩)) }

/-- A rational point of the arrow space as the kernel of evaluation (§4.2). -/
def evalPoint (x : Entries Q α → k) : PrimeSpectrum (MvPolynomial (Entries Q α) k) :=
  ⟨RingHom.ker (MvPolynomial.aeval x), RingHom.ker_isPrime _⟩

/-- Closure in the arrow space of a locus with prescribed endomorphism dimension (§4.2). -/
def endStratumClosure (P : QuiverRep.{u, v, w, u} k Q → Prop) (s : ℕ) :
    Set (PrimeSpectrum (MvPolynomial (Entries Q α) k)) :=
  closure (evalPoint Q k α '' {x | P (ofEntries Q k α x) ∧
    Module.finrank k (ofEntries Q k α x ⟶ ofEntries Q k α x) = s})

/-- Supremum of stratum dimensions plus stabiliser dimensions, before subtraction.
The coordinate expression in §4.2 is used to test §§5.2–5.3 on actual representations. -/
def endStrataSup (P : QuiverRep.{u, v, w, u} k Q → Prop) : WithBot ℕ∞ :=
  ⨆ s : ℕ, topologicalKrullDim ↥(endStratumClosure Q k α P s) + ((s : ℕ∞) : WithBot ℕ∞)

/-- Kac's parameter theorem for the indecomposable locus in additive form (§5.2). -/
theorem endStrataSup_indecomposable [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : isPositiveRoot Q α) :
    0 ≤ parameterValue Q α ∧
    endStrataSup Q k α Indecomposable =
      (((∑ i, α i ^ 2) + (parameterValue Q α).toNat : ℕ) : ℕ∞) := by
  sorry

/-- The count in §1.5 on arrow matrices. Since the stabiliser dimension is s,
the dimension of a contributing component plus s equals the supremum in §4.2. -/
def endTopCount (P : QuiverRep.{u, v, w, u} k Q → Prop) : ℕ∞ :=
  ENat.card (Σ s : ℕ, {C : Set ↥(endStratumClosure Q k α P s) //
    C ∈ irreducibleComponents _ ∧
    topologicalKrullDim ↥C + ((s : ℕ∞) : WithBot ℕ∞) = endStrataSup Q k α P})

/-- Kac's Theorem C, multiplicity statement (§5.2). -/
theorem endTopCount_indecomposable [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : isPositiveRoot Q α) :
    endTopCount Q k α Indecomposable = 1 := by
  sorry

/-- Crawley-Boevey's formula for a fixed multiset of summand dimensions (§5.3). -/
theorem endStrataSup_summands [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (r : ℕ) (hr : 0 < r) (β : Fin r → Q → ℕ)
    (hβ : ∀ j, isPositiveRoot Q (β j)) (hsum : ∑ j, β j = α) :
    endStrataSup Q k α (fun M ↦ ∃ N : Fin r → QuiverRep.{u, v, w, u} k Q,
      (∀ j, IsFinDim k Q (N j) ∧ Indecomposable (N j) ∧ dimVector (N j) = β j) ∧
      Nonempty (M ≅ ⨁ N)) =
      (((∑ i, α i ^ 2) + ∑ j, (parameterValue Q (β j)).toNat : ℕ) : ℕ∞) := by
  sorry

/-- All positive-root partitions compete for the modality of the full arrow space (§5.4).
Every coordinate representation is finite-dimensional. Both sides include dim G(α). -/
theorem endStrataSup_all [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) :
    IsGreatest {m : WithBot ℕ∞ | ∃ (r : ℕ) (β : Fin r → Q → ℕ),
      0 < r ∧ (∀ j, isPositiveRoot Q (β j)) ∧ ∑ j, β j = α ∧
      m = (((∑ i, α i ^ 2) + ∑ j, (parameterValue Q (β j)).toNat : ℕ) : ℕ∞)}
      (endStrataSup Q k α (IsFinDim k Q)) := by
  sorry

/-- A list of dimensions is canonical when the corresponding direct-sum locus
is dense in the affine arrow space (§5.4). Loci are constructible by §5.3. -/
def isCanonicalDecomposition {r : ℕ} (β : Fin r → Q → ℕ) : Prop :=
  Dense (evalPoint Q k α '' {x | ∃ N : Fin r → QuiverRep.{u, v, w, u} k Q,
    (∀ j, IsFinDim k Q (N j) ∧ Indecomposable (N j) ∧ dimVector (N j) = β j) ∧
    Nonempty (ofEntries Q k α x ≅ ⨁ N)})

/-- A canonical decomposition into positive roots exists (§5.4). -/
theorem exists_canonicalDecomposition [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) :
    ∃ (r : ℕ) (β : Fin r → Q → ℕ), 0 < r ∧ (∀ j, isPositiveRoot Q (β j)) ∧
      ∑ j, β j = α ∧ isCanonicalDecomposition Q k α β := by
  sorry

/-- Kac's criterion (§5.4). The diagonal dimensions assert that the summands
are Schur. Equality of the off-diagonal Hom dimensions with the Euler form
expresses vanishing of Ext¹ for each ordered pair of distinct positions. -/
theorem isCanonicalDecomposition_iff [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) {r : ℕ} (β : Fin r → Q → ℕ) (hsum : ∑ j, β j = α) :
    isCanonicalDecomposition Q k α β ↔
      ∃ N : Fin r → QuiverRep.{u, v, w, u} k Q,
        (∀ j, IsFinDim k Q (N j) ∧ dimVector (N j) = β j ∧
          Module.finrank k (N j ⟶ N j) = 1) ∧
        ∀ i j, i ≠ j → (Module.finrank k (N i ⟶ N j) : ℤ) =
          eulerForm Q (fun a => (β i a : ℤ)) (fun a => (β j a : ℤ)) := by
  sorry

/-- A general orbit has the least codimension, computed as dim End minus the Tits
form. Only the canonical summands contribute to this parameter count (§5.4). -/
theorem genericOrbitCodim_of_canonical [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) {r : ℕ} (β : Fin r → Q → ℕ) (hc : isCanonicalDecomposition Q k α β) :
    IsLeast (Set.range fun x : Entries Q α → k =>
      (Module.finrank k (ofEntries Q k α x ⟶ ofEntries Q k α x) : ℤ) -
        titsForm Q (fun i => (α i : ℤ))) (∑ j, parameterValue Q (β j)) := by
  sorry

/-- The locally closed orbit of a matrix tuple is open exactly when it is dense.
An open orbit exists if and only if all canonical summands are real (§5.4). -/
theorem exists_denseOrbit_iff [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) {r : ℕ} (β : Fin r → Q → ℕ) (hc : isCanonicalDecomposition Q k α β) :
    (∃ x : Entries Q α → k, Dense (evalPoint Q k α ''
      {y | Nonempty (ofEntries Q k α x ≅ ofEntries Q k α y)})) ↔
      ∀ j, parameterValue Q (β j) = 0 := by
  sorry

end TauCetiRoadmap.Modality

namespace TauCetiRoadmap.Modality.Moment

universe u v w

variable (Q : Type v) [Quiver.{w} Q] [Fintype Q] [∀ a b : Q, Fintype (a ⟶ b)]
  [DecidableEq Q] (k : Type u) [Field k] (α : Q → ℕ)

/-- Two copies of the arrow entries (§5.5). The second records each reverse arrow
with the same index as the transposed coordinate of the original arrow. -/
abbrev DoubleEntries := Entries Q α ⊕ Entries Q α

/-- The arrow matrix from i to j in a doubled representation (§5.5). -/
def forward (z : DoubleEntries Q α → k) {i j : Q} (a : i ⟶ j) :
    Matrix (Fin (α j)) (Fin (α i)) k :=
  Matrix.of fun r c ↦ z (.inl ⟨i, j, a, r, c⟩)

/-- The independent matrix on the reverse arrow from j to i (§5.5). -/
def backward (z : DoubleEntries Q α → k) {i j : Q} (a : i ⟶ j) :
    Matrix (Fin (α i)) (Fin (α j)) k :=
  Matrix.of fun r c ↦ z (.inr ⟨i, j, a, c, r⟩)

/-- Matrix coordinates of `TauCeti.QuiverRep.momentMap` at a vertex (§5.5).
In the standard vertex bases add `forward * backward` at the head and subtract
`backward * forward` at the tail. For the comparison with the doubled quiver,
reindex the sums along the equivalence with the universe-lifted arrows. -/
def moment (z : DoubleEntries Q α → k) (i : Q) : Matrix (Fin (α i)) (Fin (α i)) k :=
  (∑ j : Q, ∑ a : j ⟶ i, forward Q k α z a * backward Q k α z a) -
    ∑ j : Q, ∑ a : i ⟶ j, backward Q k α z a * forward Q k α z a

/-- The moment equations with scalar value at each vertex (§5.5). -/
def hasValue (weight : Q → k) (z : DoubleEntries Q α → k) : Prop :=
  ∀ i, moment Q k α z i = weight i • (1 : Matrix (Fin (α i)) (Fin (α i)) k)

/-- Closed points over a locus in the original arrow space under the projection
forgetting all reverse arrows on the moment fibre (§5.5). -/
def fiberOver (weight : Q → k) (U : Set (QuiverRep.{u, v, w, u} k Q)) :
    Set (PrimeSpectrum (MvPolynomial (DoubleEntries Q α) k)) :=
  {p | ∃ z : DoubleEntries Q α → k, p.asIdeal = RingHom.ker (MvPolynomial.aeval z) ∧
    hasValue Q k α weight z ∧ ofEntries Q k α (z ∘ Sum.inl) ∈ U}

/-- The projection image in terms of direct summands (§5.5, Crawley-Boevey,
Theorem 3.3). The pairing with every summand dimension must vanish in k. -/
theorem lift_iff [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) (weight : Q → k) (x : Entries Q α → k) :
    (∃ z : DoubleEntries Q α → k, z ∘ Sum.inl = x ∧ hasValue Q k α weight z) ↔
      ∀ M N : QuiverRep.{u, v, w, u} k Q, (ofEntries Q k α x ≅ M ⊞ N) →
        ∑ i, weight i * (dimVector M i : k) = 0 := by
  sorry

/-- Crawley-Boevey's projection formula (§5.5, Lemma 3.4), adding the dimension
of the full base-change group to both sides to use the endomorphism strata. -/
theorem dim_fiberOver [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) (weight : Q → k) (hweight : ∑ i, weight i * (α i : k) = 0)
    (U : Set (QuiverRep.{u, v, w, u} k Q))
    (hstable : ∀ M N, M ∈ U → (M ≅ N) → N ∈ U)
    (hc : ∃ V : Set (PrimeSpectrum (MvPolynomial (Entries Q α) k)),
      Topology.IsConstructible V ∧ ∀ x, ofEntries Q k α x ∈ U ↔ evalPoint Q k α x ∈ V)
    (hlift : ∀ x, ofEntries Q k α x ∈ U →
      ∃ z : DoubleEntries Q α → k, z ∘ Sum.inl = x ∧ hasValue Q k α weight z) :
    topologicalKrullDim ↥(closure (fiberOver Q k α weight U)) + ((∑ i, α i ^ 2 : ℕ) : ℕ∞) =
      endStrataSup Q k α (· ∈ U) + (Nat.card (Entries Q α) : ℕ∞) := by
  sorry

/-- Crawley-Boevey's fibre dimension formula (§5.5). An empty supremum gives bottom.
The orthogonality equations live in the ground field. -/
theorem dim_fiber [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : α ≠ 0) (weight : Q → k) (hweight : ∑ i, weight i * (α i : k) = 0) :
    topologicalKrullDim ↥(closure (fiberOver Q k α weight Set.univ)) =
      ⨆ (r : ℕ) (_ : 0 < r) (β : Fin r → Q → ℕ) (_ : ∑ j, β j = α)
        (_ : ∀ j, isPositiveRoot Q (β j)) (_ : ∀ j, ∑ i, weight i * (β j i : k) = 0),
        (((Nat.card (Entries Q α) + ∑ j, (parameterValue Q (β j)).toNat : ℕ) : ℕ∞) :
          WithBot ℕ∞) := by
  sorry

/-- The numerical criterion for very good quiver quotients in any characteristic (§8.3).
The stabiliser after removing diagonal scalars has dimension s − 1. -/
theorem endStratum_dim_lt [IsAlgClosed k]
    (hQ : (Quiver.underlyingGraph Q).Connected) (hloop : ∀ i : Q, IsEmpty (i ⟶ i))
    (hα : inFundamentalRegion Q (fun i ↦ (α i : ℤ)))
    (hstrict : ∀ (r : ℕ), 2 ≤ r → ∀ β : Fin r → Q → ℕ,
      (∀ j, isPositiveRoot Q (β j)) → ∑ j, β j = α →
        ∑ j, parameterValue Q (β j) < parameterValue Q α)
    (s : ℕ) (hs : 1 < s) :
    topologicalKrullDim ↥(endStratumClosure Q k α (IsFinDim k Q) s) +
        ((s - 1 : ℕ) : ℕ∞) < (Nat.card (Entries Q α) : ℕ∞) := by
  sorry

end TauCetiRoadmap.Modality.Moment

namespace TauCetiRoadmap.Modality.Laws

universe u v

variable {k : Type u} [Field k] {r : ℕ} {e : Fin r}

/-- A multiplication table on a fixed basis, with basis vector e as unit (§6.2). -/
structure Law (k : Type u) [Field k] {r : ℕ} (e : Fin r) where
  /-- Coefficient of the third basis vector in the product of the first two. -/
  c : Fin r × Fin r × Fin r → k
  /-- Left unit equations. -/
  left : ∀ i j, c (e, i, j) = if i = j then 1 else 0
  /-- Right unit equations. -/
  right : ∀ i j, c (i, e, j) = if i = j then 1 else 0
  /-- Associativity on basis triples. -/
  assoc : ∀ i j l m, ∑ a, c (i, j, a) * c (a, l, m) =
    ∑ a, c (j, l, a) * c (i, a, m)

/-- Kernel of evaluation at the given coordinates. -/
def point {I : Type} (x : I → k) : PrimeSpectrum (MvPolynomial I k) :=
  ⟨RingHom.ker (MvPolynomial.aeval x), RingHom.ker_isPrime _⟩

/-- Zariski topology on the fixed-unit space of algebra laws. -/
instance : TopologicalSpace (Law k e) :=
  TopologicalSpace.induced (fun A : Law k e ↦ point A.c) inferInstance

/-- Multiplicative unital basis images in matrices with coefficients in R.
For R = k these are left modules (§4.1), and for the free algebra they encode
left actions on a right-free bimodule (§6.1). -/
def actions (A : Law k e) (n : ℕ) (R : Type u) [Semiring R] [Algebra k R] :
    Set (Fin r → Matrix (Fin n) (Fin n) R) :=
  {M | M e = 1 ∧ ∀ i j, M i * M j = ∑ l, A.c (i, j, l) • M l}

/-- Dimension of the closed locus where the module has at least t independent
endomorphisms. The value for t = 0 is the dimension of the whole variety. -/
def thresholdDim (A : Law k e) (n t : ℕ) : WithBot ℕ∞ :=
  let coord := fun M : Fin r → Matrix (Fin n) (Fin n) k ↦
    point (fun a : Fin r × Fin n × Fin n ↦ M a.1 a.2.1 a.2.2)
  topologicalKrullDim ↥(closure (coord '' {M ∈ actions A n k |
    t ≤ Module.finrank k (Subalgebra.centralizer k (Set.range M))}))

/-- The §6.2 threshold formula for mₙ(A), with empty maximum equal to bottom.
A threshold t contributes all p with p + n² at most the locus dimension plus t. -/
def moduleModality (A : Law k e) (n : ℕ) : WithBot ℕ∞ :=
  ⨆ (p : ℕ) (t : ℕ) (_ : ((p + n ^ 2 : ℕ) : ℕ∞) ≤ thresholdDim A n t + (t : ℕ∞)),
    ((p : ℕ∞) : WithBot ℕ∞)

/-- Change-of-basis orbit within the fixed-unit space of laws (§6.2).
An invertible multiplicative map carries the unit to the unit. -/
def isoLaws (A : Law k e) : Set (Law k e) :=
  {B | ∃ g : (Matrix (Fin r) (Fin r) k)ˣ, ∀ i j l : Fin r,
    ∑ a, A.c (i, j, a) * g.val l a =
      ∑ b, ∑ d, g.val b i * g.val d j * B.c (b, d, l)}

/-- Evaluate a free-algebra matrix at a pair of matrices, then flatten its blocks (§6.1). -/
def evalBlocks {c n : ℕ} (X : Fin 2 → Matrix (Fin n) (Fin n) k) :
    Matrix (Fin c) (Fin c) (FreeAlgebra k (Fin 2)) →ₐ[k] Matrix (Fin (c * n)) (Fin (c * n)) k :=
  (Matrix.reindexAlgEquiv k k finProdFinEquiv).toAlgHom.comp
    ((Matrix.compAlgEquiv (Fin c) (Fin n) k k).toAlgHom.comp (FreeAlgebra.lift k X).mapMatrix)

/-- Check that `evalBlocks` lands in `actions` by preserving the unit and
multiplication equations (§6.1). -/
theorem evalBlocks_mem_actions {A : Law k e} {c n : ℕ}
    {W : Fin r → Matrix (Fin c) (Fin c) (FreeAlgebra k (Fin 2))}
    (hW : W ∈ actions A c (FreeAlgebra k (Fin 2)))
    (X : Fin 2 → Matrix (Fin n) (Fin n) k) :
    evalBlocks X ∘ W ∈ actions A (c * n) k := by
  refine ⟨?_, fun i j ↦ ?_⟩
  · simp only [Function.comp_apply, hW.1, map_one]
  · simp only [Function.comp_apply, ← map_mul, hW.2, map_sum, map_smul]

/-- Simultaneous conjugacy for tuples of square matrices, expressed by an intertwiner. -/
def equivalentTuples {I : Type v} {n : ℕ} (X Y : I → Matrix (Fin n) (Fin n) k) : Prop :=
  ∃ g : (Matrix (Fin n) (Fin n) k)ˣ, ∀ a, X a * g.val = g.val * Y a

variable [IsAlgClosed k]

/-- Geiß's lower estimate for a wild witness (§6.1). For the entire module variety
only reflection of isomorphisms is needed from the representation embedding. -/
theorem moduleModality_ge_of_reflects_iso (A : Law k e) (c : ℕ) (hc : 0 < c)
    (W : Fin r → Matrix (Fin c) (Fin c) (FreeAlgebra k (Fin 2)))
    (hW : W ∈ actions A c (FreeAlgebra k (Fin 2)))
    (hreflect : ∀ n : ℕ, 0 < n → ∀ X Y : Fin 2 → Matrix (Fin n) (Fin n) k,
      equivalentTuples (evalBlocks X ∘ W) (evalBlocks Y ∘ W) → equivalentTuples X Y)
    (n : ℕ) (hn : 0 < n) : ((n ^ 2 + 1 : ℕ) : ℕ∞) ≤ moduleModality A (c * n) := by
  sorry

/-- Geiß's upper semicontinuity theorem for each endomorphism threshold (§6.2). -/
theorem upperSemicontinuous_thresholdDim (e : Fin r) (n t : ℕ) (hn : 0 < n) :
    UpperSemicontinuous (fun A : Law k e ↦ thresholdDim A n t) := by
  sorry

/-- Upper semicontinuity of the full number of parameters (§6.2). -/
theorem upperSemicontinuous_moduleModality (e : Fin r) (n : ℕ) (hn : 0 < n) :
    UpperSemicontinuous (fun A : Law k e ↦ moduleModality A n) := by
  sorry

/-- The number of parameters can only increase under degeneration (§6.2). -/
theorem moduleModality_le_of_mem_closure (A B : Law k e) (h : B ∈ closure (isoLaws A))
    (n : ℕ) (hn : 0 < n) : moduleModality A n ≤ moduleModality B n := by
  sorry

/-- De la Peña's three-loop example with radical square zero (§6.5).
Geiß's threshold already has full dimension and forces a quadratic lower bound. -/
theorem threeLoops (A : Law k (0 : Fin 4))
    (h : ∀ i j l : Fin 4, i ≠ 0 → j ≠ 0 → A.c (i, j, l) = 0)
    (n : ℕ) (hn : 0 < n) :
    thresholdDim A (2 * n) 0 = ((4 * n ^ 2 : ℕ) : ℕ∞) ∧
    thresholdDim A (2 * n) (n ^ 2 + 1) = ((4 * n ^ 2 : ℕ) : ℕ∞) ∧
    ((n ^ 2 + 1 : ℕ) : ℕ∞) ≤ moduleModality A (2 * n) := by
  sorry

end TauCetiRoadmap.Modality.Laws

namespace TauCetiRoadmap.Modality.ParameterFamilies

universe u v

variable {k : Type u} [Field k] {A : Type v} [Ring A] [Algebra k A] {d : ℕ}

/- BiserialAlgebras §0.2 owns these matrix predicates. We expand them here for
§§6.1 and 6.3 with independent universes for the field and algebra, as required
for the path-algebra quotients in §6.5. -/

/-- Two representations on the coordinate space are isomorphic by change of basis (§4.1). -/
def MatrixRepresentationIso (ρ σ : A →ₐ[k] Matrix (Fin d) (Fin d) k) : Prop :=
  Laws.equivalentTuples (fun a ↦ ρ a) (fun a ↦ σ a)

/-- Indecomposability in terms of idempotents in the commutant (§4.1). -/
def MatrixRepresentationIndecomposable (ρ : A →ₐ[k] Matrix (Fin d) (Fin d) k) : Prop :=
  0 < d ∧ ∀ e : Matrix (Fin d) (Fin d) k,
    e * e = e → (∀ a, e * ρ a = ρ a * e) → e = 0 ∨ e = 1

/-- Evaluate each entry of the right-free polynomial family at t (§6.3). -/
def specialise (F : A →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k)) (t : k) :
    A →ₐ[k] Matrix (Fin d) (Fin d) k :=
  (Polynomial.aeval t).mapMatrix.comp F

/-- Coverage in one dimension by polynomial families and finitely many exceptional
isomorphism classes, as in BiserialAlgebras §0.2 (§§6.1, 6.3). -/
def coversIndecomposables {s : ℕ}
    (H : Fin s → A →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k)) : Prop :=
  ∃ (e : ℕ) (E : Fin e → A →ₐ[k] Matrix (Fin d) (Fin d) k),
    ∀ ρ : A →ₐ[k] Matrix (Fin d) (Fin d) k, MatrixRepresentationIndecomposable ρ →
      (∃ j, MatrixRepresentationIso ρ (E j)) ∨
        ∃ i t, MatrixRepresentationIso ρ (specialise (H i) t)

/-- Geiß–de la Peña, §1.2, in a fixed dimension (§6.3). Every covering, in particular a
minimal one for a tame algebra, needs at least r families. -/
theorem familyCount_le_of_injective [IsAlgClosed k] [FiniteDimensional k A]
    {r s : ℕ} (hd : 0 < d)
    (F : Fin r → A →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k))
    (hF : ∀ i t, MatrixRepresentationIndecomposable (specialise (F i) t))
    (hinj : ∀ i j t u, MatrixRepresentationIso (specialise (F i) t) (specialise (F j) u) →
      i = j ∧ t = u)
    (H : Fin s → A →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k))
    (hH : coversIndecomposables H) : r ≤ s := by
  sorry

end TauCetiRoadmap.Modality.ParameterFamilies

namespace TauCetiRoadmap.Modality.Laws

universe u v

/-- The tame bound for a table written in a basis of A (§6.1). The same covering
predicate as in §6.3 supplies polynomial families and finite exceptional sets. -/
theorem moduleModality_le_of_covers {k : Type u} [Field k] [IsAlgClosed k]
    {A : Type v} [Ring A] [Algebra k A] {r : ℕ} {e : Fin r}
    (L : Law k e) (b : Module.Basis (Fin r) k A) (he : b e = 1)
    (hL : ∀ i j, b i * b j = ∑ l, L.c (i, j, l) • b l)
    (htame : ∀ d : ℕ, ∃ (s : ℕ) (H : Fin s → A →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k)),
      ParameterFamilies.coversIndecomposables H)
    (n : ℕ) (hn : 0 < n) : moduleModality L n ≤ (n : ℕ∞) := by
  sorry

end TauCetiRoadmap.Modality.Laws

namespace TauCetiRoadmap.Modality.Components

universe u v w

variable (Q : Type v) [Quiver.{w} Q] [Fintype Q] [∀ a b : Q, Fintype (a ⟶ b)]
  [DecidableEq Q] (k : Type u) [Field k]

/-- Arrow matrices satisfying the two-sided relations, closed in the arrow space (§6.4).
The left action on the direct sum of the vertex spaces evaluates each relation. -/
def repLocus (I : Ideal (pathAlgebra k Q)) [I.IsTwoSided] (α : Q → ℕ) :
    Set (PrimeSpectrum (MvPolynomial (Entries Q α) k)) :=
  closure (evalPoint Q k α '' {x | I ≤ RingHom.ker (QuiverRep.toEnd k Q (ofEntries Q k α x))})

/-- An irreducible component of the representation variety as a subset of the ambient
arrow space (§6.4). -/
def IsComponent (I : Ideal (pathAlgebra k Q)) [I.IsTwoSided] (α : Q → ℕ)
    (C : Set (PrimeSpectrum (MvPolynomial (Entries Q α) k))) : Prop :=
  ∃ D ∈ irreducibleComponents ↥(repLocus Q k I α), Subtype.val '' D = C

/-- Least orbit codimension on a component (§6.4). Components are nonempty and
finite-dimensional. Orbit dimension equals the group dimension minus dim End. -/
def genericCount (α : Q → ℕ) (C : Set (PrimeSpectrum (MvPolynomial (Entries Q α) k))) : ℕ∞ :=
  ⨅ (x : Entries Q α → k) (_ : evalPoint Q k α x ∈ C),
    (topologicalKrullDim ↥C).unbotD 0 +
      (Module.finrank k (ofEntries Q k α x ⟶ ofEntries Q k α x) : ℕ∞) -
      ((∑ i, α i ^ 2 : ℕ) : ℕ∞)

/-- Geiß–Schröer, §2.3 (§6.4). When the closure of the direct-sum locus is a component,
the generic counts add. The summands range independently even for repeated components. -/
theorem genericCount_directSum [IsAlgClosed k] (I : Ideal (pathAlgebra k Q)) [I.IsTwoSided]
    (α : Q → ℕ) (r : ℕ) (hr : 0 < r)
    (β : Fin r → Q → ℕ) (hsum : ∑ j, β j = α)
    (C : Set (PrimeSpectrum (MvPolynomial (Entries Q α) k)))
    (D : ∀ j, Set (PrimeSpectrum (MvPolynomial (Entries Q (β j)) k)))
    (hC : IsComponent Q k I α C) (hD : ∀ j, IsComponent Q k I (β j) (D j))
    (hdecomp : C = closure (evalPoint Q k α '' {x |
      ∃ y : ∀ j, Entries Q (β j) → k, (∀ j, evalPoint Q k (β j) (y j) ∈ D j) ∧
        Nonempty (ofEntries Q k α x ≅ ⨁ (fun j => ofEntries Q k (β j) (y j)))})) :
    genericCount Q k α C = ∑ j, genericCount Q k (β j) (D j) := by
  sorry

/-- De la Peña's dimension bound (§6.5). The family hypothesis expands the tame
condition of BiserialAlgebras §0.2 in the coordinates of §6.3. -/
theorem dim_repLocus_le_of_tame [IsAlgClosed k] (hQ : (Quiver.underlyingGraph Q).Connected)
    (I : Ideal (pathAlgebra k Q)) [I.IsTwoSided] (hI : IsAdmissibleIdeal I)
    (htame : ∀ d : ℕ, ∃ (s : ℕ)
      (H : Fin s → (pathAlgebra k Q ⧸ I) →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k)),
        ParameterFamilies.coversIndecomposables H) (α : Q → ℕ) :
    topologicalKrullDim ↥(repLocus Q k I α) ≤ ((∑ i, α i ^ 2 : ℕ) : ℕ∞) := by
  sorry

end TauCetiRoadmap.Modality.Components
