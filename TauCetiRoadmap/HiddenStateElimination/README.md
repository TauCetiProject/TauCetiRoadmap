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

Work with modules X (visible) and Y (hidden) over a semiring. From xₙ₊₁ = axₙ + byₙ and yₙ₊₁ = cxₙ + dyₙ, prove

```text
yₙ = dⁿ y₀ + ∑_{0 ≤ j < n} d^(n−1−j) c xⱼ
xₙ₊₁ = axₙ + b dⁿ y₀ + ∑_{0 ≤ j < n} b d^(n−1−j) c xⱼ.
```

The first formula follows by induction and the second by substitution. Use the empty sum
at n = 0. Define Kₖ = bdᵏc and the separate source Iₙ = bdⁿy₀. A vanishing initial
hidden state makes I vanish independently of K. Lean: `hidden_variation_of_constants` and
`visible_memory_equation`, with `hiddenHistory`, `memoryKernel` and `initialSource`.

The kernel Kₖ = bdᵏc is the sequence of Markov parameters (the impulse response) of the
triple (d, c, b); its realization theory for matrices over a field is the subject of the
proposed roadmap MinimalRealizationsOfLinearSystems. The basis-free statement here is proved
without the matrix one; for matrices, Tau Ceti has `Matrix.discreteState_eq` and
`Matrix.discreteState_eq_pow_mulVec_add` (`TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.lean`),
and the formula is the route of
[LinearSystemsAndControl §1.3](../LinearSystemsAndControl/README.md#13-the-discrete-time-system).
(Proved here.)

*Needs:* Mathlib linear endomorphism powers, `LinearMap.comp`, and `Finset.sum_range_succ`.

### 1.2 Which initial differences return

Assume X is additively cancellative. For two solutions with the same visible initial state,
prove that all visible states agree if and only if the two sequences of initial sources agree
(`visible_history_eq_iff_source_eq`). Use additive cancellation for the forward direction. In
the reverse direction induct on time, using agreement of the histories in the convolution.
The cancellation hypothesis is needed: over the Boolean semiring with X = Y = {0, 1},
a = b = d = id and c = 0, the hidden states y₀ = 0 and y₀′ = 1 give the same visible sequence
1, 1, 1, … from x₀ = 1 but different sources.

For a finite-dimensional hidden space Y over a field, prove the cutoff: bdᵏy = 0 for every k
if and only if bdᵏy = 0 for every k < dim Y (`source_eq_zero_iff_lt_finrank`), using
Cayley–Hamilton on d. Applied to y₀ − y₀′ over a field this decides equality of the initial
sources from the first dim Y of them. (Proved here.)

The cutoff specializes the unobservable-subspace result of
[LinearSystemsAndControl §§2.1–2.2](../LinearSystemsAndControl/README.md#21-the-unobservable-subspace)
to the initial-source sequence; for matrices Tau Ceti has
`Matrix.unobservableSubspace_eq_iInf_fin_card`. The proof here does not use it.

*Needs:* §1.1; Mathlib additive cancellation and `LinearMap.aeval_self_charpoly`.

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

Continuity of x follows from its differentiability and is not assumed. Lean:
`hidden_continuous_elimination` and `visible_continuous_memory_equation`. Use the bounded
inhomogeneous ODE theorem with forcing c x(t), then pass the bounded map b through the
interval integral. The memory kernel is u ↦ b exp(ud)c. (Proved here; this is the standard
variation-of-constants formula for a bounded generator.)

For the Schrödinger direct-sum specialization take ℏ = 1, i(x, y)′ = H(x, y) with
H = [[A, B], [B†, D]]. Then a = −iA, b = −iB, c = −iB†, d = −iD, the hidden propagator is
exp(−iuD), the kernel is −B exp(−iuD)B†, and the initial-hidden-state term is −iB exp(−itD)y(0).

**Check.** On scalars, a = 0, b = 1, c = −1, d = 0, x(0) = 1, y(0) = 0 give x = cos,
y = −sin, kernel −1 and source 0, and indeed x′(t) = −sin t = ∫₀ᵗ (−1)·cos s ds. A second
line with d = −1 and the same b, c detects a kernel with the wrong orientation exp((s−t)d).

*Needs:* Mathlib `hasDerivAt_exp_smul_const'` and `ContinuousLinearMap.intervalIntegral_comp_comm`;
Tau Ceti `ContinuousLinearMap.existsUnique_hasDerivAt_add` and `ContinuousLinearMap.exp_add_smul_apply`.

### 2.2 Resolve the hidden block

Start from the algebraic block equations `(zI − a)x̂ − bŷ = x₀` and `(zI − d)ŷ − cx̂ = y₀`.
over any ring. If zI − d has a left inverse k, the resulting operator on the visible
component is zI − a − bkc, and the hidden contribution to the right-hand side is bky₀
(`transformed_visible_equation`, whose letters a and d stand for the shifted blocks
zI − a and zI − d). Distinguish the Schur complement, the whole displayed operator, from the
memory transform b(zI − d)⁻¹c. State separately the invertibility assumption for using the
inverse of the visible operator. (Proved here.)

For bounded d on a complex Banach hidden space and bounded input and readout maps c and b,
`LaplaceBridge.hasLaplace_bounded_exp_comp` proves operator-valued Bochner integrability
and the equality ℒ[b exp(td)c](z) = b(zI − d)⁻¹c for ‖d‖ < Re z. The visible output space
is complete. This identifies the transform of the kernel itself. (Proved here from Tau Ceti's
bounded-generator resolvent API.)

Then prove the transformed trajectory equation (`transformed_trajectory_equation`). Over ℂ,
let U and V be complex Banach spaces, a, b, c, d bounded, and x, y differentiable solutions
of the system of §2.1. Let G be the block operator on U × V with the sup norm. No further
hypothesis is needed: the solution is exp(tG)(x₀, y₀), so ‖x(t)‖ and ‖y(t)‖ are at most
exp(t‖G‖)·‖(x₀, y₀)‖ and both Laplace transforms x̂, ŷ exist for Re z > ‖G‖; there
‖d‖ ≤ ‖G‖ < Re z, so zI − d is invertible; the transform of x′ is z·x̂(z) − x₀; and bounded
maps pass through the Bochner integral. Hence, for Re z > ‖G‖,

```text
(zI − a − b(zI − d)⁻¹c) x̂(z) = x₀ + b(zI − d)⁻¹ y₀.
```

The half-plane cannot be replaced by Re z > 0 or by existence of the resolvent: the scalar
control d = 1, z = 1/2 has an existing resolvent and Re z > 0 but a divergent Laplace
integral, by Tau Ceti's scalar exponential nonconvergence test. (Proved here.)

*Needs:* §2.1; [ArithmeticDirichletSeriesPartII §0.1a](../ArithmeticDirichletSeriesPartII/README.md)
for the transform of a derivative; Mathlib block operators, Bochner integrals and resolvents;
Tau Ceti's Laplace and bounded-generator resolvent APIs.

## Layer 3: Finite density matrices and readout

### 3.1 Density projection, kernel, and source

**Check.** RJ = I follows by `simp` from `Matrix.partialTraceRight_kronecker` and Tr τ = 1.
This gives P² = P.

Let H be any complex matrix on the product index set (Hermiticity is not used) and let ρ
solve ρ′ = Lρ with Lρ = −i[H, ρ]. Give the matrices any norm (Lean uses the entrywise sup
norm; all norms on a finite-dimensional space are equivalent, so nothing depends on the
choice) and view the complex-linear maps as real-linear for the time derivative. Identify
the range of P with the visible matrices through J and R, and name the four blocks of L:
a = RLJ, b = RLQ restricted to the range of Q, c = QLJ and d = QLQ. Apply §2.1 to them.
With ρ_W(t) = Rρ(t), prove the density-matrix memory equation (`density_memory_equation`):

```text
ρ_W′(t) = RLJ ρ_W(t) + RLQ exp(t QLQ) Qρ₀ + ∫₀ᵗ RLQ exp((t−s) QLQ) QLJ ρ_W(s) ds.
```

Here QLQ maps the range of Q into itself, so the Lean statement may use it on the whole
matrix space. For H = g Z⊗Z and τ = I/2 this gives RLJ = 0 and the kernel −g²[Z,[Z,σ]] of §3.2.

For a discrete-time update ρₖ₊₁ = Φρₖ by a fixed linear map Φ of the joint matrices, apply
§1.1 with the blocks RΦJ, RΦQ, QΦJ and QΦQ (`density_discrete_memory_equation`):

```text
ρ_W(k+1) = RΦJ ρ_W(k) + RΦQ (QΦQ)ᵏ Qρ₀ + ∑_{0 ≤ j < k} RΦQ (QΦQ)^(k−1−j) QΦJ ρ_W(j).
```

This is the projection-operator (Nakajima–Zwanzig) equation in finite dimensions: Nakajima
(1958); Zwanzig (1960); Breuer and Petruccione, §9.1.1, eqs. (9.4)–(9.9), for the projection
P = tr_E(·) ⊗ τ and its properties, and §9.1.2 for the equation. The finite, exact form with
an explicit initial source is proved here.

If ρ_W and ρ_E are the actual initial marginals, prove the decomposition
(`irrelevant_part_decomposition`)

```text
Qρ₀ = (ρ₀ − ρ_W ⊗ ρ_E) + ρ_W ⊗ (ρ_E − τ).
```

It isolates the initial correlation from the difference between the actual and reference
environment states. Both can enter the source. (Proved here.)

*Needs:* §§1.1, 2.1; Tau Ceti `Matrix.partialTraceRight` and
`Matrix.partialTraceRight_kronecker`; Mathlib matrix norms, multiplication and commutators.

### 3.2 Positive and negative return controls

In the two-qubit exchange example take H = (g/2)(X⊗X + Y⊗Y) plus any real multiple of the
identity, with g real and nonzero. The span of ∣01⟩ and ∣10⟩ is invariant, and on that
ordered basis H is g times Pauli X plus a real scalar times the identity. The visible Pauli Z acts there as diag(1, −1). Use the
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
This checks initial-source visibility with a zero kernel. (Both models are computed here;
they are Checks, not Lean targets.)

*Needs:* §3.1; Mathlib complex scalars, finite matrix operations and trigonometric identities.

## Scope and ownership

This roadmap owns exact elimination in a fixed split and its finite model comparisons.
The unobservable subspace and stacked observability rank are supplied by
[LinearSystemsAndControl](../LinearSystemsAndControl/README.md#21-the-unobservable-subspace).
A claim of kernel decay, a Markov approximation, and any physical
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

- S. Nakajima, *On Quantum Theory of Transport Phenomena: Steady Diffusion*, Prog. Theor.
  Phys. 20 (1958), 948–959, [DOI](https://doi.org/10.1143/PTP.20.948). Cited at paper level.
- R. Zwanzig, *Ensemble Method in the Theory of Irreversibility*, J. Chem. Phys. 33 (1960),
  1338–1341, [DOI](https://doi.org/10.1063/1.1731409). Cited at paper level.
- H.-P. Breuer and F. Petruccione, *The Theory of Open Quantum Systems*, Oxford University
  Press (2002), Chapter 9, §9.1: §9.1.1 (p. 442), eqs. (9.4)–(9.9), the projection
  P = tr_E(·) ⊗ τ; §9.1.2 (p. 443), the Nakajima–Zwanzig equation.
- Supplementary: Jeromie Beasley, *The Dirac Time of the Gigantefermion*, §10, §11.4 and
  Appendix C, [Zenodo manuscript v3.0.1](https://doi.org/10.5281/zenodo.22979186)
  (unrefereed), for the physical motivation of Layer 3.
