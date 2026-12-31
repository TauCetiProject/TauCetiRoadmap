import Mathlib

/-!
# Presentations of monoidal categories: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap. `sorry` is allowed in this human-owned roadmap
library — these are goals, not proofs.

The data of Layer 0 (`FusionRules`, `PreFSymbols`, `FSymbols`, `PreRSymbols`, `RSymbols`) are
given real bodies, with the equations pinned in the `Conventions` section of `README.md` written
out index by index. The headlines that need only these are stated below, including the generator
reductions of the pentagon and hexagons (README 1.4, 4.4), which are statements about the data.
The hypothesis of Layer 2 is PivotalSpherical's `IsSplitSimpleFamily`, whose three conditions
appear as explicit hypotheses below.

Not stated here, because they are about the constructed category `FSymbols.Model P` with its
monoidal structure, which is a construction rather than a signature: the Layer 1 main theorem
(`MonoidalCategory (Model P)`), reconstruction and the round trip (Layer 2), the classification and
autoequivalence theorems (Layer 3), the braiding, rigidity, pivotal and spherical statements on
`Model P` and the formulas for its twist and S-matrix (Layers 4 to 7), and the comparison of 4.8
along a ring homomorphism `σ : R →+* R'`, whose equivalence starts at the model of the
base-changed data. Extraction of F- and R-symbols (2.2, 4.2) and the comparison of 4.8 for one
base ring, which concerns the two given categories only, are stated.
-/

namespace TauCetiRoadmap.PresentationsOfMonoidalCategories

open CategoryTheory Limits MonoidalCategory

universe u v w

/-! ## Layer 0: the data -/

/-- **Fusion rules** on a finite index type: a unit index and multiplicities
`N a b c = N_{ab}^c`, with the unit laws `N_{ua}^b = N_{au}^b = if a = b then 1 else 0`. -/
structure FusionRules (ι : Type u) [Fintype ι] [DecidableEq ι] where
  /-- The index of the tensor unit. -/
  unit : ι
  /-- The multiplicity `N_{ab}^c` of `S_c` in `S_a ⊗ S_b`. -/
  N : ι → ι → ι → ℕ
  /-- Left unit law. -/
  N_unit_left : ∀ a b, N unit a b = if a = b then 1 else 0
  /-- Right unit law. -/
  N_unit_right : ∀ a b, N a unit b = if a = b then 1 else 0

namespace FusionRules

variable {ι : Type u} [Fintype ι] [DecidableEq ι] (N : FusionRules ι)

/-- Row indices of `F^{abc}_d`: `Σ e, Fin N_{ab}^e × Fin N_{ec}^d`, indexing the left basis
`(φ^{ab→e}_i ▷ c) ≫ φ^{ec→d}_j` of `Hom((a ⊗ b) ⊗ c, d)`. -/
abbrev Left (a b c d : ι) : Type u := Σ e : ι, Fin (N.N a b e) × Fin (N.N e c d)

/-- Column indices of `F^{abc}_d`: `Σ f, Fin N_{bc}^f × Fin N_{af}^d`, indexing the right basis
`(a ◁ φ^{bc→f}_k) ≫ φ^{af→d}_l` of `Hom(a ⊗ (b ⊗ c), d)`. -/
abbrev Right (a b c d : ι) : Type u := Σ f : ι, Fin (N.N b c f) × Fin (N.N a f d)

/-- The unique basis vector of `Hom(a ⊗ u, a)`. -/
def unitRight (a : ι) : Fin (N.N a N.unit a) := ⟨0, by simp [N.N_unit_right]⟩

/-- The unique basis vector of `Hom(u ⊗ a, a)`. -/
def unitLeft (a : ι) : Fin (N.N N.unit a a) := ⟨0, by simp [N.N_unit_left]⟩

/-- `Reach G d`: `S_d` occurs in some `v₁ ⊗ ⋯ ⊗ vₙ` with `n ≥ 1` and every `vᵢ ∈ G` (README 1.4,
the set `S(G)`), expressed through right multiplication by generators. -/
inductive Reach (G : Set ι) : ι → Prop
  | gen {v : ι} : v ∈ G → Reach G v
  | step {d v e : ι} : Reach G d → v ∈ G → N.N d v e ≠ 0 → Reach G e

end FusionRules

