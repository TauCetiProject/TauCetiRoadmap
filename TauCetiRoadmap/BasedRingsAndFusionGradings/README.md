# Roadmap: based rings, positive modules and fusion gradings

**Summary.** This roadmap develops finite based rings and their positive modules before assuming a categorification. It constructs the Frobenius–Perron character, regular eigenvectors, positive-module dimensions, faithful gradings, the adjoint subring and universal grading group. It proves the square-class grading of weakly integral fusion rings and the character theory of complexified based rings.

Tau Ceti supplies semisimple Grothendieck rings and fusion-rule carriers; PivotalSpherical supplies dimension comparisons. FiniteTensorAndExactModuleCategories supplies nonsemisimple Grothendieck rings and module actions; its projective regular element differs from a fusion ring's sum of squared dimensions. FusionArithmeticAndLifting consumes grading and arithmetic. Layers 0–2 establish rings, Perron theory and positive modules; Layers 3–4 establish gradings and character theory.

## Conventions

- A ℤ₊-ring is a free abelian ring with a specified finite basis b_i and nonnegative integer constants N_ij^k and unit coefficients. A based ring has a basis-permuting anti-involution i↦i* and unit coefficient τ with τ(b_i b_j)=δ_(j,i*). A fusion ring has one unit basis element; a multifusion ring has unit a sum of distinct basis elements.
- Left multiplication uses column vectors: (L_i)_kj=N_ij^k. Compare with row-vector fusion matrices by transpose; specify right multiplication independently.
- A ℤ₊-module has a unital action and a specified basis with nonnegative matrices. Irreducibility excludes a nonempty proper basis subset with invariant span. The transpose law M_(i*)=(M_i)ᵗ is an additional property of modules from semisimple module categories, not a hypothesis of §§2.1–2.2.
- Right transitivity means ∀j,l, Σ_i N_ji^l>0; left transitivity is its opposite-ring analogue. State which is used, following the native Module.Basis interface. Retain finite-rank and nonzero-unit hypotheses. Reducible matrices do not acquire a canonical strictly positive eigenvector by choice.
- Common scalar dimensions and the grading group in Layers 1–3 concern fusion rings or the explicitly stated transitive nonnegative rings. A multifusion matrix-unit ring need not have a character to ℝ. Layer 4 treats general finite based rings.
- Categorification-dependent arithmetic retains an actual tensor-category realization over an algebraically closed characteristic-zero field. Interpret ℤ[ξ] in that field; construct the finite-field-of-definition and complex-embedding comparison used in the character proof.

## Layer 0: ring data and Grothendieck comparisons

### 0.1 Data, morphisms and components

Use an ordinary Ring with a finite ℤ-basis and a finite set of unit indices whose basis sum is 1. `PositiveRingData` retains only these fields and coefficient nonnegativity. Add the explicit positivity and involution equations of `BasedRingData`; a single unit basis index gives `FusionRingData`. Construct the forgetful maps to the positive data, preserving the basis and action matrices. Finite-basis computations use decidable equality and an inhabited unit index for the single-unit case. Compare the structure constants with TauCeti.FusionRules, and prove coefficient identities, cyclicity, basis-preserving morphisms, based subrings and multifusion-unit blocks. Define ℤ₊-modules, basis-preserving module maps, restriction and direct sums. For modules with the transpose law construct their direct-sum decomposition into irreducible coordinate components.

Source: EGNO §3.1 and Definitions 3.4.1–3.4.3.

*Needs:* Mathlib Ring, Module, Basis, finite free abelian groups and matrices; Tau Ceti FusionRules, SplitK0, AbelianK0 and LinearAlgebra.Matrix.PerronFrobenius.Character.

**Check.** ℤ[G] has g*=g⁻¹. A matrix-unit ring has unit Σ_i E_ii.

### 0.2 Categorical comparisons

Identify the native simple basis, product and duality of a split semisimple rigid category with §0.1. For a finite nonsemisimple tensor category construct the data of §0.3 and deduce its ordinary Grothendieck ring is a transitive unital ℤ₊-ring. The fusion trace law is not imposed: [X⊗X*:𝟙] can exceed one. Identify ℤ₊-modules from semisimple module categories and prove their dual-adjointness identity using the adjunction (7.5) of §7.1. For an indecomposable exact module category M prove that Gr(M) is an irreducible ℤ₊-module over Gr(C). For a fusion category C, §§2.1–2.2 apply; for multifusion C, §2.2 applies. The positive-ring bound of §2.3 also applies to the stated nonsemisimple Grothendieck-module realization once its irreducibility comparison is proved.

