# Roadmap: Givental’s mirror theorem for toric varieties and stacks

**Summary.** Compute genus-zero Gromov–Witten theory from a stacky fan. For every
smooth toric Deligne–Mumford stack with semiprojective coarse space, prove that
the extended equivariant hypergeometric series lies on the Givental cone.
For projective coarse space specialize to ordinary parameters. For smooth
projective toric varieties with nef anticanonical class recover Givental’s
small mirror map. Include smooth toric stack complete intersections via
quasimaps even when the defining bundles have negative degrees.

AnalyticToricGeometry and ToricLogarithmicAndTropicalGeometryDictionary give
the fan realization and the quotient stack. AlgebraicGromovWittenTheory and
QuantumLefschetz give stable maps, orbifold descendants and localization.
Layers 1–3 compute the ordinary fan series, fixed graphs and mirror map.
Layer 4 treats fractional degrees and isotropy. Layer 5 treats equations in a
torus quotient by localized intersection theory.

## Conventions

Work over $\mathbb C$ with rational cohomology and localized equivariant
coefficients. Use $J=z+t+O(z^{-1})$ on the primary slice, so $I(-z)$ is the
cone point. The variety calculation includes smooth complete intersections of
nef lines with $c_1(TX)-\sum_a c_1(L_a)$ nef on the ambient variety.
Semiprojective means projective over the affinization with a torus fixed point.
Use rigidified sectors with the inverse-sector pairing of QuantumLefschetz.

## Layer 1: The fan and the series

### 1.1 Divisors, curves and parameters

Use the [algebraic fan realization](../../Completed/AnalyticToricGeometry/README.md)
of a finite smooth complete fan in a lattice $N$, with an integral strictly convex
support function. Establish the projectivity criterion and identify the fan charts
with the Cox quotient. Compute the dense torus, the orbits, the fixed points and
the invariant curves joining adjacent maximal cones. Compute their tangent weights
from the dual bases and the splitting degrees of the tangent bundle along each
invariant curve by transition functions.

For rays with primitive vectors $v_j$ and divisors $D_j$, prove the exact sequence
$N^\vee\to\mathbb Z^{\Sigma(1)}\to\operatorname{Pic}(X)\to0$ with first map the
pairings with $v_j$. Identify its dual kernel with integral curve degrees.
Prove the wall relations, generation of the Mori cone by wall curves, the
support-function tests for nefness and global generation, the toric Euler sequence
and $c_1(TX)=\sum_j D_j$. Use effective integral classes in the Novikov ring.
Prove the cycle-class isomorphism from the affine cell filtration and the
Stanley–Reisner presentation with character relations. Compute integration by
maximal cones. Check projective space and the negative section of a Hirzebruch
surface.

*Needs:* AnalyticToricGeometry Layer 0, ToricLogarithmicAndTropicalGeometryDictionary §2.1
and AlgebraicGromovWittenTheory §§1.1–1.4.

### 1.2 The hypergeometric series

Write $t=t_0\,1+p$ with $p$ a formal divisor. Put $q^d=Q^d e^{p\cdot d}$.
Use cup products and let $D_j$ also denote the corresponding cohomology class.
For $b=D_j\cdot d$ use `rayFactor` for the numerator and denominator and
`rayCoefficient` for their ratio as in [Suggested.lean](Suggested.lean),

$$
P(u,b)=
\begin{cases}
\prod_{a=1}^{b}(u+az)^{-1} & b\ge0,\\
\prod_{a=b+1}^{0}(u+az) & b<0 .
\end{cases}
\qquad
I_X(t,z)=z e^{t/z}\sum_d q^d\prod_j P(D_j,D_j\cdot d).
$$

Invert factors with nonzero $a$ at $z=\infty$. Prove the cross-multiplied step
identity `rayFactor_step` across $b=-1$ without inverting $u$. Show that inconsistent negative
supports vanish by Stanley–Reisner, and prove the degree and filtration bounds
on every coefficient. Derive the toric differential equations for effective
lattice relations by shifting degrees, including the terms at the boundary of
the effective cone. Here $z\partial_p$ on the divisor exponential supplies cup
multiplication and the degree shift. Account for missing predecessors using
the fan relations.

*Needs:* §1.1 and QuantumLefschetz §1.1.

## Layer 2: Localization

### 2.1 The virtual fixed-point formula

