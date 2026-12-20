module

import Mathlib
import TauCeti.Combinatorics.Graph.Serre.Fold
import TauCeti.Combinatorics.Graph.Serre.Degree
import TauCeti.Combinatorics.Graph.Serre.Tree
import TauCeti.Combinatorics.Graph.Serre.Path.Functoriality
import TauCeti.GroupTheory.Automorphism.Outer.Basic

/-!
# TrainTracks: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; the forms are suggestions.

A turn `{x, y}` is given by its two directions. Iterates of an endomorphism are written with
function iteration, `(⇑φ)^[k]`. An automorphism with prescribed values on the generators is given
by hypotheses on these values, so that it does not have to be constructed here. The stretch
factor of §7.3 is written as the eigenvalue of a train track representative, which is the least
eigenvalue by `eigenvalue_le_of_isTrainTrack`.

Stated here: substitution and the transition matrix (§1.1); legal turns, the train track
property, its criterion and positive endomorphisms (§1.2); exact stretching (§1.3); the
Perron–Frobenius eigenvalue (§2.1); growth (§2.2); the growth rate (§2.3); the example of the book
(§3.1); path maps, homotopy equivalences, markings and free factor families (Layer 4); train track
maps of graphs and the graph criterion for irreducibility (§§5.1, 5.2); irreducible
representatives (§5.3); comparison and exchange (§§6.1, 6.2); the entry bound, the existence
theorem and the stretch factor (Layer 7); the class with a train track map on a graph and none on
a rose (§8.2).

Not stated here, each with the reason:
* the rank two examples (§3.2): they are instances of the statements of Layers 1 and 2 for
  explicit maps;
* the moves on representatives, which are collapsing (§5.3), subdivision (§6.2), the valence
  homotopies (§§6.3, 6.4) and folding (§6.5): they are statements about the constructions `f_S`,
  `f^σ` and their analogues, which are targets of the roadmap with proof obligations of their own.
  `isIrreducible_mul_comm` is the exchange of §6.2 for matrices, and the consequences that §7.2
  draws from the moves are `exists_eigenvalue_le` and `exists_eigenvalue_lt`;
* the folds of §8.1: they apply these constructions to explicit graphs.
-/

namespace TauCetiRoadmap.TrainTracks

variable {α : Type*} [DecidableEq α]

/-! ## Layer 1: substitution and train tracks -/

/-- Substitution without reduction (§1.1). -/
def subst (φ : FreeGroup α →* FreeGroup α) (l : List (α × Bool)) : List (α × Bool) :=
  l.flatMap fun x ↦
    if x.2 then (φ (FreeGroup.of x.1)).toWord else (φ (FreeGroup.of x.1))⁻¹.toWord

/-- The transition matrix: entry `(i, j)` counts the letters at `i` in the image of `j`
(§1.1). -/
def transitionMatrix (φ : FreeGroup α →* FreeGroup α) : Matrix α α ℕ :=
  Matrix.of fun i j ↦ (φ (FreeGroup.of j)).toWord.countP fun x ↦ x.1 = i

/-- The substitution of a word represents the image of its element (§1.1). -/
theorem mk_subst (φ : FreeGroup α →* FreeGroup α) (l : List (α × Bool)) :
    FreeGroup.mk (subst φ l) = φ (FreeGroup.mk l) := by
  sorry

/-- The length of an image is at most the length of the substitution, a sanity check of `subst`
(§1.1). -/
theorem norm_apply_le (φ : FreeGroup α →* FreeGroup α) (g : FreeGroup α) :
    FreeGroup.norm (φ g) ≤ (subst φ g.toWord).length := by
  sorry

/-- The map on directions: the first letter of the substitution of `x`, or `x` itself if that
is empty (§1.2). -/
def dir (φ : FreeGroup α →* FreeGroup α) (x : α × Bool) : α × Bool :=
  (subst φ [x]).headD x

/-- The turn `{x, y}` is legal: no iterate of `dir φ` makes it degenerate (§1.2). -/
def IsLegalTurn (φ : FreeGroup α →* FreeGroup α) (x y : α × Bool) : Prop :=
  ∀ k : ℕ, (dir φ)^[k] x ≠ (dir φ)^[k] y

/-- A word is legal: it is reduced and takes only legal turns (§1.2). -/
def IsLegal (φ : FreeGroup α →* FreeGroup α) (l : List (α × Bool)) : Prop :=
  FreeGroup.IsReduced l ∧ l.IsChain fun x y ↦ IsLegalTurn φ (x.1, !x.2) y

