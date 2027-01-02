# Roadmap: finite-group double subcategories and prime factors

**Summary.** Fusion subcategories of a finite-group twisted double are classified by triples (K,H,B): two normal subgroups which centralize each other, and an invariant twisted bicharacter between them. The category consists of bundles supported on K on which H acts by the prescribed scalars. Its dimension is |K|[G:H], its centralizer exchanges K,H and inverts the transposed pairing, and its nondegeneracy is equivalent to KH=G and a nonsingular symmetric pairing on K∩H. This roadmap constructs the actual subcategories and inverse classification, their lattice, symmetric/isotropic/Lagrangian criteria, prime-factor test and Gauss sums.

QuasiHopfAlgebrasAndTwists supplies the twisted-double carrier and complete projective simple family. BraidedFusionAndModularData supplies categorical centralizers, the double-centralizer theorem and their dimension comparison. InductionRestriction supplies projective representations and the invariant scalar-block induction and trace refinements of its §§7.9–7.10. ConcreteFusionCategories and TensorMoritaAndCentres supply pointed categories and Morita witnesses for the final group-theoretical interpretation.

Layer 0 fixes the source/native conventions and scalar-action tools. Layer 1 constructs triples and the inverse classification. Layer 2 gives the lattice and transparent centre. Layer 3 gives nondegeneracy, isotropy and Gauss sums. Layer 4 constructs prime examples and ordinary Hopf quotient comparisons. Layer 5 constructs the pointed de-equivariantization and its group-theoretical interpretation. Layer 6 constructs the ordinary upper/lower central series and exact nilpotency class. Work over ℂ with finite groups and normalized unitary 3-cocycles throughout; no arbitrary characteristic or infinite-group classification is asserted.

## Conventions

Use the native finite-group, subgroup, representation, twisted group-algebra and finite-category carriers. A fusion subcategory is full and replete, closed under sums, summands, tensor and duals, and contains the unit. Classify embedded subcategories, not abstract tensor-equivalence classes. In particular different triples may specify abstractly equivalent categories.

Write Ω for the native positive associator, and κ=Ω⁻¹ for the source double parameter. Set

β_a(x,y)=κ(a,x,y)κ(x,y,(xy)⁻¹a(xy))/κ(x,x⁻¹ax,y).

This is exactly the supplier's transgression with parameter κ; it is a 2-cocycle only on C_G(a), while globally β_a(x,y)β_a(xy,z)=β_a(x,yz)β_(x⁻¹ax)(y,z). A left β-projective action has ρ(x)ρ(y)=β(x,y)ρ(xy). Do not replace a projective character by an ordinary one or a twisted-conjugation invariant line by an ordinarily invariant function.

Use the source-coordinate R_s, ribbon twist θ_s(a,χ)=χ(a)/χ(1), and categorical dimension d(a,χ)=[G:C_G(a)]χ(1). The comparison with the native centre presentation must transport the actual R, quasi-antipode and spherical structure. For the identity-on-source-coordinate inversion adapter the braiding is reversed: R_n=(R_s)₂₁⁻¹, θ_n=θ_s⁻¹. State Gauss sums for the source ribbon convention and compare native τ+ with source τ− under this adapter. Centralization, nondegeneracy and the condition θ=1 are unchanged. A different braided Morita-centre equivalence uses its own explicit relabeling, not this identity adapter.

For normal centralizing K,H, a normalized κ-bicharacter B:K×H→ℂˣ satisfies

B(a,hh′)=β_a(h,h′)⁻¹B(a,h)B(a,h′),
B(aa′,h)=β_h(a,a′)B(a,h)B(a′,h),
B(x⁻¹ax,h)=β_a(x,h)β_a(xh,x⁻¹)β_a(x,x⁻¹)⁻¹B(a,xhx⁻¹).

Specify B(1,h)=B(a,1)=1 and prove these follow from the displayed laws. Its transpose is a κ⁻¹-bicharacter; its inverse transpose is again a κ-bicharacter. On L=K∩H, q(a)=B(a,a) and b(a,c)=B(a,c)B(c,a) give a quadratic function and an ordinary symmetric bicharacter. B itself is generally not an ordinary bicharacter.

## Layer 0: native comparison and scalar-action tools

### 0.1 Source/native double and ribbon comparisons

Identify the source crossed multiplication with QuasiHopfAlgebrasAndTwists' actual transgression after κ=Ω⁻¹, including conjugation direction, units and projective block maps. Construct the source R_s and ribbon structure on that carrier and prove the inversion adapter's R_n, twist and spherical comparisons on homogeneous vectors and regular modules. Compare the ordinary Ω=1 presentation with D(kG), and the two centre models through the specified Morita equivalence. Transport every classification statement through these actual functors; the shared notation D^ω(G) does not establish equality of conventions.
Source: [NNW] §3.1 and §5.1, equations (14), (18), (3) and (4); the explicit native comparison is a target here.
*Needs:* QuasiHopfAlgebrasAndTwists §§4.1–4.3; HopfBraidingAndDoubles §§1.1–1.3, 2.2, 3.1–3.2; PivotalSpherical §§8.1–8.3, 11.5; TensorMoritaAndCentres §3.2.

