# Progress log: LanglandsParametersAndPacketsDictionary

An append-only record of what landed on the LanglandsParametersAndPacketsDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d7f1a81349154aa2e18c7d87db6f3369aa8d7406","prs":[64376],"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## LanglandsParametersAndPacketsDictionary: 2026-12-21 to 2026-12-21 (`d7f1a81` to `02914fb`)

The roadmap's first work fixes the archimedean half of the norm on the Weil group, the normalisation that every later sign in the dictionary depends on (TauCeti#64376). On `W_ℂ = ℂˣ` the norm [`absNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupComplex.absNorm) is `z ↦ |z|²`, packaged as a continuous homomorphism, with [its kernel the unit circle](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupComplex.mem_ker_absNorm) and every positive real as a value. On `W_ℝ` the positive norm [`absNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupReal.absNorm) is the absolute value of the reciprocity norm. It gives `j` [norm 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupReal.absNorm_j), although the reciprocity norm sends `j` to `−1`, and it [restricts to the complex norm](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupReal.absNorm_includeComplex) on `ℂˣ`, as §0.1 requires.

The nonarchimedean norm `‖w‖ = q^{deg w}` and its compatibility with the Artin map have not landed yet. Neither has anything from the L-group onward.
