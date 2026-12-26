# Roadmap: finite reduced Yetter–Drinfeld doubles and prime ribbon categories

**Summary.** Construct the finite linked Hopf algebra of a reduced Yetter–Drinfeld datum, its complete triangular decomposition and its realization as a central quotient of a finite Drinfeld double when the characters generate the full character group. Construct its inherited R-matrix, prove a finite bicharacter criterion for factorizability, and construct ribbon elements from pivots on the actual quotient. Compute the full first coradical layer and prove a proper-quotient rigidity criterion with explicit character-separation and connectedness hypotheses. Apply these results to the rank-two family H(ω,n), for n≥2 coprime to 21: its dimension is (2n)⁸ and its finite representation category is prime, factorizable and ribbon.

DiagonalNicholsAlgebrasAndPointedGeneration supplies the Nichols presentations and paired calculus. CoalgebraFiltrationsAndChevalley supplies coradicals, Taft–Wilson and first-layer injectivity. HopfBraidingAndDoubles supplies finite doubles and the representation/ribbon dictionary. HopfCentralQuotients supplies central augmentation quotients, bicharacter tests and ribbon square roots. These constructions do not assume that a factorizable algebra is semisimple or that every double has a ribbon element.

Layer 0 constructs the linked algebra and its triangular basis. Layer 1 identifies the finite dual and character-graph quotient. Layer 2 computes grouplikes, primitives and ribbon pivots. Layer 3 proves quotient rigidity and categorical primeness. Layer 4 constructs the full H(ω,n) family and its explicit arithmetic controls.

## Conventions

Fix an algebraically closed field k of characteristic zero and a finite abelian group Γ. A character is an actual homomorphism Γ→kˣ; write Γ̂ for the full finite character group. A reduced datum consists of gᵢ,fᵢ∈Γ and χᵢ∈Γ̂ with qᵢⱼ=χⱼ(gᵢ)=χᵢ(fⱼ), qᵢᵢ≠1 and fᵢgᵢ≠1. A linking scalar ℓᵢ is nonzero. All finite-dimensionality assumptions concern the actual Nichols algebra B(V), not merely a finite root diagram.

The positive generator vᵢ has degree gᵢ and character χᵢ. The negative generator wᵢ has degree fᵢ and character χᵢ⁻¹. Thus Δ(vᵢ)=gᵢ⊗vᵢ+vᵢ⊗1, Δ(wᵢ)=fᵢ⊗wᵢ+wᵢ⊗1, and
vᵢwⱼ−qᵢⱼ⁻¹wⱼvᵢ=δᵢⱼℓᵢ(fᵢgᵢ−1).
The negative conjugation law has wᵢ on its right side. Scaling wᵢ normalizes ℓᵢ to one; retain the inverse scaling in every pairing and presentation comparison.

The source double is Dₛ(A)=A∨cop⊗A, with its specified coevaluation Rₛ. A character γ∈Γ̂ in the auxiliary negative bosonization maps to the functional g↦γ(g)⁻¹ in A∨cop. Do not silently identify γ with the functional γ rather than γ⁻¹. Compare Dₛ with the supplier's factor order and centre convention on regular modules. The native inverse-braiding presentation has Rₙ=(Rₛ)₂₁⁻¹; a ribbon unit v has twist v⁻¹ and pivot uv⁻¹.

Topologizing tensor full subcategories are closed under finite sums and subquotients, and under both duals. A nonzero proper Hopf ideal excludes the zero ideal and the whole algebra. The identity Hopf quotient remains present in every quotient classification. Prime means that a ribbon finite category has no tensor product decomposition into two nontrivial nondegenerate factors; it does not mean all quotient maps are identity or that the algebra has no augmentation ideal.

Source names: Z is Zhou 2403.02643v2; ADH is Andruskiewitsch–Radford–Schneider 1001.3977v1. Theorem, example and equation numbers below are those printed in these arXiv versions; they identify construction/proof passages, not already formalized theorems.

## Layer 0: reduced data and the linked Hopf algebra

### 0.1 Reduced modules and the two Nichols algebras