### 0.2 Scalar restrictions and complete projective blocks

On the supplier's projective simple (a,χ), prove ρ(h)=B(a,h)id for h∈H iff χ(h)=B(a,h)χ(1). Use the fact that ρ(h)/B(a,h) has finite order when B(a,−) has the same multiplier, and that a finite-order complex operator with trace its dimension is the identity. Construct the finite cyclic-order proof, not an unqualified trace criterion for arbitrary matrices. Compare conjugate representatives with the explicit β scalar. Retain complete projective irreducibles and actual scalar-action predicates on bundles so the construction does not depend on choices of class representatives.
Source: [NNW] Lemma 5.1 and equation (25); the scalar-operator formulation is its explicit representation version.
*Needs:* §0.1; QuasiHopfAlgebrasAndTwists §4.3; InductionRestriction §§7.2–7.4; Mathlib finite-order operators, traces and diagonalizability.

### 0.3 Finite scalar normalization and character induction

Transport Ω to a cohomologous finite-root-valued representative by the supplier's finite cochain construction and compare the same projective blocks, B and scalar-action categories. Use the projective scalar-block induction and trace theorems to obtain existence and the sum-of-squares [F:E] for an invariant projective line on a normal E≤F. This does not assert that the line extends to a one-dimensional F-representation. Prove representative/gauge independence of the resulting category and dimension formula. Character computations with roots of unity use the actual finite-order projective lifts, not a fictitious ordinary representation.
Source: [NNW] Lemma 3.9 and Lemma 5.8; finite-root representative transport is supplied by the cited native roadmap.
*Needs:* §§0.1–0.2; QuasiHopfAlgebrasAndTwists §§2.1, 3.2, 4.4; InductionRestriction §§7.9–7.10; CohomologyOfGroups §6.1.

### 0.4 Simple centralization with its β phases

Prove the centralization criterion for simples: their conjugacy classes commute elementwise and, for all x,y∈G,

β_a(x,y⁻¹by)β_a(xy⁻¹by,x⁻¹)β_b(y,x⁻¹ax)β_b(yx⁻¹ax,y⁻¹)χ(xy⁻¹byx⁻¹)χ′(yx⁻¹axy⁻¹)
=β_a(x,x⁻¹)β_b(y,y⁻¹)χ(1)χ′(1).

Derive it from double braiding on the actual projective blocks; prove both directions and its ordinary specialization. Construct categorical centralizers and prove the dimension-saturation lemma in the modular category C=Rep(D^κ(G)): two full semisimple subcategories of C which centralize each other and whose dimensions have product dim(C) are fusion subcategories and are mutual centralizers. Obtain this from the generated fusion subcategories and the double-centralizer theorem with its dimension formula, without assuming tensor closure before proving it. Nondegeneracy of the ambient category is a hypothesis here: for symmetric Rep(ℤ/4) the span of the unit and a faithful character centralizes itself with product dimension 4=dim Rep(ℤ/4) and is not closed under tensor product.
Source: [NNW] Lemma 3.3, Lemma 5.1 and Lemma 2.1; the proof of Lemma 2.1 uses the ambient modularity stated here.
*Needs:* §§0.1–0.3; BraidedFusionAndModularData §§0.1–0.2, 1.2, 4.2; Mathlib finite sums and semisimple subcategories.

## Layer 1: triples and inverse classification

### 1.1 Invariant twisted bicharacters and their API

Construct the triple data on native normal subgroups, the three displayed laws, restriction to subgroup pairs and the inverse-transpose operation. Prove normalization, twisted conjugation transport, the symmetry of invariance, ordinary specialization and the symmetric bicharacter/quadratic identities on K∩H. Derive the required β identities directly from the full 3-cocycle equation, including the auxiliary γ/ν identities in the source; no global ordinary 2-cocycle law is assigned to β_a. `Suggested.lean` states the transgression as `beta`, the three displayed laws together with invariance as `IsInvariantBicharacter`, and the inverse-transpose operation as `isInvariantBicharacter_inverseTranspose`, for a 3-cocycle parameter κ:G→G→G→ℂˣ.

