# Roadmap: Reduced Gromov–Witten theory of surfaces

**Summary.** Remove the part of the obstruction to deforming a stable map that
comes from the determinant of its image on a smooth projective surface. For
every genus and nonzero class, construct the reduced cycle whenever the
semiregularity map is surjective at every map in the component. Prove that
Kool and Thomas’s cup-product condition suffices, and prove it for every
nonzero effective K3 class. Treat partial reductions and proper loci of
maps to open surfaces as well.

AlgebraicGromovWittenTheory supplies the ordinary stable-map stack,
VirtualFundamentalClass turns the new obstruction theory into a cycle and
K3Surfaces supplies the period comparison. The signed Hodge integrals enter
the Katz–Klemm–Vafa formula. Layer 1 identifies the class and its infinitesimal
Hodge locus. Layers 2 and 3 construct the Kool–Thomas theory and invariants.
Layer 4 gives the determinant construction with weaker hypotheses.

## Conventions

Let $S$ be a smooth connected projective complex surface, $g,n\ge0$, and
$0\ne\beta\in H_2(S,\mathbb Z)$ an effective class. Also write $\beta$ for
its Poincaré dual and its image in $H^1(\Omega^1_S)$ when forming

$$
c_\beta:H^1(T_S)\longrightarrow H^2(\mathcal O_S),\qquad
\kappa\longmapsto \kappa\mathbin{\lrcorner}\beta .
$$

For the Kool–Thomas construction assume **$c_\beta$ is onto**. Construct a reduced perfect obstruction theory on
$M=\overline M_{g,n}(S,\beta)$ and its canonical reduced virtual cycle in rational
Chow, of complex dimension

$$ v=g-1-K_S\cdot\beta+n+p_g,\qquad p_g=h^2(\mathcal O_S). $$

## Layer 1: The class and its deformations

### 1.1 Integral components of stable maps

