# Roadmap: Deligne interpolation categories

**Summary.** This roadmap constructs symmetric rigid categories interpolating symmetric, general linear, orthogonal and symplectic group representations. Their morphisms are partition diagrams, oriented pairings or Brauer diagrams. The scalar parameter is the categorical dimension of a specified generator. Finite direct sums and splitting idempotents produce the completed categories. The development includes diagram presentations, traces, universal properties, generic simple objects, integer and super specializations, and restriction functors.

TemperleyLieb supplies cellular theory and additive/Karoubi envelope recognition and extension. SchurWeyl supplies native fixed-size Brauer diagrams/algebras, Specht modules and invariant theory; ClassicalGroups supplies classical dimension and branching formulas. The new constructions here are partition diagrams, varying-size and oriented Brauer categories, their symmetric extensions and interpolation comparisons. PivotalSpherical supplies scalar trace comparisons, and TannakianCategories supplies ordinary/super representation conventions. Layers 0–1 construct diagrams and completions, Layer 2 their universal properties, Layer 3 generic representation theory and Layer 4 comparison functors.

## Conventions

- Diagram constructions work over a commutative ring R with a scalar t. Generic classification uses an algebraically closed field k of characteristic zero.
- Specialization functors are additive, linear and strong symmetric monoidal. They are allowed to kill nonzero morphisms; faithfulness is asserted only when proved.
- Universal-property targets are additive, idempotent-complete R-linear symmetric monoidal categories with R-bilinear tensor product. Functors are R-linear and strong symmetric monoidal; the parameter condition is equality with t·id_𝟙, without assuming End(𝟙)=R. Morphisms in the universal-property groupoids are monoidal natural isomorphisms.
- Composition stacks diagrams and multiplies by t for each connected middle component erased. Tensor product is juxtaposition.
- Rep(Sp_t) has generator dimension t; its classical specialization is t=2n. Construct it from the Brauer category at parameter −t with symmetry on degrees m,n multiplied by (−1)^(mn). Prove the skew-pairing and dimension comparison. Ordinary symmetry at parameter −t gives a different specification.
- The completed categories are additive and idempotent-complete. Generic abelianness uses TemperleyLieb §7.3: every object is a finite biproduct of pairwise orthogonal objects whose endomorphism rings are k. The simple family may be infinite; the finite-semisimple predicate is not used.
- The diagram, base-change and API comparisons beyond the cited statements are construction targets in the specified sections.

## Layer 0: diagrams and presentations

### 0.1 Partition category

Objects are natural numbers; the basis of Hom(m,n) is the set of partitions of m lower and n upper vertices. Define outside composition Q⋆P and the number c(Q,P) of erased middle components, and set Q∘P=t^c(Q,P)(Q⋆P). Prove associativity by a three-level component comparison, identities, tensor interchange and permutation symmetry. Identify End(m) with the partition algebra. Construct basis-preserving base change.

The one-block partition from 2 to 1 is multiplication. Each block acts by iterated multiplication followed by transposed iterated multiplication. Identify the resulting partition basis of Hom(𝟙,X^n); its cardinality is the Bell number used in §4.2. Section 2.1 proves the compatibility of this action with composition.

Source: EGNO Lemma 9.12.1 and Remark 9.12.3; Comes–Ostrik §2 for the partition presentation; Deligne equations (8.3.1)–(8.3.3), Lemma 8.4 and §8.9 for the block action and composition, and the proof of Proposition 8.3, before (8.3.1), for the partition basis.

*Needs:* Mathlib `Setoid`, `Finsupp`, `Module.Basis`, `CategoryTheory.SymmetricCategory` and finite equivalence relations.

**Check.** An isolated closed component contributes t; two erased components contribute t² even when the surviving vertices form one block.

### 0.2 Oriented and self-dual pairings