/-- The train track property: every generator has a nontrivial image, whose reduced word is
legal (§1.2). -/
def IsTrainTrack (φ : FreeGroup α →* FreeGroup α) : Prop :=
  ∀ a, φ (FreeGroup.of a) ≠ 1 ∧ IsLegal φ (φ (FreeGroup.of a)).toWord

/-- The criterion: no cancellation occurs in the iterated substitutions of the generators
(§1.2). -/
theorem isTrainTrack_iff (φ : FreeGroup α →* FreeGroup α) :
    IsTrainTrack φ ↔ (∀ a, φ (FreeGroup.of a) ≠ 1) ∧
      ∀ (k : ℕ) (a : α), FreeGroup.IsReduced ((subst φ)^[k] [(a, true)]) := by
  sorry

/-- Endomorphisms with nonempty positive images are train track maps (§1.2). -/
theorem isTrainTrack_of_positive (φ : FreeGroup α →* FreeGroup α)
    (h : ∀ a, (φ (FreeGroup.of a)).toWord ≠ [] ∧
      ∀ x ∈ (φ (FreeGroup.of a)).toWord, x.2 = true) :
    IsTrainTrack φ := by
  sorry

/-- For a train track map, word lengths of iterated images are column sums of powers of the
transition matrix (§1.3). -/
theorem norm_iterate_of [Fintype α] (φ : FreeGroup α →* FreeGroup α) (h : IsTrainTrack φ)
    (k : ℕ) (a : α) :
    FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) = ∑ i, (transitionMatrix φ ^ k) i a := by
  sorry

/-- For a train track map, the length of legal words given by a left eigenvector of the
transition matrix for `r` is multiplied by exactly `r` (§1.3). -/
theorem sum_map_toWord_iterate_mk [Fintype α] (φ : FreeGroup α →* FreeGroup α)
    (h : IsTrainTrack φ) (ℓ : α → ℝ) (r : ℝ)
    (hℓ : Matrix.vecMul ℓ ((transitionMatrix φ).map (Nat.cast : ℕ → ℝ)) = r • ℓ)
    (l : List (α × Bool)) (hl : IsLegal φ l) (k : ℕ) :
    (((⇑φ)^[k] (FreeGroup.mk l)).toWord.map fun x ↦ ℓ x.1).sum =
      r ^ k * (l.map fun x ↦ ℓ x.1).sum := by
  sorry

/-! ## Layer 2: growth -/

/-- The Perron–Frobenius eigenvalue of a matrix with entries in `ℕ`, as its spectral radius
(§2.1). -/
noncomputable def perronRoot {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℕ) : ℝ :=
  (spectralRadius ℂ (M.map (Nat.cast : ℕ → ℂ))).toReal

/-- For an irreducible matrix, the eigenvalue is at least `1` and has positive right and left
eigenvectors (§2.1). -/
theorem exists_mulVec_eq_perronRoot_smul {n : Type*} [Fintype n] [DecidableEq n] [Nonempty n]
    (M : Matrix n n ℕ) (hM : (M.map (Nat.cast : ℕ → ℝ)).IsIrreducible) :
    1 ≤ perronRoot M ∧ ∃ v ℓ : n → ℝ, (∀ i, 0 < v i) ∧ (∀ i, 0 < ℓ i) ∧
      (M.map (Nat.cast : ℕ → ℝ)).mulVec v = perronRoot M • v ∧
      Matrix.vecMul ℓ (M.map (Nat.cast : ℕ → ℝ)) = perronRoot M • ℓ := by
  sorry

/-- A train track map with irreducible transition matrix grows like the powers of the
Perron–Frobenius eigenvalue (§2.2). -/
theorem exists_growth_bounds [Fintype α] [Nonempty α] (φ : FreeGroup α →* FreeGroup α)
    (h : IsTrainTrack φ)
    (hM : ((transitionMatrix φ).map (Nat.cast : ℕ → ℝ)).IsIrreducible) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ (k : ℕ) (a : α),
      c * perronRoot (transitionMatrix φ) ^ k ≤ FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) ∧
      (FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) : ℝ) ≤
        C * perronRoot (transitionMatrix φ) ^ k := by
  sorry

