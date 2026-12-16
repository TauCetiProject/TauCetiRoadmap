# Roadmap: Drinfeld associators and Lie-bialgebra quantization

**Summary.** This roadmap builds completed infinitesimal braid algebras, Drinfeld associators, their braided tensor categories and the Knizhnik–Zamolodchikov monodromy comparison. It constructs quantization of Lie bialgebras in characteristic zero and the Etingof–Kazhdan equivalence with formal quantum enveloping deformations, retaining the formal Lie-bialgebra deformation data. For semisimple Lie algebras it proves the Drinfeld–Kohno braid-representation comparison.

QuasiHopfAlgebrasAndTwists supplies algebraic quasi-Hopf and gauge conventions; their complete formal extension is constructed here. NonsymmetricTannakaReconstruction supplies the reconstruction vocabulary, while the completed induction/fibre construction here has its own topological hypotheses. GenericQuantumGroupTensorCategories supplies concrete finite-type quantum groups for comparison. Layers 0–1 build completions, associators and formal presentations; Layer 2 builds associator braided categories; Layer 3 constructs quantization; Layer 4 establishes dequantization, formal model comparisons and Drinfeld–Kohno monodromy. Its internal build order is 4.1, 4.3, 4.2, 4.4.

## Conventions

- k has characteristic zero. Enveloping deformations use the h-adic topology and its completed tensor products; no convergence at a nonzero numerical value of h is assumed.
- A quantum enveloping deformation is a topologically free k[[h]] Hopf algebra with specified reduction U(𝔤). Its quasiclassical cobracket is (Δ−Δ^op)/h modulo h.
- The formal Lie-bialgebra category LBA₀(k[[h]]) consists of topologically free modules L with continuous bracket and cobracket δ₀, satisfying the Lie-bialgebra identities and δ₀(L)⊆h(L⊗̂L). Morphisms are continuous k[[h]]-linear Lie-bialgebra maps. Write δ₀=hδ; reduction of δ modulo h is the first-order cobracket of the quantization. The equivalence retains the entire bracket and δ₀, not only this reduction.
- On the quantum side use continuous Hopf maps, with their induced maps between the classical enveloping algebras. A specified classical-reduction identification is transported by these maps; morphisms are not required to induce the identity on an arbitrarily fixed classical Lie algebra.
- An associator is a group-like series Φ(x,y) with the normalization and pentagon/hexagon equations, and a specified nonzero parameter µ. Its braid category has R=exp(µh t/2) and associator Φ(h t_12,h t_23).
- Normalize the invariant form so that short roots have square length 2; use the symmetrizers d_i and q_i=exp(d_i h/2). The Killing form is not substituted without rescaling h.
- In the analytic comparison choose µ=1 and the KZ connection d−h/(2πi)Σ_(i<j) Ω_ij dlog(z_i−z_j). The half-monodromy convention gives exp(hΩ/2) and q=exp(h/2). Prove this normalization comparison and state the rescaling for other nonzero µ.
- Infinite-dimensional enveloping constructions use complete topologically free modules or the universal multilinear presentation specified below. Quantum formal-series function carriers use the product/weak topology, identified with the augmentation-plus-h-adic topology under the finite-dimensional classical hypotheses in §4.2. Keep their completed tensor products and duals distinct.

## Layer 0: formal and infinitesimal structures

### 0.1 Adic modules, completions and complete tensor products

Use Mathlib's `AdicCompletion`, `IsHausdorff`, `IsPrecomplete` and `IsAdicComplete` for algebraic adic completion. Construct the comparison with h-adically topologically free modules V[[h]], continuous maps and completed tensor products. For arbitrary k[[h]]-modules M and N, define M⊗̂N as the inverse limit of (M/hⁿM)⊗_(k[[h]]/(hⁿ))(N/hⁿN). For M=V[[h]] and N=W[[h]], prove M⊗̂N≅(V⊗_k W)[[h]] and (M⊗̂N)/h≅(M/h)⊗_k(N/h). For a field extension k→K prove K[[h]]⊗̂_(k[[h]])M≅(K⊗_k V)[[h]]. Construct the continuous associativity isomorphism (M⊗̂N)⊗̂P≅M⊗̂(N⊗̂P) for topologically free P and its pentagon. Prove that every short exact sequence of h-adically complete topologically free modules and continuous k[[h]]-linear maps splits continuously: lift a basis of the reduction of its quotient V″[[h]] and extend by completeness. Deduce that tensoring with topologically free N preserves these short exact sequences. Construct completed tensor/enveloping algebras, exponentials and primitive/group-like elements; continuity is part of every map.

Construct product-topological modules k[[h]]^E and continuous duality with h-adically topologically free modules, including evaluation and bidual comparisons. Define the product tensor completion by inverse limits over finite coordinate subsets and powers of h; its topology retains both coordinate and h-adic conditions. Under finite-dimensional classical hypotheses identify the weak and augmentation-plus-h-adic topologies on quantum formal-function algebras.

Source: Gavarini §§1.1 and 1.5 for the two complete module categories; Etingof–Kazhdan I §7 for complete modules and II §1.3 for topological freeness.

*Needs:* Mathlib `AdicCompletion`, `IsHausdorff`, `IsPrecomplete`, `IsAdicComplete`, `AdicCompletion.map_injective`, `AdicCompletion.map_surjective`, `PowerSeries`, `TensorProduct` and `UniversalEnvelopingAlgebra`. The topological/continuous-dual adapters are constructed here.

### 0.2 Infinitesimal braid algebras

Construct 𝔱_n with t_ij=t_ji, [t_ij,t_kl]=0 for four distinct indices and [t_ij,t_ik+t_jk]=0 for distinct i,j,k. Build its completed enveloping algebra, permutation action, strand insertion/deletion and cabling. Construct parenthesized braid and infinitesimal braid categories and compare their braid groups with native Tau Ceti carriers; do not reconstruct the underlying braid group.

Source: Etingof–Kazhdan I §1.3, immediately before equations (1.4)–(1.5); Drinfeld (1991), infinitesimal braid and associator constructions.

*Needs:* §0.1; Mathlib `LieAlgebra` and `UniversalEnvelopingAlgebra`; Tau Ceti `BraidGroup` and `BraidWordGroup.toBraidMulEquiv`. Parenthesized and completed infinitesimal carriers are constructed here.

## Layer 1: associators, existence and formal quantum-group models

### 1.1 Equations, rescaling and gauge transformations

Define normalized group-like Φ and nonzero µ. State the pentagon in the four-strand completion and both three-strand hexagons using cabling maps. Prove that these equations are equivalent to the assignment from the parenthesized braid category of §0.2 to its completed infinitesimal counterpart extending to a braided monoidal functor: an associativity move maps to Φ and an elementary crossing to the permutation followed by exp(µh t_ij/2). Construct parameter rescaling and the completed GT semigroup with its parameter-zero specialization for dequantization (EK II §2.2, Theorem 2.2 and Proposition 2.7).

Construct normalized invertible continuous two-tensor twists, composition/inverse, and their transformed associator and R. A general quasi-Hopf twist need not preserve the universal Drinfeld-associator presentation; no such preservation is asserted.

Source: Etingof–Kazhdan I §1.3, equations (1.4)–(1.5), and II §2.2, Theorem 2.2 and Proposition 2.7 for the semigroup/family.

*Needs:* §§0.1–0.2.

### 1.2 KZ associator and characteristic-zero descent

Over ℂ construct regularized solutions at 0 and 1 of the KZ equation and their connection matrix. Prove normalization, group-likeness, pentagon and hexagons by flatness and boundary comparison on configuration spaces. Prove the coefficient/parameter normalization. Prove existence of rational associators, including compatible finite-degree truncations in the pro-unipotent descent, and base change to every characteristic-zero field. Use parameter rescaling to obtain a nonempty associator set for each fixed nonzero µ.

Source: Etingof–Kazhdan I Theorem 1.1, citing Drinfeld's Theorem A′, and §1.3 for equations; EK VI §3.1 fixes the KZ expansion convention. EGNO §8.27.7 reports the construction.

*Needs:* §§0.1–0.2, 1.1; Mathlib complex integration and differentiation. Configuration spaces, regular-singular solutions, regularized iterated integrals and pro-unipotent descent are constructed here.

**Check.** At µ=1 the chosen KZ associator begins Φ=1+(h²/24)[t_12,t_23]+O(h³); Φ⁻¹ has the opposite degree-two term.

### 1.3 Formal Drinfeld–Jimbo presentations

For a finite-type symmetrizable Cartan datum first h-adically complete the free k[[h]]-algebra A on H_i,E_i,F_i. In A form the closed two-sided ideal I generated by the formal Cartan and quantum Serre relations, with q_i=exp(d_i h/2), and define U_h(𝔤) as the separated complete quotient lim_n A/(I+hⁿA). The formal relations, including the series in H_i in [E_i,F_i], are elements of A before this quotient is formed. Put K_i=exp(d_i h H_i/2). Choose the source convention Δ(H_i)=H_i⊗1+1⊗H_i, Δ(E_i)=E_i⊗K_i+1⊗E_i, Δ(F_i)=F_i⊗1+K_i⁻¹⊗F_i, and Δ(K_i)=K_i⊗K_i, with values in the completed tensor product. The counit sends H_i,E_i,F_i to 0 and K_i to 1. The antipode sends H_i to −H_i, E_i to −E_i K_i⁻¹, F_i to −K_i F_i and K_i to K_i⁻¹. Prove that these continuous maps preserve the closed relation ideal and give a complete Hopf algebra, including an invertible antipode. This coproduct is opposite to the generic supplier’s; §4.3 makes that adapter explicit. Topological freeness, reduction to U(𝔤) and the universal R are conclusions of §4.3.

Construct base change of the integral quantum-enveloping form over k[q,q⁻¹] along q↦exp(h/2) into k((h)); after proving this exponential transcendental over k, extend the map to k(q). The comparison with U_h(𝔤)[h⁻¹] is a target of §4.3, with K_i mapping to exp(d_i h H_i/2).

Source: Etingof–Kazhdan VI §§3.2–3.3 for the Borel presentation and its Hopf maps; Drinfeld, Quantum groups, Example 6.2, as cited by EK VI Theorem 3.7, and Jimbo (1985) for the full presentation with F_i, [E_i,F_j] and antipode. EK VI’s Jimbo reference is the different 1986 paper listed below.

*Needs:* §0.1; GenericQuantumGroupTensorCategories §§0.1–0.2, 1.1 for algebraic generic models and braiding conventions. The formal quotient and coefficient maps are constructed here.

## Layer 2: associator braided tensor categories

### 2.1 Associator braided categories

For a Lie algebra with invariant symmetric tensor t and chosen associator (Φ,µ), construct the complete representation category with associator Φ(h t_12,h t_23) and braiding flip∘exp(µh t/2). Prove naturality, units, pentagon, both hexagons and rigid duality on finite-dimensional topologically free representations. Construct the quasi-Hopf description and continuous gauge comparison. Prove that invariance of t gives the infinitesimal braid substitution maps.

Source: Etingof–Kazhdan I §§1.3–1.4 and §7.7 for the associator braided and equicontinuous categories; VI §§3.1 and 4.1 for the representation comparison.

*Needs:* §§0.1–0.2, 1.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1 for algebraic conventions only.

## Layer 3: Lie bialgebras and quantization

### 3.1 Lie bialgebra and quasiclassical APIs

On a Lie algebra define a linear cobracket δ:𝔤→𝔤⊗𝔤 with skew symmetry, co-Jacobi and δ([x,y])=[x,δy]−[y,δx] for Mathlib's diagonal tensor Lie-module action (`LieBialgebraData`). Use `cyclicPermutation` for the cyclic sum. Define morphisms by preservation of bracket and cobracket. For finite-dimensional 𝔤 construct the Manin double 𝔤⊕𝔤* with its evaluation pairing. For arbitrary 𝔤 use its full linear dual with the weak topology, 𝔤 discrete, and the completed tensors of §0.1. For a graded Lie bialgebra with finite-dimensional homogeneous components use the restricted graded dual and the degreewise pairing.

For a quantum enveloping deformation prove that (Δ−Δ^op)/h modulo h is a Lie cobracket, including divisibility, representative independence and map functoriality. Construct LBA₀(k[[h]]) with the full continuous bracket and δ₀ divisible by h, not merely first-order data. Prove rescaling δ↦hδ and its inverse under topological freeness, and coordinate-change compatibility.

Source: Etingof–Kazhdan II §1.3 for LBA₀; I §§1 and 7 for finite/topological doubles; EGNO §5.16.1 for quasiclassical reduction.

*Needs:* §0.1; Mathlib `LieAlgebra`, `TensorProduct`, `LinearMap` and `UniversalEnvelopingAlgebra`. The continuous-dual double is constructed here.

### 3.2 The quantization construction

For an arbitrary characteristic-zero Lie bialgebra 𝔤 construct its topological double, the induced modules and the equicontinuous complete-module category. Construct the completed Hom fibre functor, tensor comparison, units/coherence and reconstruction. Distinguish the reconstructed quantization of the double from the Hopf subalgebra quantizing 𝔤; prove that the latter is topologically free, reduces to U(𝔤), and has the prescribed quasiclassical cobracket.

Prove universality: each fixed-h-degree coefficient of product and coproduct is a finite acyclic universal expression in bracket and cobracket, as in EK I Theorem 10.1. Deduce functoriality for Lie-bialgebra maps from this theorem (I Theorem 10.2); the double alone is not covariantly functorial because dual maps reverse direction. Carry out the universal construction in the Lie-bialgebra PROP used by EK II §§1.3–1.4. Compare the finite-dimensional Manin-double construction afterwards using the corrected morphism in Brochier §3.2, Proposition 3.10, with the modified duality of Proposition 3.4 (§2.2 in the arXiv v2 numbering used by the EK I note), as directed by the 2016 correction to EK I Proposition 9.7 in §9.5. Universality is supplied by Theorems 10.1–10.2.

Source: Etingof–Kazhdan I §§7–9, Theorem 9.6, §§10.1–10.3 and Theorems 10.1–10.2; §§3–4 and Theorem 4.7 distinguish double/original in the finite case; II §§1.3–1.4 give the universal presentation.

*Needs:* §§0.1, 2.1, 3.1; NonsymmetricTannakaReconstruction §§1.0–1.1, 2.1–2.4 for algebraic conventions only. Equicontinuous induction, the complete fibre functor and topological reconstruction are constructed here.

## Layer 4: equivalence and comparisons

### 4.1 Dequantization and equivalence

For a chosen associator construct dequantization on quantum enveloping deformations and an equivalence with LBA₀(k[[h]]). Use the completed GT semigroup and its parameter-zero family. Construct natural unit/counit preserving reduction, complete tensor operations and continuous morphisms. These compare the entire formal Lie bialgebra and Hopf deformation, not only the first-order cobracket.

The associator is fixed throughout. No natural isomorphism between the quantization functors of two arbitrary associators is asserted: EK II §1.3 announces this comparison without providing its proof.

Source: Etingof–Kazhdan II Theorem 2.1 and §§2.4–2.6; §2.2, Theorem 2.2 and Proposition 2.7 supply the semigroup and parameter-zero family.

*Needs:* §§1.1–1.2, 3.1–3.2.

### 4.2 Classical and quantum examples

Compute abelian zero-cobracket and coboundary examples. Use §1.3 for the formal quantum-group presentation and §4.3 for its topological freeness and standard semisimple quantization comparison.

For finite-dimensional classical Lie bialgebras construct the Drinfeld restricted subalgebra H′ using the conditions (id−ηε)^⊗n∘Δ^(n)(a)∈hⁿH⊗̂n for every n≥1. Prove its quantum-formal-series Hopf structure with the product/weak and augmentation-plus-h-adic topology comparison and its commutative Poisson reduction. In the opposite direction, for a quantum formal-series Hopf algebra Q put I=ker(ε)+hQ and construct Q^∨ as the h-adic completion of Σ_(n≥0) h^−nIⁿ inside Q[h⁻¹], proving the complete Hopf structure. Prove the two inverse comparisons (H′)^∨≅H and (Q^∨)′≅Q, and identify the resulting formal group of the dual Lie bialgebra. Construct the continuous Hopf pairings on their specified complete carriers. For any finite-dimensional classical Lie algebra 𝔥 realize its formal functions F[[H]] as U(𝔥)* with the weak topology and prove evaluation biduality with the discrete enveloping algebra. In particular, if H quantizes U(𝔤), the reduction of H′ is F[[G*]]=U(𝔤*)*, with the dual Lie bracket on 𝔤*; if Q quantizes F[[G]], the reduction of Q^∨ is U(𝔤*). This distinguishes the dual Lie algebra from the full weak dual of its enveloping algebra.

Source: Gavarini §§1.1 and 1.5, Definition 1.2 and Theorem 1.6 for the restricted functors; Etingof–Kazhdan VI Theorem 3.7 supplies the standard quantum-group comparison in §4.3.

*Needs:* §§0.1, 1.3, 3.1–3.2, 4.1, 4.3; QuasiHopfAlgebrasAndTwists §§2.1, 3.1–3.2 for algebraic twisting conventions. Formal duality and Poisson comparisons are constructed here.

### 4.3 Standard quantization and braided representation comparison

For finite-type symmetrizable 𝔤 and the chosen associator, identify the EK quantization of the standard Lie bialgebra with §1.3's formal Drinfeld–Jimbo algebra, including its restricted-double presentation and quasitriangular structure. Prove compatibility of quantization with duality for finite-dimensional Lie bialgebras (Enriquez–Geer Theorem 2.1) and with doubles (Theorem 3.1), together with their extension to ℕ-graded Lie bialgebras with finite-dimensional components (§4), using the restricted graded dual and degreewise completed tensors of §§0.1 and 3.1. Apply these to the graded Borel comparison in the revised EK VI proof. Deduce topological freeness of U_h(𝔤) and U_h(𝔤)/h≅U(𝔤) from this quantization identification (EK VI Corollary 3.5 and Theorem 3.7). Prove that K_i↦exp(d_i h H_i/2), E_i↦E_i and F_i↦F_i extend to an injective k((h))-algebra homomorphism f from the generic algebra base-changed along q↦exp(h/2) in §1.3 into U_h(𝔤)[h⁻¹]. Let j be the natural map from U_h(𝔤)[h⁻¹]⊗_(k((h)))U_h(𝔤)[h⁻¹] to (U_h(𝔤)⊗̂_(k[[h]])U_h(𝔤))[h⁻¹]. Prove j∘(f⊗f)∘Δ_generic=Δ_formal^op∘f, ε_formal∘f=ε_generic and f∘S_generic=S_formal⁻¹∘f. Thus the comparison uses the coproduct-opposite formal algebra and its inverse antipode; it does not assert an algebraic Hopf structure on the localized formal carrier. Prove injectivity from PBW monomials and linear independence over k((h)) of the Cartan exponentials exp(h⟨λ,H⟩) for distinct λ. For positive Cartan rank prove it is not surjective: H_i is outside the image. For rank zero the map is the scalar identity and is surjective. Prove that finite-dimensional type-one deformations restrict along this map to generic modules with the same highest weights. For tensor compatibility use the coproduct-opposite formal module category; restriction from the unadapted formal category reverses tensor order through the flip. State this adapter, and the corresponding braiding convention, rather than calling the unadapted restriction a tensor functor.

Construct the braided equivalence between the classical associator-defined category O[[h]] and formal quantum category O_h, preserving the underlying Cartan-graded k[[h]] modules up to natural isomorphism and mapping Verma and irreducible highest-weight modules to the same highest-weight labels. Restrict to finite-dimensional type-one deformations. This supplies §4.4's tensor intertwiner.

Construct the universal R in U_h(𝔟₊)⊗̂U_h(𝔟₋), the product completion over opposite positive-root degrees with each component h-adically completed; the Cartan factor uses its h-adic exponential. Prove the inverse, counit, intertwining and both hexagons. On finite-dimensional highest-weight deformations prove continuity and the induced braid action.

Source: Etingof–Kazhdan VI (2008 revision), Corollaries 3.5–3.6, Theorem 3.7, Theorems 4.1–4.2 and Corollary 4.4, with §4.2 for the root-grading completion; Enriquez–Geer Theorems 2.1 and 3.1 and §4 for duality/doubling.

*Needs:* §§0.1, 1.1–1.3, 2.1, 3.1–3.2, 4.1; GenericQuantumGroupTensorCategories §§0.2, 1.1 for highest-weight and braiding conventions. The complete categories O[[h]] and O_h are constructed here.

### 4.4 Drinfeld–Kohno comparison

For complex semisimple 𝔤 with short-root square length 2 and finite-dimensional representations, construct the flat connection d−h/(2πi)ΣΩ_ij dlog(z_i−z_j). Its braid monodromy is isomorphic to the universal-R action on the corresponding formal quantum-group representation at q=exp(h/2). Construct the intertwining tensor comparison, coherent over representations, using §4.3's braided equivalence for the KZ associator. Formal monodromy remains distinct from numerical h-specialization.

Construct the tensor intertwiner from the revised EK VI braided equivalence for the KZ associator.

Source: Etingof–Kazhdan VI Theorems 4.1–4.2 and Corollary 4.4; EGNO §8.27.7 states the finite-type case.

*Needs:* §§1.2–1.3, 2.1, 4.3; GenericQuantumGroupTensorCategories §1.1 for the algebraic braiding convention.

**Check.** On the two-dimensional 𝔰𝔩₂ module, Ω has eigenvalues 1/2 and −3/2; flip∘exp(hΩ/2) has eigenvalues exp(h/4) and −exp(−3h/4), matching q^(1/2) and −q^(−3/2).

## Scope and ownership

This roadmap owns formal associators, their existence and monodromy, general Lie-bialgebra quantization and dequantization, and the stated h-adic comparisons. GenericQuantumGroupTensorCategories owns concrete generic root-data representations. QuasiHopfAlgebrasAndTwists owns algebraic quasi-Hopf theory. Numerical specializations at roots of unity retain their existing quantum-group ownership. Independence of the chosen associator by natural isomorphism of quantization functors is outside this roadmap. The Drinfeld–Kohno proof follows the revised EK VI equivalence. Grothendieck–Teichmüller group and associator-torsor classification is outside this roadmap; §1.1 uses the completed semigroup and one-parameter family of EK II.


## Exact supplier contracts

### From Mathlib

Use `LieAlgebra`, `UniversalEnvelopingAlgebra`, `TensorProduct`, `LinearMap`, `PowerSeries` and `AdicCompletion`. `IsHausdorff`, `IsPrecomplete`, `IsAdicComplete` and `AdicCompletion.map_injective/map_surjective` supply algebraic adic completeness/exactness; they do not supply product-topological duality or completed Hopf tensor products. Mathlib complex differentiation/integration supplies analytic primitives; regularized KZ solutions and configuration-space monodromy are §1.2's targets.

### From Tau Ceti

Use `TauCeti.BraidGroup` and `TauCeti.BraidWordGroup.toBraidMulEquiv` for braid/Artin carriers. §0.2 adds parenthesized and infinitesimal completions, not another braid-group definition.

### From QuasiHopfAlgebrasAndTwists

§§0.1–0.2, 1.1–1.2 and 2.1 supply algebraic quasi-bialgebra/quasi-Hopf, antipode and twist conventions. §§3.1–3.2 supply quasi-hexagon and braided twisting conventions. Continuous h-adic replacements and completed tensor equations remain here.

### From NonsymmetricTannakaReconstruction

§§1.0–1.1 and 2.1–2.4 supply algebraic reconstruction and fibre-functor conventions. They do not supply the equicontinuous complete-module reconstruction in §3.2.

### From GenericQuantumGroupTensorCategories

§§0.1–0.2 supply generic/divided-power and highest-weight models; §1.1 supplies the algebraic R-action/braiding. §1.3 here constructs the formal h-adic presentation and coefficient-ring maps. §4.3 establishes topological freeness, reduction, the universal R and the EK/generic comparisons.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §5.16.1 and §8.27.7.
- Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that is closely connected with Gal(ℚ̄/ℚ), Leningrad Mathematical Journal 2 (1991).
- Kohno, Monodromy representations of braid groups and Yang–Baxter equations, Annales de l'Institut Fourier 37 (1987).
- Etingof and Kazhdan, Quantization of Lie bialgebras I, Selecta Mathematica 2 (1996), and II, Selecta Mathematica 4 (1998).
- Primary texts: [Etingof–Kazhdan I](https://arxiv.org/html/q-alg/9506005), §1.3 and the quantization construction; [Etingof–Kazhdan II](https://arxiv.org/html/q-alg/9701038), §1.3 and Theorem 2.1 with §§2.2–2.7.
- Etingof and Kazhdan, [Quantization of Lie bialgebras VI](https://arxiv.org/html/math/0004042), 2008 revision, Corollaries 3.5–3.6, Theorem 3.7, Theorems 4.1–4.2 and Corollary 4.4.
- Enriquez and Geer, [Compatibility of quantization functors of Lie bialgebras with duality and doubling operations](https://arxiv.org/abs/0707.2337), 2007, Theorems 2.1 and 3.1 and §4.
- Gavarini, [The quantum duality principle](https://arxiv.org/abs/math/9909071), Annales de l'Institut Fourier 52 (2002), §§1.1 and 1.5, Definition 1.2 and Theorem 1.6 for the restricted Hopf functors and their complete topologies.

- Brochier, [A Duflo star-product for Poisson groups](https://arxiv.org/abs/1604.08450v3), SIGMA 12 (2016), 088, §3.2, Proposition 3.10 and Proposition 3.4, for the corrected comparison morphism in EK I Proposition 9.7. The EK I correction cites §2.2 of arXiv v2.
- Drinfeld, Quantum groups, Proceedings of the International Congress of Mathematicians, Berkeley 1986, vol. 1 (1987), Example 6.2, for the full formal Drinfeld–Jimbo presentation, as cited by EK VI Theorem 3.7.
- Jimbo, A q-difference analogue of U(𝔤) and the Yang–Baxter equation, Letters in Mathematical Physics 10 (1985), 63–69, for the general quantum-enveloping presentation. EK VI Theorem 3.7 instead cites Jimbo, A q-analog of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation, Letters in Mathematical Physics 11 (1986), 247–252.
