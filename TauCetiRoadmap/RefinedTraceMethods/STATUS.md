<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethods","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth HKR and char-0 formality, HC of k[x] over Q, DG cyclic B and cochain comparison, coherent D(Λ), derived Morita, shuffle products, §§1.7–1.8, derived HKR","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"632116879790fb33c63e83c9b609046c832f49f21eb9f6c51e0434b878f8746b","roadmap":"RefinedTraceMethods","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: RefinedTraceMethods

This file documents the status of the RefinedTraceMethods roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that has landed is in Layer 1, the ordinary algebraic theory of cyclic homology, and Layer 1 is partial. Its homological core is essentially complete: the cyclic category, mixed complexes and their three totalizations, the long exact sequences, quasi-isomorphism invariance, HP periodicity, the ground-ring computations, Connes' complex in characteristic zero and matrix Morita invariance. The smooth HKR theorem, derived Morita invariance, products and the coherent and derived parts are still open. Layers 2–9, which need spectral and ∞-categorical structures, have not begun.

### Named results

- **Matrix Morita invariance of cyclic homology** — for any nonempty finite index set, a generalized trace from the precyclic bar construction of M_n(A) to that of A induces a quasi-isomorphism of mixed cones, so HC, HC⁻ and HP of A and M_n(A) agree. This holds for nonunital A ([`quasiIso_mixedConeMap_precyclicBarMatrixTrace`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/PrecyclicBar/Matrix.html#TauCeti.quasiIso_mixedConeMap_precyclicBarMatrixTrace)).
- **Quasi-isomorphism invariance of cyclic homology** — a quasi-isomorphism of mixed complexes induces isomorphisms on HC, and conversely. For mixed complexes of modules the same holds for HC⁻ and HP ([`quasiIso_cyclicMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic/QuasiIso.html#TauCeti.MixedComplex.quasiIso_cyclicMap), [`quasiIso_negativeCyclicMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/QuasiIso.html#TauCeti.MixedComplex.quasiIso_negativeCyclicMap)).
- **Connes' SBI sequence** — for every ℤ-graded mixed complex, HH_n → HC_n → HC_{n−2} → HH_{n−1} → … is exact and natural ([`exact_cyclicHomologyS_cyclicHomologyB`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/SBI.html#TauCeti.MixedComplex.exact_cyclicHomologyS_cyclicHomologyB)). The analogous sequence for HC⁻ is also proved.
- **Connes' complex computes cyclic homology in characteristic zero** — if n + 1 is invertible on X_n, the cyclic complex of a cyclic object is homotopy equivalent to its cyclic coinvariants X/(1 − t) ([`cyclicHomotopyEquivCoinvariants`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Coinvariants.html#TauCeti.CyclicObject.cyclicHomotopyEquivCoinvariants)).
- **Connes' operator is the de Rham differential under HKR** — on the Hochschild homology of a commutative algebra, B ∘ εₙ = εₙ₊₁ ∘ d ([`homologyB_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Connes.html#TauCeti.normalizedHochschildChains.homologyB_hkrAntisymmetrization)).

### Notable definitions and infrastructure

- **Connes' cyclic category and cyclic objects** — Λ is built as a quotient of the paracyclic category, with unique factorization and self-duality. Functors Λᵒᵖ ⥤ C are now [equivalent to the operator presentation](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Connes.html#TauCeti.ConnesCyclicObject.cyclicObjectEquivalence), so either description can be used.
- **Mixed complexes and their three totalizations** — the direct-sum [cyclic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic.html#TauCeti.MixedComplex.cyclic), product [negative cyclic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/Basic.html#TauCeti.MixedComplex.negativeCyclic) and Laurent [periodic cyclic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic.html#TauCeti.MixedComplex.periodicCyclic) complexes. Invariance lets any quasi-isomorphic model be used.
- **The precyclic mixed cone** — the [mapping cone of 1 − T](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/MixedCone.html#TauCeti.PrecyclicObject.mixedCone), with B the norm. It needs no degeneracies and is quasi-isomorphic to the usual mixed complex for cyclic objects. It lets nonunital algebras and corner embeddings enter, and underlies the Morita and coinvariant results.

### Roadmap coverage

Layer 1 is partial.

- **Done:** §1.1, the cyclic category and cyclic objects (the DG enhancement of derived Hochschild chains was not found); §1.4 apart from homotopy invariance for k[x], including the ground-ring computations, for instance [HC_{2m}(R/R) ≅ R](https://taucetiproject.org/docs/TauCeti/Examples/RingTheory/CyclicCohomology/Self.html#TauCeti.Examples.HochschildSelf.cyclicHomologyIso); the SBI and HC⁻ sequences; [HP periodicity](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic/Periodicity.html#TauCeti.MixedComplex.periodicCyclicHomologyUIso).
- **Partial:** §1.2 has mixed complexes and B on Hochschild chains, but not B on cyclic DG objects, the complex chain/cochain comparison or dg-modules over k[ε]/ε². §1.3 has the precyclic mixed cone and the [derived category of mixed complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/DerivedCategory/Basic.html#TauCeti.MixedComplex.DerivedCategory) as a 1-categorical localization, with its README examples, but not the coherent enhancement Mod_Λ(D(k)). §1.5 has maps on all three totalizations, but not compatibility with a coherent circle realization. §1.6 has matrix Morita invariance (and its earlier cyclic-cohomology form over ℚ), but not derived Morita invariance or shuffle products. §1.9 has antisymmetrization, the degree-one HKR isomorphism and the Connes–de Rham compatibility, but not smooth HKR or characteristic-zero formality.
- **Untouched:** §§1.7–1.8 and §1.10.

Layers 2–9 are untouched.

## The frontier

- **The smooth HKR theorem** — prove that εₙ : Ωⁿ → HHₙ is an isomorphism for smooth algebras over an arbitrary commutative base. Degree one is done. Characteristic-zero formality of the mixed complex depends on it.
- **Homotopy invariance for k[x]** — HC_n(k[x]) = HC_n(k) for n ≥ 1 when ℚ ⊆ k. The coinvariant description and the ground-ring computations are now in place, but the comparison itself is not.
- **Derived Morita invariance and products** — extend matrix Morita invariance to derived Morita equivalences of k-flat dg algebras, and prove that the Hochschild shuffle map is a quasi-isomorphism. The cyclic bar construction of a tensor product is identified, but no shuffle quasi-isomorphism was found.
- **The coherent mixed category** — enhance the localization to Mod_Λ(D(k)) and realize mixed complexes as circle objects (§§1.3, 1.5). This needs the coherent localization of EnhancedDerivedSheaves.
- **Layer 2 onward** — circle actions, Tate constructions and THH need spectra with group actions and E₁-ring spectra. None of these was found in the tree.
