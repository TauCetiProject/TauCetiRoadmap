module

public import Mathlib
public import TauCeti.AlgebraicTopology.Cohomology.Cup.Pairing

/-!
# Bauer–Furuta invariants and Furuta's 10/8 inequality: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib,
those targets of the roadmap that are statable there, each with `sorry`: the properness of a
Fredholm map with compact perturbation and the boundedness property (README 1.1), Kuiper's
theorem (README 1.5), and the two theorems on equivariant maps of representation spheres from
which the inequalities follow, in the cases that need no degree of a map of spheres (README 3.1
with `a = 0`, and README 4.3).

The two theorems on four-manifolds are stated at the end of the file (README 3.2 and 4.4),
against Tau Ceti's homological orientations and its cup pairing
`TauCeti.HomologicalOrientation.cupPairing` on integral singular cohomology, which for the
identity map of a closed oriented four-manifold and degree two is the intersection form. The
pinned libraries have no spin structure on a manifold and no signature of a manifold, so the
statements use two substitutes, each documented at its declaration: the vanishing of the cup
square `H²(M; 𝔽₂) → H⁴(M; 𝔽₂)` for the existence of a spin structure, and a pair of definite
subgroups of complementary rank for the numbers `b⁺` and `b⁻`.

The stable cohomotopy sets, the monopole map and the Bauer–Furuta invariant are specified in
`README.md` only: the pinned libraries have no Sobolev spaces of sections of a bundle and no
Spinᶜ structures.

Representation spheres are `OnePoint V`, with base point `∞`. A map of one-point
compactifications is equivariant for `σ` on the source and `τ` on the target when it carries
`σ x` to the image under `OnePoint.map τ` of the value at `x`.
-/

@[expose] public section

namespace TauCetiRoadmap.BauerFurutaInvariants

open scoped Quaternion
open OnePoint

/-! ## Layer 1: Fredholm maps with compact perturbation -/

