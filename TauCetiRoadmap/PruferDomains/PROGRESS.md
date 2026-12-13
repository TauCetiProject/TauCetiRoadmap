# Progress log: PruferDomains

An append-only record of what landed on the PruferDomains roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"9fa5b7147931b03453a2063d4e8775de4c46be71","prs":[54936],"roadmap":"PruferDomains","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b"}-->
## PruferDomains: 2026-12-08 to 2026-12-08 (`9fa5b71` to `70d9711`)

The first layer of the roadmap landed whole in one pull request (TauCeti#54936). It defines [Prüfer domains](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Basic.html#TauCeti.IsPruferDomain) as integral domains whose nonzero finitely generated ideals are all invertible, and proves the [local characterization](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Localization.html#TauCeti.isPruferDomain_tfae_valuationRing_localization): a domain is Prüfer exactly when its localization at every prime is a valuation ring, and exactly when its localization at every maximal ideal is one. Alongside it come the reduction to [ideals with two generators](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Localization.html#TauCeti.isPruferDomain_iff_isUnit_span_pair) and the characterization of [Dedekind domains as the Noetherian Prüfer domains](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Dedekind.html#TauCeti.isDedekindDomain_iff_isPruferDomain_and_isNoetherianRing).

The supporting work is about invertibility of fractional ideals, including a local test: a fractional ideal is a unit if, at every maximal ideal, the product of the ideal with its inverse contains an element outside that maximal ideal. There are also instances making Bézout and Dedekind domains Prüfer, and one that makes localizations of a Prüfer domain at primes valuation rings automatically. Ideal arithmetic, flatness and overrings, Layers 2 to 4, have not started.