Source: EGNO Proposition 4.5.4, Remark 4.9.2, adjunction (7.5) of §7.1 and Proposition 7.7.2.

*Needs:* §§0.1, 0.3, 2.3; Tau Ceti SplitK0.simpleBasis, fusionCoeff, fusionMatrix_dual and SplitK0.ringHom_apply_dual; FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2, 2.1.

### 0.3 Dual-positive rings and nonsemisimple transitivity

On an ordinary finite ℤ-basis ring require a single unit basis element, nonnegative multiplication coefficients, and a basis-permuting anti-automorphism D, with permutation d. Require only N_(i,d(i))^unit>0 and N_(d(i),i)^unit>0. `DualPositiveRingData` states these data. Do not require d²=id or the exact Kronecker unit-coefficient law. This is a derived interface; it is not claimed to reproduce the literal weak-based-ring definition of EGNO §3.8.

Prove right transitivity ∀j,l, Σ_i N_ji^l>0 by expanding b_j(b_d(j)b_l): the positive unit coefficient of b_jb_d(j) makes its b_l coefficient positive, so some intermediate basis element has N_ji^l>0. Expand (b_l b_d(j))b_j for the separate left-transitivity identity ∀j,l, Σ_i N_ij^l>0. Feed the exact native hypotheses to §1.1's character and spectral-radius APIs. Composing χ with D, followed by passage from ℝᵐᵒᵖ to the commutative ring ℝ, gives another nonnegative character; uniqueness proves χ(b_d(i))=χ(b_i) without an involutivity assumption.

For a finite tensor category with simple unit, use an exact contravariant duality to obtain a permutation of simple classes and an anti-automorphism of Gr(C). Coevaluation 𝟙→S_i⊗D(S_i) is monic and evaluation D(S_i)⊗S_i→𝟙 is epic: the triangle identities make them nonzero, and the unit is simple. Hence both indicated unit composition coefficients are positive. Keep left and right dual conventions explicit, as in the projective-action comparison of FiniteTensorAndExactModuleCategories §0.5; a pivotal structure, semisimplicity and equality of the two duals are not assumed.

Source: the rigid finite-category constructions in [EO] §2, labels `tensprod` and `tensprod1`; the transitivity and character arguments here are derived targets. The literal EGNO §3.8 weak-based-ring definition remains a source-review task.

*Needs:* §§0.1, 1.1; FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5; Mathlib opposite rings, finite basis coefficients and rigid duality.

**Check.** ℤ[x]/(x²−2), with basis 1,x and D(x)=x, satisfies these positive duality hypotheses but has unit coefficient 2 in x². Its nonnegative character sends x to √2. The fusion regular-element formula r=1+√2x fails: xr=2√2+x whereas χ(x)r=√2+2x. Likewise z_+=1+√2x evaluates to −1 under the other character x↦−√2. Thus §§1.2 and 4.2 retain their based/fusion trace hypotheses; they do not extend just by replacing that law with positivity.

## Layer 1: Frobenius–Perron theory

### 1.1 Common positive characters and vectors

Use Module.Basis.existsUnique_ringHom_nonneg in TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean for the unique nonnegative character χ. Its right-transitivity hypothesis is ∀j,l, Σ_i N_ji^l>0; obtain the left version through the opposite ring. Use Module.Basis.spectralRadius_leftMulMatrix for spectralRadius_ℂ(L_i)=ENNReal.ofReal(χ(b_i)). Construct the appropriate positive eigenvectors with their stated left/right hypotheses. The explicit fusion regular-element formula and involution comparison are the narrower targets of §1.2, not formulas for every transitive positive ring.

Source: EGNO §§3.2–3.3.

*Needs:* §0.1; Mathlib matrices and spectral radius; Tau Ceti LinearAlgebra.Matrix.PerronFrobenius.Character and its irreducible-matrix suppliers.

### 1.2 Arithmetic and functoriality

Use the ring-homomorphism laws for additivity and multiplicativity and Module.Basis.ringHom_apply_pos_of_nonneg for strict basis positivity. Prove algebraic integrality and dual invariance under their stated hypotheses; §0.3 gives the latter for dual-positive rings. For a fusion ring, in A⊗ℝ put R=Σ_i χ(b_i)b_i and FPdim(A)=Σ_i χ(b_i)². Prove b_iR=χ(b_i)R=Rb_i and uniqueness up to scale of the common regular eigenvector. Prove χ(b_i)=1 iff b_i b_(i*)=b_(i*) b_i=1: the inverse is a basis element. These regular-element and inverse assertions retain the fusion unit-coefficient law, as the check in §0.3 demonstrates.

