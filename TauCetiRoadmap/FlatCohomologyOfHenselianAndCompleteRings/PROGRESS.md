# Progress log: FlatCohomologyOfHenselianAndCompleteRings

An append-only record of what landed on the FlatCohomologyOfHenselianAndCompleteRings roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7686a2073bfc06a4b4783b35884e1d7893abf38a","prs":[59792],"roadmap":"FlatCohomologyOfHenselianAndCompleteRings","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
## FlatCohomologyOfHenselianAndCompleteRings: 2026-12-17 to 2026-12-17 (`7686a20` to `56ba3b7`)

The roadmap's first piece of work is Gabber's notion of a [henselian nonunital subring](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.IsHenselianNonunitalSubring), the hypothesis of the algebraization theorem in Layer 2 (TauCeti#59792). A nonunital subring is henselian when every element has a quasi-inverse in it and certain monic polynomials have roots in 1 + B′. The pull request proves the two characterisations the roadmap asks for. First, [the criterion is equivalent to the augmentation ideal of the unitization ℤ ⊕ B′ being henselian](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.isHenselianNonunitalSubring_iff_henselianRing_unitization). Second, [for an ideal it is exactly the henselian-pair condition](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#Ideal.henselianRing_iff_isHenselianNonunitalSubring). It also shows that [ideals of a henselian nonunital subring are again henselian](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.IsHenselianNonunitalSubring.of_le).

The proofs rest on transferring henselianity along ring maps that carry one ideal onto another, and on a nonunital form of the Jacobson radical: [a left ideal lies in the radical exactly when its image has quasi-inverses](https://taucetiproject.org/docs/TauCeti/RingTheory/Jacobson/NonUnital.html#RingHom.le_jacobson_iff_forall_exists_mul_eq_one). The rest of §2.0 has not started. The points functor, the coefficient sheaf and flat cohomology of ordinary algebras are not defined yet, so none of the roadmap's cohomological theorems can be stated so far.
