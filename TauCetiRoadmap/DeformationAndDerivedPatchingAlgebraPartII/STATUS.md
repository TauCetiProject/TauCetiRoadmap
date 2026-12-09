<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer K0","remaining":"CM-secant sequences (K0.4), Schenzel's torsion bound (K0.5), parameters (K0.6), duality (K0.7); K0.1 local-cohomology inputs not established","state":"partial"},{"id":"Layer K1","state":"done"},{"id":"Layer K2","remaining":"Kawasaki's conditions (K2.2), Kawasaki's proposition and its estimates (K2.3), robustness (K2.4)","state":"partial"},{"id":"Layer K3","remaining":"Rees module, chart modules, module blowing-up, strict transform, support-dimension bound","state":"untouched"},{"id":"Layer K4","remaining":"Kawasaki's depth induction and Cohen–Macaulay theorem, Huckaba's example","state":"untouched"}],"readme_sha":"aa5a1b7bb89d8626556527c3c1f5e161a30a4383c22f197fce853c188f48c118","roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: DeformationAndDerivedPatchingAlgebraPartII

This file documents the status of the DeformationAndDerivedPatchingAlgebraPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer K1, Huneke's d-sequences and the Goto–Yamagishi identities, is done. Layer K0 has its secant-sequence and annihilator-product foundations but not CM-secant sequences or Schenzel's bound. Layer K2 has only its prefix products. The blowing-up of a module and the Cohen–Macaulay theorem itself (K3–K4) have not begun.

### Named results

- **The Goto–Yamagishi intersection identity** — for a d-sequence `r₁, …, rₛ` on any module, with `J = (r₁, …, rₛ)` and `n ≥ 1`, `(r₁, …, r_{i-1})M ∩ JⁿM = (r₁, …, r_{i-1})J^{n-1}M`. This is the input that Kawasaki's proposition in Layer K2 consumes ([`TauCeti.IsDSequence.inf_pow_smul_top_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.IsDSequence.inf_pow_smul_top_eq)).
- **The torsion characterization of d-sequences** — a list is a d-sequence exactly when, for `i ≤ j`, the `r_j`-torsion and the `rᵢr_j`-torsion of the `i`-th prefix quotient agree. It uses the later index, which corrects the printed source ([`TauCeti.isDSequence_iff_torsionBy_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.isDSequence_iff_torsionBy_eq)).
- **The secant dimension formula** — for a nonzero finite module over a Noetherian local ring, a list in `𝔪` is secant if and only if the support dimension of the final quotient plus the length of the list equals `dim Supp M` ([`TauCeti.isSecant_iff_supportDim_add_length_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.isSecant_iff_supportDim_add_length_eq)).
- **Secant parameter completion** — every secant list for a nonzero finite module extends to one whose terminal quotient has zero-dimensional support ([`TauCeti.IsSecant.exists_append`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.IsSecant.exists_append)).
- **The annihilator product of a Cohen–Macaulay module is the unit ideal** — all local cohomology below the dimension vanishes, so `a_𝔪(M, d) = R`. Schenzel's bound needs this direction to show that secant sequences on Cohen–Macaulay modules are regular ([`Module.IsCohenMacaulay.annihilatorProduct_eq_top`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/AnnihilatorProduct.html#Module.IsCohenMacaulay.annihilatorProduct_eq_top)).

### Notable definitions and infrastructure

- **Prefix quotients** `M/(r₁, …, rₛ)M`, with equivalences for concatenation and permutation. Both K0's secant sequences and K1's d-sequences are phrased through them ([`TauCeti.prefixQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/Prefix/Quotient.html#TauCeti.prefixQuotient)).
- **The local-cohomology annihilator product** `a_J(M, d) = ∏_{j<d} Ann H^j_J(M)`, with the full K0.2 API, including vanishing up to the depth. It is the ideal that defines CM-secancy ([`localCohomology.annihilatorProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/AnnihilatorProduct.html#localCohomology.annihilatorProduct)).
- **Prefix products** `I_s = (r₁)·(r₁, r₂)⋯(r₁, …, rₛ)`, Kawasaki's blow-up centre. They come with the successor recurrence, compatibility with truncation and the bounds `r₁ˢ ∈ I_s ⊆ (r₁, …, rₛ)ˢ`. They are what Kawasaki's conditions and the product-of-ideals identity for blowing-ups are stated in terms of ([`TauCeti.prefixProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/Prefix/Product.html#TauCeti.prefixProduct)).

### Roadmap coverage

- **K1** is done: the d-sequence API of K1.1 and both identities of K1.2.
- **K0** is partial. K0.2's annihilator product and all of K0.3 (prefix quotients, secant sequences, existence and completion of secant parameter lists) are done. CM-secant sequences (K0.4), Schenzel's bound (K0.5), parameters and `p`-standard systems (K0.6) and the duality targets (K0.7) have not landed. The local-cohomology inputs of K0.1 are not established here.
- **K2** is partial. K2.1's prefix products are done, but Kawasaki's conditions (K2.2), his proposition with its auxiliary estimates (K2.3) and robustness (K2.4) have not landed.
- **K3 and K4** are untouched.

## The frontier

- **Kawasaki's conditions (K2.2).** This means defining the three-clause condition `KawasakiConditions` with its projections, the empty-list and zero-module cases, and the reversed d-sequence consequence. Its stated prerequisites (secant sequences, prefix quotients, d-sequences and prefix products) are all in place. Proving that CM-secant prefixes satisfy the conditions needs K0.4–K0.6.
- **CM-secant sequences (K0.4).** The secant API and the annihilator product are in place. What remains is the definition `IsCMSecant` with its projections and the empty-list criterion, together with the converse of the local-cohomology criterion for Cohen–Macaulayness.
- **The Rees module (K3.1).** `⊕ IⁿM ⊆ M[t]` as a graded module over the Rees algebra, with functoriality. It depends on nothing else in this roadmap and opens Layer K3.
- **Schenzel's torsion bound (K0.5).** Secant parameter completion has landed. What is still needed is a Čech–Koszul double-complex argument, which the roadmap sources from DerivedModuleAlgebra's finite Koszul complex and DGFloer's spectral sequence of a filtered complex. Until those arrive, it is blocked.
- **The Čech computation of local cohomology (K0.1).** It identifies `H^j_J(N)` with the cohomology of the extended Čech complex. It depends on AdicSpacesPartII's localization complex and on the Ext-colimit comparison from SchemeAndStackFoundations, and Layer K4's depth induction needs it.
