import Mathlib
import TauCeti.Analysis.PDE.Spectrum.Basic

/-!
# Weyl's law for Dirichlet eigenvalues: target signatures

This file is not the roadmap: `README.md` is the definitive specification. It states the
roadmap's definitions with real bodies and its theorems with `sorry`.

The space `W^{1,2}_Γ(Ω)` and the min–max eigenvalues `mixedEigenvalue` are copied verbatim from
the PDE roadmap (§1.8 and §4.6): at `Γ = frontier Ω` they are the Dirichlet eigenvalues of `−Δ`
and at `Γ = ∅` the Neumann eigenvalues. The new definitions are the open box, the Dirichlet and
Neumann counting functions, the Weyl term and Euclidean tiles. Everything lives on
`EuclideanSpace ℝ (Fin (n + 1))` with Lebesgue measure `volume`, so the dimension is `d = n + 1`.
-/

open MeasureTheory TauCeti TauCeti.PDE TopologicalSpace Metric Filter Set
open scoped ENNReal NNReal InnerProductSpace Matrix Topology Pointwise

namespace TauCetiRoadmap.WeylsLawForDirichletEigenvalues

/-! ## Conventions: definitions copied from the PDE roadmap -/

section CopiedFromPDE

open scoped ContDiff

variable {n : ℕ} {mu : Measure (EuclideanSpace ℝ (Fin (n + 1)))} [mu.IsAddHaarMeasure]
  {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- Conventions. **`W^{1,p}_Γ(Ω)`**: the `W^{1,p}(Ω)`-closure of the restrictions to `Ω` of the
smooth compactly supported functions on `ℝ^(n+1)` whose support stays away from `closure Γ`
(copied verbatim from the PDE roadmap, §1.8). -/
noncomputable def w1pVanishingOnSubmodule (mu : Measure (EuclideanSpace ℝ (Fin (n + 1))))
    [mu.IsAddHaarMeasure] (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (p : ℝ≥0∞)
    [Fact (1 ≤ p)] (Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))) :
    ClosedSubmodule ℝ (W1p mu Ω p) :=
  Submodule.closure
    { carrier := {u | ∃ φ : EuclideanSpace ℝ (Fin (n + 1)) → ℝ, ContDiff ℝ ∞ φ ∧
        HasCompactSupport φ ∧ Disjoint (tsupport φ) (closure Γ) ∧
        (W1p.value u : EuclideanSpace ℝ (Fin (n + 1)) → ℝ) =ᵐ[mu.restrict Ω] φ}
      zero_mem' := ⟨0, contDiff_const, HasCompactSupport.zero, by simp, by
        rw [show W1p.value (0 : W1p mu Ω p) = 0 by
          simpa using map_zero (W1p.valueL (mu := mu) (Omega := Ω) (p := p))]
        exact Lp.coeFn_zero ..⟩
      add_mem' := by
        rintro u v ⟨φ, hφ, hφc, hφd, hφu⟩ ⟨ψ, hψ, hψc, hψd, hψv⟩
        exact ⟨φ + ψ, hφ.add hψ, hφc.add hψc,
          (disjoint_union_left.2 ⟨hφd, hψd⟩).mono_left (tsupport_add φ ψ),
          (W1p.value_add_ae u v).trans (hφu.add hψv)⟩
      smul_mem' := by
        rintro c u ⟨φ, hφ, hφc, hφd, hφu⟩
        exact ⟨c • φ, contDiff_const.smul hφ, hφc.smul_left,
          hφd.mono_left (tsupport_smul_subset_right (fun _ ↦ c) φ),
          (W1p.value_smul_ae c u).trans (hφu.const_smul c)⟩ }

/-- Conventions. **The `k`-th min–max eigenvalue of `−Δ` with Dirichlet condition on `Γ`**,
indexed from `0`: the infimum of the `C` for which some subspace of `W^{1,2}_Γ(Ω)` whose values
span a subspace of `L²(Ω)` of dimension at least `k + 1` satisfies `∫ |∇v|² ≤ C ∫ v²` on it
(copied verbatim from the PDE roadmap, §4.6). -/
noncomputable def mixedEigenvalue (mu : Measure (EuclideanSpace ℝ (Fin (n + 1))))
    [mu.IsAddHaarMeasure] (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))) (k : ℕ) : ℝ :=
  sInf {C : ℝ | ∃ W : Submodule ℝ (w1pVanishingOnSubmodule mu Ω 2 Γ),
    k + 1 ≤ Module.finrank ℝ (W.map ((W1p.valueL (mu := mu) (Omega := Ω) (p := 2)).toLinearMap ∘ₗ
      (w1pVanishingOnSubmodule mu Ω 2 Γ).toSubmodule.subtype)) ∧
      ∀ v ∈ W, energyFormH1 (fun _ ↦ 1) 0 0 (v : W1p mu Ω 2) (v : W1p mu Ω 2) ≤
        C * ‖W1p.value (v : W1p mu Ω 2)‖ ^ 2}

