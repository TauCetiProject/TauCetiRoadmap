# Roadmap: Pfaffian functions and Khovanskii’s theorem

**Summary.** Bound the number of regular real solutions to a square system of
polynomial expressions in a common triangular differential chain. The global
bound depends only on the format of the chain and the equations. On open
domains the boundary matters. Prove a bound with an explicit exhaustion degree,
and formulate the counting step for nested Rolle leaves without a graph
parametrization.

Mathlib supplies multivariate polynomials and Fréchet derivatives.
GroebnerEliminationAndBezout gives the algebraic count. DifferentialGeometry
supplies regular values. Layers 1–2 develop chains and counting tools, Layers
3–4 prove the classical format bound and its fewnomial consequence,
and Layer 5 handles general leaves and controlled domains.

## Conventions

Fix $n\ge1$. On **all** of $\mathbb R^n$, for $n$ functions
of degrees $\beta_i\ge1$ on one Pfaffian chain of length $r$ and degree $\alpha$, prove
that the number of regular common zeros is at most

$$
2^{\binom r2}\left(\prod_i\beta_i\right)
\left(1+\sum_i(\beta_i-1)+\min(n,r)\alpha\right)^r.
$$

Count distinct real points, even when a positive-dimensional singular locus is present.
Use extended cardinality or a bound on every finite subset followed by a finiteness theorem.
The natural cardinality of an infinite set in Lean would give a vacuous inequality.

## Layer 1: Chains, expressions and their domains

### 1.1 Triangular equations

On an open $U\subseteq\mathbb R^n$ take analytic real functions $f_1,\ldots,f_r$ with

$$
\partial_j f_i(x)=P_{ij}(x,f_1(x),\ldots,f_i(x)),\qquad
\deg P_{ij}\le\alpha.
$$

Use `Chain` and `Chain.eval` in [Suggested.lean](Suggested.lean). Include the
current function in its row. Use total degree over all variables, including
the coordinates. Give evaluation, restriction, congruence on open sets, passage to prefixes,
extension by unused coordinates, concatenation of independent chains, and weakening of
degree bounds. Prove equivalence with the differential one-form equations on the graph.
Keep the polynomial witnesses available for calculations. A function on the chain has a
polynomial expression in the full graph of degree at most $\beta$.

*Needs:* Mathlib real analytic functions, Fréchet derivatives and multivariate polynomials.

### 1.2 Calculus with bounds

Prove closure under sums, products and affine substitution, with respective degree bounds
maximum, sum and the original bound. Build the formal total derivative
$\partial_{x_j}+\sum_i P_{ij}\partial_{y_i}$, prove the evaluation rule and the bound
$\beta-1+\max(1,\alpha)$ for $\beta\ge1$. Treat constants separately. Construct
reciprocals on the nonvanishing locus by adjoining one row and logarithms on the positive
locus using that reciprocal. Give chains for exponentials of affine forms and for the
logistic function, with equation $f'=f-f^2$. Show how adjoining the coordinates as
initial rows makes a presentation autonomous and record the resulting length.

*Needs:* §1.1.

### 1.3 Why the domain matters

On the union of disjoint intervals $(k-1/4,k+1/4)$ over integers $k$, take the locally
constant chain $f(x)=k$ on interval $k$. Prove that $x-f(x)$ has infinitely many regular
zeros. The bound of §4.1 applies to global chains and to restrictions with a specified global extension
of the same format. Prove the restriction result by inclusion in Layer 4.

*Needs:* §1.1.

## Layer 2: Counting tools

### 2.1 Persistence and polynomial systems

Prove simultaneous persistence of any finite selection of regular zeros under small
parameter changes in a continuously differentiable family, using disjoint neighbourhoods.
Deduce the product-of-degrees bound for regular real polynomial zeros without a hypothesis
at infinity. Perturb the top forms toward $x_i^{\beta_i}$, prove that the exceptional
parameters lie in a proper algebraic subset by projective elimination, then apply affine
Bézout over $\mathbb C$ and bound distinct roots by quotient dimension. Include the
elimination argument and invariance of Jacobian rank under scalar extension.

*Needs:* GroebnerEliminationAndBezout §6.3 and Mathlib’s inverse function theorem.

### 2.2 Curves in a ball

