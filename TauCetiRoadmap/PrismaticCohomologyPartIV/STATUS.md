<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIV","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 8","remaining":"§§8.0–8.5, base change in §§8.6–8.7, flat rigidity (§8.8), log prisms (§8.9), and everything from envelopes (§8.11) to the A_inf theory (§8.79)","state":"partial"}],"readme_sha":"e0adb63ee5be1f06974d7a93f7f258c6278e852b90e3ba835f561cc6543d9df1","roadmap":"PrismaticCohomologyPartIV","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: PrismaticCohomologyPartIV

This file documents the status of the PrismaticCohomologyPartIV roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, and only its algebraic foundation is under way. Several parts of it have landed: δ_log-rings (§8.1), the monoid Frobenius (§8.2), extension along M ⊆ N ⊆ M^gp (§8.6), exactification together with its universal property (§8.7), prelog prisms (§8.8), and nearly all of the standard prelog prisms (§8.10). Four groups of work have not begun: the formal log geometry of §§8.0–8.0d, the free, completed and associated constructions of §§8.3–8.5, log prisms (§8.9), and everything from envelopes onwards.

### Named results

- **Koshikawa's extension theorem (Proposition 2.16)**: take a δ_log-ring (A, M) with p in the Jacobson radical, and N with M ⊆ N ⊆ M^gp. Then A ⊗_{ℤ[M]} ℤ[N] carries exactly one compatible δ-structure ([`existsUnique_deltaRing_extension`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.existsUnique_deltaRing_extension)), and δ_log-maps out of (A, M) factor through it uniquely ([`eq_extensionLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.eq_extensionLift)).
- **The universal property of exactification (Construction 2.17)**: let h : M → N have exactification M′ = (h^gp)⁻¹(N). A δ_log-map to a cancellative (B, L) lying over an exact k : L → N factors through (A ⊗_{ℤ[M]} ℤ[M′], M′) ([`exactificationLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Exactification.html#TauCeti.DeltaLogStructure.exactificationLift)), and it does so uniquely ([`eq_exactificationLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Exactification.html#TauCeti.DeltaLogStructure.eq_exactificationLift)). For surjective h, M′/M′^× ≅ N/N^× ([`associatesMap_exactificationHom_bijective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/MonoidLocalization/Exactification.html#MonoidHom.associatesMap_exactificationHom_bijective)).
- **The monoid Frobenius (Remark 2.3)**: on a δ_log log ring with p in the Jacobson radical, φ_M(m) = m^p·α⁻¹(1 + p·δ_log m) lifts the Frobenius of A ([`apply_monoidFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/MonoidFrobenius.html#TauCeti.DeltaLogStructure.apply_monoidFrobenius)).
- **The Witt-vector description and existence criterion (Remark 2.5)**: δ_log-structures are the monoid maps M → W₂(A) of the form m ↦ (1, δ_log m) ([`equivWittLog`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.equivWittLog)). When α lands in nonzerodivisors, a δ_log-structure exists exactly when α(m)^p divides δ(α(m)) ([`nonempty_iff_forall_pow_dvd`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Basic.html#TauCeti.DeltaLogStructure.nonempty_iff_forall_pow_dvd)).
- **Rigidity for prelog prisms**: a map of prelog prisms (A, I, M) → (B, J, N) has IB = J ([`map_ideal_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.Hom.map_ideal_eq)), as in Bhatt–Scholze Lemma 3.5.

### Notable definitions and infrastructure

- **Prelog prisms** ([`PrelogPrism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism)) are the objects the log prismatic sites will be built from. They come with base change along complete δ-algebras without I-torsion.
- **The standard prelog prisms** are what the comparisons will be tested on. The rank-one [Breuil–Kisin prelog prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/BreuilKisin.html#TauCeti.PrelogPrism.breuilKisin) maps to the crystalline zero chart by u ↦ 0. It also maps to the [Teichmüller prelog prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/Teichmuller.html#TauCeti.PrelogPrism.teichmuller) on W(R) by the [Kisin map u ↦ [ϖ]](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/BreuilKisin.html#TauCeti.PrelogPrism.Hom.kisinMap).
- **Monoid exactification** ([`exactification`](https://taucetiproject.org/docs/TauCeti/GroupTheory/MonoidLocalization/Exactification.html#MonoidHom.exactification)), with [exact homomorphisms](https://taucetiproject.org/docs/TauCeti/GroupTheory/MonoidLocalization/Exactification.html#MonoidHom.IsExact) in Kato's sense. Together with the prelog pushout, it is the input that prelog prismatic envelopes will need.

### Roadmap coverage

Layer 8 is partial.

- §§8.1 and 8.2 are done. The one gap is that (ℤ_(p)[M], M) as a rank-one δ_log-ring is not stated separately.
- §8.6 is done except for compatibility with base change along A → A′.
- §8.7 is done except for two parts: compatibility of the exactification with base change on A, and integrality of M_B → M′ over a base.
- §8.8 is done except for flat rigidity.
- §8.10 is done in substance. The Teichmüller construction is stated for any prism (W(R), J) and any submonoid, so the A_inf prelog prism (A_inf, ker θ, O_C♭∖{0}) is an instance of it, though not a separately named result.
- Untouched: §§8.0–8.0d, §§8.3–8.5, log prisms (§8.9), and everything from §8.11 to §8.79.

## The frontier

- **Flat rigidity (§8.8)**: show that (B, IB, M) is a prelog prism when (A, I) is bounded and B is (p, I)-completely flat over A.
- **Base change for extension and exactification (§§8.6–8.7)**: show that forming A ⊗_{ℤ[M]} ℤ[N] and (A′, M′) commutes with base change on A, and that M_B → M′ is integral when M_B → N is.
- **Free, completed and associated δ_log-structures (§§8.3–8.5)**: the free δ_log-ring ℤ_(p){x}_δlog, extension to completions and to completely étale algebras, and the associated log structure. The étale-local part of §8.5 waits on the formal charts of §8.0a.
- **Log prisms (§8.9)**: construct the associated log prism of a bounded prelog prism. This needs §8.5, and it is the gateway to the log prismatic site.
- **Prelog prismatic envelopes (§§8.11–8.13)**: §8.11 needs §§8.7–8.8 and PrismaticCohomology's prismatic envelopes. Exactification and prelog prisms are now in place, so the open parts of §§8.7–8.8 are what stand in the way. §8.12 also needs log prisms.