The inverse-transpose signature assumes the full 3-cocycle equation, normalization
`κ(g,1,l)=1`, normality of both subgroups and their elementwise centralization. Normality ensures
that every conjugate of `a∈K` still commutes with `h∈H`, as required when applying the identity
of Lemma 5.6(iii). Its statement on pp. 18–19 gives only commutation of `a` and `h`, but its
proof applies the identities to conjugates; normality and elementwise centralization supply
that requirement here. Commutation of `a` and `h` alone is insufficient.

Source: [NNW] Definition 5.4, Remark 5.5, equations (19) and (20), and Lemma 5.6.
*Needs:* §§0.1–0.3; CohomologyOfGroups §6.1; Mathlib subgroups, units, finite characters and quadratic functions.

### 1.2 The scalar-action subcategory and its dimension

For (K,H,B) construct S(K,H,B) as the full semisimple category of bundles supported on K with scalar H-action B. Identify its simples by a∈K and χ(h)=B(a,h)χ(1). Apply 0.3 to show every a∈K occurs and prove FPdim S=|K|[G:H]. Show S and S(H,K,(Bᵒᵖ)⁻¹) centralize each other by the literal phase formula, then use 0.4's saturation lemma to prove tensor/dual closure and the exact centralizer equality. Construct the actual fully faithful braided inclusion and ribbon restriction, not only a set of simple labels.
Source: [NNW] equation (25), Lemma 5.8, Lemma 5.9 and Lemma 5.10.
*Needs:* §§0.1–0.4, 1.1; PivotalSpherical §§6.2–6.3; Mathlib full subcategories and finite semisimple sums.

### 1.3 Canonical data of an embedded fusion subcategory

For D⊆Rep(D^κ(G)), define K_D as its actual support and H_D as the intersection of kernels of identity-degree representations. Prove normality, D∩Rep(G)=Rep(G/H_D), H_(D′)=K_D, K_(D′)=H_D and elementwise centralization. Prove the scalar pairing is independent of the chosen simple and conjugating element, with

B_D(x⁻¹ax,h)=β_a(x,h)β_a(xh,x⁻¹)β_a(x,x⁻¹)⁻¹χ(xhx⁻¹)/χ(1).

Use the inverse formula from a simple of D′ to establish independence and all three twisted laws. Prove the saturation lemma for another projective simple with the same normalized restriction to H_D. No choice of χ is made before proving the given degree occurs.
Source: [NNW] Proposition 5.2, Lemma 5.3, equations (22) and (23), and the proof of Proposition 5.7.
*Needs:* §§0.2–0.4, 1.1–1.2; BraidedFusionAndModularData §4.2; InductionRestriction §§7.2–7.4; Mathlib normal subgroup intersections and representation kernels.

### 1.4 The inverse classification

Prove D↦(K_D,H_D,B_D) and (K,H,B)↦S(K,H,B) are mutual inverses on embedded replete fusion subcategories. Construct equality/equivalence comparisons for the actual inclusions and prove choice independence. Recover S(G,1,1) as the full double category and S(1,G,1) as Vec. Give Ω=1's ordinary invariant bicharacter classification as the specialization of this construction, with its literal ordinary normalized-character formulas.
Source: [NNW] Theorem 3.12 and Theorem 5.11.
*Needs:* §§1.2–1.3; Mathlib subtype equivalences and full subcategory comparisons.

## Layer 2: the lattice and transparent centre

### 2.1 Inclusion and order

Prove S(K,H,B)⊆S(K′,H′,B′) iff K≤K′, H′≤H and B=B′ on K×H′. Construct the order equivalence with the set of triples under this order, including transitivity, extrema and the actual inclusion functors. Do not quotient triples by group conjugacy: the ambient G is fixed and K,H are already normal.
Source: [NNW] Proposition 4.1 and Proposition 6.1.
*Needs:* §§1.2–1.4; Mathlib orders and full inclusions.

### 2.2 Intersection and product-subgroup pairing

For L=K∩K′ define φ(a)(h)=B(a,h)/B′(a,h) on H∩H′; prove φ is an ordinary group homomorphism into its character group despite the twisted inputs. On ker φ×HH′ define ψ(a,hh′)=β_a(h,h′)⁻¹B(a,h)B′(a,h′). Prove independence of the factorization hh′, all three twisted laws and normalization, with the source's literal cocycle cancellations. Prove S(K,H,B)∩S(K′,H′,B′)=S(ker φ,HH′,ψ) on actual bundles. Do not omit β_a(h,h′)⁻¹ in the twisted case.
Source: [NNW] §6.1's φ/ψ construction and Proposition 6.3; ordinary Proposition 4.2.
*Needs:* §§1.1–1.4, 2.1; Mathlib normal subgroup products, kernels and character groups.

### 2.3 Generated subcategories and join

