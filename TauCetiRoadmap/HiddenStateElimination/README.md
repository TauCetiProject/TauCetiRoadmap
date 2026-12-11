# Roadmap: Hidden-state elimination and memory kernels

**Summary.** A linear system with visible and hidden state coordinates can be described exactly
using only its visible trajectory and the initial hidden state. Eliminating the hidden block
produces an instantaneous visible term, a convolution of past visible states with a matrix
kernel, and a separate source from the initial hidden state. This roadmap develops the
finite-dimensional discrete and continuous formulas, their resolvent form, and their
specialization to a finite density matrix read by partial trace. Two finite models distinguish
the existence of a kernel from the return of a particular hidden distinction.

The roadmap uses Mathlib's linear maps, finite sums and interval integrals, and Tau Ceti's
inhomogeneous ODE and partial-trace APIs. LinearSystemsAndControl supplies the neighboring
observability formulation. The first layer treats discrete updates, the second treats
bounded continuous generators, and the third instantiates the split on finite density matrices.

## Conventions

Use a fixed, time-independent block update or generator with letters a, b, c, d, in that
order across the visible and hidden rows. The states are x and y. An index k in the discrete
kernel counts steps inside the hidden sector, so k = 0 means bc. Use oriented integrals from
0 to t in the continuous prototype, interpreting t ≥ 0 as elapsed time. In complex finite
applications work over the underlying real normed space for the time derivative.

For the density application order the tensor factors visible, then environment. Write R for
the partial trace over the environment, J(σ) = σ ⊗ τ for a fixed reference state τ with
trace one, P = JR, and Q = I − P. Work on the ranges of P and Q when naming their generator
blocks. In particular, Qρ is a difference of operators. P is algebraically idempotent.

## Layer 1: Exact discrete elimination

### 1.1 Unroll the hidden recurrence

From xₙ₊₁ = axₙ + byₙ and yₙ₊₁ = cxₙ + dyₙ, prove

```text
yₙ = dⁿ y₀ + ∑_{0 ≤ j < n} d^(n−1−j) c xⱼ
xₙ₊₁ = axₙ + b dⁿ y₀ + ∑_{0 ≤ j < n} b d^(n−1−j) c xⱼ.
```

The first formula follows by induction and the second by substitution. Use the empty sum
at n = 0. Define Kₖ = bdᵏc and the separate source Iₙ = bdⁿy₀. A vanishing initial
hidden state makes I vanish independently of K.

