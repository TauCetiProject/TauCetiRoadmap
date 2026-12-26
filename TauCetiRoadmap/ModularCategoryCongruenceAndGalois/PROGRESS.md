# Progress log: ModularCategoryCongruenceAndGalois

An append-only record of what landed on the ModularCategoryCongruenceAndGalois roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"77efd449a7ea981d86b6248715f38598088b8a09","prs":[61290],"roadmap":"ModularCategoryCongruenceAndGalois","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## ModularCategoryCongruenceAndGalois: 2026-12-19 to 2026-12-21 (`77efd44` to `02914fb`)

This roadmap's first work is preparation on the modular-group side (TauCeti#61290). Two facts stated in the convention adapter of Layer 0 now hold. First, every principal congruence subgroup Γ(n) is fixed by the reflection g ↦ jgj⁻¹, j = diag(−1, 1), which inverts both generators s and t ([`comap_conjJMulAut_Gamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Basic.html#CongruenceSubgroup.comap_conjJMulAut_Gamma)). Second, composing a representation with this reflection preserves every congruence-kernel containment, and so preserves the exact level whenever there is one ([`Gamma_le_ker_comp_conjJ_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Basic.html#MonoidHom.Gamma_le_ker_comp_conjJ_iff)).

The same work introduces the [diagonal word](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/DiagonalWord.html#TauCeti.modularDiagonalWord) of Layer 4, the word in s and t that reduces to diag(a, b) whenever ab ≡ 1. In any representation that kills Γ(n), its value does not depend on which inverse b of a modulo n is chosen ([`modularDiagonalWord_eq_of_Gamma_le_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/DiagonalWord.html#MonoidHom.modularDiagonalWord_eq_of_Gamma_le_ker)), and the reflection leaves it unchanged ([`conjJ_modularDiagonalWord_eq_of_Gamma_le_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/DiagonalWord.html#MonoidHom.conjJ_modularDiagonalWord_eq_of_Gamma_le_ker)). All of this concerns SL₂(ℤ) alone. No modular category appears yet: the S_D and Θ conventions, the ordinary lifts, the generalized indicators and the congruence and Galois theorems are all still to come.
