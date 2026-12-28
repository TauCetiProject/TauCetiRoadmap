<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer K0","remaining":"K0.4 local-cohomology CM criterion, Schenzel's bound (K0.5), p-standard reversal (K0.6), K0.1 Čech inputs, K0.7 duality, K0.8 beyond integral maps","state":"partial"},{"id":"Layer K1","state":"done"},{"id":"Layer K2","remaining":"K2.3: auxiliary colon identity, estimates A–E, torsion and regularity clauses, Kawasaki's proposition","state":"partial"},{"id":"Layer K3","remaining":"graded functorial Rees module ⊕IⁿM, chart modules, strict transform, product-of-ideals identity, support bound, module blowing-up","state":"untouched"},{"id":"Layer K4","remaining":"regular-element reduction, depth induction through two-generator charts, Kawasaki's Cohen–Macaulay theorems, Huckaba's example","state":"untouched"}],"readme_sha":"13904888f054f49575bec949c9735a613585565d848c02e6f3bd0a789444cad5","roadmap":"DeformationAndDerivedPatchingAlgebraPartII","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: DeformationAndDerivedPatchingAlgebraPartII

This file documents the status of the DeformationAndDerivedPatchingAlgebraPartII roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer K1, Huneke's d-sequences and the Goto–Yamagishi identities, is done. Layer K2 now has Kawasaki's conditions and their robustness, but not Kawasaki's proposition that CM-secant prefixes satisfy them. Layer K0 has secant and CM-secant sequences but not Schenzel's bound, the `p`-standard reversal or the local-cohomology inputs. The blowing-up of a module and the Cohen–Macaulay theorem (K3–K4) have not begun.

### Named results

- **The Goto–Yamagishi intersection identity**: for a d-sequence `r₁, …, rₛ` on any module, with `J = (r₁, …, rₛ)` and `n ≥ 1`, `(r₁, …, r_{i-1})M ∩ JⁿM = (r₁, …, r_{i-1})J^{n-1}M` ([`TauCeti.IsDSequence.inf_pow_smul_top_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/DSequence.html#TauCeti.IsDSequence.inf_pow_smul_top_eq)).
- **The secant dimension formula**: for a nonzero finite module over a Noetherian local ring, a list in `𝔪` is secant exactly when the support dimension of the final quotient plus the length of the list equals `dim Supp M` ([`TauCeti.isSecant_iff_supportDim_add_length_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Secant.html#TauCeti.isSecant_iff_supportDim_add_length_eq)).
- **Extension of CM-secant sequences to parameters**: every CM-secant sequence on a nonzero finite module extends to a CM-secant system of parameters ([`TauCeti.IsCMSecant.exists_append`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Secant.html#TauCeti.IsCMSecant.exists_append)).
- **Secant sequences on Cohen–Macaulay modules are CM-secant**: every annihilator product along the way is the unit ideal, so secancy alone suffices ([`Module.IsCohenMacaulay.isCMSecant`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Secant.html#Module.IsCohenMacaulay.isCMSecant)).
- **Robustness of Kawasaki's conditions**: if `rs` satisfies Kawasaki's conditions on `M` and `r'` is secant for `M/(rs)M`, then `rs` satisfies them on `M/(r')M` (Česnavičius, Remark 3.12) ([`TauCeti.KawasakiConditions.prefixQuotient_of_isSecant`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/KawasakiConditions.html#TauCeti.KawasakiConditions.prefixQuotient_of_isSecant)).

### Notable definitions and infrastructure

- **Kawasaki's conditions.** These are the three clauses (a reversed d-sequence, a torsion identity modulo powers of the prefix product, and regularity of the last auxiliary element), quantified over every auxiliary secant list. They are the exact hypotheses of K4's depth induction, so the theorem can now be stated in final form ([`TauCeti.KawasakiConditions`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/KawasakiConditions.html#TauCeti.KawasakiConditions)).
- **CM-secant sequences.** These are secant lists with a Cohen–Macaulay terminal quotient, each entry lying in the annihilator product of the prefix quotient before it. Kawasaki's proposition is stated for them ([`TauCeti.IsCMSecant`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Secant.html#TauCeti.IsCMSecant)).
- **The local-cohomology annihilator product** `a_J(M, d) = ∏_{j<d} Ann H^j_J(M)`. It is the unit ideal up to the depth, and hence for Cohen–Macaulay modules ([`localCohomology.annihilatorProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/AnnihilatorProduct.html#localCohomology.annihilatorProduct)).

### Roadmap coverage

- **K1** is done.
- **K2** is partial:
  - Done: K2.1's [prefix products](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/Prefix/Product.html#TauCeti.prefixProduct), K2.2's definition with its API, and K2.4's robustness.
  - Missing: all of K2.3, meaning the auxiliary colon identity, the reversed-prefix d-sequence target, estimates A–E, the torsion and regularity clauses, and Kawasaki's proposition itself. The tree index has no declarations for any of these.
- **K0** is partial:
  - Done: the annihilator product, all of K0.3, the CM-secant definition, the corollary for Cohen–Macaulay modules, and the extension to parameters.
  - Missing: the K0.4 criterion that a module is Cohen–Macaulay exactly when `H^j_𝔪` vanishes below its dimension; Schenzel's bound (K0.5); the `p`-standard reversal (K0.6); the Čech computation and the other K0.1 inputs; the duality targets of K0.7.
  - K0.8, the transport of systems of parameters, has only the case of [injective integral extensions](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Integral.html#TauCeti.isSystemOfParameters_map_iff_of_isIntegral). The general radical-and-dimension criterion, completion, quotients and flat maps are not in the tree.
- **K3 and K4** are untouched:
  - Tau Ceti has coefficient lemmas for the Rees module of an `I`-filtration and its [quotient by `I`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/ReesModule.html#Ideal.ReesModuleQuotient). These can carry K3.1.
  - K3.1's functoriality and grading over the Rees algebra are not there.
  - Nothing exists for the chart modules, the module blowing-up, the strict-transform comparison or Kawasaki's theorem.

## The frontier

- **Kawasaki's proposition (K2.3).** The definition, its API and robustness are in place. What remains is the auxiliary colon identity, estimates A–E (proved simultaneously by induction on `j − i`), and the torsion and regularity clauses. These are blocked on Schenzel's bound (K0.5) and the `p`-standard reversal (K0.6).
- **The local-cohomology criterion for Cohen–Macaulayness (K0.4).** Tau Ceti already has the ingredients: [depth as the first nonvanishing degree of local cohomology](https://taucetiproject.org/docs/TauCeti/RingTheory/Depth/LocalCohomology.html#localCohomology.depth_eq_iff), and Cohen–Macaulayness as depth equal to support dimension. What remains is to combine them, with the zero module handled separately.
- **The `p`-standard reversal (K0.6).** A secant system of parameters is CM-secant exactly when its reversal is a `p`-standard system of type `d − 1`. Its stated prerequisite, K0.4's CM-secant definition, is in place, and it feeds directly into K2.3.
- **The Rees module (K3.1).** What remains is `⊕ IⁿM ⊆ M[t]` as a graded module over the Rees algebra, with functoriality, built on the existing filtration-level Rees-module lemmas. It depends on nothing else here and opens Layer K3.
- **Schenzel's torsion bound (K0.5).** Secant parameter completion is in place. The Čech–Koszul argument is blocked on DerivedModuleAlgebra's finite Koszul complex, DGFloer's spectral sequence of a filtered complex and the Čech computation (K0.1).
