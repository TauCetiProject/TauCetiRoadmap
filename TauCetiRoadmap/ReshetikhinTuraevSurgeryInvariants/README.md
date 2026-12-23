# Roadmap: Reshetikhin–Turaev surgery invariants

**Summary.** Construct the Witten–Reshetikhin–Turaev invariant of closed
connected oriented 3-manifolds from an actual modular category. Reuse
framed ribbon-link evaluation, construct Kirby-color sliding and the
surgery normalization, and prove independence of surgery presentation.
Extend the invariant to embedded colored framed links and compare the
two normalizations below. DiagrammaticCoherence supplies framed ribbon-link
evaluation, GeometricTopology supplies Dehn filling and surgery presentations,
FourManifolds supplies framed-link handlebodies and their Kirby moves,
KirbyCalculus supplies the completeness theorems for surgery presentations,
and BraidedFusionAndModularData supplies the categorical modular identities.
Layer 0 connects evaluation with geometric surgery; Layer 1 proves sliding
and presentation independence; Layer 2 compares normalizations and extends
the invariant to colored links inside manifolds.

## Conventions

Let k be an algebraically closed characteristic-zero field and C an actual
k-linear ribbon fusion category with nondegenerate categorical S-matrix.
Use its ribbon/pivotal traces and twists, with finite simple-class set I,
simple representatives X_i, d_i=dim(X_i), and scalar θ_i on X_i.
No unitarity or positive spherical structure is assumed; d_i are not
silently replaced by Frobenius–Perron dimensions. Write
Dim(C)=Σ_i d_i² and Δ±=Σ_i d_i²θ_i^±1, consuming Δ+Δ−=Dim(C)≠0.

Use the forward twist for positive framing. Explicitly compare this with
BraidedFusionAndModularData's inverse-twist matrix T; the present θ_i are
the inverses of its diagonal entries. Use the actual scalar identification
End(𝟙_C)≅k and framed oriented links in the standard oriented S³.

The Kirby color Ω=Σ_i d_i X_i is a formal k-linear combination of labels,
not an object of C. For an m-component link L, evaluation with Ω on every
component means the finite sum over I^m with coefficient ∏_a d_(i_a).
Zero-framed surgery components remain present; they are not deleted as
empty boundary components.

## Layer 0: evaluation and the surgery bridge

### 0.1 Weighted ribbon-link evaluation

Consume the typed framed ribbon-link category and evaluation functor of
DiagrammaticCoherence §§7.1, 8.1–8.2. Read its closed-link evaluation through
End(𝟙_C)≅k. Extend multilinearly to formal colors by finite sums, and prove
independence of simple representatives and invariance under framed isotopy and permutation
of components. Reuse DiagrammaticCoherence §8.2’s closure/trace and
orientation/dual comparisons. Reorienting a surgery component dualizes its
simple label; use d_(i*)=d_i and reindex the finite Ω sum to prove
independence of the chosen surgery-component orientations.
Prove disjoint-union multiplicativity and the values of zero-, positive-
and negative-one-framed unknots colored by Ω: Dim(C), Δ+ and Δ−.

*Needs:* DiagrammaticCoherence §§7.1, 8.1–8.2; PivotalSpherical §§2.1, 6.9, 10.1;
BraidedFusionAndModularData §3.3; native simple objects, categorical
traces, finite sums and scalar endomorphisms.

**Checks.** In Vec, the Ω-colored zero-framed unknot evaluates to 1.
For a semion category with d=(1,1), θ=(1,i), its n-framed unknot evaluates
to 1+i^n. Formal coefficients d_i need not be nonnegative integers.

### 0.2 Framed surgery comparison and Kirby completeness

Consume FourManifolds §1.4's actual oriented framed-link 0/2-handlebody
W_L, full integral linking matrix B_L, framed handle slides with specified
bands, and addition/removal of an unlinked ±1-framed unknot. Reuse its
integral congruence B_L ↦ PᵀB_LP, orthogonal ±1 summand, and oriented
boundary diffeomorphisms. These moves and their boundary invariance are
not constructed a second time here.

Compare ∂W_L, with its outward-first orientation, to GeometricTopology
§5.2's integer Dehn filling M_L. Construct the comparison from the
geometric ribbon presentation of §0.1, retaining orientations, meridians,
preferred longitudes, integer framings and the actual exterior inclusions.
Prove that changes of collars, tubular neighborhoods and ribbon-to-filling
choices give compatible oriented diffeomorphisms. This comparison is the
new bridge; it is not a second definition of Dehn filling or a matrix
assigned to an abstract manifold.

