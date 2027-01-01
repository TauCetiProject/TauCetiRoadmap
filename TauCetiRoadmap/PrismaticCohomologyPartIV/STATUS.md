<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIV","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 8","remaining":"§8.0 beyond the Frobenius colimit, §§8.0a–8.0d, §§8.3–8.4, étale-local §8.5, base change in §§8.6–8.7, flat rigidity, log prisms (§8.9), §§8.12–8.79","state":"partial"}],"readme_sha":"e0adb63ee5be1f06974d7a93f7f258c6278e852b90e3ba835f561cc6543d9df1","roadmap":"PrismaticCohomologyPartIV","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: PrismaticCohomologyPartIV

This file documents the status of the PrismaticCohomologyPartIV roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, and its algebraic foundation is largely in place. δ_log-rings, the monoid Frobenius, extension and exactification, logification, prelog prisms, the standard prelog prisms and now prelog prismatic envelopes have all landed, each with small gaps. Log prisms (§8.9), the formal log geometry of §§8.0a–8.0d and everything after the envelopes have not begun.

### Named results

- **Existence of prelog prismatic envelopes (Koshikawa, Proposition 3.6)**: a δ_log-ring (B, M) over a prelog ring (R, N) has a prelog prism under it that is universal among maps exact over (R, N) ([`exists_isEnvelope`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/Envelope.html#TauCeti.PrelogPrism.exists_isEnvelope)). When p ∈ J + φ(J)B it is universal for maps of prelog prisms ([`IsEnvelope.lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/Envelope.html#TauCeti.PrelogPrism.IsEnvelope.lift)) and unique up to isomorphism.
- **The δ_log-structure on the associated log structure (Koshikawa, Proposition 2.14(1))**: the δ_log-structure of (A, M) extends to the logification M ⊔_{α⁻¹(Aˣ)} Aˣ ([`logification`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Logification.html#TauCeti.DeltaLogStructure.logification)), and the extension is unique ([`eq_logification`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Logification.html#TauCeti.DeltaLogStructure.eq_logification)).
- **Koshikawa's extension theorem (Proposition 2.16)**: take a δ_log-ring (A, M) with p in the Jacobson radical, and N with M ⊆ N ⊆ M^gp. Then A ⊗_{ℤ[M]} ℤ[N] carries exactly one compatible δ-structure ([`existsUnique_deltaRing_extension`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Extension.html#TauCeti.DeltaLogStructure.existsUnique_deltaRing_extension)), and δ_log-maps out of (A, M) factor through it uniquely.
- **The universal property of exactification (Construction 2.17)**: a δ_log-map to a cancellative (B, L) lying over an exact k : L → N factors uniquely through (A ⊗_{ℤ[M]} ℤ[M′], M′), where M′ = (h^gp)⁻¹(N) ([`exactificationLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/Exactification.html#TauCeti.DeltaLogStructure.exactificationLift)).
- **The monoid Frobenius (Remark 2.3)**: on a δ_log log ring with p in the Jacobson radical, φ_M(m) = m^p·α⁻¹(1 + p·δ_log m) lifts the Frobenius of A ([`apply_monoidFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Log/MonoidFrobenius.html#TauCeti.DeltaLogStructure.apply_monoidFrobenius)).

### Notable definitions and infrastructure

- **Prelog prisms** ([`PrelogPrism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism)) are what the log prismatic sites will be built from. They satisfy rigidity, IB = J ([`map_ideal_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/PrelogPrism.html#TauCeti.PrelogPrism.Hom.map_ideal_eq)), and the standard examples the comparisons will be tested on are in place. These include the [Breuil–Kisin prelog prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/BreuilKisin.html#TauCeti.PrelogPrism.breuilKisin) and its Kisin map to the Teichmüller prelog prism.
- **Monoid logification** ([`MonoidHom.Logification`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Logification.html#MonoidHom.Logification)) and **monoid exactification** ([`exactification`](https://taucetiproject.org/docs/TauCeti/GroupTheory/MonoidLocalization/Exactification.html#MonoidHom.exactification)) are the two monoid-level constructions. Together they turn prelog data into log data and make surjections exact, which is what the envelopes and, later, log prisms consume.
- **The Frobenius colimit** ([`LinearMap.Perfection`](https://taucetiproject.org/docs/TauCeti/Algebra/Colimit/Module/Semilinear.html#LinearMap.Perfection)) perfects a module along a semilinear endomorphism, with a universal property for targets with bijective Frobenius. It is the starting point of the algebraic Frobenius modules of §8.0.

### Roadmap coverage

Layer 8 is partial.

- **Done:** §§8.1–8.2, except that (ℤ_(p)[M], M) is not stated separately as a rank-one δ_log-ring. §8.10 is done in substance: the A_inf prelog prism is an instance of the general Teichmüller construction, but it is not named on its own.
- **Done with named gaps:** §8.5(1) is done, and the étale-local (2) is not. §8.6 lacks only compatibility with base change. §8.7 lacks base change on A and integrality of M_B → M′ over a base. §8.8 lacks flat rigidity. §8.11 has existence, the universal property, uniqueness and the exact case; integrality of the envelope's monoid does not appear among its statements.
- **Begun:** §8.0 has only the Frobenius colimit.
- **Untouched:** §§8.0a–8.0d, §8.3 (limits and free δ_log-rings), §8.4 (completions and completely étale extensions), log prisms (§8.9), and everything from §8.12 to §8.79.

## The frontier

- **Log prisms (§8.9)**: construct the associated log prism of a bounded prelog prism, together with the correspondence between maps. This needs the étale-local half of §8.5, which waits on the formal charts of §8.0a. It is also the prerequisite for the universal property of log prismatic envelopes (§8.12) and for the log prismatic site.
- **Flat rigidity (§8.8)**: show that (B, IB, M) is a prelog prism when (A, I) is bounded and B is (p, I)-completely flat over A.
- **Base change for extension and exactification (§§8.6–8.7)**: show that forming A ⊗_{ℤ[M]} ℤ[N] and (A′, M′) commutes with base change on A, and that M_B → M′ is integral when M_B → N is. Both are inputs to the base-change statements of §8.13.
- **Free and completed δ_log-rings (§§8.3–8.4)**: the free δ_log-ring ℤ_(p){x}_δlog, limits and colimits, and extension of δ_log-structures to completions and completely étale algebras. §8.13's flatness of envelopes is stated for completed free δ_log-rings, so it waits on these.
- **Algebraic Frobenius modules (§8.0)**: the predicate, the Frobenius-fixed étale sheaf, the solution equivalence and extension by zero, now that the Frobenius colimit exists.
