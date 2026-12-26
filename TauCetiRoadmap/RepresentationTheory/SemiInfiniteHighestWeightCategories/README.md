# Roadmap: Semi-infinite highest weight categories and quasihereditary coalgebras

**Summary.** Let `𝕜` be algebraically closed and let `𝒞` be an essentially small, locally finite `𝕜`-linear abelian category with simples indexed by a lower finite poset. Then `𝒞` is highest weight for that order exactly when it is equivalent, as a labelled `𝕜`-linear category, to the finite-dimensional right comodules of a Donkin quasihereditary coalgebra for the same order. The equivalence identifies standards, costandards, tiltings and saturated truncations.

For an `ε`-stratified category with a chosen tilting generator containing every indecomposable signed tilting, Ringel duality reverses the order and replaces `ε` by `−ε`. In the lower finite case the direct sum of Hom functors from the tilting summands gives an exact equivalence between ascending signed costandard flags in the ind-category and ascending signed standard flags in the upper finite dual. In the upper finite case cohom gives the reverse equivalence on these flag categories, with the costandard flags in the ind-category of the lower finite dual. For a tilting-bounded essentially finite category both equivalences hold on finite flags, and the dual is again essentially finite and tilting-bounded.

**StratifiedAlgebras** supplies finite flags, heredity and the field comparisons. **ArtinAlgebras** supplies finite-length decomposition and projective covers. Tau Ceti supplies the comodule categories and finite duality. **MotivesAndAlgebraicCycles** supplies reconstruction from a given fiber functor and **NonsymmetricTannakaReconstruction** supplies the ind-completion of finite comodules.

Layers 0–2 construct the ambient categories, strata and flags. Layer 3 treats coalgebras. Layers 4–6 cover tiltings, Ringel duality, bases, rigidity and examples.

## Conventions

- Work on the Brundan–Stroppel, Raedschelders–Van den Bergh and Mazorchuk–Miemietz theorems over an **algebraically closed field** `𝕜`, as in the cited sources. Coulembier's lower finite highest weight results [CI, §§3–4] use the same field setting. His general ind-completion results [§2.2] have their own abelian-category hypotheses. The underlying coalgebra, comodule and finite-support lemmas keep arbitrary-field hypotheses whenever their proofs permit them.
- Use right comodules `ρ:M → M ⊗ C`, as in `TauCeti.Comodule`. For finite-dimensional `C`, these correspond to left modules over the convolution algebra `C*`, with `f · m=(1 ⊗ f)ρ(m)`. Fix this action before translating standards or taking opposites.
- Individual simples are indexed by `B`, strata by a poset `Λ`, and the stratum map is a surjection `ρ:B → Λ` with finite fibers, after discarding unused strata. Distinct simples in one stratum remain distinct. A sign is a function `ε:Λ → {+,-}`.
- “Lower finite” means each principal lower set is finite. “Upper finite” has the dual meaning. Use native `LocallyFiniteOrderBot`/`LocallyFiniteOrderTop` or the equivalent set-finiteness hypotheses. A saturated subset is a lower ideal. Interval finiteness alone is weaker.
- A locally finite abelian category here has finite-length objects and finite-dimensional Hom spaces. Distinguish it from its ind-completion. An upper finite module category can contain objects of infinite length. The four ambient category conditions, their realization data and the Schurian envelope are specified in §0.3.
- A locally unital algebra has a specified family of pairwise orthogonal idempotents whose finite sums supply local units. Modules are locally unital. Locally finite-dimensional means every corner `e_iAe_j` is finite-dimensional. A locally finite-dimensional module has each `e_iM` finite-dimensional. Essentially finite-dimensional means each `Ae_i` and `e_iA` is finite-dimensional. Use `⨁_{i,j} Hom(T(i),T(j))`, with opposite multiplication as required for left modules, for the tilting algebra.
- References S0.3, S2.2 and similar denote targets of StratifiedAlgebras. The word *Schurian* describes a category of locally finite-dimensional modules as specified in §0.3.

## Layer 0: Finite support and categorical foundations

### 0.1 Native coalgebra foundations

Use native `TauCeti.Comodule`, `TauCeti.ComoduleCat`, `TauCeti.FGComoduleCat`, subcomodules, corestriction, cofree comodules and the abelian structures over a field. For finite-dimensional `C`, identify finite-dimensional right comodules with finite-dimensional left `C*`-modules via the convolution action. Use `TauCeti.Comodule.convolutionActionEquiv` to reconstruct the coaction and `TauCeti.Comodule.Hom.convolutionLinearEquiv` on morphisms. For a finite-dimensional algebra `A` use `TauCeti.FGComoduleCat.equivalenceFGModuleCat` for its dual coalgebra. Prove exactness, naturality, compatibility with evaluation into the double dual and agreement of the two equivalences for `A = C*`.

For a subcoalgebra `D ⊆ C`, `CoactionFactorsThrough` tests whether the image of the coaction lies in `M ⊗ D`. Identify this condition with the existence of a `D`-coaction recovering the given coaction under corestriction.

*Needs:* Tau Ceti coalgebras, right comodules, finite duality and convolution; Mathlib finite-dimensional duality.

### 0.2 Finite subcoalgebras and ind-completion

First work with an essentially small abelian category `𝒞` on a small skeleton. Use the Grothendieck property of `Ind(𝒞)` and enough injectives to construct injective envelopes there, before choosing any comodule realization. Inside an injective containing the object, take a maximal essential extension using exactness of directed unions. Show that it has no proper essential extension by extending maps into the ambient injective. Quotient that injective by a maximal subobject disjoint from the extension. The induced inclusion of the extension into the quotient is essential and hence an isomorphism, giving a retraction. Prove extension fullness of `𝒞` in `Ind(𝒞)` and the natural comparison `colim_i Extⁿ_𝒞(X,Y_i) ≅ Extⁿ_{Ind(𝒞)}(X,colim_i Y_i)` for `X ∈ 𝒞`, filtered diagrams `Y` in `𝒞` and all `n ≥ 0` [CI, Theorem 2.2.1].

For a coalgebra `C`, use the finite-subcoalgebra theorem and apply NonsymmetricTannakaReconstruction §1.4 to identify the ind-embedding with the inclusion of finite-dimensional comodules into all comodules. Transport the envelopes and Ext comparison across this equivalence. In particular finite-dimensional comodules are extension full in all comodules [CI, Lemma 1.3.2 and Theorem 2.3.1]. The envelopes can be infinite-dimensional and the finite-dimensional category can lack enough projectives.

*Needs:* §0.1; NonsymmetricTannakaReconstruction §1.4; Tau Ceti finite subcoalgebras and essential monomorphisms; Mathlib ind-completion, Grothendieck abelian categories, enough injectives, filtered colimits and Ext.

### 0.3 Ambient categories and realization interfaces

Work with `𝕜`-linear abelian categories and equivalences. Keep the field and the chosen universe in each interface. Take an essentially small source for finite-length reconstruction. Use a small skeleton there and a small set of generators for the categories with coproducts, working in a larger universe for the category of all modules.

| Ambient category | Explicit condition or model | Required comparison |
| --- | --- | --- |
| Locally finite | Every object has finite length and every Hom space is finite-dimensional | Equivalence with finite-dimensional right comodules over a coalgebra |
| Finite | Locally finite, with a projective generator | Equivalence with finite-dimensional left modules over a finite-dimensional algebra |
| Essentially finite | Locally finite, with enough projectives and enough injectives | Equivalence with finite-dimensional modules over an essentially finite-dimensional locally unital algebra |
| Schurian | Equivalent to locally finite-dimensional modules over a locally finite-dimensional locally unital algebra | The locally unital algebra and equivalence are realization data. Hom spaces and object lengths need not be finite |

For locally unital `A`, show that finite sums of the chosen idempotents witness `TauCeti.IsIdempotented A`. Use `TauCeti.NondegMod 𝕜 A` for left modules. Identify nondegeneracy with `M = ⨁_i e_iM` using common local units and orthogonality. Treat right modules via the opposite algebra.

Develop the following constructions separately.

1. For the finite case take the opposite endomorphism algebra of a projective generator and construct the Hom equivalence, its inverse and the labeled simple/projective comparisons. For the locally finite case choose one simple `L_b` per isomorphism class and its injective envelope `I_b` in `Ind(𝒞)` from §0.2. Set `ω(X) = ⨁_b Hom(X,I_b)^*`. On simples use essentiality to identify `Hom(L_c,I_b)` with `Hom(L_c,L_b)`. By exactness and induction on length, only finitely many summands contribute to each `X` and each is finite-dimensional. Prove that `ω` is additive, linear, exact and faithful, detecting each nonzero image. Apply MotivesAndAlgebraicCycles §5.2 to obtain the coalgebra, the equivalence with finite-dimensional right comodules and the natural identification of the underlying vector-space functor with `ω`. Compare choices via equivalences of comodule categories. No canonical coalgebra independent of the fiber functor is asserted. [BS, §2.1, Lemma 2.1] and [CI, Lemma 1.3.2].
2. In a linear abelian category with small coproducts and a small family of compact projective generators `(P_i)`, form `(⨁_{i,j} Hom(P_i,P_j))ᵒᵖ`. Construct the equivalence with all locally unital modules by `⨁_i Hom(P_i,-)`, including the inverse, local units and the generator proof. Prove its restriction to finite-dimensional and locally finite-dimensional objects under the respective finiteness conditions. [BS, Lemma 2.4.]
3. For essentially finite categories use one indecomposable projective per simple in the ind-completion and prove compact projectivity there. Enough projectives and injectives force the left and right distinguished ideals to be finite-dimensional. Prove the converse and the finite-simple-set specialization. For a Schurian realization construct projective covers, injective hulls, restricted duality `M°=⨁_i(e_iM)^*`, and independence up to Morita equivalence. In the pointed realization choose one primitive idempotent per simple via the indecomposable projective covers. Prove that the component at this idempotent detects that simple and computes its multiplicity. [BS, §§2.3–2.4, especially Lemmas 2.16, 2.19 and Corollary 2.20.]
4. For essentially finite `𝒞`, define `Env(𝒞)` as the full subcategory of `Ind(𝒞)` whose objects have finite multiplicity at every simple, measured by the supremum over finite-length subobjects. Identify it with the locally finite-dimensional module category of the same realization. Define `Fin` by finite-length objects and prove the inverse equivalences on the Cartan-bounded Schurian categories, those for which every row and column of the Cartan matrix has finite support. Prove the equivalent condition that every indecomposable projective and injective has finite length. This is the condition called “Cartan-finite” in [BS, Lemma 2.22].