/-- If the eigenvalue is `1`, the map sends every generator to a letter, and it is an automorphism
of finite order (§2.2). -/
theorem exists_iterate_eq_id_of_perronRoot_eq_one [Fintype α] [Nonempty α]
    (φ : FreeGroup α →* FreeGroup α) (h : IsTrainTrack φ)
    (hM : ((transitionMatrix φ).map (Nat.cast : ℕ → ℝ)).IsIrreducible)
    (h1 : perronRoot (transitionMatrix φ) = 1) :
    (∀ a, FreeGroup.norm (φ (FreeGroup.of a)) = 1) ∧ Function.Bijective φ ∧
      ∃ n ≥ 1, (⇑φ)^[n] = id := by
  sorry

/-- The growth rate: the limit of the `k`-th roots of the largest length of the image of a
generator under the `k`-th iterate (§2.3). -/
noncomputable def growthRate [Fintype α] (φ : FreeGroup α →* FreeGroup α) : ℝ :=
  Filter.limUnder Filter.atTop fun k : ℕ ↦
    ((Finset.univ.sup fun a ↦ FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) : ℕ) : ℝ) ^
      (1 / (k : ℝ))

/-- The limit defining the growth rate exists (§2.3). -/
theorem tendsto_growthRate [Fintype α] (φ : FreeGroup α →* FreeGroup α) :
    Filter.Tendsto (fun k : ℕ ↦
      ((Finset.univ.sup fun a ↦ FreeGroup.norm ((⇑φ)^[k] (FreeGroup.of a)) : ℕ) : ℝ) ^
        (1 / (k : ℝ))) Filter.atTop (nhds (growthRate φ)) := by
  sorry

/-- The growth rate is invariant under conjugation by an automorphism (§2.3). -/
theorem growthRate_conj [Fintype α] (φ : FreeGroup α →* FreeGroup α)
    (ψ : MulAut (FreeGroup α)) :
    growthRate ((ψ.toMonoidHom.comp φ).comp ψ⁻¹.toMonoidHom) = growthRate φ := by
  sorry

/-- The growth rate of a train track map with irreducible transition matrix is the eigenvalue
(§2.3). -/
theorem growthRate_eq_perronRoot [Fintype α] [Nonempty α] (φ : FreeGroup α →* FreeGroup α)
    (h : IsTrainTrack φ)
    (hM : ((transitionMatrix φ).map (Nat.cast : ℕ → ℝ)).IsIrreducible) :
    growthRate φ = perronRoot (transitionMatrix φ) := by
  sorry

/-! ## Layer 3: examples -/

/-- The automorphism `x ↦ z y`, `y ↦ z`, `z ↦ x` of §3.1, with `x, y, z = 0, 1, 2`. -/
def bookExample : FreeGroup (Fin 3) →* FreeGroup (Fin 3) :=
  FreeGroup.lift ![FreeGroup.of 2 * FreeGroup.of 1, FreeGroup.of 2, FreeGroup.of 0]

/-- The example of the book is a train track map (§3.1). -/
theorem isTrainTrack_bookExample : IsTrainTrack bookExample := by
  sorry

/-- The characteristic polynomial of its transition matrix is `X³ − X − 1`, a sanity check of
`transitionMatrix` (§3.1). -/
theorem charpoly_transitionMatrix_bookExample :
    ((transitionMatrix bookExample).map (Nat.cast : ℕ → ℤ)).charpoly =
      Polynomial.X ^ 3 - Polynomial.X - 1 := by
  sorry

/-- The automorphism `a ↦ a⁻¹ b`, `b ↦ c`, `c ↦ c a` of the book, with `a, b, c = 0, 1, 2`, is not
a train track map (§3.1). -/
theorem not_isTrainTrack_of_book (Φ : MulAut (FreeGroup (Fin 3)))
    (ha : Φ (FreeGroup.of 0) = (FreeGroup.of 0)⁻¹ * FreeGroup.of 1)
    (hb : Φ (FreeGroup.of 1) = FreeGroup.of 2)
    (hc : Φ (FreeGroup.of 2) = FreeGroup.of 2 * FreeGroup.of 0) :
    ¬ IsTrainTrack Φ.toMonoidHom := by
  sorry

/-- Its conjugate by `x ↦ c a`, `y ↦ b`, `z ↦ c` is `bookExample` (§3.1). -/
theorem conj_eq_bookExample (Φ ψ : MulAut (FreeGroup (Fin 3)))
    (ha : Φ (FreeGroup.of 0) = (FreeGroup.of 0)⁻¹ * FreeGroup.of 1)
    (hb : Φ (FreeGroup.of 1) = FreeGroup.of 2)
    (hc : Φ (FreeGroup.of 2) = FreeGroup.of 2 * FreeGroup.of 0)
    (hx : ψ (FreeGroup.of 0) = FreeGroup.of 2 * FreeGroup.of 0)
    (hy : ψ (FreeGroup.of 1) = FreeGroup.of 1) (hz : ψ (FreeGroup.of 2) = FreeGroup.of 2) :
    (ψ⁻¹ * Φ * ψ).toMonoidHom = bookExample := by
  sorry