Construct V=⊕ᵢkvᵢ and W=⊕ᵢkwᵢ in the left-left Yetter–Drinfeld category, their action/coaction and diagonal braidings. Prove c_W(wᵢ⊗wⱼ)=qⱼᵢ⁻¹wⱼ⊗wᵢ and that the positive-negative double braiding is the identity. Construct the two actual Nichols quotients and their transport under datum isomorphisms and nonzero generator scalings. Prove the paired graded comparison gives dim B(W)=dim B(V) in the finite branch. Reuse the supplied Nichols/dual calculus with its opposite/coop adapters, not a symmetric self-pairing on an asymmetric matrix.
Source: ADH Definitions 3.2–3.3 and (3.8)–(3.12); Z §2.4, the definition of U(D_red) preceding Theorem 2.15.
*Needs:* NonsymmetricTannakaReconstruction §5.4; CoalgebraFiltrationsAndChevalley §3.1; DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–0.3; Mathlib finite character groups and tensor products.

### 0.2 Linked presentation and its universal property

Construct U as the quotient of T(V⊕W)#kΓ by the two Nichols ideals and the displayed mixed relations. Prove the ideal is a Hopf ideal, construct its counit and antipode S(vᵢ)=−gᵢ⁻¹vᵢ and S(wᵢ)=−fᵢ⁻¹wᵢ, and prove the universal property for Hopf maps with this full generating family. Normalize ℓᵢ by an actual Hopf isomorphism and prove functoriality for marked reduced-data isomorphisms. A list of relations without a nonzero quotient and basis theorem is not the completed construction.
Source: ADH Definition 3.3, (3.7) and Lemma 3.4; Z (2.13)–(2.15).
*Needs:* §0.1; NonsymmetricTannakaReconstruction §§4.2, 5.4; Mathlib tensor algebras and Hopf ideals.

### 0.3 Triangular decomposition, filtration and embeddings

Prove multiplication B(V)⊗B(W)⊗kΓ→U is a vector-space isomorphism. Construct the connected braided coalgebra/twisted-tensor description giving its pointedness, not an ordinary componentwise tensor coalgebra on braided factors. Prove the separate Nichols and group-algebra maps injective, obtain every ordered PBW basis from the supplier and prove dim U=(dim B(V))²|Γ|. Filter by total Nichols degree and prove gr U≅B(V⊕W)#kΓ, with B(V⊕W) the braided product of the two mutually centralizing Nichols factors. Prove this is the coradical filtration by the primitive-space criterion; construct the degree-zero projection and its comparison with U₀=kΓ.
Source: ADH Theorem 1.11 and Corollaries 3.8–3.9; the coradical comparison is a construction target here.
*Needs:* §§0.1–0.2; CoalgebraFiltrationsAndChevalley §§0.2–0.3, 1.1, 3.1–3.2; DiagonalNicholsAlgebrasAndPointedGeneration §1.2; NonsymmetricTannakaReconstruction §5.4; Mathlib filtered quotients and bases.

## Layer 1: finite duals and actual double quotients

### 1.1 The finite-character skew pairing

Put A=B(V)#kΓ. Give W an auxiliary Γ̂-grading deg(wᵢ)=χᵢ and action γ·wⱼ=γ(gⱼ)⁻¹wⱼ, and put A₋=B(W)#kΓ̂. Prove its braiding agrees with 0.1. Construct the unique skew pairing τ with τ(γ,g)=γ(g)⁻¹, τ(γ,vᵢ)=τ(wᵢ,g)=0 and τ(wᵢ,vⱼ)=−δᵢⱼℓᵢ. Its laws are τ(ab,x)=τ(a,x₁)τ(b,x₂), τ(a,xy)=τ(a₂,x)τ(a₁,y), with both counit laws. Construct the convolution inverse through S and S⁻¹, prove it kills exactly the Nichols radicals and is nondegenerate on the finite bosonizations. The free auxiliary group used in ADH is replaced by Γ̂ with the action just specified; prove factorization through every character-group relation.
Source: ADH (3.19)–(3.22) and Theorem 3.7(1); Z §2.4, the skew-pairing display preceding Theorem 2.15.
*Needs:* §§0.1, 0.3; DiagonalNicholsAlgebrasAndPointedGeneration §§0.2–0.3; HopfBraidingAndDoubles §0.2; Mathlib finite duals, convolution and character orthogonality.