Each realization comparison includes exactness, scalar linearity and natural isomorphisms on simples, projectives and injectives where those objects belong to the indicated category. Use the Schurian realization specified in the table throughout Layers 0–6.

*Needs:* §§0.1–0.2; MotivesAndAlgebraicCycles §5.2; ArtinAlgebras §§0.1–0.3, 1.5, 2.2; Tau Ceti idempotented algebras and nondegenerate modules; Mathlib linear abelian categories, generators and finite-dimensional duals.

### 0.4 Serre subquotients and admissibility

For a chosen simple labeling and stratum map with finite fibers, construct the Serre subcategories `𝒞_{≤λ}`, `𝒞_{<λ}` and the stratum `𝒞_λ=𝒞_{≤λ}/𝒞_{<λ}`. For Schurian categories use the pointed realization of §0.3 for support. The components at arbitrary local units can group distinct simples together. Form each stratum as Mathlib's Serre-class localization at `isoModSerre`, as in S0.4. Construct the inclusions and their two adjoints. In the finite, essentially finite and Schurian cases construct both adjoints of the quotient as well. In a locally finite category apply [BS, Lemma 2.26] only when the retained simples have covers and hulls in the source of that quotient. For a stratum this is exactly the admissibility condition below. Identify units and counits and compare with quotient and corner functors in an algebra realization. [BS, Lemmas 2.23–2.27.]

Call a stratification admissible when every `L(b)` has a projective cover and an injective hull in `𝒞_{≤ρ(b)}`. Prove this automatically for the finite, essentially finite and upper finite regimes. In the lower finite regime retain it as a hypothesis until §2.1 proves it from finite saturated stratification. For an admissible stratification prove every stratum is finite abelian. Prove natural comparison isomorphisms for successive quotients and truncations, including the coherence for three nested supports. [BS, §3.1, axiom (A).]

*Needs:* §0.3; StratifiedAlgebras Layer 0; Mathlib Serre classes, localization and adjunctions.

### 0.5 Coend coalgebras and cohom

For a locally unital realization `A` and a locally finite-dimensional left module `T`, construct the restricted right dual `T°=⨁_i(e_iT)^*` and put `C_T=T° ⊗_A T`. For any locally unital left module `V`, extend the actions on `T°` and `V` to the unitization `A⁺ = Unitization 𝕜 A` using their scalar actions. Realize `T° ⊗_A V` by `TauCeti.BalancedTensorProduct 𝕜 A⁺ T° V`. Prove that the balancing relations for `A⁺` span exactly those for `A` in `T° ⊗_𝕜 V`, since the scalar part already balances. Deduce the universal property for `A`-balanced bilinear maps and naturality in `V`.

For each finite-dimensional `e_iT` take a basis `v_r` and dual basis `v^r`. For `c_{rs} = [v^s ⊗ v_r]` the coproduct is `Σ_u c_{ru} ⊗ c_{us}` and the counit is `δ_{rs}`. Check that convolution corresponds to reversed composition by evaluating on the matrix coefficients. Prove independence of bases and descent through the balanced relations. [BS, (2.13)–(2.14).]

Construct `End_A(T)ᵒᵖ ≅ C_T^*`, where the endomorphism algebra carries the finite topology. Identify `C_T` with the continuous dual of that topological algebra. Construct the right `C_T`-comodule structure on `T° ⊗_A V` by `[v^s ⊗ w] ↦ Σ_u [v^u ⊗ w] ⊗ c_{us}` for `w ∈ e_iV`. Check balancing, counitality, coassociativity and naturality in any locally unital `V`. Prove `Cohom_A(T,V) = T° ⊗_A V ≅ Hom_A(V,T)^{cont,*}` and its adjunction with `⨁_i Hom_{C_T}((e_iT)^*,-)`. Prove that finitely generated `V` gives a finite-dimensional comodule. [BS, Lemmas 2.9–2.11.] Layer 4 applies this construction to a tilting generator.

*Needs:* §§0.1, 0.3; Tau Ceti `TauCeti.BalancedTensorProduct` and its universal property; Mathlib unitization, coalgebras, finite-dimensional duals and linear topologies.

## Layer 1: Stratifications, signs and the finite comparison

### 1.1 Standardization functors

Build standardization and costandardization from the stratum adjunctions. For a simple in a stratum, use its projective cover or injective hull to define the full standard or costandard, and the simple itself to define the proper versions. Prove independence of chosen covers and realizations. Recover S0 and S1.3 over finite Artin algebras in the split field case.

*Needs:* §0.4; StratifiedAlgebras Layers 0–1.

### 1.2 ε-stratification

First work in a finite or essentially finite category, with an interval-finite weight poset and §0.4's admissible stratification. Implement [BS, §§3.1–3.2] with the following choice at the stratum of `b`.

| Sign | `Δ_ε(b)` | `∇_ε(b)` |
| --- | --- | --- |
| `+` | `Δ(b)` | `∇̄(b)` |
| `−` | `Δ̄(b)` | `∇(b)` |

For each label `b`, require a projective object `P_b` and an epimorphism `P_b ↠ Δ_ε(b)` whose kernel has a finite flag by `Δ_ε(c)` with `ρ(c) ≥ ρ(b)`. Here `P_b` need not be the projective cover and equal strata are allowed. Prove the equivalent dual axiom in which an injective `I_b` contains `∇_ε(b)` with cokernel finitely filtered by `∇_ε(c)` for `ρ(c) ≥ ρ(b)`. Prove also the projective-cover and injective-hull formulations of [BS, Theorem 3.5], including exactness of standardization for negative strata and costandardization for positive strata. Use this same existential projective axiom for §2.1's upper finite regime, with [BS, Theorem 3.33]. A fully stratified category satisfies the condition for every sign. Semisimple singleton strata give highest weight categories. Compare the all-positive finite axiom with S1.2, retaining the map from simple labels to strata. For the **all-positive** comparison, truncate a projective cover to the principal lower ideal and prove that the full standard is its image. Its kernel is generated by traces from outside that ideal and has a flag by full standards in strictly higher strata. Keep the weak inequality in the general signed axiom. Compare proper objects with S1.3.

`Sign`, `signedStandard` and `signedCostandard` encode the table. `SignedProjectiveAxiom` uses `hasFiniteFlag`, the local formulation of S0.3 on native filtrations with a single factor per step.

*Needs:* §1.1; StratifiedAlgebras Layers 0–1.

**Check.** Give `𝕜[x]/(x²)` one negative stratum. The signed standard is the simple. Its projective cover has one more copy of that simple in the kernel. A strict inequality here would exclude this signed structure.

### 1.3 Basic homological API

In §1.2's finite and essentially finite settings, prove that `Hom(Δ_ε(b),∇_ε(c))` is `𝕜` for `b=c` and zero otherwise, and that all positive Ext groups between these pairs vanish. Prove finite-flag multiplicity independence, the Hom-dimension formulas, extension/summand closure, and recognition of finite standard flags by degree-one Ext against all signed costandards, with the dual criterion for costandard flags. [BS, Theorems 3.11 and 3.14, Corollaries 3.12–3.13 and 3.15–3.16.] Prove the lower-ideal and upper-ideal truncation comparisons of [BS, Theorems 3.17–3.18], preserving labels and signs. See §2.2 for infinite flags and §4.3 for finite Ringel duality. The finite highest weight specialization agrees with S2–S3.

*Needs:* §§1.1–1.2; StratifiedAlgebras Layers 2–3; Mathlib Ext.

## Layer 2: Upper and lower finite stratifications and flags

### 2.1 Four stratification regimes

Use the finite-fiber simple-to-stratum map of §0.4. Fix the ambient category, poset condition and stratification axiom as follows.

| Regime | Ambient category | Poset condition | Stratification axiom |
| --- | --- | --- | --- |
| Finite | Finite abelian | Finite weight set after removing empty strata | §1.2's projective flag axiom |
| Essentially finite | Essentially finite abelian | Every interval `[λ,μ]` finite | §1.2's projective flag axiom |
| Upper finite | Schurian | Every `{μ:μ ≥ λ}` finite | §1.2's projective flag axiom in the Schurian category |
| Lower finite | Locally finite abelian | Every `{μ:μ ≤ λ}` finite | Every finite lower-ideal Serre subcategory is finite `ε`-stratified |

