module

public import Mathlib.Algebra.Homology.HomologySequence
public import Mathlib.Algebra.Homology.HomotopyCategory.MappingCocone
public import Mathlib.Algebra.Homology.HomotopyCategory.ShiftSequence
public import Mathlib.Algebra.Homology.QuasiIso
public import Mathlib.Algebra.Homology.ShortComplex.ShortExact
public import Mathlib.Algebra.Homology.Single
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.Derivation.Basic
public import TauCeti.Algebra.Homology.HomotopyCategory.MappingCocone.Homotopy
public import TauCeti.RingTheory.Etale.IndEtale

/-!
# Crystals and syntomic windows, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need.

Frames are stated, as README Layer 0 states them, for cochain complexes in an abelian category;
the fibre of a map of complexes is Mathlib's mapping cocone (the mapping cone shifted by `-1`),
and a commutative square induces the map of fibres
`CochainComplex.mappingCocone.mapOfHomotopy` of Tau Ceti, applied to the square.
The headline theorems stated here are:

* README 0.8(b): the cup product of a good frame commutes with the connecting map of a short exact
  sequence of frames with no sign (`Frame.cup_comp_δ`), with the connecting map of a fibre
  (`fibreδ`), cupMod (`Frame.cupMod`) and the cup product (`Frame.cup`) that it needs;
* README 0.8(c): a frame is good if and only if multiplication by every `n > 0` is an
  automorphism of every cohomology object of the fibre of `hs : ar → W` (`Frame.good_iff`);
* README 0.8(d): in a short exact sequence of frames, any two good members make the third good
  (`Frame.good_two_out_of_three`);
* README 0.8(e): the criterion for the point frame of `r : A → B` and `φ` with `φ ∘ r = r`, by
  `ker r`, `ker(id − φ)/im r` and `coker(id − φ)` (`pointFrame_good_iff`);
* README 0.8(f): the two lemmas on fibres with which the syntomic window comparison ends, the
  exchange of fibres along two short exact sequences (`fibre_matches_of_shortExact`) and the
  fibre of a map into a short exact sequence of complexes with cohomology in degree one
  (`fibre_matches_shift`);
* README 2.2(h): for a coordinate base, an Euler lift over `S` gives an Euler lift over every
  ind-étale `S`-algebra (`EulerLift.exists_indEtale`).

The headline theorems not statable at the pins:

* README 3.7(e), (g), the syntomic window comparison. Its data are commutative groups over
  `Spec 𝔽_p[T, T⁻¹]` given by their groups of points and forming a dual pair
  (AbelianDualityAndLifting §1.1), a universal vector extension in cocycle form
  (AbelianDualityAndLiftingPartII §1.2(c)), a model over the weak completion `GW` and a package of
  it (CrystalsAndSyntomicWindowsPartIV §§2.3(c), 3.4(e)). The pins have commutative group objects
  over a base (`CategoryTheory.GrpObj` with `CategoryTheory.IsCommMonObj` in `Over S`), abelian
  schemes (`TauCeti.AlgebraicGeometry.AbelianScheme`) and weak completions
  (`TauCeti.Dagger.weakCompletion`), but not universal vector extensions in cocycle form, models or
  packages. Its complex `geo` of a condition is a total complex of Godement cochains on the small
  étale site, strictly functorial along morphisms of schemes; the pins have Godement resolutions of
  sheaves on topological spaces and the resolution of a natural monomorphism
  (`CategoryTheory.NatTrans.resolution`), but not the embedding of an étale sheaf into the product
  of its skyscrapers at all geometric points with its strict functoriality.
* README 2.4(e), the local syntomic resolution `0 → A(S) → Q̄ → M̄ ⊕ M̄ → M̄ → 0` over a strictly
  henselian ring. It speaks of the universal vector extension and of the lift torsor `Q` of a
  package, which the pins do not have.
* README 3.6(b), the window of the module coefficients. It speaks of the total complex of a dossier,
  built from the Godement cochains above and from the sheaf on affine étale charts of a coefficient
  system (README 3.5), a construction rather than a simple definition.
