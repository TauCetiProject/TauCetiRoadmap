import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.HomotopyCategory
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Coalgebra.IsFrobenius
import Mathlib.RingTheory.Coalgebra.TensorProduct
import Mathlib.RingTheory.MvPolynomial.Basic
import TauCeti.Algebra.Algebra.Frobenius.AdjoinRoot
import TauCeti.KnotTheory.Cobordism
import TauCeti.KnotTheory.ConnectedSum.Basic
import TauCeti.KnotTheory.Khovanov.EulerCharacteristic
import TauCeti.KnotTheory.Khovanov.Frobenius
import TauCeti.KnotTheory.PDCode.Oriented.Component
import TauCeti.KnotTheory.PDCode.Oriented.Reidemeister.Equivalence
import TauCeti.KnotTheory.PDCode.ResolvedCircle.Seifert
import TauCeti.KnotTheory.Slice.Genus
import TauCeti.KnotTheory.TorusKnot
import TauCeti.Geometry.Manifold.Instances.Sphere

/-!
# Equivariant Khovanov homology: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). The rank-two Frobenius extension is
`A_{h,t} = R[X]/(X² − hX − t)`, the type synonym `FrobeniusExt R h t` of
`AdjoinRoot (X ^ 2 - C h * X - C t)`, with trace `AdjoinRoot.lastCoeff` (`ε(1) = 0`, `ε(X) = 1`).
The universal pair is `MvPolynomial (Fin 2) ℤ` with `h = X 0`, `t = X 1`. Complexes are cochain
complexes in `ModuleCat R`, normalized as in KhovanovHomology. Rasmussen's invariant is defined for
Tau Ceti's knots `SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)` and every
field `F`; Rasmussen's original invariant is the case `F = ℚ`.

Two headlines are not statable at the pins and nothing is stated in their place: the comparison
of the diagram invariant with the invariant of a smooth knot needs the plane realizations of
KhovanovHomology Layer 8, and the cobordism maps need its movie category (Layer 7).
-/

universe u

namespace TauCetiRoadmap.EquivariantKhovanovHomology

open Polynomial CategoryTheory TauCeti
open scoped TensorProduct Manifold

/-! ## Layer 1: rank-two Frobenius extensions -/

section Frobenius

variable {R : Type u} [CommRing R]

/-- The defining polynomial `X² − hX − t`. -/
noncomputable def frobeniusPoly (h t : R) : R[X] := X ^ 2 - C h * X - C t

theorem frobeniusPoly_monic (h t : R) : (frobeniusPoly h t).Monic := by
  sorry

theorem natDegree_frobeniusPoly [Nontrivial R] (h t : R) : (frobeniusPoly h t).natDegree = 2 := by
  sorry

variable (R) in
/-- The rank-two Frobenius extension `A_{h,t} = R[X]/(X² − hX − t)` (README §1.1), a type synonym
of `AdjoinRoot`, so that its Frobenius coalgebra structure is attached to this type only. -/
def FrobeniusExt (h t : R) : Type u := AdjoinRoot (frobeniusPoly h t)

namespace FrobeniusExt

variable (h t : R)

noncomputable instance : CommRing (FrobeniusExt R h t) :=
  inferInstanceAs (CommRing (AdjoinRoot (frobeniusPoly h t)))

noncomputable instance : Algebra R (FrobeniusExt R h t) :=
  inferInstanceAs (Algebra R (AdjoinRoot (frobeniusPoly h t)))

/-- The generator `X`. -/
noncomputable def gen : FrobeniusExt R h t := AdjoinRoot.root (frobeniusPoly h t)

theorem gen_sq : gen h t ^ 2 = algebraMap R _ h * gen h t + algebraMap R _ t := by
  sorry

/-- The basis `1, X`. -/
noncomputable def basis : Module.Basis (Fin 2) R (FrobeniusExt R h t) := sorry

theorem basis_zero : basis h t 0 = 1 := by sorry

theorem basis_one : basis h t 1 = gen h t := by sorry