Construct joins as the fusion subcategory generated by both images. Compute the join by taking centralizers, applying 2.2 to the two inverse-transposed triples, and taking the centralizer again. Prove the ordinary specialization S(KK′,ker φ_(Bᵒᵖ,B′ᵒᵖ),ψᵒᵖ). In the twisted case define every intermediate pairing with its correct cocycle parameter, including that Bᵒᵖ has parameter κ⁻¹; derive the explicit join formula rather than using ψ for κ on inputs which have parameter κ⁻¹. Construct equality with the generated category and verify both universal bounds.
Source: [NNW] Proposition 4.2, Proposition 6.3 and their centralizer proofs.
*Needs:* §§1.1–1.4, 2.1–2.2; BraidedFusionAndModularData §§0.1, 4.2; Mathlib generated subcategories.

### 2.4 The transparent-centre triple

Compute Z₂(S)=S∩S′ as S(ker φ_(B,(Bᵒᵖ)⁻¹),HK,ψ_(B,(Bᵒᵖ)⁻¹)). Identify its inclusion and symmetric structure. Compute its dimension from the literal kernel/product data, and recover the radical description on K∩H. Prove this is the intrinsic centre of S, not merely the centralizer of S in the whole double.
Source: [NNW] Proposition 4.4 and Proposition 6.6.
*Needs:* §§1.2, 2.2–2.3; BraidedFusionAndModularData §0.1.

## Layer 3: isotropy, nondegeneracy and Gauss sums

### 3.1 Symmetric, isotropic and Lagrangian criteria

Prove S is symmetric iff K≤H and B(a,c)B(c,a)=1 on K×K; isotropic iff K≤H and B(a,a)=1 on K; and Lagrangian iff K=H and B(a,a)=1. Prove the diagonal condition propagates from representatives with the β conjugation identity. Construct the inherited ribbon structure and identify twist-triviality, not an unsupported claim that every symmetric category is Tannakian. Compare both source/native ribbon conventions. Here alternating refers to the diagonal of the twisted B; its ordinary multiplicativity is not assumed.
Source: [NNW] Proposition 4.3, Lemma 6.4 and Proposition 6.5.
*Needs:* §§1.1–1.2, 2.1–2.4; BraidedFusionAndModularData §0.1; PivotalSpherical §§10.1, 11.5.

### 3.2 Nondegeneracy and the complete prime criterion

Prove S(K,H,B) is nondegenerate iff KH=G and b(a,c)=B(a,c)B(c,a) has trivial radical on K∩H. Prove K∩H is central in G under KH=G; `Suggested.lean` states this group step as `intersection_central_of_join_top`. Derive the full double is prime iff there is no such triple except (G,1,1) and (1,G,1). Construct the complementary ribbon factors when a proper nontrivial nondegenerate triple exists, using the categorical centralizer tensor equivalence; exclude Vec and the whole category explicitly. This is tensor-factor primality, not primality of FP dimension.
Source: [NNW] Proposition 4.5 and Proposition 6.7.
*Needs:* §§1.2–1.4, 2.4; BraidedFusionAndModularData §§0.1–0.2, 1.2, 4.2; Mathlib group products and finite radicals.

### 3.3 Gauss sums and quadratic central charge

For the source positive twist prove τ+(S)=|G|/|H| Σ_(a∈K∩H∩R)|[a]|B(a,a), and the inverse-twist formula with B(a,a)⁻¹. Use the actual projective induced-character trace on each centralizer, including vanishing outside H. For nondegenerate S prove τ+=|K|/|K∩H| Σ_(a∈K∩H)B(a,a) and normalized charge ζ=|K∩H|⁻¹ᐟ²Σ B(a,a), with the positive real square root. Identify the quadratic metric-group Gauss sum and prove source/native τ± swap under 0.1's inversion adapter. No field-valued square-root choice is hidden in the normalization.
Source: [NNW] Proposition 4.8 and Proposition 6.8.
*Needs:* §§0.3, 1.1–1.2, 3.2; InductionRestriction §7.10; BraidedFusionAndModularData §3.1; Mathlib finite sums and real square roots.

## Layer 4: prime examples and Hopf comparisons

### 4.1 Centre-free groups and direct factors

For centre-free finite G with no nontrivial direct product decomposition prove the twisted double is prime. Use KH=G to make K∩H central, then obtain a genuine direct product isomorphism when K,H are both nontrivial. Conversely a direct product is not by itself sufficient for an arbitrary twist: prove the reverse implication only when a triple satisfying the κ-bicharacter laws exists. Thus the unconditional equivalence is stated for Ω=1; for arbitrary Ω retain the sufficient centre-free/directly-indecomposable implication. Construct the ordinary product-double equivalence for G=M×N and the corresponding triple, and the prime result for nonabelian simple G. Do not discard the cocycle compatibility from the reverse direction.
Source: [NNW] Remark 4.7, following Remark 4.6 in §4.1; the arbitrary-twist sufficient implication follows from Proposition 6.7.
*Needs:* §§1.1–1.4, 3.2; HopfBraidingAndDoubles §§3.1–3.2; Mathlib direct product groups and group centres.