Use the universal family and virtual class of
[algebraic Gromov–Witten theory](https://github.com/TauCetiProject/TauCetiRoadmap/pull/1998).
Refine its numerical degree by the integral fundamental class of the image cycle
with generic covering multiplicities. Construct the determinant line of the derived
pushforward of the structure sheaf of the source to the surface. Prove perfectness
relative to a test base, base change, and that its first Chern class is the image
class, including over reducible nodal curves with contracted components. Give both
the divisor and topological descriptions, retaining integral torsion.

Prove local constancy in families by the determinant and the integral cohomology
local system. Algebraize the resulting open and closed components by the Picard
scheme, including the finite decomposition at fixed numerical degree. Restrict
the obstruction theory and virtual cycle and prove additivity on their union.
Establish the relative construction for a smooth projective family and a locally
constant class, with descent on overlaps.

*Needs:* AlgebraicGromovWittenTheory §§3.1–3.5, 4.1–4.5,
ComplexComparisonPartII §C5.4 and ComplexKahlerGeometry §§6.3–6.4.

### 1.2 The infinitesimal Hodge locus

Identify first-order deformations of $S$ with $H^1(T_S)$ and calculate the
obstruction to extending a line bundle by the Čech cocycle of its transition
functions. Prove it is contraction with its first Chern class. Compare with the
derivative of the projection of the flat class to $H^2(\mathcal O)$ by de Rham
comparison and Griffiths transversality. Give the relative cup product, trace
and base-change maps. Extend the local-system and filtration calculation of
K3Surfaces to arbitrary smooth projective surface families, without any
unobstructedness assumption on their full deformation space.

Choose $V\subset H^1(T_S)$ mapping isomorphically under $c_\beta$ onto
$H^2(\mathcal O_S)$. Over $B=\operatorname{Spec}(\mathbb C\oplus V^\vee)$
with square-zero ideal, construct the deformation $S_B$ classified by the
inclusion. Prove that the zero scheme of the projected class is the reduced
origin. Establish this after arbitrary base change to $B$ by computing the
linear equations of the zero scheme.

*Needs:* §1.1, SchemeAndStackFoundations §§2.20, 4.6 and K3Surfaces §3.1.

### 1.3 Scheme-theoretic support

Prove that stable maps to fibres of $S_B/B$ of the indicated class are exactly
the central moduli stack $M$ over $B$. For a family over any test scheme use
the relative determinant line to show that the base map kills the ideal of the
origin, then prove the equivalence on objects, arrows and pullbacks. Construct
the relative mapping stack here by descent of the central description, including
its infinitesimal deformation problem. No relative projective polarization of
$S_B$ is presumed. A comparison of complex points would lose precisely the
infinitesimal information needed in Layer 2.

*Needs:* §1.2.

## Layer 2: Removing the obstruction quotient

### 2.1 Semiregularity on the universal curve

Use cohomological degrees $[-1,0]$ for the cotangent-side perfect obstruction
complex $E^\bullet$ of maps with moving pointed domain. Derive its presentation
from the two-term complex of $f^*\Omega_S^1$ in degree zero mapping to the
marked relative differentials in degree one, by derived Hom, curve pushforward
and duality. Compare with the theory relative to prestable curves.

Construct the dual semiregularity morphism
$H^0(K_S)\otimes\mathcal O_M[1]\to E^\bullet$ as in Kool–Thomas (14)–(15).
Pull back a two-form, use the differential of the map on one factor and the
canonical map to the relative dualizing sheaf. Verify the chain condition in
the nodal local model $xy=a$, with dualizing generator $dx/x=-dy/y$,
including marked sections and contracted branches. Check descent and base
change. On a smooth embedded curve identify the obstruction map with the
boundary from the divisor sequence for its normal bundle.

*Needs:* §1.1, StableReduction Layer 2 and VirtualFundamentalClass §§3.3–3.5.

### 2.2 The splitting calculation

Construct the relative obstruction morphism over $B$ and the map
$E^\bullet\to V^\vee\otimes\mathcal O_M[1]$ from the Kodaira–Spencer class.
Prove that its composite with dual semiregularity is the dual of $c_\beta|_V$
shifted by one. Establish the trace identity by pulling back the contraction
and pushing the fundamental cycle forward, including the multiplicities of
non-birational maps. Deduce split surjectivity of the obstruction quotient
onto $H^2(\mathcal O_S)\otimes\mathcal O_M$.
Identify the complementary kernel and image as in `splitObstruction` of
[Suggested.lean](Suggested.lean).

*Needs:* §§1.3, 2.1.

### 2.3 A reduced obstruction morphism

Construct the cone $E^\bullet_{\rm red}$ of dual semiregularity. Prove that it
is perfect of amplitude $[-1,0]$ and identify it with the fibre of the map to
$V^\vee[1]$ by the splitting. Construct a morphism to the truncated absolute
cotangent complex using the diagram of Kool–Thomas (19)–(21). Prove the
truncated transitivity comparison by a smooth ambient presentation over $B$.
Do not drop the negative cotangent terms of the singular base by treating it
as smooth. Check the isomorphism on $h^0$ and surjection on $h^{-1}$, identify
the reduced obstruction sheaf with the kernel and compute the virtual rank $v$ (`reducedDimension`).

*Needs:* §2.2 and VirtualFundamentalClass Layers 6–7.

### 2.4 The cycle and choices

Construct global resolutions on the quotient presentation and the virtual cycle
$[M]^{\rm red}$. Prove the virtual Chern class formula expressing the cycle
through the intrinsic Fulton class and the virtual tangent class for these
stacks, including its descent from equivariant presentations. Apply it to show
independence of $V$, resolutions and deformation representatives. This asserts
independence of the cycle without asserting uniqueness of the obstruction
morphism. Prove the ordinary class is the reduced one capped with the top Chern
class of the trivial obstruction quotient. Deduce ordinary vanishing for $p_g>0$
and recovery of the ordinary theory for $p_g=0$.

*Needs:* §2.3 and VirtualFundamentalClass §§7.3–7.5, 8.3.

## Layer 3: Invariants and specialization

### 3.1 Integration in families

Construct evaluation descendants and the Hodge bundle
$\mathbb E=\pi_*\omega_\pi$ of rank $g$, with base change and normalization
at separating and nonseparating nodes. Write $\lambda_j=c_j(\mathbb E)$,
$\lambda_0=1$. Integrate monomials in these and the $\psi_i$ against the
reduced class with rational Betti inputs via the joint evaluation pushforward.
Prove multilinearity, graded symmetry, the degree selection rule in real
degree $2v$ and compatibility with algebraic insertions.

For a smooth connected base curve carrying a smooth projective family, a flat
class of type $(1,1)$ and fibrewise surjectivity, build the relative square-zero
construction locally by splitting the relative contraction. Prove compatibility
with refined restriction to each fibre, glue the virtual cycles by a global
intrinsic class formula and prove conservation of the invariants for flat
insertions. Include the empty-fibre case and invariance along chains of such
families. No invariance across a loss of Hodge type is claimed.

*Needs:* §2.4, AlgebraicGromovWittenTheory §§5.1–5.2,
VirtualFundamentalClass §§9.2–9.6 and MotivesAndAlgebraicCycles §2.6.

### 3.2 K3 surfaces

Use Tau Ceti’s [algebraic K3 predicate](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/AlgebraicGeometry/K3Surface/Basic.lean)
and its complex comparison. A nowhere vanishing two-form identifies $T_S$
with $\Omega_S^1$. Use duality and positivity against an ample divisor to prove
$c_\beta$ surjective even when $\beta^2=0$. Identify the reduction with removal
of the symplectic obstruction line and show independence of rescaling the form.
Prove the reduced dimension is $g+n$ (`k3Dimension`) and define

$$
R_{g,\beta}(S)=(-1)^g\int_{[\overline M_{g,0}(S,\beta)]^{\rm red}}\lambda_g.
$$

For a smooth rational $(-2)$-curve in its own class, prove uniqueness of the
unmarked genus-zero map up to unique isomorphism, compute its normal cohomology
and obtain $R_{0,\beta}=1$. For a projective abelian surface use its holomorphic
symplectic form to verify the same contraction hypothesis and rank calculation.
For $\mathbb P^2$ check that the construction changes nothing.

*Needs:* §3.1 and K3Surfaces §§0.1, 1.1, 2.1, 4.1.

## Layer 4: Reduction by the derived determinant

### 4.1 Removing an obstruction space

Prove the reduction lemma of Schürg, Theorem 2.10, in the following form.
On a Deligne–Mumford stack with a perfect obstruction theory $E\to L$, take
a vector bundle $U$ and a map $U[1]\to E$ with a specified null-homotopy
of its composite to $L$. Suppose the dual map on the obstruction sheaf is
surjective onto $U^\vee$. Construct the cone with its induced map to $L$ and
prove the obstruction theory axioms, two-term local resolutions and the rank
increase by $\operatorname{rk}U$. Prove compatibility with étale descent,
flat pullback and passing to a subbundle of $U$. For nested reductions prove
the excess formula using the top Chern class of the remaining dual quotient.
Require the null-homotopy, since a quotient of obstruction sheaves alone gives
no map of complexes.

*Needs:* §2.1, DerivedModuleAlgebra §§0.4–0.6, 0.8–0.10, EnhancedDerivedSheaves §§0.1, 0.3–0.4 and VirtualFundamentalClass §§6.1–6.5.

### 4.2 The determinant null-homotopy

Over a characteristic-zero field construct the derived enhancement of maps from
the universal prestable curve to a smooth projective surface and the derived
Picard stack. Work on connective simplicial commutative test algebras. Build
étale descent for perfect complexes and their equivalences, the relative mapping
functor, its truncation, its cotangent complex by square-zero tests and the
comparison with the ordinary map obstruction morphism. Include the open stable
locus and passage from relative to absolute theories. Construct the derived
pushforward of the graph and the determinant on perfect complexes by descent,
including its differential given by the trace of the Atiyah class.

For the Picard stack prove classical smoothness, compute derived tangent
$R\Gamma(S,\mathcal O_S)[1]$ and identify the fibre of its restricted
cotangent map to the classical cotangent complex with $H^2(\mathcal O_S)^\vee[1]$.
Pull the truncation square back along the determinant. Obtain the required
null-homotopy by functoriality and prove that the resulting arrow into $E$
is dual semiregularity, comparing the trace on the graph with curve duality
also at nodes. This comparison must hold on the universal family.

*Needs:* §§1.1, 4.1 and VirtualFundamentalClassPartII §§9.1–9.3.

### 4.3 Maximal and partial reductions

For any fixed subspace $U\subseteq H^0(K_S)$, construct the open locus where
the obstruction map surjects onto $U^\vee$ and apply §4.1 there. Prove the
geometric criterion at a map $f$. A two-form belongs to the kernel of dual
semiregularity exactly when it vanishes generically along every nonconstant
image component. Prove this on the normalization by contraction with $df$
and check extension at special points, including collapsed components.
Thus full reduction holds whenever no nonzero canonical form contains the
reduced image of any map in the specified locus. Test multiple covers using
the reduced support rather than requiring canonical vanishing with the
multiplicities of the pushforward cycle.

Construct the virtual class in dimension $g-1-K_S\cdot\beta+n+\dim U$.
On the Kool–Thomas locus compare the full cone and prove equality of virtual
cycles by §2.4. Verify the constructions for a symplectic surface, for
$U=0$ and for a proper open and closed union of components. State the
algebraic construction over arbitrary characteristic-zero fields with a
chosen degree component stable under descent. Reserve the integral Betti
class and Hodge formulations for complex realizations.

*Needs:* §§2.4, 4.2.

### 4.4 Families and open surfaces

Generalize the relative construction to smooth projective surface families over
a smooth base of any dimension with a locally constant integral Hodge class.
Use the component of the relative Picard stack of this class, proving local
smoothness there by local extension of the class and the relative identity
component. Require base change for the Hodge bundles and a subbundle of
relative canonical forms satisfying the surjectivity criterion on every fibre.
Prove compatibility of the relative reduction with smooth pullback and
regular fibre Gysin maps and obtain invariance for proper families.

For a smooth quasi-projective surface over $\mathbb C$ choose a smooth
projective compactification. Restrict to the open locus of maps missing the
boundary. Prove independence of compactification by resolving the graph of
two choices, using invariance of global regular two-forms under blowups and
comparing the map obstruction theories over the common open. Supply the
surface compactification and common resolution by resolution of singularities
and elimination of point indeterminacies. Compare partial reductions for
corresponding subspaces. Prove the evaluation and Hodge integral formulas on
proper components. Without proper support retain the virtual cycle.

*Needs:* §§3.1, 4.3, ResolutionOfSingularitiesCharacteristicZero §§5.5, 6.2 and VirtualFundamentalClassPartII Layer 8.

## Scope and ownership

The reduced cycles concern maps to surfaces. The construction on an open surface
uses forms extending to a smooth compactification. The stable-pair reductions
and comparison with threefold fibres belong to KatzKlemmVafa.

## Exact supplier contracts

### From AlgebraicGromovWittenTheory

§§3.1–4.5 and 5.1–5.2 give ordinary map components, obstruction theory and evaluation descendants.

### From ComplexComparisonPartII

§C5.4 gives the first Chern class comparison.

### From ComplexKahlerGeometry

§§6.3–6.4 identify Hodge types and classes of analytic cycles.

### From SchemeAndStackFoundations

§§2.20, 4.6 supply duality and infinitesimal deformation of line bundles.

### From K3Surfaces

§§0.1, 1.1, 2.1, 3.1, 4.1 give the K3 predicate comparison, cup form, families and periods.

### From ResolutionOfSingularitiesCharacteristicZero

§§5.5, 6.2 supply resolution preserving the smooth open and smooth compactification.

### From StableReduction

Layer 2 supplies the dualizing line and trace on nodal curves.

### From VirtualFundamentalClass

Layers 3 and 6–9 supply obstruction complexes, virtual classes and base change.

### From VirtualFundamentalClassPartII

Layer 8 and §§9.1–9.3 supply relative specialization and map duality.

### From MotivesAndAlgebraicCycles

§2.6 realizes algebraic correspondences on Betti cohomology.

### From DerivedModuleAlgebra

§§0.4–0.6, 0.8–0.10 supply the cotangent complex, square-zero extensions and derived base change.

### From EnhancedDerivedSheaves

§§0.1, 0.3–0.4 supply coherent tensor, Hom and derived image.

### From Mathlib and Tau Ceti

Use linear maps, kernels and complements and the algebraic K3 predicate cited in §3.2.

## References

- [Kool–Thomas, Reduced classes and curve counting on surfaces I](https://arxiv.org/abs/1112.3069), Theorem 2.4 and §3.1.
- [Schürg, More reduced obstruction theories](https://arxiv.org/abs/1209.4631), Theorem 2.10 and §4.
- [Schürg–Toën–Vezzosi, Derived algebraic geometry, determinants of perfect complexes, and applications to obstruction theories for maps and complexes](https://arxiv.org/abs/1102.1150).
- [Pridham, Semiregularity as a consequence of Goodwillie’s theorem](https://arxiv.org/abs/1208.3111).
