# Progress log: TensorMoritaAndCentres

An append-only record of what landed on the TensorMoritaAndCentres roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"10cbab0411b49e291fc66a1c43cfe72f7cb463d6","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16208"],"roadmap":"TensorMoritaAndCentres","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
## TensorMoritaAndCentres: 2026-12-15 to 2026-12-15 (`10cbab0` to `46823f4`)

The first work on this roadmap identifies one-sided modules with bimodules in a monoidal category (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16208). Bimodules over `A` and the trivial monoid are exactly left `A`-modules ([`Bimod.leftModEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/OneSided.html#Bimod.leftModEquivalence)). Bimodules over the trivial monoid and `B` are right `B`-modules, written as left modules over `B` in the monoidal opposite ([`Bimod.rightModEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/OneSided.html#Bimod.rightModEquivalence)). Bimodules over the trivial monoid on both sides are just objects of the category ([`Bimod.trivialEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/OneSided.html#Bimod.trivialEquivalence)). Under these equivalences the regular bimodule goes to the regular left and right modules.

This supplies the right-module comparison that Layer 0's relative tensor products call for. Layer 0 still lacks the mixed-algebra actions and the module-functor/bimodule equivalence, and nothing has started on dual categories, Morita composition or the braided-centre criterion.
