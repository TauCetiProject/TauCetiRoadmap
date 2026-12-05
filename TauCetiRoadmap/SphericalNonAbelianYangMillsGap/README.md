# Roadmap: Spherical non-abelian Yang–Mills mass gap on continuous Euclidean ℝ⁴

**Summary.** This roadmap develops a constructive spectral-gap proof for non-abelian Yang–Mills fields on pure continuous Euclidean $\mathbb{R}^4$, formulated on a closed sphere of radius $N$ ($N \to \infty$ without attaining $\infty$, geodesic curvature $2/N \to 0$) carrying $N_P$ admissible positions (finite or infinite) in a spherical Hilbert space. Rather than restricting to a discrete cubical lattice, the formulation captures the elementary relation between arbitrary non-abelian gauge groups (`SU(2)`, `SU(3)`, `SU(N)`) in any spherical Hilbert carrier.

The key step preventing collapse in the infinite-volume / continuum limit is the **decompactification of the temporal fibre**: in the canonical $\mathbb{R}^3 \times S^1$ setting, the compact temporal fibre $T$ protects the spectral floor; passing to the infinite continuous space $\mathbb{L}^1 \times \mathbb{R}^3 = \mathbb{R}^4$ by decompactifying $t$ into $L$ with $a = L \to \infty$, the Szegő asymptotic floor from $4$ to $\infty$ ensures that the Gaussian term never collapses and the shell defect satisfies $\sigma_R = 0$ on the boundary shell, preserving a strictly positive mass gap.

It builds on `QuantumFoundations` (Hilbert-space operators, spectral gap, and tensor products), `RelativisticQuantumFieldTheory` (Euclidean-to-Wightman positivity/axiomatic interface), and `YangMillsConnectionsAndCaloricGauge` (compact non-abelian Lie groups `G` with `Ad(G)`-invariant inner products).

Layer 1 develops the closed spherical geometry of radius $N \to \infty$ ($2/N \to 0$) and the spherical Hilbert carrier with $N_P$ admissible positions. Layer 2 establishes the elementary non-abelian relation and transfer/surgery estimates across `SU(2)`, `SU(3)`, and `SU(N)`. Layer 3 proves the decompactification step $\mathbb{R}^3 \times S^1 \to \mathbb{L}^1 \times \mathbb{R}^3 = \mathbb{R}^4$ with $a = L \to \infty$, the Szegő asymptotic lower bound from $4$ to $\infty$ without Gaussian collapse, and $\sigma_R = 0$ on the shell. Layer 4 establishes the unified positive mass gap and Wightman-interface bridge.

## Conventions

- **Euclidean carrier.** $\mathbb{R}^4$ is `EuclideanSpace ℝ (Fin 4)` equipped with its standard Euclidean norm, decomposed as $\mathbb{L}^1 \times \mathbb{R}^3$ under temporal decompactification $a = L$.
- **Closed spherical limit.** A closed sphere of radius $N \in \mathbb{N}$ ($N \ge 1$) has geodesic curvature $2 / N \to 0$ as $N \to \infty$ (`Filter.atTop`) and $N_P$ admissible positions (finite or countable/infinite), so chords converge to straight steps without boundary-opening artifacts.
- **Non-abelian gauge groups.** `G` is a compact non-abelian Lie group (in particular `SU(N)` for $N \ge 2$) acting on a spherical Hilbert space, with an `Ad(G)`-invariant inner product.

## Layer 1: Closed spherical geometry and spherical Hilbert carrier

1. **Closed sphere of radius $N \to \infty$.** Define the closed spherical carrier of radius $N$ with $N_P$ admissible positions (finite or infinite) in $\mathbb{R}^4$, proving geodesic curvature $2 / N \to 0$ and chord-step convergence to the flat Euclidean step as $N \to \infty$.
2. **Spherical Hilbert space.** Construct the spherical Hilbert carrier over the admissible positions and its tensor-product / surgery decomposition across shells.

