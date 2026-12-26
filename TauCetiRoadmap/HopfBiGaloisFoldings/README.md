# Roadmap: coherent Hopf bi-Galois foldings

**Summary.** Over an algebraically closed field of characteristic zero, this roadmap reconstructs a finite-dimensional Hopf algebra from a finite group of finite-dimensional bi-Galois objects with specified coherent cotensor isomorphisms. Its representation category is faithfully graded by that group, with neutral component the representations of the original Hopf algebra. It proves the inverse construction from central group algebras of grouplikes, specializes to Nichols algebras over central extensions of finite abelian groups, and transports compatible liftings through the construction.

NonsymmetricTannakaReconstruction supplies bi-Galois objects, cotensor equivalences of comodule categories, Yetter–Drinfeld modules and bosonizations. CoalgebraFiltrationsAndChevalley supplies Nichols algebras of arbitrary Yetter–Drinfeld modules and coradical filtrations. TensorMoritaAndCentres supplies balanced products of finite module categories. HopfCentralQuotients supplies the quotient of a finite-dimensional Hopf algebra by a central group algebra of grouplikes, and PrincipalDiagonalHopfLiftings supplies diagonal liftings used in the final comparison. Layer 0 fixes coherent data; Layer 1 reconstructs the Hopf algebra; Layer 2 identifies its graded representation category and the inverse construction; Layer 3 gives central-extension Nichols foldings; Layer 4 treats compatible filtered liftings.

## Conventions

- k is algebraically closed of characteristic zero. H is a finite-dimensional Hopf algebra. K is a finite group, not assumed abelian. Every B_t is a nonzero finite-dimensional (H,H)-bi-Galois object. Modules are finite-dimensional left modules; comodules and cotensor products follow NonsymmetricTannakaReconstruction's right-comodule convention.
- Cotensor products use the right coaction of the first factor and the left coaction of the second. A coherent system includes B_1=H, bicomodule algebra isomorphisms δ_(t,u):B_(tu)≅B_t□_H B_u, and unit and associativity equations. Under the inclusions into triple tensor products, (δ_(t,u)⊗id)δ_(tu,v)=(id⊗δ_(u,v))δ_(t,uv). The unit maps are the specified coactions. A homomorphism to isomorphism classes alone is insufficient.
- A=⊕_t B_t has componentwise algebra multiplication: distinct components multiply to zero and 1_A=∑_t 1_(B_t). Its coproduct is built from δ. This is not a group-graded algebra multiplication B_t B_u⊂B_(tu).
- In the central-extension specialization, 1→Σ→G→Γ→1 has finite abelian Σ and Γ. Write K=Σ̂=Hom(Σ,kˣ), retaining the character group explicitly. The eigenspaces of the K-action on a Nichols module are indexed by Σ; the representation components of the reconstructed Hopf algebra are indexed by K.
- Hopf convolution cocycles, scalar group cocycles and Drinfeld twists are distinct. The Nichols specialization uses abelian Γ and the compatible action factor σ(g,h)/σ(h,g). Its tensorator is J_σ(x_g⊗y_h)=σ(g,h)x_g⊗y_h.
- In Layer 3, B_t=H_(σ_t) is H with the multiplication a·b=a₁b₁σ_t⁻¹(a₂,b₂), the left coaction Δ_H and the right coaction (id⊗u_t)Δ_H, as in ALS Remark 3.4(b). With this presentation the grouplikes of B_t multiply by g·h=σ_t(g,h)⁻¹gh, so p∈Σ acts on the block B_t by t(p)⁻¹, and 1_(B_t) corresponds to the idempotent e_(t⁻¹) of §0.3.
- ALS means Angiono–Lentner–Sanmarco, arXiv:2206.10726v1; L means Lentner, arXiv:1306.5684v3; FMM means Femić–Mejía Castaño–Mombelli, arXiv:1402.2955v1. Numbers below are the printed theorem and section numbers of those versions. They identify the actual construction, not proofs already formalized.

## Layer 0: coherent input and central characters

### 0.1 Finite bi-Galois and cotensor comparison

Consume the nonzero bicomodule-algebra and bijective Galois-map definitions and cotensor equivalences from the supplier. Build the finite-dimensional restriction, units H□_H B≅B≅B□_H H, associativity of cotensor products and their algebra/bicomodule compatibility. Prove dim B=dim H from the bijective canonical map and nonzeroness. Construct inverse bi-Galois objects with explicit opposite-algebra and antipode conventions, and both cotensor evaluation isomorphisms. These comparisons are the data used in §§0.2 and 1.3, not merely equalities of isomorphism classes.

