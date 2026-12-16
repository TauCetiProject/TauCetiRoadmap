# Roadmap: The open tight-binding chain: observables, standing waves, step time, and travel time

**Summary.** This roadmap builds the finite open tight-binding chain on `N` sites as matrices on `ℓ²(Fin N)`. Its Hamiltonian is `H = -t · A(P_N)`, minus the hopping `t` times the adjacency matrix of the path graph, and its position observable `X` is diagonal with entries `a (i + 1)`, where `a` is the lattice spacing. The chain has the standing waves `sin(π j (x + 1) / (N + 1))` as eigenvectors, with energies `-2 t cos(π j / (N + 1))`, and its fundamental transport mode is the normalized `j = 1` wave. From the largest eigenvalue `2 cos(π / (N + 1))` of the path come the maximal group velocity `c = 2 |a t| cos(π / (N + 1))` and the step time `τ = 1 / (2 |t| cos(π / (N + 1)))`. The lattice spacing cancels in `a / c = τ`, and at `N = 4` the velocity is `φ |a t|`, with `φ` the golden ratio. The last layer proves the travel-time bound: crossing `n` sites at a speed `0 < v ≤ c` takes at least `n` step times and, for `n ≥ 1`, with equality exactly at the speed limit.

The roadmap builds on `GraphSpectra`, whose path-graph spectrum (`SimpleGraph.adjSpectrum_pathGraph`, §2.6, and `SimpleGraph.largestEigenvalue_pathGraph`, the sine eigenvectors `TauCeti.pathSinVec`) is already in Tau Ceti and supplies every eigenvalue used here. Its chain operators are used by `TightBindingAlphaModel`, which states their Dirac form on `ℂ^N` and identifies the constant of `TightBindingCoherenceConstant` with an uncertainty ratio of the chain.

Layer 1 defines the chain, its observables and its fundamental mode and proves the standing-wave eigenvalue equation and the normalisation of the mode. Layer 2 defines the maximal group velocity and the step time, ties the velocity to the largest eigenvalue of the path, and proves their identities. Layer 3 proves the travel-time bound. Every object is a finite matrix or a real number attached to a finite chain: no continuum limit is taken.

## Conventions

- **Open path chain.** On `ℓ²(Fin N)` (`EuclideanSpace ℝ (Fin N)`), `SimpleGraph.pathGraph N` is Mathlib's `N`-vertex path graph, `openChainAdj N = (SimpleGraph.pathGraph N).adjMatrix ℝ`, and `openHamiltonian t N = (-t) • openChainAdj N` for the hopping `t : ℝ`. `TauCeti.pathSinVec N j x = Real.sin (Real.pi * j / (N + 1) * (x + 1))` is the Tau Ceti sine vector of the path.
- **Observables and state.** `positionOp a N` is the diagonal matrix with entries `a * ((i : ℝ) + 1)` for the lattice spacing `a : ℝ`, so positions are measured from one site before the chain (the physlib position operator of `PhyslibAlpha/CondensedMatter/TightBindingChain/Open/Basic.lean` has entries `a i`; variances and commutators agree, expectations differ by `a`); `expectation A ψ = ⟪ψ, A ψ⟫`, `variance A ψ = expectation (A ^ 2) ψ - (expectation A ψ) ^ 2`, and `modeOneState N` is `pathSinVec N 1` divided by its norm.
- **Velocity and step time.** `maxCurrent t a N = 2 * |a * t| * Real.cos (Real.pi / (N + 1))` and `tauStep t N = 1 / (2 * |t| * Real.cos (Real.pi / (N + 1)))`. The step-time convention is this roadmap's own: `stepTimeEnergyCost ħ τ = ħ / (2 * τ)` is the energy `E` with `E * τ = ħ / 2`, the energy that a time-energy product at the value `ħ / 2` assigns to the time `τ`, and `hoppingEnergyScale ħ t N = ħ * |t| * Real.cos (Real.pi / (N + 1))` is `ħ / 2` times the bandwidth `2 |t| cos (π / (N + 1))` of the top level of `H`.

## Layer 1: The chain, its observables, and its standing waves

### 1.1 Symmetry of the chain operators (`openChainAdj_isHermitian`, `openHamiltonian_isHermitian`, `positionOp_isHermitian`)