**Converse Kirby theorem.** Consume KirbyCalculus §3.4 in the following
form. For every two finite oriented integer-framed
links L and L′ in S³, if there exists an orientation-preserving
diffeomorphism M_L ≅ M_L′, there exists a finite sequence from L to L′
of framed ambient isotopies, component reordering/orientation changes,
framed handle slides and disjoint ±1 stabilizations or their inverses.
Orientation changes here change the chosen orientation of a surgery
component and preserve its integer framing. Conversely, every such
sequence gives an orientation-preserving diffeomorphism of the fillings
by FourManifolds §1.4 and the comparison above. The statement concerns
existence of a diffeomorphism; it does not claim that the sequence realizes
every prescribed diffeomorphism on the nose. Combine this result with
GeometricTopology §5.2's Lickorish–Wallace theorem to obtain surgery
presentations of all closed connected oriented smooth 3-manifolds.

KirbyCalculus owns the completeness proof, including its bordism and
handle reductions. Transport its filling model and move relation through
the comparison above, checking the band framings and the oriented boundary
identifications. This roadmap owns that transport, not another proof of
the converse theorem.

For Q_L(x)=xᵀ(B_L⊗ℝ)x on ℝ^m, set
e+=sigPos Q_L and e−=sigNeg Q_L.
Use Mathlib's equivalence invariance and weighted-sum-of-squares formulas
for the handle-slide congruence and ±1 stabilization; zeros count in
neither index. Transport FourManifolds §1.5's H₁(∂W_L;ℤ) ≅ coker(B_L)
along the bridge, giving b₁(M_L)=m−rank(B_L⊗ℝ)=m−e+−e−.
The matrix/filling comparison is required; the cokernel theorem and the
inertia theory themselves remain with their suppliers.

Source: Kirby, *A calculus for framed links in S³*, Inventiones
Mathematicae 45 (1978), Theorem 1, p. 36; KirbyCalculus §3.4;
Sözer–Virelizier §4.1, p. 8.

*Needs:* §0.1; FourManifolds §§1.4–1.5; GeometricTopology §5.2;
DiagrammaticCoherence §7.1; KirbyCalculus §3.4;
Mathlib quadratic-form signature, equivalence
invariance, weighted sums of squares and finite-rank scalar extension.

## Layer 1: Kirby colors and the invariant

### 1.1 Sliding and the modular encircling identity

For simple X_j, construct the endomorphism obtained by an Ω-colored
zero-framed loop encircling its strand. Prove its scalar is
Σ_i d_i S_ij/d_j, hence Dim(C) for j=𝟙 and zero otherwise. Use the
actual categorical Hopf-link S-matrix, simple-dimension nonvanishing and
the native modular identities; no arbitrary numerical S/T datum suffices.

Use this and the ribbon/fusion decomposition to prove the Kirby-color
sliding identity for a strand of every object X over an Ω-colored
component. The two tangles give the same endomorphism of X, even when
the Ω-colored arc belongs to a knotted component linked with other
strands. Include the band orientation and transported framing, and
retain any other colored strands. Extend the identity to formal colors
by finite linearity; the Ω-over-Ω surgery-component slide is a consequence.
Give the finite sum/reindexing and morphism-level ribbon identities
underlying sliding, not only an equation postulated for closed links.

*Needs:* §0.1; BraidedFusionAndModularData §3.3;
DiagrammaticCoherence §7.1; native finite simple decompositions and
categorical traces.

Source: Sözer–Virelizier §2.8, pp. 6–7, and Theorem 4.1, p. 8.

**Check.** For Vec, encircling is identity. In a modular category the
encircling operator annihilates every nonunit simple; this is not the
identity endomorphism on arbitrary objects.

### 1.2 The surgery invariant and presentation independence

Define, on an m-component surgery presentation,

    WRT_C(M_L)=Δ+^(−e+) Δ−^(−e−) F_C(L(Ω)).

Prove invariance under both Kirby moves, using §1.1 and the two framed
unknot evaluations. Descend through §0.2 to an invariant of actual closed
connected oriented smooth 3-manifolds, invariant under orientation-
preserving diffeomorphism. Prove independence of representatives, component
order and all surgery/evaluation bridge choices.

Prove WRT_C(S³)=1, WRT_C(S¹×S²)=Dim(C), and multiplicativity under connected
sum. Prove transport under ribbon equivalences preserving the scalar and
pivotal structures. For orientation reversal reuse DiagrammaticCoherence §8.2’s mirror ribbon
category with inverse braiding and twist, not reversal of arrows or tensor
order. State and prove

    WRT_C(−M)=WRT_(C^mirror)(M).