Source: ALS Remark 3.4; FMM §§2 and 4; Schauenburg as cited there.

*Needs:* NonsymmetricTannakaReconstruction §§7.1–7.2; HopfologicalAlgebra §1.2; Mathlib tensor products, equalizers, finite-dimensional algebras and opposite algebras.

### 0.2 Coherent finite systems

Define coherent systems with the full data and equations in Conventions, isomorphisms of systems, and transport along a group isomorphism. Build the trivial system B_t=H with δ induced by Δ_H. Prove invariance under compatible bicomodule algebra changes of coordinates. Construct the maps into ordinary tensor products and prove the associativity equations there imply the cotensor equations by injectivity. Give the compatibility of δ_(1,t), δ_(t,1) with both coactions and the coherent comparison with the inverse object B_(t⁻¹).

Source: ALS §6.3; L Remark 3.9.

*Needs:* §0.1; Mathlib finite groups and monoidal coherence.

### 0.3 Central extensions and Fourier idempotents

For a central extension of finite abelian Γ by Σ, construct a normalized section s, its Σ-valued cocycle τ(g,h)=s(g)s(h)s(gh)⁻¹, and the scalar cocycles σ_t=t∘τ for t∈Σ̂. Prove the cocycle equations and multiplicativity in t. Construct e_t=|Σ|⁻¹∑_(p∈Σ)t(p)⁻¹p in kΣ, prove e_t e_u=0 for t≠u, e_t²=e_t and ∑_t e_t=1. Construct the Fourier Hopf isomorphism kΣ≅k^(Σ̂) by p↦(t↦t(p)). Character separation and the count |Hom(Σ,kˣ)|=|Σ| are Mathlib's `CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity` and `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`, which apply to k because it is algebraically closed of characteristic zero. Character orthogonality over k, the idempotent identities, Fourier inversion and the Hopf isomorphism are targets here; complex analytic Fourier APIs are not a substitute for these algebraic-field statements.

The matching prototypes in `Suggested.lean` are `blockIdempotent`,
`blockIdempotent_mul_of_ne`, `fourierIdempotent`, `single_mul_fourierIdempotent`,
`fourierIdempotent_mul_self` and `fourierIdempotent_mul_of_ne`. The first two distinguish the
component idempotents of §1.1 from the Fourier idempotents in kΣ; the remaining four use the
inverse-character convention fixed above.

Source: ALS §3.2, Theorem 3.7; L §3.2.

*Needs:* Mathlib finite abelian groups, `CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity`, `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`, monoid homomorphisms, group algebras, finite sums and tensor products.

## Layer 1: reconstructed Hopf algebra

### 1.1 Componentwise algebra and tensor decomposition

Construct A=⊕_t B_t and its central orthogonal idempotents e_t=1_(B_t). Give projections, inclusions, the finite product comparison, and A⊗A≅⊕_(t,u)(B_t⊗B_u). Prove dim A=|K| dim H. Construct algebra maps from the component data without identifying the units of separate blocks. The component inclusions are not individually unital algebra maps into A.

Source: ALS Theorem 3.7 and §6.3; L Remark 3.9.

*Needs:* §§0.1–0.2; Mathlib finite products, direct sums, algebra maps and tensor products.

### 1.2 Coproduct and counit

Define Δ_A on B_t by the sum of the inclusions of δ_(u,v) over uv=t. Set ε_A to ε_H on B_1 and zero on all other components. Prove Δ_A and ε_A are unital algebra maps and satisfy coassociativity and counit laws, using exactly the equations of §0.2. Compute Δ_A(e_t)=∑_(uv=t)e_u⊗e_v and ε_A(e_t)=1 if t=1 and 0 otherwise. Establish all projection formulas, so later module tensor products can be computed blockwise.

Source: ALS Theorem 3.7, §6.3; L Remark 3.9.

*Needs:* §§0.2, 1.1; Mathlib `Bialgebra` and tensor-product associators.

### 1.3 Antipode from inverse Galois maps

Construct S_A:B_t→B_(t⁻¹) using the translation maps of the two bijective Galois maps and the coherent inverse comparisons of §0.2. Prove both convolution inverse equations against §1.2's counit; on nonneutral blocks both convolution products vanish, and on B_1 they are ε_H times 1_A. Prove anti-multiplicativity, anti-comultiplicativity and restriction S_A|_(B_1)=S_H. Package the native Hopf algebra, prove bijectivity of its antipode and naturality under coherent-system isomorphisms. Invertibility of the isomorphism classes is not used as a replacement for this construction.

