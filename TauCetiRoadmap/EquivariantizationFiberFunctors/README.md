# Roadmap: fiber functors on equivariantizations and coherent Clifford data

**Summary.** Let a finite group act coherently on a finite tensor category over an algebraically closed field of characteristic zero. Fiber functors on its equivariantization are classified by conjugacy classes of subgroup-equivariant module categories whose underlying module category is exact, indecomposable and semisimple, whose subgroup action on simple objects is transitive, and whose stabilizer cocycle is nondegenerate. The ambient tensor category need not be semisimple. This builds an explicit classification by constructing the functors, their monoidal constraints and the equivalence relation, rather than merely counting simple objects.

TensorGroupActionsAndEquivariantization supplies the coherent action, equivariant objects and crossed-product Morita witness. FiniteTensorAndExactModuleCategories supplies the finite linear and exact module carriers. TensorMoritaAndCentres supplies balanced products and transport of module categories. RepresentationTheory/InductionRestriction supplies scalar projective representations and twisted group algebras. NonsymmetricTannakaReconstruction turns the resulting fiber functors into finite Hopf realizations without imposing symmetry.

Layer 0 constructs the rank-one, semisimplicity and graded-induction tools. Layer 1 constructs subgroup-equivariant modules and their conjugacy comparison. Layer 2 proves the stabilizer criterion. Layer 3 gives the classification, cyclic specialization and Hopf realization. Layer 4 gives the complete general Clifford description for gaugings, including both subgroup choices in the prime cyclic case. Explicit classifications of Nikshych's Hopf algebras and the small-radical table are separate scopes; they are not implementation targets here.

## Conventions

Fix an algebraically closed field k of characteristic zero, a finite group G and an essentially small finite tensor category C with End_C(1)=k. All functors are k-linear. A fiber functor F:C→Vect_fd(k) is exact, faithful and strong monoidal, with F₂:F(X)⊗F(Y)→F(X⊗Y) and F₀:k→F(1). Identify fiber functors by monoidal natural isomorphism, retaining C and its action as marked data. No symmetry or braiding of F is required.

A rank-one module category means its underlying k-linear abelian category is equivalent to Vect_fd(k). It does not mean a possibly nonsemisimple finite category with one simple isomorphism class. Exactness of a module category means projective P in C gives projective P⋅m, using the existing predicate; it is distinct from exactness of an action functor. Indecomposability refers to the underlying C-module category, not just to an extended or equivariantized action.

Use the supplier's coherent action T_g and η_(g,h):T_gT_h→T_(gh). For an H-equivariant C-module category use U_h and c^h_(X,m):U_h(X⋅m)→T_h(X)⋅U_h(m), with μ_(g,h):U_gU_h→U_(gh). Retain the pentagon, unit maps and the equation saying μ is module natural; in the nonstrict form its target uses η_(g,h,X). The source's strict ambient action is a specialization, or is reached by a constructed equivariant strictification and transport, not by silently deleting η. Composition is right-to-left.

For a simple X in M and h in its stabilizer choose f_h:U_h(X)→X. With normalized units, the scalar cocycle convention is

`f_g U_g(f_h) μ_(g,h,X)⁻¹ = α_X(g,h) f_(gh)`.

The twisted group algebra has e_g e_h=α_X(g,h)e_(gh). The source uses simple **right** modules over this algebra. Compare them explicitly with the supplier's left-module/projective-representation convention: Hom(X,Y) has left multiplier α_X⁻¹, whereas Hom(Y,X) has left multiplier α_X. If ρ_g is the former left projective action, define its right e_g-action by ρ_g⁻¹, so right multiplication has multiplier α_X. Equivalently dualize the latter left α_X-module; the finite semisimple Hom-pairing compares the two constructions. Neither inverse can be suppressed by renaming α.

Finite direct-sum decompositions retain their actual full summand subcategories inside the ambient module category. Two equivalent copies of the same neutral module category remain distinct components. Source MM's component argument is implemented with these occurrences, not with a set of abstract equivalence classes which might identify them.

## Layer 0: reusable finite-category and graded-module tools

### 0.1 Rank-one exact module categories and fiber functors

