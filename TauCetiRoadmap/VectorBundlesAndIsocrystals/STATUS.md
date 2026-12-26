<!--tauceti-status:v1 {"roadmap":"VectorBundlesAndIsocrystals","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completed relative annuli as Huber pairs, period domains, X_S, Cartier divisors, O(n) twists and Proj charts","state":"partial"},{"id":"Layer 1","remaining":"division property and Brauer invariant of End(D(s,r)), mixed-char supplier comparison, ramified pull/induction with trace adjunction","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"B_dR+ period objects, independence of Dimension, the abelian BC category, section sheaves and properness","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"eae3afda07bce741e3784b5ac7aa29b766e6ac11e2b3aa8c4dc1b49a69bcf614","roadmap":"VectorBundlesAndIsocrystals","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: VectorBundlesAndIsocrystals

This file documents the status of the VectorBundlesAndIsocrystals roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's main theorem, the Dieudonné–Manin classification, is proved in both characteristics. The rest of Layer 1 still lacks the division-algebra and Brauer statements, the supplier comparison and ramified coefficient extension. Layers 0 and 5 each have substantial foundations, including the strict-lift theory of ramified Witt vectors and the quotient theorem for contracting automorphisms. Layers 2, 3, 4 and 6 have not begun.

### Named results

- **The Dieudonné–Manin classification** — over the fraction field of a complete discrete valuation ring with algebraically closed residue field, with σ fixing a uniformizer and lifting a positive power of Frobenius, every finite isocrystal is a direct sum of coprime blocks D(s,r) with a unique multiset of slopes ([`existsUnique_nonempty_iso_standardBlockSum`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Classification/Basic.html#TauCeti.FiniteIsocrystal.existsUnique_nonempty_iso_standardBlockSum)). It covers [Breve E](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Classification/LocalField.html#TauCeti.MaxUnramifiedCompletion.existsUnique_nonempty_iso_standardBlockSum) for every local field E and [k((X))](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/EqualCharacteristic.html#TauCeti.FiniteIsocrystal.existsUnique_nonempty_iso_standardBlockSum_of_coefficientFrobenius).
- **σ-conjugacy classes in GLₙ(Breve E)** — these classes correspond bijectively to Newton vectors, independently of the uniformizer ([`newtonVectorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/LocalField.html#TauCeti.MaxUnramifiedCompletion.newtonVectorEquiv)).
- **End(D(s,r)) is central simple of dimension r²** — when σ fixes exactly E and some element has minimal period r ([`finrank_end_standardBlock_eq_sq`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/StandardBlock/CentralSimple.html#TauCeti.FiniteIsocrystal.finrank_end_standardBlock_eq_sq), [`isCentral_end_standardBlock`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/StandardBlock/CentralSimple.html#TauCeti.FiniteIsocrystal.isCentral_end_standardBlock)). It is also identified with the cyclic crossed product with parameter π^(−s) ([`standardBlockCrossedProductEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/StandardBlock/CrossedProduct.html#TauCeti.FiniteIsocrystal.standardBlockCrossedProductEquiv)).
- **Uniqueness of strict lifts** — a π-adically complete, π-torsion-free lift of a perfect algebra A is canonically the ring of ramified Witt vectors W_π(A) ([`IsStrictLift.wittEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/StrictLift/Basic.html#TauCeti.IsStrictLift.wittEquiv)). In equal characteristic W_π(A) is [A⟦π⟧](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/StrictLift/PowerSeries.html#TauCeti.RamifiedWittVector.powerSeriesEquiv).
- **Quotients by contracting automorphisms** — let a homeomorphism of a taut locally spectral space contract to its fixed points. Its fixed locus is then closed and spectral, and the orbit space of the complement is [spectral](https://taucetiproject.org/docs/TauCeti/Dynamics/ContractingHomeomorph.html#Homeomorph.IsContractingToFixedPoints.spectralSpace_quotient). When generalizations form chains, the orbit map is a [covering map](https://taucetiproject.org/docs/TauCeti/Dynamics/ContractingHomeomorph.html#Homeomorph.IsContractingToFixedPoints.isQuotientCoveringMap).

### Notable definitions and infrastructure

- **The category of finite isocrystals** ([`FiniteIsocrystal`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Basic.html#TauCeti.FiniteIsocrystal)) is abelian and rigid in both characteristics, and for E = ℚ_p it is identified with Mathlib's finite Witt isocrystals ([`ofWitt`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Witt/Comparison.html#TauCeti.FiniteIsocrystal.ofWitt)). It has [extension of scalars](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/ExtendScalars.html#TauCeti.FiniteIsocrystal.extendScalars) along any field extension, which scales slopes by the ramification index, and it has unramified induction and pull adjoint in both directions.
- **Gauss norms on ramified Witt vectors** ([`gaussNorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Basic.html#TauCeti.RamifiedWittVector.gaussNorm)) are nonarchimedean and submultiplicative, with interval seminorms and Frobenius carrying ρ to qρ.
- **Banach–Colmez presentations** ([`BanachColmezPresentation`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Sympathetic/Presentation.html#TauCeti.SympatheticVectorSpace.BanachColmezPresentation)) of sympathetic Vector Spaces come with dimension, height and stabilisation. 𝕍^d, constant spaces and cokernels of constant lines are shown to be [Banach–Colmez](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Sympathetic/Presentation.html#TauCeti.SympatheticVectorSpace.IsBanachColmez).

### Roadmap coverage

**Layer 1 is partial.** These parts are proved:
- the category and the standard blocks;
- Dieudonné–Manin with simplicity, Hom vanishing and splitting;
- the tensor and dual formulas, with the reduced tensor formula over k((X)) only;
- End(D(s,r)) as a crossed product and as a central simple algebra;
- the Witt comparison, unramified induction, and Galois descent of difference modules.

Still missing are the division property and the Brauer invariant of End(D(s,r)), and the mixed-characteristic supplier comparison R ≅ W_{𝒪_E}(k). Pull and induction for ramified E′/E with the trace adjunction are missing too.

**Layer 0 is partial.** Ramified Witt vectors have their Frobenius, Verschiebung, Teichmüller expansions, strict-lift uniqueness and functoriality, and totally ramified base change. They also have Gauss norms and a ramified Fontaine θ. The completed relative annuli as Huber pairs, period domains, X_S, Cartier divisors, the twists 𝒪(n) and the Proj charts are not in the tree.

**Layer 5 is partial.** Sympathetic algebras, Sympathetic Vector Spaces, constant functors and finite Banach–Colmez presentations are in, and so is the contracting-quotient theorem. The period objects B_dR⁺(Λ), independence of the dimension, the abelian BC category, section sheaves and properness are not.

**Layers 2, 3, 4 and 6 are untouched.**

## The frontier

- **Division endomorphisms and the Brauer invariant**: End(D(s,r)) is central simple of dimension r². What remains is to show it is a division algebra for coprime (s,r) and to compute inv = −s/r.
- **Reduced tensor formula beyond k((X))**: D(gs,gr) ≅ D(s,r)^g and the reduced formula D_a ⊗ D_b ≅ D_{a+b}^{⊕h_a h_b/h_{a+b}} are proved only in equal characteristic. Over Breve E they should now follow from the classification.
- **Ramified coefficient extension**: general extension of scalars and slope scaling exist. Pull and induction for ramified E′/E, with both adjunctions through the trace pairing, do not.
- **Relative annuli**: complete the Gauss-norm subalgebras into Huber pairs with restriction maps, sheafiness and Frobenius. X_S and the bundle layers wait on these.
- **Banach–Colmez Dimension**: prove that (dim, ht) does not depend on the presentation and that BC objects form an abelian category. The period objects B_dR⁺(Λ) are a separate missing input.
