<!--tauceti-status:v1 {"roadmap":"TopologicalQuantumOrderAndSpectralStability","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"periodic cubes and collars (needs D9.LiebRobinson geometry); commuting positive terms, kernel projectors and the gap above the common kernel","state":"untouched"},{"id":"Layer 1","remaining":"TQO-1/TQO-2 definitions and local API; stabilizer criterion, BPT cleaning bound and the modified-toric counterexample","state":"untouched"},{"id":"Layer 2","remaining":"§2.1 decaying decompositions with cutoff and padding, §2.2 local commutators and second-order conjugation; §2.3 is done","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"aee0aed33072b814518e94f0a1a3e2e9a135e56c4c020437e0d6e253a1ba4bab","roadmap":"TopologicalQuantumOrderAndSpectralStability","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: TopologicalQuantumOrderAndSpectralStability

This file documents the status of the TopologicalQuantumOrderAndSpectralStability roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one piece of the roadmap is in place: the relative-boundedness spectrum estimate of §2.3, with its kernel and band-separation consequences. The topological-order conditions, the local block diagonalization, the multiscale flow, the band theorem, spectral-flow transport and the toric-code application have not begun.

### Named results

- **Spectral inclusion under a relative bound** — if `‖Wv‖ ≤ b‖Av‖` with `A ≥ 0` and `W` Hermitian, every eigenvalue of `A + W` lies in some `[λ(1−b), λ(1+b)]` with `λ` an eigenvalue of `A` (BHM Lemma 3.1); [`Matrix.PosSemidef.spectrum_add_subset_of_norm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/RelativeBound.html#Matrix.PosSemidef.spectrum_add_subset_of_norm_le).
- **The bounded-error form with an energy shift** — the same inclusion for any Hermitian `H` with `‖H − (A + W + c)‖ ≤ δ`, with every interval moved by `c` and widened by `δ`; [`Matrix.PosSemidef.spectrum_subset_of_norm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/RelativeBound.html#Matrix.PosSemidef.spectrum_subset_of_norm_le).
- **The ground band keeps the kernel's multiplicity** — when `b ≤ 1`, the nonzero eigenvalues of `A` are at least `γ` and `2δ < (1−b)γ`, exactly `dim ker A` eigenvalues of `H` lie within `δ` of `c`, and all the others are at least `c + (1−b)γ − δ`; [`Matrix.PosSemidef.card_abs_eigenvalues_sub_le_add_rank_of_norm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/RelativeBound.html#Matrix.PosSemidef.card_abs_eigenvalues_sub_le_add_rank_of_norm_le).
- **Separated bands keep their multiplicity** — an eigenvalue band of `A` whose gaps to the rest of the spectrum exceed the errors keeps its count after perturbation; [`Matrix.PosSemidef.card_eigenvalues_mem_Icc_eq_of_norm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/RelativeBound.html#Matrix.PosSemidef.card_eigenvalues_mem_Icc_eq_of_norm_le).
- **Ordered eigenvalues under a relative bound** — the operator version on a finite-dimensional inner product space compares the sorted eigenvalues of `H` with those of `T` index by index; [`LinearMap.IsPositive.abs_eigenvalues_sub_le_of_norm_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/RelativeBound.html#LinearMap.IsPositive.abs_eigenvalues_sub_le_of_norm_apply_le).

### Notable definitions and infrastructure

- **The relative bound as an operator inequality** — the bound `‖Wx‖ ≤ b‖Tx‖` is equivalent to `W² ≤ b²T²` ([`LinearMap.IsSymmetric.comp_self_le_smul_comp_self_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Positive/NormComparison.html#LinearMap.IsSymmetric.comp_self_le_smul_comp_self_iff)). This is the form in which the hypothesis can be checked once Layer 3.1 has counted excitation boxes.
- **Kernel stability** — a relatively bounded perturbation with `b < 1` leaves the kernel unchanged ([`LinearMap.ker_add_eq_ker_of_norm_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/RelativeBound.html#LinearMap.ker_add_eq_ker_of_norm_apply_le)). This is the abstract reason the ground space survives block-diagonal perturbations.

### Roadmap coverage

Layer 2 is partial. §2.3 is done, in both matrix and finite-dimensional operator form. The tree has nothing for §2.1 (decaying decompositions with cutoff and padding) or §2.2 (local commutators and second-order conjugation). Both depend on the D9.LiebRobinson and D9.SecondOrder material of OperatorAlgebraDynamics, which the tree index also lacks. Layers 0, 1, 3, 4 and 5 are untouched. The index has no periodic cubes, collars or commuting-term ground projectors, and no TQO-1 or TQO-2 conditions. It also has no stabilizer criterion, local inverse, Hamiltonian flow, band theorem, spectral-flow transport or toric-code consistency. What it does have are the native QuantumSpin inclusions and partial traces that Layers 0 and 1 are meant to build on.

## The frontier

- **Commuting positive terms and local ground projectors (§0.2)** — build `H₀ = ΣG_A`, the kernel projectors `P_A`, `P_B` and `P`, and the gap above the common kernel. This needs only finite-dimensional spectral calculus and the existing QuantumSpin inclusions.
- **TQO-1 and TQO-2 with their local API (§1.1)** — define local indistinguishability and reduced-kernel agreement on the native partial traces, and prove the annihilation consequence `O_A P = 0 ⇒ O_A P_B = 0`. This uses the QuantumErrorCorrection §§2.1–2.2 detectability statements.
- **Periodic cubes and collars (§0.1)** — prove that collared TQO blocks are proper embedded blocks at scale `r ≤ cL`. This is blocked on the D9.LiebRobinson cube geometry, which is not yet in the tree.
- **Decaying decompositions and local commutators (§§2.1–2.2)** — the cutoff, tail bound and padding for the retained labels, and the Hamiltonian-flow application of the commutator and second-order remainder. Both are blocked on D9.LiebRobinson and D9.SecondOrder.
- **Locally block-diagonal perturbations (§3.1)** — the first use of the new relative-bound lemma: produce the relative bound uniformly in `L` from TQO-1, TQO-2 and excitation counting. This needs §§1.1 and 2.1.
