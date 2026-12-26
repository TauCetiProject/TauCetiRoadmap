# Roadmap: semisimple central double quotients and explicit prime factors

**Summary.** For odd primes p,q with q∣p−1, a faithful action of C_q on C_p gives a semisimple function/group smash Hopf algebra H₀ of dimension pq². A specified central character/grouplike pair in D(H₀) gives a ribbon factorizable quotient A(p,q) of dimension p²q³. This roadmap constructs its full finite basis, Hopf maps and R-matrix, the central function Hopf subalgebra with quotient D(k[C_p⋊C_q]), and its two explicit prime ribbon factors. It also computes grouplikes and central characters to prove A(p,q) is not a Hopf tensor product of group algebras, their duals and Drinfeld doubles, although its representation category has a nontrivial ribbon tensor decomposition.

HopfologicalAlgebra supplies smash-product and finite-dual carriers; HopfBraidingAndDoubles supplies the actual finite double, R and ribbon comparisons. HopfCentralQuotients supplies the central-pair quotient and matrix theorem. BraidedFusionAndModularData supplies categorical centralizers and factorization. FiniteGroupDoubleSubcategories supplies the group G=C_p⋊_r C_q and the primality of its double; that supplier works over ℂ. None of these statements identifies a categorical tensor factor with a Hopf subalgebra by forgetting its embedding.

Layer 0 constructs H₀ and its dual. Layer 1 constructs the central quotient, complete coordinates and ribbon/factorizability. Layer 2 constructs the central Hopf quotient and both prime ribbon factors. Layer 3 computes central grouplikes/characters and the Hopf tensor-factor obstruction. Work over an algebraically closed characteristic-zero field k. Two statements are made only for k=ℂ: the primality of the D(kG) factor in 2.4, because its supplier works over ℂ, and the Gauss sums of 2.4.

## Conventions

Let p,q be odd primes, r∈(ℤ/p)ˣ of exact order q, G=⟨a,b | a^p=b^q=1, bab⁻¹=a^r⟩, and F=⟨x | x^q=1⟩. Use native semidirect products and the right action (a^i b^j)◁x^k=a^(i r^k)b^j. Fix ω primitive of order q. Indices i are modulo p and j,k modulo q; summations use complete residue sets including zero.

H₀=k^G#kF has basis e_g x^k, product (e_g x^k)(e_h x^l)=[g◁x^k=h]e_g x^(k+l), coproduct Σ_(uv=g)e_u x^k⊗e_v x^k, counit [g=1], and antipode e_((g◁x^k)⁻¹)x^(−k). Both sums of function idempotents are the unit; a presentation listing only their orthogonality is incomplete.

Write E_(g;k) for the dual basis, Y=Σ_k E_(a;k), Z_k=E_(1;k), and χ=Σ_k ω^k E_(b;k). In the source-coordinate double χ lies in H₀∨cop and x in H₀; c=χx. Let A=D_s(H₀)/(c−1), y=Y, z_k=Z_k. Consequently χ=x⁻¹ and

E_(a^i b^j;k)=ω^(−jk)y^i x^(−j)z_k.

Thus the source R-matrix is

R_s=Σ_(i,j,k) ω^(−jk)e_(a^i b^j)x^k⊗y^i z_k x^(−j).

Use this dual-basis derivation to fix the formula. Its inverse-flip native centre presentation is R_n=(R_s)₂₁⁻¹, with the corresponding inverse ribbon twist. A positive-j formula is not obtained by changing coefficients while leaving the first-leg index unchanged. After z_k↦[k=0], the second leg must be a^i b^j, not a^i b^(−j).

A Hopf tensor-product isomorphism preserves multiplication, coproduct and antipode. A ribbon tensor equivalence of representation categories need not preserve the selected vector-space fibre functor and does not produce that Hopf isomorphism. All factor inclusions in Layer 2 are actual functors, with their R/twist conventions retained.

## Layer 0: the finite smash Hopf algebra and dual

### 0.1 Semidirect group and function-Hopf action

Take G, its normal form a^i b^j, order pq and trivial centre from FiniteGroupDoubleSubcategories §4.3, for the same p, q and r. Construct the right F-action by Hopf automorphisms of k^G. Compare it to the left module-algebra action x⋅e_h=e_(h◁x⁻¹) used by the native smash product. Construct k^G's pointwise algebra, group coproduct, counit and inversion antipode on the native finite function carrier. Prove every action identity, including the use of r's exact order and the complete idempotent unit.
Source: [Z] Definition 2.7, Example 2.8, specialized to trivial scalar cocycles.
*Needs:* HopfologicalAlgebra §3.1; FiniteGroupDoubleSubcategories §4.3; Mathlib finite functions, group Hopf algebras, semidirect products, prime cyclic groups and ZMod units.

