<!--tauceti-status:v1 {"roadmap":"VectorBundlesAndIsocrystals","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"plus rings, restriction maps and sheafiness of annuli; Y_S and X_S; Cartier divisors on charts; relative O(n); Proj charts","state":"partial"},{"id":"Layer 1","remaining":"division property and Brauer invariant of End(D(s,r)); supplier category equivalence; ramified pull/induction","state":"partial"},{"id":"Layer 2","remaining":"only punctured-disc Frobenius cohomology of standard modules; no bundles on X_S, Robba ring or HN theory","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"independence of Dimension, the abelian BC category, BC status of B_m, section sheaves and properness","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"eae3afda07bce741e3784b5ac7aa29b766e6ac11e2b3aa8c4dc1b49a69bcf614","roadmap":"VectorBundlesAndIsocrystals","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: VectorBundlesAndIsocrystals

This file documents the status of the VectorBundlesAndIsocrystals roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's main theorem, the Dieudonné–Manin classification, is proved in both characteristics, but the layer lacks its division-algebra, Brauer and ramified-extension statements. Layers 0 and 5 have substantial foundations, Layer 2 has one preliminary computation, and Layers 3, 4 and 6 have not begun.

### Named results

- **The Dieudonné–Manin classification** — over the fraction field of a complete discrete valuation ring with algebraically closed residue field, with σ fixing a uniformizer and lifting a positive power of Frobenius, every finite isocrystal is a direct sum of coprime blocks D(s,r), and its multiset of slopes is unique ([`existsUnique_nonempty_iso_standardBlockSum`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Classification/Basic.html#TauCeti.FiniteIsocrystal.existsUnique_nonempty_iso_standardBlockSum)). It holds over [Breve E](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Classification/LocalField.html#TauCeti.MaxUnramifiedCompletion.existsUnique_nonempty_iso_standardBlockSum) for every local field E and over k((X)).
- **End(D(s,r)) is central simple of dimension r²** — this holds when σ fixes exactly E and some element has minimal period r ([`finrank_end_standardBlock_eq_sq`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/StandardBlock/CentralSimple.html#TauCeti.FiniteIsocrystal.finrank_end_standardBlock_eq_sq)), and the algebra is the [cyclic crossed product with parameter π^(−s)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/StandardBlock/CrossedProduct.html#TauCeti.FiniteIsocrystal.standardBlockCrossedProductEquiv).
- **Uniqueness of strict lifts** — a π-adically complete, π-torsion-free lift of a perfect algebra A is canonically W_π(A) ([`IsStrictLift.wittEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/StrictLift/Basic.html#TauCeti.IsStrictLift.wittEquiv)). Moreover W_π(k), and in mixed characteristic 𝒪_E ⊗ W(k), is the ring of integers of Breve E, with [arithmetic Frobenius](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/RamifiedWittVector.html#TauCeti.MaxUnramifiedCompletion.breveIntegerEquiv_tensorFrobenius).
- **The fundamental sequence of B_dR⁺** — for a generator t of ker θ, the sequence 0 → B_dR⁺ → B_dR⁺ → 𝕍¹ → 0 given by t and θ is [short exact as a sequence of sympathetic Vector Spaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Sympathetic/Period.html#TauCeti.SympatheticVectorSpace.shortExact_bDeRhamPlusAction_theta), as are its truncations through the B_m.
- **Quotients by contracting automorphisms** — if a homeomorphism of a taut locally spectral space contracts to its fixed points, the orbit space of the complement of the fixed locus is [spectral](https://taucetiproject.org/docs/TauCeti/Dynamics/ContractingHomeomorph.html#Homeomorph.IsContractingToFixedPoints.spectralSpace_quotient).

### Notable definitions and infrastructure

- **The category of finite isocrystals** ([`FiniteIsocrystal`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Basic.html#TauCeti.FiniteIsocrystal)) is abelian and rigid, and over ℚ_p it is identified with Mathlib's Witt isocrystals. It has extension of scalars and unramified induction and pull, which are adjoint both ways and scale Newton slopes by f along σ^f.
- **Interval rings B_[r,s]** ([`IntervalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/IntervalRing/Basic.html#TauCeti.RamifiedWittVector.IntervalRing)) are built from Gauss norms on ramified Witt vectors. They are uniform Tate rings whose power-bounded subring is the unit ball: the starting point for the relative annuli.
- **The twists 𝒪(n)** ([`FarguesFontaine.twist`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Twist.html#TauCeti.FarguesFontaine.twist)) on the absolute p-adic Fargues–Fontaine curve are invertible, with 𝒪(0) = 𝒪, 𝒪(m) ⊗ 𝒪(n) ≅ 𝒪(m+n) and dual 𝒪(−n). They come from a general eigensheaf construction.

### Roadmap coverage

**Layer 1 is partial.** Proved: the category and blocks, Dieudonné–Manin, the tensor and dual formulas (the reduced one over k((X)) only), End(D(s,r)) as a central simple crossed product, the Witt comparison, unramified induction and pull, and Galois descent. The supplier comparison holds for rings, not yet for module categories. Missing: the division property and Brauer invariant of End(D(s,r)), and ramified pull and induction.

**Layer 0 is partial.** Ramified Witt vectors have strict lifts, Gauss norms, interval rings and a ramified θ whose kernel is invertible and generated by any distinguished element. 𝒪(n) exists on the absolute ℚ_p curve. Absent are the plus rings, restriction maps and sheafiness of the annuli, the period domains Y_S and X_S, Cartier divisors on charts, relative twists and Proj charts.

**Layer 5 is partial.** Sympathetic algebras, which are perfectoid Tate rings, are in, along with Vector Spaces, Banach–Colmez presentations, the period objects B_dR⁺, B_dR and B_m, and the contracting-quotient theorem. Independence of Dimension, the abelian BC category, section sheaves and properness are not.

**Layer 2 is partial** only in a preliminary sense: Frobenius invariants and coinvariants of standard modules over the equal-characteristic punctured disc are computed, but there are no bundles on X_S, Robba ring or HN theory. **Layers 3, 4 and 6 are untouched.**

## The frontier

- **Division endomorphisms and the Brauer invariant**: show End(D(s,r)) is a division algebra for coprime (s,r), and compute inv = −s/r. The base-change behaviour of the local invariant is now available.
- **Ramified coefficient extension**: define pull and induction for ramified E′/E on isocrystals. Prove both adjunctions from the existing trace adjunction for difference modules, with slopes scaling by [E′:E].
- **Supplier category equivalence**: the ring comparison 𝒪_E ⊗ W(k) ≅ 𝒪[Breve E] with Frobenius is done. It remains to transport the Frobenius-module category across it, matching M_{s,r} with D(s,r).
- **Relative annuli**: give B_[r,s] its plus ring, restriction maps for nested intervals, Frobenius and sheafiness. Y_S, X_S and the relative 𝒪(n) wait on these.
- **Banach–Colmez Dimension**: prove that (dim, ht) does not depend on the presentation and that BC objects form an abelian category. Then compute Dim(B_m) = (m,0), now that B_m exists.
