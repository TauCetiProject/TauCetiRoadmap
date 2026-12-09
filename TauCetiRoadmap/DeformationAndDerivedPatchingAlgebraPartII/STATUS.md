<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer K0","remaining":"CM-secant sequences (K0.4), Schenzel's torsion bound (K0.5), parameters (K0.6), duality (K0.7); K0.1 local-cohomology inputs not established","state":"partial"},{"id":"Layer K1","state":"done"},{"id":"Layer K2","remaining":"prefix products, Kawasaki's conditions and proposition, robustness","state":"untouched"},{"id":"Layer K3","remaining":"Rees module, chart modules, module blowing-up, strict transform, support-dimension bound","state":"untouched"},{"id":"Layer K4","remaining":"Kawasaki's depth induction and Cohen–Macaulay theorem, Huckaba's example","state":"untouched"}],"readme_sha":"e43efd6e2b304276770d4680aac16daf79df842fb4f6d4d0208ce38b56ecfdae","roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DeformationAndDerivedPatchingAlgebraPartII

This file documents the status of the DeformationAndDerivedPatchingAlgebraPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer K1, Huneke's d-sequences and the Goto–Yamagishi identities, is done. Layer K0 has its secant-sequence and annihilator-product foundations but not CM-secant sequences or Schenzel's bound. Kawasaki's conditions, the blowing-up of a module and the Cohen–Macaulay theorem itself (K2–K4) have not begun.

### Named results

- **The Goto–Yamagishi intersection identity**: for a d-sequence `r₁, …, rₛ` on any module with `J = (r₁, …, rₛ)` and `n ≥ 1`, `(r₁, …, r_{i-1})M ∩ JⁿM = (r₁, …, r_{i-1})J^{n-1}M`. This is the input that Kawasaki's proposition in Layer K2 consumes ([`TauCeti.IsDSequence.inf_pow_smul_top_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.IsDSequence.inf_pow_smul_top_eq)). Its companion colon identity is [`TauCeti.IsDSequence.comap_lsmul_inf_pow_smul_top_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.IsDSequence.comap_lsmul_inf_pow_smul_top_eq).
- **The torsion characterization of d-sequences**: a list is a d-sequence exactly when, for `i ≤ j`, the `r_j`-torsion and the `rᵢr_j`-torsion of the `i`-th prefix quotient agree. It uses the later index, which corrects the printed source ([`TauCeti.isDSequence_iff_torsionBy_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.isDSequence_iff_torsionBy_eq)).
- **The secant dimension formula**: for a nonzero finite module over a Noetherian local ring, a list in `𝔪` is secant if and only if the support dimension of the final quotient plus the length of the list equals `dim Supp M`. In particular, a secant list is part of a system of parameters ([`TauCeti.isSecant_iff_supportDim_add_length_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.isSecant_iff_supportDim_add_length_eq)).
- **Secant parameter completion**: every secant list for a nonzero finite module extends to one whose terminal quotient has zero-dimensional support ([`TauCeti.IsSecant.exists_append`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.IsSecant.exists_append)).
- **The annihilator product of a Cohen–Macaulay module is the unit ideal**: all local cohomology below the dimension vanishes, so `a_𝔪(M, d) = R`. This is the direction Schenzel's bound needs to show that secant sequences on Cohen–Macaulay modules are regular ([`Module.IsCohenMacaulay.annihilatorProduct_eq_top`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/AnnihilatorProduct.html#Module.IsCohenMacaulay.annihilatorProduct_eq_top)).

### Notable definitions and infrastructure

- **Prefix quotients** `M/(r₁, …, rₛ)M`, with equivalences for the empty list, concatenation and permutation. Both K0's secant sequences and K1's d-sequences are phrased through them ([`TauCeti.prefixQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/PrefixQuotient.html#TauCeti.prefixQuotient)).
- **The local-cohomology annihilator product** `a_J(M, d) = ∏_{j<d} Ann H^j_J(M)`. It has the full API that K0.2 asks for: its values at cutoffs zero and one, the successor step, containment in each factor, the unit-ideal criterion, invariance under linear equivalence, and vanishing up to the depth. It is the ideal that defines CM-secancy ([`localCohomology.annihilatorProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/AnnihilatorProduct.html#localCohomology.annihilatorProduct)).
- **Secant sequences**, with invariance under permutation, sublists, positive powers and concatenation, the truncated-product property, and secancy of regular sequences ([`TauCeti.IsSecant`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.IsSecant)).

### Roadmap coverage

- **K1** is done: the d-sequence API of K1.1 and both identities of K1.2.
- **K0** is partial:
  - Done: K0.2's annihilator product and all of K0.3 (prefix quotients, secant sequences, existence and completion of secant parameter lists).
  - Not landed: CM-secant sequences and the local-cohomology criterion for Cohen–Macaulayness (K0.4), Schenzel's torsion bound (K0.5), extension to parameters and `p`-standard systems (K0.6), and the duality targets (K0.7).
  - Not established here: the local-cohomology inputs of K0.1, namely the Čech computation, composite supports, restriction of scalars and filtered colimits.
- **K2, K3 and K4** are untouched.

## The frontier

- **CM-secant sequences (K0.4).** Nearly all the ingredients are in place: the secant API, the annihilator product and the direction "Cohen–Macaulay implies vanishing local cohomology". What remains is the definition `IsCMSecant` with its projections and the empty-list criterion. The Cohen–Macaulay criterion through local cohomology still needs its converse.
- **Prefix products (K2.1).** `I_s = (r₁)·(r₁, r₂)⋯(r₁, …, rₛ)` with its recurrence, truncation and bounds. This is finite-product bookkeeping with no new prerequisites, and Kawasaki's conditions in K2.2 depend on it.
- **The Rees module (K3.1).** `⊕ IⁿM ⊆ M[t]` as a graded module over the Rees algebra, with functoriality. It depends on nothing else in this roadmap and opens Layer K3.
- **Schenzel's torsion bound (K0.5).** It needs secant parameter completion, which has landed, and a Čech–Koszul double-complex argument. The roadmap sources that argument from DerivedModuleAlgebra's finite Koszul complex and DGFloer's spectral sequence of a filtered complex, so it is blocked until those are available.
- **The Čech computation of local cohomology (K0.1).** It identifies `H^j_J(N)` with the cohomology of the extended Čech complex. It depends on AdicSpacesPartII's localization complex and the Ext-colimit comparison from SchemeAndStackFoundations, and Layer K4's depth induction needs it.