/-- A Fredholm map with compact perturbation and the boundedness property is proper
(README 1.1). The perturbation `c` is continuous and maps bounded sets to relatively compact
sets; the boundedness property says that preimages of bounded sets are bounded. -/
theorem isProperMap_add_of_isFredholm {H' H : Type*}
    [NormedAddCommGroup H'] [InnerProductSpace ℝ H'] [CompleteSpace H']
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (l : H' →L[ℝ] H) (hl : l.IsFredholm) (c : H' → H) (hc : Continuous c)
    (hcompact : ∀ s : Set H', Bornology.IsBounded s → IsCompact (closure (c '' s)))
    (hbounded : ∀ s : Set H, Bornology.IsBounded s →
      Bornology.IsBounded ((fun x => l x + c x) ⁻¹' s)) :
    IsProperMap fun x => l x + c x := by
  sorry

/-- Kuiper's theorem (README 1.5): the unitary group of an infinite-dimensional separable complex
Hilbert space is contractible in the norm topology. -/
theorem contractibleSpace_unitary {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H] (hH : ¬ FiniteDimensional ℂ H) :
    ContractibleSpace (unitary (H →L[ℂ] H)) := by
  sorry

/-- Kuiper's theorem for a real Hilbert space (README 1.5). -/
theorem contractibleSpace_unitary_real {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [CompleteSpace H] [TopologicalSpace.SeparableSpace H]
    (hH : ¬ FiniteDimensional ℝ H) :
    ContractibleSpace (unitary (H →L[ℝ] H)) := by
  sorry

/-! ## Layer 3: circle-equivariant maps -/

/-- A pointed map of one-point compactifications of `ℂ^m` and `ℂ^n` which is equivariant for
multiplication by unit complex numbers and sends `0` to `0` exists only for `m ≤ n`
(README 3.1 with `a = 0`). -/
theorem le_of_circle_equivariant {m n : ℕ}
    (f : OnePoint (EuclideanSpace ℂ (Fin m)) → OnePoint (EuclideanSpace ℂ (Fin n)))
    (hf : Continuous f) (hinfty : f ∞ = ∞)
    (hzero : f ((0 : EuclideanSpace ℂ (Fin m)) : OnePoint _) =
      ((0 : EuclideanSpace ℂ (Fin n)) : OnePoint _))
    (hequiv : ∀ (z : Circle) (v : EuclideanSpace ℂ (Fin m)),
      f (((z : ℂ) • v : EuclideanSpace ℂ (Fin m)) : OnePoint _) =
        OnePoint.map (fun w : EuclideanSpace ℂ (Fin n) => (z : ℂ) • w) (f v)) :
    m ≤ n := by
  sorry

/-! ## Layer 4: `Pin(2)`-equivariant maps -/

/-- The action of a unit quaternion `u` on `ℝ̃^a ⊕ ℍ^m` (README Conventions): left multiplication
on the quaternionic coordinates, and the sign `ε` on the real coordinates, where `ε = 1` for
`u` in the circle and `ε = -1` for `u` in `j · S¹`. -/
def pinAct {a m : ℕ} (ε : ℝ) (u : ℍ[ℝ]) (p : (Fin a → ℝ) × (Fin m → ℍ[ℝ])) :
    (Fin a → ℝ) × (Fin m → ℍ[ℝ]) :=
  (ε • p.1, fun i => u * p.2 i)

/-- Furuta's theorem on `Pin(2)`-equivariant maps of representation spheres (README 4.3): a
pointed map `(ℝ̃^a ⊕ ℍ^m)⁺ → (ℝ̃^(a+b) ⊕ ℍ^n)⁺` with `b ≥ 1` which sends `0` to `0` and is
equivariant for the circle `cos θ + i sin θ` and for `j` satisfies `2 (m - n) + 1 ≤ b`. -/
theorem two_mul_add_one_le_of_pin_equivariant {a b m n : ℕ} (hb : 1 ≤ b)
    (f : OnePoint ((Fin a → ℝ) × (Fin m → ℍ[ℝ])) →
      OnePoint ((Fin (a + b) → ℝ) × (Fin n → ℍ[ℝ])))
    (hf : Continuous f) (hinfty : f ∞ = ∞)
    (hzero : f ((0 : (Fin a → ℝ) × (Fin m → ℍ[ℝ])) : OnePoint _) =
      ((0 : (Fin (a + b) → ℝ) × (Fin n → ℍ[ℝ])) : OnePoint _))
    (hcircle : ∀ (θ : ℝ) (p : (Fin a → ℝ) × (Fin m → ℍ[ℝ])),
      f (pinAct 1 ⟨Real.cos θ, Real.sin θ, 0, 0⟩ p : OnePoint _) =
        OnePoint.map (pinAct 1 ⟨Real.cos θ, Real.sin θ, 0, 0⟩) (f p))
    (hj : ∀ p : (Fin a → ℝ) × (Fin m → ℍ[ℝ]),
      f (pinAct (-1) ⟨0, 0, 1, 0⟩ p : OnePoint _) =
        OnePoint.map (pinAct (-1) ⟨0, 0, 1, 0⟩) (f p)) :
    2 * m + 1 ≤ 2 * n + b := by
  sorry

/-! ## The theorems on four-manifolds -/

section FourManifolds

open CategoryTheory MonoidalCategory Module
open scoped Manifold

variable (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ((⊤ : ℕ∞) : WithTop ℕ∞) M]

/-- The intersection form of a closed oriented four-manifold on `H²(M; ℤ)`,
`(x, y) ↦ ⟨x ⌣ y, [M]⟩`, for the fundamental class of the homological orientation `o`. Torsion
classes lie in its radical. -/
noncomputable abbrev intersectionForm
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4) :
    LinearMap.BilinForm ℤ ((TopCat.of M).integralCohomology 2) :=
  o.cupPairing (finrank_euclideanSpace_fin (𝕜 := ℝ) (n := 4)) (ContinuousMap.id M) 2 rfl

/-- **Characteristic elements of a definite four-manifold** (README 3.2). Let `M` be a closed
connected oriented smooth four-manifold whose intersection form is negative semidefinite on
`H²(M; ℤ)`, that is `b⁺(M) = 0`, with no hypothesis on the fundamental group. Then every
characteristic element `κ`, one with `κ·x ≡ x·x (mod 2)` for all `x`, satisfies
`κ·κ + b₂(M) ≤ 0`. Here `b₂(M)` is the rank of `H²(M; ℤ)`. -/
theorem intersectionForm_self_add_finrank_le_zero
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4)
    (hneg : ∀ x, intersectionForm M o x x ≤ 0)
    (κ : (TopCat.of M).integralCohomology 2)
    (hκ : ∀ x, Even (intersectionForm M o κ x - intersectionForm M o x x)) :
    intersectionForm M o κ κ + (finrank ℤ ((TopCat.of M).integralCohomology 2) : ℤ) ≤ 0 := by
  sorry

/-- **Furuta's theorem** (README 4.4, statement 3). Let `M` be a closed connected oriented
smooth four-manifold, with no hypothesis on the fundamental group or on `b₁`.

* `hspin` says that the cup square `H²(M; 𝔽₂) → H⁴(M; 𝔽₂)` vanishes. By Wu's formula
  `x ⌣ x = v₂ ⌣ x`, Poincaré duality with coefficients in `𝔽₂` and `v₂ = w₂` for an oriented
  four-manifold, this holds exactly when `w₂(M) = 0`, that is, when `M` admits a spin structure.
* `P` and `N` are subgroups of `H²(M; ℤ)` on which the intersection form is positive,
  respectively negative, definite, and whose ranks add up to the rank `b₂` of `H²(M; ℤ)`. Then
  `rank P = b⁺`, `rank N = b⁻` and `rank P − rank N` is the signature `σ`.

If `b₂ ≠ 0`, then `4 b₂ ≥ 5 |σ| + 8`. -/
theorem five_mul_abs_signature_add_eight_le
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4)
    (hspin : ∀ w : (TopCat.of M).singularCohomology (𝟙_ (ModuleCat.{0} (ZMod 2))) (ZMod 2)
        (𝟙_ (ModuleCat.{0} (ZMod 2))) 2,
      (TopCat.of M).singularCup (ZMod 2) (λ_ _).inv (λ_ _).hom 2 2 4 rfl w w = 0)
    (P N : Submodule ℤ ((TopCat.of M).integralCohomology 2))
    (hP : ∀ x ∈ P, x ≠ 0 → 0 < intersectionForm M o x x)
    (hN : ∀ x ∈ N, x ≠ 0 → intersectionForm M o x x < 0)
    (hPN : finrank ℤ P + finrank ℤ N = finrank ℤ ((TopCat.of M).integralCohomology 2))
    (hb : finrank ℤ ((TopCat.of M).integralCohomology 2) ≠ 0) :
    5 * |(finrank ℤ P : ℤ) - (finrank ℤ N : ℤ)| + 8 ≤
      4 * (finrank ℤ ((TopCat.of M).integralCohomology 2) : ℤ) := by
  sorry

end FourManifolds

end TauCetiRoadmap.BauerFurutaInvariants
