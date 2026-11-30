# Roadmap: Tilting theory, approximations and resolving subcategories

**Summary.** This roadmap develops approximation theory for full subcategories, resolving and coresolving subcategories, bounds on homological dimensions, and classical tilting and cotilting for Artin algebras. Its main correspondence is the Auslander–Reiten bijection between tilting modules of bounded projective dimension and contravariantly finite resolving subcategories with the same bound. It also supplies the Auslander–Smalø restriction theorem, the derived equivalence induced by a tilting module, and the categorical foundations of rejective subcategories.

These constructions do not require a highest weight structure. **ArtinAlgebras** supplies the ambient module, duality and relative Auslander–Reiten infrastructure. **DerivedModuleAlgebra** and the native derived-category library supply resolutions and derived functors. **StratifiedAlgebras** is a consumer: it constructs characteristic tilting modules, proves the filtration-specific identities, and develops Ringel duality and the stratified two-step construction. The infinite and integral highest weight roadmaps retain their own finiteness and coefficient hypotheses.

Layers 0–1 build subcategory operations, homological bounds and approximations. Layer 2 proves the tilting correspondence; Layer 3 constructs the shared bimodule functors and proves the tilting derived equivalence; Layer 4 develops rejective subcategories.

## Conventions

- Modules are left modules, and module-theoretic targets use finitely generated modules over an Artin algebra \(A\), finite over a commutative Artinian ring \(R\). No field or algebraic closure is assumed for the Artin results.
- A full subcategory is represented by a native `CategoryTheory.ObjectProperty` and its full-subcategory construction. Closure under isomorphisms, finite sums, summands, extensions and kernels are explicit conditions.
- \(\operatorname{add}M\) consists of summands of finite direct sums of \(M\). \(\operatorname{Gen}M\) consists of quotients of finite direct sums of \(M\). Neither denotes arbitrary coproducts.
- \(\mathcal X^\perp\) and \({}^\perp\mathcal X\) use all positive Ext degrees. Degree-one orthogonality is written separately. A module in a perpendicular expression means its additive closure.
- Classical tilting here means finitely generated tilting of arbitrary finite projective dimension. The case of projective dimension at most one is stated explicitly. A module is not assumed tilting merely because it is self-orthogonal and has finite projective dimension.
- Endomorphism rings use ordinary composition. Set \(B=\operatorname{End}_A(T)^{\mathrm{op}}\) for the left-module tilting functor. Artin duality \(D\) changes the module side and is not vector-space duality unless the coefficient ring is a field.

| Construction or theorem | Ambient assumptions |
| --- | --- |
| Approximation factorization predicates and transport | A category and a full subcategory; additive hypotheses for sums and summands |
| Minimal approximations, \(\operatorname{add}M\)-approximations | Finitely generated modules over an Artin algebra; Krull–Schmidt and finite Hom modules |
| Resolving subcategories, Wakamatsu's lemma and special approximations | Artin module category; the stated closure and approximation hypotheses |
| Restriction of almost split sequences | Functorially finite extension-closed full additive subcategory of an Artin module category |
| Tilting/cotilting correspondence | Artin algebra; a uniform finite projective/injective dimension bound on the relevant subcategory |
| Derived equivalence induced by \(T\) | Artin algebra and classical tilting module; finite global dimension is not required |
| Rejective subcategories and chains | Additive category; Krull–Schmidt and categorical radical for cosemisimplicity |

## Layer 0: Additive subcategories and homological bounds

**T0.1 — Native subcategory operations.** Use `FGModuleCat` and `ModuleCat` with their native comparison, object properties and full subcategories. Construct the finite additive closure of a family using finite biproducts and retracts. Prove its universal property, closure under isomorphisms, finite sums and summands, and transport under additive equivalences. In the Artin setting prove that equal additive closures are equivalent to having the same indecomposable summands, and construct basic representatives.

