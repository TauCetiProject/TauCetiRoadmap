<!--tauceti-status:v1 {"roadmap":"LogicAndDefinabilityInNumberTheory","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"homotopy of interpretations and bi-interpretability (0.5)","state":"partial"},{"id":"Layer 1","remaining":"the Denef-Pas language, angular components, relative quantifier elimination and Ax-Kochen transfer","state":"untouched"},{"id":"Layer 2","remaining":"manifold form of 2.5(a), 2.5(b), gluing and invariance of gauge measures (2.7), cells and constructible integration, Igusa rationality, 2.8-2.12","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"explicit code syntax (4.10), ring Diophantine sets and transfer (4.17-4.18), 4.21-4.30 incl. universal_integers, existential closure (4.31), 4.32","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"IsOMinimalExpansion (6.1) onward; general o-minimal structures come from ShimuraVarieties","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"238b303235f523f7117410a64e4c00f2272fe2eb32acc5e2f30c771ed288a638","roadmap":"LogicAndDefinabilityInNumberTheory","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: LogicAndDefinabilityInNumberTheory

This file documents the status of the LogicAndDefinabilityInNumberTheory roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** MRDP and the undecidability of Hilbert's tenth problem over ℤ are proved, as is Koenigsmann's explicit two-universal-variable definition of ℤ in ℚ. His purely universal definition and the results over ℚ built on it remain open. Layers 0 and 2 are partial. Layers 1, 3, 5, 6 and 7 have not begun, so Ax–Kochen, Igusa–Denef rationality, Pila–Wilkie and conditional André–Oort are all still ahead.

### Named results

- **The Matiyasevich–Robinson–Davis–Putnam theorem** — a subset of ℕⁿ is recursively enumerable exactly when it is Diophantine. The two directions are separate theorems, [`REPred.dioph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Partrec.html#REPred.dioph) and [`Dioph.rePred`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/RE.html#Dioph.rePred).
- **Hilbert's tenth problem over ℤ is undecidable** — one integer polynomial family p(a, x) has integer solvability that is not a computable predicate of a, even for natural a ([`TauCeti.hilbert_tenth_integers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/HilbertTenth.html#TauCeti.hilbert_tenth_integers)).
- **Koenigsmann's ∀²∃⁷ definition of ℤ in ℚ** — a rational t is an integer exactly when, for all rational a and b, the explicit polynomial F(a, b, t, u, v) has a zero with u ∈ ℚ⁴ and v ∈ ℚ³ ([`TauCeti.two_universal_integer_formula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Rat/TwoUniversal.html#TauCeti.two_universal_integer_formula)).
- **Koenigsmann's Proposition 6** — the set T_{a,b} of sums of two norm-one quaternion traces is the set of rationals integral at every prime where ℍ[ℚ,a,b] ramifies, cut down to [−4, 4] when a and b are both negative ([`TauCeti.mem_semilocalTraceSet_rat_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Rat/SemilocalTrace.html#TauCeti.mem_semilocalTraceSet_rat_iff)). Remark 8(a) is also proved.
- **The Jacobian change of variables over a local field** — for an injective map with invertible strict derivative, integrating over the image equals integrating over the domain against the normalized absolute Jacobian ([`MeasureTheory.integral_image_eq_integral_normalizedAbsoluteValue_det_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Haar/Jacobian.html#MeasureTheory.integral_image_eq_integral_normalizedAbsoluteValue_det_smul)).

### Notable definitions and infrastructure

- **Interpretations on definable quotients.** A structure B is presented on a definable quotient of a subset of Aᵐ, with finitely many named parameters and no choice of definable representatives ([`TauCeti.ModelTheory.Interpretation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Interpretation/Basic.html#TauCeti.ModelTheory.Interpretation)). Every formula of B [translates to an invariant formula on representatives](https://taucetiproject.org/docs/TauCeti/ModelTheory/Interpretation/Semantics.html#TauCeti.ModelTheory.Interpretation.exists_formula), and interpretations compose; §§4.18 and 4.25 rely on this transport.
- **Quaternion trace and semilocal sets.** S_{a,b} is the set of traces of norm-one elements of ℍ[R,a,b], and T_{a,b} = S_{a,b} + S_{a,b} ([`TauCeti.semilocalTraceSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Rat/QuaternionTrace.html#TauCeti.semilocalTraceSet)). They are the building blocks of Koenigsmann's prime-class rings and radicals.
- **The chart measure of an r-fold top form.** Haar measure on a chart, weighted by |f|^(1/r) ([`TauCeti.GaugeMeasure.chartMeasure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/GaugeMeasure/Basic.html#TauCeti.GaugeMeasure.chartMeasure)), is the local piece of the §2.7 gauge measures.

### Roadmap coverage

**Layer 4 is partial.** Done: §§4.1–4.9, §§4.11–4.16, §§4.19–4.20 and §4.33. §4.10 is unclear: polynomial evaluation is primitive recursive, but no explicit polynomial-code syntax with normalization was found. §4.31 has the existential preservation criterion ([`exists_isExistential_iff_realize_of_embeddings`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.exists_isExistential_iff_realize_of_embeddings)) but no notion of existential closure. Not found: Diophantine sets over a general ring and the transfer of undecidability (§§4.17–4.18), §§4.21–4.30 including `universal_integers` and the ∀∃-undecidability of ℚ, and §4.32.

**Layer 0 is partial.** §§0.1–0.3 are done, and so is the fraction-field case of §0.4. Homotopy of interpretations and bi-interpretability (§0.5) have not started.

**Layer 2 is partial.** §2.5(a) holds on open subsets of affine space but not on analytic manifolds. §2.7 has only its chart measure. Cells, constructible integration, Igusa rationality and §§2.8–2.12 have not begun.

**Layers 1, 3, 5, 6 and 7 are untouched.** The tree has a one-sorted valued-field language with an interpretable residue field and value group ([`TauCeti.valLang`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Language.html#TauCeti.valLang)). Nothing was found for the Denef–Pas language, Ax–Kochen, motivic functions, normalized local densities, `IsOMinimalExpansion`, Pila–Wilkie or André–Oort. The general o-minimal structures in the tree come from ShimuraVarieties, not from §6.1.

## The frontier

- **Diophantine sets over a ring and undecidability transfer (§§4.17–4.18)** — finite-system Diophantine sets over a commutative ring, and the transfer along an effective Diophantine interpretation. §4.16 and Layer 0 now supply the inputs, and every later Koenigsmann section needs §4.17.
- **Koenigsmann's universal definition of ℤ (§§4.21–4.24)** — the prime-class semilocal rings, their Diophantine Jacobson radicals and the prime-covering parameter families, then `universal_integers`. Proposition 6 and Remark 8(a) are already in place. With §4.16, this gives the undecidable ∀∃-theory of ℚ (§4.25).
- **Existential closure (§4.31)** — define existential closure with parameters and show elementary embeddings are existentially closed. The preservation criterion itself is already proved. §4.32 also needs §4.30.
- **Homotopy and bi-interpretability (§0.5)** — homotopy as an equivalence relation that is compatible with composition, and bi-interpretability as an equivalence relation.
- **The Denef–Pas language and Ax–Kochen transfer (Layer 1)** — the first headline theorem has not been started. The one-sorted valued-field language lacks the three sorts and angular components.