/-- Its growth rate is the real root of `X³ − X − 1`, and that of its inverse is the real root of
`X³ − X² − 1` (§3.1). -/
theorem growthRate_of_book (Φ : MulAut (FreeGroup (Fin 3)))
    (ha : Φ (FreeGroup.of 0) = (FreeGroup.of 0)⁻¹ * FreeGroup.of 1)
    (hb : Φ (FreeGroup.of 1) = FreeGroup.of 2)
    (hc : Φ (FreeGroup.of 2) = FreeGroup.of 2 * FreeGroup.of 0) :
    growthRate Φ.toMonoidHom ^ 3 - growthRate Φ.toMonoidHom - 1 = 0 ∧
      growthRate Φ⁻¹.toMonoidHom ^ 3 - growthRate Φ⁻¹.toMonoidHom ^ 2 - 1 = 0 := by
  sorry

/-! ## Layer 4: marked graphs -/

section Graphs

open TauCeti TauCeti.SerreGraph

/-- A path map of Serre graphs: vertices go to vertices and darts to paths, compatibly with
reversal (§4.1). -/
structure PathMap (Γ Δ : SerreGraph) where
  /-- The map on vertices. -/
  mapV : Γ.V → Δ.V
  /-- The path assigned to a dart. -/
  map {a b : Γ.V} : (a ⟶ b) → Δ.Path (mapV a) (mapV b)
  map_reverse {a b : Γ.V} (e : a ⟶ b) : map (Quiver.reverse e) = (map e).reverse

namespace PathMap

variable {Γ Δ Θ : SerreGraph}

/-- The action on paths, without reducing (§4.1). -/
def mapPath (f : PathMap Γ Δ) {a b : Γ.V} : Γ.Path a b → Δ.Path (f.mapV a) (f.mapV b)
  | .nil => .nil
  | .cons p e => (f.mapPath p).comp (f.map e)

/-- The path assigned to a dart, as a dart of the graph. -/
def mapDart (f : PathMap Γ Δ) (e : Γ.E) : Δ.Path (f.mapV (Γ.src e)) (f.mapV (Γ.tgt e)) :=
  f.map (Γ.dart e)

/-- The identity path map. -/
def id (Γ : SerreGraph) : PathMap Γ Γ where
  mapV := _root_.id
  map e := e.toPath
  map_reverse e := (Quiver.Path.reverse_toPath e).symm

/-- The action on paths commutes with composition of paths. -/
private theorem mapPath_comp (f : PathMap Γ Δ) {a b c : Γ.V} (p : Γ.Path a b) (q : Γ.Path b c) :
    f.mapPath (p.comp q) = (f.mapPath p).comp (f.mapPath q) := by
  induction q with
  | nil => rfl
  | cons q e ih => simp only [Quiver.Path.comp_cons, mapPath, ih, Quiver.Path.comp_assoc]

/-- The action on paths commutes with reversal of paths. -/
private theorem mapPath_reverse (f : PathMap Γ Δ) {a b : Γ.V} (p : Γ.Path a b) :
    f.mapPath p.reverse = (f.mapPath p).reverse := by
  induction p with
  | nil => rfl
  | cons p e ih =>
    rw [Quiver.Path.reverse, mapPath_comp, ih, mapPath, Quiver.Path.reverse_comp, ← f.map_reverse]
    simp only [Quiver.Hom.toPath, mapPath, Quiver.Path.nil_comp]

/-- Composition, without reducing (§4.1). -/
def comp (g : PathMap Δ Θ) (f : PathMap Γ Δ) : PathMap Γ Θ where
  mapV := g.mapV ∘ f.mapV
  map e := g.mapPath (f.map e)
  map_reverse e := by rw [f.map_reverse, mapPath_reverse]

/-- The path map of a morphism of Serre graphs (§4.1). -/
def ofHom (f : Γ.Hom Δ) : PathMap Γ Δ where
  mapV := f.mapV
  map e := (f.toPrefunctor.map e).toPath
  map_reverse e := congrArg Quiver.Hom.toPath (f.toPrefunctor.map_reverse e)

/-- Every dart is sent to a reduced path (§4.1). -/
def IsTight (f : PathMap Γ Δ) : Prop :=
  ∀ e, Path.IsReduced Δ (f.mapDart e)