Construct the free rigid symmetric category on a generator and its dual, with loop t. Use words in + and − and opposite-label pairings after turning the inputs over. Give cups, caps, crossings, their relations and triangle identities. Identify End(X^r⊗(X*)^s) with the walled Brauer algebra constructed here.

For self-dual pairings extend Tau Ceti's fixed-size Brauer diagrams to a category with varying source/target sizes. Compare each endomorphism algebra, basis, loop coefficient and base change with `TauCeti.BrauerAlgebra`. Reuse its fixed-size presentation and invariant-theory comparison. At parameter −t construct the symmetry on degrees m,n multiplied by (−1)^(mn); prove the skew evaluation/coevaluation and categorical dimension t.

Source: EGNO Remark 9.12.8 and the sign-change construction immediately before Theorem 9.12.13; Comes–Wilson §§3–4 for oriented diagrams.

*Needs:* §0.1 for component lemmas; Tau Ceti `BrauerDiagram`, `composeDiagram`, `middleLoopCount`, `permToBrauer` and `BrauerAlgebra`; SchurWeyl §§9.1–9.3 for fixed-size presentations and classical actions; Mathlib `CategoryTheory.RigidCategory`.

**Check.** A skew form on k^(2n) gives underlying Brauer loop −2n and categorical dimension 2n in the signed category.

## Layer 1: completions and traces

### 1.1 Native additive and Karoubi completions

Apply `CategoryTheory.Mat_` and `CategoryTheory.Idempotents.Karoubi` to each diagram category. Use their native linear, monoidal and rigid instances and the strong monoidal extension along each inclusion. Construct the additional symmetric instances, symmetric extensions and comparison on monoidal natural transformations. Define Rep(S_t), Rep(GL_t), Rep(O_t) and Rep(Sp_t) by these envelopes.

Source: EGNO Definitions 9.12.4, 9.12.9 and 9.12.12.

*Needs:* §§0.1–0.2; Mathlib `CategoryTheory.Mat_` and `CategoryTheory.Idempotents.Karoubi`; TemperleyLieb §§7.1, 8.1 for native structures and monoidal extensions.

### 1.2 Trace and dimension

Use the native pivotal trace of arbitrary endomorphisms and compute it by closing diagrams. Prove dim(X^m)=t^m, direct-sum additivity, cyclicity and base-change compatibility. For a retract (X,e), dim(X,e)=tr(e). Identify its endomorphism algebra with the idempotent corner and prove the criterion for two idempotent presentations to be isomorphic.

Source: EGNO p. 307 immediately after Definition 9.12.4, with its analogues after Definitions 9.12.9 and 9.12.12.

*Needs:* §1.1; Tau Ceti `leftTrace` and `trace`; PivotalSpherical §2.1 for scalar-endomorphism comparisons.

## Layer 2: universal properties

### 2.1 Symmetric-group interpolation

Prove the equivalence of groupoids between additive R-linear strong symmetric monoidal functors out of Rep(S_t), with monoidal natural isomorphisms, and commutative Frobenius algebra objects A with μ∘Δ=id_A and ε∘η=t·id_𝟙 in a target satisfying the conventions. Specify multiplication, unit, comultiplication and counit and every Frobenius and symmetry equation. Partition generators map to these maps. The target morphisms preserve multiplication, unit, comultiplication and counit. Prove that they are isomorphisms, as are monoidal natural transformations from this rigid source, and include the correspondence on transformations.

Use native `MonObj A`, `IsCommMonObj A` and `ComonObj A`. With Lean
composition order, impose Δ ≫ μ = 𝟙 A and both Frobenius equations:

`μ ≫ Δ = (Δ ▷ A) ≫ (α_ A A A).hom ≫ (A ◁ μ)`,

`μ ≫ Δ = (A ◁ Δ) ≫ (α_ A A A).inv ≫ (μ ▷ A)`.

