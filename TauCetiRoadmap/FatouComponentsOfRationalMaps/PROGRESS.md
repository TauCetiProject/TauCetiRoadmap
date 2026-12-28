# Progress log: FatouComponentsOfRationalMaps

An append-only record of what landed on the FatouComponentsOfRationalMaps roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"af96c3fc8166df73a4fa743b4b4ce3ca8ec073e0","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#20747"],"roadmap":"FatouComponentsOfRationalMaps","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
## FatouComponentsOfRationalMaps: 2026-12-25 to 2026-12-26 (`af96c3f` to `f5dcd9f`)

The roadmap's first result is Koenigs' linearization theorem, the opening item of the local theory at fixed points (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/20747). [Koenigs' theorem](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#AnalyticAt.exists_koenigs_coordinate) says that a holomorphic germ fixing `0` with multiplier `λ`, where `λ ≠ 0` and `|λ| ≠ 1`, is conjugate near `0` to `w ↦ λw` by a holomorphic coordinate normalised by `φ'(0) = 1`. Both the attracting and the repelling case are covered. The normalised coordinate is [unique](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul), and this needs only a strict derivative at `0`, not holomorphy. In the attracting case it is also [the limit of `gⁿ(z)/λⁿ`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.exists_mem_nhds_tendstoUniformlyOn_iterate_div_pow), uniformly near `0`. A supporting lemma shows that near an attracting fixed point [orbits shrink geometrically](https://taucetiproject.org/docs/TauCeti/Dynamics/FixedPoints/Attracting.html#TauCeti.exists_ball_mapsTo_norm_iterate_le) on a ball that the map sends into itself.

This covers only the local statement of §4.1. Still to come are the extension of the Koenigs coordinate to the whole basin of an attracting fixed point of a rational map, and its holomorphic dependence on parameters. Nothing has landed yet in the other layers: proper maps between domains, the hyperbolic metric of a domain, iteration on hyperbolic domains, or the components of the Fatou set.