Source: Lentner's thesis (second corrected version, February 2013), Definitions 1.4–1.5 (printed p. 33), Theorem 1.6 (p. 36), Definition 1.9 (p. 37), Lemma 1.11 and Corollary 1.12 with proof (pp. 38–39); ALS §6.3 and L Remark 3.9 restate the construction. The thesis fixes k=ℂ; the construction over the standing field k is a target here. The cotensor maps ι in Definition 1.9 have direction opposite to δ, so use δ=ι⁻¹.

*Needs:* §§0.1–0.2, 1.1–1.2; HopfologicalAlgebra §1.2; Mathlib `HopfAlgebra`, convolution and opposite maps.

### 1.4 The central exact sequence

Construct the central Hopf injection k^K→A by characteristic functions sent to e_t and the Hopf quotient π:A→H by projection to B_1. Prove ker π=(k^K)^+A=⊕_(t≠1)B_t, identify both π-coinvariant subalgebras with k^K, and prove A is faithfully flat over k^K using its nonzero blocks. Give the canonical Hopf-Galois map A⊗_(k^K)A→A⊗H and its inverse from the component Galois maps. State exactness with these maps, not as an exact sequence of underlying vector spaces.

The grouplikes of the central function Hopf subalgebra are
G(k^K)=Hom(K,kˣ): the grouplike equation is exactly χ(uv)=χ(u)χ(v), together with
χ(1)=1. Every such character factors through K_ab=K/[K,K]. Under the standing hypotheses on
k, the characters of the finite abelian group K_ab form a basis of k^(K_ab), so their span inside
k^K is the subalgebra of functions constant on cosets of [K,K]. For example, when K=S₃ the sign
character is a nontrivial grouplike and the span consists of the functions constant on the two
cosets of A₃.

Applying HopfCentralQuotients §0.1 to this full central grouplike subgroup gives the block
quotient ⊕_(t∈[K,K]) B_t, because the augmentation ideal of k^(K_ab) kills precisely the
blocks outside the identity coset. Thus it gives H=B_1 exactly in the abelian case; for K=S₃ it
leaves the three A₃-indexed blocks. Use that supplier to obtain the quotient, coinvariant and
exact-sequence statements, dim H=dim A/|K| and faithful flatness when K is abelian, and prove here
only the identification of its quotient with the projection to B_1. For arbitrary K prove the
projection to B_1 and its kernel, coinvariants, faithful flatness and canonical-map inverse
blockwise; quotienting by the central grouplikes is not a substitute.

Source: Lentner's thesis (second corrected version, February 2013), Theorem 1.13 and proof, printed p. 39, for the kernel and coinvariant identities of the bi-Galois realization over ℂ; L Remark 3.9 and ALS §6.3. Faithful flatness, the dimension formula and the canonical-map inverse are not conclusions of that theorem; they come from the supplier or the blockwise proofs above. The grouplike and
commutator-block quotient calculations follow directly from the displayed coproduct and the
finite-abelian character duality cited in §0.3.

*Needs:* §§0.3, 1.1–1.3; HopfCentralQuotients §0.1; Mathlib ideals, quotients, tensor products over algebras and flat modules.

## Layer 2: graded representations and inverse reconstruction

### 2.1 Faithful representation grading

Construct Rep(A)_t as modules on which e_t acts as identity. Prove every finite module is the direct sum of these components, morphisms between distinct components vanish, Rep(A)_t≃B_t-Mod, tensor products of components t,u lie in tu, the unit lies in component 1 and duals lie in inverse components. Prove every component is nonzero and the neutral tensor category is Rep(H), via π. This is a K-grading of the tensor category, even though A's algebra multiplication is componentwise.

Source: ALS Remark 3.8; FMM §§2 and 4.

*Needs:* §§1.1–1.4; QuantumGroups §8.5; HopfologicalAlgebra §2.1; FiniteTensorAndExactModuleCategories §§0.1–0.2, 1.1; Mathlib module decompositions and rigid categories.

### 2.2 Exact invertible component bimodules

For an (H,H)-bi-Galois object B construct the left and right Rep(H)-actions on B-Mod from its coactions, including the commuting action constraint. Prove exactness in the module-category projectivity sense, and construct both inverse balanced-product equivalences using the inverse object of §0.1. Identify these actions with the neutral-component tensor actions from §2.1. Separately identify the cotensor tensor autoequivalence of Comod(H); do not identify B-Mod with that functor or assume Rep(H) is semisimple.

Source: FMM Lemma 4.1, Theorem 2.7; ALS Remark 3.8.

*Needs:* §§0.1, 2.1; FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2; TensorMoritaAndCentres §§2.1–2.2; NonsymmetricTannakaReconstruction §7.2.

### 2.3 Balanced product and coherence

Construct B_t-Mod ⊠_(Rep(H)) B_u-Mod ≃ (B_t□_H B_u)-Mod and the comparison via δ_(t,u) with B_(tu)-Mod. Prove that it is induced by §2.1's actual tensor product, with the specified left/right action and opposite conventions. Prove associativity and unit diagrams for these equivalences commute, producing the coherent invertible bimodule system of the graded category. Do not claim that the map from bi-Galois isomorphism classes to the Brauer–Picard group is injective; its kernel can contain inner objects.

Source: FMM Theorem 2.7, Lemma 4.1, Theorem 4.5; ALS Remark 3.8.

*Needs:* §§0.2, 2.1–2.2; TensorMoritaAndCentres §2.1.

### 2.4 Recovering the system from a central group of grouplikes

Let K be abelian. For a finite-dimensional Hopf algebra A with a finite subgroup Σ of central grouplikes, put K=Σ̂, so that kΣ≅k^K, and H=A/(kΣ)^+A. Take the quotient Hopf algebra, its coinvariants, dim H=dim A/|Σ| and faithful flatness of A over kΣ from HopfCentralQuotients §0.1. Recover B_t=e_tA with e_t the Fourier idempotents of §0.3. Prove their nonzeroness, both H-Galois properties of each block, and that the projected coproduct gives bicomodule algebra isomorphisms B_(tu)≅B_t□_H B_u. Prove the unit and associativity conditions, construct the isomorphism with the original A and prove both reconstruction composites are naturally isomorphic to the identity. Prove the bi-Galois property of the blocks from the canonical map, rather than assuming arbitrary central algebra blocks are Galois objects. The inverse construction for a central function algebra k^K with K nonabelian is not stated: the sources read here state it only for a central subgroup Σ.

Source: ALS §6.3; Lentner's thesis (second corrected version, February 2013), Theorem 3.6 and proof, printed pp. 59–60. The original theorem assumes a finite-dimensional pointed Hopf algebra over ℂ. This section retains the more general nonpointed construction over k as a target, using the central-quotient supplier and a general blockwise Galois/descent proof; it is not a direct application of that theorem.

*Needs:* §§0.1–0.3, 1.1–1.4; HopfCentralQuotients §0.1; Mathlib Hopf ideals, quotient coactions, direct sums and tensor products over algebras.

## Layer 3: central-extension Nichols foldings

### 3.1 Abelian cocycle action and folding data

For Γ abelian and σ∈Z²(Γ,kˣ), construct F_σ on Yetter–Drinfeld modules with action g·_σ x_h=σ(g,h)σ(h,g)⁻¹g·x_h and tensorator J_σ from Conventions. Prove the action, tensorator and braided-monoidal equations, F_ηF_σ=F_(ησ), gauge transport, and extension of σ along the bosonization projection. For M, construct folding data u_t:F_(σ_t)(M)≅M with u_1=id and u_t∘F_(σ_t)(u_u)=u_(tu). Extend u_t to the Hopf algebra isomorphism u_t:H^(σ_t)→H from the cocycle twist of H=B(M)#kΓ that is u_t on M and the identity on Γ. Build the bi-Galois objects B_t=H_(σ_t) in the presentation fixed in Conventions. Take δ_(t′,t″)=(id⊗u_(t′))Δ_H:B_(t′t″)→B_(t′)□_H B_(t″), with the index of the first factor, and prove it is a bicomodule algebra isomorphism satisfying the coherence equations of §0.2. ALS Remark 3.4(c) and Theorem 3.7 display the index of the second factor. In this presentation that map is not cotensor-valued and the resulting coproduct is not coassociative, so the displayed index is not used.

**Check.** Perform this formula check in the tensor bosonization T(M)#kΓ, before taking a
Nichols quotient. Take Γ=1, so every σ_t=1, and let M=kx with u_t(x)=t(p)⁻¹x for some p≠1.
Writing x_t for x in the corresponding tensor-level block, the first-index coproduct
Δ(x_t)=∑_(t′t″=t)(x_(t′)⊗1_(t″)+t′(p)⁻¹1_(t′)⊗x_(t″)) is coassociative. For the
second-index formula, with t″(p)⁻¹ in place of t′(p)⁻¹, the coefficient of
1_(t₁)⊗x_(t₂)⊗1_(t₃) is t₂(p)⁻¹ in (Δ⊗id)Δ and t₂(p)⁻¹t₃(p)⁻¹ in
(id⊗Δ)Δ. This check neither uses nor asserts finite-dimensionality of B(M); the
finite-dimensional Nichols-algebra hypothesis remains in §3.3.

Source: ALS Definition 3.2, Remark 3.4, Lemma 3.1; L Definitions 3.2 and 3.5.

*Needs:* §§0.1–0.3; NonsymmetricTannakaReconstruction §§4.2, 5.4, 7.1–7.2; CoalgebraFiltrationsAndChevalley §3.1; Mathlib group cocycles and tensor products.

### 3.2 The folded Yetter–Drinfeld module

Diagonalize the Σ̂-action u on each Γ-homogeneous part, writing M_h^p={x∈M_h | u_t(x)=t(p)⁻¹x for all t}. Define M̃_g=M_(πg)^(g s(πg)⁻¹), with G-action pulled back from Γ. Prove that for x∈M_h^p and g∈Γ one has u_t(g·x)=t([s(g),s(h)]p)⁻¹g·x, so g·M_h^p=M_h^([s(g),s(h)]p). Deduce the direct-sum grading, G·M̃_h=M̃_(ghg⁻¹), triviality of the Σ-action, and equality of the underlying braided vector spaces M̃ and M. Construct the induced graded braided Hopf algebra comparison B(M̃)≅B(M), retaining the different ambient group gradings.

The inverse eigenvalue is forced by the direction of u_t. ALS Theorem 3.6 states the eigenvalue t(p) together with u_t:F_(σ_t)(M)→M. Then g·M_h^p=M_h^([s(g),s(h)]⁻¹p), which agrees with the required degree only when [s(g),s(h)]²=1. L Theorem 3.6 uses twisted symmetries in the direction M→M_σ (L Remark 3.4), where its proof (Claim 1) gives the eigenvalue t(p). All examples in ALS have Σ of order two, where the two conventions agree.

**Check.** Let Γ=C₃×C₃=⟨a,b⟩, G the Heisenberg group of order 27 with s(aⁱbʲ)=AⁱBʲ and z=ABA⁻¹B⁻¹, Σ=⟨z⟩, and t(z)=ω a primitive cube root of unity. Let M=kx₀⊕kx₁⊕kx₂ in degree b with a·xᵢ=ωⁱxᵢ, b·xᵢ=ωxᵢ and u_t(xᵢ)=xᵢ₊₁ (indices mod 3). Since [s(a),s(b)]=z and t(z)=ω, u_t(a·_(σ_t)xᵢ)=ωⁱ⁺¹xᵢ₊₁=a·u_t(xᵢ), so this is folding data. The vector v=x₀+x₁+x₂ is fixed by u_t, so v∈M̃_B. The vector a·v=x₀+ωx₁+ω²x₂ has u_t-eigenvalue ω²=t(z)⁻¹, so a·v∈M̃_(zB)=M̃_(ABA⁻¹). With ALS's eigenvalue convention a·v would lie in M̃_(z⁻¹B) instead.

Source: ALS Remark 3.5, Theorem 3.6; L Theorem 3.6 and its proof, Remark 3.4, Corollary 3.8.

*Needs:* §§0.3, 3.1; NonsymmetricTannakaReconstruction §5.4; CoalgebraFiltrationsAndChevalley §3.1; Mathlib finite-dimensional representations and eigenspace decompositions.

### 3.3 Fourier bosonization comparison

For finite-dimensional B(M), construct the isomorphism A≅B(M̃)#kG of Hopf algebras, where A is the reconstruction of §3.1's coherent system. On degree zero send s(h) to ∑_t h in B_t and p∈Σ to ∑_t t(p)⁻¹1_(B_t), so that e_(t⁻¹) goes to 1_(B_t), and prove this is an algebra isomorphism kG≅⊕_t kΓ⊂A with the twisted products of Conventions. Send a Nichols generator x∈M̃_g to the family (x)_t with the same vector x in every block. Prove that this family is (g,1)-skew-primitive for the coproduct of §3.1, that conjugation by the image of s(h) acts on it as h acts on x, and all smash-product and Nichols relations, coproduct and antipode compatibility, surjectivity and equal dimensions. Transport the representation grading of §2.1 to the central Σ-characters of Rep(B(M̃)#kG): the component t, on which 1_(B_t) acts as the identity, is the one on which Σ acts by the character t⁻¹.