/-- Homotopy of path maps (§4.1). -/
def Homotopic (f g : PathMap Γ Δ) : Prop :=
  ∃ h : ∀ a, Δ.Path (f.mapV a) (g.mapV a), ∀ {a b : Γ.V} (e : a ⟶ b),
    SerreGraph.Path.Homotopic Δ ((f.map e).comp (h b)) ((h a).comp (g.map e))

/-- Homotopy equivalences (§4.2). -/
def IsHomotopyEquiv (f : PathMap Γ Δ) : Prop :=
  ∃ g : PathMap Δ Γ, (g.comp f).Homotopic (.id Γ) ∧ (f.comp g).Homotopic (.id Δ)

/-- The action on paths sends homotopic paths to homotopic paths. -/
private theorem homotopic_mapPath (f : PathMap Γ Δ) {a b : Γ.V} {p q : Γ.Path a b}
    (h : SerreGraph.Path.Homotopic Γ p q) :
    SerreGraph.Path.Homotopic Δ (f.mapPath p) (f.mapPath q) := by
  induction h with
  | refl => exact .refl _
  | symm _ ih => exact ih.symm
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  | cons _ e ih => exact ih.comp_right Δ (f.map e)
  | backtrack p e =>
    simpa only [mapPath, f.map_reverse, Quiver.Path.comp_assoc, Quiver.Path.comp_nil] using
      (SerreGraph.Path.Homotopic.comp_reverse Δ (f.map e)).comp_left Δ (f.mapPath p)

/-- The induced map of path groups (§4.1). -/
noncomputable def mapPathGroup (f : PathMap Γ Δ) (v : Γ.V) :
    PathGroup Γ v →* PathGroup Δ (f.mapV v) where
  toFun g := .ofPath (f.mapPath g.toPath)
  map_one' := by simp [mapPath]
  map_mul' x y := by
    rw [PathGroup.toPath_mul, ← PathGroup.ofPath_comp, ← mapPath_comp,
      PathGroup.ofPath_eq_iff_homotopic]
    exact f.homotopic_mapPath (Path.homotopic_reduce Γ _).symm

/-- Between connected graphs, homotopy equivalences are the path maps that induce an isomorphism
of path groups (§4.2). -/
theorem isHomotopyEquiv_iff (f : PathMap Γ Δ) (hΓ : Γ.Connected) (hΔ : Δ.Connected) (v : Γ.V) :
    f.IsHomotopyEquiv ↔ Function.Bijective (f.mapPathGroup v) := by
  sorry

