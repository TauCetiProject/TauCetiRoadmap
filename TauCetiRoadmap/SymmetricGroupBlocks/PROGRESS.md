# Progress log: SymmetricGroupBlocks

An append-only record of what landed on the SymmetricGroupBlocks roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"806e7ce6b8c9508537b62d881758ca384ab06031","prs":[57144],"roadmap":"SymmetricGroupBlocks","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
## SymmetricGroupBlocks: 2026-12-10 to 2026-12-10 (`806e7ce` to `fd6b18a`)

The first step of the integral standard basis theorem landed. [The standard polytabloids are linearly independent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.linearIndependent_polytabloid) over any commutative ring. This is the statement that survives every change of coefficients, and §1.1 of the roadmap needs it before Specht modules can be reduced modulo `p` (TauCeti#57144). [The standard polytabloid basis](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.standardPolytabloidBasis) of the Specht module `S^μ` is now built from this independence together with the existing spanning result. The window's facts do not say whether the spanning half, and with it the basis, now holds over every ring. The coefficient-change isomorphism `T ⊗_R S^λ_R ≅ S^λ_T` and the integral Gram matrix did not land in this window.
