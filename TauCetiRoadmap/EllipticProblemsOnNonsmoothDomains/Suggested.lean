module

public import Mathlib
public import TauCeti.Analysis.Sobolev.W1p.Zero
public import TauCeti.Analysis.Sobolev.Wkp.Basic
public import TauCeti.Analysis.Sobolev.LipschitzDomain.Trace.Frontier
public import TauCeti.Analysis.InnerProductSpace.LaxMilgram
public import TauCeti.Analysis.InnerProductSpace.Spectrum

/-!
# Elliptic problems on nonsmooth domains: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can state, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs and the definitions they need. These are suggested forms;
the README's other statements are targets of the same standing, stated in prose.

Conventions (README, Conventions). Space is `EuclideanSpace ℝ (Fin d)` with Lebesgue measure, and
the plane is `ℂ`. `Δ` is Mathlib's Laplacian. `hessianSq u x = Σ_{i,j} (∂_i∂_j u(x))²` is the
squared Frobenius norm of the Hessian, and `frobSq a = Σ_{i,j} a_{ij}²` is that of a matrix.
`H¹₀(Ω)` is Tau Ceti's `W1p0 volume Ω 2` and `H²(Ω)` its `Wkp volume Ω 2 2`. The sector of §3.1 is
the rotated sector `rotatedSector ω = {z ≠ 0 : |arg z| < ω/2}`, where `z^{π/ω}` is Mathlib's
principal power.

Stated here: smooth convex approximation (§1.1); Kadlec's theorem for the Dirichlet and Neumann
problems (§1.3); the Miranda–Talenti estimate and its sharpness (§2.1); Cordes' condition, its
algebra, the plane, strong solutions and the sharpness field `I + b x̂ ⊗ x̂` (§2.2); the Dirichlet
singular function of a sector, its integrability and its dual (§3.1); the mixed singular function
`Im √z`, and the first Neumann and mixed singular functions of a sector with their integrability
(§4.1); Hardy's inequality for `p = 2` (§5.1); the Dirichlet, mixed and Neumann pencils of a sector
(§5.3); the algebra of the vertex exponent of the Laplacian (§6.3); the biharmonic functions
`r^{λ+1}F(θ)` in an angle vanishing with `F′` on the sides (§10.1); and Moffatt's angle (§10.2).

Partial forms. Each README item says so.
- `integral_hessian_sq_le_integral_laplacian_sq` is §2.1's estimate for `u` of class `C²` near `Ω̄`
  vanishing on `∂Ω`, and `integral_hessian_sq_eq_of_hasCompactSupport` its sharpness for `C²`
  functions with compact support (§2.1).
- `cordes_strong_solution` states the existence and uniqueness without the bound (§2.2).
- `isCordes_one_add_proj_iff` is stated at one unit vector `x̂`, which is the condition at every
  `x ≠ 0`, and `integrableOn_hessian_sq_norm_rpow_iff` is the Hessian part of the membership of
  `|x|^α − 1` in `H²(B_1)` (§2.2).
- `integrableOn_fderiv_sq_sectorDirichletSingular`,
  `integrableOn_hessian_sectorDirichletSingular_iff` and
  `integrableOn_hessian_rpow_sectorDirichletSingular_iff` state the integrability of the
  derivatives of `S_ω` on the sector near the corner, with the operator norm of the Hessian, which
  is equivalent to the Frobenius norm (§3.1).
- `hasDerivWithinAt_mixedSingular` states the vanishing normal derivative of `Im √z` on the
  negative axis as the one-sided derivative in `y` at `y = 0`, and
  `fderiv_sectorNeumannSingular_I_mul` and `fderiv_sectorMixedSingular_I_mul` state the Neumann
  conditions of §4.1's sector functions as a vanishing derivative in the angle (§4.1).
- `kondratiev_hardy` is §5.1's Hardy inequality for `p = 2` on `ℝ^d ∖ {0}` (§5.1).
- `sector_dirichlet_pencil_iff`, `sector_neumann_pencil_iff` and `sector_mixed_pencil_iff` give the
  eigenvalues of the sector pencils without their multiplicities (§5.3).
- `vertexExponent_mul_add`, `vertexExponent_strictMono`, `one_le_vertexExponent_iff` and
  `half_lt_vertexExponent_three_iff` are the algebra of `λ⁺` behind §6.3's statements; the
  identification of the pencil eigenvalues, the bound `μ_{j,1} ≥ d − 1` for convex cones and the
  `H²` criterion are in the README only (§6.3).
- `stokes_streamFunction_iff` (for `λ ∉ {0, ±1}`), `stokes_streamFunction_one_iff` (for `λ = 1`)
  and `stokes_streamFunction_zero_eq_zero` (for `λ = 0`) state §10.1's biharmonic bullet as the
  solvability of the four boundary conditions on the coefficients of `F`; the coefficient of `θ` at
  `λ = 1` is in the README only (§10.1).
- `exists_moffatt_angle` states Moffatt's angle through the real roots of the equation of
  `stokes_streamFunction_iff` (§10.2).

Stated in the README only, each for the reason given:
- §1.1's uniform geometry: it needs the Lipschitz character of the domains `Ω_δ`, and Tau
  Ceti's `Set.IsLipschitzDomainWith` lives on `ℝ × E`, not on `EuclideanSpace ℝ (Fin d)`;