-/

@[expose] public section

universe v u

open CategoryTheory Limits

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

/-! ## Layer 0: Mapping fibres and frames in an abelian category -/

/-- The *connecting map of a fibre* (README 0.8(a)): for `f : X → Y` and `i + 1 = j`, the map
`δ : Hⁱ(Y) → Hʲ(fibre f)` induced on cohomology by the third morphism `Y → (fibre f)[1]` of
Mathlib's triangle `CochainComplex.mappingCocone.triangle f`. It sends the class of a cycle `y` to
the class of `(0, −y)` in relative coordinates. -/
noncomputable def fibreδ {C : Type u} [Category.{v} C] [Abelian C] {X Y : CochainComplex C ℤ}
    (f : X ⟶ Y) (i j : ℤ) (h : i + 1 = j) :
    Y.homology i ⟶ (CochainComplex.mappingCocone f).homology j :=
  (HomologicalComplex.homologyFunctor C (ComplexShape.up ℤ) 0).shiftMap
    (CochainComplex.mappingCocone.triangle f).mor₃ i j (by omega)

/-- A *frame* (README 0.8(b)): complexes `ar` and `geo` with maps `Φ : geo → geo` and
`res : ar → geo` such that `Φ ∘ res = res`. -/
structure Frame (C : Type u) [Category.{v} C] [Abelian C] where
  /-- The arithmetic complex. -/
  ar : CochainComplex C ℤ
  /-- The geometric complex. -/
  geo : CochainComplex C ℤ
  /-- The Frobenius of the geometric complex. -/
  Φ : geo ⟶ geo
  /-- The comparison map. -/
  res : ar ⟶ geo
  /-- `Φ` fixes the image of `res`. -/
  comm : res ≫ Φ = res

namespace Frame

/-- The Weil complex of a frame: the fibre of `id − Φ` (README 0.8(b)). -/
noncomputable def weil {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) :
    CochainComplex C ℤ :=
  CochainComplex.mappingCocone (𝟙 F.geo - F.Φ)

/-- The map `hs : ar → W`, `x ↦ (res x, 0)`, a map of complexes because `(id − Φ) ∘ res = 0`
(README 0.8(b)). -/
noncomputable def hs {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) : F.ar ⟶ F.weil :=
  CochainComplex.mappingCocone.lift (𝟙 F.geo - F.Φ) F.res 0
    (by simp [Preadditive.comp_sub, F.comm])

/-- A frame is *good* if, for every `n > 0`, the map `hs ⫽ n : ar ⫽ n → W ⫽ n` induced by `hs` on
the fibres of multiplication by `n` is a quasi-isomorphism (README 0.8(b)). -/
def Good {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) : Prop :=
  ∀ n : ℕ, 0 < n →
    QuasiIso (CochainComplex.mappingCocone.mapOfHomotopy (f₁ := n • 𝟙 F.ar) (f₂ := n • 𝟙 F.weil)
      (u := F.hs) (v := F.hs) (Homotopy.ofEq (by simp)))

/-- A map of frames (README 0.8(b)): maps `a` on `ar` and `g` on `geo` commuting with `res` and
with `Φ`. -/
structure Hom {C : Type u} [Category.{v} C] [Abelian C] (F G : Frame C) where
  /-- The map of arithmetic complexes. -/
  a : F.ar ⟶ G.ar
  /-- The map of geometric complexes. -/
  g : F.geo ⟶ G.geo
  /-- `G.res ∘ a = g ∘ F.res`. -/
  res_comm : F.res ≫ g = a ≫ G.res
  /-- `G.Φ ∘ g = g ∘ F.Φ`. -/
  Φ_comm : F.Φ ≫ g = g ≫ G.Φ