### 1.2 The actual finite-dual isomorphism

Prove a↦τ(a,−) is a Hopf isomorphism A₋≅A∨cop. Verify both opposite coalgebra legs and antipodes, group characters γ↦γ⁻¹, and the value of a degree-one functional on vⱼg. Prove bijectivity from the graded pairing, complete triangular bases and finite dimensions, rather than from the number of displayed generators. Construct its inverse and the induced coordinate-double isomorphism. Compare with the supplier's dual basis and the centre/half-braiding inversion on actual regular modules.
Source: ADH Theorem 3.7 and Corollary 3.9; Z Theorem 2.15, with finite perfect-pairing and full-character specialization proved here.
*Needs:* §§0.3, 1.1; HopfBraidingAndDoubles §§0.2, 3.1–3.2; Mathlib finite-dimensional linear equivalences.

### 1.3 Faithful character graph and quotient identification

Assume the χᵢ generate Γ̂. Prove F:Γ̂→Γ, χᵢ↦fᵢ, is well defined: a character relation implies the f relation by evaluating against all χⱼ and using reduced identities. Prove γF(γ)⁻¹ is central in the auxiliary negative/positive double coordinates of 1.2, construct the graph subgroup ⟨γF(γ)⁻¹⟩ of order |Γ| and prove its intersection with the original Γ factor trivial. Construct both inverse Hopf maps U≅Dₛ(A)/Dₛ(A)(k[graph])⁺, matching every original g,vᵢ,wᵢ and ℓᵢ, and compare the triangular bases. In the source functional coordinates γ maps to γ⁻¹, so the same subgroup is generated by the original functional χᵢ times fᵢ; explicitly prove this inverse-generator conversion. The generation assumption is part of this theorem, not an implicit convention on arbitrary reduced data.
Source: Z Theorem 2.15; ADH Theorem 3.7; the graph/inclusion proof is required explicitly.
*Needs:* §§0.1–0.3, 1.1–1.2; HopfCentralQuotients §§0.1, 1.3–1.4; Mathlib finite character duality and group presentations.

### 1.4 Inherited R and the exact factorizability test

Under 1.3 construct R_U as the quotient of the coevaluation Rₛ, its inverse, leg identities and actual braiding on finite U-modules. Compute the graph bicharacter on generators as χᵢ(fⱼ)χⱼ(fᵢ)=qᵢⱼqⱼᵢ, prove its full-group well-definedness and apply the supplier's character-radical test to characterize factorizability. With separate cyclic orders retain separate congruence moduli; in a common-modulus basis obtain the determinant-unit condition for the symmetric exponent matrix. Construct the inverse-flip native comparison and its effect on u, pivots and twists. No ribbon existence follows just from this nondegeneracy calculation.
Source: Z Theorems 4.4 and 4.6 and Lemma 3.2; the regular-module and graph comparisons are targets here.
*Needs:* §§1.2–1.3; HopfCentralQuotients §§0.2–0.3, 1.1–1.4; HopfBraidingAndDoubles §§1.1, 2.1, 3.1; Mathlib character matrices and ZMod.

## Layer 2: primitives and ribbon pivots on the quotient

### 2.1 Complete grouplikes and skew-primitive spaces

Using the actual coradical filtration prove G(U)=Γ. For each a∈Γ prove P_(a,1)(U)=k(a−1)⊕span{vᵢ:gᵢ=a}⊕span{wᵢ:fᵢ=a}, with a proof that no higher-degree primitive is missing; give translations to P_(a,b). Record the conjugation characters χᵢ and χᵢ⁻¹ and all repeated-degree/repeated-character subspaces. In particular central grouplikes are precisely the common kernel of all χᵢ, hence trivial when they generate Γ̂. Do not claim each primitive is one individual basis generator.
Source: ADH Corollary 3.8; Z proof of Theorem 4.9, replaced by the full subspace computation.
*Needs:* §§0.1–0.3; CoalgebraFiltrationsAndChevalley §§1.1–1.2, 3.1–3.2; Mathlib skewPrimitive and eigenspaces.