Construct the equivalence between k-linear right-exact endofunctors of Vect_fd(k) and finite vector spaces by evaluation at k, with its composition/tensor comparison. From a C-action on a category equipped with a linear abelian equivalence to Vect_fd(k), construct F(X)=X⋅k under that equivalence, its F₂ and F₀ and both monoidal diagrams. Prove exactness in X and faithfulness using the finite rigid action and exact-module hypotheses. Conversely F defines X⋅V=F(X)⊗V, with the actual action constraints; Vect_fd(k) is semisimple, so this module category is exact. Construct the equivalence between module equivalences and monoidal natural isomorphisms of the resulting functors, and prove independence of the chosen identification with Vect_fd(k). This gives the bijection of equivalence classes, with actual forward/inverse constructions. ConcreteFusionCategories §3.3 states the Tambara–Yamagami instance C=TY(A,χ,τ) of this correspondence; this section is the statement for a general finite tensor category.
Source: GGM Proposition 3.1; EGNO Proposition 7.3.3 and Example 7.4.6.
*Needs:* FiniteTensorAndExactModuleCategories §§0.1–0.3, 1.1, 2.1–2.2; TensorMoritaAndCentres §0.2; Mathlib finite vector spaces and linear functors.

### 0.2 Semisimplicity and equivariant descent

For a coherent action of a finite H on a finite k-linear abelian category M, construct the exact faithful forgetful functor, induction ⊕_h U_h and its two adjunctions, comparing the existing equivariant-object carrier. Prove M^H is semisimple iff M is semisimple. The forward implication uses that the forgetful functor preserves projectives through its exact right adjoint, and every m is a direct summand of the underlying induction of m. The reverse implication averages a splitting and uses |H| invertible. Retain these hypotheses, while not requiring M to be a tensor category. In particular, a rank-one M^H forces M to be semisimple.
Source: GGM §3.2, citing Tambara Proposition 5.2; prove this argument here on the finite abelian carrier.
*Needs:* TensorGroupActionsAndEquivariantization §§0.1, 1.1; FiniteTensorAndExactModuleCategories §§0.1, 0.3; Mathlib projective objects and finite biproducts.

### 0.3 Nondegenerate scalar cocycles

Scalar cocycles are normalized factor sets α with `[TauCeti.IsFactorSet α]`, and k_α[H] is the existing `TauCeti.twistedMonoidAlgebra k H α` with its basis and multiplication; no second cocycle predicate is introduced. Prove the algebra is finite-dimensional semisimple by the projective version of averaging (`isSemisimpleRing_twistedMonoidAlgebra`). Call α nondegenerate when this algebra is simple (`IsSimpleRing`); prove this holds iff it has exactly one simple module class, iff it is a full matrix algebra over k (`isSimpleRing_twistedMonoidAlgebra_iff`). Invariance under coboundary change is the existing `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`, and under conjugation of H the existing `TauCeti.TwistedMonoidAlgebra.domCongr` along the conjugation automorphism; prove the inversion comparison k_(α⁻¹)[H]≃k_α[H]ᵐᵒᵖ by e_g↦e_g⁻¹ (`nonempty_algEquiv_inv_mulOpposite`) and the resulting dual-module comparison. Derive |H|=d² for its unique simple module's dimension d (`natCard_isSquare_of_isSimpleRing`). For a trivial cocycle prove nondegeneracy iff H={e} (`isSimpleRing_twistedMonoidAlgebra_one_iff`); for cyclic H prove H²(H,kˣ)=0, that is `TauCeti.schurMultiplier k H` is trivial, by a normalized generator lift and extraction of an |H|-th root in k (`subsingleton_schurMultiplier_of_isCyclic`). Do not infer the same for arbitrary finite H.
Source: GGM Corollary 3.5 and Corollary 3.7.
*Needs:* RepresentationTheory.InductionRestriction §§7.1–7.4; RepresentationTheory.CharacterTheory §§2.1–2.3; CohomologyOfGroups §6.1; Mathlib finite-dimensional algebras, simple rings and algebraic closedness; Tau Ceti twisted monoid algebras and Schur multipliers.

### 0.4 Graded balanced induction and component transport