Derive cocommutativity, and prove the two triangle equations for
b = μ ≫ ε and c = η ≫ Δ. The resulting self-duality gives
c ≫ β_(A,A).hom ≫ b = η ≫ ε, so the closed generating loop is
t·𝟙 without identifying End(𝟙) with R. For a morphism f preserving
the four structure maps, construct its inverse by the b/c adjoint
and prove both inverse identities; reuse `IsMonHom f` and
`IsComonHom f`. This supplies the actual target groupoid, not an
assumption that its arrows are isomorphisms.

The native target-side sanity checks in `Suggested.lean` are `SpecialFrobeniusObj`, `pairing`, `copairing`, `cocommutative`, `triangle_left`, `triangle_right`, `isIso_of_structure_maps` and `dimension_loop`. Cocommutativity uses the native predicate `CategoryTheory.IsCommComonObj`; these checks do not state the interpolation universal property.

Prove the comparison with Deligne's canonical algebra-trace formulation. For
a dualizable commutative algebra object A, define Tr_A(a) as the
symmetric-monoidal trace of left multiplication by a. Require
dim(A)=t·id_𝟙 in End(𝟙) and require the pairing (a,b)↦Tr_A(ab) to exhibit A
as its own dual. Deligne Proposition 8.3 identifies these objects, with
algebra isomorphisms, with the symmetric monoidal functors above.

Take ε=Tr_A and define Δ as the transpose of μ under this trace pairing.
Using Deligne §§8.6–8.9, especially Lemma 8.8, prove that μ∘c=η for the
coevaluation c=Δ∘η; the Frobenius identity then gives μ∘Δ=id_A. Conversely,
for the displayed special Frobenius data, use the same trace computation and
μ∘c=η to prove Tr_A=ε and recover the nondegenerate pairing. Thus an arbitrary
chosen Frobenius functional is not substituted for the canonical trace.

Give the partition-generator presentation proof in both directions. A block
acts by iterated multiplication followed by transposed iterated multiplication;
composition glues partitions and contributes t for every component contained
entirely in the middle row. Prove every partition is generated by these maps
and symmetry, check the relations and their correspondence on natural
transformations, then extend through the additive/Karoubi envelopes of §1.1.

Source: Deligne §§8.1–8.3, especially Proposition 8.3, for the canonical-trace
universal property; equations (8.3.1)–(8.3.3), Lemma 8.4 and §8.9 for the
partition presentation; and §§8.6–8.9, especially Lemma 8.8, for the
trace/special-Frobenius comparison. EGNO Theorem 9.12.5 supplies labels and
specialization, not this universal property.

*Needs:* §§0.1, 1.1–1.2; Mathlib `CategoryTheory.MonObj`, `CategoryTheory.ComonObj`, `CategoryTheory.IsCommMonObj`, `CategoryTheory.ExactPairing`, `CategoryTheory.IsMonHom` and `CategoryTheory.IsComonHom`; the special commutative Frobenius-object equations and presentation comparison constructed here.

**Check.** The Frobenius algebra k[x]/(x²), ε(1)=0 and ε(x)=1, has Δ(1)=1⊗x+x⊗1 and μΔ(1)=2x≠1. It therefore supplies no such functor, even though its Frobenius equations hold.

For k×k with primitive idempotents e₁,e₂, ε(eᵢ)=1 and
Δ(eᵢ)=eᵢ⊗eᵢ, verify specialness, the two triangles and loop 2.
For the dual numbers in characteristic zero, the canonical trace
has ε_can(1)=2, ε_can(x)=0 and degenerate trace pairing; distinguish
this from the chosen nondegenerate Frobenius functional above.

### 2.2 Linear and form interpolation

For targets satisfying the conventions prove the equivalence of groupoids between additive R-linear strong symmetric monoidal functors out of Rep(GL_t) and dimension-t dualizable objects. For Rep(O_t) retain a specified symmetric nondegenerate pairing; for Rep(Sp_t) retain a specified skew nondegenerate pairing. Specify the isomorphisms preserving the object, duality and pairing, and prove the correspondence on monoidal natural isomorphisms.

