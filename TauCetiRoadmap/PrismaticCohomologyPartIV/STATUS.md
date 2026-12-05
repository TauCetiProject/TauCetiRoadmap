<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIV","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 8","remaining":"§§8.0–8.0d, §§8.3–8.5, base change in §8.6, and everything from log prisms (§8.7) through the A_inf theory (§8.79)","state":"partial"}],"readme_sha":"7ae0ba6635668fb32deebb030f074849ab216ed8770156b27054515ae83ea456","roadmap":"PrismaticCohomologyPartIV","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PrismaticCohomologyPartIV

This file documents the status of the PrismaticCohomologyPartIV roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is a single layer, and only its algebraic foundation has started. Of the δ_log-ring material in §§8.1–8.6, the definitions and basic theory (§8.1), the monoid Frobenius (§8.2) and the extension along M ⊆ N ⊆ M^gp (§8.6) have landed. The geometry of §§8.0–8.0d, the free and completed constructions of §§8.3–8.5, and everything from log prisms onwards to the Hodge–Tate, crystalline, Kummer-étale and Breuil–Kisin–Fargues theorems have not begun.

### Named results

- **Koshikawa's extension theorem (Proposition 2.16)**: for a δ_log-ring (A, M) with p in the Jacobson radical and a submonoid N of M^gp containing M, the pushout A ⊗_{ℤ[M]} ℤ[N] carries exactly one δ-structure making it a δ_log-ring over (A, M) ([`existsUnique_deltaRing_extension`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.existsUnique_deltaRing_extension)), and every δ_log-map extending the inclusion M ⊆ N factors uniquely through it ([`eq_extensionLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.eq_extensionLift)).
- **Groupification of δ_log**: δ_log extends uniquely to the group completion M^gp so that it still satisfies its cocycle identity, by the formula δ_log(a/b) = (δ_log a − δ_log b)/(1 + p·δ_log b) ([`deltaLogGp`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Groupification.html#TauCeti.DeltaLogStructure.deltaLogGp), [`eq_deltaLogGp`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Groupification.html#TauCeti.DeltaLogStructure.eq_deltaLogGp)).
- **The monoid Frobenius (Remark 2.3)**: on a δ_log log ring with p in the Jacobson radical, φ_M(m) = m^p·α⁻¹(1 + p·δ_log m) is a monoid endomorphism lifting the Frobenius of A along α ([`apply_monoidFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/MonoidFrobenius.html#TauCeti.DeltaLogStructure.apply_monoidFrobenius)). It reduces to the p-th power map in rank one and to φ_A on units.
- **The Witt-vector description (Remark 2.5)**: δ_log-structures on α correspond exactly to monoid maps w_log : M → W₂(A) of the form m ↦ (1, δ_log m) that are compatible with the Witt section of δ ([`equivWittLog`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.equivWittLog)).
- **The existence criterion**: when α takes values in nonzerodivisors, a δ_log-structure exists if and only if α(m)^p divides δ(α(m)) for every m, and it is then unique ([`nonempty_iff_forall_pow_dvd`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.nonempty_iff_forall_pow_dvd)).

### Notable definitions and infrastructure

- **δ_log-structures and their morphisms** ([`DeltaLogStructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure), [`Hom`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.Hom)) are the basic objects that log prisms will be built from. The units of a δ-ring and the rank-one case are instances, and the structures can be base-changed along δ-ring maps.
- **The δ-structure on a monoid algebra** A[M], with the [universal property](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/MonoidAlgebra.html#TauCeti.DeltaRing.monoidAlgebraLiftEquiv) that δ-maps out of it are pairs of a δ-map on A and a monoid map into elements with δ = 0. This is the chart-level input for the free constructions of §8.3. The general construction asks that p be a nonzerodivisor on A.
- **The prelog pushout** A ⊗_{ℤ[M]} ℤ[N] ([`PrelogPushout`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/PrelogPushout.html#TauCeti.PrelogPushout)), built as a quotient of A[N] with its universal property. It carries the extension theorem and should serve again for logification and exactification.

### Roadmap coverage

Layer 8 is partial. Within it, §8.1 is essentially done, including the Frobenius formula, uniqueness, the existence criterion, the Witt description, morphisms, rank one, units and base change. One of the README's listed items is not identified in the supplied declarations: that (ℤ_(p)[M], M) is a rank-one δ_log-ring. §8.2 is done. §8.6 has groupification, the extended δ-structure and its universal property, but not the compatibility with base change along A → A′. §§8.3–8.5, the setup in §§8.0–8.0d, and every stage from §8.7 onwards (log prisms, envelopes, the log prismatic site and all the comparison theorems) are untouched.

## The frontier

- **Free δ_log-rings and colimits (§8.3)**: the free δ_log-ring A{M}_δlog, the identification of ℤ_(p){x}_δlog with a polynomial ring, and limits and colimits of δ_log-rings. The monoid-algebra δ-structure is the main existing input.
- **Completion and completely étale extension (§8.4)**: unique extension of δ_log to classical I-adic completions and to I-completely étale algebras. This needs the corresponding δ-ring results from PrismaticCohomology.
- **Associated log structures (§8.5)**: the unique δ_log-structure on the pushout M ⊔_{α⁻¹(A^×)} A^×, and its étale-local version. The second part depends on the formal charts of §8.0a.
- **Base change in §8.6(3)**: show that the extension A ⊗_{ℤ[M]} ℤ[N] commutes with base change along A → A′.
- **Prelog and log prisms (§8.7)**: exactified δ_log-triples and the definitions of prelog and log prisms. These need §§8.3–8.6 and are the gateway to the log prismatic site.