Prove the upper finite equivalence of the projective and injective axioms [BS, Lemmas 3.31–3.32, Theorem 3.33 and Definition 3.34]. Prove the homological tests for their infinite flag categories in §2.2. Prove that the lower finite axiom implies admissibility and gives compatible finite strata [BS, Definition 3.50]. For the highest weight specialization compare [CI, Definition 3.1.2 and Theorem 3.1.3]. In the upper finite case reduction uses finite upper-ideal quotient categories. In the lower finite case it uses finite lower-ideal Serre subcategories. Construct those functors explicitly and prove the relevant preservation statements.

*Needs:* §0.4; §§1.2–1.3; Mathlib locally finite orders.

### 2.2 Three infinite flag interfaces

Use native filtrations and subobjects. Define three separate object properties. Indexing posets may be uncountable. Write `𝓕(Θ)` for finite flags.

1. In an upper finite category, an ascending `Δ_ε`-flag of `V` is a monotone family `V_ω ⊆ V`, indexed by a directed poset with least element `0`, with `V_0=0`, `⋃_ω V_ω=V`, and `V_υ/V_ω ∈ 𝓕(Δ_ε)` whenever `ω<υ`.
2. In that same category, a descending `∇_ε`-flag is an antitone family `V_ω ⊆ V`, on such a poset, with `V_0=V`, `⋂_ω V_ω=0`, and `V_ω/V_υ ∈ 𝓕(∇_ε)` whenever `ω<υ`. Both properties are imposed on objects of the Schurian category itself. [BS, Definition 3.35.]
3. For a lower finite `𝒞`, an ascending `∇_ε`-flag of `V ∈ Ind(𝒞)` is a directed family of subobjects exhausting `V`, with each term finitely `∇_ε`-filtered and, for each label `b`, a finite bound on its multiplicity in all terms. The bound may depend on the label. No condition on the successive quotients as in (1) is imposed. [BS, Definition 3.52.]

Denote the resulting categories by `𝓕_asc(Δ_ε)`, `𝓕_dsc(∇_ε)`, and `𝓕_asc(∇_ε)`, always recording their ambient category. For (3), prove that adjoining a least index with zero term gives an equivalent indexing convention, and that the finite-stage multiplicity equals `dim_𝕜 Hom(Δ_ε(b),V_ω)`. The three structures are `UpperAscendingFlag`, `UpperDescendingFlag` and `LowerAscendingCostandardFlag`, respectively. The last expresses the bound using these Hom dimensions. In the upper finite case prove labelwise multiplicity finiteness as a theorem from local finite dimensionality. Prove multiplicity independence, summand closure and Ext recognition with these domains [BS, Lemma 3.36, Theorems 3.37 and 3.39, Lemmas 3.53–3.54 and Theorem 3.56]. For the upper finite flags prove, respectively, vanishing of all `Ext¹(V,∇_ε(b))` and of all `Ext¹(Δ_ε(b),V)` as necessary and sufficient conditions. Within those classes finiteness of the flag is equivalent to finite generation and finite cogeneration, respectively. For the lower finite ind-category require both `Ext¹(Δ_ε(b),V) = 0` and finite-dimensional `Hom(Δ_ε(b),V)` for each `b`. In each test prove the corresponding vanishing in all positive degrees.

For transport by an exact functor require that the relevant finite factors go to flagged objects, allowing zero. Require preservation of the indicated directed union in (1) and (3), and of the zero intersection in (2). In (3) also bound each target multiplicity. It suffices that for each target label only finitely many source factors can contribute to that label. Prove these properties for the truncations used below by computing local components or images of finite subobjects.

*Needs:* §§0.2–0.3, 1.3, 2.1; Mathlib filtrations, subobjects, filtered colimits and Ext.

**Check.** In the ind-category for a discrete semisimple family, the sum of infinitely many copies of a single simple has vanishing Ext and unbounded multiplicity. One copy of each of infinitely many distinct simples passes the lower finite test but has infinite length.

### 2.3 Truncation calculus

Prove that finite support is contained in a finite saturated lower set in the lower finite case. Supply natural transition isomorphisms for standards and costandards, including cocycle compatibility for three nested truncations. These maps support the coalgebra comparison and the construction of tiltings in Layer 4. Prove extension fullness for each finite lower-ideal truncation of a lower finite category, with the comparison maps for inclusions of ideals [BS, Theorem 3.59] and [CI, Corollary 3.2.2]. Apply the upper finite quotient comparisons to the surviving labels and check transitivity for nested upper sets [BS, Lemma 3.49].

*Needs:* §§1.3, 2.1–2.2; Mathlib finite lower closures.

### 2.4 Assembly of finite highest weight categories

For a set-indexed family of finite highest weight categories over the fixed algebraically closed field, construct their finite-support direct sum, with morphisms and exact sequences componentwise. Prove it is locally finite and highest weight for the disjoint union of the finite weight posets. Construct its standard, costandard and projective objects componentwise. Identify finite-support objects, Hom spaces and finite filtrations explicitly, and distinguish this category from its ind-completion. For BGG category `𝒪` over `ℂ`, take a finite-length category with a central action and scalar central characters on simples. Construct the decomposition into **generalized** central-character summands. A product of the character ideals of the composition factors annihilates an object. Group equal ideals and apply the Chinese remainder theorem to the resulting powers of pairwise comaximal ideals. Prove naturality, vanishing of cross-character Hom and exactness of each projection. Given the finite summand data of StratifiedAlgebras S8.1 for every character, deduce the assembly theorem for the whole category. A summand can contain several blocks, and the full category need not have one finite projective generator.

*Needs:* §§1.3, 2.1, 2.3; StratifiedAlgebras Layer 8; Mathlib finite direct sums and comaximal ideals.

### 2.5 The full BGG category 𝒪

Work over `ℂ` with a finite-dimensional semisimple Lie algebra, a triangular decomposition `𝔤 = 𝔫⁻ ⊕ 𝔥 ⊕ 𝔫⁺` and the root order. Apply §2.4 to **all** of category `𝒪`, including nonintegral highest weights. Use the ordinary Lie-algebra category and restricted duality of LocallyAnalyticRepresentationsOfLocalGroups §§4.1–4.4. Separate its Lie-algebra arguments from the algebraic character lattice. The weights here range over `𝔥*`.

1. Use triangular PBW and a finite-dimensional Borel-stable generating space to bound the weights by finitely many downward root cones and prove finite-dimensionality of weight and Hom spaces. A maximal weight vector in a simple gives a surjection from the corresponding Verma module. Prove that the simples are exactly `L(λ)` with distinct highest weights. Harish-Chandra’s theorem identifies the set for a generalized central character `χ` with a finite dot orbit `Λ_χ`. Use §2.4 to project exactly to this summand. The centre may act with a nilpotent part.
2. For `λ ∈ Λ_χ`, choose `N` larger than every height of `ν−λ` with `ν ∈ Λ_χ` and `ν ≥ λ`. Take the cyclic Borel module generated at weight `λ` whose underlying `U(𝔫⁺)`-module is the quotient by all root-height pieces of height at least `N`. Prove that it is finite dimensional, with a flag by weight lines, bottom-to-top in decreasing height, ending at `λ` once. Induce to `𝔤` and project to `χ`. Call the result `E_λ`. PBW makes induction exact. The resulting flag ends at `M(λ)` and all other Verma sections have strictly higher weights.
3. Show `Hom(E_λ,V) ≅ V_λ` naturally in `V ∈ 𝒪_χ`. Every weight of `V` lies below a label in `Λ_χ`, so every vector of weight `λ` satisfies the truncating relations. Thus each `E_λ` is projective and their sum is a finite projective generator. Pass by §0.3 to modules over its opposite endomorphism algebra.
4. The Verma heads, scalar endomorphisms and support give the directed Hom condition. The presentations in step 2 imply that nonzero `Ext¹(M(λ),M(μ))` forces `λ < μ`. Apply StratifiedAlgebras S1.1 to the family of higher Vermas. Split the projective cover `P(λ) ↠ M(λ)` off `E_λ ↠ M(λ)` over the quotient. Summand closure gives the required strict Verma flag on its kernel. Now apply S8.1, identify the costandards with restricted dual Vermas and assemble by §2.4.

This construction supplies the projective presentations used in this application of S8.1. It uses no highest weight structure on the summands as an input. For the category, projectives and standard filtrations compare the Fall 2023 lecture PDFs [E, Lemma 15.3, Corollary 15.7, Lemma 15.9, §§16.2–16.3 and Corollary 20.5(ii)]. Steps 2–4 give a direct truncation argument.

*Needs:* §§0.3, 2.4; LocallyAnalyticRepresentationsOfLocalGroups §§4.1–4.4; LieHighestWeight §§3.1, 7.1; StratifiedAlgebras Layer 1; StratifiedAlgebras Layer 8; Tau Ceti triangular PBW, Verma modules and central characters.

**Check.** For `𝔰𝔩₂`, recover the two projectives of the principal summand in S8.1. At weight `−1` the singular orbit is a singleton. For a nonintegral weight the two dot-conjugate labels lie in different root-lattice cosets and give distinct blocks of the same generalized central-character summand.

### 2.6 Deleting a finite lower ideal

Let `𝒞` be lower finite highest weight with simples indexed by `Λ` and let `Ω` be a finite lower ideal. Prove that the Serre quotient `Q_Ω:𝒞 → 𝒞/𝒞_Ω` is lower finite highest weight on the complement with its induced order. Identify the images of simples, standards and costandards with the corresponding objects for surviving labels and with zero on `Ω`. For each finite lower ideal `Γ` of the complement, identify its truncation with `𝒞_{Ω ∪ Γ}/𝒞_Ω`. Use the finite upper-ideal quotient theorem on this finite category. Prove naturality under enlarging `Γ` and transitivity under two successive deletions. [CI, Lemma 3.2.4.]