**T0.2 — Perpendiculars and finite relative resolutions.** The degreewise left perpendiculars are TauCeti's `CategoryTheory.ObjectProperty.extLeftOrthogonal`; add the right analogue `extRightOrthogonal` in the same file, and form all-positive perpendiculars as intersections of the degreewise properties. Prove isomorphism, sum and summand invariance, dimension shifting, and the relevant extension/kernel/cokernel closure statements. Finite resolutions are Mathlib's `ObjectProperty.hasFiniteResolution` and `hasFiniteResolutionOfLength`, with TauCeti's `ExactStructure.FiniteResolution` when the resolution itself is needed; define finite coresolutions as resolutions in the opposite category rather than as a second carrier. Prove concatenation, shortening where the Ext hypotheses allow it, and transport. Keep finite relative resolution length distinct from the ordinary projective dimension of a module.

**T0.3 — Bounded projective dimension and the finite-dimension subcategory.** For \(n\geq0\) define \(\mathcal P_{\leq n}\) and \(\mathcal P_{<\infty}\) inside finitely generated modules using native projective dimension. Prove that \(\mathcal P_{<\infty}\) is resolving, and distinguish its pointwise finiteness from a uniform bound. Define the little finitistic dimension as the supremum of the finite projective dimensions in this category. Use Artin duality to identify the injectively defined counterpart with \(\operatorname{findim}A^{\mathrm{op}}\). This target supplies the invariant and its elementary properties; it does not assert finiteness or contravariant finiteness for arbitrary Artin algebras.

## Layer 1: Approximations and resolving subcategories

**T1.1 — Approximation theory.** Define a right \(\mathcal X\)-approximation \(f:X_M\to M\) by \(X_M\in\mathcal X\) and factorization through \(f\) of every map \(X\to M\) with \(X\in\mathcal X\). Define left approximations dually. Define right minimality by invertibility of each \(u:X_M\to X_M\) with \(fu=f\), and left minimality dually. Define contravariant, covariant and functorial finiteness. Prove transport under equivalences and uniqueness of minimal approximations up to isomorphism over their target or under their source. For summand-closed subcategories in the Artin setting use Fitting decomposition to remove redundant summands, and use finite generators of Hom modules to prove functorial finiteness of \(\operatorname{add}M\). [AR, §1; K21, §6.1.]

**T1.2 — Resolving and coresolving conditions.** Define the Auslander–Reiten resolving condition: contains projectives and is closed under isomorphisms, direct summands, extensions and kernels of epimorphisms between its objects. Give the dual coresolving condition. Prove the closure and dimension-shifting lemmas used by the correspondence. Do not require every ambient module to have a finite resolution by the subcategory.

The native `TauCeti.ExactStructure.IsResolving` packages additivity, extension and kernel closure together with finite resolutions of all ambient objects; its fields do not coincide with the Auslander–Reiten condition. Reuse the shared closure properties and prove a bridge from the condition here when the extra finite-resolution hypothesis holds. In particular, the projectives form an Auslander–Reiten resolving subcategory even when the algebra has infinite global dimension.

**T1.3 — Wakamatsu's lemma and special approximations.** For an extension-closed subcategory, prove that the kernel of a right minimal approximation which is an epimorphism is Ext¹-right-orthogonal to the subcategory. Prove the dual statement for a monomorphic left minimal approximation. For a contravariantly finite resolving subcategory, construct right minimal approximations, prove they are epimorphisms because the subcategory contains projectives, and obtain exact sequences \(0\to Y_M\to X_M\to M\to0\) with \(X_M\in\mathcal X\) and \(Y_M\in\mathcal X^\perp\). Obtain all-positive orthogonality by dimension shifting. State and prove the dual coresolving version. [AR, §1, especially 1.3.]

**T1.4 — Almost split sequences in subcategories.** Prove the Auslander–Smalø restriction theorem for functorially finite, replete, summand-closed, extension-closed full additive subcategories of finitely generated modules over an Artin algebra. Include the induced exact structure, relative projectives and injectives, existence and minimality of almost split conflations for the appropriate indecomposables, and the relation with approximations of ambient almost split maps. Consume ArtinAlgebras' general almost split and relative Ext framework; this target owns the approximation-based restriction argument. [AS.]