- §1.2's boundary identities, §1.3's variable-coefficient statement, and the rest of §2.2's
  counterexample (`|x|^α − 1 ∈ H¹₀(B_1)`, and `log|x|` at `b = d − 2`): they need the second
  fundamental form of a smooth boundary, the weak form of `−div(A∇u) + cu = f`, and the weak
  derivatives of these explicit functions, which this file does not define;
- §3.1's fractional statements and expansion, §4.1's `H²` criterion, §3.2, §4.2, §§6.5–6.6, and
  Layers 8 and 9: they need the spaces `H^s` and `W^{2,p}` on polygons and polyhedra, singular
  expansions and the Fredholm index of operators on them;
- the rest of Layers 5–7 beyond Hardy's inequality, the sector pencils and the algebra of the
  vertex exponent: they need Kondratiev's weighted spaces, the Mellin transform on them and
  operator pencils on manifolds with boundary;
- §10.1's Lamé statements, whose free equation is the condition of `stokes_streamFunction_iff`
  through the Airy function, §10.2's eigenvalues as eigenvalues of the Stokes pencil (including
  `−1`, always one), its regularity statements, and the oscillation of Moffatt's eddies: they need
  the plane-strain Lamé system and the Stokes system in polar coordinates, with their displacement,
  stress, velocity and pressure fields, which this file does not define.

Suggested home: `TauCeti/Analysis/PDE/NonsmoothDomains/` for Layers 1–9 and
`TauCeti/Analysis/PDE/NonsmoothDomains/Systems/` for Layer 10.

The `#check` lines at the end name the Mathlib and Tau Ceti declarations of the README's contracts
that this file's imports provide.
-/

@[expose] public section

noncomputable section

open MeasureTheory Set Metric Matrix TopologicalSpace TauCeti
open Laplacian
open scoped Real InnerProductSpace

namespace TauCetiRoadmap.EllipticProblemsOnNonsmoothDomains

variable {d : ℕ}

/-! ### Layer 1: convex domains, Kadlec's theorem -/

/-- **§1.1, smooth convex approximation.** A nonempty bounded convex open set contains the sublevel
set `{g < 1}` of a smooth convex function with nonzero gradient on `{g = 1}`, and that sublevel set
contains the points of `Ω` at distance more than `δ` from the complement. -/
theorem exists_contDiff_convex_inner_approx {Ω : Set (EuclideanSpace ℝ (Fin d))} (hΩo : IsOpen Ω)
    (hΩc : Convex ℝ Ω) (hΩb : Bornology.IsBounded Ω) (hΩn : Ω.Nonempty) {δ : ℝ} (hδ : 0 < δ) :
    ∃ g : EuclideanSpace ℝ (Fin d) → ℝ, ContDiff ℝ (⊤ : ℕ∞) g ∧ ConvexOn ℝ univ g ∧
      (∀ x, g x = 1 → fderiv ℝ g x ≠ 0) ∧
      {x | x ∈ Ω ∧ δ < infDist x Ωᶜ} ⊆ {x | g x < 1} ∧ {x | g x < 1} ⊆ Ω := sorry

/-- `u ∈ H¹₀(Ω)` is a weak solution of `−Δu = f`: `∫ ∇u · ∇v = ∫ f v` for every `v ∈ H¹₀(Ω)`.
This restates PDE §4.2's weak solution with the identity matrix, so that this file stands alone. -/
def IsWeakLaplaceDirichlet (Ω : Opens (EuclideanSpace ℝ (Fin d)))
    (f : Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin d)))))
    (u : W1p0 volume Ω 2) : Prop :=
  ∀ v : W1p0 volume Ω 2,
    ⟪W1p.gradient (u : W1p volume Ω 2), W1p.gradient (v : W1p volume Ω 2)⟫_ℝ =
      ⟪f, W1p.value (v : W1p volume Ω 2)⟫_ℝ

/-- The entry `∂_i∂_j u` of the Hessian of `u ∈ H²(Ω)`, read off Tau Ceti's weak gradient. -/
def hessEntry (Ω : Opens (EuclideanSpace ℝ (Fin d))) (w : Wkp volume Ω 2 2) (i j : Fin d)
    (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  (Wkp.iteratedGradient 1 w x : EuclideanSpace ℝ (Fin d) →L[ℝ] EuclideanSpace ℝ (Fin d))
    (EuclideanSpace.single i 1) j

/-- **§1.3, Kadlec's theorem (Dirichlet).** On a bounded convex open set, the weak solution
of `−Δu = f` lies in `H²(Ω)`, and `∫_Ω |∇²u|² ≤ ‖f‖²` with the Frobenius norm. -/
theorem kadlec_dirichlet (Ω : Opens (EuclideanSpace ℝ (Fin d)))
    (hΩc : Convex ℝ (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (hΩb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (f : Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin d)))))
    (u : W1p0 volume Ω 2) (hu : IsWeakLaplaceDirichlet Ω f u) :
    ∃ w : Wkp volume Ω 2 2, Wkp.firstOrder 1 w = (u : W1p volume Ω 2) ∧
      ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin d))), ∑ i, ∑ j, hessEntry Ω w i j x ^ 2 ≤ ‖f‖ ^ 2 :=
    sorry