/-- **Pre-F-symbols** over a commutative ring `R` for fusion rules `N`: the matrices `F^{abc}_d`
with two-sided inverses `F̄^{abc}_d`, satisfying the triangle as pinned in `README.md`, but not
necessarily the pentagon. The model and its `MonoidalCategoryStruct` are built from these
(README 1.2), which is what the generator reductions of README 1.4 need. The inverse is data
because rows and columns are indexed by different types; it is unique, so two pre-F-symbols with
equal `F` are equal (README 0.1). -/
structure PreFSymbols (R : Type v) [CommRing R] {ι : Type u} [Fintype ι] [DecidableEq ι]
    (N : FusionRules ι) where
  /-- `F^{abc}_d`, rows `Left`, columns `Right`. -/
  F : ∀ a b c d : ι, Matrix (N.Left a b c d) (N.Right a b c d) R
  /-- `F̄^{abc}_d`, rows `Right`, columns `Left`. -/
  Finv : ∀ a b c d : ι, Matrix (N.Right a b c d) (N.Left a b c d) R
  F_mul_Finv : ∀ a b c d, F a b c d * Finv a b c d = 1
  Finv_mul_F : ∀ a b c d, Finv a b c d * F a b c d = 1
  /-- The triangle: `F^{auc}_d[(a,0,j),(c,0,l)] = if j = l then 1 else 0`. -/
  triangle : ∀ (a c d : ι) (j l : Fin (N.N a c d)),
    F a N.unit c d ⟨a, N.unitRight a, j⟩ ⟨c, N.unitLeft c, l⟩ = if j = l then 1 else 0

/-- The pentagon at the five outer indices `A B C D E`, for all values of the inner indices: left
side `α_{AB,C,D} ≫ α_{A,B,CD}`, right side `(α_{A,B,C} ▷ D) ≫ α_{A,BC,D} ≫ (A ◁ α_{B,C,D})`. -/
def PreFSymbols.PentagonAt {R : Type v} [CommRing R] {ι : Type u} [Fintype ι] [DecidableEq ι]
    {N : FusionRules ι} (P : PreFSymbols R N) (A B C D E : ι) : Prop :=
  ∀ (p q r s : ι) (i₁ : Fin (N.N A B p)) (i₂ : Fin (N.N p C q))
    (i₃ : Fin (N.N q D E)) (k : Fin (N.N C D r)) (m : Fin (N.N B r s)) (n : Fin (N.N A s E)),
    ∑ l : Fin (N.N p r E), P.F p C D E ⟨q, i₂, i₃⟩ ⟨r, k, l⟩ * P.F A B r E ⟨p, i₁, l⟩ ⟨s, m, n⟩ =
      ∑ t : ι, ∑ x : Fin (N.N B C t), ∑ y : Fin (N.N A t q), ∑ z : Fin (N.N t D s),
        P.F A B C q ⟨p, i₁, i₂⟩ ⟨t, x, y⟩ * P.F A t D E ⟨q, y, i₃⟩ ⟨s, z, n⟩ *
          P.F B C D s ⟨t, x, z⟩ ⟨r, k, m⟩

/-- **F-symbols** over a commutative ring `R` for fusion rules `N`: pre-F-symbols satisfying the
pentagon exactly as pinned in `README.md`. -/
structure FSymbols (R : Type v) [CommRing R] {ι : Type u} [Fintype ι] [DecidableEq ι]
    (N : FusionRules ι) extends PreFSymbols R N where
  /-- The pentagon at every choice of outer indices. -/
  pentagon : ∀ A B C D E : ι, toPreFSymbols.PentagonAt A B C D E

/-! ## Layer 1: generator reductions of the pentagon (README 1.4) -/

section GeneratorReductions

variable {R : Type v} [CommRing R] {ι : Type u} [Fintype ι] [DecidableEq ι] {N : FusionRules ι}

/-- **Fourth-slot reduction** (README 1.4): the pentagons with a generator in the fourth slot imply
the pentagons whose fourth index occurs in a word in `G`, with the other indices arbitrary. -/
theorem PreFSymbols.pentagonAt_of_generators (P : PreFSymbols R N) (G : Set ι)
    (h : ∀ a b c e, ∀ v ∈ G, P.PentagonAt a b c v e) {D : ι} (hD : N.Reach G D) :
    ∀ A B C E, P.PentagonAt A B C D E := sorry

/-- `FSymbols.ofGenerators G` in the case `S(G) = ι`. This only packages
`PreFSymbols.pentagonAt_of_generators`; it is stated to pin that the conclusion is exactly the
`pentagon` field. README 1.4 also covers `u ∉ S(G)`, under the extra hypothesis
`F^{abu}_d = 1`, and the first-slot version. -/
def FSymbols.ofGenerators (P : PreFSymbols R N) (G : Set ι) (hG : ∀ d, N.Reach G d)
    (h : ∀ a b c e, ∀ v ∈ G, P.PentagonAt a b c v e) : FSymbols R N where
  toPreFSymbols := P
  pentagon A B C D E := P.pentagonAt_of_generators G h (hG D) A B C E