A simple-preserving anti-autoequivalence preserves the Serre subcategory on any finite set of labels and descends to the quotient. Prove this by localization, including the induced quasi-inverse. In §6.6 compute Ext in the quotient itself. Extension fullness for the inclusions in §2.3 gives no general invariance of Ext under deletion.

*Needs:* §§0.4, 1.3, 2.1, 2.3; Mathlib Serre quotients.

### 2.7 Refinement inside the strata

In each regime of §2.1 suppose `𝒞` is fully stratified and every `𝒞_λ` has a highest weight structure on its finite simple set `B_λ`. Put `b ≼ c` when `ρ(b) < ρ(c)`, or when `ρ(b)=ρ(c)=λ` and `b ≼_λ c`. Prove the required order finiteness and show this gives a highest weight structure on `𝒞` with the original simple labels. Identify the refined standard and costandard at `b` with the images of the two corresponding objects of `𝒞_λ` under `j_!` and `j_*`, respectively, followed by inclusion. Prove the identification by the adjunctions and the refined support conditions.

Apply exact standardization to the stratum projective flags, then refine the original full standard flags of projectives. Give the dual argument for injectives. In the lower finite case first work in finite saturated unions of whole strata and restrict to the desired finite refined ideal. Check the independence of this enlargement. [BS, Definition 3.65, Lemma 3.66 and Corollary 3.67.]

`refinedLE` uses the inner comparison only in a single fiber. `refinedLE_trans` verifies that transitivity within each fiber suffices.

*Needs:* §§0.4, 1.1–1.3, 2.1, 2.3; StratifiedAlgebras Layer 2.

## Layer 3: Donkin quasihereditary coalgebras and the comparison

### 3.1 Definition by saturated subcoalgebras

Label the simple comodules by a lower finite poset `Λ`. Define `C(π)` as the largest subcomodule of the regular comodule supported on a saturated subset `π`, and prove it is a subcoalgebra. A Donkin quasihereditary coalgebra requires, for each finite saturated `π`, that `C(π)` is finite-dimensional and `C(π)^*` is quasihereditary for the induced labels. Prove invariance under coalgebra isomorphism and equivalence of comodule categories with their labeled highest weight structures. [RV, §2.11.]

*Needs:* §§0.1–0.2, 2.3; StratifiedAlgebras Layer 2.

### 3.2 Stable objects and Ext

Construct `L(λ),Δ(λ),∇(λ),T(λ)` using the finite theory of StratifiedAlgebras S2–S3 in finite saturated truncations containing `λ`. Prove independence of the truncation up to labelled isomorphism and preservation of filtration multiplicities. For a tilting at `λ` choose it once in the principal lower ideal. Use its inclusions into larger ideals for coherent comparisons, proving indecomposability by full faithfulness and both flags by stability of their factors. No uniqueness of a chosen isomorphism of indecomposable tiltings is required. For finite-dimensional comodules supported on `π` prove Donkin’s comparison `Extⁿ_{C(π)}(V,W) ≅ Extⁿ_C(V,W)` in every degree `n ≥ 0`. Treat finite saturated `π` first and then arbitrary saturated subsets as in [RV, Theorems 2.11.3–2.11.4 and Proposition 2.11.6]. Distinguish ambient comodule Ext from Yoneda Ext in the finite-dimensional subcategory and prove their comparison when using the latter [CI, Theorem 2.3.1]. For finite-ideal truncations in the lower finite categorical formulation, use [CI, Corollary 3.2.2].

*Needs:* §§0.2, 2.3, 3.1; StratifiedAlgebras Layer 3; Mathlib Ext and filtered colimits.

### 3.3 Heredity cochains

Define an exhaustive sequence `0=C_0 ⊂ C_1 ⊂ ⋯` of finite-dimensional subcoalgebras to be a heredity cochain when, for each `n`, the annihilators of `C_n,C_{n-1},…,C_0` in `C_n^*` form a heredity chain. Prove this gives a Donkin quasihereditary structure. Order simple labels by the first stage containing their coefficient coalgebra, refining each new semisimple block compatibly in that finite stage. Show the earlier stages are saturated and that every finite lower set lies in one stage. Conversely construct such a cochain from a Donkin structure with countable `Λ`, using a linear extension obtained by enumerating the labels and adjoining each still missing finite lower closure in a compatible finite order. Lower finiteness makes each added block finite, so every label occurs after finitely many steps. Countability alone would not suffice, as the usual order on `ℤ` shows. Allow finite termination for a finite label set. [RV, Definition 2.11.1 and Proposition 2.11.5.]

*Needs:* §§3.1–3.2; StratifiedAlgebras Layer 2; Mathlib countable sets and finite orders.

### 3.4 Brundan–Stroppel comparison

Over the fixed algebraically closed field, prove that the finite-dimensional comodule category of a Donkin quasihereditary coalgebra is a lower finite highest weight category, and realize every such category by a coalgebra with this structure. Identify simples, standards, costandards, the tiltings obtained in finite truncations and the truncation functors under the equivalence. Prove the corresponding statement on ind-completions. Use the realization from §0.3, use Layer 1 for the finite comparison and §3.2 for compatibility, then pass to ind-completions by §0.2. [CI, Theorem 3.1.3] supplies the lower finite definition comparison. Combine it with the coalgebra and truncation results above for this assembled comparison.

*Needs:* §§0.2–0.3, 1.3, 2.1, 2.3, 3.1–3.2.

### 3.5 Finite terminology check

For a finite-dimensional coalgebra and a fixed labeled order, prove that the Donkin and Dlab–Ringel quasihereditary conditions are equivalent. When these conditions hold, identify the two families of standards and costandards [RVGL2, Theorem A.14]. Include the minimal-order discussion in [RV, §2.10] in the comparison with S4.

*Needs:* §§0.1, 3.1, 3.3; StratifiedAlgebras Layer 2; StratifiedAlgebras Layer 4.

**Check.** For the dual coalgebra of `𝕜[x]/(x²)`, the Donkin standard and costandard both have dimension one. The Dlab–Ringel versions are the regular module, of dimension two [RVGL2, Examples A.3 and A.8].

## Layer 4: Tilting objects and semi-infinite Ringel duality

### 4.1 Tilting objects and boundedness

In finite and lower finite categories define signed tiltings by finite `Δ_ε`- and `∇_ε`-flags. In upper finite categories define them by the intersection of §2.2(1) and §2.2(2). Construct `T_ε(b)`, indecomposable and supported in strata `≤ ρ(b)`, with stratum image `P_{ρ(b)}(b)` when the sign is positive and `I_{ρ(b)}(b)` when negative. Supply a `Δ_ε(b)` bottom section and a `∇_ε(b)` top section in the respective flags and prove uniqueness up to isomorphism with the stated support and stratum image. In finite and lower finite categories obtain finite sums of indecomposables. In the upper finite case allow all families of finite multiplicities indexed by the labels. Show the sums are locally finite-dimensional by the upper finiteness of the order and the finite fibres of `ρ`. Prove compatibility with lower-ideal restriction and upper-ideal quotient in their respective regimes. [BS, Theorems 4.2 and 4.18, Corollary 4.19.]

For an essentially finite category take the Schurian envelopes of subcategories on finite unions of principal lower sets. Interval finiteness makes each such union upper finite. Prove independence of the chosen union by uniqueness and construct the resulting objects in `Env(𝒞)`. Define **tilting-boundedness** (`IsTiltingBounded`) by finiteness of both sets `{a | Hom(T_ε(a),T_ε(b)) ≠ 0}` and `{a | Hom(T_ε(b),T_ε(a)) ≠ 0}` for every `b`. Prove under this condition that all such Hom spaces are finite-dimensional, that the individual tiltings lie in `𝒞`, and that their finite additive closure is the intersection of the two finite flag categories. Individual Hom spaces may all be finite-dimensional even when a row has infinite support. [BS, Definition 4.20, Lemma 4.21 and the following paragraph.]

*Needs:* §§0.3, 1.3, 2.1–2.3; StratifiedAlgebras Layer 3.

### 4.2 The three Ringel constructions

Fix ordinary composition and distinguish these constructions and functors.

