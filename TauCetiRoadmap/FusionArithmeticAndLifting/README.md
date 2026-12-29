# Roadmap: fusion-category arithmetic and lifting

**Summary.** This roadmap develops arithmetic structure and classification for fusion categories over algebraically closed fields. In characteristic zero it proves closure properties and recognition of group-theoretical, weakly group-theoretical and solvable categories, nilpotence at prime-power Frobenius–Perron dimension, and the categorical Burnside theorem at dimension pʳqˢ. In characteristic p it constructs and uniquely compares Witt-vector lifts of fusion categories with nonzero global dimension. The lifting theorem is not asserted for every fusion category in positive characteristic.

BasedRingsAndFusionGradings supplies the dimension arithmetic and universal grading. TensorMoritaAndCentres supplies actual Morita witnesses and centre transport. TensorGroupActionsAndEquivariantization supplies equivariantization and de-equivariantization. BraidedFusionAndModularData supplies centralizers and their dimension comparisons. OcneanuRigidity supplies deformation vanishing and coordinate models. Layers 0–2 develop characteristic-zero structure and classification; Layers 3–4 construct lifting and its Hopf consequences.

## Conventions

- Layers 0–2 work over algebraically closed k of characteristic zero. A fusion category is finite, split semisimple, rigid, k-linear and has simple unit. Its FP dimension is the sum of squared simple FP dimensions.
- A G-extension has a specified faithful finite-group grading and specified tensor equivalence of its neutral component with the base category. Equivariantization includes the coherent action data.
- Nilpotence refers to the upper central series. Cyclic nilpotence is a finite extension tower with cyclic groups of prime order. Group-theoretical means Morita equivalent to a pointed fusion category; weakly group-theoretical means Morita equivalent to a nilpotent fusion category; solvable means Morita equivalent to a cyclically nilpotent fusion category.
- A Lagrangian subcategory is Tannakian and equals its centralizer in a nondegenerate braided fusion category. A Lagrangian algebra is connected étale with FPdim(A)²=FPdim(C). Symmetry and self-centralization alone do not imply the Tannakian condition.
- For lifting, k is algebraically closed of characteristic p>0, O=W(k), K=Frac(O) and K̄ is an algebraic closure. A lift retains free finite-rank Hom modules and the identified special fibre. Uniqueness compares these marked lifts by O-linear tensor equivalences, up to the natural isomorphisms stated in §3.3.
- Global dimension in k, FP dimension as an algebraic real number and integer ring dimension are kept distinct.

## Layer 0: extension and Morita structure

### 0.1 Dimension and grading comparisons

Transport the based-ring dimension, integrality, square-class grading and upper central series to actual fusion categories. Prove invariance under tensor equivalence and compatibility of the specified categorical grading with its simple basis. Define extension towers and prove dimension multiplication at every faithful stage.

Source: EGNO §§3.5–3.6, 4.14 and 9.6. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* BasedRingsAndFusionGradings §§0.2, 1.2, 3.1–3.3; existing categorical universal grading.

### 0.2 Classes and closure

Use the group-theoretical predicate and its pointed Morita characterization from ConcreteFusionCategories §4.1. Construct pointed, nilpotent, cyclically nilpotent, weakly group-theoretical and solvable predicates using actual categories, extension towers and Morita witnesses. Prove tensor/Morita invariance and the implications solvable⇒weakly group-theoretical and group-theoretical⇒weakly group-theoretical. Prove that weakly group-theoretical categories are closed under extensions and equivariantizations by arbitrary finite groups, and solvable categories under these operations by finite solvable groups. Prove that group-theoretical, weakly group-theoretical and solvable categories are closed under tensor products, opposites, centres, fusion subcategories and dominant tensor images. Construct the transported Morita witnesses and extension towers. No arbitrary-group extension closure is asserted for group-theoreticalness or solvability.

Source: EGNO §§9.7–9.8. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; ConcreteFusionCategories §4.1; TensorMoritaAndCentres §§2.1–2.2, 3.1–3.2; TensorGroupActionsAndEquivariantization §§1.1–1.3; FusionExtensionsAndBrauerPicard §2.1.