For a nonnegative unital homomorphism f between finite-rank transitive unital ℤ₊-rings prove χ_B∘f=χ_A. If moreover every basis element of B occurs with nonzero coefficient in the image of some basis element of A, prove that f sends regular elements to regular elements. For fusion rings prove χ(b_i)<2 ⇒ ∃ n≥3, χ(b_i)=2 cos(π/n), using the algebraic-integer and Kronecker argument developed here.

The signatures are `dimension_one_iff_basis_inverse` and `dimension_lt_two`; `fpDimension` is the stated sum of squares.

Source: EGNO Propositions 3.3.4, 3.3.9 and 3.3.6(2), Corollary 3.3.10, Propositions 3.3.11–3.3.13, Lemma 3.3.14, Proposition 3.3.15 and Corollary 3.3.16.

*Needs:* §1.1; Mathlib algebraic integers, embeddings and roots of unity; the required Kronecker theorem proved here.

**Check.** In the Fibonacci ring x²=1+x, χ(x)=(1+√5)/2 and FPdim(A)=(5+√5)/2. Although x(x−1)=1, x has no basis-element inverse and χ(x)≠1. The inclusion ℤ→ℤ[C₂] sends the regular element 1 to the non-regular element 1; the basis element g has no support in its image, so the extra morphism hypothesis fails.

## Layer 2: positive modules

### 2.1 Regular dimension rays

For an irreducible ℤ₊-module over a fusion ring construct a strictly positive vector v with M_i v=χ(b_i)v for every i. Prove uniqueness up to positive scale and invariance under basis-preserving module equivalence. State a normalization whenever scalar dimensions are used. The transpose law is not assumed.

Source: EGNO Proposition 3.4.4.

*Needs:* §§0.1, 1.1–1.2.

### 2.2 Finiteness of irreducible ℤ₊-modules

For a fixed finite based ring prove finiteness of irreducible ℤ₊-modules up to basis-preserving isomorphism. Put s=Σ_i b_i and let N be the largest coefficient of s². For a rank-d module prove P=Σ_i M_i is strictly positive, P²≤NP entrywise and d≤N. Derive the bound P_ab≤N² and enumerate the finitely many integer matrices satisfying the action identities modulo basis permutations. Construct the Perron vector of P; for fusion rings compare its common dimension ray with §2.1. No transpose-law hypothesis or scalar character on a general multifusion ring is used. `BasedRingData`, `PositiveBasedModule` and `positive_based_module_bound` state the general based-ring case; `PositiveModule` and `positive_module_bound` state the fusion case.

Source: EGNO Proposition 3.4.6.

*Needs:* §0.1; Tau Ceti irreducible nonnegative matrices; Mathlib finite integer matrices and quotient APIs.

### 2.3 Finiteness without the based-ring trace law

For a fixed finite `PositiveRingData` prove finiteness of nonzero irreducible positive modules up to basis-preserving isomorphism. `PositiveRingModule` has nonnegative integer action matrices, the unit-sum identity and the multiplication identities, with no ring duality, transpose law or transitivity assumption. Let s=Σ_i b_i, let N be the largest coefficient of s² and put P=Σ_i M_i. `positive_ring_module_explicit_bound` states rank d≤N and (M_i)_ab≤N² with this explicit `moduleBound`, rather than an unspecified bound.

The unit-sum identity implies P≥I, while nonnegative coefficients give P²≤NP entrywise. Coordinate irreducibility makes P irreducible. The inequality implies P^m≤N^(m−1)P for m≥1, so every nonzero path compresses to a positive entry; together with irreducibility and positive diagonal this makes every entry of P positive. For its positive Perron vector, the row sums give λ(P)≥d and P²≤NP gives λ(P)≤N. For each a, P_aa²≤(P²)_aa≤N P_aa implies P_aa≤N. Then P_ab P_ba≤(P²)_aa≤N² and P_ba≥1 imply P_ab≤N². Each M_i≤P, yielding finitely many matrices for d≤N. Construct the quotient by simultaneous basis permutations, not arbitrary module equivalence.

Recover §2.2 by the basis-preserving forgetful maps from based/fusion data and actions. The nonsemisimple categorical application of §0.2 requires its actual irreducibility comparison; this theorem does not classify module categories or prove that a positive action is categorifiable. The stronger based-module arithmetic of §§3.5–3.6 still requires its dual-transpose law.