### 4.2 Cyclic prime powers and a twisted C₂ control

For Ω=1 and G=C_(p^n), p prime and n≥1, prove any proper nontrivial nondegenerate triple has K=H=G and B² nondegenerate. Deduce the double is prime for p=2 and for odd p its proper nondegenerate subcategories are indexed by isomorphisms G→G∨. Construct their actual pointed categories and inverse-transpose complements. For G=C₂ and κ(a,b,c)=(-1)^(abc), compute β_1(1,1)=-1, the two triples K=H=C₂ with B(1,1)=±i, their dimension 2, twists (1,±i), Gauss sums 1±i and nondegenerate double braiding. Construct the semion/anti-semion factorization. This contrasts the prime ordinary C₂ double with a nonprime twisted one and detects a missing β factor.
Source: [NNW] Remark 4.6 and Proposition 6.7; the explicit twisted C₂ computation is a target here.
*Needs:* §§0.1–0.3, 1.1–1.4, 3.2–3.3; ConcreteFusionCategories §§2.1–2.2; Mathlib cyclic subgroups and roots of unity.

### 4.3 Nonabelian prime-order semidirect products

Let p,q be distinct primes, q∣p−1, and r∈(ℤ/p)ˣ have exact order q. Construct G=C_p⋊_r C_q, its normal form, order pq, trivial centre and direct indecomposability. Apply 4.1 to prove its twisted double is prime for every allowed Ω, including q=2. Give S₃=C₃⋊C₂ as a complete normal-subgroup example. The exact-order assumption replaces an insufficient congruence r^q=1; r=1 gives an abelian direct product. No classification of all semisimple Hopf algebras of dimension pq² is used.
Source: specialization of [NNW] Proposition 6.7; [Z] Proposition 4.18 states the ordinary example, with the exact action order supplied here.
*Needs:* §§3.2, 4.1; Mathlib semidirect products, prime cyclic groups and units of ZMod.

### 4.4 Actual ordinary Hopf quotient correspondence

For Ω=1 transport each embedded S(K,H,B) through its exact faithful vector-space functor and reconstruct its finite Hopf quotient of D(kG). Prove the quotient image, dimension |K|[G:H], induced R/ribbon structures and compatibility with the embedding. Compare nondegeneracy of S with invertibility of the quotient Drinfeld map using an explicit regular-module coordinate comparison, or the cited general finite Hopf theorem; the coordinate comparison is constructed here, so no further supplier is needed for it. The identity quotient and counit quotient are included. Prime examples exclude only proper nontrivial quotients with nondegenerate induced R, not all nonzero Hopf ideals or all possible R-matrices on a quotient.
Source: [NNW] ordinary classification; [Z] Proposition 4.18 and its proof motivate the induced-R restriction. The reconstruction comparison is a target here.
*Needs:* §§1.2–1.4, 3.2, 4.1–4.3; NonsymmetricTannakaReconstruction §§1.3, 2.2–2.4, 6.1–6.3; HopfBraidingAndDoubles §§1.2, 3.1–3.2; BraidedFusionAndModularData §1.2.

## Layer 5: pointed de-equivariantization and group-theoretical interpretation

### 5.1 Realizing braided group-theoretical categories

For braided group-theoretical D, consume its actual pointed Morita witness and the centre equivalence. Compose the canonical braided embedding D→Z(D) with that equivalence and the source/native double comparison to realize D as an embedded S(K,H,B). Construct the actual full inclusion and its triple; no uniqueness up to abstract equivalence is inferred from 1.4. Retain any reverse-braiding conversion rather than identifying different centre presentations by name.
Source: [NNW] Remark 5.12.
*Needs:* §§0.1, 1.3–1.4; ConcreteFusionCategories §4.1; TensorMoritaAndCentres §3.2; BraidedFusionAndModularData §0.2.

### 5.2 Pointed de-equivariantization of the scalar-action category

Construct Rep(G/H) inside S(K,H,B), its Tannakian structure and the actual function algebra Fun(G/H). Construct its finite module category and identify it with the pointed category on K, retaining the associator obtained from the native Ω/source κ comparison. Build the induction adjoint, algebra-module maps and the tensor equivalence, including the dimension |K| and the coherent G/H action. Prove that equivariantization recovers S. The de-equivariantization can have a nonfaithful crossed grading; do not force it to be a faithfully G/H-graded pointed category.
Source: [NNW] Remark 7.1, Theorem 7.2 and its proof.
*Needs:* §§0.1, 1.2–1.4; TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.1–1.3, 2.1–2.2; ConcreteFusionCategories §0.1; FiniteTensorAndExactModuleCategories §1.2; Mathlib function algebra objects.