### 0.2 H₀ coordinates, semisimplicity and involution of the antipode

Construct H₀ on k^G⊗kF, compare the displayed product/coproduct/S with the supplier's smash carrier and prove all Hopf laws. Construct the full basis and dim H₀=pq². Prove S²=id from the right action. Prove semisimplicity by the finite skew-group averaging argument over the semisimple function algebra; construct finite module splittings. Give Rep_fd(H₀) its ordinary dimension-one pivotal structure, spherical traces and positive integer simple dimensions. These supply its actual fusion structure, not just an involutive antipode.
Source: [Z] Definition 2.7, Example 2.8 for l=0.
*Needs:* §0.1; HopfologicalAlgebra §§2.1, 3.1; PivotalSpherical §§2.1, 6.2–6.3; Mathlib finite skew-group modules, averaging and finite-dimensional bases.

### 0.3 The full finite dual and its Fourier generators

Construct H₀∨ with E_(g;k)E_(h;l)=[k=l]E_(gh;k) and ΔE_(g;k)=Σ_j E_(g;j)⊗E_(g◁x^j;k−j). Prove Y^p=χ^q=1, Z_kZ_l=[k=l]Z_k, ΣZ_k=1, χY=Y^rχ and the dual-basis Fourier expression. Construct inverse presentation maps, not only generating elements. Prove ΔY=Σ_j YZ_j⊗Y^(r^j), ΔZ_k=Σ_j Z_j⊗Z_(k−j), Δχ=χ⊗χ and the antipode. Compare H₀∨cop in the double: its coproduct for y reverses these tensor factors. Prove S²=id and semisimplicity of the dual through its direct-product group-algebra blocks.
Source: [Z] Lemma 4.23, Corollary 4.24 and their proofs.
*Needs:* §§0.1–0.2; HopfologicalAlgebra §3.3; HopfBraidingAndDoubles §0.2; Mathlib finite dual bases, group algebras and roots of unity.

## Layer 1: the central quotient and complete R/ribbon coordinates

### 1.1 The central pair in the actual double

Construct D_s(H₀) and the source/native factor-order adapter. Prove χ is the actual algebra character χ(e_g)=[g=b], χ(x)=ω and c=χx is a central grouplike of exact order q. Verify the winding/conjugation relation on every e_g and x, then on all H₀. Prove its cyclic subgroup is independent in the double's factor basis. Construct the central augmentation Hopf ideal and quotient π:D_s(H₀)→A, including the two factor maps and their exact orders after quotient.
Source: [Z] Corollary 3.3, Proposition 4.19.
*Needs:* §§0.1–0.3; HopfBraidingAndDoubles §§3.1–3.2; HopfCentralQuotients §§0.1, 1.3–1.4; Mathlib group orders and Hopf quotients.

### 1.2 Quotient basis and full generator presentation

Construct the basis {E_(g;k)e_h} of A, with g,h∈G and k∈C_q, by eliminating x through χx=1 and proving independence using the cyclic central-pair transversal. Prove dim A=p²q³ and injectivity of H₀∨cop and k^G, separately from injectivity of the full H₀ factor. Give the equivalent basis {y^i x^j z_k e_h}. Construct the full generator presentation, including x^q=y^p=1, both idempotent units, yx=xy^r, e_gx=xe_(g◁x), e_gy=yΣ_k z_k e_((a⁻¹◁x^k)ga), z_k commuting with x,y,e_g, and the coproduct/counit/antipode inherited through π. Compare both basis orders via the actual cross relation, and construct both inverse presentation maps.
Source: [Z] Proposition 4.21, Lemma 4.23, Corollary 4.24; the complete basis and inverse-presentation proof is a target here.
*Needs:* §§0.3, 1.1; HopfBraidingAndDoubles §3.1; HopfCentralQuotients §0.1; Mathlib finite bases and quotient algebra presentations.

### 1.3 The derived R-matrix and its native adapter

