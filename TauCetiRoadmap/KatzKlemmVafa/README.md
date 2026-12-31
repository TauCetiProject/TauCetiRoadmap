# Roadmap: The Katz–Klemm–Vafa formula and multiple covers of symplectic surfaces

**Summary.** Prove the Katz–Klemm–Vafa product in every genus and every
divisibility for nonzero effective classes on smooth projective complex K3 surfaces by the
Pandharipande–Thomas stable-pair argument. Derive the
vertical formula for lattice-polarized K3 fibrations and prove the multiple-cover
law with marked points on K3 and abelian surfaces.

ReducedGromovWitten supplies the reduced map classes and QuantumLefschetz
supplies virtual localization. Layers 1–2 build stable pairs, compute their local
residues and prove the primitive product. Layers 3–4 compare the two theories by
degeneration and a test family. Layer 5 treats general polarizations and insertions.

## Conventions

Prove [Pandharipande–Thomas, *The Katz–Klemm–Vafa conjecture for K3 surfaces*,
Theorem 1](https://arxiv.org/abs/1404.6698) (PT below) by their comparison of maps
and stable pairs. Let $S$ be a smooth projective complex K3 surface. For each nonzero
effective integral class $\beta$, write $\beta=m\alpha$ with $\alpha$ primitive
and put $h=1+\beta^2/2$. The BPS counts defined in §1.1 depend only on $g,h$,
including for imprimitive classes. They vanish for $h<0$, and

$$
\sum_{h,g\ge0}(-1)^g r_{g,h}(y+y^{-1}-2)^g Q^h
=\prod_{\ell\ge1}
\frac{1}{(1-Q^\ell)^{20}(1-yQ^\ell)^2(1-y^{-1}Q^\ell)^2}.
$$

The exponent is $h$, with constant term one. Divisibility independence concerns
the BPS counts. The reduced integrals themselves have multiple-cover contributions.
Use $u$ for the genus variable, $q$ for pair Euler characteristic, $v^\beta$ for
curve classes and $Q$ only for the square index. Section and proposition numbers
prefixed by PT refer to the [paper](https://arxiv.org/pdf/1404.6698).

## Layer 1: The two counting theories

### 1.1 The BPS transform

Use the signed Hodge integrals $R_{g,\beta}$ of
reduced surface theory. Define the unique
rational numbers $r_{g,m\alpha}$ by

$$
\sum_{m\ge1,g\ge0} R_{g,m\alpha}u^{2g-2}v^{m\alpha}
=\sum_{m,k\ge1,g\ge0}\frac{r_{g,m\alpha}}{k}
(2\sin(ku/2))^{2g-2}v^{km\alpha}.
$$

Prove existence and uniqueness by ascending divisibility and genus in Laurent
series, factoring out $ku$ before inverting the sine. Extend coefficients by
zero on noneffective classes of positive ample degree. Include the genus-zero
$k^{-3}$ law and the square-index calculation of [Suggested.lean](Suggested.lean),
`genusZeroCover`, `coverIndex` and `coverIndex_mul`.
Prove invariance for fixed square and divisibility by the period and lattice
argument of PT §0.2. Supply the primitive-vector orbit theorem for the K3 lattice,
lift paths on the class hyperplane by marked deformations, and justify transport
by chains of polarized families, allowing jumps in effectivity. Use
K3Surfaces §§5.1–6.2 for the cone and period results.

*Needs:* ReducedGromovWitten §3.2, AlgebraicGromovWittenTheory §1.2 and K3Surfaces §§5.1–6.2.

### 1.2 Stable pairs and threefold classes

For smooth projective surfaces and threefolds $Z$ construct $P_n(Z,\beta)$ for
pairs $\mathcal O_Z\to F$ with $F$ pure of dimension one, zero-dimensional
cokernel, fundamental cycle class $\beta$ and $\chi(F)=n$. Build families with
flat sheaf, support cycle, restriction to open loci, triviality of automorphisms,
boundedness, a projective moduli space and universal pair. Prove the construction
via regularity bounds, Quot charts and the geometric invariant theory of the
framed sheaves, including the stability criterion and valuative extension.
Include proper-support opens on quasi-projective targets.

For threefolds construct the fixed-determinant deformation theory of the complex
$I=[\mathcal O_Z\to F]$ in degrees zero and one. Prove the comparison with
deformations of pairs, the trace-free Ext vanishings in degrees zero and three,
the Atiyah-class morphism and its two-term perfection. Compute virtual dimension
$c_1(TZ)\cdot\beta$ and prove deformation invariance. For surfaces construct the
pair deformation complex from $R\operatorname{Hom}(I,F)$ and its semiregularity
map by trace. Prove the reduction for K3 surfaces by comparing the Atiyah class
to the first-order deformation calculation of ReducedGromovWitten §§1.2–2.4.
Give the relative versions over smooth bases and verify compatibility of trace
with the determinant of a family.

*Needs:* SchemeAndStackFoundations §§2.20, 4.14, VirtualFundamentalClass Layers 3–7
and MinimalModelProgramDictionary §7.3, together with ReducedGromovWitten §§1.2–2.4.

### 1.3 Rigid contributions

For a primitive class of positive ample degree and a fixed $m$, enumerate all
nonzero effective summands of $m\alpha$, including the whole class when effective.
Prove finiteness. Construct an $m$-rigid smooth K3 fibration over a pointed curve
as in PT §§0.6 and 6.2, transverse at the central fibre to every such local
Noether–Lefschetz locus. Prove existence on a suitable polarized model by choosing an auxiliary
polarization and avoiding finitely many tangent hyperplanes. State the construction
on a surface admitting such a family and use deformation invariance to compare
models. Prove that pairs supported set-theoretically on
the central fibre form proper open and closed contributions, allowing nilpotent
thickenings. Denote their virtual degrees by $P^\star_{n,\gamma}$ and set

$$
\widetilde R_{m\alpha}(q)=[v^{m\alpha}]
\log\left(1+\sum_{\gamma,n}P^\star_{n,\gamma}q^nv^\gamma\right).
$$

Prove the lower bound on $n$ at fixed class and the finite coefficient rules.
All effective decompositions enter the logarithm, including summands off the ray.
Independence of the fibration is a conclusion of Layer 3.

*Needs:* §§1.1–1.2 and K3Surfaces §§3.1–4.1.

## Layer 2: Pairs on the local K3 surface

### 2.1 Uniform thickenings

Use the virtual localization formula of QuantumLefschetz for
scaling $\mathbb A^1$ on $S\times\mathbb A^1$, with tangent weight $t$.
Construct the equivariant reduced obstruction theory, its proper fixed loci
and their equivariant resolutions. Identify the fixed graded sheaf and section.
Prove the open and closed description of uniform $k$-fold thickenings pulled
back over $\mathbb C[x]/(x^k)$ and identify them with surface pairs of class
$\beta/k$ and Euler characteristic $n/k$.

Prove the vanishing on all other fixed components in PT §§4–5. Construct the
extra infinitesimal deformation of the graded module, show it is independent
of translation precisely off the uniform locus, and use equivariant duality
to obtain the surjective cosection after reduction. Prove the required
cosection vanishing theorem by containment of the intrinsic cone in the
kernel and the zero-section formula.

*Needs:* §1.2 and QuantumLefschetz §4.3.

### 2.2 Residues and the primitive calculation

Compare the fixed reduced theory with the surface theory and compute the moving
Euler ratio, including the sign under $q\mapsto-(-q)^k$ and the factor $1/k$.
Prove PT Proposition 8 for the integral of the degree $2h-1+n$ Chern class
of the surface obstruction complex over the reduced class. Identify the integral
with a tautological integral on the product of a linear system and a Hilbert
scheme of points. Construct the relative Hilbert scheme presentation, its
section and obstruction comparison, the tautological bundles, and the reduction
of the integrals to intersection numbers by the nested Hilbert scheme recursion.
Prove the required dependence on the square even for divisible classes.
Derive PT Propositions 13 and 14, including zero primitive residue for $h<0$.
For negative index prove the refined top Chern formula of PT Proposition 9 over
the reduced divisor class and its vanishing by negative virtual dimension.

For an irreducible primitive class of square $2h-2$ prove smoothness of its
surface pair space of dimension $2h-1+n$ when nonempty. Identify the contribution
multiplied by $t$ with the coefficient
$(-1)^{2h-1+n}e(P_n(S,\alpha))$, using the cotangent obstruction bundle.

*Needs:* §2.1.

### 2.3 The Kawai–Yoshioka product

Prove the Euler characteristic identity in PT §5.7 (Kawai–Yoshioka, Theorem
5.80). With $P_n(S,h)$ the irreducible primitive model, the series of
$e(P_n(S,h))y^n Q^h$ for $h\ge0$, $n\ge1-h$ is the opening product divided
by $y+y^{-1}-2$, expanded at $y=0$. Build the compactly supported Euler
characteristic calculus for constructible strata, the moduli of stable sheaves
with primitive Mukai vector, the coherent-system stratification by section
dimension and the Grassmannian fibre identities on both sides of duality.
Prove the deformation comparison with Hilbert schemes of points used in the
recursion, and compute their Euler series from punctual strata and partitions.
Solve the recursion and check the $h=0$ term $y/(1-y)^2$. This product is a
proof obligation independent of any K3 Gromov–Witten formula.

*Needs:* §2.2.

## Layer 3: Relative geometry and multiple covers

### 3.1 Relative and rubber theories

For smooth threefold pairs with a smooth divisor and semistable degenerations
with two transverse components, construct expansions by chains of projective
normal bundles, their automorphisms, smoothing parameters and contraction maps.
Build relative stable maps with matching contact orders and relative stable
pairs with normal admissibility and finite expansion stabilizers. Prove boundedness,
properness, the relative obstruction theories and gluing over the boundary
evaluation spaces. For maps use weighted partitions and diagonal contraction,
for pairs the Hilbert scheme of boundary points and its intersection pairing.
Prove both degeneration formulas with smoothing multiplicities, automorphism
factors and the Euler characteristic correction by boundary length.

Construct rubber moduli by quotienting the distinguished scaling, prove the
rigidification and boundary formulas for their virtual classes and build the
reduced theory of fibre classes on K3 rubber. Establish the comparisons of
complexes and cones of PT §§6.3–6.7, including the translation direction and
the compatibility of reduction with cutting one node.

*Needs:* §§1.2–1.3, VirtualFundamentalClass Layer 9 and
AlgebraicGromovWittenTheory §§3.1–4.5.

### 3.2 The logarithm and the cover law

Prove the divisor-insertion recursion of PT Theorem 5 by degeneration to the
normal cone. Integrate it in curve variables with constant coefficient one
to get Corollary 4 and Proposition 19, identifying the logarithm with the
reduced rubber series. Prove choice independence and deformation invariance.
On $S\times\mathbb P^1$ show terms with two independent reductions vanish,
localize at zero and infinity and prove the rubber series equals $t$ times
the local residue. Deduce PT Theorem 6 with $\widetilde R^{\rm prim}_a$ denoting
the primitive series at index $a$, zero for $a<0$,

$$
\widetilde R_{m\alpha}(q)=\sum_{k\mid m}\frac1k
\widetilde R^{\rm prim}_{1+(m/k)^2\alpha^2/2}(-(-q)^k).
$$

Prove rationality in $q$ coefficientwise in curve class. Expand in the pair
basis $(-1)^{g-1}((-q)^k-2+(-q)^{-k})^{g-1}/k$, prove uniqueness and show
vanishing in negative genus and independence of divisibility of the resulting
pair BPS counts (PT §7.6). Only rational functions are substituted at $-q=e^{iu}$.

*Needs:* §§2.2–2.3, 3.1.

## Layer 4: Recovering the map theory

### 4.1 The test family and Noether–Lefschetz numbers

Take $B$ the blowup of $\mathbb P^2\times\mathbb P^1$ at one point.
Construct a general anticanonical $X\subset B\times\mathbb P^1$ fibred over
the last factor. Verify smooth total space, trivial canonical bundle, at worst
nodal fibres, and the primitive polarization from the two hyperplanes and
exceptional divisor with Gram matrix
$\left(\begin{smallmatrix}2&3&0\\3&0&0\\0&0&-2\end{smallmatrix}\right)$.

Construct the lattice-polarized period quotient and Noether–Lefschetz divisor
cycles with multiplicities of classes of divisibility $m$, index $h$ and
degree triple $d$. Define $NL_{m,h,d}$ by intersection with the base, including
the excess Hodge-line term for classes in the polarization lattice. Prove
finiteness at fixed positive degree, the discriminant bound, base change and
the nodal convention by double cover, simultaneous resolution and division
by the cover degree. Prove the degree and intersection computations of PT §§1–2.

*Needs:* §1.1 and K3Surfaces §§4.1, 6.1–6.2.

### 4.2 The two Noether–Lefschetz comparisons

For each positive vertical degree triple prove the two identities of PT
Theorems 3 and 4. The connected threefold map BPS count is
$\sum_{m,h}NL_{m,h,d}r_{g,m,h}$, and the logarithmic pair BPS count has the
same expression with pair counts. For maps compare the vertical obstruction
theory with the reduced fibre theory, obtaining the Hodge Euler factor and
the local Hodge-locus intersection multiplicity. Prove the excess and nodal
corrections, including descent from simultaneous resolution.

For pairs prove the isolated-class contribution with its scheme-theoretic
multiplicity (PT Proposition 23). For all other contributions construct the
auxiliary polarized moduli surface and moving curves of PT §§8.4–8.6 for each
ample-degree cutoff. Prove the avoidance and transversality lemmas, separate
supports, and apply degeneration to compare the pencil with its reducible
member. Account for the common components and singular fibres in the
cancellation of PT (8.20). Pass from the degree cutoff to all coefficients.
Do not assume that every relevant class is isolated in the original family.

*Needs:* §§3.2, 4.1.

### 4.3 The threefold GW/pairs correspondence

Prove the GW/pairs correspondence used in PT §3.3 for this $X$.
For nonzero vertical degrees compare the disconnected map partition function
without contracted connected components with the pair partition function,
both normalized to constant term one, after $-q=e^{iu}$. Establish rationality
on the pair side. This is the complete-intersection application of
Pandharipande–Pixton, [*Gromov–Witten/Pairs correspondence for the quintic
3-fold*](https://arxiv.org/abs/1206.5490) (PT [38]). Supply the degeneration argument for this hypersurface.

Construct the relative toric cap and tube calculations by localization, the
cohomology-weighted partition basis of boundary Hilbert schemes and the
invertible capped descendent transformation with the dual gluing factors.
Prove the relative correspondence for the toric pieces, the projective bundles
over surfaces and curve fibrations occurring in the factorization of the
anticanonical equation. Construct the factorizations, semistable resolutions
and blowup comparisons, and prove invertibility of the relative linear
systems reconstructing the smooth fibre. Include the auxiliary relative
insertions needed to close the degeneration equations. A genus-zero toric
mirror theorem alone gives no such comparison.

*Needs:* §§3.1, 4.1 and QuantumLefschetz §4.3.

### 4.4 Inversion and the product

Take logarithms, match the multiple-cover bases and prove equality of the
threefold BPS counts. Establish the initial $h\le0$ map and pair counts
by deformation to empty classes and the local $(-2)$-curve calculation,
including the all-genus multiple covers via the two negative normal lines
in a transverse threefold family. For $h>0$ write $h-1=m^2(s-1)$, treating
inadmissible indices as zero. Use degree triple
$(2ms+3m,3ms,-2m(s+1))$ to prove the triangularity of PT Proposition 1.
At equal index only the specified divisibility survives and the diagonal
coefficient is $-2$. Deduce equality of K3 counts for every genus and
divisibility and PT Theorem 2 for the potentials.

Insert the signed primitive product of §2.3 and use §3.2 to obtain the
opening identity. Prove integrality and $r_{g,h}=0$ for $g>h$ by the integral
symmetric Laurent polynomial basis in $y+y^{-1}-2$. Check
$r_{0,0}=1$, $r_{0,1}=24$, $r_{1,1}=-2$, the genus-zero product at $y=1$
and $R_{0,2\alpha}=1/8$ for a primitive root (`doubleRoot`).

Relate the answer to the finite polynomial `productCoefficient`. Set
$w=2-y-y^{-1}$. The paired denominator before squaring is
$1-(2-w)Q^\ell+Q^{2\ell}$. Prove that cutting the product and each geometric
series at index $h$ preserves the coefficient of $Q^h$, and that its $w^g$
coefficient equals $r_{g,h}$. Deduce `productCoefficient_vanish` and
`productCoefficient_one`.

*Needs:* §§4.2–4.3.

## Layer 5: Lattice polarizations and point insertions

### 5.1 Vertical classes in families

Take a primitive sublattice $\Lambda$ of the K3 lattice of signature $(1,r-1)$
with fixed embedding type and basis $v_i$. Use a smooth projective threefold
$\pi:X\to C$ over a smooth complete curve as in PT §1. The fibres are K3
surfaces with at most one ordinary double point each. Line bundles realizing the
$v_i$ restrict to the prescribed primitive lattice on each resolved fibre.
Require a simultaneous primitive quasi-polarization $\lambda\in\Lambda$,
big and nef fibrewise. For any multidegree $d$ positive on $\lambda$, sum the
connected vertical BPS numbers over all classes of degree $d$. Prove PT
Theorems 3 and 7 in this generality,

$$
 n^X_{g,d}=\sum_{m,h}r_{g,m,h}NL^\pi_{m,h,d}
         =\sum_{h\ge0}r_{g,h}NL^\pi_{h,d}.
$$

Construct the period quotient and the refined divisors for the given embedding.
Generalize the discriminant, excess and nodal calculations of §4.1, including
the class of discriminant zero. Prove the degree sums finite after discarding
vanishing terms, the refined comparison by the map argument of §4.2 and the
unrefined identity by §4.4. Verify zero virtual dimension on vertical classes
without requiring a Calabi–Yau total space. Recover the rank-three example.

*Needs:* §§4.1–4.2, 4.4.

### 5.2 Local stable pairs with insertions

Let $S$ be a projective complex K3 or abelian surface, $p$ the point class,
$\beta$ nonzero effective and $a\ge0$. For each positive $k$ dividing $\beta$
choose a surface $S_k$ of the same kind and a graded rational cohomology algebra
isomorphism $\phi_k$ preserving $p$ and sending $\beta/k$ to a primitive
effective class $\beta_k$, using Poincaré duality. Use zero for a term with no
such model. Prove existence in the admissible squares and independence for point
insertions by deformation to elliptic models. Include the lattice classification
of polarizations on abelian surfaces and the isotropic case.

On $S\times\mathbb A^1$ with scaling weight $t$, pull back $p$ from $S$.
Define $\mathrm{ch}_2(p)$ by multiplying the universal sheaf's second Chern
character by this class and pushing along the target. Write $Z_{\beta,a}(x)$
for the reduced equivariant pair series with insertion $\mathrm{ch}_2(p)^a$
and weight $(-x)^{\int\mathrm{ch}_3(F)}$. Prove the point case of
Oberdieck–Pandharipande (OP) Theorem 24,

$$
 Z_{\beta,a}(x)=\sum_{k\mid\beta}k^{2a-1}Z_{\beta_k,a}(x^k).
$$

Extend the fixed-locus reduction to abelian surfaces, construct the nested Quot
schemes for the fixed flags and compute the moving classes and restrictions of
the universal insertions. Prove the comparison of reduced tautological integrals
in OP Theorem 21 by constructing the master space of Appendix A, computing the
two end contributions and cancelling the remaining wall terms. Derive the
primitive comparison of OP §§3–5, tracking the sign from the third Chern
character and the factor $k^2$ per insertion.

*Needs:* §§1.2, 2.1–2.2, 3.2 and ReducedGromovWitten §3.2.

### 5.3 The Hodge multiple-cover law

For $0\le a\le g$ set
$H_{g,a}(S,\beta)=\int_{[\overline M_{g,a}(S,\beta)]^{\rm red}}
\lambda_{g-a}\prod_i\mathrm{ev}_i^*p$.
Prove OP Theorem 3 for both kinds of surface,

$$
 H_{g,a}(S,\beta)=\sum_{k\mid\beta} k^{2g-3+2a}H_{g,a}(S_k,\beta_k).
$$

Prove the absolute families correspondence used in OP Theorem 42. Construct
the transverse twistor family for the class, identify its family virtual
counts with the two reduced theories, and implement Pardon's semipositive
threefold comparison for primary insertions in this family. Include the
equivariant comparison for the line factor by localization to proper support.
Prove rationality of §5.2 and identify its expansion at $x=e^z$ with the local
map series weighted by $(-1)^{g-1}z^{2g-2}$. Show why extra disconnected
components vanish. The moving Euler factor
$e(\mathbb E^\vee\otimes t)/t$ selects $(-1)^{g-a}t^{a-1}\lambda_{g-a}$
by dimension. Extract the coefficient, check the exponent of $k$ and recover
the signed K3 cover law of §4.4 when $a=0$.

*Needs:* §§4.4, 5.2 and QuantumLefschetz §4.3.

## Scope and ownership

The stable-pair construction and both threefold comparisons belong here.
The map theory on surfaces belongs to ReducedGromovWitten. The product counts
K3 classes. The extension to abelian surfaces concerns the cover law. OP Theorem
2 for arbitrary descendants assumes a relative correspondence. The absolute
correspondence used in §5.3 does not supply that hypothesis.

## Exact supplier contracts

### From AlgebraicGromovWittenTheory

§1.2 and §§3.1–4.5 supply degree series, maps, evaluation and gluing.

### From ReducedGromovWitten

§§1.2–2.4 and 3.2 supply semiregularity, reduced classes and Hodge integrals.

### From K3Surfaces

§§3.1–4.1 and 5.1–6.2 supply lattice, cone and period geometry.

### From SchemeAndStackFoundations

§§2.20 and 4.14 supply Quot and duality.

### From VirtualFundamentalClass

Layers 3–7 and 9 supply perfect obstruction theories, cones and pullbacks.

### From MinimalModelProgramDictionary

§7.3 supplies Gieseker stability.

### From QuantumLefschetz

§4.3 supplies the equivariant virtual localization formula.

## References

- [Pandharipande–Thomas, The Katz–Klemm–Vafa conjecture for K3 surfaces](https://arxiv.org/abs/1404.6698), Theorems 1–7.
- [Pandharipande–Pixton, Gromov–Witten/Pairs correspondence for the quintic 3-fold](https://arxiv.org/abs/1206.5490).
- [Oberdieck–Pandharipande, The multiple cover formula for K3 and abelian surfaces](https://arxiv.org/abs/2605.30008), §§2–5, 7 and Appendix A.