Source: EGNO Theorems 9.12.10(ii) and 9.12.13(ii); Comes–Wilson Proposition 3.5.1.

*Needs:* §§0.2, 1.1–1.2.

## Layer 3: generic labels and semisimplicity

### 3.1 Symmetric-group labels

Classify indecomposable objects of Rep(S_t) by partitions at every characteristic-zero parameter. For t not a nonnegative integer prove that the resulting objects have End=k, no morphisms between distinct labels, and that every object is their finite biproduct; deduce abelianness and simplicity by envelope recognition. Construct labels from primitive idempotents and partition-algebra blocks. Give their generic dimension polynomials and the finite exceptional specialization set for each label.

Reuse the general cellular module, Gram form, radical and semisimplicity API; construct the partition-algebra cell data. Use the existing Specht/Young-symmetrizer and hook-length theorems for the label and dimension comparison.

Source: EGNO Theorem 9.12.5(i)–(ii); Comes–Ostrik §§3–5, especially Corollary 5.23.

*Needs:* §§0.1, 1.1–1.2; TemperleyLieb §§5.1, 7.3 for cellular theory and infinite-simple-family recognition; SchurWeyl Layers 2–3 and §§4.1–4.3, 5.1 for symmetric-group modules and hooks; Tau Ceti `youngSymmetrizer` and `spechtModule`.

### 3.2 General linear and form labels

Construct bipartition labels for generic Rep(GL_t) and partition labels for generic Rep(O_t) and Rep(Sp_t). For t not an integer prove finite biproduct decomposition, End=k and orthogonality; deduce abelianness by envelope recognition. Construct walled-Brauer and interpolation cell data using the existing cellular API. Use SchurWeyl's fixed-size Brauer semisimplicity and orthogonal/symplectic invariant theory. Compute dimensions as primitive-idempotent traces. At sufficiently large valid integer parameters compare the general linear dimensions with ClassicalGroups §5.1, and the orthogonal and symplectic dimensions with `TauCeti.finrank_eq_prod_coweightPairing_div` on the highest-weight carriers of ClassicalGroups Layer 3A. Remove apparent poles before concluding polynomiality and integer-valuedness.

Source: EGNO Theorems 9.12.10(i),(iii) and 9.12.13(i),(iii), Exercises 9.12.11 and 9.12.14; Comes–Wilson Theorem 4.6.2 and §§5–8.

*Needs:* §§0.2, 1.1–1.2; TemperleyLieb §§5.1, 7.3; SchurWeyl §§9.1–9.3, 9.8; ClassicalGroups §5.1 for general linear Weyl dimensions and Layer 3A for the orthogonal/symplectic highest-weight carriers; `TauCeti.finrank_eq_prod_coweightPairing_div` (`TauCeti/Algebra/Lie/HighestWeight/Weyl/Dimension.lean`) for the form-family dimension comparison.

## Layer 4: specialization and restriction

### 4.1 Integer and super specializations

Over a field k of characteristic zero, construct Rep(S_n)→Rep_k(S_n) using the permutation algebra, with the diagram invariant-theory comparison, stable label map and vanishing range. For f:A→B define negligibility by tr(f ≫ u)=0 for every u:B→A, using the trace of §1.2. Prove that these morphisms form a `TauCeti.MonoidalIdeal` N: give its linear closure, closure under composition on both sides and under tensoring on both sides. Form `TauCeti.MonoidalQuotient N` with the quotient functor of TemperleyLieb §7.2. Prove that the quotient is idempotent-complete using finite-dimensional Hom spaces and Deligne §6.1; idempotent completeness is not assumed for an arbitrary monoidal quotient. Identify the specialization kernel with N, descend the specialization and prove that it is an equivalence with Rep_k(S_n). Construct Rep(GL_(p−q))→Rep(GL_(p|q)) and Rep(O_(p−2q))→Rep(OSp_(p|2q)) from defining super representations and forms. Construct Rep(Sp_(2n))→Rep_k(Sp_(2n)) sending the generator to k^(2n) with its skew form.