Derive R_s from Σ_(g,k)e_g x^k⊗E_(g;k), using the literal Fourier identity and χ=x⁻¹. Prove the displayed negative-j/negative-jk formula, its inverse, both leg identities and compatibility with the quotient braiding. Compute the inverse-flip matrix, ribbon/twist conversion and regular-module comparison with the native centre. Retain generator/index relabelings in all presentations. A finite group-quotient test at z_k=[k=0] must yield Σ_g e_g⊗g in A's coordinates, where g=a^i b^j stands for y^i x^(−j) in the second leg; under 2.2 this is the native R_n of D(kG). The test detects a wrong j↦−j change applied only to the second leg.
Source: [Z] Lemma 4.23, the proof of Proposition 4.21 and equation (4.2); the dual-basis identity fixes the convention rather than the signed display (4.2), whose coefficient ω^(jk) and second leg y^i z_k x^j disagree with the derivation in the proof of Proposition 4.21.
*Needs:* §§0.3, 1.1–1.2; HopfBraidingAndDoubles §§1.1–1.2, 3.1–3.2; HopfCentralQuotients §0.2; Mathlib tensor bases and finite Fourier sums.

### 1.4 Semisimplicity, ribbon descent and factorizability

Prove D_s(H₀) semisimple using its actual fusion-centre comparison, and hence A semisimple as a quotient. Construct the source canonical ribbon unit v=u with pivot 1 from the spherical centre of 0.2, and prove its coordinate comparison and descent to A. Verify the actual ribbon laws, not existence solely from factorizability. Compute the inverse-Drinfeld character matrix of ⟨χx⟩ as ω^(2st); use q odd to prove nonsingularity and apply the central quotient theorem. Construct Rep_fd(A,R_s,v) as a fusion nondegenerate ribbon category, with FPdim p²q³. Uniqueness of its ribbon unit follows in Layer 3 from the actual grouplikes.
Source: [Z] Proposition 4.19; general quotient criterion Lemma 3.1. The source cites only factorizability for the ribbon structure; the ribbon element v=u (S²=id) is supplied here.
*Needs:* §§0.2–0.3, 1.1–1.3; HopfCentralQuotients §§0.2–0.4, 1.1–1.2, 2.1; HopfBraidingAndDoubles §2.2; PivotalSpherical §§11.3, 11.5.

## Layer 2: the central function quotient and prime ribbon factors

### 2.1 The central function Hopf subalgebra

Construct B=span{z_k}≃k^C_q as a central Hopf subalgebra of A. Its augmentation ideal has z_k↦[k=0]. Construct the quotient A/AB⁺ and prove its dimension p²q², with all inclusion, coinvariant and kernel statements needed here. Use s₀=Σ_kω^kz_k to identify B with k[⟨s₀⟩] through Fourier idempotents; prove its exact order q. This permits the central finite-group quotient theorem to be used on B, without equating arbitrary function and group Hopf algebras.
Source: [Z] Remark 4.22 (which writes 1≤i≤l for 1≤i≤q).
*Needs:* §§1.1–1.4; HopfCentralQuotients §0.1; Mathlib finite group/function Fourier Hopf maps.

### 2.2 The exact D(kG) quotient

Construct the Hopf isomorphism A/AB⁺≃D_s(kG) by y↦a, x↦b⁻¹, e_g↦δ_(g⁻¹) and z_k↦[k=0]. The inversion g↦g⁻¹ is forced by the coalgebra structures: e_g lies in the uncoopposed factor H₀, with Δe_g=Σ_(uv=g)e_u⊗e_v, while δ_g lies in (kG)∨cop, with Δδ_g=Σ_(uv=g)δ_v⊗δ_u. The map e_g↦δ_g respects the algebra relations but is not a coalgebra map into D_s(kG) (the term e_a⊗e_b of Δe_(ab) would go to a term of Δδ_(ba)); it is instead a Hopf isomorphism onto the source-coordinate double D_s(k^G), and either target may be used once fixed. Construct the inverse on a,b,δ_g and prove every algebra, coproduct and antipode law. Compare both R and ribbon elements: 1.3's formula maps to Σ_g δ_(g⁻¹)⊗g=Σ_g δ_g⊗g⁻¹=(R_s)₂₁⁻¹, the native R_n of the Conventions for D(kG), not its source R_s=Σ_g g⊗δ_g. Hence 2.4 and FiniteGroupDoubleSubcategories §0.1 are read in the native twist convention for this factor. Identify the resulting fully faithful exact ribbon functor Rep(D_s(kG))→Rep(A) with the annihilator image. This is an actual Hopf/R comparison, not an inference from equal dimensions.
Source: [Z] Remark 4.22; its asserted double identification "by direct computation" is expanded here, with the corrected coalgebra map.
*Needs:* §§1.2–1.4, 2.1; HopfBraidingAndDoubles §§3.1–3.2; HopfCentralQuotients §0.2; Mathlib generator-based Hopf isomorphisms.

