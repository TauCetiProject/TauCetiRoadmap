# Progress log: HabiroRings

An append-only record of what landed on the HabiroRings roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d44c137846b7e6fa25a7633869ff666e19ca1102","prs":[52549],"roadmap":"HabiroRings","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## HabiroRings: 2026-12-03 to 2026-12-05 (`d44c137` to `68e6e89`)

This roadmap's first landed work is the basic object of its general deformation theory (TauCeti#52549). A [marked étale deformation](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#TauCeti.EtaleDeformation) of an algebra D over B/I is an étale B-algebra E together with a specified equivalence between E/IE and D, kept as data rather than as a mere existence statement. The same file proves that [the marked fibre D is itself étale](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#TauCeti.EtaleDeformation.etale_fiber) over B/I, and lets the marking be changed along an equivalence of D.

The other half is the [reduced map](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation.html#AlgEquiv.reduceMap). It takes a B-algebra map between two lifts, base-changes it to B/I and conjugates by the two markings to get a map of reductions. It comes with the expected laws: the identity reduces to the identity when both sides carry the same marking, reduction respects composition when the intermediate markings agree, and changing either marking pre- or post-composes accordingly. This covers most of the interface in Layer 0 §0.1. The unit, split and localization example deformations are not here, and neither is anything beyond §0.1: the existence of lifts over an arbitrary ideal, rigidity for locally nilpotent ideals and the completion theorems are all still to come.
