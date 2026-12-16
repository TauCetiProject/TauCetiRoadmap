# Roadmap: coherent Hopf bi-Galois foldings

**Summary.** Over an algebraically closed field of characteristic zero, this roadmap reconstructs a finite-dimensional Hopf algebra from a finite group of finite-dimensional bi-Galois objects with specified coherent cotensor isomorphisms. Its representation category is faithfully graded by that group, with neutral component the representations of the original Hopf algebra. It proves the inverse construction from central Hopf extensions, specializes to Nichols algebras over central extensions of finite abelian groups, and transports compatible liftings through the construction.

NonsymmetricTannakaReconstruction supplies bi-Galois objects and cotensor equivalences of comodule categories. TensorMoritaAndCentres supplies balanced products of finite module categories. HopfologicalAlgebra supplies bosonizations, and PrincipalDiagonalHopfLiftings supplies diagonal liftings used in the final comparison. Layer 0 fixes coherent data; Layer 1 reconstructs the Hopf algebra; Layer 2 identifies its graded representation category and the inverse construction; Layer 3 gives central-extension Nichols foldings; Layer 4 treats compatible filtered liftings.

## Conventions

- k is algebraically closed of characteristic zero. H is a finite-dimensional Hopf algebra. K is a finite group, not assumed abelian. Every B_t is a nonzero finite-dimensional (H,H)-bi-Galois object. Modules are finite-dimensional left modules; comodules and cotensor products follow NonsymmetricTannakaReconstruction's right-comodule convention.
- Cotensor products use the right coaction of the first factor and the left coaction of the second. A coherent system includes B_1=H, bicomodule algebra isomorphisms δ_(t,u):B_(tu)≅B_t□_H B_u, and unit and associativity equations. Under the inclusions into triple tensor products, (δ_(t,u)⊗id)δ_(tu,v)=(id⊗δ_(u,v))δ_(t,uv). The unit maps are the specified coactions. A homomorphism to isomorphism classes alone is insufficient.
- A=⊕_t B_t has componentwise algebra multiplication: distinct components multiply to zero and 1_A=∑_t 1_(B_t). Its coproduct is built from δ. This is not a group-graded algebra multiplication B_t B_u⊂B_(tu).
- In the central-extension specialization, 1→Σ→G→Γ→1 has finite abelian Σ and Γ. Write K=Σ̂=Hom(Σ,kˣ), retaining the character group explicitly. The eigenspaces of the K-action on a Nichols module are indexed by Σ; the representation components of the reconstructed Hopf algebra are indexed by K.
- Hopf convolution cocycles, scalar group cocycles and Drinfeld twists are distinct. The Nichols specialization uses abelian Γ and the compatible action factor σ(g,h)/σ(h,g). Its tensorator is J_σ(x_g⊗y_h)=σ(g,h)x_g⊗y_h.
- ALS means Angiono–Lentner–Sanmarco, arXiv:2206.10726v1; L means Lentner, arXiv:1306.5684v3; FMM means Femić–Mejía Castaño–Mombelli, arXiv:1402.2955v1. Source labels below identify the actual construction, not proofs already formalized.

## Layer 0: coherent input and central characters

### 0.1 Finite bi-Galois and cotensor comparison

Consume the nonzero bicomodule-algebra and bijective Galois-map definitions and cotensor equivalences from the supplier. Build the finite-dimensional restriction, units H□_H B≅B≅B□_H H, associativity of cotensor products and their algebra/bicomodule compatibility. Prove dim B=dim H from the bijective canonical map and nonzeroness. Construct inverse bi-Galois objects with explicit opposite-algebra and antipode conventions, and both cotensor evaluation isomorphisms. These comparisons are the data used in §§0.2 and 1.3, not merely equalities of isomorphism classes.

Source: ALS `lemma:folding-data`; FMM §§2 and 4; Schauenburg as cited there.

*Needs:* NonsymmetricTannakaReconstruction §§7.1–7.2; HopfologicalAlgebra §1.2; Mathlib tensor products, equalizers, finite-dimensional algebras and opposite algebras.

### 0.2 Coherent finite systems

Define coherent systems with the full data and equations in Conventions, isomorphisms of systems, and transport along a group isomorphism. Build the trivial system B_t=H with δ induced by Δ_H. Prove invariance under compatible bicomodule algebra changes of coordinates. Construct the maps into ordinary tensor products and prove the associativity equations there imply the cotensor equations by injectivity. Give the compatibility of δ_(1,t), δ_(t,1) with both coactions and the coherent comparison with the inverse object B_(t⁻¹).

Source: ALS subsection “Foldings of liftings”; L's remark following `cor_braidingIsomorphic`.

