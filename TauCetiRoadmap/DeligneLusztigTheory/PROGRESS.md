# Progress log: DeligneLusztigTheory

An append-only record of what landed on the DeligneLusztigTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4c054b8a8fabeae60330fe4c4e8467888000cbe7","prs":[63102],"roadmap":"DeligneLusztigTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## DeligneLusztigTheory: 2026-12-20 to 2026-12-21 (`4c054b8` to `02914fb`)

The first piece of Layer 1 is a set-level model of the Deligne–Lusztig variety of §1.1. For a group `G` with an endomorphism `F` and a subgroup `U`, the [Deligne–Lusztig point locus](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.deligneLusztigPoints) is the set of cosets `gU` with `g⁻¹F(g) ∈ U·F(U)`, acted on by `G^F` (TauCeti#63102). When `U` is `F`-stable it is just the set of [`F`-fixed cosets](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.coe_deligneLusztigPoints_eq_fixedPoints). The point of the work is the torsor structure behind `Y_U → X_B`. Take an `F`-stable `T` normalising `U` and suppose the Lang map covers `T`. Then every point of the locus for `T ⊔ U` [lifts to a point for `U`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.surjOn_deligneLusztigPoints), and fixed elements act [simply transitively on each nonempty fibre](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.quotientMapOfLE_eq_iff_existsUnique_fixed_smul). The fibres of the map from the Lang preimage of `F(U)` are the [cosets of `U ∩ F(U)`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.inv_mul_map_mem_and_mk_eq_iff), which is the set-level form of the `Ỹ → Y_U` torsor.

All of this is about points. The locus has no variety structure yet, and nothing is said about smoothness, dimension `ℓ(w)` or cohomology. The characters `R_T^G(θ)` remain out of reach until compactly supported `ℓ`-adic cohomology is available.