- **Lower to upper.** Choose `T=⨁_i T_i ∈ Ind(𝒞)`, with each `T_i` a finite tilting and every indecomposable tilting represented. Set `A_T=(⨁_{i,j} Hom(T_i,T_j))ᵒᵖ`, prove that it is locally finite-dimensional with local units, and take `𝒞'=A_T-mod_lfd`. Construct `F=⨁_i Hom(T_i,-)` from `Ind(𝒞)` into all locally unital modules. Prove that it lands in locally finite-dimensional modules on the indicated flag category. [BS, Definition 4.24.]
- **Upper to lower.** Choose a tilting generator `T` in the upper finite Schurian category (§4.1's decomposition theorem supplies one). Apply §0.5 to a locally unital realization to form `C_T=Coend(T)`, with `C_T^* ≅ End(T)ᵒᵖ` as topological algebras. Take `𝒞'=comod_fd C_T`. Construct `G=Cohom(T,-)` from all modules of the realization to all comodules, and prove that finitely generated modules have finite-dimensional images. Only continuous linear functionals enter this coalgebra. [BS, Definition 4.26.]
- **Essentially finite.** Assume tilting-boundedness. Choose `T=⨁_j T_j ∈ Env(𝒞)`, with every indecomposable tilting occurring with positive finite multiplicity. For the opposite finite-support endomorphism algebra `B_T`, prove that both distinguished left and right ideals are finite-dimensional. Take `𝒞'=B_T-mod_fd` and construct `F=⨁_j Hom(T_j,-)` and `G=Hom(-,T)^*` on `𝒞`. [BS, Definition 4.33.]

For two permitted generators construct the change-of-generator equivalence by comparing with the common indecomposable tilting family. Require labelled exact equivalences intertwining the two restricted functors. In the algebra models prove Morita equivalence respecting local units. In the coalgebra model prove equivalence of the comodule categories. Verify the locally unital hypotheses of §0.5 for the tilting generator.

*Needs:* §§0.3, 0.5, 2.2, 4.1.

### 4.3 Duality and comparison theorems

Retain the original simple label set `B` and stratum map `ρ`, replace `Λ` by its opposite, and replace `ε` by `-ε`.

| Input and construction | Output | Exact equivalence on flags | Distinguished-object identifications |
| --- | --- | --- | --- |
| Lower finite, §4.2's `F` | Upper finite | `F:𝓕_asc(∇_ε) ≃ 𝓕_asc(Δ'_{−ε})` | `FT_ε(b)=P'(b)`, `F∇_ε(b)=Δ'_{−ε}(b)`, `FI(b)=T'_{−ε}(b)` |
| Upper finite, §4.2's `G` | Lower finite | `G:𝓕_asc(Δ_ε) ≃ 𝓕_asc(∇'_{−ε})` | `GT_ε(b)=I'(b)`, `GΔ_ε(b)=∇'_{−ε}(b)`, `GP(b)=T'_{−ε}(b)` |
| Essentially finite and tilting-bounded | Essentially finite and tilting-bounded | `F:𝓕(∇_ε) ≃ 𝓕(Δ'_{−ε})` and `G:𝓕(Δ_ε) ≃ 𝓕(∇'_{−ε})` | `FT_ε(b)=P'(b)`, `GT_ε(b)=I'(b)`, `FI(b)=T'_{−ε}(b)=GP(b)` |

Use labelled isomorphisms on the listed objects and natural isomorphisms between the functors. For the first row `I(b)` is in the ind-category. For the second row `GT_ε(b)` is in the ind-completion of the lower finite target. The entire ascending costandard flag category in that row lives there. Realize the inverse on flags by the opposite construction on the dual category using the matching tilting family. Use the restricted dual of the chosen generator on the other side. In the lower-to-upper direction the inverse is left adjoint to `F`. In the upper-to-lower direction the inverse is right adjoint to `G`. Prove the unit and counit are isomorphisms on these flags. Establish exactness of both restrictions for the inherited exact structures and recover the original labelled category under double Ringel duality. [BS, Theorems 4.25, 4.27 and 4.34, Corollaries 4.29–4.30 and 4.35.] No derived equivalence is included in this infinite theorem.

For a finite highest weight category and a finite tilting generator, prove that these constructions specialize to the ordinary opposite endomorphism algebra and filtered Ringel equivalence of S5.1. For all-positive finite signed structures with singleton labels in a total order, compare S5.2's standard/proper-costandard pairing, retaining the opposite-side change. Proper stratification of the dual and the two-step construction remain S5.3, with its additional hypotheses.

*Needs:* §§2.2, 3.4, 4.1–4.2; StratifiedAlgebras Layer 5; GrothendieckEulerForms §0.5.

### 4.4 Ringel equivalences on individual strata

Use §4.3's generator, opposite order and reversed sign. In addition to its two semi-infinite functors, construct the complementary equivalences on **finite flags** by restricted duality. For a lower finite input use `G(V)=⨁_i Hom(V,T_i)^*` from `𝓕(Δ_ε)` to `𝓕(∇'_{−ε})`, taking `Δ_ε(b)` to `∇'_{−ε}(b)`. For an upper finite input use `F(V)=Hom(T,V)` from `𝓕(∇_ε)` to `𝓕(Δ'_{−ε})`, taking `∇_ε(b)` to `Δ'_{−ε}(b)`. Prove that this last action factors continuously through a finite-dimensional quotient of `End(T)ᵒᵖ`, giving a finite-dimensional `C_T`-comodule. Use the object identifications following [BS, (4.21)–(4.22)] to fix the domains. Include the finite and tilting-bounded essentially finite cases with both functors of §4.3. In both semi-infinite constructions verify the restricted equivalences by dualizing the corresponding finite-flag restrictions of §4.3 on the opposite side.

Write `i:𝒞_{≤λ} → 𝒞`, `j:𝒞_{≤λ} → 𝒞_λ`, `i':𝒞'_{≥λ} → 𝒞'` and `j':𝒞'_{≥λ} → 𝒞'_λ`, with both inequalities in the original order. Use `j_! ⊣ j ⊣ j_*` and `(i')^* ⊣ i' ⊣ (i')^!`. The left truncation takes the largest supported quotient and the right truncation the largest supported subobject. Construct the following exact linear equivalences `𝒞_λ ≃ 𝒞'_λ`.

| Sign at `λ` | Functor, applied from right to left | Model on the stratum |
| --- | --- | --- |
| `+` | `F_λ = j' (i')^! F i j_*` | `Hom(jT_λ,−)` |
| `−` | `G_λ = j' (i')^* G i j_!` | `Hom(−,jT_λ)^*` |

Factor the source functors through the indicated flag categories by exactness of the relevant stratum adjoint and a composition series. Prove that the selected equivalence sends `jL(b)` to `j'L'(b)` for every `b ∈ B_λ`. For the models choose one distinguished `T_b` per label containing one `T_ε(b)` and only lower-stratum extra summands. Put `T_λ=⨁_{b ∈ B_λ} T_b`. Identify the target stratum algebra for these distinguished idempotents with `End(jT_λ)ᵒᵖ`, and establish the displayed natural isomorphisms, including the module actions. Transport along §4.2 for other generators. [BS, Corollaries 4.12, 4.32 and Lemma 4.41.]

*Needs:* §§0.4–0.5, 1.1–1.3, 2.1–2.3, 4.1–4.3; GrothendieckEulerForms §0.5.

### 4.5 Tilting rigidity and the Nakayama permutation

Assume full stratification. In the essentially finite case assume tilting-boundedness for the two constant signs. When the two tilting classes agree, deduce boundedness for the other signs from the identification of indecomposables below. Define tilting rigidity by equality of the full replete tilting subcategories for the two constant signs. Prove there is a unique permutation `ν` preserving the fibres with `T₊(b) ≅ T₋(ν(b))`. On each stratum deduce `P_λ(b) ≅ I_λ(ν(b))`, hence the quasi-Frobenius property. Identify the individual tiltings first by their supports, stratum images and flag tests, working in the envelopes of §4.1 when necessary. Deduce that all sign choices give the same tilting subcategory. At `λ=ρ(b)` the object `T_ε(b)` is `T₊(b)` for positive sign and `T₊(ν⁻¹(b))` for negative sign. [BS, Definition 4.36 and Theorem 4.37.]

Prove that the Ringel dual is again fully stratified and tilting-rigid. Compare both functors of §4.4 using the same tilting generator and a single target corner, keeping its idempotents fixed as the sign changes. A stratum is weakly symmetric, meaning that its Nakayama permutation is trivial, exactly when `F_λ L_λ(b) ≅ G_λ L_λ(b)` for every label there. It is symmetric, meaning that its basic algebra is isomorphic to its linear dual as a bimodule, exactly when `F_λ ≅ G_λ` naturally. [BS, Theorem 4.42.]

*Needs:* §§1.2, 4.1–4.4; ArtinAlgebras §2.2; Mathlib linear duals.

**Check.** In the one-stratum category of the two-vertex oriented cycle with all paths of length two zero, show that the two vertex projectives are injective with interchanged socles. Both signs give the same tiltings as a class, with the two labels exchanged.

## Layer 5: Based algebras and usable morphism descriptions

### 5.1 Bases

Define the based quasihereditary, based signed-stratified and based stratified algebras of [BS, Definitions 5.1, 5.12 and 5.20] using locally unital algebras. Develop basis indexing, multiplication congruences modulo the higher-weight ideals, change of admissible bases, and the standard-module realization. Prove the forward constructions from finite, upper finite and essentially finite based algebras to their respective categories [BS, Theorems 5.9 and 5.17]. Use finite-dimensional modules in the finite and essentially finite cases and locally finite-dimensional modules in the upper finite case. Sections 5.2–5.3 construct the bases from tiltings. Section 5.3 treats the third kind of basis in both directions. A based signed presentation includes the finite-fiber map, the sign, the corner-indexed sets whose products form a basis, the triangular zero conditions, and the basic stratum-algebra condition (εS9). Implement all these axioms, not only the basis condition.

*Needs:* §§0.3, 1.1–1.3, 2.1; Mathlib bases and finite-dimensional linear algebra.

### 5.2 Bases of filtered Hom spaces

For a finite, lower finite, or tilting-bounded essentially finite `ε`-stratified category, let `M` have a finite `Δ_ε`-flag and `N` a finite `∇_ε`-flag. Choose tiltings `T_b` containing `T_ε(b)` and only lower-stratum additional summands. Lift bases of `Hom(M,∇_ε(b))` and `Hom(Δ_ε(b),N)` to morphisms `M → T_b` and `T_b → N`. Prove that the resulting composites, over all labels, form a basis of `Hom(M,N)`. [BS, Theorem 4.43.] Apply this construction to tilting families to obtain the based Ringel algebra of §5.1 with opposite order and reversed sign. Use the finite, lower finite and tilting-bounded essentially finite inputs of [BS, Theorems 5.10 and 5.18], respectively, and prove the realization statements with the hypotheses of Corollaries 5.11 and 5.19. Use finite truncation comparisons where the based upper finite presentation requires them. In particular, distinguish the fixed-sign construction from any assertion about one basis working for every sign. Do not assert the finite-flag basis theorem for arbitrary infinite flags. Section 5.4 treats triangular bases with more general corners.