/-- **§1.3, Kadlec's theorem (Neumann).** On a bounded convex open set, every weak solution
`u ∈ H¹(Ω)` of the Neumann problem `−Δu = f`, tested against every `v ∈ H¹(Ω)`, lies in `H²(Ω)`,
and `∫_Ω |∇²u|² ≤ ‖f‖²`. -/
theorem kadlec_neumann (Ω : Opens (EuclideanSpace ℝ (Fin d)))
    (hΩc : Convex ℝ (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (hΩb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (f : Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin d))))) (u : W1p volume Ω 2)
    (hu : ∀ v : W1p volume Ω 2, ⟪W1p.gradient u, W1p.gradient v⟫_ℝ = ⟪f, W1p.value v⟫_ℝ) :
    ∃ w : Wkp volume Ω 2 2, Wkp.firstOrder 1 w = u ∧
      ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin d))), ∑ i, ∑ j, hessEntry Ω w i j x ^ 2 ≤ ‖f‖ ^ 2 :=
    sorry

/-! ### Layer 2: Miranda–Talenti and Cordes -/

/-- `|∇²u(x)|² = Σ_{i,j} (∂_i∂_j u(x))²`, the squared Frobenius norm of the Hessian. -/
def hessianSq (u : EuclideanSpace ℝ (Fin d) → ℝ) (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ∑ i, ∑ j,
    (iteratedFDeriv ℝ 2 u x ![EuclideanSpace.single i 1, EuclideanSpace.single j 1]) ^ 2

/-- **§2.1, the Miranda–Talenti estimate.** On a bounded convex open set, every
`u ∈ H²(Ω) ∩ H¹₀(Ω)` has `∫_Ω |∇²u|² ≤ ∫_Ω (Δu)²`, with `Δu = Σ_i ∂_i∂_i u`. -/
theorem miranda_talenti (Ω : Opens (EuclideanSpace ℝ (Fin d)))
    (hΩc : Convex ℝ (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (hΩb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (u : W1p0 volume Ω 2) (w : Wkp volume Ω 2 2) (hw : Wkp.firstOrder 1 w = (u : W1p volume Ω 2)) :
    ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin d))), ∑ i, ∑ j, hessEntry Ω w i j x ^ 2 ≤
      ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin d))), (∑ i, hessEntry Ω w i i x) ^ 2 := sorry

/-- **§2.1, the Miranda–Talenti estimate** for `u` of class `C²` on a neighbourhood of `Ω̄`
vanishing on `∂Ω`: `∫_Ω |∇²u|² ≤ ∫_Ω (Δu)²` on a bounded convex open set. -/
theorem integral_hessian_sq_le_integral_laplacian_sq {Ω U : Set (EuclideanSpace ℝ (Fin d))}
    (hΩo : IsOpen Ω) (hΩc : Convex ℝ Ω) (hΩb : Bornology.IsBounded Ω) (hUo : IsOpen U)
    (hΩU : closure Ω ⊆ U) {u : EuclideanSpace ℝ (Fin d) → ℝ} (hu : ContDiffOn ℝ 2 u U)
    (hu0 : ∀ x ∈ frontier Ω, u x = 0) :
    ∫ x in Ω, hessianSq u x ≤ ∫ x in Ω, (Δ u x) ^ 2 := sorry

/-- **§2.1, sharpness.** For `u` of class `C²` with compact support, `∫ |∇²u|² = ∫ (Δu)²`. -/
theorem integral_hessian_sq_eq_of_hasCompactSupport {u : EuclideanSpace ℝ (Fin d) → ℝ}
    (hu : ContDiff ℝ 2 u) (hc : HasCompactSupport u) :
    ∫ x, hessianSq u x = ∫ x, (Δ u x) ^ 2 := sorry

/-- `|a|² = Σ_{i,j} a_{ij}²`, the squared Frobenius norm of a matrix. -/
def frobSq (a : Matrix (Fin d) (Fin d) ℝ) : ℝ :=
  ∑ i, ∑ j, a i j ^ 2

/-- **§2.2, Cordes' condition** with `ε ∈ (0, 1]`: `a ≠ 0` and `(tr a)² ≥ (d − 1 + ε)|a|²`. -/
def IsCordes (a : Matrix (Fin d) (Fin d) ℝ) (ε : ℝ) : Prop :=
  a ≠ 0 ∧ 0 < ε ∧ ε ≤ 1 ∧ ((d : ℝ) - 1 + ε) * frobSq a ≤ (Matrix.trace a) ^ 2

/-- **§2.2, sanity check of `frobSq`.** With `γ = tr a/|a|²`, `|γa − I|² = d − (tr a)²/|a|²`. -/
theorem frobSq_smul_sub_one (a : Matrix (Fin d) (Fin d) ℝ) :
    frobSq ((Matrix.trace a / frobSq a) • a - 1) = (d : ℝ) - Matrix.trace a ^ 2 / frobSq a :=
  sorry

/-- **§2.2, sanity check of `IsCordes`.** With `γ = tr a/|a|²`, `|γa − I|² ≤ 1 − ε`. -/
theorem frobenius_smul_sub_one_le {a : Matrix (Fin d) (Fin d) ℝ} {ε : ℝ} (h : IsCordes a ε) :
    frobSq ((Matrix.trace a / frobSq a) • a - 1) ≤ 1 - ε := sorry

