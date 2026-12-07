# Roadmap: Dimensional stability in 3 + 1 dimensions (classical and quantum Ehrenfest)

**Summary.** In `d` spatial dimensions under Gauss's inverse-power law `F(r) = -k / r^(d-1)` (`k > 0`), a circular orbit of radius `r₀` under the effective radial force `G(r) = L² / r³ - k / r^(d-1)` has restoring derivative `G'(r₀) = (d - 4) k r₀^(-d)`, so circular-orbit equilibria `(r₀, 0)` of the radial ODE `(r, v)' = (v, G(r))` on `(0, ∞) × ℝ` are Lyapunov stable if and only if `d < 4`. On the quantum side, under a spatial dilation `λ > 0`, the kinetic–potential scaling functional `E(λ) = λ² T - k λ^(d-2) W` (`T, W > 0`) is bounded below for every coupling `k > 0` if and only if `d = 3` among `d ≥ 3` (while `d = 4` requires `k W ≤ T` and `d ≥ 5` is unbounded below), matching the `H¹(ℝ^d)` quadratic form classification of `-Δ - k |x|^(-(d-2))`. Together, classical Lyapunov orbital stability and uniform-in-coupling quantum lower-boundedness among `d ≥ 3` hold if and only if `d = 3` (`d + 1 = 4`, with the `+1` temporal axis taken by construction).

The results are classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35). The roadmap builds on `LyapunovStabilityOfODEs` (§3.1 energy-function Lyapunov stability and §5.3 positive-eigenvalue instability) and `IntegrableSystems` (§4.2 planar central forces), `QuantumFoundations` (unitary dilation group on `L²(ℝ^d)` and virial scaling), `HardyHilbertAndCarlemanInequalities` (half-line Hardy inequality for radial reductions), and `HardyAndRellichInequalitiesInSeveralVariables` (§1.1, §1.3 for the `d`-dimensional `H¹(ℝ^d)` Hardy constant).

## Conventions

- **Spatial and spacetime dimension.** Throughout, `d : ℕ` denotes the number of spatial axes, with `d ≥ 3` in the uniqueness theorems. Spacetime dimension is `d + 1`, where the single temporal axis enters by construction.
- **Inner-product background.** Classical radial dynamics and quantum kinetic energy are formulated on `EuclideanSpace ℝ (Fin d)` using Mathlib's `InnerProductSpace ℝ`.
- **Effective radial force and stability predicate.** `radialForce L k d r = L ^ 2 / r ^ 3 - k * r ^ (1 - (d : ℤ))`. `AllCircularOrbitsStable d` means: for all `k > 0`, `r₀ > 0`, and `L : ℝ`, `radialForce L k d r₀ = 0 → deriv (radialForce L k d) r₀ < 0`.
- **Dilation scaling energy and coupling-uniform predicate.** `dilationEnergy d k T W lam = lam ^ 2 * T - k * lam ^ ((d : ℤ) - 2) * W`. `BddBelowAllCouplings d T W` means: for all `k > 0`, `(fun lam => dilationEnergy d k T W lam) '' Set.Ioi 0` is `BddBelow`.
- **Units and couplings.** Attraction strength `k : ℝ`, angular momentum `L : ℝ`, kinetic expectation `T : ℝ`, and potential expectation `W : ℝ` are strictly positive unless stated otherwise.

## Layer 1: Classical orbital restoring rate and Lyapunov stability (Ehrenfest 1917)

### 1.1 Effective radial force (`circular_orbit_exists`)

Define `radialForce (L k : ℝ) (d : ℕ) (r : ℝ) : ℝ := L ^ 2 / r ^ 3 - k * r ^ (1 - (d : ℤ))` and prove that for any `k > 0` and `r₀ > 0`, there exists `L : ℝ` with `radialForce L k d r₀ = 0` (`L² = k r₀^(4 - d)`).
*Source:* Ehrenfest (1917), Proc. Amsterdam Acad. 20, 200–209, §1–2.

### 1.2 Restoring derivative identity (`deriv_radialForce_at_orbit`)

Prove that at any circular orbit `r₀ > 0` (`radialForce L k d r₀ = 0`), `deriv (radialForce L k d) r₀ = ((d : ℝ) - 4) * k * r₀ ^ (-(d : ℤ))`, and in particular vanishes for `d = 4`.
*Source:* Ehrenfest (1917), Proc. Amsterdam Acad. 20, 200–209, §2; Tangherlini (1963), Nuovo Cimento 27, 636–651, §2.

### 1.3 Restoring-rate dimension equivalence (`deriv_radialForce_lt_zero_iff`, `allCircularOrbitsStable_iff`)

For `k > 0` and `r₀ > 0` with `radialForce L k d r₀ = 0`, prove `deriv (radialForce L k d) r₀ < 0 ↔ d < 4`, and deduce that among `d ≥ 3`, `AllCircularOrbitsStable d ↔ d = 3`.
*Source:* Ehrenfest (1917), Proc. Amsterdam Acad. 20, 200–209, §2.

