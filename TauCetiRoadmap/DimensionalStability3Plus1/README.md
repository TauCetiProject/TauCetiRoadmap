# Roadmap: Dimensional stability in 3 + 1 dimensions (classical and quantum Ehrenfest)

**Summary.** In `d` spatial dimensions under Gauss's inverse-power law `F(r) = -k / r^(d-1)` (`k > 0`), a circular orbit of radius `r₀` under the effective radial force `G(r) = L² / r³ - k / r^(d-1)` has restoring derivative `G'(r₀) = (d - 4) k r₀^(-d)`, so circular-orbit equilibria `(r₀, 0)` of the radial ODE `(r, v)' = (v, G(r))` on `(0, ∞) × ℝ` are Lyapunov stable if and only if `d < 4`. On the quantum side, under a spatial dilation `λ > 0`, the kinetic–potential scaling functional `E(λ) = λ² T - k λ^(d-2) W` (`T, W > 0`) is bounded below for every coupling `k > 0` if and only if `d = 3` among `d ≥ 3` (while `d = 4` requires `k W ≤ T` and `d ≥ 5` is unbounded below), matching the `C_c^∞(ℝ^d \ {0})` quadratic form classification of `-Δ - k |x|^(-(d-2))`. Together, classical Lyapunov orbital stability and uniform-in-coupling quantum lower-boundedness among `d ≥ 3` hold if and only if `d = 3` (`d + 1 = 4`, with the `+1` temporal axis taken by construction).

The results are classical (Ehrenfest 1918, communicated 1917; Landau–Lifshitz (1977), Vol. 3, §35; Tangherlini (1963) for the dimensionality-of-space selection, cited from its abstract only). The roadmap builds on `IntegrableSystems` (§4.2 planar central forces on `T*ℝ_(>0)`), `LyapunovStabilityOfODEs` (1.2 `IsLyapunovStable`), and `BertrandsTheoremAndTheKeplerProblem` (1.2 instability at a potential maximum), `QuantumFoundations` (§8.1 unitary dilation group on `L²(ℝ^d)` and virial scaling), `HardyHilbertAndCarlemanInequalities` (half-line Hardy inequality for radial reductions), and `HardyAndRellichInequalitiesInSeveralVariables` (§1.1, §1.3 for the `d`-dimensional `C_c^∞(ℝ^d \ {0})` Hardy constant).

## Conventions

- **Spatial and spacetime dimension.** Throughout, `d : ℕ` denotes the number of spatial axes, with `d ≥ 3` in the uniqueness theorems. Spacetime dimension is `d + 1`, where the single temporal axis enters by construction.
- **Inner-product background.** Classical radial dynamics and quantum kinetic energy are formulated on `EuclideanSpace ℝ (Fin d)` using Mathlib's `InnerProductSpace ℝ`.
- **Effective radial force and restoring condition.** `radialForce L k d r = L ^ 2 / r ^ 3 - k * r ^ (1 - (d : ℤ))`. `AllCircularOrbitsStable d` is the restoring condition: for all `k > 0`, `r₀ > 0`, and `L : ℝ`, `radialForce L k d r₀ = 0 → deriv (radialForce L k d) r₀ < 0`.
- **Dilation scaling energy and coupling-uniform predicates.** `dilationEnergy d k T W lam = lam ^ 2 * T - k * lam ^ ((d : ℤ) - 2) * W`. `BddBelowAllCouplings d T W` means: for all `k > 0`, `(fun lam => dilationEnergy d k T W lam) '' Set.Ioi 0` is `BddBelow`. `QuantumCoulombStable d` means: for all `k > 0`, there exists `M : ℝ` such that `-M * ∫ u² ≤ ∫ ‖∇u‖² - k ∫ u² / ‖x‖^(d-2)` for all `u ∈ C_c^∞(ℝ^d \ {0})`.
- **Units and couplings.** Attraction strength `k : ℝ`, angular momentum `L : ℝ`, kinetic expectation `T : ℝ`, and potential expectation `W : ℝ` are strictly positive unless stated otherwise.

## Layer 1: Classical orbital restoring rate and Lyapunov stability (Ehrenfest 1918)

