# Roadmap: Deligne interpolation categories

**Summary.** This roadmap constructs symmetric rigid categories interpolating symmetric, general linear, orthogonal and symplectic group representations. Their morphisms are partition diagrams, oriented pairings or Brauer diagrams. The scalar parameter is the categorical dimension of a specified generator. Finite direct sums and splitting idempotents produce the completed categories. The development includes diagram presentations, traces, universal properties, generic simple objects, integer and super specializations, and restriction functors.

TemperleyLieb supplies the diagrammatic and envelope vocabulary; its planar diagrams are distinct from the partitions and crossings here. PivotalSpherical supplies trace comparisons. TannakianCategories and RepresentationTheory supply the ordinary representation categories used for specialization, not an identification of generic interpolation categories with group representations. Layers 0–1 construct diagrams and completions, Layer 2 their universal properties, Layer 3 generic representation theory and Layer 4 comparison functors.

## Conventions

- Diagram constructions work over a commutative ring R with a scalar t. Generic classification uses an algebraically closed field k of characteristic zero.
- Specialization functors are additive, linear and strong symmetric monoidal. They are allowed to kill nonzero morphisms; faithfulness is asserted only when proved.
- Universal-property targets are additive, idempotent-complete R-linear symmetric monoidal categories with R-bilinear tensor product. Functors are R-linear and strong symmetric monoidal; the parameter condition is equality with t·id_𝟙, without assuming End(𝟙)=R. Morphisms in the universal-property groupoids are monoidal natural isomorphisms.
- Composition stacks diagrams and multiplies by t for each connected middle component erased. Tensor product is juxtaposition.
- Rep(Sp_t) has generator dimension t; its classical specialization is t=2n. Construct it from the Brauer category at parameter −t with symmetry on degrees m,n multiplied by (−1)^(mn). Prove the skew-pairing and dimension comparison. Ordinary symmetry at parameter −t gives a different specification.
- The completed categories are additive and idempotent-complete. Abelianness is a theorem in the stated generic ranges, not part of their initial definition.

## Layer 0: diagrams and presentations

### 0.1 Partition category

Objects are natural numbers; the basis of Hom(m,n) is the set of partitions of m lower and n upper vertices. Define outside composition Q⋆P and the number c(Q,P) of erased middle components, and set Q∘P=t^c(Q,P)(Q⋆P). Prove associativity by a three-level component comparison, identities, tensor interchange and permutation symmetry. Identify End(m) with the partition algebra. Construct basis-preserving base change.

Source: EGNO §9.12, symmetric-group interpolation. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* Mathlib finite sets, equivalence relations, free modules, matrices and symmetric monoidal categories.

**Check.** An isolated closed component contributes t; two erased components contribute t² even when the surviving vertices form one block.

### 0.2 Oriented and self-dual pairings

Construct the free rigid symmetric category on a generator and its dual, with loop t. Use words in + and − and opposite-label pairings after turning the inputs over. Give cups, caps, crossings, their relations and the triangle identities. Identify the endomorphism algebra of X^r⊗(X*)^s with the walled Brauer algebra. Word reordering has specified coherent isomorphisms.

Construct the self-dual Brauer category, its presentation and its symmetric pairing. At parameter −t construct the signed symmetry and prove the symplectic comparison. This includes the actual evaluation and coevaluation maps.

Source: EGNO §9.12, linear, orthogonal and symplectic interpolation. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1 for stacking and component lemmas; Mathlib rigid categories and free modules.

**Check.** A skew form on k^(2n) gives underlying Brauer loop −2n and categorical dimension 2n in the signed category.

## Layer 1: completions and traces

### 1.1 Native additive and Karoubi completions

Apply finite additive completion and then the Karoubi envelope to each diagram category. Build linear, rigid and symmetric monoidal structures on the actual matrices and idempotents. Give inclusions, extension functors, natural transformations and equivalences of the relevant functor categories, including monoidal coherence. Define Rep(S_t), Rep(GL_t), Rep(O_t) and Rep(Sp_t) through these constructions.

Source: EGNO Definitions 9.12.4, 9.12.9 and 9.12.12. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1–0.2; Mathlib Mat_ and Karoubi; TemperleyLieb §7.1.



### 1.2 Trace and dimension

Compute categorical traces by closing diagrams. Prove dim(X^m)=t^m, direct-sum additivity, cyclicity and base-change compatibility. For a retract (X,e), its dimension is the trace of e. Identify its endomorphism algebra with the corresponding idempotent corner and prove the criterion for two idempotent presentations to be isomorphic.

Source: EGNO §9.12. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §1.1; PivotalSpherical §2.1 for scalar trace comparisons.

## Layer 2: universal properties

### 2.1 Symmetric-group interpolation

Prove the equivalence of groupoids between additive R-linear strong symmetric monoidal functors out of Rep(S_t), with monoidal natural isomorphisms, and commutative Frobenius algebra objects A with μ∘Δ=id_A and ε∘η=t·id_𝟙 in a target satisfying the conventions. Specify multiplication, unit, comultiplication and counit and every Frobenius and symmetry equation. Partition generators map to these maps. The target morphisms preserve multiplication, unit, comultiplication and counit. Prove that they are isomorphisms, as are monoidal natural transformations from this rigid source, and include the correspondence on transformations.

Source: EGNO Theorem 9.12.5. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1; Mathlib algebra and coalgebra objects; the Frobenius-object interface and presentation comparison constructed here.