### 1.4 Nonlinear ODE Lyapunov stability and instability (`d = 3`, `d = 4`, `d ≥ 5`)

For the radial ODE `(r, v)' = (v, radialForce L k d r)` on `(0, ∞) × ℝ` with equilibrium `(r₀, 0)` (note that linearization gives eigenvalues `±i√(-G'(r₀))` with zero real part, so linearization does not apply):
- For `d = 3` (`G'(r₀) < 0`), construct the conserved energy Lyapunov function `V(r, v) = v² / 2 + U(r) - U(r₀)` (`U' = -G`), which is positive definite near `(r₀, 0)` and constant along solutions, and apply `LyapunovStabilityOfODEs` §3.1 (`isLyapunovStable_of_lyapunov`) / `IntegrableSystems` §4.2 to prove Lyapunov (non-asymptotic) stability.
- For `d = 4`, `G(r) = (L² - k) / r³ ≡ 0` on any circular orbit (`L² = k`), so `r'' = 0` and `(r₀, ε)` drifts linearly (`(r₀ + ε t, ε)`), giving instability.
- For `d ≥ 5`, `G'(r₀) > 0` gives the positive real eigenvalue `+√(G'(r₀))`, and `LyapunovStabilityOfODEs` §5.3 proves instability.
*Source:* `LyapunovStabilityOfODEs` §3.1 (`isLyapunovStable_of_lyapunov`), §5.3; `SymplecticGeometry` / `IntegrableSystems` §4.2.

## Layer 2: Normed-plane unit circles and inscribed `n`-gon perimeter

### 2.1 Hexagonal and square unit circles

Formalize the planar norms on `ℝ²` whose unit circles have self-perimeters `6` (regular hexagon, half-perimeter `3`) and `8` (sup-norm square, half-perimeter `4`), and prove that the hexagonal norm fails the parallelogram law.
*Source:* Gołąb (1932), Trav. Acad. Mines Cracovie 6 (extremal unit-circle self-perimeters `6` and `8`).

### 2.2 Regular `n`-gon perimeter (`ngonPerimeter_lt_two_pi`, `ngonPerimeter_tendsto`)

Define `ngonPerimeter n = 2 * (n : ℝ) * Real.sin (Real.pi / n)` (the perimeter of the regular `n`-gon inscribed in the unit circle). Prove `ngonPerimeter n < 2 * Real.pi` for `n ≥ 3` and `Tendsto ngonPerimeter atTop (𝓝 (2 * Real.pi))`.
*Source:* Mathlib (`Real.sin_lt`, `Real.continuous_sinc`).

## Layer 3: Quantum dilation stability and quadratic-form lower bounds

### 3.1 Dilation scaling functional (`dilationEnergy`)

Define `dilationEnergy (d : ℕ) (k T W lam : ℝ) : ℝ := lam ^ 2 * T - k * lam ^ ((d : ℤ) - 2) * W`.
*Source:* Tangherlini (1963), Nuovo Cimento 27, 636–651, §3; Landau–Lifshitz, *Quantum Mechanics*, §35.

### 3.2 Sharp dimension classification (`dilationEnergy_three_ge`, `dilationEnergy_four_bddBelow_iff`, `dilationEnergy_tendsto_atBot`)

Prove:
- In `d = 3`, `-(k * W) ^ 2 / (4 * T) ≤ dilationEnergy 3 k T W lam` for all `lam ∈ ℝ` when `0 < T`.
- In `d = 4`, `BddBelow ((fun lam => dilationEnergy 4 k T W lam) '' Set.Ioi 0) ↔ k * W ≤ T`.
- In `d ≥ 5`, `Tendsto (fun lam => dilationEnergy d k T W lam) atTop atBot` for `k, W > 0`.
*Source:* Landau–Lifshitz, *Quantum Mechanics*, §35 (fall to the center for `-β / r²` at `d = 3` and scaling instability).

### 3.3 All-coupling uniqueness (`bddBelowAllCouplings_iff`)

Among `d ≥ 3` with `T, W > 0`, prove `BddBelowAllCouplings d T W ↔ d = 3`.
*Source:* Tangherlini (1963), Nuovo Cimento 27, 636–651, §3.

### 3.4 Unitary dilation group and `H¹(ℝ^d)` quadratic-form classification

Using `QuantumFoundations` (unitary dilation scaling of kinetic and homogeneous potential forms) and Hardy's inequality (`HardyHilbertAndCarlemanInequalities` for the radial reduction on `(0, ∞)`, and `HardyAndRellichInequalitiesInSeveralVariables` §1.1, §1.3 for the `d`-dimensional `H¹(ℝ^d)` Hardy constant `(d - 2)² / 4`), classify the quadratic form `q_k(u) = ∫ |∇u|² - k ∫ |u|² / |x|^(d-2)` on `C_c^∞(ℝ^d \ {0})` / `H¹(ℝ^d)`:
- `d = 3`: bounded below by `-(k² / 4) ‖u‖²` for every `k > 0`.
- `d = 4`: bounded below on `C_c^∞(ℝ⁴ \ {0})` if and only if `k ≤ (4 - 2)² / 4 = 1`.
- `d ≥ 5`: unbounded below for every `k > 0` (by dilation scaling `λ² T - k λ^(d - 2) W → -∞`).
*Source:* Landau–Lifshitz §35; `HardyAndRellichInequalitiesInSeveralVariables` §1.1, §1.3; `QuantumFoundations`.