For a faithfully G-graded finite tensor category D with neutral C, construct D_S for subgroups S and the (D_(aSa⁻¹),D_S)-bimodule D_(aS) for left cosets. Prove homogeneous product equivalences D_g⊠_C D_h≃D_(gh), their unit/associator comparisons, and invertibility of components in this finite, possibly nonsemisimple setting. These are proved here from the grading; the fusion-only supplier is not used to change the hypotheses. Construct Ind_(D_S)^D(N)=D⊠_(D_S)N, its coset decomposition, restriction and module-functor comparisons. Prove restriction of an exact D-module to C is exact, exactness of induction from an exact D_S-module, and that an indecomposable exact D_S-module whose C-restriction is indecomposable induces an indecomposable D-module. Preserve nonzero coset components and their projective objects, with proofs using the balanced products and inverse component actions.
Source: MM Propositions 4.2–4.3, Lemma 4.5 and Lemmas 5.1–5.2.
*Needs:* TensorMoritaAndCentres §§2.1–2.2; FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2, 3.2.

### 0.5 Type-1 pairs and their exact equivalence relation

A type-1 pair is S≤G and an indecomposable exact D_S-module N whose restriction to C is indecomposable. Prove every indecomposable exact D-module is induced from such a pair by decomposing its C-restriction into actual full indecomposable summands, letting homogeneous component action permute these occurrences, and taking the stabilizer of one occurrence. Construct the restricted D_S-action and the action-induced equivalence with its induction. Prove two pairs (S,N),(R,L) induce equivalent D-modules iff there is a∈G with S=aRa⁻¹ and N≃D_(aR)⊠_(D_R)L as D_S-modules. Prove this is an equivalence relation and give the resulting quotient bijection. An abstract equivalence D_g⊠_C N≃N alone does not say that the embedded component is fixed.
Source: MM Lemma 4.4, Definition 5.10, Lemma 5.11, Proposition 5.12 and Theorem 5.13, with the occurrence convention above.
*Needs:* §§0.4; FiniteTensorAndExactModuleCategories §2.1; Mathlib finite group actions, stabilizers and quotient sets.

## Layer 1: subgroup-equivariant exact modules

### 1.1 Twisted module actions with their coherence

Construct H-equivariant module categories from the existing module functors and normalized coherent action, including c, μ, their unit maps and every module-naturality/pentagon diagram. Construct equivariant module functors, transformations, identities, composition and equivalences. Prove equivalence with (C⋊H)-module structures extending the given C-action, by [X,h]⋅m=X⋅U_h(m) and inverse restriction to [1,h]; exhibit the associators in both directions. Compare the nonstrict η with the source's strict formulas and construct any normalization/strictification actually used.
Source: GGM equations (2)–(6); GM Definition 3.1 with equations (3.2)–(3.3).
*Needs:* TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.3; FiniteTensorAndExactModuleCategories §§1.1, 2.2; Mathlib natural isomorphisms and monoidal coherence.

### 1.2 Equivariant module categories and exactness

Construct M^H with v_(gh)μ_(g,h)=v_g U_g(v_h), and its C^G-action
`(X,u)⋅(m,v)=(X⋅m, (u_h⋅v_h)c^h_(X,m))`.
Prove the action constraints, exactness and functor/transformations comparison. Prove M is exact over C iff it is exact over C⋊H iff M^H is exact over C^G. Prove the projectivity assertions through the actual Morita witness and equivalence M^H≃Fun_(C⋊H)(C,M), with handedness converted from the supplier. Underlying functor exactness alone does not establish this theorem.
Source: GGM Proposition 2.2; GM Lemma 3.3 and Proposition 3.4 with equation (3.5).
*Needs:* §§0.4, 1.1; TensorGroupActionsAndEquivariantization §§1.1, 1.3; TensorMoritaAndCentres §§0.2, 2.2; FiniteTensorAndExactModuleCategories §2.1.

### 1.3 Producing subgroup data from an exact module

Prove every indecomposable exact C^G-module is equivalent to M^H for H≤G and an H-equivariant M whose underlying C-module is indecomposable and exact. Transport the given module through the marked Morita witness to C⋊G, apply the type-1 construction, convert its (C⋊H)-action by 1.1 and use 1.2's actual equivalence. Retain the original C^G-action in the final equivalence, not merely the underlying abelian category. Semisimplicity of M is not assumed in this step.
Source: GGM Proposition 2.2; GM Proposition 3.4(4).
*Needs:* §§0.5, 1.1–1.2; TensorGroupActionsAndEquivariantization §1.3; TensorMoritaAndCentres §2.2.