### 2.3 Explicit pointed centralizer and its ribbon form

Construct the q characters L_l of A by y↦1, x↦ω^(−l), z_k↦[k=l], e_g↦[g=b^l]. Prove all presentation relations, tensor L_l⊗L_m≃L_(l+m), unit and inverse. Compute R_s(L_l,L_m)=ω^(−lm), pivot 1 and twist ω^(−l²). Prove these lines centralize the whole D(kG) image of 2.2 on actual modules. Use the double-centralizer dimension identity FPdim(E)FPdim(E′)=FPdim(C) of BraidedFusionAndModularData §5.5 (dimension saturation) to identify their full pointed category E with the centralizer of the D(kG) image. Alternatively compare it with the inverse-Drinfeld character construction of ⟨s₀⟩, giving the explicit label conversion. The existence of B⊆A does not give a full functor Rep(B)→Rep(A) by restriction; the L_l supply the required actual inclusion.
Source: [Z] Remark 4.22; the explicit character/braiding/twist computation is a target here.
*Needs:* §§1.2–1.4, 2.1–2.2; HopfCentralQuotients §§0.3–0.4, 1.1–1.2; BraidedFusionAndModularData §§0.1, 5.5; ConcreteFusionCategories §§2.1–2.2; Mathlib finite character modules.

### 2.4 Both prime factors and the ribbon product

Prove E nondegenerate because ω^(−2lm) has trivial radical for odd q, and prime because C_q has no proper nontrivial subgroup. Over k=ℂ prove the D(kG) image is prime by the centre-free/directly-indecomposable nonabelian prime-order semidirect group criterion of FiniteGroupDoubleSubcategories §4.3, applied with the native convention fixed in 2.2. Construct the exact ribbon equivalence E⊠Rep(D_s(kG))≃Rep(A), including its tensor constraints, inverse functor, unit, dual and twist comparisons, using the categorical nondegenerate-centralizer theorem of BraidedFusionAndModularData §5.6. Verify dimensions q·p²q²=p²q³. Over ℂ compute source τ±(A)=pq·Σ_l ω^(∓l²) from the actual factor traces: Gauss sums are multiplicative on E⊠Rep(D_s(kG)), the factor E contributes Σ_l ω^(∓l²), and the double contributes |G|=pq (FiniteGroupDoubleSubcategories §3.3 at (K,H,B)=(G,1,1)), not dim D(kG)=p²q². Check τ+τ−=dim A: (pq)²·q=p²q³. Compare native inverse-braiding τ±. No uniqueness of the prime factorization is asserted.
Source: [Z] Proposition 4.18 and Remark 4.22; the pointed inclusion is the explicit one constructed in 2.3.
*Needs:* §§1.4, 2.2–2.3; FiniteGroupDoubleSubcategories §§3.2–3.3, 4.1–4.3; BraidedFusionAndModularData §§3.1, 5.5–5.6; PivotalSpherical §6.4; Mathlib prime cyclic subgroups and finite Gauss sums.

## Layer 3: grouplikes, central characters and Hopf tensor obstructions

### 3.1 Complete grouplikes and characters

Use the complete E_(g;k)e_h basis to identify A's coalgebra with H₀∨cop⊗k^G; prove this comparison before counting grouplikes. Compute G(H₀∨) from the actual characters of H₀, G(k^G) from G's abelianization and obtain G(A)≃C_q³. Give generators s₀=Σω^kz_k, s₁=x⁻¹, s₂=Σ_(i,j)ω^je_(a^i b^j); prove independence, commutativity and all exact orders. Calculate G(A)∩Z(A)=⟨s₀,s₂⟩ by the y/e_g relations.

Classify all characters α_(l,m) of A by y↦1, x↦ω^m, z_k↦[k=l], e_g↦[g=b^l], with l,m∈C_q; prove no additional characters and compute convolution, so G(A∨)≃C_q². Use both winding maps on Δy and Δe_g to prove the central characters are exactly α_(0,m). Compute α_(0,m)(s₀)=α_(0,m)(s₂)=1. Do not assume grouplikes lift from the double to a quotient; the full coalgebra basis establishes completeness.
Source: [Z] Corollary 4.27 and the grouplike/central-character calculation in its proof; both completeness proofs are made explicit here.
*Needs:* §§0.1–0.3, 1.1–1.2, 2.1, 2.3; HopfologicalAlgebra §3.3; Mathlib tensor coalgebras, finite characters and group centres.