## Layer 2: Classical tilting and the Auslander–Reiten correspondence

**T2.1 — Tilting and cotilting modules.** Define a classical tilting module \(T\) by finite projective dimension, \(\operatorname{Ext}^{q}_A(T,T)=0\) for every \(q>0\), and a finite exact coresolution of \({}_AA\) by \(\operatorname{add}T\). Define cotilting dually using finite injective dimension and a finite \(\operatorname{add}C\)-resolution of \(D(A_A)\). Prove equivalence invariance, independence of multiplicities of indecomposable summands, existence of basic representatives, and transport between tilting and cotilting by Artin duality. Show that the coresolution of \(A\) can be chosen of length at most \(\operatorname{pd}_A T\), with the dual length assertion for cotilting. [Miy86; AR, §5; IZ, Introduction and §2.]

**T2.2 — Finite coresolutions and perpendicular categories.** For a tilting module \(T\), identify the modules admitting a finite \(\operatorname{add}T\)-coresolution with \({}^\perp(T^\perp)\). Prove that this is a contravariantly finite resolving subcategory of \(\mathcal P_{\leq\operatorname{pd}T}\), that its positive-Ext right perpendicular is \(T^\perp\), and that their intersection is \(\operatorname{add}T\). Prove the corresponding cotilting statements by duality. For \(\operatorname{pd}T\leq1\), prove \(T^\perp=\operatorname{Gen}T\): use the length-one coresolution of \(A\) for generation and dimension shifting for quotient closure. No standard or costandard filtration occurs in these assertions.

**T2.3 — Correspondence and order.** For every \(n\geq0\), prove the Auslander–Reiten bijection between basic tilting modules with projective dimension at most \(n\) and contravariantly finite resolving subcategories \(\mathcal X\subseteq\mathcal P_{\leq n}\):
\[
T\longmapsto{}^\perp(T^\perp),\qquad
\mathcal X\longmapsto T,\quad
\operatorname{add}T=\mathcal X\cap\mathcal X^\perp.
\]
Construct the finite additive generator on the right from special approximations and prove inverse identities and uniqueness. Prove the correspondence with the finite \(\operatorname{add}T\)-coresolution description. Order additive tilting classes by inclusion of \(T^\perp\), and prove the corresponding reverse inclusion relation on resolving subcategories; record the opposite convention if a consumer reverses the tilting order. Include the dual cotilting/coresolving correspondence. [AR, Theorem 5.5; IZ, Theorem 2.1 for the finite-dimensional right-module restatement.]

The general formula is \({}^\perp(T^\perp)\), not \({}^\perp T\). Highest weight consumers must prove any stronger filtered-category identities using their additional hypotheses.

## Layer 3: Derived equivalence from a tilting module

**T3.1 — Shared Artin-bimodule tensor/Hom interface.** Let \(A,B\) be Artin algebras over the same commutative Artinian ring \(R\), and let \({}_AU_B\) be an \(R\)-central bimodule finite over \(R\). This target does not assume that \(U\) is tilting. Construct the following interfaces in order.

1. Equip \(U\otimes_B N\) and \(\operatorname{Hom}_A(U,M)\) with their left \(A\)- and left \(B\)-actions, respectively. Construct the tensor/Hom adjunction on native module categories; prove its naturality in modules and bimodule isomorphisms. Give the opposite-side versions and the composition comparison for two compatible bimodules.
2. Lift these functors to complexes using native balanced tensor products and Hom complexes with their differentials and signs. Construct derived functors on the bounded-above/projective and bounded-below/injective domains and the comparison with native localization and Ext. Prove the derived adjunction and identify its unit and counit.
3. If \(U_B\) has finite projective dimension, prove that derived tensor preserves bounded complexes with finitely generated cohomology. If \({}_AU\) has finite projective dimension, prove the corresponding assertion for derived Hom. When both hold, obtain an adjunction between the two bounded derived categories. Supply the cohomological bounds from the two projective dimensions and the Artin-finiteness proof for the cohomology modules.