Use the existing bicharacter/Koszul graded category and super-representation conventions. Construct the supergroup carriers GL(p|q), OSp(p|2q), their defining representations and invariant-theory comparisons here. Specify each image and kernel tensor ideal; do not infer abelianness of the source from the target.

Source: Deligne §6.1 for negligible morphisms and idempotent completeness of the finite-Hom quotient, and Theorem 6.2 for the symmetric-group kernel and quotient; EGNO Theorems 9.12.5(iii), 9.12.10(iii) and 9.12.13(iii); Comes–Wilson §§5–8.

*Needs:* §§1.2, 2.1–2.2, 3.1–3.2; Tau Ceti `TauCeti.MonoidalIdeal` and `TauCeti.MonoidalQuotient`; TemperleyLieb §7.2 for the monoidal quotient and factorization functor; HopfologicalAlgebra §7.3 for the bicharacter/Koszul ambient; TannakianCategories §4.4 for super modules; SchurWeyl §§9.2–9.3 for classical invariant theory; the supergroup interfaces constructed here.

### 4.2 Restriction and growth

Construct Rep(GL_t)→Rep(GL_(t−1)) and Rep(O_t)→Rep(O_(t−1)) by adjoining a trivial line to the target generator, and Rep(Sp_(2t))→Rep(Sp_(2t−2)) by adjoining a skew plane. Give their diagram actions and generic branching rules using the classical branching comparison. Construct symmetric-group restriction by adjoining a one-dimensional special Frobenius summand.

For t not a nonnegative integer, use the partition basis of Hom(𝟙,X^n) from §0.1 and the proof of Deligne Proposition 8.3, before (8.3.1) to prove length(X^n)≥B_n because the unit multiplicity equals the number B_n of partitions of n points. Prove that B_n admits no exponential bound N^n. Consequently X has no moderate growth.

As a target here, prove that every object of a super-Tannakian category in characteristic zero has moderate growth. For an exact strong symmetric monoidal super fiber functor ω over a nonzero commutative super k-algebra R, reduce modulo the ideal generated by the odd part and then pass to a residue field K. The odd ideal is proper because its elements are nilpotent. Images of short exact sequences are sequences of finite projective super R-modules and split, so the residue-field functor remains exact. For every nonzero object Y, the evaluation Y^∨⊗Y→𝟙 is nonzero by the triangle identities and is an epimorphism because the unit is simple. Its image after base change is still an epimorphism onto K; hence ω(Y)⊗K≠0. Set N=dim_K(ω(X)⊗K), the total even-plus-odd dimension. For any strictly increasing chain of subobjects of X^n, each successive nonzero subquotient has nonzero residue-field image and uses at least one of the N^n dimensions. Every such chain therefore has at most N^n strict steps. Deduce that X^n has finite length, then that every simple constituent contributes at least one dimension and length(X^n)≤N^n. Apply this bound to exclude a super fiber functor for Rep(S_t). TannakianCategories §4.4 supplies the definitions, not this converse implication.

Source: EGNO Theorems 9.12.10(iv), 9.12.13(iv) and Remark 9.12.6; Comes–Ostrik Definition 6.7 for symmetric-group restriction.

*Needs:* §§2.1–2.2, 3.1–3.2; ClassicalGroups §§6.1–6.2 for classical branching; TannakianCategories §4.4 for the definitions of super fiber functor, super-Tannakian category and moderate growth. The residue-field bound is proved here; Deligne (2002) Proposition 0.5 gives the Schur-functor/growth comparison and the proof of §4.5 gives the odd-ideal reduction.

## Scope and ownership