Mirroring a surgery link changes B_L to −B_L, exchanges e+ and e−,
and satisfies F_C(mirror L)=F_(C^mirror)(L) and
Δ±(C^mirror)=Δ∓(C). Carry these identifications through the filling bridge.
No complex conjugation is asserted without a compatible unitary structure.

*Needs:* §§0.1–0.2, 1.1; DiagrammaticCoherence §8.2;
BraidedFusionAndModularData §3.3; Mathlib scalar inverses and integer powers.

Source: Sözer–Virelizier Theorem 4.1 and §4.2, p. 8; §6, p. 13,
records the mirror/orientation comparison for τ. The original construction
is Reshetikhin–Turaev (1991).

**Checks.** Both ±1 surgeries on the unknot give 1. Zero surgery gives
Dim(C), since the zero eigenvalue contributes to neither e+ nor e−.
For the semion category, 2-surgery on the unknot gives 0. A 3-manifold
invariant is not required to be nonzero.

## Layer 2: normalization and colored-link extension

### 2.1 Weight-zero normalization and links inside manifolds

Choose D with D²=Dim(C) and set κ=Δ+/D, so κ⁻¹=Δ−/D.
D and κ are nonzero; all displayed exponents are integers, including
the signed signature e+−e− and the negative Betti exponent. Define the
weight-zero normalization

    τ_C(M)=D^(−b₁(M)−1) WRT_C(M).