*Needs:* §0.1; Mathlib finite groups and monoidal coherence.

### 0.3 Central extensions and Fourier idempotents

For a central extension of finite abelian Γ by Σ, construct a normalized section s, its Σ-valued cocycle τ(g,h)=s(g)s(h)s(gh)⁻¹, and the scalar cocycles σ_t=t∘τ for t∈Σ̂. Prove the cocycle equations and multiplicativity in t. Construct e_t=|Σ|⁻¹∑_(p∈Σ)t(p)⁻¹p in kΣ, prove e_t e_u=0 for t≠u, e_t²=e_t and ∑_t e_t=1. Construct the Fourier Hopf isomorphism kΣ≅k^(Σ̂) by p↦(t↦t(p)). Include character separation, orthogonality, cardinality and inversion over k; complex analytic Fourier APIs are not a substitute for this algebraic-field statement.

Source: ALS `subec:folding-data`, `thm:folding`; L `sec_Construction`.

*Needs:* Mathlib finite abelian groups, monoid homomorphisms, group algebras, finite sums and tensor products.

## Layer 1: reconstructed Hopf algebra

### 1.1 Componentwise algebra and tensor decomposition

Construct A=⊕_t B_t and its central orthogonal idempotents e_t=1_(B_t). Give projections, inclusions, the finite product comparison, and A⊗A≅⊕_(t,u)(B_t⊗B_u). Prove dim A=|K| dim H. Construct algebra maps from the component data without identifying the units of separate blocks. The component inclusions are not individually unital algebra maps into A.

Source: ALS `thm:folding` and “Foldings of liftings”.

*Needs:* §§0.1–0.2; Mathlib finite products, direct sums, algebra maps and tensor products.

### 1.2 Coproduct and counit

Define Δ_A on B_t by the sum of the inclusions of δ_(u,v) over uv=t. Set ε_A to ε_H on B_1 and zero on all other components. Prove Δ_A and ε_A are unital algebra maps and satisfy coassociativity and counit laws, using exactly the equations of §0.2. Compute Δ_A(e_t)=∑_(uv=t)e_u⊗e_v and ε_A(e_t)=1 if t=1 and 0 otherwise. Establish all projection formulas, so later module tensor products can be computed blockwise.

Source: ALS `thm:folding`, “Foldings of liftings”.

*Needs:* §§0.2, 1.1; Mathlib `Bialgebra` and tensor-product associators.

### 1.3 Antipode from inverse Galois maps

Construct S_A:B_t→B_(t⁻¹) using the translation maps of the two bijective Galois maps and the coherent inverse comparisons of §0.2. Prove both convolution inverse equations against §1.2's counit; on nonneutral blocks both convolution products vanish, and on B_1 they are ε_H times 1_A. Prove anti-multiplicativity, anti-comultiplicativity and restriction S_A|_(B_1)=S_H. Package the native Hopf algebra, prove bijectivity of its antipode and naturality under coherent-system isomorphisms. Invertibility of the isomorphism classes is not used as a replacement for this construction.

Source: ALS “Foldings of liftings”, citing Lentner's thesis Theorem 1.6.

*Needs:* §§0.1–0.2, 1.1–1.2; HopfologicalAlgebra §1.2; Mathlib `HopfAlgebra`, convolution and opposite maps.

### 1.4 The central exact sequence

Construct the central Hopf injection k^K→A by characteristic functions sent to e_t and the Hopf quotient π:A→H by projection to B_1. Prove ker π=(k^K)^+A, identify both π-coinvariant subalgebras with k^K, and prove A is faithfully flat over k^K using its nonzero blocks. Give the canonical Hopf-Galois map A⊗_(k^K)A→A⊗H and its inverse from the component Galois maps. State exactness with these maps, not as an exact sequence of underlying vector spaces.

Source: L's remark following `cor_braidingIsomorphic`, citing thesis Theorem 1.13; ALS “Foldings of liftings”.

*Needs:* §§1.1–1.3; Mathlib ideals, quotients, tensor products over algebras and flat modules.

## Layer 2: graded representations and inverse reconstruction

### 2.1 Faithful representation grading

Construct Rep(A)_t as modules on which e_t acts as identity. Prove every finite module is the direct sum of these components, morphisms between distinct components vanish, Rep(A)_t≃B_t-Mod, tensor products of components t,u lie in tu, the unit lies in component 1 and duals lie in inverse components. Prove every component is nonzero and the neutral tensor category is Rep(H), via π. This is a K-grading of the tensor category, even though A's algebra multiplication is componentwise.

Source: ALS remark after `thm:folding`; FMM §§2 and 4.

*Needs:* §§1.1–1.4; HopfologicalAlgebra §2.1; FiniteTensorAndExactModuleCategories §§0.1–0.2, 1.1; Mathlib module decompositions and rigid categories.

### 2.2 Exact invertible component bimodules

For an (H,H)-bi-Galois object B construct the left and right Rep(H)-actions on B-Mod from its coactions, including the commuting action constraint. Prove exactness in the module-category projectivity sense, and construct both inverse balanced-product equivalences using the inverse object of §0.1. Identify these actions with the neutral-component tensor actions from §2.1. Separately identify the cotensor tensor autoequivalence of Comod(H); do not identify B-Mod with that functor or assume Rep(H) is semisimple.

Source: FMM `le:inv-examples`, `th:tensorpb`; ALS remark after `thm:folding`.

*Needs:* §§0.1, 2.1; FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2; TensorMoritaAndCentres §§2.1–2.2; NonsymmetricTannakaReconstruction §7.2.

### 2.3 Balanced product and coherence

Construct B_t-Mod ⊠_(Rep(H)) B_u-Mod ≃ (B_t□_H B_u)-Mod and the comparison via δ_(t,u) with B_(tu)-Mod. Prove that it is induced by §2.1's actual tensor product, with the specified left/right action and opposite conventions. Prove associativity and unit diagrams for these equivalences commute, producing the coherent invertible bimodule system of the graded category. Do not claim that the map from bi-Galois isomorphism classes to the Brauer–Picard group is injective; its kernel can contain inner objects.

Source: FMM `th:tensorpb`, `le:inv-examples`, `th:bigal-pseudonat`; ALS remark after `thm:folding`.

*Needs:* §§0.2, 2.1–2.2; TensorMoritaAndCentres §2.1.

### 2.4 Recovering the system from a central extension

For a finite-dimensional Hopf algebra A with an injective central Hopf map k^K→A and H=A/(k^K)^+A, recover B_t=e_t A. Prove their nonzeroness, both H-Galois properties, and that the projected coproduct gives bicomodule algebra isomorphisms B_(tu)≅B_t□_H B_u. Prove the unit and associativity conditions, construct the isomorphism with the original A and prove both reconstruction composites are naturally isomorphic to the identity. Construct the required faithful-flat and canonical-map comparisons here rather than assuming arbitrary central algebra blocks are Galois objects.

Source: ALS “Foldings of liftings”, citing thesis Theorem 3.6.

*Needs:* §§0.1–0.2, 1.1–1.4; Mathlib Hopf ideals, quotient coactions, direct sums and tensor products over algebras.

## Layer 3: central-extension Nichols foldings

### 3.1 Abelian cocycle action and folding data

For Γ abelian and σ∈Z²(Γ,kˣ), construct F_σ on Yetter–Drinfeld modules with action g·_σ x_h=σ(g,h)σ(h,g)⁻¹g·x_h and tensorator J_σ from Conventions. Prove the action, tensorator and braided-monoidal equations, F_ηF_σ=F_(ησ), gauge transport, and extension of σ along the bosonization projection. For M, construct folding data u_t:F_(σ_t)(M)≅M with u_1=id and u_t∘F_(σ_t)(u_u)=u_(tu). Extend u_t to Nichols bosonizations, build the corresponding bi-Galois objects and actual coherent cotensor isomorphisms of §0.2, with one fixed cocycle/inverse convention throughout.

Source: ALS `def:folding-data`, `lemma:folding-data`, `lem:sigma`; L `def_TwistedSymmetryWithRespect`, `def_TwistedSymmetryGroup`.

*Needs:* §§0.1–0.3; NonsymmetricTannakaReconstruction §§4.2, 5.4, 7.1–7.2; HopfologicalAlgebra §7.3; Mathlib group cocycles and tensor products.

### 3.2 The folded Yetter–Drinfeld module

Diagonalize the Σ̂-action u on each Γ-homogeneous part, writing M_h^p={x∈M_h | u_t(x)=t(p)x for all t}. Define M̃_g=M_(πg)^(g s(πg)⁻¹), with G-action pulled back from Γ. Prove the direct-sum grading, G·M̃_h=M̃_(ghg⁻¹), triviality of the Σ-action, and equality of the underlying braided vector spaces M̃ and M. Construct the induced graded braided Hopf algebra comparison B(M̃)≅B(M), retaining the different ambient group gradings.

Source: ALS `thm_NicholsFolding`; L `thm_Construction`, `cor_braidingIsomorphic`.

*Needs:* §§0.3, 3.1; NonsymmetricTannakaReconstruction §5.4; HopfologicalAlgebra §7.3; Mathlib finite-dimensional representations and eigenspace decompositions.