### 0.3 Weak integrality and categorical divisibility

Prove that weakly group-theoretical categories are weakly integral and satisfy the strong Frobenius property: for each indecomposable semisimple module category, normalize its simple dimension vector by Σ_a dim(M_a)²=FPdim(C), and prove FPdim(C)/dim(M_a) is an algebraic integer. Prove integrality and dimension-divisibility statements used by the later prime-power and Burnside arguments. Relate the square-class neutral component to the integrality of the whole category.

Construct a field of definition generated by the finite tensor/braiding coefficients and its embedding into ℂ. Prove preservation and descent of finite simple families, FP dimensions, tensor-equivalence witnesses and symmetric/Tannakian recognition used in Layers 0–2. Positivity is asserted over ℂ; use the weak-integrality-to-pseudo-unitarity target of BraidedFusionAndModularData §4.2 there.

Source: EGNO Remark 9.8.2 for weak integrality; Etingof–Nikshych–Ostrik, Weakly group-theoretical and solvable fusion categories, Definition 1.4, Theorem 1.5 and §6 for the normalized strong Frobenius property.

*Needs:* §§0.1–0.2; BasedRingsAndFusionGradings §§2.1, 3.3, 4.1–4.2; FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1–2.2; BraidedFusionAndModularData §4.2.

### 0.4 Nilpotent module-square divisibility

For a nilpotent fusion category C over algebraically closed characteristic-zero k, identify every finite indecomposable semisimple module category's Grothendieck module with the actual based module, including the dual-adjoint transpose law. Apply BasedRingsAndFusionGradings 3.5–3.6 to prove (Σ_j m_j²)/m_a² is a positive integer for its FP dimension ray. With the normalization Σ_j m_j²=FPdim(C), state FPdim(C)/m_a²∈ℤ₊; no canonical unnormalized module dimensions are chosen. This is the nilpotent square-ratio theorem, distinct from 0.3's normalized algebraic-integer ratio FPdim(C)/m_a for weakly group-theoretical categories.

For every simple X prove FPdim(C_ad)/FPdim(X)²∈ℤ₊ by the actual universal-component application. Specify “divides” through this positive integer ratio; do not use an integer-divisibility predicate on an untyped real FP dimension. Derive integer squared simple dimensions from the finite grading tower and algebraic integrality. For C=Rep(G) with G finite nilpotent identify C_ad=Rep(G/Z(G)) and recover χ(1)²∣[G:Z(G)], with the actual group representation and Grothendieck comparisons. Include Vec and the class-one pointed cases. No braided structure or fibre functor is an input to the general categorical theorem.

Source: [GN] Theorem 5.2, Corollary 5.3 and Remark 5.4(1), arXiv:math/0610726v1, printed pp. 12–13; EGNO §4.14 supplies the nilpotence convention.

*Needs:* §0.1; BasedRingsAndFusionGradings §§0.2, 1.2, 2.1, 3.1–3.2, 3.5–3.6; FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1; Mathlib representation kernels, group centres and positive integer divisibility.

**Checks.** Ising has adjoint dimension two and ratios 2,2,1. For the dihedral group of order eight, its centre has order two and irreducible dimensions 1,1,1,1,2; the last squared degree is four, equal to the centre index. These are dimension controls, not categorification or nilpotence proofs.

## Layer 1: group-theoretical recognition

### 1.1 Pointed centres and Lagrangian subcategories

For nondegenerate braided C prove that C is braided equivalent to the centre of a pointed fusion category iff C contains a Lagrangian subcategory. Construct the subcategory and the pointed module/Morita witness in both directions. For integral fusion C prove the recognition criterion that Z(C) contains D=D′ with FPdim(D)=FPdim(C), and derive group-theoreticalness. Identify the relation with the general Lagrangian-algebra centre criterion.

Source: EGNO Proposition 9.13.5 and Proposition 9.13.8. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1–0.2; TensorMoritaAndCentres §§3.1–3.3; BraidedFusionAndModularData §§0.1, 1.2, 2.3; ConcreteFusionCategories §§0.1–0.2, 1.1–1.3; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2.