/-- **§2.2, the plane.** A symmetric `2 × 2` matrix with `λ|ξ|² ≤ aξ · ξ ≤ Λ|ξ|²`, `λ > 0`,
satisfies Cordes' condition with `ε = 2λΛ/(λ² + Λ²)`. -/
theorem isCordes_of_two {a : Matrix (Fin 2) (Fin 2) ℝ} (ha : a.IsSymm) {lam Lam : ℝ}
    (hlam : 0 < lam) (hlow : ∀ ξ : Fin 2 → ℝ, lam * (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ a *ᵥ ξ)
    (hup : ∀ ξ : Fin 2 → ℝ, ξ ⬝ᵥ a *ᵥ ξ ≤ Lam * (ξ ⬝ᵥ ξ)) :
    IsCordes a (2 * lam * Lam / (lam ^ 2 + Lam ^ 2)) := sorry

/-- **§2.2, strong solutions.** On a bounded convex open set, let `a` be measurable, bounded and
symmetric, with `a(x)ξ · ξ ≥ λ|ξ|²` and Cordes' condition with `ε` at every point. For
`f ∈ L²(Ω)` exactly one `u ∈ H²(Ω) ∩ H¹₀(Ω)` has `a : ∇²u = f` almost everywhere. -/
theorem cordes_strong_solution (Ω : Opens (EuclideanSpace ℝ (Fin d)))
    (hΩc : Convex ℝ (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (hΩb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin d))))
    {a : EuclideanSpace ℝ (Fin d) → Matrix (Fin d) (Fin d) ℝ}
    (ham : ∀ i j, Measurable fun x => a x i j) (hab : ∃ C, ∀ x i j, |a x i j| ≤ C)
    (has : ∀ x, (a x).IsSymm) {lam ε : ℝ} (hlam : 0 < lam)
    (hlow : ∀ x, ∀ ξ : Fin d → ℝ, lam * (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ a x *ᵥ ξ) (hc : ∀ x, IsCordes (a x) ε)
    (f : Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin d))))) :
    ∃! w : Wkp volume Ω 2 2, (∃ u : W1p0 volume Ω 2, Wkp.firstOrder 1 w = u) ∧
      ∀ᵐ x ∂(volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin d)))),
        ∑ i, ∑ j, a x i j * hessEntry Ω w i j x = f x := sorry

/-- **§2.2, sharpness: the threshold.** For `d ≥ 3`, `b > −1` and a unit vector `v`, the matrix
`I + b v ⊗ v` satisfies Cordes' condition with some `ε` if and only if `b < d/(d − 2)`. -/
theorem isCordes_one_add_proj_iff (hd : 3 ≤ d) {b : ℝ} (hb : -1 < b) {v : Fin d → ℝ}
    (hv : ∑ i, v i ^ 2 = 1) :
    (∃ ε, IsCordes (1 + b • Matrix.vecMulVec v v) ε) ↔ b < (d : ℝ) / ((d : ℝ) - 2) := sorry

/-- **§2.2, sharpness: the identity.** For `x ≠ 0`,
`Δ|x|^α + b|x|^{−2}∇²(|x|^α)(x, x) = α|x|^{α−2}((d + α − 2) + b(α − 1))`. -/
theorem laplacian_add_proj_rpow {α b : ℝ} {x : EuclideanSpace ℝ (Fin d)} (hx : x ≠ 0) :
    Δ (fun y : EuclideanSpace ℝ (Fin d) => ‖y‖ ^ α) x +
        b * ‖x‖ ^ (-2 : ℝ) *
          iteratedFDeriv ℝ 2 (fun y : EuclideanSpace ℝ (Fin d) => ‖y‖ ^ α) x ![x, x] =
      α * ‖x‖ ^ (α - 2) * (((d : ℝ) + α - 2) + b * (α - 1)) := sorry

/-- **§2.2, sharpness: the Hessian of `|x|^α`.** For `d ≥ 2` and `α ≠ 0`, the squared norm of the
Hessian of `|x|^α` is integrable on the unit ball if and only if `α > 2 − d/2`. The operator norm
is used, which is equivalent to the Frobenius norm. -/
theorem integrableOn_hessian_sq_norm_rpow_iff (hd : 2 ≤ d) {α : ℝ} (hα : α ≠ 0) :
    IntegrableOn (fun x : EuclideanSpace ℝ (Fin d) =>
        ‖iteratedFDeriv ℝ 2 (fun y : EuclideanSpace ℝ (Fin d) => ‖y‖ ^ α) x‖ ^ 2) (ball 0 1) ↔
      2 - (d : ℝ) / 2 < α := sorry

/-! ### Layers 3 and 4: singular functions in the plane -/

/-- The rotated sector `{z ≠ 0 : |arg z| < ω/2}` of opening `ω`. -/
def rotatedSector (ω : ℝ) : Set ℂ :=
  {z | z ≠ 0 ∧ |Complex.arg z| < ω / 2}