end GeneratorReductions

/-- **Pre-R-symbols** for F-symbols `P`: matrices `R^{ab}_c : Fin N_{ab}^c × Fin N_{ba}^c` with
inverses, not necessarily satisfying the hexagons (README 0.1, 4.4). -/
structure PreRSymbols {K : Type v} [CommRing K] {ι : Type u} [Fintype ι] [DecidableEq ι]
    {N : FusionRules ι} (P : FSymbols K N) where
  /-- `R^{ab}_c`, in the same direction as `F`. -/
  R : ∀ a b c : ι, Matrix (Fin (N.N a b c)) (Fin (N.N b a c)) K
  /-- The inverse of `R^{ab}_c`. -/
  Rinv : ∀ a b c : ι, Matrix (Fin (N.N b a c)) (Fin (N.N a b c)) K
  R_mul_Rinv : ∀ a b c, R a b c * Rinv a b c = 1
  Rinv_mul_R : ∀ a b c, Rinv a b c * R a b c = 1

section Hexagons

variable {K : Type v} [CommRing K] {ι : Type u} [Fintype ι] [DecidableEq ι] {N : FusionRules ι}
  {P : FSymbols K N}

/-- `hexagon_forward` at the outer indices `a b c`, for all `d e g` and `(e,i,j) : Left a b c d`,
`n : N_{ca}^g`, `o : N_{bg}^d`. -/
def PreRSymbols.HexagonForwardAt (X : PreRSymbols P) (a b c : ι) : Prop :=
  ∀ (d e g : ι) (i : Fin (N.N a b e)) (j : Fin (N.N e c d))
    (n : Fin (N.N c a g)) (o : Fin (N.N b g d)),
    ∑ f : ι, ∑ k : Fin (N.N b c f), ∑ l : Fin (N.N a f d), ∑ m : Fin (N.N f a d),
        P.F a b c d ⟨e, i, j⟩ ⟨f, k, l⟩ * X.R a f d l m * P.F b c a d ⟨f, k, m⟩ ⟨g, n, o⟩ =
      ∑ p : Fin (N.N b a e), ∑ q : Fin (N.N a c g),
        X.R a b e i p * P.F b a c d ⟨e, p, j⟩ ⟨g, q, o⟩ * X.R a c g q n

/-- `hexagon_reverse` at the outer indices `a b c`, for all `d f g` and `(f,k,l) : Right a b c d`,
`n : N_{ca}^g`, `o : N_{gb}^d`. -/
def PreRSymbols.HexagonReverseAt (X : PreRSymbols P) (a b c : ι) : Prop :=
  ∀ (d f g : ι) (k : Fin (N.N b c f)) (l : Fin (N.N a f d))
    (n : Fin (N.N c a g)) (o : Fin (N.N g b d)),
    ∑ e : ι, ∑ i : Fin (N.N a b e), ∑ j : Fin (N.N e c d), ∑ m : Fin (N.N c e d),
        P.Finv a b c d ⟨f, k, l⟩ ⟨e, i, j⟩ * X.R e c d j m * P.Finv c a b d ⟨e, i, m⟩ ⟨g, n, o⟩ =
      ∑ p : Fin (N.N c b f), ∑ q : Fin (N.N a c g),
        X.R b c f k p * P.Finv a c b d ⟨f, p, l⟩ ⟨g, q, o⟩ * X.R a c g q n

/-- **Forward hexagon, third-slot reduction** (README 4.4). -/
theorem PreRSymbols.hexagonForwardAt_of_generators (X : PreRSymbols P) (G : Set ι)
    (h : ∀ a b, ∀ v ∈ G, X.HexagonForwardAt a b v) {c : ι} (hc : N.Reach G c) :
    ∀ a b, X.HexagonForwardAt a b c := sorry

/-- **Reverse hexagon, first-slot reduction** (README 4.4). -/
theorem PreRSymbols.hexagonReverseAt_of_generators (X : PreRSymbols P) (G : Set ι)
    (h : ∀ b c, ∀ v ∈ G, X.HexagonReverseAt v b c) {a : ι} (ha : N.Reach G a) :
    ∀ b c, X.HexagonReverseAt a b c := sorry

end Hexagons

