import Mathlib

/-!
# Periodic points of hyperbolic toral automorphisms: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems against
the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions their statements
need.

`toralEndomorphism` is copied verbatim from ClassicalErgodicTheory §0.3, which owns it.
-/

noncomputable section

open Matrix Filter Topology Function

namespace TauCetiRoadmap.PeriodicPointsOfHyperbolicToralAutomorphisms

/-! ## Layer 0: Toral endomorphisms and their invariants -/

section Layer0

/-- 0.1: the endomorphism of the torus `ℝ^d / ℤ^d` induced by an integer matrix,
`(A x)ᵢ = ∑ⱼ Aᵢⱼ xⱼ` (copied verbatim from ClassicalErgodicTheory §0.3). -/
def toralEndomorphism {d : ℕ} (A : Matrix (Fin d) (Fin d) ℤ) :
    UnitAddTorus (Fin d) → UnitAddTorus (Fin d) :=
  fun x i => ∑ j, A i j • x j

/-- 0.2: an integer matrix is hyperbolic when none of its complex eigenvalues, the roots of its
characteristic polynomial over `ℂ`, has modulus `1`. -/
def IsHyperbolic {d : ℕ} (A : Matrix (Fin d) (Fin d) ℤ) : Prop :=
  ∀ z ∈ (A.map (Int.castRingHom ℂ)).charpoly.roots, ‖z‖ ≠ 1

/-- 0.4: the dynamical zeta function `exp (∑_{m ≥ 1} N_m t^m / m)` of a self-map, as a formal
power series over `ℚ`, where `N_m` is the number of fixed points of the `m`-th iterate (`0` when
there are infinitely many). The coefficient at `m = 0` is `N_0 / 0 = 0`, so the substitution
into the exponential series is the composition of formal power series. -/
def artinMazurZeta {X : Type*} (f : X → X) : PowerSeries ℚ :=
  (PowerSeries.exp ℚ).subst
    (PowerSeries.mk fun m => (Nat.card (fixedPoints f^[m]) : ℚ) / m)

/-- 0.5: the points homoclinic to `0`: those whose forward orbits under `toralEndomorphism A` and
under `toralEndomorphism A⁻¹` both converge to `0`. -/
def homoclinicSet {d : ℕ} (A : Matrix (Fin d) (Fin d) ℤ) : Set (UnitAddTorus (Fin d)) :=
  {x | Tendsto (fun k : ℕ => (toralEndomorphism A)^[k] x) atTop (𝓝 0) ∧
    Tendsto (fun k : ℕ => (toralEndomorphism A⁻¹)^[k] x) atTop (𝓝 0)}

end Layer0

/-! ## Layer 1: Fixed points of the iterates -/

section Layer1

variable {d : ℕ}

/-- 1.3: if `det A = ±1` and no positive power of `A` has eigenvalue `1`, the periodic points of
`toralEndomorphism A` are exactly the points of finite order, the points with rational
coordinates. -/
theorem mem_periodicPts_iff_isOfFinAddOrder (A : Matrix (Fin d) (Fin d) ℤ)
    (hdet : IsUnit A.det) (hA : ∀ m : ℕ, 0 < m → (A ^ m - 1).det ≠ 0)
    (x : UnitAddTorus (Fin d)) :
    x ∈ periodicPts (toralEndomorphism A) ↔ IsOfFinAddOrder x := by
  sorry

end Layer1

/-! ## Layer 2: Growth and the zeta function -/

section Layer2

/-- 2.1: for a hyperbolic integer matrix `A`, `(1/m) log #Fix (f_A^m)` tends to the logarithmic
Mahler measure of the characteristic polynomial of `A`, the sum of `log |λ|` over the eigenvalues
of `A` of modulus greater than `1`. -/
theorem tendsto_log_natCard_fixedPoints {d : ℕ} (A : Matrix (Fin d) (Fin d) ℤ)
    (hA : IsHyperbolic A) :
    Tendsto (fun m : ℕ => Real.log (Nat.card (fixedPoints (toralEndomorphism A)^[m])) / m)
      atTop (𝓝 (A.map (Int.castRingHom ℂ)).charpoly.logMahlerMeasure) := by
  sorry