**Check.** In Z(Ising) the four pointed simples form a symmetric self-centralizing subcategory of FP dimension 4 that is not Tannakian. A simple of FP dimension √2 excludes this centre from being the centre of a pointed category.

### 1.2 Symmetric-subcategory reduction

For an integral braided fusion category with symmetric K and (K′)_ad⊆K, prove group-theoreticalness. Give the centralizer grading, the Tannakian/super distinction and the equivariantization/de-equivariantization construction used for the Morita witness. Prove that for maximal symmetric K in a nilpotent braided category one has (K′)_ad⊆K and deduce that integral nilpotent braided categories are group-theoretical.

Source: EGNO Proposition 9.14.12 and Theorem 9.14.14. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1; BraidedFusionAndModularData §§0.1, 0.3, 1.2, 4.2; TannakianCategories §4.4; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2.

## Layer 2: prime-power and Burnside theorems

### 2.1 Prime-power nilpotence and small dimension

For FPdim(C)=pⁿ, n≥1, prove existence of a faithful C_p grading and deduce nilpotence by induction. Classify FPdim(C)=p as Vec_(C_p)^ω. For FPdim(C)=p² prove pointedness unless p=2 and C is an Ising category; include the actual tensor-equivalence classification from the pointed and Tambara–Yamagami models. Deduce that integral prime-power fusion categories are group-theoretical, using the centre and symmetric-subcategory arguments.

Source: EGNO Proposition 9.14.1 and Corollaries 9.14.3–9.14.5; Proposition 9.14.9 and Corollary 9.14.16.

*Needs:* §§0.1–0.3, 1.1–1.2; BasedRingsAndFusionGradings §3.3; ConcreteFusionCategories §§0.1–0.2, 3.1–3.2; BraidedFusionAndModularData §§0.3, 4.2.

**Check.** Ising has FP dimension 4 and is nonpointed and nonintegral. A prime-power dimension does not imply that the category itself is pointed.

### 2.2 Centralizer and super reductions for Burnside

Prove the projective-centralization dimension/character estimates used by the prime-power simple-object argument. For integral nondegenerate braided categories with a noninvertible simple object of prime-power dimension, construct a nontrivial symmetric subcategory. For slightly degenerate categories prove the free action of the central fermion on simple classes, the pointed product decomposition and the odd-dimensional-simple reduction. With an odd-prime-power simple object prove existence of a nontrivial Tannakian subcategory. Construct the reduction for nondegenerate integral dimension pᵃqᵇ.

The character estimates use the algebraic integrality of the modular fusion-character values S_XY/d_X and S_XY/d_Y and the orthogonality of S-matrix columns. BraidedFusionAndModularData §§1.1, 2.1–2.2 supply these identities, and its §4.2 supplies the projective-centralization-or-zero dichotomy; no formal-codegree or general cyclotomic-character theorem is used in this reduction.

Source: EGNO Propositions and corollaries in §9.15 preceding Theorem 9.15.9. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.3, 1.2; BraidedFusionAndModularData §§0.3, 1.1–1.2, 2.1–2.2, 4.2; PivotalSpherical §§6.3, 6.9 for the structure on a pseudo-unitary category and nonvanishing; TannakianCategories §4.4; `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` for finite-group Burnside.

### 2.3 The categorical Burnside theorem

For any fusion category with FPdim(C)=pʳqˢ, primes p,q and nonnegative r,s, prove solvability. Give the induction through its centre, the Tannakian reduction, de-equivariantization and the recovery of a cyclic-prime extension/equivariantization tower up to Morita equivalence. Cover the zero-exponent and Vec cases. The input category is not assumed braided, integral or to have a fibre functor.

Source: EGNO Theorem 9.15.9. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1–0.3, 2.2; TensorMoritaAndCentres §§2.2, 3.1–3.2; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2; `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow`.

### 2.4 Prime-dimensional Hopf and quasi-Hopf consequences

