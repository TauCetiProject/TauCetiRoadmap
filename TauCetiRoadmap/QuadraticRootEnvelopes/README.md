# Roadmap: supporting lines for square roots of concave quadratics

**Summary.** On the real domain of a concave quadratic, a nonnegative stationary supporting line gives a strict minimum for a linear function minus the square root. This links real inequalities and one-variable optimization. A square identity yields the comparison without differentiating at a root.

## Conventions

Let D(x) = c + 2gx − bx² with real coefficients. Use the principal real square root only at points with D ≥ 0.

## Layer 1: squared gap

### 1.1 Algebraic identity at stationarity

Suppose D(x), D(y) ≥ 0 and a√D(y) = g−by. Show that the square of √D(y)+a(x−y) exceeds D(x) by exactly (a²+b)(x−y)² (tangent_gap).

*Needs:* real square roots and polynomial identities.

## Layer 2: strict comparison

### 2.1 Pointwise strict minimum

For b > 0 and x ≠ y require the line in Layer 1 to be nonnegative at x. Then ay−√D(y) < ax−√D(x) (strict_min). On a set containing y apply this pointwise under the same domain and sign hypotheses.

*Needs:* Layer 1 and strict monotonicity of squaring on nonnegative reals.

**Check.** With b=c=1 and g=a=y=0, compare x=1 against the minimum at zero. At x=y the gap vanishes.

## Layer 3: explicit stationary point and the exact minimum

### 3.1 Real domain and stationary value

For b,c > 0 put r = √((g²+bc)/(a²+b)) and y = (g−ar)/b. Prove the domain test
D(x) ≥ 0 iff (bx−g)² ≤ g²+bc. Show D(y) = r² > 0 and a√D(y) = g−by. In particular y is in the real domain.
At y the envelope ax−√D(x) has value (ag−√((a²+b)(g²+bc)))/b.

*Needs:* Mathlib real square root and ordered-field arithmetic.

### 3.2 Global minimizing point

For every x with D(x) ≥ 0 the line √D(y)+a(x−y) is strictly positive; prove this from
the domain inequality using a²+b > 0 and r > 0. Apply §2.1 to show that y is the unique
global minimizer on the entire real domain, not only in a neighborhood of y.

*Needs:* §§1.1, 2.1, 3.1.

### 3.3 Sharp threshold on the nonnegative domain

The stationary point y is positive if and only if g > a√c. If the inequality holds,
§3.2 gives the unique minimizer on x ≥ 0 with D(x) ≥ 0. Otherwise the minimizer on
that constrained domain is zero: for every x > 0 with D(x) ≥ 0 prove
−√c < ax−√D(x). Include the equality threshold g = a√c. This removes the model-specific
coefficient constraints of the originating finite-wavenumber theorem while keeping
the exact conclusion about the location and value of the minimum.

*Needs:* §§1.1, 2.1, 3.1, 3.2; Mathlib ordering and square-root identities.

**Check.** For a=0, b=c=1 and g=1 the stationary point is 1 with D(1)=2.
For a=1, b=c=1, g=1 it is zero, at the threshold.

## Scope and ownership

Offer as a compact real-analysis optimization package. Retain the physical dispersion polynomial, branch positivity under the original mass constraints, and frequency/wavenumber derivative transformations in the downstream research. The generic sharp threshold is now included, without a physical interpretation.

## Exact supplier contracts

### From Mathlib

Use Real.sq_sqrt, ordered real arithmetic and strict square comparison.

## References

Richard J. Reyes, WCT mathematical manuscripts, F06, exact finite-wavenumber dispersion minimum, Step 5. See MathProofs/DispersionMinimum.lean, tangent_square_identity, zMinus_unique_min, qStar_eq, d_qStar, stationary, zMinus_qStar, sharp_initial_slope_criterion, min_at_zero_of_not_finiteScale, exact_positive_wavenumber_minimum and exact_minimum_frequency at math revision b59519cbaa8936bee3f3184973503e2cf151aff9. Source: [F06 formalization](https://github.com/rickyjreyes/math/blob/b59519cbaa8936bee3f3184973503e2cf151aff9/lean/MathProofs/DispersionMinimum.lean), first recorded 2026-10-26. The coefficient-independent statements and proofs are new AI-assisted adaptations for review, credited to Richard J. Reyes, Independent Researcher, Wave Confinement Theory (WCT), [ORCID 0009-0005-5975-8718](https://orcid.org/0009-0005-5975-8718). Existing research source code is not included.