Source: a derived generalization of the positive-matrix argument for EGNO Proposition 3.4.6, with the weaker hypotheses explicitly stated here; it is not asserted to be the book's literal statement.

*Needs:* §0.1; Tau Ceti irreducible nonnegative matrices and Perron vectors; Mathlib finite integer matrices, support paths and permutation quotients.

**Check.** For ℤ[x]/(x²−2), s²=3+2x gives N=3, so the target bounds rank by 3 and each action entry by 9. The rank-two action M_x=[[0,2],[1,0]] with M_1=I is irreducible and has M_x²=2I, while M_x is not equal to its transpose. Neither the based trace law nor the categorical transpose law is needed for this bound.

## Layer 3: grading and nilpotence

### 3.1 Faithful gradings

For a fusion ring a group grading partitions the basis and respects every nonzero multiplication coefficient, the unit and duality. Faithfulness means every degree has basis support. Prove equal Frobenius–Perron dimensions of faithful components and FPdim(A)=|G|FPdim(A_e). For a fusion subring A₀ with FPdim(A)=2FPdim(A₀), construct a faithful ℤ/2-grading with neutral component A₀ (EGNO Proposition 3.5.3).

The signature `graded_dimension` states the faithful-component dimension identity using `FaithfulGrading`.

Source: EGNO §3.5. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1–1.2.

### 3.2 Universal grading and central series

For a fusion ring generate A_ad by all basis summands of b_i b_(i*). Decompose A into indecomposable A_ad-bimodules, construct the group law on components and prove its universal grading property: for every faithful G-grading there is a unique group homomorphism U(A)→G respecting all basis degrees (`exists_universal_grading`). Define A^(0)=A, A^(n+1)=(A^(n))_ad and nilpotence by A^(n)=ℤ𝟙 for some n. For commutative based rings define the commutator of a based subring B as the based subring generated by b_i with b_i b_(i*)∈B (EGNO Definition 3.6.9). For categorifications compare with the existing categorical adjoint and universal-grading APIs, preserving the simple basis and quotient maps.

Source: EGNO §3.6 and §4.14. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 2.1, 3.1; Tau Ceti CategoryTheory.Monoidal.Grading.Adjoint, Grading.Universal and Grading.Classification for the categorical comparison.

### 3.3 Square classes and weak integrality

Define weak integrality by integer FPdim(A) and integrality by integer basis dimensions. Prove the faithful grading of a weakly integral fusion ring by an elementary abelian 2-group E in ℚ×/(ℚ×)², with distinct square-free n_e and basis dimensions in ℤ√n_e. Construct the integral neutral component and deduce that odd total dimension implies integrality (`square_class_grading` and `integral_of_odd_total_dimension`).

Source: EGNO Proposition 3.5.7 and Corollary 3.5.8. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§1.2, 3.1; the algebraic-integer, embedding and square-class arguments proved here.

**Check.** The matrix-unit based ring M₂(ℤ) has no unital character to ℝ and is excluded from scalar-dimension targets. The Ising ring has dimensions 1,1,√2, total dimension 4 and square-class group C₂. Fibonacci does not meet the total-integrality hypothesis.

### 3.4 Commutator closure and upper/lower nilpotence

For a commutative fusion ring R and a based subring S, prove that the basis elements b with bb*∈S already span a based subring: for a basis constituent c of ab, cc* is supported in (aa*)(bb*), using nonnegative coefficients and dual reciprocity. Thus this span equals S^co of §3.2; prove unit, dual and multiplication closure, monotonicity and (S^co)_ad⊆S⊆(S_ad)^co. Keep the single unit basis hypothesis explicit; this target does not assert a scalar nilpotence convention for arbitrary multifusion rings.

Define R_(0)=ℤ𝟙 and R_(n+1)=(R_(n))^co, and prove the series is increasing, R_(1)=R_pt and R^(n)=ℤ𝟙 iff R_(n)=R. At an endpoint of length c prove R^(j)⊆R_(c−j) for 0≤j≤c by the two adjoint/commutator inclusions, without a modular or positivity assumption. Transfer the construction through the actual simple basis to fusion categories with commutative Grothendieck ring, in particular braided fusion categories. The categorical lower series begins at Vec and its first term is the maximal pointed subcategory; it is not the group upper central series with the same name.

