# Roadmap: Witt equivalence and cores of braided fusion categories

**Summary.** This roadmap constructs the Witt group of nondegenerate braided fusion categories over an algebraically closed field of characteristic zero. It proves the local-module and centre characterization of Witt equivalence, existence and uniqueness of a completely anisotropic representative, and the metric-group comparison for pointed categories. It also constructs the core of a braided fusion category from a maximal Tannakian subcategory, proves its independence with the induced symmetry image retained, and classifies weakly group-theoretical cores as pointed or pointed times Ising. Centres of weakly group-theoretical fusion categories have pointed cores.

TensorGroupActionsAndEquivariantization supplies local modules and de-equivariantization. TensorMoritaAndCentres supplies centres and actual Morita witnesses. BraidedFusionAndModularData supplies nondegeneracy and centralizer dimensions. ConcreteFusionCategories supplies metric pointed and Ising models. Layers 0–1 develop étale algebras and local modules; Layer 2 constructs the Witt group; Layer 3 gives representatives and examples; Layer 4 constructs cores and their weakly group-theoretical classification.

## Conventions

- k is algebraically closed of characteristic zero. Nondegeneracy means the Müger centre is Vec_k; pivotality or a chosen ribbon structure is not implicit.
- An étale algebra is commutative and separable. Connected means Hom(𝟙,A)≅k. Separability includes an A-bimodule section of multiplication and is not replaced by semisimplicity of the underlying object.
- Right A-modules and their local subcategory use the actual relative tensor product. The braiding on all modules is not assumed.
- C^rev has the same tensor category and inverse reversed braiding. Witt equivalence uses braided equivalences and actual Drinfeld centres, not equality of S/T matrices.
- In a nondegenerate C a Lagrangian algebra is a connected étale algebra A with FPdim(A)²=FPdim(C), equivalently C_A^loc≃Vec_k once §1.2 is proved.
- Completely anisotropic means there is no nontrivial connected étale algebra. Weak anisotropy of cores is specified with the acting symmetry group; it is a different condition.
- Layers 1–3 concern nondegenerate braided fusion C (and D), with connected étale A whenever local modules are used. Layers 0 and 4 do not assume nondegeneracy.
- Gauss-sum assertions with positivity are over ℂ with a positive spherical structure.

## Layer 0: étale algebra theory

### 0.1 Connected étale algebras and modules

Use `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj` for algebra objects. Define separability by an A-bimodule section of multiplication. Construct algebra maps, connected components and finite right A-module categories; prove semisimplicity from separability. Construct the actual relative tensor product, rigid right-module category, free-module central functor and forgetful adjoints. Define local modules by the double-braiding equation and prove their braided fusion structure over the stated characteristic-zero field.

Source: DMNO Definition 2.5, Proposition 2.7, Definition 3.1, §§3.3–3.4 and Lemma 3.11. EGNO §8.8 is a construction input.

*Needs:* Mathlib `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj`; TensorMoritaAndCentres §0.1; TensorGroupActionsAndEquivariantization §0.3 for the balanced product and complex local-module convention.

### 0.2 Étale algebras in Deligne products

For braided fusion C,D classify connected étale algebras in C⊠D by connected étale A₁∈C and A₂∈D, fusion subcategories C₁⊂C_(A₁)^loc and D₁⊂D_(A₂)^loc, and a braided equivalence φ:C₁^rev≃D₁. Construct the algebra from this data, identify A₁=A∩(C⊠𝟙) and A₂=A∩(𝟙⊠D), prove exhaustion and uniqueness on the stated isomorphism classes, and prove FPdim(A)=FPdim(A₁)FPdim(A₂)FPdim(C₁). Prove that intersection with a fusion subcategory preserves étaleness. For completely anisotropic factors identify the resulting graph algebra.

Source: Davydov–Nikshych–Ostrik, On the structure of the Witt group of braided fusion categories, Corollary 3.3, Lemma 3.5 and Theorem 3.6.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §0.4; TensorGroupActionsAndEquivariantization §0.3.

## Layer 1: local modules and centres

### 1.1 Module dimensions

For nondegenerate braided fusion C and connected étale A use §0.1's local braided fusion category and prove FPdim(C_A)=FPdim(C)/FPdim(A), with the regular/free-module comparison. The local-module nondegeneracy and squared dimension denominator are derived after the centre decomposition in §1.2.

Source: DMNO Lemma 3.11 and Definition 3.12.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §0.5; BraidedFusionAndModularData §§0.1, 1.2, 4.2.

### 1.2 Centre decomposition and Lagrangian algebras

For nondegenerate braided fusion C and connected étale A construct Z(C_A)≃C⊠(C_A^loc)^rev, including units, tensorators, half-braidings and the canonical algebra. Deduce that C_A^loc is nondegenerate and FPdim(C_A^loc)=FPdim(C)/FPdim(A)². Prove C is a fusion centre iff it contains a Lagrangian algebra, and reconstruct the corresponding module category and centre equivalence.

Source: DMNO Corollaries 3.30, 3.32 and 4.1, Remark 4.3, Definition 4.6 and Proposition 4.8.

*Needs:* §1.1; TensorMoritaAndCentres §§3.1–3.3; BraidedFusionAndModularData §§0.2, 1.2, 2.3.

**Check.** For C=Z(Vec_G) and its canonical algebra A of FP dimension |G|, FPdim(C_A^loc)=|G|²/|G|²=1.

## Layer 2: the Witt group

### 2.1 Equivalence and operations

For nondegenerate braided fusion C,D define C∼D by existence of a fusion category A and a braided equivalence C⊠D^rev≃Z(A). Prove reflexivity, symmetry and transitivity with constructed witnesses. Prove equivalence with having braided equivalent local-module categories for connected étale algebras in C and D. Form the quotient, prove tensor-product well-definedness, associativity, commutativity, unit Vec and inverse C^rev. Supply the centre-of-product comparison and the group laws on the actual witnesses.

Source: DMNO Definition 5.1, Lemma 5.3, Corollary 5.9 and Proposition 5.15. EGNO §8.27.1 is a survey.

*Needs:* §§0.2, 1.1–1.2; TensorMoritaAndCentres §§2.1–2.2, 3.1–3.2.

### 2.2 Witt reduction by étale algebras

For nondegenerate braided fusion C and connected étale A prove [C]=[C_A^loc], invariance under braided equivalence, and triviality of the class exactly for fusion centres. Prove dimension bounds FPdim(A)²≤FPdim(C) and compatibility with products and iterated condensation. Construct the iterated algebra and prove that its local modules agree with successive local modules.

Source: DMNO Propositions 5.4, 5.8 and 3.16 for iterated algebras.

*Needs:* §§1.1–1.2, 2.1.

## Layer 3: anisotropic representatives and examples

### 3.1 Existence and uniqueness

For nondegenerate braided fusion C choose a connected étale algebra of maximal FP dimension, proving existence by the finite possible multiplicity vectors under the dimension bound. Prove its local-module category is completely anisotropic. Use the product-algebra classification to prove that two completely anisotropic Witt-equivalent categories are braided equivalent. Establish the corresponding uniqueness on isomorphism classes, not uniqueness of a chosen algebra object.

Source: DMNO Definition 5.10, Lemma 5.12, Theorem 5.13 and Corollary 5.14.

*Needs:* §§0.2, 2.1–2.2; FiniteTensorAndExactModuleCategories §0.5 for finite simple families and FP positivity.

### 3.2 Pointed Witt classes and Ising examples

Use `TauCeti.FiniteQuadraticModule`, `TauCeti.FiniteQuadraticModule.IsMetabolic`, `TauCeti.FiniteQuadraticModule.primaryDecomposition` and `TauCeti.FiniteQuadraticModule.nonempty_isometry_iff_bilinear_isometry_and_gaussSign_eq`, as recorded by IntegralLattices milestones 1G–1H. Along a specified compatible root-of-unity embedding ℚ/ℤ→k× compare these forms with the k×-valued metric groups of ConcreteFusionCategories §2.1. Consume the arithmetic Witt quotient, product/inverse, isotropic reduction and prime-primary relations from FiniteQuadraticModuleWittTheory §§1.1, 2.1–2.2. Construct its injective map to the categorical Witt group, identifying each arithmetic isotropic reduction with local modules over the regular algebra of the associated Tannakian subgroup.

Transport the supplier’s explicit prime-primary generators and relations to pointed metric categories, preserving the chosen root-of-unity embedding. No second arithmetic Witt quotient or prime-primary classification is constructed here. Starting from the supplied Ising fusion category TY(ℤ/2,χ,τ), classify its braidings, prove that they are nondegenerate and compute their multiplicative central charges as primitive sixteenth roots of unity (DGNO Appendix B). Construct a pointed metric ℤ/4 representative of the square of the Witt class and prove this pointed class has order 8. Injectivity of W_pt→W then gives exact order 16 for the Ising class. Over ℂ also compute the positive spherical Gauss-sum comparison.

Source: DMNO §5.3, Proposition 5.17, Lemma 5.27 and §6.4 item (3); DGNO Lemma B.24.

*Needs:* §§2.1–2.2, 3.1; FiniteQuadraticModuleWittTheory §§1.1, 2.1–2.2; `TauCeti.FiniteQuadraticModule`, `TauCeti.FiniteQuadraticModule.IsMetabolic`, `TauCeti.FiniteQuadraticModule.primaryDecomposition` and quadratic-module classification; ConcreteFusionCategories §§2.1–2.2, 3.1–3.2; BraidedFusionAndModularData §§3.1, 4.1; PivotalSpherical §6.3 for the complex Gauss-sum comparison.

**Check.** The semion form on ℤ/2 with q(1)=i has Witt order 8. It is not a centre, since a Lagrangian algebra would have FP dimension √2.

## Layer 4: braided cores

### 4.1 Maximal Tannakian subcategories and the core

For a braided fusion C choose a maximal Tannakian subcategory E≃Rep(G), prove existence using finite simple subsets, and construct its de-equivariantization with the braided G-crossed structure. Define the core as the neutral component and identify it with (E′)_G by TensorGroupActionsAndEquivariantization §3.2. Prove that the Tannakian fusion subcategory is Rep(G) for a finite group, refining the affine-group-scheme reconstruction. Retain the action of G and its image Γ in braided autoequivalence classes. Construct the centralizer, neutral-component and equivariantization comparisons.

Source: DGNO Definition 5.8, Remark 5.10 and Proposition 4.56(i); EGNO §8.27.3 is a survey.

**Check.** For C=E=Rep(G) with G nontrivial, the core is Vec and the action of G on it is trivial: Γ=1. Neither that action nor the grading is required to be faithful in this general braided example.

*Needs:* BraidedFusionAndModularData §§0.1, 4.2; TannakianCategories §4.4; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2.

### 4.2 Independence and anisotropy

Prove that choices of maximal E yield braided equivalent cores with conjugate identified symmetry images Γ. Construct the comparison through intersections and the relevant de-equivariantization functors. Prove that the core has no nontrivial Γ-stable Tannakian subcategory and deduce the weak-anisotropy statement invariant under all braided autoequivalences. Prove
FPdim(Core_E(C))=FPdim(E′)/|G|=FPdim(C)FPdim(E∩C′)/|G|².
Prove that the core is nondegenerate iff the Müger centre C′ is Tannakian, and in particular that a nondegenerate C has nondegenerate core. Keep this condition distinct from complete anisotropy.

Source: EGNO §8.27.3; DGNO Theorem 5.9, Proposition 5.14, Corollary 5.15 and §5.5.2.

*Needs:* §4.1; §§0.1–0.2; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2.

### 4.3 Weakly group-theoretical cores and centres

For a weakly group-theoretical braided fusion category C prove that its
core is braided equivalent to P or P ⊠ I, where P is pointed and
weakly anisotropic and I is an Ising braided category. If C is integral,
prove that its core is pointed. The input C need not be nondegenerate;
retain the symmetry image and the support of its crossed grading from
§4.1. This is Natale Theorem 1.1, using her Theorems 4.1–4.2.

Prove the weak-anisotropic classification used in this deduction, with
induction on FP dimension: the integral case is pointed, and the
nonintegral case splits off an Ising factor. Include the characteristic
pointed/adjoint subcategory and centralizer comparisons, the Tannakian
versus sVec reduction. Prove the existence input: an integral weakly
group-theoretical braided fusion category is pointed or contains a
nontrivial Tannakian subcategory, and in the Γ-anisotropic case the latter
may be chosen of prime dimension (Natale Theorem 3.1 and Corollary 3.2).
For the multiplicity-free generalized Tambara–Yamagami step, prove that a
nondegenerate braided category with those fusion rules is braided equivalent
to I ⊠ D for an Ising category I and a pointed category D (Natale,
*Faithful simple objects, orders and gradings of fusion
categories*, Theorem 5.5). Establish closure of the selected
subcategories and de-equivariantizations under weak group-theoreticalness
through the actual witnesses of FusionArithmeticAndLifting, rather than
replacing that property by weak integrality. Use finite simple families to
make the induction and choices explicit.

For any weakly group-theoretical fusion category A, not assumed braided
or integral, choose a maximal Tannakian subcategory of Z(A), form its
braided G-crossed de-equivariantization D, and prove D_e is pointed and
Z(A) ≃ D^G as braided categories. The centre is nondegenerate, hence
this crossed grading is faithful. If A is integral, prove D is integral.
Construct the transported centre/equivariantization equivalence,
including its tensorators, braiding and forgetful comparison.

For this centre specialization, transport the canonical positive
spherical structure over ℂ. Prove τ⁺(Z(A)) = dim(A) (DGNO Example 6.9),
hence that its multiplicative central charge is 1, and prove that
multiplicative central charge is unchanged on passing to the neutral
component in the core construction (DGNO Theorem 6.16 and Corollary 6.18
in §6.3). Pointed factors have
eighth-root central charge and an Ising factor has primitive
sixteenth-root charge, so the Ising alternative is impossible. This
argument does not declare Z(A) integral when A is merely weakly
group-theoretical. For a general algebraically closed characteristic-zero
field use the finite field-of-definition and descent comparison.

Source: Natale, arXiv:1704.03523v1, Theorem 1.1, Theorem 3.1,
Corollary 3.2 and Theorems 4.1–4.2; Natale, arXiv:1110.1686v1,
Theorem 5.5; DGNO Example 6.9, Theorem 6.16, Corollary 6.18 and Appendix B; Green–Nikshych,
arXiv:1911.02633v1, Proposition 3.10. The arXiv locators are to the
stated versions.

*Needs:* §§3.2, 4.1–4.2; FusionArithmeticAndLifting §§0.1–0.3;
BasedRingsAndFusionGradings §3.3; ConcreteFusionCategories §§2.1–2.2,
3.1–3.2; BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2;
TensorGroupActionsAndEquivariantization §§1.1–1.2, 2.1–2.2, 3.1–3.2;
TensorMoritaAndCentres §§3.1–3.2; PivotalSpherical §§6.3, 6.9.

**Check.** A braided Ising category has nonpointed core and is
nonintegral, so integrality cannot be removed from the first
pointed-core assertion. For Z(Ising), the pointed-core assertion uses
central charge 1, not an incorrect assumption that the centre is
integral. Its dimension is 16 and it still has simple objects of
dimension √2.

## Scope and ownership

This roadmap owns categorical Witt equivalence, anisotropic representatives, braided cores and the categorical comparison of §3.2. FiniteQuadraticModuleWittTheory owns the arithmetic quotient, isotropic reduction, prime-primary Witt relations, Gauss-sign homomorphism and trivial-class/Lagrangian theorem; §3.2 consumes its quotient and metric-group dictionary. Native quadratic carriers and classification remain in Tau Ceti. This implements the successor boundary named by IntegralLattices, with no reverse categorical dependency. FusionArithmeticAndLifting owns group-theoretical recognition. FusionExtensionsAndBrauerPicard owns Brauer–Picard and G-extension obstruction theory. Physical anyon models and general braid-image finiteness conjectures are outside these targets.


## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj` for algebra objects; §0.1 constructs separability and general-field local right modules. `TauCeti.FiniteQuadraticModule`, `TauCeti.FiniteQuadraticModule.IsMetabolic`, `TauCeti.FiniteQuadraticModule.primaryDecomposition` and finite quadratic-module classification (the carriers used by IntegralLattices milestones 1G/1H) supply the pointed arithmetic side. FiniteQuadraticModuleWittTheory constructs their arithmetic Witt quotient and metric-group dictionary. Section 3.2 here constructs the categorical homomorphism and Ising comparisons, not another quotient or quadratic-module classification.

### From FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres and TensorGroupActionsAndEquivariantization

FiniteTensorAndExactModuleCategories §§0.4–0.5 supplies finite Deligne products and FP dimension. TensorMoritaAndCentres §§0.1, 2.1–2.2 and 3.1–3.3 supplies balanced tensor products, Morita and centre reconstruction. TensorGroupActionsAndEquivariantization §§0.3, 2.1–2.2 and 3.1–3.2 supplies the complex local-module convention, de-equivariantization, its G-grading (faithful when the original braided category is nondegenerate) and the action of G on the neutral component, whose image is the Γ retained in §4.1. §0.1 here generalizes the local-module construction to algebraically closed characteristic-zero fields without importing extra Frobenius data as a hypothesis.

### From ConcreteFusionCategories, BraidedFusionAndModularData, PivotalSpherical and TannakianCategories

ConcreteFusionCategories §§2.1–2.2 and 3.1–3.2 supplies metric pointed examples and the Ising fusion category TY(ℤ/2,χ,τ), but not its braidings or central charge. BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1 and 4.1–4.2 supplies centralizers, centre nondegeneracy, twists and Gauss data. PivotalSpherical §6.3 supplies canonical positive structures only in the complex comparison; the algebraic Ising Witt relation is proved separately. TannakianCategories §4.4 supplies Tannakian recognition for the core.

### From FusionArithmeticAndLifting and BasedRingsAndFusionGradings

FusionArithmeticAndLifting §§0.1–0.3 supply actual extension/Morita witnesses, closure of weakly group-theoretical categories and finite field descent. BasedRingsAndFusionGradings §3.3 supplies the square-class/adjoint integrality input. Section 4.3 here owns the weak-anisotropic and core classification, not the arithmetic closure theorem.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §8.27.1 and §8.27.3, with §§8.8 and 8.23 as construction inputs.
- Davydov, Müger, Nikshych and Ostrik, [The Witt group of non-degenerate braided fusion categories](https://arxiv.org/html/1009.2117), Journal für die reine und angewandte Mathematik 677 (2013), especially §§3–5 and Theorem 5.13.
- Drinfeld, Gelaki, Nikshych and Ostrik, [On braided fusion categories I](https://arxiv.org/html/0906.0620), Selecta Mathematica 16 (2010), §5 for cores and their symmetry images, Example 6.9 for the centre identity, Theorem 6.16 and Corollary 6.18 in §6.3 for central-charge invariance under the core construction, and Appendix B for Ising braidings and central charge.

- Davydov, Nikshych and Ostrik, [On the structure of the Witt group of braided fusion categories](https://arxiv.org/html/1109.5558), Selecta Mathematica 19 (2013), §3.2.

- Natale, [The core of a weakly group-theoretical braided fusion category](https://arxiv.org/abs/1704.03523), arXiv v1, Theorem 1.1 and Theorems 4.1–4.2.
- Natale, [Faithful simple objects, orders and gradings of fusion categories](https://arxiv.org/abs/1110.1686), Algebraic & Geometric Topology 13 (2013), Theorem 5.5.
- Green and Nikshych, [On the braid group representations coming from weakly group-theoretical fusion categories](https://arxiv.org/abs/1911.02633), arXiv v1, Proposition 3.10.
