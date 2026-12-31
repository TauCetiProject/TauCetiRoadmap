<!--tauceti-status:v1 {"roadmap":"DiamondsAndVStacks","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer D0","remaining":"D0.1, Hochster realization (D0.15), D0.18 beyond quasicompact factorisation, D0.19, D0.21, the iso-class sheaf of [X/R], v-site forms of D0.25-D0.26","state":"partial"},{"id":"Layer D1","remaining":"all perfectoid statements; only D1.2 and the topological halves of D1.7 and D1.8 are done","state":"partial"},{"id":"Layer D2","remaining":"pro-étale sites and the perfectoid v-site (D2.1-D2.2), and D2.3-D2.9; only the general-category v-topology of D2.2 is done","state":"partial"},{"id":"Layer D3","state":"untouched"},{"id":"Layer D4","remaining":"every diamond statement D4.1-D4.11; only the topological boundary facts of D4.6's large-cube non-example are done","state":"partial"},{"id":"Layer D5","remaining":"the Spa comparison of D5.13 and all spatial-diamond statements; done are D5.16, the D5.13 definition and D5.3's finite-subset smallness","state":"partial"},{"id":"Layer D6","remaining":"subintegral lifting and seminormal bijectivity in D6.9, the Galois quotient of D6.7, and all diamondification statements D6.1-D6.9","state":"partial"}],"readme_sha":"16a1bb3c1472c2b3b296b9bb5668c572dfec9377d6bd9068d58e88da0a66b8c5","roadmap":"DiamondsAndVStacks","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: DiamondsAndVStacks

This file documents the status of the DiamondsAndVStacks roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the foundations layer D0 is done: its spectral and size strands, the ordinal assembly, sheaves on profinite sets and the stack constructions on a general site. Every other layer has only topological, ring-level or general-category ingredients, none of them perfectoid. D3 has not begun, and the D4 work so far is only the topology behind one of its Checks.

### Named results

