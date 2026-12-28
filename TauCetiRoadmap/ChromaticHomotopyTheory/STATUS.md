<!--tauceti-status:v1 {"roadmap":"ChromaticHomotopyTheory","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"All spectral work: KU Tate spectrum, Hopkins-Lurie norms, bootstrap theorem, semiadditivity, 4.3, and the 4.4 criterion. Only ring and abstract monoidal inputs exist","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"818fb6f768d7e7bfa24f87d7dc5db31d35b36d24fe2085bf8f88d4a5a81fa4f1","roadmap":"ChromaticHomotopyTheory","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: ChromaticHomotopyTheory

This file documents the status of the ChromaticHomotopyTheory roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done, and nothing has yet been proved about spectra. Layer 4 is partial, with only algebraic and categorical inputs in place. These are the ring expected as π₀ of the raw KU Tate spectrum, the formal-group rank behind 4.2's dimension count, the p-derivation algebra that 4.2's bootstrap theorem runs on, and abstract traces, dimensions and weak rings in symmetric monoidal categories. The norms, semiadditivity, the main theorems, the generalized Serre filtration and the full-level Galois extensions have not been begun.

### Named results

- **Rank of the [m]-series quotient** — take a complete local ring A whose residue field has characteristic p, and a formal group F over A that reduces to height h. Then A⟦X⟧ ⧸ ([m]_F) is free of rank p^(hv), where p^v exactly divides m. At m = p this is the rank pⁿ behind 4.2's dimension of BC_p ([`finrank_quotient_nsmulSeries_of_height_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.finrank_quotient_nsmulSeries_of_height_eq)).
- **The p-adic cyclotomic Tate ring** — inverting X in ℤ_p⟦X⟧ ⧸ ((1+X)^p − 1) gives ℚ_p(ζ_p). This is 4.1's π₀ target, so far only as a ring ([`awayQuotientEquivCyclotomicField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CyclotomicAway.html#TauCeti.awayQuotientEquivCyclotomicField)).
- **Descent to a rational unit** — in a p-local ring with an additive p-derivation δ, some iterate of δ carries any nonzero rational element to a rational unit. This is the algebraic core of the bootstrap theorem's induction ([`exists_isUnit_iterate`](https://taucetiproject.org/docs/TauCeti/RingTheory/AddPDerivation/PLocal.html#TauCeti.AddPDerivation.exists_isUnit_iterate)).
- **Weak rings vanish by unit nilpotence** — in a monoidal category, a weak ring is zero exactly when its unit is tensor-nilpotent. This is the formal step that 4.4's height criterion combines with the nilpotence theorem ([`isZero_iff_exists_tensorPowMap_one_eq_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/WeakRing.html#TauCeti.WeakRing.isZero_iff_exists_tensorPowMap_one_eq_zero)).
- **Multiplicativity of the categorical trace** — in a symmetric monoidal category, the trace of a tensor product of endomorphisms of dualizable objects is the product of their traces ([`braidedTrace_tensorHom`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Trace.html#TauCeti.braidedTrace_tensorHom)).

### Notable definitions and infrastructure

- **Categorical trace and dimension.** The [trace](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Trace.html#TauCeti.braidedTrace) and [dimension](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Trace.html#TauCeti.braidedDim) are formed from any right dual and the braiding, and are independent of that choice. Braided strong monoidal functors preserve them, and they agree with the quantum dimension of a symmetric rigid category. This supplies the "categorical dimension" of 4.2's dimension lemma.
- **Additive p-derivations.** The [structure](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Basic.html#TauCeti.AddPDerivation) models what the semiadditive power operation on π₀End(1) satisfies. Every δ-ring supplies one, and on ℚ the only one is t ↦ (t − tᵖ)/p.
- **Rational elements and the torsion-free quotient.** The [rational subring](https://taucetiproject.org/docs/TauCeti/RingTheory/RationalSubring.html#TauCeti.rationalSubring) and the quotient by elements of finite additive order ([`scalarTorsionIdeal_int_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/ScalarTorsion.html#TauCeti.scalarTorsionIdeal_int_eq_top_iff)) state the bootstrap theorem's dimension hypothesis, read in R^tf as the roadmap requires.

### Roadmap coverage

Layer 4 is partial, and only its algebraic and categorical inputs have landed. Every spectral part of 4.1 and 4.2 is open. For 4.1 that is the KU Tate spectrum, its Euler-inversion comparison and its T(1)-local vanishing. For 4.2 it is the Hopkins–Lurie norms and cardinalities, the semiadditive power operation, the bootstrap theorem, the Ravenel–Wilson computation and the ∞-semiadditivity of Sp_T(n) and of K(n)-local E_n-modules. Section 4.3 has not been begun. Section 4.4 has its weak-ring definition and nilpotence step only abstractly, and the criterion itself is open. Layers 0–2, 3 and 5 are untouched. A search of the tree finds Bousfield localizations and Beck–Chevalley maps only in general category theory. It finds no Morava K- or E-theory, telescope spectrum, π-finite space or semiadditivity, and no Serre spectral sequence with coefficients in an arbitrary spectrum.

## The frontier

- **The bootstrap theorem (4.2).** The ring-side hypotheses and the p-derivation algebra are proved. What remains is the spectral half: 1-semiadditivity, the canonical norms and cardinalities, and showing that the semiadditive power operation on π₀End(1) is an additive p-derivation.
- **Hopkins–Lurie higher norms (4.2).** Prove the Beck–Chevalley lemma for local systems on spaces, then build the inductive norms and cardinalities. It rests on BordismFormalGroups F6.5 and EnhancedDerivedSheaves E3.
- **Dimension of BC_p in K(n)-local E_n-modules.** The rank pⁿ and the abstract categorical dimension are both in place. What remains is to identify E_n^0(BC_p) with E_n^0⟦z⟧ ⧸ [p](z) and to prove the residue-homology dimension lemma. Both need Morava E-theory at every height from EllipticCohomology.
- **Weak-ring height criterion (4.4).** The step "a weak ring with nilpotent unit is zero" is proved abstractly. What remains is to apply it to p-local spectra and the other three conditions. This needs the nilpotence theorem and Morava support from BordismFormalGroups F6.2–F6.3, and 4.2's localization statement.
- **Raw KU Tate spectrum (4.1).** Show that π₀((KU_p^∧)^tC_p) is the ring already built, via the completed Euler-inversion identification. It waits on stable homotopy groups of spectra from supplier roadmaps.