### 3.2 The central-character tensor-factor obstruction

For finite-dimensional Hopf H over an algebraically closed characteristic-zero field, prove: if G(H) is abelian and α(g)=1 for every central grouplike g∈H and central grouplike character α∈H∨, then H cannot be Hopf-isomorphic to K⊗kF for any finite group F of order greater than one. A supposed factor makes F abelian; construct a nontrivial F-character and its central dual grouplike, contradicting the evaluation condition. Prove this for arbitrary finite-dimensional K, transport under Hopf isomorphisms, and apply the same theorem to H∨ to exclude K⊗k^F when G(H∨) is abelian and the same central pairing is trivial. The dual version is a separate application, not inferred from commutativity of k^F.
Source: [Z] Lemma 4.26, with the finite-dual tensor comparison supplied explicitly.
*Needs:* HopfologicalAlgebra §3.3; HopfBraidingAndDoubles §0.2; Mathlib finite group characters, central grouplikes, tensor Hopf maps and finite duals.

### 3.3 Ribbon uniqueness, tensor nonproduct and exact examples

Apply 3.1–3.2 to A and A∨ to exclude every nontrivial group-algebra or function-Hopf tensor factor. Since dim A=p²q³ is not a square, it is not a tensor product consisting only of finite doubles. Hence prove the full claim excluding tensor products of group algebras, their duals and finite Drinfeld doubles, with trivial factors omitted. This does not contradict the ribbon-category product of 2.4, which does not preserve the chosen fibre functor.

Prove uniqueness of A's ribbon unit by the ratio-of-ribbon-units central grouplike of square one and the odd order |G(A)|=q³. For p=7,q=3,r=2, compute dimensions 63,1323,441,3 for H₀,A,D(kG),E and all nine invertible characters. Check the three L_l explicitly and the source/native quadratic twist signs. Test the positive-j group-quotient candidate on ba: the putative map a^i b^j↦a^i b^(−j) sends ba to a²b⁻¹, whereas its multiplicative product gives a⁴b⁻¹. These are distinct, so that candidate cannot supply the canonical R leg map.
Source: [Z] Theorem 4.25, Corollary 4.27, Lemma 4.26. The source's proof of Theorem 4.25 cites only dimension and Corollary 4.27; the exclusion of dual group-algebra factors by Lemma 4.26 applied to A∨, the nonsquare argument and the exact signed controls supply the full proof targets.
*Needs:* §§1.3–1.4, 2.4, 3.1–3.2; HopfCentralQuotients §2.1; HopfBraidingAndDoubles §3.1; Mathlib finite dimensions, odd cyclic groups and natural-number square factors.

## Worked examples

- For (p,q,r)=(7,3,2), dim A=1323=q·441. Categorical factorization does not identify A with a Hopf tensor product; its grouplikes have order q³ while its invertible representation classes have order q².
- The pointed factor uses the graph m=−l inside α_(l,m). The phase on two arbitrary invertible characters is ω^(−lL+mL−Ml), with double braiding ω^(−2lL). The D(kG)-centralization condition is m+l=0, rather than a free choice of one of the q² character lines.
- The displayed R formula at z_k=[k=0] has no Fourier coefficient left and gives Σ_g e_g⊗g in A's coordinates, which 2.2 sends to Σ_g δ_g⊗g⁻¹=R_n. Keeping x^j in the second leg instead of x^(−j) fails the semidirect-group multiplication test above.
- The two idempotent families sum to 1. Omitting either sum allows an extra algebra component and breaks the stated finite basis.
- q=2 is outside this construction: the central-pair character matrix has radical because 2 is not invertible modulo q. Oddness is used in factorizability, prime pointed nondegeneracy and ribbon uniqueness separately.

## Scope and ownership

This charter owns the explicit H₀/A(p,q) family, complete finite dual and quotient coordinates, derived R/ribbon maps, actual pointed prime factor, full group-like/central-character computation and Hopf tensor-factor obstruction. General finite-group double subcategory classification, central Hopf quotient criteria and categorical factorization remain in their named suppliers. It does not classify all Hopf tensor decompositions or assert a fibre-functor-preserving categorical factorization. The exotic H(ω,n), K(α,n), arbitrary Nichols/lifting families and their quantum-group comparisons are outside this charter.