- **Scholze's spectral quotient criterion**: the quotient of a spectral space by a pro-constructible equivalence relation with generalizing projections is spectral under a basis condition, and outright when the projection is open ([ECD] Lemmas 2.9–2.10). This is [`spectralSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Quotient.html#TauCeti.spectralSpace_quotient).
- **Fargues' characterisation of split covers**: for a spectral space, every open cover splits exactly when each connected component has a unique closed point, exactly when higher abelian cohomology vanishes. This is [`openCoversSplit_tfae_of_spectralSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/OpenCoversSplit.html#TauCeti.openCoversSplit_tfae_of_spectralSpace), the whole of D1.2.
- **The universal property of w-localization**: every spectral map from a w-local space to a spectral space `X` lifts uniquely through the w-localization of `X` as a map preserving closed points ([`existsUnique_isWLocalMap_lift`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal/Localization.html#TauCeti.WLocalization.existsUnique_isWLocalMap_lift)).
- **The ordinal assembly of cofiltered limits**: the limit of any cofiltered diagram is the limit of its limits over small cofiltered stages indexed by an ordinal ([`ordinalAssemblyIsLimit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Filtered/OrdinalAssembly.html#TauCeti.Cofiltered.ordinalAssemblyIsLimit)).
- **Ultrafilter stalks of the product sheaf**: on `βI`, when every factor is inhabited, the stalk of the sheaf `J ↦ ∏_{i∈J} A_i` at an ultrafilter is the ultraproduct of the factors ([`ultrafilterProductPresheafStalkEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Stalks/Ultrafilter.html#TopCat.ultrafilterProductPresheafStalkEquiv)).

### Notable definitions and infrastructure

- **The v-topology on a category with underlying spaces**: a family is a [v-cover](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/VTopology.html#CategoryTheory.Functor.vPrecoverage) when quasicompact opens of the target are finite unions of images of quasicompact opens. The precoverage is [small](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/VTopology.html#CategoryTheory.Functor.instSmallVPrecoverage) when compact opens are, and continuous maps form a v-sheaf for locally spectral, generalizing spaces. It lets the [Galois sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/GaloisSheaf.html#CategoryTheory.Functor.galoisSheaf) `S ↦ C(|S|, G_K)` of D6.7 be defined.
- **Quotient sheaves and quotient stacks on a general site**: the [quotient stack](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/GroupoidObject/Quotient.html#TauCeti.Stack.quotient) `[X/R]` has its universal property and 2-fibre product. The quotient sheaf `U/R` commutes with products and base change, and comes with mono, epi and fibre-product criteria. This is the generic input for D0.25–D0.26 and D4.
- **Seminormal rings**: [seminormal rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Seminormal/Basic.html#TauCeti.IsSeminormalRing) are closed under products and [equalizers into reduced rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Seminormal/Basic.html#RingHom.isSeminormalRing_eqLocus), and the cusp `k[t², t³]` is not seminormal. Together with [subintegral maps](https://taucetiproject.org/docs/TauCeti/RingTheory/RingHom/Subintegral.html#RingHom.IsSubintegral), this is the ring-level ground for D6.9.

### Roadmap coverage

- **D0 is partial.** Done:
  - D0.5–D0.6, D0.8–D0.9, D0.11–D0.12, D0.14, D0.16, D0.20 and D0.22–D0.23, all with their non-examples;
  - D0.24, in uniform-space form;
  - D0.25–D0.26 on a general site, except the isomorphism-class sheaf of `[X/R]`.

  D0.13 is supplied by PerfectoidSpaces. The tree has nothing for D0.1, Hochster realization (D0.15), D0.19, D0.21 or the v-site specialisations. D0.18 has only its quasicompact factorisation.
- **D1 and D2 are partial, with no perfectoid content.** D1 has D1.2 and the topological halves of D1.7–D1.8. D2 has only the general-category part of D2.2.
- **D3 is untouched.**
- **D4 is partial only in a weak sense.** Its single result is the topology of D4.6's large-cube non-example. No diamond statement has landed.
- **D5 is partial.** It has:
  - the component formula of D5.16;
  - D5.13's Berkovich spectrum, without its comparison with `Spa`;
  - D5.3's finite-subset smallness lemma, [`small_finset_arrow_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Comma/Arrow/Finset.html#CategoryTheory.small_finset_arrow_iff);
  - a topological model for D5.6's counterexample.
- **D6 is partial.** It has:
  - D6.9's predicate, product and equalizer results and its cusp controls;
  - D6.7's Galois sheaf and its residue-field factorization;
  - the adic obstruction of D6.8: there is [no morphism from `Spa(ℚ_ℓ, ℤ_ℓ)` to `Spa(ℤ_p, ℤ_p)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Padic.html#TauCeti.PreAdicSpace.isEmpty_hom_spaPadic_spaPadicInt_of_ne);
  - for D6.2, the [normalized generator `p + [ϖ]α` of `ker θ`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Pair/Theta/Kernel.html#TauCeti.Huber.Pair.exists_isPrimitive_ker_tiltTheta_eq_span_p_add_teichmuller_mul).

  No diamondification statement has landed.

## The frontier

- **Subintegral lifting (D6.9)**: `subintegral_lift` and `subintegral_bijective_of_seminormal` remain. Only uniqueness of lifts into reduced rings exists. No perfectoid input is needed.
- **The isomorphism-class sheaf of a quotient stack (D0.26(ii))**: it remains to identify the sheaf of isomorphism classes of `[X/R]` with the sheafification of `X/R`.
- **The Berkovich spectrum as the Hausdorff quotient of `Spa` (D5.13)**: still missing are the homeomorphism `T2Quotient (Spa) ≃ BerkovichSpectrum` and the equivalence between continuity and Tate-norm boundedness.
- **Hochster realization and filtered colimits on algebraic topoi (D0.15, D0.18)**: the tree has the lattice form of Hochster duality, but not the realisation of every spectral space as a prime spectrum. The sectionwise-colimit and cohomology comparisons of D0.18 are also missing.
- **Perfectoid layers (D0.1, the perfectoid halves of D1–D2, D3–D6)**: blocked on PerfectoidSpaces' category of perfectoid spaces and its affinoid gluing; D6.7's Galois quotient also needs D6.6, D5.10 and D4.11.