### 1.1 Effective radial force (`circular_orbit_exists`)

Define `radialForce (L k : ℝ) (d : ℕ) (r : ℝ) : ℝ := L ^ 2 / r ^ 3 - k * r ^ (1 - (d : ℤ))` and prove that for any `k > 0` and `r₀ > 0`, there exists `L : ℝ` with `radialForce L k d r₀ = 0` (`L² = k r₀^(4 - d)`).
*Source:* Ehrenfest (1918; communicated 1917), Proc. Amsterdam Acad. 20, 200–209, §1 (pp. 200–202) and Appendix I (pp. 205–206).

### 1.2 Restoring derivative identity (`deriv_radialForce_at_orbit`)

Prove that at any circular orbit `r₀ > 0` (`radialForce L k d r₀ = 0`), `deriv (radialForce L k d) r₀ = ((d : ℝ) - 4) * k * r₀ ^ (-(d : ℤ))`, and in particular vanishes for `d = 4`.
*Source:* Ehrenfest (1918; communicated 1917), Proc. Amsterdam Acad. 20, 200–209, §1 (pp. 200–202) and Appendix I (pp. 205–206). The identity `G'(r₀) = (d − 4) k r₀^(−d)` is a direct computation from `radialForce` (not quoted from Tangherlini).

### 1.3 Restoring-rate dimension equivalence (`deriv_radialForce_lt_zero_iff`, `allCircularOrbitsStable_iff`)

For `k > 0` and `r₀ > 0` with `radialForce L k d r₀ = 0`, prove `deriv (radialForce L k d) r₀ < 0 ↔ d < 4`, and deduce that among `d ≥ 3`, `AllCircularOrbitsStable d ↔ d = 3`.
*Source:* Ehrenfest (1918; communicated 1917), Proc. Amsterdam Acad. 20, 200–209, §1 (pp. 200–202) and Appendix I (pp. 205–206).

### 1.4 Nonlinear ODE Lyapunov stability and instability (`d = 3`, `d = 4`, `d ≥ 5`)

For the reduced radial system on `T*ℝ_(>0)` (`(r, v)' = (v, radialForce L k d r)` on `(0, ∞) × ℝ`, where the field is unbounded at `r = 0` and therefore does not extend `C¹` to all of `ℝ²`) with equilibrium `(r₀, 0)`, stability throughout (for `d = 3`, `d = 4`, `d ≥ 5`, and `4.1`) is `IsLyapunovStable` of `LyapunovStabilityOfODEs` 1.2 for the field `(r, v) ↦ (v, radialForce L k d r)` on `ℝ × ℝ` (the notion is local at `(r₀, 0)` and asks no regularity of the field at `r ≤ 0`):
- For `d = 3` (`G'(r₀) < 0`, with eigenvalues `±i√(-G'(r₀))` of zero real part, so linearization does not apply), `r₀` is a nondegenerate minimum of the effective potential `U_L(r) = L² / (2 r²) + U(r)`, where `U(r) = -k / ((d - 2) r^(d - 2))` (`U_L' = -G`, and `U_L''(r₀) = (3 U'(r₀) + r₀ U''(r₀)) / r₀ = (4 - d) k r₀^(-d)`), so `IntegrableSystems` §4.2 (with `m = 1`, `ℓ = L`, and `3 U' + r U'' = (4 - d) k r^(1 - d)`) gives a non-asymptotically Lyapunov-stable equilibrium of the reduced system on `T*ℝ_(>0)`.
- For `d = 4`, `L² = k` gives `G(r) = 0` for all `r > 0`, so `(r₀ + ε t, ε)` is a linearly drifting solution (not `IsLyapunovStable`).
- For `d ≥ 5` (`G'(r₀) > 0`), `r₀` is a nondegenerate maximum of `U_L` (`U_L''(r₀) < 0`), so `BertrandsTheoremAndTheKeplerProblem` 1.2 gives instability (its `U = -1/r³` check is `d = 5`).
*Source:* `SymplecticGeometry` / `IntegrableSystems` §4.2; `LyapunovStabilityOfODEs` 1.2; `BertrandsTheoremAndTheKeplerProblem` 1.2.

