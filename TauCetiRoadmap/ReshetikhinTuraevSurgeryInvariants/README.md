# Roadmap: Reshetikhin–Turaev surgery invariants

**Summary.** Construct the Witten–Reshetikhin–Turaev invariant of closed
connected oriented 3-manifolds from an actual modular category. Reuse
framed ribbon-link evaluation, construct Kirby-color sliding and the
surgery normalization, and prove independence of surgery presentation.
Extend the invariant to embedded colored framed links and compare the
two normalizations below. DiagrammaticCoherence supplies framed ribbon-link
evaluation, GeometricTopology supplies Dehn filling and surgery presentations,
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
of components. Reuse §8.2’s closure/trace and orientation/dual comparisons.
Prove disjoint-union multiplicativity and the values of zero-, positive-
and negative-one-framed unknots colored by Ω: Dim(C), Δ+ and Δ−.

*Needs:* DiagrammaticCoherence §§7.1, 8.1–8.2; PivotalSpherical Layer 10;
BraidedFusionAndModularData §§1.1, 3.3; native simple objects, categorical
traces, finite sums and scalar endomorphisms.

**Checks.** In Vec, the Ω-colored zero-framed unknot evaluates to 1.
For a semion category with d=(1,1), θ=(1,i), its n-framed unknot evaluates
to 1+i^n. Formal coefficients d_i need not be nonnegative integers.

### 0.2 Integral framed surgery and Kirby moves

Use GeometricTopology §5.2's link, solid-torus-neighborhood and filling
carriers to associate an actual oriented smooth manifold M_L to an
integer-framed link L in S³. Give the bridge from the framed ribbon model
of §0.1 to those surgery data, including meridian/longitude and orientation
conventions. Prove independence of collars and chosen tubular neighborhoods.

Construct the two Kirby moves on these presentations: adding/removing a
disjoint ±1-framed unknot, and an oriented framed handle slide with its
specified band. Prove that they preserve the oriented surgery manifold.
Prove the converse Kirby theorem for this model, and combine it with
GeometricTopology's Lickorish–Wallace theorem to represent every closed
connected oriented smooth 3-manifold. The converse is proved for
the actual geometric surgery model.

For the integer symmetric linking matrix B_L, define e± as its real
positive/negative inertia counts, excluding zero eigenvalues. Prove
invariance under the integral congruence of a handle slide, the changes
under ±1 stabilization, and b₁(M_L)=m−e+−e−. The homology comparison uses
the actual filling presentation, not just a matrix assigned to a manifold.

*Needs:* GeometricTopology §5.2, its smooth link/filling and neighborhood
comparisons; DiagrammaticCoherence §7.1; native finite integer matrices,
real symmetric matrices and first homology.

Source: Kirby, *A calculus for framed links in S³*, Inventiones
Mathematicae 45 (1978), 35–56; Sözer–Virelizier §4.1 uses this surgery
calculus.

## Layer 1: Kirby colors and the invariant

### 1.1 Sliding and the modular encircling identity

For simple X_j, construct the endomorphism obtained by an Ω-colored
zero-framed loop encircling its strand. Prove its scalar is
Σ_i d_i S_ij/d_j, hence Dim(C) for j=𝟙 and zero otherwise. Use the
actual categorical Hopf-link S-matrix, simple-dimension nonvanishing and
the native modular identities; no arbitrary numerical S/T datum suffices.

Use this and the ribbon/fusion decomposition to prove invariance of the
Ω-colored surgery-link evaluation under framed handle slides. Include
the band orientation and framing correction, and the version with a
fixed disjoint colored link carried through the slide. Give the finite
sum/reindexing and morphism-level ribbon identities underlying sliding,
not only an equation postulated for every pair of links.

*Needs:* §0.1; BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.3;
DiagrammaticCoherence §7.1; native finite simple decompositions and
categorical traces.

Source: Sözer–Virelizier §2.8 and Theorem 4.1.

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
order; do not assert complex conjugation without an additional compatible
unitary structure.

*Needs:* §§0.1–0.2, 1.1; scalar inverses and native modular Gauss identities.

Source: Sözer–Virelizier Theorem 4.1 and §4.2; the original construction is
Reshetikhin–Turaev (1991).