StratifiedAlgebras S7.3 consumes this interface for heredity-step bimodules. It owns their homological bounds and recollement axioms. T3.2–T3.3 consume it for a tilting bimodule. No equivalence or full faithfulness is claimed for a general \(U\).

**T3.2 — Tilting bimodule.** For an Artin algebra \(A\) and classical tilting module \(T\), set \(B=\operatorname{End}_A(T)^{\mathrm{op}}\). Construct the \(A\)-\(B\)-bimodule structure on \(T\), prove that \(B\) is an Artin \(R\)-algebra and verify the finite-generation and finite-projective-dimension hypotheses on both sides required by T3.1. Specialize its adjunction to
\[
T\otimes_B^{\mathbf L}-\ \dashv\ \mathbf R\operatorname{Hom}_A(T,-).
\]
Identify the resulting unit and counit on the regular module and on the tilting generator. Prove invariance under replacing the tilting module by one with the same additive closure, with the resulting Morita comparison of the endomorphism algebras.

**T3.3 — Equivalence and ordinary-module restrictions.** Prove that the above adjunction is an equivalence
\[
D^b(A\text{-}\mathrm{mod})\simeq D^b(B\text{-}\mathrm{mod}).
\]
Use a bounded projective resolution of \(T\), its self-orthogonality, and the finite coresolution of \(A\) to establish the required generation and adjunction isomorphisms. Distinguish generation of the perfect category from equality of that category with all of \(D^b(A\text{-}\mathrm{mod})\); the latter requires finite global dimension and is not assumed here. Supply the restriction to bounded finitely generated complexes using Artin finiteness. [Ha88 for projective dimension at most one; CPS86 for finite projective dimension; Ri, Theorem 6.4 and Proposition 8.1; K21, §9.2.]

For \(M\in T^\perp\), identify \(\mathbf R\operatorname{Hom}_A(T,M)\) with \(\operatorname{Hom}_A(T,M)\) in degree zero and prove exactness of this Hom functor on short exact sequences in \(T^\perp\). Prove transport under additive equivalence of tilting generators, with the resulting Morita comparison of endomorphism algebras. The essential image of a standard- or costandard-filtered subcategory, and the Ringel-dual order, belong to StratifiedAlgebras.

## Layer 4: Rejective subcategories

**T4.1 — Adjoints and approximations.** In an additive category define a right rejective full additive subcategory by a right adjoint to inclusion with monic counit. Define left rejectivity using a left adjoint with epic unit. Prove equivalence with the existence, for every object, of a monic right approximation or an epic left approximation respectively. Construct the adjoints from the unique factorization and prove invariance under additive equivalence and duality. Monic and epic refer to the stated ambient category. [Tsu, Definition 3.11 and Proposition 3.12.]

**T4.2 — Factorization ideals and total rejective chains.** Construct the ideal of maps factoring through an additive subcategory and its additive quotient category, using the native ideal and quotient interfaces. In a Krull–Schmidt category define cosemisimplicity by vanishing of the radical of this quotient. Define a total right rejective chain by requiring each term to be right rejective in the original ambient category and cosemisimple in the preceding term; give the dual definition and distinguish it from rejectivity only inside successive terms. Prove equivalence transport and the basic radical criterion. [Tsu, Definitions 3.17 and 3.19.] Projective ideals, heredity chains and strong quasiheredity are the algebra-specific applications owned by StratifiedAlgebras S6.4.

## Worked examples and nonexamples

- For \(\operatorname{add}M\), construct approximations using generators of the finite Hom modules and remove redundant summands. For projectives, identify the right minimal approximations with projective covers.
- For \(T=A\), compute \(T^\perp=A\text{-}\mathrm{mod}\), \({}^\perp(T^\perp)=\operatorname{proj}A\), and the induced Morita/derived equivalence. Check the \(n=0\) instance of T2.3.
- For \(A=\Bbbk[\varepsilon]/(\varepsilon^2)\), use self-injectivity to show \({}^\perp A=A\text{-}\mathrm{mod}\) while \({}^\perp(A^\perp)=\operatorname{proj}A\). Its nonprojective simple also distinguishes Auslander–Reiten resolving from the stronger finite-resolution condition.
- Use a two-vertex one-arrow path algebra from QuiverRepresentations to compute a nonprojective tilting module, its approximations, perpendiculars and endomorphism algebra. This tests conventions without presupposing a highest weight structure.

