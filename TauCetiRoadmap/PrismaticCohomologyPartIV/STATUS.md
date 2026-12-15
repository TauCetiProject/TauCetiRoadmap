<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIV","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 8","remaining":"§§8.0–8.5, §8.6 base change, exactification (§8.7), log prisms (§8.9), most of §8.10, and everything from envelopes (§8.11) to the A_inf theory (§8.79)","state":"partial"}],"readme_sha":"e0adb63ee5be1f06974d7a93f7f258c6278e852b90e3ba835f561cc6543d9df1","roadmap":"PrismaticCohomologyPartIV","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: PrismaticCohomologyPartIV

This file documents the status of the PrismaticCohomologyPartIV roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, and only its algebraic foundation has started. δ_log-rings (§8.1), the monoid Frobenius (§8.2) and the extension along M ⊆ N ⊆ M^gp (§8.6) have landed. Prelog prisms (§8.8) and the first standard examples (§8.10) now stand on top of them. Not yet begun: the formal log geometry of §§8.0–8.0d, the free, completed and associated constructions of §§8.3–8.5, exactification, and log prisms. Nothing from envelopes through the Hodge–Tate, crystalline, Kummer-étale and Breuil–Kisin–Fargues theorems has begun either.

### Named results

- **Koshikawa's extension theorem (Proposition 2.16)** — take a δ_log-ring (A, M) with p in the Jacobson radical, and a submonoid N of M^gp containing M. Then the pushout A ⊗_{ℤ[M]} ℤ[N] carries exactly one compatible δ-structure ([`existsUnique_deltaRing_extension`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.existsUnique_deltaRing_extension)), and δ_log-maps out of (A, M) factor through it uniquely ([`eq_extensionLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.eq_extensionLift)). Its first step is the unique extension of δ_log to the group completion ([`deltaLogGp`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Groupification.html#TauCeti.DeltaLogStructure.deltaLogGp)).
- **The monoid Frobenius (Remark 2.3)** — on a δ_log log ring with p in the Jacobson radical, φ_M(m) = m^p·α⁻¹(1 + p·δ_log m) lifts the Frobenius of A along α ([`apply_monoidFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/MonoidFrobenius.html#TauCeti.DeltaLogStructure.apply_monoidFrobenius)).
- **The Witt-vector description (Remark 2.5)** — δ_log-structures correspond exactly to monoid maps M → W₂(A) of the form m ↦ (1, δ_log m) that are compatible with the Witt section of δ ([`equivWittLog`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.equivWittLog)).
- **The existence criterion** — suppose α takes values in nonzerodivisors. Then a δ_log-structure exists if and only if α(m)^p divides δ(α(m)) for every m, and it is then unique ([`nonempty_iff_forall_pow_dvd`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.nonempty_iff_forall_pow_dvd)).
- **Rigidity for prelog prisms** — a map of prelog prisms (A, I, M) → (B, J, N) has IB = J ([`map_ideal_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.Hom.map_ideal_eq)). This is the log form of Bhatt–Scholze Lemma 3.5, and there is a matching [base-change criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.exists_ideal_eq_map_iff).

### Notable definitions and infrastructure

- **δ_log-structures and their morphisms** ([`DeltaLogStructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure)) — the basic objects. Units, rank-one structures and base change along δ-maps are all covered.
- **Prelog prisms and their maps** ([`PrelogPrism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism), [`Hom`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.Hom)) — the objects of the coming log prismatic sites. They come with a forgetful map to prisms, with [base change](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.baseChange) along complete δ-algebras without I-torsion, and with two functorial examples: the [trivial log structure](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.units) and the [zero chart](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.zeroChart).
- **The prelog pushout** A ⊗_{ℤ[M]} ℤ[N] ([`PrelogPushout`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/PrelogPushout.html#TauCeti.PrelogPushout)), together with the [δ-structure on a monoid algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/MonoidAlgebra.html#TauCeti.DeltaRing.monoidAlgebraLiftEquiv). These carry the extension theorem and are the natural inputs for exactification and the free constructions.

### Roadmap coverage

Layer 8 is partial. §8.1 is essentially done. The one exception is that (ℤ_(p)[M], M) as a rank-one δ_log-ring is not stated as a separate result, although δ is known to vanish on the monoid. §8.2 is done. §8.6 is done except for compatibility with base change along A → A′. §8.8 is done except for the flat form of rigidity: a bounded prism (A, I) and a (p, I)-completely flat B give a prelog prism. §8.10 is partial. The trivial log structure and the zero chart are there. The Breuil–Kisin chart has its [rank-one δ_log-structure](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BreuilKisin/Basic.html#TauCeti.BreuilKisin.deltaLogStructure), and the [Breuil–Kisin prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BreuilKisin/Prism.html#TauCeti.Prism.breuilKisin) exists, but the two are not combined into a prelog prism. The A_inf Teichmüller prelog prism and the maps between the standard prelog prisms are absent. §§8.0–8.0d, §§8.3–8.5, exactification (§8.7), log prisms (§8.9) and every stage from §8.11 onwards are untouched.

## The frontier

- **The standard prelog prisms (§8.10)** — combine the existing Breuil–Kisin δ_log-structure and prism into a prelog prism. Also build the Teichmüller prelog prism on A_inf and the crystalline one on W(k), along with the maps u ↦ 0 and u ↦ [π♭].
- **Flat rigidity (§8.8)** — show that (B, IB, M) is a prelog prism when (A, I) is bounded and B is (p, I)-completely flat. The no-I-torsion base change is already there.
- **Exactification (§8.7)** — build the exactified δ_log-triple (A′, I′, M′) and its universal property. This uses the extension theorem, the missing base-change part of §8.6, and CrystallineCohomology's monoid exactification.
- **Free, completed and associated δ_log-structures (§§8.3–8.5)** — the free δ_log-ring ℤ_(p){x}_δlog, extension to completions and completely étale algebras, and the associated log structure. The étale-local part of §8.5 waits on the formal charts of §8.0a.
- **Log prisms (§8.9)** — the associated log prism of a bounded prelog prism. This needs §8.5 and is the gateway to the log prismatic site.