/-- 2.2: for a hyperbolic `A ∈ GL(2, ℤ)` with trace `τ`, determinant `δ` and `σ = sign τ`, the
dynamical zeta function of `toralEndomorphism A` is the rational function
`(1 - σ t) (1 - σ δ t) / (1 - |τ| t + δ t²)`. -/
theorem artinMazurZeta_toralEndomorphism_mul {A : Matrix (Fin 2) (Fin 2) ℤ}
    (hdet : IsUnit A.det) (hA : IsHyperbolic A) :
    artinMazurZeta (toralEndomorphism A) *
        (1 - PowerSeries.C ((|A.trace| : ℤ) : ℚ) * PowerSeries.X +
          PowerSeries.C ((A.det : ℤ) : ℚ) * PowerSeries.X ^ 2) =
      (1 - PowerSeries.C ((A.trace.sign : ℤ) : ℚ) * PowerSeries.X) *
        (1 - PowerSeries.C ((A.trace.sign * A.det : ℤ) : ℚ) * PowerSeries.X) := by
  sorry

end Layer2

/-! ## Layer 3: Points of least period `m` -/

section Layer3

/-- 3.1: if `m ≥ 1` and `det (A ^ k - 1) ≠ 0` for every divisor `k` of `m`, the number of points
of least period `m` of `toralEndomorphism A` is `∑_{k ∣ m} μ(m/k) |det (A ^ k - 1)|`, and `m`
divides this sum. -/
theorem natCard_minimalPeriod_eq_sum_moebius {d : ℕ} (A : Matrix (Fin d) (Fin d) ℤ) {m : ℕ}
    (hm : m ≠ 0) (h : ∀ k ∈ m.divisors, (A ^ k - 1).det ≠ 0) :
    (Nat.card {x | minimalPeriod (toralEndomorphism A) x = m} : ℤ) =
        (∑ k ∈ m.divisors, ArithmeticFunction.moebius (m / k) * |(A ^ k - 1).det|) ∧
      (m : ℤ) ∣ (∑ k ∈ m.divisors, ArithmeticFunction.moebius (m / k) * |(A ^ k - 1).det|) := by
  sorry

end Layer3

/-! ## Layer 4: Homoclinic points and topological rigidity -/

section Layer4

variable {d : ℕ}

/-- 4.1: for a hyperbolic `A` with `det A = ±1`, the points homoclinic to `0` form a subgroup
isomorphic to `ℤ^d`: the range of an injective additive map from `ℤ^d`. -/
theorem exists_injective_addMonoidHom_range_eq_homoclinicSet (A : Matrix (Fin d) (Fin d) ℤ)
    (hdet : IsUnit A.det) (hA : IsHyperbolic A) :
    ∃ φ : (Fin d → ℤ) →+ UnitAddTorus (Fin d),
      Injective φ ∧ Set.range φ = homoclinicSet A := by
  sorry

/-- 4.2: a homeomorphism `h` of the torus with `h ∘ f_A = f_B ∘ h`, where `B` is hyperbolic with
`det B ≠ 0`, is affine: `h x = f_C x + h 0` for an integer matrix `C` with `det C = ±1` and
`C A = B C`. -/
theorem exists_eq_toralEndomorphism_add_of_comp_eq {A B : Matrix (Fin d) (Fin d) ℤ}
    (hB : B.det ≠ 0) (hBh : IsHyperbolic B)
    (h : UnitAddTorus (Fin d) ≃ₜ UnitAddTorus (Fin d))
    (hconj : h ∘ toralEndomorphism A = toralEndomorphism B ∘ h) :
    ∃ C : Matrix (Fin d) (Fin d) ℤ, IsUnit C.det ∧ C * A = B * C ∧
      ∀ x, h x = toralEndomorphism C x + h 0 := by
  sorry

end Layer4

end TauCetiRoadmap.PeriodicPointsOfHyperbolicToralAutomorphisms