/-- The operation *cupMod* `Hⁱ(ar) → Hʲ(ar ⫽ n)`, `i + 2 = j`, of a good frame and `n > 0`
(README 0.8(b)): `Hⁱ(res)`, then the connecting map of the fibre `W` of `id − Φ`, then the
connecting map of the fibre `W ⫽ n` of `n·id_W`, then the inverse of the isomorphism
`Hʲ(hs ⫽ n)`. -/
noncomputable def cupMod {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) (hF : F.Good)
    (n : ℕ) (hn : 0 < n) (i j : ℤ) (h : i + 2 = j) :
    F.ar.homology i ⟶ (CochainComplex.mappingCocone (n • 𝟙 F.ar)).homology j :=
  haveI := hF n hn
  HomologicalComplex.homologyMap F.res i ≫ fibreδ (𝟙 F.geo - F.Φ) i (i + 1) rfl ≫
    fibreδ (n • 𝟙 F.weil) (i + 1) j (by omega) ≫
    inv (HomologicalComplex.homologyMap (CochainComplex.mappingCocone.mapOfHomotopy
      (f₁ := n • 𝟙 F.ar) (f₂ := n • 𝟙 F.weil) (u := F.hs) (v := F.hs)
      (Homotopy.ofEq (by simp))) j)

/-- The *cup product* `Hⁱ(ar) → Hʲ(ar)`, `i + 2 = j`, of a good frame and `n > 0`
(README 0.8(b)): cupMod followed by the map `Hʲ(π)` of the projection `π : ar ⫽ n → ar`. -/
noncomputable def cup {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) (hF : F.Good)
    (n : ℕ) (hn : 0 < n) (i j : ℤ) (h : i + 2 = j) : F.ar.homology i ⟶ F.ar.homology j :=
  F.cupMod hF n hn i j h ≫
    HomologicalComplex.homologyMap (CochainComplex.mappingCocone.fst (n • 𝟙 F.ar)) j

