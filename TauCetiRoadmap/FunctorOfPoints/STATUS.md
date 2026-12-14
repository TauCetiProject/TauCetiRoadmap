<!--tauceti-status:v1 {"roadmap":"FunctorOfPoints","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fpqc subcanonicity, the Z[1/p], Z_(p) check, and an explicit Zariski \u003c= fppf lemma","state":"partial"},{"id":"Layer 1","remaining":"explicit descent data on localization and faithfully flat covers (1.5)","state":"partial"},{"id":"Layer 2","remaining":"presheaf pullback equivalence (2.3), finite-module descent and 2.4 checks, vector bundles (2.5), relative spectrum (2.6), 2.7","state":"partial"},{"id":"Layer 3","remaining":"disjoint unions, gluing, quasi-compactness, separatedness, underlying spaces (3.5); 3.4, 3.6, 3.7","state":"partial"},{"id":"Layer 4","remaining":"fpqc/fppf comparisons in 4.1-4.2, immersion dictionary, scheme equivalence, quasi-coherent comparison","state":"partial"},{"id":"Layer 5","remaining":"infinitesimal linearity of FOP schemes, LRS comparisons, smooth/etale/unramified morphisms (5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"projective space, Weil restriction of fpqc sheaves and open subfunctors, all LRS comparisons","state":"partial"}],"readme_sha":"3baf8a4615975b48c1c5a1332f1d82802549d388ca4684f334b259943bfa733e","roadmap":"FunctorOfPoints","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: FunctorOfPoints

This file documents the status of the FunctorOfPoints roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished, but seven of eight have begun. The algebraic sites, FOP schemes and their basic closure properties, fpqc descent of modules in stack form, finiteness of modules, the Zariski restriction-to-affines equivalence, tangent spaces and the Grassmannian are in place. The presheaf form of fpqc descent, vector bundles, relative spectra, §3.4 and §3.6–3.7, the scheme equivalence, projective space and the valuative criteria have not landed.

### Named results

- **Fpqc descent of modules.** The module pseudofunctor on the affine test category is a stack for the algebraic fpqc topology ([`moduleFamily_isStack_fpqcTopology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Module/FpqcStack.html#TauCeti.CommAlgCat.moduleFamily_isStack_fpqcTopology)). It combines [single-map faithfully flat descent](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Module/FaithfullyFlatDescent.html#TauCeti.CommAlgCat.moduleFamily_isEquivalence_toDescentData_of_faithfullyFlat) with descent along finite product decompositions.
- **The Zariski topology by flat epimorphisms.** Finitely presented flat ring epimorphisms with faithfully flat product generate exactly the algebraic Zariski topology ([`flatEpiPrecoverage_toGrothendieck`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Site/Zariski/FlatEpi.html#TauCeti.CommAlgCat.flatEpiPrecoverage_toGrothendieck)).
- **The Grassmannian is a FOP scheme.** For any `R`-module `M`, the functor of rank-`k` quotients is a Zariski sheaf covered by open representable charts ([`Module.Grassmannian.isLocallyRepresentable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Grassmannian.html#Module.Grassmannian.isLocallyRepresentable)).
- **Descent data are coalgebras.** For a pseudofunctor to adjunctions satisfying pullback base change, the explicit functor from descent data to coalgebras is an equivalence ([`descentToCoalgebra_isEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/DescentToCoalgebra/Equivalence.html#CategoryTheory.Pseudofunctor.descentToCoalgebra_isEquivalence)).
- **Zariski sheaves on LRS-schemes are Zariski sheaves on affines.** Restriction along `algSpec` is an equivalence of sheaf categories ([`zariskiSheafEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Comparison/Zariski/SheafEquiv.html#TauCeti.CommAlgCat.zariskiSheafEquiv)).

### Notable definitions and infrastructure

- **The algebraic affine sites.** The Zariski, [fpqc](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Site/Fpqc/Basic.html#TauCeti.CommAlgCat.fpqcTopology) and fppf topologies on `(CommAlgCat R)ᵒᵖ`, defined from algebra alone, with the Zariski topology subcanonical and fppf finer than fpqc.
- **FOP schemes** ([`IsLocallyRepresentable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/LocallyRepresentable/Basic.html#TauCeti.FunctorOfPoints.IsLocallyRepresentable)) are now closed under [fibre products](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/LocallyRepresentable/Pullback.html#TauCeti.FunctorOfPoints.isLocallyRepresentable_pullback) and under open and closed subfunctors, and the property is local for open covers. This is the base for the rest of §3.5.
- **Modules over a functor** have pointwise colimits, biproducts, a symmetric monoidal structure and the affine equivalence with `B`-modules. [Finite type](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Module/Finiteness.html#TauCeti.FunctorOfPoints.Module.IsFiniteType) and finite presentation are fpqc-local and stable under sums, tensor products, extensions, quotients and cokernels.

### Roadmap coverage

**Layer 0 is partial.** The three topologies, the product reduction, the `ℤ → ℚ` check and now the flat-epimorphism description are done. Fpqc subcanonicity and the `ℤ[1/p], ℤ_(p)` check are missing. The comparison Zariski ≤ fppf follows from the flat-epimorphism description, but no lemma states it.

**Layer 1 is partial.** §1.1 and §1.4 are done. Earlier reports missed that §1.2 and §1.3 are in the tree. The Grothendieck construction of a cleavage's pseudofunctor [is equivalent to the original fibred category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/FiberedCategory/CoGrothendieck/Basic.html#CategoryTheory.Functor.Cleavage.instIsEquivalenceCoGrothendieckPseudofunctorFromCoGrothendieck), and fibred groupoids are [characterised by invertible vertical morphisms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/FiberedCategory/Fibered/InGroupoids.html#CategoryTheory.Functor.isFiberedInGroupoids_iff_isIso). The discrete pseudofunctor of a presheaf [is a stack iff the presheaf is a sheaf](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Discrete.html#CategoryTheory.Pseudofunctor.isStack_ofPresheaf_iff). No explicit description of descent data on localization or faithfully flat covers (§1.5) was found.

**Layer 2 is partial.** §2.1, §2.2 and the stack form of §2.3 are done, and §2.4 has everything except its checks and the restriction of descent to finite modules. Still missing are the presheaf pullback equivalence of §2.3, all of §2.5, and the relative spectrum of §2.6, where only [affine morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/AffineHom.html#TauCeti.FunctorOfPoints.IsAffineHom) and the `F = ∗` check exist. §2.7 is also missing.

**Layer 3 is partial.** §3.1–3.3 are done. §3.5 has fibre products, open and closed subfunctors, affines and locality for open covers. §3.4, §3.6 and §3.7 are untouched.

**Layers 4, 5 and 7 are partial, as before.** §4.1–4.2 are done for Zariski only. The native parts of §5.1–5.3 are done, but not §5.4. Affine space and the Grassmannian are done, along with representability of Weil restriction on affines. **Layer 6 is untouched.**

## The frontier

- **Presheaf fpqc descent (§2.3).** The stack theorem is in place. What remains is to deduce that `Module.pullback α` is an equivalence for an fpqc-local isomorphism `α`, and to restrict the descent equivalences to finite-type and finitely presented modules.
- **The rest of §3.5.** Disjoint unions, gluing from data, base change along `R → R'`, quasi-compactness and separatedness, and the underlying space `|F|`, none of which has begun.
- **Relative spectra and vector bundles (§2.5–2.6).** `IsAffineHom` exists, but the equivalence between quasi-coherent algebras and affine morphisms does not. Finite locally free modules and line bundles have not started. §3.4 waits on §2.6.
- **Fpqc subcanonicity (§0.1).** The README derives it from faithfully flat descent of algebra maps, and with module descent now complete this is the natural next step. The `ℤ[1/p], ℤ_(p)` check is also outstanding.
- **Projective space (§7.3).** Its local representability is the `k = 1` Grassmannian. The description of its points, the charts and the comparisons remain, and the valuative part waits on Layer 6.
