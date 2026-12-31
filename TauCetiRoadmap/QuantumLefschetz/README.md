# Roadmap: Quantum Lefschetz and twisted Gromov–Witten theory

**Summary.** A bundle on a smooth projective variety changes the contribution of
each stable map through its cohomology on the source curve. Compute this change
for arbitrary multiplicative twists. Prove the Coates–Givental formula for sums of
line bundles and the restriction theorem for regular smooth zero loci of convex
vector bundles, including bundles which do not split. For smooth proper complex
Deligne–Mumford stacks with projective coarse space prove Wang’s quantum Lefschetz
theorem for admissible descendant inputs and smooth complete intersections of
semipositive lines. Stabilizers can make such lines nonconvex.

AlgebraicGromovWittenTheory supplies stable maps and descendants. VirtualFundamentalClass
supplies virtual pullback. The toric mirror theorem uses the resulting cone and
localization formulas. Layers 1–3 construct the loop space, twist and zero-locus
comparison for varieties. Layer 4 builds orbifold invariants and localization.
Layer 5 treats quantization in all genera and proves the orbifold restriction formula
in genus zero.

## Conventions

For a smooth projective complex variety $X$, write $J_X(t,z)=\sum_d Q^d J_d(t,z)$
for its genus-zero big $J$-function, normalized to $z+t+O(z^{-1})$.
Let $E=\bigoplus_a L_a$, $\rho_a=c_1(L_a)$, and let the auxiliary scalar action
on $E$ have weight one with parameter $\lambda$. Form

$$
I_E(t,z)=\sum_d Q^d J_d(t,z)
\prod_a\frac{\prod_{m=-\infty}^{\rho_a\cdot d}(\lambda+\rho_a+mz)}
                  {\prod_{m=-\infty}^{0}(\lambda+\rho_a+mz)}.
$$

Prove that $I_E(t,-z)$ lies on the Euler-twisted cone of $X$, and recover the
twisted $J$-function by factorization. For nef summands and a regular section with
smooth zero locus $i:Y\hookrightarrow X$, specialize and obtain a point on the
ordinary cone of $Y$. The variable $t$ ranges over even rational cohomology.

## Layer 1: Coefficients and descendants

### 1.1 Filtered series and finite products