Prove that its surgery formula is
D^(−m−1)κ^(−(e+−e−))F_C(L(Ω)). Prove τ_C(S³)=D⁻¹,
τ_C(S¹×S²)=1 and τ_C(M#N)=D τ_C(M)τ_C(N). Retain the choice of D.
They differ on S³ exactly when D≠1. For D=1 the comparison factor is 1
for every M, so the two normalizations coincide on all manifolds.

**Check.** For Vec with its standard ribbon structure and D=1,
Dim(C)=Δ+=Δ−=1, WRT_C(M)=τ_C(M)=1 for every closed connected oriented M.
In particular both values on S³ and S¹×S² are 1.

**Relative surgery theorem.** For every closed connected oriented smooth
3-manifold M and every finite embedded oriented framed C-colored link K
in M, there exist disjoint links L and K̃ in S³, with L oriented
integer-framed and K̃ carrying the orientations, framings and colors of K,
and an orientation-preserving diffeomorphism (M_L,K̃) ≅ (M,K). For any two such
presentations (L,K̃) and (L′,K̃′), if their filled decorated pairs are
orientation-preserving diffeomorphic preserving the component colors,
orientations and framings, there exists a finite sequence of framed
ambient isotopies of the pair, reorderings respecting the labels,
orientation changes of surgery components preserving their integer framings,
Kirby moves on L in the complement of K̃, and slides of a component of K̃ over
a component of L, ending at (L′,K̃′). The decorated component retains its
color; its orientation and framing are transported by the band slide.
The inverse moves are included. A surgery component is not slid over a
decorated component, and decorated components are not used as new surgery
components. Conversely, each allowed move induces an oriented
identification of the filled decorated pairs.

For existence, isotope K away from the surgery solid-torus cores and
pull it back into the exterior of a Lickorish–Wallace presentation,
using GeometricTopology §3.3's isotopy extension. Prove completeness by
the following reduction to Roberts' theorem, supplied by KirbyCalculus
§3.4. Its ambient manifold has boundary; it is not the absolute S³ case.

1. **Decorated unlink reduction.** Every pair (L,K̃) is related by the
   displayed moves to a pair (J,U), where U is a fixed standard oriented
   unlink with prescribed component colors and standard zero framings.
   Establish the local crossing-change and framing-change identities:
   introduce a disjoint ±1 surgery unknot, slide the affected decorated
   strands over it, and retain the resulting surgery components as needed.
   Track the filled decorated pair and its normal framings in each identity.
   A finite sequence of crossing changes unknots and separates the
   decorated components; the framing identities give the stated framings.
2. **Exterior comparison.** For E=S³∖int ν(U), an orientation-preserving
   identification of the two filled framed colored pairs gives, after
   matching labelled tubular neighborhoods and correcting their boundary
   parametrizations by collar isotopies, a diffeomorphism E_J ≅ E_J′
   equal to the identity on ∂E. The colors match the components; the
   orientations and framings match the meridian/longitude parametrizations.
   Prove that each boundary-torus map fixes the meridian and framed
   longitude in homology, hence is isotopic to the identity by
   GeometricTopology §1.7.2; extend the correction over a collar using
   §§1.1, 3.3 after matching the tubes with §1.5. E is compact, connected
   and oriented. Roberts'
   Theorem 1 therefore gives a finite sequence of isotopies and O1, O2,
   O3 moves on J inside E, with its boundary fixed.
3. **Decorated elimination of O3.** Consume KirbyCalculus §1.2's
   elimination of O3 in S³ and prove that it can be carried out with the
   decorated strands retained. In the O3 pair, write A for the framed
   surgery knot and μ for its small zero-framed surgery meridian.
   Crossing changes involving A are implemented by slides over μ:
   surgery strands use surgery-over-surgery slides, and a strand of U
   uses a decorated-over-μ slide. Track the band framing in both cases.
   Prove the framed-pair identity that, after these changes, the standard
   S³ elimination removes the surgery pair and returns the decorated
   strands by framed isotopy to those of the O3 endpoint. Each O3 step
   must thereby factor through only the displayed moves, preserving the
   filled decorated pair, its colors, orientations and normal framings.
   This is the decorated factorization target; KirbyCalculus supplies
   the generic S³ elimination.

Compose these three comparisons, including the inverse unlink reductions,
to obtain the stated relative theorem. The decorated link is allowed to
move and slide over surgery components. Kirby §5, Remark 4, p. 53,
concerns instead a calculus fixing a common surgery sublink; Roberts'
boundary theorem supplies the missing general ambient-manifold input.
The three decorated comparisons are targets of this roadmap, not the
statement of Roberts' theorem. Sözer–Virelizier §4.2, p. 8, supplies
the colored invariant formula.

Define

    WRT_C(M_L,K̃)=Δ+^(−e+)Δ−^(−e−)F_C(L(Ω)∪K̃).

Prove independence using the relative theorem and the decorated sliding
identity of §1.1, including slides of K̃ over Ω-colored surgery components.
The unknot factor is unchanged by stabilization away from K̃. Prove
compatibility with empty K, colored framed isotopy and ribbon equivalences;
multilinearity and disjoint-union multiplicativity concern split link
evaluation in S³, not arbitrary two sublinks in the same manifold.
The normalized colored extension uses the same D^(−b₁(M)−1) factor.

Source: Sözer–Virelizier §§4.2–4.3, pp. 8–9; Turaev–Virelizier
arXiv:1006.3501v4, §11.1, p. 34, for the anomaly-free surgery formula
with D=Δ+=Δ− (hence κ=1), and §13.2, Lemma 13.1, p. 55, for a
genuine 3-dimensional TQFT and its canonical torus vector. The latter
lemma is not the anomaly-free categorical formula or a relative
Kirby-completeness theorem.
For the exterior completeness input, use Roberts, *Kirby calculus in
manifolds with boundary*, arXiv:math/9812086v1, Introduction, Theorem 1
and proof, Stage 1; KirbyCalculus §§1.2, 3.4.

*Needs:* §§0.1–0.2, 1.1–1.2; FourManifolds §§1.4–1.5;
GeometricTopology §§1.1, 1.5, 1.7.2, 3.3, 5.2;
KirbyCalculus §§1.2, 3.4; DiagrammaticCoherence §§7.1, 8.2;
Mathlib scalar integer powers and finite sums.

## Scope and ownership

This roadmap owns the finite formal-color construction, modular sliding,
cross-model surgery bridge and transport of Kirby completeness,
closed 3-manifold invariant, normalization and the
embedded colored-link extension. DiagrammaticCoherence owns framed ribbon
isotopy/evaluation, GeometricTopology owns generic Dehn filling and
Lickorish–Wallace, and BraidedFusionAndModularData owns the categorical
S/Gauss identities. KirbyCalculus owns the absolute converse and Roberts'
theorem for manifolds with boundary; this roadmap owns their application
to the filling bridge and the decorated-pair reduction. FourManifolds owns
framed-link handlebodies, linking
matrices, Kirby moves, oriented boundary diffeomorphisms and the boundary
homology computation. The bordism and Cerf-theoretic constructions needed
by KirbyCalculus remain with its suppliers. Their implementations and specified
constructions are reused at their existing generality.

General surface state spaces, mapping-class actions, gluing, Maslov/weight
anomaly corrections and a full modular functor/TQFT are outside this scope.
No genuine TQFT is asserted for an arbitrary anomalous modular category. Turaev–Viro state
sums, their comparison with RT of the center, nonsemisimple invariants,
homotopy TQFTs and knot homology are outside this scope.
TensorProductAlgebrasAndKnotHomology specifies Webster’s categorified
tangle/link theory, a distinct subject with no dependency on this invariant.

## Exact supplier contracts

### From DiagrammaticCoherence

Use §§7.1, 8.1–8.2 for the typed framed ribbon-link category, its evaluation
functor, closure/trace identity and mirror/orientation comparisons. Section
0.1 supplies finite formal-color extension; §0.2 supplies the comparison
with geometric surgery presentations.

### From GeometricTopology

Use §§1.1, 1.5, 1.7.2 for collars, tubular neighborhoods and torus-isotopy
classification; §3.3 for isotopy extension; and §5.2 for smooth links,
Dehn filling and Lickorish–Wallace surgery presentations. Section 0.2 compares its actual
fillings with FourManifolds' boundary model and transports Kirby completeness;
§2.1 constructs and proves the relative decorated-pair comparison.

### From FourManifolds

Use §1.4 for the actual 0/2-handlebody, full integral linking matrix,
framed handle slides, ±1 stabilization, their congruence/direct-sum
formulas and the oriented boundary diffeomorphisms. Use §1.5 for the
boundary homology kernel/cokernel dictionary. Section 0.2 transports
these supplied results through its filling bridge; it does not rebuild
moves, boundary invariance or H₁.

### From KirbyCalculus

Use §1.2 for the generic elimination of O3 in S³ and §3.4 for the converse
Kirby theorem in S³ and Roberts' theorem for
compact connected oriented 3-manifolds with boundary, with isotopy and
O1, O2, O3 moves. Section 0.2 transports the S³ result through the actual
filling comparison; §2.1 reduces decorated pairs to surgery in the
exterior of a standard unlink and eliminates O3 using decorated slides.
KirbyCalculus owns the completeness proofs and their bordism/handle
constructions. This roadmap owns the geometric transport and the
decorated reduction, including its local framed move identities.

### From PivotalSpherical and BraidedFusionAndModularData

Use PivotalSpherical §2.1 for scalar traces, §6.9 for characteristic-zero
nonvanishing, and §10.1 for the spherical-to-ribbon comparison. Their
hypotheses are retained separately; Layer 10 alone is not a trace supplier.
Use BraidedFusionAndModularData §3.3 for finite simple classes,
nonzero simple dimensions, categorical S, twist and Gauss identities. In
particular §3.3 supplies the general-field Δ+Δ− identity; positive or unitary
specializations are not substituted. Section 1.1 proves the link-level
sliding identity from these categorical inputs.

### From the native algebra and topology libraries

Reuse finite sums, scalar endomorphisms, integer matrices, real quadratic
forms and first homology. In Mathlib.LinearAlgebra.QuadraticForm.Signature,
use sigPos and sigNeg,
QuadraticMap.Equivalent.sigPos_eq and sigNeg_eq,
QuadraticForm.sigPos_weightedSumSquares and sigNeg_weightedSumSquares,
and QuadraticForm.sigPos_add_sigNeg_add_radical. The latter states
sigPos Q+sigNeg Q+finrank Q.radical=finrank V for finite-dimensional V
over a linearly ordered field. Section 0.2 applies these APIs to the real
quadratic form of the supplied symmetric B_L. It owns the comparison with
the actual filling, and no second inertia or homology library.

## References

- Sözer and Virelizier, [3d TQFTs and 3-manifold invariants](https://arxiv.org/abs/2401.10587v1),
  §§2.5, 2.8, 4.1–4.3 and Theorem 4.1, pp. 4, 6–9; §6, p. 13.
- Reshetikhin and Turaev, *Invariants of 3-manifolds via link polynomials
  and quantum groups*, Inventiones Mathematicae 103 (1991), 547–597.
- Kirby, *A calculus for framed links in S³*, Inventiones Mathematicae 45
  (1978), Theorem 1, p. 36; §5, Remark 4, p. 53.
- Roberts, [Kirby calculus in manifolds with boundary](https://arxiv.org/abs/math/9812086v1),
  Turkish Journal of Mathematics 21 (1997), 111–117, arXiv:math/9812086v1,
  Introduction, Theorem 1 and proof, Stage 1.
- Turaev and Virelizier, [On two approaches to 3-dimensional TQFTs](https://arxiv.org/abs/1006.3501v4),
  arXiv:1006.3501v4, §11.1, p. 34, and §13.2, Lemma 13.1, p. 55.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS, 2015,
  §8.27.9 (survey).