## Exact supplier contracts

### From HopfologicalAlgebra and HopfBraidingAndDoubles

Use HopfologicalAlgebra §§2.1, 3.1, 3.3 for finite modules, left-action smash products and finite duals. Here 0.1–0.3 proves the specific right-action/function and dual-basis formulas. HopfBraidingAndDoubles §§0.2, 1.1–1.2, 2.2, 3.1–3.2 supplies factor embeddings, cross relations, canonical double R and regular-module centre/ribbon comparisons. Here 1.3 derives every signed Fourier coefficient, and 2.2 proves the concrete D(kG) isomorphism.

### From HopfCentralQuotients

Sections 0.1–0.4, 1.1–1.4 and 2.1 supplies central augmentation quotients, representation annihilator images, Drinfeld characters/matrices and ribbon pivot comparisons. Apply them to actual central subgroups ⟨χx⟩ and ⟨s₀⟩ with proved orders. Generic quotient hypotheses do not establish 1.2's basis or 3.1's complete grouplikes; those are proved here.

### From BraidedFusionAndModularData and PivotalSpherical

Use BraidedFusionAndModularData §0.1 for fusion centralizers, §3.1 for finite Gauss sums, and §§5.5–5.6 (added by the HopfCentralQuotients pull request) for the double-centralizer dimension identity and the ribbon factorization E⊠E′≃C with its twist comparison. PivotalSpherical §6.4 supplies the Deligne product as a fusion category (with no braiding or twist) and §11.5 the actual centre ribbon. Here 2.3 constructs the pointed full inclusion; Rep(B) is not silently embedded via restriction from a central Hopf subalgebra.

### From FiniteGroupDoubleSubcategories and ConcreteFusionCategories

FiniteGroupDoubleSubcategories §4.3 supplies G=C_p⋊_r C_q with its normal form, order and trivial centre, and §§3.2, 4.1–4.3 the normal-subgroup prime criterion for D(ℂ[C_p⋊C_q]) with an action of exact order q, over ℂ; §3.3 supplies the Gauss sum of the double. ConcreteFusionCategories §§2.1–2.2 supplies pointed quadratic carriers; here the explicit lines yield the metric form ω^(−l²). No general low-dimensional Hopf classification is used.

### From Mathlib and Tau Ceti

Use native group/semidirect/finite function carriers, finite group algebra, duals, linear maps, tensor Hopf algebras, representations, quotients, complex/field roots of unity and finite matrices. Suggested.lean states the tensor-factor obstruction of 3.2, which is statable with Mathlib's grouplikes, Hopf structures and bialgebra equivalences, and two sanity checks of 2.3's phase bookkeeping. The headlines on A(p,q) itself are not statable at the pins, since neither pinned library has a Drinfeld double, an R-matrix or a ribbon element; they are specified by this README.

## References

- [Z] K. Zhou, *Constructing Modular Tensor Categories with Hopf Algebras*, arXiv:2403.02643v2 (2024), §4: Lemma 3.1, Corollary 3.3, Definition 2.7, Example 2.8, Propositions 4.18, 4.19, 4.21, equation (4.2), Remark 4.22, Lemma 4.23, Corollaries 4.24, 4.27, Theorem 4.25, Lemma 4.26; numbering is that of the printed v2. Crossref records K. Zhou, *Modular tensor categories arising from central extensions and related applications*, J. Algebra 662 (2025) 832–851, doi:10.1016/j.jalgebra.2024.08.028; the arXiv record gives no journal reference and the journal text was not available, so whether it contains the A(p,q) subsection, and with which numbering, is unverified. The full A(p,q) construction/proof of v2 was read. The Fourier identity in Lemma 4.23 and the derivation in the proof of Proposition 4.21, together with χ=x⁻¹, determine the negative exponents used here; the positive-j display is not reused without an explicit index/presentation conversion. The complete basis, actual pointed inclusion, dual tensor obstruction and comparison proofs are construction targets, not established by the source's short assertions.
- [NNW] D. Naidu, D. Nikshych and S. Witherspoon, *Fusion subcategories of representation categories of twisted quantum doubles of finite groups*, arXiv:0810.0032v2, `thm:nondegenerate` and §4.1's prime examples; consumed through FiniteGroupDoubleSubcategories's actual subgroup criterion.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*, AMS, 2015: finite Hopf representation categories §5.3, doubles and centres §§7.14–7.17, R-matrices §8.3, factorization §8.6 and ribbon structures §§8.10–8.11.