Prove that every Hopf algebra of prime vector-space dimension over algebraically closed characteristic-zero k is isomorphic to k[C_p]. Establish semisimplicity first, using the distinguished-character/S⁴ and antipode-trace argument; the fusion-category classification alone does not prove this first step. Prove the sub-Hopf freeness and group-like-order divisibility inputs from the regular projective-module comparison. For a semisimple quasi-Hopf algebra of dimension p construct its twist equivalence with the cyclic group algebra carrying the corresponding associator. Classify semisimple Hopf algebras of dimension p² as group algebras of C_(p²) or C_p×C_p, including the fibre-functor and pointed-category comparisons.

The prototype `nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` states the ordinary Hopf case as existence of an equivalence, with no canonical choice.

Source: [EGNO] Corollaries 9.14.6–9.14.7 and 9.14.10; Zhu, Hopf algebras of prime dimension (1994).

*Needs:* §2.1; DistinguishedObjectsAndQuasiHopfIntegrals §§2.1–2.3, 3.2, 4.2; FiniteTensorAndExactModuleCategories §0.5; ConcreteFusionCategories §§0.1–0.2, 3.3; QuasiHopfAlgebrasAndTwists §§1.2, 2.1.

### 2.5 Rank-two categorifications

For a rank-two fusion ring with basis 1,X and X²=1+nX, n≥0, classify its characteristic-zero fusion-category categorifications. Prove n is zero or one using the actual tensor-category constraints. For n=0 construct the two pointed cyclic categories; for n=1 construct the Fibonacci and Yang–Lee categories and prove exhaustion up to tensor equivalence. Give their F-symbol solutions, inverse matrices, gauge equivalences, duality and spherical/trace comparisons. Abstract quadratic Perron eigenvalues alone do not rule out n≥2.

Construct the rank-two centre comparison and the induced braiding and ribbon structure, then prove modularity when n>0, as in Ostrik §§2.1–2.2. For the obstruction use BraidedFusionAndModularData §3.3's Gauss-product identity and §4.1's finite-order twist theorem: with d²=1+nd, the Gauss sums give θ+θ⁻¹=−nd. After the field comparison of §0.3, the positive quadratic conjugate has d>n while |θ+θ⁻¹|≤2, excluding n≥2. This is the modular/Vafa argument of Ostrik Theorem 2.1, not a formal-codegree or general cyclotomic-character argument.

Source: Ostrik, Fusion categories of rank 2, Main Theorem; EGNO §4.10 after Exercise 4.10.7 surveys the obstruction for n>1.

*Needs:* §§0.1, 0.3, 1.1; PresentationsOfMonoidalCategories §§0.1, 1.1–1.3, 3.1–3.3, 5.1–5.3; ConcreteFusionCategories §§0.1–0.2; PivotalSpherical §§6.7–6.9; Mathlib `CategoryTheory.Center` and its forgetful functor; BraidedFusionAndModularData §§1.2, 2.3, 3.3, 4.1; TannakianCategories §4.4 for integrality in the symmetric case.

## Layer 3: Witt lifting

### 3.1 Integral coefficient models and base change

Construct O-linear fusion models with fixed finite simple labels, finite free multiplicity modules, associator matrices and inverses satisfying the pentagon and unit equations. Define their reductions and scalar extensions and the marked comparison with C. Construct gauge equivalences and their natural transformations. Supply complete discrete valuation/Witt-ring properties used in reduction and compatible inverse limits; prove flatness and finite-free Hom base-change statements.

Source: EGNO §9.16. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* Mathlib Witt vectors, discrete valuations, modules and matrices; PresentationsOfMonoidalCategories §§0.1–0.2, 1.1–1.3, 3.1–3.3; OcneanuRigidity §§5.2–5.3, 7.1–7.2 for coherent coordinates.

### 3.2 Existence from vanishing

For fusion C in characteristic p with global dimension nonzero in k, lift through O/pⁿ inductively. Define the obstruction cocycle and prove it is killed by the cited Davydov–Yetter vanishing. Lift normalized tensor data, their inverses and units, prove compatibility of successive lifts and pass to the complete limit. Prove that the resulting generic fibre is fusion and has the required special fibre. Include braided and ribbon data when C carries them, proving the relevant obstruction comparisons instead of assuming a lift of the bare tensor category automatically preserves them.

Source: Etingof–Nikshych–Ostrik, On fusion categories, Theorem 9.3 and Corollary 9.4; EGNO Theorem 9.16.1 reports category lifting.