*Needs:* §§1.3, 2.3, 4.1–4.3, 5.1.

### 5.3 Three-factor bases and full stratification

Implement [BS, Definition 5.20, (S1)–(S7)] in the three algebra regimes of §5.1. Choose special indices `B ⊆ I`, the finite-fibre map `ρ` to a disjoint weight poset of the corresponding finiteness type, and sets `Y(i,a) ⊆ e_iAe_a`, `H(a,b) ⊆ e_aAe_b`, `X(b,j) ⊆ e_bAe_j`. Require every corner-indexed set to be finite and all indexed products `yhx` to form a basis. For distinct `a,b`, allow `H(a,b)` only in a common stratum and `Y(b,a),X(a,b)` only for `ρ(b)<ρ(a)`. Require `Y(a,a)=X(a,a)={e_a}`. In the quotient `A_{≤λ}` by the ideal generated by special idempotents outside `↓λ`, require `A_λ=ē_λ A_{≤λ} ē_λ` basic, with `ē_λ=Σ_{b∈B_λ} ē_b` a primitive orthogonal decomposition.

Prove the two constant-sign basis constructions by grouping the middle factors with either side. Identify all simples as the common heads of the full and proper standards and socles of the full and proper costandards. Prove full stratification for every sign with strata `A_λ-mod_fd`. Use finite-dimensional modules for finite and essentially finite algebras and locally finite-dimensional modules in the upper finite case. [BS, Lemma 5.22 and Theorem 5.23.]

Conversely take a finite, lower finite or tilting-bounded essentially finite fully stratified category. Require tilting rigidity and weak symmetry of all strata. Use §4.5 to choose the same labelled `T_b` as in §4.4 for both signs. Given finite full standard flags on `M` and finite full costandard flags on `N`, choose `Δ(a) ↪ T_a ↠ ∇̄(a)` and `Δ̄(b) ↪ T_b ↠ ∇(b)` from the flags. Lift bases as follows.

| Basis of | Lifts | Map recovering the basis |
| --- | --- | --- |
| `Hom(M,∇̄(a))` | `y:M → T_a` | Postcompose with `T_a ↠ ∇̄(a)` |
| `Hom(Δ(a),∇(b))` | `h:T_a → T_b` | Restrict to `Δ(a)` and project to `∇(b)` |
| `Hom(Δ̄(b),N)` | `x:T_b → N` | Precompose with `Δ̄(b) ↪ T_b` |

Prove that these lifts exist and that all `x ∘ h ∘ y` form a basis of `Hom(M,N)`. Apply this with `M=T_i`, `N=T_j` for a tilting generator containing the distinguished summands. Use identity lifts for the diagonal outer sets. Verify (S1)–(S7) on the opposite finite-support endomorphism algebra with opposite weight order, giving a finite, upper finite or essentially finite based stratified algebra, respectively. For a realization of a finite, upper finite or tilting-bounded essentially finite category satisfying the same rigidity and symmetry assumptions, deduce existence of such a basis after refining its local idempotents by applying this construction to its Ringel dual. [BS, Theorems 4.45 and 5.24(1), Corollary 5.25(1).]

*Needs:* §§1.3, 2.3, 4.1–4.5, 5.1–5.2; Mathlib bases.

### 5.4 Triangular bases with general stratum algebras

Keep the data and product conditions of §5.3 through (S6), dropping (S7). Call the special indices `S`. Form the finite-dimensional corners using these indices and take the actual labels `B` to be the disjoint union of the simple labels of the corners. For each `λ`, prove that `A_{≤λ} ē_λ` is the direct sum of right ideals `ē_s A_λ`, with one copy per `y ∈ Y(i,s)` for `s ∈ S_λ` and all `i`. Use multiplication by `ȳ` on the left. Dually decompose `ē_λ A_{≤λ}` into copies of `A_λ ē_t` indexed by `x ∈ X(t,j)`. These two projectivity statements give exactness of the stratum adjoints. Identify the simples by proper heads and socles. Prove full stratification in the same three module regimes as the forward direction of §5.3. If each corner is quasihereditary for a specified order, apply §2.7 to give the highest weight order and both refined families. [BS, Definition 5.26, Lemma 5.27, Theorem 5.28 and Corollary 5.29.]

*Needs:* §§1.1–1.3, 2.7, 5.3; StratifiedAlgebras Layer 2.

**Check.** For one special index with idempotent `1` in `𝕜 × 𝕜`, take singleton outer sets and a basis of the algebra in the middle. The corner has two simple labels and the one special idempotent is decomposable.

## Layer 6: Essential orders, rigidity and counterexamples

### 6.1 Lower finite essential order

Through §3.4 use the finite S4 comparison on each saturated truncation. Take the reflexive transitive closure of `μ ≤ λ` whenever `L(μ)` occurs in `Δ(λ)` or `∇(λ)`. Prove compatibility for nested saturated sets and minimality among orders presenting the same lower finite highest weight structure, with the finiteness property retained. Relate the result to the minimal order discussed by Raedschelders–Van den Bergh. Use [CI, Definition 4.1.3, Lemma 4.1.4 and Proposition 4.1.5] for the lower finite essential order and equivalence criteria.

*Needs:* §§2.3, 3.4–3.5, 4.1; StratifiedAlgebras Layer 4.

### 6.2 Upper finite rigidity

On one upper finite highest weight category with a fixed labeling of the simples, assume an involutive contravariant autoequivalence fixing each simple up to isomorphism. Prove uniqueness of the highest weight structure up to equality of the labeled standard families [C, §§1.2.7, 4.3.1]. Use the finite standard flags of the indecomposable projectives and the reciprocity formula. In the split case the diagonal Cartan entry is the sum of squares of standard multiplicities. Deduce that a label maximal for one structure has projective standard in the other, and compare the remaining labels by descending induction. At each step subtract the common contributions of all strictly higher labels in the first order. The remaining diagonal entry is one, which forces every additional higher contribution in the second order to vanish. Recover the common standard multiplicity vectors by subtracting the higher sections from the projective, then the common essential order and trace standards. Supply the argument in the Schurian category using component multiplicities even when projectives have infinite length. Compare with StratifiedAlgebras S4.3.

*Needs:* §§1.3, 2.1–2.3; StratifiedAlgebras Layer 4.

### 6.3 Boundary example

Give a concrete test of the failure described in [C, §4.3.2]. Construct the locally unital zigzag algebra with vertices `ℤ`, arrows `a_i:i → i+1`, `b_i:i+1 → i`, and relations `a_{i+1}a_i=0`, `b_i b_{i+1}=0`, `b_i a_i=a_{i-1}b_{i-1}`, with composition written right to left. Prove its vertex projectives have head and socle `L(i)` and middle layer `L(i-1) ⊕ L(i+1)`. In its finite-dimensional locally unital module category, construct highest weight structures for the usual and reverse orders on `ℤ`. Compute the two standards with head `L(i)`. Their radicals are `L(i−1)` and `L(i+1)`, respectively. Prove both structures are essentially finite and the arrow-reversing vector-space duality preserves simples. Their different standards at each fixed label prove inequivalence in the sense of [C]. Reflection of the integer line can relabel the vertices, so distinguish this assertion from equivalence after relabeling. Layer 0 supplies the locally unital category. This target supplies the presentation, basis, projectives and all highest weight checks. No identification with a super category `𝒪` is needed.

*Needs:* §§0.3, 1.1–1.3, 6.2; Mathlib quivers, paths and linear duality.

### 6.4 Mazorchuk–Miemietz construction

Take a nonzero basic essentially finite-dimensional locally unital `𝕜`-algebra `A` with distinguished primitive idempotents `e_x` indexed by an arbitrary set `X`, one per simple as in §0.3. Thus `Ae_x` and `e_xA` are finite-dimensional. This extends the countable setting of [MM, §2]. Each calculation below takes place in a finite corner or involves only the finitely many neighbours of a vertex at each step. Fix a filtration by two-sided ideals `A=I_0 ⊋ ⋯ ⊋ I_N=0` with `N ≥ 1`, semisimple bimodule layers `D_s=I_s/I_{s+1}` and `I_r I_s ⊆ I_{r+s}`. Extend by `I_s=A` for `s ≤ 0` and `I_s=0` for `s ≥ N`. Show `D_0 ≅ ⨁_x 𝕜 e_x` on finite corners `eAe` for sums `e` of the chosen idempotents. The ideal `eI_1e` is nilpotent. Cutting a simple bimodule by `e` on both sides gives a simple bimodule or zero, so the basic algebra `eAe/eI_1e` is semisimple as a bimodule over itself and hence semisimple.

Construct `C=C(A)` as finite-support matrices on `ℤ` with entries `C_{ij}=I_{i−j}/I_{N+i−j}`. Prove that multiplication of lifts in `A` descends to an associative product by multiplicativity of the filtration. For `p_{x,i}` put `e_x` in position `(i,i)`. Prove that finite sums of these idempotents give local units. Identify the simple heads of the columns with the coordinate simples at `(x,i)` via `D_0` and use singleton strata. Compute the projective columns `Cp_{x,i}` and injectives `(p_{x,i}C)^*`. They are finite-dimensional since only `|i−j|<N` contributes and the corresponding pieces are subquotients of `Ae_x` or `e_xA`. [MM, §2.]