**Check.** In degrees at most three of T(M)#kΓ for the order-27 data of §3.2, (v)_t is
(B,1)-skew-primitive, (a·v)_t is (zB,1)-skew-primitive, and the tensor-level image of the
reconstructed generators conjugates (v)_t to (a·v)_t. In the same tensor bosonization, the
second-index coproduct displayed in ALS Theorem 3.7 is neither coassociative nor an algebra map.
These are statements about the tensor-level formulas and do not assert that the Nichols algebra
B(M) in this order-27 example is finite-dimensional. The finite-dimensionality assumption in the
opening sentence of this section is retained for the Hopf isomorphism and dimension argument.

Source: ALS Theorem 3.7; L Theorem 3.6 and Remark 3.9.

*Needs:* §§0.3, 1.1–1.4, 2.1, 3.1–3.2; NonsymmetricTannakaReconstruction §5.4; CoalgebraFiltrationsAndChevalley §3.1.

### 3.4 Change of section and a split sanity check

For s'(h)=a(h)s(h) with a:Γ→Σ normalized, construct the coboundary change of τ and the scalar cocycle changes σ'_t=σ_t·∂(t∘a). For abelian Γ the coboundary ∂(t∘a) is symmetric, so F_(σ'_t)=F_(σ_t) as Yetter–Drinfeld modules. Prove that u'_t=t(a(h))u_t on M_h is folding data for s', that M'^q_h=M_h^(qa(h)) and that M̃'=M̃ as G-graded Yetter–Drinfeld modules. Construct the gauge comparison of the two coherent systems realizing this. Prove naturality of the Fourier Hopf comparison and graded representation category. For τ=1 and u_t=id, prove M̃ is supported on the section Γ, A≅H⊗kΣ and the reconstructed category is Rep(H)⊠Rep(Σ), graded by Σ̂. Require the coherent trivial action, not merely the same cohomology classes of cocycles.

Source: L §3.2 normalizes s(1)=1 and shows that a change of section preserves the commutator form; ALS §3.2. The formulas for u'_t, the gauge comparison and the Fourier transport in the inverse-eigenvalue convention of §3.2 are targets here, not quoted results.

*Needs:* §§0.3, 2.1, 3.1–3.3; FiniteTensorAndExactModuleCategories §0.4; Mathlib coboundaries and tensor products.

## Layer 4: compatible filtered liftings

### 4.1 Filtered coherent systems

For a lifting H' of a Nichols bosonization H, equip every bi-Galois component and δ map with filtrations compatible with multiplication, coactions and tensor products. Include specified identifications gr(B'_t)≅B_t and strict filtered comparison isomorphisms gr(B'_t□_(H')B'_u)≅gr(B'_t)□_H gr(B'_u), compatible with gr(δ), as part of the input data. These comparisons are not automatic for arbitrary filtered equalizers. Construct the folded Hopf algebra A' and show that it is a lifting of §3.3's bosonization. For lifting cocycles and folding maps that preserve those cocycles, construct the filtered components and prove each required cotensor and coherence comparison; neither an associated-graded symmetry nor a group-only cocycle automatically supplies the filtered data.

Source: ALS §6.3.

*Needs:* §§0.2, 1.1–1.4, 3.1–3.3; PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3; CoalgebraFiltrationsAndChevalley §§0.2, 3.1; Mathlib filtered algebras and tensor products.

### 4.2 Central liftings and the scope of the comparison

For a lifting A' with a specified finite subgroup Σ of central grouplikes and quotient H' from HopfCentralQuotients §0.1, recover its coherent Σ̂-system via §2.4, indexed as B_t=e_(t⁻¹)A' to match the presentation of Layer 3, and prove that reconstruction gives A'. When its filtered components satisfy §4.1's comparison, identify the graded algebra with the Nichols folding. Prove this criterion retains nontrivial component cocycles on Nichols generators, rather than restricting all deformations to scalar group cocycles. In the smallest doubled-A₂ example of ALS, compute the symmetric and antisymmetric root-power parameters under the change x̃_i=z_i+q_ij z_(underlined i), x̃_(underlined i)=z_i−q_ij z_(underlined i); check the displayed vanishing guards and identify their central-character blocks. This example tests why group-only cocycles do not exhaust compatible foldings. No general lifting classification over arbitrary nonprincipal ambient groups is asserted.

Source: ALS §6.3, Example 6.5.

*Needs:* §§0.3, 2.4, 3.3, 4.1; HopfCentralQuotients §0.1; PrincipalDiagonalHopfLiftings §§1.2, 3.2–3.3; Mathlib finite algebra presentations and filtered quotients.

## Worked examples

- H=k and the trivial coherent system gives A=k^K. For nonabelian K, its representation category
  Vec_K distinguishes the function Hopf algebra from kK and detects the order uv in the coproduct. If
  K=S₃, the sign function is a nontrivial grouplike of k^K, its grouplikes span the functions
  pulled back from S₃/A₃, and the corresponding central-grouplike quotient retains the three
  A₃-indexed blocks rather than only the neutral block.
- With K=C₃, Δ(e_1)=e_1⊗e_1+e_a⊗e_(a²)+e_(a²)⊗e_a. The counit vanishes on e_a and e_(a²); assigning ε=ε_H to every block violates the counit law.
- For Σ=C₃ and primitive cube root ζ, e_t=(1+t(p)⁻¹p+t(p)⁻²p²)/3. Multiplication by p has eigenvalue t(p), detecting both normalization and inverse-character convention.
- A Taft Hopf algebra is a permissible nonsemisimple H; its regular bi-Galois system gives Rep(H)⊠Vec_K. No fusion hypothesis is introduced by the component comparison.

## Scope and ownership

This roadmap owns coherent finite bi-Galois reconstruction, its central exact sequence, the graded representation realization, central-extension Nichols comparison and compatible filtered folding. General bi-Galois objects, cocycle twisting and cotensor comodule equivalence belong to NonsymmetricTannakaReconstruction. General balanced products and Morita witnesses belong to TensorMoritaAndCentres. Nichols algebras of arbitrary Yetter–Drinfeld modules belong to CoalgebraFiltrationsAndChevalley. The quotient of a finite-dimensional Hopf algebra by a central group algebra of grouplikes, with its coinvariants, dimension and faithful flatness, belongs to HopfCentralQuotients. Applied to the grouplikes of k^K it yields the commutator-block quotient ⊕_(t∈[K,K])B_t; it yields the neutral block H only when K is abelian. This roadmap adds the bi-Galois blocks, the canonical-map inverse and the blockwise projection to H for arbitrary K. Diagonal Nichols classification and principal lifting classification belong to their suppliers.

ALS §6.3 restates the forward construction for an abelian group of bi-Galois objects over an algebraically closed field of characteristic zero; L Remark 3.9 and the thesis (Theorems 1.6 and 1.13) state it for any finite group of bi-Galois objects, but over ℂ. Layers 0–2.3 work at the generality of a finite group K over the standing field k; the statements over k beyond ℂ are targets here, not quoted results. The inverse construction of §2.4 is stated only for abelian K, and the thesis proves it only for pointed A; the nonpointed case is a target here. The Nichols specialization assumes abelian Γ; it does not classify arbitrary nonabelian Yetter–Drinfeld modules, remove principal-realization hypotheses from diagonal lifting theorems, or produce modularity/ribbon structures automatically. The Hopf and representation reconstruction does not assume semisimplicity. FusionExtensionsAndBrauerPicard owns general fusion-extension obstruction theory, and TensorGroupActionsAndEquivariantization owns normal-group equivariantization and Hopf-automorphism smash products. The central-function Hopf folding here is distinct from those constructions. There is no claim of a canonical identification Σ≅Σ̂ or that a group of isomorphism classes supplies coherence.

## Exact supplier contracts

### From NonsymmetricTannakaReconstruction

Sections 4.2 and 5.4 supply Hopf convolution twists, Yetter–Drinfeld modules over any Hopf algebra and the bosonization R#K; §§7.1–7.2 supply nonzero bi-Galois objects, Galois maps, cotensor products and finite-comodule tensor equivalences. The finite coherent family, its reconstructed Hopf algebra and its Rep(H)-bimodule realization are targets here.

### From HopfologicalAlgebra and QuantumGroups

HopfologicalAlgebra §1.2 supplies finite Hopf antipode bijectivity and §2.1 the monoidal category of all modules with its dual action. The rigid category of finite-dimensional modules is `TauCeti.FiniteHopfModuleCat k H` of QuantumGroups §8.5, which HopfologicalAlgebra §2.1 consumes. HopfologicalAlgebra §7.3 treats only abelian bicharacter-graded ambients and finite diagonal Nichols algebras, so it is not used for Layer 3. No general bi-Galois API is attributed to its right-comodule-algebra section.

### From FiniteTensorAndExactModuleCategories

Sections 0.1–0.2 and 0.4 supply finite algebra models, tensor/duality and ordinary Deligne products; §§1.1 and 2.1–2.2 supply module actions and exactness in the projectivity sense. Component actions, invertibility and their Hopf-specific balanced comparison are constructed here.

### From TensorMoritaAndCentres

Sections 2.1–2.2 supply balanced relative products with transformations and coherent Morita witnesses. FMM's Hopf-Galois descent comparison and its compatibility with δ are targets here, not implicit supplier results.

### From PrincipalDiagonalHopfLiftings and CoalgebraFiltrationsAndChevalley

The former's §§0.2–0.3, 1.2 and 3.2–3.3 supply cleft sections, left Hopf algebras, normalized parameters and the principal lifting construction. The latter's §0.2 supplies the coradical filtration, and its §3.1 supplies the Nichols algebra B(V)=T(V)/I of an arbitrary Yetter–Drinfeld module in the category of NonsymmetricTannakaReconstruction §5.4, used for B(M) over kΓ and B(M̃) over the nonabelian G in Layer 3. Filtered cotensor strictness and symmetry compatibility are proved in Layer 4 here.

### From HopfCentralQuotients

Section 0.1 supplies, for a finite subgroup of central grouplikes of a finite-dimensional Hopf algebra, the quotient Hopf algebra, its coinvariant and exact-sequence statements, the dimension formula and faithful flatness. It is used in §§1.4, 2.4 and 4.2 for abelian K. For nonabelian K, applying it to Hom(K,kˣ) gives the commutator-block quotient, not the projection to B_1. The bi-Galois property of the blocks, the canonical-map inverse and the arbitrary-K blockwise projection are targets here.

### From Mathlib and Tau Ceti

Use native `HopfAlgebra`, `Bialgebra`, `MonoidAlgebra`, module/comodule categories, `TensorProduct`, finite direct sums/products, algebra homomorphisms and monoid homomorphisms. Mathlib's `CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity` and `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity` (`Mathlib/GroupTheory/FiniteAbelian/Duality`) supply character separation and cardinality for any commutative coefficient monoid with enough roots of unity, so they apply over k. Reuse existing implementations of cited roadmap targets when available; additional inverse Galois maps, field-valued character orthogonality, the Fourier idempotents and filtered cotensor lemmas are actual targets above.

## References

- I. Angiono, S. Lentner and G. Sanmarco, [Pointed Hopf algebras over non-abelian groups with non-simple standard braidings](https://arxiv.org/abs/2206.10726v1), §§3 and 6: Lemma 3.1, Definition 3.2, Remarks 3.4, 3.5 and 3.8, Theorems 3.6 and 3.7, §6.3 and Example 6.5.
- S. Lentner, [New Large-Rank Nichols Algebras Over Nonabelian Groups With Commutator Subgroup Z₂](https://arxiv.org/abs/1306.5684v3), §3: Definitions 3.2 and 3.5, Remark 3.4, Theorem 3.6 with its proof, Corollary 3.8 and Remark 3.9.
- S. D. Lentner, [Orbifoldizing Hopf- and Nichols-Algebras](https://edoc.ub.uni-muenchen.de/15363/1/Lentner_Simon.pdf), doctoral thesis, LMU Munich, submitted 2012, second corrected version February 2013. Definitions 1.4–1.5 (printed p. 33), Theorem 1.6 (p. 36), Definition 1.9 (p. 37), Lemma 1.11 and Corollary 1.12 with proof (pp. 38–39); Theorem 1.13, p. 39; Theorem 3.6 and proof, pp. 59–60. The thesis works over ℂ, and Theorem 3.6 assumes pointedness; the broader coefficient-field and nonpointed targets here require their own proofs. ALS §6.3 and L Remark 3.9 are secondary restatements.
- B. Femić, A. Mejía Castaño and M. Mombelli, [Invertible bimodule categories over the representation category of a Hopf algebra](https://arxiv.org/abs/1402.2955v1), §§2 and 4: Theorem 2.7, Lemma 4.1 and Theorem 4.5.
- P. Schauenburg, Hopf bi-Galois extensions, Communications in Algebra 24 (1996), 3797–3825, as cited by NonsymmetricTannakaReconstruction and FMM.
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, Tensor Categories, AMS 2015, §§7.12, 7.16 and 8.24 for module-category and extension context.