/-- The Frobenius trace: the coefficient of `X` in the basis `1, X`. -/
noncomputable def trace : FrobeniusExt R h t →ₗ[R] R :=
  AdjoinRoot.lastCoeff (frobeniusPoly_monic h t)

theorem trace_one [Nontrivial R] : trace h t 1 = 0 := by sorry

theorem trace_gen [Nontrivial R] : trace h t (gen h t) = 1 := by sorry

/-- The trace pairing is perfect over every commutative ring (README §1.1), strengthening the
nondegeneracy `AdjoinRoot.isSymmetricFrobeniusFunctional_lastCoeff`. -/
theorem isPerfPair_trace :
    ((LinearMap.mul R (FrobeniusExt R h t)).compr₂ (trace h t)).IsPerfPair := by
  sorry

/-- The Frobenius coalgebra structure with counit the trace (README §1.1). -/
noncomputable instance coalgebra : Coalgebra R (FrobeniusExt R h t) := sorry

theorem counit_eq : (Coalgebra.counit : FrobeniusExt R h t →ₗ[R] R) = trace h t := by sorry

theorem comul_one :
    Coalgebra.comul (R := R) (1 : FrobeniusExt R h t) =
      1 ⊗ₜ gen h t + gen h t ⊗ₜ 1 - h • (1 ⊗ₜ[R] (1 : FrobeniusExt R h t)) := by
  sorry

theorem comul_gen :
    Coalgebra.comul (R := R) (gen h t) =
      gen h t ⊗ₜ gen h t + t • (1 ⊗ₜ[R] (1 : FrobeniusExt R h t)) := by
  sorry

instance isFrobenius : Coalgebra.IsFrobenius R (FrobeniusExt R h t) := sorry

/-- Change of variable `X ↦ X + a` (README §1.3): `A_{h,t} ≅ A_{h − 2a, t + ha − a²}`,
compatibly with the traces. -/
noncomputable def shiftAlgEquiv (a : R) :
    FrobeniusExt R h t ≃ₐ[R] FrobeniusExt R (h - 2 * a) (t + h * a - a ^ 2) := sorry

theorem trace_shiftAlgEquiv (a : R) (x : FrobeniusExt R h t) :
    trace _ _ (shiftAlgEquiv h t a x) = trace h t x := by
  sorry

/-- Base change of a rank-two Frobenius extension along `R → S` (README §1.2). -/
noncomputable def baseChangeCoalgEquiv (S : Type u) [CommRing S] [Algebra R S] :
    S ⊗[R] FrobeniusExt R h t ≃ₗc[S]
      FrobeniusExt S (algebraMap R S h) (algebraMap R S t) := sorry

open scoped TauCeti.Khovanov in
/-- At `h = t = 0` the extension is Tau Ceti's dual numbers with the Khovanov coalgebra
`TauCeti.Khovanov.coalgebra` (README §1.3). -/
noncomputable def dualNumberCoalgEquiv : FrobeniusExt R 0 0 ≃ₗc[R] DualNumber R := sorry

end FrobeniusExt

/-- The universal parameter ring `ℤ[h, t]` (README §1.2). -/
abbrev UniversalBase : Type := MvPolynomial (Fin 2) ℤ

/-- The universal rank-two Frobenius extension `ℤ[h, t][X]/(X² − hX − t)`. -/
abbrev UniversalExt : Type := FrobeniusExt UniversalBase (MvPolynomial.X 0) (MvPolynomial.X 1)

end Frobenius

/-! ## Layers 2–3: the equivariant complex and its invariance -/

section Complex

variable {R : Type u} [CommRing R] {n m : ℕ}

/-- The normalized Khovanov complex of a planar oriented PD-code with coefficients in the rank-two
Frobenius extension `A_{h,t}` over `R` (README §2.3): the cube of resolutions with vertex modules
the tensor powers of `A_{h,t}` over the circles, multiplication and comultiplication on the edges,
Tau Ceti's signed cube totalization and the normalization of KhovanovHomology. -/
noncomputable def frobeniusKhovanovComplex (D : OrientedPDCode n) (hD : D.toPDCode.IsPlanar)
    (h t : R) : CochainComplex (ModuleCat.{u} R) ℤ := sorry