Prove that `openChainAdj N`, `openHamiltonian t N` and `positionOp a N` are real symmetric (`IsHermitian`). Sanity check: each is one library lemma, and `Suggested.lean` proves all three.

*Needs:* Mathlib `SimpleGraph.isHermitian_adjMatrix`, `Matrix.isHermitian_diagonal`.

### 1.2 Standing-wave eigenvectors (`openHamiltonian_mulVec_pathSinVec`)

Prove `openHamiltonian t N *ᵥ pathSinVec N j = (-2 * t * Real.cos (Real.pi * j / (N + 1))) • pathSinVec N j`.
*Source:* A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), §1.4.4 (*The path*, p. 9, eigenvalues `2 cos(π j / (n + 1))`).

*Needs:* Tau Ceti `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`.

### 1.3 Golden-ratio eigenvalue at `N = 4` (`two_mul_cos_pi_div_five_eq_goldenRatio`)

Prove `2 * Real.cos (Real.pi / 5) = Real.goldenRatio`. Sanity check: this is `SimpleGraph.largestEigenvalue_pathGraph_four` read through `SimpleGraph.largestEigenvalue_pathGraph`.

*Needs:* Mathlib `Real.cos_pi_div_five`, `Real.goldenRatio`.

### 1.4 The fundamental mode (`norm_modeOneState`, `openHamiltonian_mulVec_modeOneState`, `variance_positionOp_modeOneState_two`)

For `1 ≤ N`, prove `‖modeOneState N‖ = 1` and `openHamiltonian t N *ᵥ modeOneState N = (-2 * t * Real.cos (Real.pi / (N + 1))) • modeOneState N`. At `N = 2` the mode is `(1/√2, 1/√2)`, `⟨X⟩ = 3a/2` and `⟨X²⟩ = 5a²/2`; prove `variance (positionOp a 2) (modeOneState 2) = a ^ 2 / 4`.

*Needs:* §1.2.

*Check:* at `N = 0` the sine vector is empty, its norm is `0` and `modeOneState 0 = 0`: the normalisation needs `1 ≤ N`.

## Layer 2: Maximal group velocity, step time, and the step-time convention

### 2.1 Lattice-spacing cancellation (`tauStep_cancels_lattice_spacing`)

Prove `a / maxCurrent t a N = tauStep t N` for `0 < a`.

*Needs:* Mathlib.

*Check:* at `a = 1.3`, `t = 0.7`, `N = 4`, both sides equal `1 / (0.7 φ) ≈ 0.8829`.

### 2.2 Positivity of the step time (`tauStep_pos`)

Prove `0 < tauStep t N` for `t ≠ 0` and `2 ≤ N`.

*Needs:* Mathlib.

*Check:* at `N = 0` the cosine is `cos π = -1`, so `tauStep t 0 < 0`: the hypothesis on `N` is needed.

### 2.3 Golden-ratio maximal group velocity at `N = 4` (`maxCurrent_four_eq`)

Prove `maxCurrent t a 4 = Real.goldenRatio * |a * t|`. Sanity check: §1.3 after unfolding `maxCurrent`.

*Needs:* §1.3.

### 2.4 Step-time convention (`hoppingEnergyScale_eq_stepTimeEnergyCost`)

Prove `stepTimeEnergyCost ħ (tauStep t N) = hoppingEnergyScale ħ t N`. Sanity check: both sides unfold to `ħ |t| cos (π / (N + 1))` (both are `0` when `|t| cos (π / (N + 1)) = 0`).

*Needs:* Mathlib.

### 2.5 The maximal group velocity is the top of the path spectrum (`maxCurrent_eq_abs_mul_largestEigenvalue`)

For `1 ≤ N` (as `[Nonempty (Fin N)]`), prove `maxCurrent t a N = |a * t| * (SimpleGraph.pathGraph N).largestEigenvalue`. This ties `maxCurrent` to the operators of Layer 1: `|a t|` times the largest eigenvalue of `A(P_N)`.

*Needs:* Tau Ceti `SimpleGraph.largestEigenvalue_pathGraph`.

*Check:* at `N = 0` the formula gives `maxCurrent t a 0 = -2 |a t|`, which is not an eigenvalue of anything: the hypothesis is needed.