## Layer 4: Combined 3 + 1 dimensional lock

### 4.1 Object-level stability lock (`spacetime_four_of_stability`)

For `d ≥ 3`, simultaneous classical Lyapunov stability of every circular-orbit equilibrium `(r₀, 0)` of the radial ODE (for all `k > 0, r₀ > 0`, via 1.4) and lower-boundedness of the Schrödinger quadratic form of 3.4 for every `k > 0` hold if and only if `d = 3` (`d + 1 = 4`). In `Suggested.lean`, `spacetime_four_of_stability` states the scalar counterpart `(AllCircularOrbitsStable d ∧ BddBelowAllCouplings d T W) ↔ d + 1 = 4` for `T, W > 0`.
*Source:* Ehrenfest (1917), Proc. Amsterdam Acad. 20, 200–209; Tangherlini (1963), Nuovo Cimento 27, 636–651.

### 4.2 Check (`d = 4` and `d = 5`)

Verify that `d = 4` fails both criteria (linearly drifting circular-orbit perturbations `(r₀ + ε t, ε)` and critical collapse for `k > 1`) and `d = 5` fails both (positive-eigenvalue orbital instability and unbounded-below quantum energy for every `k > 0`).
*Source:* Ehrenfest (1917); Tangherlini (1963); Landau–Lifshitz §35.

## Scope and ownership

- This roadmap owns the classical and quantum Ehrenfest dimensional-stability lock and the elementary `n`-gon / normed-plane checks listed above.
- General ODE Lyapunov stability belongs to `LyapunovStabilityOfODEs` (and central-force Lyapunov functions to `IntegrableSystems`); unitary dilation groups and virial identities belong to `QuantumFoundations`; half-line Hardy inequalities belong to `HardyHilbertAndCarlemanInequalities`, and several-variable Hardy inequalities belong to `HardyAndRellichInequalitiesInSeveralVariables`.
- The `+1` temporal axis and Minkowski signature are taken by construction; deriving Lorentzian signature from pre-geometric axioms is outside this roadmap's scope.

## Exact supplier contracts

### From `LyapunovStabilityOfODEs` and `IntegrableSystems`
- `LyapunovStabilityOfODEs` §3.1 (`isLyapunovStable_of_lyapunov`) and `IntegrableSystems` §4.2 (energy function `V(r, v) = v² / 2 + U(r) - U(r₀)` with `U' = -G` for `G'(r₀) < 0`).
- `LyapunovStabilityOfODEs` §5.3 (instability when the linearization at `(r₀, 0)` has a positive real eigenvalue `+√(G'(r₀))`, used for `d ≥ 5`).

### From `QuantumFoundations`
- Unitary dilation group on `L²(ℝ^d)` and scaling of the kinetic and homogeneous potential quadratic forms.

### From `HardyHilbertAndCarlemanInequalities` and `HardyAndRellichInequalitiesInSeveralVariables`
- `HardyHilbertAndCarlemanInequalities` (`hardy_deriv_le`): half-line Hardy inequality `∫₀^∞ |F'(x)|² dx ≥ (1 / 4) ∫₀^∞ |F(x) / x|² dx` under the hypothesis that `F` is absolutely continuous on every `[a, b] ⊂ (0, ∞)` with `F(x) → 0` as `x → 0⁺` (used for the radial reduction).
- `HardyAndRellichInequalitiesInSeveralVariables` §1.1, §1.3 (`p = 2, s = 0`, constant `(2 / (d - 2))²`): `d`-dimensional `H¹(ℝ^d)` Hardy inequality on `C_c^∞(ℝ^d \ {0})` for `d ≥ 3` (needed for `d = 4` non-radial functions in 3.4).

## Provenance

Prior Mathlib formalization of the scalar layers exists at `https://github.com/naype888-cloud/nrs3-golab-Ehrenfest`.

## References

- P. Ehrenfest, *In what way does it become manifest in the fundamental laws of physics that space has three dimensions?*, Proc. Amsterdam Acad. 20 (1917), 200–209.
- S. Gołąb, *Quelques problèmes métriques de la géométrie de Minkowski*, Trav. Acad. Mines Cracovie 6 (1932).
- F. R. Tangherlini, *Schwarzschild field in `n` dimensions and the dimensionality of space problem*, Nuovo Cimento 27 (1963), 636–651.
- L. D. Landau and E. M. Lifshitz, *Quantum Mechanics: Non-Relativistic Theory*, §35 (Fall to the center).
