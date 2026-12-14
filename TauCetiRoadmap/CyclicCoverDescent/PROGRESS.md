# Progress log: CyclicCoverDescent

An append-only record of what landed on the CyclicCoverDescent roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8b791d1693ff62f4c1a0e9139efa33c0db49a697","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#13874"],"roadmap":"CyclicCoverDescent","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## CyclicCoverDescent: 2026-12-08 to 2026-12-08 (`8b791d1` to `d5573ad`)

The roadmap's first piece of algebra landed: the affine ring `K[x][y]/(yⁿ − f(x))` of the cyclic cover, [`CoordinateRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.CoordinateRing), is now known to be [a Dedekind domain](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.isDedekindDomain_coordinateRing_of_coprime) whenever n is invertible in K, f is separable and n is coprime to deg f, and [free of rank n over K[x]](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.finrank_coordinateRing) with basis 1, y, …, yⁿ⁻¹ (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/13874). This is stated for any exponent n rather than an odd prime p, and does not ask for characteristic zero, so it covers the roadmap's setting with room to spare. The coprimality hypothesis enters only through [irreducibility of Yⁿ − f over k[t]](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/RatFunc/XPowSubCX.html#TauCeti.irreducible_X_pow_sub_C_of_coprime_natDegree) when n is coprime to deg f; a [more general version](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/CyclicCover/CoordinateRing.html#TauCeti.CyclicCover.isDedekindDomain_coordinateRing) assumes irreducibility directly.

The rest of Layer 0 is still to come: identifying this ring with the coordinates of the curve minus its point at infinity, showing that point is a single rational point, the genus formula (p−1)(d−1)/2, and the isomorphism of J(K) with the ideal class group.