Apply virtual localization to the dense torus, prove compatibility of the
character localization with restriction to every toric chart and derive the
fixed-point integration rule. Compute the normal Euler denominator as the
product of the tangent characters dual to a maximal cone. Check that the
integral of the top hyperplane power on projective space is one.

*Needs:* §1.1 and QuantumLefschetz §4.3.

### 2.2 Stable-map graphs

Lift the toric action to maps, the universal curve, evaluation, cotangent lines
and index bundles. Construct equivariant embeddings and resolutions from the
linearized stable-map presentations. Give the fixed-point restriction description
of equivariant cohomology by piecewise polynomials. Compare its pairing and
divisor lifts with the Chow calculation and prove recovery of ordinary classes
before inverting characters.

Classify fixed maps by decorated trees of contracted vertices and totally ramified
covers of invariant curves. Prove the quotient description by graph automorphisms
and deck groups, the formula dividing the target tangent weight by the covering degree
in rational character space, and the moving Euler product from normalization of the deformation
complex. Compute smoothing and automorphism factors, treating unstable endpoints
directly. Include products of nef line Euler twists with independent scalar weights.
Give the full one-edge calculation for a degree-$k$ cover of $\mathbb P^1$.

*Needs:* §§1.1, 2.1, AlgebraicGromovWittenTheory §§3.2–3.5, 4.1–4.5 and
QuantumLefschetz §§1.3, 2.1.

## Layer 3: The mirror comparison

### 3.1 A fixed-point test for the cone

Prove the characterization by localized restrictions of a family near $-z$ in
the completed loop space, for untwisted and Euler-twisted theories. At each fixed
point require rationality coefficientwise in $z$, with poles only at zero,
infinity and the simple edge poles. Compute every nonzero finite residue by
removing the first edge and evaluating the adjacent restriction. Pin the pole as
the zero of the output denominator $z-\psi$ in the positive-$z$ convention,
with $\psi$ the cotangent weight on that cover. Use the Euler product of §2.2
with the output evaluation pushforward and the $1/k$ deck factor.

Prove that the expansion at zero is on the point cone twisted by inverse Euler
of the tangent representation and Euler of the bundle fibre. Establish sufficiency
by reconstructing the trees in increasing ample degree from their polynomial
input, with the degree-zero point contribution determined by the string and
descendant equations. Prove uniqueness for fixed nonnegative part at infinity.
Construct the point descendants by genus-zero recursion, including the factorial
formula for top intersections of cotangent classes.

*Needs:* §2.2 and QuantumLefschetz §2.2.

### 3.2 The toric cone theorem

Lift the factors to equivariant divisors and verify each part of the test.
At a fixed point cancel the factors for rays outside the cone and locate the
remaining simple poles by the dual basis. Match a pole of order-one denominator
with a cover of the corresponding edge. Split the products at its degree to
obtain exactly the flag, Euler and deck factors of §2.2. Prove the zero-expansion
condition by the Bernoulli expansion of the nonzero weights and the point-cone
calculation, including the factorial series of zero weights. Prove the
differential-operator preservation of the point cone used in this expansion.

Deduce $I_X(t,-z)\in\mathcal L_X$ for **every** smooth projective toric $X$ by
removing equivariant parameters in the original coefficients and the graph
equations. Also prove the twisted version with the extra numerator
$\prod_a\prod_{l=1}^{c_1(L_a)\cdot d}(\lambda_a+c_1(L_a)+lz)$ for nef $L_a$.
This verification acts on the toric $I$-series itself. Applying a theorem about
modifying $J$ would require a prior identification of that input.

*Needs:* §§1.2, 3.1.

### 3.3 The mirror map

Under the ambient nef hypothesis, for the complete intersection restrict the
nonequivariant modified series to $Y$ and push its curve variables to $X$.
For $X$ itself take the empty list. Call the result $I$. Prove by degree counting

$$
I=z F(q)\,1+G(t,Q)+O(z^{-1}),\qquad
F=1+O(Q),\qquad \tau=G/F,\qquad I/F=J(\tau,z).
$$

Show $G$ has only unit and divisor components, $\tau=t+O(Q)$ in ambient
coordinates, and prove the triangular change is invertible on the ambient
parameter ring before restriction. Recover Givental’s scalar exponential by
$\log F$. Prove the equivariant normalization with the linear weight corrections
of Theorem 0.2. Without nefness retain the cone theorem and allow higher powers
of $z$.