end CopiedFromPDE

/-! ## Conventions: boxes, counting functions, the Weyl term and tiles -/

section Definitions

variable {n : ℕ}

/-- Conventions. **The open box** `∏ᵢ (aᵢ, bᵢ)` in `ℝ^(n+1)`; it is empty when some
`bᵢ ≤ aᵢ`. -/
def openBox (a b : Fin (n + 1) → ℝ) : Opens (EuclideanSpace ℝ (Fin (n + 1))) :=
  ⟨{x | ∀ i, a i < x i ∧ x i < b i}, by
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun i =>
      (isOpen_lt continuous_const (continuous_apply i |>.comp (PiLp.continuous_ofLp 2 _))).inter
        (isOpen_lt (continuous_apply i |>.comp (PiLp.continuous_ofLp 2 _)) continuous_const)⟩

/-- Conventions. **The Dirichlet counting function** `N_D(Ω, λ)`: the number of indices `k` with
`λ_k(Ω) ≤ λ`, eigenvalues counted with multiplicity. It is a meaningful count on bounded open
sets; on a set where infinitely many indices qualify, `Nat.card` gives `0`. -/
noncomputable def dirichletCount (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (lam : ℝ) : ℕ :=
  Nat.card {k : ℕ // mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    k ≤ lam}

/-- Conventions. **The Neumann counting function** `N_N(Ω, λ)`: the number of indices `k` with
`μ_k(Ω) ≤ λ` for the min–max eigenvalues with no Dirichlet part (`Γ = ∅`). The roadmap uses it
on boxes only. -/
noncomputable def neumannCount (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (lam : ℝ) : ℕ :=
  Nat.card {k : ℕ // mixedEigenvalue volume Ω ∅ k ≤ lam}

/-- Conventions. **The Weyl term** `W(V, λ) = ω_d V (√λ / 2π)^d` with `d = n + 1` and `ω_d` the
volume of the unit ball; for `λ ≥ 0` it is `(2π)^(−d) ω_d V λ^(d/2)`, and it is `0` for
`λ ≤ 0`. -/
noncomputable def weylTerm (n : ℕ) (V lam : ℝ) : ℝ :=
  volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) * V *
    (Real.sqrt lam / (2 * Real.pi)) ^ (n + 1)

/-- Conventions. **Euclidean tiles**: `Ω` tiles `ℝ^(n+1)` when countably many images of `Ω` under
affine isometries are pairwise disjoint and cover `ℝ^(n+1)` up to a null set. -/
def IsEuclideanTile (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))) : Prop :=
  ∃ g : ℕ → (EuclideanSpace ℝ (Fin (n + 1)) ≃ᵃⁱ[ℝ] EuclideanSpace ℝ (Fin (n + 1))),
    Pairwise (fun i j => Disjoint (g i '' Ω) (g j '' Ω)) ∧ volume (⋃ i, g i '' Ω)ᶜ = 0

end Definitions

/-! ## Layer 1: the Dirichlet min–max eigenvalues on arbitrary bounded open sets -/

section Layer1

variable {n : ℕ}

/-- 1.1 **The Dirichlet eigenbasis in min–max order.** On every nonempty bounded open set, with
no regularity of the boundary, there is an orthonormal basis `(eₖ)` of `L²(Ω)` whose members are
values of `uₖ ∈ H¹₀(Ω)` with `∫ ∇uₖ · ∇v = λₖ ∫ uₖ v` for every `v ∈ H¹₀(Ω)`, where `λₖ` is the
`k`-th min–max value at `Γ = frontier Ω`. -/
theorem exists_hilbertBasis_dirichlet (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hne : (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))).Nonempty) :
    ∃ (basis : HilbertBasis ℕ ℝ
        (Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))))
      (u : ℕ → W1p0 volume Ω 2),
      (∀ k, W1p.value (u k : W1p volume Ω 2) = basis k) ∧
      ∀ (k : ℕ) (v : W1p0 volume Ω 2),
        energyFormH1 (fun _ ↦ 1) 0 0 (u k : W1p volume Ω 2) (v : W1p volume Ω 2) =
          mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) k *
            ⟪W1p.value (u k : W1p volume Ω 2), W1p.value (v : W1p volume Ω 2)⟫_ℝ := by
  sorry

