module

public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
public import TauCeti.AlgebraicGeometry.Blowup.EffectiveCartier
public import TauCeti.AlgebraicGeometry.Blowup.IdealSheaf
public import TauCeti.AlgebraicGeometry.IntersectionNumber.Basic
public import TauCeti.AlgebraicGeometry.Morphisms.IsoLocus
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.Basic
public import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Cartier.Inverse

/-!
# The minimal model program, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together with
the definitions they need: `ℚ`-factoriality (README 0.1), small morphisms (README 1.1), and the
threefold node with its planes and its vertex (README 2.4).

Stated here, from the headline on the Atiyah flop (README 2.4): the two blow-ups of the threefold
node along its planes are smooth over the field and small over the node
(`smooth_and_isSmall_blowup_plane`); the fibre of each over the vertex, its exceptional curve, is a
projective line over the field, on which the exceptional divisor of the blow-up, the strict
transform of the plane, has degree `−1` (`exists_vertex_fiber_iso_projectiveLine`); and the node is
not `ℚ`-factorial (`not_isQFactorial_node`).

Not statable at the pins:

* *Log pullbacks* (README 0.3): the pins have no dualizing complexes, no upper shriek functor and no
  canonical sheaf of a normal scheme, so neither `K_X` nor `K_Y` nor the log pullback can be
  formed.
* *The rest of the Atiyah flop* (README 2.4): crepancy needs the canonical divisor of the singular
  node, which the pins lack. The flop relation needs `D`-flips, that is relative ampleness of
  `ℝ`-Cartier strict transforms, which the pins lack.
* *A run with scaling* (README 4.2): the pins have no extremal contractions of a pair, no runs of
  the program and no Mori fibre spaces.
* *Cox sheaves* (README 5.1): the pins have no sheaf of algebras graded by the class group and no
  quotient of such a sheaf by a homogeneous ideal sheaf.
-/

@[expose] public noncomputable section

open AlgebraicGeometry CategoryTheory Order MvPolynomial

namespace TauCetiRoadmap.MinimalModelProgramDictionary

universe u

/-! ## Layer 0: Divisors, canonical divisors and singularities of pairs -/

/-- An integral Noetherian scheme `X` is `ℚ`-factorial when every Weil divisor is
`ℚ`-Cartier: some positive multiple of it is the Weil divisor of a Cartier divisor (README 0.1). -/
def IsQFactorial (X : Scheme.{u}) [IsIntegral X] [IsNoetherian X] : Prop :=
  ∀ D : TauCeti.AlgebraicGeometry.SchemeWeilDivisor X, ∃ m : ℕ, 0 < m ∧
    m • D ∈ (TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom (X := X)).range

/-! ## Layer 1: Birational maps, contractions and cones -/

/-- A morphism `f : Y ⟶ X` is small when every point of its exceptional locus, the complement of
the preimage of the largest open of `X` over which `f` is an isomorphism, has codimension at
least two (README 1.1). -/
def IsSmall {X Y : Scheme.{u}} (f : Y ⟶ X) : Prop :=
  ∀ y : Y, f.base y ∉ f.isoLocus → 2 ≤ coheight y

/-! ## Layer 2: Elementary birational operations -/

/-- The coordinate ring `k[x, y, z, w]/(xy − zw)` of the threefold node `Z = V(xy − zw)`, with the
variables `0, 1, 2, 3` standing for `x, y, z, w` (README 2.4). -/
abbrev nodeRing (k : Type u) [Field k] : Type u :=
  MvPolynomial (Fin 4) k ⧸ Ideal.span {(X 0 * X 1 - X 2 * X 3 : MvPolynomial (Fin 4) k)}

/-- The ideal sheaf on the threefold node `Z` of the plane `V(x, t)`, where `t` is the image of
the variable `j`; the blow-ups of the planes `V(x, z)` (`j = 2`) and `V(x, w)` (`j = 3`) are the
two small resolutions of the Atiyah flop (README 2.4). -/
def planeIdealSheaf (k : Type u) [Field k] (j : Fin 4) :
    (Spec (.of (nodeRing k))).IdealSheafData :=
  Scheme.IdealSheafData.ofIdealTop
    ((Ideal.span {Ideal.Quotient.mk _ (X 0), Ideal.Quotient.mk _ (X j)} : Ideal (nodeRing k)).map
      (Scheme.ΓSpecIso (.of (nodeRing k))).inv.hom)

/-- **The Atiyah flop, its two resolutions** (README 2.4 (i)). Over any field `k`, the blow-ups
`X = Bl_(x,z) Z` and `X⁺ = Bl_(x,w) Z` of the threefold node `Z = V(xy − zw) ⊂ 𝔸⁴_k` are smooth
over `k` and small over `Z`. -/
theorem smooth_and_isSmall_blowup_plane (k : Type u) [Field k] (j : Fin 4)
    (hj : j = 2 ∨ j = 3) :
    Smooth ((planeIdealSheaf k j).blowupToBase ≫
        Spec.map (CommRingCat.ofHom (algebraMap k (nodeRing k)))) ∧
      IsSmall (planeIdealSheaf k j).blowupToBase := by
  sorry

/-- The vertex of the threefold node `Z = V(xy − zw)`: the `k`-point at the origin, given by
evaluating `x, y, z, w` at `0` (README 2.4). -/
def nodeVertex (k : Type u) [Field k] : nodeRing k →+* k :=
  Ideal.Quotient.lift _ (MvPolynomial.eval 0) fun a ha => by
    obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.mp ha
    simp

/-- **The Atiyah flop, its exceptional curves** (README 2.4 (i) and (ii)). Over any field `k`, the
fibre of each of the blow-ups `X = Bl_(x,z) Z` and `X⁺ = Bl_(x,w) Z` over the vertex of the
threefold node `Z = V(xy − zw)` is isomorphic over `k` to the projective line `ℓ = ℙ¹_k`, and the
exceptional divisor `F` of the blow-up, whose ideal is the inverse image of the ideal of the plane
and which is the strict transform of the plane, has degree `F·ℓ = −1` on it. -/
theorem exists_vertex_fiber_iso_projectiveLine (k : Type u) [Field k] (j : Fin 4)
    (hj : j = 2 ∨ j = 3) :
    ∃ e : Limits.pullback (planeIdealSheaf k j).blowupToBase
        (Spec.map (CommRingCat.ofHom (nodeVertex k))) ≅
        TauCeti.AlgebraicGeometry.projectiveLine k,
      e.hom ≫ TauCeti.SymmetricAlgebra.projToSpec k (Fin 2 → k) = Limits.pullback.snd _ _ ∧
        TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber k
          (e.inv ≫ Limits.pullback.fst _ _)
          (TauCeti.AlgebraicGeometry.LineBundleClass.mk
            (planeIdealSheaf k j).isEffectiveCartier_comap_blowupToBase.toInvertibleSheaf)⁻¹ = -1 := by
  sorry

/-- **The threefold node is not `ℚ`-factorial** (README 0.1 and 2.4 (v)). For a field `k`, some
Weil divisor of `Z = V(xy − zw) ⊂ 𝔸⁴_k` has no positive multiple that is Cartier; the README's
witness is the plane `V(x, z)`. The instance argument records that `k[x, y, z, w]/(xy − zw)` is a
domain, which holds because `xy − zw` is irreducible, so that the Weil divisors of `Z` are
defined. -/
theorem not_isQFactorial_node (k : Type u) [Field k] [IsDomain (nodeRing k)] :
    ¬ IsQFactorial (Spec (.of (nodeRing k))) := by
  sorry

end TauCetiRoadmap.MinimalModelProgramDictionary
