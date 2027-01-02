import Mathlib
import TauCeti.Analysis.BoundedVariation.Perimeter
import TauCeti.Analysis.Distribution.Rectifiable.Integral.Basic
import TauCeti.Analysis.Distribution.Rectifiable.Perimeter.Basic

/-!
# Integral currents, geometric homology and minimizing hypersurfaces: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti.

Four headlines are statable there and are stated below: Federer–Fleming compactness and closure
for integral currents of positive degree in Euclidean space (G4b); the existence of mass-minimizing
integral fillings in Euclidean space (G5); the Bombieri–De Giorgi–Giusti theorem (G7), that for
`m ≥ 4` the region `{|x|² > |y|²}` of `ℝᵐ × ℝᵐ` is locally perimeter minimizing, for Tau Ceti's
perimeter `TauCeti.perimeter`; and sharpness in ambient dimension 8 (G7), that the boundary
current of that region in `ℝ⁴ × ℝ⁴` minimizes mass against every compactly supported
integral-current perturbation, not only against boundaries of sets.

The other headlines are not statable there, because each needs integral currents
(integer-rectifiable currents whose boundary is integer rectifiable) on a manifold, which neither
library has:

* interior regularity (G6): a locally mass-minimizing locally integral `(n-1)`-current without
  boundary in an open set of a smooth Riemannian `n`-manifold, `2 ≤ n ≤ 7`, is, near each
  point of its support in that set, a nonzero integer multiple of the integration current of
  a smooth embedded minimal hypersurface; it lacks locally integral currents on a manifold;
* Federer–Fleming compactness and closure on a manifold (G4b): integral currents with supports
  in a fixed compact set and bounded masses of the currents and their boundaries have a subsequence
  converging weakly to an integral current; it lacks integral currents on a manifold;
* the isomorphism of integral-current homology with integral singular homology on the ambient
  manifold and on its closed Lipschitz neighborhood-retract pairs (G3); it lacks the chain
  complex of compactly supported integral currents on a manifold;
* existence of mass-minimizing integral representatives of integral homology classes on a
  compact Riemannian manifold (G5); it lacks integral currents on a manifold;
* smooth local convergence of minimizing hypersurfaces with locally uniform mass bounds,
  `2 ≤ n ≤ 7` (G7); it lacks locally integral currents on a manifold.

Tau Ceti has the Euclidean chart model of real currents (the exterior derivative of test forms,
mass, local mass, locally finite mass and the mass measure), which the README cites and this
file does not restate, countably rectifiable sets, and the integer-rectifiable, locally integral,
integral and compactly supported integral currents on an open subset of a finite-dimensional
real inner product space (`Distribution.IsIntegerRectifiable`, `Distribution.IsLocallyIntegral`,
`Distribution.IsIntegralCurrent`, `Distribution.IsCompactlySupportedIntegralCurrent`), but no
currents on a manifold.
-/

namespace TauCetiRoadmap.GeometricCurrents

open Filter MeasureTheory TopologicalSpace Distribution TestFunction
open scoped Distributions NNReal Topology

/-! ## Layer G4: Weak and flat convergence, deformation and compactness -/

