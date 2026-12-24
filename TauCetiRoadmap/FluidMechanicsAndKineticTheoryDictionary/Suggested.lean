module

import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Normed.Lp.MeasurableSpace
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Legendre

/-!
# Fluid mechanics and kinetic theory, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, the headline facts that the finished roadmap
proves, each with `sorry`, together with the few definitions those statements need. The roadmap
is a dictionary: its targets are definitions with their elementary facts and Checks, and its
headline facts are the four computations its overview names. The API facts, Checks and worked
examples of the README are not restated here.

Stated here:

* Layer 1: the kernel `F` of the axisymmetric Biot–Savart law in complete elliptic integrals of the
  modulus `k = 2/√(4 + s)` (`axisymmetricBiotSavartKernel_eq_legendre`, README §1.4);
* Layer 2: the Kelvin–Stuart function solves the Liouville equation `−Δψ = −e^(−2ψ)`
  (`neg_laplacian_kelvinStuart`, README §2.3);
* Layer 6: the bound on the pairing kernel `K_φ` of a collision kernel by the half-angle moment `Λ`
  (`abs_pairingKernel_le`, README §6.1), and the divergence of the Landau kernel
  (`sum_fderiv_landauKernel`, README §6.4).

Every headline fact of the roadmap is statable at the pins. The objects of the other sections
(solution concepts, operators on function spaces, Gaussian processes, Sobolev norms on lattice
tori, the L² distance on volume-preserving diffeomorphisms) are README targets: they carry no
headline theorem of this roadmap, whose papers' theorems belong to the roadmaps that consume it.
-/

namespace TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary

open MeasureTheory Real
open scoped Laplacian ENNReal NNReal RealInnerProductSpace

/-! ## Layer 1: axisymmetric flows, point vortices and vortex rings -/

/-- The kernel `F(s) = ∫₀^(π/2) (1 − 2 sin²a)(sin²a + s/4)^(−1/2) da` of the axisymmetric
Biot–Savart law, through which the Stokes stream function of an azimuthal vorticity `ω_θ` is
`ψ(r, z) = (2π)⁻¹ ∫ √(r r′) F(((r − r′)² + (z − z′)²)/(r r′)) ω_θ(r′, z′) dr′ dz′`
(Gallay–Šverák 2024, (2.4)–(2.5)). It is meaningful for `s > 0`. -/
noncomputable def axisymmetricBiotSavartKernel (s : ℝ) : ℝ :=
  ∫ a in (0 : ℝ)..π / 2, (1 - 2 * sin a ^ 2) * (sin a ^ 2 + s / 4) ^ (-1 / 2 : ℝ)

/-- **The elliptic form of the axisymmetric Biot–Savart kernel.** For `s > 0` and the modulus
`k = 2/√(4 + s) ∈ (0, 1)`, `F(s) = (2/k − k) K(k) − (2/k) E(k)`, with `K` and `E` the complete
elliptic integrals of the first and second kinds in the modulus convention. Here `2/k = √(4 + s)`. -/
theorem axisymmetricBiotSavartKernel_eq_legendre {s : ℝ} (hs : 0 < s) :
    axisymmetricBiotSavartKernel s =
      (√(4 + s) - 2 / √(4 + s)) * TauCeti.Real.legendreK (2 / √(4 + s)) -
        √(4 + s) * TauCeti.Real.legendreEc (2 / √(4 + s)) := by
  sorry

/-! ## Layer 2: steady Euler flows, planar ideal MHD and shear-flow stability -/