*Needs:* §3.1; OcneanuRigidity §§3.1–3.4, 4.1–4.3, 5.4–5.7 for deformation complexes and vanishing; finite-free base change.

### 3.3 Uniqueness and functor lifting

Prove uniqueness of marked tensor lifts up to O-linear tensor equivalence and specify the reduction comparison by a monoidal natural isomorphism. For strong monoidal functors and tensor equivalences between separable fusion categories, construct compatible lifts with given special-fibre data and prove the corresponding uniqueness statements modulo their gauge and natural-isomorphism equivalences. Prove compatibility with composition, Deligne products, centres and duality. Specify the braided/ribbon versions on the lifted structures from §3.2.

Prove faithfulness of category lifting: if the characteristic-zero lifts of two separable fusion categories over k are tensor equivalent, then the original categories are tensor equivalent, with braided/symmetric versions (Etingof Theorem 4.1). For separable multifusion C₁,C₂,D over k and tensor functors F_i:C_i→D, prove that every tensor functor F:Ĉ₁→Ĉ₂ with F̂₂∘F≅F̂₁ is isomorphic to F̂₀ for a tensor functor F₀:C₁→C₂ with F₂∘F₀≅F₁ (Theorem 5.4). In the other orientation take tensor functors F_i:D→C_i with F₁ surjective: every tensor functor F:Ĉ₁→Ĉ₂ with F∘F̂₁≅F̂₂ is isomorphic to F̂₀ for a tensor functor F₀ with F₀∘F₁≅F₂ (Theorem 5.5). These are the precise faithfulness results used here; arbitrary lifted tensor functors are not declared integral without those hypotheses.

Source: Etingof–Nikshych–Ostrik, On fusion categories, Theorem 9.3 and Corollary 9.4 for category/functor lifting; Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories, Theorem 4.1 and Theorems 5.4–5.5 for category faithfulness and the specified factorization descent. Its corrected reductive-group argument is a target here.

*Needs:* §§3.1–3.2; OcneanuRigidity §§4.1–4.3, 6.1–6.6 for relative deformation and equivalence models; TensorMoritaAndCentres §§3.1–3.2 for centre comparison.

## Layer 4: Hopf consequences

### 4.1 Semisimple and cosemisimple Hopf algebras

For a finite-dimensional semisimple and cosemisimple Hopf algebra over any field prove S²=id and dim_k(H)≠0 in k. First prove the normalized integral identity for Tr(S²) and identify the categorical global dimension, obtaining its nonvanishing from both algebra hypotheses. In positive characteristic lift its representation category together with its fibre functor, reconstruct the lifted Hopf algebra and descend the characteristic-zero conclusion. Construct the fibre-functor obstruction and comparison needed by this route and retain both semisimplicity and cosemisimplicity. Prove scalar-extension and descent to arbitrary k.

The ordinary Hopf prototype is `etingofGelaki`.

Source: EGNO Theorem 9.16.2. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§3.2–3.3; NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4 for finite reconstruction; HopfologicalAlgebra §§1.1–1.4; DistinguishedObjectsAndQuasiHopfIntegrals §§2.3, 4.2 for trace/semisimplicity comparison.

**Check.** The positive-characteristic group algebra with p dividing the group order is excluded by semisimplicity. Nonzero integer dimension is not enough: its image in k is the relevant scalar.

## Scope and ownership

This roadmap owns characteristic-zero arithmetic/closure and the stated recognition/classification theorems, Witt lifting and its Hopf comparison. FusionExtensionsAndBrauerPicard owns obstruction classification of G-extensions. ConcreteFusionCategories owns coordinate constructions. OcneanuRigidity owns the deformation complexes and vanishing. Modular congruence, Galois actions and quantum-group constructions retain their existing ownership.


## Exact supplier contracts

### From BasedRingsAndFusionGradings

§§0.2, 1.2, 2.1, 3.1–3.3, 3.5–3.6 and 4.1–4.2 supply positive characters, normalized module rays, faithful/universal/square-class gradings, nilpotent based-module square ratios and character theory. Here the abstract dimension results are applied only with the specified categorification and field descent.

