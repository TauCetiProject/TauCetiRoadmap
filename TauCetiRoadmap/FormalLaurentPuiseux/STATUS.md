<!--tauceti-status:v1 {"roadmap":"FormalLaurentPuiseux","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"L1","state":"done"},{"id":"L2","state":"done"},{"id":"L3","state":"done"},{"id":"L4","state":"done"},{"id":"L5","state":"done"},{"id":"L6","state":"done"},{"id":"L7","state":"done"}],"readme_sha":"e14aa22a29174e4fbef2d5b426a49e4e0f6e395f96bc3122d75cf2403cb76b49","roadmap":"FormalLaurentPuiseux","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: FormalLaurentPuiseux

This file documents the status of the FormalLaurentPuiseux roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summit is reached. For K algebraically closed of characteristic zero, the absolute Galois group of K((t)) is Ẑ. The results beneath it are all proved: Newton–Puiseux closure, the classification of finite extensions and the residue–trace formula. All seven layers have their milestones in place. What remains is to adopt Mathlib's versions of a few designs once Mathlib has them.

### Named results

- **The absolute Galois group of K((t)) is Ẑ** — for K algebraically closed of characteristic zero, with a compatible system of primitive roots of unity fixed, Gal(K((t))) is topologically isomorphic to the profinite integers. The isomorphism does not depend on the model of the algebraic closure, and the generator acts by t^(1/n) ↦ ζ_n t^(1/n) ([`absoluteGaloisGroupEquivZHat`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Puiseux/AbsoluteGalois.html#TauCeti.puiseuxField.absoluteGaloisGroupEquivZHat)).
- **The formal Newton–Puiseux theorem** — for K algebraically closed of characteristic zero, every nonconstant polynomial over the Puiseux field has a root at a single ramified level, so the Puiseux field is an algebraic closure of K((t)) ([`instIsAlgClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Puiseux/AlgClosure.html#TauCeti.puiseuxField.instIsAlgClosure)).
- **Newton slopes are the orders of the Puiseux roots** — the finite slopes of a polynomial over K((t)) are the negated orders of its nonzero Puiseux roots, with multiplicity. This holds unconditionally for K algebraically closed of characteristic zero ([`newtonSlopes_eq_map_roots_puiseuxField_of_isAlgClosed`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/Puiseux.html#Polynomial.newtonSlopes_eq_map_roots_puiseuxField_of_isAlgClosed)), and otherwise whenever the polynomial splits over the Puiseux field.
- **Classification of finite extensions of K((t))** — for K algebraically closed of characteristic zero, an extension of degree e is isomorphic to K((t^(1/e))) ([`algEquivOfFinrankEq`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Puiseux/FiniteExtension.html#TauCeti.LaurentSeries.Level.algEquivOfFinrankEq)), with residue field K and ramification index e ([`ramificationIdx_valuationOfFinrankEq`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Level/FiniteExtensionValuation.html#TauCeti.LaurentSeries.Level.ramificationIdx_valuationOfFinrankEq)).
- **Residues on finite extensions** — on any formally étale extension L of K((t)), the residue Res_F ∘ Tr_(L/F) ([`residue`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/KaehlerDifferential/Trace.html#TauCeti.LaurentSeries.Extension.ContinuousKaehlerDifferential.residue)) satisfies Tate's axioms in every characteristic. On a level whose degree is invertible in K, it is the u⁻¹-coefficient in any level chart ([`residue_eq_coeff_laurentDifferentialEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/KaehlerDifferential/FiniteExtension.html#AlgEquiv.residue_eq_coeff_laurentDifferentialEquiv)).

### Notable definitions and infrastructure

- **The Puiseux field as a valued colimit of levels** ([`levelCoconeIsColimit`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Colimit.html#TauCeti.puiseuxField.levelCoconeIsColimit)) — the carrier every later layer works on. Its ring homomorphisms are now [continuous exactly when](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Puiseux/Continuity.html#TauCeti.puiseuxField.continuous_ringHom_iff) they send K⟦t⟧ into the valuation ring and t to positive order. When every unit of K has roots of all orders, every formal coordinate [lifts to a bicontinuous automorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Puiseux/Substitution.html#TauCeti.puiseuxField.exists_continuousAlgEquiv_apply_algebraMap_substAlgEquiv).
- **Continuous one-forms on étale extensions** ([`ContinuousKaehlerDifferential`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/KaehlerDifferential/Etale.html#TauCeti.LaurentSeries.Extension.ContinuousKaehlerDifferential)) — free on dt and the scalar extension of the forms of K((t)). A derivation factors through them [exactly when it is continuous](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/KaehlerDifferential/Etale.html#TauCeti.LaurentSeries.Extension.ContinuousKaehlerDifferential.exists_compDer_eq_iff_continuous). This lets residues and traces be stated without choosing an isomorphism with a level.
- **Residue duality for vector-valued series** — the continuous dual of V((t)) is V*((t)) under the residue pairing, as a homeomorphism ([`residueDualContinuousLinearEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/ContinuousDual/AnnihilatorTopology.html#HahnModule.residueDualContinuousLinearEquiv)). These are the supplier identities for formal loop cocycles.

### Roadmap coverage

All seven layers are done.

- **L1–L3** are complete: substitutions, coordinate and jet groups, derivations and one-forms, and residues, primitives, duality and formal loop algebras. Jets now act faithfully on the truncated algebras R[X]/(X^(N+1)). On K((t)), the residue of one-forms gives a nondegenerate pairing, and the finite-map formula Res(f(φ) dφ) = e·Res(f dt) holds in every characteristic ([`coeff_neg_one_substAlgHom_mul_derivative_eq_nsmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Substitution/Basic.html#TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative_eq_nsmul)).
- **L4** (levels, the Puiseux field, its valuation and calculus) is complete.
- **L5** is complete. Its root theorem goes through a Tschirnhaus shift, slope normalization and Hensel lifting. The separate Newton-polygon API now also proves that each face accounts for the roots of the matching order.
- **L6** is complete, including the finite-level Galois correspondence of §6.1.
- **L7** is complete. Coordinate changes now [commute with the Galois group](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Puiseux/ParameterChange.html#TauCeti.puiseuxField.commute_toRingEquiv_of_apply_algebraMap_substAlgEquiv) on any algebraic closure.

## The frontier

- **Adopting Mathlib's designs** — `LaurentSeries.expand`/`contract`, the embedding-range criterion, the product rule and the Hasse–Leibniz rule follow designs proposed for Mathlib in commutative-ring generality. The README asks that Tau Ceti switch to Mathlib's versions once Mathlib adopts them.
- **Transport to AlgebraicCurves §9.2** — the coordinate-level substitution, residue and trace identities are meant to be carried along that roadmap's completions at places. That work belongs to AlgebraicCurves, not here.
- **Wild ramification** — comparing the trace-defined residue with the level reading needs the degree to be invertible in K. The algebraic closure of K((t)) in positive characteristic is explicitly outside this roadmap.
