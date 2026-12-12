# Roadmap: Projector geometry and the quantum geometric tensor

**Summary.** Represent a finite-dimensional complex subspace by its orthogonal projector. The
linearized projector equation puts its first variations in the two off-diagonal blocks.
The trace pairing on these variations is a Gram pairing. Its real part is the metric and
its imaginary part bounds the curvature through the Gram determinant. The same block
decomposition gives a double commutator that extracts the tangent part of a matrix, and an exact
Fisher-information formula for the density matrix obtained by dividing a projector by its rank.

Mathlib supplies the matrix trace, conjugate transpose, and positive semidefinite matrix
calculus. Tau Ceti's QuantumFoundations specifies the projection and density-state setting.
Its Fubini–Study and principal-angle interfaces describe neighboring geometry on lines and
pairs of subspaces, respectively. This roadmap builds the finite-dimensional derivative
identities directly on orthogonal projectors. The first layer treats the tangent equation,
the second builds the trace pairing and its bound, and the third treats the two response
identities.

## Conventions

Work with square complex matrices indexed by a finite type. Write P† for conjugate transpose
and Tr for the unnormalized matrix trace. An orthogonal projector is a matrix with Mathlib predicate `IsStarProjection` (P† = P and P² = P).
A variation V satisfies V† = V and V = PV + VP. The latter equation is also useful separately
in a unital ring, where it is called the tangent equation. Write P⊥ = I − P and use
[A,B] = AB − BA. Define Q(V,W) = Tr(PVW), g = Re Q and Ω = 2 Im Q.
The last sign fixes the convention here. A curvature convention with the opposite sign gives
the same squared bound.

For the normalized-state statements, fix a real scalar k > 0 with Tr P = k and use ρ = P/k.
The intended scalar is the positive rank of P. In the response equation use the first variation
δρ = V/k with the scalar k held fixed. Define Fisher information for the chosen self-adjoint
logarithmic derivative L by Re Tr(ρL²).

## Layer 1: Tangents of idempotents

### 1.1 Diagonal blocks and complement

In a unital ring, let P be idempotent. Prove that the tangent equation is equivalent to
PVP = 0 and P⊥VP⊥ = 0. In the forward direction, multiply by P on each side and cancel one
copy of PVP. Expand the complementary block using V = PV + VP. Prove the converse by expanding
the complementary block and substituting PVP = 0. In either case recover
V = PVP⊥ + P⊥VP. Prove that −V satisfies the tangent equation at P⊥. The complex-matrix
instance uses the same equation with the additional self-adjointness condition on V.

*Needs:* Mathlib `IsIdempotentElem`, unital ring operations, and matrix multiplication.

**Checks.** At P = diag(1, 0), the self-adjoint matrix diag(0, 1) kills the P corner but
fails the complementary condition and the tangent equation. At P = 0 and P = I the only
solution of the tangent equation is V = 0.

## Layer 2: The trace pairing, metric, and curvature

### 2.1 Frobenius and cross-block forms

For a self-adjoint idempotent P and self-adjoint V, prove
Tr(PVW) = Tr((VP)†(WP)) by cycling the trace and using P² = P.
For self-adjoint tangent variations V and W this is the entrywise Hermitian pairing of the
cross blocks P⊥VP and P⊥WP. Indeed PVP = PWP = 0 gives VP = P⊥VP and WP = P⊥WP.
Deduce conjugate symmetry and nonnegativity on the diagonal. For a finite indexed family of
variations, its matrix of pairings is the Gram matrix of the flattened cross blocks. A
null diagonal entry then forces the corresponding cross block to vanish, and self-adjointness
recovers the other block by conjugating. Thus the real pairing restricts to a metric on
the real space of self-adjoint solutions of the tangent equation.

*Needs:* §1.1; Mathlib matrix trace, conjugate transpose, complex conjugation and Gram matrices.

### 2.2 The two-direction bound

For two self-adjoint variations, form the two-column matrix of flattened VP and WP.
The determinant of its Gram matrix is nonnegative. Rewrite this as

```text
(Im Q(V,W))² ≤ g(V,V) g(W,W) − g(V,W)².
```

In the fixed curvature convention this gives Ω(V,W)² ≤ 4(g(V,V)g(W,W) − g(V,W)²).
In particular, g(V,V) = 0 forces Ω(V,W) = 0. The inequality itself only needs
self-adjointness of V and W, since the Frobenius formula has that weaker hypothesis.
Tangency is used when identifying the factors as cross blocks.

*Needs:* §2.1; Mathlib `Matrix.PosSemidef.det_nonneg`, `Matrix.det_fin_two`, and real arithmetic.

## Layer 3: Projector response

### 3.1 The double commutator