### 2.2 Linear and form interpolation

For targets satisfying the conventions prove the equivalence of groupoids between additive R-linear strong symmetric monoidal functors out of Rep(GL_t) and dimension-t dualizable objects. For Rep(O_t) retain a specified symmetric nondegenerate pairing; for Rep(Sp_t) retain a specified skew nondegenerate pairing. Specify the isomorphisms preserving the object, duality and pairing, and prove the correspondence on monoidal natural isomorphisms.

Source: EGNO Theorems 9.12.10 and 9.12.13. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.2, 1.1–1.2.

## Layer 3: generic labels and semisimplicity

### 3.1 Symmetric-group labels

Classify indecomposable objects of Rep(S_t) by partitions at every characteristic-zero parameter. Prove that Rep(S_t) is semisimple abelian when t is not a nonnegative integer. Construct the labels from primitive idempotents and partition-algebra blocks. For each label prove its generic dimension polynomial, with the finite exceptional set where specialization of that label changes explicitly retained.

Source: EGNO Theorem 9.12.5. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1–1.2; the partition-algebra cell modules, Gram forms, radical and block theory constructed in this subsection; and the Specht modules, Young symmetrizers, hook-length and branching comparisons constructed in this subsection.

### 3.2 General linear and form labels

Construct bipartition labels for generic Rep(GL_t) and partition labels for generic Rep(O_t) and Rep(Sp_t). Prove semisimplicity and abelianness when t is not an integer. Construct the necessary walled Brauer and Brauer cell modules and Gram forms and prove the relevant semisimplicity criteria. Compute dimensions as traces of primitive idempotents and compare with the classical Weyl polynomials at sufficiently large valid integer parameters. Remove apparent poles before concluding polynomiality and integer-valuedness.

Source: EGNO Theorems 9.12.10 and 9.12.13. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.2, 1.1–1.2; the diagram-algebra theory and classical invariant-theory/Weyl comparisons constructed in this subsection.

## Layer 4: specialization and restriction

### 4.1 Integer and super specializations

Construct Rep(S_n)→Rep_k(S_n) using the permutation algebra, with the diagram invariant-theory comparison, the stable label map and its vanishing range. Construct Rep(GL_{p−q})→Rep(GL_{p|q}) and Rep(O_{p−2q})→Rep(OSp_{p|2q}) from the defining super representations and forms. Construct the needed super representation categories and their parity symmetry here, starting from graded vector spaces and group-scheme representations. Specify and prove each image and kernel-ideal comparison; do not infer abelianness of the source from abelianness of the target.

Source: EGNO Theorems 9.12.5, 9.12.10 and 9.12.13. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§2.1–2.2, 3.1–3.2; TannakianCategories §4.4 for its super conventions; the supergroup and invariant-theory interfaces explicitly constructed here.

### 4.2 Restriction and growth

Construct Rep(GL_t)→Rep(GL_{t−1}) and Rep(O_t)→Rep(O_{t−1}) by adjoining a trivial line to the target generator, and Rep(Sp_{2t})→Rep(Sp_{2t−2}) by adjoining a skew plane. Give their diagram actions and generic branching rules. Construct the analogous symmetric-group restriction by adjoining a one-dimensional Frobenius-algebra summand. Prove the Bell-number lower bound for lengths of tensor powers of the generic symmetric-group generator and its incompatibility with exponential growth.

Source: EGNO §9.12. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§2.1–2.2, 3.1–3.2; the direct-sum, form and branching calculations specified here.

## Scope and ownership

This roadmap owns the four interpolation categories, their diagram algebras, universal properties, generic labels and specialization/restriction comparisons. TemperleyLieb owns planar diagrams and Jones–Wenzl theory. TannakianCategories owns reconstruction. No identification of a generic interpolation category with representations of a group is asserted.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.

## Exact supplier contracts

### From Mathlib and TemperleyLieb

Use finite free modules, native matrices, additive and Karoubi completions and structure transport. TemperleyLieb §7.1 fixes envelope conventions. All partition/crossing presentations and missing extension comparisons are targets here.

### From PivotalSpherical

Use scalar trace definitions, cyclicity and additive/tensor compatibility. Diagram closing and signed symplectic traces are proved here.

### From TannakianCategories and RepresentationTheory

Use ordinary/parity symmetric representations. Construct the Specht modules and the classical highest-weight/invariant-theory comparisons required by the diagram algebras in the stated sections. Supergroup carriers and invariant-theory comparisons are targets in §§3.1–3.2 and 4.1.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §9.12, especially Definitions 9.12.4, 9.12.9 and 9.12.12 and Theorems 9.12.5, 9.12.10 and 9.12.13.
- Deligne, La catégorie des représentations du groupe symétrique S_t, lorsque t n'est pas un entier naturel, 2007.
- Comes and Ostrik, [On blocks of Deligne's category Rep(S_t)](https://arxiv.org/html/0910.5695), Advances in Mathematics 226 (2011), §§2–3 and Corollary 5.23.
- Comes and Wilson, [Deligne's category Rep(GL_δ) and representations of general linear supergroups](https://arxiv.org/html/1108.0652), Representation Theory 16 (2012), Proposition 3.5.1 and Theorem 4.6.2, with §§5–8 for specializations.
- Deligne, Catégories tensorielles, 2002, for the growth comparison.