Use the ample-degree Novikov filtration of
[algebraic Gromov–Witten theory](https://github.com/TauCetiProject/TauCetiRoadmap/pull/1998).
Complete also in input variables. At every finite filtration quotient allow Laurent
series in $z^{-1}$ with bounded positive powers of $z$. Prove coefficient extraction,
Cauchy multiplication, residue, continuous substitution, differentiation, inversion
of units and uniqueness from compatible truncations. Give separate completions for
formal characteristic parameters and for the expansion at $\lambda=\infty$.
Track powers of $\lambda$ from ranks separately at each curve degree.

Define each displayed ratio by cancellation. At degree $b\ge0$ multiply the factors
from 1 to $b$. At $b<0$ invert the product from $b+1$ to 0, expanding in
$\lambda^{-1}$ for the equivariant theorem. Prove the shift law `eulerFactor_add` for `eulerFactor` in
[Suggested.lean](Suggested.lean), its signed version and compatibility with
cohomological nilpotence. For nef summands prove naturality of the coefficient
operation `modify` under change of rings (`modify_map`). Distinguish rational functions admitting two expansions
from arbitrary infinite series, for which changing expansions need not make sense.

*Needs:* AlgebraicGromovWittenTheory §§1.1–1.4 and Mathlib formal Laurent series.

### 1.2 Cohomology-valued correlators

Push the rational Chow virtual cycle capped with powers of cotangent classes along
the joint evaluation map to $X^n$. Apply the Betti cycle class there and pair with
external products. Prove compatibility with proper image, products and diagonal
Gysin pullback in the splitting diagrams. Derive permutation, unit, divisor, dilaton,
string and genus-zero recursion identities for even inputs. Prove that odd output
components vanish by parity and that algebraic insertions give the numerical
correlators. Do not identify numerical equivalence with homological equivalence.

*Needs:* AlgebraicGromovWittenTheory §§4.3–4.5, 5.1–5.5, 6.1–6.5,
MotivesAndAlgebraicCycles §2.6 and ComplexComparisonPartII §C5.4.

### 1.3 The cone and the normalized slice

For $H=H^{\rm even}(X,\mathbb Q)$ use
$\Omega(f,g)=\operatorname{Res}_{z=0}(f(-z),g(z))\,dz$ with Poincaré pairing.
Prove the polarization by nonnegative and strictly negative powers is Lagrangian
and identifies the latter with the residue dual of the former. Form the descendant
potential with $1/n!$, summing only stable terms. Prove local finiteness by dimension
and filtration, including polynomial descendant inputs and their continuous extension.

After the dilaton shift $q(z)=t(z)-z$, construct the graph of the differential and
prove the cone property. At a formal point with tangent space $T$, show $zT\subset T$,
the cone is ruled by $zT$, and the tangent is constant along the ruling in the
formal neighbourhood. Derive these statements from recursion, string and dilaton.
Prove that the primary slice is $J_X(t,-z)$ where, for dual bases $\phi_a,\phi^a$,

$$
J_X(t,z)=z+t+\sum_{d,n,a}\frac{Q^d}{n!}\phi^a
\left\langle t,\ldots,t,\frac{\phi_a}{z-\psi}\right\rangle_{0,n+1,d}.
$$

Expand the fraction at infinity and prove $J_0=z\exp(t/z)$ for cup powers.

*Needs:* §§1.1–1.2.

## Layer 2: Twisting the theory

### 2.1 Index bundles and gluing

On each stable-map stack with universal curve $\pi$ and universal map $f$, construct
the perfect index $E_{0,n,d}=R\pi_* f^*E$. Prove base change, its rank by
Riemann–Roch, and the normalization triangle subtracting the evaluation fibre at
a node. Extend Chow Chern characters to these stack complexes using resolutions,
prove independence, the splitting principle and pushforward compatibility needed
for §2.2. For $C(V)=\exp(\sum_{k\ge0}s_k\operatorname{ch}_k V)$ insert $C(E_{0,n,d})$
in the cycle of §1.2. Prove the twisted axioms, cone and slice with pairing
$\int_X ab\,C(E)$. The inverse node factor must give precisely this inverse metric.

*Needs:* §1.3, VirtualFundamentalClass §§3.1–3.2 and SchemeKTheoryOperations §7.2.

### 2.2 Genus-zero quantum Riemann–Roch

Prove relative Grothendieck–Riemann–Roch for the representable universal nodal
curve on these quotient stacks, using equivariant approximations and descent.
Calculate the index character including the marking sections and the two branches
of the nodal locus, its double-cover factor and cotangent signs. Establish the
infinitesimal variation of the descendant graph with each $s_k$ by splitting the
boundary terms. Under multiplication by $\sqrt{C(E)}$, prove that the twisted
cone is the image of the ordinary cone by

$$
\Delta=\exp\left(\sum_{m,l\ge0,\ 2m+l\ge1}
s_{2m+l-1}\frac{B_{2m}}{(2m)!}\operatorname{ch}_l(E)z^{2m-1}\right).
$$

Use $x/(e^x-1)$ for Bernoulli numbers. Prove symplecticity, the initial condition
and uniqueness of the formal flow. This is the genus-zero part of quantum
Riemann–Roch. Layer 5 gives its all-genus refinement.

*Needs:* §2.1 and SchemeKTheoryOperations §7.4.

### 2.3 Euler modification

Specialize by $s_0=\log\lambda$ and
$s_k=(-1)^{k-1}(k-1)!\lambda^{-k}$ for $k>0$, interpreting the rank factor
multiplicatively. Verify the resulting Euler class on a line bundle. Prove the
formal stationary-phase calculation of Coates–Givental §8 for one root. Construct
Gaussian moments by recursion, prove formal integration by parts and the Stirling
expansion giving $\Delta$. Use the divisor equation to convert shifts in the root
direction into the finite degree ratios of §1.1. Prove that the remaining Taylor
terms belong to the same ruling by the tangent-space derivative identities of
§1.3. Carry out the calculation with independent variables for all summands,
prove compatibility with diagonal specialization and deduce the opening inclusion.
No analytic summability assumption on the Novikov series enters the proof.

*Needs:* §2.2.

## Layer 3: Recovering the zero locus

### 3.1 Factorization

Prove that the $t$-derivatives of the modified family generate the tangent space
over completed nonnegative powers of $z$, by reduction at $Q=0$ and successive
lifting. Construct the unique intersection of the ruling with $-z+H+H_-$,
where $H_-$ denotes strictly negative powers. Give the recursion for adding
$z$ times combinations of derivatives to cancel the excess positive powers of
$I_E(t,z)$. Show that the constant term $\tau=t+O(Q)$ is formally invertible
and that the result is $J_{e,E}(\tau,z)$. Prove the scalar normalization rule
when the leading term is $z$ times a scalar unit and there are no higher powers.

*Needs:* §2.3.

### 3.2 Convex restriction

For an arbitrary convex bundle require $H^1(C,f^*E)=0$ for every genus-zero
stable map, including nodal domains. Prove this for sums of nef lines. Show the
index is a bundle surjecting onto the last evaluation fibre, using convexity on
covers and componentwise normalization. Construct its kernel and prove that it
cancels the inverse Euler metric in the output, giving regularity at $\lambda=0$.

Identify the induced section’s zero stack with the union of stable-map stacks
to $Y$ over classes $\delta$ with $i_*\delta=d$. Prove compatibility of obstruction
triangles, the virtual zero-section formula and its refined version over the last
evaluation square with the kernel bundle. Deduce for general descendant inputs

$$
i^*J_{e,E}(\mathbf t,z)|_{\lambda=0}=J_Y(i^*\mathbf t,z)
\quad\text{after }Q^\delta\mapsto Q^{i_*\delta}.
$$

Prove finiteness over each degree by the restricted ample class. Include the
pushforward formula for correlators with ambient insertions.

*Needs:* §2.1 and VirtualFundamentalClass §§8.1–8.5, 9.5.

### 3.3 Quantum Lefschetz

For the nef split case prove regularity of the factorization coefficients and
restrict the modified family to $Y$. Prove cone membership and the normalized
$J_Y$ identity over the pushed-forward Novikov ring. Check the empty sum and a
hyperplane section by cancellation of one Euler factor. State precisely which
inputs lift from $X$ and which curve degrees are aggregated. No reconstruction
of primitive insertions from the ambient pairing is asserted.

*Needs:* §§3.1–3.2.

## Layer 4: Orbifold maps and localization

### 4.1 Twisted curves and evaluation

For a smooth proper complex Deligne–Mumford stack with projective coarse space,
construct balanced twisted nodal curves, marking gerbes and representable stable
maps, stable on coarse spaces. Prove the local cyclic quotient models, with inverse
characters at the two branches, and the root construction for smoothing parameters.
Build the algebraic moduli stack by charts and descent, prove boundedness at fixed
coarse degree, separation, properness by twisted stable reduction, and existence
of the universal curve and map. Include finite generic stabilizers.

Construct cyclotomic inertia, its rigidification by each marked band, inversion,
and evaluation to rigidified inertia. Over a component of order $r$, prove the
gerbe pushforward factor $1/r$. Use the pairing integrating one input against
the inverse of the other on unrigidified inertia, equivalently with weight $1/r$
on rigidified inertia. Prove the cohomology comparison, Künneth and diagonal
formulas on these stacks by finite quotient charts and descent, including their
cycle maps. Test the pairing on a classifying stack of a finite group.

*Needs:* AlgebraicGromovWittenTheory §§2.1–2.3, 3.1–3.5, SchemeAndStackFoundations §§1.18–1.23, 4.15 and StableReduction §§1.2, 9.2.

### 4.2 Orbifold descendants

Extend curve duality and the stable-map obstruction complex to the twisted universal
curve using exact tame invariants. Prove orbifold curve Riemann–Roch, with the sum
of ages subtracted from the ordinary virtual dimension. Age is the sum of eigenvalue
fractions in $[0,1)$ for the chosen band generator. Construct virtual splitting
over inverse sectors, tracking the node gerbe and coarse smoothing multiplicity.
Use cotangent classes of the coarse markings. Derive the full Chen–Ruan state
space, degree shifts by twice age, product, unit and descendant equations. Include
odd classes by supercommuting parameters of matching parity and the Koszul rule.
Rebuild the cone and general descendant graph with these conventions. At a twisted
node the normalization correction for a bundle is the invariant fibre. Prove
recovery of Layers 1–2 on trivial stabilizers and even inputs.

*Needs:* §§1.2–1.3, 2.1, 4.1 and VirtualFundamentalClassPartII §§9.1–9.3.

### 4.3 Virtual localization

For a split torus acting on a separated finite-type Deligne–Mumford stack with an
equivariant embedding into a smooth stack, an equivariant perfect obstruction
theory and a global equivariant two-term resolution, construct equivariant rational
Chow operations by mixed quotients. Prove independence of approximations,
compatibility with ordinary Chow and localization after inverting nonzero characters.
Construct fixed substacks allowing finite covers of the torus, prove independence
of the cover over rational coefficients and split the restricted complex by weights.

Prove the fixed part defines the fixed virtual class. For moving virtual tangent
complex $N_F^{\rm vir}$ use the ratio of Euler classes in degrees zero and one.
Prove invertibility in localized Chow and the Graber–Pandharipande identity

$$
[M]^{\rm vir}=\sum_F (i_F)_*
\left([F]^{\rm vir}/e_T(N_F^{\rm vir})\right)
$$

by comparison of equivariant cones and zero-section pullbacks. Provide proper
integration and a separate residue integral for nonproper spaces with proper fixed
loci. Prove change of torus and the isolated smooth fixed-point formula where
defined. The latter must recover ordinary integration on projective space.

Supply the intrinsic version for an equivariant perfect complex with a global
moving resolution on the fixed locus by constructing the virtual pullback there.
For each root-stack application below construct the required equivariant
resolutions on the fixed strata, using the universal curve and ample twists.
Prove the formula for equivariant pushforwards to a fixed base as well as degrees.

*Needs:* EquivariantIntersectionTheory §§2.1–2.4 and VirtualFundamentalClass Layers 7–9.

## Layer 5: General twists and orbifold quantum Lefschetz

### 5.1 Quantum Riemann–Roch in all genera

For a smooth proper target as in §4.1 presented as a quotient of a smooth
quasi-projective variety by a linear algebraic group, take any vector bundle $F$.
For each inertia component decompose its pullback into eigenbundles $F_f$ of
weight $e^{2\pi i f}$. Form $A_m=\sum_f B_m(f)\operatorname{ch}(F_f)$ using
$x e^{fx}/(e^x-1)$. Identify twisted and ordinary spaces by
$\sqrt{C(F_0)}$. Prove Tseng’s Corollary 4.2.3 with logarithm of the loop operator

$$
\sum_{k\ge0}s_k\left(\tfrac12\operatorname{ch}_k(F_0)+
\sum_{m+l=k+1}\frac{(A_m)_l}{m!}z^{m-1}\right),
$$

where the subscript $l$ extracts ordinary degree $2l$. Check cancellation of the
invariant weight at $m=1$ and the reduction to §2.2.

Construct the completed descendant potential with genus parameter $\hbar$,
polarized quadratic Hamiltonians, their normal-ordered quantization and its
central cocycle. Prove coefficientwise finiteness using descendant degree and
stability. Derive the stack Riemann–Roch calculation by inertia strata of the
universal curve, including marking and nodal terms. Prove the full ordered
operator identity of Tseng, Theorem 4.2.1, including the scalar from genus one,
degree zero and the separate exponential of the $m=0$ term on the right.
Recover Coates–Givental Theorem 1 on varieties and the cone identity by taking
the genus-zero part. Quantization here applies to invertible twists.

For sums of lines pulled back from the coarse space, prove Tseng’s Theorem
5.1.6. Apply the integral degree ratios of §2.3 to the full orbifold $J$-family,
allowing either sign of degree in equivariant Euler theory. Show that the
modified family generates the twisted cone and recover its normalized
$J$-function by factorization. Separate this statement from the passage to
a nonequivariant zero locus, which requires its own hypotheses.

*Needs:* §§2.2–2.3, 4.2 and SchemeKTheoryOperations §7.4.

### 5.2 Admissible input and fractional factors

Let $X$ be as in §4.1. Fix lines $L_j$ with nonnegative degree on every effective
curve, formal variables $t_i$ with nonnegative rational weights $w_{ij}$ and
parities as in §4.2. For a coarse degree $\beta$, multi-index $k$ and sector $c$
set $b_j=\beta(L_j)+\sum_i w_{ij}k_i$. Allow $Q^\beta t^k$ in the component
$c^{-1}$ only if $b_j\equiv\operatorname{age}_c L_j\bmod\mathbb Z$ for all $j$.
Take any even polynomial-in-$z$ descendant input $\mu$ coefficientwise satisfying
this rule with zero constant input. Prove admissibility survives the descendant
graph by orbifold degree balance. Multiply each coefficient of $J_X(\mu,z)$ by

$$
\prod_j\prod_{a\in\mathbb Z,\ 0\le a<b_j}(c_1(L_j)+(b_j-a)z).
$$

Call the result $I$. Prove the integer specialization of `orbifoldEulerFactor`
and check that $b_j=1/2$
gives one factor with shift $z/2$. Compare with the convex theorem only where
its vanishing hypotheses hold. Exhibit nonconvexity by pulling the sign line on
$B\mu_2$ back along a genus-zero orbicurve with four order-two monodromies and
computing $h^1=1$.

*Needs:* §§1.1, 4.2.

### 5.3 Restriction beyond convexity

Let a regular section of $\bigoplus_j L_j$ have smooth zero locus $Y$ and let
$i$ also denote the map of rigidified inertia. Prove Wang’s Theorem 4.6,

$$
i^*I(z)=J_Y\big(i^*[I(z)-z]_+,z\big),
$$

after summing over curve classes pushed to $X$. Here $[\,]_+$ retains all
nonnegative powers. Thus $i^*I(-z)$ lies on the cone, even when the modification
produces arbitrarily high positive powers across degrees.

Construct the two localization recursions in Wang §§3–4. Build the rooted
projective line bundle on the zero locus and the rooted deformation to the normal
cone, including their actions, fixed graphs, gerbe degrees, edge Euler classes and
cotangent corrections. Prove the root gerbe virtual pushforward and the
large-prime bounds separately for each coefficient. Extract the negative powers
by polynomiality and prove the two recursions and their zero-weight initial
conditions agree. Induct by ample degree plus total input order. Establish the
complete-intersection reduction with the regular-section hypotheses of Theorem
4.6, justifying any intermediate smoothness used. Include the comparison with
§3.3 for primary inputs of weight zero on varieties.

*Needs:* §§3.3, 4.3, 5.2 and VirtualFundamentalClass §§8.1–8.5.

## Scope and ownership

This roadmap supplies the orbifold formalism, virtual localization and general
Lefschetz transformations. Fan computations and the quasimap formula for toric
complete intersections with negative degrees belong to toric mirror symmetry.
No nonequivariant Euler specialization is presumed for a nonconvex bundle.

## Exact supplier contracts

### From AlgebraicGromovWittenTheory

Layers 1–6 give Novikov completion, pointed curves, ordinary maps, virtual splitting and descendant equations.

### From MotivesAndAlgebraicCycles

§2.6 gives the Betti realization on products of smooth projective varieties.

### From ComplexComparisonPartII

§C5.4 fixes the cycle and Chern class comparison.

### From SchemeKTheoryOperations

§§7.2, 7.4 give scheme Chern characters and Riemann–Roch.

### From SchemeAndStackFoundations

§§1.18–1.23 and 4.15 supply stack descent, inertia, tame quotients and pointed curves.

### From StableReduction

§§1.2, 9.2 supply the local node model and pointed stabilization.

### From VirtualFundamentalClass

Layers 3 and 7–9 give perfect complexes, virtual classes and compatible pullbacks.

### From VirtualFundamentalClassPartII

§§9.1–9.3 give the map deformation and duality comparisons for ordinary curves.

### From EquivariantIntersectionTheory

§§2.1–2.4 supply mixed quotients, Chow operations and linearizations.

### From Mathlib

Use formal Laurent series and multivariate power series before completion in curve degree.

## References

- [Coates–Givental, Quantum Riemann–Roch, Lefschetz and Serre](https://arxiv.org/abs/math/0110142), Theorems 1–2 and Corollaries 5–6.
- [Coates, The quantum Lefschetz principle for vector bundles](https://arxiv.org/abs/1405.2893), Theorem 1.1.
- [Tseng, Orbifold quantum Riemann–Roch, Lefschetz and Serre](https://arxiv.org/abs/math/0506111), §§2–5.
- [Wang, Quantum Lefschetz theorem revisited](https://arxiv.org/abs/2305.04906), §§1–4.
- [Graber–Pandharipande, Localization of virtual classes](https://arxiv.org/abs/alg-geom/9708001).
