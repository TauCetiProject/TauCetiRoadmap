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

## Scope and ownership

Offer as a lemma pair within real analysis. Retain the physical dispersion relation, collision endpoint, slope criterion and frequency transformation in the downstream research.

## Exact supplier contracts

### From Mathlib

Use Real.sq_sqrt, ordered real arithmetic and strict square comparison.

## References

Richard J. Reyes, WCT mathematical manuscripts, F06, exact finite-wavenumber dispersion minimum, Step 5. See MathProofs/DispersionMinimum.lean, tangent_square_identity and zMinus_unique_min at math revision b59519cbaa8936bee3f3184973503e2cf151aff9. Source: [F06 formalization](https://github.com/rickyjreyes/math/blob/b59519cbaa8936bee3f3184973503e2cf151aff9/lean/MathProofs/DispersionMinimum.lean), first recorded 2026-10-26. The coefficient-independent statements and proofs are new AI-assisted adaptations for review, credited to Richard J. Reyes, Independent Researcher, Wave Confinement Theory (WCT), [ORCID 0009-0005-5975-8718](https://orcid.org/0009-0005-5975-8718). Existing research source code is not included.
