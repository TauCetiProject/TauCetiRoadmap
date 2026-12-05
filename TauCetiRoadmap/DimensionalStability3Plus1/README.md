# Roadmap: Dimensional stability in 3 + 1 dimensions (classical and quantum Ehrenfest)

**Summary.** In $d$ spatial dimensions under Gauss's inverse-power law $F(r) = -k / r^{d-1}$ ($k > 0$), a circular orbit of radius $r_0$ under effective radial force $G(r) = L^2/r^3 - k/r^{d-1}$ has restoring derivative $G'(r_0) = (d - 4) k r_0^{-d}$, so circular orbits are linearly stable if and only if $d < 4$. On the quantum side, under a spatial dilation $\lambda > 0$, the kinetic–potential scaling functional $E(\lambda) = \lambda^2 T - k \lambda^{d-2} W$ ($T, W > 0$) is bounded below for every coupling $k > 0$ if and only if $d = 3$ among $d \ge 3$ (while $d = 4$ requires $k W \le T$ and $d \ge 5$ is unbounded below). Together, classical orbital stability and uniform-in-coupling quantum lower-boundedness among $d \ge 3$ hold if and only if $d = 3$, locking the spacetime dimension to $d + 1 = 4$ (with the $+1$ temporal axis taken by construction).

The results themselves are classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35). What this roadmap develops is a unified, constructive path from normed-plane geometry (Gołąb 1932) and inner-product space structure to the combined classical-and-quantum stability lock supporting the $3 + 1$ Minkowski setting. It builds on `LyapunovStabilityOfODEs` (to pass from $G'(r_0) < 0$ to ODE orbital stability), `QuantumFoundations` (unitary dilation group on $L^2(\mathbb{R}^d)$ and virial scaling), and `HardyHilbertAndCarlemanInequalities` (half-line Hardy inequality to upgrade dilation-orbit lower bounds to all states).

Layer 1 develops the classical radial force law and circular-orbit restoring rate. Layer 2 establishes the Gołąb extremal bounds and inner-product geometry underpinning the $d$-dimensional Euclidean background. Layer 3 develops the quantum dilation scaling functional, its extension to all $L^2(\mathbb{R}^d)$ states via Hardy's inequality, and the $d = 3$ uniqueness theorem. Layer 4 proves the combined $3 + 1$ dimensional-stability lock.

## Conventions

- **Spatial and spacetime dimension.** Throughout, $d : \mathbb{N}$ denotes the number of spatial axes, with $d \ge 3$ in the uniqueness theorems. Spacetime dimension is $d + 1$, where the single temporal axis enters by construction.
- **Inner-product background.** Classical radial dynamics and quantum kinetic energy are formulated on `EuclideanSpace ℝ (Fin d)` (or a finite-dimensional real inner-product space of dimension $d$), using Mathlib's `InnerProductSpace ℝ`.
- **Units and couplings.** Attraction strength $k : \mathbb{R}$, angular momentum $L : \mathbb{R}$, kinetic expectation $T : \mathbb{R}$, and potential expectation $W : \mathbb{R}$ are strictly positive unless stated otherwise.

## Layer 1: Classical orbital restoring rate and stability (Ehrenfest 1917)

1. **Effective radial force.** Define `radialForce (L k : ℝ) (d : ℕ) (r : ℝ) : ℝ := L ^ 2 / r ^ 3 - k * r ^ (1 - (d : ℤ))` for $r > 0$. Prove existence of a circular orbit ($G(r_0) = 0$) for any $r_0 > 0, k > 0$ via $L^2 = k r_0^{4 - d}$.
2. **Restoring derivative identity.** Prove that at any circular orbit $r_0 > 0$ ($G(r_0) = 0$), `deriv (radialForce L k d) r₀ = (d - 4) * k * r₀ ^ (-(d : ℤ))`, and in particular vanishes for $d = 4$.
3. **Linearized stability equivalence.** For $k > 0$ and $r_0 > 0$ with $G(r_0) = 0$, prove `deriv (radialForce L k d) r₀ < 0 ↔ d < 4`. Deduce that among $d \ge 3$, every circular orbit has negative restoring derivative if and only if $d = 3$.
4. **ODE Lyapunov stability.** Connect $G'(r_0) < 0$ to radial Lyapunov stability of the planar/central-force ODE around $r_0$ using `LyapunovStabilityOfODEs`.

## Layer 2: Normed-plane extremes and inner-product geometry (Gołąb 1932)

1. **Hexagonal and square unit circles.** Formalize the planar norms whose unit circles have self-perimeters $\pi_{\text{hex}} = 3$ and $\pi_{\text{sq}} = 4$, and prove the failure of the parallelogram law for the hexagonal norm.
2. **Archimedes perimeter limit.** Using Mathlib's `InnerProductSpace` and Cauchy–Schwarz, prove that the inscribed $2n$-gon perimeter $2 n \sin(\pi / n)$ converges to $2\pi$ and stays strictly below $2\pi$.
3. **Dimensional Pauli/Clifford frame.** Record the anticommuting $2 \times 2$ Hermitian triple on $\mathbb{C}^2$ (maximal three spatial axes) and the Cauchy–Schwarz operator bound $-\|H\| \|\psi\|^2 \le \operatorname{Re}\langle \psi, H\psi \rangle$ on $\mathbb{C}^d$.

## Layer 3: Quantum dilation stability and all-state lower bounds

1. **Dilation scaling functional.** Define `dilationEnergy (d : ℕ) (k T W lam : ℝ) : ℝ := lam ^ 2 * T - k * lam ^ (d - 2) * W`.
2. **Sharp dimension classification.** For $T > 0$ and $W > 0$:
   - In $d = 3$, prove $\lambda^2 T - k \lambda W \ge -(k W)^2 / (4 T)$ for all $\lambda \in \mathbb{R}$.
   - In $d = 4$, prove `BddBelow` along $\lambda > 0$ if and only if $k W \le T$.
   - In $d \ge 5$, prove $\lambda^2 T - k \lambda^{d-2} W \to -\infty$ as $\lambda \to +\infty$.
3. **All-coupling uniqueness.** Among $d \ge 3$, prove that `dilationEnergy d k T W` is bounded below on $(0, \infty)$ for all $k > 0$ if and only if $d = 3$.
4. **Unitary dilation group and all-state bound.** Using `QuantumFoundations` (§8.1, §9.5) and the half-line Hardy inequality from `HardyHilbertAndCarlemanInequalities`, upgrade the dilation-orbit bound to the full quadratic form of $-\Delta - k |x|^{-(d-2)}$ on $H^1(\mathbb{R}^d)$ for $d \ge 3$.

## Layer 4: Combined 3 + 1 dimensional lock

1. **Unified criterion (`spacetime_four_of_stability`).** For $d \ge 3$, prove that simultaneous classical circular-orbit stability (`AllCircularOrbitsStable d`) and coupling-uniform quantum lower-boundedness (`BddBelowAllCouplings d T W` for $T, W > 0$) hold if and only if $d + 1 = 4$.
2. **Check.** Verify that $d = 4$ fails both criteria (neutral classical orbits and critical coupling collapse $k W > T$) and $d = 5$ fails both (unstable classical orbits and unbounded-below quantum energy).

## Scope and ownership

- This roadmap owns the classical and quantum Ehrenfest dimensional-stability lock and the Gołąb–inner-product bridge connecting them.
- General ODE Lyapunov stability belongs to `LyapunovStabilityOfODEs`; unitary dilation groups and virial identities belong to `QuantumFoundations`; Hardy inequalities belong to `HardyHilbertAndCarlemanInequalities`.
- The $+1$ temporal axis and Minkowski signature are taken by construction; deriving Lorentzian signature from pre-geometric axioms is outside this roadmap's scope.

## Exact supplier contracts

### From `LyapunovStabilityOfODEs`
- Linearized stability theorem: negative derivative of the effective 1D radial potential/force at an equilibrium implies Lyapunov stability of the radial perturbation ODE.

### From `QuantumFoundations`
- Unitary dilation group on $L^2(\mathbb{R}^d)$ and scaling of the kinetic and homogeneous potential quadratic forms.

### From `HardyHilbertAndCarlemanInequalities`
- Half-line Hardy inequality $\int_0^\infty |u'(r)|^2 \, dr \ge \frac{1}{4} \int_0^\infty |u(r)/r|^2 \, dr$ (and its $d$-dimensional radial counterpart) to bound the full $H^1(\mathbb{R}^d)$ form below in $d = 3$.

## Provenance

A Mathlib-only Lean `v4.35.0` formalization of Layers 1, 2, 3 (items 1–3), and 4 (`spacetime_four_of_stability`, `0 sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`) exists as cited reference material at `https://github.com/naype888-cloud/nrs3-golab-Ehrenfest` (`NRS3Golab/Hexagon.lean`, `NRS3Golab/InnerProductPi.lean`, `NRS3Golab/OrbitStability.lean`, `NRS3Golab/QuantumStability.lean`, and `NRS3Golab/Dim31.lean`).

## References

- P. Ehrenfest, *In what way does it become manifest in the fundamental laws of physics that space has three dimensions?*, Proc. Amsterdam Acad. 20 (1917), 200–209.
- S. Gołąb, *Quelques problèmes métriques de la géométrie de Minkowski*, Trav. Acad. Mines Cracovie 6 (1932).
- F. R. Tangherlini, *Schwarzschild field in $n$ dimensions and the dimensionality of space problem*, Nuovo Cimento 27 (1963), 636–651.
- L. D. Landau and E. M. Lifshitz, *Quantum Mechanics: Non-Relativistic Theory*, §35 (Fall to the center).
