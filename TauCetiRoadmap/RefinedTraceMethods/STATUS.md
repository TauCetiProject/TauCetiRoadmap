<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethods","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth HKR and char-0 formality, HC/HC-/HP of k, Connes' complex over Q, cyclic-object equivalence, D(Lambda), derived Morita, products, base change, derived HKR","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"632116879790fb33c63e83c9b609046c832f49f21eb9f6c51e0434b878f8746b","roadmap":"RefinedTraceMethods","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: RefinedTraceMethods

This file documents the status of the RefinedTraceMethods roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that has landed is in Layer 1, the ordinary algebraic theory of cyclic homology, and Layer 1 is partial. Its homological core in §1.4 is now largely in place. The cyclic category, mixed complexes and their three totalizations are built. The long exact sequences for HC and HC⁻, quasi-isomorphism invariance of all three theories and the 2-periodicity of HP are proved. Still open in Layer 1 are the smooth HKR theorem, the ground-ring computations and the derived and Morita parts. Layers 2–9, which need spectral and ∞-categorical structures, have not begun.

### Named results

- **Quasi-isomorphism invariance of cyclic homology** — a quasi-isomorphism of mixed complexes induces isomorphisms on HC. This holds in any abelian category with countable coproducts and exact ℕ-indexed colimits, and the converse holds as well. For mixed complexes of modules the same is proved for HC⁻ and HP ([`quasiIso_cyclicMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic/QuasiIso.html#TauCeti.MixedComplex.quasiIso_cyclicMap), [`quasiIso_negativeCyclicMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/QuasiIso.html#TauCeti.MixedComplex.quasiIso_negativeCyclicMap), [`quasiIso_periodicCyclicMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic/QuasiIso.html#TauCeti.MixedComplex.quasiIso_periodicCyclicMap)).
- **Periodicity of periodic cyclic homology** — multiplication by u is an isomorphism HP_n ≅ HP_{n−2} for every n ∈ ℤ, coming from a chain-level isomorphism CP(M)[−2] ≅ CP(M) ([`periodicCyclicHomologyUIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic/Periodicity.html#TauCeti.MixedComplex.periodicCyclicHomologyUIso)).
- **Connes' SBI sequence** — for every ℤ-graded mixed complex M, the sequence HH_n → HC_n → HC_{n−2} → HH_{n−1} → … is exact and natural ([`exact_cyclicHomologyS_cyclicHomologyB`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/SBI.html#TauCeti.MixedComplex.exact_cyclicHomologyS_cyclicHomologyB)).
- **The long exact sequence for negative cyclic homology** — … → HH_{n−1} → HC⁻_n → HC⁻_{n−2} → HH_{n−2} → … is exact and natural. In particular u : HC⁻_n → HC⁻_{n−2} is an isomorphism when HH_{n−1} and HH_{n−2} vanish ([`exact_negativeCyclicHomologyB_negativeCyclicHomologyU`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/HomologySequence.html#TauCeti.MixedComplex.exact_negativeCyclicHomologyB_negativeCyclicHomologyU), [`isIso_negativeCyclicHomologyU`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/HomologySequence.html#TauCeti.MixedComplex.isIso_negativeCyclicHomologyU)).
- **Connes' operator is the de Rham differential under HKR** — on the Hochschild homology of a commutative algebra, B ∘ εₙ = εₙ₊₁ ∘ d, the Loday–Quillen identity of §1.9 ([`homologyB_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Connes.html#TauCeti.normalizedHochschildChains.homologyB_hkrAntisymmetrization)).

### Notable definitions and infrastructure

- **Connes' cyclic category** — Λ is built as a quotient of the paracyclic category of translation-equivariant monotone maps ℤ → ℤ. Every morphism [factors uniquely](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Factorization.html#TauCeti.CyclicCategory.existsUnique_factorization) as an automorphism followed by a map of Δ, and Λ has [Connes' self-duality](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Duality.html#TauCeti.CyclicCategory.dualEquiv). Cyclic objects exist both as [functors Λᵒᵖ ⥤ C](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Basic.html#TauCeti.ConnesCyclicObject) and in the [operator presentation](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Basic.html#TauCeti.CyclicObject).
- **Mixed complexes and their three totalizations** — [mixed complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Basic.html#TauCeti.MixedComplex) have functorial totalizations: the direct-sum [cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic.html#TauCeti.MixedComplex.cyclic), the product [negative cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/Basic.html#TauCeti.MixedComplex.negativeCyclic) and the Laurent-series [periodic cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic.html#TauCeti.MixedComplex.periodicCyclic). Invariance lets any quasi-isomorphic model be used in computations.
- **The normalized Hochschild mixed complex** — normalized Hochschild chains with b and Connes' B ([`mixedComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/MixedComplex.html#TauCeti.normalizedHochschildChains.mixedComplex)). For R over itself it is quasi-isomorphic to (R, 0, 0).

### Roadmap coverage

Layer 1 is partial.

- **§1.1:** done except that no equivalence between the operator presentation of cyclic objects and functors Λᵒᵖ ⥤ C was found in the tree.
- **§1.2:** mixed complexes and B on Hochschild homology are in place. B on cyclic DG objects, the chain/cochain comparison and dg-modules over k[ε]/ε² are not.
- **§1.4:** the three totalizations, the HC and HC⁻ sequences, invariance under quasi-isomorphism and HP periodicity are proved. Still missing are Connes' complex over ℚ, the computations HC_*(k), HC⁻_*(k), HP_*(k), and homotopy invariance for k[x].
- **§1.5:** maps of mixed complexes induce maps on all three totalizations. Compatibility with a coherent circle realization is absent.
- **§1.6:** only [matrix Morita invariance of cyclic cohomology](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Morita.html#TauCeti.cyclicCohomology.bijective_matrixExtension) over ℚ-algebras is present. Derived Morita invariance and products are not.
- **§1.9:** antisymmetrization, πε = n!, the [degree-one HKR isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/One.html#TauCeti.normalizedHochschildChains.hkrOneEquiv) and the Connes–de Rham compatibility are in place. The smooth HKR isomorphism and characteristic-zero formality are not.
- **Untouched:** §1.3 (D(Λ)), §§1.7–1.8 and §1.10.

Layers 2–9 are untouched.

## The frontier

- **The ground-ring computations** — HC_*(k) = k[u⁻¹], HC⁻_*(k) = k[u] and HP_*(k) = k[u^{±1}], with the README's check that HC⁻_2(k) = 0 while HC_2(k) = k. None is proved. Invariance and the quasi-isomorphism from the Hochschild mixed complex of k to (k, 0, 0) reduce them to computing the totalizations of (k, 0, 0).
- **The smooth HKR theorem** — prove that εₙ : Ωⁿ → HHₙ is an isomorphism for smooth A over an arbitrary commutative base. Degree one is done. Characteristic-zero formality waits on it.
- **Connes' complex over ℚ** — compare HC_n(A/k) with the homology of C_•(A)/(1 − t) when ℚ ⊆ k.
- **Cyclic objects as functors** — prove the operator presentation equivalent to functors Λᵒᵖ ⥤ C, which the unique factorization in Λ should make routine.
- **Layer 2 onward** — circle actions, Tate constructions and THH need spectra with group actions and E₁-ring spectra. No THH, Tate construction or cyclotomic spectra were found in the tree.