/-- §3.1's Dirichlet singular function `S_ω = Re z^{π/ω}` in the rotated sector. -/
def sectorDirichletSingular (ω : ℝ) (z : ℂ) : ℝ :=
  (z ^ ((π / ω : ℝ) : ℂ)).re

/-- **§3.1.** `S_ω` is harmonic in the rotated sector. -/
theorem harmonicOnNhd_sectorDirichletSingular {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    InnerProductSpace.HarmonicOnNhd (sectorDirichletSingular ω) (rotatedSector ω) := sorry

/-- **§3.1.** `S_ω` vanishes on both sides of the rotated sector. -/
theorem sectorDirichletSingular_eq_zero_of_arg {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) {z : ℂ}
    (hz : |Complex.arg z| = ω / 2) : sectorDirichletSingular ω z = 0 := sorry

/-- **§3.1.** The squared Hessian of `S_ω` is integrable on the sector near the corner if and only
if `ω ≤ π`. The operator norm is used, which is equivalent to the Frobenius norm. -/
theorem integrableOn_hessian_sectorDirichletSingular_iff {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    IntegrableOn (fun z => ‖iteratedFDeriv ℝ 2 (sectorDirichletSingular ω) z‖ ^ 2)
        (rotatedSector ω ∩ ball 0 1) ↔ ω ≤ π := sorry

/-- **§3.1.** `S_ω` is continuous on the closed sector, the corner included. -/
theorem continuousOn_sectorDirichletSingular {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    ContinuousOn (sectorDirichletSingular ω) (closure (rotatedSector ω)) := sorry

/-- **§3.1, `S_ω ∈ H¹` near the corner.** Its gradient is square integrable on the sector near the
corner for every `ω`. -/
theorem integrableOn_fderiv_sq_sectorDirichletSingular {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    IntegrableOn (fun z => ‖fderiv ℝ (sectorDirichletSingular ω) z‖ ^ 2)
      (rotatedSector ω ∩ ball 0 1) := sorry

/-- **§3.1, `S_ω ∈ W^{2,p}` near the corner.** For `1 ≤ p < ∞`, the `p`-th power of the Hessian of
`S_ω` is integrable on the sector near the corner if and only if `a = π/ω` equals `1` or exceeds
`2 − 2/p`. The operator norm is used, which is equivalent to the Frobenius norm. -/
theorem integrableOn_hessian_rpow_sectorDirichletSingular_iff {ω p : ℝ} (hω : 0 < ω)
    (hω' : ω < 2 * π) (hp : 1 ≤ p) :
    IntegrableOn (fun z => ‖iteratedFDeriv ℝ 2 (sectorDirichletSingular ω) z‖ ^ p)
        (rotatedSector ω ∩ ball 0 1) ↔ ω = π ∨ 2 - 2 / p < π / ω := sorry

/-- §3.1's dual singular function `S_ω^− = Re z^{−π/ω}` in the rotated sector. -/
def sectorDirichletDual (ω : ℝ) (z : ℂ) : ℝ :=
  (z ^ (-(π / ω : ℝ) : ℂ)).re

/-- **§3.1.** `S_ω^−` is harmonic in the rotated sector. -/
theorem harmonicOnNhd_sectorDirichletDual {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    InnerProductSpace.HarmonicOnNhd (sectorDirichletDual ω) (rotatedSector ω) := sorry

/-- **§3.1.** `S_ω^−` vanishes on both sides of the rotated sector. -/
theorem sectorDirichletDual_eq_zero_of_arg {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) {z : ℂ}
    (hz : |Complex.arg z| = ω / 2) : sectorDirichletDual ω z = 0 := sorry

/-- **§3.1.** `S_ω^−` is square integrable on the sector near the corner if and only if `ω > π`. -/
theorem integrableOn_sq_sectorDirichletDual_iff {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    IntegrableOn (fun z => sectorDirichletDual ω z ^ 2) (rotatedSector ω ∩ ball 0 1) ↔ π < ω :=
  sorry

/-- §4.1's mixed singular function `Im √z = r^{1/2} sin(θ/2)` on the closed upper half-plane, with
Mathlib's principal power. -/
def mixedSingular (z : ℂ) : ℝ :=
  (z ^ (1 / 2 : ℂ)).im

/-- **§4.1.** The normal derivative of `Im √z` vanishes on the negative real axis: for `x < 0`,
the one-sided derivative in `y` at `y = 0` of `Im √(x + iy)` is `0`. -/
theorem hasDerivWithinAt_mixedSingular {x : ℝ} (hx : x < 0) :
    HasDerivWithinAt (fun y : ℝ => mixedSingular ((x : ℂ) + (y : ℂ) * Complex.I)) 0 (Ici 0) 0 :=
  sorry

/-- **§4.1.** `Im √z` is harmonic in the upper half-plane. -/
theorem harmonicOnNhd_mixedSingular :
    InnerProductSpace.HarmonicOnNhd mixedSingular {z : ℂ | 0 < z.im} := sorry

/-- **§4.1.** `Im √z` vanishes on the closed positive real axis. -/
theorem mixedSingular_ofReal {x : ℝ} (hx : 0 ≤ x) : mixedSingular (x : ℂ) = 0 := sorry

/-- §4.1's first Neumann singular function `Im z^{π/ω}` in the rotated sector, which is
`r^{π/ω} cos(πθ/ω)` up to sign in `K_ω`. -/
def sectorNeumannSingular (ω : ℝ) (z : ℂ) : ℝ :=
  (z ^ ((π / ω : ℝ) : ℂ)).im

/-- **§4.1.** `Im z^{π/ω}` is harmonic in the rotated sector. -/
theorem harmonicOnNhd_sectorNeumannSingular {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    InnerProductSpace.HarmonicOnNhd (sectorNeumannSingular ω) (rotatedSector ω) := sorry

/-- **§4.1.** The derivative of `Im z^{π/ω}` in the angle, along `iz`, vanishes on both sides of
the rotated sector: the Neumann condition. -/
theorem fderiv_sectorNeumannSingular_I_mul {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) {z : ℂ}
    (hz : |Complex.arg z| = ω / 2) :
    fderiv ℝ (sectorNeumannSingular ω) z (Complex.I * z) = 0 := sorry

/-- **§4.1, `H²` near a Neumann corner.** The squared Hessian of `Im z^{π/ω}` is integrable on the
sector near the corner if and only if `ω ≤ π`. The operator norm is used. -/
theorem integrableOn_hessian_sectorNeumannSingular_iff {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    IntegrableOn (fun z => ‖iteratedFDeriv ℝ 2 (sectorNeumannSingular ω) z‖ ^ 2)
        (rotatedSector ω ∩ ball 0 1) ↔ ω ≤ π := sorry

/-- §4.1's first mixed singular function `r^{π/(2ω)} sin(πθ/(2ω))` of `K_ω`, written in the rotated
sector, where `θ = arg z + ω/2`. -/
def sectorMixedSingular (ω : ℝ) (z : ℂ) : ℝ :=
  (Complex.exp ((π / 4 : ℝ) * Complex.I) * z ^ ((π / (2 * ω) : ℝ) : ℂ)).im

/-- **§4.1.** The mixed singular function is harmonic in the rotated sector. -/
theorem harmonicOnNhd_sectorMixedSingular {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    InnerProductSpace.HarmonicOnNhd (sectorMixedSingular ω) (rotatedSector ω) := sorry

/-- **§4.1.** The mixed singular function vanishes on the Dirichlet side `arg z = −ω/2`. -/
theorem sectorMixedSingular_eq_zero_of_arg {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) {z : ℂ}
    (hz : Complex.arg z = -(ω / 2)) : sectorMixedSingular ω z = 0 := sorry

/-- **§4.1.** The derivative of the mixed singular function in the angle, along `iz`, vanishes on
the Neumann side `arg z = ω/2`. -/
theorem fderiv_sectorMixedSingular_I_mul {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) {z : ℂ}
    (hz : Complex.arg z = ω / 2) :
    fderiv ℝ (sectorMixedSingular ω) z (Complex.I * z) = 0 := sorry

/-- **§4.1, `H²` near a corner with a change of condition.** The squared Hessian of the mixed
singular function is integrable on the sector near the corner if and only if `ω ≤ π/2`. The
operator norm is used. -/
theorem integrableOn_hessian_sectorMixedSingular_iff {ω : ℝ} (hω : 0 < ω) (hω' : ω < 2 * π) :
    IntegrableOn (fun z => ‖iteratedFDeriv ℝ 2 (sectorMixedSingular ω) z‖ ^ 2)
        (rotatedSector ω ∩ ball 0 1) ↔ ω ≤ π / 2 := sorry

/-! ### Layer 5: Hardy's inequality and the pencils of a sector -/

/-- **§5.1, Hardy's inequality** for `p = 2` on `ℝ^d ∖ {0}`: for `u` of class `C¹` with compact
support away from `0` and `2(γ − 1) + d ≠ 0`,
`∫ |x|^{2(γ−1)} u² ≤ (2/|2(γ − 1) + d|)² ∫ |x|^{2γ} (∂_r u)²`. -/
theorem kondratiev_hardy {u : EuclideanSpace ℝ (Fin d) → ℝ} (hu : ContDiff ℝ 1 u)
    (hc : HasCompactSupport u) (h0 : (0 : EuclideanSpace ℝ (Fin d)) ∉ tsupport u) {γ : ℝ}
    (hγ : 2 * (γ - 1) + d ≠ 0) :
    ∫ x, ‖x‖ ^ (2 * (γ - 1)) * u x ^ 2 ≤
      (2 / |2 * (γ - 1) + d|) ^ 2 * ∫ x, ‖x‖ ^ (2 * γ) * (fderiv ℝ u x (‖x‖⁻¹ • x)) ^ 2 := sorry

/-- **§5.3, the Dirichlet pencil of a sector.** `λ ∈ ℂ` is an eigenvalue, that is `φ″ + λ²φ = 0` on
`[0, ω]` with `φ(0) = φ(ω) = 0` has a solution that is not identically zero there, if and only if
`λ = kπ/ω` with `k ∈ ℤ ∖ {0}`. -/
theorem sector_dirichlet_pencil_iff {ω : ℝ} (hω : 0 < ω) (lam : ℂ) :
    (∃ φ : ℝ → ℂ, ContDiff ℝ 2 φ ∧ (∃ θ ∈ Icc 0 ω, φ θ ≠ 0) ∧
        (∀ θ ∈ Icc 0 ω, deriv (deriv φ) θ + lam ^ 2 * φ θ = 0) ∧ φ 0 = 0 ∧ φ ω = 0) ↔
      ∃ k : ℤ, k ≠ 0 ∧ lam = (k : ℂ) * π / ω := sorry

/-- **§5.3, the mixed pencil of a sector.** With `φ(0) = 0` and `φ′(ω) = 0`, the eigenvalues are
`λ = (k + 1/2)π/ω` with `k ∈ ℤ`. -/
theorem sector_mixed_pencil_iff {ω : ℝ} (hω : 0 < ω) (lam : ℂ) :
    (∃ φ : ℝ → ℂ, ContDiff ℝ 2 φ ∧ (∃ θ ∈ Icc 0 ω, φ θ ≠ 0) ∧
        (∀ θ ∈ Icc 0 ω, deriv (deriv φ) θ + lam ^ 2 * φ θ = 0) ∧ φ 0 = 0 ∧ deriv φ ω = 0) ↔
      ∃ k : ℤ, lam = ((k : ℂ) + 1 / 2) * π / ω := sorry

/-- **§5.3, the Neumann pencil of a sector.** With `φ′(0) = φ′(ω) = 0`, the eigenvalues are
`λ = kπ/ω` with `k ∈ ℤ`, `0` included (the constants). -/
theorem sector_neumann_pencil_iff {ω : ℝ} (hω : 0 < ω) (lam : ℂ) :
    (∃ φ : ℝ → ℂ, ContDiff ℝ 2 φ ∧ (∃ θ ∈ Icc 0 ω, φ θ ≠ 0) ∧
        (∀ θ ∈ Icc 0 ω, deriv (deriv φ) θ + lam ^ 2 * φ θ = 0) ∧ deriv φ 0 = 0 ∧
          deriv φ ω = 0) ↔
      ∃ k : ℤ, lam = (k : ℂ) * π / ω := sorry

/-! ### Layer 6: the vertex exponent of the Laplacian -/

/-- §6.3's exponent `λ⁺(μ) = −(d − 2)/2 + √(((d − 2)/2)² + μ)` of a cross-section eigenvalue `μ`. -/
def vertexExponent (d : ℕ) (μ : ℝ) : ℝ :=
  -((d : ℝ) - 2) / 2 + Real.sqrt ((((d : ℝ) - 2) / 2) ^ 2 + μ)

/-- **§6.3, sanity check of `vertexExponent`.** `λ⁺(μ)` solves `λ(λ + d − 2) = μ`. -/
theorem vertexExponent_mul_add (d : ℕ) {μ : ℝ} (hμ : 0 ≤ μ) :
    vertexExponent d μ * (vertexExponent d μ + d - 2) = μ := sorry

/-- **§6.3, sanity check of `vertexExponent`.** `λ⁺` is strictly increasing in `μ ≥ 0`. -/
theorem vertexExponent_strictMono (d : ℕ) : StrictMonoOn (vertexExponent d) (Ici 0) := sorry

/-- **§6.3, sanity check of `vertexExponent`, convex cones.**
`λ⁺(μ) ≥ 1` if and only if `μ ≥ d − 1`. -/
theorem one_le_vertexExponent_iff (d : ℕ) {μ : ℝ} (hμ : 0 ≤ μ) :
    1 ≤ vertexExponent d μ ↔ (d : ℝ) - 1 ≤ μ := sorry

/-- **§6.3, sanity check of `vertexExponent`, `H²` at a vertex in `ℝ³`.** `λ⁺(μ) > 1/2` if and
only if `μ > 3/4`. -/
theorem half_lt_vertexExponent_three_iff {μ : ℝ} (hμ : 0 ≤ μ) :
    1 / 2 < vertexExponent 3 μ ↔ 3 / 4 < μ := sorry

/-! ### Layer 10: biharmonic functions in an angle, and Moffatt's angle -/

/-- **§10.1, biharmonic functions in an angle.** For `λ ∉ {0, 1, −1}` the biharmonic functions
`r^{λ+1}F(θ)` (the stream function of a Stokes velocity `r^λΦ(θ)`, or the Airy function of a
plane-strain displacement) have
`F(θ) = c₀ cos((λ + 1)θ) + c₁ sin((λ + 1)θ) + c₂ cos((λ − 1)θ) + c₃ sin((λ − 1)θ)`, and the four
conditions `F(0) = F′(0) = F(ω) = F′(ω) = 0` have a solution `c ≠ 0` if and only if
`sin²(λω) = λ² sin²ω`. -/
theorem stokes_streamFunction_iff {ω : ℝ} (hω : 0 < ω) {lam : ℂ} (h0 : lam ≠ 0) (h1 : lam ≠ 1)
    (h1' : lam ≠ -1) :
    (∃ c : Fin 4 → ℂ, c ≠ 0 ∧ c 0 + c 2 = 0 ∧ (lam + 1) * c 1 + (lam - 1) * c 3 = 0 ∧
        c 0 * Complex.cos ((lam + 1) * ω) + c 1 * Complex.sin ((lam + 1) * ω) +
          c 2 * Complex.cos ((lam - 1) * ω) + c 3 * Complex.sin ((lam - 1) * ω) = 0 ∧
        -(lam + 1) * c 0 * Complex.sin ((lam + 1) * ω) +
          (lam + 1) * c 1 * Complex.cos ((lam + 1) * ω) -
          (lam - 1) * c 2 * Complex.sin ((lam - 1) * ω) +
          (lam - 1) * c 3 * Complex.cos ((lam - 1) * ω) = 0) ↔
      Complex.sin (lam * ω) ^ 2 = lam ^ 2 * (Real.sin ω : ℂ) ^ 2 := sorry

/-- **§10.1, biharmonic functions at `λ = 1`.** The biharmonic functions `r²F(θ)` have
`F(θ) = c₀ cos 2θ + c₁ sin 2θ + c₂ + c₃θ`, and the four conditions
`F(0) = F′(0) = F(ω) = F′(ω) = 0` have a solution `c ≠ 0` if and only if
`sin ω (sin ω − ω cos ω) = 0`. -/
theorem stokes_streamFunction_one_iff {ω : ℝ} (hω : 0 < ω) :
    (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ c 0 + c 2 = 0 ∧ 2 * c 1 + c 3 = 0 ∧
        c 0 * Real.cos (2 * ω) + c 1 * Real.sin (2 * ω) + c 2 + c 3 * ω = 0 ∧
        -2 * c 0 * Real.sin (2 * ω) + 2 * c 1 * Real.cos (2 * ω) + c 3 = 0) ↔
      Real.sin ω * (Real.sin ω - ω * Real.cos ω) = 0 := sorry

/-- **§10.1, biharmonic functions at `λ = 0`.** The biharmonic functions `rF(θ)` have
`F(θ) = c₀ cos θ + c₁ sin θ + c₂ θ cos θ + c₃ θ sin θ`, and for `ω > 0` the four conditions
`F(0) = F′(0) = F(ω) = F′(ω) = 0` force `c = 0`. -/
theorem stokes_streamFunction_zero_eq_zero {ω : ℝ} (hω : 0 < ω) {c : Fin 4 → ℝ}
    (h0 : c 0 = 0) (h0' : c 1 + c 2 = 0)
    (h1 : c 0 * Real.cos ω + c 1 * Real.sin ω + c 2 * ω * Real.cos ω + c 3 * ω * Real.sin ω = 0)
    (h1' : -c 0 * Real.sin ω + c 1 * Real.cos ω + c 2 * (Real.cos ω - ω * Real.sin ω) +
      c 3 * (Real.sin ω + ω * Real.cos ω) = 0) : c = 0 := sorry

/-- **§10.2, Moffatt's angle.** There is `ω_M ∈ (146.30°, 146.31°)` such that for `0 < ω < ω_M` no
real `λ > 0` other than `1` solves `sin²(λω) = λ² sin²ω`, while for `ω_M < ω < π` some real
`λ > 1` does. -/
theorem exists_moffatt_angle :
    ∃ ωM : ℝ, 146.30 / 180 * π < ωM ∧ ωM < 146.31 / 180 * π ∧
      (∀ ω ∈ Ioo 0 ωM, ∀ x : ℝ, 0 < x → x ≠ 1 →
        Real.sin (x * ω) ^ 2 ≠ x ^ 2 * Real.sin ω ^ 2) ∧
      (∀ ω ∈ Ioo ωM π, ∃ x : ℝ, 1 < x ∧
        Real.sin (x * ω) ^ 2 = x ^ 2 * Real.sin ω ^ 2) := sorry

end TauCetiRoadmap.EllipticProblemsOnNonsmoothDomains

end

end

/-! ### Supplier declarations at the pins (README, Exact supplier contracts) -/

#check @TauCeti.W1p0
#check @TauCeti.W1p
#check @TauCeti.W1p.value
#check @TauCeti.W1p.gradient
#check @TauCeti.Wkp
#check @TauCeti.Wkp.firstOrder
#check @TauCeti.Wkp.iteratedGradient
#check @TauCeti.IteratedGradient
#check @Set.IsLipschitzDomainWith
#check @TauCeti.W1p.frontierTrace
#check @IsCoercive.solutionOfFunctional
#check @ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector
#check @InnerProductSpace.instLaplacian
#check @InnerProductSpace.HarmonicOnNhd
#check @AnalyticAt.harmonicAt_re
#check @AnalyticAt.harmonicAt_im
#check @Complex.cpow
#check @Complex.arg
#check @Complex.sin_eq_zero_iff
#check @Complex.cos_eq_zero_iff
#check @gauge
#check @setOfPred_gauge_lt_one_eq_self_of_isOpen
#check @ContDiffBump
#check @MeasureTheory.convolution
#check @HasStrictFDerivAt.implicitFunction
#check @Matrix.trace
#check @Matrix.vecMulVec
#check @Matrix.IsHermitian.eigenvalues
#check @ContractingWith.fixedPoint
#check @AddCircle.fourierCoeffOn
#check @mellin
#check @mellin_comp_mul_left
#check @MeasureTheory.Lp.fourierTransformₗᵢ
#check @MeasureTheory.integral_fun_norm_addHaar
#check @homeomorphUnitSphereProd
#check @ContinuousLinearMap.IsFredholm
#check @Real.sin
#check @Real.cos