/-- 1.2 **The Dirichlet spectrum in min–max form.** On every nonempty bounded open set the
Dirichlet min–max values are positive, nondecreasing and tend to infinity, they are exactly the
Dirichlet eigenvalues of `−Δ`, and each is attained as a least element of its defining set. -/
theorem dirichlet_minMax_spectrum (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hne : (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))).Nonempty) :
    0 < mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) 0 ∧
      Monotone (mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))) ∧
      Tendsto (mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))))
        atTop atTop ∧
      (∀ kappa : ℝ, IsDirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 kappa ↔
        ∃ k, mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) k =
          kappa) ∧
      ∀ k : ℕ, IsLeast {C : ℝ | ∃ W : Submodule ℝ (w1pVanishingOnSubmodule volume Ω 2
          (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))),
        k + 1 ≤ Module.finrank ℝ (W.map
          ((W1p.valueL (mu := volume) (Omega := Ω) (p := 2)).toLinearMap ∘ₗ
            (w1pVanishingOnSubmodule volume Ω 2
              (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))).toSubmodule.subtype)) ∧
          ∀ v ∈ W, energyFormH1 (fun _ ↦ 1) 0 0 (v : W1p volume Ω 2) (v : W1p volume Ω 2) ≤
            C * ‖W1p.value (v : W1p volume Ω 2)‖ ^ 2}
        (mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) k) := by
  sorry

/-- 1.3 **Rigid motions** (first part). An affine isometry carrying `Ω` onto `Ω'` and `Γ` onto
`g '' Γ` preserves every min–max value; no hypothesis on `Ω` or `Γ`. -/
theorem mixedEigenvalue_image_affineIsometryEquiv
    (g : EuclideanSpace ℝ (Fin (n + 1)) ≃ᵃⁱ[ℝ] EuclideanSpace ℝ (Fin (n + 1)))
    (Ω Ω' : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : (Ω' : Set (EuclideanSpace ℝ (Fin (n + 1)))) = g '' Ω)
    (Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))) (k : ℕ) :
    mixedEigenvalue volume Ω' (g '' Γ) k = mixedEigenvalue volume Ω Γ k := by
  sorry

/-- 1.3 **Dilations** (second part). Dilating `Ω` and `Γ` by `t ≠ 0` divides every min–max value
by `t²`; no hypothesis on `Ω` or `Γ`. -/
theorem mixedEigenvalue_smul (t : ℝ) (ht : t ≠ 0)
    (Ω Ω' : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : (Ω' : Set (EuclideanSpace ℝ (Fin (n + 1)))) =
      t • (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))) (k : ℕ) :
    mixedEigenvalue volume Ω' (t • Γ) k = mixedEigenvalue volume Ω Γ k / t ^ 2 := by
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
theorem dirichletCount_openBox (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) (lam : ℝ) :
    dirichletCount (openBox a b) lam =
      Nat.card {m : Fin (n + 1) → ℕ //
        (∀ i, 1 ≤ m i) ∧ ∑ i, (Real.pi * m i / (b i - a i)) ^ 2 ≤ lam} := by
  sorry