### 5.3 The group-theoretical recognition theorem

For a braided fusion category prove it is group-theoretical iff it has a Tannakian subcategory whose de-equivariantization is pointed. Construct the witnesses in both directions. For the converse construct the crossed-product category of the pointed category and the coherent finite-group action; prove it is pointed and construct the exact module/Morita equivalence between its dual and the equivariantization. This proves pointed equivariantizations group-theoretical directly, without an unsupported closure theorem for arbitrary group-theoretical equivariantizations. Compare the resulting crossed module of invertible objects and the crossed braiding, but do not classify all pointed crossed categories by an unspecified cohomology theory.
Source: [NNW] Theorem 7.2 and the following crossed-module remark; the explicit crossed-product Morita proof supplies the cited Nikshych implication.
*Needs:* §§5.1–5.2; TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.1–1.3, 2.1–2.2; TensorMoritaAndCentres §§0.1–0.2, 2.2; ConcreteFusionCategories §§0.1, 4.1.

## Layer 6: ordinary central series and nilpotence

This layer assumes Ω=1. The twisted triple classification remains available above, but the following central-series formulas are not asserted for arbitrary twists. Use native Subgroup.lowerCentralSeries, Subgroup.upperCentralSeries, normal quotients and group centralizers. Write γ₀(G)=G, γₙ₊₁(G)=[G,γₙ(G)], Z₀(G)=1 and Zₙ₊₁(G)/Zₙ(G)=Z(G/Zₙ(G)); categorical upper/lower terminology is fixed by the generic supplier.

### 6.1 Generators of the trivial-pairing subcategory

For normal centralizing K,H prove S(K,H,1) is generated by the simples (a,1) with a ranging over the conjugacy-class representatives in K, together with (e,χ) for ordinary G-representations χ trivial on H. Construct the dominant restriction Rep(G/H)→Rep(C_G(a)/H) for every such a from induction and semisimplicity, and prove every simple (a,ρ) of S occurs in the tensor products of this generating family. The class representative generator has trivial centralizer representation; it is not an arbitrary choice of scalar character extending a projective line. Verify the resulting actual embedded fusion category is S.
Source: [NNW] Lemma 4.10 and its proof in §4.3.
*Needs:* §§0.1–0.2, 1.2–1.4; InductionRestriction Layer 2 and InductionRestriction §§7.2–7.4; Mathlib induction/restriction, semisimplicity and group quotient maps.

### 6.2 The adjoint triple

For the canonical π:G→G/H prove

    S(K,H,1)_ad = S([G,K], C_G(K)∩π⁻¹(Z(G/H)), 1).

Construct the two normal subgroups and prove they centralize each other. Use 6.1's generators, the literal ordinary double-braiding/character formula, and the positive modular criterion that (K_ad)' consists of simples projectively centralizing all simples of K. Reduce the generator tests to b∈C_G(K), [G,b]⊆H and χ' trivial on [G,K], retaining the complex finite-order scalar-operator argument. Then take the actual double centralizer and compare the inclusions. Normality of K is essential to [G,K]⊆K; the displayed adjoint is intrinsic to S while the centralizer calculation takes place in the whole double.
Source: [NNW] Proposition 4.11, its proof and Note 3.5; the general positive modular comparison is [GN] Proposition 6.7.
*Needs:* §§0.4, 1.2–1.4, 2.1, 6.1; BraidedFusionAndModularData §§4.2, 4.4; Mathlib subgroup commutators, centralizers and quotient centres.

### 6.3 Explicit upper and lower series

Let C=Rep(D(G)), C^(0)=C and C_(0)=Vec. For every n≥1 prove the actual embedded equalities

    C^(n) = S(γₙ(G), C_G(γₙ₋₁(G))∩Zₙ(G), 1),
    C_(n) = S(C_G(γₙ₋₁(G))∩Zₙ(G), γₙ(G), 1).

For the upper formula induct through 6.2 and prove the group quotient-centre/intersection recurrence explicitly; for the lower formula use the proved (C^(n))'=C_(n) and the ordinary inverse-transpose triple. Compare γₙ with (⊤ : Subgroup G).lowerCentralSeries n and Zₙ with Subgroup.upperCentralSeries G n, including zero and successor indices. Prove C_ad=S([G,G],Z(G),1), C_pt=S(Z(G),[G,G],1) and FPdim(C_pt)=|Z(G)|[G:[G,G]]. Identify the group of invertible objects with Z(G)×(G/[G,G])∨ by its actual degree/one-dimensional representation, and use the perfect modular monodromy pairing to obtain U(C)≃Z(G)∨×G/[G,G]. Construct these finite abelian comparisons rather than identifying a group with its dual. The n=0 terms are handled separately; γₙ₋₁ is not silently interpreted by truncated subtraction there.
Source: [NNW] Corollary 4.12, in two parts, following Proposition 4.11 in §4.3; [GN] Theorem 6.8.
*Needs:* §§1.2–1.4, 6.2; BraidedFusionAndModularData §§4.5–4.6; Mathlib Subgroup.lowerCentralSeries, Subgroup.upperCentralSeries and subgroup induction.