### From TensorMoritaAndCentres, TensorGroupActionsAndEquivariantization and FusionExtensionsAndBrauerPicard

TensorMoritaAndCentres §§2.1–2.2 and 3.1–3.3 supplies Morita witnesses and centre transport. TensorGroupActionsAndEquivariantization §§1.1–1.3, 2.1–2.2 and 3.2 supplies coherent actions, equivariantization and de-equivariantization. FusionExtensionsAndBrauerPicard §2.1 supplies extension data. These furnish the extension towers; arithmetic closure/recovery is proved here.

### From ConcreteFusionCategories, BraidedFusionAndModularData, PivotalSpherical and TannakianCategories

ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 3.1–3.3 and 4.1 supplies pointed/Ising examples and the group-theoretical predicate. BraidedFusionAndModularData §§0.1, 0.3, 1.1–1.2, 2.1–2.3, 3.3, 4.1–4.2 supplies centralizers, S-matrix orthogonality, the Gauss-sum product, finite-order twists and the projective-centralization-or-zero dichotomy. PivotalSpherical §§6.3 and 6.7–6.9 supplies canonical structures once pseudo-unitarity is proved and the required nonvanishing. TannakianCategories §4.4 supplies Tannakian/super reductions; a symmetric self-centralizer alone is not Lagrangian.

### From FiniteTensorAndExactModuleCategories, DistinguishedObjectsAndQuasiHopfIntegrals and QuasiHopfAlgebrasAndTwists

FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2 and 2.1–2.2 supplies finite simple families and exact module categories. DistinguishedObjectsAndQuasiHopfIntegrals §§2.1–2.3, 3.2 and 4.2 supplies Frobenius, integral, Radford and semisimplicity comparisons. QuasiHopfAlgebrasAndTwists §§1.2 and 2.1 supplies quasi-Hopf representation/twist conventions.

### From PresentationsOfMonoidalCategories and OcneanuRigidity

PresentationsOfMonoidalCategories §§0.1–0.2, 1.1–1.3, 3.1–3.3 and 5.1–5.3 supplies normalized coherent coordinates. OcneanuRigidity §§3.1–3.4, 4.1–4.3, 5.2–5.7, 6.1–6.6 and 7.1–7.2 supplies deformation/relative complexes, nonzero-global-dimension vanishing and equivalence models. §3.2 here constructs obstruction-to-cocycle comparison, completeness and the lift; vanishing alone is not an existence proof.

### From Mathlib, Tau Ceti, NonsymmetricTannakaReconstruction and HopfologicalAlgebra

Use `WittVector`, discrete valuation rings, finite free modules and matrices, and, for §2.5, the Drinfeld centre `CategoryTheory.Center` and its forgetful functor `CategoryTheory.Center.forget`. `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` supplies finite-group Burnside. NonsymmetricTannakaReconstruction §§1.3 and 2.1–2.4, with HopfologicalAlgebra §§1.1–1.4, supplies finite Hopf reconstruction for Layer 4.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §§9.6–9.8 and 9.13–9.16.
- Etingof, Nikshych and Ostrik, On fusion categories, Annals of Mathematics 162 (2005).
- Etingof, Nikshych and Ostrik, Weakly group-theoretical and solvable fusion categories, Advances in Mathematics 226 (2011).
- Etingof and Gelaki, On finite-dimensional semisimple and cosemisimple Hopf algebras in positive characteristic, International Mathematics Research Notices (1998).
- Etingof, [On faithfulness of the lifting for Hopf algebras and fusion categories](https://arxiv.org/html/1704.07855), Algebra & Number Theory 12 (2018), §§3–5.
- Ostrik, Fusion categories of rank 2, Mathematical Research Letters 10 (2003), 177–183; Main Theorem, Theorem 2.1 and §§2.1–2.5, arXiv:math/0203255v1.
- Zhu, Hopf algebras of prime dimension, International Mathematics Research Notices (1994).

- [GN] S. Gelaki and D. Nikshych, *Nilpotent fusion categories*, arXiv:math/0610726v1, §5, for the based-module and nilpotent square-divisibility results, with explicit normalization and transpose-law hypotheses.