/-- **The cup product commutes with connecting maps** (README 0.8(b)): in a short exact sequence
of frames `F → G → K` (short exact on `ar` and on `geo`) with `F` and `K` good (so `G` is good, by
`good_two_out_of_three`), for every `n > 0` the cup product commutes with the connecting map `∂` of
the short exact sequence of arithmetic complexes with no sign: `∂(cup x) = cup(∂ x)` for
`x ∈ Hⁱ(K.ar)`, both in `H^(i+3)(F.ar)`. -/
theorem cup_comp_δ {C : Type u} [Category.{v} C] [Abelian C] {F G K : Frame C}
    (f : Hom F G) (g : Hom G K) (har : f.a ≫ g.a = 0) (hgeo : f.g ≫ g.g = 0)
    (hSar : (ShortComplex.mk f.a g.a har).ShortExact)
    (hSgeo : (ShortComplex.mk f.g g.g hgeo).ShortExact) (hF : F.Good) (hK : K.Good)
    (n : ℕ) (hn : 0 < n) (i i' j j' : ℤ) (hi : i + 1 = i') (hj : j + 1 = j')
    (hij : i + 2 = j) (hij' : i' + 2 = j') :
    K.cup hK n hn i j hij ≫ hSar.δ j j' hj = hSar.δ i i' hi ≫ F.cup hF n hn i' j' hij' := by
  sorry

/-- **Goodness is unique divisibility** (README 0.8(c)): a frame is good if and only if
multiplication by every `n > 0` is an automorphism of every cohomology object of the fibre of
`hs`. -/
theorem good_iff {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) :
    F.Good ↔ ∀ n : ℕ, 0 < n → ∀ i : ℤ,
      IsIso (HomologicalComplex.homologyMap (n • 𝟙 (CochainComplex.mappingCocone F.hs)) i) := by
  sorry

/-- **Two out of three** (README 0.8(d)): in a short exact sequence of frames `F → G → K`
(short exact on `ar` and on `geo`), if two of `F`, `G`, `K` are good, so is the third. -/
theorem good_two_out_of_three {C : Type u} [Category.{v} C] [Abelian C] {F G K : Frame C}
    (f : Hom F G) (g : Hom G K) (har : f.a ≫ g.a = 0) (hgeo : f.g ≫ g.g = 0)
    (hSar : (ShortComplex.mk f.a g.a har).ShortExact)
    (hSgeo : (ShortComplex.mk f.g g.g hgeo).ShortExact) :
    (G.Good → K.Good → F.Good) ∧ (F.Good → K.Good → G.Good) ∧
      (F.Good → G.Good → K.Good) := by
  sorry

end Frame

/-- The *point frame* of `r : A → B` and an endomorphism `φ` of `B` with `φ ∘ r = r`
(README 0.8(e)): `ar = A` and `geo = B` in degree `0`, `Φ = φ` and `res = r`. -/
noncomputable def pointFrame {C : Type u} [Category.{v} C] [Abelian C] {A B : C} (r : A ⟶ B)
    (φ : B ⟶ B) (h : r ≫ φ = r) : Frame C where
  ar := (HomologicalComplex.single C (ComplexShape.up ℤ) 0).obj A
  geo := (HomologicalComplex.single C (ComplexShape.up ℤ) 0).obj B
  Φ := (HomologicalComplex.single C (ComplexShape.up ℤ) 0).map φ
  res := (HomologicalComplex.single C (ComplexShape.up ℤ) 0).map r
  comm := by rw [← Functor.map_comp, h]

/-- **The point frame** (README 0.8(e)): the point frame of `r : A → B` and `φ` is good if and
only if multiplication by every `n > 0` is an automorphism of `ker r`, of `ker(id − φ)/im r` (the
homology of `A → B → B` with maps `r` and `id − φ`) and of `coker(id − φ)`. -/
theorem pointFrame_good_iff {C : Type u} [Category.{v} C] [Abelian C] {A B : C} (r : A ⟶ B)
    (φ : B ⟶ B) (h : r ≫ φ = r) :
    (pointFrame r φ h).Good ↔ ∀ n : ℕ, 0 < n →
      IsIso (n • 𝟙 (kernel r)) ∧
        IsIso (n • 𝟙 (ShortComplex.mk r (𝟙 B - φ) (by simp [Preadditive.comp_sub, h])).homology) ∧
        IsIso (n • 𝟙 (cokernel (𝟙 B - φ))) := by
  sorry

/-- Endomorphisms `f` of `X` and `g` of `Y` *match* if `e ∘ f = g ∘ e` for some isomorphism
`e : X ≅ Y` (README 0.8(f)). -/
def Matches {C : Type u} [Category.{v} C] {X Y : C} (f : X ⟶ X) (g : Y ⟶ Y) : Prop :=
  ∃ e : X ≅ Y, f ≫ e.hom = e.hom ≫ g

/-- **The exchange of fibres** (README 0.8(f)(i)): for short exact sequences `A → Q → Z` (maps
`i`, `j`) and `T → Q → P` (maps `k`, `l`) of complexes with compatible endomorphisms, in every
degree the map induced by `(a, b)` on the cohomology of the fibre of `l ∘ i : A → P` matches the
map induced by `(t, z)` on the cohomology of the fibre of `j ∘ k : T → Z`. -/
theorem fibre_matches_of_shortExact {C : Type u} [Category.{v} C] [Abelian C]
    {A Q Z T P : CochainComplex C ℤ} {i : A ⟶ Q} {j : Q ⟶ Z} {k : T ⟶ Q} {l : Q ⟶ P}
    (hij : i ≫ j = 0) (hkl : k ≫ l = 0) (h₁ : (ShortComplex.mk i j hij).ShortExact)
    (h₂ : (ShortComplex.mk k l hkl).ShortExact) (a : A ⟶ A) (t : T ⟶ T) (q : Q ⟶ Q)
    (z : Z ⟶ Z) (b : P ⟶ P) (hi : i ≫ q = a ≫ i) (hj : j ≫ z = q ≫ j) (hk : k ≫ q = t ≫ k)
    (hl : l ≫ b = q ≫ l) (n : ℤ) :
    Matches
      (HomologicalComplex.homologyMap (CochainComplex.mappingCocone.mapOfHomotopy
        (f₁ := i ≫ l) (f₂ := i ≫ l) (u := a) (v := b)
        (Homotopy.ofEq (by rw [Category.assoc, hl, ← Category.assoc, hi, Category.assoc]))) n)
      (HomologicalComplex.homologyMap (CochainComplex.mappingCocone.mapOfHomotopy
        (f₁ := k ≫ j) (f₂ := k ≫ j) (u := t) (v := z)
        (Homotopy.ofEq (by rw [Category.assoc, hj, ← Category.assoc, hk, Category.assoc]))) n) := by
  sorry

/-- **The fibre of a map into a short exact sequence concentrated in degree one**
(README 0.8(f)(ii)): let `α : T → Z` and a short exact sequence `Z → M → B` (maps `β`, `γ`)
carry compatible endomorphisms, let `T`, `M`, `B` have cohomology in degree `1` only, and let
`N` be a complex concentrated in degrees `0, 1, 2` with an endomorphism `ν` and isomorphisms
`H¹(T) ≅ N⁰`, `H¹(M) ≅ N¹`, `H¹(B) ≅ N²` compatible with the endomorphisms that carry
`H¹(β) ∘ H¹(α)` and `H¹(γ)` to the differentials of `N`. Then for every `i` the map induced on
`Hⁱ` of the fibre of `α` matches `H^(i−1)(ν)`. -/
theorem fibre_matches_shift {C : Type u} [Category.{v} C] [Abelian C]
    {T Z M B N : CochainComplex C ℤ} (α : T ⟶ Z) {β : Z ⟶ M} {γ : M ⟶ B}
    (hβγ : β ≫ γ = 0) (hS : (ShortComplex.mk β γ hβγ).ShortExact)
    (t : T ⟶ T) (z : Z ⟶ Z) (m : M ⟶ M) (w : B ⟶ B)
    (hα : α ≫ z = t ≫ α) (hβ : β ≫ m = z ≫ β) (hγ : γ ≫ w = m ≫ γ)
    (hT : ∀ i : ℤ, i ≠ 1 → IsZero (T.homology i)) (hM : ∀ i : ℤ, i ≠ 1 → IsZero (M.homology i))
    (hB : ∀ i : ℤ, i ≠ 1 → IsZero (B.homology i))
    (ν : N ⟶ N) (hN : ∀ i : ℤ, i ≠ 0 → i ≠ 1 → i ≠ 2 → IsZero (N.X i))
    (e₀ : T.homology 1 ≅ N.X 0) (e₁ : M.homology 1 ≅ N.X 1) (e₂ : B.homology 1 ≅ N.X 2)
    (h₀ : HomologicalComplex.homologyMap t 1 ≫ e₀.hom = e₀.hom ≫ ν.f 0)
    (h₁ : HomologicalComplex.homologyMap m 1 ≫ e₁.hom = e₁.hom ≫ ν.f 1)
    (h₂ : HomologicalComplex.homologyMap w 1 ≫ e₂.hom = e₂.hom ≫ ν.f 2)
    (hd₀ : HomologicalComplex.homologyMap (α ≫ β) 1 ≫ e₁.hom = e₀.hom ≫ N.d 0 1)
    (hd₁ : HomologicalComplex.homologyMap γ 1 ≫ e₂.hom = e₁.hom ≫ N.d 1 2) (i : ℤ) :
    Matches (HomologicalComplex.homologyMap
        (CochainComplex.mappingCocone.mapOfHomotopy (Homotopy.ofEq hα)) i)
      (HomologicalComplex.homologyMap ν (i - 1)) := by
  sorry

/-! ## Layer 2: Probes, Euler lifts and the local syntomic resolution -/

/-- `t` is a *unit `p`-basis* of `S` (CrystalsAndSyntomicWindowsPartII §1.2(a)): `p = 0` in `S`,
`t` is a unit, and every element of `S` is `∑_{i<p} c_i^p t^i` for exactly one `c : Fin p → S`. -/
def IsUnitPBasis (p : ℕ) {S : Type*} [CommRing S] (t : S) : Prop :=
  (p : S) = 0 ∧ IsUnit t ∧
    Function.Bijective (fun c : Fin p → S => ∑ i, c i ^ p * t ^ (i : ℕ))

/-- A ring map `ρ : T → S` is a *reduction* at `p`: it is onto, with kernel `pT`. -/
def IsReduction (p : ℕ) {T S : Type*} [CommRing T] [CommRing S] (ρ : T →+* S) : Prop :=
  Function.Surjective ρ ∧ RingHom.ker ρ = Ideal.span {(p : T)}

/-- A *coordinate base* (README 2.2(b)): a reduction `π : R → k` at `p` with `p` regular in `R`
and an element `τ` of `R` whose image is a unit `p`-basis of `k`. -/
structure IsCoordBase (p : ℕ) {R k : Type*} [CommRing R] [CommRing k] (π : R →+* k) (τ : R) :
    Prop where
  reduction : IsReduction p π
  regular : IsSMulRegular R (p : R)
  pBasis : IsUnitPBasis p (π τ)

/-- An *Euler lift* over `r : k → S` for the coordinate data `(π, τ)` (README 2.2(b)): a ring `T`,
`p`-adically complete with `p` regular, with ring maps `s : R → T`, a reduction `ρ : T → S` with
`ρ ∘ s = r ∘ π`, a Frobenius lift `σ` of `T` and a derivation `δ` of `T`, such that `r(π τ)` is a
unit `p`-basis of `S` with Euler derivation `δ_S` (`δ_S (r (π τ)) = r (π τ)`), `ρ ∘ δ = δ_S ∘ ρ`,
`σ(s τ) = (s τ)^p` and `δ(s τ) = s τ`. -/
structure EulerLift (p : ℕ) {R k S : Type u} [CommRing R] [CommRing k] [CommRing S]
    (π : R →+* k) (τ : R) (r : k →+* S) where
  /-- The ring of the lift. -/
  T : Type u
  /-- Its ring structure. -/
  [commRing : CommRing T]
  /-- The structure map from `R`. -/
  s : R →+* T
  /-- The reduction onto `S`. -/
  ρ : T →+* S
  /-- The Frobenius lift. -/
  σ : T →+* T
  /-- The derivation of `T`. -/
  δ : Derivation ℤ T T
  /-- The Euler derivation of `S`. -/
  δS : Derivation ℤ S S
  regular : IsSMulRegular T (p : T)
  complete : IsAdicComplete (Ideal.span {(p : T)}) T
  reduction : IsReduction p ρ
  comm : ρ.comp s = r.comp π
  pBasis : IsUnitPBasis p (r (π τ))
  δS_self : δS (r (π τ)) = r (π τ)
  frobLift : ∀ x : T, (p : T) ∣ σ x - x ^ p
  δ_compat : ∀ x : T, ρ (δ x) = δS (ρ x)
  σ_τ : σ (s τ) = s τ ^ p
  δ_τ : δ (s τ) = s τ

attribute [instance] EulerLift.commRing

/-- **Euler lifts over ind-étale algebras** (README 2.2(h)): for a coordinate base `(π, τ)`, an
Euler lift over `r : k → S` and an ind-étale `S`-algebra `B` (a small filtered colimit of étale
`S`-algebras), there is an Euler lift over `k → S → B`. Strict localisations are ind-étale, so
this gives the strictly local existence of README 2.2(e)(ii) with no integral base change. -/
theorem EulerLift.exists_indEtale {p : ℕ} [Fact p.Prime] {R k S : Type u} [CommRing R]
    [CommRing k] [CommRing S] {π : R →+* k} {τ : R} (hb : IsCoordBase p π τ) {r : k →+* S}
    (X : EulerLift p π τ r) (B : Type u) [CommRing B] [Algebra S B]
    [TauCeti.Algebra.IndEtale S B] :
    Nonempty (EulerLift p π τ ((algebraMap S B).comp r)) := by
  sorry

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI
