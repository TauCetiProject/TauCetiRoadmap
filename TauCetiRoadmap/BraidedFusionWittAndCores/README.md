# Roadmap: Witt equivalence and cores of braided fusion categories

**Summary.** This roadmap constructs the Witt group of nondegenerate braided fusion categories over an algebraically closed field of characteristic zero. It proves the local-module and centre characterization of Witt equivalence, existence and uniqueness of a completely anisotropic representative, and the metric-group comparison for pointed categories. It also constructs the core of a braided fusion category from a maximal Tannakian subcategory and proves its independence with the induced symmetry image retained.

TensorGroupActionsAndEquivariantization supplies local modules and de-equivariantization. TensorMoritaAndCentres supplies centres and actual Morita witnesses. BraidedFusionAndModularData supplies nondegeneracy and centralizer dimensions. ConcreteFusionCategories supplies metric pointed and Ising models. Layers 0–1 develop étale algebras and local modules; Layer 2 constructs the Witt group; Layer 3 gives representatives and examples; Layer 4 constructs cores.

## Conventions

- k is algebraically closed of characteristic zero. Nondegeneracy means the Müger centre is Vec_k; pivotality or a chosen ribbon structure is not implicit.
- An étale algebra is commutative and separable. Connected means Hom(𝟙,A)≅k. Separability includes an A-bimodule section of multiplication and is not replaced by semisimplicity of the underlying object.
- Right A-modules and their local subcategory use the actual relative tensor product. The braiding on all modules is not assumed.
- C^rev has the same tensor category and inverse reversed braiding. Witt equivalence uses braided equivalences and actual Drinfeld centres, not equality of S/T matrices.
- In a nondegenerate C a Lagrangian algebra is a connected étale algebra A with FPdim(A)²=FPdim(C), equivalently C_A^loc≃Vec_k once §1.1 is proved.
- Completely anisotropic means there is no nontrivial connected étale algebra. Weak anisotropy of cores is specified with the acting symmetry group; it is a different condition.
- Gauss-sum assertions carry their spherical/ribbon and positivity hypotheses explicitly.

## Layer 0: étale algebra theory

### 0.1 Connected étale algebras and modules

Construct algebra maps, bimodule sections, connected components, finite module categories and the dimension/corner comparisons for connected étale algebras in braided fusion categories. Prove module semisimplicity from separability. Construct the right-module tensor category, its rigid duals, free-module central functor and forgetful adjoints without assuming A transparent.

Source: EGNO §8.8; DMNO étale algebras. The cited papers supply the detailed targets.

*Needs:* Mathlib algebra-object and separability APIs; TensorMoritaAndCentres §0.1; TensorGroupActionsAndEquivariantization §0.3 for locality and the balanced-product construction.

### 0.2 Étale algebras in Deligne products

Classify connected étale algebras in C⊠D by their intersections with C and D, their local-module data and the braided matching of the remaining fusion subcategories. Construct the algebra from this data and prove both inverse comparisons on algebra isomorphism classes. Prove the special case for completely anisotropic factors, including the graph algebra of a braided equivalence. State the matching with the reversed braiding explicitly.

Source: EGNO §8.27.1; DMNO algebras in Deligne products. The cited papers supply the detailed targets.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §0.4; TensorGroupActionsAndEquivariantization §0.3.

## Layer 1: local modules and centres

### 1.1 Nondegeneracy and dimension

For nondegenerate C and connected étale A prove that C_A^loc is braided fusion and nondegenerate, and
FPdim(C_A^loc)=FPdim(C)/FPdim(A)².
Construct the inherited structures and all dimension comparisons, including FPdim(C_A)=FPdim(C)/FPdim(A). Extend the local-module construction from its complex supplier to the stated algebraically closed characteristic-zero field; the separability proof does not require a positive dimension or an additional chosen Frobenius form.

Source: EGNO §8.27.1; DMNO local modules. The cited papers supply the detailed targets.

*Needs:* §0.1; TensorGroupActionsAndEquivariantization §0.3; FiniteTensorAndExactModuleCategories §0.5; BraidedFusionAndModularData §§0.1, 1.2, 4.2.

### 1.2 Centre decomposition and Lagrangian algebras

Construct the braided equivalence
Z(C_A)≃C⊠(C_A^loc)^rev.
Prove that C is a fusion centre iff it contains a Lagrangian algebra, and that for the canonical algebra in a centre the reconstructed module category gives the stated centre equivalence. Keep this criterion distinct from the pointed-centre/Lagrangian-subcategory criterion. Give units, tensorators, half-braidings and the algebra comparison.

Source: EGNO §8.27.1; DMNO centre decomposition. The cited papers supply the detailed targets.

*Needs:* §1.1; TensorMoritaAndCentres §§3.1–3.3; BraidedFusionAndModularData §§0.2, 1.2, 2.3.

## Layer 2: the Witt group

### 2.1 Equivalence and operations

Define C∼D by existence of a fusion category A and a braided equivalence C⊠D^rev≃Z(A). Prove reflexivity, symmetry and transitivity with constructed witnesses. Prove equivalence with having braided equivalent local-module categories for connected étale algebras in C and D. Form the quotient, prove tensor-product well-definedness, associativity, commutativity, unit Vec and inverse C^rev. Supply the centre-of-product comparison and the group laws on the actual witnesses.

Source: EGNO §8.27.1; DMNO Witt equivalence. The cited papers supply the detailed targets.

*Needs:* §§0.2, 1.1–1.2; TensorMoritaAndCentres §§2.1–2.2, 3.1–3.2.

### 2.2 Witt reduction by étale algebras

Prove [C]=[C_A^loc], invariance under braided equivalence, and triviality of the class exactly for fusion centres. Prove dimension bounds FPdim(A)²≤FPdim(C) and compatibility with products and iterated condensation. Construct the iterated algebra and prove that its local modules agree with successive local modules.

Source: EGNO §8.27.1; DMNO Witt reduction. The cited papers supply the detailed targets.

*Needs:* §§1.1–1.2, 2.1.

## Layer 3: anisotropic representatives and examples

### 3.1 Existence and uniqueness

Choose a connected étale algebra of maximal FP dimension, proving existence by the finite possible multiplicity vectors under the dimension bound. Prove its local-module category is completely anisotropic. Use the product-algebra classification to prove that two completely anisotropic Witt-equivalent categories are braided equivalent. Establish the corresponding uniqueness on isomorphism classes, not uniqueness of a chosen algebra object.

Source: EGNO §8.27.1; DMNO completely anisotropic representatives. The cited papers supply the detailed targets.

*Needs:* §§0.2, 2.1–2.2; finite simple families and positive FP dimensions.

### 3.2 Pointed Witt classes and Ising examples

Compare the pointed Witt subgroup with nondegenerate metric finite abelian groups modulo metabolic forms. Construct orthogonal sums, inverses, isotropic reduction and the injective metric-group-to-category comparison. Prove prime-primary decomposition and compute the odd-prime pieces and the 2-primary piece with explicit forms and relations. Construct the needed Ising braidings and their positive spherical structures. For Ising categories construct the pointed representative of the square of the Witt class and prove its exact order 16, using the positive spherical Gauss sum as the lower-order obstruction.

Source: EGNO §8.27.1; DMNO pointed and Ising examples. The cited papers supply the detailed targets.

*Needs:* §§2.1–2.2, 3.1; ConcreteFusionCategories §§2.1–2.2, 3.1–3.2; BraidedFusionAndModularData §§3.1, 4.1; PivotalSpherical §6.3. The quadratic-form classification and its categorical adapters are constructed here.

## Layer 4: braided cores

### 4.1 Maximal Tannakian subcategories and the core

For a braided fusion C choose a maximal Tannakian subcategory E≃Rep(G), prove existence using finite simple subsets, and construct its de-equivariantization with the braided G-crossed structure. Define the core as the neutral component and identify it with (E′)_G. Retain the action of G and its image Γ in braided autoequivalence classes. Construct the centralizer, neutral-component and equivariantization comparisons.

Source: EGNO §8.27.3; DGNO cores. The cited papers supply the detailed targets.

*Needs:* BraidedFusionAndModularData §§0.1, 4.2; TannakianCategories §4.4; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2.

### 4.2 Independence and anisotropy

Prove that choices of maximal E yield braided equivalent cores with conjugate identified symmetry images Γ. Construct the comparison through intersections and the relevant de-equivariantization functors. Prove that the core has no nontrivial Γ-stable Tannakian subcategory and deduce the weak-anisotropy statement invariant under all braided autoequivalences. Prove
FPdim(Core_E(C))=FPdim(E′)/|G|=FPdim(C)FPdim(E∩C′)/|G|².
Prove that the core is nondegenerate iff the Müger centre C′ is Tannakian, and in particular that a nondegenerate C has nondegenerate core. Keep this condition distinct from complete anisotropy.

Source: EGNO §8.27.3; DGNO Theorem 5.9, Proposition 5.14, Corollary 5.15 and §5.5.2. The cited papers supply the detailed targets.

*Needs:* §4.1; §§0.2, 1.1; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2.

## Scope and ownership

This roadmap owns categorical Witt equivalence, anisotropic representatives, pointed Witt comparisons and braided cores. FusionArithmeticAndLifting owns group-theoretical recognition. FusionExtensionsAndBrauerPicard owns Brauer–Picard and G-extension obstruction theory. Physical anyon models and general braid-image finiteness conjectures are outside these targets.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.

## Exact supplier contracts

### From modules, actions and centres

Use actual local right modules, balanced tensor products, coherent finite-group actions, centralizers and centre reconstruction. §§0.1 and 1.1 supply the separability and general-field refinements rather than inheriting the more restrictive Frobenius hypotheses of the complex local-module example.

### From concrete fusion and modular data

Use metric pointed categories, Ising constructions and positive spherical Gauss sums under their real hypotheses. §3.2 constructs the quadratic-form quotient and the explicit Witt relations.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §8.27.1 and §8.27.3, with §§8.8 and 8.23 as construction inputs.
- Davydov, Müger, Nikshych and Ostrik, [The Witt group of non-degenerate braided fusion categories](https://arxiv.org/html/1009.2117), Journal für die reine und angewandte Mathematik 677 (2013), especially §§3–5 and Theorem 5.13.
- Drinfeld, Gelaki, Nikshych and Ostrik, [On braided fusion categories I](https://arxiv.org/html/0906.0620), Selecta Mathematica 16 (2010), §5 for cores and their symmetry images.