### 1.4 Conjugate subgroup-equivariant module categories

For a∈G and R-equivariant N define the a-conjugate module by pulling the (C⋊R)-action back along Ad_(a⁻¹); its C-action is X⋅^a n=T_(a⁻¹)(X)⋅n and its aRa⁻¹-action is U_(a⁻¹ha). Transport all c, μ and η. Define (H,M)∼(R,N) iff H=aRa⁻¹ and M is H-equivariantly C-module equivalent to this conjugate. Prove M^H≃N^R as C^G-modules iff these pairs are conjugate, for indecomposable exact underlying C-modules. Compare the coset bimodule (C⋊G)_(aR)⊠_(C⋊R)N with the conjugate using [V,ar]↦[T_(a⁻¹)(V),r] and its left/right module comparisons; do not reduce equivalence to conjugacy of subgroups alone.
Source: GGM Definition 2.3 and Theorem 2.4; MM Proposition 5.12.
*Needs:* §§0.5, 1.1–1.3; TensorGroupActionsAndEquivariantization §1.3; Mathlib conjugation and equivalence relations.

## Layer 2: stabilizers and the rank-one criterion

### 2.1 Scalar obstruction cocycles with choices and transport

For finite semisimple M with coherent H-action construct the action on simple isomorphism classes and stabilizer H_X. From chosen f_h and the actual μ construct α_X in kˣ by the displayed convention. Prove normalization, the cocycle equation using the pentagon, and change f_h↦b_h f_h gives α'_(g,h)=b_g b_h b_(gh)⁻¹ α_(g,h), which is the coboundary hypothesis `α' g h * b (g * h) = α g h * (b g * b h)` of `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`, so k_(α')[H_X]≃k_α[H_X]. For Y=U_a(X), use transported maps U_a(f_s)μ_(a,s)⁻¹μ_(asa⁻¹,a) to compare the stabilizer classes under conjugation, then extend to isomorphic representatives. Keep all unit comparisons in the nonnormalized version.
Source: GGM Definition 3.2 with equations (7)–(8) and Proposition 3.3 with equation (9).
*Needs:* §1.1; TensorGroupActionsAndEquivariantization §0.1; CohomologyOfGroups §6.1; Mathlib simple objects and Schur's lemma.

### 2.2 Orbit blocks and twisted stabilizer modules

Construct the equivalence from each H-orbit block of M^H to finite right k_(α_X)[H_X]-modules, with induction/direct-sum formulas, inverse multiplicity space and all morphism comparisons. Derive the multiplier orientation from v_(gh)μ=v_gU_g(v_h); compare a left α_X⁻¹ action ρ with the right α_X action e_g↦ρ_g⁻¹, and compare it with the dual of the left α_X action on Hom(Y,X) using the finite semisimple Hom-pairing. Verify the reverse order of right operators and both inverse constructions. Assemble the finite orbit decomposition and prove the bijection of simple classes with (orbit, simple twisted stabilizer module). This generalizes the existing fusion-C simple-object target to a finite semisimple module category which need not be monoidal.
Source: GGM Proposition 3.4; TensorGroupActionsAndEquivariantization §1.2 is the fusion specialization, not a proof for the present carrier.
*Needs:* §§0.3, 1.2, 2.1; RepresentationTheory.InductionRestriction §§7.1–7.4; Mathlib finite biproducts and finite linear duals.

### 2.3 The rank-one equivariantization criterion

Prove for finite semisimple M that M^H≃Vect_fd(k) iff H acts transitively on Irr(M) and α_X is nondegenerate for one, hence every, simple X. Sum the numbers of simple twisted modules over the actual orbit blocks and use 0.3's semisimple matrix-algebra criterion. Construct an abelian equivalence to Vect_fd(k), not only a cardinal equality. A nonempty M is required. For an arbitrary finite M first use 0.2: rank-one M^H forces semisimplicity of M, then apply the criterion.
Source: GGM Corollary 3.5.
*Needs:* §§0.2–0.3, 2.1–2.2; FiniteTensorAndExactModuleCategories §0.1.

## Layer 3: classification and finite Hopf realization

### 3.1 The fiber-functor classification

Construct a bijection between monoidal-isomorphism classes of fiber functors on C^G and conjugacy classes of pairs (H,M), with H≤G, underlying M indecomposable exact semisimple over C, H transitive on Irr(M) and nondegenerate α_X. The forward map uses 0.1, 1.3 and 0.2; the reverse uses 1.2, 2.3 and 0.1. Prove both composites equal their class, and well-definedness by 1.4, including all choices of simple representatives, f_h and equivalence M^H≃Vect_fd(k). Keep coherent subgroup data; no quotient solely by the permutation action is substituted.
Source: GGM Theorem 3.6.
*Needs:* §§0.1–0.2, 1.2–1.4, 2.3; Mathlib quotients and equivalences.

### 3.2 Cohomologically trivial and cyclic specialization

If H²(L,kˣ)=0 for every L≤G, prove the classification reduces to pairs with a free transitive H-action on Irr(M), retaining exactness, indecomposability, semisimplicity and conjugacy. For cyclic G obtain the hypothesis by 0.3 for all subgroups; prove |Irr(M)|=|H|. The reduction does not mean every arbitrary free-transitive action admits module-equivariant coherence.
Source: GGM Corollary 3.7.
*Needs:* §§0.3, 3.1; CohomologyOfGroups §6.1; Mathlib cyclic subgroups and orbit-stabilizer.

### 3.3 Actual finite Hopf realizations

For each classified F reconstruct the finite coefficient Hopf algebra B_F=Coend(F) and its dual A_F=B_F∨, with the finite rigid-category proof of finite-dimensionality and bijective antipode. Compare C^G≃Comod_fd(B_F)≃Rep_fd(A_F) as k-linear tensor categories, with F identified with the vector-space forgetful functor. Prove dim A_F=FPdim(C^G)=|G|FPdim(C), hence this FP dimension is an integer whenever such F exists. If C is fusion, prove A_F is semisimple via the actual representation equivalence. Classify the realizations as marked tensor categories over the forgetful functor: unrelated identifications of C^G may change the quotient if one forgets that marking.
Source: GGM introduction; EGNO Theorems 5.3.12 and 5.4.1.
*Needs:* §3.1; NonsymmetricTannakaReconstruction §§1.1–1.3, 2.1–2.4; TensorGroupActionsAndEquivariantization §1.1; FiniteTensorAndExactModuleCategories §0.5; Mathlib finite duals and Hopf algebras.

## Layer 4: Clifford data and gaugings

### 4.1 Neutral-module extensions and induction

Take a faithful G-graded fusion category E with neutral B. A Clifford datum (S,N,Ñ) consists of S≤G, an indecomposable semisimple B-module N and an E_S-module structure Ñ on the same underlying category extending N. Construct its induced E-module and prove every indecomposable exact E-module is obtained this way, using 0.5 and the equivalence of exactness and semisimplicity for finite module categories over fusion categories. The unit is projective, so exactness forces every module object to be projective; arbitrary nonexact finite module categories are excluded. State the full induced-pair equivalence relation from 0.5. For each coset retain the nonzero summand and its number of simples; invertibility of an E_g-bimodule does not in general imply preservation of this number. ConcreteFusionCategories §3.3 is the Tambara–Yamagami case E=TY(A,χ,τ), graded by C₂ with neutral Vec_A, built from both subgroups of C₂ by induction and extension; this section is the statement for a general faithfully graded fusion category.
Source: GGM §5 and Theorem 5.4; MM Theorem 5.13.
*Needs:* §§0.4–0.5; FusionExtensionsAndBrauerPicard §2.1; FiniteTensorAndExactModuleCategories §§2.1–2.2.

### 4.2 Coherent equivariant Clifford lifts

For a G-crossed braided E with action ρ, construct the h-twist (h⁻¹Sh,N^h,Ñ^h), with action X⋅^h n=ρ_h(X)⋅n and induced-module comparison. An H-equivariant lift consists of actual equivalences Ind(S,Ñ)→Ind(h⁻¹Sh,Ñ^h) and coherence maps giving the U,c,μ of 1.1. Test each individual equivalence by 0.5's coset criterion and then impose the full group/unit/module coherence separately. Construct morphisms and transport of lifts. The extension of N to E_S and a coherent H-lift of the induced E-module are separate pieces of data; invariance of N's class supplies neither automatically.
Source: GGM Definitions 5.1–5.2 and Remark 5.3.
*Needs:* §§0.5, 1.1, 4.1; TensorGroupActionsAndEquivariantization §§0.1, 3.1.

### 4.3 Fiber functors on a gauging

For E^G construct the bijection with tuples (H,S,N,Ñ,u), where (S,N,Ñ) is a Clifford datum, u is a coherent H-equivariant lift, H acts transitively on Irr(Ind(S,Ñ)) and its stabilizer cocycle is nondegenerate. Two tuples are equivalent exactly when their associated H-equivariant E-modules are conjugate by 1.4, not by independent arbitrary changes of H and S. Prove both directions by 3.1 and 4.1–4.2. The crossed braiding constructs the gauging's braiding but the fiber functor is only tensor; no symmetric realization is asserted.
Source: GGM Theorem 5.4.
*Needs:* §§1.4, 3.1, 4.1–4.2; TensorGroupActionsAndEquivariantization §3.1.

### 4.4 Both prime cyclic branches

For G=C_p, p prime, prove precisely these possibilities: H={e}, S=G and an E-module of rank one, modulo the G-action on fiber functors of E; or H=G and the induced E-module has p simples on which a generator acts as one p-cycle. In the latter branch S={e} gives E⊠_B N=⊕_g E_g⊠_B N, each of its p summands having rank one, while S=G gives an E-module of rank p with that coherent G-action. Prove no other subgroup choices occur. Exclude S={e} in the first branch by the lower bound of p nonzero summands, not by a false rank-preservation claim. Retain the induced conjugacy quotient and all equivariant coherence in both branches.
Source: GGM Corollary 5.5 and its proof.
*Needs:* §§0.4, 3.2, 4.1–4.3; Mathlib prime cyclic groups and finite sums.

## Worked examples

- G={e} reduces 3.1 to the rank-one exact C-module/fiber-functor correspondence, not to automatic existence of a fiber functor.
- C=Vect_fd(k) with trivial G-action gives C^G≃Rep_k(G). Its indecomposable semisimple C-module M is Vect_fd(k); the transitivity condition is automatic, but H can be nontrivial when its stabilizer cocycle is nondegenerate. Thus freeness is correct only in 3.2's cohomologically trivial case.
- For H=C₂×C₂, the normalized cocycle α((a,b),(c,d))=(−1)^(bc) gives a twisted algebra M₂(k). The trivial cocycle gives the commutative k⁴ instead. This detects dropping the stabilizer cocycle from the rank-one criterion.
- For C=Rep_fd(H₄), Sweedler's four-dimensional Hopf algebra, G trivial and M=Vect_fd(k) via the forgetful functor, M is exact and semisimple though C is not semisimple. The main theorem retains this example.
- The finite category of modules over k[ε]/(ε²) has one simple class but is not equivalent to Vect_fd(k). This detects replacing the definition of rank one by a bare simple-class count.
- For D=Vec_G and induction from Vec_H, the neutral restriction has [G:H] distinct full copies of Vec, even though all are abstractly equivalent. The component action is the coset action, not an action on a singleton obtained by collapsing those copies.
- For cyclic prime gaugings, p nonzero neutral summands force total rank at least p. No statement that every invertible bimodule preserves rank is needed.

## Scope and ownership

This roadmap owns the subgroup-equivariant finite module classification, its scalar rank-one criterion, and the general Clifford/gauging specialization. It also owns the reusable graded exact induction/type-1 tools needed by this classification. It does not copy or replace coherent tensor actions, ordinary equivariantization, balanced category products, scalar projective representation theory or general nonsymmetric reconstruction. It proves their interfaces on the exact carriers above. Fiber-functor existence is a conclusion of the classification conditions, not an ambient hypothesis used to construct every finite tensor category.

The explicit Nikshych H_p counts, Tambara--Yamagami rank-two module construction, small-radical table, twisted-double tests and elliptic gauging exclusions from GGM require further source-specific targets and are outside this charter. No application in that table is claimed from integrality alone. This charter gives the complete general theorem and its stated cyclic specialization; contributors should not attempt those omitted classifications as implicit last-layer work.

## Exact supplier contracts

### From FiniteTensorAndExactModuleCategories

Sections 0.1–0.3 supply finite abelian models, rigid tensoring and adjoints; 1.1 supplies module functors; 2.1 supplies exactness and indecomposable components; 2.2 supplies exact module functors; 3.2 supplies reconstruction. Section 0.5 supplies the finite projective-weighted FP dimension for 3.3. No semisimplicity of C is imported into Layers 0–3.

### From TensorGroupActionsAndEquivariantization

Sections 0.1–0.2, 1.1 and 1.3 supply action coherence, module transport, equivariant objects and the marked crossed-product Morita witness. Section 1.2 is its fusion specialization of stabilizer classification; 2.2 here proves the general semisimple module-category version. Section 3.1 supplies the crossed gauging's braiding. The general inverse fusion construction is not used to assume C is fusion.

### From TensorMoritaAndCentres

Sections 0.2, 2.1–2.2 supply module-functor/bimodule comparisons, balanced products and Morita transport of exact modules. Respect the reversed endofunctor composition convention when comparing the source's dual category. Neither algebra-object tensor products nor a bare equivalence of underlying abelian categories replace these module comparisons.

### From RepresentationTheory/InductionRestriction, RepresentationTheory/CharacterTheory and CohomologyOfGroups

InductionRestriction 7.1–7.4 supply scalar factor sets, projective representations, twisted algebras and central extensions. CharacterTheory 2.1–2.3 supplies the finite split semisimple algebra structure. CohomologyOfGroups 6.1 supplies scalar cochains; use multiplicative kˣ through its additive type synonym in the existing group cohomology API. This charter proves the cyclic-root and nondegenerate matrix-algebra refinements.

### From NonsymmetricTannakaReconstruction

Sections 1.1–1.3 and 2.1–2.4 supply the coefficient coend, finite criterion, bialgebra reconstruction and both duals/antipode. Section 3.3 here takes its finite Hopf dual to obtain representations with the original fiber functor. The symmetric Tannakian theorem is not the reconstruction input.

### From FusionExtensionsAndBrauerPicard

Section 2.1 supplies graded fusion component invertibility for 4.1. The finite nonsemisimple homogeneous-product tools in 0.4 are owned here. The G-crossed braided category and its action used in 4.2–4.3 are the carrier of TensorGroupActionsAndEquivariantization §3.1; no O₃/O₄ classification of extensions is used.

### From Mathlib and Tau Ceti

Use existing categories, linear functors, natural isomorphisms, monoidal functors, finite vector spaces, simple/projective objects, group actions and quotient types. Use the existing Tau Ceti factor sets `TauCeti.IsFactorSet`, twisted algebras `TauCeti.twistedMonoidAlgebra` with `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary` and `TauCeti.TwistedMonoidAlgebra.domCongr`, and the Schur multiplier `TauCeti.schurMultiplier`. Suggested.lean states the scalar targets of 0.3 on these carriers; the category-level targets are specified in this README on the supplier carriers above.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*, AMS, 2015: Proposition 7.3.3, Example 7.4.6, §§7.5–7.6, Example 7.12.25, Theorems 5.3.12/5.4.1.
- [GGM] C. Galindo, C. Gallego and Y. Morales, *Fiber Functors of Equivariantizations of Finite Tensor Categories*, arXiv:2607.10525v1, §§2–3 and the general-theorem/prime-cyclic part of §5. Numbers above are those of the arXiv version.
- [GM] C. Galindo and M. Mombelli, *Module categories over finite pointed tensor categories*, arXiv:1102.4882v3, §3: Definition 3.1, Lemma 3.3 and Proposition 3.4.
- [MM] A. Mejía Castaño and M. Mombelli, *Equivalence classes of exact module categories over graded tensor categories*, arXiv:1711.06118v5, §4 (Propositions 4.2–4.3, Lemmas 4.4–4.5) and §5 (Lemmas 5.1–5.2, Definition 5.10, Lemma 5.11, Proposition 5.12, Theorem 5.13). Its Lemmas 4.4 and 5.11 and the proof of Theorem 5.13 let the group act on equivalence classes of summands; this roadmap uses the action on the summands themselves, as stated in the Conventions.
- D. Tambara, *Invariants and semi-direct products for finite group actions on tensor categories*, J. Math. Soc. Japan 53 (2001), 429–456, Theorem 4.1 and Proposition 5.2. DOI: https://doi.org/10.2969/jmsj/05320429. The finite abelian semisimplicity proof is an explicit target here.