/-- Its homology in cochain degree `i`. -/
noncomputable def frobeniusKhovanovHomology (D : OrientedPDCode n) (hD : D.toPDCode.IsPlanar)
    (h t : R) (i : ℤ) : ModuleCat.{u} R :=
  (frobeniusKhovanovComplex D hD h t).homology i

/-- **Reidemeister invariance** (README §3.4). -/
theorem nonempty_homotopyEquiv_frobeniusKhovanovComplex_of_reidemeisterEquiv
    {D : OrientedPDCode n} {D' : OrientedPDCode m} (hD : D.toPDCode.IsPlanar)
    (hD' : D'.toPDCode.IsPlanar) (hDD' : OrientedPDCode.ReidemeisterEquiv D D') (h t : R) :
    Nonempty (HomotopyEquiv (frobeniusKhovanovComplex D hD h t)
      (frobeniusKhovanovComplex D' hD' h t)) := by
  sorry

/-- **The ordinary theory** (README §2.5): at `h = t = 0` the homology in cochain degree `i` is the
direct sum over quantum degrees of Tau Ceti's `TauCeti.OrientedPDCode.khovanovHomology`. -/
theorem nonempty_frobeniusKhovanovHomology_zero_iso (D : OrientedPDCode n)
    (hD : D.toPDCode.IsPlanar) (i : ℤ) :
    Nonempty ((frobeniusKhovanovHomology D hD (0 : R) 0 i : Type u) ≃ₗ[R]
      DirectSum ℤ fun j ↦ (D.khovanovHomology hD R i j : Type u)) := by
  sorry

/-- **Lee's theorem** (README §5.4), in the split separable case: if `X² − hX − t = (X − α)(X − β)`
with `α − β` a unit, the total homology is free with a basis indexed by the orientations of the
link, an orientation being recorded by the set of components it reverses. -/
theorem nonempty_frobeniusKhovanovHomology_linearEquiv_orientations (D : OrientedPDCode n)
    (hD : D.toPDCode.IsPlanar) (α β : R) (hαβ : IsUnit (α - β)) :
    Nonempty ((DirectSum ℤ fun i ↦
        (frobeniusKhovanovHomology D hD (α + β) (-(α * β)) i : Type u)) ≃ₗ[R]
      ((D.Component → Bool) →₀ R)) := by
  sorry

end Complex

/-! ## Layer 7: Rasmussen's invariant -/

section Rasmussen

attribute [local instance] finrank_euclideanSpace_fin_succ_fact

/-- Rasmussen's invariant `s^F` of a planar oriented PD-code of a knot over a field `F`
(README §7.1): `s_min + 1`, for the quantum filtration on the homology of the Bar-Natan theory
`A_{1,0}` over `F`. -/
noncomputable def diagramRasmussenInvariant (F : Type u) [Field F] {n : ℕ} (D : OrientedPDCode n)
    (hD : D.toPDCode.IsPlanar) (hK : D.toPDCode.componentCount = 1) : ℤ := sorry

/-- Reidemeister invariance of the diagram invariant (README §7.2). -/
theorem diagramRasmussenInvariant_eq_of_reidemeisterEquiv (F : Type u) [Field F] {n m : ℕ}
    {D : OrientedPDCode n} {D' : OrientedPDCode m} (hD : D.toPDCode.IsPlanar)
    (hD' : D'.toPDCode.IsPlanar) (hK : D.toPDCode.componentCount = 1)
    (hK' : D'.toPDCode.componentCount = 1) (hDD' : OrientedPDCode.ReidemeisterEquiv D D') :
    diagramRasmussenInvariant F D hD hK = diagramRasmussenInvariant F D' hD' hK' := by
  sorry

/-- **Positive diagrams** (README §7.5): for a planar knot diagram with only positive crossings,
`s^F = n − O + 1`, where `O` is the number of Seifert circles. -/
theorem diagramRasmussenInvariant_of_positive (F : Type u) [Field F] {n : ℕ}
    (D : OrientedPDCode n) (hD : D.toPDCode.IsPlanar) (hK : D.toPDCode.componentCount = 1)
    (hpos : ∀ i, D.crossingSign i = 1) :
    diagramRasmussenInvariant F D hD hK =
      n - Nat.card (D.toPDCode.ResolvedCircle D.seifertState) + 1 := by
  sorry

/-- Tau Ceti's knots in `S³ ⊆ ℝ⁴`. -/
abbrev Knot : Type := SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)

/-- Rasmussen's invariant `s^F` of a knot in `S³` over a field `F` (README §7.2): the diagram
invariant of any planar PD-code presenting the knot through the affine chart. Rasmussen's original
invariant is `rasmussenInvariant ℚ`. -/
noncomputable def rasmussenInvariant (F : Type u) [Field F] (K : Knot) : ℤ := sorry

variable (F : Type u) [Field F]

theorem even_rasmussenInvariant (K : Knot) : Even (rasmussenInvariant F K) := by sorry

theorem rasmussenInvariant_unknot : rasmussenInvariant F unknot = 0 := by sorry

theorem rasmussenInvariant_mirror (K : Knot) :
    rasmussenInvariant F K.mirror = -rasmussenInvariant F K := by
  sorry

theorem rasmussenInvariant_reverse (K : Knot) :
    rasmussenInvariant F K.reverse = rasmussenInvariant F K := by
  sorry

/-- Additivity under connected sum (README §7.3). -/
theorem rasmussenInvariant_connectedSum {ι : ℂ →ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4)} {K₁ K₂ : Knot}
    (h₁ : SmoothCircleEmbedding.IsConnectedSumPosition ι K₁)
    (h₂ : SmoothCircleEmbedding.IsConnectedSumPosition ι K₂) :
    rasmussenInvariant F (SmoothCircleEmbedding.connectedSum K₁ K₂ h₁ h₂) =
      rasmussenInvariant F K₁ + rasmussenInvariant F K₂ := by
  sorry