/-- **Federer–Fleming compactness and closure in Euclidean space.** Let `V` be a
finite-dimensional real inner product space, `K` a compact subset of `V` and `C ≥ 0`, and let
`(T i)` be a sequence of integral `(k + 1)`-currents on `V` with supports in `K`, each of mass at
most `C` and with boundary of mass at most `C`. Then a subsequence converges weakly, that is on
each test form, to an integral current with support in `K` (Simon, *Lectures on Geometric
Measure Theory*, Theorem 27.3, p. 148, applied to the currents and to their boundaries). -/
theorem exists_isIntegralCurrent_tendsto_subseq {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] {k : ℕ}
    (T : ℕ → 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ) {K : Set V} (hK : IsCompact K)
    (hT : ∀ i, IsIntegralCurrent (T i) ∧ dsupport (T i) ⊆ K) (C : ℝ≥0)
    (hC : ∀ i, mass (T i) ≤ C ∧ mass (T i ∘L extDerivCLM) ≤ C) :
    ∃ (σ : ℕ → ℕ) (T' : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ), StrictMono σ ∧
      IsIntegralCurrent T' ∧ dsupport T' ⊆ K ∧
        ∀ φ, Tendsto (fun i => T (σ i) φ) atTop (𝓝 (T' φ)) := by
  sorry

/-! ## Layer G5: Plateau and homological minimizers -/

/-- **Plateau's problem in Euclidean space.** Let `V` be a finite-dimensional real inner product
space and `B` a `k`-current on `V` that is the boundary of some compactly supported integral
`(k + 1)`-current. Then among the compactly supported integral `(k + 1)`-currents with boundary
`B` there is one of least mass (Federer–Fleming: the competitors are confined to a ball by the
nearest-point projection, which does not increase mass, and the compactness theorem applies). -/
theorem exists_massMinimizing_integralFilling {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] {k : ℕ}
    (B : 𝓓((⊤ : Opens V), V [⋀^Fin k]→L[ℝ] ℝ) →L[ℝ] ℝ)
    (hB : ∃ S : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ,
      IsCompactlySupportedIntegralCurrent S ∧ S ∘L extDerivCLM = B) :
    ∃ T : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ,
      IsCompactlySupportedIntegralCurrent T ∧ T ∘L extDerivCLM = B ∧
        ∀ S : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ,
          IsCompactlySupportedIntegralCurrent S → S ∘L extDerivCLM = B → mass T ≤ mass S := by
  sorry

/-! ## Layer G7: Barriers, smooth convergence and application comparisons -/

/-- The region `E = {|x|² > |y|²}` of `ℝᵐ × ℝᵐ = ℝ^(m + m)`, where `x` consists of the
coordinates `0, …, m - 1` and `y` of the coordinates `m, …, 2m - 1`. For `m ≥ 1` its topological
boundary is the cone `{|x| = |y|}`, which is singular at the origin; for `m = 4` it is the Simons
cone in `ℝ⁸`. -/
def simonsRegion (m : ℕ) : Set (EuclideanSpace ℝ (Fin (m + m))) :=
  {z | ∑ i : Fin m, z (Fin.natAdd m i) ^ 2 < ∑ i : Fin m, z (Fin.castAdd m i) ^ 2}

/-- **The Bombieri–De Giorgi–Giusti theorem.** For `m ≥ 4` the region `E = {|x|² > |y|²}` of
`ℝᵐ × ℝᵐ` is locally perimeter minimizing: for every open `Ω` and every null-measurable `F` that
differs from `E` only inside a compact subset `K` of `Ω`, the perimeter of `E` in `Ω` is at most
that of `F`. The perimeter is De Giorgi's, for Lebesgue measure (Bombieri–De Giorgi–Giusti 1969,
Theorem A). -/
theorem perimeter_simonsRegion_le {m : ℕ} (hm : 4 ≤ m) (Ω : Opens (EuclideanSpace ℝ (Fin (m + m))))
    {F K : Set (EuclideanSpace ℝ (Fin (m + m)))} (hF : NullMeasurableSet F volume)
    (hK : IsCompact K) (hKΩ : K ⊆ (Ω : Set (EuclideanSpace ℝ (Fin (m + m)))))
    (hFK : symmDiff F (simonsRegion m) ⊆ K) :
    TauCeti.perimeter volume Ω (simonsRegion m) ≤ TauCeti.perimeter volume Ω F := by
  sorry

/-- The boundary current `∂[[E]]` of the region `E = {|x|² > |y|²}` of `ℝ⁴ × ℝ⁴ = ℝ⁸`, for an
orientation `o` of `ℝ⁸`: the boundary of the Borel restriction to `E` of the integration current
of `ℝ⁸`. Its support is the Simons cone `{|x| = |y|}`, and its mass in an open set is the
perimeter of `E` there
(`Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter`). -/
noncomputable def simonsConeCurrent
    (o : Orientation ℝ (EuclideanSpace ℝ (Fin (4 + 4))) (Fin (4 + 4))) :
    𝓓((⊤ : Opens (EuclideanSpace ℝ (Fin (4 + 4)))),
      EuclideanSpace ℝ (Fin (4 + 4)) [⋀^Fin 7]→L[ℝ] ℝ) →L[ℝ] ℝ :=
  massRestrict (o.integrationCurrent ⊤)
      (((isOpen_lt (by fun_prop) (by fun_prop)).measurableSet :
        MeasurableSet (simonsRegion 4)).preimage measurable_subtypeVal) ∘L
    extDerivCLM

/-- **The Simons cone is mass minimizing** (sharpness in ambient dimension 8). The boundary
current `T = ∂[[E]]` of `E = {|x|² > |y|²}` in `ℝ⁴ × ℝ⁴` is locally mass minimizing against
every compactly supported integral-current perturbation: for every compactly supported integral
`8`-current `Q` and every open `W` containing the support of `Q`, the mass of `T` in `W` is at
most that of `T + ∂Q`. Its support, the Simons cone, is singular at the origin, so interior
regularity fails in ambient dimension 8 (Bombieri–De Giorgi–Giusti 1969, Theorem A, with the
decomposition of a codimension-one integral current into boundaries of sets). -/
theorem localMass_simonsConeCurrent_le
    (o : Orientation ℝ (EuclideanSpace ℝ (Fin (4 + 4))) (Fin (4 + 4)))
    {Q : 𝓓((⊤ : Opens (EuclideanSpace ℝ (Fin (4 + 4)))),
      EuclideanSpace ℝ (Fin (4 + 4)) [⋀^Fin (4 + 4)]→L[ℝ] ℝ) →L[ℝ] ℝ}
    (hQ : IsCompactlySupportedIntegralCurrent Q) {W : Opens (EuclideanSpace ℝ (Fin (4 + 4)))}
    (hW : dsupport Q ⊆ W) :
    localMass (simonsConeCurrent o) (W : Set (EuclideanSpace ℝ (Fin (4 + 4)))) ≤
      localMass (simonsConeCurrent o + Q ∘L extDerivCLM) W := by
  sorry

end TauCetiRoadmap.GeometricCurrents