This roadmap owns the four interpolation categories, their diagram algebras, universal properties, generic labels and specialization/restriction comparisons. TemperleyLieb owns planar diagrams and Jones–Wenzl theory. TannakianCategories owns reconstruction. Section 4.1 owns the negligible ideal of Rep(S_n) and the quotient equivalence with Rep_k(S_n). DeligneAbelianEnvelopesAndTensorIdeals consumes this equivalence for its surviving-label and idempotent-splitting descent comparisons. No identification of a generic interpolation category with representations of a group is asserted.


## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`, `RigidCategory`, `SymmetricCategory`, `MonObj`, `ComonObj`, `IsCommMonObj`, `ExactPairing`, `IsMonHom`, `IsComonHom`, finite free modules and native matrix/idempotent corners. Tau Ceti's `BrauerDiagram`, `composeDiagram`, `middleLoopCount`, `permToBrauer` and `BrauerAlgebra` supply only fixed-size diagrams/algebras. Use `leftTrace` and `trace` for arbitrary endomorphisms; no scalar-endomorphism hypothesis is inserted there.

### From TemperleyLieb

§5.1 supplies `TauCeti.CellularBasis`, cell modules, Gram forms, radicals and semisimplicity criteria. §§7.1 and 8.1 supply native linear/rigid envelopes and monoidal extension; §7.2 supplies `TauCeti.MonoidalQuotient`, its monoidal quotient functor and factorization through a `TauCeti.MonoidalIdeal`; §7.3 supplies abelian recognition for an arbitrary simple family. Partition/walled cell data and symmetric extensions are the new targets here.

### From SchurWeyl and ClassicalGroups

SchurWeyl Layers 2–5 supply Specht modules, Young symmetrizers and hook formulas; §§9.1–9.3 and 9.8 supply fixed-size Brauer presentations/base change, classical actions/invariants and generic semisimplicity. ClassicalGroups §5.1 supplies general linear Weyl dimensions, Layer 3A supplies the orthogonal/symplectic highest-weight carriers for `TauCeti.finrank_eq_prod_coweightPairing_div`, and §§6.1–6.2 supply classical branching. The varying-size/oriented categories and interpolation comparisons remain here.

### From PivotalSpherical, HopfologicalAlgebra and TannakianCategories

The native Tau Ceti traces supply the general trace identities used in §1.2. PivotalSpherical §2.1 supplies scalar trace comparisons. HopfologicalAlgebra §7.3 supplies graded vector spaces with bicharacter symmetry, including Koszul signs. TannakianCategories §4.4 supplies super-representation and moderate-growth conventions. Supergroup carriers and their diagram comparisons remain in §4.1; the super-fiber-functor exponential growth bound is a target of §4.2 here.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §9.12, especially Definitions 9.12.4, 9.12.9 and 9.12.12 and Theorems 9.12.5, 9.12.10 and 9.12.13.
- Deligne, [La catégorie des représentations du groupe symétrique S_t, lorsque t n'est pas un entier naturel](https://www.math.ias.edu/files/deligne/Symetrique.pdf), 2007, Proceedings of the International Colloquium on Algebraic Groups and Homogeneous Spaces (TIFR, Mumbai, January 2004), §6.1, Theorem 6.2 and §§8.1–8.9, especially Proposition 8.3 and Lemmas 8.4 and 8.8.
- Comes and Ostrik, [On blocks of Deligne's category Rep(S_t)](https://arxiv.org/html/0910.5695), Advances in Mathematics 226 (2011), §§2–3 and Corollary 5.23.
- Comes and Wilson, [Deligne's category Rep(GL_δ) and representations of general linear supergroups](https://arxiv.org/html/1108.0652), Representation Theory 16 (2012), Proposition 3.5.1 and Theorem 4.6.2, with §§5–8 for specializations.
- Deligne, Catégories tensorielles, Moscow Math. J. 2 (2002), 227–248, Proposition 0.5 for the Schur-functor/moderate-growth comparison and the proof of §4.5 for reduction modulo the odd ideal.