/-- **R-symbols** for F-symbols `P`: pre-R-symbols satisfying the two hexagons as pinned in
`README.md`. -/
structure RSymbols {K : Type v} [CommRing K] {ι : Type u} [Fintype ι] [DecidableEq ι]
    {N : FusionRules ι} (P : FSymbols K N) extends PreRSymbols P where
  /-- `hexagon_forward` at every choice of outer indices. -/
  hexagon_forward : ∀ a b c : ι, toPreRSymbols.HexagonForwardAt a b c
  /-- `hexagon_reverse` at every choice of outer indices. -/
  hexagon_reverse : ∀ a b c : ι, toPreRSymbols.HexagonReverseAt a b c

/-! ## Layer 2: extraction and reconstruction -/

section Extraction

variable {R : Type v} [CommRing R] [Nontrivial R] {C : Type u} [Category.{w} C] [Preadditive C]
  [Linear R C] [HasFiniteBiproducts C] [MonoidalCategory C] [MonoidalPreadditive C]
  [MonoidalLinear R C] {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → C}

/-- **Extraction.** For a split simple family `S` (PivotalSpherical's `IsSplitSimpleFamily R S`,
whose three conditions are spelled out here) and a fusion basis `φ` normalized through
`e : 𝟙_ C ≅ S N.unit`, there is exactly one `FSymbols R N` whose `F` expresses the left family in
the right family across the associator. -/
theorem existsUnique_fSymbols
    (_hS : ∀ a, Function.Bijective (algebraMap R (End (S a)))) (_horth : HomOrthogonal S)
    (_hdec : ∀ X : C, ∃ (κ : Type) (_ : Fintype κ) (f : κ → ι), Nonempty (X ≅ ⨁ (S ∘ f)))
    (N : FusionRules ι) (e : 𝟙_ C ≅ S N.unit)
    (φ : ∀ a b c, Module.Basis (Fin (N.N a b c)) R (S a ⊗ S b ⟶ S c))
    (_hl : ∀ a, φ N.unit a a (N.unitLeft a) = (e.inv ▷ S a) ≫ (λ_ (S a)).hom)
    (_hr : ∀ a, φ a N.unit a (N.unitRight a) = (S a ◁ e.inv) ≫ (ρ_ (S a)).hom) :
    ∃! P : FSymbols R N, ∀ (a b c d : ι) (x : N.Left a b c d),
      (φ a b x.1 x.2.1 ▷ S c) ≫ φ x.1 c d x.2.2 =
        ∑ y : N.Right a b c d, P.F a b c d x y •
          ((α_ (S a) (S b) (S c)).hom ≫ (S a ◁ φ b c y.1 y.2.1) ≫ φ a y.1 d y.2.2) := sorry

/-! ## Layer 4: braidings -/

/-- **Extraction of R-symbols.** For a split simple family and a normalized fusion basis, a
braiding on `C` gives exactly one `RSymbols P` for the F-symbols `P` extracted from the same basis:
`R` expresses each fusion basis in the braided one. -/
theorem existsUnique_rSymbols [BraidedCategory C]
    (_hS : ∀ a, Function.Bijective (algebraMap R (End (S a)))) (_horth : HomOrthogonal S)
    (_hdec : ∀ X : C, ∃ (κ : Type) (_ : Fintype κ) (f : κ → ι), Nonempty (X ≅ ⨁ (S ∘ f)))
    (N : FusionRules ι) (e : 𝟙_ C ≅ S N.unit)
    (φ : ∀ a b c, Module.Basis (Fin (N.N a b c)) R (S a ⊗ S b ⟶ S c))
    (_hl : ∀ a, φ N.unit a a (N.unitLeft a) = (e.inv ▷ S a) ≫ (λ_ (S a)).hom)
    (_hr : ∀ a, φ a N.unit a (N.unitRight a) = (S a ◁ e.inv) ≫ (ρ_ (S a)).hom) (P : FSymbols R N)
    (_hP : ∀ (a b c d : ι) (x : N.Left a b c d),
      (φ a b x.1 x.2.1 ▷ S c) ≫ φ x.1 c d x.2.2 =
        ∑ y : N.Right a b c d, P.F a b c d x y •
          ((α_ (S a) (S b) (S c)).hom ≫ (S a ◁ φ b c y.1 y.2.1) ≫ φ a y.1 d y.2.2)) :
    ∃! Q : RSymbols P, ∀ (a b c : ι) (i : Fin (N.N a b c)),
      φ a b c i = ∑ j : Fin (N.N b a c), Q.R a b c i j • ((β_ (S a) (S b)).hom ≫ φ b a c j) :=
  sorry

universe u₂ w₂

