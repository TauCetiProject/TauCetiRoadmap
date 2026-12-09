# Progress log: HeckeStacksAndLocalShtukasPartII

An append-only record of what landed on the HeckeStacksAndLocalShtukasPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"92f712400d4c2c9fa3374eb0b363148d031aad09","prs":[52758],"roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## HeckeStacksAndLocalShtukasPartII: 2026-12-04 to 2026-12-05 (`92f7124` to `1b93b9e`)

The roadmap's first code lays down the set-theoretic carrier of affine Deligne–Lusztig theory, §0.1 of Layer 0 (TauCeti#52758). For a group H with an endomorphism σ, the [twisted conjugate](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Action/TwistedConj.html#MonoidHom.twistedConjugate) of b by g is g⁻¹bσ(g), and right-multiplying g by i translates it on both sides, to i⁻¹(g⁻¹bσ(g))σ(i) ([`twistedConjugate_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Action/TwistedConj.html#MonoidHom.twistedConjugate_mul)). From this comes the [affine Deligne–Lusztig point locus](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.affineDeligneLusztigPoints) X_I(w,b), the set of left cosets gI with some representative whose twisted conjugate of b lies in IwI. No normality of I is assumed. When σ preserves I, [membership can be tested on any representative](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.mk_mem_affineDeligneLusztigPoints_iff), and [equal double cosets IwI give equal loci](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.affineDeligneLusztigPoints_congr). A supporting lemma about double cosets makes the descent to H/I work.

These are point sets in an abstract group and nothing more. The virtual dimension, the shrunken chambers, the spherical loci and their geometric realization (the rest of Layer 0) have not been started, and neither has anything from Layer 1 onwards.
