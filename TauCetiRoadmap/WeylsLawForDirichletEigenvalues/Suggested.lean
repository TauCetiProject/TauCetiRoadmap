import Mathlib
import TauCeti.Analysis.PDE.Spectrum.Mixed.MinMax
import TauCeti.Analysis.PDE.Spectrum.Box

/-!
# Weyl's law for Dirichlet eigenvalues: target signatures

This file is not the roadmap: `README.md` is the definitive specification. It states the
roadmap's definitions with real bodies and its theorems with `sorry`.

The eigenvalues are Tau Ceti's min–max values for `−Δ` (coefficients `(fun _ ↦ 1) 0 0`): the
Dirichlet eigenvalues `TauCeti.PDE.dirichletEigenvalue` on `H¹₀(Ω)`, and the mixed eigenvalues
`TauCeti.PDE.mixedEigenvalue` on `H¹_Γ(Ω)` (`TauCeti.W1pVanishingOn`), which are the Dirichlet
eigenvalues at `Γ = frontier Ω` (`TauCeti.PDE.mixedEigenvalue_frontier`) and the Neumann
eigenvalues at `Γ = ∅`. Boxes are `TauCeti.PDE.boxDomain`. The new definitions are the Dirichlet
and Neumann counting functions, the Weyl term and Euclidean tiles. Everything lives on
`EuclideanSpace ℝ (Fin (n + 1))` with Lebesgue measure `volume`, so the dimension is `d = n + 1`.
-/

open MeasureTheory TauCeti TauCeti.PDE TopologicalSpace Metric Filter Set
open scoped ENNReal NNReal InnerProductSpace Matrix Topology Pointwise

namespace TauCetiRoadmap.WeylsLawForDirichletEigenvalues

/-! ## Conventions: counting functions, the Weyl term and tiles -/

section Definitions

variable {n : ℕ}

/-- Conventions. **The Dirichlet counting function** `N_D(Ω, λ)`: the number of indices `k` with
`λ_k(Ω) ≤ λ`, eigenvalues counted with multiplicity, where `λ_k(Ω)` is Tau Ceti's
`dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k`. It is a meaningful count on bounded open
sets; on a set where infinitely many indices qualify, `Nat.card` gives `0`. -/
noncomputable def dirichletCount (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (lam : ℝ) : ℕ :=
  Nat.card {k : ℕ // dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k ≤ lam}

/-- Conventions. **The Neumann counting function** `N_N(Ω, λ)`: the number of indices `k` with
`μ_k(Ω) ≤ λ` for the min–max eigenvalues with no Dirichlet part (`Γ = ∅`). The roadmap uses it
on boxes only. -/
noncomputable def neumannCount (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (lam : ℝ) : ℕ :=
  Nat.card {k : ℕ // mixedEigenvalue volume Ω ∅ (fun _ ↦ 1) 0 0 k ≤ lam}

/-- Conventions. **The Weyl term** `W(V, λ) = ω_d V (√λ / 2π)^d` with `d = n + 1` and `ω_d` the
volume of the unit ball; for `λ ≥ 0` it is `(2π)^(−d) ω_d V λ^(d/2)`, and it is `0` for
`λ ≤ 0`. -/
noncomputable def weylTerm (n : ℕ) (V lam : ℝ) : ℝ :=
  volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) * V *
    (Real.sqrt lam / (2 * Real.pi)) ^ (n + 1)

/-- Conventions. **Euclidean tiles**: `Ω` tiles `ℝ^(n+1)` when the images of `Ω` under a sequence
of affine isometries are pairwise disjoint and cover `ℝ^(n+1)` up to a null set. -/
def IsEuclideanTile (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))) : Prop :=
  ∃ g : ℕ → (EuclideanSpace ℝ (Fin (n + 1)) ≃ᵃⁱ[ℝ] EuclideanSpace ℝ (Fin (n + 1))),
    Pairwise (fun i j => Disjoint (g i '' Ω) (g j '' Ω)) ∧ volume (⋃ i, g i '' Ω)ᶜ = 0

end Definitions

/-! ## Layer 1: rigid motions, dilations and bracketing from inside -/

section Layer1

variable {n : ℕ}

/-- 1.3 **Rigid motions** (first part). An affine isometry carrying `Ω` onto `Ω'` and `Γ` onto
`g '' Γ` preserves every min–max value; no hypothesis on `Ω` or `Γ`. -/
theorem mixedEigenvalue_image_affineIsometryEquiv
    (g : EuclideanSpace ℝ (Fin (n + 1)) ≃ᵃⁱ[ℝ] EuclideanSpace ℝ (Fin (n + 1)))
    (Ω Ω' : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : (Ω' : Set (EuclideanSpace ℝ (Fin (n + 1)))) = g '' Ω)
    (Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))) (k : ℕ) :
    mixedEigenvalue volume Ω' (g '' Γ) (fun _ ↦ 1) 0 0 k =
      mixedEigenvalue volume Ω Γ (fun _ ↦ 1) 0 0 k := by
  sorry