/-- Folding two darts with the same source and different targets is a homotopy equivalence
(§4.2). -/
theorem isHomotopyEquiv_ofHom_foldHom {c c' : Γ.E} (h : Γ.tgt c ≠ Γ.tgt c')
    (hsrc : Γ.src c = Γ.src c') : (ofHom (foldHom h hsrc)).IsHomotopyEquiv := by
  sorry

end PathMap

/-- A marking of a graph: a base vertex and an identification of its path group with a free group
(§4.3). -/
structure Marking (ι : Type*) (Γ : SerreGraph) where
  /-- The base vertex. -/
  base : Γ.V
  /-- The identification of the path group. -/
  equiv : FreeGroup ι ≃* PathGroup Γ base

variable {ι : Type*} {Γ : SerreGraph}

/-- The path map `f` represents the outer automorphism `φ` (§4.3). -/
def Marking.Represents (m : Marking ι Γ) (f : PathMap Γ Γ) (φ : OuterAut (FreeGroup ι)) : Prop :=
  ∃ (δ : Γ.Path (f.mapV m.base) m.base) (Φ : MulAut (FreeGroup ι)), OuterAut.mk Φ = φ ∧
    ∀ g, m.equiv (Φ g) = PathGroup.mulEquivOfPath δ (f.mapPathGroup m.base (m.equiv g))

/-- A finite family of subgroups that, with some complement, decomposes `G` as a free product
(§4.4). -/
def IsFreeFactorFamily {G κ : Type*} [Group G] (A : κ → Subgroup G) : Prop :=
  ∃ K : Subgroup G, Function.Bijective
    (Monoid.Coprod.lift (Monoid.CoprodI.lift fun k ↦ (A k).subtype) K.subtype)

/-- An automorphism that maps a free factor of a free group of finite rank into itself maps it onto
itself (§4.4). -/
theorem map_eq_of_map_le [Finite ι] (A K : Subgroup (FreeGroup ι))
    (hA : Function.Bijective (Monoid.Coprod.lift A.subtype K.subtype))
    (Ψ : MulAut (FreeGroup ι)) (h : A.map Ψ.toMonoidHom ≤ A) : A.map Ψ.toMonoidHom = A := by
  sorry

/-- A finite connected graph of rank `n ≥ 2` with all valences at least three has at most `3n − 3`
edges (§4.4). -/
theorem card_geomEdge_le [Finite Γ.V] [Finite Γ.E] (hΓ : Γ.Connected) {n : ℕ} (hn : 2 ≤ n)
    (hrank : Nat.card Γ.GeomEdge + 1 = Nat.card Γ.V + n) (h : ∀ a, 3 ≤ Γ.degree a) :
    Nat.card Γ.GeomEdge ≤ 3 * n - 3 := by
  sorry

/-! ## Layer 5: train track maps on graphs and irreducibility -/

namespace PathMap

open Classical in
/-- The transition matrix: entry `(i, j)` counts the darts over `i` in the image of `j` (§5.1). -/
noncomputable def transitionMatrix {Δ : SerreGraph} (f : PathMap Γ Δ) :
    Matrix Δ.GeomEdge Γ.GeomEdge ℕ :=
  Matrix.of fun i j ↦ (Path.darts Δ (f.mapDart j.out)).countP fun x ↦ Δ.toGeomEdge x = i

/-- Transition matrices multiply under composition without reducing (§5.1). -/
theorem transitionMatrix_comp {Δ Θ : SerreGraph} [Fintype Δ.GeomEdge] (g : PathMap Δ Θ)
    (f : PathMap Γ Δ) :
    (g.comp f).transitionMatrix = g.transitionMatrix * f.transitionMatrix := by
  sorry

/-- The map on darts: the first dart of the image, or the dart itself if that is empty (§5.1). -/
noncomputable def dir (f : PathMap Γ Γ) (e : Γ.E) : Γ.E :=
  (Path.darts Γ (f.mapDart e)).headD e

/-- The turn `{x, y}` is legal (§5.1). -/
def IsLegalTurn (f : PathMap Γ Γ) (x y : Γ.E) : Prop :=
  ∀ k : ℕ, f.dir^[k] x ≠ f.dir^[k] y

/-- Every dart is sent to a nonempty reduced path (§4.3). -/
def IsTopological (f : PathMap Γ Γ) : Prop :=
  f.IsTight ∧ ∀ e, Path.darts Γ (f.mapDart e) ≠ []

/-- Train track maps of graphs: the image of every dart takes only legal turns (§5.1). -/
def IsTrainTrack (f : PathMap Γ Γ) : Prop :=
  f.IsTopological ∧
    ∀ e, (Path.darts Γ (f.mapDart e)).IsChain fun x y ↦ f.IsLegalTurn (Γ.rev x) y

/-- The criterion: no cancellation occurs in the iterated images of darts (§5.1). -/
theorem isTrainTrack_iff (f : PathMap Γ Γ) (hf : ∀ e, Path.darts Γ (f.mapDart e) ≠ []) :
    f.IsTrainTrack ↔ ∀ k : ℕ, ((f.comp ·)^[k] (.id Γ)).IsTight := by
  sorry

/-- The transition matrix is irreducible (§5.1). -/
def IsIrreducible (f : PathMap Γ Γ) : Prop :=
  (f.transitionMatrix.map (Nat.cast : ℕ → ℝ)).IsIrreducible

/-- The only invariant forest of `f` is empty (§5.2). -/
def HasNoInvariantForest (f : PathMap Γ Γ) : Prop :=
  ∀ (S : Set Γ.E) (hS : ∀ e ∈ S, Γ.rev e ∈ S), (Γ.restrict S hS).IsAcyclic →
    (∀ e ∈ S, ∀ x ∈ Path.darts Γ (f.mapDart e), x ∈ S) → S = ∅

end PathMap

/-- Irreducible outer automorphisms: no free factor family with proper nontrivial members is
permuted up to conjugacy (§5.2). -/
def IsIrreducibleOuter {G : Type*} [Group G] (φ : OuterAut G) : Prop :=
  ∀ (r : ℕ) (A : Fin (r + 1) → Subgroup G) (σ : Equiv.Perm (Fin (r + 1))),
    IsFreeFactorFamily A → (∀ k, A k ≠ ⊥ ∧ A k ≠ ⊤) →
      ¬ ∀ k, ∃ Φ : MulAut G, OuterAut.mk Φ = φ ∧ (A k).map Φ.toMonoidHom = A (σ k)

/-- The graph criterion for irreducibility (§5.2). -/
theorem isIrreducibleOuter_iff [Finite ι] [Nonempty ι] (φ : OuterAut (FreeGroup ι)) :
    IsIrreducibleOuter φ ↔ ∀ (Γ : SerreGraph.{0, 0}) (m : Marking ι Γ) (f : PathMap Γ Γ),
      Finite Γ.V → Finite Γ.E → Γ.Connected → m.Represents f φ → f.IsTopological →
      (∀ a, Γ.degree a ≠ 1) → f.HasNoInvariantForest → f.IsIrreducible := by
  sorry

/-! ## Layer 6: moves on representatives -/

/-- Comparison of eigenvalues, with the case of equality (§6.1). -/
theorem perronRoot_le_of_injective {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    [DecidableEq n] (A : Matrix m m ℕ) (B : Matrix n n ℕ)
    (hA : (A.map (Nat.cast : ℕ → ℝ)).IsIrreducible)
    (hB : (B.map (Nat.cast : ℕ → ℝ)).IsIrreducible) (j : m → n) (hj : j.Injective)
    (h : ∀ i i', A i i' ≤ B (j i) (j i')) :
    perronRoot A ≤ perronRoot B ∧
      (perronRoot A = perronRoot B ↔ j.Surjective ∧ ∀ i i', A i i' = B (j i) (j i')) := by
  sorry

/-- Exchange: `A * B` and `B * A` are irreducible together and have the same eigenvalue (§6.2). -/
theorem isIrreducible_mul_comm {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    [DecidableEq n] (A : Matrix m n ℕ) (B : Matrix n m ℕ)
    (h : ((A * B).map (Nat.cast : ℕ → ℝ)).IsIrreducible) (hA : ∀ j, ∃ i, A i j ≠ 0)
    (hB : ∀ i, ∃ j, B i j ≠ 0) :
    ((B * A).map (Nat.cast : ℕ → ℝ)).IsIrreducible ∧ perronRoot (B * A) = perronRoot (A * B) := by
  sorry

/-! ## Layer 7: existence of train track maps -/

/-- The entries of an irreducible matrix are bounded by its eigenvalue and its size (§7.1). -/
theorem entry_le_perronRoot_pow {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℕ)
    (hM : (M.map (Nat.cast : ℕ → ℝ)).IsIrreducible) (i j : n) :
    (M i j : ℝ) ≤ perronRoot M ^ Fintype.card n := by
  sorry

/-- An irreducible representative of `φ`: a topological representative on a finite marked graph
whose transition matrix is irreducible (§5.3). -/
structure IrreducibleRepresentative (φ : OuterAut (FreeGroup ι)) where
  /-- The graph. -/
  graph : SerreGraph.{0, 0}
  finite_V : Finite graph.V
  finite_E : Finite graph.E
  connected : graph.Connected
  /-- The marking. -/
  marking : Marking ι graph
  /-- The path map. -/
  map : PathMap graph graph
  represents : marking.Represents map φ
  isTopological : map.IsTopological
  isIrreducible : map.IsIrreducible

open Classical in
/-- The eigenvalue of an irreducible representative (Layer 6). -/
noncomputable def IrreducibleRepresentative.eigenvalue {φ : OuterAut (FreeGroup ι)}
    (R : IrreducibleRepresentative φ) : ℝ :=
  have := R.finite_E
  have := Fintype.ofFinite R.graph.GeomEdge
  perronRoot R.map.transitionMatrix

/-- The eigenvalues of the irreducible representatives have a least element (§7.2). -/
theorem exists_eigenvalue_le [Finite ι] [Nonempty ι] {φ : OuterAut (FreeGroup ι)}
    (hφ : IsIrreducibleOuter φ) :
    ∃ R : IrreducibleRepresentative φ, ∀ R' : IrreducibleRepresentative φ,
      R.eigenvalue ≤ R'.eigenvalue := by
  sorry

/-- Folding: a representative that is not a train track map can be improved (§§6.5, 7.2). -/
theorem exists_eigenvalue_lt [Finite ι] [Nonempty ι] {φ : OuterAut (FreeGroup ι)}
    (hφ : IsIrreducibleOuter φ) (R : IrreducibleRepresentative φ) (h : ¬ R.map.IsTrainTrack) :
    ∃ R' : IrreducibleRepresentative φ, R'.eigenvalue < R.eigenvalue := by
  sorry

/-- The theorem of Bestvina and Handel: every irreducible outer automorphism of a free group of
finite positive rank has a train track representative with irreducible matrix (§7.2). -/
theorem exists_isTrainTrack [Finite ι] [Nonempty ι] {φ : OuterAut (FreeGroup ι)}
    (hφ : IsIrreducibleOuter φ) : ∃ R : IrreducibleRepresentative φ, R.map.IsTrainTrack := by
  sorry

/-- The stretch factor is the growth rate of conjugacy classes, so it does not depend on the train
track representative (§7.3). -/
theorem growth_conjugacy [Finite ι] [Nonempty ι] [DecidableEq ι] {φ : OuterAut (FreeGroup ι)}
    (hφ : IsIrreducibleOuter φ) (R : IrreducibleRepresentative φ) (h : R.map.IsTrainTrack)
    (Φ : MulAut (FreeGroup ι)) (hΦ : OuterAut.mk Φ = φ) :
    (∀ g, ∃ C : ℝ, ∀ k : ℕ,
      ((FreeGroup.reduceCyclically ((Φ ^ k) g).toWord).length : ℝ) ≤ C * R.eigenvalue ^ k) ∧
    ∃ g ≠ 1, ∃ c > 0, ∀ k : ℕ,
      c * R.eigenvalue ^ k ≤ ((FreeGroup.reduceCyclically ((Φ ^ k) g).toWord).length : ℝ) := by
  sorry

/-- The eigenvalue of a train track representative is the least one, the stretch factor
(§7.3). -/
theorem eigenvalue_le_of_isTrainTrack [Finite ι] [Nonempty ι] {φ : OuterAut (FreeGroup ι)}
    (hφ : IsIrreducibleOuter φ) (R : IrreducibleRepresentative φ) (h : R.map.IsTrainTrack)
    (R' : IrreducibleRepresentative φ) : R.eigenvalue ≤ R'.eigenvalue := by
  sorry

/-- The growth rate of every automorphism in the class is the stretch factor (§7.3). -/
theorem growthRate_eq_eigenvalue [Fintype ι] [Nonempty ι] [DecidableEq ι]
    {φ : OuterAut (FreeGroup ι)} (hφ : IsIrreducibleOuter φ) (R : IrreducibleRepresentative φ)
    (h : R.map.IsTrainTrack) (Φ : MulAut (FreeGroup ι)) (hΦ : OuterAut.mk Φ = φ) :
    growthRate Φ.toMonoidHom = R.eigenvalue := by
  sorry

/-- The stretch factor is `1` iff the outer automorphism has finite order (§7.3). -/
theorem eigenvalue_eq_one_iff [Finite ι] [Nonempty ι] {φ : OuterAut (FreeGroup ι)}
    (hφ : IsIrreducibleOuter φ) (R : IrreducibleRepresentative φ) (h : R.map.IsTrainTrack) :
    R.eigenvalue = 1 ↔ IsOfFinOrder φ := by
  sorry

/-! ## Layer 8: examples on graphs -/

/-- The class of an automorphism `Φ` with `Φ a = b` and `Φ b = b⁻¹ a⁻¹` is irreducible, and no
automorphism in it is a train track map in any basis (§8.2). -/
theorem not_isTrainTrack_of_order_three (Φ : MulAut (FreeGroup (Fin 2)))
    (ha : Φ (FreeGroup.of 0) = FreeGroup.of 1)
    (hb : Φ (FreeGroup.of 1) = (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0)⁻¹) :
    IsIrreducibleOuter (OuterAut.mk Φ) ∧
      ∀ Ψ : MulAut (FreeGroup (Fin 2)), OuterAut.mk Ψ = OuterAut.mk Φ →
        ∀ ψ : MulAut (FreeGroup (Fin 2)), ¬ IsTrainTrack (ψ⁻¹ * Ψ * ψ).toMonoidHom := by
  sorry

/-- This class has a train track representative with eigenvalue `1` on a graph with two vertices
and three edges (§8.2). -/
theorem exists_isTrainTrack_of_order_three (Φ : MulAut (FreeGroup (Fin 2)))
    (ha : Φ (FreeGroup.of 0) = FreeGroup.of 1)
    (hb : Φ (FreeGroup.of 1) = (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0)⁻¹) :
    ∃ R : IrreducibleRepresentative (OuterAut.mk Φ), R.map.IsTrainTrack ∧ R.eigenvalue = 1 ∧
      Nat.card R.graph.V = 2 ∧ Nat.card R.graph.GeomEdge = 3 := by
  sorry

end Graphs

end TauCetiRoadmap.TrainTracks