Use the two level orders of [MM], comparing distinct levels by `i<j` and by `i>j`, with distinct labels at the same level incomparable. For a column `P=Cp_{x,i}`, write `P_t=C_{i+t,i}e_x` for its component at level `i+t`. Construct two descending filtrations from `P` to zero, indexed by `0 ≤ s ≤ N`. The arrows on `Δ` indicate the order of levels.

- For increasing levels take `F^s_t` to be the image of `I_{max(t,s)}e_x`. Put `Δ↑(x,i)=P/F¹`. Its components are `D_0 e_x` for `−N<t≤0` and zero elsewhere. For `0≤s<N`, identify `F^s/F^{s+1}` with the sum of `Δ↑(y,i+s)` with multiplicities `dim_𝕜 e_yD_s e_x`.
- For decreasing levels take `G^s_t` to be the image of `I_{t+s}e_x`. Put `Δ↓(x,i)=P/G¹`. Its components are `D_t e_x` for `0≤t<N` and zero elsewhere. Identify `G^s/G^{s+1} ≅ Δ↓(x,i−s)` for `0≤s<N`.

Verify stability and these identifications under matrix multiplication. At relative level `t`, the component of `F^s/F^{s+1}` is `D_s e_x` for `s−N<t≤s` and zero elsewhere. The component of `G^s/G^{s+1}` is `D_{t+s}e_x`. Prove the maximal quotient property for both standards by showing that their supports lie below the head and that their kernels have flags whose factors have strictly higher heads. Obtain right standards by `C(A)ᵒᵖ ≅ C(Aᵒᵖ)` with levels negated, interchanging the two orders. Dualize the right standards for the corresponding order to obtain left costandards. [MM, Proposition 1 and Corollary 2.]

For finite `X` prove that the two level orders give essentially finite highest weight structures on finite-dimensional locally unital left `C`-modules. For infinite `X` the interval from `(x,0)` to `(x,2)` in the increasing level order contains all of level `1`. Hence the level orders fail the interval condition in [BS, §3.1, (EF)].

For infinite `X` use the order generated by `(x,i) < (y,i+1)` when `e_yAe_x ≠ 0` or `e_xAe_y ≠ 0`, and its reverse. Each step has finitely many choices because `Ae_x` and `e_xA` are finite-dimensional. The level difference bounds the number of steps in an interval. Each vertex is adjacent to its own translate. The formulas above use only comparisons between different levels at the same vertex or at two vertices joined by a nonzero corner of `A`. Realize the latter by one step between the vertices and the remaining steps at a fixed vertex. Deduce the same standards, costandards and projective flags for these interval-finite orders and prove both highest weight structures by §1.2. Neither order is upper or lower finite. The restriction of comparisons is a deduction from the support calculations in [MM].

*Needs:* §§0.3–0.4, 1.1–1.3, 2.1; Mathlib ideals, bimodules, finitely supported functions and reflexive transitive closure.

**Check.** For `A=⨁_{x∈X} 𝕜 e_x` with `X` uncountable and `N=1`, the order generated by `(x,i) < (y,i+1)` for nonzero corners is a disjoint union of integer chains. Both standard families consist of simples and the interval from `(x,0)` to `(x,2)` has three elements.

### 6.5 Symmetry and an explicit specialization

Here take `X` finite in §6.4, so `A` is a finite-dimensional unital algebra. If a symmetrizing form on `A` induces perfect pairings `A/I_j × I_{N-j} → 𝕜`, construct the associative symmetric form on `C(A)` and prove its nondegeneracy on opposite finite corners [MM, Theorem 4]. This symmetry identifies opposite finite corners with their duals. Apply this to `A=𝕜[t]/(t^m)`, `I_j=(t^j)`, `m ≥ 2`, using the coefficient of `t^{m-1}` as trace. Prove the `m=2` presentation agrees with §6.3, including both standard families. As a boundary check, prove that a finite-dimensional symmetric quasihereditary algebra is semisimple, by S2.3 and the fact that a module of finite projective dimension over a finite-dimensional self-injective algebra is projective. Prove the latter by splitting the last monomorphism of a finite resolution and inducting.

*Needs:* §§6.3–6.4; StratifiedAlgebras Layer 2; Mathlib bilinear forms and self-injective modules.

### 6.6 Recovering the lower finite order from self-extensions

Suppose a lower finite highest weight category admits a contravariant equivalence fixing each simple up to isomorphism. No choice of an isomorphism of its square with the identity is required. For a simple `L=L(λ)`, prove equivalence of the following conditions. [CI, Lemma 4.2.3.]

1. The label is minimal in the essential order of §6.1.
2. `Δ(λ) ≅ L ≅ ∇(λ)` via the head and socle maps.
3. `Ext²(L,L)=0`.
4. The graded self-extension algebra is `𝕜` in degree zero.

For a minimal label use extension fullness of the singleton truncation in the essential order. For the converse compute in the finite principal lower ideal at `λ`. With `K=ker(Δ(λ) ↠ L)` and `C=coker(L ↪ ∇(λ))`, dimension shifting gives `Ext²(L,L) ≅ Ext¹(K,L) ≅ Hom(K,C)`. Here `Hom(K,∇(λ))=0` by support. Duality identifies the head of `K` with the socle of `C` up to isomorphism, so a nonzero `K` gives a nonzero map.

Prove that a finite set `Ω` is an essential lower ideal exactly when it can be enumerated `μ₁,…,μ_n` so that at step `i` the image of `L(μ_i)` has zero second self-extension in the Serre quotient by the preceding labels. Apply §2.6 in the essential order. After deleting a lower ideal, the generating comparisons on surviving labels persist, and a path between survivors cannot cross the deleted ideal. Use induction to recognize each successive ideal. Recover `μ ≤ess λ` by testing membership of `μ` in every finite ideal containing `λ`. Conclude uniqueness of the essential order and equivalence of the labelled highest weight structures, including their standard and costandard families. [CI, Proposition 4.2.2 and Theorem 4.2.1.]

*Needs:* §§1.3, 2.3, 2.6, 6.1; Mathlib Ext and long exact sequences.

**Check.** Use the quiver `1 ⇄ 2` with the return path at `2` zero, `1<2` and the duality exchanging arrows. Verify `rad P(1) ≅ P(2)` and `rad P(2) ≅ L(1)`. Compute `Ext²(L(1),L(1))` and `Ext²(L(2),L(2))` of dimensions zero and one, respectively. Deleting label `1` leaves a semisimple quotient, in which the second group for label `2` vanishes.

## Worked examples

Apply the finite comparisons to the finite-dimensional, algebraically closed field cases of the four families in StratifiedAlgebras S8. Sections 2.4–2.5 construct the whole-category comparison for BGG category 𝒪. The following examples additionally test the infinite and coalgebra definitions.

- For `C=A^*` with `A` one of the finite quasihereditary examples of S8, compute both sides of §0.1 and check standards, opposite conventions and finite Ringel duality.
- For a direct sum of finite-dimensional simple matrix coalgebras indexed by `ℕ` with discrete order, compute finite saturated subcoalgebras, standards, costandards, tiltings and the locally unital Ringel algebra. All comodule constructions must allow an infinite set of simples.
- Repeat the cosemisimple example with an uncountable discrete set of labels. It has a Donkin structure but cannot be exhausted by a sequence of finite-dimensional subcoalgebras. This tests the countability boundary in §3.3.
- Use the infinite ascending chain of vertices with arrows `n → n+1` to test support and finite lower closures. When identifying its representation category with a highest weight example, specify the locally finite module category and prove the Layers 1–2 axioms. Finite-dimensional comodules and all locally finite-dimensional modules must remain different categories.
- Use §3.5 to compare the two notions of standard on the dual numbers. Compute their dimensions and check the coalgebra hypotheses separately.
- Include the duality-rigidity counterexample §6.3 as a theorem with a computed distinction between the two structures.
- Compare the level orders with the interval-finite orders in §6.4 for infinitely many vertices. Use §6.5 to test the same highest weight axioms on a family of symmetric infinite algebras. The truncated-polynomial specialization and its zigzag identification are explicit comparison targets, including the change of matrix and path conventions.

## Downstream consumers

The quasihereditary Manin Hopf algebras of Raedschelders–Van den Bergh and their noncommutative `𝒪(GL_2)` are motivating consumers of Layers 3–5. This roadmap supplies the quasihereditary-coalgebra and tilting language in which those results are stated. The construction of the universal coacting Hopf algebra of a Koszul Artin–Schelter regular algebra, and its specialized monoidal derived equivalence, are outside its scope. Neither is used as an unstated prerequisite. Applications to Lie and quantum representations require their own realization and verification of the stated hypotheses.

## Scope and ownership

This roadmap owns abstract infinite stratification, the coalgebra comparison, the three kinds of infinite flags, semi-infinite tilting and Ringel duality including the equivalences on strata, three-factor and triangular bases, essential orders, the two rigidity theorems and the construction `C(A)` for arbitrary vertex sets. The symmetry theorem for `C(A)` takes finite-dimensional `A`.

Section 0.3 constructs the fiber functor. MotivesAndAlgebraicCycles §5.2 reconstructs from it. NonsymmetricTannakaReconstruction §1.4 supplies the general comodule ind-equivalence used in §0.2. Its §1.3 studies the dual of a coend for an exact faithful finite-dimensional fiber functor on an abelian category. Section 0.5 here treats `T° ⊗_A T` for a locally unital algebra and a locally finite-dimensional module, with the finite topology on `End_A(T)` and the cohom adjunction needed in §4.2.