### 2.2 Actual subcategories and Hopf quotients

Construct the order-reversing correspondence between two-sided Hopf ideals of finite U and topologizing tensor full subcategories of Rep_fd(U). Use the supplied finite-dual coefficient-subalgebra theorem and double dual to prove every actual subcategory is the image of a quotient module category, with exact fully faithful tensor inclusion. Include the zero ideal/identity image and augmentation ideal/Vec image, and transport actual R and ribbon units. The correspondence classifies embedded subcategories, not abstract tensor-equivalence classes.
Source: Z Theorem 4.9, categorical use; EGNO §§5.2–5.3 through the named reconstruction supplier.
*Needs:* §0.3; NonsymmetricTannakaReconstruction §§6.1–6.3; HopfCentralQuotients §0.2; HopfBraidingAndDoubles §§0.1–0.2; Mathlib finite double duals and restriction of modules.

### 2.3 Pivot construction and ribbon uniqueness

Assume 1.3's faithful characters and supply t∈Γ satisfying χᵢ(t)=qᵢᵢ⁻¹ for every i. Prove S²=Ad_t on all positive and negative generators and on Γ. By 2.1 central grouplikes of the actual U are trivial; prove t²=uS(u⁻¹), construct the unique ribbon unit v=ut⁻¹ and its categorical twist/pivot. In the common-modulus character-basis model solve the explicit linear congruences for t. Alternatively, when every qᵢᵢ has odd order, construct a common odd order for S² on the full generating family and use the supplier's odd-eigenvalue criterion. These are separate sufficient constructions; arbitrary even-order data require the actual pivot solution.
Source: Z Theorems 4.4 and 4.6; HopfCentralQuotients square-root criterion.
*Needs:* §§1.3–1.4, 2.1; HopfCentralQuotients §§2.1–2.4; HopfBraidingAndDoubles §§2.1–2.2; Mathlib conjugation and finite linear congruences.

### 2.4 Isolating a primitive in a nonzero Hopf ideal

Assume the χᵢ generate Γ̂ and all 2|I| signed characters χᵢ,χᵢ⁻¹ are pairwise distinct. For a nonzero proper Hopf ideal J, apply first-layer injectivity to the quotient map. If J meets kΓ nontrivially, identify a nonidentity g killed by its group quotient and use character separation to obtain some vᵢ∈J. Otherwise use Taft–Wilson, the injective degree-zero map and the full primitive spaces of 2.1 to obtain a nontrivial primitive kernel vector; apply normalized finite-group character projections under conjugation to isolate a nonzero scalar multiple of one vᵢ or wᵢ. Prove the projections preserve J. Repeated gᵢ/fᵢ are allowed; repeated signed characters require a different theorem and are not covered by this isolation criterion.
Source: Z proof of Theorem 4.9; full first-layer and eigenspace argument required here.
*Needs:* §§2.1–2.2; CoalgebraFiltrationsAndChevalley §§1.1–1.2; Mathlib finite-group averaging and eigenspace projections.

## Layer 3: proper quotient rigidity and prime ribbon categories

### 3.1 Mixed commutator propagation

Normalize ℓᵢ=1 and suppose qᵢᵢ²≠1. If vᵢ or wᵢ lies in J, the mixed relation gives cᵢ−1∈J, where cᵢ=fᵢgᵢ; conjugation by cᵢ then kills the other generator. Draw an undirected edge i—j when qᵢⱼqⱼᵢ≠1. Since χⱼ(cᵢ)=qⱼᵢqᵢⱼ, prove that a killed pair propagates across each edge, and across the entire graph when connected. Keep scalar nonvanishing in every division, rather than using an unqualified connected Cartan matrix.
Source: Z proof of Theorem 4.9 and Theorem 4.12, with explicit nonvanishing graph.
*Needs:* §§0.2, 2.1, 2.4; Mathlib finite connected graphs and ideals.

### 3.2 Complete proper quotient classification