### 6.4 Nilpotence, exact class and controls

Prove Rep(D(G)) is nilpotent iff Group.IsNilpotent G. In the nilpotent case prove its least upper-category endpoint equals Group.nilpotencyClass G. Use the inverse triple classification to characterize Vec by K=1,H=G, then the exact group upper/lower endpoint equivalence; γₙ=1 gives γₙ₋₁⊆Z(G), and Zₙ=G at the same class. Include n=0 with G trivial. This compares nilpotency class, not solvability length or tensor-factor primality. Apply the generic modular symmetric-term theorem at every 2n≥c, retaining its positive spherical structure.
Source: consequence of [NNW] §4.3's central-series formulas and [GN] Theorem 4.16, Theorem 6.8 and Corollary 6.10; the exact class and controls are explicit roadmap targets here.
*Needs:* §§1.2–1.4, 6.3; BraidedFusionAndModularData §4.5; Mathlib Subgroup.nilpotent_iff_lowerCentralSeries, Group.nilpotencyClass and its guarded endpoint lemmas.

**Checks.** Trivial G gives Vec, class zero. Nontrivial abelian G gives a pointed double of class one. For S₃, γ₁=C₃ and γₙ=C₃ for every n≥1, while Zₙ=1; the upper category stabilizes at S(C₃,1,1) of dimension 18, so it is not nilpotent despite the double being prime. For the dihedral group of order eight, γ₁=Z(G)=C₂ and γ₂=1, so C_ad=S(C₂,C₂,1) has dimension eight and is symmetric, and C^(2)=Vec: class two. These distinguish group lower series, categorical upper series, solvability and primality.

## Worked examples

- S(G,1,1) is the whole double; S(1,G,1) is Vec; S(1,H,1) is Rep(G/H) and is symmetric.
- For ordinary G=C₂, the would-be K=H=G triples have B(1,1)=±1 and B²=1, so neither is nondegenerate. For the nontrivial twist β_1(1,1)=-1, B(1,1)=±i gives B²=-1 and two complementary semion factors. Erasing β changes the conclusion.
- For ordinary C₃, B(a,c)=ζ^(tac) gives two nondegenerate dimension-3 subcategories for t=1,2, exchanged by inverse transpose; their join has dimension 9.
- The scalar-block formula does not force extension of a line: for an invariant line on a normal subgroup, the projective quotient obstruction can require irreducible F-modules of dimension greater than one.
- S₃ has normal subgroups 1,C₃,S₃; no proper normal pair centralizes and generates S₃. Its twisted doubles are prime despite S₃ not being simple.

## Scope and ownership

This roadmap owns the normal-subgroup/twisted-bicharacter classification of embedded finite-group double subcategories, its lattice, centralizers, scalar Gauss sums, prime examples and pointed de-equivariantization interpretation. It consumes the actual twisted-double and complete projective-simple carriers; it does not repeat general quasi-Hopf reconstruction, general modular S/T identities or fusion extension obstruction classification. The two generic scalar-block induction/trace statements belong to InductionRestriction, as its §§7.9–7.10.

Group-theoretical recognition here is the pointed de-equivariantization theorem with its explicit triple realization. Lagrangian-centre recognition, arithmetic closure and Witt/core classification retain their other owners. Arbitrary abstract braided equivalence between triples, exotic pointed Hopf presentations and all pointed crossed-category cohomology classifications are outside this roadmap. No tensor-factor uniqueness is claimed.

## Exact supplier contracts

### From QuasiHopfAlgebrasAndTwists and HopfBraidingAndDoubles

QuasiHopfAlgebrasAndTwists §§4.1–4.4 supplies positive associators, the actual b_a transgression, complete projective simple blocks, quasi-antipodes and finite cochain coverage. Here κ=Ω⁻¹, β=b, with the R/ribbon comparison proved in 0.1. HopfBraidingAndDoubles §§1.1–1.3, 2.2, 3.1–3.2 supplies ordinary module, R/ribbon and double/centre comparisons. Full matrix normalization and the general congruence theorem are not inputs to the classification.

### From InductionRestriction and CohomologyOfGroups