*Needs:* Mathlib linear endomorphism powers, `LinearMap.comp`, and `Finset.sum_range_succ`.
The basis-free recurrence and visible elimination specialize to the matrix setting of
[LinearSystemsAndControl §1.3](../LinearSystemsAndControl/README.md#13-the-discrete-time-system),
which supplies `Matrix.discreteState_eq` and `Matrix.discreteState_eq_pow_mulVec_add`.

### 1.2 Which initial differences return

For two solutions with the same visible initial state, prove that all visible states agree
if and only if the two sequences of initial sources agree. Use additive cancellation for the
forward direction. In the reverse direction induct on time, using agreement of the histories
in the convolution. For finite-dimensional hidden spaces over a field, give the dimension
cutoff for equality of initial sources using Cayley–Hamilton on d.

*Needs:* §1.1; Mathlib additive cancellation and `LinearMap.aeval_self_charpoly`.
The finite cutoff here specializes the unobservable-subspace result in
[LinearSystemsAndControl §§2.1–2.2](../LinearSystemsAndControl/README.md#21-the-unobservable-subspace)
to the initial-source sequence. The matrix cutoff is supplied by
`Matrix.unobservableSubspace_eq_iInf_fin_card`.

**Check.** Take a = 0, c(x) = x e₁, d e₁ = e₂, d e₂ = 0, and b reading e₂.
The instantaneous K₀ vanishes while K₁ = 1 on the scalar visible space. From x₀ = 1 and y₀ = 0,
the first four visible values are 1, 0, 0, 1.

## Layer 2: Continuous elimination and the transformed equation

### 2.1 Variation of constants and the exact kernel

For bounded linear maps on real Banach spaces and differentiable solutions of
x′ = ax + by and y′ = cx + dy, prove

```text
y(t) = exp(td)y(0) + ∫₀ᵗ exp((t−s)d)c x(s) ds
x′(t) = ax(t) + b exp(td)y(0) + ∫₀ᵗ b exp((t−s)d)c x(s) ds.
```

Use the bounded inhomogeneous ODE theorem with forcing c x(t), then pass the bounded
map b through the interval integral. The memory kernel is u ↦ b exp(ud)c. In the
Schrödinger direct-sum specialization with ℏ = 1 the hidden propagator is exp(−iuD).
The matrix B exp(−iuD)B† occurs with a minus sign in the equation for x′, and the
initial-hidden-state term is −iB exp(−itD)y(0).

*Needs:* Mathlib `hasDerivAt_exp_smul_const'` and `ContinuousLinearMap.intervalIntegral_comp_comm`;
Tau Ceti `ContinuousLinearMap.existsUnique_hasDerivAt_add` and `ContinuousLinearMap.exp_add_smul_apply`.

### 2.2 Resolve the hidden block

Over ℂ, start from the algebraic block equations
`(zI − a)x̂ − bŷ = x₀` and `(zI − d)ŷ − cx̂ = y₀`. If zI − d is invertible, the
resulting operator on the visible component is zI − a − b(zI − d)⁻¹c, and the
hidden contribution to the right-hand side is b(zI − d)⁻¹y₀. Distinguish the Schur complement, the
whole displayed operator, from the memory transform b(zI − d)⁻¹c. State separately the
invertibility assumption for using the inverse of the visible operator.

For bounded d on a complex Banach hidden space and bounded input and readout maps c and b,
`LaplaceBridge.hasLaplace_bounded_exp_comp` proves operator-valued Bochner integrability
and the equality ℒ[b exp(td)c](z) = b(zI − d)⁻¹c for ‖d‖ < Re z. The visible output space
is complete. This identifies the transform of the kernel itself. The full transformed
trajectory equation also needs the hypotheses for transforming the trajectories and
their derivative and convolution. The scalar control d = 1, z = 1/2 has an existing
resolvent and Re z > 0 but a divergent Laplace integral.

*Needs:* §2.1; Mathlib matrix sums of blocks, matrix Schur complements and resolvents;
Tau Ceti's Laplace and bounded-generator resolvent APIs.

## Layer 3: Finite density matrices and readout

### 3.1 Density projection, kernel, and source

Prove RJ = I from the finite matrix partial trace of a tensor product and Tr τ = 1.
This gives P² = P. Apply §2.1 to the visible and hidden ranges of the Liouville
generator Lρ = −i[H,ρ] and transport the visible variable through R. For a finite
cycle channel apply §1.1 using its four blocks. If ρ_W and ρ_E are the actual initial
marginals, prove the decomposition

```text
Qρ₀ = (ρ₀ − ρ_W ⊗ ρ_E) + ρ_W ⊗ (ρ_E − τ).
```

It isolates the initial correlation from the difference between the actual and reference
environment states. Both can enter the source.

*Needs:* §§1.1, 2.1; Tau Ceti `Matrix.partialTraceRight` and
`Matrix.partialTraceRight_kronecker`; Mathlib matrix multiplication and commutators.

### 3.2 Positive and negative return controls

In the two-qubit exchange example, the span of ∣01⟩ and ∣10⟩ is invariant. On that
ordered basis the Hamiltonian is g times Pauli X plus a real scalar times the identity,
where g is real and nonzero. The visible Pauli Z acts there as diag(1, −1). Use the
initial states (∣01⟩ ± i∣10⟩)/√2. Compute their identical local marginals and their later
visible Pauli-Z readings ±sin(2gt), in the same order. The first positive time at
which the Pauli-Z measurement perfectly distinguishes them is π/(4|g|).

For dephasing H = g Z ⊗ Z with real nonzero g and reference τ = I/2, compute the
constant kernel −g²[Z,[Z,σ]]. The equal mixture of ∣00⟩ and ∣11⟩ and the equal mixture
of ∣01⟩ and ∣10⟩ both have visible marginal I/2 and both are stationary. The kernel is
nonzero on off-diagonal visible operators while these two preparations remain
indistinguishable. With reference τ = ∣0⟩⟨0∣ the visible-to-hidden generator block
vanishes. Pair the same visible state σ, with [Z,σ] ≠ 0, with each of the two
environment Z eigenstates. The initial visible derivatives are nonzero and opposite.
This checks initial-source visibility with a zero kernel.

*Needs:* §3.1; Mathlib complex scalars, finite matrix operations and trigonometric identities.

## Scope and ownership

This roadmap owns exact elimination in a fixed split and its finite model comparisons.
The unobservable subspace and stacked observability rank are supplied by
[LinearSystemsAndControl](../LinearSystemsAndControl/README.md#21-the-unobservable-subspace).
A claim of kernel decay, a Markov approximation, a price for postselection, and any physical
clock or thermodynamic interpretation require separate hypotheses and are outside this roadmap.

## Exact supplier contracts

### From Mathlib

- Linear maps, endomorphism multiplication, finite sums, and
  `LinearMap.aeval_self_charpoly` support the discrete recurrence and cutoff.
- `hasDerivAt_exp_smul_const'` and `ContinuousLinearMap.intervalIntegral_comp_comm`
  support differentiation and the continuous convolution.

### From Tau Ceti

- `TauCeti.Analysis.ODE.Inhomogeneous` supplies the inhomogeneous bounded linear ODE
  existence and uniqueness theorem.
- `TauCeti.Analysis.Normed.Operator.Exponential` supplies the scalar-parameter
  exponential composition rule.
- [ArithmeticDirichletSeriesPartII §0.1](../ArithmeticDirichletSeriesPartII/README.md#01-the-one-sided-laplace-transform)
  owns the underlying Laplace API. `TauCeti.Analysis.LaplaceTransform.Basic` supplies
  `HasLaplace`, and `Elementary` supplies the scalar exponential nonconvergence test.
  `TauCeti.Analysis.Semigroups.BoundedGenerator.Resolvent`
  and `TauCeti.Analysis.Semigroups.Resolvent.Complex` supply the bounded semigroup
  and complex resolvent identities used in the Laplace bridge.
- `TauCeti.LinearAlgebra.Matrix.Trace.Partial` supplies finite matrix partial trace,
  linearity and the Kronecker product computation.

## References

- Open Math Team B, lane B4, `LaplaceBridge.lean` and `Counterexamples.lean`.
- [Mathlib PR #40582](https://github.com/leanprover-community/mathlib4/pull/40582)
  proposes a one-sided Laplace API. The prototype uses Tau Ceti's pinned Laplace
  and semigroup APIs, including the transform introduced in
  [Tau Ceti PR #42499](https://github.com/TauCetiProject/TauCeti/pull/42499).
- [CSLib Frontier PR #8829](https://github.com/cslib-community/cslib-frontier/pull/8829)
  formalizes related Laplace-resolvent and finite-matrix transfer-function identities.
  The bounded-operator proof here uses Tau Ceti's complex semigroup resolvent and
  carries operator-norm convergence through the hidden-state kernel readout.
- Jeromie Beasley, *The Dirac Time of the Gigantefermion*, §10, §11.4 and Appendix C,
  [Zenodo manuscript v3.0.1](https://doi.org/10.5281/zenodo.22979186).
- S. Nakajima, *On Quantum Theory of Transport Phenomena*, Prog. Theor. Phys. 20
  (1958), [DOI](https://doi.org/10.1143/PTP.20.948).
- R. Zwanzig, *Ensemble Method in the Theory of Irreversibility*, J. Chem. Phys. 33
  (1960), [DOI](https://doi.org/10.1063/1.1731409).