Under 2.4's character hypothesis, 3.1's qᵢᵢ²≠1 and connected graph, every nonzero proper J contains J₀=⟨vᵢ,wᵢ,cᵢ−1⟩. Prove U/J₀≅k[Γ/⟨cᵢ⟩] with both inverse Hopf maps. Classify all nonzero proper quotient maps by subgroups of Γ/⟨cᵢ⟩, including their kernels and factorization. Retain the separate identity quotient U. If the cᵢ generate Γ, prove the only nonzero proper Hopf ideal is ker ε and the only proper Hopf quotient is k.
Source: Z Theorem 4.9, Corollary 4.10 and Theorem 4.12; identity quotient explicitly retained.
*Needs:* §§2.2, 2.4, 3.1; Mathlib finite group-algebra Hopf quotients and subgroup lattices.

### 3.3 Categorical primeness with actual inclusions

Assume 1.4's factorizability, 2.3's ribbon pivot and 3.2's Γ=⟨cᵢ⟩ endpoint. By 2.2 identify every topologizing tensor full subcategory with either Vec or Rep_fd(U). For finite tensor categories A and B, prove that the Deligne factor functor X↦X⊠𝟙_B is an exact fully faithful tensor functor whose essential image is closed under finite sums, subquotients and both duals. Prove that under an equivalence C≃A⊠B this image is neither Vec nor C when A and B are nontrivial. Hence a nontrivial decomposition of Rep_fd(U) into nondegenerate ribbon factors supplies a proper nontrivial actual tensor inclusion, contradicting that correspondence. Record its dimension through the finite Hopf fibre functor and its inverse-braiding version. The conclusion concerns nondegenerate ribbon finite categories and does not need fusion or a simple-object S-matrix.
Source: Z Corollaries 4.10 and 4.15; the finite Deligne factor-embedding argument is a construction target here.
*Needs:* §§1.4, 2.2–2.3, 3.2; HopfCentralQuotients §0.3; FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5.

## Layer 4: the full H(ω,n) construction

### 4.1 Faithful rank-two datum and arithmetic

Put N=2n with n≥2 and gcd(n,21)=1, take ω primitive of order N and Γ=C_N²=⟨g₁,g₂⟩. Set χ₁(g₁)=ω⁻³, χ₁(g₂)=ω², χ₂(g₁)=ω, χ₂(g₂)=ω⁻³. Choose z with 7z=1 in ZMod N and set f₁=g₁^(5z)g₂^(−3z), f₂=g₁^(3z)g₂^(8z). Prove the reduced identities, fᵢgᵢ≠1, character-basis property, distinctness of the four signed characters and qᵢᵢ²≠1. The exponent matrix Q=[[-3,1],[2,-3]] has det Q=7, det(Q+Qᵀ)=27 and det(I+F)=27/7 modulo N. Prove the central-pair subgroup form nonsingular and ⟨fᵢgᵢ⟩=Γ; construct the matrix inverses, not just a rational determinant calculation.
Source: Z Examples 2.11 and 2.16 and Corollary 4.7.
*Needs:* §§0.1, 1.3–1.4; HopfCentralQuotients §1.1; Mathlib IsPrimitiveRoot, ZMod and matrices.

### 4.2 Positive and negative A₂ Nichols bases

For the positive factor let a=v₁, b=v₁v₂−ωv₂v₁ and c=v₂. Construct the complete presentation aᴺ=bᴺ=cᴺ=0, ba=ω²ab, ca=ω⁻¹(ac−b), cb=ω²bc, and prove the ordered aⁱbʲcᵏ basis, 0≤i,j,k<N. Prove these relations agree with both quantum Serre relations and the three-root height calculation; root self-braidings have order N because 3 is coprime to N. For the negative factor use ā=w₁, b̄=w₁w₂−ω⁻²w₂w₁, c̄=w₂; give āᴺ=b̄ᴺ=c̄ᴺ=0, b̄ā=ω⁻¹āb̄, c̄ā=ω²(āc̄−b̄), c̄b̄=ω⁻¹b̄c̄ and the same ordered basis. Prove both presentations by the supplied complete diagonal theorem, not by copying just their stated dimensions.
Source: Z Example 2.13 with (2.8)–(2.9), and Example 2.16; negative coefficients derived from q_W(i,j)=qⱼᵢ⁻¹.
*Needs:* §§0.1, 4.1; DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.2, 2.1–2.2; Mathlib noncommutative algebra presentations.