*Needs:* §3.2 and QuantumLefschetz §§3.1–3.3.

### 3.4 Computations

For $\mathbb P^a$, $a\ge1$, derive the denominator
$\prod_{l=1}^d(H+lz)^{a+1}$, identity mirror map and quantum relation
$H^{\star(a+1)}=q$. For the negative section of $\mathbb F_2$ exhibit the
degree $-2$ factor $D(D-z)$ (`rayCoefficient_neg_two`) and compute the first
divisor correction.
For the quintic threefold derive $F=\sum_{d\ge0}(5d)!q^d/(d!)^5$ and the divisor
correction $\frac{5}{F}\sum_{d>0}(5d)!(H_{5d}-H_d)q^d/(d!)^5$ with $H_j=\sum_{l=1}^j1/l$. Extract the degree-one
genus-zero invariant $2875$ in the flat variable.

*Needs:* §3.3.

## Layer 4: The extended toric stack theorem

### 4.1 Stacky fans and sectors

Use a finitely generated abelian group $N$, a simplicial fan $\Sigma$ in
$N_\mathbb Q$ and ray lifts $\rho_i$ giving $\mathbb Z^n\to N$ with finite
cokernel. Keep torsion and nonprimitive generators. For semiprojective coarse
space prove convexity of support, the strictly convex support-function criterion,
the invariant curve description and finiteness below a bound for a relatively
ample class. Identify the box of a cone with the elements of $N$ whose rational
image has ray coordinates in $[0,1)$ on that cone. Describe the corresponding
inertia stacks, ages, sector units, inverse sectors and equivariant divisor
restrictions. Compute fixed residual gerbes, one-dimensional orbits and their
stabilizer extensions. Compare rigidified and ordinary inertia normalizations.

Extend the orbifold descendant theory to this nonproper case by equivariant
residues. Prove properness of fixed loci via compact invariant edges and
classifying-stack vertices. Establish localization and the descendant identities
by proper maps over the affinization and proper fixed strata. No numerical
integration over a nonproper stack without supports is used.

*Needs:* §1.1, ToricLogarithmicAndTropicalGeometryDictionary §§1.1, 1.3 and QuantumLefschetz §§4.1–4.3.

### 4.2 Extended degrees and the series

For every finite set $S$ mapped to the elements of $N$ over the support of
$\Sigma$, append its vectors to the ray map and form the rational kernel.
Split a relation $\lambda$ as $(d,k)$ by writing each extra vector in its
minimal cone. Use $d$ in the Mori cone and $k\in\mathbb N^S$.
Require the first $n$ entries to be integral outside some cone. In $N$ put
$b(\lambda)=\sum_i\lceil\lambda_i\rceil\rho_i$ with the extra vectors included.
Prove this lies in the box, its coordinates are the fractional parts of
$-\lambda_i$, and the translated degree sets satisfy CCIT Lemma 25.

With $u_i$ the equivariant ray classes, zero on extra indices, and $D_i$ the
ordinary ray divisors, construct the CCIT series (19)

$$
z e^{\sum_{i=1}^n u_it_i/z}
\sum_\lambda Q^d x^k e^{\sum_{i=1}^n(D_i\cdot d)t_i}
\mathbf1_{b(\lambda)}
\prod_{i=1}^{n+|S|}
\frac{\prod_{a\equiv\lambda_i\bmod1,\ a\le0}(u_i+az)}
     {\prod_{a\equiv\lambda_i\bmod1,\ a\le\lambda_i}(u_i+az)}.
$$

Cancel identical tails first. Derive `stackRayFactor` in [Suggested.lean](Suggested.lean),
recover `rayFactor` at integral degrees and check that degree $-3/2$ contributes
$u_i-z/2$ in the numerator. Prove the denominator is invertible in the specified
expansion, identify the extra factorials and prove that terms with forbidden
negative support vanish on the sector. Prove finiteness, invariance under
permutation of the extensions and recovery of §1.2 with trivial stabilizers.

*Needs:* §§1.2, 4.1.

### 4.3 Cone characterization and mirror theorem