## Layer 3: Travel time on the lattice: the step bound

Layer 3 is the arithmetic consequence of §2.1 applied to `|a|`: for `a ≠ 0`, `tauStep t N = |a| / maxCurrent t a N`, so the travel time `n * |a| / v` over `n` sites at a speed `0 < v ≤ maxCurrent t a N` is at least `n` step times, and the lattice spacing drops out. That `maxCurrent t a N` bounds `|⟨J⟩|` in every state of the chain is the speed limit proved in physlib (`PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`, `CondensedMatter.TightBindingChain.abs_expectation_current_le`); no Tau Ceti roadmap owns that bound, and here `v` is a free speed below `maxCurrent t a N`, tied to the chain by §2.5. No time evolution is stated here, and no many-body Lieb–Robinson bound.

### 3.1 The step bound (`natCast_mul_tauStep_le`)

For `0 < v ≤ maxCurrent t a N`, prove `n * tauStep t N ≤ n * |a| / v`: crossing `n` sites at speed `v` takes at least `n` step times.

*Needs:* §2.1.

### 3.2 Saturation at the speed limit (`natCast_mul_tauStep_eq_iff`)

For `1 ≤ n` and `0 < v ≤ maxCurrent t a N`, prove `n * tauStep t N = n * |a| / v ↔ v = maxCurrent t a N`.
*Source:* the computation of §2.1. For the many-body bound see Lieb–Robinson (1972), §3 (*Local Commutativity*, unnumbered Theorem, p. 253), and in commutator form Nachtergaele–Sims (2006), Theorem 1, eq. (4), with the bound on `‖[τ_t(A), B]‖` in eq. (7); cited for context only, not used in the proofs.

*Needs:* §2.1.

*Check:* at `n = 0` both sides are `0` for every `v`, so the equivalence fails: `1 ≤ n` is needed.

## Scope and ownership

- This roadmap owns `openChainAdj`, `openHamiltonian`, `positionOp`, `expectation`, `variance`, `modeOneState`, `maxCurrent`, `tauStep`, `stepTimeEnergyCost` and `hoppingEnergyScale`.
- The path-graph spectrum and the sine vectors `pathSinVec` belong to `GraphSpectra` and are already in Tau Ceti; this roadmap does not restate them.
- The Dirac form of the chain on `ℂ^N` (complex position and current operators, the Robertson ratio of the fundamental mode, the maximal-current state and the velocity band) is `TightBindingAlphaModel` Layer 5.
- The bound `|⟨J⟩| ≤ maxCurrent t a N` in every state is owned by no Tau Ceti roadmap; `TightBindingAlphaModel` §5.3 states only its attainment at the maximal-current state.
- The operator-level speed limit and velocity band of the chain are formalized in physlib under `PhyslibAlpha/CondensedMatter/TightBindingChain/` (`Current/SpeedLimit.lean`, `VelocityBand/Basic.lean`); this roadmap builds the Mathlib-based chain independently and cites them as prior work.

## Exact supplier contracts

### From GraphSpectra

- §2.6: `TauCeti.pathSinVec` and `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` (`TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`), used in §1.2 and §1.4.
- `SimpleGraph.largestEigenvalue_pathGraph` (same file, already in Tau Ceti), stated with `SimpleGraph.largestEigenvalue` (`TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.lean`, the definition of SpectralGraphBounds 1.1), used in §2.5.

## References

- A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), DOI `10.1007/978-1-4614-1939-6`, §1.4.4 (*The path*, p. 9).
- E. H. Lieb and D. W. Robinson, *The finite group velocity of quantum spin systems*, Commun. Math. Phys. 28 (1972), no. 3, 251–257, DOI `10.1007/BF01645779`, §3, p. 253.
- B. Nachtergaele and R. Sims, *Lieb-Robinson bounds and the exponential clustering theorem*, Commun. Math. Phys. 265 (2006), 119–130, DOI `10.1007/s00220-006-1556-1`, arXiv `math-ph/0506030`, Theorem 1.
- `leanprover-community/physlib` (prior formalization): `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean` (`CondensedMatter.TightBindingChain.maxCurrent`, `CondensedMatter.TightBindingChain.abs_expectation_current_le`).