StratifiedAlgebras owns the ungraded finite theory, including the recognition theorem for a generalized central-character summand with Verma flags. Integral and graded affine highest weight structures are separate topics.

General graded or Koszul highest weight theory, affine cellularity, cellularity of tilting endomorphism algebras, highest weight covers, general double-centralizer theory and exact Borel subalgebras, including those of [MM], remain outside scope.

## Exact supplier contracts

### From Mathlib

Use `Coalgebra`, `ModuleCat`, native filtrations and subobjects, `LowerSet`, `OrderDual` and locally finite orders. `Set.Finite.lowerClosure` gives finite saturation. Use the Serre-class localizations at `isoModSerre` in §0.4, native ind-completion, exact functors and Ext. For §0.2 use the Grothendieck abelian instance for the ind-category of a small abelian category and the resulting existence of enough injectives. Use `Unitization` in §0.5 for the comparison of balancing relations and prove the topological duality here.

### From Tau Ceti

- For §§0.1–0.2 use `TauCeti/Algebra/Coalgebra/Comodule/`, in particular `Basic`, `Abelian`, `Finite/Basic`, `Finite/Abelian`, `Convolution/Basic`, `Convolution/Finite`, `Convolution/Module`, `Convolution/DualCoalgebra` and `EnoughInjectives`. Use `Subcomodule/Finite`, `Subcomodule/DirectedUnion` and `Subcoalgebra/Finite` under `TauCeti/Algebra/Coalgebra/`. For essential monomorphisms and uniqueness of envelopes use `TauCeti.IsEssentialMono` in `TauCeti/CategoryTheory/Injective/Envelope`. Section 0.2 proves existence in the ind-category and the Ext comparisons.
- For §0.3 use `TauCeti.IsIdempotented` and `TauCeti.NondegMod` from `TauCeti/RingTheory/Idempotented/Basic` and `NondegMod`. Keep the specified orthogonal family as extra data for the decompositions and finite-support tests.
- For §0.5 use `TauCeti.BalancedTensorProduct` and `TauCeti.BalancedTensorProduct.liftEquiv` from `TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic` over the unital algebra `A⁺`. The regular first factor is the case `TauCeti.TensorOverSelf` in `TauCeti/RingTheory/Idempotented/TensorProduct`. Section 0.5 gives the locally unital quotient description for the restricted dual and constructs the coaction.

### From MotivesAndAlgebraicCycles

[MotivesAndAlgebraicCycles §5.2](../../MotivesAndAlgebraicCycles/README.md#52-the-universal-abelian-category) supplies the target `coalgebra_reconstruction` over a field `𝕜`. For an essentially small `𝕜`-linear abelian category and a faithful additive linear functor to `FGModuleCat 𝕜` preserving finite limits and colimits, it gives a coalgebra `C` and an equivalence with `TauCeti.FGComoduleCat 𝕜 C` identifying the two underlying module functors by a natural isomorphism. Section 0.3 verifies these hypotheses.

### From NonsymmetricTannakaReconstruction

NonsymmetricTannakaReconstruction §1.4 supplies the target `exists_ind_equivalence_comoduleCat` for a coalgebra `C` over a field `𝕜`. The equivalence `Ind (TauCeti.FGComoduleCat 𝕜 C) ≌ TauCeti.ComoduleCat 𝕜 C` restricts along `Ind.yoneda` to the finite-dimensional inclusion up to natural isomorphism. Use its filtered-colimit description by finite subcomodules and compactness of finite comodules in §0.2.

### From StratifiedAlgebras

[StratifiedAlgebras](../StratifiedAlgebras/README.md) supplies finite flags and Serre support in S0.3–S0.4, preorders and proper objects in S1, finite quasiheredity and tiltings in S2–S3, essential orders in S4 and Ringel duality in S5. For the finite comparisons give exact linear equivalences with specified isomorphisms on simples, covers, hulls, standards, proper standards, costandards and proper costandards. Preserve the map to strata and use a specified order isomorphism. In §3.4 include saturated truncation and Ext. In §4.3 intertwine the filtered Ringel functors. Sections 2.6–2.7, 4.4–4.5, 5.3–5.4 and 6.6 prove the additional quotient, refinement, stratum, basis and rigidity results here.

### From ArtinAlgebras

[ArtinAlgebras](../ArtinAlgebras/README.md), §§0.1–0.3, 1.5 and 2.2, supplies finite decomposition, projective covers and Artin duality where their hypotheses hold. Use these in finite realizations. This roadmap proves the extension to local units and the passage to infinite categories. The general finite tilting theory of [TiltingTheory](../TiltingTheory/README.md) enters through the comparison with StratifiedAlgebras.

### From GrothendieckEulerForms

[GrothendieckEulerForms §0.5](../../GrothendieckEulerForms/README.md#05-the-three-fundamental-constructions) supplies the exact structures induced on extension-closed flag subcategories. Verify their closure properties in §§1.3 and 2.2 and the exactness of the restricted equivalences in §§4.3–4.4.

### From LocallyAnalyticRepresentationsOfLocalGroups and LieHighestWeight

[LocallyAnalyticRepresentationsOfLocalGroups](../../LocallyAnalyticRepresentationsOfLocalGroups/README.md), §§4.1–4.4, supplies the ordinary category 𝒪, finite length, the Verma modules with their simple heads, the central-character criterion and the simple-preserving restricted duality. Use the Lie-algebra statements for a complex semisimple algebra. Where the supplier takes an ambient group as data, prove independence of that choice by carrying out the ordinary category argument with the triangular decomposition alone. No integrability or parabolic restriction enters.

[LieHighestWeight](../LieHighestWeight/README.md), §§3.1 and 7.1, supplies the PBW and Harish-Chandra comparisons. Use the native ordered PBW basis, `TauCeti.VermaModule`, `TauCeti.irreducibleQuotient` and `TauCeti.vermaCentralCharacter_eq_iff`. Sections 2.4–2.5 supply the generalized central projections, the weight-space projectives, their Verma flags, the passage to covers and the assembly. StratifiedAlgebras S8.1 supplies the finite recognition theorem.

## References

- **[E]** P. Etingof, *Representations of Lie Groups*, MIT 18.757 (2023), [Lecture 15](https://ocw.mit.edu/courses/18-757-representations-of-lie-groups-fall-2023/mit18_757_f23_lec15.pdf), [Lecture 16](https://ocw.mit.edu/courses/18-757-representations-of-lie-groups-fall-2023/mit18_757_f23_lec16.pdf) and [Lecture 20](https://ocw.mit.edu/courses/18-757-representations-of-lie-groups-fall-2023/mit18_757_f23_lec20.pdf), especially §20.2.
- **[BS]** J. Brundan and C. Stroppel, *Semi-infinite highest weight categories*, Memoirs of the AMS 293 (2024), no. 1459, vii+152. [Preprint](https://arxiv.org/abs/1808.08022). [final preprint v4](https://arxiv.org/pdf/1808.08022v4). All numbered BS locators here refer to v4 (10 July 2021), including Definitions 3.35, 3.52, 4.20, 4.24, 4.26 and 4.33 and the results in §§3–5 up to Corollary 5.29.
- **[RV]** T. Raedschelders and M. Van den Bergh, *The Manin Hopf algebra of a Koszul Artin–Schelter regular algebra is quasi-hereditary*, Advances in Mathematics 305 (2017), 601–660. [Preprint](https://arxiv.org/abs/1509.03157). [DOI](https://doi.org/10.1016/j.aim.2016.09.017). Section and theorem locators above refer to the preprint, particularly §§2.10–2.11.
- **[RVGL2]** T. Raedschelders and M. Van den Bergh, *Representation theory of non-commutative `𝒪(GL_2)`*, Journal of Noncommutative Geometry 11 (2017), 845–885. [Publisher](https://ems.press/journals/jncg/articles/14994). See §2 and Appendix A of [arXiv:1509.03869v1](https://arxiv.org/pdf/1509.03869v1).
- **[D]** S. Donkin, *Tilting modules for algebraic groups and finite dimensional algebras*, in *Handbook of Tilting Theory*, LMS Lecture Note Series 332 (2007), 215–257, especially Theorem 2.5, and *The q-Schur Algebra*, LMS Lecture Note Series 253 (1998), Proposition A.3.4. These are the truncation sources explicitly used in [RV].
- **[C]** K. Coulembier, *The classification of blocks in BGG category `𝒪`*, Mathematische Zeitschrift 295 (2020), 821–837. [Preprint](https://arxiv.org/abs/1903.02717), especially §4.3.
- **[CI]** K. Coulembier, *Some homological properties of ind-completions and highest weight categories*, Journal of Algebra 562 (2020), 341–367. [DOI](https://doi.org/10.1016/j.jalgebra.2020.05.039). [preprint v1](https://arxiv.org/pdf/2003.12219v1). The numbered results cited here follow v1. Theorem 4.2.1 gives the lower finite duality-rigidity companion to [C]'s upper finite result. Its lower finite highest weight statements use an algebraically closed field and partial orders on simple labels. They do not assert the fixed-stratum preorder extension S4.4.
- **[MM]** V. Mazorchuk and V. Miemietz, *Idempotent subquotients of symmetric quasi-hereditary algebras*, Illinois Journal of Mathematics 53 (2009), 737–756. [DOI](https://doi.org/10.1215/ijm/1286212913). [preprint v1](https://arxiv.org/pdf/0812.3286v1), titled *Symmetric quasi-hereditary envelopes*. Locators here refer to §§2–3 of v1. Its §5, Examples 22–24, gives quiver, Schur and parabolic category `𝒪` examples.