/-- 1.3 **Dilations** (second part). Dilating `Ω` and `Γ` by `t ≠ 0` divides every min–max value
by `t²`; no hypothesis on `Ω` or `Γ`. -/
theorem mixedEigenvalue_smul (t : ℝ) (ht : t ≠ 0)
    (Ω Ω' : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : (Ω' : Set (EuclideanSpace ℝ (Fin (n + 1)))) =
      t • (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))) (k : ℕ) :
    mixedEigenvalue volume Ω' (t • Γ) (fun _ ↦ 1) 0 0 k =
      mixedEigenvalue volume Ω Γ (fun _ ↦ 1) 0 0 k / t ^ 2 := by
  sorry

/-- 1.4 **Dirichlet bracketing from inside.** For finitely many pairwise disjoint open subsets
`Uᵢ` of a bounded open set `Ω`, `Σᵢ N_D(Uᵢ, λ) ≤ N_D(Ω, λ)` for every `λ`. -/
theorem sum_dirichletCount_le {ι : Type*} [Fintype ι]
    (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (U : ι → Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hU : ∀ i, (U i : Set (EuclideanSpace ℝ (Fin (n + 1)))) ⊆ Ω)
    (hd : Pairwise fun i j => Disjoint (U i : Set (EuclideanSpace ℝ (Fin (n + 1)))) (U j))
    (lam : ℝ) :
    ∑ i, dirichletCount (U i) lam ≤ dirichletCount Ω lam := by
  sorry

end Layer1

/-! ## Layer 2: boxes -/

section Layer2

variable {n : ℕ}

/-- 2.1 **The Dirichlet count of a box.** For `aᵢ < bᵢ`, `N_D` of the box `∏ (aᵢ, bᵢ)` at `λ` is
the number of `m ∈ ℕ^(n+1)` with every `mᵢ ≥ 1` and `Σ (π mᵢ / (bᵢ − aᵢ))² ≤ λ`. -/
theorem dirichletCount_boxDomain (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) (lam : ℝ) :
    dirichletCount (boxDomain a b) lam =
      Nat.card {m : Fin (n + 1) → ℕ //
        (∀ i, 1 ≤ m i) ∧ ∑ i, (Real.pi * m i / (b i - a i)) ^ 2 ≤ lam} := by
  sorry

/-- 2.2 **The Neumann eigenbasis of a box** (first part). For `aᵢ < bᵢ` the products of cosines
`∏ cos(π mᵢ (xᵢ − aᵢ)/(bᵢ − aᵢ))`, normalized, form an orthonormal basis of `L²` of the box, indexed
by `m ∈ ℕ^(n+1)`, of Neumann eigenfunctions in `W^{1,2}_∅` with eigenvalues
`Σ (π mᵢ / (bᵢ − aᵢ))²`. -/
theorem exists_hilbertBasis_neumann_boxDomain (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) :
    ∃ (basis : HilbertBasis (Fin (n + 1) → ℕ) ℝ
        (Lp ℝ 2 (volume.restrict (boxDomain a b : Set (EuclideanSpace ℝ (Fin (n + 1)))))))
      (u : (Fin (n + 1) → ℕ) → W1pVanishingOn volume (boxDomain a b) 2 ∅),
      (∀ m, W1p.value (u m : W1p volume (boxDomain a b) 2) = basis m) ∧
      (∀ m, (W1p.value (u m : W1p volume (boxDomain a b) 2) :
          EuclideanSpace ℝ (Fin (n + 1)) → ℝ) =ᵐ[volume.restrict (boxDomain a b : Set _)]
        fun x => (∏ i, Real.sqrt ((if m i = 0 then 1 else 2) / (b i - a i))) *
          ∏ i, Real.cos (Real.pi * m i * (x i - a i) / (b i - a i))) ∧
      ∀ (m : Fin (n + 1) → ℕ) (v : W1pVanishingOn volume (boxDomain a b) 2 ∅),
        energyFormH1 (fun _ ↦ 1) 0 0 (u m : W1p volume (boxDomain a b) 2)
            (v : W1p volume (boxDomain a b) 2) =
          (∑ i, (Real.pi * m i / (b i - a i)) ^ 2) *
            ⟪W1p.value (u m : W1p volume (boxDomain a b) 2),
              W1p.value (v : W1p volume (boxDomain a b) 2)⟫_ℝ := by
  sorry

/-- 2.2 **The Neumann count of a box** (second part). For `aᵢ < bᵢ`, `N_N` of the box at `λ` is
the number of `m ∈ ℕ^(n+1)` with `Σ (π mᵢ / (bᵢ − aᵢ))² ≤ λ`. -/
theorem neumannCount_boxDomain (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) (lam : ℝ) :
    neumannCount (boxDomain a b) lam =
      Nat.card {m : Fin (n + 1) → ℕ // ∑ i, (Real.pi * m i / (b i - a i)) ^ 2 ≤ lam} := by
  sorry

/-- 2.3 **Neumann bracketing from outside.** If finitely many pairwise disjoint open boxes cover
the open set `Ω` up to a null set, then `N_D(Ω, λ) ≤ Σᵢ N_N(Qᵢ, λ)` for every `λ`. -/
theorem dirichletCount_le_sum_neumannCount {ι : Type*} [Fintype ι]
    (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (a b : ι → Fin (n + 1) → ℝ)
    (hd : Pairwise fun i j =>
      Disjoint (boxDomain (a i) (b i) : Set (EuclideanSpace ℝ (Fin (n + 1))))
        (boxDomain (a j) (b j)))
    (hcov : volume ((Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))) \
      ⋃ i, (boxDomain (a i) (b i) : Set (EuclideanSpace ℝ (Fin (n + 1))))) = 0)
    (lam : ℝ) :
    dirichletCount Ω lam ≤ ∑ i, neumannCount (boxDomain (a i) (b i)) lam := by
  sorry

/-- 2.4 **Pólya's inequalities for boxes.** For `aᵢ < bᵢ` and every real `λ`,
`N_D(Q, λ) ≤ W(|Q|, λ) ≤ N_N(Q, λ)` with `|Q| = ∏ (bᵢ − aᵢ)`. -/
theorem dirichletCount_le_weylTerm_le_neumannCount (a b : Fin (n + 1) → ℝ)
    (hab : ∀ i, a i < b i) (lam : ℝ) :
    (dirichletCount (boxDomain a b) lam : ℝ) ≤ weylTerm n (∏ i, (b i - a i)) lam ∧
      weylTerm n (∏ i, (b i - a i)) lam ≤ neumannCount (boxDomain a b) lam := by
  sorry

/-- 2.5 **Weyl's law for boxes.** For `aᵢ < bᵢ`, both `N_D(Q, λ)` and `N_N(Q, λ)` divided by
`λ^(d/2)` tend to `ω_d |Q| / (2π)^d` as `λ → ∞`. -/
theorem tendsto_count_boxDomain (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) :
    Tendsto (fun lam : ℝ => (dirichletCount (boxDomain a b) lam : ℝ) / Real.sqrt lam ^ (n + 1))
        atTop (𝓝 (volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) *
          (∏ i, (b i - a i)) / (2 * Real.pi) ^ (n + 1))) ∧
      Tendsto (fun lam : ℝ => (neumannCount (boxDomain a b) lam : ℝ) / Real.sqrt lam ^ (n + 1))
        atTop (𝓝 (volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) *
          (∏ i, (b i - a i)) / (2 * Real.pi) ^ (n + 1))) := by
  sorry

