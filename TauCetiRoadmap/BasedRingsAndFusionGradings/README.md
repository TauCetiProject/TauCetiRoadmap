# Roadmap: based rings, positive modules and fusion gradings

**Summary.** This roadmap develops finite based rings and their positive modules before assuming a categorification. It constructs the Frobenius–Perron character, regular eigenvectors, positive-module dimensions, faithful gradings, the adjoint subring and universal grading group. It proves the square-class grading of weakly integral fusion rings and the character theory of complexified based rings.

PivotalSpherical supplies semisimple Grothendieck and dimension comparisons. FiniteTensorAndExactModuleCategories supplies nonsemisimple Grothendieck rings and module actions; its projective regular element differs from a fusion ring's sum of squared dimensions. PresentationsOfMonoidalCategories consumes fusion rules. FusionArithmeticAndLifting consumes grading and arithmetic. Layers 0–2 establish rings, Perron theory and positive modules; Layers 3–4 establish gradings and character theory.

## Conventions

- A nonnegative ring is a free abelian ring with a specified finite basis b_i and nonnegative integer constants N_ij^k and unit coefficients. A based ring has a basis-permuting anti-involution i↦i* and unit coefficient τ with τ(b_i b_j)=δ_(j,i*). A fusion ring has one unit basis element; a multifusion ring has unit a sum of distinct basis elements.
- Left multiplication uses column vectors: (L_i)_kj=N_ij^k. Compare with row-vector fusion matrices by transpose; specify right multiplication independently.
- A positive module has an actual action and a specified basis with nonnegative matrices and M_(i*)=(M_i)ᵗ. Indecomposability forbids a nontrivial partition into invariant coordinate subsets.
- Right transitivity means ∀j,l, Σ_i N_ji^l>0; left transitivity is its opposite-ring analogue. State which is used, following the native Module.Basis interface. Retain finite-rank and nonzero-unit hypotheses. Reducible matrices do not acquire a canonical strictly positive eigenvector by choice.
- Common scalar dimensions and the grading group in Layers 1–3 concern fusion rings or the explicitly stated transitive nonnegative rings. A multifusion matrix-unit ring need not have a character to ℝ. Layer 4 treats general finite based rings.
- Categorification-dependent arithmetic retains an actual tensor-category realization over an algebraically closed characteristic-zero field. Interpret ℤ[ξ] in that field; construct the finite-field-of-definition and complex-embedding comparison used in the character proof.

## Layer 0: ring data and Grothendieck comparisons

### 0.1 Data, morphisms and components

Use an ordinary Ring with a ℤ-basis and explicit positivity, unit and involution equations. Prove equivalence with the structure-constant presentation, coefficient identities, cyclicity, basis-preserving morphisms, based subrings and multifusion-unit blocks. Define positive modules, based-module morphisms, restriction, direct sums and component decomposition.

Source: EGNO §3.1. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* Mathlib Ring, Module, Basis, finite free abelian groups and matrices; Tau Ceti SplitK0, AbelianK0 and LinearAlgebra.Matrix.PerronFrobenius.Character.

**Check.** ℤ[G] has g*=g⁻¹. A groupoid matrix-unit ring has unit Σ_i E_ii, not a selected E_ii.

### 0.2 Categorical comparisons

For split semisimple rigid categories identify the simple basis, product and duality with §0.1. For finite nonsemisimple tensor categories expose the weaker unit-coefficient properties of their ordinary Grothendieck rings without imposing a fusion-ring axiom on composition multiplicities. Identify positive modules coming from semisimple module categories, including the dual-adjointness identity.

Source: EGNO §§3.8, 4.9–4.10. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; PivotalSpherical §§6.1–6.4; FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2.

## Layer 1: Frobenius–Perron theory

### 1.1 Common positive characters and vectors

