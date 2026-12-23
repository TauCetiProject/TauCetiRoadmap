# Roadmap: certified block bounds for operator norms

**Summary.** Bound the norm of a continuous real inner product space operator using four bounds on the blocks of an approximation, an operator norm error and one unit test vector. Operator theory supplies the decomposition. Interval arithmetic and verified enclosures can consume the resulting endpoints. First control the two scalar coordinates, then the operator, then check finite rational certificates.

## Conventions

Write Q = 1 − P. Assume P linear and ⟨Px,Qy⟩ = 0 for all x,y. The comparison matrix has rows (a,c) and (b,d). The complement may be infinite dimensional. Completeness and finite rank are unnecessary.

## Layer 1: scalar comparison

### 1.1 The two-dimensional PSD criterion

For a nonnegative upper candidate u check the two column norms squared against u². Require (ac+bd)² ≤ (u²−a²−b²)(u²−c²−d²). Derive the Euclidean bound on every scalar pair, including degenerate diagonal terms (psd_form_nonneg and psd_quadratic_bound).

*Needs:* ordered field arithmetic and nonnegativity of squares.

**Check.** The all-ones matrix at u = 1 fails. At u = 2 it attains equality on (1,1).

## Layer 2: lift and perturb

### 2.1 Orthogonal block estimates and operator perturbation

For approximation S, bound PSP, QSP, PSQ, QSQ pointwise by a,b times the norm of Px and c,d times the norm of Qx respectively. Use orthogonality twice to obtain ‖Sx‖ ≤ u‖x‖. Given ‖T−S‖ ≤ ε and one unit x with ‖Sx‖ ≥ l, prove l−ε ≤ ‖T‖ ≤ u+ε (pythagoras_split, block_norm_bound, norm_enclosure).

*Needs:* Layer 1, Pythagoras, operator norm bounds and triangle inequalities.

## Layer 3: certificate soundness

### 3.1 Exact rational acceptance and soundness

Parse exactly seven rationals in order a,b,c,d,u,l,ε. Require a,b,c,d,u,ε nonnegative, the scalar test, l ≤ u and u−l+2ε ≤ w. Acceptance plus the analytic premises of Layer 2 implies an enclosure of width at most w. Prove the parsing equivalence and rejection at wrong lengths, failed comparison, negative error and excessive width (accept_sound, accept_iff, parse_some_iff, parse_length, reject_incomplete, reject_excess, reject_psd_failure, reject_negative, reject_wide, psdTest_cast).

*Needs:* Layers 1–2, decidable rational comparisons and ordered casts to the reals.

**Check.** At width 2 the identity bounds with l = −1 and ε = 0 pass. This deliberately preserves a signed lower estimate. Acceptance does not certify that the numerical error or complement bounds hold.

## Scope and ownership

This proposed area is adjacent to IntervalArithmeticAndVerifiedEnclosures. Reviewers may choose to place this extension there. This contributes a consumer of validated inputs. It makes no claim about a particular propagator.

## Exact supplier contracts

### From Mathlib

Use real inner product spaces, linear and continuous linear maps, the operator norm, rational casts and finite lists. No pending Tau Ceti theorem is assumed.

## References

Richard J. Reyes, WCT, wct-pde, revision 36b03a753811f1cc080b6e8c59c523438e2ac5cf, formal/D4Certificates/BlockEnclosure.lean, lines 47–76, 79–130 and accept_sound at 224. The [original implementation](https://github.com/rickyjreyes/wct-pde/blob/36b03a753811f1cc080b6e8c59c523438e2ac5cf/formal/D4Certificates/BlockEnclosure.lean) is credited to Richard J. Reyes, Independent Researcher, Wave Confinement Theory (WCT), [ORCID 0009-0005-5975-8718](https://orcid.org/0009-0005-5975-8718). The MIT notice is retained in LICENSE-source.txt. The source repository is access-restricted; the roadmap statement is self-contained. AI-assisted adaptation and verification used ChatGPT. No claim is made about the numerical output of any particular PDE.