## Scope and ownership

This roadmap owns the general approximation, resolving/coresolving, classical tilting/cotilting and rejective-category results specified above. It depends on ArtinAlgebras and the general exact/derived infrastructure, not on a highest weight roadmap. The construction of characteristic tilting modules, standard and proper filtrations, Ringel duality, stratified finitistic-dimension bounds, and strong heredity-chain recognition remain in StratifiedAlgebras. The integral and semi-infinite tilting statements remain in their respective roadmaps.

Infinitely generated tilting modules, general tilting-object theory in arbitrary exact categories, classification of arbitrary tilting complexes, silting, \(\tau\)-tilting and cluster tilting are outside this scope. Cellularity, graded/Koszul highest weight theory, highest weight covers, double-centralizer theory and exact Borel subalgebras are also outside this roadmap.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `ModuleCat`, `FGModuleCat`, `CategoryTheory.ObjectProperty`, native full subcategories, biproducts, retracts, adjunctions, mono/epi and exact sequences. `Mathlib.CategoryTheory.ObjectProperty.Basic` supplies the predicate carrier. `TauCeti/CategoryTheory/Exact/{ExactStructure,Abelian,ExtensionClosed,FullSubcategory,ExtOrthogonal,Resolving}.lean` supplies the exact-category operations and the degreewise left perpendicular `extLeftOrthogonal`; T0.2 adds `extRightOrthogonal` beside it. `Mathlib/CategoryTheory/ObjectProperty/HasFiniteResolution/{Basic,Projective}.lean` supplies `hasFiniteResolution`, `hasFiniteResolutionOfLength` and their comparison with projective dimension, and `TauCeti/CategoryTheory/Exact/Resolution/Basic.lean` supplies `ExactStructure.FiniteResolution` and `admitsFiniteResolution`. T1.2 owns the explicit comparison with the stronger native resolving condition. Reuse native projective/injective dimensions rather than defining a second homological-dimension theory.

Use `TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean` for balanced tensor products. T3.1 owns the generic Artin-bimodule actions, adjunctions and bounded restrictions on those carriers; T3.2–T3.3 prove the tilting-specific assertions. Use the categorical radical and ideal-quotient infrastructure consumed by ArtinAlgebras for T4; extend that infrastructure when a generic factorization-ideal lemma is missing.

The native `TauCeti/CategoryTheory/Preadditive/Radical/Approximation.lean` constructs finite radical factorizations over a division ring; it does not already define general subcategory approximations. Reuse its construction in that specialization and prove the Artin-coefficient Hom-generator argument in T1.1. `TauCeti/CategoryTheory/AlmostSplit/Minimal.lean` uses the endomorphism equations for minimality explicitly; T1.1 packages the same condition and supplies its comparison, without changing those existing almost split criteria.

### From ArtinAlgebras

[ArtinAlgebras](../ArtinAlgebras/README.md), Layers 0–2, supplies Krull–Schmidt, local endomorphism and Fitting arguments, projective covers, injective envelopes and Artin duality. Layers 3–4 supply the relative Ext and almost split infrastructure used in T1.4. Layer 7 supplies Morita equivalence and homological dimensions. This roadmap supplies the approximation/tilting theory that ArtinAlgebras excludes, and does not feed it back as a prerequisite for those foundations.

### From exact and derived infrastructure