/-- The Kelvin–Stuart function `ψ_ε(x, y) = log((cosh y + ε cos x)/√(1 − ε²))` on the plane, the
`2π`-periodic lift of the function on the periodic strip `(ℝ/2πℤ) × ℝ`; the coordinates of a point
`p` are `x = p 0` and `y = p 1`. It is meaningful for `0 ≤ ε < 1`. -/
noncomputable def kelvinStuart (ε : ℝ) (p : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  log ((cosh (p 1) + ε * cos (p 0)) / √(1 - ε ^ 2))

/-- **The Kelvin–Stuart function solves the Liouville equation.** For `0 ≤ ε < 1`,
`−Δψ_ε = −e^(−2ψ_ε)` at every point of the plane (Liao–Lin–Zhu 2026, (1.3)–(1.6), after Stuart
1967): as a stream function in the steady convention it is a steady Euler flow with vorticity
`−e^(−2ψ_ε)`, and as a magnetic flux function a static MHD equilibrium. -/
theorem neg_laplacian_kelvinStuart {ε : ℝ} (hε₀ : 0 ≤ ε) (hε₁ : ε < 1)
    (p : EuclideanSpace ℝ (Fin 2)) :
    -Δ (kelvinStuart ε) p = -exp (-2 * kelvinStuart ε p) := by
  sorry

/-! ## Layer 6: collisional kinetic equations -/

variable {d : ℕ}

/-- The half-angle moment `Λ(r) = ∫_{S^(d−1)} B(r, ⟨e, σ⟩) sin²(θ/2) dσ` of a collision kernel
`B(r, cos θ)` at the relative speed `r`, computed with the unit vector `e`, where
`sin²(θ/2) = (1 − ⟨e, σ⟩)/2` and `dσ` is the sphere measure of Lebesgue measure. A kernel satisfies
the non-cutoff integrability when it is finite for every `r`. -/
noncomputable def halfAngleMoment (B : ℝ → ℝ → ℝ≥0∞) (r : ℝ) (e : EuclideanSpace ℝ (Fin d)) :
    ℝ≥0∞ :=
  ∫⁻ σ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1,
    B r ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫ *
      ENNReal.ofReal ((1 - ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫) / 2) ∂volume.toSphere

/-- The pairing kernel `K_φ(v, w)` of a test function `φ` against a collision kernel `B`, in which
`⟨Q(g, f), φ⟩ = ∫∫ g(w) f(v) K_φ(v, w) dw dv`. With `r = |v − w|`, `k̂ = (v − w)/r` and the
post-collisional velocity `v′ = (v + w)/2 + r σ/2`, it is the integral over `σ ∈ S^(d−1)` of
`B(r, ⟨k̂, σ⟩)` times `φ(v′) − φ(v)` minus the first-order term `(r/2) ∇φ(v)·(σ − ⟨σ, k̂⟩k̂)`, which
has mean zero on each level set `{⟨k̂, σ⟩ = c}`; so it is the integral of `B(φ(v′) − φ(v))` taken
first over the level sets (Villani 2025, Section 5). -/
noncomputable def pairingKernel (B : ℝ → ℝ → ℝ≥0∞) (φ : EuclideanSpace ℝ (Fin d) → ℝ)
    (v w : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ∫ σ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1,
    (B ‖v - w‖ ⟪‖v - w‖⁻¹ • (v - w), (σ : EuclideanSpace ℝ (Fin d))⟫).toReal *
      (φ ((1 / 2 : ℝ) • (v + w) + (‖v - w‖ / 2) • (σ : EuclideanSpace ℝ (Fin d))) - φ v -
        ‖v - w‖ / 2 * fderiv ℝ φ v ((σ : EuclideanSpace ℝ (Fin d)) -
          ⟪‖v - w‖⁻¹ • (v - w), (σ : EuclideanSpace ℝ (Fin d))⟫ • (‖v - w‖⁻¹ • (v - w))))
    ∂volume.toSphere

/-- **The bound on the pairing kernel.** For a measurable collision kernel `B`, a differentiable `φ`
whose derivative is `M`-Lipschitz (for `φ ∈ W^(2,∞)`, `M = ‖∇²φ‖_∞`) and `v ≠ w` with finite
half-angle moment `Λ(|v − w|)`,
`|K_φ(v, w)| ≤ (|∇φ(v)| |v − w| + (M/2) |v − w|²) Λ(|v − w|)`
(Villani 2025, (5.9)–(5.13) and (4.12)). This defines the collision operator without Grad's cutoff
in weak form. -/
theorem abs_pairingKernel_le {B : ℝ → ℝ → ℝ≥0∞} (hB : Measurable (Function.uncurry B))
    {φ : EuclideanSpace ℝ (Fin d) → ℝ} {M : ℝ≥0} (hφ : Differentiable ℝ φ)
    (hφ' : LipschitzWith M (fderiv ℝ φ)) {v w : EuclideanSpace ℝ (Fin d)} (hvw : v ≠ w)
    (hΛ : halfAngleMoment B ‖v - w‖ (‖v - w‖⁻¹ • (v - w)) ≠ ∞) :
    |pairingKernel B φ v w| ≤
      (‖fderiv ℝ φ v‖ * ‖v - w‖ + M / 2 * ‖v - w‖ ^ 2) *
        (halfAngleMoment B ‖v - w‖ (‖v - w‖⁻¹ • (v - w))).toReal := by
  sorry

/-- The Landau kernel `a(z) = α(|z|)(|z|² I − z ⊗ z)` of an interaction weight `α`, the matrix
`α(|z|)|z|²` times the orthogonal projection onto `z^⊥` (Guillen–Silvestre 2025, (1.1)–(1.2)); its
value at `z = 0` is `0` and plays no role. -/
noncomputable def landauKernel (α : ℝ → ℝ) (z : EuclideanSpace ℝ (Fin d)) :
    Matrix (Fin d) (Fin d) ℝ :=
  α ‖z‖ • (‖z‖ ^ 2 • (1 : Matrix (Fin d) (Fin d) ℝ) - Matrix.vecMulVec z z)

/-- **The divergence of the Landau kernel.** For `z ≠ 0` and a weight `α` differentiable at `|z|`,
`b_i(z) = Σ_j ∂_j a_ij(z) = −(d − 1) α(|z|) z_i`; for `d = 3` and the Coulomb weight `α(r) = r⁻³`
this is `b(z) = −2z/|z|³`, which turns the Landau operator into `(a ⋆ f) : ∇²f + 8π f²`. -/
theorem sum_fderiv_landauKernel {α : ℝ → ℝ} {z : EuclideanSpace ℝ (Fin d)} (hz : z ≠ 0)
    (hα : DifferentiableAt ℝ α ‖z‖) (i : Fin d) :
    ∑ j, fderiv ℝ (fun y : EuclideanSpace ℝ (Fin d) => landauKernel α y i j) z
        (EuclideanSpace.single j 1) =
      -((d : ℝ) - 1) * α ‖z‖ * z i := by
  sorry

end TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary
