# Roadmap: distinguished objects, quasi-Hopf integrals and finite Radford duality

**Summary.** This roadmap constructs the distinguished invertible object of a finite tensor category without assuming semisimplicity, a braiding or a pivotal structure. It relates projective socles to duality, proves finite-dimensional quasi-Hopf algebras are Frobenius, and identifies the distinguished representation with the integral character. It constructs the general finite-category Radford isomorphism and the canonical Frobenius algebra of a unimodular category. It also proves the Cartan-degeneracy theorem with its additive double-dual hypothesis.

FiniteTensorAndExactModuleCategories supplies covers, tensor exactness and representability. TensorMoritaAndCentres supplies finite reconstruction and algebra-module comparisons. QuasiHopfAlgebrasAndTwists supplies actual quasi-Hopf representations. HopfologicalAlgebra supplies ordinary Hopf integral conventions. PivotalSpherical supplies the fusion comparison, not a nonsemisimple proof. Layer 0 fixes projective and dual data; Layers 1–2 build distinguished objects and quasi-Hopf comparisons; Layers 3–4 build Radford duality and Cartan/trace consequences.

## Conventions

- C is a finite tensor category over algebraically closed k of arbitrary characteristic unless stated otherwise. H is a finite-dimensional quasi-Hopf algebra. Ordinary Hopf statements over an arbitrary field are identified separately and can be proved after scalar extension and descent.
- L(X) is the chosen left dual with evaluation L(X)⊗X→𝟙; R(X) is the chosen right dual with evaluation X⊗R(X)→𝟙. Their square functors are covariant strong monoidal. Cancellation is by specified natural isomorphisms, not definitional equality.
- Write ρ for the EGNO §6.4 distinguished invertible object and D=L(ρ), following EGNO Theorem 7.18.7. Prove the comparison with the projective construction in Layer 1. The Radford comparison is L²(X)≅D⊗R²(X)⊗D⁻¹.
- P_i→S_i is a projective cover, I_i an injective envelope, and C_ij=[P_i:S_j]. The Cartan matrix over k is obtained by mapping these integers into k.
- For a nonzero left integral Λ, define α by Λh=α(h)Λ. Integral subspaces include zero; a chosen integral is nonzero. Do not normalize ε(Λ)=1 until semisimplicity has been proved.
- The canonical algebra in C⊠Cᴹᵒᵖ and the canonical central algebra R_Z(𝟙) in Z(C) are different constructions. Their comparisons are explicit.

## Layer 0: projective and dual data

### 0.1 Covers, envelopes and Nakayama permutation

Using the finite algebra model, construct the permutation relating indecomposable projective covers to injective envelopes. Prove its independence of representatives and compute heads and socles. Identify the effects of L and R on covers and envelopes, and construct their permutation actions on simple classes. Define the finite-category Nakayama functor from the finite algebra model, with its representing Hom-dual comparison and equivalence independence.

Prove the projective-unit criterion: if 𝟙 is projective, then X≅𝟙⊗X is projective for every X, and the finite category is semisimple.

Source: EGNO §§6.1 and 6.4 and Corollary 4.2.13.

*Needs:* FiniteTensorAndExactModuleCategories §§0.1–0.3; Mathlib finite-dimensional linear duals; ArtinAlgebras §2.3.

## Layer 1: distinguished objects

### 1.1 The projective construction

Construct the simple class ρ appearing in the duality/Nakayama permutation and prove it is tensor-invertible. Prove the projective-cover and simple-object identities of EGNO Lemma 6.4.2 and Corollary 6.4.3, with both left and right dual permutations explicitly written. Prove
soc(P_i)≅L(ρ)⊗R²(S_i)≅L²(S_i)⊗L(ρ).
Use these identities to characterize ρ and D independently of choices and prove the finite-algebra Nakayama comparison ν≅ρ⊗L²(−)≅R²(−)⊗ρ.

Source: EGNO Lemma 6.4.2, Corollary 6.4.3 and Definition 6.4.4. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §0.2 for the rigid tensor adjunctions.

### 1.2 Unimodularity and transport

Define unimodularity by ρ≅𝟙 and prove equivalence with D≅𝟙. Prove invariance under tensor equivalence, compatibility with Deligne products and the projective-unit/socle characterization. Prove that fusion categories are unimodular and identify the resulting comparison with PivotalSpherical §6.6.

Source: EGNO Definition 6.5.7 and Remark 6.5.9. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §1.1; FiniteTensorAndExactModuleCategories §0.4; PivotalSpherical §6.6 for its fusion construction.

**Check.** In the Taft algebra g³=1, x³=0, gx=q xg with q a primitive cube root, Λ=(1+g+g²)x² is a left integral and Λg=qΛ. Thus ρ is g↦q; soc(P_j)=χ_(j−1) and ν(P_j)=P_(j+1).

## Layer 2: quasi-Hopf Frobenius and integral theory

### 2.1 The Frobenius comparison

For finite-dimensional quasi-Hopf H prove H≅H* as left H-modules, with action (h·f)(x)=f(xh). Construct a nondegenerate associative bilinear pairing, its Frobenius functional and the equivalent module isomorphism. Compare the representation-category projectives and socles with §1.1 and prove the finite-dimensional quasi-Hopf Frobenius theorem through those comparisons. Prove transport under gauge twists and quasi-Hopf isomorphisms.

Source: EGNO Corollary 6.4.5. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 1.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; Tau Ceti LinearMap.IsFrobeniusFunctional.

### 2.2 Integrals and the distinguished character

Construct the left and right integral subspaces; prove they are one-dimensional and interchanged by the antipode. Define the algebra character α from right multiplication on the left-integral line and prove its independence of a nonzero choice. Identify ρ in Rep(H) with the one-dimensional representation α. Prove the integral-line, character and unimodularity comparisons under isomorphisms and twists, and prove that left and right integral lines coincide exactly in the unimodular case.

Source: EGNO Definition 6.5.1 and Propositions 6.5.3 and 6.5.5. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§1.1–1.2, 2.1; QuasiHopfAlgebrasAndTwists §§1.1–1.2; HopfologicalAlgebra §§1.1, 1.3–1.4 for ordinary Hopf conventions.

### 2.3 Semisimplicity and trace criteria

For a nonzero left integral Λ prove Λ²=ε(Λ)Λ and equivalence of semisimplicity, ε(Λ)≠0, Λ²≠0 and the existence of a scalar normalization making Λ idempotent. Construct the projection onto the trivial representation. The ordinary Hopf prototype is `isSemisimpleRing_iff_counit_ne_zero`.

Source: EGNO Proposition 6.5.6. The ordinary Hopf trace criterion is proved in §4.2 after its categorical trace input.

*Needs:* §§0.1, 2.2; HopfologicalAlgebra §§1.1–1.3; Mathlib linear traces and projective objects.

**Check.** In k[C_p] with characteristic p, Λ=Σ_g g is nonzero and Λ²=0. Existence of a nonzero integral does not imply semisimplicity.

## Layer 3: finite Hopf bimodules and Radford duality

### 3.1 The canonical algebra and kernel composition

For B=C⊠Cᴹᵒᵖ construct the action (X⊠Y)⋅Z=X⊗Z⊗Y and A=internalEnd_B(𝟙). Prove its representability, algebra structure and right-module reconstruction. Construct the kernel-composition product ⊙ from left-exact endofunctors using finite copowers and the actual finite Eilenberg–Watts equivalence. Give its unit A, associator and coherence.

Construct the right A-module category 𝓗 and the strong monoidal equivalences
F_l(V)=(V⊠𝟙)⊗A and F_r(V)=(𝟙⊠V)⊗A
from C to (𝓗,⊙), together with the monoidal natural isomorphism η_V:F_l(V)≅F_r(V). Prove all exactness and reconstruction hypotheses in the finite nonsemisimple setting. Compare the construction with PivotalSpherical §6.5 only after proving the general result.

Source: EGNO Definition 7.18.1 and Proposition 7.18.5; Etingof–Nikshych–Ostrik, An analogue of Radford's S⁴ formula for finite tensor categories, §2 and Proposition 2.3.

*Needs:* FiniteTensorAndExactModuleCategories §§0.3–0.4, 2.1, 3.1–3.2; TensorMoritaAndCentres §§0.1–0.2 for right-module comparisons; PivotalSpherical §6.5 for its fusion comparison.

### 3.2 The distinguished module and Radford isomorphism

Construct the dual right A-module and prove (D⊠𝟙)⊗A≅L(A), with D identified with L(ρ). Use §3.1's faithful reconstruction to construct the natural tensor isomorphism
δ_X:L²(X)≅D⊗R²(X)⊗D⁻¹.
State the unit and tensor diagrams and prove independence of module-isomorphism choices. Derive the fourth-dual conjugation formula through left/right cancellation, and prove that there is one positive integer N with (L²)^N≅(R²)^N as monoidal functors (EGNO Corollary 7.19.2). Recover the ordinary Hopf S⁴ formula by computing the categorical comparison on actual representations. Recover the canonical fusion comparison without replacing it by an arbitrary fourth-dual trivialization.

Source: EGNO Theorem 7.18.7, Theorem 7.19.1 and Corollary 7.19.2; Etingof–Nikshych–Ostrik, An analogue of Radford's S⁴ formula for finite tensor categories, Theorem 3.3.

*Needs:* §§1.1, 3.1; HopfologicalAlgebra §1.3 for integral/winding conventions; PivotalSpherical §§6.6–6.7 for the canonical fusion comparison.

### 3.3 Canonical Frobenius algebra in the unimodular case

For unimodular C construct the module isomorphism A≅L(A), its scalar-choice torsor and the induced Frobenius counit and comultiplication. Prove the two counit laws and Frobenius identities, with equations corresponding to EGNO (7.67)–(7.68). Prove independence, rescaling rules and transport under tensor equivalences. For finite multitensor categories apply this construction separately to each diagonal finite tensor category C_ii under the explicit hypothesis ρ_i≅𝟙_i. This is the blockwise Frobenius statement; no additional off-diagonal comparison is a target here.

Source: EGNO Proposition 7.20.1, Exercise 7.20.2, Definition 7.20.3, Corollary 7.20.4 and Remark 7.20.5. The exercise supplies a proof target.

*Needs:* §§1.2, 3.1–3.2; FiniteTensorAndExactModuleCategories §0.6; TensorMoritaAndCentres §3.1 for the central-algebra comparison.

## Layer 4: Cartan and semisimplicity consequences

### 4.1 Cartan degeneracy

For a nonsemisimple finite tensor category and an additive natural isomorphism u:id_C≅L², prove that the integer Cartan matrix, regarded over k, is singular. Construct the trace identity used in the proof and prove its determinant is zero in k. Monoidality of u is not required. State the characteristic-zero consequence separately; singularity after reduction modulo p does not imply that the integer determinant is zero.

Source: EGNO Theorem 6.6.1. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §0.2 for tensoring projectives and §0.5 for Jordan–Hölder multiplicities; `TauCeti.doubleDualTrace`; Mathlib `LinearMap.trace`.

### 4.2 Canonical-algebra trace and Hopf consequences

For f:A→L²(A) prove that nonzero left double-dual trace implies semisimplicity of C, using §0.1's projective-unit criterion. Deduce for ordinary finite Hopf algebras that Tr(S²)≠0 implies semisimplicity and cosemisimplicity. Compare with Tr_H(S²) on Hopf representations. The ordinary Hopf prototype `isSemisimpleRing_of_trace_antipode_sq_ne_zero` states both conclusions, with cosemisimplicity expressed as semisimplicity of the convolution dual algebra. Use LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter for the right-invariant identity. Prove the left-integral identity of EGNO Proposition 7.18.12 and the dual coproduct formula of Proposition 7.18.14 used to show that the double of a semisimple and cosemisimple Hopf algebra is semisimple, retaining both hypotheses.

Source: EGNO Propositions 7.18.9–7.18.15. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1, 2.2–2.3, 3.1–3.2; HopfBraidingAndDoubles §§3.1–3.2; `TauCeti.doubleDualTrace`, `TauCeti.finrank_leftIntegral`, `TauCeti.antipode_bijective` and the native integral identities in `TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`.

## Scope and ownership

This roadmap owns general finite distinguished objects and Radford duality, quasi-Hopf Frobenius/integral comparisons and the stated Cartan/trace consequences. HopfologicalAlgebra owns the ordinary Hopf integral and Nakayama API. PivotalSpherical owns the normalized fusion trace characterization. No general pivotal structure is assumed.


## Exact supplier contracts

### From Mathlib and Tau Ceti

Use projective objects, finite-dimensional duals and `LinearMap.trace`. Tau Ceti's `LinearMap.IsFrobeniusFunctional` supplies ordinary Frobenius functionals; `TauCeti.doubleDualTrace` supplies the categorical trace. `TauCeti.leftIntegral`, `TauCeti.finrank_leftIntegral`, `TauCeti.antipode_bijective` and `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` supply ordinary Hopf integral facts. The quasi-Hopf Frobenius/character comparison and the left-integral identity of EGNO Proposition 7.18.12 and the dual coproduct formula of Proposition 7.18.14 remain targets here.

### From FiniteTensorAndExactModuleCategories and ArtinAlgebras

FiniteTensorAndExactModuleCategories §§0.1–0.4, 2.1 and 3.1–3.2 supply finite abelian data, projective covers/envelopes, finite Deligne products, Eilenberg–Watts and representable internal Homs. §0.6 supplies multitensor blocks. ArtinAlgebras §2.3 supplies finite module envelopes. §0.1 here proves projective unit implies semisimplicity; §3.1 constructs kernel composition without a semisimple simple-object sum.

### From TensorMoritaAndCentres

§§0.1–0.2 supply right-module and balanced tensor conventions; §3.1 the central-algebra comparison. The canonical algebra, exact Hopf-bimodule equivalence and blockwise Frobenius maps remain here.

### From QuasiHopfAlgebrasAndTwists and HopfologicalAlgebra

QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2 and 2.1 supply quasi-Hopf representation and twist data. HopfologicalAlgebra §§1.1–1.4 supplies ordinary integral/winding conventions. The categorical distinguished object is compared with the correctly handed ordinary modular character in §2.2.

### From PivotalSpherical and HopfBraidingAndDoubles

PivotalSpherical §§6.5–6.7 supplies the canonical fusion normalization used in the comparisons; it does not replace the nonsemisimple constructions. HopfBraidingAndDoubles §§3.1–3.2 supplies finite-double input to §4.2.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §§6.4–6.6 and 7.18–7.20, especially Theorems 6.6.1, 7.18.7 and 7.19.1.
- Etingof, Nikshych and Ostrik, [An analogue of Radford's S⁴ formula for finite tensor categories](https://arxiv.org/html/math/0404504), International Mathematics Research Notices (2004), Proposition 2.3 and Theorem 3.3.