Use the native positive/irreducible-matrix Perron theorems and [Module.Basis.existsUnique_ringHom_nonneg](https://github.com/TauCetiProject/TauCeti/blob/34fa879e967603321a026f88f7a44de1d8eca45a/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean#L194) for the positive ring character. Adopt its right-transitivity hypothesis ∀j,l, Σ_i N_ji^l>0; obtain the left version through the opposite ring. Reuse Module.Basis.spectralRadius_leftMulMatrix for spectral radii. Construct the common regular eigenvectors and their basis, involution and left/right comparisons. Prove any additional spectral statements through the native matrix interfaces.

Source: EGNO §§3.2–3.3. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; Mathlib matrices, eigenvalues and spectral radius; Tau Ceti LinearAlgebra.Matrix.PerronFrobenius.Character and its native positive/irreducible-matrix suppliers; PivotalSpherical §5.1.

### 1.2 Arithmetic and functoriality

Prove algebraic integrality, dual invariance, positivity, multiplicativity and additivity. For a fusion ring set R=Σ_i FPdim(b_i)b_i and FPdim(A)=Σ_i FPdim(b_i)² and prove regular identities. Dimension-one basis elements are exactly the invertibles. Prove dimension preservation for nonnegative unital morphisms with the required transitivity and nonzero-image hypotheses. For fusion rings establish the below-two restriction FPdim(b_i)=2 cos(π/n), n≥3, using the algebraic-integer and Kronecker argument developed here.

Source: EGNO §3.3. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §1.1; algebraic integers, embeddings and roots of unity, with the required Kronecker theorem proved in this subsection.

**Check.** x²=1+x gives FPdim(x)=(1+√5)/2. The fusion-ring total dimension is (5+√5)/2, not an integer.

## Layer 2: positive modules

### 2.1 Regular dimension rays

For an indecomposable positive module over a fusion ring construct the common positive eigenvector with eigenvalues FPdim(b_i), prove uniqueness up to positive scale and compatibility with based-module equivalences. State a normalization whenever a scalar dimension rather than a ray is used.

Source: EGNO §3.4. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1–1.2.

### 2.2 Finiteness of irreducible positive modules

Prove finiteness up to based-module isomorphism for a fixed finite based ring. Establish rank and entry bounds from adjointness and the aggregate positive operator Σ_i M_i, and give the finite encoding and equivalence relation. Construct its irreducible positive eigenvector on each module component. In the fusion-ring case compare with §2.1; do not assign a scalar ring character to a general multifusion ring. This does not classify arbitrary representations without a positive basis.

Source: EGNO Proposition 3.4.6. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; Tau Ceti irreducible nonnegative matrices; finite integer matrices and quotient APIs.

## Layer 3: grading and nilpotence

### 3.1 Faithful gradings

For a fusion ring a group grading partitions the basis and respects every nonzero multiplication coefficient, the unit and duality. Faithfulness means every degree has basis support. Prove equal Frobenius–Perron dimensions of faithful components and FPdim(A)=|G|FPdim(A_e). Prove the index-two fusion-subring grading criterion with its dimension hypotheses.

Source: EGNO §3.5. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1–1.2.

### 3.2 Universal grading and central series

For a fusion ring generate A_ad by all basis summands of b_i b_(i*). Decompose A into indecomposable A_ad-bimodules, construct the group law on components and prove its universal grading property. Construct commutators, the upper central series and nilpotence. For categorifications compare with the existing categorical adjoint and universal-grading APIs, preserving the simple basis and quotient maps.

Source: EGNO §3.6 and §4.14. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 2.1, 3.1; Tau Ceti CategoryTheory.Monoidal.Grading.Adjoint, Grading.Universal and Grading.Classification for the categorical comparison.

### 3.3 Square classes and weak integrality

Define weak integrality by integer FPdim(A) and integrality by integer basis dimensions. Prove the faithful grading of a weakly integral fusion ring by an elementary abelian 2-group E in ℚ×/(ℚ×)², with distinct square-free n_e and basis dimensions in ℤ√n_e. Construct the integral neutral component and deduce that odd total dimension implies integrality.

Source: EGNO Proposition 3.5.7 and Corollary 3.5.8. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§1.2, 3.1; the algebraic-integer, embedding and square-class arguments proved here.

**Check.** The matrix-unit based ring M₂(ℤ) has no unital character to ℝ and is excluded from scalar-dimension targets. The Ising ring has dimensions 1,1,√2, total dimension 4 and square-class group C₂. Fibonacci does not meet the total-integrality hypothesis.

## Layer 4: complex characters

### 4.1 Positive trace and semisimplicity

Complexify a based ring and extend its involution conjugate-linearly. Construct the finite-dimensional semisimple algebra and its irreducible-character decomposition, central idempotents and matrix-block comparisons. Prove τ(x x*)>0 for x≠0, build the regular *-representation, and deduce semisimplicity, positivity on nonzero idempotents and the trace criterion for nilpotence. Include multifusion rings and scalar-extension compatibility.

Source: EGNO §3.7. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; finite-dimensional complex inner-product spaces and semisimple algebra theory, with missing structure results proved here.

### 4.2 Formal codegrees and categorical characters

For an irreducible complex representation E form z_E=Σ_i Tr_E(b_i)b_(i*). Prove that z_E is central, acts on E by a scalar f_E and vanishes on inequivalent irreducibles; define f_E as its formal codegree. Prove positivity, algebraic integrality and regular-representation trace identities. Distinguish z_E from the Casimir Σ_i b_i b_(i*), which acts on E by dim(E)f_E.

For an actual fusion-category realization prove the cyclotomic character theorem of EGNO §9.3: one root of unity ξ suffices for all Tr_E(b_i) to belong to ℤ[ξ]. Construct the irreducible-character/centre-induction comparison and root-of-unity argument here. First use the canonical spherical pivotalization and prove descent of the character statement to the original Grothendieck ring; its two-to-one simple-lift map and tensor/trace comparison are part of this target. This statement is not made for all abstract based rings and does not assume a pivotal structure on the original fusion category.

Source: EGNO §3.7 and Theorem 9.3.11. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §4.1; PivotalSpherical §§6.8, 11.1–11.5; BraidedFusionAndModularData §§1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2.

## Scope and ownership

This roadmap owns the abstract based-ring and positive-module theory, ring gradings and categorical comparison, square classes, complexification and formal codegrees. PresentationsOfMonoidalCategories owns F- and R-symbols. FiniteTensorAndExactModuleCategories owns the projective Grothendieck module. FusionArithmeticAndLifting owns categorical closure and classification.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.

## Exact supplier contracts

### From Mathlib and PivotalSpherical

Use actual finite free modules, matrices, primitive Perron results and semisimple dimension APIs. General irreducible-matrix and abstract ring results are targets here. PivotalSpherical §§6.8, 11.1–11.5 supplies induction; §4.2 builds its additional character comparison.

### From FiniteTensorAndExactModuleCategories and categorical gradings

Use the existing finite Grothendieck objects and linear actions. The simple-basis/positive-module comparison is proved here. The ring grading comparison uses the existing categorical universal property rather than duplicating its category structures.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §§3.1–3.7, 4.9–4.10, 4.14, 7.7 and 9.3.
- Mathlib Perron–Frobenius prior art: [#39914](https://github.com/leanprover-community/mathlib4/pull/39914), [#39920](https://github.com/leanprover-community/mathlib4/pull/39920) and [#39922](https://github.com/leanprover-community/mathlib4/pull/39922). Adopt Mathlib declarations when available; use the native Tau Ceti interfaces for the construction.
- Gelaki and Nikshych, Nilpotent fusion categories, Advances in Mathematics 217 (2008).
- Ostrik, On formal codegrees of fusion categories, Mathematical Research Letters 16 (2009).
- Etingof, Nikshych and Ostrik, On fusion categories, Annals of Mathematics 162 (2005).