end Layer2

/-! ## Layer 3: Weyl's law and Pólya's inequality for tiles -/

section Layer3

variable {n : ℕ}

/-- 3.1 **Weyl's law, counting form.** For a bounded open `Ω ⊆ ℝ^d` whose frontier is Lebesgue
null, `N_D(Ω, λ) / λ^(d/2) → ω_d |Ω| / (2π)^d` as `λ → ∞`. -/
theorem tendsto_dirichletCount (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hfr : volume (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) = 0) :
    Tendsto (fun lam : ℝ => (dirichletCount Ω lam : ℝ) / Real.sqrt lam ^ (n + 1)) atTop
      (𝓝 (volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) *
        volume.real (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))) / (2 * Real.pi) ^ (n + 1))) := by
  sorry

/-- 3.2 **Weyl's law, eigenvalue form.** For a nonempty bounded open `Ω ⊆ ℝ^d` whose frontier is
Lebesgue null, `λₖ / (k + 1)^(2/d) → 4π² / (ω_d |Ω|)^(2/d)`, with `λₖ` indexed from `0`. -/
theorem tendsto_dirichletEigenvalue (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hne : (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))).Nonempty)
    (hfr : volume (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) = 0) :
    Tendsto (fun k : ℕ =>
        dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k /
          ((k : ℝ) + 1) ^ (2 / ((n : ℝ) + 1))) atTop
      (𝓝 (4 * Real.pi ^ 2 / (volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) *
        volume.real (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) ^ (2 / ((n : ℝ) + 1)))) := by
  sorry

/-- 3.3 **Pólya's inequality for tiles.** If a bounded open `Ω ⊆ ℝ^d` tiles `ℝ^d`, then
`N_D(Ω, λ) ≤ W(|Ω|, λ)` for every real `λ`, and `λₖ ≥ 4π² ((k + 1) / (ω_d |Ω|))^(2/d)` for every
`k`, with `λₖ` indexed from `0`. -/
theorem dirichletCount_le_weylTerm_of_isEuclideanTile
    (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (htile : IsEuclideanTile (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) :
    (∀ lam : ℝ, (dirichletCount Ω lam : ℝ) ≤
        weylTerm n (volume.real (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) lam) ∧
      ∀ k : ℕ, 4 * Real.pi ^ 2 * (((k : ℝ) + 1) /
          (volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) *
            volume.real (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))) ^ (2 / ((n : ℝ) + 1)) ≤
        dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k := by
  sorry

end Layer3

end TauCetiRoadmap.WeylsLawForDirichletEigenvalues