Source: [GN] Definitions `com`, `comfus`, `lower central series`, `low central series`; Lemma `coad in adco`; Theorem `upp=low` and their proofs, arXiv:math/0610726v1. EGNO Definition 3.6.9 supplies the existing commutator convention.
*Needs:* §§0.1–0.2, 3.2; Mathlib finite basis support, nonnegative integer coefficients and induction.

**Checks.** For ℤ[A] with finite abelian A, R_ad=ℤ𝟙 and R_(1)=R. The Fibonacci ring x²=1+x has R_ad=R and R_(n)=ℤ𝟙 for every n, so neither series reaches the nilpotent endpoint. The trivial fusion ring has class zero.

### 3.5 Universal grading acts on adjoint-module components

Let R be a fusion ring, not assumed commutative, and M a finite indecomposable based R-module with its nonnegative matrices and transpose law M_(i*)=(M_i)ᵗ. Decompose M into indecomposable coordinate R_ad-submodules M_x. Construct the canonical transitive action of U(R) on their index set: a·x=y precisely when a nonzero basis action from degree a and component x has support in component y; prove all such supports lie in that same y, independently of the chosen basis elements. Prove nonzero support, the unit and composition laws, inverse action, and transitivity from indecomposability of M. Use the transpose law and powers of the adjoint regular element for the support argument, not the weaker positive-module interface of §2.1 alone.

Choose any positive FP module ray Q=Σ_j m_j V_j, and write Q_x for its coordinate component. For the degree regular element E_a prove E_aQ_x=D_ad Q_(a·x), with D_ad=FPdim(R_ad). Prove Σ_(V_j∈M_x)m_j² is independent of x by the corresponding left positive dimension functional and transitivity. Retain the ray's common rescaling: component-mass ratios are intrinsic, while the masses themselves need no arbitrary normalization.

Source: [GN] Proposition `constructing a Aset`, equation `action of A` and its proof, arXiv:math/0610726v1 §5.
*Needs:* §§0.1, 1.1–1.2, 2.1, 3.1–3.2; Mathlib finite coordinate decompositions, permutation actions and positive matrix eigenvectors.

### 3.6 Integer dimension-square ratios in nilpotent based modules

For a nilpotent fusion ring R and the finite indecomposable based module M of 3.5, prove (Σ_j m_j²)/m_v² is a positive integer for every basis element V_v. The assertion is invariant under rescaling the FP ray. Induct on the adjoint nilpotency class: the trivial ring has rank-one indecomposable modules; pointed rings are ℤ[G] and their nonnegative inverse action matrices are permutations, so indecomposable modules are transitive G-sets with constant m_j. At a higher class, restrict to R_ad, use its indecomposable components and 3.5's equal masses, and multiply the inductive integer by the number of components. Do not apply this induction to an arbitrary positive module without the based-module duality law.

Prove every universal component R_a is an indecomposable based R_ad-module with the inherited simple basis and FPdim(R_a)=FPdim(R_ad). Apply the module result to get FPdim(R_ad)/FPdim(b_i)²∈ℤ₊ for every basis element of R. Construct the support-connectivity and transpose comparison for this regular-component application rather than substituting the whole regular R-module, which would give only the weaker total-dimension ratio. No commutativity, categorification or pivotal structure is required for these ring statements.

Source: [GN] Theorem `inductive step` and its complete induction, arXiv:math/0610726v1 §5.
*Needs:* §§1.1–1.2, 3.2, 3.5; Mathlib finite integer ratios, positive rays and natural induction.

**Checks.** The Ising fusion ring has FPdim(R_ad)=2 and simple squared dimensions 1,1,2, giving integer ratios 2,2,1. In the Fibonacci ring the ratio FPdim(R_ad)/FPdim(x)²=3−φ is not an integer, so the nilpotence hypothesis cannot be removed. A transitive G-set of size d has module ratio d independently of the ray's scale.

## Layer 4: complex characters

### 4.1 Positive trace and semisimplicity

Complexify a based ring and extend its involution conjugate-linearly. Construct the finite-dimensional semisimple algebra and its irreducible-character decomposition, central idempotents and matrix-block comparisons. Prove τ(x x*)>0 for x≠0, build the regular *-representation, and deduce semisimplicity, positivity on nonzero idempotents and the criterion τ(aⁿ)=0 for every n≥1 ⇒ a is nilpotent (EGNO Lemma 3.7.6). Include multifusion rings and scalar-extension compatibility. `basedRing_complexification_isSemisimpleRing` states the general based-ring result and `complexification_isSemisimpleRing` its fusion case.