InductionRestriction §§7.2–7.8 supplies projective representations, twisted group algebras, scalar Clifford obstructions and intermediate induction. Its §§7.9–7.10 construct the invariant scalar-block dimension and trace refinements, including their actual modules. CohomologyOfGroups §6.1 supplies normalized cochains and gauges. A finite projective extension is distinguished from the unrestricted infinite ℂˣ extension.

### From BraidedFusionAndModularData and PivotalSpherical

BraidedFusionAndModularData §§0.1–0.2 supply fusion centralizers and the braided functor from two centralizing images; §1.2 supplies the nondegeneracy criterion with its fully faithful equal-dimension comparison; §4.2 supplies the double-centralizer theorem D″=D and FPdim(D)FPdim(D′)=FPdim(C) for a fusion subcategory of a nondegenerate braided fusion category, which 0.4, 1.3, 2.3 and 3.2 use; §3.1 supplies Gauss sums. All are used under their exact hypotheses. From §4.2, 0.4 derives dimension saturation for full semisimple subcategories which are not yet known to be fusion. PivotalSpherical §§6.2–6.3, 8.1–8.3, 10.1, 11.5 supplies pointed spherical carriers and centre/ribbon comparisons. Source positive dimensions and twist are transported together; a reverse braiding without inverse twist is not the ribbon comparison.

### From ConcreteFusionCategories and TensorMoritaAndCentres

ConcreteFusionCategories §§0.1, 2.1–2.2, 4.1 supplies pointed/cochain and metric-group carriers and actual pointed Morita witnesses. TensorMoritaAndCentres §§0.1–0.2, 2.2, 3.2 supplies balanced products, module duals, the Morita 2-equivalence and centre equivalence. These are used to build 5.1–5.3, not to assume the triple classification.

### From TensorGroupActionsAndEquivariantization

The action roadmap's §§0.1–0.2, 1.1–1.3, 2.1–2.2 supplies coherent finite-group actions, equivariantizations, Tannakian algebras and de-equivariantizations. Its §1.3 supplies the crossed-product/Morita carrier; 5.3 proves the pointedness and the specific witness comparisons. No higher obstruction or arbitrary extension closure theorem is used.

### From NonsymmetricTannakaReconstruction and FiniteTensorAndExactModuleCategories

NonsymmetricTannakaReconstruction §§1.3, 2.2–2.4, 6.1–6.3 supplies exact faithful finite reconstruction and quotient/inclusion comparisons for 4.4. FiniteTensorAndExactModuleCategories §1.2 supplies finite algebra-object modules for 5.2. A general twisted double need not have an ordinary fibre functor; reconstruction in 4.4 assumes Ω=1.

### Ordinary central-series suppliers

BraidedFusionAndModularData §§4.4–4.5 and BasedRingsAndFusionGradings §3.4 supply the positive modular adjoint/commutator comparison and the upper/lower endpoint induction. Their proofs are generic targets in their own roadmaps, not copied here. Layer 6 specializes them to actual ordinary double subcategories; its quotient-centre recurrence and exact group-class comparison are proved here. Native Mathlib group series are reused, with Group.nilpotencyClass compared only under Group.IsNilpotent.

### From Mathlib and Tau Ceti

Reuse groups, normal subgroups, centralizers, group centres, semidirect products, complex roots of unity, representations, twisted-algebra modules, finite characters, traces, full categories and monoidal functors. The suggested scalar signatures state the κ-twisted laws themselves, so that a κ-bicharacter is not read as an ordinary one, and keep centralization of two subgroups apart from their internal commutativity.

## References

- [NNW] D. Naidu, D. Nikshych and S. Witherspoon, *Fusion subcategories of representation categories of twisted quantum doubles of finite groups*, arXiv:0810.0032v2 (12 May 2009), §§3–6 for classification/lattice/centralizers/Gauss sums and §7 for pointed de-equivariantization. Statements above are cited by the numbering of that version. Projective Clifford/Frobenius results cited there are expanded as generic targets in InductionRestriction §§7.9–7.10, not claimed independently proved by inspection.
- [Z] K. Zhou, *Constructing Modular Tensor Categories with Hopf Algebras*, arXiv:2403.02643v2, Proposition 4.18, for the ordinary nonabelian prime-order semidirect-product example. The criterion here comes from NNW's subgroup classification and uses an action of exact order q, avoiding a general low-dimensional Hopf classification or a statement excluding the identity quotient.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*, AMS, 2015: centres and doubles §§7.14–7.17, braided categories §§8.3–8.6, modular categories §§8.13–8.14, equivariantization/de-equivariantization §8.23 and group-theoretical categories §9.7.

- [GN] S. Gelaki and D. Nikshych, *Nilpotent fusion categories*, arXiv:math/0610726v1, §§4 and 6.2, for the generic commutator/centralizer comparison consumed by the ordinary central-series layer.