## Layer 2: Normed-plane unit circles and inscribed `n`-gon perimeter

### 2.1 Hexagonal and square unit circles

Formalize the planar norms on `ℝ²` whose unit circles have self-perimeters `6` (the hexagonal norm `‖(x, y)‖ = max(|x|, max(|y|, |x - y|))`, whose unit ball is the affinely regular hexagon with vertices `±(1, 0), ±(1, 1), ±(0, 1)`) and `8` (sup-norm square), and prove that the hexagonal norm fails the parallelogram law at `u = (1, 0)`, `v = (0, 1)` (`‖u + v‖² + ‖u - v‖² = 1 + 4 = 5 ≠ 4 = 2(‖u‖² + ‖v‖²)`).
*Source:* Gołąb (1932), Trav. Acad. Mines Cracovie 6, 1–79 (page range from index sources; original volume not consulted) (extremal unit-circle self-perimeters `6` and `8`, as stated in Martini–Shcherba (2013), Colloq. Math. 131, §1, p. 70; see also Martini–Swanepoel–Weiß, survey Part I, §7.4).

### 2.2 Regular `n`-gon perimeter (`ngonPerimeter_lt_two_pi`, `ngonPerimeter_tendsto`)

Define `ngonPerimeter n = 2 * (n : ℝ) * Real.sin (Real.pi / n)` (the perimeter of the regular `n`-gon inscribed in the unit circle). Prove `ngonPerimeter n < 2 * Real.pi` for `n ≥ 3` and `Tendsto ngonPerimeter atTop (𝓝 (2 * Real.pi))`.
*Source:* Mathlib (`Real.sin_lt`: `sin x < x` for `0 < x`; `Real.continuous_sinc` with `Real.sinc_zero`: `sinc` is continuous and `sinc 0 = 1`).

## Layer 3: Quantum dilation stability and quadratic-form lower bounds

### 3.1 Dilation scaling functional (`dilationEnergy`)

Define `dilationEnergy (d : ℕ) (k T W lam : ℝ) : ℝ := lam ^ 2 * T - k * lam ^ ((d : ℤ) - 2) * W`.
*Source:* Landau–Lifshitz (1977), Vol. 3, §35, pp. 114–116 (the scaling computation in this roadmap is the check; Tangherlini is not the source of this definition).

### 3.2 Sharp dimension classification (`dilationEnergy_three_ge`, `dilationEnergy_four_bddBelow_iff`, `dilationEnergy_tendsto_atBot`)

Prove:
- In `d = 3`, `-(k * W) ^ 2 / (4 * T) ≤ dilationEnergy 3 k T W lam` for all `lam ∈ ℝ` when `0 < T`.
- In `d = 4`, `BddBelow ((fun lam => dilationEnergy 4 k T W lam) '' Set.Ioi 0) ↔ k * W ≤ T`.
- In `d ≥ 5`, `Tendsto (fun lam => dilationEnergy d k T W lam) atTop atBot` for `k, W > 0`.
*Source:* Landau–Lifshitz (1977), Vol. 3, §35, pp. 114–116: for `U = -β/r²` the critical value is `γ = 2mβ/ħ² = 1/4` (fall to the centre for `γ > 1/4`), `d = 3`; the statement for general `d` is the scaling computation of 3.1 (a check, no external source).

### 3.3 All-coupling uniqueness (`bddBelowAllCouplings_iff`)

Among `d ≥ 3` with `T, W > 0`, prove `BddBelowAllCouplings d T W ↔ d = 3`.
*Source:* Tangherlini (1963), Nuovo Cimento 27, 636–651, per the Springer abstract (full text is paywalled; only the abstract was checked): the postulate of stable bound orbits or states singles out `n = 3`; for the `n`-dimensional Schrödinger hydrogen atom it excludes `n > 3`; the all-coupling statement for `-k / r^(d-2)` is proposed here as a check.

### 3.4 Unitary dilation group and `C_c^∞(ℝ^d \ {0})` quadratic-form classification (`coulombForm_three_ge`, `coulombForm_four_nonneg_iff`, `coulombForm_unbounded_of_five_le`)