/-- 2.2 **The Neumann eigenbasis of a box** (first part). For `aᵢ < bᵢ` the products of cosines
`∏ cos(π mᵢ (xᵢ − aᵢ)/(bᵢ − aᵢ))`, normalized, form an orthonormal basis of `L²` of the box, indexed
by `m ∈ ℕ^(n+1)`, of Neumann eigenfunctions in `W^{1,2}_∅` with eigenvalues
`Σ (π mᵢ / (bᵢ − aᵢ))²`. -/
theorem exists_hilbertBasis_neumann_openBox (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) :
    ∃ (basis : HilbertBasis (Fin (n + 1) → ℕ) ℝ
        (Lp ℝ 2 (volume.restrict (openBox a b : Set (EuclideanSpace ℝ (Fin (n + 1)))))))
      (u : (Fin (n + 1) → ℕ) → w1pVanishingOnSubmodule volume (openBox a b) 2 ∅),
      (∀ m, W1p.value (u m : W1p volume (openBox a b) 2) = basis m) ∧
      (∀ m, (W1p.value (u m : W1p volume (openBox a b) 2) :
          EuclideanSpace ℝ (Fin (n + 1)) → ℝ) =ᵐ[volume.restrict (openBox a b : Set _)]
        fun x => (∏ i, Real.sqrt ((if m i = 0 then 1 else 2) / (b i - a i))) *
          ∏ i, Real.cos (Real.pi * m i * (x i - a i) / (b i - a i))) ∧
      ∀ (m : Fin (n + 1) → ℕ) (v : w1pVanishingOnSubmodule volume (openBox a b) 2 ∅),
        energyFormH1 (fun _ ↦ 1) 0 0 (u m : W1p volume (openBox a b) 2)
            (v : W1p volume (openBox a b) 2) =
          (∑ i, (Real.pi * m i / (b i - a i)) ^ 2) *
            ⟪W1p.value (u m : W1p volume (openBox a b) 2),
              W1p.value (v : W1p volume (openBox a b) 2)⟫_ℝ := by
  sorry

/-- 2.2 **The Neumann count of a box** (second part). For `aᵢ < bᵢ`, `N_N` of the box at `λ` is
the number of `m ∈ ℕ^(n+1)` with `Σ (π mᵢ / (bᵢ − aᵢ))² ≤ λ`. -/
theorem neumannCount_openBox (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) (lam : ℝ) :
    neumannCount (openBox a b) lam =
      Nat.card {m : Fin (n + 1) → ℕ // ∑ i, (Real.pi * m i / (b i - a i)) ^ 2 ≤ lam} := by
  sorry

/-- 2.3 **Neumann bracketing from outside.** If finitely many pairwise disjoint open boxes cover
the open set `Ω` up to a null set, then `N_D(Ω, λ) ≤ Σᵢ N_N(Qᵢ, λ)` for every `λ`. -/
theorem dirichletCount_le_sum_neumannCount {ι : Type*} [Fintype ι]
    (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1)))) (a b : ι → Fin (n + 1) → ℝ)
    (hd : Pairwise fun i j => Disjoint (openBox (a i) (b i) : Set (EuclideanSpace ℝ (Fin (n + 1))))
      (openBox (a j) (b j)))
    (hcov : volume ((Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))) \
      ⋃ i, (openBox (a i) (b i) : Set (EuclideanSpace ℝ (Fin (n + 1))))) = 0)
    (lam : ℝ) :
    dirichletCount Ω lam ≤ ∑ i, neumannCount (openBox (a i) (b i)) lam := by
  sorry

/-- 2.4 **Pólya's inequalities for boxes.** For `aᵢ < bᵢ` and every real `λ`,
`N_D(Q, λ) ≤ W(|Q|, λ) ≤ N_N(Q, λ)` with `|Q| = ∏ (bᵢ − aᵢ)`. -/
theorem dirichletCount_le_weylTerm_le_neumannCount (a b : Fin (n + 1) → ℝ)
    (hab : ∀ i, a i < b i) (lam : ℝ) :
    (dirichletCount (openBox a b) lam : ℝ) ≤ weylTerm n (∏ i, (b i - a i)) lam ∧
      weylTerm n (∏ i, (b i - a i)) lam ≤ neumannCount (openBox a b) lam := by
  sorry

/-- 2.5 **Weyl's law for boxes.** For `aᵢ < bᵢ`, both `N_D(Q, λ)` and `N_N(Q, λ)` divided by
`λ^(d/2)` tend to `ω_d |Q| / (2π)^d` as `λ → ∞`. -/
theorem tendsto_count_openBox (a b : Fin (n + 1) → ℝ) (hab : ∀ i, a i < b i) :
    Tendsto (fun lam : ℝ => (dirichletCount (openBox a b) lam : ℝ) / Real.sqrt lam ^ (n + 1))
        atTop (𝓝 (volume.real (ball (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) *
          (∏ i, (b i - a i)) / (2 * Real.pi) ^ (n + 1))) ∧
      Tendsto (fun lam : ℝ => (neumannCount (openBox a b) lam : ℝ) / Real.sqrt lam ^ (n + 1))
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
        mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) k /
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
        mixedEigenvalue volume Ω (frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) k := by
  sorry

end Layer3

end TauCetiRoadmap.WeylsLawForDirichletEigenvalues