[GrothendieckEulerForms](../../GrothendieckEulerForms/README.md) supplies induced exact structures and exact functors; its §§3.1–3.2 specify the finite resolutions and the resolving-subcategory package that T0.2 and T1.2 consume. [StablePeriodicCurved](../../StablePeriodicCurved/README.md), Layer 0, supplies relative projective/injective and factorization-ideal interfaces; its [§2.7](../../StablePeriodicCurved/README.md#27-the-kellervossieck-comparison) supplies the derived category of an exact category when that comparison is needed. [DerivedModuleAlgebra](../../DerivedModuleAlgebra/README.md), §0.I.1, supplies K-injective replacements over associative rings, alongside native derived-category and Ext interfaces. T3 owns the tilting-specific generation, boundedness and adjunction-isomorphism proofs.

### Consumers

`StratifiedAlgebras` uses T1–T2 to construct and characterize characteristic tilting modules and to restrict almost split sequences to filtered categories. Its S6.2 uses T0.3's invariant, S6.3 uses the projective-dimension-one tilting identities, S6.4 uses T4, and S5.1–S5.3 use the general tilting definitions and T3's derived equivalence. It proves the additional filtration, order and heredity statements. `SemiInfiniteHighestWeightCategories` uses these results only through its stated finite comparisons. `IntegralHighestWeightCategories` likewise retains its independent Noetherian-base arguments. [QuiverRepresentations](../QuiverRepresentations/README.md) supplies the path-algebra example and its concrete projectives.

## References

- **[AR]** M. Auslander and I. Reiten, *Applications of contravariantly finite subcategories*, Advances in Mathematics 86 (1991), 111–152. [DOI](https://doi.org/10.1016/0001-8708(91)90037-8). Sections 1 and 5, especially 1.3 and Theorem 5.5, supply the approximation and correspondence foundations.
- **[AS]** M. Auslander and S. O. Smalø, *Almost split sequences in subcategories*, Journal of Algebra 69 (1981), 426–454; addendum 71 (1981), 592–594. Used for T1.4.
- **[IZ]** O. Iyama and X. Zhang, *Tilting modules over Auslander–Gorenstein algebras*, Pacific Journal of Mathematics 298 (2019), 399–419. [Publisher PDF](https://msp.org/pjm/2019/298-2/pjm-v298-n2-p06-s.pdf). Theorem 2.1 restates [AR, Theorem 5.5] for finite-dimensional algebras and right modules. Its later \(\tau\)-tilting applications are not targets here.
- **[Ri]** J. Rickard, *Morita theory for derived categories*, Journal of the London Mathematical Society (2) 39 (1989), 436–456. [Publisher PDF](https://londmathsoc.onlinelibrary.wiley.com/doi/pdf/10.1112/jlms/s2-39.3.436). Theorem 6.4 and Proposition 8.1 give the derived-equivalence and finitely presented restriction used for T3; specialize to classical tilting modules and Artin algebras.
- **[K21]** H. Krause, *Homological Theory of Representations* (2021). [Author text, 15 September 2021](https://www.math.uni-bielefeld.de/~hkrause/HomTheRep.pdf). Sections 6.1 and 7.1 support approximations and cotorsion arguments; §9.2, including Proposition 9.2.10, supports the derived restriction. Proposition 7.2.13 assumes finite global dimension and is not the source for the unrestricted Artin claim in T3.
- **[Miy86]** Y. Miyashita, *Tilting modules of finite projective dimension*, Mathematische Zeitschrift 193 (1986), 113–146. Source of the finite-projective-dimension tilting modules of T2.1.
- **[CPS86]** E. Cline, B. Parshall and L. Scott, *Derived categories and Morita theory*, Journal of Algebra 104 (1986), 397–409. Derived equivalence for tilting modules of finite projective dimension.
- **[Ha88]** D. Happel, *Triangulated Categories in the Representation Theory of Finite Dimensional Algebras*, LMS Lecture Note Series 119 (1988). Derived equivalence for tilting modules of projective dimension at most one.
- **[Tsu]** M. Tsukamoto, *Strongly quasi-hereditary algebras and rejective subcategories*, Nagoya Mathematical Journal 237 (2020), 10–38. [DOI](https://doi.org/10.1017/nmj.2018.9); [preprint v3](https://arxiv.org/pdf/1705.03279v3). Definitions 3.11, 3.17 and 3.19 and Proposition 3.12 supply the abstract rejective-category interface. Its strong quasiheredity results are used by StratifiedAlgebras, not duplicated here.