Prove the three conditions and converse in CCIT Theorem 41. For the restriction
to a fixed gerbe and box element use rationality, the simple poles at the
outgoing tangent weights divided by the admissible positive rational covering
degrees, and the inverse-Euler-twisted cone of the fixed gerbe at zero.
Derive the exact residue coefficient of condition C2 by classifying maps of
two-pointed stacky lines, their edge automorphisms, node bands and moving
cohomology. Compute the gerbe cone by summing compatible monodromies with
automorphism weights and applying orbifold quantum Riemann–Roch.
Reconstruct by degree and extension order.

Verify all three conditions for §4.2 with $z$ replaced by $-z$, including the
change of box element across an edge and the Bernoulli-polynomial expansion at
zero. Prove CCIT Theorem 31 and Corollary 32. Check the half-integral sector of
$\mathbb P(1,2)$ and the distinct torsion sectors of a trivial finite cyclic
gerbe. Recover the variety theorem without imposing nefness for cone membership.

*Needs:* §§2.2, 3.1, 4.2 and QuantumLefschetz §5.1.

## Layer 5: Complete intersections without convexity

### 5.1 Quasimap degrees and localized zero classes

Use Wang’s toric GIT presentation in §§2–3 of *A mirror theorem for Gromov–Witten
theory without convexity*. Take a linear torus representation with stable equal
to semistable locus, finite stabilizers there and proper quotient stack.
Take semi-invariant equations cutting out an irreducible complete intersection
in the affine representation, smooth of the expected codimension on the stable
locus. Impose no sign condition on the defining characters.

Construct representable genus-zero quasimaps, stability by base-point length,
boundedness and properness, graph spaces, their perfect obstruction theories and
fixed loci. Compute the degree homomorphism on characters and its finite-order
monodromy. Construct the fixed coordinate subspace and the localized top Chern
class of the nonnegative integral-degree equations on it. Prove the support,
refined pullback and pushforward identities of Wang §3, including the resulting
class on the inverse rigidified sector. Account for zero modes here before taking
ratios of moving factors.

*Needs:* §§2.1, 4.1 and VirtualFundamentalClass §§2.4–2.5, 9.5.

### 5.2 Big quasimap series

Construct Wang’s equation (1.1) with arbitrary polynomial inputs in character
classes, shifted by their degree times $z$ in the exponential. Prove the signed
finite product formula for each moving coordinate and equation by computing
both cohomology groups on the stacky source. Use the localized sector class
of §5.1 for the fixed part. Prove the two graph-space recursions of Wang §§4–6
including their root constructions, fixed-edge contributions and induction in
ample degree. Deduce Theorem 1.1, with the paper’s series multiplied by $z$ in
our convention. Determine the descendant input by the nonnegative part after
subtracting $z$. Compare the common semipositive specializations and exhibit a
negative-degree equation for which the moving obstruction factor is essential.

*Needs:* §§4.3, 5.1 and QuantumLefschetz §5.3.

## Scope and ownership

This roadmap owns toric fixed-graph calculations, fan hypergeometric series and
the toric quasimap construction. QuantumLefschetz supplies general localization
and the orbifold cone. Only the semipositive small-slice statement asserts that
scalar normalization and a change of primary variables suffice.

## Exact supplier contracts

### From AnalyticToricGeometry

Layer 0 gives lattice fans, affine monoid charts and the glued complex scheme.

### From ToricLogarithmicAndTropicalGeometryDictionary

§§1.1, 1.3, 2.1 give the stacky quotient, Gale dual, charts and Cox presentation.

### From AlgebraicGromovWittenTheory

§§1.1–1.4, 3.2–3.5 and 4.1–4.5 supply the curve ring, universal family and map obstruction theory.

### From QuantumLefschetz

Layers 1–3 give the loop space and ordinary twists. Layers 4–5 give twisted maps, virtual localization and sectorwise twisting.

### From VirtualFundamentalClass

§§2.4–2.5 and 9.5 supply refined intersection and virtual composition.

### From Mathlib

Use finite products in commutative rings, lattice linear maps and polynomial algebras.

## References

- [Givental, A mirror theorem for toric complete intersections](https://arxiv.org/abs/alg-geom/9701016), Theorems 0.1–0.2.
- [Coates–Corti–Iritani–Tseng (CCIT), A mirror theorem for toric stacks](https://arxiv.org/abs/1310.4163), §§3–7.
- [Wang, A mirror theorem for Gromov–Witten theory without convexity](https://arxiv.org/abs/1910.14440), Theorem 1.1.