### 4.3 Full Hopf presentation, basis and R

Construct H(ω,n)=U for 4.1's reduced datum and ℓᵢ=1. Include all group, conjugation, mixed, positive and negative relations, counit and antipode, and prove the ordered āᵖb̄ᑫc̄ʳaⁱbʲcᵏg basis with all six exponents in [0,N) and g∈Γ. Prove dimension N⁸, G(H)=Γ, the full skew-primitive profile, and the coordinate double-quotient Hopf isomorphism retaining the original Γ inclusion. Construct R from the complete dual basis and graph quotient, with its actual inverse-flip native comparison. A scalar determinant check does not replace the construction of this Hopf/R object. `Suggested.lean` gives the generators `HGen`, the relations `HRel` and the dimension statement `finrank_hOmega`; its helpers `hQ`, `hG`, `hV`, `hW`, `hB`, `hB'` and `hPaired` record the exponent matrix, generator images, positive and negative root vectors and the elements fᵢgᵢ.
Source: Z Example 2.16, Theorem 2.15 and Corollary 4.7.
*Needs:* §§0.2–0.3, 1.1–1.4, 2.1, 4.1–4.2; Mathlib finite bases and Hopf quotient maps.

### 4.4 Explicit pivot, unique ribbon and primeness

Solve χ₁(t)=χ₂(t)=ω³ by taking t=g₁^(−15z)g₂^(−12z). Verify −3(−15z)+2(−12z)=3 and (−15z)−3(−12z)=3 modulo N, and prove S²=Ad_t on every generator. Construct the unique ribbon unit ut⁻¹ with twist t u⁻¹. The scalar mixed graph has off-diagonal value ω³≠1 and diagonal ω⁻⁶≠1; apply the complete quotient theorem and ⟨fᵢgᵢ⟩=Γ to prove prime ribbon finite representation categories in both braiding conventions. Compute the FP dimension N⁸ through the actual Hopf representation comparison. The field remains characteristic zero and n=1 is excluded.
Source: Z Corollaries 4.7 and 4.15; explicit pivot and all quotient hypotheses proved here.
*Needs:* §§2.2–2.4, 3.1–3.3, 4.1–4.3; HopfCentralQuotients §§2.1–2.2; Mathlib integer powers and primitive roots.

## Worked examples

- At n=2, N=4 and z=3, f₁=g₁³g₂³, f₂=g₁ and t=g₁³. H has dimension 65536. A repeated skew degree f₂=g₁ does not invalidate the primitive-isolation theorem: its two signed characters are distinct. This tests the difference between a degree and a conjugation character.
- At n=5, N=10 and z=3, f₁=g₁⁵g₂, f₂=g₁⁹g₂⁴ and t=g₁⁵g₂⁴. H has dimension 100000000. The pivot is checked on both vᵢ and wᵢ; it is not the ribbon unit itself.
- For Γ=C₆, χ(g) a primitive cube root and f=g, the pair in the double has cube g³. Its quotient kills a nonidentity original grouplike. This input fails the faithful-character hypothesis of 1.3 and detects an unjustified original-group inclusion.
- A connected graph with a nontrivial common character kernel cannot supply 2.4's group-kernel argument. Likewise qᵢᵢ²=1 does not supply scalar propagation from one signed generator to its mate. Both guards are essential to the stated rigidity criterion.
- The zero ideal always supplies the identity quotient, including for prime H. Its augmentation ideal supplies k. These endpoints test a false literal statement that every quotient of a nontrivial H is a group quotient.

## Scope and ownership

This roadmap owns finite reduced-data linked quotients, their actual finite-character double comparison, full primitive profile, guarded quotient rigidity and the complete H(ω,n) prime ribbon construction. The suppliers own general Nichols/root theory, coradicals, ordinary finite doubles and generic central quotient/ribbon theory. No supplier theorem is respecified merely under a new name.

General finite nonsemisimple centralizer theory and the equivalence between this factor-decomposition notion of prime and the topologizing-subcategory notion of Z Definition 2.4 belong to BraidedFusionAndModularData Layer 5; neither is imported into §3.3.

K(α,n), the all-small-quantum-group tensor non-equivalence statement and the comparison with Laugwitz–Walton's four-ribbon family are outside this roadmap. The printed K matrix and its named root expressions require a separate complete Nichols computation. The general repeated-signed-character quotient problem, arbitrary reduced-datum double realization without the character-graph hypothesis, nonprincipal lifting classification and positive-characteristic analogues are also outside its scope. No excluded subject is implicit final-layer work.

## Exact supplier contracts

### From DiagonalNicholsAlgebrasAndPointedGeneration

Sections 0.1–0.3 supply diagonal realizations, paired calculus and normalized positive/negative relations; §§1.1–1.2 and 2.1–2.2 supply roots, complete PBW and defining presentations. Here Layer 1 proves the ordinary finite Hopf double comparison with a faithful finite-character graph; the diagonal formal double alone does not prove it.

### From CoalgebraFiltrationsAndChevalley

Sections 0.2–0.3, 1.1–1.2 and 3.1–3.2 supply coradical gradings, Taft–Wilson, first-layer injectivity and actual Nichols/bosonization primitives. Here 0.3 proves the linked quotient's graded comparison and 2.1 gives its full primitive profile, including repeated degrees.

### From HopfBraidingAndDoubles and HopfCentralQuotients

The former's 0.1–0.2, 1.1, 2.1–2.2 and 3.1–3.2 supply finite representations, finite dual/R/double dictionaries and centre conventions. The latter's 0.1–0.3, 1.1–1.4 and 2.1–2.4 supply actual central graph quotient, mixed-modulus factorizability and ribbon pivots. Centre-free grouplikes are proved on U here; they are not inherited from a different algebra without proof.

### From NonsymmetricTannakaReconstruction

Sections 4.2 and 5.4 supply Hopf convolution twists, Yetter–Drinfeld modules and bosonization. Sections 6.1–6.3 supply finite coefficient-subalgebra and quotient comparisons. Here 2.2 explicitly dualizes to finite left module categories and their embedded subcategories.

### From FiniteTensorAndExactModuleCategories

Sections 0.1, 0.4 and 0.5 supply finite algebra models, finite Deligne products and finite tensor Frobenius–Perron dimension. Section 3.3 proves the exact fully faithful Deligne factor embedding and its topologizing essential image from this product structure. No fusion hypothesis is imported into the prime theorem here.

### From Mathlib and Tau Ceti

Adopt `HopfAlgebra`, `Ideal.IsHopfIdeal`, native Hopf quotients and `Coalgebra.IsSkewPrimitiveElem`, group and monoid algebras, `TensorProduct`, finite bases, `Representation`, character homomorphisms, `IsPrimitiveRoot`, `ZMod` and matrices. Suggested.lean states the dimension of H(ω,n) on its presentation by Mathlib's `FreeAlgebra` and `RingQuot`, and names the headline theorems that lack a carrier at the pins. There is no placeholder Prop standing for an unstated axiom.

## References

- [ADH] N. Andruskiewitsch, D. Radford and H.-J. Schneider, [Complete reducibility theorems for modules over pointed Hopf algebras](https://arxiv.org/abs/1001.3977v1), §§1 and 3: reduced data, skew pairing, cocycle quotient and triangular decomposition, cited above by printed number. Published in J. Algebra 324 (2010), 2932–2970. Its generic complete-reducibility and infinite highest-weight theory is not used here.
- [Z] K. Zhou, [Constructing Modular Tensor Categories with Hopf Algebras](https://arxiv.org/abs/2403.02643v2), §§2.3–2.4 and 4: reduced data, Theorem 2.15, H presentations and ribbon/prime passages. Exact negative-generator laws, character-graph inclusion, primitive subspaces, nonzero-ideal endpoints and even-order pivot are specified above.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, Tensor Categories, AMS 2015, §§1.13, 5.2–5.3, 7.14–7.15 and 8.25, via the coradical, reconstruction, finite-double and Nichols suppliers.

Authorship: Jin-Cheng Guu <jcguu95@gmail.com>; aided by Muse Spark and Codex.