For an idempotent P and a matrix H, define the cross-block part
F = P⊥HP + PHP⊥. Prove F = [[H,P],P], that F satisfies the tangent equation at P, and
that F = 0 exactly when HP = PH. The last equivalence follows by multiplying on the two
opposite corners to recover the individual summands, then expanding P⊥. If H and P are
self-adjoint, the cross blocks are adjoints.

*Needs:* §1.1; Mathlib ring identities and conjugate transpose of a product.

### 3.2 The logarithmic derivative of a normalized projector

For k > 0, ρ = P/k, and a self-adjoint tangent variation V, show that L = 2V solves
Lρ + ρL = 2δρ with δρ = V/k. The solution follows from the tangent equation after
pulling out the scalar 1/k. Compute the Fisher information of this choice as
Re Tr(ρL²) = (4/k)g(V,V). At k = 1 this gives the pure-projector factor 4.
The target is existence of this solution. For a rank-deficient projector, adding a
self-adjoint operator supported on the complementary block preserves the anticommutator
equation.

*Needs:* §§1.1, 2.1; Mathlib scalar multiplication of matrices and linearity of the trace.

## Worked examples

- For P = diag(1, 0), take the self-adjoint tangent matrices
  V = [[0, 1], [1, 0]] and W = [[0, −i], [i, 0]]. Then Q(V,V) = Q(W,W) = 1
  and Q(V,W) = i. The curvature bound is attained, and the two-by-two complex Gram
  matrix is singular despite V and W being linearly independent over the reals.
- For P = diag(1, 0, 0), let V have entries 1 in positions (1,2), (2,1) and let W
  have entries 1 in (1,3), (3,1), numbering from 1. All other entries are zero.
  The metric diagonal is (1,1) and Q(V,W) = 0, so the curvature bound is strict.
- For P = diag(1,1,0), let V interchange the first and third coordinate directions
  with unit entries in the corresponding off-diagonal positions and zeros elsewhere.
  Then g(V,V) = 1, k = 2, and Re Tr((P/2)(2V)²) = 2. This distinguishes the
  normalized rank-two response from the pure-state factor 4.

## Scope and ownership

This roadmap owns the finite-dimensional projector identities and their response formulas.
The analytic construction of spectral projectors, adiabatic estimates, dissipation laws,
geodesic refraction, and experimental readouts stay outside this scope.
Tau Ceti already defines the rank-one Fubini–Study form, with its own normalization,
and supplies the principal-angle geometry of pairs of subspaces. The Fubini–Study convention is owned by [ComplexKahlerGeometry §7.2](../ComplexKahlerGeometry/README.md#72-tautological-bundles-and-the-fubini-study-form-k72). A comparison with
either interface would require its own conventions and theorems.

Research and source proofs are by Jeromie Beasley. The suggested proof fragments adapt the
MIT-licensed Lean archive accompanying the IQGT paper. The Gram determinant proof uses the
standard Cauchy–Schwarz or Gram positivity argument for the metric–curvature inequality.

## Exact supplier contracts

### From Mathlib

- `IsIdempotentElem` supplies P² = P in a unital ring. Matrix multiplication,
  `Matrix.conjTranspose_mul` and the scalar multiplication API supply the block and
  adjoint identities in Layers 1 and 3.
- `Matrix.trace_mul_comm`, `Matrix.trace_conjTranspose` and linearity of
  `Matrix.trace` support the Frobenius and response calculations.
- `Matrix.posSemidef_conjTranspose_mul_self`, `Matrix.PosSemidef.det_nonneg` and
  `Matrix.det_fin_two` supply the two-column determinant calculation.
- `Matrix.trace_conjTranspose_mul_self_eq_zero_iff` supplies the zero-norm test
  for the cross block.

### From Tau Ceti

The existing interfaces identify boundaries of ownership. The proof targets above use
Mathlib's finite matrix declarations directly.

- [QuantumFoundations](../QuantumFoundations/README.md) gives the projection and
  normal-state context.
- [Fubini–Study Hermitian form](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean)
  supplies the rank-one projective-space form.
- [Principal angles](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/InnerProductSpace/Projection/PrincipalAngle.lean)
  supplies angles of two already given subspaces.

## References

- Jeromie Beasley, *Intrinsic Quantum Geometric Tensor on the Grassmannian and
  Spectral Lower Bounds on Dissipation*, [paper and archive](https://doi.org/10.5281/zenodo.20768258).
  The projector, curvature, and normalized-state formulas are in §§2, 4.4, 5 and 6.
  [Lean source](https://github.com/dicipler-pixel/iqgt-grassmannian-lean).
- Rahul Roy, *Band geometry of fractional topological insulators*, Phys. Rev. B
  90, 165139 (2014), [arXiv:1208.2055](https://arxiv.org/abs/1208.2055).
- Samuel L. Braunstein and Carlton M. Caves, *Statistical distance and the geometry
  of quantum states*, Phys. Rev. Lett. 72, 3439–3443 (1994),
  [DOI](https://doi.org/10.1103/PhysRevLett.72.3439).
