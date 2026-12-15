<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer K0","remaining":"Schenzel's torsion bound (K0.5), p-standard reversal (K0.6), local-cohomology CM criterion (K0.4), K0.1 Čech/local-cohomology inputs, K0.7 duality","state":"partial"},{"id":"Layer K1","state":"done"},{"id":"Layer K2","remaining":"Kawasaki's conditions (K2.2), Kawasaki's proposition and estimates A–E (K2.3), robustness (K2.4)","state":"partial"},{"id":"Layer K3","remaining":"Rees module ⊕IⁿM, chart modules, module blowing-up, strict transform, product-of-ideals identity, support-dimension bound","state":"untouched"},{"id":"Layer K4","remaining":"Kawasaki's depth induction and Cohen–Macaulay theorem, Huckaba's example","state":"untouched"}],"readme_sha":"d50225655e26def3236b0c7774dbf65a3475baa1db42073c7820513c7403b3e7","roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DeformationAndDerivedPatchingAlgebraPartII

This file documents the status of the DeformationAndDerivedPatchingAlgebraPartII roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer K1, Huneke's d-sequences and the Goto–Yamagishi identities, is done. Layer K0 now has secant and CM-secant sequences and the annihilator product, but not Schenzel's torsion bound, the `p`-standard reversal, the local-cohomology inputs or the duality targets. Layer K2 has only its prefix products. The blowing-up of a module and the Cohen–Macaulay theorem itself (K3–K4) have not begun.

### Named results

- **The Goto–Yamagishi intersection identity** — for a d-sequence `r₁, …, rₛ` on any module, with `J = (r₁, …, rₛ)` and `n ≥ 1`, `(r₁, …, r_{i-1})M ∩ JⁿM = (r₁, …, r_{i-1})J^{n-1}M`. Kawasaki's proposition in K2 consumes it ([`TauCeti.IsDSequence.inf_pow_smul_top_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.IsDSequence.inf_pow_smul_top_eq)).
- **The secant dimension formula** — for a nonzero finite module over a Noetherian local ring, a list in `𝔪` is secant exactly when the support dimension of the final quotient plus the length of the list equals `dim Supp M` ([`TauCeti.isSecant_iff_supportDim_add_length_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.isSecant_iff_supportDim_add_length_eq)).
- **Extension of CM-secant sequences to parameters** — every CM-secant sequence on a nonzero finite module extends to a CM-secant system of parameters, one whose terminal quotient has zero-dimensional support ([`TauCeti.IsCMSecant.exists_append`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Secant.html#TauCeti.IsCMSecant.exists_append)).
- **Secant sequences on Cohen–Macaulay modules are CM-secant** — on a finite Cohen–Macaulay module every successive quotient is Cohen–Macaulay and every annihilator product is the unit ideal, so secancy alone suffices ([`Module.IsCohenMacaulay.isCMSecant`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Secant.html#Module.IsCohenMacaulay.isCMSecant)).
- **The torsion characterization of d-sequences** — a list is a d-sequence exactly when, for `i ≤ j`, the `r_j`-torsion and the `rᵢr_j`-torsion of the `i`-th prefix quotient agree. It uses the later index, which corrects the printed source ([`TauCeti.isDSequence_iff_torsionBy_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.isDSequence_iff_torsionBy_eq)).

### Notable definitions and infrastructure

- **CM-secant sequences.** These are secant lists with a Cohen–Macaulay terminal quotient, in which each entry lies in the annihilator product of the prefix quotient before it. They come with the empty-list criterion (CM-secant exactly when the module is Cohen–Macaulay) and a recursive cons criterion. Kawasaki's conditions are stated in their terms ([`TauCeti.IsCMSecant`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Secant.html#TauCeti.IsCMSecant)).
- **The local-cohomology annihilator product** `a_J(M, d) = ∏_{j<d} Ann H^j_J(M)`. It has the full K0.2 API, including that it is the unit ideal up to the depth and for Cohen–Macaulay modules ([`localCohomology.annihilatorProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/AnnihilatorProduct.html#localCohomology.annihilatorProduct)).
- **Prefix products** `I_s = (r₁)·(r₁, r₂)⋯(r₁, …, rₛ)`, Kawasaki's blow-up centre. They come with the successor recurrence and the bounds `r₁ˢ ∈ I_s ⊆ (r₁, …, rₛ)ˢ` ([`TauCeti.prefixProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/Prefix/Product.html#TauCeti.prefixProduct)).

### Roadmap coverage

- **K1** is done.
- **K0** is partial. The following are done:
  - K0.2's annihilator product;
  - all of K0.3 (prefix quotients, secant sequences, secant parameter completion);
  - K0.4's definition of CM-secancy with its API;
  - K0.5's corollary that secant lists on Cohen–Macaulay modules are CM-secant;
  - K0.6's extension to parameters.

  The following remain:
  - the K0.4 criterion that a module is Cohen–Macaulay exactly when its local cohomology vanishes below its dimension;
  - Schenzel's torsion bound itself (K0.5);
  - the reversal to `p`-standard systems (K0.6);
  - the Čech computation and the other K0.1 inputs;
  - the duality and non-Cohen–Macaulay-locus targets of K0.7.

  The tree index has no declarations for any of these.
- **K2** is partial. K2.1's prefix products are done. Kawasaki's conditions (K2.2), his proposition with its estimates (K2.3) and robustness (K2.4) have not landed.
- **K3 and K4** are untouched. The Rees module `⊕ IⁿM ⊆ M[t]` of K3.1 is not among the existing Rees-module declarations, which concern filtered modules over a Laurent-polynomial parameter. No chart module or module blowing-up exists either.

## The frontier

- **Kawasaki's conditions (K2.2).** What remains is the three-clause condition with its projections, the empty-list and zero-module cases, and the reversed d-sequence consequence. Its stated prerequisites (secant sequences, prefix quotients, d-sequences and prefix products) are all in place.
- **The `p`-standard reversal (K0.6).** A secant system of parameters is CM-secant exactly when its reversal is a `p`-standard system of type `d − 1`. This needs only K0.4, which is now in place, and amounts to matching the two lists of annihilator memberships term by term.
- **The Rees module (K3.1).** `⊕ IⁿM ⊆ M[t]` as a graded module over the Rees algebra, with functoriality. It depends on nothing else here and opens Layer K3.
- **Schenzel's torsion bound (K0.5).** Secant parameter completion is in place. What remains is the Čech–Koszul double-complex argument, which is blocked on DerivedModuleAlgebra's finite Koszul complex and DGFloer's spectral sequence of a filtered complex. Kawasaki's proposition (K2.3) needs it.
- **The Čech computation of local cohomology (K0.1).** It identifies `H^j_J(N)` with the cohomology of the extended Čech complex. It depends on AdicSpacesPartII's localization complex and on SchemeAndStackFoundations' Ext-colimit comparison, and Layer K4's depth induction needs it.