Construct smooth regular level curves of a submersion along a fibre, their determinant
orientation and their transverse cuts by spheres. Prove the compact one-manifold
decomposition into finitely many circles and intervals by oriented arclength continuation,
including the two endpoints per interval. Prove that a finite collection of marked
interior points lies inside a sufficiently large transverse ball for a closed smooth
level curve. Supply the regular-value perturbation lemma for a finite list of such cuts.

*Needs:* DifferentialGeometry §10.2 and GeometricTopology §1.1.

## Layer 3: The Khovanskii–Rolle step

### 3.1 Partial graphs and the contact polynomial

In $(x,y)\in\mathbb R^{n+r}$ impose the first $s$ graph equations, leaving $r-s$
coordinates free. For $1\le s\le r$ take $p=n+r-s$ polynomial equations of positive
degree bounds $b_1,\ldots,b_p$. Release row $s$. The equations now cut out a curve
in the preceding graph at a regular value. Append the determinant of the $p$ differentials
and the $s$ forms $\omega_i=dy_i-\sum_j P_{ij}\,dx_j$ in the ambient coordinates.
Prove it measures $\omega_s$ on the oriented tangent up to a fixed sign and positive
factor. Its degree is at most

$$ B=\sum_{a=1}^p(b_a-1)+\min(n,s)\alpha, $$

since at most $n$ of the graph rows can supply an $dx$ term. Prove the regularity
equivalences by elimination of the triangular graph block.

*Needs:* §§1.2, 2.2.

### 3.2 Crossings, including tangencies

Perturb the levels of the $p$ polynomials to simultaneous regular values on both
graphs preserving any prescribed finite set of simple intersections nearby. On a curve
arc let $u=y_s-f_s(x)$. Prove $u'=\omega_s(\dot\gamma)+a u$ with continuous $a$ by
polynomial divided differences. Use the positive integrating factor to get opposite
contact signs at successive simple crossings. Cut by a transverse sphere missing
crossings. Compactness makes the full crossing set inside the cut finite.

Count cyclically on circles. On each interval lose at most one crossing. Perturb the
contact determinant to a sufficiently small regular level retaining the sign changes.
Deduce the inequality for counts on the preceding graph with one extra equation,
one count of degree $B$ plus half a count of degree two for the sphere. Handle $B=0$
directly since a constant determinant admits no sign change. Prove regularity for
both enlarged systems, including at sphere cuts.

*Needs:* §§2.1, 3.1.

## Layer 4: The bound and its uses

### 4.1 Induction on the imposed rows

Prove the displayed bound on every partial graph with $s$ in place of $r$, product
over the $p$ equations, and last factor $(B+1)^s$. The two new values of $B+1$ are
at most $2B$ for the positive-degree contact equation and $B+2$ for the sphere.
Bound both by $2(B+1)$ and combine the degree factors as $B+1$. Start with §2.1.
Deduce finiteness, the global theorem `khovanskii` with `bound`, its restriction
form and the zero count
when any defining function is constant. Check the empty-chain polynomial case and
the univariate bound $b(b+\alpha)$ for a single row.

*Needs:* §§1.3, 3.2.

### 4.2 Positive fewnomial systems

For $n$ Laurent polynomials with real exponents on the positive orthant, divide each
by one of its monomials and change variables by the coordinate exponential. With $l$
distinct nonzero exponent differences across all rows, exhibit one global chain of $l$
exponentials, $\alpha=\beta_i=1$. Prove preservation of regular zeros and the bound
$2^{\binom l2}(1+\min(n,l))^l$. Verify the binomial case separately by solving the
linear equations in logarithmic coordinates.

*Needs:* §4.1.

## Layer 5: Boundary control and Rolle leaves

### 5.1 Smooth chains on manifolds and nested leaves

Carry the differential argument through for smooth chains, using only the
indicated differentiability and regular-value results. Prove that a $C^1$
solution of the triangular polynomial differential system on an open set
is smooth by bootstrapping the equations. Recover analyticity by solving along
radial segments with analytic dependence on the displacement parameter. Supply
the local analytic ODE lemma here by complexifying the polynomial right hand
side, contracting Picard iteration on a uniform small disc and restricting to
the unique real solution. Give invariance of regular intersection under
coordinate diffeomorphisms, transporting the one-forms as well as the equations.