## Layer 2: Elementary non-abelian relation across `SU(N)`

1. **Elementary non-abelian bound.** Prove the elementary spectral-gap and area-law relation holding uniformly across non-abelian groups (`SU(2)`, `SU(3)`, and general `SU(N)` bridge) in any spherical Hilbert carrier.
2. **Transfer and surgery closure.** Establish the transfer-operator and shell-surgery lower bounds relating interior couplings to the boundary shell defect.

## Layer 3: Temporal decompactification and Szegő asymptotic non-collapse

1. **From $\mathbb{R}^3 \times S^1$ to $\mathbb{L}^1 \times \mathbb{R}^3 = \mathbb{R}^4$.** Formalize the decompactification of the compact temporal fibre $T$ into $L$ with $a = L \to \infty$, passing from the canonical $\mathbb{R}^3 \times S^1$ regime to infinite continuous $\mathbb{R}^4$.
2. **Szegő asymptotic floor ($4 \to \infty$).** Prove that the Szegő asymptotic bound from $4$ to $\infty$ prevents the Gaussian term from collapsing in the $a = L \to \infty$ limit.
3. **Vanishing shell defect.** Prove $\sigma_R = 0$ on the outer spherical shell, ensuring no boundary leakage erodes the interior spectral floor.

## Layer 4: Unified mass gap and Wightman bridge

1. **Master spectral gap (`total_unified_gap_master_bridge`).** Combine the non-abelian transfer/surgery floor, the Szegő non-collapse bound, and $\sigma_R = 0$ on the shell to prove a strictly positive unified mass gap $\Delta > 0$.
2. **Wightman interface (`YM_mass_gap_wightman`).** Package the strictly positive mass gap against the Euclidean/Wightman spectral-condition interface.
3. **Check.** Verify that in the abelian `U(1)` limit the non-abelian commutator floor vanishes as expected, whereas for `SU(N)` ($N \ge 2$) the unified gap remains strictly positive as $N \to \infty$ and $a = L \to \infty$.

## Scope and ownership

- This roadmap owns the spherical-Hilbert non-abelian mass-gap construction on continuous $\mathbb{R}^4$, the temporal decompactification $a = L$, and the Szegő asymptotic non-collapse proof.
- Caloric-gauge PDE theory belongs to `YangMillsConnectionsAndCaloricGauge`; general Wightman/Osterwalder–Schrader reconstruction belongs to `RelativisticQuantumFieldTheory`; general Hilbert-space spectral theory belongs to `QuantumFoundations`.

## Exact supplier contracts

### From `QuantumFoundations`
- Self-adjoint operator spectral-gap definitions, quadratic-form lower bounds, and tensor-product Hilbert-space infrastructure.

### From `RelativisticQuantumFieldTheory`
- Euclidean-to-Wightman spectral-condition interface for the mass-gap statement.

### From `YangMillsConnectionsAndCaloricGauge`
- Compact non-abelian Lie group structure (`SU(N)`) and `Ad(G)`-invariant inner-product conventions.

## Provenance

A Mathlib-based Lean 4 formalization (`0 sorry`, standard axioms) of the unified gap, `SU(2)`/`SU(3)`/`SU(N)` bridges, surgery gap closure, Szegő bound, and Wightman mass-gap bridge exists as cited reference material at `https://github.com/naype888-cloud/YM-By-Perelmans-surgery-method` (`src/TotalUnifiedGap.lean`, `src/SurgeryGapClosure.lean`, `src/SUNBridge.lean`, `src/SU2-SU3.lean`, `src/TransferBridge.lean`), together with the spherical diameter limit in `https://github.com/naype888-cloud/nrs3-tightbinding`.

## References

- A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute Millennium Problem Description (2000).
- G. Szegő, *Orthogonal Polynomials*, AMS Colloquium Publications 23 (1939).
- G. Perelman, *The entropy formula for the Ricci flow and its geometric applications* (2002) and *Ricci flow with surgery on three-manifolds* (2003).