Source: EGNO §3.7. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; finite-dimensional complex inner-product spaces and semisimple algebra theory, with missing structure results proved here.

### 4.2 Formal codegrees and categorical characters

For an irreducible complex representation E form z_E=Σ_i Tr_E(b_i)b_(i*). Prove that z_E is central, acts on E by a scalar f_E and vanishes on inequivalent irreducibles; define f_E as its formal codegree. Prove positivity, algebraic integrality and regular-representation trace identities. Distinguish z_E from the Casimir Σ_i b_i b_(i*), which acts on E by dim(E)f_E.

For a fusion-category realization prove the cyclotomic character theorem of EGNO §9.3: one root of unity ξ suffices for all Tr_E(b_i) to belong to ℤ[ξ] (`cyclotomic_character_values` on `TauCeti.SplitK0 C`). Construct the irreducible-character/centre-induction comparison and root-of-unity argument here. First use the canonical spherical pivotalization and prove descent of the character statement to the original Grothendieck ring; its two-to-one simple-lift map and tensor/trace comparison are part of this target. This statement is not made for all abstract based rings and does not assume a pivotal structure on the original fusion category.

Source: Ostrik, On formal codegrees of fusion categories, Lemmas 2.3 and 2.6; EGNO Theorem 9.3.11 for categorical cyclotomic characters.

*Needs:* §4.1; PivotalSpherical §§6.8, 11.1–11.5; BraidedFusionAndModularData §§1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2.

## Scope and ownership

This roadmap owns the abstract based-ring and positive-module theory, ring gradings and categorical comparison, square classes, complexification and formal codegrees. PresentationsOfMonoidalCategories owns F- and R-symbols. FiniteTensorAndExactModuleCategories owns the projective Grothendieck module. FusionArithmeticAndLifting owns categorical closure and classification. ModularDataClassificationCertificates §3.3 retains the numerical eigencharacter/codegree and ideal-support adapters; abstract algebraic integrality of based-ring formal codegrees belongs to §4.2 here.


## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `Module.Basis`, `Matrix`, `TensorProduct`, `RingHom` and finite free ℤ-modules. Tau Ceti's `Module.Basis.existsUnique_ringHom_nonneg`, `ringHom_apply_pos_of_nonneg` and `spectralRadius_leftMulMatrix` supply the Perron character. `FusionRules` supplies the structure-constant carrier; `SplitK0.simpleBasis`, `fusionCoeff`, `fusionMatrix_dual` and `SplitK0.ringHom_apply_dual` supply the semisimple categorical comparison. General based-ring, module and arithmetic theorems are the targets here.

### From FiniteTensorAndExactModuleCategories

§§0.5 and 1.1–1.2 supply finite simple families, ordinary Grothendieck rings and their actions; §2.1 supplies exactness and indecomposable module components. §0.2 here proves positivity/transitivity and the distinction from the fusion trace law. Categorical gradings use the existing coherent tensor-category structures; Layer 3 constructs the ring grading universal property and its comparison.

### From PivotalSpherical

§6.8 supplies the canonical spherical pivotalization and §§11.1–11.5 centre induction, finiteness and dimension formulas. §4.2 here constructs the character/induction comparison and its descent to the original ring.

### From BraidedFusionAndModularData

§§1.1–1.2 and 2.1–2.3 supply fusion characters and modular-centre identities. §§3.1–3.2 and 4.1–4.2 supply Gauss/modular data, finite-order twists and projective character estimates under their explicit hypotheses. They are inputs to the categorical cyclotomic theorem, not assertions about arbitrary based rings.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §§3.1–3.7, 4.9–4.10, 4.14, 7.7 and 9.3.
- Gelaki and Nikshych, Nilpotent fusion categories, Advances in Mathematics 217 (2008).
- Ostrik, On formal codegrees of fusion categories, Mathematical Research Letters 16 (2009).
- Etingof, Nikshych and Ostrik, On fusion categories, Annals of Mathematics 162 (2005).
- [EO] P. Etingof and V. Ostrik, *Finite tensor categories*, arXiv:math/0301027, original `nonss3.tex` dated March 2003, §2. Labels `tensprod` and `tensprod1` supply the rigid projective-action comparisons; the new positive-ring interfaces are derived targets.

- [GN] S. Gelaki and D. Nikshych, *Nilpotent fusion categories*, arXiv:math/0610726v1, §§4 and 6.2. Original TeX labels above identify the commutator, endpoint and positive modular comparison proofs.