In an open subset of $\mathbb R^{n+r}$ take a flag of relatively closed smooth
embedded submanifolds $M_0\supset\cdots\supset M_r$, starting with the open set,
each step of codimension one. Require the restriction of an ambient polynomial
one-form $\omega_s$ to $M_{s-1}$ to be nonsingular along $M_s$ with kernel
$TM_s$ there. Require the Rolle property on $M_{s-1}$, meaning every smooth arc with
endpoints on $M_s$ has an interior tangent annihilated by $\omega_s$.
Prove the property for triangular graph flags by the integrating factor of §3.2.

*Needs:* §§1.2, 2.2, 3.2 and DifferentialGeometry §10.2.

### 5.2 Counting on the flag

Assume $M_0$ admits an exhaustion by compact regions with smooth boundaries cut
out by polynomials of degree at most $\gamma\ge2$. More precisely, for every
compact subset require a compact region in $M_0$ containing it in its interior,
given there by $P\ge0$ with 0 regular. Allow a small inward regular level shift.
Let $a_s$ bound the degree of every coefficient of
$\omega_1\wedge\cdots\wedge\omega_s$ with $0\le a_1\le\cdots\le a_r$.
For $p=n+r-s$ equations of degrees $b_i\ge1$ count isolated transverse
intersections on $M_s$. Prove the bound

$$
2^{\binom s2}\left(\prod_i b_i\right)
\left(\sum_i(b_i-1)+a_s+\gamma-1\right)^s .
$$

Use the Bézout bound when $s=0$. At the release step put
$B=\sum_i(b_i-1)+a_s$. The Rolle property forces a zero of the determinant
between consecutive crossings. For contacts with no sign change, take both
small regular levels of the determinant and average their counts. Prove that
each intervening arc contributes at least two intersections in total using the
nonzero endpoint values, including a circle with one marked crossing.
Thus the two degree factors are $B$ and $\gamma/2$. Bound both new bases by
$2(B+\gamma-1)$ and use $B+\gamma/2\le B+\gamma-1$. Check the degree-zero
contact case separately. The argument must bound every finite selection
without assuming the full intersection finite.

*Needs:* §§2.1, 5.1.

### 5.3 Domains and mixed systems

Apply the result with $a_s=\min(n,s)\alpha$. Recover the global formula using
balls in the ambient space. For $U\subseteq\mathbb R^n$ with a polynomial
exhaustion as in §5.2, construct one of the same degree on $U\times\mathbb R^r$
by subtracting a sufficiently small positive multiple of the squared norm of
the free coordinates. For a bounded basic open set given by strict polynomial
inequalities use the positive product on that set and regular positive levels.
Give the bound with $\gamma$ the maximum of two and the sum of the degrees.
Include rational boxes and a chain with a pole at a boundary face.
For independent chains concatenate their flags and refine $a_s$ by the sum
of the largest $\min(n,s)$ row bounds. Check that polynomial constraints and
Pfaffian equations enter the same product of individual degrees.

*Needs:* §§4.1, 5.2.

## Scope and ownership

The count concerns transverse real intersections. A singular isolated zero
requires a separate multiplicity theory. The unrestricted global estimate
does not extend to arbitrary open sets, as §1.3 shows. The independent
integral geometry of tubes belongs to WeylTubeFormula.

## Exact supplier contracts

### From Mathlib

Use multivariate total degree and evaluation, analytic functions, Fréchet derivatives, the inverse function theorem and extended set cardinality.

### From GroebnerEliminationAndBezout

§6.3 supplies the polynomial product bound with proper leading forms.

### From DifferentialGeometry

§10.2 supplies Sard’s theorem for the successive regular-value choices.

### From GeometricTopology

§1.1 supplies collars in the transverse ball cut.

## References

- Khovanskii, *Fewnomials*, Chapter 3, and [Gabrielov–Vorobjov, §3](https://www.math.purdue.edu/~gabriea/GV02.pdf) for the classical format.
- [Zell, Quantitative study of semi-Pfaffian sets](https://arxiv.org/abs/math/0401079), §1, for the distinction between chain and domain complexity. The polynomial boundary hypothesis in Layer 5 is explicit.

[PfaffianTubes](https://github.com/Paul-Lez/PfaffianTubes) develops the global
counting argument and domain counterexamples. Coordinate reuse with its authors under
the repository’s porting guidance. Use the manifold Sard interface of
[DifferentialGeometry](../DifferentialGeometry/README.md), including the flat cases
discussed on [Lean Zulip](https://leanprover-community.github.io/archive/stream/116395-maths/topic/Sard%27s.20theorem.html).