Using `QuantumFoundations` §8.1 (unitary dilation scaling of kinetic and homogeneous potential forms) and Hardy's inequality (`HardyHilbertAndCarlemanInequalities` for the radial reduction on `(0, ∞)`, and `HardyAndRellichInequalitiesInSeveralVariables` §1.1, §1.3 for the `d`-dimensional `C_c^∞(ℝ^d \ {0})` Hardy constant `(d - 2)² / 4`), classify the quadratic form `q_k(u) = ∫ |∇u|² - k ∫ |u|² / |x|^(d-2)` on `C_c^∞(ℝ^d \ {0})`:
- `d = 3` (`coulombForm_three_ge`): bounded below by `-k² ‖u‖²` for every `k > 0` (from Hardy's constant `1/4` + Cauchy–Schwarz `W ≤ 2 ‖u‖ √T` and `3.2`: `T - k W ≥ T - 2 k ‖u‖ √T ≥ -k² ‖u‖²`; the bound `−k²‖u‖²` is not sharp; the sharp bound is `−(k²/4) ‖u‖²` (hydrogen ground-state scale, `ħ = 2m = 1`), from `HardyAndRellichInequalitiesInSeveralVariables` 1.1 at `p = 1, s = 0, n = 3` (constant `1/2`) applied to `|u|²`: `∫ |u|² / |x| ≤ ½ ∫ |∇|u|²| ≤ ‖u‖ ‖∇u‖`, hence `T - k W ≥ T - k ‖u‖ √T ≥ -(k²/4) ‖u‖²`; in `Suggested.lean`, `coulombForm_three_ge` is stated on all of `C_c^∞(ℝ³)` rather than `C_c^∞(ℝ³ \ {0})`, since `1/|x|` is locally integrable in `ℝ³`).
- `d = 4` (`coulombForm_four_nonneg_iff`): nonnegative on `C_c^∞(ℝ⁴ \ {0})` if and only if `k ≤ (4 - 2)² / 4 = 1`.
- `d ≥ 5` (`coulombForm_unbounded_of_five_le`): unbounded below relative to `‖u‖²` for every `k > 0` (by dilation scaling `λ² T - k λ^(d - 2) W → -∞`).
*Source:* Landau–Lifshitz (1977), Vol. 3, §35, pp. 114–116; `HardyAndRellichInequalitiesInSeveralVariables` §1.1, §1.3; `QuantumFoundations` §8.1.

## Layer 4: Combined 3 + 1 dimensional lock

### 4.1 Object-level stability lock (`quantumCoulombStable_iff`, `spacetime_four_of_stability`)

For `d ≥ 3`, simultaneous classical Lyapunov stability of every circular-orbit equilibrium `(r₀, 0)` of the radial system on `T*ℝ_(>0)` (for all `k > 0, r₀ > 0`, via 1.4) and coupling-uniform lower-boundedness of the Schrödinger quadratic form (`QuantumCoulombStable d`, via 3.4) hold if and only if `d = 3` (`d + 1 = 4`). In `Suggested.lean`, `quantumCoulombStable_iff` states the quantum headline `QuantumCoulombStable d ↔ d = 3` on `C_c^∞(ℝ^d \ {0})`, and `spacetime_four_of_stability` states the scalar counterpart `(AllCircularOrbitsStable d ∧ BddBelowAllCouplings d T W) ↔ d + 1 = 4`.
*Source:* Ehrenfest (1918; communicated 1917), Proc. Amsterdam Acad. 20, 200–209; Tangherlini (1963), Nuovo Cimento 27, 636–651 (abstract only).

### 4.2 Check (`d = 4` and `d = 5`)

Verify that `d = 4` fails both criteria (linearly drifting circular-orbit perturbations `(r₀ + ε t, ε)` and critical collapse for `k > 1`) and `d = 5` fails both (positive-eigenvalue orbital instability and unbounded-below quantum energy for every `k > 0`).
*Source:* Ehrenfest (1918; communicated 1917); Tangherlini (1963, abstract only); Landau–Lifshitz (1977), Vol. 3, §35, pp. 114–116.

## Scope and ownership

- This roadmap owns the classical and quantum Ehrenfest dimensional-stability lock and the elementary `n`-gon / normed-plane checks listed above.
- General central-force Lyapunov stability on `T*ℝ_(>0)` belongs to `IntegrableSystems` / `BertrandsTheoremAndTheKeplerProblem`; unitary dilation groups and virial identities belong to `QuantumFoundations`; half-line Hardy inequalities belong to `HardyHilbertAndCarlemanInequalities`, and several-variable Hardy inequalities belong to `HardyAndRellichInequalitiesInSeveralVariables`.
- The `+1` temporal axis and Minkowski signature are taken by construction; deriving Lorentzian signature from pre-geometric axioms is outside this roadmap's scope.

## Exact supplier contracts

### From `LyapunovStabilityOfODEs`
- `LyapunovStabilityOfODEs` 1.2: the definition `IsLyapunovStable f x₀`.

### From `IntegrableSystems` and `BertrandsTheoremAndTheKeplerProblem`
- `IntegrableSystems` §4.2: nondegenerate minimum of the effective potential gives a Lyapunov-stable equilibrium of the reduced system on `T*ℝ_(>0)` (used for `d = 3` in 1.4).
- `BertrandsTheoremAndTheKeplerProblem` 1.2: instability at a nondegenerate maximum of the effective potential on `T*ℝ_(>0)` (used for `d ≥ 5` in 1.4).

### From `QuantumFoundations` §8.1
- Unitary dilation group on `L²(ℝ^d)` and scaling of the kinetic and homogeneous potential quadratic forms.

### From `HardyHilbertAndCarlemanInequalities` and `HardyAndRellichInequalitiesInSeveralVariables`
- `HardyHilbertAndCarlemanInequalities` (`hardy_deriv_le`): half-line Hardy inequality `∫₀^∞ |F'(x)|² dx ≥ (1 / 4) ∫₀^∞ |F(x) / x|² dx` under the hypothesis that `F` is absolutely continuous on every `[a, b] ⊂ (0, ∞)` with `F(x) → 0` as `x → 0⁺` (used for the radial reduction).
- `HardyAndRellichInequalitiesInSeveralVariables` §1.1, §1.3 (`p = 2, s = 0`, constant `(2 / (d - 2))²`): `d`-dimensional Hardy inequality on `C_c^∞(ℝ^d \ {0})` for `d ≥ 3` (needed for `d = 4` non-radial functions in 3.4); §1.1 at `p = 1, s = 0, n = 3` (constant `1/2`) for the sharp constant `−k²/4` in 3.4.

## Provenance

Prior Mathlib formalization of the scalar layers exists at `https://github.com/naype888-cloud/nrs3-golab-Ehrenfest`.

## References

- P. Ehrenfest, *In what way does it become manifest in the fundamental laws of physics that space has three dimensions?*, Proc. Amsterdam Acad., vol. 20 (1918), pp. 200–209 (communicated 26 May 1917).
- S. Gołąb, *Quelques problèmes métriques de la géométrie de Minkowski* (in Polish, French summary), Trav. Acad. Mines Cracovie (Prace Akademii Górniczej w Krakowie) 6 (1932), 1–79, as stated in H. Martini and A. Shcherba, *On the stability of the unit circle with minimal self-perimeter in normed planes*, Colloq. Math. 131 (2013), no. 1, 69–87, DOI `10.4064/cm131-1-7`, §1, p. 70; see also H. Martini, K. J. Swanepoel, and G. Weiß, *The geometry of Minkowski spaces — a survey. Part I*, §7.4 (*Circumference and area of the unit circle*, p. 40, ref. [74]), `arXiv:0708.2900`.
- F. R. Tangherlini, *Schwarzschild field in `n` dimensions and the dimensionality of space problem*, Nuovo Cimento 27 (1963), 636–651, DOI `10.1007/BF02784569`.
- L. D. Landau and E. M. Lifshitz, *Quantum Mechanics: Non-Relativistic Theory* (*Course of Theoretical Physics*, Vol. 3), 3rd revised ed., Pergamon, Oxford (1977), ISBN `0-08-020940-8`, §35 (*Fall of a particle to the centre*, pp. 114–116).