/-- **The cobordism inequality** (README §7.4, Rasmussen, Theorem 1). -/
theorem natAbs_sub_rasmussenInvariant_le (K₀ K₁ : Knot) :
    (((rasmussenInvariant F K₀ - rasmussenInvariant F K₁).natAbs : ℕ) : ℕ∞) ≤
      2 * cobordismDistance K₀ K₁ := by
  sorry

theorem rasmussenInvariant_eq_of_concordant {K₀ K₁ : Knot}
    (h : SmoothEmbedding.Concordant K₀ K₁) :
    rasmussenInvariant F K₀ = rasmussenInvariant F K₁ := by
  sorry

/-- **The slice-genus bound** `|s(K)| ≤ 2 g_s(K)` (README §7.4). -/
theorem natAbs_rasmussenInvariant_le_sliceGenus (K : Knot) :
    (((rasmussenInvariant F K).natAbs : ℕ) : ℕ∞) ≤ 2 * sliceGenus K := by
  sorry

/-- The value on positive torus knots (README §7.5). -/
theorem rasmussenInvariant_torusKnot {p q : ℤ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hpq : IsCoprime p q) :
    rasmussenInvariant F (torusKnot p q hpq) = (p - 1) * (q - 1) := by
  sorry

/-- **The Milnor conjecture** (README §7.5; Kronheimer–Mrowka, and Rasmussen, Corollary 1):
`g_s(T(p, q)) = (p − 1)(q − 1)/2`. -/
theorem sliceGenus_torusKnot {p q : ℤ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hpq : IsCoprime p q) :
    sliceGenus (torusKnot p q hpq) = (((p - 1) * (q - 1) / 2).toNat : ℕ∞) := by
  sorry

end Rasmussen

end TauCetiRoadmap.EquivariantKhovanovHomology