/-- **Comparison on generators** (README 4.8, one base ring). Let `C` and `D` be braided, with split
simple families `S` and `T` on the same fusion rules `N` and fusion bases `φ` and `φ'` normalized
through `e` and `e'`, and let `(P, X)` and `(Q, Y)` be the F- and R-symbols of these bases (2.2,
4.2). Let `G : Set ι` with `S(G) ∪ {u} = ι`. If `P` and `Q` agree on every F-matrix whose third
index lies in `G`, and `X` and `Y` on every R-matrix whose two indices lie in `G`, then there is an
`R`-linear braided equivalence `C ≌ D` sending each `S a` to an object isomorphic to `T a`. -/
theorem exists_braidedEquivalence_of_generators
    {D : Type u₂} [Category.{w₂} D] [Preadditive D] [Linear R D] [HasFiniteBiproducts D]
    [MonoidalCategory D] [MonoidalPreadditive D] [MonoidalLinear R D]
    [BraidedCategory C] [BraidedCategory D] {T : ι → D}
    (_hS : ∀ a, Function.Bijective (algebraMap R (End (S a)))) (_horth : HomOrthogonal S)
    (_hdec : ∀ Z : C, ∃ (κ : Type) (_ : Fintype κ) (f : κ → ι), Nonempty (Z ≅ ⨁ (S ∘ f)))
    (_hT : ∀ a, Function.Bijective (algebraMap R (End (T a)))) (_horthT : HomOrthogonal T)
    (_hdecT : ∀ Z : D, ∃ (κ : Type) (_ : Fintype κ) (f : κ → ι), Nonempty (Z ≅ ⨁ (T ∘ f)))
    (N : FusionRules ι) (e : 𝟙_ C ≅ S N.unit) (e' : 𝟙_ D ≅ T N.unit)
    (φ : ∀ a b c, Module.Basis (Fin (N.N a b c)) R (S a ⊗ S b ⟶ S c))
    (φ' : ∀ a b c, Module.Basis (Fin (N.N a b c)) R (T a ⊗ T b ⟶ T c))
    (_hl : ∀ a, φ N.unit a a (N.unitLeft a) = (e.inv ▷ S a) ≫ (λ_ (S a)).hom)
    (_hr : ∀ a, φ a N.unit a (N.unitRight a) = (S a ◁ e.inv) ≫ (ρ_ (S a)).hom)
    (_hl' : ∀ a, φ' N.unit a a (N.unitLeft a) = (e'.inv ▷ T a) ≫ (λ_ (T a)).hom)
    (_hr' : ∀ a, φ' a N.unit a (N.unitRight a) = (T a ◁ e'.inv) ≫ (ρ_ (T a)).hom)
    (P Q : FSymbols R N)
    (_hP : ∀ (a b c d : ι) (x : N.Left a b c d),
      (φ a b x.1 x.2.1 ▷ S c) ≫ φ x.1 c d x.2.2 =
        ∑ y : N.Right a b c d, P.F a b c d x y •
          ((α_ (S a) (S b) (S c)).hom ≫ (S a ◁ φ b c y.1 y.2.1) ≫ φ a y.1 d y.2.2))
    (_hQ : ∀ (a b c d : ι) (x : N.Left a b c d),
      (φ' a b x.1 x.2.1 ▷ T c) ≫ φ' x.1 c d x.2.2 =
        ∑ y : N.Right a b c d, Q.F a b c d x y •
          ((α_ (T a) (T b) (T c)).hom ≫ (T a ◁ φ' b c y.1 y.2.1) ≫ φ' a y.1 d y.2.2))
    (X : RSymbols P) (Y : RSymbols Q)
    (_hX : ∀ (a b c : ι) (i : Fin (N.N a b c)),
      φ a b c i = ∑ j : Fin (N.N b a c), X.R a b c i j • ((β_ (S a) (S b)).hom ≫ φ b a c j))
    (_hY : ∀ (a b c : ι) (i : Fin (N.N a b c)),
      φ' a b c i = ∑ j : Fin (N.N b a c), Y.R a b c i j • ((β_ (T a) (T b)).hom ≫ φ' b a c j))
    (G : Set ι) (_hG : ∀ d, d = N.unit ∨ N.Reach G d)
    (_hF : ∀ a b d, ∀ v ∈ G, P.F a b v d = Q.F a b v d)
    (_hR : ∀ v ∈ G, ∀ w ∈ G, ∀ c, X.R v w c = Y.R v w c) :
    ∃ (E : C ≌ D) (_ : E.functor.Braided) (_ : E.functor.Linear R),
      ∀ a, Nonempty (E.functor.obj (S a) ≅ T a) :=
  sorry

end Extraction

end TauCetiRoadmap.PresentationsOfMonoidalCategories