**Checks.** Both ±1 surgeries on the unknot give 1. Zero surgery gives
Dim(C), since the zero eigenvalue contributes to neither e+ nor e−.
For the semion category, 2-surgery on the unknot gives 0. A 3-manifold
invariant is not required to be nonzero.

## Layer 2: normalization and colored-link extension

### 2.1 Weight-zero normalization and links inside manifolds

Choose D with D²=Dim(C) and set κ=Δ+/D, so κ⁻¹=Δ−/D. Define the
weight-zero normalization

    τ_C(M)=D^(−b₁(M)−1) WRT_C(M).

Prove that its surgery formula is
D^(−m−1)κ^(−(e+−e−))F_C(L(Ω)). Prove τ_C(S³)=D⁻¹,
τ_C(S¹×S²)=1 and τ_C(M#N)=D τ_C(M)τ_C(N). Retain the choice of D.
The two normalizations do not coincide even on S³.

For a fixed framed oriented C-colored link K in M, construct its surgery
presentation in the complement of L and set
WRT_C(M_L,K)=Δ+^(−e+)Δ−^(−e−)F_C(L(Ω)∪K).
Prove independence using the relative presentation and sliding theorem,
and compatibility with empty K, isotopy, disjoint union and ribbon
equivalences. The relative surgery theorem for a decorated pair is part
of this target, not inferred from the undecorated Kirby theorem alone.

*Needs:* §§0.1–0.2, 1.1–1.2; the first-Betti/inertia comparison and relative
surgery bridge of §0.2, extended here to the fixed decorated pair.

Source: Sözer–Virelizier §§4.2–4.3; Turaev–Virelizier §13.2 for the
anomaly-free categorical-center specialization.

## Scope and ownership

This roadmap owns the finite formal-color construction, modular sliding,
Kirby/surgery bridge, closed 3-manifold invariant, normalization and the
embedded colored-link extension. DiagrammaticCoherence owns framed ribbon
isotopy/evaluation, GeometricTopology owns generic Dehn filling and
Lickorish–Wallace, and BraidedFusionAndModularData owns the categorical
S/Gauss identities. Their implementations and specified constructions
are reused at their existing generality.

General surface state spaces, mapping-class actions, gluing, Maslov/weight
anomaly corrections and a full modular functor/TQFT are outside this scope.
No genuine TQFT is
asserted for an arbitrary anomalous modular category. Turaev–Viro state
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

Use §5.2 for smooth links, solid-torus neighborhoods, Dehn filling and
Lickorish–Wallace surgery presentations. Section 0.2 constructs Kirby moves,
their converse, the linking-matrix homology comparison and the cross-model
bridge. Section 2.1 proves the relative decorated-pair version.

### From PivotalSpherical and BraidedFusionAndModularData

Use PivotalSpherical Layer 10 for ribbon/pivotal dimensions and traces.
Use BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.3 for finite simple classes,
nonzero simple dimensions, categorical S, twist and Gauss identities. In
particular §3.3 supplies the general-field Δ+Δ− identity; positive or unitary
specializations are not substituted. Section 1.1 proves the link-level
sliding identity from these categorical inputs.

### From the native algebra and topology libraries

Reuse finite sums, scalar endomorphisms, integer matrices, real symmetric
matrices and first homology. Section 0.2 constructs inertia counts and their
congruence/stabilization properties together with the filling homology
comparison; an abstract assigned matrix is not a surgery presentation.

## References

- Sözer and Virelizier, [3d TQFTs and 3-manifold invariants](https://arxiv.org/html/2401.10587v1),
  §§2.8, 4.1–4.3 and Theorem 4.1. These HTML passages supply the displayed
  WRT normalization and the separate weight-zero τ normalization.
- Reshetikhin and Turaev, *Invariants of 3-manifolds via link polynomials
  and quantum groups*, Inventiones Mathematicae 103 (1991), 547–597.
- Kirby, *A calculus for framed links in S³*, Inventiones Mathematicae 45
  (1978), 35–56.
- Turaev and Virelizier, [On two approaches to 3-dimensional TQFTs](https://arxiv.org/html/1006.3501v5),
  §§10–11 and 13.2–13.3. Its anomaly-free center construction is a
  specialization, not the definition of a general modular category.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS, 2015,
  §8.27.9 motivates this contribution. It is a survey locator, not a
  numbered-theorem completeness claim or a new transcription of the book.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