### 3.3 Fourier bosonization comparison

For finite-dimensional B(M), construct the isomorphism A≅B(M̃)#kG of Hopf algebras, where A is the reconstruction of §3.1's coherent system. On degree zero compare kG with ⊕_t k_(σ_t)Γ by the normalized e_t and section s; on Nichols generators use the block family of the same vector. Prove all smash-product and Nichols relations, coproduct and antipode compatibility, surjectivity and equal dimensions. Transport the representation grading of §2.1 to the central Σ-characters of Rep(B(M̃)#kG).

Source: ALS `thm:folding`; L `thm_Construction` and the following covering-Hopf remark.

*Needs:* §§0.3, 1.1–1.4, 2.1, 3.1–3.2; HopfologicalAlgebra §7.3.

### 3.4 Change of section and a split sanity check

For s'(h)=a(h)s(h), construct the coboundary change of τ, scalar cocycle changes, transported u_t, and the reindexing of M_h^p that leaves the G-graded folded module isomorphic. Prove naturality of the Fourier Hopf comparison and graded representation category. For τ=1 and u_t=id, prove M̃ is supported on the section Γ, A≅H⊗kΣ and the reconstructed category is Rep(H)⊠Rep(Σ), graded by Σ̂. Require the coherent trivial action, not merely the same cohomology classes of cocycles.

Source: L `sec_Construction`; ALS `subec:folding-data`; the coherent construction above.

*Needs:* §§0.3, 2.1, 3.1–3.3; FiniteTensorAndExactModuleCategories §0.4; Mathlib coboundaries and tensor products.

## Layer 4: compatible filtered liftings

### 4.1 Filtered coherent systems

For a lifting H' of a Nichols bosonization H, equip every bi-Galois component and δ map with filtrations compatible with multiplication, coactions and tensor products. Include specified identifications gr(B'_t)≅B_t and strict filtered comparison isomorphisms gr(B'_t□_(H')B'_u)≅gr(B'_t)□_H gr(B'_u), compatible with gr(δ), as part of the input data. These comparisons are not automatic for arbitrary filtered equalizers. Construct the folded Hopf algebra A' and show that it is a lifting of §3.3's bosonization. For lifting cocycles and folding maps that preserve those cocycles, construct the filtered components and prove each required cotensor and coherence comparison; neither an associated-graded symmetry nor a group-only cocycle automatically supplies the filtered data.

Source: ALS “Foldings of liftings”.

*Needs:* §§0.2, 1.1–1.4, 3.1–3.3; PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3; CoalgebraFiltrationsAndChevalley §§1.1, 3.1; Mathlib filtered algebras and tensor products.

### 4.2 Central liftings and the scope of the comparison

For a lifting A' with a specified central Hopf inclusion kΣ and quotient H', recover its coherent Σ̂-system via §2.4 and prove that reconstruction gives A'. When its filtered components satisfy §4.1's comparison, identify the graded algebra with the Nichols folding. Prove this criterion retains nontrivial component cocycles on Nichols generators, rather than restricting all deformations to scalar group cocycles. In the smallest doubled-A₂ example of ALS, compute the symmetric and antisymmetric root-power parameters under the change x̃_i=z_i+q_ij z_(underlined i), x̃_(underlined i)=z_i−q_ij z_(underlined i); check the displayed vanishing guards and identify their central-character blocks. This example tests why group-only cocycles do not exhaust compatible foldings. No general lifting classification over arbitrary nonprincipal ambient groups is asserted.

Source: ALS “Foldings of liftings”, example “Case doubled A₂”.

*Needs:* §§0.3, 2.4, 3.3, 4.1; PrincipalDiagonalHopfLiftings §§1.2, 3.2–3.3; Mathlib finite algebra presentations and filtered quotients.

## Worked examples

- H=k and the trivial coherent system gives A=k^K. For nonabelian K, its representation category is Vec_K: this distinguishes the function Hopf algebra from kK and detects the order uv in the coproduct.
- With K=C₃, Δ(e_1)=e_1⊗e_1+e_a⊗e_(a²)+e_(a²)⊗e_a. The counit vanishes on e_a and e_(a²); assigning ε=ε_H to every block violates the counit law.
- For Σ=C₃ and primitive cube root ζ, e_t=(1+t(p)⁻¹p+t(p)⁻²p²)/3. Multiplication by p has eigenvalue t(p), detecting both normalization and inverse-character convention.
- A Taft Hopf algebra is a permissible nonsemisimple H; its regular bi-Galois system gives Rep(H)⊠Vec_K. No fusion hypothesis is introduced by the component comparison.

## Scope and ownership

This roadmap owns coherent finite bi-Galois reconstruction, its central exact sequence, the graded representation realization, central-extension Nichols comparison and compatible filtered folding. General bi-Galois objects, cocycle twisting and cotensor comodule equivalence belong to NonsymmetricTannakaReconstruction. General balanced products and Morita witnesses belong to TensorMoritaAndCentres. Diagonal Nichols classification and principal lifting classification belong to their suppliers.

The Nichols specialization assumes abelian Γ; it does not classify arbitrary nonabelian Yetter–Drinfeld modules, remove principal-realization hypotheses from diagonal lifting theorems, or produce modularity/ribbon structures automatically. The Hopf and representation reconstruction does not assume semisimplicity. FusionExtensionsAndBrauerPicard owns general fusion-extension obstruction theory, and TensorGroupActionsAndEquivariantization owns normal-group equivariantization and Hopf-automorphism smash products. The central-function Hopf folding here is distinct from those constructions. There is no claim of a canonical identification Σ≅Σ̂ or that a group of isomorphism classes supplies coherence.

## Exact supplier contracts

### From NonsymmetricTannakaReconstruction

Sections 4.2 and 5.4 supply Hopf convolution twists, general Yetter–Drinfeld modules and bosonizations; §§7.1–7.2 supply nonzero bi-Galois objects, Galois maps, cotensor products and finite-comodule tensor equivalences. The finite coherent family, its reconstructed Hopf algebra and its Rep(H)-bimodule realization are targets here.

### From HopfologicalAlgebra

Sections 1.2 and 2.1 supply finite Hopf antipode bijectivity and rigid representation categories; §7.3 supplies bicharacter/Nichols bosonization comparisons. No general bi-Galois API is attributed to its right-comodule-algebra section.

### From FiniteTensorAndExactModuleCategories

Sections 0.1–0.2 and 0.4 supply finite algebra models, tensor/duality and ordinary Deligne products; §§1.1 and 2.1–2.2 supply module actions and exactness in the projectivity sense. Component actions, invertibility and their Hopf-specific balanced comparison are constructed here.

### From TensorMoritaAndCentres

Sections 2.1–2.2 supply balanced relative products with transformations and coherent Morita witnesses. FMM's Hopf-Galois descent comparison and its compatibility with δ are targets here, not implicit supplier results.

### From PrincipalDiagonalHopfLiftings and CoalgebraFiltrationsAndChevalley

The former's §§0.2–0.3, 1.2 and 3.2–3.3 supply cleft sections, left Hopf algebras, normalized parameters and the principal lifting construction. The latter's §§1.1 and 3.1 supply Hopf coradical filtrations. Filtered cotensor strictness and symmetry compatibility are proved in Layer 4 here.

### From Mathlib and Tau Ceti

Use native `HopfAlgebra`, `Bialgebra`, `MonoidAlgebra`, module/comodule categories, `TensorProduct`, finite direct sums/products, algebra homomorphisms and monoid homomorphisms. Mathlib finite-abelian Fourier material supplies the complex sanity check; its analytic coefficient assumptions do not silently replace §0.3's algebraic theorem. Reuse existing implementations of cited roadmap targets when available; additional inverse Galois maps, field-valued character orthogonality and filtered cotensor lemmas are actual targets above.

## References

- I. Angiono, S. Lentner and G. Sanmarco, [Pointed Hopf algebras over non-abelian groups with non-simple standard braidings](https://arxiv.org/abs/2206.10726v1), §§3 and 6, original TeX labels cited above.
- S. Lentner, [New Large-Rank Nichols Algebras Over Nonabelian Groups With Commutator Subgroup Z₂](https://arxiv.org/abs/1306.5684v3), §3, covering construction and covering-Hopf remark.
- S. Lentner, Orbifoldizing Hopf- and Nichols algebras, doctoral thesis, LMU Munich, 2012, Theorems 1.6, 1.13 and 3.6 as stated in the two original-TeX sources above.
- B. Femić, A. Mejía Castaño and M. Mombelli, [Invertible bimodule categories over the representation category of a Hopf algebra](https://arxiv.org/abs/1402.2955v1), §§2 and 4, with original TeX labels `th:tensorpb`, `le:inv-examples`, `th:bigal-pseudonat`.
- P. Schauenburg, Hopf bi-Galois extensions, Communications in Algebra 24 (1996), 3797–3825, as cited by NonsymmetricTannakaReconstruction and FMM.
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, Tensor Categories, AMS 2015, §§7.12, 7.16 and 8.24 for module-category and extension context.
